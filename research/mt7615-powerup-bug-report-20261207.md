# MT7615 PowerUpenable 核实报告（第二轮）

日期：2026-12-07
背景：K2P（hiboy Padavan）上 PowerUpenable 开了但不起作用。第一轮已确认 .dat 里没有 PowerUp* 数值；本轮核实驱动源码里是否存在复制粘贴 bug，以及 K2P 真机的 .dat 布局。
原则：只做调研，不改路由器配置。给不出结论的地方明确标“未核实”。

---

## 核心结论

1. **Bug 在两棵独立的驱动树里亲自核实存在**（jigood/padavan-4.4 和 coolsnowwolf/lede mt7615d），代码逐行一致，属 MediaTek 参考代码的原生 bug，不是某个 Padavan 移植引入的。
2. **K2P 真机运行驱动 5.0.5.2**（dmesg 实测），其源码不在 hanwckf 公开仓库里（rt-n56u 仓库不含驱动源码；mt7615 仓库只有 5.0.3.0/5.0.4.0 tarball）。**5.0.5.2 是否有 bug：未直接核实**，但同源代码三棵树全有，高度可能存在。
3. **上轮报告的 .dat 布局说法对这台 K2P 是错的**：5.0.5.2 的合并源文件是 `iNIC_ap.dat`（5G）+ `RT2860AP.dat`（2G），不是 `RT2860_2G.dat` / `RT2860_5G.dat`；`/etc/storage/wlan/` 下的两个 .dat 只是 28 字节空壳。
4. **.dat 由 rc 在每次开机时从 NVRAM 重新生成**（mtime=开机时间；`strings /sbin/rc` 含两个路径），手改不持久。
5. 当前 .dat 里只有 `PowerUpenable=1`（单值），驱动日志显示 `BAND0: 0, BAND1: 1`——单值只开了 5G。

---

## 一、事实

### 1. Bug 的逐行核实（本轮亲自验证）

**（a）jigood/padavan-4.4（GitHub master）**
文件：`trunk/linux-4.4.x/drivers/net/wireless/mediatek/mt7615/embedded/common/cmm_profile.c`（13488 行）
链接：https://raw.githubusercontent.com/jigood/padavan-4.4/master/trunk/linux-4.4.x/drivers/net/wireless/mediatek/mt7615/embedded/common/cmm_profile.c

- PowerUpVHT80 块 L8263–8443：解析赋值在 L8310（BAND1）、L8335（BAND0）、L8359、L8383，全部写 `pAd->CommonCfg.cPowerUpCckOfdm[...][i]`；TRACE 日志 L8398–8412 打印 `cPowerUpVht80`（从未被写入，恒为 0）。
- PowerUpVHT160 块 L8448–8627：赋值 L8495/L8520/L8544/L8568 写 `cPowerUpCckOfdm`；日志 L8583 打印 `cPowerUpVht160`。

**（b）coolsnowwolf/lede mt7615d（GitHub master）**
文件：`package/lean/mt/drivers/mt7615d/src/mt_wifi/embedded/common/cmm_profile.c`（13506 行）
链接：https://raw.githubusercontent.com/coolsnowwolf/lede/master/package/lean/mt/drivers/mt7615d/src/mt_wifi/embedded/common/cmm_profile.c

- PowerUpHT20 块 L7543–7724：赋值 L7590/L7615/L7639/L7665 写 `cPowerUpCckOfdm`；日志 L7680 打印 `cPowerUpHt20`。
- PowerUpHT40 块 L7729–7908：赋值 L7776/L7801/L7825/L7849 写 `cPowerUpCckOfdm`；日志 L7864 打印 `cPowerUpHt40`。
- PowerUpVHT20 块 L7913–8092：赋值 L7960/L7985/L8009/L8033 写 `cPowerUpCckOfdm`；日志 L8048 打印 `cPowerUpVht20`。
- PowerUpVHT40 块 L8097–：赋值 L8144/L8169…写 `cPowerUpCckOfdm`；日志打印 `cPowerUpVht40`。
- PowerUpVHT80 块 L8279–8461：赋值 L8328/L8353/L8377/L8401 写 `cPowerUpCckOfdm`；日志 L8416 打印 `cPowerUpVht80`。
- PowerUpVHT160 块 L8464–8645：赋值 L8513/L8538/L8562/L8586 写 `cPowerUpCckOfdm`；日志 L8599 打印 `cPowerUpVht160`。
- 消费点（grep.app 代码搜索）：`ap.c` L972 `TxPwrUpCtrl(pAd, ucBandIdx, POWER_UP_CATE_VHT80, pAd->CommonCfg.cPowerUpVht80[ucBandIdx])`；`cmm_cfg.c` L5904 `case POWER_UP_CATE_VHT80: os_move_mem(pAd->CommonCfg.cPowerUpVht80[ucBandIdx], cPwrUpValue, ...)`；`rtmp_init.c` L968 `os_zero_mem(pAd->CommonCfg.cPowerUpVht80, ...)`（数组初始化为 0）；`rtmp.h` L2448–2450 数组声明。

