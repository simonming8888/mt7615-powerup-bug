# MT7615 PowerUpenable：5.0.5.x tarball 寻访与 bug 核实报告（第三轮）

日期：2026-12-07
目标：核实 PowerUp 解析 bug 是否存在于 K2P 真机驱动 5.0.5.2 里。
方法：找 5.0.5.x 驱动 tarball → 只读解包 → 逐行核对 cmm_profile.c。
结果：**5.0.5.x tarball 未找到；但 5.0.3.0 直接核实有 bug，5.0.4.0 第三处独立核实有 bug。5.0.5.2 仍未直接核实，高度可能存在。**

---

## 一、事实

### 1. 5.0.5.x tarball：找过的地方（均未找到）

| 找过的地方 | 结果 |
|---|---|
| 全网搜索 `MT7622_7615_SoftAP_5.0.5.4_57a62f_20200814.tar.xz` | 唯一命中是 hanwckf/rt-n56u issue #738 本身，只有文件名，无链接 |
| 全网搜索 `"MT7622_7615_SoftAP" 5.0.5` / `"5.0.5.4" MT7615` | 无任何下载地址 |
| hanwckf/mt7615 仓库（GitHub API 实测） | 只有 4.4.1.2、4.4.2.1、5.0.3.0、5.0.4.0；无 5.0.5.x |
| hanwckf/rt-n56u 仓库 | 驱动源码不在仓库内（`trunk/linux-3.4.x/drivers/net/wireless/mediatek` 返回 Not Found），以外部 tarball 形式引入 |
| grep.app 代码搜索 | 被 Vercel 安全检查拦截，无法使用 |
| D-Link DIR-2150 GPL（804MB，已下载核实） | 见第 2 节：只有 5.0.4.0，无 5.0.5.x |
| Netgear WAX206 GPL V1.0.3.0 / V1.0.4.0（mt7615 5.1.0.0 的线索） | 两个链接均为 404；且 WAX206 的 5G 是 MT7915（WiFi 6），其 GPL 是否含 mt7615 未证实 |
| s-2 的 GitHub（D-Link GPL 镜像） | 只有 DIRX1860（5.0.3.x），无 5.0.5.x |
| D-Link GPL S3 桶按前缀枚举 | 1000 条截断，不可靠；未发现其他 MT7615 机型的 GPL 包 |

**为什么找不到**：5.0.5.4 只在 issue #738 里以文件名形式出现过一次，发布者未附链接；MediaTek 的 SoftAP tarball 只发给 ODM 厂商，不公开发布；厂商 GPL 包里出现 5.0.5.x 的概率取决于该机型的量产时间窗口，DIR-2150（2020-12）恰好只含 5.0.4.0。

### 2. D-Link DIR-2150 GPL（804MB，已下载、核实、删除）

- 地址：`https://dlink-gpl.s3.amazonaws.com/GPL2000220/DIR2150_A1_V1.01B04_GPLCode_20201211.tar.gz`
- 大小：804,409,111 字节；SHA256：`779ab42e65dc141bc6f07eca435d3980cbf64ed75a9b7eddf5e6227f50ceb40d`
- DIR-2150 硬件：MT7621DAT + MT7603EN（2.4G）+ MT7615N（5G 4x4），与 issue #738 的线索一致。
- 包内唯一的 MT7615 tarball：`DIR2150_GPL_Release/dl/MT7622_7615_SoftAP_5.0.4.0_bb5ba3_20190503.tar.xz`（与 hanwckf 仓库的 5.0.4.0 同名同款）。
- 包内另有已解包的驱动源码：`DIR2150_GPL_Release/package/mtk/drivers/mt7615/sources/mt_wifi/`（即 5.0.4.0 的源码）。

### 3. 5.0.3.0 直接核实：bug 存在（hanwckf tarball）

来源：`https://raw.githubusercontent.com/hanwckf/mt7615/master/MT7622_7615_SoftAP_v5.0.3.0_7c0a35_20181106.tar.xz`（10,879,760 字节）
文件：`mt_wifi/embedded/common/cmm_profile.c`（7035 行）

7 个解析块起始行：

| 键 | 起始行 |
|---|---|
| PowerUpCckOfdm | L3753 |
| PowerUpHT20 | L3859 |
| PowerUpHT40 | L3955 |
| PowerUpVHT20 | L4050 |
| PowerUpVHT40 | L4145 |
| PowerUpVHT80 | L4240 |
| PowerUpVHT160 | L4336 |

带 `[i]` 下标的赋值统计（即真正写数组的语句）：

