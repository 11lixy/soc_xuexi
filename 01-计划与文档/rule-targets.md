# 10 条单事件规则目标清单（Day 11–20）

每条规则需包含：`title / logsource / detection / condition / level / falsepositives`，并附验证记录（测试编号、命中样本、截图/日志路径）。

| # | ATT&CK | 规则主题 | 关键数据源 | 关键字段/条件 | Day |
|---|---|---|---|---|---|
| 1 | T1059.001 | PowerShell 编码命令 | Sysmon 1 / 4688 | `Image endswith powershell.exe`，`CommandLine contains -enc/-encodedcommand` | 11 |
| 2 | T1140 | certutil 下载/解码 | Sysmon 1 | `Image endswith certutil.exe`，`CommandLine contains -urlcache/-decode` | 12 |
| 3 | T1053.005 | 计划任务持久化 | Sysmon 1 / Security 4698 | `schtasks /create` 或 4698 事件 | 13 |
| 4 | T1543.003 | 新服务创建 | System 7045 | 7045 + 服务二进制路径非系统目录 | 13 |
| 5 | T1003.001 | LSASS 访问 | Sysmon 10 | `TargetImage endswith lsass.exe`，`GrantedAccess` 可疑值 | 14 |
| 6 | T1547.001 | Run 键写入 | Sysmon 13 | `TargetObject contains CurrentVersion\Run` | 15 |
| 7 | T1047 | WMI 横向移动 | Sysmon 1 / 4688 | `wmic process call create` / `Win32_Process` 远程调用 | 16 |
| 8 | T1204.002 | Office 拉起可疑子进程 | Sysmon 1 | `ParentImage contains WINWORD/EXCEL`，子进程为 powershell/cmd/wscript | 17 |
| 9 | T1071.001 | 可疑 DNS/长域名 | Sysmon 22 / DNS 日志 | 域名长度/熵值异常或已知 C2 特征 | 18 |
| 10 | T1098/T1069 | 提权组变更 | Security 4732 | 加入 Administrators 组，排除已知管理员账号 | 18 |

## 阈值/聚合规则（Day 21–23）

| # | 主题 | 逻辑 |
|---|---|---|
| A | 暴力破解 | 同账号 5 分钟内 4625 ≥5 次 |
| B | 横向移动 | 同源 IP 短时间访问多主机 445/3389 |
| C | 异常登录 | 非工作时间/异地登录，失败后成功 |
| D | 数据外传 | 单主机大流量外联非常见目的 |

## 验证记录表（复制到每条规则底部）

```text
验证日期：
数据源样本：
测试/触发方式（Atomic 编号或样本名）：
命中条数：
误报来源：
误报处理：
```
