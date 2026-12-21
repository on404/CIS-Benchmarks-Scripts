#Requires -Version 5.1
#Requires -RunAsAdministrator
<#
  CIS Microsoft Windows 11 STIG Benchmark v1.2.0 - STIG category II
  Applies the registry settings for this level. Made by cis_repo_builder.py.
  Preview without changing anything:   .\cat2_windows_11_stig_v1.ps1 -WhatIf
  Audit only, change nothing:         .\cat2_windows_11_stig_v1.ps1 -Audit
  Undo an earlier run:                .\cat2_windows_11_stig_v1.ps1 -Undo .\cat2_windows_11_stig_v1-backup-DATE.json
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
    throw ('This script is for Microsoft Windows 11 STIG, but this computer runs ' + $caption + '. Use -Force to run it anyway.')
}

# Machine settings (HKLM)
$cat2hklm = @(
    # 1.35 WN11-00-000165 The Server Message Block (SMB) v1 protocol must be disabled on the SMB server. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000000 (0)
    @{ Id = '1.35'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\LanmanServer\Parameters'; Name = 'SMB1'; Type = 'DWord'; Value = 0 }
    # 1.36 WN11-00-000170 The Server Message Block (SMB) v1 protocol must be disabled on the SMB client. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000004 (4)
    @{ Id = '1.36'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\mrxsmb10'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 1.85 WN11-AU-000500 The Application event log size must be configured to 32768 KB or greater. (Automated)
    #   Benchmark: REG_DWORD value of 0x00008000 (32768) (or greater)
    @{ Id = '1.85'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\EventLog\Application'; Name = 'MaxSize'; Type = 'DWord'; Value = 32768 }
    # 1.86 WN11-AU-000505 The Security event log size must be configured to 1024000 KB or greater. (Automated)
    #   Benchmark: REG_DWORD value of 0x000fa000 (1024000) (or greater)
    @{ Id = '1.86'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\EventLog\Security'; Name = 'MaxSize'; Type = 'DWord'; Value = 1024000 }
    # 1.87 WN11-AU-000510 The System event log size must be configured to 32768 KB or greater. (Automated)
    #   Benchmark: REG_DWORD value of 0x00008000 (32768) (or greater)
    @{ Id = '1.87'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\EventLog\System'; Name = 'MaxSize'; Type = 'DWord'; Value = 32768 }
    # 1.106 WN11-CC-000005 Camera access from the lock screen must be disabled. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.106'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Personalization'; Name = 'NoLockScreenCamera'; Type = 'DWord'; Value = 1 }
    # 1.108 WN11-CC-000010 The display of slide shows on the lock screen must be disabled. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.108'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Personalization'; Name = 'NoLockScreenSlideshow'; Type = 'DWord'; Value = 1 }
    # 1.109 WN11-CC-000020 IPv6 source routing must be configured to highest protection. (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '1.109'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\Tcpip6\Parameters'; Name = 'DisableIpSourceRouting'; Type = 'DWord'; Value = 2 }
    # 1.110 WN11-CC-000025 The system must be configured to prevent IP source routing. (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '1.110'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\Tcpip\Parameters'; Name = 'DisableIPSourceRouting'; Type = 'DWord'; Value = 2 }
    # 1.113 WN11-CC-000037 Local administrator accounts must have their privileged token filtered to prevent elevated privileges from being used over the network on domain systems. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000000 (0)
    @{ Id = '1.113'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System'; Name = 'LocalAccountTokenFilterPolicy'; Type = 'DWord'; Value = 0 }
    # 1.114 WN11-CC-000038 WDigest Authentication must be disabled. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000000 (0)
    @{ Id = '1.114'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\SecurityProviders\Wdigest'; Name = 'UseLogonCredential'; Type = 'DWord'; Value = 0 }
    # 1.116 WN11-CC-000040 Insecure logons to an SMB server must be disabled. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000000 (0)
    @{ Id = '1.116'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\LanmanWorkstation'; Name = 'AllowInsecureGuestAuth'; Type = 'DWord'; Value = 0 }
    # 1.117 WN11-CC-000044 Internet connection sharing must be disabled. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000000 (0)
    @{ Id = '1.117'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Network Connections'; Name = 'NC_ShowSharedAccessUI'; Type = 'DWord'; Value = 0 }
    # 1.121 WN11-CC-000060 Connections to non-domain networks when connected to a domain authenticated network must be blocked. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.121'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\WcmSvc\GroupPolicy'; Name = 'fBlockNonDomain'; Type = 'DWord'; Value = 1 }
    # 1.123 WN11-CC-000065 Wi-Fi Sense must be disabled. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000000 (0)
    @{ Id = '1.123'; Role = ''; Key = 'SOFTWARE\Microsoft\WcmSvc\wifinetworkmanager\config'; Name = 'AutoConnectAllowedOEM'; Type = 'DWord'; Value = 0 }
    # 1.124 WN11-CC-000066 Command line data must be included in process creation events. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.124'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System\Audit'; Name = 'ProcessCreationIncludeCmdLine_Enabled'; Type = 'DWord'; Value = 1 }
    # 1.125 WN11-CC-000068 Windows 11 must be configured to enable Remote host allows delegation of non-exportable credentials. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000001 (1)
    @{ Id = '1.125'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\CredentialsDelegation'; Name = 'AllowProtectedCreds'; Type = 'DWord'; Value = 1 }
    # 1.130 WN11-CC-000090 Group Policy objects must be reprocessed even if they have not changed. (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.130'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Group Policy\{35378EAC-683F-11D2-A89A-00C04FBBCFA2}'; Name = 'NoGPOListChanges'; Type = 'DWord'; Value = 0 }
    # 1.131 WN11-CC-000100 Downloading print driver packages over HTTP must be prevented. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.131'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Printers'; Name = 'DisableWebPnPDownload'; Type = 'DWord'; Value = 1 }
    # 1.132 WN11-CC-000105 Web publishing and online ordering wizards must be prevented from downloading a list of providers. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.132'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer'; Name = 'NoWebServices'; Type = 'DWord'; Value = 1 }
    # 1.133 WN11-CC-000110 Printing over HTTP must be prevented. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.133'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Printers'; Name = 'DisableHTTPPrinting'; Type = 'DWord'; Value = 1 }
    # 1.135 WN11-CC-000120 The network selection user interface (UI) must not be displayed on the logon screen. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.135'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\System'; Name = 'DontDisplayNetworkSelectionUI'; Type = 'DWord'; Value = 1 }
    # 1.136 WN11-CC-000130 Local users on domain-joined computers must not be enumerated. (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.136'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\System'; Name = 'EnumerateLocalUsers'; Type = 'DWord'; Value = 0 }
    # 1.137 WN11-CC-000145 Users must be prompted for a password on resume from sleep (on battery). (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.137'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Power\PowerSettings\0e796bdb-100d-47d6-a2d5-f7d2daa51f51'; Name = 'DCSettingIndex'; Type = 'DWord'; Value = 1 }
    # 1.138 WN11-CC-000150 The user must be prompted for a password on resume from sleep (plugged in). (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.138'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Power\PowerSettings\0e796bdb-100d-47d6-a2d5-f7d2daa51f51'; Name = 'ACSettingIndex'; Type = 'DWord'; Value = 1 }
    # 1.140 WN11-CC-000165 Unauthenticated RPC clients must be restricted from connecting to the RPC server. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.140'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Rpc'; Name = 'RestrictRemoteClients'; Type = 'DWord'; Value = 1 }
    # 1.146 WN11-CC-000195 Enhanced anti-spoofing for facial recognition must be enabled on Windows 11. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000001 (1)
    @{ Id = '1.146'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Biometrics\FacialFeatures'; Name = 'EnhancedAntiSpoofing'; Type = 'DWord'; Value = 1 }
    # 1.148 WN11-CC-000200 Administrator accounts must not be enumerated during elevation. (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.148'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\CredUI'; Name = 'EnumerateAdministrators'; Type = 'DWord'; Value = 0 }
    # 1.149 WN11-CC-000204 Enhanced diagnostic data must be limited to the minimum required to support Windows Analytics. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000001 (1)
    @{ Id = '1.149'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\DataCollection'; Name = 'LimitEnhancedDiagnosticDataWindowsAnalytics'; Type = 'DWord'; Value = 1 }
    # 1.156 WN11-CC-000252 Windows 11 must be configured to disable Windows Game Recording and Broadcasting. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000000 (0)
    @{ Id = '1.156'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\GameDVR'; Name = 'AllowGameDVR'; Type = 'DWord'; Value = 0 }
    # 1.157 WN11-CC-000255 The use of a hardware security device with Windows Hello for Business must be enabled. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.157'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\PassportForWork'; Name = 'RequireSecurityDevice'; Type = 'DWord'; Value = 1 }
    # 1.158 WN11-CC-000260 Windows 11 must be configured to require a minimum pin length of six characters or greater. (Automated)
    #   Benchmark: REG_DWORD value of 6 (or greater)
    @{ Id = '1.158'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\PassportForWork\PINComplexity'; Name = 'MinimumPINLength'; Type = 'DWord'; Value = 6 }
    # 1.159 WN11-CC-000270 Passwords must not be saved in the Remote Desktop Client. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.159'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services'; Name = 'DisablePasswordSaving'; Type = 'DWord'; Value = 1 }
    # 1.160 WN11-CC-000275 Local drives must be prevented from sharing with Remote Desktop Session Hosts. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.160'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services'; Name = 'fDisableCdm'; Type = 'DWord'; Value = 1 }
    # 1.161 WN11-CC-000280 Remote Desktop Services must always prompt a client for passwords upon connection. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.161'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services'; Name = 'fPromptForPassword'; Type = 'DWord'; Value = 1 }
    # 1.162 WN11-CC-000285 The Remote Desktop Session Host must require secure RPC communications. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.162'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services'; Name = 'fEncryptRPCTraffic'; Type = 'DWord'; Value = 1 }
    # 1.163 WN11-CC-000290 Remote Desktop Services must be configured with the client connection encryption set to the required level. (Automated)
    #   Benchmark: REG_DWORD value of 3
    @{ Id = '1.163'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services'; Name = 'MinEncryptionLevel'; Type = 'DWord'; Value = 3 }
    # 1.164 WN11-CC-000295 Attachments must be prevented from being downloaded from RSS feeds. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.164'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Internet Explorer\Feeds'; Name = 'DisableEnclosureDownload'; Type = 'DWord'; Value = 1 }
    # 1.166 WN11-CC-000305 Indexing of encrypted files must be turned off. (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.166'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Windows Search'; Name = 'AllowIndexingEncryptedStoresOrItems'; Type = 'DWord'; Value = 0 }
    # 1.167 WN11-CC-000310 Users must be prevented from changing installation options. (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.167'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Installer'; Name = 'EnableUserControl'; Type = 'DWord'; Value = 0 }
    # 1.170 WN11-CC-000325 Automatically signing in the last interactive user after a system-initiated restart must be disabled. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.170'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System'; Name = 'DisableAutomaticRestartSignOn'; Type = 'DWord'; Value = 1 }
    # 1.171 WN11-CC-000326 PowerShell script block logging must be enabled on Windows 11. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.171'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\PowerShell\ScriptBlockLogging'; Name = 'EnableScriptBlockLogging'; Type = 'DWord'; Value = 1 }
    # 1.172 WN11-CC-000327 PowerShell Transcription must be enabled on Windows 11. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.172'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\PowerShell\Transcription'; Name = 'EnableTranscripting'; Type = 'DWord'; Value = 1 }
    # 1.174 WN11-CC-000335 The Windows Remote Management (WinRM) client must not allow unencrypted traffic. (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.174'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\WinRM\Client'; Name = 'AllowUnencryptedTraffic'; Type = 'DWord'; Value = 0 }
    # 1.176 WN11-CC-000350 The Windows Remote Management (WinRM) service must not allow unencrypted traffic. (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.176'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\WinRM\Service'; Name = 'AllowUnencryptedTraffic'; Type = 'DWord'; Value = 0 }
    # 1.177 WN11-CC-000355 The Windows Remote Management (WinRM) service must not store RunAs credentials. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.177'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\WinRM\Service'; Name = 'DisableRunAs'; Type = 'DWord'; Value = 1 }
    # 1.178 WN11-CC-000360 The Windows Remote Management (WinRM) client must not use Digest authentication. (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.178'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\WinRM\Client'; Name = 'AllowDigest'; Type = 'DWord'; Value = 0 }
    # 1.179 WN11-CC-000365 Windows 11 must be configured to prevent Windows apps from being activated by voice while the system is locked. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000002 (2) ; REG_DWORD value of 0x00000002 (2)
    @{ Id = '1.179'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\AppPrivacy'; Name = 'LetAppsActivateWithVoiceAboveLock'; Type = 'DWord'; Value = 2 }
    @{ Id = '1.179'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\AppPrivacy'; Name = 'LetAppsActivateWithVoice'; Type = 'DWord'; Value = 2 }
    # 1.180 WN11-CC-000370 The convenience PIN for Windows 11 must be disabled. (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.180'; Role = ''; Key = 'Software\Policies\Microsoft\Windows\System'; Name = 'AllowDomainPINLogon'; Type = 'DWord'; Value = 0 }
    # 1.181 WN11-CC-000385 Windows Ink Workspace must be configured to disallow access above the lock. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.181'; Role = ''; Key = 'Software\Policies\Microsoft\WindowsInkWorkspace'; Name = 'AllowWindowsInkWorkspace'; Type = 'DWord'; Value = 1 }
    # 1.184 WN11-EP-000310 Windows 11 Kernel (Direct Memory Access) DMA Protection must be enabled. (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.184'; Role = ''; Key = 'Software\Policies\Microsoft\Windows\Kernel DMA Protection'; Name = 'DeviceEnumerationPolicy'; Type = 'DWord'; Value = 0 }
    # 1.191 WN11-SO-000015 Local accounts with blank passwords must be restricted to prevent access from the network. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.191'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\Lsa'; Name = 'LimitBlankPasswordUse'; Type = 'DWord'; Value = 1 }
    # 1.194 WN11-SO-000030 Audit policy using subcategories must be enabled. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.194'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\Lsa'; Name = 'SCENoApplyLegacyAuditPolicy'; Type = 'DWord'; Value = 1 }
    # 1.195 WN11-SO-000035 Outgoing secure channel traffic must be encrypted or signed. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.195'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\Netlogon\Parameters'; Name = 'RequireSignOrSeal'; Type = 'DWord'; Value = 1 }
    # 1.196 WN11-SO-000040 Outgoing secure channel traffic must be encrypted. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.196'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\Netlogon\Parameters'; Name = 'SealSecureChannel'; Type = 'DWord'; Value = 1 }
    # 1.197 WN11-SO-000045 Outgoing secure channel traffic must be signed. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.197'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\Netlogon\Parameters'; Name = 'SignSecureChannel'; Type = 'DWord'; Value = 1 }
    # 1.201 WN11-SO-000070 The machine inactivity limit must be set to 15 minutes, locking the system with the screensaver. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000384 (900) (or less, excluding "0" which is effectively disabled)
    @{ Id = '1.201'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System'; Name = 'InactivityTimeoutSecs'; Type = 'DWord'; Value = 900 }
    # 1.206 WN11-SO-000100 The Windows SMB client must be configured to always perform SMB packet signing. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.206'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\LanmanWorkstation\Parameters'; Name = 'RequireSecuritySignature'; Type = 'DWord'; Value = 1 }
    # 1.207 WN11-SO-000110 Unencrypted passwords must not be sent to third-party SMB Servers. (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.207'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\LanmanWorkstation\Parameters'; Name = 'EnablePlainTextPassword'; Type = 'DWord'; Value = 0 }
    # 1.208 WN11-SO-000120 The Windows SMB server must be configured to always perform SMB packet signing. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.208'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\LanManServer\Parameters'; Name = 'RequireSecuritySignature'; Type = 'DWord'; Value = 1 }
    # 1.212 WN11-SO-000160 The system must be configured to prevent anonymous users from having the same rights as the Everyone group. (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.212'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\Lsa'; Name = 'EveryoneIncludesAnonymous'; Type = 'DWord'; Value = 0 }
    # 1.214 WN11-SO-000167 Remote calls to the Security Account Manager (SAM) must be restricted to Administrators. (Automated)
    #   Benchmark: REG_SZ value of O:BAG:BAD:(A;;RC;;;BA)
    @{ Id = '1.214'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\Lsa'; Name = 'RestrictRemoteSAM'; Type = 'String'; Value = 'O:BAG:BAD:(A;;RC;;;BA)' }
    # 1.215 WN11-SO-000180 NTLM must be prevented from falling back to a Null session. (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.215'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\LSA\MSV1_0'; Name = 'allownullsessionfallback'; Type = 'DWord'; Value = 0 }
    # 1.216 WN11-SO-000185 PKU2U authentication using online identities must be prevented. (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.216'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\LSA\pku2u'; Name = 'AllowOnlineID'; Type = 'DWord'; Value = 0 }
    # 1.217 WN11-SO-000190 Kerberos encryption types must be configured to prevent the use of DES and RC4 encryption suites. (Automated)
    #   Benchmark: REG_DWORD value of 0x7ffffff8 (2147483640)
    @{ Id = '1.217'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System\Kerberos\Parameters'; Name = 'SupportedEncryptionTypes'; Type = 'DWord'; Value = 2147483640 }
    # 1.220 WN11-SO-000210 The system must be configured to the required LDAP client signing level. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.220'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\LDAP'; Name = 'LDAPClientIntegrity'; Type = 'DWord'; Value = 1 }
    # 1.221 WN11-SO-000215 The system must be configured to meet the minimum session security requirement for NTLM SSP based clients. (Automated)
    #   Benchmark: REG_DWORD value of 0x20080000 (537395200)
    @{ Id = '1.221'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\Lsa\MSV1_0'; Name = 'NTLMMinClientSec'; Type = 'DWord'; Value = 537395200 }
    # 1.222 WN11-SO-000220 The system must be configured to meet the minimum session security requirement for NTLM SSP based servers. (Automated)
    #   Benchmark: REG_DWORD value of 0x20080000 (537395200)
    @{ Id = '1.222'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\Lsa\MSV1_0'; Name = 'NTLMMinServerSec'; Type = 'DWord'; Value = 537395200 }
    # 1.225 WN11-SO-000245 User Account Control approval mode for the built-in Administrator must be enabled. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.225'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System'; Name = 'FilterAdministratorToken'; Type = 'DWord'; Value = 1 }
    # 1.228 WN11-SO-000255 User Account Control must automatically deny elevation requests for standard users. (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '1.228'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System'; Name = 'ConsentPromptBehaviorUser'; Type = 'DWord'; Value = 0 }
    # 1.229 WN11-SO-000260 User Account Control must be configured to detect application installations and prompt for elevation. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.229'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System'; Name = 'EnableInstallerDetection'; Type = 'DWord'; Value = 1 }
    # 1.230 WN11-SO-000265 User Account Control must only elevate UIAccess applications that are installed in secure locations. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.230'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System'; Name = 'EnableSecureUIAPaths'; Type = 'DWord'; Value = 1 }
    # 1.231 WN11-SO-000270 User Account Control must run all administrators in Admin Approval Mode, enabling UAC. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.231'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System'; Name = 'EnableLUA'; Type = 'DWord'; Value = 1 }
    # 1.232 WN11-SO-000275 User Account Control must virtualize file and registry write failures to per-user locations. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.232'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System'; Name = 'EnableVirtualization'; Type = 'DWord'; Value = 1 }
)

# User settings (applied to every user profile that is loaded)
$cat2hku = @(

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
    Write-Progress -Activity 'CIS Microsoft Windows 11 STIG Benchmark v1.2.0 - STIG category II' -Status ('Setting ' + $Done + ' of ' + $Total + ': ' + $Id) -PercentComplete ([Math]::Min(100, 100 * $Done / $Total))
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
Write-Progress -Activity 'CIS Microsoft Windows 11 STIG Benchmark v1.2.0 - STIG category II' -Completed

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
