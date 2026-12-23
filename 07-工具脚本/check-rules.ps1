# Validate all Sigma rules under the 03-* folder and convert them to SPL (Windows, sigma venv active).
# Usage: powershell -File 07-工具脚本\check-rules.ps1
$ErrorActionPreference = 'Continue'
$root = Split-Path -Parent $PSScriptRoot
$rulesDir = Get-ChildItem -Path $root -Directory | Where-Object { $_.Name -like '03-*' } | Select-Object -First 1
if (-not $rulesDir) {
    Write-Host '03-* rules directory not found'
    exit 1
}
$rules = $rulesDir.FullName
$out = Join-Path $rules ("sigma-check-{0}.md" -f (Get-Date -Format 'yyyy-MM-dd'))

$lines = @("# Sigma check $(Get-Date -Format 'yyyy-MM-dd HH:mm')", "")
$files = Get-ChildItem -Path $rules -Filter *.yml -ErrorAction SilentlyContinue
if (-not $files) {
    $lines += 'No rule files under the 03-* folder'
    $lines | Set-Content -Path $out -Encoding ASCII
    Write-Host "No rule files. Empty report: $out"
    exit 0
}

foreach ($f in $files) {
    $check = & sigma check $f.FullName 2>&1
    if ($LASTEXITCODE -eq 0) {
        $lines += "- [PASS] $($f.Name)"
        $spl = & sigma convert -t splunk $f.FullName 2>&1
        if ($LASTEXITCODE -eq 0) {
            $splPath = Join-Path $rules ($f.BaseName + '.spl')
            $spl | Set-Content -Path $splPath -Encoding ASCII
            $lines += "  - SPL generated: $(Split-Path -Leaf $splPath)"
        } else {
            $lines += "  - [WARN] SPL convert failed: $($spl -join ' ')"
        }
    } else {
        $lines += "- [FAIL] $($f.Name)"
        $lines += "  - $($check -join ' ')"
    }
}

$lines | Set-Content -Path $out -Encoding ASCII
Write-Host "Report: $out"
