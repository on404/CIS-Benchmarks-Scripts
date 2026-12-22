#Requires -Version 5.1
#Requires -RunAsAdministrator
<#
  CIS Google Chrome Group Policy Benchmark v1.1.1 - Level 1
  Applies the registry settings for this level. Made by cis_repo_builder.py.
  Preview without changing anything:   .\l1_google_chrome_group_policy_v1.ps1 -WhatIf
  Audit only, change nothing:         .\l1_google_chrome_group_policy_v1.ps1 -Audit
  Undo an earlier run:                .\l1_google_chrome_group_policy_v1.ps1 -Undo .\l1_google_chrome_group_policy_v1-backup-DATE.json
  Only some settings:                 .\l1_google_chrome_group_policy_v1.ps1 -Only 2.3.3,2.3.6
  Test on a virtual machine before you use it on real computers.
#>
[CmdletBinding(SupportsShouldProcess)]
param(
    [switch]$Force,     # run even if this is a different version of Windows
    [switch]$Audit,     # compare the settings with the benchmark and write a report; change nothing
    [string]$Undo,      # put back the old values saved in this backup file by an earlier run
    [switch]$NoBackup,  # do not save the old values before changing them
    [string[]]$Only     # run only these settings by number, including those marked review
)

$expected = ''
$caption = (Get-CimInstance Win32_OperatingSystem).Caption
if ($expected -and $caption -notmatch $expected -and -not $Force) {
    throw ('This script is for Google Chrome Group Policy, but this computer runs ' + $caption + '. Use -Force to run it anyway.')
}

