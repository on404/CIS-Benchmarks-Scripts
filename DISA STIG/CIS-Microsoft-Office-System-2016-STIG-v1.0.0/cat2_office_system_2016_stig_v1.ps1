#Requires -Version 5.1
#Requires -RunAsAdministrator
<#
  CIS Microsoft Office System 2016 STIG Benchmark v1.0.0 - STIG category II
  Applies the registry settings for this level. Made by cis_repo_builder.py.
  Preview without changing anything:   .\cat2_office_system_2016_stig_v1.ps1 -WhatIf
  Audit only, change nothing:         .\cat2_office_system_2016_stig_v1.ps1 -Audit
  Undo an earlier run:                .\cat2_office_system_2016_stig_v1.ps1 -Undo .\cat2_office_system_2016_stig_v1-backup-DATE.json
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
    throw ('This script is for Microsoft Office System 2016 STIG, but this computer runs ' + $caption + '. Use -Force to run it anyway.')
}

# Machine settings (HKLM)
$cat2hklm = @(

)

# User settings (applied to every user profile that is loaded)
$cat2hku = @(
    # 1.1 DTOO182 (Manual)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.1'; Role = ''; Key = 'Software\Policies\Microsoft\Office\16.0\common\ptwatson Criteria:'; Name = 'PTWOptIn'; Type = 'DWord'; Value = 0 }
    # 1.2 DTOO186 (Manual)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.2'; Role = ''; Key = 'Software\Policies\Microsoft\Office\16.0\common\trustcenter Criteria:'; Name = 'TrustBar'; Type = 'DWord'; Value = 0 }
    # 1.3 DTOO187 (Manual)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.3'; Role = ''; Key = 'Software\Policies\Microsoft\Office\16.0\common\security Criteria:'; Name = 'DRMEncryptProperty'; Type = 'DWord'; Value = 1 }
    # 1.4 DTOO188 (Manual)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.4'; Role = ''; Key = 'Software\Policies\Microsoft\Office\16.0\common\security Criteria:'; Name = 'OpenXMLEncryptProperty'; Type = 'DWord'; Value = 1 }
    # 1.8 DTOO192 (Manual)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.8'; Role = ''; Key = 'software\policies\microsoft\vba\security If the value for "LoadControlsInForms3" does not exist or'; Name = 'LoadControlsInForms'; Type = 'DWord'; Value = 1 }
    # 1.9 DTOO193 (Manual)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '1.9'; Role = ''; Key = 'Software\Policies\Microsoft\Office\Common\Security Criteria:'; Name = 'AutomationSecurity'; Type = 'DWord'; Value = 2 }
    # 1.11 DTOO197 (Manual)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.11'; Role = ''; Key = 'Software\Policies\Microsoft\Office\Common\Smart Tag Criteria:'; Name = 'NeverLoadManifests'; Type = 'DWord'; Value = 1 }
    # 1.12 DTOO201 (Manual)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.12'; Role = ''; Key = 'Software\Policies\Microsoft\Office\16.0\common\drm Criteria:'; Name = 'RequireConnection'; Type = 'DWord'; Value = 1 }
    # 1.13 DTOO206 (Manual)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.13'; Role = ''; Key = 'Software\Policies\Microsoft\Office\16.0\common\fixedformat Criteria:'; Name = 'DisableFixedFormatDocProperties'; Type = 'DWord'; Value = 1 }
    # 1.14 DTOO321 (Manual)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.14'; Role = ''; Key = 'Software\Policies\Microsoft\Office\16.0\common\security Criteria:'; Name = 'EncryptDocProps'; Type = 'DWord'; Value = 1 }
    # 1.15 DTOO408 (Manual)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.15'; Role = ''; Key = 'software\policies\Microsoft\office\16.0\common\broadcast Criteria:'; Name = 'disabledefaultservice'; Type = 'DWord'; Value = 1 }
    # 1.16 DTOO409 (Manual)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.16'; Role = ''; Key = 'software\policies\Microsoft\office\16.0\common\broadcast Criteria:'; Name = 'disableprogrammaticaccess'; Type = 'DWord'; Value = 1 }
    # 1.17 DTOO410 (Manual)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.17'; Role = ''; Key = 'software\policies\Microsoft\office\16.0\common\feedback'; Name = 'includescreenshot'; Type = 'DWord'; Value = 0 }
    # 1.18 DTOO412 (Manual)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.18'; Role = ''; Key = 'software\policies\Microsoft\office\16.0\wef\trustedcatalogs Criteria:'; Name = 'requireserververification'; Type = 'DWord'; Value = 1 }
    # 1.19 DTOO416 (Manual)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.19'; Role = ''; Key = 'software\policies\Microsoft\office\16.0\osm'; Name = 'enablefileobfuscation'; Type = 'DWord'; Value = 1 }
    # 1.20 DTOO601 (Manual)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.20'; Role = ''; Key = 'software\policies\Microsoft\office\16.0\common Criteria:'; Name = 'sendcustomerdata'; Type = 'DWord'; Value = 0 }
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
    Write-Progress -Activity 'CIS Microsoft Office System 2016 STIG Benchmark v1.0.0 - STIG category II' -Status ('Setting ' + $Done + ' of ' + $Total + ': ' + $Id) -PercentComplete ([Math]::Min(100, 100 * $Done / $Total))
}

$sids = @()
if ($cat2hku.Count -gt 0) {
    $sids = @([Microsoft.Win32.Registry]::Users.GetSubKeyNames() | Where-Object { $_ -match '^S-1-(5-21|12-1)-[\d-]+$' })
}
$total = [Math]::Max(1, $cat2hklm.Count + $sids.Count * $cat2hku.Count)
$done = 0

foreach ($rule in $cat2hklm) {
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
    foreach ($rule in $cat2hku) {
        $done++
        Show-Progress -Done $done -Total $total -Id $rule.Id
        Set-RegistryValue -Root ('HKEY_USERS\' + $sid) -Key $rule.Key -Rule $rule
    }
}
Write-Progress -Activity 'CIS Microsoft Office System 2016 STIG Benchmark v1.0.0 - STIG category II' -Completed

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
    Write-Host ('STIG category II finished: ' + $script:Applied + ' applied, ' + $script:Skipped + ' skipped, ' + $script:Failed + ' failed. Restart the computer.')
}
