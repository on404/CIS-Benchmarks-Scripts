#Requires -Version 5.1
#Requires -RunAsAdministrator
<#
  CIS Microsoft Windows 11 Enterprise Benchmark v5.1.1 - Level 2
  Applies the registry settings for this level. Made by cis_repo_builder.py.
  Preview without changing anything:   .\l2_windows_11_enterprise_v5.ps1 -WhatIf
  Audit only, change nothing:         .\l2_windows_11_enterprise_v5.ps1 -Audit
  Undo an earlier run:                .\l2_windows_11_enterprise_v5.ps1 -Undo .\l2_windows_11_enterprise_v5-backup-DATE.json
  Test on a virtual machine before you use it on real computers.
#>
[CmdletBinding(SupportsShouldProcess)]
param(
    [switch]$Force,     # run even if this is a different version of Windows
    [switch]$Audit,     # compare the registry with the benchmark and write a report; change nothing
    [string]$Undo,      # put back the old values saved in this backup file by an earlier run
    [switch]$NoBackup   # do not save the old values before changing them
)

$expected = 'Windows 11(?! R2)(?![\d.])'
$caption = (Get-CimInstance Win32_OperatingSystem).Caption
if ($expected -and $caption -notmatch $expected -and -not $Force) {
    throw ('This script is for Microsoft Windows 11 Enterprise, but this computer runs ' + $caption + '. Use -Force to run it anyway.')
}