| 数组 | 赋值语句数 |
|---|---|
| `cPowerUpCckOfdm` | **56** |
| `cPowerUpHt20` | **0** |
| `cPowerUpHt40` | **0** |
| `cPowerUpVht20` | **0** |
| `cPowerUpVht40` | **0** |
| `cPowerUpVht80` | **0** |
| `cPowerUpVht160` | **0** |

VHT80 块关键代码（L4240–L4290，节选）：

```c
if (RTMPGetKeyParameter("PowerUpVHT80", tmpbuf, 32,
                        pBuffer, TRUE)) {
    printk("Power Boost (VHT80): %s", __func__);
    ...
    /* Band1 Parameter parsing (Phase II) */
    value = ptmpStr[0];
    ...
    if (pAd->CommonCfg.PowerUpenable[BAND1]) {
        pAd->CommonCfg.cPowerUpCckOfdm[BAND1][i]   /* ← 应为 cPowerUpVht80，写错 */
            = simple_strtol(value, 0, 10);
    } else
        pAd->CommonCfg.cPowerUpCckOfdm[BAND1][i] = 0;
    ...
    /* Band0 Parameter parsing (Phase II) */
    value = ptmpStr[1];
    ...
    if (pAd->CommonCfg.PowerUpenable[BAND0]) {
        pAd->CommonCfg.cPowerUpCckOfdm[BAND0][i]   /* ← 应为 cPowerUpVht80，写错 */
            = simple_strtol(value, 0, 10);
    }
```

TRACE 日志却打印各自的数组（从未被写入，恒为 0）：L4310 `[PowerUpVHT80] BAND0: ...`（打印 `cPowerUpVht80`）、L4323 `[PowerUpVHT80] BAND1: ...`。

消费点（同版本 `mt_wifi/embedded/ap/ap.c` L967–L979）：`TxPwrUpCtrl` 按分类读各自的数组，例如：

```c
TxPwrUpCtrl(pAd, ucBandIdx, POWER_UP_CATE_VHT80,
            pAd->CommonCfg.cPowerUpVht80[ucBandIdx]);   /* L977–978，恒为 0 */
```

另有 `cmm_cfg.c` L5820–L5846 的 setter（`RTMPSetTxPwrUpCtrl` 一类）会把值拷进正确的分类数组——那是运行时的 iwpriv 路径，不是 .dat 解析路径。

### 4. 5.0.4.0 第三处独立核实：bug 存在（DIR-2150 源码）

文件：`DIR2150_GPL_Release/package/mtk/drivers/mt7615/sources/mt_wifi/embedded/common/cmm_profile.c`（7361 行）

7 个解析块起始行：L4024 / L4130 / L4226 / L4321 / L4416 / L4511 / L4607。
赋值统计与 5.0.3.0 完全一致：`cPowerUpCckOfdm` 56 条，其余 6 个数组各 0 条。
VHT80 块（L4511 起）：赋值行 L4536 / L4539 / L4549 / L4552 / L4561 / L4564 / L4573 / L4576，全部写 `cPowerUpCckOfdm`；TRACE 行 L4581 / L4594 打印 `cPowerUpVht80`。

### 5. 32 字符截断与段顺序（5.0.3.0 已确认）

- 截断：`RTMPGetKeyParameter("PowerUpVHT80", tmpbuf, 32, pBuffer, TRUE)`——值串上限 32 字符；全 0 的 DBDC 写法 `0:0:0:0:0:0:0;0:0:0:0:0:0:0` 占 29 字符，写两位数后半段会被静默截掉。
- 段顺序：第 1 段（`ptmpStr[0]`）→ BAND1（5G），第 2 段（`ptmpStr[1]`）→ BAND0（2.4G），与注释 `Band1 Parameter parsing` / `Band0 Parameter parsing` 一致；与 K2P 真机 `[PowerUpenable] BAND0: 0, BAND1: 1`（单值只开 5G）的现象吻合。

### 6. 版本夹击表（截至本轮）

| 版本 | 来源 | bug 核实 |
|---|---|---|
| 5.0.3.0 | hanwckf/mt7615 tarball（本轮直接解包） | **存在**（逐行核实，见第 3 节） |
| 5.0.4.0 | lede mt7615d（Makefile `PKG_VERSION:=5.0.4.0`，上轮核实） | **存在** |
| 5.0.4.0 | D-Link DIR-2150 GPL 源码（本轮直接解包） | **存在**（第三处独立核实） |
| padavan-4.4 分支 | jigood/padavan-4.4（上轮核实；其 Release_Notes 与 5.0.3.0 同文） | **存在** |
| **5.0.5.2（K2P 真机）** | **源码未在公开渠道定位到** | **未直接核实** |
| 5.0.5.4 | 仅 issue #738 的文件名，无下载地址 | 未核实 |
| 5.1.0.0 | Netgear WAX206 GPL 两个版本链接均 404 | 未核实 |