# Machine settings (HKLM)
$l1hklm = @(
    # 2.3.3 Ensure 'Default clipboard setting' Is 'Enabled' to 'Deny Permissions' (Automated)
    #   Benchmark: which should be set to 2 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.3.3'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'DefaultClipboardSetting'; Type = 'DWord'; Value = 2 }
    # 2.3.6 Ensure 'Default geolocation setting' is set to 'Enabled: Do not allow any site to track the users' physical location' (Automated)
    #   Benchmark: which should be set to 2 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.3.6'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'DefaultGeolocationSetting'; Type = 'DWord'; Value = 2 }
    # 2.3.7 Ensure 'Control use of insecure content exceptions' is set to 'Enabled: Do not allow any site to load mixed content' (Automated)
    #   Benchmark: which should be set to 2 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.3.7'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'DefaultInsecureContentSetting'; Type = 'DWord'; Value = 2 }
    # 2.4.1 Ensure 'Blocks external extensions from being installed' is set to 'Enabled' (Automated)
    #   Benchmark: which should be set to 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.4.1'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'BlockExternalExtensions'; Type = 'DWord'; Value = 1 }
    # 2.4.5 Ensure 'Control availability of extensions unpublished on the Chrome Web Store' Is Set to 'Enabled: Disable unpublished extensions' (Automated)
    #   Benchmark: which should be set to 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.4.5'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'ExtensionUnpublishedAvailability'; Type = 'DWord'; Value = 1 }
    # 2.5.1 Ensure 'Settings for Chrome DevTools Generative AI Features' Is Set to 'Enabled: Allow Chrome DevTools Generative AI Features without improving AI models.' (Automated)
    #   Benchmark: which should be set to 1 or 2 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.1'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'DevToolsGenAiSettings'; Type = 'DWord'; Value = 1; Allow = @(1, 2) }
    # 2.5.2 Ensure 'Settings for Help Me Write' Is Set to 'Enabled: Allow help me write without improving AI models.' (Automated)
    #   Benchmark: which should be set to 1 or 2 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.2'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'HelpMeWriteSettings'; Type = 'DWord'; Value = 1; Allow = @(1, 2) }
    # 2.5.3 Ensure 'Settings for AI-powered History Search' Is Set to 'Enabled: Allow AI history search without improving AI models.' (Automated)
    #   Benchmark: which should be set to 1 or 2 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.3'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'HistorySearchSettings'; Type = 'DWord'; Value = 1; Allow = @(1, 2) }
    # 2.5.4 Ensure 'Tab compare settings' Is Set to 'Enabled: Allow Tab Compare without improving AI models.' (Automated)
    #   Benchmark: which should be set to 1 or 2 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.4'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'TabCompareSettings'; Type = 'DWord'; Value = 1; Allow = @(1, 2) }
    # 2.5.5 Ensure 'Configure GenAI local foundational model settings' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.5.5'; Role = ''; Key = 'Software\Policies\Google\Chrome'; Name = 'GenAILocalFoundationalModelSettings'; Type = 'DWord'; Value = 1 }
    # 2.6.1 Ensure 'Enable Google Cast' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.6.1'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'EnableMediaRouter'; Type = 'DWord'; Value = 0 }
    # 2.6.2 Ensure 'Allow Google Cast to connect to Cast devices on all IP addresses' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.6.2'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'MediaRouterCastAllowAllIPs'; Type = 'DWord'; Value = 0 }
    # 2.7.1 Ensure 'Cross-origin HTTP Authentication prompts' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.7.1'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'AllowCrossOriginAuthPrompt'; Type = 'DWord'; Value = 0 }
    # 2.9.1 Ensure 'Allow automatic sign-in to Microsoft cloud identity providers' Is Enabled (Manual)
    #   Benchmark: which should be set to 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.9.1'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'CloudAPAuthEnabled'; Type = 'DWord'; Value = 1 }
    # 2.11.1 Ensure 'Enable leak detection for entered credentials' Is Set to 'Enabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.11.1'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'PasswordLeakDetectionEnabled'; Type = 'DWord'; Value = 0 }
    # 2.11.4 Ensure 'Enable sharing user credentials with other users' is Disabled (Manual)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.11.4'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'PasswordSharingEnabled'; Type = 'DWord'; Value = 0 }
    # 2.12.1 Ensure 'Enable Google Cloud Print Proxy' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.12.1'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'CloudPrintProxyEnabled'; Type = 'DWord'; Value = 0 }
    # 2.13.1 Ensure 'Enable Related Website Sets' Is Disabled (Manual)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.13.1'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'RelatedWebsiteSetsEnabled'; Type = 'DWord'; Value = 0 }
    # 2.14.1 Ensure 'Enable or disable PIN-less authentication for remote access hosts' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.14.1'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'RemoteAccessHostAllowClientPairing'; Type = 'DWord'; Value = 0 }
    # 2.14.2 Ensure 'Enable the use of relay servers by the remote access host' is set to 'Disabled'. (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.14.2'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'RemoteAccessHostAllowRelayedConnection'; Type = 'DWord'; Value = 0 }
    # 2.14.3 Ensure 'Allow remote access connections to this machine' is set to 'Disabled' (Manual)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.14.3'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'RemoteAccessHostAllowRemoteAccessConnections'; Type = 'DWord'; Value = 0 }
    # 2.14.4 Ensure 'Allow remote users to interact with elevated windows in remote assistance sessions' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.14.4'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'RemoteAccessHostAllowUiAccessForRemoteAssistance'; Type = 'DWord'; Value = 0 }
    # 2.14.6 Ensure 'Enable firewall traversal from remote access host' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.14.6'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'RemoteAccessHostFirewallTraversal'; Type = 'DWord'; Value = 0 }
    # 2.14.7 Ensure 'Enable curtaining of remote access hosts' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.14.7'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'RemoteAccessHostRequireCurtain'; Type = 'DWord'; Value = 0 }
    # 2.15.2 Ensure 'Safe Browsing Protection Level' is set to 'Enabled: Safe Browsing is active in the standard mode.' or higher (Manual)
    #   Benchmark: which should be set to 1 or 2 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.15.2'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'SafeBrowsingProtectionLevel'; Type = 'DWord'; Value = 1; Allow = @(1, 2) }
    # 2.15.3 Ensure 'Disable proceeding from the Safe Browsing warning page' is set to 'Enabled' (Automated)
    #   Benchmark: which should be set to 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.15.3'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'DisableSafeBrowsingProceedAnyway'; Type = 'DWord'; Value = 1 }
    # 2.16.1 Ensure 'Bind Google credentials to a device' Is Disabled (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.16.1'; Role = ''; Key = 'Software\Policies\Google\Chrome'; Name = 'BoundSessionCredentialsEnabled'; Type = 'DWord'; Value = 0 }
    # 2.17 Ensure 'Ads setting for sites with intrusive ads' is set to 'Enabled: Do not allow ads on sites with intrusive ads' (Automated)
    #   Benchmark: which should be set to 2 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.17'; Role = ''; Key = 'Software\Policies\Google\Chrome'; Name = 'AdsSettingForIntrusiveAdsSites'; Type = 'DWord'; Value = 2 }
    # 2.19 Ensure 'Enable deleting browser and download history' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.19'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'AllowDeletingBrowserHistory'; Type = 'DWord'; Value = 0 }
    # 2.21 Ensure 'Allow Web Authentication requests on sites with broken TLS certificates' Is Disabled (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.21'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'AllowWebAuthnWithBrokenTlsCerts'; Type = 'DWord'; Value = 0 }
    # 2.22 Ensure 'Enable alternate error pages' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.22'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'AlternateErrorPagesEnabled'; Type = 'DWord'; Value = 0 }
    # 2.24 Ensure 'Allow the audio sandbox to run' is set to 'Enabled' (Automated)
    #   Benchmark: which should be set to 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.24'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'AudioSandboxEnabled'; Type = 'DWord'; Value = 1 }
    # 2.26 Ensure 'Enable AutoFill for credit cards' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.26'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'AutofillCreditCardEnabled'; Type = 'DWord'; Value = 0 }
    # 2.27 Ensure 'Continue running background apps when Google Chrome is closed' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.27'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'BackgroundModeEnabled'; Type = 'DWord'; Value = 0 }
    # 2.28 Ensure 'Block third party cookies' is set to 'Enabled' (Automated)
    #   Benchmark: which should be set to 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.28'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'BlockThirdPartyCookies'; Type = 'DWord'; Value = 1 }
    # 2.30 Ensure 'Allow queries to a Google time service' is set to 'Enabled' (Automated)
    #   Benchmark: which should be set to 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.30'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'BrowserNetworkTimeQueriesEnabled'; Type = 'DWord'; Value = 1 }
    # 2.34 Ensure 'Determine the availability of variations' is set to 'Enabled: Enable all variations' (Manual)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.34'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'ChromeVariations'; Type = 'DWord'; Value = 0 }
    # 2.36 Ensure 'Enable security warnings for command-line flags' is set to 'Enabled' (Automated)
    #   Benchmark: which should be set to 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.36'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'CommandLineFlagSecurityWarningsEnabled'; Type = 'DWord'; Value = 1 }
    # 2.37 Ensure 'Enable component updates in Google Chrome' is set to 'Enabled' (Automated)
    #   Benchmark: which should be set to 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.37'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'ComponentUpdatesEnabled'; Type = 'DWord'; Value = 1 }
    # 2.38 Ensure 'DNS interception checks enabled' is set to 'Enabled' (Automated)
    #   Benchmark: which should be set to 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.38'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'DNSInterceptionChecksEnabled'; Type = 'DWord'; Value = 1 }
    # 2.41 Ensure 'Allow reporting of domain reliability related data' Is Disabled (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.41'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'DomainReliabilityAllowed'; Type = 'DWord'; Value = 0 }
    # 2.42 Ensure 'Allow download restrictions' is set to 'Enabled: Block malicious downloads' (Automated)
    #   Benchmark: which should be set to 4 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.42'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'DownloadRestrictions'; Type = 'DWord'; Value = 4 }
    # 2.43 Ensure 'Enable online OCSP/CRL checks' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.43'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'EnableOnlineRevocationChecks'; Type = 'DWord'; Value = 0 }
    # 2.44 Ensure 'Enable TLS Encrypted ClientHello' Is Enabled (Automated)
    #   Benchmark: which should be set to 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.44'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'EncryptedClientHelloEnabled'; Type = 'DWord'; Value = 1 }
    # 2.45 Ensure 'Enables managed extensions to use the Enterprise Hardware Platform API' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.45'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'EnterpriseHardwarePlatformAPIEnabled'; Type = 'DWord'; Value = 0 }
    # 2.46 Ensure 'Keep browsing data when creating enterprise profile by default' is set to 'Enabled' (Automated)
    #   Benchmark: which should be set to 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.46'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'EnterpriseProfileCreationKeepBrowsingData'; Type = 'DWord'; Value = 1 }
    # 2.49 Ensure 'Ephemeral profile' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.49'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'ForceEphemeralProfiles'; Type = 'DWord'; Value = 0 }
    # 2.51 Ensure 'Enable globally scoped HTTP auth cache' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.51'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'GloballyScopeHTTPAuthCacheEnabled'; Type = 'DWord'; Value = 0 }
    # 2.52 Ensure 'Enable Google Search Side Panel' Is Disabled (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.52'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'GoogleSearchSidePanelEnabled'; Type = 'DWord'; Value = 0 }
    # 2.55 Ensure 'Enable automatic HTTPS upgrades' Is Enabled (Automated)
    #   Benchmark: which should be set to 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.55'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'HttpsUpgradesEnabled'; Type = 'DWord'; Value = 1 }
    # 2.56 Ensure 'Import autofill form data from default browser on first run' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.56'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'ImportAutofillFormData'; Type = 'DWord'; Value = 0 }
    # 2.57 Ensure 'Import of homepage from default browser on first run' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.57'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'ImportHomepage'; Type = 'DWord'; Value = 0 }
    # 2.58 Ensure 'Import saved passwords from default browser on first run' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.58'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'ImportSavedPasswords'; Type = 'DWord'; Value = 0 }
    # 2.59 Ensure 'Import search engines from default browser on first run' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.59'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'ImportSearchEngine'; Type = 'DWord'; Value = 0 }
    # 2.60 Ensure 'Incognito mode availability' is set to 'Enabled: Incognito mode disabled' (Automated)
    #   Benchmark: which should be set to 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.60'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'IncognitoModeAvailability'; Type = 'DWord'; Value = 1 }
    # 2.62 Ensure 'Enable reporting of usage and crash-related data' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.62'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'MetricsReportingEnabled'; Type = 'DWord'; Value = 0 }
    # 2.63 Ensure 'Enable network prediction' is set to 'Enabled: Do not predict actions on any network connection' (Automated)
    #   Benchmark: which should be set to 2 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.63'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'NetworkPredictionOptions'; Type = 'DWord'; Value = 2 }
    # 2.65 Ensure 'Allow websites to query for available payment methods' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.65'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'PaymentMethodQueryEnabled'; Type = 'DWord'; Value = 0 }
    # 2.67 Ensure 'Notify a user that a browser relaunch or device restart is recommended or required' is set to 'Enabled: Show a recurring prompt to the user indication that a relaunch is required' (Automated)
    #   Benchmark: which should be set to 2 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.67'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'RelaunchNotification'; Type = 'DWord'; Value = 2 }
    # 2.68 Ensure 'Set the time period for update notifications' is set to 'Enabled: 86400000' (Automated)
    #   Benchmark: which should be set to 86400000 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.68'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'RelaunchNotificationPeriod'; Type = 'DWord'; Value = 86400000 }
    # 2.69 Ensure 'Allow remote debugging' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.69'; Role = ''; Key = 'Software\Policies\Google\Chrome'; Name = 'RemoteDebuggingAllowed'; Type = 'DWord'; Value = 0 }
    # 2.70 Ensure 'Enable Renderer App Container' Is Enabled (Automated)
    #   Benchmark: which should be set to 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.70'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'RendererAppContainerEnabled'; Type = 'DWord'; Value = 1 }
    # 2.73 Ensure 'Enable Safe Browsing for trusted sources' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.73'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'SafeBrowsingForTrustedSourcesEnabled'; Type = 'DWord'; Value = 0 }
    # 2.75 Ensure 'Disable saving browser history' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.75'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'SavingBrowserHistoryDisabled'; Type = 'DWord'; Value = 0 }
    # 2.77 Ensure 'Specifies whether SharedArrayBuffers can be used in a non cross-origin-isolated context' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.77'; Role = ''; Key = 'Software\Policies\Google\Chrome'; Name = 'SharedArrayBufferUnrestrictedAccessAllowed'; Type = 'DWord'; Value = 0 }
    # 2.78 Ensure 'Require Site Isolation for every site' is set to 'Enabled' (Automated)
    #   Benchmark: which should be set to 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.78'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'SitePerProcess'; Type = 'DWord'; Value = 1 }
    # 2.79 Ensure 'Enable or disable spell checking web service' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.79'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'SpellCheckServiceEnabled'; Type = 'DWord'; Value = 0 }
    # 2.80 Ensure 'Enable strict MIME type checking for worker scripts' Is Enabled (Automated)
    #   Benchmark: which should be set to 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.80'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'StrictMimetypeCheckForWorkerScriptsEnabled'; Type = 'DWord'; Value = 1 }
    # 2.81 Ensure 'Suppress the unsupported OS warning' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.81'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'SuppressUnsupportedOSWarning'; Type = 'DWord'; Value = 0 }
    # 2.82 Ensure 'Disable synchronization of data with Google' is set to 'Enabled' (Automated)
    #   Benchmark: which should be set to 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.82'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'SyncDisabled'; Type = 'DWord'; Value = 1 }
    # 2.84 Ensure 'Enable URL-keyed anonymized data collection' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.84'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'UrlKeyedAnonymizedDataCollectionEnabled'; Type = 'DWord'; Value = 0 }
    # 2.85 Ensure 'Allow user feedback' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.85'; Role = ''; Key = 'SOFTWARE\Policies\Google\Chrome'; Name = 'UserFeedbackAllowed'; Type = 'DWord'; Value = 0 }
    # 2.88 Ensure 'Enable Application-Bound Encryption' Is Set to Enabled (Automated)
    #   Benchmark: which should be set to 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.88'; Role = ''; Key = 'Software\Policies\Google\Chrome'; Name = 'ApplicationBoundEncryptionEnabled'; Type = 'DWord'; Value = 1 }
    # 2.91 Ensure 'Allow Translator API' Is Disabled (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.91'; Role = ''; Key = 'Software\Policies\Google\Chrome'; Name = 'TranslatorAPIAllowed'; Type = 'DWord'; Value = 0 }
    # 2.93 L1 - Ensure 'Restrict Background Fetch API when called from a Service Worker' is set to 'Enabled' (Automated)
    #   Benchmark: which should be set to 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.93'; Role = ''; Key = 'Software\Policies\Google\Chrome'; Name = 'RestrictBackgroundFetchFromServiceWorkerEnabled'; Type = 'DWord'; Value = 1 }
    # 2.94 Ensure 'Allow socket pool size randomization for proxies' is set to 'Enabled' (Automated)
    #   Benchmark: which should be set to 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.94'; Role = ''; Key = 'Software\Policies\Google\Chrome'; Name = 'AllowSocketPoolSizeRandomizationForProxies'; Type = 'DWord'; Value = 1 }
    # 2.95 Ensure 'Allow pages to use the built-in AI APIs' is set to 'Disabled' (Automated)
    #   Benchmark: which should be set to 0 (CIS does not state the type, so DWORD is used)
    @{ Id = '2.95'; Role = ''; Key = 'Software\Policies\Google\Chrome'; Name = 'BuiltInAIAPIsEnabled'; Type = 'DWord'; Value = 0 }
    # 3.1 Ensure 'Enables origin-keyed process isolation by default' Is Enabled (Automated)
    #   Benchmark: which should be set to 1 (CIS does not state the type, so DWORD is used)
    @{ Id = '3.1'; Role = ''; Key = 'Software\Policies\Google\Chrome\Recommended'; Name = 'OriginKeyedProcessesEnabled'; Type = 'DWord'; Value = 1 }
    # 4.2 Ensure 'Update policy override' is set to 'Enabled: Always allow updates (recommended)' or 'Enabled: Automatic silent updates only' (Automated)
    #   Benchmark: which should be set to 1 or 3 (CIS does not state the type, so DWORD is used)
    @{ Id = '4.2'; Role = ''; Key = 'SOFTWARE\Policies\Google\Update'; Name = 'Update{8A69D345-D564-463C-AFF1-A69D9E530F96}'; Type = 'DWord'; Value = 1; Allow = @(1, 3) }
)

