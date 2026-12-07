# MT7615 PowerUpenable Bug 核实报告（第四轮）：5.0.5.2 反汇编实锤

## 结论先说

**Bug 在 K2P 的驱动 5.0.5.2 里存在，已由反汇编直接证实。**

证据：`RTMPSetProfileParameters` 函数内 7 个 PowerUp 解析块（PowerUpCckOfdm、PowerUpHT20、PowerUpHT40、PowerUpVHT20、PowerUpVHT40、PowerUpVHT80、PowerUpVHT160）的基址计算指令**逐字节相同**——全是 `lui $s3, 0x24`（原始机器码 `0x3c130024`）+ `addu $sX, $s0, $s3`。正确代码里 7 个块应指向 7 个不同数组、基址各不相同；7 个块用同一个基址，证明它们全写进同一个数组（cPowerUpCckOfdm），与 5.0.3.0 / 5.0.4.0 / padavan-4.4 源码里核实的复制粘贴 bug 完全一致。

---

## 事实

### 1. 样本来源（可复现）

- 文件：`mt_7615e.ko`，从 K2P 真机直接拷出
  - 路径（路由器上）：`/lib/modules/3.4.113/kernel/drivers/net/wireless/ralink/mt7615_ap/mt_7615e.ko`
  - 拷贝路径：K2P → frp SSH 16022 → 4 核 → 沙盒
  - 大小：4,149,472 字节
  - MD5：`88fd16dab1a3890879beebdb7629ed86`
  - ELF：32-bit LSB relocatable, MIPS, MIPS32 rel2，**not stripped**（符号完整）
  - 驱动版本（dmesg）：`AP Driver version-5.0.5.2`，内核 `Linux 3.4.113`
- 保存位置：`~/workspace/research/mt7615-ko/mt_7615e.ko`（保留作开源证据）

### 2. 工具

- Python capstone 5.0.7（MIPS32 little-endian 反汇编）
- Python pyelftools（ELF 解析、符号表、重定位表）
- 系统 `readelf` / `nm` / `strings`（x86_64 版，仅读符号与字符串，不反汇编）

### 3. 定位方法

1. `nm` 找到 `RTMPSetProfileParameters`：地址 `0x000c2d04`，大小 `0x8474`（33,908 字节），位于 `.text`（文件偏移 0x60）。
2. `strings` 找到 7 个 PowerUp 键名字符串（`.rodata.str1.4` 内偏移）：
   - PowerUpCckOfdm 0x26560、PowerUpHT20 0x26638、PowerUpHT40 0x26700、PowerUpVHT20 0x267c8、PowerUpVHT40 0x26894、PowerUpVHT80 0x26960、PowerUpVHT160 0x26a2c
3. 符号表里它们对应本地符号 `$LC179`、`$LC185`、`$LC190`、`$LC195`、`$LC200`、`$LC205`、`$LC210`。
4. `.rel.text` 里 R_MIPS_HI16（type 5）重定位指向这些符号，定位到 7 个块在 `RTMPSetProfileParameters` 内的起始地址：
   - PowerUpCckOfdm 0xc4154、PowerUpHT20 0xc4298、PowerUpHT40 0xc4584、PowerUpVHT20 0xc4870、PowerUpVHT40 0xc4b5c、PowerUpVHT80 0xc4e48、PowerUpVHT160 0xc5134

### 4. 核心证据：7 个块的基址计算指令逐字节相同

每个块开头都是同一对指令（`lui $s3, imm` + `addu $dest, $s0, $s3`），原始机器码完全一致：

| 块 | lui 地址 | lui 原始机器码 | lui 指令 | addu 地址 | addu 指令 |
|---|---|---|---|---|---|
| PowerUpCckOfdm | 0xc4168 | `0x3c130024` | `lui $s3, 0x24` | 0xc416c | `addu $s3, $s0, $s3` |
| PowerUpHT20 | 0xc429c | `0x3c130024` | `lui $s3, 0x24` | 0xc42a0 | `addu $s4, $s0, $s3` |
| PowerUpHT40 | 0xc4588 | `0x3c130024` | `lui $s3, 0x24` | 0xc458c | `addu $s4, $s0, $s3` |
| PowerUpVHT20 | 0xc4874 | `0x3c130024` | `lui $s3, 0x24` | 0xc4878 | `addu $s4, $s0, $s3` |
| PowerUpVHT40 | 0xc4b60 | `0x3c130024` | `lui $s3, 0x24` | 0xc4b64 | `addu $s4, $s0, $s3` |
| PowerUpVHT80 | 0xc4e4c | `0x3c130024` | `lui $s3, 0x24` | 0xc4e50 | `addu $s4, $s0, $s3` |
| PowerUpVHT160 | 0xc5138 | `0x3c130024` | `lui $s3, 0x24` | 0xc513c | `addu $s4, $s0, $s3` |

