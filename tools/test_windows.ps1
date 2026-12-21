#Requires -Version 5.1
# Run on a Windows Server 2025 runner: every Windows Server 2025 script with -Audit, then -WhatIf.
# Neither changes anything. Runs each script in Windows PowerShell 5.1, the oldest version they support.
#   pwsh -NoProfile -File tools/test_windows.ps1
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$dir = Get-ChildItem -LiteralPath (Join-Path $root 'Operating Systems') -Directory -Filter 'CIS-Microsoft-Windows-Server-2025-v*' |
    Where-Object { $_.Name -notlike '*-archive' } | Sort-Object Name | Select-Object -Last 1
if (-not $dir) { throw 'No Windows Server 2025 benchmark folder found.' }
$scripts = @(Get-ChildItem -LiteralPath $dir.FullName -Filter '*.ps1')
if ($scripts.Count -eq 0) { throw ('No scripts in ' + $dir.Name) }
$work = Join-Path ([IO.Path]::GetTempPath()) ('cis-test-' + [guid]::NewGuid())
New-Item -ItemType Directory -Path $work | Out-Null
Push-Location $work
try {
    foreach ($s in $scripts) {
        Write-Host ('== ' + $s.Name + ' -Audit')
        # -Audit exits 1 when a setting does not match, which is expected on a runner
        & powershell.exe -NoProfile -ExecutionPolicy Bypass -File $s.FullName -Audit | Select-Object -Last 3
        if ($LASTEXITCODE -gt 1) { throw ($s.Name + ' -Audit failed with exit code ' + $LASTEXITCODE) }
        $csv = Get-ChildItem -Filter ($s.BaseName + '-audit-*.csv') | Select-Object -Last 1
        if (-not $csv) { throw ('No audit report from ' + $s.Name) }
        $rows = @(Import-Csv -LiteralPath $csv.FullName)
        if ($rows.Count -eq 0) { throw ('Empty audit report from ' + $s.Name) }
        Write-Host ('   ' + $rows.Count + ' rows in ' + $csv.Name)

        Write-Host ('== ' + $s.Name + ' -WhatIf')
        & powershell.exe -NoProfile -ExecutionPolicy Bypass -File $s.FullName -WhatIf | Select-Object -Last 3
        if ($LASTEXITCODE -gt 1) { throw ($s.Name + ' -WhatIf failed with exit code ' + $LASTEXITCODE) }
        if (Get-ChildItem -Filter ($s.BaseName + '-backup-*')) { throw ($s.Name + ' -WhatIf wrote a backup file') }
    }
} finally {
    Pop-Location
}
Write-Host ('Windows test passed: ' + $scripts.Count + ' scripts in ' + $dir.Name)
