#Requires -Version 5.1
#Requires -RunAsAdministrator
<#
  CIS Microsoft Windows Server 2019 STIG Benchmark v4.0.0 - STIG category II
  Applies the registry settings for this level. Made by cis_repo_builder.py.
  Preview without changing anything:   .\cat2_windows_server_2019_stig_v4.ps1 -WhatIf
  Audit only, change nothing:         .\cat2_windows_server_2019_stig_v4.ps1 -Audit
  Undo an earlier run:                .\cat2_windows_server_2019_stig_v4.ps1 -Undo .\cat2_windows_server_2019_stig_v4-backup-DATE.json
  Test on a virtual machine before you use it on real computers.
#>
[CmdletBinding(SupportsShouldProcess)]
param(
    [switch]$Force,     # run even if this is a different version of Windows
    [switch]$Audit,     # compare the registry with the benchmark and write a report; change nothing
    [string]$Undo,      # put back the old values saved in this backup file by an earlier run
    [switch]$NoBackup   # do not save the old values before changing them
)

$expected = 'Windows Server 2019(?! R2)(?![\d.])'
$caption = (Get-CimInstance Win32_OperatingSystem).Caption
if ($expected -and $caption -notmatch $expected -and -not $Force) {
    throw ('This script is for Microsoft Windows Server 2019 STIG, but this computer runs ' + $caption + '. Use -Force to run it anyway.')
}