---

## 二、证据（链接+行号）

- 5.0.3.0 tarball：https://raw.githubusercontent.com/hanwckf/mt7615/master/MT7622_7615_SoftAP_v5.0.3.0_7c0a35_20181106.tar.xz
  - `mt_wifi/embedded/common/cmm_profile.c`：7 块起始 L3753/L3859/L3955/L4050/L4145/L4240/L4336；VHT80 赋值 L4265/L4268/L4278/L4281/L4290/L4293/L4302/L4305；TRACE L4310/L4323；printk L4242
  - `mt_wifi/embedded/ap/ap.c`：TxPwrUpCtrl 调用 L967–L979（VHT80 在 L977–978）
  - `mt_wifi/embedded/common/cmm_cfg.c`：setter L5820–L5846
- DIR-2150 GPL：https://dlink-gpl.s3.amazonaws.com/GPL2000220/DIR2150_A1_V1.01B04_GPLCode_20201211.tar.gz
  - `DIR2150_GPL_Release/package/mtk/drivers/mt7615/sources/mt_wifi/embedded/common/cmm_profile.c`：7 块起始 L4024/L4130/L4226/L4321/L4416/L4511/L4607；VHT80 赋值 L4536/L4539/L4549/L4552/L4561/L4564/L4573/L4576；TRACE L4581/L4594
  - `DIR2150_GPL_Release/dl/MT7622_7615_SoftAP_5.0.4.0_bb5ba3_20190503.tar.xz`（包内唯一 MT7615 tarball）
- lede mt7615d（5.0.4.0，上轮）：https://raw.githubusercontent.com/coolsnowwolf/lede/master/package/lean/mt/drivers/mt7615d/src/mt_wifi/embedded/common/cmm_profile.c
- hanwckf/rt-n56u issue #738（5.0.5.4 文件名的唯一出处）：https://github.com/hanwckf/rt-n56u/issues/738
- hanwckf/mt7615 仓库清单（API 实测，仅到 5.0.4.0）：https://api.github.com/repos/hanwckf/mt7615/contents/

---

## 三、结论

1. **5.0.5.2 的 bug 未直接核实**——5.0.5.x tarball 在公开渠道找不到（见第 1 节的完整寻访清单）。
2. **但高度可能存在**：bug 在 5.0.3.0（本轮直接解包）、5.0.4.0（两处独立来源）、padavan-4.4 三棵树里逐字相同，是 MediaTek 参考代码的原生复制粘贴错误；5.0.5.2 夹在 5.0.4.0 与 5.1.0.0 之间，同一模板代码在相邻版本里被悄悄修掉又不留痕迹的可能性很低。此为推断，非直接证据，写开源文章时必须这样标注。
3. **附带确认**：32 字符截断与段顺序（第 1 段→BAND1/5G，第 2 段→BAND0/2.4G）在 5.0.3.0 里与 4.4 分支一致；消费点 `TxPwrUpCtrl` 按分类读各自数组，所以 bug 的实际效果是：.dat 里填 HT/VHT 的值永远不起作用，CCK/OFDM 数组最终装的是 VHT160 的值（串位）。
4. **之前“开 PowerUpenable 后 286M→400M”的改善与 PowerUpenable 无关**：.dat 里根本没有 PowerUp* 键，且即使补上 bug 也会让值进错数组；应归功于 EEPROM 改表/重启。

---

## 四、下一步建议

### A. 首选替代验证：在真机上做填值行为测试（需用户批准，不执行，只写方案）

目标：不依赖 5.0.5.2 源码，用黑盒行为验证 bug 是否存在。

前提（已核实）：K2P 真机 .dat 源文件是 `/etc/Wireless/iNIC/iNIC_ap.dat`（5G）+ `/etc/Wireless/RT2860/RT2860AP.dat`（2G）；.dat 由 rc 开机时从 NVRAM 重新生成，手改重启即丢；当前 .dat 里只有 `PowerUpenable=1`（单值，只开 BAND1/5G）。

