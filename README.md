# MT7615 PowerUp 失效之谜：一个藏在 MediaTek 参考代码里的复制粘贴 bug

> **一句话结论：** MediaTek MT7615 WiFi 驱动里有个复制粘贴 bug——7 个 `PowerUp*` 功率提升参数的解析代码，除第一组外全部把值写进了同一个数组（`cPowerUpCckOfdm`）。结果就是：你在配置文件里填的 HT/VHT 功率提升值永远不起作用，`PowerUpenable=1` 这个开关在受影响的版本上基本等于白开。这个 bug 横跨 5.0.3.0、5.0.4.0、5.0.5.2 和 padavan-4.4 四个版本、四个独立来源，是 MediaTek 参考代码的原生问题。
>
> **研究时间：** 2026-12-07
> **研究对象：** 斐讯 PHICOMM K2P（hiboy Padavan，MT7615DN，驱动 5.0.5.2）
> **状态：** 已完成。证据链完整，可复现。

---

## 目录

- [背景](#背景)
- [发现过程](#发现过程)
- [Bug 机理](#bug-机理)
- [影响范围](#影响范围)
- [为什么“286M→400M”不是 PowerUpenable 的功劳](#为什么286m400m不是-powerupenable-的功劳)
- [复现方法](#复现方法)
- [未核实项](#未核实项)
- [研究过程中的两处纠正](#研究过程中的两处纠正)
- [结论](#结论)
- [证据文件](#证据文件)

---

## 背景

### 这台路由器

研究对象是一台斐讯 PHICOMM K2P（硬件 A1），小米 BE6500 Pro 下的二级路由，WAN 口接小米内网（192.168.31.176）。它跑的是 hiboy 编译的 Padavan 固件 `K2P_V5_3.4.3.9-099`，内核 `Linux 3.4.113`，WiFi 驱动是 MediaTek MT7615 的 SoftAP 驱动 **5.0.5.2**（模块名 `mt_7615e`）。

K2P 的 WiFi 芯片是 **MT7615DN**：MediaTek 2016 年发布的 WiFi 5（802.11ac）Wave 2 芯片，单芯片双频并发（DBDC），2×2 双流，5G 最高 867 Mbps（80MHz）、2.4G 最高 300 Mbps（40MHz）。K2P 只用了它的一半流数，但外挂了 5G FEM（QPF4519）和 2.4G 独立 PA/LNA，这也是它信号口碑好的原因。

### PowerUpenable 是什么

Padavan 固件的 WiFi 配置文件（`.dat` 文件）里有个开关叫 **`PowerUpenable`**。把它设成 `1`，驱动就会启用 "Power Boost" 功能：在 EEPROM 功率表给出的目标功率基础上，按速率类别再叠加一组提升值（boost）。

这组提升值由 7 个参数控制，每个参数对应一类速率：

| `.dat` 键名 | 驱动内数组 | 对应速率 |
|---|---|---|
| `PowerUpCckOfdm` | `cPowerUpCckOfdm` | CCK / OFDM 低速率 |
| `PowerUpHT20` | `cPowerUpHt20` | HT20 各 MCS |
| `PowerUpHT40` | `cPowerUpHt40` | HT40 各 MCS |
| `PowerUpVHT20` | `cPowerUpVht20` | VHT20 各 MCS |
| `PowerUpVHT40` | `cPowerUpVht40` | VHT40 各 MCS |
| `PowerUpVHT80` | `cPowerUpVht80` | VHT80 各 MCS |
| `PowerUpVHT160` | `cPowerUpVht160` | VHT160 各 MCS |

每个参数的值是 7 个冒号分隔的整数，分别对应 7 个速率档（例如 VHT 类：`[0]=MCS0, [1]=MCS1/2, [2]=MCS3/4, [3]=MCS5/6, [4]=MCS7, [5]=MCS8, [6]=MCS9`）。双频并发（DBDC）时，两个频段的值用分号分隔，写成 `PowerUpVHT80=<5G 的 7 个值>;<2.4G 的 7 个值>`。

**关键前提：`PowerUpenable` 只是一个总开关。真正的提升数值不在驱动源码里写死，而在 `.dat` 配置文件里逐项填写。** 如果 `.dat` 里没有这 7 行，驱动就无值可加，boost 数组保持初始值 0，开关开了也等于没开。

### 为什么要研究这个

事情的起因很日常：这台 K2P 的 5G 信号在屋里某个角落只有两格，手机测得 -87 dBm。于是开始调优：先是改 EEPROM 功率表（把 5G 信道组的目标功率 +4，按 0.5 dB/步进算相当于 +2 dB），信号改善到 -78 dBm；又开了 `PowerUpenable`，40MHz 下的协商速率从 286M 升到 400M。

当时以为是 PowerUpenable 立了功。但回头一查 `.dat` 文件，发现里面只有 `PowerUpenable=1` 这一行开关，**没有任何 `PowerUp*` 数值**。开关开了，但后面没有数值可加——那 286M→400M 的改善到底是谁的功劳？顺着这个问题查下去，挖出了一个藏在驱动源码里的复制粘贴 bug。

---

## 发现过程

整个研究分四轮，每轮的结论都建立在前一轮的实测之上。先说全貌，再展开细节：

1. **第一轮（dBm 科普 + 初发现）：** 查 MT7615 的发射功率规格，确认 `.dat` 里没有 `PowerUp*` 数值，`PowerUpenable=1` 形同虚设。
2. **第二轮（源码核实）：** 在三棵独立的驱动源码树里逐行核对，发现 7 个解析块除第一组外全写错数组——复制粘贴 bug。
3. **第三轮（反汇编实锤）：** 5.0.5.x 的源码在公开渠道找不到，于是从 K2P 真机拷出 `mt_7615e.ko` 直接反汇编，7 个块的基址指令逐字节相同，bug 在 5.0.5.2 里直接证实。
4. **第四轮（真机行为验证）：** 在 K2P 真机上把测试值注入驱动启动时读取的 `.dat`，驱动确实读到了键（`Power Boost (VHT80)` 打印），结合反汇编证据，逻辑链闭合。

### 第一轮：`.dat` 里根本没有数值

先查了 MT7615 的发射功率底数，做到心里有数（来源：MediaTek《MT7615D Preliminary Datasheet》v1.0，Table 3-7 / 3-9）：

| 频段 / 模式 | 典型输出功率（每链） |
|---|---|
| 2.4G CCK 1–11 Mbps | 21.5 dBm |
| 2.4G HT40 MCS0 | 19.5 dBm |
| 2.4G HT40 MCS7 | 17.5 dBm |
| 5G OFDM 6 Mbps | 19.5 dBm |
| 5G VHT80 MCS0 | 18.5 dBm |
| 5G VHT80 MCS9 | 15 dBm |

规律很清楚：**速率越高（调制越密），功率越低**。256-QAM（MCS9）一个符号画 256 个点，点与点挤得很近，功放稍一失真就认错，所以芯片必须主动降功率保信号干净（EVM 要求约 -32 dB）。这不是芯片“偷懒”，是物理规律。双链同时发时，总传导功率再 +3 dB。

然后查了 K2P 真机上的三个 `.dat` 文件（`/etc/Wireless/RT2860/RT2860AP.dat`、`/etc/Wireless/RT2860/DBDC_card0.dat`、`/etc/Wireless/iNIC/iNIC_ap.dat`）：

```
PowerUpenable=1
TxPower=100
```

只有开关，没有任何 `PowerUp*` 键。驱动日志里也只有 `[PowerUpenable] BAND0: 0, BAND1: 1`，没有任何 `Power Boost` / `[PowerUp*]` 行。也就是说，**开关是开了，但后面没有数值可加，boost 数组就是 0**。

顺带确认了 K2P 的 `.dat` 布局（这处细节后文还会提到，因为第一轮报告曾写错过）：

- 合并源文件是 `iNIC_ap.dat`（5G）+ `RT2860AP.dat`（2G），不是 `RT2860_2G.dat` / `RT2860_5G.dat`（dmesg 原话：`buf1: /etc/Wireless/iNIC/iNIC_ap.dat`，`buf2: /etc/Wireless/RT2860/RT2860AP.dat`，`Open file "/etc/Wireless/RT2860/DBDC_card0.dat" to store DBDC cfg!`）。
- `/etc/storage/wlan/` 下的 `AP.dat`、`AP_5G.dat` 各 28 字节，内容只有 `# Custom user AP conf file`——空壳，不是配置源（但第四轮发现 rc 会把它们的内容追加到生成的 `.dat` 末尾，见后文）。
- `.dat` 由 `rc` 在每次开机时从 NVRAM 重新生成（mtime 均为开机时间；`strings /sbin/rc` 含两个 `.dat` 路径），手改不持久。

### 第二轮：源码里的复制粘贴 bug

既然 `.dat` 里没值，那就去看驱动源码：就算补上值，驱动会不会正确处理？

在三棵独立的驱动源码树里逐行核对 `cmm_profile.c`（`RTMPSetProfileParameters` 函数附近的 7 个 `PowerUp*` 解析块）：

| 源码树 | 文件 | 结果 |
|---|---|---|
| jigood/padavan-4.4（GitHub master） | `trunk/linux-4.4.x/drivers/net/wireless/mediatek/mt7615/embedded/common/cmm_profile.c`（13488 行） | bug 存在 |
| coolsnowwolf/lede mt7615d（GitHub master） | `package/lean/mt/drivers/mt7615d/src/mt_wifi/embedded/common/cmm_profile.c`（13506 行） | bug 存在 |
| scjtqs/padavan-4.4（GitLab，commit 62a763e） | 同上路径 | bug 存在（上轮核实；本轮因 GitLab 登录墙未能复核，引用上轮结论） |

以 VHT80 块为例（jigood/padavan-4.4，L8263–8443），解析赋值在 L8310（BAND1）、L8335（BAND0）、L8359、L8383，**全部写 `pAd->CommonCfg.cPowerUpCckOfdm[...][i]`**；而块末尾的 TRACE 日志 L8398–8412 打印的却是 `cPowerUpVht80`——一个从未被写入、恒为 0 的数组。

lede mt7615d 里 6 个块的情况完全一样（HT20 块 L7543–7724，赋值 L7590/L7615/L7639/L7665；HT40 块 L7729–7908；VHT20 块 L7913–8092；VHT40 块 L8097–；VHT80 块 L8279–8461，赋值 L8328/L8353/L8377/L8401；VHT160 块 L8464–8645，赋值 L8513/L8538/L8562/L8586）。

**Bug 机理（见下一节详述）：** 7 个解析块共用同一份复制粘贴模板，只有键名（`"PowerUpVHT80"`）和日志数组名被改对，赋值目标数组名漏改。

但 K2P 真机跑的是驱动 **5.0.5.2**，它的源码不在 hanwckf 公开仓库里（`rt-n56u` 仓库不含驱动源码；`mt7615` 仓库只有 4.4.1.2、4.4.2.1、5.0.3.0、5.0.4.0 的 tarball，没有 5.0.5.x）。所以第二轮结束时，5.0.5.2 是否有 bug 还是**未直接核实**——只知道同源代码三棵树全有，高度可能存在。

### 第三轮：5.0.5.x 寻访与 5.0.3.0 / 5.0.4.0 验证

第三轮先去找 5.0.5.x 的驱动 tarball，想直接读源码。找过的地方：

| 找过的地方 | 结果 |
|---|---|
| 全网搜索 `MT7622_7615_SoftAP_5.0.5.4_57a62f_20200814.tar.xz` | 唯一命中是 hanwckf/rt-n56u issue #738 本身，只有文件名，无链接 |
| 全网搜索 `"MT7622_7615_SoftAP" 5.0.5` / `"5.0.5.4" MT7615` | 无任何下载地址 |
| hanwckf/mt7615 仓库（GitHub API 实测） | 只有 4.4.1.2、4.4.2.1、5.0.3.0、5.0.4.0；无 5.0.5.x |
| hanwckf/rt-n56u 仓库 | 驱动源码不在仓库内，以外部 tarball 形式引入 |
| D-Link DIR-2150 GPL（804MB，已下载核实） | 只有 5.0.4.0，无 5.0.5.x |
| Netgear WAX206 GPL V1.0.3.0 / V1.0.4.0 | 两个链接均为 404；且 WAX206 的 5G 是 MT7915（WiFi 6），其 GPL 是否含 mt7615 未证实 |
| s-2 的 GitHub（D-Link GPL 镜像） | 只有 DIRX1860（5.0.3.x），无 5.0.5.x |

**为什么找不到：** 5.0.5.4 只在 issue #738 里以文件名形式出现过一次，发布者未附链接；MediaTek 的 SoftAP tarball 只发给 ODM 厂商，不公开发布；厂商 GPL 包里出现 5.0.5.x 取决于该机型的量产时间窗口，DIR-2150（2020-12）恰好只含 5.0.4.0。

5.0.5.x 没找到，但顺手把 5.0.3.0 和 5.0.4.0 直接核实了，bug 全在：

**5.0.3.0**（hanwckf tarball 直接解包，`mt_wifi/embedded/common/cmm_profile.c`，7035 行）：7 个解析块起始行 L3753 / L3859 / L3955 / L4050 / L4145 / L4240 / L4336。带 `[i]` 下标的赋值统计——`cPowerUpCckOfdm` **56 条**，其余 6 个数组**各 0 条**。VHT80 块（L4240 起）赋值行 L4265 / L4268 / L4278 / L4281 / L4290 / L4293 / L4302 / L4305，全部写 `cPowerUpCckOfdm`；TRACE 行 L4310 / L4323 打印的却是 `cPowerUpVht80`。

VHT80 块关键代码（5.0.3.0，L4240 起，节选）：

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

消费点（同版本 `mt_wifi/embedded/ap/ap.c` L967–L979）：`TxPwrUpCtrl` 按分类读各自的数组，例如 L977–978：

```c
TxPwrUpCtrl(pAd, ucBandIdx, POWER_UP_CATE_VHT80,
            pAd->CommonCfg.cPowerUpVht80[ucBandIdx]);   /* 恒为 0 */
```

**5.0.4.0**（D-Link DIR-2150 GPL 源码直接解包，`cmm_profile.c` 7361 行，第三处独立核实）：7 个解析块起始行 L4024 / L4130 / L4226 / L4321 / L4416 / L4511 / L4607；赋值统计与 5.0.3.0 完全一致（`cPowerUpCckOfdm` 56 条，其余各 0 条）；VHT80 块赋值行 L4536 / L4539 / L4549 / L4552 / L4561 / L4564 / L4573 / L4576，TRACE 行 L4581 / L4594。

到这一步，版本夹击表是：5.0.3.0（存在）、5.0.4.0（存在，两处独立来源）、padavan-4.4（存在），**5.0.5.2（K2P 真机）未直接核实**。5.0.5.2 夹在 5.0.4.0 与 5.1.0.0 之间，同一模板代码在相邻版本里被悄悄修掉又不留痕迹的可能性很低——但这只是推断，写文章时必须这样标注，不能写成已证实。

### 第四轮：5.0.5.2 反汇编实锤

既然源码找不到，那就直接反汇编真机上的驱动二进制。从 K2P 真机拷出 `mt_7615e.ko`：

- 路径（路由器上）：`/lib/modules/3.4.113/kernel/drivers/net/wireless/ralink/mt7615_ap/mt_7615e.ko`
- 大小：4,149,472 字节；MD5：`88fd16dab1a3890879beebdb7629ed86`
- ELF：32-bit LSB relocatable, MIPS, MIPS32 rel2，**not stripped**（符号完整）
- 驱动版本（dmesg）：`AP Driver version-5.0.5.2`，内核 `Linux 3.4.113`

工具：Python capstone 5.0.7（MIPS32 little-endian 反汇编）+ pyelftools（ELF 解析、符号表、重定位表）。

定位方法：`nm` 找到 `RTMPSetProfileParameters`（地址 `0x000c2d04`，大小 `0x8474`）；`strings` 找到 7 个 `PowerUp*` 键名字符串（`.rodata.str1.4` 内偏移）；`.rel.text` 里 R_MIPS_HI16 重定位指向这些符号，定位到 7 个块在函数内的起始地址：0xc4154、0xc4298、0xc4584、0xc4870、0xc4b5c、0xc4e48、0xc5134。

**核心证据：7 个块的基址计算指令逐字节相同。** 每个块开头都是同一对指令（`lui $s3, imm` + `addu $dest, $s0, $s3`），原始机器码完全一致：

| 块 | lui 地址 | lui 原始机器码 | lui 指令 | addu 地址 |
|---|---|---|---|---|
| PowerUpCckOfdm | 0xc4168 | `0x3c130024` | `lui $s3, 0x24` | 0xc416c |
| PowerUpHT20 | 0xc429c | `0x3c130024` | `lui $s3, 0x24` | 0xc42a0 |
| PowerUpHT40 | 0xc4588 | `0x3c130024` | `lui $s3, 0x24` | 0xc458c |
| PowerUpVHT20 | 0xc4874 | `0x3c130024` | `lui $s3, 0x24` | 0xc4878 |
| PowerUpVHT40 | 0xc4b60 | `0x3c130024` | `lui $s3, 0x24` | 0xc4b64 |
| PowerUpVHT80 | 0xc4e4c | `0x3c130024` | `lui $s3, 0x24` | 0xc4e50 |
| PowerUpVHT160 | 0xc5138 | `0x3c130024` | `lui $s3, 0x24` | 0xc513c |

几点说明为什么这是直接证据而不是巧合：

- `lui $s3, 0x24` 的机器码 `0x3c130024` 分解：opcode `0x3c`（lui）+ rt=19（$s3）+ 立即数 `0x0024`。7 条指令的原始 4 字节**逐字节相同**，不是“值碰巧一样”，是同一条指令被复制粘贴了 7 次。
- 这些 `lui` 指令上**没有重定位**（查 `.rel.text` 确认），说明 `0x24` 是字面立即数，不是符号引用——基址偏移就是硬编码的 `0x240000`（0x24 << 16）。
- 正确代码里，7 个块应分别指向 7 个不同数组（`cPowerUpCckOfdm`、`cPowerUpHt20`、`cPowerUpHt40`、`cPowerUpVht20`、`cPowerUpVht40`、`cPowerUpVht80`、`cPowerUpVht160`），它们的基址偏移各不相同。7 个块用同一个 `0x240000`，证明它们全写进同一个数组。
- 7 个块内的 `sb`（store byte，写 UCHAR 数组元素）也印证了这一点：全部 `sb` 的目标地址都由 `$s0 + 0x240000` 这个基址派生，没有任何一个块使用不同于 `0x24` 的基址偏移。
- 唯一理论上的反例是“7 个数组在结构体里恰好排布在同一地址”，这在 C 语言里不可能（不同名的数组成员必占不同地址）。

**结论：Bug 在 5.0.5.2 里存在，直接证实。不是推断，不是“高度可能”，是反汇编逐字节比对后的直接证据。**

### 第五轮：真机行为验证

反汇编是静态证据，还差一环：在真机上，驱动是不是真的会读到注入的 `PowerUp*` 键？如果驱动根本不读这个键，那 bug 的讨论就是纸上谈兵。

这轮测试有个核心难题：怎么把测试值送进驱动在启动时读取的 `.dat`。逐一排除后找到唯一可行路径：

| 尝试的路径 | 结果 |
|---|---|
| NVRAM 注入 | 不可行。`rc` 只有 `PowerUpenable=%d` 格式串，没有任何 `PowerUp*` 格式串（`strings /sbin/rc` 核实） |
| 驱动重载（rmmod/insmod） | 不可行。已证实重载不重新解析 `.dat`（dmesg 清空后重载，全程无任何 Power/multi_profile/DBDC 行） |
| chattr +i 锁定文件 | 不可行。路由器上无 chattr 二进制 |
| iwpriv 运行时设置 | 不可行。`iwpriv ra0` 无 PowerUp 相关命令；`set PowerUpVHT80=...` 报 Invalid argument |
| **/etc/storage/wlan/AP.dat 注入** | **可行。rc 启动时把 `AP.dat`（2G）与 `AP_5G.dat`（5G）的内容追加到生成的 `.dat` 文件末尾** |

测试值：`PowerUpVHT80=2:2:2:2:2:2:2;2:2:2:2:2:2:2`（小值，避免 EVM/发热风险；29 字符，未超 32 字符截断上限；两段填相同值绕开段顺序陷阱）。

判定标准分两档：

- **一档（键被读到）：** dmesg 出现 `Power Boost (VHT80)`（无条件 printk，键存在即打印）。
- **二档（bug 实锤）：** `[PowerUpVHT80] BANDx: (2)-(2)-...` TRACE 行显示全 0（填了 2 却读到 0，即值进了错误数组）。TRACE 需 Debug 级别，加载前开 Debug 的方法未核实，为已知风险点。

执行结果：

- **注入生效：** 重启后 `PowerUpVHT80` 出现在全部三个 `.dat` 文件（`iNIC_ap.dat`、`RT2860AP.dat` 各 1 行；`DBDC_card0.dat` 合并后 1 行，值为两段拼接，印证合并逻辑与段顺序分析）。
- **一档通过：** dmesg 出现 `Power Boost (VHT80): RTMPSetProfileParameters`，**两次重启均出现**。证明驱动在真机启动时确实读到了注入的 `PowerUpVHT80` 键。
- **二档未能实现：** `[PowerUpVHT80]` TRACE 行始终未出现，即使追加 `DebugFlags=255` 再重启也一样。原因是 `.dat` 解析器对重复键取第一个值：rc 写入的 `DebugFlags=0` 在行 94，追加的 3/255 在行 315/316 被忽略。这是固件架构限制，非证据不足。

**综合判定：** 反汇编（5.0.5.2 直接证据）+ 源码（5.0.3.0、5.0.4.0×2、padavan-4.4）+ 真机读键行为（`Power Boost` 打印）三重证据，bug 存在可下结论；TRACE 数组值未直接观测到，写文章时如实标注这一点。逻辑链是闭合的：驱动确实读到了键（行为证实），而反汇编已证实解析代码会把读到的值写进错误数组——除解析代码外没有第二条路径能处理这个键。

测试后路由器已完全恢复：`AP.dat`、`AP_5G.dat` 按原始内容重写（各 28 字节），逐项 grep 核实清零；重启后 frp SSH（16022）通、网页（18080）通、5G 867 Mb/s、2.4G 300 Mb/s、防火墙 `fw_enable=1`，dmesg 里 `Power Boost` 计数 0。测试中路由器没有变砖，没有失联。

> 插曲：第一次恢复时把 `cp` 还原与 `/sbin/reboot` 写在同一条 SSH 命令里，连接在 cp 执行前被重启打断；且备份在 `/tmp`（tmpfs）中，重启后清空，导致还原失败。纠正后按原始内容重写文件、逐项核实清零，再**单独**发重启命令。教训：还原与重启必须分两条命令做；备份不要放 `/tmp`（tmpfs）。

---

## Bug 机理

### 一句话

7 个 `PowerUp*` 解析块共用同一份复制粘贴模板，只有键名（`"PowerUpVHT80"`）和日志数组名被改对，**赋值目标数组名漏改**。结果：除第一组（CCK/OFDM）外，其余 6 组的解析值全写进 `cPowerUpCckOfdm` 数组；`cPowerUpHt20` / `cPowerUpHt40` / `cPowerUpVht20` / `cPowerUpVht40` / `cPowerUpVht80` / `cPowerUpVht160` 恒为 0（`rtmp_init.c` 里 `os_zero_mem` 初始化为 0）。

### 完整链路

```
.dat 里的 PowerUpVHT80=2:2:2:2:2:2:2;2:2:2:2:2:2:2
        ↓  RTMPGetKeyParameter("PowerUpVHT80", ...) 读到键
        ↓  解析赋值 → 写进 cPowerUpCckOfdm[BANDx][i]   ← 写错，本应是 cPowerUpVht80
        ↓  TRACE 日志打印 cPowerUpVht80[BANDx]         ← 恒为 0（从未被写入）
        ↓  消费点 TxPwrUpCtrl(POWER_UP_CATE_VHT80, cPowerUpVht80[ucBandIdx])
        ↓  读到的 boost 恒为 0 → VHT80 速率无任何功率提升
```

解析顺序是 CCK→HT20→HT40→VHT20→VHT40→VHT80→VHT160，所以最终 `cPowerUpCckOfdm` 里只剩最后解析的 VHT160 的值——**CCK/OFDM 分类读到的是 VHT160 的值（串位）**，HT/VHT 六个分类则什么都读不到。

### 实际影响

- `.dat` 里填 HT/VHT 的 `PowerUp` 值永远不起作用。
- `PowerUpenable=1` 在受影响的版本上基本等于白开：开关打开了，但 boost 数组全是 0。
- 唯一的例外是 CCK/OFDM 分类会读到 VHT160 的值——如果有人同时填了 `PowerUpVHT160`，低速率的功率会被错误地抬高（串位），属于未预期的副作用。
- `cmm_cfg.c` 里还有个 setter（`RTMPSetTxPwrUpCtrl` 一类）会把值拷进正确的分类数组——但那是运行时的 iwpriv 路径，不是 `.dat` 解析路径，与本文的 bug 无关。

### 格式细节（供想自己验证的读者）

- 每频段 7 个数，冒号分隔；DBDC 双频时两频段用 `;` 分隔。
- **段顺序是反的**：解析代码里第 1 段 → BAND1（5G），第 2 段 → BAND0（2.4G），与直觉相反。真机 dmesg（`buf1=5G、buf2=2G`）与代码一致；且与真机 `PowerUpenable` 单值只开 BAND1（`[PowerUpenable] BAND0: 0, BAND1: 1`）的现象吻合。
- **整个值串上限 32 字符**（`RTMPGetKeyParameter(..., 32, ...)`，超长静默截断）。全 0 的 DBDC 写法 `0:0:0:0:0:0:0;0:0:0:0:0:0:0` 共 29 字符刚好放得下；一旦写两位数（如 `10:10:...`）后半段会被截掉。
- 7 个数的速率分组（驱动打印标注）：CCK/OFDM 为 `[0]=1M/2M, [1]=5.5M/11M, [2]=6M/9M, [3]=12M/18M, [4]=24M/36M, [5]=48M, [6]=54M`；HT20/HT40 为 `[0]=MCS0, [1]=MCS32, [2]=MCS1/2, [3]=MCS3/4, [4]=MCS5, [5]=MCS6, [6]=MCS7`；VHT20/40/80/160 为 `[0]=MCS0, [1]=MCS1/2, [2]=MCS3/4, [3]=MCS5/6, [4]=MCS7, [5]=MCS8, [6]=MCS9`。

---

## 影响范围

| 版本 | 来源 | bug 核实 | 证据 |
|---|---|---|---|
| 5.0.3.0 | hanwckf/mt7615 tarball（直接解包源码） | **存在** | `cmm_profile.c` 7035 行；7 块起始 L3753/L3859/L3955/L4050/L4145/L4240/L4336；`cPowerUpCckOfdm` 赋值 56 条，其余 6 个数组各 0 条 |
| 5.0.4.0 | lede mt7615d（Makefile `PKG_VERSION:=5.0.4.0`） | **存在** | `cmm_profile.c` 13506 行；HT20 块 L7543–7724 等 6 块赋值全写 `cPowerUpCckOfdm` |
| 5.0.4.0 | D-Link DIR-2150 GPL 源码（直接解包） | **存在**（第三处独立核实） | `cmm_profile.c` 7361 行；7 块起始 L4024/L4130/L4226/L4321/L4416/L4511/L4607；VHT80 赋值 L4536/L4539/L4549/L4552/L4561/L4564/L4573/L4576 |
| padavan-4.4 分支 | jigood/padavan-4.4（源码） | **存在** | `cmm_profile.c` 13488 行；VHT80 块 L8263–8443，赋值 L8310/L8335/L8359/L8383；VHT160 块 L8448–8627 |
| **5.0.5.2（K2P 真机）** | **真机 `.ko` 反汇编** | **存在（直接证实）** | 7 处 `lui $s3, 0x24`（机器码 `0x3c130024`）逐字节相同；块地址 0xc4154/0xc4298/0xc4584/0xc4870/0xc4b5c/0xc4e48/0xc5134 |
| 5.0.5.4 | 仅 issue #738 的文件名，无下载地址 | 未核实 | — |
| 5.1.0.0 | Netgear WAX206 GPL 链接 404 | 未核实 | — |

四个版本、四个独立来源全部存在同一 bug，说明这是 **MediaTek 参考代码的原生问题**，不是某个 Padavan 移植引入的，横跨多个版本未被修复。

**谁会受影响：** 所有使用这些版本 MT7615 SoftAP 驱动的设备——包括但不限于斐讯 K2P（hiboy Padavan）、D-Link DIR-2150（5.0.4.0）、以及基于 padavan-4.4 / lede mt7615d 的各类 MT7615 机型。只要 `.dat` 里开了 `PowerUpenable=1`，用户以为的“功率提升”实际上没有发生。

**不在本文讨论范围：** OpenWrt 的 mt76 开源驱动是另一套代码路径，不受此 bug 影响（但 mt76 在 K2P 上有自己的 EEPROM 校准问题，2.4G 最高仅 11 dBm、5G 仅 8 dBm，与本文无关）。

---

## 为什么“286M→400M”不是 PowerUpenable 的功劳

研究一开始有个观察：开 `PowerUpenable` 后，40MHz 下的协商速率从 286M 升到 400M。当时以为是 PowerUpenable 立了功。现在可以明确说：**不是**。

1. **`.dat` 里根本没有 `PowerUp*` 键**（第一轮实测）。开关开了，但 boost 数组全是 0，没有任何数值可加。没有输入，就不可能有输出。
2. **即使补上值，bug 也会让值进错数组**（第二、三、四轮证实）。HT/VHT 的值永远到不了 `TxPwrUpCtrl` 消费的数组。
3. **更合理的解释是 EEPROM 改表 / 重启本身的效果。** 同一时期做的另一项改动是把 5G 信道组的 EEPROM 目标功率 +4（按 0.5 dB/步进算相当于 +2 dB），以及驱动重载/重启。功率提升改善了信噪比，让高 MCS 更容易维持，协商速率随之上升。

顺带说一下信号读数的事，因为它同样容易误导人：同一位置测得 -87 dBm（改表前）→ -78 dBm（改表后），改善了 9 dB；但功率只加了约 2 dB（+2 dB ≈ 功率 ×1.58，+9 dB ≈ 功率 ×7.9），单靠功率解释不了 9 dB。同日同位置后测又是 -85 dBm——相对改动前只好了 2 dB，**正好等于 EEPROM 的 +2 dB**。最合理的解读是：-78 dBm 是某次测量条件好时的峰值/波动（多径、朝向、握持、干扰都能让 RSSI 上下跳几 dB 甚至 10 dB 以上），+2 dB 才是真实的功率收益。单次 RSSI 读数不可靠，要多次、多位置取平均。

**教训：** 改动前后只改一个变量、多次测量取中位数；不要把相关性当成因果性；不要把单次最好值当结论。

---

## 复现方法

### A. 源码版复现（5.0.3.0 / 5.0.4.0 / padavan-4.4）

以 5.0.3.0 为例：

```bash
# 1. 下载 tarball（10,879,760 字节）
curl -L -o mt7615-5.0.3.0.tar.xz \
  https://raw.githubusercontent.com/hanwckf/mt7615/master/MT7622_7615_SoftAP_v5.0.3.0_7c0a35_20181106.tar.xz

# 2. 解包（只读，不编译）
tar -xf mt7615-5.0.3.0.tar.xz

# 3. 统计 7 个解析块的赋值目标
grep -n "cPowerUpCckOfdm\[BAND" mt_wifi/embedded/common/cmm_profile.c | wc -l
# 预期：56
grep -n "cPowerUpVht80\[BAND" mt_wifi/embedded/common/cmm_profile.c | wc -l
# 预期：0
grep -n "cPowerUpHt20\[BAND\|cPowerUpHt40\[BAND\|cPowerUpVht20\[BAND\|cPowerUpVht40\[BAND\|cPowerUpVht160\[BAND" \
  mt_wifi/embedded/common/cmm_profile.c | wc -l
# 预期：0
```

padavan-4.4（jigood 分支）同理：

```bash
git clone --depth 1 https://github.com/jigood/padavan-4.4.git
grep -n "cPowerUpCckOfdm" \
  padavan-4.4/trunk/linux-4.4.x/drivers/net/wireless/mediatek/mt7615/embedded/common/cmm_profile.c \
  | head -20
# 预期：VHT80 块（L8263–8443）的赋值行 L8310/L8335/L8359/L8383 全写 cPowerUpCckOfdm
```

### B. 二进制版复现（5.0.5.2，真机 `.ko` 反汇编）

```bash
# 1. 从 K2P 真机拷出驱动（或用本文附带的样本，MD5 见“证据文件”一节）
#    路由器上路径：/lib/modules/3.4.113/kernel/drivers/net/wireless/ralink/mt7615_ap/mt_7615e.ko

# 2. 确认符号
nm mt_7615e.ko | grep RTMPSetProfileParameters
# 预期：0x000c2d04

# 3. 确认 7 个键名字符串
strings -t x mt_7615e.ko | grep PowerUp
# 预期：PowerUpCckOfdm、PowerUpHT20、PowerUpHT40、PowerUpVHT20、
#       PowerUpVHT40、PowerUpVHT80、PowerUpVHT160

# 4. 用 capstone（MIPS32 little-endian）反汇编 0xc4154–0xc5400
#    对照本文“发现过程 · 第四轮”的表：
#    7 处 lui $s3, 0x24（机器码 0x3c130024）逐字节相同
#    块起始地址：0xc4154、0xc4298、0xc4584、0xc4870、0xc4b5c、0xc4e48、0xc5134
```

本文附带的分析脚本（`analyze1.py`、`analyze2.py`）实现了上述定位与反汇编流程，见“证据文件”一节。

### C. 行为版复现（K2P 真机，AP.dat 注入）

> ⚠️ **警告：** 以下操作会修改路由器配置并重启。请先备份，确认有 Breed / 备用固件可救砖再动手。测试值务必用小值，不要填大值（EVM 裕量、发热、法规风险见下文）。

```bash
# 1. 备份（不要放 /tmp，tmpfs 重启后清空！）
cp /etc/storage/wlan/AP.dat /etc/storage/AP.dat.bak
cp /etc/storage/wlan/AP_5G.dat /etc/storage/AP_5G.dat.bak

# 2. 注入测试值（小值 2；29 字符，未超 32 字符截断上限）
echo "PowerUpVHT80=2:2:2:2:2:2:2;2:2:2:2:2:2:2" >> /etc/storage/wlan/AP.dat
echo "PowerUpVHT80=2:2:2:2:2:2:2;2:2:2:2:2:2:2" >> /etc/storage/wlan/AP_5G.dat

# 3. 重启（单独发命令，不要和还原命令写在同一条 SSH 命令里）
reboot

# 4. 重启后核实（一档：键被读到）
dmesg | grep "Power Boost (VHT80)"
# 预期：Power Boost (VHT80): RTMPSetProfileParameters
grep PowerUpVHT80 /etc/Wireless/iNIC/iNIC_ap.dat /etc/Wireless/RT2860/RT2860AP.dat
# 预期：两文件各 1 行

# 5. 恢复（单独发命令）
cp /etc/storage/AP.dat.bak /etc/storage/wlan/AP.dat
cp /etc/storage/AP_5G.dat.bak /etc/storage/wlan/AP_5G.dat
grep -c PowerUpVHT80 /etc/storage/wlan/AP.dat /etc/storage/wlan/AP_5G.dat
# 预期：0，0
reboot
```

**注意：** `[PowerUpVHT80]` TRACE 行无法通过追加 `DebugFlags` 开启——`.dat` 解析器对重复键取第一个值，rc 写入的 `DebugFlags=0`（行 94）在先，追加的值（行 315 之后）会被忽略。这是固件架构限制，不是操作失误。

### D. 不要填大值

没有任何公开来源支持填 6、10 这种大数，理由有三：

- **EVM 裕量只剩 2–3 dB。** Banana Pi 的 MT7615 RF 实测：VHT40 MCS9 的 EVM 指标是 -32 dB，实测 -34~-35 dB，只剩约 2~3 dB 裕量——抬 2 dB 就可能超标，速率自适应跌回低 MCS，信号格数涨了、速度反而掉。
- **发热、烧 PA。** MikroTik 官方 Wiki 警告超默认功率“很可能最终损坏网卡”；实测案例 R52H（标称最大 25 dBm）被设到 30 dBm，工作约 2 分钟后死亡、摸上去很烫。K2P 本身已有“MT7615DN 发高热”的用户反馈，散热余量本来就紧。
- **超法规 EIRP 上限。** 中国工信部 2021 年 129 号文：2.4G EIRP ≤20 dBm、5150~5350MHz ≤23 dBm、5725~5850MHz EIRP ≤33 dBm。K2P 是 2×2，双链合计已 +3 dB，再加天线增益，2.4G 在标称功率下已接近 20 dBm 上限。且 SingleSKU 表才是执行法规上限的机制，PowerUp boost 是否会被 SKU 上限钳制，固件不公开，无法确认——**不能假设“有 SKU 兜底就安全”**。

---

## 未核实项

以下内容在本次研究中**未直接核实**，写文章、做引用时请如实标注，不要把推断写成事实：

| 项目 | 状态 | 说明 |
|---|---|---|
| 5.0.5.4 是否有 bug | 未核实 | 仅 issue #738 的文件名，无下载地址；5.0.5.x tarball 在公开渠道找不到 |
| 5.1.0.0 是否有 bug | 未核实 | Netgear WAX206 GPL 链接 404；且 WAX206 的 5G 是 MT7915，其 GPL 是否含 mt7615 未证实 |
| hiboy 是否给驱动打过补丁 | 未核实 | hiboy 固件源码不公开；但真机反汇编证实 5.0.5.2 里 bug 存在，说明至少这个版本没打补丁 |
| PowerUp 单位（0.5 dB 还是 1 dB） | 未核实 | 驱动源码无任何单位注释、无换算，原样透传给固件；同属 MTK 功率体系，EEPROM/SKU/mt76 用 0.5 dB，SingleSKU 指南用 1 dB——两者针对不同表格，不能互相证明。填 `4` 可能是 +2 dB 也可能是 +4 dB，差一倍。唯一实测办法是固定速率测发射功率变化 |
| TxPower% 到 dB 的换算关系 | 未核实 | 驱动里是固件内部换算，没查到源码依据；只知 100% = 不衰减，不要把“100%”理解成“100 mW”或“最大值 dBm” |
| `[PowerUpVHT80]` TRACE 数组值 | 未直接观测 | 真机行为验证中，DebugFlags 解析取首值导致无法开启 TRACE；逻辑链由“键被读到 + 反汇编”闭合，数组值本身未直接观测到 |
| 32 字符截断在 5.0.5.2 里是否逐字相同 | 未核实 | 引用的是 5.0.3.0 / lede 版 `RTMPGetKeyParameter` 实现 |
| K2P 天线增益与实际 EIRP | 未核实 | 未查到官方值；EIRP 估算（25–27 dBm）为推算值 |
| AP.dat 追加机制的 rc 源码级确认 | 未核实 | 行为上已证实（注入后三个 .dat 文件均出现测试值），未读 rc 反汇编 |
| 5.0.5.2 的 `cPowerUp*` 数组唯一消费点是否只有 `TxPwrUpCtrl` | 未核实 | 除 `ap.c`、`ap_apcli.c`、`cmm_cfg.c` 外未穷举 |

---

## 研究过程中的两处纠正

研究不是一帆风顺的，以下两处是我们在过程中自己发现并纠正的错误，写出来供后来者避坑：

### 纠正 1：`.dat` 布局写错了

- **错误说法（第一轮报告）：** 合并源文件是 `RT2860_2G.dat` / `RT2860_5G.dat`。
- **正确说法（真机 dmesg 实测）：** 合并源文件是 `iNIC_ap.dat`（5G）+ `RT2860AP.dat`（2G），合并后存入 `DBDC_card0.dat`。
- **原因：** 第一轮把 padavan-4.4 分支 `multi_profile.c` 里的布局套用到 K2P 的 5.0.5.2 上了；两个版本的布局不同。

### 纠正 2：“jigood 全仓库无 PowerUp 行”说错了

- **错误说法（第一轮报告）：** Padavan `jigood/padavan-4.4` 全仓库 `grep -r PowerUp` 零命中。
- **正确说法（第二轮实测）：** 该仓库的 `cmm_profile.c` 里含完整 7 块解析代码（VHT80 在 L8263）。第一轮的 grep 结论是错的。
- **原因：** 第一轮的检索方式有误（可能只扫了部分目录或缓存结果），第二轮直接读原始文件后纠正。

---

## 结论

1. **Bug 存在，直接证实。** 5.0.5.2 由真机 `.ko` 反汇编直接证实（7 处 `lui $s3, 0x24` 逐字节相同）；5.0.3.0、5.0.4.0（两处独立来源）、padavan-4.4 由源码逐行核实。四个版本、四个独立来源，同一 bug。
2. **Bug 是 MediaTek 参考代码的原生复制粘贴错误**，不是某个 Padavan 移植引入的。7 个解析块共用同一份模板，只有键名和日志数组名被改对，赋值目标数组名漏改。
3. **实际影响：** `.dat` 里填 HT/VHT 的 `PowerUp` 值永远不起作用；`PowerUpenable=1` 在受影响的版本上基本等于白开；CCK/OFDM 数组最终装的是 VHT160 的值（串位）。
4. **之前“开 PowerUpenable 后 286M→400M”的改善与 PowerUpenable 无关**，应归功于 EEPROM 改表 / 重启。
5. **填值没有用。** 即使把 `PowerUp*` 补进 `.dat`，bug 也会让值进错数组；且 `.dat` 开机由 rc 从 NVRAM 重写，手改不持久。不要再在真机上做填值测试——已证明无效，重复只会得到相同结果。
6. **修复路线（另行评估，未执行）：** 给驱动打补丁重编固件（改 `cmm_profile.c` 里 6 处数组名，需验证编译环境）；或改走 SingleSKU / EEPROM 路线（各有上限与风险）。本文只负责发现与证实，不提供修复补丁。

---

## 证据文件

以下文件随本文一并发布，路径为本仓库内的相对路径。`.ko` 与 `.asm` 文件较大，请勿直接贴进 README 正文，以文件形式提供。

| 文件 | 大小 | MD5 | 说明 |
|---|---|---|---|
| `evidence/mt_7615e.ko` | 4,149,472 字节 | `88fd16dab1a3890879beebdb7629ed86` | K2P 真机拷出的驱动，5.0.5.2，ELF 32-bit MIPS LSB，not stripped |
| `evidence/powerup_blocks.asm` | 30,839 字节 | `a3e44c8ae3c6822d0accfcb697c5df9b` | 7 个 PowerUp 解析块完整反汇编（0xc4154–0xc5400） |
| `evidence/RTMPSetProfileParameters.asm` | 217,207 字节 | `2702e915249ad8b3af7da2a2b47f7cdb` | `RTMPSetProfileParameters` 函数完整反汇编 |
| `evidence/analyze1.py` | 5,190 字节 | `61877f149b52d0f480001434a603c76b` | 分析脚本：定位字符串、重定位、反汇编（第一版） |
| `evidence/analyze2.py` | 3,439 字节 | `cd0a973f7429dffa484f96421d9a0ffd` | 分析脚本（第二版） |

原始研究报告（四轮完整记录，含更多行号、链接与未核实项清单）：

| 文件 | 说明 |
|---|---|
| `research/mt7615-powerup-bug-report-20261207.md` | 第二轮：源码核实（两棵树）+ K2P 真机 `.dat` 布局 |
| `research/mt7615-powerup-505-verification-20261207.md` | 第三轮：5.0.5.x 寻访 + 5.0.3.0 / 5.0.4.0 直接核实 |
| `research/mt7615-powerup-5052-disassembly-20261207.md` | 第四轮：5.0.5.2 反汇编实锤 |
| `research/mt7615-powerup-behavioral-test-20261207.md` | 第五轮：真机行为验证（AP.dat 注入） |

> 注：本仓库未附带 D-Link DIR-2150 GPL 包（804MB，已核实后删除）。如需复现 5.0.4.0 的验证，可从 D-Link 官方 GPL 页面获取 `DIR2150_A1_V1.01B04_GPLCode_20201211.tar.gz`（SHA256：`779ab42e65dc141bc6f07eca435d3980cbf64ed75a9b7eddf5e6227f50ceb40d`），包内路径为 `DIR2150_GPL_Release/package/mtk/drivers/mt7615/sources/mt_wifi/embedded/common/cmm_profile.c`。

---

## 参考资料

- MediaTek《MT7615D Preliminary Datasheet》v1.0（2016-05-04），Table 3-7（2.4GHz TX）与 Table 3-9（5GHz TX）
- MediaTek《MT7615 EEPROM Content Programming Guide》v1.3（2016-01-06）
- MediaTek《MT7615 Single SKU and BF TxPower Backoff User Guide》（2016-09-26）
- 5.0.3.0 tarball：https://raw.githubusercontent.com/hanwckf/mt7615/master/MT7622_7615_SoftAP_v5.0.3.0_7c0a35_20181106.tar.xz
- jigood/padavan-4.4 `cmm_profile.c`：https://raw.githubusercontent.com/jigood/padavan-4.4/master/trunk/linux-4.4.x/drivers/net/wireless/mediatek/mt7615/embedded/common/cmm_profile.c
- coolsnowwolf/lede mt7615d `cmm_profile.c`：https://raw.githubusercontent.com/coolsnowwolf/lede/master/package/lean/mt/drivers/mt7615d/src/mt_wifi/embedded/common/cmm_profile.c
- D-Link DIR-2150 GPL：https://dlink-gpl.s3.amazonaws.com/GPL2000220/DIR2150_A1_V1.01B04_GPLCode_20201211.tar.gz
- hanwckf/rt-n56u issue #738（5.0.5.4 文件名的唯一出处）：https://github.com/hanwckf/rt-n56u/issues/738
- 中国工信部 2021 年第 129 号文（2.4G / 5G 发射功率限值）

---

## 声明

- 本研究为独立研究，与 MediaTek、斐讯、hiboy、Padavan、D-Link、Netgear 无任何关联。
- 文中“未核实”“推断”等标注请勿忽略；引用结论时请同时引用其证据来源与置信度。
- 修改路由器固件、EEPROM、驱动配置有风险（包括但不限于变砖、过热、超法规发射功率）。本文只负责发现与证实，不提供修复补丁，不建议读者在无备份、无救砖手段的情况下复现真机测试。
- 欢迎纠错与补充证据：如有 5.0.5.4 / 5.1.0.0 的源码或反汇编证据，或能直接观测 `[PowerUpVHT80]` TRACE 数组值的方法，请提 issue 或 PR。