**（c）scjtqs/padavan-4.4（GitLab，commit 62a763e）**
上轮已核实 bug；本轮复核时 `gitlab.mobyds.com` 原始文件链接重定向到登录页，未能独立复核。引用上轮结论。

**Bug 机理**：7 个解析块共用同一份复制粘贴模板，只有键名（`"PowerUpVHT80"`）和日志数组名被改对，赋值目标数组名漏改。解析顺序 CCK→HT20→HT40→VHT20→VHT40→VHT80→VHT160，最终 `cPowerUpCckOfdm` 里只剩最后解析的 VHT160 的值；`cPowerUpHt20` / `cPowerUpHt40` / `cPowerUpVht20` / `cPowerUpVht40` / `cPowerUpVht80` / `cPowerUpVht160` 恒为 0。而消费点（`TxPwrUpCtrl`）读的是各分类数组，所以 .dat 里填 HT/VHT 的值永远不起作用；CCK/OFDM 分类读到的是 VHT160 的值（串位）。

### 2. K2P 真机身份（实测，2026-12-07）

- 内核：`Linux K2P 3.4.113 #1 SMP Tue Mar 3 12:04:23 CST 2026`，构建者 `root@hiboy-VirtualBox`，gcc 4.4.7（`uname -a` / `/proc/version`）。
- 驱动：`AP Driver version-5.0.5.2`（dmesg），模块名 `mt_7615e`（`/proc/modules`，2.8MB）。
- 固件 lineage：hanwckf rt-n56u（内核 3.4）+ hiboy 构建。

### 3. 5.0.5.2 源码去向（未找到）

- hanwckf/rt-n56u 仓库：trunk 下有 `linux-3.4.x`，但驱动源码不在仓库内（按 MediaTek 路径猜测的 raw URL 返回 404；该仓库以外部 tarball 形式引入驱动）。
- hanwckf/mt7615 仓库完整清单（GitHub API 实测）：只有 `MT7615_LinuxAP_V4.4.1.2_20170514`、`MT7615_LinuxAP_V4.4.2.1_20170829`（目录+tarball）和 `MT7622_7615_SoftAP_5.0.4.0_bb5ba3_20190503.tar.xz`、`MT7622_7615_SoftAP_v5.0.3.0_7c0a35_20181106.tar.xz`；**没有 5.0.5.x**。
- issue #738 提到过 5.0.5.4 tarball（`MT7622_7615_SoftAP_5.0.5.4_57a62f_20200814.tar.xz`），但未定位到公开下载地址。
- 结论：5.0.5.2 源码未在公开渠道定位到。**bug 是否存在于 5.0.5.2：未直接核实。**

### 4. K2P 真机 .dat 布局（实测，纠正上轮）

- 合并源文件（dmesg 原话）：
  - `multi_profile_check: DEFAULT_5G_PROFILE is enable, buf1 is 5G profile, buf2 is 2G profile`
  - `multi_profile_check: buf1: /etc/Wireless/iNIC/iNIC_ap.dat`
  - `multi_profile_check: buf2: /etc/Wireless/RT2860/RT2860AP.dat`
  - `multi-profile merge success, en:1,pf1_num:2,pf2_num:2,total:4`
  - `Open file "/etc/Wireless/RT2860/DBDC_card0.dat" to store DBDC cfg!`
