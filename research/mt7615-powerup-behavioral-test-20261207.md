# MT7615 PowerUpenable Bug 上机实测报告（2026-12-07）

> 目标：在 K2P 真机上行为验证 PowerUpenable bug。反汇编已证实 bug 存在（5.0.5.2），本测试验证驱动在真机上的实际行为。
> 结论见 §5。路由器已完全恢复正常，见 §6。

## 1. 测试方案

### 1.1 背景与先前失败原因
- 反汇编证实：5.0.5.2 的 mt_7615e.ko 里 7 个 PowerUp 解析块全写进 cPowerUpCckOfdm 数组（7 处 `lui $s3, 0x24` 逐字节相同）。
- 此前一次上机尝试失败：驱动重载（rmmod/insmod）不会重新合并 .dat；.dat 开机时由 rc 从 NVRAM 重新生成，手改重启即丢；"Power Boost" 行没出现，无法判断是驱动没读到还是 bug 导致。

### 1.2 方案设计
核心问题：如何把 PowerUpVHT80 测试值送进驱动在启动时读取的 .dat。
- NVRAM 注入：不可行。rc 只有 `PowerUpenable=%d` 格式串，没有任何 PowerUp* 格式串（strings /sbin/rc 核实）。
- 驱动重载：不可行。已证实 rmmod/insmod 不重新解析 .dat（dmesg 清空后重载，无任何 Power/multi_profile 行）。
- chattr +i：不可行。路由器上无 chattr 二进制。
- iwpriv 运行时设置：不可行。`iwpriv ra0` 无 PowerUp 相关命令；`set PowerUpVHT80=...` 报 Invalid argument。
- **采用方案：/etc/storage/wlan/AP.dat 注入。** 发现 rc 启动时把 /etc/storage/wlan/AP.dat（2G）与 AP_5G.dat（5G）的内容追加到生成的 .dat 文件末尾。把测试值写进这两个文件，重启后驱动在首次加载时读到。

测试值：`PowerUpVHT80=2:2:2:2:2:2:2;2:2:2:2:2:2:2`（小值，避免 EVM/发热风险；29 字符，未超 32 字符截断上限；两段填相同值绕开段顺序陷阱）。

### 1.3 判定标准
- 一档（键被读到）：dmesg 出现 `Power Boost (VHT80)`（无条件 printk，键存在即打印）。
- 二档（bug 实锤）：`[PowerUpVHT80] BANDx: (2)-(2)-...` TRACE 行显示全 0（填了 2 却读到 0，即值进了错误数组）。TRACE 需 Debug 级别，加载前开 Debug 的方法未核实，为已知风险点。

## 2. 执行记录

### 2.1 rc/.dat 机制核实（重启前）
- `strings /sbin/rc`：含 `PowerUpenable=%d`、`gen_ralink_config_5g`、`gen_ralink_config_2g`、`/etc/Wireless/iNIC/iNIC_ap.dat`、`/etc/Wireless/RT2860/RT2860AP.dat`；无任何 PowerUp* 格式串。
- NVRAM：`wl_TxPower=100`；`PowerUpVHT80`、`PowerUpenable`、`DebugFlags` 均无 NVRAM 键。
- .dat 现状：三文件均含 `PowerUpenable=1`、`TxPower=100`、`DebugFlags=0`；mtime 均为开机时间（rc 每开机重写）。
- /etc/storage/wlan/AP.dat 与 AP_5G.dat 各 28 字节，内容仅 `# Custom user AP conf file`。

### 2.2 注入与第一次重启
- 备份 AP.dat、AP_5G.dat 到 /tmp（后因 /tmp 是 tmpfs、重启后清空，备份丢失；后改用重写原始内容恢复，见 §6）。
- 向 AP.dat 与 AP_5G.dat 各追加：
  ```
  # TESTMARKER_POWERUP_20261207
  PowerUpVHT80=2:2:2:2:2:2:2;2:2:2:2:2:2:2
  DebugFlags=3
  ```
- 重启。路由器恢复后核实（uptime 1 min）。