# User settings (applied to every user profile that is loaded)
$l1hku = @(

)

# Password, lockout and user rights policies (secedit) and audit policies (auditpol)
$l1policy = @(
)

$script:Applied = 0
$script:Skipped = 0
$script:Failed = 0
$script:Passed = 0
$script:BackupPath = ''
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

# Save one old value just before it changes. It goes to the file at once, so -Undo also works after a run that was stopped
function Add-BackupEntry {
    param($Entry)
    $json = ConvertTo-Json -InputObject $Entry -Depth 4 -Compress
    if ($script:BackupPath) { [IO.File]::AppendAllText($script:BackupPath, ",`r`n" + $json, [Text.Encoding]::UTF8); return }
    $path = Join-Path (Get-Location -PSProvider FileSystem).ProviderPath ($script:Name + '-backup-' + $script:Stamp + '.json')
    [IO.File]::WriteAllText($path, "[`r`n" + $json, [Text.Encoding]::UTF8)
    $script:BackupPath = $path
    Write-Host ('Old values are saved in ' + $path)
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

# Does the value on this computer meet the benchmark? Min, Max and Allow hold the other values it accepts
function Test-RuleState {
    param($State, $Rule)
    if ($Rule.Type -eq 'Delete') { return (-not $State.Exists) }
    if (-not $State.Exists -or $State.Type -ne $Rule.Type) { return $false }
    $have = ConvertTo-Comparable -Value $State.Value -Type $State.Type
    if ($have -eq (ConvertTo-Comparable -Value $Rule.Value -Type $Rule.Type)) { return $true }
    $n = [int64]0
    if (-not [int64]::TryParse($have, [ref]$n)) { return $false }
    if ($Rule.Allow) { return ($Rule.Allow -contains $n) }
    if ($null -eq $Rule.Min -and $null -eq $Rule.Max) { return $false }
    return (($null -eq $Rule.Min -or $n -ge $Rule.Min) -and ($null -eq $Rule.Max -or $n -le $Rule.Max))
}

# The expected value, as text for the report
function Get-RuleText {
    param($Rule)
    if ($Rule.Type -eq 'Delete') { return '(not set)' }
    if ($Rule.Allow) { return ($Rule.Allow -join ' or ') }
    if ($null -ne $Rule.Min -and $null -ne $Rule.Max) { return ([string]$Rule.Min + ' to ' + $Rule.Max) }
    if ($null -ne $Rule.Min) { return ([string]$Rule.Min + ' or more') }
    if ($null -ne $Rule.Max) { return ([string]$Rule.Max + ' or less') }
    return (ConvertTo-Comparable -Value $Rule.Value -Type $Rule.Type)
}

# -Audit: compare one rule with the registry and keep the result for the report
function Test-RuleValue {
    param([string]$Root, [string]$Key, $Rule)
    $state = Get-RuleState -Root $Root -Key $Key -Name $Rule.Name
    $ok = Test-RuleState -State $state -Rule $Rule
    $want = Get-RuleText -Rule $Rule
    if (-not $state.Exists) { $have = '(not set)' }
    else {
        $have = ConvertTo-Comparable -Value $state.Value -Type $state.Type
        if ($state.Type -ne $Rule.Type -and $Rule.Type -ne 'Delete') { $have = $have + ' (' + $state.Type + ')' }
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
    try { $old = Get-RuleState -Root $Root -Key $Key -Name $Rule.Name }
    catch {
        $script:Failed++
        Write-Warning ($Rule.Id + ' not changed: ' + $_.Exception.Message)
        return
    }
    if (Test-RuleState -State $old -Rule $Rule) { $script:Applied++; return }      # already right, or in the range the benchmark accepts
    $action = $(if ($Rule.Type -eq 'Delete') { 'Remove' } else { 'Set ' + $Rule.Type + ' = ' + ($Rule.Value -join ', ') })
    if (-not $script:Cmdlet.ShouldProcess($path + ' : ' + $Rule.Name, $action)) { return }
    try {
        # Save the old value once, for -Undo. When that fails, nothing is changed
        $seenId = $path + '\' + $Rule.Name
        if (-not $NoBackup -and -not $script:Seen.ContainsKey($seenId)) {
            Add-BackupEntry ([pscustomobject]@{
                Number = $Rule.Id; Root = $Root; Key = $Key; Name = $Rule.Name
                Existed = $old.Exists; Type = $old.Type; Value = $old.Value
            })
            $script:Seen[$seenId] = $true
        }
        if ($Rule.Type -eq 'Delete') {
            $k = Open-RuleKey -Root $Root -Key $Key -Writable $true
            try { $k.DeleteValue($Rule.Name, $false) } finally { $k.Close() }
            $script:Applied++
            return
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
    if (-not (Test-Path -LiteralPath $File -PathType Leaf)) { throw ('There is no backup file ' + $File) }
    $text = [IO.File]::ReadAllText((Resolve-Path -LiteralPath $File).ProviderPath).TrimEnd()
    if (-not $text.EndsWith(']')) {
        # That run was stopped before its end: close the list, without a last line that was cut off
        $lines = @($text -split "`r?`n")
        if (-not $lines[-1].EndsWith('}')) { $lines = @($lines | Select-Object -SkipLast 1) }
        $text = ($lines -join "`n").TrimEnd(',') + ']'
    }
    $entries = $text | ConvertFrom-Json
    $entries = @($entries)      # in two steps: Windows PowerShell 5.1 would keep the list as one item
    [array]::Reverse($entries)
    $policies = Restore-PolicyBackup -Entries @($entries | Where-Object { $_.Root -eq 'Policy' })
    $entries = @($entries | Where-Object { $_.Root -ne 'Policy' })
    $restored = $policies.Good; $bad = $policies.Bad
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

# -Only 2.2.2,2.2.5 arrives as one text when the script is started with powershell -File
$Only = @($Only -split ',' | ForEach-Object { $_.Trim() } | Where-Object { $_ })
$script:Review = 0

# Settings marked review run only when -Only names them; -Audit reads them all
function Test-Wanted {
    param($Rule)
    if ($Only.Count -gt 0) { return $Only -contains $Rule.Id }
    if ($Rule.Review -and -not $Audit) { $script:Review++; return $false }
    return $true
}

# Account name or *SID to a plain SID, or $null when this computer does not know the account
function ConvertTo-Sid {
    param([string]$Account)
    $a = $Account.Trim()
    if ($a.StartsWith('*')) { return $a.Substring(1) }
    try { return (New-Object System.Security.Principal.NTAccount($a)).Translate([System.Security.Principal.SecurityIdentifier]).Value }
    catch { return $null }
}

# Password, lockout and user rights policies as they are now: name and value
function Get-SecurityPolicy {
    $file = Join-Path ([IO.Path]::GetTempPath()) ('cis-' + [guid]::NewGuid() + '.inf')
    try {
        secedit.exe /export /cfg $file /areas SECURITYPOLICY USER_RIGHTS /quiet | Out-Null
        if (-not [IO.File]::Exists($file)) { throw 'secedit could not read the security policy' }
        $now = @{}
        foreach ($line in [IO.File]::ReadAllLines($file)) {
            if ($line -match '^\s*(\w+)\s*=\s*(.*?)\s*$') { $now[$Matches[1]] = $Matches[2] }
        }
        return $now
    }
    finally { [IO.File]::Delete($file) }
}

# Audit policies as they are now: subcategory GUID and 0 none, 1 success, 2 failure, 3 both
function Get-AuditPolicy {
    $file = Join-Path ([IO.Path]::GetTempPath()) ('cis-' + [guid]::NewGuid() + '.csv')
    try {
        auditpol.exe /backup "/file:$file" | Out-Null
        if (-not [IO.File]::Exists($file)) { throw 'auditpol could not read the audit policy' }
        $now = @{}
        foreach ($line in [IO.File]::ReadAllLines($file)) {
            if ($line -match '(\{[0-9A-Fa-f-]{36}\}).*,(\d)\s*$') { $now[$Matches[1].ToUpper()] = [int]$Matches[2] }
        }
        if ($now.Count -eq 0) { throw 'the audit policy could not be read' }
        return $now
    }
    finally { [IO.File]::Delete($file) }
}

# Write policies with secedit. $Sections: section name and a table of names and values
function Write-SecurityPolicy {
    param($Sections)
    $base = Join-Path ([IO.Path]::GetTempPath()) ('cis-' + [guid]::NewGuid())
    $inf = @('[Unicode]', 'Unicode=yes', '[Version]', 'signature="$CHICAGO$"', 'Revision=1')
    foreach ($section in $Sections.Keys) {
        $inf += '[' + $section + ']'
        foreach ($key in $Sections[$section].Keys) { $inf += $key + ' = ' + $Sections[$section][$key] }
    }
    try {
        [IO.File]::WriteAllLines($base + '.inf', [string[]]$inf, [Text.Encoding]::Unicode)
        secedit.exe /configure /db ($base + '.sdb') /cfg ($base + '.inf') /areas SECURITYPOLICY USER_RIGHTS /quiet | Out-Null
    }
    finally {
        foreach ($f in [IO.Directory]::GetFiles([IO.Path]::GetTempPath(), [IO.Path]::GetFileName($base) + '*')) {
            try { [IO.File]::Delete($f) } catch { Write-Verbose ('Could not delete ' + $f) }
        }
    }
}

function Write-AuditPolicy {
    param([string]$Guid, [int]$Value)
    $success = $(if ($Value -band 1) { 'enable' } else { 'disable' })
    $failure = $(if ($Value -band 2) { 'enable' } else { 'disable' })
    auditpol.exe /set "/subcategory:$Guid" "/success:$success" "/failure:$failure" | Out-Null
    return ($LASTEXITCODE -eq 0)
}

# Compare one policy rule with this computer: Ok, Have, Want, New (value to write), Kept (accounts we do not remove unasked)
function Get-PolicyState {
    param($Rule, $Now)
    $raw = $Now[$Rule.Key]
    if ($Rule.Section -eq 'Audit') {
        $have = [int]$raw
        if ($Rule.Op -eq 'include') { $new = $have -bor $Rule.Value } else { $new = $Rule.Value }
        $names = @('No Auditing', 'Success', 'Failure', 'Success and Failure')
        return @{ Ok = ($have -eq $new); Have = $names[$have -band 3]; Want = $names[$Rule.Value]; New = $new; Kept = @() }
    }
    if ($Rule.Section -eq 'System Access') {
        $n = 0
        $known = [int]::TryParse([string]$raw, [ref]$n)
        switch ($Rule.Op) {
            'min' { $ok = $known -and $n -ge $Rule.Value; $want = [string]$Rule.Value + ' or more' }
            'max' { $ok = $known -and $n -gt 0 -and $n -le $Rule.Value; $want = [string]$Rule.Value + ' or less, but not 0' }
            default { $ok = $known -and $n -eq $Rule.Value; $want = [string]$Rule.Value }
        }
        return @{ Ok = $ok; Have = $(if ($known) { [string]$n } else { '(not set)' }); Want = $want; New = [string]$Rule.Value; Kept = @() }
    }
    # User rights: compare by SID, so names and Windows languages do not matter
    $tokens = @([string]$raw -split ',' | ForEach-Object { $_.Trim() } | Where-Object { $_ })
    $haveSids = @($tokens | ForEach-Object { $s = ConvertTo-Sid $_; if ($s) { $s } else { $_ } })
    $wantSids = @(); $unknown = @()
    foreach ($a in $Rule.Value) { $s = ConvertTo-Sid $a; if ($s) { $wantSids += $s } else { $unknown += $a } }
    $missing = @($wantSids | Where-Object { $haveSids -notcontains $_ })
    $extra = @($haveSids | Where-Object { $wantSids -notcontains $_ })
    $ok = $missing.Count -eq 0 -and $unknown.Count -eq 0 -and ($Rule.Op -eq 'include' -or $extra.Count -eq 0)
    $kept = @()
    if ($Rule.Op -eq 'include') { $new = @($tokens) + @($missing | ForEach-Object { '*' + $_ }) }
    else {
        $new = @($wantSids | ForEach-Object { '*' + $_ })
        # Built-in groups can go; a named user, service or app pool may stop working without the right
        $kept = @($extra | Where-Object { $_ -notmatch '^S-1-(1-0|5-\d{1,3}|5-32-\d+|5-90-0)$' })
    }
    return @{ Ok = $ok; Have = ($haveSids -join ','); Want = ((@($wantSids) + @($unknown)) -join ','); New = ($new -join ','); Kept = $kept; Unknown = $unknown }
}

function Add-PolicyBackup {
    param($Rule, $Now)
    $id = $Rule.Section + '\' + $Rule.Key
    if ($NoBackup -or $script:Seen.ContainsKey($id)) { return }
    Add-BackupEntry ([pscustomobject]@{
        Number = $Rule.Id; Root = 'Policy'; Key = $Rule.Section; Name = $Rule.Key
        Existed = $Now.ContainsKey($Rule.Key); Type = 'Policy'; Value = $Now[$Rule.Key]
    })
    $script:Seen[$id] = $true
}

# Audit or apply the password, lockout, user rights and audit policies
function Invoke-PolicyRules {
    param($Rules, [int]$Done, [int]$Total)
    $wanted = @()
    foreach ($rule in $Rules) {
        if (($rule.Role -eq 'DC' -and -not $isDC) -or ($rule.Role -eq 'MS' -and $isDC)) { $script:Skipped++; continue }
        # A domain controller takes password and lockout policy from the Default Domain Policy
        if ($rule.Section -eq 'System Access' -and $isDC) { $script:Skipped++; continue }
        if (Test-Wanted $rule) { $wanted += $rule }
    }
    if ($wanted.Count -eq 0) { return }
    $now = @{ }
    try {
        if (@($wanted | Where-Object { $_.Section -ne 'Audit' }).Count -gt 0) { $now['Security'] = Get-SecurityPolicy }
        if (@($wanted | Where-Object { $_.Section -eq 'Audit' }).Count -gt 0) { $now['Audit'] = Get-AuditPolicy }
    }
    catch {
        $script:Failed += $wanted.Count
        Write-Warning ('Policies were not checked or changed: ' + $_.Exception.Message)
        return
    }
    $write = [ordered]@{ }; $changed = @()
    foreach ($rule in $wanted) {
        $Done++
        Show-Progress -Done $Done -Total $Total -Id $rule.Id
        $table = $(if ($rule.Section -eq 'Audit') { $now['Audit'] } else { $now['Security'] })
        $state = Get-PolicyState -Rule $rule -Now $table
        if ($Audit) {
            if ($state.Ok) { $script:Passed++ } else { $script:Failed++ }
            [void]$script:Report.Add([pscustomobject]@{
                Number = $rule.Id; Result = $(if ($state.Ok) { 'pass' } else { 'fail' })
                Path = $rule.Section; Name = $rule.Name; Expected = $state.Want; Actual = $state.Have
            })
            if (-not $state.Ok) { Write-Host ('[fail] ' + $rule.Id + ' ' + $rule.Name + ' is ' + $state.Have + ', should be ' + $state.Want) }
            continue
        }
        if ($state.Ok) { $script:Applied++; continue }      # already right, or stricter
        if ($state.Unknown) {
            $script:Failed++
            Write-Warning ($rule.Id + ' not changed: this computer does not know the account ' + ($state.Unknown -join ', '))
            continue
        }
        if ($state.Kept.Count -gt 0 -and $Only -notcontains $rule.Id) {
            $script:Review++
            Write-Warning ($rule.Id + ' not changed: ' + $rule.Name + ' would be taken from ' + ($state.Kept -join ', ') + '. Check these accounts, then use -Only ' + $rule.Id)
            continue
        }
        if (-not $script:Cmdlet.ShouldProcess($rule.Section + ' : ' + $rule.Name, 'Set to ' + $(if ($rule.Section -eq 'Audit') { $state.Want } elseif ($state.New) { $state.New } else { 'no one' }))) { continue }
        try { Add-PolicyBackup -Rule $rule -Now $table }
        catch {
            $script:Failed++
            Write-Warning ($rule.Id + ' not changed: the old value could not be saved. ' + $_.Exception.Message)
            continue
        }
        if ($rule.Section -eq 'Audit') {
            if (Write-AuditPolicy -Guid $rule.Key -Value $state.New) { $script:Applied++ }
            else { $script:Failed++; Write-Warning ($rule.Id + ' failed: auditpol could not set ' + $rule.Name) }
            continue
        }
        if (-not $write.Contains($rule.Section)) { $write[$rule.Section] = [ordered]@{ } }
        $write[$rule.Section][$rule.Key] = $state.New
        $changed += $rule
    }
    if ($changed.Count -eq 0) { return }
    # Write them together, then read them back to see what Windows accepted
    try {
        Write-SecurityPolicy -Sections $write
        $after = Get-SecurityPolicy
        foreach ($rule in $changed) {
            if ((Get-PolicyState -Rule $rule -Now $after).Ok) { $script:Applied++ }
            else { $script:Failed++; Write-Warning ($rule.Id + ' failed: Windows did not accept ' + $rule.Name + '. See %windir%\security\logs\scesrv.log') }
        }
    }
    catch {
        $script:Failed += $changed.Count
        Write-Warning ('Security policy failed: ' + $_.Exception.Message)
    }
}

# -Undo for the policies in a backup file. Returns the number put back and the number that failed
function Restore-PolicyBackup {
    param($Entries)
    $write = [ordered]@{ }; $good = 0; $bad = 0; $count = 0
    foreach ($e in $Entries) {
        # Windows leaves lockout times out of the export while lockout is off
        if ($e.Key -eq 'System Access' -and -not $e.Existed) { continue }
        if (-not $script:Cmdlet.ShouldProcess($e.Key + ' : ' + $e.Name, 'Put back ' + $e.Value)) { continue }
        if ($e.Key -eq 'Audit') {
            if (Write-AuditPolicy -Guid $e.Name -Value ([int]$e.Value)) { $good++ }
            else { $bad++; Write-Warning ('Could not put back audit policy ' + $e.Name) }
            continue
        }
        if (-not $write.Contains($e.Key)) { $write[$e.Key] = [ordered]@{ } }
        $write[$e.Key][$e.Name] = [string]$e.Value
        $count++
    }
    if ($count -gt 0) {
        try {
            Write-SecurityPolicy -Sections $write
            $after = Get-SecurityPolicy
            foreach ($section in $write.Keys) {
                foreach ($key in $write[$section].Keys) {
                    $a = (@([string]$after[$key] -split ',' | Sort-Object) -join ',')
                    $b = (@($write[$section][$key] -split ',' | Sort-Object) -join ',')
                    if ($a -eq $b) { $good++ } else { $bad++; Write-Warning ('Could not put back ' + $key) }
                }
            }
        }
        catch { $bad += $count; Write-Warning ('Could not put back the security policy: ' + $_.Exception.Message) }
    }
    return @{ Good = $good; Bad = $bad }
}

$script:Cmdlet = $PSCmdlet
if ($Undo) { Restore-RegistryBackup -File $Undo; return }
$isDC = (Get-CimInstance Win32_ComputerSystem).DomainRole -ge 4

function Show-Progress {
    param([int]$Done, [int]$Total, [string]$Id)
    Write-Progress -Activity 'CIS Google Chrome Group Policy Benchmark v1.1.1 - Level 1' -Status ('Setting ' + $Done + ' of ' + $Total + ': ' + $Id) -PercentComplete ([Math]::Min(100, 100 * $Done / $Total))
}

$sids = @()
if ($l1hku.Count -gt 0) {
    $sids = @([Microsoft.Win32.Registry]::Users.GetSubKeyNames() | Where-Object { $_ -match '^S-1-(5-21|12-1)-[\d-]+$' })
}
$total = [Math]::Max(1, $l1hklm.Count + $sids.Count * $l1hku.Count + $l1policy.Count)
$done = 0

foreach ($rule in $l1hklm) {
    $done++
    Show-Progress -Done $done -Total $total -Id $rule.Id
    # Rules marked DC or MS are only for domain controllers or member servers
    if (($rule.Role -eq 'DC' -and -not $isDC) -or ($rule.Role -eq 'MS' -and $isDC)) { $script:Skipped++; continue }
    if (-not (Test-Wanted $rule)) { continue }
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
        if (-not (Test-Wanted $rule)) { continue }
        Set-RegistryValue -Root ('HKEY_USERS\' + $sid) -Key $rule.Key -Rule $rule
    }
}
Invoke-PolicyRules -Rules $l1policy -Done $done -Total $total
Write-Progress -Activity 'CIS Google Chrome Group Policy Benchmark v1.1.1 - Level 1' -Completed

if ($Audit) {
    $reportPath = Join-Path (Get-Location) ($script:Name + '-audit-' + $script:Stamp + '.csv')
    $script:Report | Export-Csv -LiteralPath $reportPath -NoTypeInformation -Encoding UTF8
    Write-Host ('Audit: ' + $script:Passed + ' pass, ' + $script:Failed + ' fail, ' + $script:Skipped + ' skipped. Nothing was changed. Report: ' + $reportPath)
    if ($script:Failed -gt 0) { exit 1 }
    exit 0
}

if ($script:BackupPath) {
    [IO.File]::AppendAllText($script:BackupPath, "`r`n]`r`n", [Text.Encoding]::UTF8)
    Write-Host ('To undo: .\' + $script:Name + '.ps1 -Undo "' + $script:BackupPath + '"')
}

if (-not $WhatIfPreference) {
    Write-Host ('Level 1 finished: ' + $script:Applied + ' applied, ' + $script:Skipped + ' skipped, ' + $script:Review + ' left to review (-Only), ' + $script:Failed + ' failed. Restart the computer.')
}
