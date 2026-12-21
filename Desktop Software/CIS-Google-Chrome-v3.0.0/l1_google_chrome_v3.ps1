#Requires -Version 5.1
#Requires -RunAsAdministrator
<#
  CIS Google Chrome Benchmark v3.0.0 - Level 1
  Applies the registry settings for this level. Made by cis_repo_builder.py.
  Preview without changing anything:   .\l1_google_chrome_v3.ps1 -WhatIf
  Audit only, change nothing:         .\l1_google_chrome_v3.ps1 -Audit
  Undo an earlier run:                .\l1_google_chrome_v3.ps1 -Undo .\l1_google_chrome_v3-backup-DATE.json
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
    throw ('This script is for Google Chrome, but this computer runs ' + $caption + '. Use -Force to run it anyway.')
}

# Machine settings (HKLM)
$l1hklm = @(
    # 1.1.1 Ensure 'Cross-origin HTTP Authentication prompts' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '1.1.1'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'AllowCrossOriginAuthPrompt'; Type = 'DWord'; Value = 0 }
    # 1.2.2 Ensure 'Safe Browsing Protection Level' is set to 'Enabled: Safe Browsing is active in the standard mode.' or higher (Manual)
    #   Benchmark: which should be set to 1 or 2 (CIS does not state the type, so DWORD is used)
    @{ Id = '1.2.2'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'SafeBrowsingProtectionLevel'; Type = 'DWord'; Value = 1 }
    # 1.3 Ensure 'Allow Google Cast to connect to Cast devices on all IP addresses' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '1.3'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'MediaRouterCastAllowAllIPs'; Type = 'DWord'; Value = 0 }
    # 1.4 Ensure 'Allow queries to a Google time service' is set to 'Enabled' (Automated)
    #   Benchmark: which should be set to 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '1.4'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'BrowserNetworkTimeQueriesEnabled'; Type = 'DWord'; Value = 1 }
    # 1.5 Ensure 'Allow the audio sandbox to run' is set to 'Enabled' (Automated)
    #   Benchmark: which should be set to 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '1.5'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'AudioSandboxEnabled'; Type = 'DWord'; Value = 1 }
    # 1.6 Ensure 'Ask where to save each file before downloading' is set to 'Enabled' (Automated)
    #   Benchmark: which should be set to 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '1.6'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'PromptForDownloadLocation'; Type = 'DWord'; Value = 1 }
    # 1.7 Ensure 'Continue running background apps when Google Chrome is closed' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '1.7'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'BackgroundModeEnabled'; Type = 'DWord'; Value = 0 }
    # 1.9 Ensure 'Determine the availability of variations' is set to 'Enable all variations' (Manual)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '1.9'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'ChromeVariations'; Type = 'DWord'; Value = 0 }
    # 1.13 Ensure 'Disable saving browser history' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '1.13'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'SavingBrowserHistoryDisabled'; Type = 'DWord'; Value = 0 }
    # 1.14 Ensure 'DNS interception checks enabled' is set to 'Enabled' (Automated)
    #   Benchmark: which should be set to 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '1.14'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'DNSInterceptionChecksEnabled'; Type = 'DWord'; Value = 1 }
    # 1.15 Ensure 'Enable component updates in Google Chrome' is set to 'Enabled' (Automated)
    #   Benchmark: which should be set to 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '1.15'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'ComponentUpdatesEnabled'; Type = 'DWord'; Value = 1 }
    # 1.16 Ensure 'Enable globally scoped HTTP auth cache' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '1.16'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'GloballyScopeHTTPAuthCacheEnabled'; Type = 'DWord'; Value = 0 }
    # 1.18 Ensure 'Enable security warnings for command-line flags' is set to 'Enabled' (Automated)
    #   Benchmark: which should be set to 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '1.18'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'CommandLineFlagSecurityWarningsEnabled'; Type = 'DWord'; Value = 1 }
    # 1.19 Ensure 'Enable third party software injection blocking' is set to 'Enabled' (Automated)
    #   Benchmark: which should be set to 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '1.19'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'ThirdPartyBlockingEnabled'; Type = 'DWord'; Value = 1 }
    # 1.20 Ensure 'Enables managed extensions to use the Enterprise Hardware Platform API' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '1.20'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'EnterpriseHardwarePlatformAPIEnabled'; Type = 'DWord'; Value = 0 }
    # 1.21 Ensure 'Ephemeral profile' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '1.21'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'ForceEphemeralProfiles'; Type = 'DWord'; Value = 0 }
    # 1.22 Ensure 'Import autofill form data from default browser on first run' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '1.22'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'ImportAutofillFormData'; Type = 'DWord'; Value = 0 }
    # 1.23 Ensure 'Import of homepage from default browser on first run' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '1.23'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'ImportHomepage'; Type = 'DWord'; Value = 0 }
    # 1.24 Ensure 'Import search engines from default browser on first run' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '1.24'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'ImportSearchEngine'; Type = 'DWord'; Value = 0 }
    # 1.28 Ensure 'Suppress the unsupported OS warning' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '1.28'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'SuppressUnsupportedOSWarning'; Type = 'DWord'; Value = 0 }
    # 2.1.1 Ensure 'Update policy override' is set to 'Enabled' with 'Always allow updates (recommended)' or 'Automatic silent updates' specified (Automated)
    #   Benchmark: which should be set to 1 or 3 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.1.1'; Role = ''; Key = 'SOFTWARE\Policies\Google\Update'; Name = 'Update{8A69D345-D564-463C-AFF1-A69D9E530F96}'; Type = 'DWord'; Value = 1 }
    # 2.3.1 Ensure 'Blocks external extensions from being installed' is set to 'Enabled' (Automated)
    #   Benchmark: which should be set to 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.3.1'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'BlockExternalExtensions'; Type = 'DWord'; Value = 1 }
    # 2.7.1 Ensure 'Enable Google Cloud Print Proxy' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.7.1'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'CloudPrintProxyEnabled'; Type = 'DWord'; Value = 0 }
    # 2.8.1 Ensure 'Allow remote access connections to this machine' is set to 'Disabled' (Manual)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.8.1'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'RemoteAccessHostAllowRemoteAccessConnections'; Type = 'DWord'; Value = 0 }
    # 2.8.2 Ensure 'Allow remote users to interact with elevated windows in remote assistance sessions' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.8.2'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'RemoteAccessHostAllowUiAccessForRemoteAssistance'; Type = 'DWord'; Value = 0 }
    # 2.8.4 Ensure 'Enable curtaining of remote access hosts' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.8.4'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'RemoteAccessHostRequireCurtain'; Type = 'DWord'; Value = 0 }
    # 2.8.5 Ensure 'Enable firewall traversal from remote access host' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.8.5'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'RemoteAccessHostFirewallTraversal'; Type = 'DWord'; Value = 0 }
    # 2.8.6 Ensure 'Enable or disable PIN-less authentication for remote access hosts' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.8.6'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'RemoteAccessHostAllowClientPairing'; Type = 'DWord'; Value = 0 }
    # 2.8.7 Ensure 'Enable the use of relay servers by the remote access host' is set to 'Disabled'. (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.8.7'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'RemoteAccessHostAllowRelayedConnection'; Type = 'DWord'; Value = 0 }
    # 2.9.1 Ensure 'Enable First-Party Sets' Is Disabled (Manual)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.9.1'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'FirstPartySetsEnabled'; Type = 'DWord'; Value = 0 }
    # 2.10.1 Ensure 'Allow automatic sign-in to Microsoft cloud identity providers' Is Enabled (Manual)
    #   Benchmark: which should be set to 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.10.1'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'CloudAPAuthEnabled'; Type = 'DWord'; Value = 1 }
    # 2.11 Ensure 'Allow download restrictions' is set to 'Enabled: Block malicious downloads' (Automated)
    #   Benchmark: which should be set to 4 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.11'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'DownloadRestrictions'; Type = 'DWord'; Value = 4 }
    # 2.13 Ensure 'Disable proceeding from the Safe Browsing warning page' is set to 'Enabled' (Automated)
    #   Benchmark: which should be set to 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.13'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'DisableSafeBrowsingProceedAnyway'; Type = 'DWord'; Value = 1 }
    # 2.14 Ensure 'Require Site Isolation for every site' is set to 'Enabled' (Automated)
    #   Benchmark: which should be set to 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.14'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'SitePerProcess'; Type = 'DWord'; Value = 1 }
    # 2.16 Ensure 'Notify a user that a browser relaunch or device restart is recommended or required' is set to 'Enabled: Show a recurring prompt to the user indication that a relaunch is required' (Automated)
    #   Benchmark: which should be set to 2 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.16'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'RelaunchNotification'; Type = 'DWord'; Value = 2 }
    # 2.19 Ensure 'Set the time period for update notifications' is set to 'Enabled: 86400000' (Automated)
    #   Benchmark: which should be set to 86400000 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.19'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'RelaunchNotificationPeriod'; Type = 'DWord'; Value = 86400000 }
    # 2.20 Ensure 'Allow Web Authentication requests on sites with broken TLS certificates' Is Disabled (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.20'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'AllowWebAuthnWithBrokenTlsCerts'; Type = 'DWord'; Value = 0 }
    # 2.21 Ensure 'Allow reporting of domain reliability related data' Is Disabled (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.21'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'DomainReliabilityAllowed'; Type = 'DWord'; Value = 0 }
    # 2.26 Ensure 'Enable Google Search Side Panel' Is Disabled (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.26'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'GoogleSearchSidePanelEnabled'; Type = 'DWord'; Value = 0 }
    # 2.28 Ensure 'Enable automatic HTTPS upgrades' Is Enabled (Automated)
    #   Benchmark: which should be set to 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.28'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'HttpsUpgradesEnabled'; Type = 'DWord'; Value = 1 }
    # 2.29 Ensure 'Insecure Hashes in TLS Handshakes Enabled' Is Disabled (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.29'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'InsecureHashesInTLSHandshakesEnabled'; Type = 'DWord'; Value = 0 }
    # 2.30 Ensure 'Enable Renderer App Container' Is Enabled (Automated)
    #   Benchmark: which should be set to 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.30'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'RendererAppContainerEnabled'; Type = 'DWord'; Value = 1 }
    # 2.32 Ensure 'Allow remote debugging' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.32'; Role = ''; Key = 'Software\Policies\Google\Chrome'; Name = 'RemoteDebuggingAllowed'; Type = 'DWord'; Value = 0 }
    # 3.1.2 Ensure 'Default geolocation setting' is set to 'Enabled: Do not allow any site to track the users' physical location' (Automated)
    #   Benchmark: which should be set to 2 (CIS does not state the type, so DWORD is used)
    @{ Id = '3.1.2'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'DefaultGeolocationSetting'; Type = 'DWord'; Value = 2 }
    # 3.2.1 Ensure 'Enable Google Cast' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '3.2.1'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'EnableMediaRouter'; Type = 'DWord'; Value = 0 }
    # 3.3 Ensure 'Allow websites to query for available payment methods' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '3.3'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'PaymentMethodQueryEnabled'; Type = 'DWord'; Value = 0 }
    # 3.4 Ensure 'Block third party cookies' is set to 'Enabled' (Automated)
    #   Benchmark: which should be set to 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '3.4'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'BlockThirdPartyCookies'; Type = 'DWord'; Value = 1 }
    # 3.7 Ensure 'Disable synchronization of data with Google' is set to 'Enabled' (Automated)
    #   Benchmark: which should be set to 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '3.7'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'SyncDisabled'; Type = 'DWord'; Value = 1 }
    # 3.8 Ensure 'Enable alternate error pages' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '3.8'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'AlternateErrorPagesEnabled'; Type = 'DWord'; Value = 0 }
    # 3.9 Ensure 'Enable deleting browser and download history' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '3.9'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'AllowDeletingBrowserHistory'; Type = 'DWord'; Value = 0 }
    # 3.10 Ensure 'Enable predict network actions` is set to 'Enabled: Do not predict actions on any network connection' (Automated)
    #   Benchmark: which should be set to 2 (CIS does not state the type, so DWORD is used)
    @{ Id = '3.10'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'NetworkPredictionOptions'; Type = 'DWord'; Value = 2 }
    # 3.11 Ensure 'Enable or disable spell checking web service' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '3.11'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'SpellCheckServiceEnabled'; Type = 'DWord'; Value = 0 }
    # 3.12 Ensure 'Enable reporting of usage and crash-related data' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '3.12'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'MetricsReportingEnabled'; Type = 'DWord'; Value = 0 }
    # 3.13 Ensure 'Enable Safe Browsing for trusted sources' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '3.13'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'SafeBrowsingForTrustedSourcesEnabled'; Type = 'DWord'; Value = 0 }
    # 3.16 Ensure 'Enable URL-keyed anonymized data collection' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '3.16'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'UrlKeyedAnonymizedDataCollectionEnabled'; Type = 'DWord'; Value = 0 }
    # 4.6 Ensure 'Allow user feedback' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '4.6'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'UserFeedbackAllowed'; Type = 'DWord'; Value = 0 }
    # 4.9 Ensure 'Enable AutoFill for credit cards' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '4.9'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'AutofillCreditCardEnabled'; Type = 'DWord'; Value = 0 }
    # 4.10 Ensure 'Import saved passwords from default browser on first run' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '4.10'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'ImportSavedPasswords'; Type = 'DWord'; Value = 0 }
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
    Write-Progress -Activity 'CIS Google Chrome Benchmark v3.0.0 - Level 1' -Status ('Setting ' + $Done + ' of ' + $Total + ': ' + $Id) -PercentComplete ([Math]::Min(100, 100 * $Done / $Total))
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
Write-Progress -Activity 'CIS Google Chrome Benchmark v3.0.0 - Level 1' -Completed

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
