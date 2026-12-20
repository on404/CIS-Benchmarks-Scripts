#Requires -Version 5.1
#Requires -RunAsAdministrator
<#
  CIS Microsoft Edge Benchmark v5.0.1 - Level 2
  Applies the registry settings for this level. Made by cis_repo_builder.py.
  Preview without changing anything:   .\l2_edge_v5.ps1 -WhatIf
  Test on a virtual machine before you use it on real computers.
#>
[CmdletBinding(SupportsShouldProcess)]
param(
    [switch]$Force   # run even if this is a different version of Windows
)

$expected = ''
$caption = (Get-CimInstance Win32_OperatingSystem).Caption
if ($expected -and $caption -notmatch $expected -and -not $Force) {
    throw ('This script is for Microsoft Edge, but this computer runs ' + $caption + '. Use -Force to run it anyway.')
}

# Machine settings (HKLM)
$l2hklm = @(
    # 1.4.2 Ensure 'Choose whether users can receive customized background images and text, suggestions, notifications, and tips for Microsoft services' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.4.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'SpotlightExperiencesAndRecommendationsEnabled'; Type = 'DWord'; Value = 0 }
    # 1.4.4 Ensure 'Control use of JavaScript JIT' is set to 'Enabled: Do not allow any site to run JavaScript JIT' (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '1.4.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'DefaultJavaScriptJitSetting'; Type = 'DWord'; Value = 2 }
    # 1.4.5 Ensure 'Control use of the File System API for reading' is set to 'Enabled: Don't allow any site to request read access to files and directories via the File System API' (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '1.4.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'DefaultFileSystemReadGuardSetting'; Type = 'DWord'; Value = 2 }
    # 1.4.7 Ensure 'Control use of the Web Bluetooth API' is set to 'Enabled: Do not allow any site to request access to Bluetooth devices via the Web Bluetooth API' (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '1.4.7'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'DefaultWebBluetoothGuardSetting'; Type = 'DWord'; Value = 2 }
    # 1.4.8 Ensure 'Control use of the WebHID API' is set to 'Enabled: Do not allow any site to request access to HID devices via the WebHID API' (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '1.4.8'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'DefaultWebHidGuardSetting'; Type = 'DWord'; Value = 2 }
    # 1.4.11 Ensure 'Default idle detection setting' is set to 'Enabled: Do not allow any site to detect the user's idle state' or 'Enabled: Ask every time a site wants to detect the user's idle state' (Automated)
    #   Benchmark: REG_DWORD value of 2 or 3
    @{ Id = '1.4.11'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'DefaultIdleDetectionSetting'; Type = 'DWord'; Value = 2 }
    # 1.11.2 Ensure 'Configure extension management settings' is set to 'Enabled: { "*": {"installation_mode": "blocked" }}' (Automated)
    #   Benchmark: REG_SZ value of { "*": {"installation_mode": "blocked" }}
    @{ Id = '1.11.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'ExtensionSettings'; Type = 'String'; Value = '{ "*": {"installation_mode": "blocked" }}' }
    # 1.14.3 Ensure 'Supported authentication schemes' is set to 'Enabled: negotiate' (Automated)
    #   Benchmark: REG_SZ value of negotiate
    @{ Id = '1.14.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'AuthSchemes'; Type = 'String'; Value = 'negotiate' }
    # 1.39 Ensure 'Allow features to download assets from the Asset Delivery Service' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.39'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'EdgeAssetDeliveryServiceEnabled'; Type = 'DWord'; Value = 0 }
    # 1.40 Ensure 'Allow file selection dialogs' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.40'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'AllowFileSelectionDialogs'; Type = 'DWord'; Value = 0 }
    # 1.50 Ensure 'Allow or block audio capture' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.50'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'AudioCaptureAllowed'; Type = 'DWord'; Value = 0 }
    # 1.51 Ensure 'Allow or block video capture' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.51'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'VideoCaptureAllowed'; Type = 'DWord'; Value = 0 }
    # 1.52 Ensure 'Allow or deny screen capture' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.52'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'ScreenCaptureAllowed'; Type = 'DWord'; Value = 0 }
    # 1.58 Ensure 'Allow unconfigured sites to be reloaded in Internet Explorer mode' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.58'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'InternetExplorerIntegrationReloadInIEModeAllowed'; Type = 'DWord'; Value = 0 }
    # 1.60 Ensure 'Allow users to open files using the ClickOnce protocol' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.60'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'ClickOnceEnabled'; Type = 'DWord'; Value = 0 }
    # 1.61 Ensure 'Allow users to open files using the DirectInvoke protocol' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.61'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'DirectInvokeEnabled'; Type = 'DWord'; Value = 0 }
    # 1.62 Ensure 'Allow users to proceed from the HTTPS warning page' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.62'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'SSLErrorOverrideAllowed'; Type = 'DWord'; Value = 0 }
    # 1.65 Ensure 'AutoLaunch Protocols Component Enabled' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.65'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'AutoLaunchProtocolsComponentEnabled'; Type = 'DWord'; Value = 0 }
    # 1.68 Ensure 'Block third party cookies' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.68'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'BlockThirdPartyCookies'; Type = 'DWord'; Value = 1 }
    # 1.70 Ensure 'Browser sign-in settings' is set to 'Enabled: Disable browser sign-in' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.70'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'BrowserSignin'; Type = 'DWord'; Value = 0 }
    # 1.76 Ensure 'Configure Online Text To Speech' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.76'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'ConfigureOnlineTextToSpeech'; Type = 'DWord'; Value = 0 }
    # 1.77 Ensure 'Configure Speech Recognition' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.77'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'SpeechRecognitionEnabled'; Type = 'DWord'; Value = 0 }
    # 1.83 Ensure 'Control use of the Headless Mode' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.83'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'HeadlessModeEnabled'; Type = 'DWord'; Value = 0 }
    # 1.84 Ensure 'Control use of the Serial API' is set to 'Enable: Do not allow any site to request access to serial ports via the Serial API' (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '1.84'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'DefaultSerialGuardSetting'; Type = 'DWord'; Value = 2 }
    # 1.86 Ensure 'Controls the availability of browsing with Copilot in Microsoft Edge' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.86'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'AllowBrowsingWithCopilot'; Type = 'DWord'; Value = 0 }
    # 1.87 Ensure 'Default sensors setting' is set to 'Enabled: Do not allow any site to access sensors' (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '1.87'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'DefaultSensorsSetting'; Type = 'DWord'; Value = 2 }
    # 1.100 Ensure 'Enable Copilot address bar suggestions' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.100'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'CopilotAddressBarSuggestionsEnabled'; Type = 'DWord'; Value = 0 }
    # 1.102 Ensure 'Enable Drop feature in Microsoft Edge' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.102'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'EdgeEdropenabled'; Type = 'DWord'; Value = 0 }
    # 1.104 Ensure 'Enable guest mode' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.104'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'BrowserGuestModeEnabled'; Type = 'DWord'; Value = 0 }
    # 1.106 Ensure 'Enable Process Isolation' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.106'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'ProcessIsolationEnabled'; Type = 'DWord'; Value = 1 }
    # 1.108 Ensure 'Enable QR Code Generator' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.108'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'QRCodeGeneratorEnabled'; Type = 'DWord'; Value = 0 }
    # 1.110 Ensure 'Enable search suggestions' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.110'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'SearchSuggestEnabled'; Type = 'DWord'; Value = 0 }
    # 1.112 Ensure 'Enable service-based extraction for Reading Mode in Microsoft Edge' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.112'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'EdgeReadingModeServiceBasedExtractionEnabled'; Type = 'DWord'; Value = 0 }
    # 1.118 Ensure 'Enable Translate' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.118'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'TranslateEnabled'; Type = 'DWord'; Value = 0 }
    # 1.121 Ensure 'Enable User Web App Install From Browser' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.121'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'WebAppInstallByUserEnabled'; Type = 'DWord'; Value = 0 }
    # 1.124 Ensure 'Enforce Bing SafeSearch' is set to 'Enabled: Configure moderate search restrictions in Bing' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.124'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'ForceBingSafeSearch'; Type = 'DWord'; Value = 1 }
    # 1.125 Ensure 'Enforce Google SafeSearch' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.125'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'ForceGoogleSafeSearch'; Type = 'DWord'; Value = 1 }
    # 1.127 Ensure 'Enhanced Security Mode configuration for Intranet zone sites' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.127'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'EnhanceSecurityModeBypassIntranet'; Type = 'DWord'; Value = 0 }
    # 1.130 Ensure 'Live captions allowed' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.130'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'LiveCaptionsAllowed'; Type = 'DWord'; Value = 0 }
    # 1.136 Ensure 'Show an "Always open" checkbox in external protocol dialog' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.136'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'ExternalProtocolDialogShowAlwaysOpenCheckbox'; Type = 'DWord'; Value = 0 }
    # 1.140 Ensure 'Specify if online OCSP/CRL checks are required for local trust anchors' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.140'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'RequireOnlineRevocationChecksForLocalAnchors'; Type = 'DWord'; Value = 1 }
    # 1.141 Ensure 'Spell checking provided by Microsoft Editor' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.141'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'MicrosoftEditorProofingEnabled'; Type = 'DWord'; Value = 0 }
    # 1.145 Ensure 'Text prediction enabled by default' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.145'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'TextPredictionEnabled'; Type = 'DWord'; Value = 0 }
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
    Write-Progress -Activity 'CIS Microsoft Edge Benchmark v5.0.1 - Level 2' -Status ('Setting ' + $Done + ' of ' + $Total + ': ' + $Id) -PercentComplete ([Math]::Min(100, 100 * $Done / $Total))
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
Write-Progress -Activity 'CIS Microsoft Edge Benchmark v5.0.1 - Level 2' -Completed

if (-not $WhatIfPreference) {
    Write-Host ('Level 2 finished: ' + $script:Applied + ' applied, ' + $script:Skipped + ' skipped, ' + $script:Failed + ' failed. Restart the computer.')
}