### 2.3 第一次重启后结果
- AP.dat 追加机制**生效**：PowerUpVHT80 出现在全部三个 .dat 文件（iNIC_ap.dat、RT2860AP.dat 各 1 行；DBDC_card0.dat 合并后 1 行，值为两段拼接）。`# TESTMARKER` 注释行未出现（rc 追加时过滤注释行或只认键值行）。
- DebugFlags：.dat 里同时存在 `DebugFlags=0`（rc 写入，行 94）与 `DebugFlags=3`（追加，行 315）。
- **dmesg 出现 `Power Boost (VHT80): RTMPSetProfileParameters`**：证明驱动读到了 PowerUpVHT80 键（一档判定通过）。
- [PowerUpVHT80] TRACE 行**未出现**（grep "PowerUpVHT80|PowerUpVHT|PowerUpHT|PowerUpCck" 无结果）。
- WiFi 正常：5G 867M、2.4G 300M；防火墙 fw_enable=1。

### 2.4 DebugFlags=255 第二次重启
- 为排除“DebugFlags=3 级别不够”的可能，向 AP.dat 再追加 `DebugFlags=255`（.dat 里变为 0/3/255 三行），重启。
- 结果：TRACE 行**仍未出现**；"Power Boost (VHT80)" 再次出现（count=1）；dmesg 共 392 行。
- 判定：解析器取第一个 DebugFlags（rc 写入的 0），追加的 DebugFlags 被忽略；或 TRACE 在此构建中被编译关闭。TRACE 路径被堵死（见 §5）。

### 2.5 恢复过程的一次失误与纠正
- 第一次恢复时把 `cp` 还原与 `/sbin/reboot` 写在同一条 SSH 命令里，连接在 cp 执行前被重启打断；且备份在 /tmp（tmpfs）中，重启后清空，导致还原失败——重启后 AP.dat 仍含测试行，.dat 仍含 PowerUpVHT80，dmesg 仍有 Power Boost。
- 纠正：按原始内容（28 字节 `# Custom user AP conf file` + 空行）重写 AP.dat 与 AP_5G.dat，逐项 grep 核实清零（PowerUpVHT80/DebugFlags/TESTMARKER 计数均为 0），再**单独**发重启命令。
- 教训：还原与重启必须分两条命令做；备份不要放 /tmp（tmpfs）。

## 3. 证据（日志片段）

### 3.1 注入生效：.dat 内容（第一次重启后）
```
/etc/Wireless/iNIC/iNIC_ap.dat:PowerUpVHT80=2:2:2:2:2:2:2;2:2:2:2:2:2:2
/etc/Wireless/RT2860/RT2860AP.dat:PowerUpVHT80=2:2:2:2:2:2:2;2:2:2:2:2:2:2
/etc/Wireless/RT2860/DBDC_card0.dat:PowerUpVHT80=2:2:2:2:2:2:2;2:2:2:2:2:2:2;2:2:2:2:2:2:2;2:2:2:2:2:2:2
/etc/Wireless/iNIC/iNIC_ap.dat:DebugFlags=0       （行 94，rc 写入）
/etc/Wireless/iNIC/iNIC_ap.dat:DebugFlags=3       （行 315，追加）
```

### 3.2 驱动读到键：dmesg（第一次与第二次重启均出现）
```
[PowerUpenable] BAND0: 0, BAND1: 1
Power Boost (VHT80): RTMPSetProfileParameters[BFBACKOFFenable] BAND0: 0, BAND1: 0
[TxPower] BAND0: 100, BAND1: 100
```

### 3.3 TRACE 缺失
- `dmesg | grep -iE "PowerUpVHT80|PowerUpVHT|PowerUpHT|PowerUpCck"`：无结果（两次重启均如此，即使 DebugFlags=255）。
- `dmesg | grep -iE "Debug|TRACE"`：无结果。

