#Requires -Version 5.1
#Requires -RunAsAdministrator
<#
  CIS Microsoft Office Enterprise Benchmark v2.0.1 - Level 2
  Applies the registry settings for this level. Made by cis_repo_builder.py.
  Preview without changing anything:   .\l2_office_enterprise_v2.ps1 -WhatIf
  Audit only, change nothing:         .\l2_office_enterprise_v2.ps1 -Audit
  Undo an earlier run:                .\l2_office_enterprise_v2.ps1 -Undo .\l2_office_enterprise_v2-backup-DATE.json
  Test on a virtual machine before you use it on real computers.
#>
[CmdletBinding(SupportsShouldProcess)]
param(
    [switch]$Force,     # run even if this is a different version of Windows
    [switch]$Audit,     # compare the registry with the benchmark and write a report; change nothing
    [string]$Undo,      # put back the old values saved in this backup file by an earlier run
    [switch]$NoBackup   # do not save the old values before changing them
)

$expected = ''
$caption = (Get-CimInstance Win32_OperatingSystem).Caption
if ($expected -and $caption -notmatch $expected -and -not $Force) {
    throw ('This script is for Microsoft Office Enterprise, but this computer runs ' + $caption + '. Use -Force to run it anyway.')
}

# Machine settings (HKLM)
$l2hklm = @(

)

# User settings (applied to every user profile that is loaded)
$l2hku = @(
    # 2.1.1.3.2.1.2 Ensure 'Disable all trusted locations' is set to 'Enabled' (Automated)
    #   Benchmark: and has the value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.1.1.3.2.1.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\access\security\trusted locations'; Name = 'alllocationsdisabled'; Type = 'DWord'; Value = 1 }
    # 2.2.4.7.2.4.2 Ensure 'Disable all trusted locations' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.2.4.7.2.4.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\excel\security\trusted locations'; Name = 'alllocationsdisabled'; Type = 'DWord'; Value = 1 }
    # 2.3.24.2 Ensure 'Remove Office Presentation Service from the list of online presentation services in PowerPoint and Word' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.3.24.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\common\broadcast'; Name = 'disabledefaultservice'; Type = 'DWord'; Value = 1 }
    # 2.3.36.1.1 Ensure 'Conversion Service Options' is set to 'Enabled: Do not allow to use Microsoft Conversion Service' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.3.36.1.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\common\internet'; Name = 'useconversionservices'; Type = 'DWord'; Value = 0 }
    # 2.3.36.2.1 Ensure 'Online Content Options' is set to 'Enabled: Do not allow Office to connect to the Internet' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.3.36.2.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\common\internet'; Name = 'useonlinecontent'; Type = 'DWord'; Value = 0 }
    # 2.3.38.1.1 Ensure 'Improve Proofing Tools' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.3.38.1.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\common\ptwatson'; Name = 'ptwoptin'; Type = 'DWord'; Value = 0 }
    # 2.5.10.11 Ensure 'Internet and network paths into hyperlinks' is set to 'Disabled' (Automated)
    #   Benchmark: and has the recommended value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.10.11'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Office\16.0\Outlook\options\autoformat'; Name = 'pgrfafo_25_1'; Type = 'DWord'; Value = 0 }
    # 2.6.5.2 Ensure 'Disable Slide Update' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.6.5.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\powerpoint\slide libraries'; Name = 'disableslideupdate'; Type = 'DWord'; Value = 1 }
    # 2.6.6.6.2.3.2 Ensure 'Disable all trusted locations' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.6.6.6.2.3.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\powerpoint\security\trusted locations'; Name = 'alllocationsdisabled'; Type = 'DWord'; Value = 1 }
    # 2.11.6.2 Ensure 'Use online translation dictionaries' is set to 'Disabled' (Automated)
    #   Benchmark: with a value of 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.11.6.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\common\research\translation'; Name = 'useonline'; Type = 'DWord'; Value = 0 }
    # 2.11.8.7.2.3.2 Ensure 'Disable all trusted locations' is set to 'Enabled' (Automated)
    #   Benchmark: with a value of 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.11.8.7.2.3.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\office\16.0\word\security\trusted locations'; Name = 'alllocationsdisabled'; Type = 'DWord'; Value = 1 }
)

$script:Applied = 0
$script:Skipped = 0
$script:Failed = 0
$script:Passed = 0
$script:Backup = New-Object System.Collections.ArrayList
$script:Report = New-Object System.Collections.ArrayList
$script:Seen = @{}
$script:Name = [System.IO.Path]::GetFileNameWithoutExtension($PSCommandPath)
$script:Stamp = Get-Date -Format 'yyyyMMdd-HHmmss'

