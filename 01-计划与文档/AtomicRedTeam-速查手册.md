# Atomic Red Team 速查手册

本机路径：`C:\AtomicRedTeam\`
- 模块：`C:\AtomicRedTeam\invoke-atomicredteam-master\invoke-atomicredteam.psd1`
- 测试库：`C:\AtomicRedTeam\atomics\`

## 官方文档

- 项目主页：https://github.com/redcanaryco/atomic-red-team
- 执行框架：https://github.com/redcanaryco/invoke-atomicredteam
- 官方文档站：https://www.atomicredteam.io/
- 本地帮助：`Get-Help Invoke-AtomicTest -Full`
- 单个技术说明：https://www.atomicredteam.io/atomics/T1059.001

## 每次打开自动可用（profile）

```powershell
$PROFILE
Get-Content $PROFILE
```
profile 中应包含：
```powershell
Import-Module "C:\AtomicRedTeam\invoke-atomicredteam-master\invoke-atomicredteam.psd1" -Force
```
执行策略：`Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned -Force`

## 核心命令

| 目的 | 命令 |
|---|---|
| 看某技术有哪些测试 | `Invoke-AtomicTest T1059.001 -ShowDetailsBrief` |
| 看测试详情 | `Invoke-AtomicTest T1059.001 -ShowDetails` |
| 只跑第 15 项 | `Invoke-AtomicTest T1059.001 -TestNumbers 15` |
| 跑多个编号 | `Invoke-AtomicTest T1059.001 -TestNumbers 15,17` |
| 按测试名跑 | `Invoke-AtomicTest T1059.001 -TestNames 'Phishing'` |
| 前置依赖（下载文件等） | `Invoke-AtomicTest T1059.001 -TestNumbers 15 -GetPrereqs` |
| 检查前置条件 | `Invoke-AtomicTest T1059.001 -TestNumbers 15 -CheckPrereqs` |
| 执行后清理 | `Invoke-AtomicTest T1059.001 -TestNumbers 15 -Cleanup` |
| 记录执行日志 | `Invoke-AtomicTest T1059.001 -TestNumbers 15 -ExecutionLogPath C:\SOC\atomic.csv` |
| 指定测试库路径 | `Invoke-AtomicTest T1059.001 -PathToAtomicsFolder C:\AtomicRedTeam\atomics` |
| 看帮助 | `Get-Help Invoke-AtomicTest -Full` |
| 看参数名 | `(Get-Command Invoke-AtomicTest).Parameters.Keys` |

## 常用测试示例（用于产生日志）

- 编码 PowerShell：`Invoke-AtomicTest T1059.001 -TestNumbers 17`
  （15 依赖 AtomicTestHarnesses，缺模块会失败）
- 手工等价：
  ```powershell
  $enc = [Convert]::ToBase64String([Text.Encoding]::Unicode.GetBytes('Write-Host "atomic-test T1059"'))
  powershell.exe -NoProfile -EncodedCommand $enc
  ```

## 执行后取证

```powershell
# 看 Sysmon 进程创建
Get-WinEvent -LogName 'Microsoft-Windows-Sysmon/Operational' -MaxEvents 10 |
  Format-List TimeCreated, Id, Message

# 导出 EVTX
wevtutil epl Microsoft-Windows-Sysmon/Operational C:\SOC\dayXX.evtx
```

## 注意

- 只在自建实验 VM 里跑，不要对生产机/公网主机执行。
- 跑之前先拍快照（如 `pre-atomic`），跑完 `-Cleanup` 或还原快照。
- 不要随手执行 `Invoke-AtomicTest All`：会把所有技术测试全部跑一遍，污染环境。
- 读取 Sysmon 日志、导出 EVTX 需要管理员 PowerShell。
- Atomic 测试编号会随仓库更新变化，以 `-ShowDetailsBrief` 实际输出为准。