- `/etc/Wireless/RT2860/` 下只有 `DBDC_card0.dat`（5431B）和 `RT2860AP.dat`（4439B）；**没有 `RT2860_2G.dat` / `RT2860_5G.dat`**。
- `/etc/Wireless/iNIC/` 下只有 `iNIC_ap.dat`（4607B）。
- `/etc/storage/wlan/AP.dat`、`AP_5G.dat` 各 28 字节，内容仅 `# Custom user AP conf file`——空壳，不是配置源。
- 三个 .dat 的 PowerUpenable 行均为单值 `PowerUpenable=1`（合并文件 L14，两源文件各 L24），无任何 PowerUp* 键。
- 三个 .dat 的 mtime 均为最后一次开机时间（Dec 7 18:44）；`strings /sbin/rc` 包含 `/etc/Wireless/iNIC/iNIC_ap.dat` 与 `/etc/Wireless/RT2860/RT2860AP.dat` 两个路径；.dat 内容（CountryCode=AU、SSID、Channel、TxPower=100）与运行配置一致。结论：**.dat 由 rc 在开机时从 NVRAM 生成，手改不持久**。
- 驱动日志：`[PowerUpenable] BAND0: 0, BAND1: 1`——单值 "1" 只开了 BAND1（5G）。与 lede/jigood 代码中“第 1 段→BAND1，第 2 段→BAND0”的解析顺序一致。
- dmesg 中无任何 "Power Boost" 行、无任何 "[PowerUp*]" 行（与 .dat 里无 PowerUp 键一致）。
- SKU 表：`/etc_ro/Wireless/SingleSKU_mt7615e-sku.dat`（65 行）与 `-bf` 版；2.4G Ch1 行数值多为 8–20（偏低，与上轮一致）。
- EEPROM：`/etc_ro/Wireless/mt7615e.eeprom.bin`（dmesg 里说的 `/etc_ro/wlan/MT7615E_EEPROM1.bin` 路径实际不存在，属陈旧默认字符串）；`/etc_ro/Wireless/` 下还有 `l1profile.dat`。
- 段顺序再确认：dmesg "buf1=5G、buf2=2G" + 代码 `ptmpStr[0]→BAND1`、`ptmpStr[1]→BAND0`，一致。

### 5. 正确填值方法（假设 bug 不存在的前提下，仅作研究结论）

- 文件：往**两个源文件**（`/etc/Wireless/iNIC/iNIC_ap.dat` 与 `/etc/Wireless/RT2860/RT2860AP.dat`）里各补 7 行 PowerUp* 键；不要只改合并生成的 `DBDC_card0.dat`（驱动加载时重写）。
- 格式：`PowerUpVHT80=<5G 的 7 个值>;<2.4G 的 7 个值>`，每段 7 个冒号分隔整数；第 1 段→BAND1（5G），第 2 段→BAND0（2.4G）；整个值串上限 32 字符（`RTMPGetKeyParameter` 上限，超长静默截断；全 0 写法占 29 字符）。
- 数值：公开渠道无任何非零实例、无官方推荐值。仅作推断的试验起点：低速组 2~3、高速组（MCS7~9）0~1；单位未证实（0.5dB 或 1dB，填 4 可能是 +2dB 也可能是 +4dB）。
- 持久化难题：.dat 开机由 rc 重写，手改重启即丢；要持久需改 rc/ralink.c 生成逻辑（需重编固件）或在开机脚本里于驱动加载前补写（时序未验证）。
- 生效与验证：.dat 只在驱动初始化时读一次，需重启路由（或 rmmod/insmod mt_7615e）；验证看 dmesg 是否出现 `Power Boost (VHT80): ...`（无条件 printk，键存在即打印）；TRACE 行 `[PowerUpVHT80] BAND0: (x)-...` 需 Debug 级别，启动时已打过、事后开 Debug 看不到——而这行正是 bug 检测器：若填了非零值它仍全 0，即 bug 存在。
- 前提：以上仅在“bug 不存在”时成立。鉴于三棵同源树都有 bug，填值很可能无效；应先做 bug 验证（见下一步）。

---

## 二、证据（链接+行号）

