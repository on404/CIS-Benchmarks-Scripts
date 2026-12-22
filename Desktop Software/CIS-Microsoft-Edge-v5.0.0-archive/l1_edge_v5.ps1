#Requires -Version 5.1
#Requires -RunAsAdministrator
<#
  CIS Microsoft Edge Benchmark v5.0.0 (archived) - Level 1
  Applies the registry settings for this level. Made by cis_repo_builder.py.
  Preview without changing anything:   .\l1_edge_v5.ps1 -WhatIf
  Audit only, change nothing:         .\l1_edge_v5.ps1 -Audit
  Undo an earlier run:                .\l1_edge_v5.ps1 -Undo .\l1_edge_v5-backup-DATE.json
  Only some settings:                 .\l1_edge_v5.ps1 -Only 1.2.1,1.3.1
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
    throw ('This script is for Microsoft Edge, but this computer runs ' + $caption + '. Use -Force to run it anyway.')
}

# Machine settings (HKLM)
$l1hklm = @(
    # 1.2.1 Ensure 'Enable Google Cast' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.2.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'EnableMediaRouter'; Type = 'DWord'; Value = 0 }
    # 1.3.1 Ensure 'Allow users to manage installed CA certificates' is set to 'Enabled: Disallow users from managing certificates' (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '1.3.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'CACertificatemanagementAllowed'; Type = 'DWord'; Value = 2 }
    # 1.4.3 Ensure 'Control use of insecure content exceptions' is set to 'Enabled: Do not allow any site to load mixed content' (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '1.4.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'DefaultinsecurecontentSetting'; Type = 'DWord'; Value = 2 }
    # 1.4.6 Ensure 'Control use of the File System API for writing' is set to 'Enabled: Don't allow any site to request write access to files and directories' (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '1.4.6'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'DefaultFileSystemWriteGuardSetting'; Type = 'DWord'; Value = 2 }
    # 1.4.9 Ensure 'Default automatic downloads setting' is set to 'Enabled: Prevent all websites from performing multiple downloads, even after a user gesture' (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '1.4.9'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'DefaultAutomaticDownloadsSetting'; Type = 'DWord'; Value = 2 }
    # 1.4.10 Ensure 'Default geolocation setting' is set to 'Enabled: Don't allow any site to track users' physical location' (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '1.4.10'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'DefaultGeolocationSetting'; Type = 'DWord'; Value = 2 }
    # 1.7.1 Ensure 'Enable insecure download warnings' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.7.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'ShowDownloadsInsecureWarningsEnabled'; Type = 'DWord'; Value = 1 }
    # 1.8.1 Ensure 'Configure Edge Website Typo Protection' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.8.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'TyposquattingCheckerEnabled'; Type = 'DWord'; Value = 1 }
    # 1.10.1 Ensure 'Configure users ability to override feature flags' is set to 'Enabled: Prevent users from overriding feature flags' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.10.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'FeatureFlagoverridesControl'; Type = 'DWord'; Value = 0 }
    # 1.11.1 Ensure 'Blocks external extensions from being installed' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.11.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'BlockExternalExtensions'; Type = 'DWord'; Value = 1 }
    # 1.14.1 Ensure 'Allow Basic authentication for HTTP' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.14.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'BasicAuthOverHttpEnabled'; Type = 'DWord'; Value = 0 }
    # 1.14.2 Ensure 'Allow cross-origin HTTP Authentication prompts' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.14.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'AllowCrossOriginAuthPrompt'; Type = 'DWord'; Value = 0 }
    # 1.15.1 Ensure 'Enable sign-in to Microsoft Edge using non- Microsoft accounts' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.15.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'NonMicrosoftAccountSignInEnabled'; Type = 'DWord'; Value = 0 }
    # 1.15.2 Ensure 'Guided Switch Enabled' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.15.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'GuidedSwitchEnabled'; Type = 'DWord'; Value = 0 }
    # 1.22.1 Ensure 'Enable saving passkeys to the password manager' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.22.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'PasswordManagerPasskeysEnabled'; Type = 'DWord'; Value = 0 }
    # 1.22.2 Ensure 'Enable saving passwords to the password manager' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.22.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'PasswordManagerEnabled'; Type = 'DWord'; Value = 0 }
    # 1.24.1 Ensure 'Enable startup boost' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.24.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'StartupBoostEnabled'; Type = 'DWord'; Value = 0 }
    # 1.32.1 Ensure 'Configure Microsoft Edge Scareware blocker protection' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.32.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'ScarewareBlockerProtectionEnabled'; Type = 'DWord'; Value = 1 }
    # 1.32.2 Ensure 'Configure Microsoft Edge scareware blocker to block sites detected as potential tech scams' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.32.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'ScarewareBlockerBlocksDetectedSitesEnabled'; Type = 'DWord'; Value = 1 }
    # 1.34.1 Ensure 'Configure Microsoft Defender SmartScreen' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.34.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'SmartScreenEnabled'; Type = 'DWord'; Value = 1 }
    # 1.34.2 Ensure 'Configure Microsoft Defender SmartScreen to block potentially unwanted apps' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.34.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'SmartScreenPuaEnabled'; Type = 'DWord'; Value = 1 }
    # 1.34.3 Ensure 'Enable Microsoft Defender SmartScreen DNS requests' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.34.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'SmartScreenDnsRequestsEnabled'; Type = 'DWord'; Value = 1 }
    # 1.34.4 Ensure 'Force Microsoft Defender SmartScreen checks on downloads from trusted sources' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.34.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'SmartScreenForTrustedDownloadsEnabled'; Type = 'DWord'; Value = 1 }
    # 1.34.5 Ensure 'Prevent bypassing Microsoft Defender SmartScreen prompts for sites' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.34.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'PreventSmartScreenPromptOverride'; Type = 'DWord'; Value = 1 }
    # 1.34.6 Ensure 'Prevent bypassing of Microsoft Defender SmartScreen warnings about downloads' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.34.6'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'PreventSmartScreenPromptOverrideForFiles'; Type = 'DWord'; Value = 1 }
    # 1.35.1 Ensure 'Disable Bing chat entry-points on Microsoft Edge Enterprise new tab page' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.35.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'NewTabPageBingChatEnabled'; Type = 'DWord'; Value = 0 }
    # 1.37 Ensure 'Ads setting for sites with intrusive ads' is set to 'Enabled: Block ads on sites with intrusive ads. (Default Value)' (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '1.37'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'AdsSettingForIntrusiveAdsSites'; Type = 'DWord'; Value = 2 }
    # 1.38 Ensure 'Allow download restrictions' is set to 'Enabled: Block malicious downloads' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '1.38'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'DownloadRestrictions'; Type = 'DWord'; Value = 4 }
    # 1.41 Ensure 'Allow Google Cast to connect to Cast devices on all IP addresses' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.41'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'MediaRouterCastAllowAllIPs'; Type = 'DWord'; Value = 0 }
    # 1.42 Ensure 'Allow import of data from other browsers on each Microsoft Edge launch' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.42'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'ImportOnEachLaunch'; Type = 'DWord'; Value = 0 }
    # 1.43 Ensure 'Allow importing of autofill form data' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.43'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'ImportAutofillFormData'; Type = 'DWord'; Value = 0 }
    # 1.44 Ensure 'Allow importing of browser settings' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.44'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'ImportBrowserSettings'; Type = 'DWord'; Value = 0 }
    # 1.45 Ensure 'Allow importing of home page settings' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.45'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'ImportHomepage'; Type = 'DWord'; Value = 0 }
    # 1.46 Ensure 'Allow importing of payment info' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.46'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'ImportPaymentInfo'; Type = 'DWord'; Value = 0 }
    # 1.47 Ensure 'Allow importing of saved passwords' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.47'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'ImportSavedPasswords'; Type = 'DWord'; Value = 0 }
    # 1.48 Ensure 'Allow importing of search engine settings' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.48'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'ImportSearchEngine'; Type = 'DWord'; Value = 0 }
    # 1.49 Ensure 'Allow managed extensions to use the Enterprise Hardware Platform API' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.49'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'EnterpriseHardwarePlatformAPIEnabled'; Type = 'DWord'; Value = 0 }
    # 1.53 Ensure 'Allow personalization of ads, Microsoft Edge, search, news and other Microsoft services by sending browsing history, favorites and collections, usage and other browsing data to Microsoft' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.53'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'PersonalizationReportingEnabled'; Type = 'DWord'; Value = 0 }
    # 1.54 Ensure 'Allow queries to a Browser Network Time service' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.54'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'BrowserNetworkTimeQueriesEnabled'; Type = 'DWord'; Value = 1 }
    # 1.55 Ensure 'Allow remote debugging' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.55'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'RemoteDebuggingAllowed'; Type = 'DWord'; Value = 0 }
    # 1.56 Ensure 'Allow socket pool size randomization for proxies' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.56'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'AllowSocketPoolSizeRandomizationForProxies'; Type = 'DWord'; Value = 1 }
    # 1.57 Ensure 'Allow the audio sandbox to run' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.57'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'AudioSandboxEnabled'; Type = 'DWord'; Value = 1 }
    # 1.59 Ensure 'Allow user feedback' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.59'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'UserFeedbackAllowed'; Type = 'DWord'; Value = 0 }
    # 1.63 Ensure 'Allow Web Authentication requests on sites with broken TLS certificates' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.63'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'AllowWebAuthnWithBrokenTlsCerts'; Type = 'DWord'; Value = 0 }
    # 1.64 Ensure 'Allow websites to query for available payment methods' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.64'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'PaymentMethodQueryEnabled'; Type = 'DWord'; Value = 0 }
    # 1.66 Ensure 'Automatically import another browser's data and settings at first run' is set to 'Enabled: Disables automatic import, and the import section of the first-run experience is skipped' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '1.66'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'AutoImportAtFirstRun'; Type = 'DWord'; Value = 4 }
    # 1.67 Ensure 'Automatically open downloaded MHT or MHTML files from the web in Internet Explorer mode' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.67'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'InternetExplorerIntegrationZoneIdentifierMhtFileAllowed'; Type = 'DWord'; Value = 0 }
    # 1.69 Ensure 'Block tracking of users' web-browsing activity' is set to 'Enabled: Balanced (Blocks harmful trackers and trackers from sites user has not visited; content and ads will be less personalized)' or higher (Automated)
    #   Benchmark: REG_DWORD value of 2 or 3
    @{ Id = '1.69'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'TrackingPrevention'; Type = 'DWord'; Value = 2; Allow = @(2, 3) }
    # 1.71 Ensure 'Clear browsing data when Microsoft Edge closes' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.71'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'ClearBrowsingDataOnExit'; Type = 'DWord'; Value = 0 }
    # 1.72 Ensure 'Clear cached images and files when Microsoft Edge closes' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.72'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'ClearCachedImagesAndFilesOnExit'; Type = 'DWord'; Value = 0 }
    # 1.73 Ensure 'Clear history for IE and IE mode every time you exit' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.73'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'InternetExplorerModeclearDataOnExitEnabled'; Type = 'DWord'; Value = 0 }
    # 1.74 Ensure 'Configure browser process code integrity guard setting' is set to 'Enabled: Enable code integrity guard enforcement in the browser process.' (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '1.74'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'browserCodeIntegritySetting'; Type = 'DWord'; Value = 2 }
    # 1.75 Ensure 'Configure InPrivate mode availability' is set to 'Enabled: InPrivate mode disabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.75'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'InPrivateModeAvailability'; Type = 'DWord'; Value = 1 }
    # 1.79 Ensure 'Configure the list of types that are excluded from synchronization' is set to 'Enabled' (Automated)
    #   Benchmark: REG_SZ value of passwords
    @{ Id = '1.79'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge\SyncTypesListDisabled'; Name = '1'; Type = 'String'; Value = 'passwords' }
    # 1.80 Ensure 'Configure the Share experience' is set to 'Enabled: Don't allow using the Share experience' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.80'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'ConfigureShare'; Type = 'DWord'; Value = 1 }
    # 1.81 Ensure 'Continue running background apps after Microsoft Edge closes' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.81'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'BackgroundModeEnabled'; Type = 'DWord'; Value = 0 }
    # 1.82 Ensure 'Control communication with the Experimentation and Configuration Service' is set to 'Enabled: Disable communication with the Experimentation and Configuration Service' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.82'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'ExperimentationAndConfigurationServiceControl'; Type = 'DWord'; Value = 0 }
    # 1.88 Ensure 'Delete old browser data on migration' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.88'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'DeleteDataOnMigration'; Type = 'DWord'; Value = 0 }
    # 1.89 Ensure 'Disable saving browser history' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.89'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'SavingBrowserHistoryDisabled'; Type = 'DWord'; Value = 0 }
    # 1.90 Ensure 'Disable synchronization of data using Microsoft sync services' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.90'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'SyncDisabled'; Type = 'DWord'; Value = 1 }
    # 1.91 Ensure 'DNS interception checks enabled' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.91'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'DNSInterceptionChecksEnabled'; Type = 'DWord'; Value = 1 }
    # 1.92 Ensure 'Dynamic Code Settings' is set to 'Enabled: Prevent the browser process from creating dynamic code' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.92'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'DynamicCodeSettings'; Type = 'DWord'; Value = 1 }
    # 1.93 Ensure 'Edge 3P SERP Telemetry Enabled' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.93'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'Edge3PSerpTelemetryEnabled'; Type = 'DWord'; Value = 0 }
    # 1.94 Ensure 'Enable Application Bound Encryption' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.94'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'ApplicationBoundEncryptionEnabled'; Type = 'DWord'; Value = 1 }
    # 1.95 Ensure 'Enable AutoFill for addresses' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.95'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'AutofillAddressEnabled'; Type = 'DWord'; Value = 0 }
    # 1.96 Ensure 'Enable AutoFill for payment instruments' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.96'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'AutofillCreditCardEnabled'; Type = 'DWord'; Value = 0 }
    # 1.97 Ensure 'Enable browser legacy extension point blocking' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.97'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'BrowserLegacyExtensionPointsBlockingEnabled'; Type = 'DWord'; Value = 1 }
    # 1.98 Ensure 'Enable clipboard suggestions in the address bar' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.98'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'AddressBarClipboardSuggestEnabled'; Type = 'DWord'; Value = 0 }
    # 1.99 Ensure 'Enable component updates in Microsoft Edge' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.99'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'ComponentUpdatesEnabled'; Type = 'DWord'; Value = 1 }
    # 1.101 Ensure 'Enable deleting browser and download history' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.101'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'AllowDeletingBrowserHistory'; Type = 'DWord'; Value = 0 }
    # 1.103 Ensure 'Enable globally scoped HTTP auth cache' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.103'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'GloballyScopeHTTPAuthCacheEnabled'; Type = 'DWord'; Value = 0 }
    # 1.105 Ensure 'Enable network prediction' is set to 'Enabled: Don't predict network actions on any network connection' (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '1.105'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'NetworkPredictionOptions'; Type = 'DWord'; Value = 2 }
    # 1.107 Ensure 'Enable profile creation from the Identity flyout menu or the Settings page' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.107'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'BrowserAddProfileEnabled'; Type = 'DWord'; Value = 0 }
    # 1.109 Ensure 'Enable resolution of navigation errors using a web service' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.109'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'ResolveNavigationErrorsUseWebService'; Type = 'DWord'; Value = 0 }
    # 1.111 Ensure 'Enable security warnings for command-line flags' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.111'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'CommandLineFlagSecurityWarningsEnabled'; Type = 'DWord'; Value = 1 }
    # 1.113 Ensure 'Enable site isolation for every site' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.113'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'SitePerProcess'; Type = 'DWord'; Value = 1 }
    # 1.114 Ensure 'Enable strict MIME type checking for worker scripts' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.114'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'StrictMimetypeCheckForWorkerScriptsEnabled'; Type = 'DWord'; Value = 1 }
    # 1.115 Ensure 'Enable tab organization suggestions' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.115'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'TabServicesEnabled'; Type = 'DWord'; Value = 0 }
    # 1.116 Ensure 'Enable the Copilot new tab page' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.116'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'CopilotNewTabPageEnabled'; Type = 'DWord'; Value = 0 }
    # 1.117 Ensure 'Enable the Search bar' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.117'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'SearchbarAllowed'; Type = 'DWord'; Value = 0 }
    # 1.119 Ensure 'Enable upload files from mobile in Microsoft Edge desktop' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.119'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'UploadFromPhoneEnabled'; Type = 'DWord'; Value = 0 }
    # 1.120 Ensure 'Enable use of ephemeral profiles' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.120'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'ForceEphemeralProfiles'; Type = 'DWord'; Value = 0 }
    # 1.122 Ensure 'Enable warnings for insecure forms' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.122'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'InsecureFormsWarningsEnabled'; Type = 'DWord'; Value = 1 }
    # 1.123 Ensure 'Enables DALL-E themes generation' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.123'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'AIGenThemesEnabled'; Type = 'DWord'; Value = 0 }
    # 1.126 Ensure 'Enhance the security state in Microsoft Edge' is set to 'Enabled: Balanced mode' or higher (Automated)
    #   Benchmark: REG_DWORD value of 1 or 2
    @{ Id = '1.126'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'EnhanceSecurityMode'; Type = 'DWord'; Value = 1; Allow = @(1, 2) }
    # 1.128 Ensure 'Hide the First-run experience and splash screen' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.128'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'HideFirstRunExperience'; Type = 'DWord'; Value = 1 }
    # 1.129 Ensure 'In-app support Enabled' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.129'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'InAppSupportEnabled'; Type = 'DWord'; Value = 0 }
    # 1.132 Ensure 'Notify a user that a browser restart is recommended or required for pending updates' is set to 'Enabled: Required - Show a recurring prompt to the user indicating that a restart is required' (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '1.132'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'RelaunchNotification'; Type = 'DWord'; Value = 2 }
    # 1.133 Ensure 'Set disk cache size, in bytes' is set to 'Enabled: 250609664' (Automated)
    #   Benchmark: REG_DWORD value of 250609664
    @{ Id = '1.133'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'DiskCacheSize'; Type = 'DWord'; Value = 250609664 }
    # 1.134 Ensure 'Set the time period for update notifications' is set to 'Enabled: 86400000' (Automated)
    #   Benchmark: REG_DWORD value of 86400000
    @{ Id = '1.134'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'RelaunchNotificationPeriod'; Type = 'DWord'; Value = 86400000 }
    # 1.135 Ensure 'Shopping in Microsoft Edge Enabled' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.135'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'EdgeShoppingAssistantEnabled'; Type = 'DWord'; Value = 0 }
    # 1.137 Ensure 'Show Microsoft Rewards experiences' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.137'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'ShowMicrosoftRewards'; Type = 'DWord'; Value = 0 }
    # 1.138 Ensure 'Show the Reload in Internet Explorer mode button in the toolbar' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.138'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'InternetExplorerModeToolbarButtonEnabled'; Type = 'DWord'; Value = 0 }
    # 1.139 Ensure 'Specifies whether SharedArrayBuffers can be used in a non cross-origin-isolated context' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.139'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'SharedArrayBufferUnrestrictedAccessAllowed'; Type = 'DWord'; Value = 0 }
    # 1.142 Ensure 'Standalone Sidebar Enabled' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.142'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'StandaloneHubsSidebarEnabled'; Type = 'DWord'; Value = 0 }
    # 1.143 Ensure 'Suggest similar pages when a webpage can’t be found' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.143'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'AlternateErrorPagesEnabled'; Type = 'DWord'; Value = 0 }
    # 1.144 Ensure 'Suppress the unsupported OS warning' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.144'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'SuppressUnsupportedOSWarning'; Type = 'DWord'; Value = 0 }
    # 1.146 Ensure 'Wait for Internet Explorer mode tabs to completely unload before ending the browser session' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.146'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Edge'; Name = 'InternetExplorerIntegrationAlwayswaitForUnload'; Type = 'DWord'; Value = 0 }
    # 3.1.1 Ensure 'Update policy override default' is set to 'Enabled: Automatic silent updates only' or Higher (Automated)
    #   Benchmark: REG_DWORD value of 1 or 3
    @{ Id = '3.1.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\EdgeUpdate'; Name = 'UpdateDefault'; Type = 'DWord'; Value = 1; Allow = @(1, 3) }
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
    Write-Progress -Activity 'CIS Microsoft Edge Benchmark v5.0.0 (archived) - Level 1' -Status ('Setting ' + $Done + ' of ' + $Total + ': ' + $Id) -PercentComplete ([Math]::Min(100, 100 * $Done / $Total))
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
Write-Progress -Activity 'CIS Microsoft Edge Benchmark v5.0.0 (archived) - Level 1' -Completed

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