# Machine settings (HKLM)
$l2hklm = @(
    # 2.3.4.1 Ensure 'Devices: Prevent users from installing printer drivers' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '2.3.4.1'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\Print\Providers\LanMan Print Services\Servers'; Name = 'AddPrinterDrivers'; Type = 'DWord'; Value = 1 }
    # 2.3.7.1 Ensure 'Interactive logon: Do not require CTRL+ALT+DEL' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of `0
    @{ Id = '2.3.7.1'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System'; Name = 'DisableCAD'; Type = 'DWord'; Value = 0 }
    # 2.3.7.6 Ensure 'Interactive logon: Number of previous logons to cache (in case domain controller is not available)' is set to '4 or fewer logon(s)' (Automated)
    #   Benchmark: REG_SZ value of 4 or less
    @{ Id = '2.3.7.6'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon'; Name = 'CachedLogonsCount'; Type = 'String'; Value = '4' }
    # 2.3.14.1 Ensure 'System cryptography: Force strong key protection for user keys stored on the computer' is set to 'User is prompted when the key is first used' or higher (Automated)
    #   Benchmark: REG_DWORD value of 1 or 2
    @{ Id = '2.3.14.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Cryptography'; Name = 'ForceKeyProtection'; Type = 'DWord'; Value = 1 }
    # 5.1 Ensure 'Bluetooth Audio Gateway Service (BTAGService)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '5.1'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\BTAGService'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.2 Ensure 'Bluetooth Support Service (bthserv)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '5.2'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\bthserv'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.4 Ensure 'Downloaded Maps Manager (MapsBroker)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '5.4'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\MapsBroker'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.5 Ensure 'GameInput Service (GameInputSvc)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '5.5'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\GameInputSvc'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.6 Ensure 'Geolocation Service (lfsvc)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '5.6'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\lfsvc'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.9 Ensure 'Link-Layer Topology Discovery Mapper (lltdsvc)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '5.9'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\lltdsvc'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.11 Ensure 'Microsoft iSCSI Initiator Service (MSiSCSI)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '5.11'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\MSiSCSI'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.13 Ensure 'Peer Name Resolution Protocol (PNRPsvc)' is set to 'Disabled' or 'Not Installed' (Automated)
    #   Benchmark: REG_DWORD value of 4 or that the key does not exist
    @{ Id = '5.13'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\PNRPsvc'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.14 Ensure 'Peer Networking Grouping (p2psvc)' is set to 'Disabled' or 'Not Installed' (Automated)
    #   Benchmark: REG_DWORD value of 4 or that the key does not exist
    @{ Id = '5.14'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\p2psvc'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.15 Ensure 'Peer Networking Identity Manager (p2pimsvc)' is set to 'Disabled' or 'Not Installed' (Automated)
    #   Benchmark: REG_DWORD value of 4 or that the key does not exist
    @{ Id = '5.15'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\p2pimsvc'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.16 Ensure 'PNRP Machine Name Publication Service (PNRPAutoReg)' is set to 'Disabled' or 'Not Installed' (Automated)
    #   Benchmark: REG_DWORD value of 4 or that the key does not exist
    @{ Id = '5.16'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\PNRPAutoReg'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.17 Ensure 'Print Spooler (Spooler)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '5.17'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\Spooler'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.18 Ensure 'Problem Reports and Solutions Control Panel Support (wercplsupport)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '5.18'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\wercplsupport'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.19 Ensure 'Remote Access Auto Connection Manager (RasAuto)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '5.19'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\RasAuto'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.20 Ensure 'Remote Desktop Configuration (SessionEnv)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '5.20'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\SessionEnv'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.21 Ensure 'Remote Desktop Services (TermService)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '5.21'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\TermService'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.22 Ensure 'Remote Desktop Services UserMode Port Redirector (UmRdpService)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '5.22'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\UmRdpService'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.24 Ensure 'Remote Registry (RemoteRegistry)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '5.24'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\RemoteRegistry'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.26 Ensure 'Server (LanmanServer)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '5.26'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\LanmanServer'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.28 Ensure 'SNMP Service (SNMP)' is set to 'Disabled' or 'Not Installed' (Automated)
    #   Benchmark: REG_DWORD value of 4 or that the key does not exist
    @{ Id = '5.28'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\SNMP'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.33 Ensure 'Windows Error Reporting Service (WerSvc)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '5.33'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\WerSvc'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.34 Ensure 'Windows Event Collector (Wecsvc)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '5.34'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\Wecsvc'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.37 Ensure 'Windows Push Notifications System Service (WpnService)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '5.37'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\WpnService'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.38 Ensure 'Windows PushToInstall Service (PushToInstall)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '5.38'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\PushToInstall'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.39 Ensure 'Windows Remote Management (WS-Management) (WinRM)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '5.39'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\WinRM'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 18.1.3 Ensure 'Allow Online Tips' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.1.3'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer'; Name = 'AllowOnlineTips'; Type = 'DWord'; Value = 0 }
    # 18.5.4 Ensure 'MSS: (DisableSavePassword) Prevent the dial-up password from being saved' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.5.4'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\RasMan\Parameters'; Name = 'DisableSavePassword'; Type = 'DWord'; Value = 1 }
    # 18.5.6 Ensure 'MSS: (KeepAliveTime) How often keep-alive packets are sent in milliseconds' is set to 'Enabled: 300,000 or 5 minutes' (Automated)
    #   Benchmark: REG_DWORD value of 300000
    @{ Id = '18.5.6'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\Tcpip\Parameters'; Name = 'KeepAliveTime'; Type = 'DWord'; Value = 300000 }
    # 18.5.8 Ensure 'MSS: (PerformRouterDiscovery) Allow IRDP to detect and configure Default Gateway addresses' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.5.8'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\Tcpip\Parameters'; Name = 'PerformRouterDiscovery'; Type = 'DWord'; Value = 0 }
    # 18.5.10 Ensure 'MSS: (TcpMaxDataRetransmissions IPv6) How many times unacknowledged data is retransmitted' is set to 'Enabled: 3' (Automated)
    #   Benchmark: REG_DWORD value of 3
    @{ Id = '18.5.10'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\TCPIP6\Parameters'; Name = 'TcpMaxDataRetransmissions'; Type = 'DWord'; Value = 3 }
    # 18.5.11 Ensure 'MSS: (TcpMaxDataRetransmissions) How many times unacknowledged data is retransmitted' is set to 'Enabled: 3' (Automated)
    #   Benchmark: REG_DWORD value of 3
    @{ Id = '18.5.11'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\Tcpip\Parameters'; Name = 'TcpMaxDataRetransmissions'; Type = 'DWord'; Value = 3 }
    # 18.6.4.3 Ensure 'Turn off default IPv6 DNS Servers' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.6.4.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\DNSClient'; Name = 'DisableIPv6DefaultDnsServers'; Type = 'DWord'; Value = 1 }
    # 18.6.5.1 Ensure 'Enable Font Providers' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.6.5.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\System'; Name = 'EnableFontProviders'; Type = 'DWord'; Value = 0 }
    # 18.6.9.1 Ensure 'Turn on Mapper I/O (LLTDIO) driver' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.6.9.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\LLTD'; Name = 'AllowLLTDIOOnDomain'; Type = 'DWord'; Value = 0 }
    @{ Id = '18.6.9.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\LLTD'; Name = 'AllowLLTDIOOnPublicNet'; Type = 'DWord'; Value = 0 }
    @{ Id = '18.6.9.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\LLTD'; Name = 'EnableLLTDIO'; Type = 'DWord'; Value = 0 }
    @{ Id = '18.6.9.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\LLTD'; Name = 'ProhibitLLTDIOOnPrivateNet'; Type = 'DWord'; Value = 0 }
    # 18.6.9.2 Ensure 'Turn on Responder (RSPNDR) driver' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.6.9.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\LLTD'; Name = 'AllowRspndrOnDomain'; Type = 'DWord'; Value = 0 }
    @{ Id = '18.6.9.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\LLTD'; Name = 'AllowRspndrOnPublicNet'; Type = 'DWord'; Value = 0 }
    @{ Id = '18.6.9.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\LLTD'; Name = 'EnableRspndr'; Type = 'DWord'; Value = 0 }
    @{ Id = '18.6.9.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\LLTD'; Name = 'ProhibitRspndrOnPrivateNet'; Type = 'DWord'; Value = 0 }
    # 18.6.10.2 Ensure 'Turn off Microsoft Peer-to-Peer Networking Services' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.6.10.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Peernet'; Name = 'Disabled'; Type = 'DWord'; Value = 1 }
    # 18.6.19.2.1 Disable IPv6 (Ensure TCPIP6 Parameter 'DisabledComponents' is set to '0xff (255)') (Automated)
    #   Benchmark: REG_DWORD value of 255
    @{ Id = '18.6.19.2.1'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\TCPIP6\Parameters'; Name = 'DisabledComponents'; Type = 'DWord'; Value = 255 }
    # 18.6.20.1 Ensure 'Configuration of wireless settings using Windows Connect Now' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.6.20.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\WCN\Registrars'; Name = 'EnableRegistrars'; Type = 'DWord'; Value = 0 }
    @{ Id = '18.6.20.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\WCN\Registrars'; Name = 'DisableUPnPRegistrar'; Type = 'DWord'; Value = 0 }
    @{ Id = '18.6.20.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\WCN\Registrars'; Name = 'DisableInBand802DOT11Registrar'; Type = 'DWord'; Value = 0 }
    @{ Id = '18.6.20.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\WCN\Registrars'; Name = 'DisableFlashConfigRegistrar'; Type = 'DWord'; Value = 0 }
    @{ Id = '18.6.20.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\WCN\Registrars'; Name = 'DisableWPDRegistrar'; Type = 'DWord'; Value = 0 }
    # 18.6.20.2 Ensure 'Prohibit access of the Windows Connect Now wizards' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.6.20.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\WCN\UI'; Name = 'DisableWcnUi'; Type = 'DWord'; Value = 1 }
    # 18.7.9 Ensure 'Configure Windows protected print' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.7.9'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Printers\WPP'; Name = 'WindowsProtectedPrintGroupPolicyState'; Type = 'DWord'; Value = 1 }
    # 18.7.14 Ensure 'Require IPPS for IPP printers' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.7.14'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Printers\IPP'; Name = 'RequireIpps'; Type = 'DWord'; Value = 1 }
    # 18.7.15 Ensure 'Set TLS/SSL security policy for IPP printers: Disallow invalid certificate authority' is set to 'Enabled: Checked' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.7.15'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Printers\IPP'; Name = 'SecurityFlagsBlockUnknownCA'; Type = 'DWord'; Value = 1 }
    # 18.7.16 Ensure 'Set TLS/SSL security policy for IPP printers: Disallow non-server certificates' is set to 'Enabled: Checked' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.7.16'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Printers\IPP'; Name = 'SecurityFlagsBlockCertWrongUsage'; Type = 'DWord'; Value = 1 }
    # 18.7.17 Ensure 'Set TLS/SSL security policy for IPP printers: Disallow invalid certificate common name' is set to 'Enabled: Checked' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.7.17'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Printers\IPP'; Name = 'SecurityFlagsBlockCertCNInvalid'; Type = 'DWord'; Value = 1 }
    # 18.7.18 Ensure 'Set TLS/SSL security policy for IPP printers: Disallow invalid certificate date' is set to 'Enabled: Checked' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.7.18'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Printers\IPP'; Name = 'SecurityFlagsBlockCertDateInvalid'; Type = 'DWord'; Value = 1 }
    # 18.8.1.1 Ensure 'Turn off notifications network usage' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.8.1.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\PushNotifications'; Name = 'NoCloudApplicationNotification'; Type = 'DWord'; Value = 1 }
    # 18.8.2 Ensure 'Remove Personalized Website Recommendations from the Recommended section in the Start Menu' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.8.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Explorer'; Name = 'HideRecommendedPersonalizedSites'; Type = 'DWord'; Value = 1 }
    # 18.9.20.1.1 Ensure 'Turn off access to the Store' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.9.20.1.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Explorer'; Name = 'NoUseStoreOpenWith'; Type = 'DWord'; Value = 1 }
    # 18.9.20.1.3 Ensure 'Turn off handwriting personalization data sharing' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.9.20.1.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\TabletPC'; Name = 'PreventHandwritingDataSharing'; Type = 'DWord'; Value = 1 }
    # 18.9.20.1.4 Ensure 'Turn off handwriting recognition error reporting' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.9.20.1.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\HandwritingErrorReports'; Name = 'PreventHandwritingErrorReports'; Type = 'DWord'; Value = 1 }
    # 18.9.20.1.5 Ensure 'Turn off Internet Connection Wizard if URL connection is referring to Microsoft.com' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.9.20.1.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Internet Connection Wizard'; Name = 'ExitOnMSICW'; Type = 'DWord'; Value = 1 }
    # 18.9.20.1.7 Ensure 'Turn off printing over HTTP' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.9.20.1.7'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Printers'; Name = 'DisableHTTPPrinting'; Type = 'DWord'; Value = 1 }
    # 18.9.20.1.8 Ensure 'Turn off Registration if URL connection is referring to Microsoft.com' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.9.20.1.8'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Registration Wizard Control'; Name = 'NoRegistration'; Type = 'DWord'; Value = 1 }
    # 18.9.20.1.9 Ensure 'Turn off Search Companion content file updates' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.9.20.1.9'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\SearchCompanion'; Name = 'DisableContentFileUpdates'; Type = 'DWord'; Value = 1 }
    # 18.9.20.1.10 Ensure 'Turn off the "Order Prints" picture task' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.9.20.1.10'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer'; Name = 'NoOnlinePrintsWizard'; Type = 'DWord'; Value = 1 }
    # 18.9.20.1.11 Ensure 'Turn off the "Publish to Web" task for files and folders' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.9.20.1.11'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer'; Name = 'NoPublishingWizard'; Type = 'DWord'; Value = 1 }
    # 18.9.20.1.12 Ensure 'Turn off the Windows Messenger Customer Experience Improvement Program' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '18.9.20.1.12'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Messenger\Client'; Name = 'CEIP'; Type = 'DWord'; Value = 2 }
    # 18.9.20.1.13 Ensure 'Turn off Windows Customer Experience Improvement Program' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.9.20.1.13'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\SQMClient\Windows'; Name = 'CEIPEnable'; Type = 'DWord'; Value = 0 }
    # 18.9.20.1.14 Ensure 'Turn off Windows Error Reporting' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1 (Disabled) and 0 (DoReport)
    @{ Id = '18.9.20.1.14'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Windows Error Reporting'; Name = 'Disabled'; Type = 'DWord'; Value = 1 }
    @{ Id = '18.9.20.1.14'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\PCHealth\ErrorReporting'; Name = 'DoReport'; Type = 'DWord'; Value = 0 }
    # 18.9.23.1 Ensure 'Support device authentication using certificate' is set to 'Enabled: Automatic' (Automated)
    #   Benchmark: REG_DWORD value of 0 (DevicePKInitBehavior) and 1 (DevicePKInitEnabled)
    @{ Id = '18.9.23.1'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System\kerberos\parameters'; Name = 'DevicePKInitBehavior'; Type = 'DWord'; Value = 0 }
    @{ Id = '18.9.23.1'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System\kerberos\parameters'; Name = 'DevicePKInitEnabled'; Type = 'DWord'; Value = 1 }
    # 18.9.28.1 Ensure 'Disallow copying of user input methods to the system account for sign-in' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.9.28.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Control Panel\International'; Name = 'BlockUserInputMethodsForSignIn'; Type = 'DWord'; Value = 1 }
    # 18.9.33.1 Ensure 'Allow Clipboard synchronization across devices' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.9.33.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\System'; Name = 'AllowCrossDeviceClipboard'; Type = 'DWord'; Value = 0 }
    # 18.9.33.2 Ensure 'Allow upload of User Activities' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.9.33.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\System'; Name = 'UploadUserActivities'; Type = 'DWord'; Value = 0 }
    # 18.9.49.5.1 Ensure 'Microsoft Support Diagnostic Tool: Turn on MSDT interactive communication with support provider' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.9.49.5.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\ScriptedDiagnosticsProvider\Policy'; Name = 'DisableQueryRemoteServer'; Type = 'DWord'; Value = 0 }
    # 18.9.49.11.1 Ensure 'Enable/Disable PerfTrack' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.9.49.11.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\WDI\{9c5a40da-b965-4fc3-8781-88dd50a6299d}'; Name = 'ScenarioExecutionEnabled'; Type = 'DWord'; Value = 0 }
    # 18.9.51.1 Ensure 'Turn off the advertising ID' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.9.51.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\AdvertisingInfo'; Name = 'DisabledByGroupPolicy'; Type = 'DWord'; Value = 1 }
    # 18.10.3.1 Ensure 'Turn off API Sampling' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.3.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\AppCompat'; Name = 'DisableAPISamping'; Type = 'DWord'; Value = 1 }
    # 18.10.3.2 Ensure 'Turn off Application Footprint' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.3.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\AppCompat'; Name = 'DisableApplicationFootprint'; Type = 'DWord'; Value = 1 }
    # 18.10.3.3 Ensure 'Turn off Install Tracing' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.3.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\AppCompat'; Name = 'DisableInstallTracing'; Type = 'DWord'; Value = 1 }
    # 18.10.4.1 Ensure 'Allow a Windows app to share application data between users' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.4.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\AppModel\StateManager'; Name = 'AllowSharedLocalAppData'; Type = 'DWord'; Value = 0 }
    # 18.10.6.2 Ensure 'Block launching Universal Windows apps with Windows Runtime API access from hosted content.' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.6.2'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System'; Name = 'BlockHostedAppAccessWinRT'; Type = 'DWord'; Value = 1 }
    # 18.10.11.1 Ensure 'Allow Use of Camera' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.11.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Camera'; Name = 'AllowCamera'; Type = 'DWord'; Value = 0 }
    # 18.10.13.2 Ensure 'Turn off cloud optimized content' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.13.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\CloudContent'; Name = 'DisableCloudOptimizedContent'; Type = 'DWord'; Value = 1 }
    # 18.10.16.2 Ensure 'Configure Authenticated Proxy usage for the Connected User Experience and Telemetry service' is set to 'Enabled: Disable Authenticated Proxy usage' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.16.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\DataCollection'; Name = 'DisableEnterpriseAuthProxy'; Type = 'DWord'; Value = 1 }
    # 18.10.16.4 Ensure 'Enable OneSettings Auditing' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.16.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\DataCollection'; Name = 'EnableOneSettingsAuditing'; Type = 'DWord'; Value = 1 }
    # 18.10.16.5 Ensure 'Limit Diagnostic Log Collection' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.16.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\DataCollection'; Name = 'LimitDiagnosticLogCollection'; Type = 'DWord'; Value = 1 }
    # 18.10.16.6 Ensure 'Limit Dump Collection' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.16.6'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\DataCollection'; Name = 'LimitDumpCollection'; Type = 'DWord'; Value = 1 }
    # 18.10.18.1 Ensure 'Enable App Installer' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.18.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\AppInstaller'; Name = 'EnableAppInstaller'; Type = 'DWord'; Value = 0 }
    # 18.10.18.7 Ensure 'Enable Windows Package Manager command line interfaces' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.18.7'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\AppInstaller'; Name = 'EnableWindowsPackageManagerCommandLineInterfaces'; Type = 'DWord'; Value = 0 }
    # 18.10.29.3 Ensure 'Turn off account-based insights, recent, favorite, and recommended files in File Explorer' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.29.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Explorer'; Name = 'DisableGraphRecentItems'; Type = 'DWord'; Value = 1 }
    # 18.10.36.1 Ensure 'Turn off location' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.36.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\LocationAndSensors'; Name = 'DisableLocation'; Type = 'DWord'; Value = 1 }
    # 18.10.40.1 Ensure 'Allow Message Service Cloud Sync' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.40.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Messaging'; Name = 'AllowMessageSync'; Type = 'DWord'; Value = 0 }
    # 18.10.49.1 Ensure 'Enable news and interests on the taskbar' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.49.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Windows Feeds'; Name = 'EnableFeeds'; Type = 'DWord'; Value = 0 }
    # 18.10.50.1 Ensure 'Prevent the usage of OneDrive for file storage' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.50.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\OneDrive'; Name = 'DisableFileSyncNGSC'; Type = 'DWord'; Value = 1 }
    # 18.10.56.1 Ensure 'Turn off Push To Install service' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.56.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\PushToInstall'; Name = 'DisablePushToInstall'; Type = 'DWord'; Value = 1 }
    # 18.10.57.2.2 Ensure 'Disable Cloud Clipboard integration for server-to-client data transfer' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.57.2.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services\Client'; Name = 'DisableCloudClipboardIntegration'; Type = 'DWord'; Value = 1 }
    # 18.10.57.3.2.1 Ensure 'Allow users to connect remotely by using Remote Desktop Services' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.57.3.2.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services'; Name = 'fDenyTSConnections'; Type = 'DWord'; Value = 1 }
    # 18.10.57.3.3.1 Ensure 'Allow UI Automation redirection' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.57.3.3.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services'; Name = 'EnableUiaRedirection'; Type = 'DWord'; Value = 0 }
    # 18.10.57.3.3.2 Ensure 'Do not allow COM port redirection' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.57.3.3.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services'; Name = 'fDisableCcm'; Type = 'DWord'; Value = 1 }
    # 18.10.57.3.3.4 Ensure 'Do not allow location redirection' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.57.3.3.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services'; Name = 'fDisableLocationRedir'; Type = 'DWord'; Value = 1 }
    # 18.10.57.3.3.5 Ensure 'Do not allow LPT port redirection' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.57.3.3.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services'; Name = 'fDisableLPT'; Type = 'DWord'; Value = 1 }
    # 18.10.57.3.3.6 Ensure 'Do not allow supported Plug and Play device redirection' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.57.3.3.6'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services'; Name = 'fDisablePNPRedir'; Type = 'DWord'; Value = 1 }
    # 18.10.57.3.3.7 Ensure 'Do not allow WebAuthn redirection' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.57.3.3.7'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services'; Name = 'fDisableWebAuthn'; Type = 'DWord'; Value = 1 }
    # 18.10.57.3.3.8 Ensure 'Restrict clipboard transfer from server to client' is set to 'Enabled: Disable clipboard transfers from server to client' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.57.3.3.8'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services'; Name = 'SCClipLevel'; Type = 'DWord'; Value = 0 }
    # 18.10.59.2 Ensure 'Allow Cloud Search' is set to 'Enabled: Disable Cloud Search' (Automated)
    #   Benchmark: REG_DWORD value of 0 or that the key does not exist
    @{ Id = '18.10.59.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Windows Search'; Name = 'AllowCloudSearch'; Type = 'DWord'; Value = 0 }
    # 18.10.59.7 Ensure 'Allow search highlights' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.59.7'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Windows Search'; Name = 'EnableDynamicContentInWSB'; Type = 'DWord'; Value = 0 }
    # 18.10.63.1 Ensure 'Turn off KMS Client Online AVS Validation' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.63.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\CurrentVersion\Software Protection Platform'; Name = 'NoGenTicket'; Type = 'DWord'; Value = 1 }
    # 18.10.66.1 Ensure 'Disable all apps from Microsoft Store' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.66.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\WindowsStore'; Name = 'DisableStoreApps'; Type = 'DWord'; Value = 1 }
    # 18.10.66.4 Ensure 'Turn off the Store application' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.66.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\WindowsStore'; Name = 'RemoveWindowsStore'; Type = 'DWord'; Value = 1 }
    # 18.10.72.1 Ensure 'Allow widgets' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.72.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Dsh'; Name = 'AllowNewsAndInterests'; Type = 'DWord'; Value = 0 }
    # 18.10.81.1 Ensure 'Allow suggested apps in Windows Ink Workspace' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.81.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\WindowsInkWorkspace'; Name = 'AllowSuggestedAppsInWindowsInkWorkspace'; Type = 'DWord'; Value = 0 }
    # 18.10.82.3 Ensure 'Prevent Internet Explorer security prompt for Windows Installer scripts' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.82.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Installer'; Name = 'SafeForScripting'; Type = 'DWord'; Value = 0 }
    # 18.10.88.1 Ensure 'Turn on PowerShell Script Block Logging' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.88.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\PowerShell\ScriptBlockLogging'; Name = 'EnableScriptBlockLogging'; Type = 'DWord'; Value = 1 }
    # 18.10.88.2 Ensure 'Turn on PowerShell Transcription' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.88.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\PowerShell\Transcription'; Name = 'EnableTranscripting'; Type = 'DWord'; Value = 1 }
    # 18.10.90.2.2 Ensure 'Allow remote server management through WinRM' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.90.2.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\WinRM\Service'; Name = 'AllowAutoConfig'; Type = 'DWord'; Value = 0 }
    # 18.10.91.1 Ensure 'Allow Remote Shell Access' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.91.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\WinRM\Service\WinRS'; Name = 'AllowRemoteShellAccess'; Type = 'DWord'; Value = 0 }
    # 18.10.92.2 Ensure 'Allow mapping folders into Windows Sandbox' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.92.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Sandbox'; Name = 'AllowWriteToMappedFolders'; Type = 'DWord'; Value = 0 }
)

# User settings (applied to every user profile that is loaded)
$l2hku = @(
    # 19.6.6.1.1 Ensure 'Turn off Help Experience Improvement Program' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '19.6.6.1.1'; Role = ''; Key = 'Software\Policies\Microsoft\Assistance\Client\1.0'; Name = 'NoImplicitFeedback'; Type = 'DWord'; Value = 1 }
    # 19.7.8.3 Ensure 'Do not use diagnostic data for tailored experiences' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '19.7.8.3'; Role = ''; Key = 'Software\Policies\Microsoft\Windows\CloudContent'; Name = 'DisableTailoredExperiencesWithDiagnosticData'; Type = 'DWord'; Value = 1 }
    # 19.7.8.4 Ensure 'Turn off all Windows spotlight features' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '19.7.8.4'; Role = ''; Key = 'Software\Policies\Microsoft\Windows\CloudContent'; Name = 'DisableWindowsSpotlightFeatures'; Type = 'DWord'; Value = 1 }
    # 19.7.46.2.1 Ensure 'Prevent Codec Download' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '19.7.46.2.1'; Role = ''; Key = 'Software\Policies\Microsoft\WindowsMediaPlayer'; Name = 'PreventCodecDownload'; Type = 'DWord'; Value = 1 }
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
    Write-Progress -Activity 'CIS Microsoft Windows 11 Enterprise Benchmark v5.1.1 - Level 2' -Status ('Setting ' + $Done + ' of ' + $Total + ': ' + $Id) -PercentComplete ([Math]::Min(100, 100 * $Done / $Total))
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
Write-Progress -Activity 'CIS Microsoft Windows 11 Enterprise Benchmark v5.1.1 - Level 2' -Completed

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
