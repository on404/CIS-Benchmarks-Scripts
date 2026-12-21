#Requires -Version 5.1
#Requires -RunAsAdministrator
<#
  CIS Microsoft Windows 10 EMS Gateway Benchmark v3.0.0 - Level 1
  Applies the registry settings for this level. Made by cis_repo_builder.py.
  Preview without changing anything:   .\l1_windows_10_ems_gateway_v3.ps1 -WhatIf
  Audit only, change nothing:         .\l1_windows_10_ems_gateway_v3.ps1 -Audit
  Undo an earlier run:                .\l1_windows_10_ems_gateway_v3.ps1 -Undo .\l1_windows_10_ems_gateway_v3-backup-DATE.json
  Test on a virtual machine before you use it on real computers.
#>
[CmdletBinding(SupportsShouldProcess)]
param(
    [switch]$Force,     # run even if this is a different version of Windows
    [switch]$Audit,     # compare the registry with the benchmark and write a report; change nothing
    [string]$Undo,      # put back the old values saved in this backup file by an earlier run
    [switch]$NoBackup   # do not save the old values before changing them
)

$expected = 'Windows 10(?! R2)(?![\d.])'
$caption = (Get-CimInstance Win32_OperatingSystem).Caption
if ($expected -and $caption -notmatch $expected -and -not $Force) {
    throw ('This script is for Microsoft Windows 10 EMS Gateway, but this computer runs ' + $caption + '. Use -Force to run it anyway.')
}