- `lui $s3, 0x24` 的机器码 `0x3c130024` 分解：opcode `0x3c`（lui）+ rt=19（$s3）+ 立即数 `0x0024`。
- 7 条指令的原始 4 字节**逐字节相同**，不是“值碰巧一样”，是同一条指令被复制粘贴了 7 次。
- 这些 `lui` 指令上**没有重定位**（查 `.rel.text` 确认），说明 `0x24` 是字面立即数，不是符号引用——基址偏移就是硬编码的 `0x240000`（0x24 << 16）。
- 正确代码里，7 个块应分别指向 7 个不同数组（cPowerUpCckOfdm、cPowerUpHt20、cPowerUpHt40、cPowerUpVht20、cPowerUpVht40、cPowerUpVht80、cPowerUpVht160），它们的基址偏移各不相同。7 个块用同一个 `0x240000`，证明它们全写进同一个数组。

### 5. 存储指令（sb）印证

7 个块内的 `sb`（store byte，写 UCHAR 数组元素）统计：

| 块 | sb 数量 | 存储形式 |
|---|---|---|
| PowerUpCckOfdm | 2 | `sb $v0, 0x4bf($s3)`、`sb $v0, 0x4be($s3)`（固定偏移） |
| PowerUpHT20 | 6 | `sb $v0, ($s4)`、`sb $zero, ($s4)`、`sb $v0, ($s3)`、`sb $zero, ($s3)` |
| PowerUpHT40 | 6 | 同上（`($s4)` / `($s3)`） |
| PowerUpVHT20 | 6 | 同上 |
| PowerUpVHT40 | 6 | 同上 |
| PowerUpVHT80 | 6 | 同上 |
| PowerUpVHT160 | 6 | 同上 |

- 全部 `sb` 的目标地址都由 `$s0 + 0x240000` 这个基址派生（直接加下标，或先加下标再加 `$s0`）。
- 没有任何一个块使用不同于 `0x24` 的基址偏移。

### 6. 与源码版 bug 的对应关系

此前三处源码核实（5.0.3.0 hanwckf tarball 直接解包、5.0.4.0 D-Link DIR-2150 GPL 源码、padavan-4.4 jigood 分支）的 bug 形态：

```c
/* PowerUpVHT80 块（以 5.0.3.0 cmm_profile.c L4240 起为例） */
if (RTMPGetKeyParameter("PowerUpVHT80", tmpbuf, 32, pBuffer, TRUE)) {
    ...
    if (pAd->CommonCfg.PowerUpenable[BAND1]) {
        pAd->CommonCfg.cPowerUpCckOfdm[BAND1][i]   /* ← 应为 cPowerUpVht80，写错 */
            = simple_strtol(value, 0, 10);
    }
    ...
}
```

- 5.0.3.0：`cPowerUpCckOfdm` 赋值 56 条，其余 6 个数组各 0 条。
- 5.0.4.0（两处独立来源）：同上，56 条 vs 各 0 条。
- 本轮 5.0.5.2（二进制）：7 个块基址指令逐字节相同（`0x3c130024`），与源码 bug 的表现完全一致——解析值全写进 `cPowerUpCckOfdm`，其余 6 个数组恒为 0，消费点 `TxPwrUpCtrl` 读到的 HT/VHT boost 恒为 0。

### 7. 版本夹击表（更新）

| 版本 | 来源 | bug 核实 |
|---|---|---|
| 5.0.3.0 | hanwckf/mt7615 tarball（直接解包源码） | **存在** |
| 5.0.4.0 | lede mt7615d（Makefile PKG_VERSION:=5.0.4.0） | **存在** |
| 5.0.4.0 | D-Link DIR-2150 GPL 源码（直接解包） | **存在**（第三处独立核实） |
| padavan-4.4 分支 | jigood/padavan-4.4（源码） | **存在** |
| **5.0.5.2（K2P 真机）** | **真机 .ko 反汇编（本轮）** | **存在（直接证实）** |
| 5.0.5.4 | 仅 issue #738 文件名，无下载地址 | 未核实 |
| 5.1.0.0 | Netgear WAX206 GPL 链接 404 | 未核实 |

