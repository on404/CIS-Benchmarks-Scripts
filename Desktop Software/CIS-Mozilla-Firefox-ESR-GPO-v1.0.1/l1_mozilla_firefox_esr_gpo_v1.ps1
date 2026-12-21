#Requires -Version 5.1
#Requires -RunAsAdministrator
<#
  CIS Mozilla Firefox ESR GPO Benchmark v1.0.1 - Level 1
  Applies the registry settings for this level. Made by cis_repo_builder.py.
  Preview without changing anything:   .\l1_mozilla_firefox_esr_gpo_v1.ps1 -WhatIf
  Audit only, change nothing:         .\l1_mozilla_firefox_esr_gpo_v1.ps1 -Audit
  Undo an earlier run:                .\l1_mozilla_firefox_esr_gpo_v1.ps1 -Undo .\l1_mozilla_firefox_esr_gpo_v1-backup-DATE.json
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
    throw ('This script is for Mozilla Firefox ESR GPO, but this computer runs ' + $caption + '. Use -Force to run it anyway.')
}

# Machine settings (HKLM)
$l1hklm = @(
    # 1.1.1.1 Ensure 'Allow add-on installs from websites' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.1.1.1'; Role = ''; Key = 'SOFTWARE\Policies\Mozilla\Firefox\InstallAddonsPermission'; Name = 'Default'; Type = 'DWord'; Value = 0 }
    # 1.1.5.1 Ensure 'Active Logins’ is set to ‘Disabled’ (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.1.5.1'; Role = ''; Key = 'SOFTWARE\Policies\Mozilla\Firefox\SanitizeOnShutdown'; Name = 'Sessions'; Type = 'DWord'; Value = 0 }
    # 1.1.5.2 Ensure 'Browsing History' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.1.5.2'; Role = ''; Key = 'SOFTWARE\Policies\Mozilla\Firefox\SanitizeOnShutdown'; Name = 'History'; Type = 'DWord'; Value = 0 }
    # 1.1.5.3 Ensure 'Download History' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.1.5.3'; Role = ''; Key = 'SOFTWARE\Policies\Mozilla\Firefox\SanitizeOnShutdown'; Name = 'Downloads'; Type = 'DWord'; Value = 0 }
    # 1.1.5.4 Ensure 'Form & Search History' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.1.5.4'; Role = ''; Key = 'SOFTWARE\Policies\Mozilla\Firefox\SanitizeOnShutdown'; Name = 'FormData'; Type = 'DWord'; Value = 0 }
    # 1.1.5.5 Ensure 'Locked' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.1.5.5'; Role = ''; Key = 'SOFTWARE\Policies\Mozilla\Firefox\SanitizeOnShutdown'; Name = 'Locked'; Type = 'DWord'; Value = 1 }
    # 1.1.6.1 Ensure 'Cookie Behavior' is set to 'Enabled: Reject cookies for known trackers and partition third-party cookies' (Automated)
    #   Benchmark: REG_SZ value of reject-tracker-and-partition-foreign
    @{ Id = '1.1.6.1'; Role = ''; Key = 'SOFTWARE\Policies\Mozilla\Firefox\Cookies'; Name = 'Behavior'; Type = 'String'; Value = 'reject-tracker-and-partition-foreign' }
    # 1.1.6.2 Ensure 'Cookie Behavior in private browsing' is set to 'Enabled: Reject cookies for known trackers and partition third- party cookies' (Automated)
    #   Benchmark: REG_SZ value of reject-tracker-and-partition-foreign
    @{ Id = '1.1.6.2'; Role = ''; Key = 'SOFTWARE\Policies\Mozilla\Firefox\Cookies'; Name = 'BehaviorPrivateBrowsing'; Type = 'String'; Value = 'reject-tracker-and-partition-foreign' }
    # 1.1.7.1 Ensure 'TLS_RSA_WITH_3DES_EDE_CBC_SHA ' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.1.7.1'; Role = ''; Key = 'SOFTWARE\Policies\Mozilla\Firefox\DisabledCiphers'; Name = 'TLS_RSA_WITH_3DES_EDE_CBC_SHA'; Type = 'DWord'; Value = 1 }
    # 1.1.9.1 Ensure 'Lock Encrypted Media Extensions’ is set to ‘Enabled’ (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.1.9.1'; Role = ''; Key = 'SOFTWARE\Policies\Mozilla\Firefox\EncryptedMediaExtensions'; Name = 'Locked'; Type = 'DWord'; Value = 1 }
    # 1.1.10.1 Ensure 'Extension Update' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.1.10.1'; Role = ''; Key = 'SOFTWARE\Policies\Mozilla\Firefox'; Name = 'ExtensionUpdate'; Type = 'DWord'; Value = 1 }
    # 1.1.12.1 Ensure 'Activate Flash on websites' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.1.12.1'; Role = ''; Key = 'SOFTWARE\Policies\Mozilla\Firefox\FlashPlugin'; Name = 'Default'; Type = 'DWord'; Value = 0 }
    # 1.1.15.3.1 Ensure 'Block new requests asking to access location' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.1.15.3.1'; Role = ''; Key = 'SOFTWARE\Policies\Mozilla\Firefox\Permissions\Location'; Name = 'BlockNewRequests'; Type = 'DWord'; Value = 1 }
    # 1.1.15.3.2 Ensure 'Do not allow preferences to be changed' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.1.15.3.2'; Role = ''; Key = 'SOFTWARE\Policies\Mozilla\Firefox\Permissions\Location'; Name = 'Locked'; Type = 'DWord'; Value = 1 }
    # 1.1.17.1 Ensure 'Block pop-ups from websites' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.1.17.1'; Role = ''; Key = 'SOFTWARE\Policies\Mozilla\Firefox\PopupBlocking'; Name = 'Default'; Type = 'DWord'; Value = 1 }
    # 1.1.17.2 Ensure 'Do not allow preferences to be changed' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.1.17.2'; Role = ''; Key = 'SOFTWARE\Policies\Mozilla\Firefox\PopupBlocking'; Name = 'Locked'; Type = 'DWord'; Value = 1 }
    # 1.1.18.1 Ensure 'browser.safebrowsing.malware.enabled' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.1.18.1'; Role = ''; Key = 'SOFTWARE\Policies\Mozilla\Firefox\Preferences'; Name = 'browser.safebrowsing.malware.enabled'; Type = 'DWord'; Value = 1 }
    # 1.1.18.2 Ensure 'browser.safebrowsing.phishing.enabled' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.1.18.2'; Role = ''; Key = 'SOFTWARE\Policies\Mozilla\Firefox\Preferences'; Name = 'browser.safebrowsing.phishing.enabled'; Type = 'DWord'; Value = 1 }
    # 1.1.18.3 Ensure 'browser.search.update' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.1.18.3'; Role = ''; Key = 'SOFTWARE\Policies\Mozilla\Firefox\Preferences'; Name = 'browser.search.update'; Type = 'DWord'; Value = 1 }
    # 1.1.18.4 Ensure 'dom.allow_scripts_to_close_windows' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.1.18.4'; Role = ''; Key = 'SOFTWARE\Policies\Mozilla\Firefox\Preferences'; Name = 'dom.allow_scripts_to_close_windows'; Type = 'DWord'; Value = 0 }
    # 1.1.18.5 Ensure 'dom.disable_window_flip' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.1.18.5'; Role = ''; Key = 'SOFTWARE\Policies\Mozilla\Firefox\Preferences'; Name = 'dom.disable_window_flip'; Type = 'DWord'; Value = 1 }
    # 1.1.18.6 Ensure 'dom.disable_window_move_resize' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.1.18.6'; Role = ''; Key = 'SOFTWARE\Policies\Mozilla\Firefox\Preferences'; Name = 'dom.disable_window_move_resize'; Type = 'DWord'; Value = 1 }
    # 1.1.18.7 Ensure 'extensions.blocklist.enabled' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.1.18.7'; Role = ''; Key = 'SOFTWARE\Policies\Mozilla\Firefox\Preferences'; Name = 'extensions.blocklist.enabled'; Type = 'DWord'; Value = 1 }
    # 1.1.18.8 Ensure 'media.peerconnection.enabled' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.1.18.8'; Role = ''; Key = 'SOFTWARE\Policies\Mozilla\Firefox\Preferences'; Name = 'media.peerconnection.enabled'; Type = 'DWord'; Value = 0 }
    # 1.1.18.10 Ensure 'security.mixed_content.block_active_content' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.1.18.10'; Role = ''; Key = 'SOFTWARE\Policies\Mozilla\Firefox\Preferences'; Name = 'security.mixed_content.block_active_content'; Type = 'DWord'; Value = 1 }
    # 1.1.19.1 Ensure 'Connection Type' is set to 'Enabled: No Proxy' (Automated)
    #   Benchmark: REG_SZ value of none
    @{ Id = '1.1.19.1'; Role = ''; Key = 'SOFTWARE\Policies\Mozilla\Firefox\Proxy'; Name = 'Mode'; Type = 'String'; Value = 'none' }
    # 1.1.19.2 Ensure 'Do not allow proxy settings to be changed' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.1.19.2'; Role = ''; Key = 'SOFTWARE\Policies\Mozilla\Firefox\EnableTrackingProtection'; Name = 'Locked'; Type = 'DWord'; Value = 1 }
    # 1.1.22.1 Ensure 'Cryptomining' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.1.22.1'; Role = ''; Key = 'SOFTWARE\Policies\Mozilla\Firefox\EnableTrackingProtection'; Name = 'Cryptomining'; Type = 'DWord'; Value = 1 }
    # 1.1.22.2 Ensure 'Do not allow tracking protection preferences to be changed' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.1.22.2'; Role = ''; Key = 'SOFTWARE\Policies\Mozilla\Firefox\EnableTrackingProtection'; Name = 'Locked'; Type = 'DWord'; Value = 1 }
    # 1.1.22.3 Ensure 'Email Tracking' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.1.22.3'; Role = ''; Key = 'SOFTWARE\Policies\Mozilla\Firefox\EnableTrackingProtection'; Name = 'EmailTracking'; Type = 'DWord'; Value = 1 }
    # 1.1.22.4 Ensure 'Enabled' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.1.22.4'; Role = ''; Key = 'SOFTWARE\Policies\Mozilla\Firefox\EnableTrackingProtection'; Name = 'Value'; Type = 'DWord'; Value = 1 }
    # 1.1.22.5 Ensure 'Fingerprinting' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.1.22.5'; Role = ''; Key = 'SOFTWARE\Policies\Mozilla\Firefox\EnableTrackingProtection'; Name = 'Fingerprinting'; Type = 'DWord'; Value = 1 }
    # 1.1.23.1 Ensure 'Extension Recommendations' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.1.23.1'; Role = ''; Key = 'SOFTWARE\Policies\Mozilla\Firefox\UserMessaging'; Name = 'ExtensionRecommendations'; Type = 'DWord'; Value = 0 }
    # 1.1.24 Ensure 'Application Autoupdate' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.1.24'; Role = ''; Key = 'SOFTWARE\Policies\Mozilla\Firefox'; Name = 'AppAutoUpdate'; Type = 'DWord'; Value = 1 }
    # 1.1.25 Ensure 'Background updater' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.1.25'; Role = ''; Key = 'SOFTWARE\Policies\Mozilla\Firefox'; Name = 'BackgroundAppUpdate'; Type = 'DWord'; Value = 1 }
    # 1.1.26 Ensure 'Disable Developer Tools' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.1.26'; Role = ''; Key = 'SOFTWARE\Policies\Mozilla\Firefox'; Name = 'DisableDeveloperTools'; Type = 'DWord'; Value = 1 }
    # 1.1.27 Ensure 'Disable Feedback Commands' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.1.27'; Role = ''; Key = 'SOFTWARE\Policies\Mozilla\Firefox'; Name = 'DisableFeedbackCommands'; Type = 'DWord'; Value = 1 }
    # 1.1.28 Ensure 'Disable Firefox Accounts' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.1.28'; Role = ''; Key = 'SOFTWARE\Policies\Mozilla\Firefox'; Name = 'DisableFirefoxAccounts'; Type = 'DWord'; Value = 1 }
    # 1.1.29 Ensure 'Disable Firefox Studies' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.1.29'; Role = ''; Key = 'SOFTWARE\Policies\Mozilla\Firefox'; Name = 'DisableFirefoxStudies'; Type = 'DWord'; Value = 1 }
    # 1.1.30 Ensure 'Disable Forget Button' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.1.30'; Role = ''; Key = 'SOFTWARE\Policies\Mozilla\Firefox'; Name = 'DisableForgetButton'; Type = 'DWord'; Value = 1 }
    # 1.1.32 Ensure 'Disable Pocket' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.1.32'; Role = ''; Key = 'SOFTWARE\Policies\Mozilla\Firefox'; Name = 'DisablePocket'; Type = 'DWord'; Value = 1 }
    # 1.1.33 Ensure 'Disable Private Browsing' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.1.33'; Role = ''; Key = 'SOFTWARE\Policies\Mozilla\Firefox'; Name = 'DisablePrivateBrowsing'; Type = 'DWord'; Value = 1 }
    # 1.1.34 Ensure 'Disable System Addon Updates' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.1.34'; Role = ''; Key = 'SOFTWARE\Policies\Mozilla\Firefox'; Name = 'DisableSystemAddonUpdate'; Type = 'DWord'; Value = 0 }
    # 1.1.35 Ensure 'Disable Telemetry' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.1.35'; Role = ''; Key = 'SOFTWARE\Policies\Mozilla\Firefox'; Name = 'DisableTelemetry'; Type = 'DWord'; Value = 1 }
    # 1.1.36 Ensure 'Disable Update' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.1.36'; Role = ''; Key = 'SOFTWARE\Policies\Mozilla\Firefox'; Name = 'DisableAppUpdate'; Type = 'DWord'; Value = 0 }
    # 1.1.37 Ensure 'Maximum SSL version enabled' is set to 'Enabled: TLS 1.3' (Automated)
    #   Benchmark: REG_SZ value of tls1.3
    @{ Id = '1.1.37'; Role = ''; Key = 'SOFTWARE\Policies\Mozilla\Firefox'; Name = 'SSLVersionMax'; Type = 'String'; Value = 'tls1.3' }
    # 1.1.38 Ensure 'Minimum SSL version enabled' is set to 'Enabled: TLS 1.2' (Automated)
    #   Benchmark: REG_SZ value of tls1.2
    @{ Id = '1.1.38'; Role = ''; Key = 'SOFTWARE\Policies\Mozilla\Firefox'; Name = 'SSLVersionMin'; Type = 'String'; Value = 'tls1.2' }
    # 1.1.39 Ensure 'Network Prediction' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.1.39'; Role = ''; Key = 'SOFTWARE\Policies\Mozilla\Firefox'; Name = 'NetworkPrediction'; Type = 'DWord'; Value = 0 }
    # 1.1.41 Ensure 'Offer to save logins' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.1.41'; Role = ''; Key = 'SOFTWARE\Policies\Mozilla\Firefox'; Name = 'OfferToSaveLogins'; Type = 'DWord'; Value = 0 }
    # 1.1.42 Ensure 'Password Manager' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.1.42'; Role = ''; Key = 'SOFTWARE\Policies\Mozilla\Firefox'; Name = 'PasswordManagerEnabled'; Type = 'DWord'; Value = 0 }
)