步骤：
1. 经 frp SSH（16022）备份两源文件：`cp /etc/Wireless/iNIC/iNIC_ap.dat /tmp/iNIC_ap.dat.bak`，`cp /etc/Wireless/RT2860/RT2860AP.dat /tmp/RT2860AP.dat.bak`。
2. 在两源文件各补一行小值（注意 32 字符上限与段顺序，第 1 段=5G，第 2 段=2.4G，两段填相同值以绕开段顺序陷阱）：
   `PowerUpVHT80=2:2:2:2:2:2:2;2:2:2:2:2:2:2`（29 字符，未超限；只用小值 2，避免 EVM 风险）。
3. **不要重启路由**（重启会触发 rc 重写 .dat）。改为只重载驱动：`rmmod mt_7615e` 后再 `insmod`（模块路径与依赖需先在真机上用 `lsmod` / `modinfo` 确认；注意重载会断 WiFi 数十秒，frp 也会断——frp 走的是 K2P 的出站连接，重载驱动期间隧道会断，需等驱动重新加载、WiFi 恢复后 frp 自动重连）。
4. 验证分两档：
   - 第一档（键被读到）：`dmesg | grep "Power Boost (VHT80)"`——该行是无条件 printk，键存在即打印；出现即证明 .dat 被读到。
   - 第二档（bug 检测器）：`[PowerUpVHT80] BAND0/BAND1` TRACE 行——它打印的是 `cPowerUpVht80` 数组；若填了 2 却打印全 0，即 bug 实锤。**难点**：TRACE 需 Debug 级别，且在驱动加载时已打印，事后 `iwpriv ra0 set Debug=3` 无法让已打过的行重现；加载前开 Debug 的方法未核实（可能需模块参数或改启动脚本时序），这是方案中最大的未核实点。
5. 无论结果如何，恢复备份的两源文件并重启一次，确认恢复原状、frp 与 WiFi 正常。

### B. 备选：对 K2P 自身的 mt_7615e.ko（5.0.5.2 二进制）做反汇编验证

- 从 hiboy 固件（4 核 `~/padavan-flash/K2P_V5_3.4.3.9-099.trx`）解出 squashfs，提取 `mt_7615e.ko`。
- 用 MIPS 反汇编（capstone 等）在解析函数里定位 7 处 `RTMPGetKeyParameter("PowerUpXXX")` 调用，检查每次调用后写 `cPowerUp*` 数组的 store 指令目标偏移是否全部相同（相同即 bug 存在）。
- 限制：沙盒无 MIPS 反汇编工具，需另行安装；.ko 是 MIPS 小端，需确认工具链；工作量中等。此方案未执行，仅作记录。

### C. 开源文章的写法建议

- 标题可定为“MT7615 PowerUp 失效之谜：一个藏在 MediaTek 参考代码里的复制粘贴 bug”。
- 证据链：5.0.3.0（行号）+ 5.0.4.0（两处独立来源）+ padavan-4.4（行号）+ K2P 真机 dmesg/.dat 实测；5.0.5.2 明确标注“未直接核实，高度可能”。
- 必须写明的纠正：上轮报告曾把 .dat 布局写成 RT2860_2G/5G.dat（错，真机是 iNIC_ap.dat + RT2860AP.dat）；曾称 jigood 全仓库无 PowerUp 行（错，该文件含完整 7 块解析代码）。
- 附上真机验证方案 A 供读者复现。

---

## 五、本次未核实项

- 5.0.5.2 / 5.0.5.4 的 cmm_profile.c 是否有 bug（源码未定位到）。
- 5.1.0.0 是否有 bug（Netgear GPL 链接 404）。
- hiboy 是否在其固件里给驱动打过补丁（hiboy 固件源码不公开）。
- PowerUp 单位（0.5dB 还是 1dB）；TxPower% 到 dB 的换算。
- 方案 A 中“加载前开 Debug”的具体方法；`restart_wireless` 是否重载 mt7615 模块；rmmod/insmod 的确切模块名与依赖。
- 32 字符截断在 5.0.5.2 的 RTMPGetKeyParameter 里是否逐字相同。

---

## 六、清理与备注

- 已删除：`/tmp/mt7615/`（5.0.3.0 tarball 及解包文件）、`~/workspace/mt7615-scratch/`（DIR-2150 804MB 包及解包文件）。
- 偏差说明：任务要求解包到 /tmp，但 /tmp 是 512MB tmpfs（实测 413MB 空闲），装不下 804MB 的 DIR-2150 包；故改用 `~/workspace/mt7615-scratch/` 作临时目录，核实完已删。5.0.3.0 的小文件仍在 /tmp 内解包，符合原要求。
- 本报告存档于：`~/workspace/research/mt7615-powerup-505-verification-20261207.md`。