- jigood/padavan-4.4 cmm_profile.c（raw）：https://raw.githubusercontent.com/jigood/padavan-4.4/master/trunk/linux-4.4.x/drivers/net/wireless/mediatek/mt7615/embedded/common/cmm_profile.c —— VHT80 块 L8263–8443（赋值 L8310/L8335/L8359/L8383 写 cPowerUpCckOfdm；日志 L8398–8412 打印 cPowerUpVht80）；VHT160 块 L8448–8627（赋值 L8495/L8520/L8544/L8568；日志 L8583 打印 cPowerUpVht160）。
- coolsnowwolf/lede mt7615d cmm_profile.c（raw）：https://raw.githubusercontent.com/coolsnowwolf/lede/master/package/lean/mt/drivers/mt7615d/src/mt_wifi/embedded/common/cmm_profile.c —— HT20 块 L7543–7724（赋值 L7590/L7615/L7639/L7665；日志 L7680）；HT40 块 L7729–7908（赋值 L7776/L7801/L7825/L7849）；VHT20 块 L7913–8092（赋值 L7960/L7985/L8009/L8033）；VHT40 块 L8097–（赋值 L8144/L8169…）；VHT80 块 L8279–8461（赋值 L8328/L8353/L8377/L8401；日志 L8416）；VHT160 块 L8464–8645（赋值 L8513/L8538/L8562/L8586；日志 L8599）。
- grep.app `cPowerUpVht80` 搜索：消费点 ap.c `TxPwrUpCtrl(...POWER_UP_CATE_VHT80, cPowerUpVht80...)`；cmm_cfg.c `case POWER_UP_CATE_VHT80: os_move_mem(cPowerUpVht80...)`；rtmp_init.c `os_zero_mem(cPowerUpVht80...)`；rtmp.h 数组声明。
- hanwckf/mt7615 仓库清单（GitHub API）：仅含 V4.4.1.2、V4.4.2.1、5.0.3.0、5.0.4.0；无 5.0.5.x。
- hanwckf/rt-n56u issue #738：提到 5.0.5.4 tarball 文件名。
- 真机 dmesg（2026-12-07 实测）：`AP Driver version-5.0.5.2`；multi_profile_check 三行；`[PowerUpenable] BAND0: 0, BAND1: 1`；无 Power Boost / PowerUp 行。

---

## 三、各来源差异

1. **.dat 布局**：padavan-4.4 的 multi_profile.c 称源文件为 RT2860_2G.dat / RT2860_5G.dat；K2P 5.0.5.2 真机 dmesg 证明源文件是 iNIC_ap.dat + RT2860AP.dat。上轮报告把 4.4 分支的布局套用到 K2P 上，是错的，已纠正。
2. **jigood/padavan-4.4 是否含 PowerUp 代码**：上轮称“全仓库无 PowerUp 行”；本轮实测该文件含完整 7 块解析代码（VHT80 在 L8263）。上轮说法错误，已纠正。
3. **scjtqs/padavan-4.4 commit 62a763e**：上轮已核实 bug；本轮因 GitLab 需登录未能复核，引用上轮结论。
4. **驱动版本**：此前按 Enshan 帖推测 5.0.4.0；真机实测为 5.0.5.2。5.0.5.2 源码未在公开渠道定位。
5. **/etc/storage/wlan/ 的 .dat**：上轮曾列为可能位置；真机实测为 28 字节空壳，仅含注释行。
6. **EEPROM 路径**：dmesg 称 /etc_ro/wlan/MT7615E_EEPROM1.bin；真机实测该目录不存在，实际文件为 /etc_ro/Wireless/mt7615e.eeprom.bin。
7. **段顺序**：各来源一致（第 1 段→BAND1/5G，第 2 段→BAND0/2.4G）；真机日志（buf1=5G、buf2=2G）与代码一致；且与真机 PowerUpenable 单值只开 BAND1 的现象吻合。

---

## 四、判断

