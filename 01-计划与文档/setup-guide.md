# 实验环境搭建指南（Day 2–9 用）

数据全部来自自建 VM 与公开样本，不接生产网络。
根目录：`C:\Users\20499\Desktop\src\安全运营\soc运营规则编写`

## Day 2：建 Win10 VM

- 软件：VMware Workstation 或 VirtualBox
- 配置：4 GB 内存 / 2 vCPU / 60 GB 磁盘 / **Host-only 或 NAT 网络（不要桥接）**
- 装完系统 → 关闭自动更新（可选）→ 拍初始快照 `clean-base`

## Day 3：Sysmon

```powershell
# 下载 Sysmon 与配置（Sysinternals + SwiftOnSecurity 或 sysmonconfig-export.xml）
.\Sysmon64.exe -accepteula -i sysmonconfig-export.xml
Get-WinEvent -LogName 'Microsoft-Windows-Sysmon/Operational' -MaxEvents 5
```

导出与验证：

```powershell
wevtutil epl Microsoft-Windows-Sysmon/Operational C:\soc\sysmon.evtx
```

## Day 4：Atomic Red Team

```powershell
Install-Module -Name invoke-atomicredteam,powerview -Scope CurrentUser
Invoke-AtomicTest T1059.001 -TestNumbers 1
Invoke-AtomicTest T1059.001 -TestNumbers 1 -Cleanup
```

导出后把 EVTX 放到 `06-样本数据/`，记录测试编号、时间、命中的规则。

## Day 6：Splunk

- 下载 Splunk Enterprise，**60 天试用**（Splunk Free 不支持调度告警，练习告警必须用试用版）。
- 在 Win10 VM 装 Universal Forwarder + Splunk Add-on for Microsoft Windows / Sysmon add-on，转发 Security 与 Sysmon 日志。
- 备选：用 `chainsaw dump` 或 EvtxECmd 把 EVTX 转 JSON 后在 Splunk 里 Upload。

## Day 9：Sigma 工具链

```bash
python -m venv ~/sigma && source ~/sigma/bin/activate
pip install sigma-cli
sigma plugin install splunk
git clone https://github.com/SigmaHQ/sigma
sigma check 03-规则库/xxx.yml
sigma convert -t splunk 03-规则库/xxx.yml
```

chainsaw（离线跑 Sigma 规则对 EVTX）：

```bash
# 从 GitHub release 下载对应平台二进制，放 ~/tools/
chainsaw hunt 06-样本数据/*.evtx -s 03-规则库/ --json > 05-误报调优/hits.json
```

## 注意

- Cloud（2C2G）只做离线验证（sigma-cli + chainsaw + 存样本），不要在上面跑 Windows VM 或 Splunk。
- 攻击模拟只在自建 VM 内进行，不扫描公网、不碰云服务器所在网段以外的目标。