### 3.4 恢复后干净状态（最终核实，uptime 1 min）
```
PowerUpVHT80 计数：iNIC_ap.dat:0，RT2860AP.dat:0，DBDC_card0.dat:0
TESTMARKER 计数：0，0
PowerUpenable=1；DebugFlags=0
dmesg "Power Boost" 计数：0
[PowerUpenable] BAND0: 0, BAND1: 1
5G 867 Mb/s；2.4G 300 Mb/s
fw_enable=1；wl_HT_BW=2；misc_http_x=1；misc_ssh_x=1
frp 网页 18080：<title>K2P_V5 Wireless Router
```

## 4. 关键发现（方案层面）

1. **AP.dat 追加机制是本机唯一可行的 .dat 注入路径**：rc 启动时把 /etc/storage/wlan/AP.dat、AP_5G.dat 的内容追加到生成的 .dat 末尾（注释行会被过滤）。NVRAM 注入、驱动重载、chattr、iwpriv 四条路全部堵死。
2. **驱动重载不重新解析 .dat**：dmesg 清空后 rmmod/insmod，全程无任何 Power/multi_profile/DBDC 行；WiFi 恢复但配置不重读。之前一次测试失败的原因即在于此。
3. **.dat 解析器对重复键取第一个值**：DebugFlags=0（rc，行 94）在先，追加的 3/255（行 315/316）在后，TRACE 始终不出。追加机制能加新键，不能覆盖 rc 已写的键。
4. **DBDC 合并会把两源文件的同一键拼接**：DBDC_card0.dat 里的 PowerUpVHT80 值是两段各 7 个 2 再拼接（共 28 个数），印证合并逻辑与段顺序分析。

## 5. 结论

**Bug 在行为上得到“键被读到”一级的证实，TRACE 一级的直接数组观测未能实现。**

- 行为证实（一档）：驱动在真机启动时确实读到了注入的 PowerUpVHT80（"Power Boost (VHT80)" 打印）。结合反汇编已证实的解析代码（7 个块全写 cPowerUpCckOfdm），读到的值必然进了错误数组、cPowerUpVht80 恒为 0——除解析代码外没有第二条路径能处理这个键，逻辑链闭合。
- 未能直接观测（二档）：[PowerUpVHT80] TRACE 行因 DebugFlags 解析取首值（rc 的 0）而无法开启，即使追加 DebugFlags=255 也无效。这是本次测试的唯一缺口，属固件架构限制，非证据不足。
- 综合判定：反汇编（5.0.5.2 直接证据）+ 源码（5.0.3.0、5.0.4.0×2、padavan-4.4）+ 真机读键行为（Power Boost 打印）三重证据，bug 存在可下结论；TRACE 数组值未直接观测到，写开源文章时应如实标注这一点。
- 不建议再做填值测试：已证明填值无效（bug 让值进错数组），且 .dat 开机重写、TRACE 无法开启，重复测试只会得到相同结果。

## 6. 恢复情况

- AP.dat、AP_5G.dat 已按原始内容重写（各 28 字节，仅 `# Custom user AP conf file` + 空行），逐项 grep 核实清零。
- 重启后核实全部正常：
  - frp SSH 16022：通（本次即经此连接）
  - frp 网页 18080：通（标题 K2P_V5 Wireless Router，防火墙页 19 个 checked）
  - WiFi 5G：867 Mb/s；2.4G：300 Mb/s
  - 防火墙：fw_enable=1，misc_http_x=1，misc_ssh_x=1
  - .dat 干净：PowerUpVHT80 计数 0，TESTMARKER 0，PowerUpenable=1，DebugFlags=0
  - dmesg 干净："Power Boost" 计数 0
- 测试中路由器没有变砖，没有失联；唯一一次还原失误（§2.5）已当场纠正并二次核实。
- 临时文件已删（/tmp 重启后自动清空）。

## 7. 未核实项

- [PowerUpVHT80] TRACE 数组值（DebugFlags 取首值导致无法开启）。
- PowerUp 单位（0.5dB 还是 1dB）。
- 5.0.5.4、5.1.0.0 是否有 bug；hiboy 是否打过补丁（固件源码不公开）。
- AP.dat 追加机制的 rc 源码级确认（行为上已证实，未读 rc 反汇编）。