# User settings (applied to every user profile that is loaded)
$l1hku = @(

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
    Write-Progress -Activity 'CIS Mozilla Firefox ESR GPO Benchmark v1.0.1 - Level 1' -Status ('Setting ' + $Done + ' of ' + $Total + ': ' + $Id) -PercentComplete ([Math]::Min(100, 100 * $Done / $Total))
}

$sids = @()
if ($l1hku.Count -gt 0) {
    $sids = @([Microsoft.Win32.Registry]::Users.GetSubKeyNames() | Where-Object { $_ -match '^S-1-(5-21|12-1)-[\d-]+$' })
}
$total = [Math]::Max(1, $l1hklm.Count + $sids.Count * $l1hku.Count)
$done = 0

foreach ($rule in $l1hklm) {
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
    foreach ($rule in $l1hku) {
        $done++
        Show-Progress -Done $done -Total $total -Id $rule.Id
        Set-RegistryValue -Root ('HKEY_USERS\' + $sid) -Key $rule.Key -Rule $rule
    }
}
Write-Progress -Activity 'CIS Mozilla Firefox ESR GPO Benchmark v1.0.1 - Level 1' -Completed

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
    Write-Host ('Level 1 finished: ' + $script:Applied + ' applied, ' + $script:Skipped + ' skipped, ' + $script:Failed + ' failed. Restart the computer.')
}