# Machine settings (HKLM)
$l1hklm = @(
    # 1.1.6 Ensure 'Relax minimum password length limits' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '1.1.6'; Role = ''; Key = 'System\CurrentControlSet\Control\SAM'; Name = 'RelaxMinimumPasswordLengthLimits'; Type = 'DWord'; Value = 1 }
    # 2.3.1.1 Ensure 'Accounts: Block Microsoft accounts' is set to 'Users can't add or log on with Microsoft accounts' (Automated)
    #   Benchmark: REG_DWORD value of 3
    @{ Id = '2.3.1.1'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System'; Name = 'NoConnectedUser'; Type = 'DWord'; Value = 3 }
    # 2.3.1.3 Ensure 'Accounts: Limit local account use of blank passwords to console logon only' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '2.3.1.3'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\Lsa'; Name = 'LimitBlankPasswordUse'; Type = 'DWord'; Value = 1 }
    # 2.3.2.1 Ensure 'Audit: Force audit policy subcategory settings (Windows Vista or later) to override audit policy category settings' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '2.3.2.1'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\Lsa'; Name = 'SCENoApplyLegacyAuditPolicy'; Type = 'DWord'; Value = 1 }
    # 2.3.2.2 Ensure 'Audit: Shut down system immediately if unable to log security audits' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '2.3.2.2'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\Lsa'; Name = 'CrashOnAuditFail'; Type = 'DWord'; Value = 0 }
    # 2.3.4.1 Ensure 'Devices: Prevent users from installing printer drivers' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '2.3.4.1'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\Print\Providers\LanMan Print Services\Servers'; Name = 'AddPrinterDrivers'; Type = 'DWord'; Value = 1 }
    # 2.3.6.1 Ensure 'Domain member: Digitally encrypt or sign secure channel data (always)' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '2.3.6.1'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\Netlogon\Parameters'; Name = 'RequireSignOrSeal'; Type = 'DWord'; Value = 1 }
    # 2.3.6.2 Ensure 'Domain member: Digitally encrypt secure channel data (when possible)' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '2.3.6.2'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\Netlogon\Parameters'; Name = 'SealSecureChannel'; Type = 'DWord'; Value = 1 }
    # 2.3.6.3 Ensure 'Domain member: Digitally sign secure channel data (when possible)' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '2.3.6.3'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\Netlogon\Parameters'; Name = 'SignSecureChannel'; Type = 'DWord'; Value = 1 }
    # 2.3.6.4 Ensure 'Domain member: Disable machine account password changes' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '2.3.6.4'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\Netlogon\Parameters'; Name = 'DisablePasswordChange'; Type = 'DWord'; Value = 0 }
    # 2.3.6.5 Ensure 'Domain member: Maximum machine account password age' is set to '30 or fewer days, but not 0' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '2.3.6.5'; Role = ''; Key = 'System\CurrentControlSet\Services\Netlogon\Parameters'; Name = 'MaximumPasswordAge'; Type = 'DWord'; Value = 0 }
    # 2.3.6.6 Ensure 'Domain member: Require strong (Windows 2000 or later) session key' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '2.3.6.6'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\Netlogon\Parameters'; Name = 'RequireStrongKey'; Type = 'DWord'; Value = 1 }
    # 2.3.7.1 Ensure 'Interactive logon: Do not require CTRL+ALT+DEL' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of `0
    @{ Id = '2.3.7.1'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System'; Name = 'DisableCAD'; Type = 'DWord'; Value = 0 }
    # 2.3.7.2 Ensure 'Interactive logon: Don't display last signed-in' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '2.3.7.2'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System'; Name = 'DontDisplayLastUserName'; Type = 'DWord'; Value = 1 }
    # 2.3.7.3 Ensure 'Interactive logon: Machine account lockout threshold' is set to '10 or fewer invalid logon attempts, but not 0' (Automated)
    #   Benchmark: REG_DWORD value of 10 or less, but not 0
    @{ Id = '2.3.7.3'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System'; Name = 'MaxDevicePasswordFailedAttempts'; Type = 'DWord'; Value = 10 }
    # 2.3.7.4 Ensure 'Interactive logon: Machine inactivity limit' is set to '900 or fewer second(s), but not 0' (Automated)
    #   Benchmark: REG_DWORD value of 900 or less, but not 0
    @{ Id = '2.3.7.4'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System'; Name = 'InactivityTimeoutSecs'; Type = 'DWord'; Value = 900 }
    # 2.3.7.7 Ensure 'Interactive logon: Number of previous logons to cache (in case domain controller is not available)' is set to '4 or fewer logon(s)' (Automated)
    #   Benchmark: REG_SZ value of 4 or less
    @{ Id = '2.3.7.7'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon'; Name = 'CachedLogonsCount'; Type = 'String'; Value = '4' }
    # 2.3.7.8 Ensure 'Interactive logon: Prompt user to change password before expiration' is set to 'between 5 and 14 days' (Automated)
    #   Benchmark: REG_DWORD value between 5 and 14
    @{ Id = '2.3.7.8'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon'; Name = 'PasswordExpiryWarning'; Type = 'DWord'; Value = 5 }
    # 2.3.7.9 Ensure 'Interactive logon: Smart card removal behavior' is set to 'Lock Workstation' or higher (Automated)
    #   Benchmark: REG_SZ value of 1, 2 or 3
    @{ Id = '2.3.7.9'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon'; Name = 'ScRemoveOption'; Type = 'String'; Value = '1' }
    # 2.3.8.1 Ensure 'Microsoft network client: Digitally sign communications (always)' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '2.3.8.1'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\LanmanWorkstation\Parameters'; Name = 'RequireSecuritySignature'; Type = 'DWord'; Value = 1 }
    # 2.3.8.2 Ensure 'Microsoft network client: Digitally sign communications (if server agrees)' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '2.3.8.2'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\LanmanWorkstation\Parameters'; Name = 'EnableSecuritySignature'; Type = 'DWord'; Value = 1 }
    # 2.3.8.3 Ensure 'Microsoft network client: Send unencrypted password to third-party SMB servers' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '2.3.8.3'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\LanmanWorkstation\Parameters'; Name = 'EnablePlainTextPassword'; Type = 'DWord'; Value = 0 }
    # 2.3.9.1 Ensure 'Microsoft network server: Amount of idle time required before suspending session' is set to '15 or fewer minute(s)' (Automated)
    #   Benchmark: REG_DWORD value of 15 or less
    @{ Id = '2.3.9.1'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\LanManServer\Parameters'; Name = 'AutoDisconnect'; Type = 'DWord'; Value = 15 }
    # 2.3.9.2 Ensure 'Microsoft network server: Digitally sign communications (always)' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '2.3.9.2'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\LanManServer\Parameters'; Name = 'RequireSecuritySignature'; Type = 'DWord'; Value = 1 }
    # 2.3.9.3 Ensure 'Microsoft network server: Digitally sign communications (if client agrees)' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '2.3.9.3'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\LanManServer\Parameters'; Name = 'EnableSecuritySignature'; Type = 'DWord'; Value = 1 }
    # 2.3.9.4 Ensure 'Microsoft network server: Disconnect clients when logon hours expire' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '2.3.9.4'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\LanManServer\Parameters'; Name = 'enableforcedlogoff'; Type = 'DWord'; Value = 1 }
    # 2.3.9.5 Ensure 'Microsoft network server: Server SPN target name validation level' is set to 'Accept if provided by client' or higher (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '2.3.9.5'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\LanManServer\Parameters'; Name = 'SMBServerNameHardeningLevel'; Type = 'DWord'; Value = 1 }
    # 2.3.10.2 Ensure 'Network access: Do not allow anonymous enumeration of SAM accounts' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '2.3.10.2'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\Lsa'; Name = 'RestrictAnonymousSAM'; Type = 'DWord'; Value = 1 }
    # 2.3.10.3 Ensure 'Network access: Do not allow anonymous enumeration of SAM accounts and shares' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '2.3.10.3'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\Lsa'; Name = 'RestrictAnonymous'; Type = 'DWord'; Value = 1 }
    # 2.3.10.4 Ensure 'Network access: Do not allow storage of passwords and credentials for network authentication' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '2.3.10.4'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\Lsa'; Name = 'DisableDomainCreds'; Type = 'DWord'; Value = 1 }
    # 2.3.10.5 Ensure 'Network access: Let Everyone permissions apply to anonymous users' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '2.3.10.5'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\Lsa'; Name = 'EveryoneIncludesAnonymous'; Type = 'DWord'; Value = 0 }
    # 2.3.10.6 Ensure 'Network access: Named Pipes that can be accessed anonymously' is set to 'None' (Automated)
    #   Benchmark: REG_MULTI_SZ value that is blank i.e. no value in key
    @{ Id = '2.3.10.6'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\LanManServer\Parameters'; Name = 'NullSessionPipes'; Type = 'MultiString'; Value = @() }
    # 2.3.10.7 Ensure 'Network access: Remotely accessible registry paths' is configured (Automated)
    #   Benchmark: REG_MULTI_SZ value of System\CurrentControlSet\Control\ProductOptions, System\CurrentControlSet\Control\Server Applications and Software\Microsoft\Windows NT\CurrentVersion
    @{ Id = '2.3.10.7'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\SecurePipeServers\Winreg\AllowedExactPaths'; Name = 'Machine'; Type = 'MultiString'; Value = @('System\CurrentControlSet\Control\ProductOptions', 'System\CurrentControlSet\Control\Server Applications', 'Software\Microsoft\Windows NT\CurrentVersion') }
    # 2.3.10.9 Ensure 'Network access: Restrict anonymous access to Named Pipes and Shares' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '2.3.10.9'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\LanManServer\Parameters'; Name = 'RestrictNullSessAccess'; Type = 'DWord'; Value = 1 }
    # 2.3.10.10 Ensure 'Network access: Restrict clients allowed to make remote calls to SAM' is set to 'Administrators: Remote Access: Allow' (Automated)
    #   Benchmark: REG_SZ value of O:BAG:BAD:(A;;RC;;;BA)
    @{ Id = '2.3.10.10'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\Lsa'; Name = 'restrictremotesam'; Type = 'String'; Value = 'O:BAG:BAD:(A;;RC;;;BA)' }
    # 2.3.10.11 Ensure 'Network access: Shares that can be accessed anonymously' is set to 'None' (Automated)
    #   Benchmark: REG_MULTI_SZ value that is blank i.e. no value in key
    @{ Id = '2.3.10.11'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\LanManServer\Parameters'; Name = 'NullSessionShares'; Type = 'MultiString'; Value = @() }
    # 2.3.10.12 Ensure 'Network access: Sharing and security model for local accounts' is set to 'Classic - local users authenticate as themselves' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '2.3.10.12'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\Lsa'; Name = 'ForceGuest'; Type = 'DWord'; Value = 0 }
    # 2.3.11.1 Ensure 'Network security: Allow Local System to use computer identity for NTLM' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '2.3.11.1'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\Lsa'; Name = 'UseMachineId'; Type = 'DWord'; Value = 1 }
    # 2.3.11.2 Ensure 'Network security: Allow LocalSystem NULL session fallback' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '2.3.11.2'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\Lsa\MSV1_0'; Name = 'AllowNullSessionFallback'; Type = 'DWord'; Value = 0 }
    # 2.3.11.3 Ensure 'Network Security: Allow PKU2U authentication requests to this computer to use online identities' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '2.3.11.3'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\Lsa\pku2u'; Name = 'AllowOnlineID'; Type = 'DWord'; Value = 0 }
    # 2.3.11.4 Ensure 'Network security: Configure encryption types allowed for Kerberos' is set to 'AES128_HMAC_SHA1, AES256_HMAC_SHA1, Future encryption types' (Automated)
    #   Benchmark: REG_DWORD value of 2147483640
    @{ Id = '2.3.11.4'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System\Kerberos\Parameters'; Name = 'SupportedEncryptionTypes'; Type = 'DWord'; Value = 2147483640 }
    # 2.3.11.5 Ensure 'Network security: Do not store LAN Manager hash value on next password change' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '2.3.11.5'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\Lsa'; Name = 'NoLMHash'; Type = 'DWord'; Value = 1 }
    # 2.3.11.7 Ensure 'Network security: LAN Manager authentication level' is set to 'Send NTLMv2 response only. Refuse LM & NTLM' (Automated)
    #   Benchmark: REG_DWORD value of 5
    @{ Id = '2.3.11.7'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\Lsa'; Name = 'LmCompatibilityLevel'; Type = 'DWord'; Value = 5 }
    # 2.3.11.8 Ensure 'Network security: LDAP client signing requirements' is set to 'Negotiate signing' or higher (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '2.3.11.8'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\LDAP'; Name = 'LDAPClientIntegrity'; Type = 'DWord'; Value = 1 }
    # 2.3.11.9 Ensure 'Network security: Minimum session security for NTLM SSP based (including secure RPC) clients' is set to 'Require NTLMv2 session security, Require 128-bit encryption' (Automated)
    #   Benchmark: REG_DWORD value of 537395200
    @{ Id = '2.3.11.9'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\Lsa\MSV1_0'; Name = 'NTLMMinClientSec'; Type = 'DWord'; Value = 537395200 }
    # 2.3.11.10 Ensure 'Network security: Minimum session security for NTLM SSP based (including secure RPC) servers' is set to 'Require NTLMv2 session security, Require 128-bit encryption' (Automated)
    #   Benchmark: REG_DWORD value of 537395200
    @{ Id = '2.3.11.10'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\Lsa\MSV1_0'; Name = 'NTLMMinServerSec'; Type = 'DWord'; Value = 537395200 }
    # 2.3.11.11 Ensure 'Network security: Restrict NTLM: Audit Incoming NTLM Traffic' is set to 'Enable auditing for all accounts' (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '2.3.11.11'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\Lsa\MSV1_0'; Name = 'AuditReceivingNTLMTraffic'; Type = 'DWord'; Value = 2 }
    # 2.3.11.12 Ensure 'Network security: Restrict NTLM: Outgoing NTLM traffic to remote servers' is set to 'Audit all' or higher (Automated)
    #   Benchmark: REG_DWORD value of 1 or 2
    @{ Id = '2.3.11.12'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\Lsa\MSV1_0'; Name = 'RestrictSendingNTLMTraffic'; Type = 'DWord'; Value = 1 }
    # 2.3.14.1 Ensure 'System cryptography: Force strong key protection for user keys stored on the computer' is set to 'User is prompted when the key is first used' or higher (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '2.3.14.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Cryptography'; Name = 'ForceKeyProtection'; Type = 'DWord'; Value = 1 }
    # 2.3.15.1 Ensure 'System objects: Require case insensitivity for non-Windows subsystems' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '2.3.15.1'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\Session Manager\Kernel'; Name = 'ObCaseInsensitive'; Type = 'DWord'; Value = 1 }
    # 2.3.15.2 Ensure 'System objects: Strengthen default permissions of internal system objects (e.g. Symbolic Links)' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '2.3.15.2'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\Session Manager'; Name = 'ProtectionMode'; Type = 'DWord'; Value = 1 }
    # 2.3.17.1 Ensure 'User Account Control: Admin Approval Mode for the Built-in Administrator account' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '2.3.17.1'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System'; Name = 'FilterAdministratorToken'; Type = 'DWord'; Value = 1 }
    # 2.3.17.2 Ensure 'User Account Control: Behavior of the elevation prompt for administrators in Admin Approval Mode' is set to 'Prompt for consent on the secure desktop' or higher (Automated)
    #   Benchmark: REG_DWORD value of 1 or 2
    @{ Id = '2.3.17.2'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System'; Name = 'ConsentPromptBehaviorAdmin'; Type = 'DWord'; Value = 1 }
    # 2.3.17.3 Ensure 'User Account Control: Behavior of the elevation prompt for standard users' is set to 'Automatically deny elevation requests' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '2.3.17.3'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System'; Name = 'ConsentPromptBehaviorUser'; Type = 'DWord'; Value = 0 }
    # 2.3.17.4 Ensure 'User Account Control: Detect application installations and prompt for elevation' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '2.3.17.4'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System'; Name = 'EnableInstallerDetection'; Type = 'DWord'; Value = 1 }
    # 2.3.17.5 Ensure 'User Account Control: Only elevate UIAccess applications that are installed in secure locations' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '2.3.17.5'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System'; Name = 'EnableSecureUIAPaths'; Type = 'DWord'; Value = 1 }
    # 2.3.17.6 Ensure 'User Account Control: Run all administrators in Admin Approval Mode' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '2.3.17.6'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System'; Name = 'EnableLUA'; Type = 'DWord'; Value = 1 }
    # 2.3.17.7 Ensure 'User Account Control: Switch to the secure desktop when prompting for elevation' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '2.3.17.7'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System'; Name = 'PromptOnSecureDesktop'; Type = 'DWord'; Value = 1 }
    # 2.3.17.8 Ensure 'User Account Control: Virtualize file and registry write failures to per-user locations' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '2.3.17.8'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System'; Name = 'EnableVirtualization'; Type = 'DWord'; Value = 1 }
    # 5.1 Ensure 'Bluetooth Audio Gateway Service (BTAGService)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '5.1'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\BTAGService'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.2 Ensure 'Bluetooth Support Service (bthserv)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '5.2'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\bthserv'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.3 Ensure 'Computer Browser (Browser)' is set to 'Disabled' or 'Not Installed' (Automated)
    #   Benchmark: REG_DWORD value of 4 or that the key does not exist
    @{ Id = '5.3'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\Browser'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.4 Ensure 'Downloaded Maps Manager (MapsBroker)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '5.4'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\MapsBroker'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.5 Ensure 'Geolocation Service (lfsvc)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '5.5'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\lfsvc'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.6 Ensure 'IIS Admin Service (IISADMIN)' is set to 'Disabled' or 'Not Installed' (Automated)
    #   Benchmark: REG_DWORD value of 4 or that the key does not exist
    @{ Id = '5.6'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\IISADMIN'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.7 Ensure 'Infrared monitor service (irmon)' is set to 'Disabled' or 'Not Installed' (Automated)
    #   Benchmark: REG_DWORD value of 4 or that the key does not exist
    @{ Id = '5.7'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\irmon'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.8 Ensure 'Internet Connection Sharing (ICS) (SharedAccess)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '5.8'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\SharedAccess'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.9 Ensure 'Link-Layer Topology Discovery Mapper (lltdsvc)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '5.9'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\lltdsvc'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.10 Ensure 'LxssManager (LxssManager)' is set to 'Disabled' or 'Not Installed' (Automated)
    #   Benchmark: REG_DWORD value of 4 or that the key does not exist
    @{ Id = '5.10'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\LxssManager'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.11 Ensure 'Microsoft FTP Service (FTPSVC)' is set to 'Disabled' or 'Not Installed' (Automated)
    #   Benchmark: REG_DWORD value of 4 or that the key does not exist
    @{ Id = '5.11'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\FTPSVC'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.12 Ensure 'Microsoft iSCSI Initiator Service (MSiSCSI)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '5.12'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\MSiSCSI'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.13 Ensure 'OpenSSH SSH Server (sshd)' is set to 'Disabled' or 'Not Installed' (Automated)
    #   Benchmark: REG_DWORD value of 4 or that the key does not exist
    @{ Id = '5.13'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\sshd'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.14 Ensure 'Peer Name Resolution Protocol (PNRPsvc)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '5.14'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\PNRPsvc'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.15 Ensure 'Peer Networking Grouping (p2psvc)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '5.15'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\p2psvc'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.16 Ensure 'Peer Networking Identity Manager (p2pimsvc)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '5.16'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\p2pimsvc'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.17 Ensure 'PNRP Machine Name Publication Service (PNRPAutoReg)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '5.17'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\PNRPAutoReg'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.18 Ensure 'Print Spooler (Spooler)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '5.18'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\Spooler'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.19 Ensure 'Problem Reports and Solutions Control Panel Support (wercplsupport)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '5.19'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\wercplsupport'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.20 Ensure 'Remote Access Auto Connection Manager (RasAuto)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '5.20'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\RasAuto'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.21 Ensure 'Remote Desktop Configuration (SessionEnv)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '5.21'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\SessionEnv'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.22 Ensure 'Remote Desktop Services (TermService)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '5.22'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\TermService'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.23 Ensure 'Remote Desktop Services UserMode Port Redirector (UmRdpService)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '5.23'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\UmRdpService'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.24 Ensure 'Remote Procedure Call (RPC) Locator (RpcLocator)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '5.24'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\RpcLocator'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.25 Ensure 'Remote Registry (RemoteRegistry)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '5.25'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\RemoteRegistry'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.26 Ensure 'Routing and Remote Access (RemoteAccess)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '5.26'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\RemoteAccess'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.27 Ensure 'Server (LanmanServer)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '5.27'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\LanmanServer'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.28 Ensure 'Simple TCP/IP Services (simptcp)' is set to 'Disabled' or 'Not Installed' (Automated)
    #   Benchmark: REG_DWORD value of 4 or that the key does not exist
    @{ Id = '5.28'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\simptcp'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.29 Ensure 'SNMP Service (SNMP)' is set to 'Disabled' or 'Not Installed' (Automated)
    #   Benchmark: REG_DWORD value of 4 or that the key does not exist
    @{ Id = '5.29'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\SNMP'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.30 Ensure 'Special Administration Console Helper (sacsvr)' is set to 'Disabled' or 'Not Installed' (Automated)
    #   Benchmark: REG_DWORD value of 4 or that the key does not exist
    @{ Id = '5.30'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\sacsvr'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.31 Ensure 'SSDP Discovery (SSDPSRV)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '5.31'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\SSDPSRV'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.32 Ensure 'UPnP Device Host (upnphost)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '5.32'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\upnphost'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.33 Ensure 'Web Management Service (WMSvc)' is set to 'Disabled' or 'Not Installed' (Automated)
    #   Benchmark: REG_DWORD value of 4 or that the key does not exist
    @{ Id = '5.33'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\WMSvc'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.34 Ensure 'Windows Error Reporting Service (WerSvc)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '5.34'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\WerSvc'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.35 Ensure 'Windows Event Collector (Wecsvc)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '5.35'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\Wecsvc'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.36 Ensure 'Windows Media Player Network Sharing Service (WMPNetworkSvc)' is set to 'Disabled' or 'Not Installed' (Automated)
    #   Benchmark: REG_DWORD value of 4 or that the key does not exist
    @{ Id = '5.36'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\WMPNetworkSvc'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.37 Ensure 'Windows Mobile Hotspot Service (icssvc)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '5.37'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\icssvc'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.38 Ensure 'Windows Push Notifications System Service (WpnService)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '5.38'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\WpnService'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.39 Ensure 'Windows PushToInstall Service (PushToInstall)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '5.39'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\PushToInstall'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.40 Ensure 'Windows Remote Management (WS- Management) (WinRM)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '5.40'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\WinRM'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.41 Ensure 'WLAN AutoConfig Service (WlanSvc)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '5.41'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\WlanSvc'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.42 Ensure 'World Wide Web Publishing Service (W3SVC)' is set to 'Disabled' or 'Not Installed' (Automated)
    #   Benchmark: REG_DWORD value of 4 or that the key does not exist
    @{ Id = '5.42'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\W3SVC'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.43 Ensure 'WWAN AutoConfig Service (WwanSvc)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '5.43'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\WwanSvc'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.44 Ensure 'Xbox Accessory Management Service (XboxGipSvc)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '5.44'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\XboxGipSvc'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.45 Ensure 'Xbox Live Auth Manager (XblAuthManager)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '5.45'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\XblAuthManager'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.46 Ensure 'Xbox Live Game Save (XblGameSave)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '5.46'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\XblGameSave'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 5.47 Ensure 'Xbox Live Networking Service (XboxNetApiSvc)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '5.47'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\XboxNetApiSvc'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 9.1.1 Ensure 'Windows Firewall: Domain: Firewall state' is set to 'On (recommended)' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '9.1.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\WindowsFirewall\DomainProfile'; Name = 'EnableFirewall'; Type = 'DWord'; Value = 1 }
    # 9.1.2 Ensure 'Windows Firewall: Domain: Inbound connections' is set to 'Block (default)' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '9.1.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\WindowsFirewall\DomainProfile'; Name = 'DefaultInboundAction'; Type = 'DWord'; Value = 1 }
    # 9.1.3 Ensure 'Windows Firewall: Domain: Settings: Display a notification' is set to 'No' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '9.1.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\WindowsFirewall\DomainProfile'; Name = 'DisableNotifications'; Type = 'DWord'; Value = 1 }
    # 9.1.4 Ensure 'Windows Firewall: Domain: Logging: Name' is set to '%SystemRoot%\System32\logfiles\firewall\domainfw.log' (Automated)
    #   Benchmark: REG_SZ value of %SystemRoot%\System32\logfiles\firewall\domainfw.log
    @{ Id = '9.1.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\WindowsFirewall\DomainProfile\Logging'; Name = 'LogFilePath'; Type = 'String'; Value = '%SystemRoot%\System32\logfiles\firewall\domainfw.log' }
    # 9.1.5 Ensure 'Windows Firewall: Domain: Logging: Size limit (KB)' is set to '16,384 KB or greater' (Automated)
    #   Benchmark: REG_DWORD value of 16384
    @{ Id = '9.1.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\WindowsFirewall\DomainProfile\Logging'; Name = 'LogFileSize'; Type = 'DWord'; Value = 16384 }
    # 9.1.6 Ensure 'Windows Firewall: Domain: Logging: Log dropped packets' is set to 'Yes' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '9.1.6'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\WindowsFirewall\DomainProfile\Logging'; Name = 'LogDroppedPackets'; Type = 'DWord'; Value = 1 }
    # 9.1.7 Ensure 'Windows Firewall: Domain: Logging: Log successful connections' is set to 'Yes' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '9.1.7'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\WindowsFirewall\DomainProfile\Logging'; Name = 'LogSuccessfulConnections'; Type = 'DWord'; Value = 1 }
    # 9.2.1 Ensure 'Windows Firewall: Private: Firewall state' is set to 'On (recommended)' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '9.2.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\WindowsFirewall\PrivateProfile'; Name = 'EnableFirewall'; Type = 'DWord'; Value = 1 }
    # 9.2.2 Ensure 'Windows Firewall: Private: Inbound connections' is set to 'Block (default)' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '9.2.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\WindowsFirewall\PrivateProfile'; Name = 'DefaultInboundAction'; Type = 'DWord'; Value = 1 }
    # 9.2.3 Ensure 'Windows Firewall: Private: Settings: Display a notification' is set to 'No' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '9.2.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\WindowsFirewall\PrivateProfile'; Name = 'DisableNotifications'; Type = 'DWord'; Value = 1 }
    # 9.2.4 Ensure 'Windows Firewall: Private: Logging: Name' is set to '%SystemRoot%\System32\logfiles\firewall\privatefw.log' (Automated)
    #   Benchmark: REG_SZ value of %SystemRoot%\System32\logfiles\firewall\privatefw.log
    @{ Id = '9.2.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\WindowsFirewall\PrivateProfile\Logging'; Name = 'LogFilePath'; Type = 'String'; Value = '%SystemRoot%\System32\logfiles\firewall\privatefw.log' }
    # 9.2.5 Ensure 'Windows Firewall: Private: Logging: Size limit (KB)' is set to '16,384 KB or greater' (Automated)
    #   Benchmark: REG_DWORD value of 16384
    @{ Id = '9.2.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\WindowsFirewall\PrivateProfile\Logging'; Name = 'LogFileSize'; Type = 'DWord'; Value = 16384 }
    # 9.2.6 Ensure 'Windows Firewall: Private: Logging: Log dropped packets' is set to 'Yes' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '9.2.6'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\WindowsFirewall\PrivateProfile\Logging'; Name = 'LogDroppedPackets'; Type = 'DWord'; Value = 1 }
    # 9.2.7 Ensure 'Windows Firewall: Private: Logging: Log successful connections' is set to 'Yes' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '9.2.7'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\WindowsFirewall\PrivateProfile\Logging'; Name = 'LogSuccessfulConnections'; Type = 'DWord'; Value = 1 }
    # 9.3.1 Ensure 'Windows Firewall: Public: Firewall state' is set to 'On (recommended)' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '9.3.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\WindowsFirewall\PublicProfile'; Name = 'EnableFirewall'; Type = 'DWord'; Value = 1 }
    # 9.3.2 Ensure 'Windows Firewall: Public: Inbound connections' is set to 'Block (default)' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '9.3.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\WindowsFirewall\PublicProfile'; Name = 'DefaultInboundAction'; Type = 'DWord'; Value = 1 }
    # 9.3.3 Ensure 'Windows Firewall: Public: Settings: Display a notification' is set to 'No' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '9.3.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\WindowsFirewall\PublicProfile'; Name = 'DisableNotifications'; Type = 'DWord'; Value = 1 }
    # 9.3.4 Ensure 'Windows Firewall: Public: Settings: Apply local firewall rules' is set to 'No' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '9.3.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\WindowsFirewall\PublicProfile'; Name = 'AllowLocalPolicyMerge'; Type = 'DWord'; Value = 0 }
    # 9.3.5 Ensure 'Windows Firewall: Public: Settings: Apply local connection security rules' is set to 'No' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '9.3.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\WindowsFirewall\PublicProfile'; Name = 'AllowLocalIPsecPolicyMerge'; Type = 'DWord'; Value = 0 }
    # 9.3.6 Ensure 'Windows Firewall: Public: Logging: Name' is set to '%SystemRoot%\System32\logfiles\firewall\publicfw.log' (Automated)
    #   Benchmark: REG_SZ value of %SystemRoot%\System32\logfiles\firewall\publicfw.log
    @{ Id = '9.3.6'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\WindowsFirewall\PublicProfile\Logging'; Name = 'LogFilePath'; Type = 'String'; Value = '%SystemRoot%\System32\logfiles\firewall\publicfw.log' }
    # 9.3.7 Ensure 'Windows Firewall: Public: Logging: Size limit (KB)' is set to '16,384 KB or greater' (Automated)
    #   Benchmark: REG_DWORD value of 16384
    @{ Id = '9.3.7'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\WindowsFirewall\PublicProfile\Logging'; Name = 'LogFileSize'; Type = 'DWord'; Value = 16384 }
    # 9.3.8 Ensure 'Windows Firewall: Public: Logging: Log dropped packets' is set to 'Yes' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '9.3.8'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\WindowsFirewall\PublicProfile\Logging'; Name = 'LogDroppedPackets'; Type = 'DWord'; Value = 1 }
    # 9.3.9 Ensure 'Windows Firewall: Public: Logging: Log successful connections' is set to 'Yes' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '9.3.9'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\WindowsFirewall\PublicProfile\Logging'; Name = 'LogSuccessfulConnections'; Type = 'DWord'; Value = 1 }
    # 18.1.1.1 Ensure 'Prevent enabling lock screen camera' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.1.1.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Personalization'; Name = 'NoLockScreenCamera'; Type = 'DWord'; Value = 1 }
    # 18.1.1.2 Ensure 'Prevent enabling lock screen slide show' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.1.1.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Personalization'; Name = 'NoLockScreenSlideshow'; Type = 'DWord'; Value = 1 }
    # 18.1.2.2 Ensure 'Allow users to enable online speech recognition services' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.1.2.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\InputPersonalization'; Name = 'AllowInputPersonalization'; Type = 'DWord'; Value = 0 }
    # 18.1.3 Ensure 'Allow Online Tips' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.1.3'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer'; Name = 'AllowOnlineTips'; Type = 'DWord'; Value = 0 }
    # 18.4.1 Ensure 'Apply UAC restrictions to local accounts on network logons' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.4.1'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System'; Name = 'LocalAccountTokenFilterPolicy'; Type = 'DWord'; Value = 0 }
    # 18.4.2 Ensure 'Configure RPC packet level privacy setting for incoming connections' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.4.2'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\Print'; Name = 'RpcAuthnLevelPrivacyEnabled'; Type = 'DWord'; Value = 1 }
    # 18.4.3 Ensure 'Configure SMB v1 client driver' is set to 'Enabled: Disable driver (recommended)' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '18.4.3'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\mrxsmb10'; Name = 'Start'; Type = 'DWord'; Value = 4 }
    # 18.4.4 Ensure 'Configure SMB v1 server' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.4.4'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\LanmanServer\Parameters'; Name = 'SMB1'; Type = 'DWord'; Value = 0 }
    # 18.4.5 Ensure 'Enable Certificate Padding' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.4.5'; Role = ''; Key = 'SOFTWARE\Microsoft\Cryptography\Wintrust\Config'; Name = 'EnableCertPaddingCheck'; Type = 'DWord'; Value = 1 }
    # 18.4.6 Ensure 'Enable Structured Exception Handling Overwrite Protection (SEHOP)' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.4.6'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\Session Manager\kernel'; Name = 'DisableExceptionChainValidation'; Type = 'DWord'; Value = 0 }
    # 18.4.7 Ensure 'LSA Protection' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.4.7'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\Lsa'; Name = 'RunAsPPL'; Type = 'DWord'; Value = 1 }
    # 18.4.8 Ensure 'NetBT NodeType configuration' is set to 'Enabled: P-node (recommended)' (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '18.4.8'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\NetBT\Parameters'; Name = 'NodeType'; Type = 'DWord'; Value = 2 }
    # 18.4.9 Ensure 'Remove "Run as Different User" from context menus' is set to 'Enabled (recommended)' (Automated)
    #   Benchmark: REG_DWORD value of 4096
    @{ Id = '18.4.9'; Role = ''; Key = 'SOFTWARE\Classes\batfile\shell\runasuser'; Name = 'SuppressionPolicy'; Type = 'DWord'; Value = 4096 }
    @{ Id = '18.4.9'; Role = ''; Key = 'SOFTWARE\Classes\cmdfile\shell\runasuser'; Name = 'SuppressionPolicy'; Type = 'DWord'; Value = 4096 }
    @{ Id = '18.4.9'; Role = ''; Key = 'SOFTWARE\Classes\exefile\shell\runasuser'; Name = 'SuppressionPolicy'; Type = 'DWord'; Value = 4096 }
    @{ Id = '18.4.9'; Role = ''; Key = 'SOFTWARE\Classes\mscfile\shell\runasuser'; Name = 'SuppressionPolicy'; Type = 'DWord'; Value = 4096 }
    # 18.4.10 Ensure 'WDigest Authentication' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.4.10'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\SecurityProviders\WDigest'; Name = 'UseLogonCredential'; Type = 'DWord'; Value = 0 }
    # 18.5.1 Ensure 'MSS: (AutoAdminLogon) Enable Automatic Logon' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.5.1'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon'; Name = 'AutoAdminLogon'; Type = 'DWord'; Value = 0 }
    # 18.5.2 Ensure 'MSS: (DisableIPSourceRouting IPv6) IP source routing protection level' is set to 'Enabled: Highest protection, source routing is completely disabled' (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '18.5.2'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\Tcpip6\Parameters'; Name = 'DisableIPSourceRouting'; Type = 'DWord'; Value = 2 }
    # 18.5.3 Ensure 'MSS: (DisableIPSourceRouting) IP source routing protection level' is set to 'Enabled: Highest protection, source routing is completely disabled' (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '18.5.3'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\Tcpip\Parameters'; Name = 'DisableIPSourceRouting'; Type = 'DWord'; Value = 2 }
    # 18.5.4 Ensure 'MSS: (DisableSavePassword) Prevent the dial-up password from being saved' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.5.4'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\RasMan\Parameters'; Name = 'DisableSavePassword'; Type = 'DWord'; Value = 1 }
    # 18.5.5 Ensure 'MSS: (EnableICMPRedirect) Allow ICMP redirects to override OSPF generated routes' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.5.5'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\Tcpip\Parameters'; Name = 'EnableICMPRedirect'; Type = 'DWord'; Value = 0 }
    # 18.5.6 Ensure 'MSS: (KeepAliveTime) How often keep-alive packets are sent in milliseconds' is set to 'Enabled: 300,000 or 5 minutes' (Automated)
    #   Benchmark: REG_DWORD value of 300000
    @{ Id = '18.5.6'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\Tcpip\Parameters'; Name = 'KeepAliveTime'; Type = 'DWord'; Value = 300000 }
    # 18.5.7 Ensure 'MSS: (NoNameReleaseOnDemand) Allow the computer to ignore NetBIOS name release requests except from WINS servers' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.5.7'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\NetBT\Parameters'; Name = 'NoNameReleaseOnDemand'; Type = 'DWord'; Value = 1 }
    # 18.5.8 Ensure 'MSS: (PerformRouterDiscovery) Allow IRDP to detect and configure Default Gateway addresses' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.5.8'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\Tcpip\Parameters'; Name = 'PerformRouterDiscovery'; Type = 'DWord'; Value = 0 }
    # 18.5.9 Ensure 'MSS: (SafeDllSearchMode) Enable Safe DLL search mode' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.5.9'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\Session Manager'; Name = 'SafeDllSearchMode'; Type = 'DWord'; Value = 1 }
    # 18.5.10 Ensure 'MSS: (ScreenSaverGracePeriod) The time in seconds before the screen saver grace period expires' is set to 'Enabled: 5 or fewer seconds' (Automated)
    #   Benchmark: REG_DWORD value of 5
    @{ Id = '18.5.10'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon'; Name = 'ScreenSaverGracePeriod'; Type = 'DWord'; Value = 5 }
    # 18.5.11 Ensure 'MSS: (TcpMaxDataRetransmissions IPv6) How many times unacknowledged data is retransmitted' is set to 'Enabled: 3' (Automated)
    #   Benchmark: REG_DWORD value of 3
    @{ Id = '18.5.11'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\TCPIP6\Parameters'; Name = 'TcpMaxDataRetransmissions'; Type = 'DWord'; Value = 3 }
    # 18.5.12 Ensure 'MSS: (TcpMaxDataRetransmissions) How many times unacknowledged data is retransmitted' is set to 'Enabled: 3' (Automated)
    #   Benchmark: REG_DWORD value of 3
    @{ Id = '18.5.12'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\Tcpip\Parameters'; Name = 'TcpMaxDataRetransmissions'; Type = 'DWord'; Value = 3 }
    # 18.5.13 Ensure 'MSS: (WarningLevel) Percentage threshold for the security event log at which the system will generate a warning' is set to 'Enabled: 90% or less' (Automated)
    #   Benchmark: REG_DWORD value of 90
    @{ Id = '18.5.13'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Services\Eventlog\Security'; Name = 'WarningLevel'; Type = 'DWord'; Value = 90 }
    # 18.6.4.1 Ensure 'Configure NetBIOS settings' is set to 'Enabled: Disable NetBIOS name resolution on public networks' (Automated)
    #   Benchmark: REG_DWORD value of 0 or 2
    @{ Id = '18.6.4.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\DNSClient'; Name = 'EnableNetbios'; Type = 'DWord'; Value = 0 }
    # 18.6.4.2 Ensure 'Turn off multicast name resolution' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.6.4.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\DNSClient'; Name = 'EnableMulticast'; Type = 'DWord'; Value = 0 }
    # 18.6.5.1 Ensure 'Enable Font Providers' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.6.5.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\System'; Name = 'EnableFontProviders'; Type = 'DWord'; Value = 0 }
    # 18.6.8.1 Ensure 'Enable insecure guest logons' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.6.8.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\LanmanWorkstation'; Name = 'AllowInsecureGuestAuth'; Type = 'DWord'; Value = 0 }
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
    # 18.6.11.2 Ensure 'Prohibit installation and configuration of Network Bridge on your DNS domain network' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.6.11.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Network Connections'; Name = 'NC_AllowNetBridge_NLA'; Type = 'DWord'; Value = 0 }
    # 18.6.11.3 Ensure 'Prohibit use of Internet Connection Sharing on your DNS domain network' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.6.11.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Network Connections'; Name = 'NC_ShowSharedAccessUI'; Type = 'DWord'; Value = 0 }
    # 18.6.11.4 Ensure 'Require domain users to elevate when setting a network's location' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.6.11.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Network Connections'; Name = 'NC_StdDomainUserSetLocation'; Type = 'DWord'; Value = 1 }
    # 18.6.14.1 Ensure 'Hardened UNC Paths' is set to 'Enabled, with "Require Mutual Authentication", "Require Integrity", and “Require Privacy” set for all NETLOGON and SYSVOL shares' (Automated)
    #   Benchmark: REG_SZ value of RequireMutualAuthentication=1, RequireIntegrity=1, RequirePrivacy=1
    @{ Id = '18.6.14.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\NetworkProvider\HardenedPaths'; Name = '\\*\NETLOGON'; Type = 'String'; Value = 'RequireMutualAuthentication=1, RequireIntegrity=1, RequirePrivacy=1' }
    @{ Id = '18.6.14.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\NetworkProvider\HardenedPaths'; Name = '\\*\SYSVOL'; Type = 'String'; Value = 'RequireMutualAuthentication=1, RequireIntegrity=1, RequirePrivacy=1' }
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
    # 18.6.21.1 Ensure 'Minimize the number of simultaneous connections to the Internet or a Windows Domain' is set to 'Enabled: 3 = Prevent Wi-Fi when on Ethernet' (Automated)
    #   Benchmark: REG_DWORD value of 3
    @{ Id = '18.6.21.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\WcmSvc\GroupPolicy'; Name = 'fMinimizeConnections'; Type = 'DWord'; Value = 3 }
    # 18.6.21.2 Ensure 'Prohibit connection to non-domain networks when connected to domain authenticated network' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.6.21.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\WcmSvc\GroupPolicy'; Name = 'fBlockNonDomain'; Type = 'DWord'; Value = 1 }
    # 18.6.23.2.1 Ensure 'Allow Windows to automatically connect to suggested open hotspots, to networks shared by contacts, and to hotspots offering paid services' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.6.23.2.1'; Role = ''; Key = 'SOFTWARE\Microsoft\WcmSvc\wifinetworkmanager\config'; Name = 'AutoConnectAllowedOEM'; Type = 'DWord'; Value = 0 }
    # 18.7.1 Ensure 'Allow Print Spooler to accept client connections' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '18.7.1'; Role = ''; Key = 'Software\Policies\Microsoft\Windows NT\Printers'; Name = 'RegisterSpoolerRemoteRpcEndPoint'; Type = 'DWord'; Value = 2 }
    # 18.7.2 Ensure 'Configure Redirection Guard' is set to 'Enabled: Redirection Guard Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.7.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Printers'; Name = 'RedirectionguardPolicy'; Type = 'DWord'; Value = 1 }
    # 18.7.3 Ensure 'Configure RPC connection settings: Protocol to use for outgoing RPC connections' is set to 'Enabled: RPC over TCP' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.7.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Printers\RPC'; Name = 'RpcUseNamedPipeProtocol'; Type = 'DWord'; Value = 0 }
    # 18.7.4 Ensure 'Configure RPC connection settings: Use authentication for outgoing RPC connections' is set to 'Enabled: Default' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.7.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Printers\RPC'; Name = 'RpcAuthentication'; Type = 'DWord'; Value = 0 }
    # 18.7.5 Ensure 'Configure RPC listener settings: Protocols to allow for incoming RPC connections' is set to 'Enabled: RPC over TCP' (Automated)
    #   Benchmark: REG_DWORD value of 5
    @{ Id = '18.7.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Printers\RPC'; Name = 'RpcProtocols'; Type = 'DWord'; Value = 5 }
    # 18.7.6 Ensure 'Configure RPC listener settings: Authentication protocol to use for incoming RPC connections:' is set to 'Enabled: Negotiate' or higher (Automated)
    #   Benchmark: REG_DWORD value of 0 or 1
    @{ Id = '18.7.6'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Printers\RPC'; Name = 'ForceKerberosForRpc'; Type = 'DWord'; Value = 0 }
    # 18.7.7 Ensure 'Configure RPC over TCP port' is set to 'Enabled: 0' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.7.7'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Printers\RPC'; Name = 'RpcTcpPort'; Type = 'DWord'; Value = 0 }
    # 18.7.8 Ensure 'Limits print driver installation to Administrators' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.7.8'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Printers\PointAndPrint'; Name = 'RestrictDriverInstallationToAdministrators'; Type = 'DWord'; Value = 1 }
    # 18.7.9 Ensure 'Manage processing of Queue-specific files' is set to 'Enabled: Limit Queue-specific files to Color profiles' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.7.9'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Printers'; Name = 'CopyFilesPolicy'; Type = 'DWord'; Value = 1 }
    # 18.7.10 Ensure 'Point and Print Restrictions: When installing drivers for a new connection' is set to 'Enabled: Show warning and elevation prompt' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.7.10'; Role = ''; Key = 'Software\Policies\Microsoft\Windows NT\Printers\PointAndPrint'; Name = 'NoWarningNoElevationOnInstall'; Type = 'DWord'; Value = 0 }
    # 18.7.11 Ensure 'Point and Print Restrictions: When updating drivers for an existing connection' is set to 'Enabled: Show warning and elevation prompt' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.7.11'; Role = ''; Key = 'Software\Policies\Microsoft\Windows NT\Printers\PointAndPrint'; Name = 'UpdatePromptSettings'; Type = 'DWord'; Value = 0 }
    # 18.8.1.1 Ensure 'Turn off notifications network usage' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.8.1.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\PushNotifications'; Name = 'NoCloudApplicationNotification'; Type = 'DWord'; Value = 1 }
    # 18.9.3.1 Ensure 'Include command line in process creation events' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.9.3.1'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System\Audit'; Name = 'ProcessCreationIncludeCmdLine_Enabled'; Type = 'DWord'; Value = 1 }
    # 18.9.4.1 Ensure 'Encryption Oracle Remediation' is set to 'Enabled: Force Updated Clients' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.9.4.1'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System\CredSSP\Parameters'; Name = 'AllowEncryptionOracle'; Type = 'DWord'; Value = 0 }
    # 18.9.4.2 Ensure 'Remote host allows delegation of non- exportable credentials' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.9.4.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\CredentialsDelegation'; Name = 'AllowProtectedCreds'; Type = 'DWord'; Value = 1 }
    # 18.9.5.1 Ensure 'Turn On Virtualization Based Security' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.9.5.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\DeviceGuard'; Name = 'EnableVirtualizationBasedSecurity'; Type = 'DWord'; Value = 1 }
    # 18.9.5.2 Ensure 'Turn On Virtualization Based Security: Select Platform Security Level' is set to 'Secure Boot' or higher (Automated)
    #   Benchmark: REG_DWORD value of 1 or 3
    @{ Id = '18.9.5.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\DeviceGuard'; Name = 'RequirePlatformSecurityFeatures'; Type = 'DWord'; Value = 1 }
    # 18.9.5.3 Ensure 'Turn On Virtualization Based Security: Virtualization Based Protection of Code Integrity' is set to 'Enabled with UEFI lock' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.9.5.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\DeviceGuard'; Name = 'HypervisorEnforcedCodeIntegrity'; Type = 'DWord'; Value = 1 }
    # 18.9.5.4 Ensure 'Turn On Virtualization Based Security: Require UEFI Memory Attributes Table' is set to 'True (checked)' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.9.5.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\DeviceGuard'; Name = 'HVCIMATRequired'; Type = 'DWord'; Value = 1 }
    # 18.9.5.5 Ensure 'Turn On Virtualization Based Security: Credential Guard Configuration' is set to 'Enabled with UEFI lock' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.9.5.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\DeviceGuard'; Name = 'LsaCfgFlags'; Type = 'DWord'; Value = 1 }
    # 18.9.5.6 Ensure 'Turn On Virtualization Based Security: Secure Launch Configuration' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.9.5.6'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\DeviceGuard'; Name = 'ConfigureSystemGuardLaunch'; Type = 'DWord'; Value = 1 }
    # 18.9.7.1.1 Ensure 'Allow installation of devices that match any of these device IDs' is set to 'Enabled: <Org Specific Device IDs>' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.9.7.1.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\DeviceInstall\Restrictions'; Name = 'AllowDeviceIDs'; Type = 'DWord'; Value = 1 }
    @{ Id = '18.9.7.1.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\DeviceInstall\Restrictions\AllowDeviceIDs'; Name = '{number}'; Type = 'DWord'; Value = 1 }
    # 18.9.7.1.2 Ensure 'Apply layered order of evaluation for Allow and Prevent device installation policies across all device match criteria' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.9.7.1.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\DeviceInstall\Restrictions'; Name = 'AllowDenyLayered'; Type = 'DWord'; Value = 1 }
    # 18.9.7.1.3 Ensure 'Display a custom message when installation is prevented by a policy setting' is set to 'Enabled: <Text>' (Automated)
    #   Benchmark: REG_SZ value containing a custom warning message
    @{ Id = '18.9.7.1.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\DeviceInstall\Restrictions\DeniedPolicy'; Name = 'DetailText'; Type = 'String'; Value = 'containing a custom warning message' }
    # 18.9.7.1.4 Ensure 'Display a custom message title when device installation is prevented by a policy setting' is set to 'Enabled: <Text>' (Automated)
    #   Benchmark: REG_SZ value containing a custom title
    @{ Id = '18.9.7.1.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\DeviceInstall\Restrictions\DeniedPolicy'; Name = 'SimpleText'; Type = 'String'; Value = 'containing a custom title' }
    # 18.9.7.1.5 Ensure 'Prevent installation of devices that match any of these device IDs' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.9.7.1.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\DeviceInstall\Restrictions'; Name = 'DenyDeviceIDs'; Type = 'DWord'; Value = 1 }
    # 18.9.7.1.6 Ensure 'Prevent installation of devices that match any of these device IDs: Prevent installation of devices that match any of these device IDs' is set to 'PCI\CC_0C0A' (Automated)
    #   Benchmark: REG_SZ value of PCI\CC_0C0A
    @{ Id = '18.9.7.1.6'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\DeviceInstall\Restrictions\DenyDeviceIDs'; Name = '1'; Type = 'String'; Value = 'PCI\CC_0C0A' }
    # 18.9.7.1.7 Ensure 'Prevent installation of devices that match any of these device IDs: Also apply to matching devices that are already installed.' is set to 'True' (checked) (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.9.7.1.7'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\DeviceInstall\Restrictions'; Name = 'DenyDeviceIDsRetroactive'; Type = 'DWord'; Value = 1 }
    # 18.9.7.1.8 Ensure 'Prevent installation of devices using drivers that match these device setup classes' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.9.7.1.8'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\DeviceInstall\Restrictions'; Name = 'DenyDeviceClasses'; Type = 'DWord'; Value = 1 }
    # 18.9.7.1.9 Ensure 'Prevent installation of devices using drivers that match these device setup classes: Prevent installation of devices using drivers for these device setup' is set to 'IEEE 1394 device setup classes' (Automated)
    #   Benchmark: REG_SZ value of {d48179be-ec20-11d1-b6b8-00c04fa372a7}, {7ebefbc0-3200-11d2-b4c2-00a0C9697d07}, {c06ff265-ae09-48f0-812c-16753d7cba83}, and {6bdd1fc1-810f-11d0-bec7-08002be2092f}
    @{ Id = '18.9.7.1.9'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\DeviceInstall\Restrictions\DenyDeviceClasses'; Name = '1'; Type = 'String'; Value = '{d48179be-ec20-11d1-b6b8-00c04fa372a7}' }
    @{ Id = '18.9.7.1.9'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\DeviceInstall\Restrictions\DenyDeviceClasses'; Name = '2'; Type = 'String'; Value = '{7ebefbc0-3200-11d2-b4c2-00a0C9697d07}' }
    @{ Id = '18.9.7.1.9'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\DeviceInstall\Restrictions\DenyDeviceClasses'; Name = '3'; Type = 'String'; Value = '{c06ff265-ae09-48f0-812c-16753d7cba83}' }
    @{ Id = '18.9.7.1.9'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\DeviceInstall\Restrictions\DenyDeviceClasses'; Name = '4'; Type = 'String'; Value = '{6bdd1fc1-810f-11d0-bec7-08002be2092f}' }
    # 18.9.7.1.11 Ensure 'Prevent installation of removable devices' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.9.7.1.11'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\DeviceInstall\Restrictions'; Name = 'DenyRemovableDevices'; Type = 'DWord'; Value = 1 }
    # 18.9.7.2 Ensure 'Prevent device metadata retrieval from the Internet' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.9.7.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Device Metadata'; Name = 'PreventDeviceMetadataFromNetwork'; Type = 'DWord'; Value = 1 }
    # 18.9.13.1 Ensure 'Boot-Start Driver Initialization Policy' is set to 'Enabled: Good, unknown and bad but critical' (Automated)
    #   Benchmark: REG_DWORD value of 3
    @{ Id = '18.9.13.1'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Policies\EarlyLaunch'; Name = 'DriverLoadPolicy'; Type = 'DWord'; Value = 3 }
    # 18.9.19.2 Ensure 'Configure registry policy processing: Do not apply during periodic background processing' is set to 'Enabled: FALSE' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.9.19.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Group Policy\{35378EAC-683F-11D2-A89A-00C04FBBCFA2}'; Name = 'NoBackgroundPolicy'; Type = 'DWord'; Value = 0 }
    # 18.9.19.3 Ensure 'Configure registry policy processing: Process even if the Group Policy objects have not changed' is set to 'Enabled: TRUE' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.9.19.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Group Policy\{35378EAC-683F-11D2-A89A-00C04FBBCFA2}'; Name = 'NoGPOListChanges'; Type = 'DWord'; Value = 0 }
    # 18.9.19.4 Ensure 'Configure security policy processing: Do not apply during periodic background processing' is set to 'Enabled: FALSE' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.9.19.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Group Policy\{827D319E-6EAC-11D2-A4EA-00C04F79F83A}'; Name = 'NoBackgroundPolicy'; Type = 'DWord'; Value = 0 }
    # 18.9.19.5 Ensure 'Configure security policy processing: Process even if the Group Policy objects have not changed' is set to 'Enabled: TRUE' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.9.19.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Group Policy\{827D319E-6EAC-11D2-A4EA-00C04F79F83A}'; Name = 'NoGPOListChanges'; Type = 'DWord'; Value = 0 }
    # 18.9.19.6 Ensure 'Continue experiences on this device' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.9.19.6'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\System'; Name = 'EnableCdp'; Type = 'DWord'; Value = 0 }
    # 18.9.20.1.1 Ensure 'Turn off access to the Store' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.9.20.1.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Explorer'; Name = 'NoUseStoreOpenWith'; Type = 'DWord'; Value = 1 }
    # 18.9.20.1.2 Ensure 'Turn off downloading of print drivers over HTTP' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.9.20.1.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Printers'; Name = 'DisableWebPnPDownload'; Type = 'DWord'; Value = 1 }
    # 18.9.20.1.3 Ensure 'Turn off handwriting personalization data sharing' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.9.20.1.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\TabletPC'; Name = 'PreventHandwritingDataSharing'; Type = 'DWord'; Value = 1 }
    # 18.9.20.1.4 Ensure 'Turn off handwriting recognition error reporting' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.9.20.1.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\HandwritingErrorReports'; Name = 'PreventHandwritingErrorReports'; Type = 'DWord'; Value = 1 }
    # 18.9.20.1.5 Ensure 'Turn off Internet Connection Wizard if URL connection is referring to Microsoft.com' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.9.20.1.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Internet Connection Wizard'; Name = 'ExitOnMSICW'; Type = 'DWord'; Value = 1 }
    # 18.9.20.1.6 Ensure 'Turn off Internet download for Web publishing and online ordering wizards' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.9.20.1.6'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer'; Name = 'NoWebServices'; Type = 'DWord'; Value = 1 }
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
    # 18.9.24.1 Ensure 'Enumeration policy for external devices incompatible with Kernel DMA Protection' is set to 'Enabled: Block All' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.9.24.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Kernel DMA Protection'; Name = 'DeviceEnumerationPolicy'; Type = 'DWord'; Value = 0 }
    # 18.9.26.1 Ensure 'Allow Custom SSPs and APs to be loaded into LSASS' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.9.26.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\System'; Name = 'AllowCustomSSPsAPs'; Type = 'DWord'; Value = 0 }
    # 18.9.26.2 Ensure 'Configures LSASS to run as a protected process' is set to 'Enabled: Enabled with UEFI Lock' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.9.26.2'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Control\Lsa'; Name = 'RunAsPPL'; Type = 'DWord'; Value = 1 }
    # 18.9.27.1 Ensure 'Disallow copying of user input methods to the system account for sign-in' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.9.27.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Control Panel\International'; Name = 'BlockUserInputMethodsForSignIn'; Type = 'DWord'; Value = 1 }
    # 18.9.28.1 Ensure 'Block user from showing account details on sign-in' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.9.28.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\System'; Name = 'BlockUserFromShowingAccountDetailsOnSignin'; Type = 'DWord'; Value = 1 }
    # 18.9.28.2 Ensure 'Do not display network selection UI' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.9.28.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\System'; Name = 'DontDisplayNetworkSelectionUI'; Type = 'DWord'; Value = 1 }
    # 18.9.28.3 Ensure 'Do not enumerate connected users on domain-joined computers' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.9.28.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\System'; Name = 'DontEnumerateConnectedUsers'; Type = 'DWord'; Value = 1 }
    # 18.9.28.4 Ensure 'Enumerate local users on domain-joined computers' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.9.28.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\System'; Name = 'EnumerateLocalUsers'; Type = 'DWord'; Value = 0 }
    # 18.9.28.5 Ensure 'Turn off app notifications on the lock screen' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.9.28.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\System'; Name = 'DisableLockScreenAppNotifications'; Type = 'DWord'; Value = 1 }
    # 18.9.28.6 Ensure 'Turn off picture password sign-in' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.9.28.6'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\System'; Name = 'BlockDomainPicturePassword'; Type = 'DWord'; Value = 1 }
    # 18.9.28.7 Ensure 'Turn on convenience PIN sign-in' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.9.28.7'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\System'; Name = 'AllowDomainPINLogon'; Type = 'DWord'; Value = 0 }
    # 18.9.31.1 Ensure 'Allow Clipboard synchronization across devices' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.9.31.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\System'; Name = 'AllowCrossDeviceClipboard'; Type = 'DWord'; Value = 0 }
    # 18.9.31.2 Ensure 'Allow upload of User Activities' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.9.31.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\System'; Name = 'UploadUserActivities'; Type = 'DWord'; Value = 0 }
    # 18.9.33.6.1 Ensure 'Allow network connectivity during connected-standby (on battery)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.9.33.6.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Power\PowerSettings\f15576e8-98b7-4186-b944-eafa664402d9'; Name = 'DCSettingIndex'; Type = 'DWord'; Value = 0 }
    # 18.9.33.6.2 Ensure 'Allow network connectivity during connected-standby (plugged in)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.9.33.6.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Power\PowerSettings\f15576e8-98b7-4186-b944-eafa664402d9'; Name = 'ACSettingIndex'; Type = 'DWord'; Value = 0 }
    # 18.9.33.6.3 Ensure 'Allow standby states (S1-S3) when sleeping (on battery)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.9.33.6.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Power\PowerSettings\abfc2519-3608-4c2a-94ea-171b0ed546ab'; Name = 'DCSettingIndex'; Type = 'DWord'; Value = 0 }
    # 18.9.33.6.4 Ensure 'Allow standby states (S1-S3) when sleeping (plugged in)' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.9.33.6.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Power\PowerSettings\abfc2519-3608-4c2a-94ea-171b0ed546ab'; Name = 'ACSettingIndex'; Type = 'DWord'; Value = 0 }
    # 18.9.33.6.5 Ensure 'Require a password when a computer wakes (on battery)' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.9.33.6.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Power\PowerSettings\0e796bdb-100d-47d6-a2d5-f7d2daa51f51'; Name = 'DCSettingIndex'; Type = 'DWord'; Value = 1 }
    # 18.9.33.6.6 Ensure 'Require a password when a computer wakes (plugged in)' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.9.33.6.6'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Power\PowerSettings\0e796bdb-100d-47d6-a2d5-f7d2daa51f51'; Name = 'ACSettingIndex'; Type = 'DWord'; Value = 1 }
    # 18.9.35.1 Ensure 'Configure Offer Remote Assistance' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.9.35.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services'; Name = 'fAllowUnsolicited'; Type = 'DWord'; Value = 0 }
    # 18.9.35.2 Ensure 'Configure Solicited Remote Assistance' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.9.35.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services'; Name = 'fAllowToGetHelp'; Type = 'DWord'; Value = 0 }
    # 18.9.36.1 Ensure 'Enable RPC Endpoint Mapper Client Authentication' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.9.36.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Rpc'; Name = 'EnableAuthEpResolution'; Type = 'DWord'; Value = 1 }
    # 18.9.36.2 Ensure 'Restrict Unauthenticated RPC clients' is set to 'Enabled: Authenticated' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.9.36.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Rpc'; Name = 'RestrictRemoteClients'; Type = 'DWord'; Value = 1 }
    # 18.9.47.5.1 Ensure 'Microsoft Support Diagnostic Tool: Turn on MSDT interactive communication with support provider' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.9.47.5.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\ScriptedDiagnosticsProvider\Policy'; Name = 'DisableQueryRemoteServer'; Type = 'DWord'; Value = 0 }
    # 18.9.47.11.1 Ensure 'Enable/Disable PerfTrack' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.9.47.11.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\WDI\{9c5a40da-b965-4fc3-8781-88dd50a6299d}'; Name = 'ScenarioExecutionEnabled'; Type = 'DWord'; Value = 0 }
    # 18.9.49.1 Ensure 'Turn off the advertising ID' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.9.49.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\AdvertisingInfo'; Name = 'DisabledByGroupPolicy'; Type = 'DWord'; Value = 1 }
    # 18.9.51.1.1 Ensure 'Enable Windows NTP Client' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.9.51.1.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\W32Time\TimeProviders\NtpClient'; Name = 'Enabled'; Type = 'DWord'; Value = 1 }
    # 18.9.51.1.2 Ensure 'Enable Windows NTP Server' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.9.51.1.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\W32Time\TimeProviders\NtpServer'; Name = 'Enabled'; Type = 'DWord'; Value = 0 }
    # 18.10.3.1 Ensure 'Allow a Windows app to share application data between users' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.3.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\AppModel\StateManager'; Name = 'AllowSharedLocalAppData'; Type = 'DWord'; Value = 0 }
    # 18.10.3.2 Ensure 'Prevent non-admin users from installing packaged Windows apps' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.3.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Appx'; Name = 'BlockNonAdminUserInstall'; Type = 'DWord'; Value = 1 }
    # 18.10.4.1 Ensure 'Let Windows apps activate with voice while the system is locked' is set to 'Enabled: Force Deny' (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '18.10.4.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\AppPrivacy'; Name = 'LetAppsActivateWithVoiceAboveLock'; Type = 'DWord'; Value = 2 }
    # 18.10.5.1 Ensure 'Allow Microsoft accounts to be optional' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.5.1'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System'; Name = 'MSAOptional'; Type = 'DWord'; Value = 1 }
    # 18.10.5.2 Ensure 'Block launching Universal Windows apps with Windows Runtime API access from hosted content.' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.5.2'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System'; Name = 'BlockHostedAppAccessWinRT'; Type = 'DWord'; Value = 1 }
    # 18.10.6.1 Ensure 'Turn off Inventory Collector' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.6.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\AppCompat'; Name = 'DisableInventory'; Type = 'DWord'; Value = 1 }
    # 18.10.7.1 Ensure 'Disallow Autoplay for non-volume devices' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.7.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Explorer'; Name = 'NoAutoplayfornonVolume'; Type = 'DWord'; Value = 1 }
    # 18.10.7.2 Ensure 'Set the default behavior for AutoRun' is set to 'Enabled: Do not execute any autorun commands' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.7.2'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer'; Name = 'NoAutorun'; Type = 'DWord'; Value = 1 }
    # 18.10.7.3 Ensure 'Turn off Autoplay' is set to 'Enabled: All drives' (Automated)
    #   Benchmark: REG_DWORD value of 255
    @{ Id = '18.10.7.3'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer'; Name = 'NoDriveTypeAutoRun'; Type = 'DWord'; Value = 255 }
    # 18.10.8.1.1 Ensure 'Configure enhanced anti-spoofing' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.8.1.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Biometrics\FacialFeatures'; Name = 'EnhancedAntiSpoofing'; Type = 'DWord'; Value = 1 }
    # 18.10.9.1.1 Ensure 'Allow access to BitLocker-protected fixed data drives from earlier versions of Windows' is set to 'Disabled' (Automated)
    #   Benchmark: REG_SZ that is <blank> i.e. no value set
    @{ Id = '18.10.9.1.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'FDVDiscoveryVolumeType'; Type = 'String'; Value = '' }
    # 18.10.9.1.2 Ensure 'Choose how BitLocker-protected fixed drives can be recovered' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.9.1.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'FDVRecovery'; Type = 'DWord'; Value = 1 }
    # 18.10.9.1.3 Ensure 'Choose how BitLocker-protected fixed drives can be recovered: Allow data recovery agent' is set to 'Enabled: True' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.9.1.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'FDVManageDRA'; Type = 'DWord'; Value = 1 }
    # 18.10.9.1.4 Ensure 'Choose how BitLocker-protected fixed drives can be recovered: Recovery Password' is set to 'Enabled: Allow 48-digit recovery password' or higher (Automated)
    #   Benchmark: REG_DWORD value of 2 or 1
    @{ Id = '18.10.9.1.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'FDVRecoveryPassword'; Type = 'DWord'; Value = 2 }
    # 18.10.9.1.5 Ensure 'Choose how BitLocker-protected fixed drives can be recovered: Recovery Key' is set to 'Enabled: Allow 256-bit recovery key' or higher (Automated)
    #   Benchmark: REG_DWORD value of 2 or 1
    @{ Id = '18.10.9.1.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'FDVRecoveryKey'; Type = 'DWord'; Value = 2 }
    # 18.10.9.1.6 Ensure 'Choose how BitLocker-protected fixed drives can be recovered: Omit recovery options from the BitLocker setup wizard' is set to 'Enabled: True' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.9.1.6'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'FDVHideRecoveryPage'; Type = 'DWord'; Value = 1 }
    # 18.10.9.1.7 Ensure 'Choose how BitLocker-protected fixed drives can be recovered: Save BitLocker recovery information to AD DS for fixed data drives' is set to 'Enabled: False' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.9.1.7'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'FDVActiveDirectoryBackup'; Type = 'DWord'; Value = 0 }
    # 18.10.9.1.8 Ensure 'Choose how BitLocker-protected fixed drives can be recovered: Configure storage of BitLocker recovery information to AD DS' is set to 'Enabled: Backup recovery passwords and key packages' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.9.1.8'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'FDVActiveDirectoryInfoToStore'; Type = 'DWord'; Value = 1 }
    # 18.10.9.1.9 Ensure 'Choose how BitLocker-protected fixed drives can be recovered: Do not enable BitLocker until recovery information is stored to AD DS for fixed data drives' is set to 'Enabled: False' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.9.1.9'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'FDVRequireActiveDirectoryBackup'; Type = 'DWord'; Value = 0 }
    # 18.10.9.1.10 Ensure 'Configure use of hardware-based encryption for fixed data drives' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.9.1.10'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'FDVHardwareEncryption'; Type = 'DWord'; Value = 0 }
    # 18.10.9.1.11 Ensure 'Configure use of passwords for fixed data drives' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.9.1.11'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'FDVPassphrase'; Type = 'DWord'; Value = 0 }
    # 18.10.9.1.12 Ensure 'Configure use of smart cards on fixed data drives' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.9.1.12'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'FDVAllowUserCert'; Type = 'DWord'; Value = 1 }
    # 18.10.9.1.13 Ensure 'Configure use of smart cards on fixed data drives: Require use of smart cards on fixed data drives' is set to 'Enabled: True' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.9.1.13'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'FDVEnforceUserCert'; Type = 'DWord'; Value = 1 }
    # 18.10.9.2.1 Ensure 'Allow enhanced PINs for startup' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.9.2.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'UseEnhancedPin'; Type = 'DWord'; Value = 1 }
    # 18.10.9.2.2 Ensure 'Allow Secure Boot for integrity validation' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.9.2.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'OSAllowSecureBootForIntegrity'; Type = 'DWord'; Value = 1 }
    # 18.10.9.2.3 Ensure 'Choose how BitLocker-protected operating system drives can be recovered' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.9.2.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'OSRecovery'; Type = 'DWord'; Value = 1 }
    # 18.10.9.2.4 Ensure 'Choose how BitLocker-protected operating system drives can be recovered: Allow data recovery agent' is set to 'Enabled: False' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.9.2.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'OSManageDRA'; Type = 'DWord'; Value = 0 }
    # 18.10.9.2.5 Ensure 'Choose how BitLocker-protected operating system drives can be recovered: Recovery Password' is set to 'Enabled: Require 48-digit recovery password' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.9.2.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'OSRecoveryPassword'; Type = 'DWord'; Value = 1 }
    # 18.10.9.2.6 Ensure 'Choose how BitLocker-protected operating system drives can be recovered: Recovery Key' is set to 'Enabled: Do not allow 256-bit recovery key' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.9.2.6'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'OSRecoveryKey'; Type = 'DWord'; Value = 0 }
    # 18.10.9.2.7 Ensure 'Choose how BitLocker-protected operating system drives can be recovered: Omit recovery options from the BitLocker setup wizard' is set to 'Enabled: True' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.9.2.7'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'OSHideRecoveryPage'; Type = 'DWord'; Value = 1 }
    # 18.10.9.2.8 Ensure 'Choose how BitLocker-protected operating system drives can be recovered: Save BitLocker recovery information to AD DS for operating system drives' is set to 'Enabled: True' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.9.2.8'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'OSActiveDirectoryBackup'; Type = 'DWord'; Value = 1 }
    # 18.10.9.2.9 Ensure 'Choose how BitLocker-protected operating system drives can be recovered: Configure storage of BitLocker recovery information to AD DS:' is set to 'Enabled: Store recovery passwords and key packages' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.9.2.9'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'OSActiveDirectoryInfoToStore'; Type = 'DWord'; Value = 1 }
    # 18.10.9.2.10 Ensure 'Choose how BitLocker-protected operating system drives can be recovered: Do not enable BitLocker until recovery information is stored to AD DS for operating system drives' is set to 'Enabled: True' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.9.2.10'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'OSRequireActiveDirectoryBackup'; Type = 'DWord'; Value = 1 }
    # 18.10.9.2.11 Ensure 'Configure use of hardware-based encryption for operating system drives' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.9.2.11'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'OSHardwareEncryption'; Type = 'DWord'; Value = 0 }
    # 18.10.9.2.12 Ensure 'Configure use of passwords for operating system drives' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.9.2.12'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'OSPassphrase'; Type = 'DWord'; Value = 0 }
    # 18.10.9.2.13 Ensure 'Require additional authentication at startup' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.9.2.13'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'UseAdvancedStartup'; Type = 'DWord'; Value = 1 }
    # 18.10.9.2.14 Ensure 'Require additional authentication at startup: Allow BitLocker without a compatible TPM' is set to 'Enabled: False' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.9.2.14'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'EnableBDEWithNoTPM'; Type = 'DWord'; Value = 0 }
    # 18.10.9.3.1 Ensure 'Allow access to BitLocker-protected removable data drives from earlier versions of Windows' is set to 'Disabled' (Automated)
    #   Benchmark: REG_SZ value of <blank> i.e. no value set
    @{ Id = '18.10.9.3.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'RDVDiscoveryVolumeType'; Type = 'String'; Value = '' }
    # 18.10.9.3.2 Ensure 'Choose how BitLocker-protected removable drives can be recovered' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.9.3.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'RDVRecovery'; Type = 'DWord'; Value = 1 }
    # 18.10.9.3.3 Ensure 'Choose how BitLocker-protected removable drives can be recovered: Allow data recovery agent' is set to 'Enabled: True' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.9.3.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'RDVManageDRA'; Type = 'DWord'; Value = 1 }
    # 18.10.9.3.4 Ensure 'Choose how BitLocker-protected removable drives can be recovered: Recovery Password' is set to 'Enabled: Do not allow 48-digit recovery password' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.9.3.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'RDVRecoveryPassword'; Type = 'DWord'; Value = 0 }
    # 18.10.9.3.5 Ensure 'Choose how BitLocker-protected removable drives can be recovered: Recovery Key' is set to 'Enabled: Do not allow 256-bit recovery key' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.9.3.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'RDVRecoveryKey'; Type = 'DWord'; Value = 0 }
    # 18.10.9.3.6 Ensure 'Choose how BitLocker-protected removable drives can be recovered: Omit recovery options from the BitLocker setup wizard' is set to 'Enabled: True' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.9.3.6'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'RDVHideRecoveryPage'; Type = 'DWord'; Value = 1 }
    # 18.10.9.3.7 Ensure 'Choose how BitLocker-protected removable drives can be recovered: Save BitLocker recovery information to AD DS for removable data drives' is set to 'Enabled: False' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.9.3.7'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'RDVActiveDirectoryBackup'; Type = 'DWord'; Value = 0 }
    # 18.10.9.3.8 Ensure 'Choose how BitLocker-protected removable drives can be recovered: Configure storage of BitLocker recovery information to AD DS:' is set to 'Enabled: Backup recovery passwords and key packages' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.9.3.8'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'RDVActiveDirectoryInfoToStore'; Type = 'DWord'; Value = 1 }
    # 18.10.9.3.9 Ensure 'Choose how BitLocker-protected removable drives can be recovered: Do not enable BitLocker until recovery information is stored to AD DS for removable data drives' is set to 'Enabled: False' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.9.3.9'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'RDVRequireActiveDirectoryBackup'; Type = 'DWord'; Value = 0 }
    # 18.10.9.3.10 Ensure 'Configure use of hardware-based encryption for removable data drives' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.9.3.10'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'RDVHardwareEncryption'; Type = 'DWord'; Value = 0 }
    # 18.10.9.3.11 Ensure 'Configure use of passwords for removable data drives' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.9.3.11'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'RDVPassphrase'; Type = 'DWord'; Value = 0 }
    # 18.10.9.3.12 Ensure 'Configure use of smart cards on removable data drives' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.9.3.12'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'RDVAllowUserCert'; Type = 'DWord'; Value = 1 }
    # 18.10.9.3.13 Ensure 'Configure use of smart cards on removable data drives: Require use of smart cards on removable data drives' is set to 'Enabled: True' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.9.3.13'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'RDVEnforceUserCert'; Type = 'DWord'; Value = 1 }
    # 18.10.9.3.14 Ensure 'Deny write access to removable drives not protected by BitLocker' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.9.3.14'; Role = ''; Key = 'SYSTEM\CurrentControlSet\Policies\Microsoft\FVE'; Name = 'RDVDenyWriteAccess'; Type = 'DWord'; Value = 1 }
    # 18.10.9.3.15 Ensure 'Deny write access to removable drives not protected by BitLocker: Do not allow write access to devices configured in another organization' is set to 'Enabled: False' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.9.3.15'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'RDVDenyCrossOrg'; Type = 'DWord'; Value = 0 }
    # 18.10.9.4 Ensure 'Disable new DMA devices when this computer is locked' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.9.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\FVE'; Name = 'DisableExternalDMAUnderLock'; Type = 'DWord'; Value = 1 }
    # 18.10.10.1 Ensure 'Allow Use of Camera' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.10.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Camera'; Name = 'AllowCamera'; Type = 'DWord'; Value = 0 }
    # 18.10.12.1 Ensure 'Turn off cloud consumer account state content' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.12.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\CloudContent'; Name = 'DisableConsumerAccountStateContent'; Type = 'DWord'; Value = 1 }
    # 18.10.12.2 Ensure 'Turn off cloud optimized content' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.12.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\CloudContent'; Name = 'DisableCloudOptimizedContent'; Type = 'DWord'; Value = 1 }
    # 18.10.12.3 Ensure 'Turn off Microsoft consumer experiences' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.12.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\CloudContent'; Name = 'DisableWindowsConsumerFeatures'; Type = 'DWord'; Value = 1 }
    # 18.10.13.1 Ensure 'Require pin for pairing' is set to 'Enabled: First Time' OR 'Enabled: Always' (Automated)
    #   Benchmark: REG_DWORD value of 1 or 2
    @{ Id = '18.10.13.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Connect'; Name = 'RequirePinForPairing'; Type = 'DWord'; Value = 1 }
    # 18.10.14.1 Ensure 'Do not display the password reveal button' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.14.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\CredUI'; Name = 'DisablePasswordReveal'; Type = 'DWord'; Value = 1 }
    # 18.10.14.2 Ensure 'Enumerate administrator accounts on elevation' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.14.2'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\CredUI'; Name = 'EnumerateAdministrators'; Type = 'DWord'; Value = 0 }
    # 18.10.14.3 Ensure 'Prevent the use of security questions for local accounts' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.14.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\System'; Name = 'NoLocalPasswordResetQuestions'; Type = 'DWord'; Value = 1 }
    # 18.10.15.1 Ensure 'Allow Diagnostic Data' is set to 'Enabled: Diagnostic data off (not recommended)' or 'Enabled: Send required diagnostic data' (Automated)
    #   Benchmark: REG_DWORD value of 0 or 1
    @{ Id = '18.10.15.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\DataCollection'; Name = 'AllowTelemetry'; Type = 'DWord'; Value = 0 }
    # 18.10.15.2 Ensure 'Configure Authenticated Proxy usage for the Connected User Experience and Telemetry service' is set to 'Enabled: Disable Authenticated Proxy usage' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.15.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\DataCollection'; Name = 'DisableEnterpriseAuthProxy'; Type = 'DWord'; Value = 1 }
    # 18.10.15.3 Ensure 'Disable OneSettings Downloads' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.15.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\DataCollection'; Name = 'DisableOneSettingsDownloads'; Type = 'DWord'; Value = 1 }
    # 18.10.15.4 Ensure 'Do not show feedback notifications' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.15.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\DataCollection'; Name = 'DoNotShowFeedbackNotifications'; Type = 'DWord'; Value = 1 }
    # 18.10.15.5 Ensure 'Enable OneSettings Auditing' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.15.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\DataCollection'; Name = 'EnableOneSettingsAuditing'; Type = 'DWord'; Value = 1 }
    # 18.10.15.6 Ensure 'Limit Diagnostic Log Collection' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.15.6'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\DataCollection'; Name = 'LimitDiagnosticLogCollection'; Type = 'DWord'; Value = 1 }
    # 18.10.15.7 Ensure 'Limit Dump Collection' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.15.7'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\DataCollection'; Name = 'LimitDumpCollection'; Type = 'DWord'; Value = 1 }
    # 18.10.15.8 Ensure 'Toggle user control over Insider builds' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.15.8'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\PreviewBuilds'; Name = 'AllowBuildPreview'; Type = 'DWord'; Value = 0 }
    # 18.10.17.1 Ensure 'Enable App Installer' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.17.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\AppInstaller'; Name = 'EnableAppInstaller'; Type = 'DWord'; Value = 0 }
    # 18.10.17.2 Ensure 'Enable App Installer Experimental Features' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.17.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\AppInstaller'; Name = 'EnableExperimentalFeatures'; Type = 'DWord'; Value = 0 }
    # 18.10.17.3 Ensure 'Enable App Installer Hash Override' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.17.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\AppInstaller'; Name = 'EnableHashOverride'; Type = 'DWord'; Value = 0 }
    # 18.10.17.4 Ensure 'Enable App Installer ms-appinstaller protocol' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.17.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\AppInstaller'; Name = 'EnableMSAppInstallerProtocol'; Type = 'DWord'; Value = 0 }
    # 18.10.25.1.1 Ensure 'Application: Control Event Log behavior when the log file reaches its maximum size' is set to 'Disabled' (Automated)
    #   Benchmark: REG_SZ value of 0
    @{ Id = '18.10.25.1.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\EventLog\Application'; Name = 'Retention'; Type = 'String'; Value = '0' }
    # 18.10.25.1.2 Ensure 'Application: Specify the maximum log file size (KB)' is set to 'Enabled: 32,768 or greater' (Automated)
    #   Benchmark: REG_DWORD value of 32768 or greater
    @{ Id = '18.10.25.1.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\EventLog\Application'; Name = 'MaxSize'; Type = 'DWord'; Value = 32768 }
    # 18.10.25.2.1 Ensure 'Security: Control Event Log behavior when the log file reaches its maximum size' is set to 'Disabled' (Automated)
    #   Benchmark: REG_SZ value of 0
    @{ Id = '18.10.25.2.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\EventLog\Security'; Name = 'Retention'; Type = 'String'; Value = '0' }
    # 18.10.25.2.2 Ensure 'Security: Specify the maximum log file size (KB)' is set to 'Enabled: 196,608 or greater' (Automated)
    #   Benchmark: REG_DWORD value of 196608 or greater
    @{ Id = '18.10.25.2.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\EventLog\Security'; Name = 'MaxSize'; Type = 'DWord'; Value = 196608 }
    # 18.10.25.3.1 Ensure 'Setup: Control Event Log behavior when the log file reaches its maximum size' is set to 'Disabled' (Automated)
    #   Benchmark: REG_SZ value of 0
    @{ Id = '18.10.25.3.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\EventLog\Setup'; Name = 'Retention'; Type = 'String'; Value = '0' }
    # 18.10.25.3.2 Ensure 'Setup: Specify the maximum log file size (KB)' is set to 'Enabled: 32,768 or greater' (Automated)
    #   Benchmark: REG_DWORD value of 32768 or greater
    @{ Id = '18.10.25.3.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\EventLog\Setup'; Name = 'MaxSize'; Type = 'DWord'; Value = 32768 }
    # 18.10.25.4.1 Ensure 'System: Control Event Log behavior when the log file reaches its maximum size' is set to 'Disabled' (Automated)
    #   Benchmark: REG_SZ value of 0
    @{ Id = '18.10.25.4.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\EventLog\System'; Name = 'Retention'; Type = 'String'; Value = '0' }
    # 18.10.25.4.2 Ensure 'System: Specify the maximum log file size (KB)' is set to 'Enabled: 32,768 or greater' (Automated)
    #   Benchmark: REG_DWORD value of 32768 or greater
    @{ Id = '18.10.25.4.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\EventLog\System'; Name = 'MaxSize'; Type = 'DWord'; Value = 32768 }
    # 18.10.28.2 Ensure 'Turn off Data Execution Prevention for Explorer' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.28.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Explorer'; Name = 'NoDataExecutionPrevention'; Type = 'DWord'; Value = 0 }
    # 18.10.28.3 Ensure 'Turn off heap termination on corruption' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.28.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Explorer'; Name = 'NoHeapTerminationOnCorruption'; Type = 'DWord'; Value = 0 }
    # 18.10.28.4 Ensure 'Turn off shell protocol protected mode' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.28.4'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer'; Name = 'PreXPSP2ShellProtocolBehavior'; Type = 'DWord'; Value = 0 }
    # 18.10.34.1 Ensure 'Disable Internet Explorer 11 as a standalone browser' is set to 'Enabled: Always' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.34.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Internet Explorer\Main'; Name = 'NotifyDisableIEOptions'; Type = 'DWord'; Value = 1 }
    # 18.10.36.1 Ensure 'Turn off location' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.36.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\LocationAndSensors'; Name = 'DisableLocation'; Type = 'DWord'; Value = 1 }
    # 18.10.40.1 Ensure 'Allow Message Service Cloud Sync' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.40.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Messaging'; Name = 'AllowMessageSync'; Type = 'DWord'; Value = 0 }
    # 18.10.41.1 Ensure 'Block all consumer Microsoft account user authentication' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.41.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\MicrosoftAccount'; Name = 'DisableUserAuth'; Type = 'DWord'; Value = 1 }
    # 18.10.42.5.1 Ensure 'Configure local setting override for reporting to Microsoft MAPS' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.42.5.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows Defender\Spynet'; Name = 'LocalSettingOverrideSpynetReporting'; Type = 'DWord'; Value = 0 }
    # 18.10.42.6.1.1 Ensure 'Configure Attack Surface Reduction rules' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.42.6.1.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows Defender\Windows Defender Exploit Guard\ASR'; Name = 'ExploitGuard_ASR_Rules'; Type = 'DWord'; Value = 1 }
    # 18.10.42.6.1.2 Ensure 'Configure Attack Surface Reduction rules: Set the state for each ASR rule' is configured (Automated)
    #   Benchmark: REG_SZ value of 1 for each rule
    @{ Id = '18.10.42.6.1.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows Defender\Windows Defender Exploit Guard\ASR\Rules'; Name = '26190899-1602-49e8-8b27-eb1d0a1ce869'; Type = 'String'; Value = '1' }
    @{ Id = '18.10.42.6.1.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows Defender\Windows Defender Exploit Guard\ASR\Rules'; Name = '3b576869-a4ec-4529-8536-b80a7769e899'; Type = 'String'; Value = '1' }
    @{ Id = '18.10.42.6.1.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows Defender\Windows Defender Exploit Guard\ASR\Rules'; Name = '56a863a9-875e-4185-98a7-b882c64b5ce5'; Type = 'String'; Value = '1' }
    @{ Id = '18.10.42.6.1.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows Defender\Windows Defender Exploit Guard\ASR\Rules'; Name = '5beb7efe-fd9a-4556-801d-275e5ffc04cc'; Type = 'String'; Value = '1' }
    @{ Id = '18.10.42.6.1.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows Defender\Windows Defender Exploit Guard\ASR\Rules'; Name = '75668c1f-73b5-4cf0-bb93-3ecf5cb7cc84'; Type = 'String'; Value = '1' }
    @{ Id = '18.10.42.6.1.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows Defender\Windows Defender Exploit Guard\ASR\Rules'; Name = '7674ba52-37eb-4a4f-a9a1-f0f9a1619a2c'; Type = 'String'; Value = '1' }
    @{ Id = '18.10.42.6.1.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows Defender\Windows Defender Exploit Guard\ASR\Rules'; Name = '92e97fa1-2edf-4476-bdd6-9dd0b4dddc7b'; Type = 'String'; Value = '1' }
    @{ Id = '18.10.42.6.1.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows Defender\Windows Defender Exploit Guard\ASR\Rules'; Name = '9e6c4e1f-7d60-472f-ba1a-a39ef669e4b2'; Type = 'String'; Value = '1' }
    @{ Id = '18.10.42.6.1.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows Defender\Windows Defender Exploit Guard\ASR\Rules'; Name = 'b2b3f03d-6a65-4f7b-a9c7-1c7ef74a9ba4'; Type = 'String'; Value = '1' }
    @{ Id = '18.10.42.6.1.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows Defender\Windows Defender Exploit Guard\ASR\Rules'; Name = 'be9ba2d9-53ea-4cdc-84e5-9b1eeee46550'; Type = 'String'; Value = '1' }
    @{ Id = '18.10.42.6.1.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows Defender\Windows Defender Exploit Guard\ASR\Rules'; Name = 'd3e037e1-3eb8-44c8-a917-57927947596d'; Type = 'String'; Value = '1' }
    @{ Id = '18.10.42.6.1.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows Defender\Windows Defender Exploit Guard\ASR\Rules'; Name = 'd4f940ab-401b-4efc-aadc-ad5f3c50688a'; Type = 'String'; Value = '1' }
    @{ Id = '18.10.42.6.1.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows Defender\Windows Defender Exploit Guard\ASR\Rules'; Name = 'e6db77e5-3df2-4cf1-b95a-636979351e5b'; Type = 'String'; Value = '1' }
    # 18.10.42.6.3.1 Ensure 'Prevent users and apps from accessing dangerous websites' is set to 'Enabled: Block' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.42.6.3.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\windows Defender\Windows Defender Exploit Guard\Network Protection'; Name = 'EnableNetworkProtection'; Type = 'DWord'; Value = 1 }
    # 18.10.42.7.1 Ensure 'Enable file hash computation feature' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.42.7.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows Defender\MpEngine'; Name = 'EnableFileHashComputation'; Type = 'DWord'; Value = 1 }
    # 18.10.42.10.1 Ensure 'Scan all downloaded files and attachments' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.42.10.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows Defender\Real-Time Protection'; Name = 'DisableIOAVProtection'; Type = 'DWord'; Value = 0 }
    # 18.10.42.10.2 Ensure 'Turn off real-time protection' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.42.10.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows Defender\Real-Time Protection'; Name = 'DisableRealtimeMonitoring'; Type = 'DWord'; Value = 0 }
    # 18.10.42.10.3 Ensure 'Turn on behavior monitoring' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.42.10.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows Defender\Real-Time Protection'; Name = 'DisableBehaviorMonitoring'; Type = 'DWord'; Value = 0 }
    # 18.10.42.10.4 Ensure 'Turn on script scanning' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.42.10.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows Defender\Real-Time Protection'; Name = 'DisableScriptScanning'; Type = 'DWord'; Value = 0 }
    # 18.10.42.12.1 Ensure 'Configure Watson events' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.42.12.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows Defender\Reporting'; Name = 'DisableGenericRePorts'; Type = 'DWord'; Value = 1 }
    # 18.10.42.13.1 Ensure 'Scan packed executables' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.42.13.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows Defender\Scan'; Name = 'DisablePackedExeScanning'; Type = 'DWord'; Value = 0 }
    # 18.10.42.13.2 Ensure 'Scan removable drives' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.42.13.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows Defender\Scan'; Name = 'DisableRemovableDriveScanning'; Type = 'DWord'; Value = 0 }
    # 18.10.42.13.3 Ensure 'Turn on e-mail scanning' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.42.13.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows Defender\Scan'; Name = 'DisableEmailScanning'; Type = 'DWord'; Value = 0 }
    # 18.10.42.16 Ensure 'Configure detection for potentially unwanted applications' is set to 'Enabled: Block' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.42.16'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows Defender'; Name = 'PUAProtection'; Type = 'DWord'; Value = 1 }
    # 18.10.42.17 Ensure 'Turn off Microsoft Defender AntiVirus' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.42.17'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows Defender'; Name = 'DisableAntiSpyware'; Type = 'DWord'; Value = 0 }
    # 18.10.43.1 Ensure 'Allow auditing events in Microsoft Defender Application Guard' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.43.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\AppHVSI'; Name = 'AuditApplicationGuard'; Type = 'DWord'; Value = 1 }
    # 18.10.43.2 Ensure 'Allow camera and microphone access in Microsoft Defender Application Guard' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.43.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\AppHVSI'; Name = 'AllowCameraMicrophoneRedirection'; Type = 'DWord'; Value = 0 }
    # 18.10.43.3 Ensure 'Allow data persistence for Microsoft Defender Application Guard' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.43.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\AppHVSI'; Name = 'AllowPersistence'; Type = 'DWord'; Value = 0 }
    # 18.10.43.4 Ensure 'Allow files to download and save to the host operating system from Microsoft Defender Application Guard' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.43.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\AppHVSI'; Name = 'SaveFilesToHost'; Type = 'DWord'; Value = 0 }
    # 18.10.43.5 Ensure 'Configure Microsoft Defender Application Guard clipboard settings: Clipboard behavior setting' is set to 'Enabled: Enable clipboard operation from an isolated session to the host' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.43.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\AppHVSI'; Name = 'AppHVSIClipboardSettings'; Type = 'DWord'; Value = 1 }
    # 18.10.43.6 Ensure 'Turn on Microsoft Defender Application Guard in Managed Mode' is set to 'Enabled: 1' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.43.6'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\AppHVSI'; Name = 'AllowAppHVSI_ProviderSet'; Type = 'DWord'; Value = 1 }
    # 18.10.49.1 Ensure 'Enable news and interests on the taskbar' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.49.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Windows Feeds'; Name = 'EnableFeeds'; Type = 'DWord'; Value = 0 }
    # 18.10.50.1 Ensure 'Prevent the usage of OneDrive for file storage' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.50.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\OneDrive'; Name = 'DisableFileSyncNGSC'; Type = 'DWord'; Value = 1 }
    # 18.10.55.1 Ensure 'Turn off Push To Install service' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.55.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\PushToInstall'; Name = 'DisablePushToInstall'; Type = 'DWord'; Value = 1 }
    # 18.10.55.2 Ensure 'Turn on Basic feed authentication over HTTP' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.55.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Internet Explorer\Feeds'; Name = 'AllowBasicAuthInClear'; Type = 'DWord'; Value = 0 }
    # 18.10.56.2.2 Ensure 'Do not allow passwords to be saved' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.56.2.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services'; Name = 'DisablePasswordSaving'; Type = 'DWord'; Value = 1 }
    # 18.10.56.3.2.1 Ensure 'Allow users to connect remotely by using Remote Desktop Services' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.56.3.2.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services'; Name = 'fDenyTSConnections'; Type = 'DWord'; Value = 1 }
    # 18.10.56.3.3.1 Ensure 'Allow UI Automation redirection' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.56.3.3.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services'; Name = 'EnableUiaRedirection'; Type = 'DWord'; Value = 0 }
    # 18.10.56.3.3.2 Ensure 'Do not allow COM port redirection' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.56.3.3.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services'; Name = 'fDisableCcm'; Type = 'DWord'; Value = 1 }
    # 18.10.56.3.3.3 Ensure 'Do not allow drive redirection' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.56.3.3.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services'; Name = 'fDisableCdm'; Type = 'DWord'; Value = 1 }
    # 18.10.56.3.3.4 Ensure 'Do not allow location redirection' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.56.3.3.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services'; Name = 'fDisableLocationRedir'; Type = 'DWord'; Value = 1 }
    # 18.10.56.3.3.5 Ensure 'Do not allow LPT port redirection' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.56.3.3.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services'; Name = 'fDisableLPT'; Type = 'DWord'; Value = 1 }
    # 18.10.56.3.3.6 Ensure 'Do not allow supported Plug and Play device redirection' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.56.3.3.6'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services'; Name = 'fDisablePNPRedir'; Type = 'DWord'; Value = 1 }
    # 18.10.56.3.3.7 Ensure 'Do not allow WebAuthn redirection' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.56.3.3.7'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services'; Name = 'fDisableWebAuthn'; Type = 'DWord'; Value = 1 }
    # 18.10.56.3.9.1 Ensure 'Always prompt for password upon connection' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.56.3.9.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services'; Name = 'fPromptForPassword'; Type = 'DWord'; Value = 1 }
    # 18.10.56.3.9.2 Ensure 'Require secure RPC communication' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.56.3.9.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services'; Name = 'fEncryptRPCTraffic'; Type = 'DWord'; Value = 1 }
    # 18.10.56.3.9.3 Ensure 'Require use of specific security layer for remote (RDP) connections' is set to 'Enabled: SSL' (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '18.10.56.3.9.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services'; Name = 'SecurityLayer'; Type = 'DWord'; Value = 2 }
    # 18.10.56.3.9.4 Ensure 'Require user authentication for remote connections by using Network Level Authentication' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.56.3.9.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services'; Name = 'UserAuthentication'; Type = 'DWord'; Value = 1 }
    # 18.10.56.3.9.5 Ensure 'Set client connection encryption level' is set to 'Enabled: High Level' (Automated)
    #   Benchmark: REG_DWORD value of 3
    @{ Id = '18.10.56.3.9.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services'; Name = 'MinEncryptionLevel'; Type = 'DWord'; Value = 3 }
    # 18.10.56.3.10.1 Ensure 'Set time limit for active but idle Remote Desktop Services sessions' is set to 'Enabled: 15 minutes or less, but not Never (0)' (Automated)
    #   Benchmark: REG_DWORD value of 900000 or less but not0
    @{ Id = '18.10.56.3.10.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services'; Name = 'MaxIdleTime'; Type = 'DWord'; Value = 900000 }
    # 18.10.56.3.10.2 Ensure 'Set time limit for disconnected sessions' is set to 'Enabled: 1 minute' (Automated)
    #   Benchmark: REG_DWORD value of 60000
    @{ Id = '18.10.56.3.10.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services'; Name = 'MaxDisconnectionTime'; Type = 'DWord'; Value = 60000 }
    # 18.10.56.3.11.1 Ensure 'Do not delete temp folders upon exit' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.56.3.11.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services'; Name = 'DeleteTempDirsOnExit'; Type = 'DWord'; Value = 1 }
    # 18.10.57.1 Ensure 'Prevent downloading of enclosures' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.57.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Internet Explorer\Feeds'; Name = 'DisableEnclosureDownload'; Type = 'DWord'; Value = 1 }
    # 18.10.58.2 Ensure 'Allow Cloud Search' is set to 'Enabled: Disable Cloud Search' (Automated)
    #   Benchmark: REG_DWORD value of 0 or that the key does not exist
    @{ Id = '18.10.58.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Windows Search'; Name = 'AllowCloudSearch'; Type = 'DWord'; Value = 0 }
    # 18.10.58.3 Ensure 'Allow Cortana' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.58.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Windows Search'; Name = 'AllowCortana'; Type = 'DWord'; Value = 0 }
    # 18.10.58.4 Ensure 'Allow Cortana above lock screen' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.58.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Windows Search'; Name = 'AllowCortanaAboveLock'; Type = 'DWord'; Value = 0 }
    # 18.10.58.5 Ensure 'Allow indexing of encrypted files' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.58.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Windows Search'; Name = 'AllowIndexingEncryptedStoresOrItems'; Type = 'DWord'; Value = 0 }
    # 18.10.58.6 Ensure 'Allow search and Cortana to use location' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.58.6'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Windows Search'; Name = 'AllowSearchToUseLocation'; Type = 'DWord'; Value = 0 }
    # 18.10.58.7 Ensure 'Allow search highlights' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.58.7'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Windows Search'; Name = 'EnableDynamicContentInWSB'; Type = 'DWord'; Value = 0 }
    # 18.10.62.1 Ensure 'Turn off KMS Client Online AVS Validation' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.62.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows NT\CurrentVersion\Software Protection Platform'; Name = 'NoGenTicket'; Type = 'DWord'; Value = 1 }
    # 18.10.65.1 Ensure 'Disable all apps from Microsoft Store' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.65.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\WindowsStore'; Name = 'DisableStoreApps'; Type = 'DWord'; Value = 1 }
    # 18.10.65.2 Ensure 'Only display the private store within the Microsoft Store' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.65.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\WindowsStore'; Name = 'RequirePrivateStoreOnly'; Type = 'DWord'; Value = 1 }
    # 18.10.65.3 Ensure 'Turn off Automatic Download and Install of updates' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 4
    @{ Id = '18.10.65.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\WindowsStore'; Name = 'AutoDownload'; Type = 'DWord'; Value = 4 }
    # 18.10.65.4 Ensure 'Turn off the offer to update to the latest version of Windows' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.65.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\WindowsStore'; Name = 'DisableOSUpgrade'; Type = 'DWord'; Value = 1 }
    # 18.10.65.5 Ensure 'Turn off the Store application' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.65.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\WindowsStore'; Name = 'RemoveWindowsStore'; Type = 'DWord'; Value = 1 }
    # 18.10.71.1 Ensure 'Allow widgets' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.71.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Dsh'; Name = 'AllowNewsAndInterests'; Type = 'DWord'; Value = 0 }
    # 18.10.75.2.1 Ensure 'Configure Windows Defender SmartScreen' is set to 'Enabled: Warn and prevent bypass' (Automated)
    #   Benchmark: REG_DWORD value of 1 (EnableSmartScreen) and REG_SZ value of Block (ShellSmartScreenLevel)
    @{ Id = '18.10.75.2.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\System'; Name = 'EnableSmartScreen'; Type = 'DWord'; Value = 1 }
    @{ Id = '18.10.75.2.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\System'; Name = 'ShellSmartScreenLevel'; Type = 'String'; Value = 'Block' }
    # 18.10.77.1 Ensure 'Enables or disables Windows Game Recording and Broadcasting' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.77.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\GameDVR'; Name = 'AllowGameDVR'; Type = 'DWord'; Value = 0 }
    # 18.10.79.1 Ensure 'Allow suggested apps in Windows Ink Workspace' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.79.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\WindowsInkWorkspace'; Name = 'AllowSuggestedAppsInWindowsInkWorkspace'; Type = 'DWord'; Value = 0 }
    # 18.10.79.2 Ensure 'Allow Windows Ink Workspace' is set to 'Enabled: On, but disallow access above lock' OR 'Enabled: Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0 or 1
    @{ Id = '18.10.79.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\WindowsInkWorkspace'; Name = 'AllowWindowsInkWorkspace'; Type = 'DWord'; Value = 0 }
    # 18.10.80.1 Ensure 'Allow user control over installs' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.80.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Installer'; Name = 'EnableUserControl'; Type = 'DWord'; Value = 0 }
    # 18.10.80.2 Ensure 'Always install with elevated privileges' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.80.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Installer'; Name = 'AlwaysInstallElevated'; Type = 'DWord'; Value = 0 }
    # 18.10.80.3 Ensure 'Prevent Internet Explorer security prompt for Windows Installer scripts' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.80.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Installer'; Name = 'SafeForScripting'; Type = 'DWord'; Value = 0 }
    # 18.10.81.1 Ensure 'Enable MPR notifications for the system' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.81.1'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System'; Name = 'EnableMPR'; Type = 'DWord'; Value = 0 }
    # 18.10.81.2 Ensure 'Sign-in and lock last interactive user automatically after a restart' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.81.2'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System'; Name = 'DisableAutomaticRestartSignOn'; Type = 'DWord'; Value = 1 }
    # 18.10.86.1 Ensure 'Turn on PowerShell Script Block Logging' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.86.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\PowerShell\ScriptBlockLogging'; Name = 'EnableScriptBlockLogging'; Type = 'DWord'; Value = 1 }
    # 18.10.86.2 Ensure 'Turn on PowerShell Transcription' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.86.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\PowerShell\Transcription'; Name = 'EnableTranscripting'; Type = 'DWord'; Value = 1 }
    # 18.10.88.1.1 Ensure 'Allow Basic authentication' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.88.1.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\WinRM\Client'; Name = 'AllowBasic'; Type = 'DWord'; Value = 0 }
    # 18.10.88.1.2 Ensure 'Allow unencrypted traffic' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.88.1.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\WinRM\Client'; Name = 'AllowUnencryptedTraffic'; Type = 'DWord'; Value = 0 }
    # 18.10.88.1.3 Ensure 'Disallow Digest authentication' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.88.1.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\WinRM\Client'; Name = 'AllowDigest'; Type = 'DWord'; Value = 0 }
    # 18.10.88.2.1 Ensure 'Allow Basic authentication' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.88.2.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\WinRM\Service'; Name = 'AllowBasic'; Type = 'DWord'; Value = 0 }
    # 18.10.88.2.2 Ensure 'Allow remote server management through WinRM' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.88.2.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\WinRM\Service'; Name = 'AllowAutoConfig'; Type = 'DWord'; Value = 0 }
    # 18.10.88.2.3 Ensure 'Allow unencrypted traffic' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.88.2.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\WinRM\Service'; Name = 'AllowUnencryptedTraffic'; Type = 'DWord'; Value = 0 }
    # 18.10.88.2.4 Ensure 'Disallow WinRM from storing RunAs credentials' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.88.2.4'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\WinRM\Service'; Name = 'DisableRunAs'; Type = 'DWord'; Value = 1 }
    # 18.10.89.1 Ensure 'Allow Remote Shell Access' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.89.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\WinRM\Service\WinRS'; Name = 'AllowRemoteShellAccess'; Type = 'DWord'; Value = 0 }
    # 18.10.90.1 Ensure 'Allow clipboard sharing with Windows Sandbox' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.90.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Sandbox'; Name = 'AllowClipboardRedirection'; Type = 'DWord'; Value = 0 }
    # 18.10.90.2 Ensure 'Allow networking in Windows Sandbox' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.90.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\Sandbox'; Name = 'AllowNetworking'; Type = 'DWord'; Value = 0 }
    # 18.10.91.2.1 Ensure 'Prevent users from modifying settings' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.91.2.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows Defender Security Center\App and Browser protection'; Name = 'DisallowExploitProtectionOverride'; Type = 'DWord'; Value = 1 }
    # 18.10.92.1.1 Ensure 'No auto-restart with logged on users for scheduled automatic updates installations' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.92.1.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU'; Name = 'NoAutoRebootWithLoggedOnUsers'; Type = 'DWord'; Value = 0 }
    # 18.10.92.2.1 Ensure 'Configure Automatic Updates' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.92.2.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU'; Name = 'NoAutoUpdate'; Type = 'DWord'; Value = 0 }
    # 18.10.92.2.2 Ensure 'Configure Automatic Updates: Scheduled install day' is set to '0 - Every day' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '18.10.92.2.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU'; Name = 'ScheduledInstallDay'; Type = 'DWord'; Value = 0 }
    # 18.10.92.2.3 Ensure 'Remove access to “Pause updates” feature' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.92.2.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate'; Name = 'SetDisablePauseUXAccess'; Type = 'DWord'; Value = 1 }
    # 18.10.92.4.1 Ensure 'Manage preview builds' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '18.10.92.4.1'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate'; Name = 'ManagePreviewBuildsPolicyValue'; Type = 'DWord'; Value = 1 }
    # 18.10.92.4.2 Ensure 'Select when Preview Builds and Feature Updates are received' is set to 'Enabled: 180 or more days' (Automated)
    #   Benchmark: REG_DWORD value of 1 (DeferFeatureUpdates) and 180 (DeferFeatureUpdatesPeriodInDays)
    @{ Id = '18.10.92.4.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate'; Name = 'DeferFeatureUpdates'; Type = 'DWord'; Value = 1 }
    @{ Id = '18.10.92.4.2'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate'; Name = 'DeferFeatureUpdatesPeriodInDays'; Type = 'DWord'; Value = 180 }
    # 18.10.92.4.3 Ensure 'Select when Quality Updates are received' is set to 'Enabled: 0 days' (Automated)
    #   Benchmark: REG_DWORD value of 1 (DeferQualityUpdates) and 0 (DeferQualityUpdatesPeriodInDays)
    @{ Id = '18.10.92.4.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate'; Name = 'DeferQualityUpdates'; Type = 'DWord'; Value = 1 }
    @{ Id = '18.10.92.4.3'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate'; Name = 'DeferQualityUpdatesPeriodInDays'; Type = 'DWord'; Value = 0 }
)

# User settings (applied to every user profile that is loaded)
$l1hku = @(
    # 19.5.1.1 Ensure 'Turn off toast notifications on the lock screen' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '19.5.1.1'; Role = ''; Key = 'Software\Policies\Microsoft\Windows\CurrentVersion\PushNotifications'; Name = 'NoToastApplicationNotificationOnLockScreen'; Type = 'DWord'; Value = 1 }
    # 19.6.6.1.1 Ensure 'Turn off Help Experience Improvement Program' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '19.6.6.1.1'; Role = ''; Key = 'Software\Policies\Microsoft\Assistance\Client\1.0'; Name = 'NoImplicitFeedback'; Type = 'DWord'; Value = 1 }
    # 19.7.5.1 Ensure 'Do not preserve zone information in file attachments' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '19.7.5.1'; Role = ''; Key = 'Software\Microsoft\Windows\CurrentVersion\Policies\Attachments'; Name = 'SaveZoneInformation'; Type = 'DWord'; Value = 2 }
    # 19.7.5.2 Ensure 'Notify antivirus programs when opening attachments' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 3
    @{ Id = '19.7.5.2'; Role = ''; Key = 'Software\Microsoft\Windows\CurrentVersion\Policies\Attachments'; Name = 'ScanWithAntiVirus'; Type = 'DWord'; Value = 3 }
    # 19.7.8.1 Ensure 'Configure Windows spotlight on lock screen' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 2
    @{ Id = '19.7.8.1'; Role = ''; Key = 'Software\Policies\Microsoft\Windows\CloudContent'; Name = 'ConfigureWindowsSpotlight'; Type = 'DWord'; Value = 2 }
    # 19.7.8.2 Ensure 'Do not suggest third-party content in Windows spotlight' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '19.7.8.2'; Role = ''; Key = 'Software\Policies\Microsoft\Windows\CloudContent'; Name = 'DisableThirdPartySuggestions'; Type = 'DWord'; Value = 1 }
    # 19.7.8.3 Ensure 'Do not use diagnostic data for tailored experiences' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '19.7.8.3'; Role = ''; Key = 'Software\Policies\Microsoft\Windows\CloudContent'; Name = 'DisableTailoredExperiencesWithDiagnosticData'; Type = 'DWord'; Value = 1 }
    # 19.7.8.4 Ensure 'Turn off all Windows spotlight features' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '19.7.8.4'; Role = ''; Key = 'Software\Policies\Microsoft\Windows\CloudContent'; Name = 'DisableWindowsSpotlightFeatures'; Type = 'DWord'; Value = 1 }
    # 19.7.8.5 Ensure 'Turn off Spotlight collection on Desktop' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '19.7.8.5'; Role = ''; Key = 'SOFTWARE\Policies\Microsoft\Windows\CloudContent'; Name = 'DisableSpotlightCollectionOnDesktop'; Type = 'DWord'; Value = 1 }
    # 19.7.26.1 Ensure 'Prevent users from sharing files within their profile.' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '19.7.26.1'; Role = ''; Key = 'SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer'; Name = 'NoInplaceSharing'; Type = 'DWord'; Value = 1 }
    # 19.7.42.1 Ensure 'Always install with elevated privileges' is set to 'Disabled' (Automated)
    #   Benchmark: REG_DWORD value of 0
    @{ Id = '19.7.42.1'; Role = ''; Key = 'Software\Policies\Microsoft\Windows\Installer'; Name = 'AlwaysInstallElevated'; Type = 'DWord'; Value = 0 }
    # 19.7.44.2.1 Ensure 'Prevent Codec Download' is set to 'Enabled' (Automated)
    #   Benchmark: REG_DWORD value of 1
    @{ Id = '19.7.44.2.1'; Role = ''; Key = 'Software\Policies\Microsoft\WindowsMediaPlayer'; Name = 'PreventCodecDownload'; Type = 'DWord'; Value = 1 }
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
    Write-Progress -Activity 'CIS Microsoft Windows 10 EMS Gateway Benchmark v3.0.0 - Level 1' -Status ('Setting ' + $Done + ' of ' + $Total + ': ' + $Id) -PercentComplete ([Math]::Min(100, 100 * $Done / $Total))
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
Write-Progress -Activity 'CIS Microsoft Windows 10 EMS Gateway Benchmark v3.0.0 - Level 1' -Completed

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