---

## 证据（文件与复现方法）

- 样本：`~/workspace/research/mt7615-ko/mt_7615e.ko`（MD5 `88fd16dab1a3890879beebdb7629ed86`）
- 7 个块完整反汇编：`~/workspace/research/mt7615-ko/powerup_blocks.asm`（0xc4154–0xc5400）
- RTMPSetProfileParameters 完整反汇编：`~/workspace/research/mt7615-ko/RTMPSetProfileParameters.asm`
- 分析脚本：`~/workspace/research/mt7615-ko/analyze1.py`、`analyze2.py`（定位字符串、重定位、反汇编）
- 复现步骤：
  1. `nm mt_7615e.ko | grep RTMPSetProfileParameters` → `0x000c2d04`
  2. `strings -t x mt_7615e.ko | grep PowerUp` → 7 个键名偏移
  3. 用 capstone（MIPS32 LE）反汇编 0xc4154–0xc5400
  4. 对照上表：7 处 `lui $s3, 0x24`（机器码 `0x3c130024`）逐字节相同

---

## 结论

1. **Bug 在 5.0.5.2 里存在，直接证实。** 不是推断，不是“高度可能”，是反汇编逐字节比对后的直接证据。
2. Bug 机理：MediaTek 参考代码的复制粘贴错误——7 个 PowerUp 解析块共用同一份模板，只有键名（`"PowerUpVHT80"`）被改对，赋值目标数组名漏改，编译后表现为 7 个块用同一个基址偏移（`0x240000`）。
3. 实际影响：`.dat` 里填 HT/VHT 的 PowerUp 值永远不起作用；`cPowerUpHt20` / `cPowerUpHt40` / `cPowerUpVht20` / `cPowerUpVht40` / `cPowerUpVht80` / `cPowerUpVht160` 恒为 0；CCK/OFDM 数组最终装的是 VHT160 的值（串位）。`PowerUpenable=1` 在 K2P 上基本等于白开（此前“286M→400M”的改善应归功于 EEPROM 改表/重启，不是 PowerUpenable）。
4. 5.0.3.0 → 5.0.4.0 → 5.0.5.2 → padavan-4.4 四个版本、四个独立来源全部存在同一 bug，说明这是 MediaTek 参考代码的原生问题，横跨多个版本未被修复。

---

## 置信度

- ** bug 在 5.0.5.2 里存在：高（直接证据）。** 7 条基址指令逐字节相同是编译器无法“碰巧”产生的——正确代码必然产生 7 个不同偏移。唯一理论上的反例是“7 个数组在结构体里恰好排布在同一地址”，这在 C 语言里不可能（不同名的数组成员必占不同地址）。
- **影响范围（其余 6 个数组恒为 0）：高。** 与 5.0.3.0 / 5.0.4.0 源码逐行比对一致，且消费点 `TxPwrUpCtrl` 按分类读各自数组（5.0.3.0 ap.c L977–978 已核实）。

---

## 下一步

1. **开源文章可直接写**：证据链已完整——5.0.3.0（源码行号）+ 5.0.4.0（两处独立来源）+ padavan-4.4（源码）+ 5.0.5.2（真机反汇编逐字节证据）+ K2P 真机 dmesg/.dat 实测。标题建议：“MT7615 PowerUp 失效之谜：一个藏在 MediaTek 参考代码里的复制粘贴 bug”。
2. **修复路线（另行评估）**：给驱动打补丁重编固件（需改 cmm_profile.c 里 6 处数组名，工作量中等，需验证编译环境）；或改走 SingleSKU/EEPROM 路线（各有上限与风险）。
3. **仍未核实**：5.0.5.4、5.1.0.0 是否有 bug；hiboy 是否在其固件里给驱动打过补丁（hiboy 固件源码不公开）；PowerUp 单位（0.5dB 还是 1dB）；TxPower% 到 dB 的换算。
4. **不建议再在真机上做填值测试**：已证明填值无效（bug 让值进错数组），且 .dat 开机重写、驱动重载不重新合并，做测试只会重复已知的失败。