1. Bug 是 MediaTek 参考代码的原生问题：三棵独立的树（scjtqs padavan-4.4、jigood padavan-4.4、lede mt7615d）里同一段解析代码逐行一致，均为复制粘贴错误。不是某个 Padavan 移植引入的。
2. Bug 的影响：.dat 里填 HT/VHT 的 PowerUp 值永远进不了对应的数组；cPowerUpHt20 / cPowerUpHt40 / cPowerUpVht20 / cPowerUpVht40 / cPowerUpVht80 / cPowerUpVht160 恒为 0；TxPwrUpCtrl 消费的就是这些数组，所以 PowerUp 功能对 HT/VHT 速率基本失效；CCK/OFDM 数组最终装的是 VHT160 的值（串位）。
3. 5.0.5.2 是否有 bug：**未直接核实**，但高度可能。理由：同源代码、三棵树全有；5.0.5.2 与 5.0.4.0 / 4.4 分支同属 MediaTek SoftAP 参考代码；解析代码在各版本间几乎逐字相同。直接核实只剩两条路：解开 5.0.5.x tarball 读源码，或在真机上填值+重启看 TRACE 日志（会改配置，需用户批准）。
4. 当前 K2P 上 PowerUpenable 不起作用有两个并存的原因：(a) .dat 里根本没有 PowerUp* 键（数组全 0）；(b) 即使补上，bug 也会让值进错数组。之前“开 PowerUpenable 后 286M→400M”的改善应归功于 EEPROM 改表/重启，不是 PowerUpenable。
5. 上轮“填值方法”的两处前提已变：文件路径应为 iNIC_ap.dat + RT2860AP.dat（不是 RT2860_2G/5G.dat）；且 .dat 开机重写，手改不持久，持久化需另想办法（改 rc 生成逻辑或开机钩子+驱动重载，时序未验证）。

---

## 五、建议的下一步

1. **（首选，零风险）解开 5.0.5.4 或 5.0.5.2 的驱动 tarball 读 cmm_profile.c**：先定位 tarball 公开下载地址（issue #738 只给了文件名）；下载后解包只读源码、不编译安装。若确认 bug 存在，则“填值”路线彻底关闭。
   - 注意：下载+解包外部代码包需用户明确批准（执行风险检查要求），请父代理向用户确认后再动手。
2. **（次选，需改配置，需用户批准）在真机上做 bug 行为验证**：备份两源 .dat → 各补一行小值 PowerUpVHT80（如 `2:2:2:2:2:2:2;2:2:2:2:2:2:2`，注意 32 字符上限与段顺序）→ 重启 → 查 dmesg 是否出现 `Power Boost (VHT80)` 行（证明键被读到）→ 想办法在驱动加载前开 Debug 看 `[PowerUpVHT80]` TRACE 行是否全 0（全 0 即 bug 实锤）。验证完恢复备份。
3. **若 bug 实锤**：填值路线关闭；开源分享的重点改为“bug 发现与复现”（附三棵树的行号证据+真机日志），并评估修复路线（给驱动打补丁重编固件——工作量大，需另行评估；或改走 SingleSKU/EEPROM 路线，但各有上限与风险）。
4. **若 bug 不存在（小概率）**：按第 5 节的填值方法试验，从最小值起步、单变量对比，并解决 .dat 持久化问题。
5. **开源素材已齐**：真机 dmesg、.dat 实测、两棵树逐行代码证据均已固定，可复现。建议把本报告存档为开源文章的底稿。

---

## 六、本次未核实项

- 5.0.5.2 的 cmm_profile.c 是否有 bug（源码未定位到）。
- hiboy 是否在其固件里给驱动打过补丁（hiboy 固件源码不公开）。
- scjtqs/padavan-4.4 commit 62a763e 的 bug（本轮因 GitLab 登录墙未能复核，引用上轮）。
- 32 字符截断在 5.0.5.2 的 RTMPGetKeyParameter 里是否逐字相同（引用的是 lede/jigood 版实现）。
- PowerUp 单位（0.5dB 还是 1dB）；TxPower% 到 dB 的换算；POWER_UP_CATEGORY_RATE_NUM 的宏定义值。
- .dat 持久化的具体实现（rc/ralink.c 如何生成 .dat；开机钩子+驱动重载的时序是否可行）。
- cPowerUp* 数组的唯一消费点是否只有 TxPwrUpCtrl（除 ap.c、ap_apcli.c、cmm_cfg.c 外未穷举）。
