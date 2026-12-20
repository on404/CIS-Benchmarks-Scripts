#Requires -Version 5.1
#Requires -RunAsAdministrator
<#
  CIS Google Chrome Group Policy Benchmark v1.1.1 - Level 2
  Applies the registry settings for this level. Made by cis_repo_builder.py.
  Preview without changing anything:   .\l2_google_chrome_group_policy_v1.ps1 -WhatIf
  Test on a virtual machine before you use it on real computers.
#>
[CmdletBinding(SupportsShouldProcess)]
param(
    [switch]$Force   # run even if this is a different version of Windows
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

function Set-RegistryValue {
    param([string]$Root, [string]$Key, $Rule)
    $path = $Root + '\' + $Key
    if (-not $script:Cmdlet.ShouldProcess($path + ' : ' + $Rule.Name, 'Set ' + $Rule.Type + ' = ' + ($Rule.Value -join ', '))) { return }
    try {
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

$script:Cmdlet = $PSCmdlet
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

if (-not $WhatIfPreference) {
    Write-Host ('Level 2 finished: ' + $script:Applied + ' applied, ' + $script:Skipped + ' skipped, ' + $script:Failed + ' failed. Restart the computer.')
}
