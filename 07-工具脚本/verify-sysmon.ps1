# Check Sysmon service status and recent events (run inside the Win10 lab VM).
$svc = Get-Service -Name 'Sysmon64','Sysmon' -ErrorAction SilentlyContinue | Select-Object -First 1
if (-not $svc) {
    Write-Host '[FAIL] Sysmon service not found'
    exit 1
}
Write-Host "[OK] Service: $($svc.Name) / $($svc.Status)"

$events = Get-WinEvent -LogName 'Microsoft-Windows-Sysmon/Operational' -MaxEvents 5 -ErrorAction SilentlyContinue
if (-not $events) {
    Write-Host '[FAIL] No Sysmon events; check install flags and log service'
    exit 1
}

Write-Host '[OK] Last 5 events:'
$events | ForEach-Object {
    $msg = ($_.Message -split "`n" | Select-Object -First 3) -join ' | '
    "{0}  EventID={1}  {2}" -f $_.TimeCreated, $_.Id, $msg
}
