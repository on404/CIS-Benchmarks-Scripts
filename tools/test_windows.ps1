#Requires -Version 5.1
# Run on a Windows Server 2025 runner: every Windows Server 2025 script with -Audit, then -WhatIf.
# Then applies four settings, audits them and undoes them, so run it only on a test computer. Runs each script in Windows PowerShell 5.1, the oldest version they support.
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

    # One registry value, one password policy, one user right and one audit policy: apply, audit, undo
    $s = $scripts | Where-Object { $_.Name -like 'l1_*' } | Select-Object -First 1
    $text = [IO.File]::ReadAllText($s.FullName)
    $ids = foreach ($key in "Name = 'RelaxMinimumPasswordLengthLimits'", "Key = 'PasswordHistorySize'", "Key = 'SeBackupPrivilege'", "Name = 'Audit Removable Storage'") {
        $m = [regex]::Match($text, "@\{ Id = '([\d.]+)';[^\r\n]*" + [regex]::Escape($key))
        if (-not $m.Success) { throw ('No setting with ' + $key) }
        $m.Groups[1].Value
    }
    $only = $ids -join ','
    function Get-AuditRows {
        Get-ChildItem -Filter ($s.BaseName + '-audit-*.csv') | Remove-Item
        & powershell.exe -NoProfile -ExecutionPolicy Bypass -File $s.FullName -Audit -Only $only | Out-Host
        $rows = @(Import-Csv -LiteralPath (Get-ChildItem -Filter ($s.BaseName + '-audit-*.csv') | Select-Object -Last 1).FullName)
        if ($rows.Count -ne $ids.Count) { throw ('Expected ' + $ids.Count + ' audit rows, got ' + $rows.Count) }
        return $rows
    }
    Write-Host ('== ' + $s.Name + ' -Only ' + $only)
    $before = Get-AuditRows
    if (-not ($before | Where-Object Result -eq 'fail')) { throw 'All test settings pass before the run, so the test proves nothing' }
    & powershell.exe -NoProfile -ExecutionPolicy Bypass -File $s.FullName -Only $only | Out-Host
    $wrong = @(Get-AuditRows | Where-Object Result -ne 'pass')
    if ($wrong.Count -gt 0) { throw ('Not applied: ' + ($wrong.Number -join ', ')) }
    $backup = Get-ChildItem -Filter ($s.BaseName + '-backup-*.json') | Select-Object -Last 1
    & powershell.exe -NoProfile -ExecutionPolicy Bypass -File $s.FullName -Undo $backup.FullName | Out-Host
    if ($LASTEXITCODE -ne 0) { throw 'Undo failed' }
    $after = Get-AuditRows
    for ($i = 0; $i -lt $before.Count; $i++) {
        if ($after[$i].Actual -ne $before[$i].Actual) { throw ($before[$i].Number + ' was not put back: ' + $after[$i].Actual + ', was ' + $before[$i].Actual) }
    }
} finally {
    Pop-Location
}
Write-Host ('Windows test passed: ' + $scripts.Count + ' scripts in ' + $dir.Name)

exit 0
