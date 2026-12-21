#Requires -Version 5.1
#Requires -RunAsAdministrator
<#
  CIS Microsoft Edge Benchmark v5.0.0 (archived) - Level 2
  Applies the registry settings for this level. Made by cis_repo_builder.py.
  Preview without changing anything:   .\l2_edge_v5.ps1 -WhatIf
  Audit only, change nothing:         .\l2_edge_v5.ps1 -Audit
  Undo an earlier run:                .\l2_edge_v5.ps1 -Undo .\l2_edge_v5-backup-DATE.json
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
    Write-Progress -Activity 'CIS Microsoft Edge Benchmark v5.0.0 (archived) - Level 2' -Status ('Setting ' + $Done + ' of ' + $Total + ': ' + $Id) -PercentComplete ([Math]::Min(100, 100 * $Done / $Total))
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
Write-Progress -Activity 'CIS Microsoft Edge Benchmark v5.0.0 (archived) - Level 2' -Completed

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
