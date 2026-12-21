#Requires -Version 5.1
#Requires -RunAsAdministrator
<#
  CIS Google Chrome Group Policy Benchmark v1.1.1 - Level 2
  Applies the registry settings for this level. Made by cis_repo_builder.py.
  Preview without changing anything:   .\l2_google_chrome_group_policy_v1.ps1 -WhatIf
  Audit only, change nothing:         .\l2_google_chrome_group_policy_v1.ps1 -Audit
  Undo an earlier run:                .\l2_google_chrome_group_policy_v1.ps1 -Undo .\l2_google_chrome_group_policy_v1-backup-DATE.json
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
    throw ('This script is for Google Chrome Group Policy, but this computer runs ' + $caption + '. Use -Force to run it anyway.')
}

# Machine settings (HKLM)
$l2hklm = @(
    # 2.1.1 Ensure 'Enable Translate' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.1.1'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'TranslateEnabled'; Type = 'DWord'; Value = 0 }
    # 2.2.1 Ensure 'Allow or deny screen capture' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.2.1'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'ScreenCaptureAllowed'; Type = 'DWord'; Value = 0 }
    # 2.3.4 Ensure 'Default cookies setting' is set to 'Enabled: Keep cookies for the duration of the session' (Automated)
    #   Benchmark: which should be set to 4 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.3.4'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'DefaultCookiesSetting'; Type = 'DWord'; Value = 4 }
    # 2.3.5 Ensure 'Control use of the File System API for reading' is set to 'Enabled: Do not allow any site to request read access to files and directories via the File System API' (Automated)
    #   Benchmark: which should be set to 2 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.3.5'; Role = ''; Key = 'Software\Policies\Google\Chrome'; Name = 'DefaultFileSystemReadGuardSetting'; Type = 'DWord'; Value = 2 }
    # 2.3.9 Ensure 'Default notification setting' is set to 'Enabled: Do not allow any site to show desktop notifications' (Automated)
    #   Benchmark: which should be set to 2 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.3.9'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'DefaultNotificationsSetting'; Type = 'DWord'; Value = 2 }
    # 2.3.10 Ensure 'Default Sensors Setting' is set to 'Enabled: Do not allow any site to access sensors' (Automated)
    #   Benchmark: which should be set to 2 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.3.10'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'DefaultSensorsSetting'; Type = 'DWord'; Value = 2 }
    # 2.3.11 Ensure 'Control use of the Serial API' is set to 'Enabled: Do not allow any site to request access to serial ports via the Serial API' (Automated)
    #   Benchmark: which should be set to 2 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.3.11'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'DefaultSerialGuardSetting'; Type = 'DWord'; Value = 2 }
    # 2.3.12 Ensure 'Control use of the Web Bluetooth API' is set to 'Enabled: Do not allow any site to request access to Bluetooth devices via the Web Bluetooth API' (Automated)
    #   Benchmark: which should be set to 2 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.3.12'; Role = ''; Key = 'Software\Policies\Google\Chrome'; Name = 'DefaultWebBluetoothGuardSetting'; Type = 'DWord'; Value = 2 }
    # 2.3.13 Ensure 'Control use of the WebHID API' is set to 'Enabled: Do not allow any site to request access to HID devices via the WebHID API' (Automated)
    #   Benchmark: which should be set to 2 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.3.13'; Role = ''; Key = 'Software\Policies\Google\Chrome'; Name = 'DefaultWebHidGuardSetting'; Type = 'DWord'; Value = 2 }
    # 2.3.14 Ensure 'Control use of the WebUSB API' is set to 'Enabled: Do not allow any site to request access to USB devices via the WebUSB API' (Automated)
    #   Benchmark: which should be set to 2 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.3.14'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'DefaultWebUsbGuardSetting'; Type = 'DWord'; Value = 2 }
    # 2.3.15 Ensure 'Default Window Management permissions setting' Is 'Enabled' to 'Deny Permission' (Automated)
    #   Benchmark: which should be set to 2 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.3.15'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'DefaultWindowManagementSetting'; Type = 'DWord'; Value = 2 }
    # 2.3.21 Ensure 'Control use of the File System API for writing' is set to 'Enabled: Do not allow any site to request write access to files and directories via the File System API' (Automated)
    #   Benchmark: which should be set to 2 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.3.21'; Role = ''; Key = 'Software\Policies\Google\Chrome'; Name = 'DefaultFileSystemWriteGuardSetting'; Type = 'DWord'; Value = 2 }
    # 2.4.4 Ensure 'Extension management settings' is set to 'Enabled: { "*": {"installation_mode": "blocked" }}' (Automated)
    #   Benchmark: REG_SZ value of { "*": {"installation_mode": "blocked" }}
    @{ Id = '2.4.4'; Role = ''; Key = 'Software\Policies\Google\Chrome'; Name = 'ExtensionSettings'; Type = 'String'; Value = '{ "*": {"installation_mode": "blocked" }}' }
    # 2.8.1 L2 - Ensure 'Allow Local Network Access (LNA) requests in subframes without explicit delegation' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.8.1'; Role = ''; Key = 'Software\Policies\Google\Chrome'; Name = 'LocalNetworkAccessPermissionsPolicyDefaultEnabled'; Type = 'DWord'; Value = 0 }
    # 2.18 Ensure 'Enable additional protections for users enrolled in the Advanced Protection program' Is Set to 'Enabled' (Automated)
    #   Benchmark: which should be set to 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.18'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'AdvancedProtectionAllowed'; Type = 'DWord'; Value = 1 }
    # 2.20 Ensure 'Allow invocation of file selection dialogs' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.20'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'AllowFileSelectionDialogs'; Type = 'DWord'; Value = 0 }
    # 2.23 Ensure 'Allow or deny audio capture' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.23'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'AudioCaptureAllowed'; Type = 'DWord'; Value = 0 }
    # 2.25 Ensure 'Enable AutoFill for addresses' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.25'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'AutofillAddressEnabled'; Type = 'DWord'; Value = 0 }
    # 2.29 Ensure 'Enable guest mode in browser' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.29'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'BrowserGuestModeEnabled'; Type = 'DWord'; Value = 0 }
    # 2.31 Ensure 'Browser sign in settings' is set to 'Enabled: Disabled browser sign-in' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.31'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'BrowserSignin'; Type = 'DWord'; Value = 0 }
    # 2.47 Ensure 'Show an "Always open" checkbox in external protocol dialog' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.47'; Role = ''; Key = 'Software\Policies\Google\Chrome'; Name = 'ExternalProtocolDialogShowAlwaysOpenCheckbox'; Type = 'DWord'; Value = 0 }
    # 2.50 Ensure 'Force Google SafeSearch' is set to 'Enabled' (Automated)
    #   Benchmark: which should be set to 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.50'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'ForceGoogleSafeSearch'; Type = 'DWord'; Value = 1 }
    # 2.71 Ensure 'Require online OCSP/CRL checks for local trust anchors' is set to 'Enabled' (Automated)
    #   Benchmark: which should be set to 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.71'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'RequireOnlineRevocationChecksForLocalAnchors'; Type = 'DWord'; Value = 1 }
    # 2.72 Ensure 'Allow proceeding from the SSL warning page' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.72'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'SSLErrorOverrideAllowed'; Type = 'DWord'; Value = 0 }
    # 2.74 Ensure 'Control SafeSites adult content filtering' is set to 'Enabled: Filter top level sites (but not embedded iframes) for adult content' (Automated)
    #   Benchmark: which should be set to 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.74'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'SafeSitesFilterBehavior'; Type = 'DWord'; Value = 1 }
    # 2.76 Ensure 'Enable search suggestions' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.76'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'SearchSuggestEnabled'; Type = 'DWord'; Value = 0 }
    # 2.86 Ensure 'Allow or deny video capture' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.86'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'VideoCaptureAllowed'; Type = 'DWord'; Value = 0 }
    # 2.89 Ensure 'Dynamic Code Settings' Is Enabled (Automated)
    #   Benchmark: which should be set to 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.89'; Role = ''; Key = 'Software\Policies\Google\Chrome'; Name = 'DynamicCodeSettings'; Type = 'DWord'; Value = 1 }
    # 2.90 Ensure 'Enable Live Translate' Is Disabled (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.90'; Role = ''; Key = 'Software\Policies\Google\Chrome'; Name = 'LiveTranslateEnabled'; Type = 'DWord'; Value = 0 }
    # 2.92 Ensure 'Allow pages to use the built-in AI APIs' Is Disabled (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.92'; Role = ''; Key = 'Software\Policies\Google\Chrome'; Name = 'BuiltInAIAPIsEnabled'; Type = 'DWord'; Value = 0 }
)

# User settings (applied to every user profile that is loaded)
$l2hku = @(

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
    Write-Progress -Activity 'CIS Google Chrome Group Policy Benchmark v1.1.1 - Level 2' -Status ('Setting ' + $Done + ' of ' + $Total + ': ' + $Id) -PercentComplete ([Math]::Min(100, 100 * $Done / $Total))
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
Write-Progress -Activity 'CIS Google Chrome Group Policy Benchmark v1.1.1 - Level 2' -Completed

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