# Machine settings (HKLM)
$cat2hklm = @(
    # 1.39 WN19-00-000390 Windows Server 2019 must have the Server Message Block (SMB) v1 protocol disabled on the SMB server. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000000 (0)
    @{ Id = '1.39'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\LanmanServer\Parameters'; Name = 'SMB1'; Type = 'DWord'; Value = 0 }
    # 1.40 WN19-00-000400 Windows Server 2019 must have the Server Message Block (SMB) v1 protocol disabled on the SMB client. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000004 (4)
    @{ Id = '1.40'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\mrxsmb10'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 1.95 WN19-CC-000010 Windows Server 2019 must prevent the display of slide shows on the lock screen. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000001 (1)
    @{ Id = '1.95'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Personalization'; Name = 'NoLockScreenSlideshow'; Type = 'DWord'; Value = 1 }
    # 1.96 WN19-CC-000020 Windows Server 2019 must have WDigest Authentication disabled. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000000 (0)
    @{ Id = '1.96'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\SecurityProviders\Wdigest'; Name = 'UseLogonCredential'; Type = 'DWord'; Value = 0 }
    # 1.101 WN19-CC-000070 Windows Server 2019 insecure logons to an SMB server must be disabled. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000000 (0)
    @{ Id = '1.101'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\LanmanWorkstation'; Name = 'AllowInsecureGuestAuth'; Type = 'DWord'; Value = 0 }
    # 1.103 WN19-CC-000090 Windows Server 2019 command line data must be included in process creation events. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000001 (1)
    @{ Id = '1.103'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System\Audit'; Name = 'ProcessCreationIncludeCmdLine_Enabled'; Type = 'DWord'; Value = 1 }
    # 1.104 WN19-CC-000100 Windows Server 2019 must be configured to enable Remote host allows delegation of non-exportable credentials. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000001 (1)
    @{ Id = '1.104'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\CredentialsDelegation'; Name = 'AllowProtectedCreds'; Type = 'DWord'; Value = 1 }
    # 1.107 WN19-CC-000140 Windows Server 2019 group policy objects must be reprocessed even if they have not changed. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000000 (0)
    @{ Id = '1.107'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Group Policy\{35378EAC-683F-11D2-A89A-00C04FBBCFA2}'; Name = 'NoGPOListChanges'; Type = 'DWord'; Value = 0 }
    # 1.108 WN19-CC-000150 Windows Server 2019 downloading print driver packages over HTTP must be turned off. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000001 (1)
    @{ Id = '1.108'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Printers'; Name = 'DisableWebPnPDownload'; Type = 'DWord'; Value = 1 }
    # 1.109 WN19-CC-000160 Windows Server 2019 printing over HTTP must be turned off. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000001 (1)
    @{ Id = '1.109'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Printers'; Name = 'DisableHTTPPrinting'; Type = 'DWord'; Value = 1 }
    # 1.110 WN19-CC-000170 Windows Server 2019 network selection user interface (UI) must not be displayed on the logon screen. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000001 (1)
    @{ Id = '1.110'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\System'; Name = 'DontDisplayNetworkSelectionUI'; Type = 'DWord'; Value = 1 }
    # 1.111 WN19-CC-000180 Windows Server 2019 users must be prompted to authenticate when the system wakes from sleep (on battery). (Automated)
    #   Benchmark: REG_DWORD value of 0x00000001 (1)
    @{ Id = '1.111'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Power\PowerSettings\0e796bdb-100d-47d6-a2d5-f7d2daa51f51'; Name = 'DCSettingIndex'; Type = 'DWord'; Value = 1 }
    # 1.112 WN19-CC-000190 Windows Server 2019 users must be prompted to authenticate when the system wakes from sleep (plugged in). (Automated)
    #   Benchmark: REG_DWORD value of 0x00000001 (1)
    @{ Id = '1.112'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Power\PowerSettings\0e796bdb-100d-47d6-a2d5-f7d2daa51f51'; Name = 'ACSettingIndex'; Type = 'DWord'; Value = 1 }
    # 1.117 WN19-CC-000240 Windows Server 2019 administrator accounts must not be enumerated during elevation. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000000 (0)
    @{ Id = '1.117'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\CredUI'; Name = 'EnumerateAdministrators'; Type = 'DWord'; Value = 0 }
    # 1.120 WN19-CC-000270 Windows Server 2019 Application event log size must be configured to 32768 KB or greater. (Automated)
    #   Benchmark: REG_DWORD value of 0x00008000 (32768) (or greater)
    @{ Id = '1.120'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\EventLog\Application'; Name = 'MaxSize'; Type = 'DWord'; Value = 32768 }
    # 1.121 WN19-CC-000280 Windows Server 2019 Security event log size must be configured to 196608 KB or greater. (Automated)
    #   Benchmark: REG_DWORD value of 0x00030000 (196608) (or greater)
    @{ Id = '1.121'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\EventLog\Security'; Name = 'MaxSize'; Type = 'DWord'; Value = 196608 }
    # 1.122 WN19-CC-000290 Windows Server 2019 System event log size must be configured to 32768 KB or greater. (Automated)
    #   Benchmark: REG_DWORD value of 0x00008000 (32768) (or greater)
    @{ Id = '1.122'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\EventLog\System'; Name = 'MaxSize'; Type = 'DWord'; Value = 32768 }
    # 1.123 WN19-CC-000300 Windows Server 2019 Windows Defender SmartScreen must be enabled. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000001 (1)
    @{ Id = '1.123'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\System'; Name = 'EnableSmartScreen'; Type = 'DWord'; Value = 1 }
    # 1.127 WN19-CC-000340 Windows Server 2019 must not save passwords in the Remote Desktop Client. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000001 (1)
    @{ Id = '1.127'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services'; Name = 'DisablePasswordSaving'; Type = 'DWord'; Value = 1 }
    # 1.128 WN19-CC-000350 Windows Server 2019 Remote Desktop Services must prevent drive redirection. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000001 (1)
    @{ Id = '1.128'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services'; Name = 'fDisableCdm'; Type = 'DWord'; Value = 1 }
    # 1.129 WN19-CC-000360 Windows Server 2019 Remote Desktop Services must always prompt a client for passwords upon connection. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000001 (1)
    @{ Id = '1.129'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services'; Name = 'fPromptForPassword'; Type = 'DWord'; Value = 1 }
    # 1.130 WN19-CC-000370 Windows Server 2019 Remote Desktop Services must require secure Remote Procedure Call (RPC) communications. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000001 (1)
    @{ Id = '1.130'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services'; Name = 'fEncryptRPCTraffic'; Type = 'DWord'; Value = 1 }
    # 1.131 WN19-CC-000380 Windows Server 2019 Remote Desktop Services must be configured with the client connection encryption set to High Level. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000003 (3)
    @{ Id = '1.131'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services'; Name = 'MinEncryptionLevel'; Type = 'DWord'; Value = 3 }
    # 1.132 WN19-CC-000390 Windows Server 2019 must prevent attachments from being downloaded from RSS feeds. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000001 (1)
    @{ Id = '1.132'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Internet Explorer\Feeds'; Name = 'DisableEnclosureDownload'; Type = 'DWord'; Value = 1 }
    # 1.134 WN19-CC-000410 Windows Server 2019 must prevent Indexing of encrypted files. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000000 (0)
    @{ Id = '1.134'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Windows Search'; Name = 'AllowIndexingEncryptedStoresOrItems'; Type = 'DWord'; Value = 0 }
    # 1.135 WN19-CC-000420 Windows Server 2019 must prevent users from changing installation options. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000000 (0)
    @{ Id = '1.135'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Installer'; Name = 'EnableUserControl'; Type = 'DWord'; Value = 0 }
    # 1.138 WN19-CC-000450 Windows Server 2019 must disable automatically signing in the last interactive user after a system-initiated restart. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000001 (1)
    @{ Id = '1.138'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System'; Name = 'DisableAutomaticRestartSignOn'; Type = 'DWord'; Value = 1 }
    # 1.139 WN19-CC-000460 Windows Server 2019 PowerShell script block logging must be enabled. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000001 (1)
    @{ Id = '1.139'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\PowerShell\ScriptBlockLogging'; Name = 'EnableScriptBlockLogging'; Type = 'DWord'; Value = 1 }
    # 1.141 WN19-CC-000480 Windows Server 2019 Windows Remote Management (WinRM) client must not allow unencrypted traffic. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000000 (0)
    @{ Id = '1.141'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\WinRM\Client'; Name = 'AllowUnencryptedTraffic'; Type = 'DWord'; Value = 0 }
    # 1.142 WN19-CC-000490 Windows Server 2019 Windows Remote Management (WinRM) client must not use Digest authentication. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000000 (0)
    @{ Id = '1.142'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\WinRM\Client'; Name = 'AllowDigest'; Type = 'DWord'; Value = 0 }
    # 1.144 WN19-CC-000510 Windows Server 2019 Windows Remote Management (WinRM) service must not allow unencrypted traffic. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000000 (0)
    @{ Id = '1.144'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\WinRM\Service'; Name = 'AllowUnencryptedTraffic'; Type = 'DWord'; Value = 0 }
    # 1.145 WN19-CC-000520 Windows Server 2019 Windows Remote Management (WinRM) service must not store RunAs credentials. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000001 (1)
    @{ Id = '1.145'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\WinRM\Service'; Name = 'DisableRunAs'; Type = 'DWord'; Value = 1 }
    # 1.146 WN19-CC-000530 Windows Server 2019 must have PowerShell Transcription enabled. (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.146'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\PowerShell\Transcription'; Name = 'EnableTranscripting'; Type = 'DWord'; Value = 1 }
    # 1.177 WN19-DC-000320 Windows Server 2019 domain controllers must require LDAP access signing. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000002 (2)
    @{ Id = '1.177'; Role = 'DC'; Key = 'SYSTEM\CurrentControlSet\Services\NTDS\Parameters'; Name = 'LDAPServerIntegrity'; Type = 'DWord'; Value = 2 }
    # 1.178 WN19-DC-000330 Windows Server 2019 domain controllers must be configured to allow reset of machine account passwords. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000000 (0)
    @{ Id = '1.178'; Role = 'DC'; Key = 'SYSTEM\CurrentControlSet\Services\Netlogon\Parameters'; Name = 'RefusePasswordChange'; Type = 'DWord'; Value = 0 }
    # 1.192 WN19-MS-000020 Windows Server 2019 local administrator accounts must have their privileged token filtered to prevent elevated privileges from being used over the network on domain-joined member servers. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000000 (0)
    @{ Id = '1.192'; Role = 'MS'; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System'; Name = 'LocalAccountTokenFilterPolicy'; Type = 'DWord'; Value = 0 }
    # 1.193 WN19-MS-000030 Windows Server 2019 local users on domain-joined member servers must not be enumerated. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000000 (0)
    @{ Id = '1.193'; Role = 'MS'; Key = 'SOFTWARE\Policies\Microsoft\Windows\System'; Name = 'EnumerateLocalUsers'; Type = 'DWord'; Value = 0 }
    # 1.194 WN19-MS-000040 Windows Server 2019 must restrict unauthenticated Remote Procedure Call (RPC) clients from connecting to the RPC server on domain-joined member servers and standalone or nondomain-joined systems. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000001 (1)
    @{ Id = '1.194'; Role = 'MS'; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Rpc'; Name = 'RestrictRemoteClients'; Type = 'DWord'; Value = 1 }
    # 1.195 WN19-MS-000050 Windows Server 2019 must limit the caching of logon credentials to four or less on domain-joined member servers. (Automated)
    #   Benchmark: REG_SZ value of 4 (or less)
    @{ Id = '1.195'; Role = 'MS'; Key = 'SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon'; Name = 'CachedLogonsCount'; Type = 'String'; Value = '4' }
    # 1.196 WN19-MS-000060 Windows Server 2019 must restrict remote calls to the Security Account Manager (SAM) to Administrators on domain-joined member servers and standalone or nondomain-joined systems. (Automated)
    #   Benchmark: REG_SZ value of O:BAG:BAD:(A;;RC;;;BA)
    @{ Id = '1.196'; Role = 'MS'; Key = 'SYSTEM\CurrentControlSet\Control\Lsa'; Name = 'RestrictRemoteSAM'; Type = 'String'; Value = 'O:BAG:BAD:(A;;RC;;;BA)' }
    # 1.212 WN19-SO-000050 Windows Server 2019 must force audit policy subcategory settings to override audit policy category settings. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000001 (1)
    @{ Id = '1.212'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\Lsa'; Name = 'SCENoApplyLegacyAuditPolicy'; Type = 'DWord'; Value = 1 }
    # 1.213 WN19-SO-000060 Windows Server 2019 setting Domain member: Digitally encrypt or sign secure channel data (always) must be configured to Enabled. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000001 (1)
    @{ Id = '1.213'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\Netlogon\Parameters'; Name = 'RequireSignOrSeal'; Type = 'DWord'; Value = 1 }
    # 1.214 WN19-SO-000070 Windows Server 2019 setting Domain member: Digitally encrypt secure channel data (when possible) must be configured to enabled. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000001 (1)
    @{ Id = '1.214'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\Netlogon\Parameters'; Name = 'SealSecureChannel'; Type = 'DWord'; Value = 1 }
    # 1.215 WN19-SO-000080 Windows Server 2019 setting Domain member: Digitally sign secure channel data (when possible) must be configured to Enabled. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000001 (1)
    @{ Id = '1.215'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\Netlogon\Parameters'; Name = 'SignSecureChannel'; Type = 'DWord'; Value = 1 }
    # 1.216 WN19-SO-000090 Windows Server 2019 computer account password must not be prevented from being reset. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000000 (0)
    @{ Id = '1.216'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\Netlogon\Parameters'; Name = 'DisablePasswordChange'; Type = 'DWord'; Value = 0 }
    # 1.217 WN19-SO-000100 Windows Server 2019 maximum age for machine account passwords must be configured to 30 days or less. (Automated)
    #   Benchmark: REG_DWORD value of 0x0000001e (30) (or less, but not 0)
    @{ Id = '1.217'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\Netlogon\Parameters'; Name = 'MaximumPasswordAge'; Type = 'DWord'; Value = 30 }
    # 1.218 WN19-SO-000110 Windows Server 2019 must be configured to require a strong session key. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000001 (1)
    @{ Id = '1.218'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\Netlogon\Parameters'; Name = 'RequireStrongKey'; Type = 'DWord'; Value = 1 }
    # 1.219 WN19-SO-000120 Windows Server 2019 machine inactivity limit must be set to 15 minutes or less, locking the system with the screen saver. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000384 (900) (or less, excluding "0" which is effectively disabled)
    @{ Id = '1.219'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System'; Name = 'InactivityTimeoutSecs'; Type = 'DWord'; Value = 900 }
    # 1.223 WN19-SO-000160 Windows Server 2019 setting Microsoft network client: Digitally sign communications (always) must be configured to Enabled. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000001 (1)
    @{ Id = '1.223'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\LanmanWorkstation\Parameters'; Name = 'RequireSecuritySignature'; Type = 'DWord'; Value = 1 }
    # 1.224 WN19-SO-000170 Windows Server 2019 setting Microsoft network client: Digitally sign communications (if server agrees) must be configured to Enabled. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000001 (1)
    @{ Id = '1.224'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\LanmanWorkstation\Parameters'; Name = 'EnableSecuritySignature'; Type = 'DWord'; Value = 1 }
    # 1.225 WN19-SO-000180 Windows Server 2019 unencrypted passwords must not be sent to third-party Server Message Block (SMB) servers. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000000 (0)
    @{ Id = '1.225'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\LanmanWorkstation\Parameters'; Name = 'EnablePlainTextPassword'; Type = 'DWord'; Value = 0 }
    # 1.226 WN19-SO-000190 Windows Server 2019 setting Microsoft network server: Digitally sign communications (always) must be configured to Enabled. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000001 (1)
    @{ Id = '1.226'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\LanManServer\Parameters'; Name = 'RequireSecuritySignature'; Type = 'DWord'; Value = 1 }
    # 1.227 WN19-SO-000200 Windows Server 2019 setting Microsoft network server: Digitally sign communications (if client agrees) must be configured to Enabled. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000001 (1)
    @{ Id = '1.227'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\LanManServer\Parameters'; Name = 'EnableSecuritySignature'; Type = 'DWord'; Value = 1 }
    # 1.231 WN19-SO-000240 Windows Server 2019 must be configured to prevent anonymous users from having the same permissions as the Everyone group. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000000 (0)
    @{ Id = '1.231'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\Lsa'; Name = 'EveryoneIncludesAnonymous'; Type = 'DWord'; Value = 0 }
    # 1.233 WN19-SO-000260 Windows Server 2019 services using Local System that use Negotiate when reverting to NTLM authentication must use the computer identity instead of authenticating anonymously. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000001 (1)
    @{ Id = '1.233'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\LSA'; Name = 'UseMachineId'; Type = 'DWord'; Value = 1 }
    # 1.234 WN19-SO-000270 Windows Server 2019 must prevent NTLM from falling back to a Null session. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000000 (0)
    @{ Id = '1.234'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\LSA\MSV1_0'; Name = 'allownullsessionfallback'; Type = 'DWord'; Value = 0 }
    # 1.235 WN19-SO-000280 Windows Server 2019 must prevent PKU2U authentication using online identities. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000000 (0)
    @{ Id = '1.235'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\LSA\pku2u'; Name = 'AllowOnlineID'; Type = 'DWord'; Value = 0 }
    # 1.236 WN19-SO-000290 Windows Server 2019 Kerberos encryption types must be configured to prevent the use of DES and RC4 encryption suites. (Automated)
    #   Benchmark: REG_DWORD value of 0x7ffffff8 (2147483640)
    @{ Id = '1.236'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System\Kerberos\Parameters'; Name = 'SupportedEncryptionTypes'; Type = 'DWord'; Value = 2147483640 }
    # 1.239 WN19-SO-000320 Windows Server 2019 must be configured to at least negotiate signing for LDAP client signing. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000001 (1)
    @{ Id = '1.239'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\LDAP'; Name = 'LDAPClientIntegrity'; Type = 'DWord'; Value = 1 }
    # 1.240 WN19-SO-000330 Windows Server 2019 session security for NTLM SSP-based clients must be configured to require NTLMv2 session security and 128-bit encryption. (Automated)
    #   Benchmark: REG_DWORD value of 0x20080000 (537395200)
    @{ Id = '1.240'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\Lsa\MSV1_0'; Name = 'NTLMMinClientSec'; Type = 'DWord'; Value = 537395200 }
    # 1.241 WN19-SO-000340 Windows Server 2019 session security for NTLM SSP-based servers must be configured to require NTLMv2 session security and 128-bit encryption. (Automated)
    #   Benchmark: REG_DWORD value of 0x20080000 (537395200)
    @{ Id = '1.241'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\Lsa\MSV1_0'; Name = 'NTLMMinServerSec'; Type = 'DWord'; Value = 537395200 }
    # 1.242 WN19-SO-000350 Windows Server 2019 users must be required to enter a password to access private keys stored on the computer. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000002 (2)
    @{ Id = '1.242'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Cryptography'; Name = 'ForceKeyProtection'; Type = 'DWord'; Value = 2 }
    # 1.243 WN19-SO-000360 Windows Server 2019 must be configured to use FIPS-compliant algorithms for encryption, hashing, and signing. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000001 (1)
    @{ Id = '1.243'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\Lsa\FIPSAlgorithmPolicy'; Name = 'Enabled'; Type = 'DWord'; Value = 1 }
    # 1.245 WN19-SO-000380 Windows Server 2019 User Account Control approval mode for the built-in Administrator must be enabled. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000001 (1)
    @{ Id = '1.245'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System'; Name = 'FilterAdministratorToken'; Type = 'DWord'; Value = 1 }
    # 1.246 WN19-SO-000390 Windows Server 2019 UIAccess applications must not be allowed to prompt for elevation without using the secure desktop. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000000 (0)
    @{ Id = '1.246'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System'; Name = 'EnableUIADesktopToggle'; Type = 'DWord'; Value = 0 }
    # 1.248 WN19-SO-000410 Windows Server 2019 User Account Control must automatically deny standard user requests for elevation. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000000 (0)
    @{ Id = '1.248'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System'; Name = 'ConsentPromptBehaviorUser'; Type = 'DWord'; Value = 0 }
    # 1.249 WN19-SO-000420 Windows Server 2019 User Account Control must be configured to detect application installations and prompt for elevation. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000001 (1)
    @{ Id = '1.249'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System'; Name = 'EnableInstallerDetection'; Type = 'DWord'; Value = 1 }
    # 1.250 WN19-SO-000430 Windows Server 2019 User Account Control (UAC) must only elevate UIAccess applications that are installed in secure locations. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000001 (1)
    @{ Id = '1.250'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System'; Name = 'EnableSecureUIAPaths'; Type = 'DWord'; Value = 1 }
    # 1.251 WN19-SO-000440 Windows Server 2019 User Account Control must run all administrators in Admin Approval Mode, enabling UAC. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000001 (1)
    @{ Id = '1.251'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System'; Name = 'EnableLUA'; Type = 'DWord'; Value = 1 }
    # 1.252 WN19-SO-000450 Windows Server 2019 User Account Control (UAC) must virtualize file and registry write failures to per-user locations. (Automated)
    #   Benchmark: REG_DWORD value of 0x00000001 (1)
    @{ Id = '1.252'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System'; Name = 'EnableVirtualization'; Type = 'DWord'; Value = 1 }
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
    Write-Progress -Activity 'CIS Microsoft Windows Server 2019 STIG Benchmark v4.0.0 - STIG category II' -Status ('Setting ' + $Done + ' of ' + $Total + ': ' + $Id) -PercentComplete ([Math]::Min(100, 100 * $Done / $Total))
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
Write-Progress -Activity 'CIS Microsoft Windows Server 2019 STIG Benchmark v4.0.0 - STIG category II' -Completed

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