# Root is HKEY_LOCAL_MACHINE or HKEY_USERS\<SID>
function Open-RuleKey {
    param([string]$Root, [string]$Key, [bool]$Writable)
    if ($Root -eq 'HKEY_LOCAL_MACHINE') { return [Microsoft.Win32.Registry]::LocalMachine.OpenSubKey($Key, $Writable) }
    return [Microsoft.Win32.Registry]::Users.OpenSubKey($Root.Substring(11) + '\' + $Key, $Writable)
}

# The value as it is now: Exists, Type and Value (Binary as Base64)
function Get-RuleState {
    param([string]$Root, [string]$Key, [string]$Name)
    $k = Open-RuleKey -Root $Root -Key $Key -Writable $false
    if ($null -eq $k) { return @{ Exists = $false; Type = $null; Value = $null } }
    try {
        if (@($k.GetValueNames()) -notcontains $Name) { return @{ Exists = $false; Type = $null; Value = $null } }
        $kind = $k.GetValueKind($Name).ToString()
        $value = $k.GetValue($Name, $null, [Microsoft.Win32.RegistryValueOptions]::DoNotExpandEnvironmentNames)
        if ($value -is [byte[]]) { $value = [Convert]::ToBase64String($value) }
        return @{ Exists = $true; Type = $kind; Value = $value }
    }
    finally { $k.Close() }
}

# One text form for comparing: numbers as unsigned decimals, lists joined by new lines
function ConvertTo-Comparable {
    param($Value, [string]$Type)
    if ($null -eq $Value) { return '' }
    if ($Type -eq 'DWord' -or $Type -eq 'QWord') {
        try {
            $n = [int64]$Value
            if ($Type -eq 'DWord' -and $n -lt 0) { $n += 4294967296 }
            return [string]$n
        }
        catch { return [string]$Value }
    }
    return (@($Value) | ForEach-Object { [string]$_ }) -join "`n"
}

# -Audit: compare one rule with the registry and keep the result for the report
function Test-RuleValue {
    param([string]$Root, [string]$Key, $Rule)
    $state = Get-RuleState -Root $Root -Key $Key -Name $Rule.Name
    $want = ConvertTo-Comparable -Value $Rule.Value -Type $Rule.Type
    if (-not $state.Exists) {
        $ok = $false; $have = '(not set)'
    }
    else {
        $have = ConvertTo-Comparable -Value $state.Value -Type $state.Type
        $ok = ($state.Type -eq $Rule.Type) -and ($have -eq $want)
        if ($state.Type -ne $Rule.Type) { $have = $have + ' (' + $state.Type + ')' }
    }
    if ($ok) { $script:Passed++ } else { $script:Failed++ }
    [void]$script:Report.Add([pscustomobject]@{
        Number = $Rule.Id; Result = $(if ($ok) { 'pass' } else { 'fail' })
        Path = $Root + '\' + $Key; Name = $Rule.Name; Expected = $want; Actual = $have
    })
    if (-not $ok) { Write-Host ('[fail] ' + $Rule.Id + ' ' + $Key + '\' + $Rule.Name + ' is ' + $have + ', should be ' + $want) }
}

function Set-RegistryValue {
    param([string]$Root, [string]$Key, $Rule)
    if ($Audit) { Test-RuleValue -Root $Root -Key $Key -Rule $Rule; return }
    $path = $Root + '\' + $Key
    if (-not $script:Cmdlet.ShouldProcess($path + ' : ' + $Rule.Name, 'Set ' + $Rule.Type + ' = ' + ($Rule.Value -join ', '))) { return }
    try {
        # Keep the old value once, for -Undo
        $seenId = $path + '\' + $Rule.Name
        if (-not $NoBackup -and -not $script:Seen.ContainsKey($seenId)) {
            $script:Seen[$seenId] = $true
            $old = Get-RuleState -Root $Root -Key $Key -Name $Rule.Name
            [void]$script:Backup.Add([pscustomobject]@{
                Number = $Rule.Id; Root = $Root; Key = $Key; Name = $Rule.Name
                Existed = $old.Exists; Type = $old.Type; Value = $old.Value
            })
        }
        $value = $Rule.Value
        if ($Rule.Type -eq 'MultiString') { $value = [string[]]@($Rule.Value) }
        if ($Rule.Type -eq 'DWord') { $value = [BitConverter]::ToInt32([BitConverter]::GetBytes([uint32]$Rule.Value), 0) }
        [Microsoft.Win32.Registry]::SetValue($path, $Rule.Name, $value, [Microsoft.Win32.RegistryValueKind]$Rule.Type)
        $script:Applied++
    }
    catch {
        $script:Failed++
        Write-Warning ($Rule.Id + ' failed: ' + $_.Exception.Message)
    }
}

# -Undo: put back the values a backup file holds, newest change first
function Restore-RegistryBackup {
    param([string]$File)
    $entries = @(Get-Content -LiteralPath $File -Raw | ConvertFrom-Json)
    [array]::Reverse($entries)
    $restored = 0; $bad = 0
    foreach ($e in $entries) {
        $target = $e.Root + '\' + $e.Key + ' : ' + $e.Name
        if ($e.Root -ne 'HKEY_LOCAL_MACHINE' -and -not (Test-Path -LiteralPath ('Registry::' + ($e.Root -split '\\')[0] + '\' + ($e.Root -split '\\')[1]))) {
            Write-Warning ('Skipped ' + $target + ': that user is not signed in')
            $bad++
            continue
        }
        if (-not $script:Cmdlet.ShouldProcess($target, $(if ($e.Existed) { 'Put back ' + $e.Type + ' = ' + $e.Value } else { 'Remove' }))) { continue }
        try {
            if ($e.Existed) {
                $value = $e.Value
                switch ($e.Type) {
                    'Binary' { $value = [Convert]::FromBase64String([string]$e.Value) }
                    'MultiString' { $value = [string[]]@($e.Value) }
                    'DWord' { $value = [int32]$e.Value }
                    'QWord' { $value = [int64]$e.Value }
                }
                [Microsoft.Win32.Registry]::SetValue($e.Root + '\' + $e.Key, $e.Name, $value, [Microsoft.Win32.RegistryValueKind]$e.Type)
            }
            else {
                $k = Open-RuleKey -Root $e.Root -Key $e.Key -Writable $true
                if ($null -ne $k) { try { $k.DeleteValue($e.Name, $false) } finally { $k.Close() } }
            }
            $restored++
        }
        catch {
            $bad++
            Write-Warning ('Could not put back ' + $target + ': ' + $_.Exception.Message)
        }
    }
    if (-not $WhatIfPreference) {
        Write-Host ('Undo finished: ' + $restored + ' values put back, ' + $bad + ' failed or skipped. Restart the computer.')
    }
    if ($bad -gt 0) { exit 1 }
}

$script:Cmdlet = $PSCmdlet
if ($Undo) { Restore-RegistryBackup -File $Undo; return }
$isDC = (Get-CimInstance Win32_ComputerSystem).DomainRole -ge 4

function Show-Progress {
    param([int]$Done, [int]$Total, [string]$Id)
    Write-Progress -Activity 'CIS Microsoft Office Enterprise Benchmark v2.0.1 - Level 2' -Status ('Setting ' + $Done + ' of ' + $Total + ': ' + $Id) -PercentComplete ([Math]::Min(100, 100 * $Done / $Total))
}

$sids = @()
if ($l2hku.Count -gt 0) {
    $sids = @([Microsoft.Win32.Registry]::Users.GetSubKeyNames() | Where-Object { $_ -match '^S-1-(5-21|12-1)-[\d-]+$' })
}
$total = [Math]::Max(1, $l2hklm.Count + $sids.Count * $l2hku.Count)
$done = 0

foreach ($rule in $l2hklm) {
    $done++
    Show-Progress -Done $done -Total $total -Id $rule.Id
    # Rules marked DC or MS are only for domain controllers or member servers
    if (($rule.Role -eq 'DC' -and -not $isDC) -or ($rule.Role -eq 'MS' -and $isDC)) { $script:Skipped++; continue }
    # Do not create entries for Windows services that are not installed
    if ($rule.Name -eq 'Start' -and $rule.Key -match '\\Services\\[^\\]+$') {
        if (-not (Test-Path -LiteralPath ('HKLM:\' + $rule.Key))) { $script:Skipped++; continue }
    }
    Set-RegistryValue -Root 'HKEY_LOCAL_MACHINE' -Key $rule.Key -Rule $rule
}

foreach ($sid in $sids) {
    foreach ($rule in $l2hku) {
        $done++
        Show-Progress -Done $done -Total $total -Id $rule.Id
        Set-RegistryValue -Root ('HKEY_USERS\' + $sid) -Key $rule.Key -Rule $rule
    }
}
Write-Progress -Activity 'CIS Microsoft Office Enterprise Benchmark v2.0.1 - Level 2' -Completed

if ($Audit) {
    $reportPath = Join-Path (Get-Location) ($script:Name + '-audit-' + $script:Stamp + '.csv')
    $script:Report | Export-Csv -LiteralPath $reportPath -NoTypeInformation -Encoding UTF8
    Write-Host ('Audit: ' + $script:Passed + ' pass, ' + $script:Failed + ' fail, ' + $script:Skipped + ' skipped. Nothing was changed. Report: ' + $reportPath)
    if ($script:Failed -gt 0) { exit 1 }
    exit 0
}

if ($script:Backup.Count -gt 0 -and -not $WhatIfPreference) {
    $backupPath = Join-Path (Get-Location) ($script:Name + '-backup-' + $script:Stamp + '.json')
    ConvertTo-Json -InputObject @($script:Backup) -Depth 4 | Set-Content -LiteralPath $backupPath -Encoding UTF8
    Write-Host ('Old values saved in ' + $backupPath)
    Write-Host ('To undo: .\' + $script:Name + '.ps1 -Undo "' + $backupPath + '"')
}

if (-not $WhatIfPreference) {
    Write-Host ('Level 2 finished: ' + $script:Applied + ' applied, ' + $script:Skipped + ' skipped, ' + $script:Failed + ' failed. Restart the computer.')
}
