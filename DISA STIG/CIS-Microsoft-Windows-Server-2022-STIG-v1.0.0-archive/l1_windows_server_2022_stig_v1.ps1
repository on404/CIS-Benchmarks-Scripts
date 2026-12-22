#Requires -Version 5.1
#Requires -RunAsAdministrator
<#
  CIS Microsoft Windows Server 2022 STIG Benchmark v1.0.0 (archived) - Level 1
  Applies the password, lockout, user rights and audit policies for this level. Made by cis_repo_builder.py.
  Preview without changing anything:   .\l1_windows_server_2022_stig_v1.ps1 -WhatIf
  Audit only, change nothing:         .\l1_windows_server_2022_stig_v1.ps1 -Audit
  Undo an earlier run:                .\l1_windows_server_2022_stig_v1.ps1 -Undo .\l1_windows_server_2022_stig_v1-backup-DATE.json
  Settings marked review:             .\l1_windows_server_2022_stig_v1.ps1 -Only 1.1.2,1.2.4,2.2.2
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

$expected = 'Windows Server 2022(?! R2)(?![\d.])'
$caption = (Get-CimInstance Win32_OperatingSystem).Caption
if ($expected -and $caption -notmatch $expected -and -not $Force) {
    throw ('This script is for Microsoft Windows Server 2022 STIG, but this computer runs ' + $caption + '. Use -Force to run it anyway.')
}

# Machine settings (HKLM)
$l1hklm = @(
)

# User settings (applied to every user profile that is loaded)
$l1hku = @(
)

# Password, lockout and user rights policies (secedit) and audit policies (auditpol)
$l1policy = @(
    # 1.1.1 Ensure 'Enforce password history' is set to '24 or more password(s)' (Automated)
    @{ Id = '1.1.1'; Role = ''; Section = 'System Access'; Key = 'PasswordHistorySize'; Name = 'Enforce password history'; Op = 'min'; Value = 24; Review = $false }
    # 1.1.2 Ensure 'Maximum password age' is set to '365 or fewer days, but not 0' (Automated)
    @{ Id = '1.1.2'; Role = ''; Section = 'System Access'; Key = 'MaximumPasswordAge'; Name = 'Maximum password age'; Op = 'max'; Value = 365; Review = $true }
    # 1.1.4 Ensure 'Minimum password age' is set to '1 or more day(s)' (Automated)
    @{ Id = '1.1.4'; Role = ''; Section = 'System Access'; Key = 'MinimumPasswordAge'; Name = 'Minimum password age'; Op = 'min'; Value = 1; Review = $false }
    # 1.1.5 Ensure 'Minimum password length' is set to '14 or more character(s)' (Automated)
    @{ Id = '1.1.5'; Role = ''; Section = 'System Access'; Key = 'MinimumPasswordLength'; Name = 'Minimum password length'; Op = 'min'; Value = 14; Review = $false }
    # 1.1.6 Ensure 'Password must meet complexity requirements' is set to 'Enabled' (Automated)
    @{ Id = '1.1.6'; Role = ''; Section = 'System Access'; Key = 'PasswordComplexity'; Name = 'Password must meet complexity requirements'; Op = 'set'; Value = 1; Review = $false }
    # 1.1.7 Ensure 'Store passwords using reversible encryption' is set to 'Disabled' (Automated)
    @{ Id = '1.1.7'; Role = ''; Section = 'System Access'; Key = 'ClearTextPassword'; Name = 'Store passwords using reversible encryption'; Op = 'set'; Value = 0; Review = $false }
    # 1.2.1 Ensure 'Account lockout duration' is set to '15 or more minute(s)' (Automated)
    @{ Id = '1.2.1'; Role = ''; Section = 'System Access'; Key = 'LockoutDuration'; Name = 'Account lockout duration'; Op = 'min'; Value = 15; Review = $false }
    # 1.2.2 Ensure 'Account lockout threshold' is set to '5 or fewer invalid logon attempt(s), but not 0' (Automated)
    @{ Id = '1.2.2'; Role = ''; Section = 'System Access'; Key = 'LockoutBadCount'; Name = 'Account lockout threshold'; Op = 'max'; Value = 5; Review = $false }
    # 1.2.4 Ensure 'Allow Administrator account lockout' is set to 'Enabled' (Manual)
    @{ Id = '1.2.4'; Role = ''; Section = 'System Access'; Key = 'AllowAdministratorLockout'; Name = 'Allow Administrator account lockout'; Op = 'set'; Value = 1; Review = $true }
    # 1.2.5 Ensure 'Reset account lockout counter after' is set to '15 or more minute(s)' (Automated)
    @{ Id = '1.2.5'; Role = ''; Section = 'System Access'; Key = 'ResetLockoutCount'; Name = 'Reset account lockout counter after'; Op = 'min'; Value = 15; Review = $false }
    # 2.2.1 Ensure 'Access Credential Manager as a trusted caller' is set to 'No One' (Automated)
    @{ Id = '2.2.1'; Role = ''; Section = 'Privilege Rights'; Key = 'SeTrustedCredManAccessPrivilege'; Name = 'Access Credential Manager as a trusted caller'; Op = 'set'; Value = @(); Review = $false }
    # 2.2.2 Ensure 'Access this computer from the network' is set to 'Administrators, Authenticated Users, ENTERPRISE DOMAIN CONTROLLERS' (DC only) (Automated)
    @{ Id = '2.2.2'; Role = 'DC'; Section = 'Privilege Rights'; Key = 'SeNetworkLogonRight'; Name = 'Access this computer from the network'; Op = 'set'; Value = @('*S-1-5-32-544', '*S-1-5-11', '*S-1-5-9'); Review = $true }
    # 2.2.3 Ensure 'Access this computer from the network' is set to 'Administrators, Authenticated Users' (MS only) (Automated)
    @{ Id = '2.2.3'; Role = 'MS'; Section = 'Privilege Rights'; Key = 'SeNetworkLogonRight'; Name = 'Access this computer from the network'; Op = 'set'; Value = @('*S-1-5-32-544', '*S-1-5-11'); Review = $true }
    # 2.2.4 Ensure 'Act as part of the operating system' is set to 'No One' (Automated)
    @{ Id = '2.2.4'; Role = ''; Section = 'Privilege Rights'; Key = 'SeTcbPrivilege'; Name = 'Act as part of the operating system'; Op = 'set'; Value = @(); Review = $false }
    # 2.2.5 Ensure 'Add workstations to domain' is set to 'Administrators' (DC only) (Automated)
    @{ Id = '2.2.5'; Role = 'DC'; Section = 'Privilege Rights'; Key = 'SeMachineAccountPrivilege'; Name = 'Add workstations to domain'; Op = 'set'; Value = @('*S-1-5-32-544'); Review = $false }
    # 2.2.6 Ensure 'Adjust memory quotas for a process' is set to 'Administrators, LOCAL SERVICE, NETWORK SERVICE' (Automated)
    @{ Id = '2.2.6'; Role = ''; Section = 'Privilege Rights'; Key = 'SeIncreaseQuotaPrivilege'; Name = 'Adjust memory quotas for a process'; Op = 'set'; Value = @('*S-1-5-32-544', '*S-1-5-19', '*S-1-5-20'); Review = $false }
    # 2.2.7 Ensure 'Allow log on locally' is set to 'Administrators' (Automated)
    @{ Id = '2.2.7'; Role = ''; Section = 'Privilege Rights'; Key = 'SeInteractiveLogonRight'; Name = 'Allow log on locally'; Op = 'set'; Value = @('*S-1-5-32-544'); Review = $true }
    # 2.2.8 Ensure 'Allow log on through Remote Desktop Services' is set to 'Administrators' (DC only) (Automated)
    @{ Id = '2.2.8'; Role = 'DC'; Section = 'Privilege Rights'; Key = 'SeRemoteInteractiveLogonRight'; Name = 'Allow log on through Remote Desktop Services'; Op = 'set'; Value = @('*S-1-5-32-544'); Review = $true }
    # 2.2.9 Ensure 'Allow log on through Remote Desktop Services' is set to 'Administrators, Remote Desktop Users' (MS only) (Automated)
    @{ Id = '2.2.9'; Role = 'MS'; Section = 'Privilege Rights'; Key = 'SeRemoteInteractiveLogonRight'; Name = 'Allow log on through Remote Desktop Services'; Op = 'set'; Value = @('*S-1-5-32-544', '*S-1-5-32-555'); Review = $true }
    # 2.2.10 Ensure 'Back up files and directories' is set to 'Administrators' (Automated)
    @{ Id = '2.2.10'; Role = ''; Section = 'Privilege Rights'; Key = 'SeBackupPrivilege'; Name = 'Back up files and directories'; Op = 'set'; Value = @('*S-1-5-32-544'); Review = $false }
    # 2.2.11 Ensure 'Change the system time' is set to 'Administrators, LOCAL SERVICE' (Automated)
    @{ Id = '2.2.11'; Role = ''; Section = 'Privilege Rights'; Key = 'SeSystemtimePrivilege'; Name = 'Change the system time'; Op = 'set'; Value = @('*S-1-5-32-544', '*S-1-5-19'); Review = $false }
    # 2.2.12 Ensure 'Change the time zone' is set to 'Administrators, LOCAL SERVICE' (Automated)
    @{ Id = '2.2.12'; Role = ''; Section = 'Privilege Rights'; Key = 'SeTimeZonePrivilege'; Name = 'Change the time zone'; Op = 'set'; Value = @('*S-1-5-32-544', '*S-1-5-19'); Review = $false }
    # 2.2.13 Ensure 'Create a pagefile' is set to 'Administrators' (Automated)
    @{ Id = '2.2.13'; Role = ''; Section = 'Privilege Rights'; Key = 'SeCreatePagefilePrivilege'; Name = 'Create a pagefile'; Op = 'set'; Value = @('*S-1-5-32-544'); Review = $false }
    # 2.2.14 Ensure 'Create a token object' is set to 'No One' (Automated)
    @{ Id = '2.2.14'; Role = ''; Section = 'Privilege Rights'; Key = 'SeCreateTokenPrivilege'; Name = 'Create a token object'; Op = 'set'; Value = @(); Review = $false }
    # 2.2.15 Ensure 'Create global objects' is set to 'Administrators, LOCAL SERVICE, NETWORK SERVICE, SERVICE' (Automated)
    @{ Id = '2.2.15'; Role = ''; Section = 'Privilege Rights'; Key = 'SeCreateGlobalPrivilege'; Name = 'Create global objects'; Op = 'set'; Value = @('*S-1-5-32-544', '*S-1-5-19', '*S-1-5-20', '*S-1-5-6'); Review = $false }
    # 2.2.16 Ensure 'Create permanent shared objects' is set to 'No One' (Automated)
    @{ Id = '2.2.16'; Role = ''; Section = 'Privilege Rights'; Key = 'SeCreatePermanentPrivilege'; Name = 'Create permanent shared objects'; Op = 'set'; Value = @(); Review = $false }
    # 2.2.17 Ensure 'Create symbolic links' is set to 'Administrators' (DC only) (Automated)
    @{ Id = '2.2.17'; Role = 'DC'; Section = 'Privilege Rights'; Key = 'SeCreateSymbolicLinkPrivilege'; Name = 'Create symbolic links'; Op = 'set'; Value = @('*S-1-5-32-544'); Review = $false }
    # 2.2.20 Ensure 'Debug programs' is set to 'Administrators' (Automated)
    @{ Id = '2.2.20'; Role = ''; Section = 'Privilege Rights'; Key = 'SeDebugPrivilege'; Name = 'Debug programs'; Op = 'set'; Value = @('*S-1-5-32-544'); Review = $false }
    # 2.2.21 Ensure 'Deny access to this computer from the network' to include 'Guests' (DC only) (Automated)
    @{ Id = '2.2.21'; Role = 'DC'; Section = 'Privilege Rights'; Key = 'SeDenyNetworkLogonRight'; Name = 'Deny access to this computer from the network'; Op = 'include'; Value = @('*S-1-5-32-546'); Review = $false }
    # 2.2.22 Ensure 'Deny access to this computer from the network' to include 'Guests, Local account and member of Administrators group' (MS only) (Automated)
    @{ Id = '2.2.22'; Role = 'MS'; Section = 'Privilege Rights'; Key = 'SeDenyNetworkLogonRight'; Name = 'Deny access to this computer from the network'; Op = 'include'; Value = @('*S-1-5-32-546', '*S-1-5-114'); Review = $true }
    # 2.2.24 Ensure 'Deny log on as a batch job' to include 'Guests' (Automated)
    @{ Id = '2.2.24'; Role = ''; Section = 'Privilege Rights'; Key = 'SeDenyBatchLogonRight'; Name = 'Deny log on as a batch job'; Op = 'include'; Value = @('*S-1-5-32-546'); Review = $false }
    # 2.2.26 Ensure 'Deny log on as a service' to include 'Guests' (Automated)
    @{ Id = '2.2.26'; Role = ''; Section = 'Privilege Rights'; Key = 'SeDenyServiceLogonRight'; Name = 'Deny log on as a service'; Op = 'include'; Value = @('*S-1-5-32-546'); Review = $false }
    # 2.2.29 Ensure 'Deny log on locally' to include 'Guests' (Automated)
    @{ Id = '2.2.29'; Role = ''; Section = 'Privilege Rights'; Key = 'SeDenyInteractiveLogonRight'; Name = 'Deny log on locally'; Op = 'include'; Value = @('*S-1-5-32-546'); Review = $false }
    # 2.2.32 Ensure 'Deny log on through Remote Desktop Services' to include 'Guests' (DC only) (Automated)
    @{ Id = '2.2.32'; Role = 'DC'; Section = 'Privilege Rights'; Key = 'SeDenyRemoteInteractiveLogonRight'; Name = 'Deny log on through Remote Desktop Services'; Op = 'include'; Value = @('*S-1-5-32-546'); Review = $false }
    # 2.2.33 Ensure 'Deny log on through Remote Desktop Services' is set to 'Guests, Local account' (MS only) (Automated)
    @{ Id = '2.2.33'; Role = 'MS'; Section = 'Privilege Rights'; Key = 'SeDenyRemoteInteractiveLogonRight'; Name = 'Deny log on through Remote Desktop Services'; Op = 'set'; Value = @('*S-1-5-32-546', '*S-1-5-113'); Review = $true }
    # 2.2.35 Ensure 'Enable computer and user accounts to be trusted for delegation' is set to 'Administrators' (DC only) (Automated)
    @{ Id = '2.2.35'; Role = 'DC'; Section = 'Privilege Rights'; Key = 'SeEnableDelegationPrivilege'; Name = 'Enable computer and user accounts to be trusted for delegation'; Op = 'set'; Value = @('*S-1-5-32-544'); Review = $false }
    # 2.2.36 Ensure 'Enable computer and user accounts to be trusted for delegation' is set to 'No One' (MS only) (Automated)
    @{ Id = '2.2.36'; Role = 'MS'; Section = 'Privilege Rights'; Key = 'SeEnableDelegationPrivilege'; Name = 'Enable computer and user accounts to be trusted for delegation'; Op = 'set'; Value = @(); Review = $false }
    # 2.2.37 Ensure 'Force shutdown from a remote system' is set to 'Administrators' (Automated)
    @{ Id = '2.2.37'; Role = ''; Section = 'Privilege Rights'; Key = 'SeRemoteShutdownPrivilege'; Name = 'Force shutdown from a remote system'; Op = 'set'; Value = @('*S-1-5-32-544'); Review = $false }
    # 2.2.38 Ensure 'Generate security audits' is set to 'LOCAL SERVICE, NETWORK SERVICE' (Automated)
    @{ Id = '2.2.38'; Role = ''; Section = 'Privilege Rights'; Key = 'SeAuditPrivilege'; Name = 'Generate security audits'; Op = 'set'; Value = @('*S-1-5-19', '*S-1-5-20'); Review = $false }
    # 2.2.39 Ensure 'Impersonate a client after authentication' is set to 'Administrators, LOCAL SERVICE, NETWORK SERVICE, SERVICE' (DC only) (Automated)
    @{ Id = '2.2.39'; Role = 'DC'; Section = 'Privilege Rights'; Key = 'SeImpersonatePrivilege'; Name = 'Impersonate a client after authentication'; Op = 'set'; Value = @('*S-1-5-32-544', '*S-1-5-19', '*S-1-5-20', '*S-1-5-6'); Review = $false }
    # 2.2.42 Ensure 'Increase scheduling priority' is set to 'Administrators, Window Manager\Window Manager Group' (Automated)
    @{ Id = '2.2.42'; Role = ''; Section = 'Privilege Rights'; Key = 'SeIncreaseBasePriorityPrivilege'; Name = 'Increase scheduling priority'; Op = 'set'; Value = @('*S-1-5-32-544', '*S-1-5-90-0'); Review = $false }
    # 2.2.44 Ensure 'Load and unload device drivers' is set to 'Administrators' (Automated)
    @{ Id = '2.2.44'; Role = ''; Section = 'Privilege Rights'; Key = 'SeLoadDriverPrivilege'; Name = 'Load and unload device drivers'; Op = 'set'; Value = @('*S-1-5-32-544'); Review = $false }
    # 2.2.45 Ensure 'Lock pages in memory' is set to 'No One' (Automated)
    @{ Id = '2.2.45'; Role = ''; Section = 'Privilege Rights'; Key = 'SeLockMemoryPrivilege'; Name = 'Lock pages in memory'; Op = 'set'; Value = @(); Review = $false }
    # 2.2.49 Ensure 'Manage auditing and security log' is set to 'Administrators' (MS only) (Automated)
    @{ Id = '2.2.49'; Role = 'MS'; Section = 'Privilege Rights'; Key = 'SeSecurityPrivilege'; Name = 'Manage auditing and security log'; Op = 'set'; Value = @('*S-1-5-32-544'); Review = $false }
    # 2.2.50 Ensure 'Modify an object label' is set to 'No One' (Automated)
    @{ Id = '2.2.50'; Role = ''; Section = 'Privilege Rights'; Key = 'SeRelabelPrivilege'; Name = 'Modify an object label'; Op = 'set'; Value = @(); Review = $false }
    # 2.2.51 Ensure 'Modify firmware environment values' is set to 'Administrators' (Automated)
    @{ Id = '2.2.51'; Role = ''; Section = 'Privilege Rights'; Key = 'SeSystemEnvironmentPrivilege'; Name = 'Modify firmware environment values'; Op = 'set'; Value = @('*S-1-5-32-544'); Review = $false }
    # 2.2.52 Ensure 'Perform volume maintenance tasks' is set to 'Administrators' (Automated)
    @{ Id = '2.2.52'; Role = ''; Section = 'Privilege Rights'; Key = 'SeManageVolumePrivilege'; Name = 'Perform volume maintenance tasks'; Op = 'set'; Value = @('*S-1-5-32-544'); Review = $false }
    # 2.2.53 Ensure 'Profile single process' is set to 'Administrators' (Automated)
    @{ Id = '2.2.53'; Role = ''; Section = 'Privilege Rights'; Key = 'SeProfileSingleProcessPrivilege'; Name = 'Profile single process'; Op = 'set'; Value = @('*S-1-5-32-544'); Review = $false }
    # 2.2.54 Ensure 'Profile system performance' is set to 'Administrators, NT SERVICE\WdiServiceHost' (Automated)
    @{ Id = '2.2.54'; Role = ''; Section = 'Privilege Rights'; Key = 'SeSystemProfilePrivilege'; Name = 'Profile system performance'; Op = 'set'; Value = @('*S-1-5-32-544', 'NT SERVICE\WdiServiceHost'); Review = $false }
    # 2.2.55 Ensure 'Replace a process level token' is set to 'LOCAL SERVICE, NETWORK SERVICE' (Automated)
    @{ Id = '2.2.55'; Role = ''; Section = 'Privilege Rights'; Key = 'SeAssignPrimaryTokenPrivilege'; Name = 'Replace a process level token'; Op = 'set'; Value = @('*S-1-5-19', '*S-1-5-20'); Review = $false }
    # 2.2.56 Ensure 'Restore files and directories' is set to 'Administrators' (Automated)
    @{ Id = '2.2.56'; Role = ''; Section = 'Privilege Rights'; Key = 'SeRestorePrivilege'; Name = 'Restore files and directories'; Op = 'set'; Value = @('*S-1-5-32-544'); Review = $false }
    # 2.2.57 Ensure 'Shut down the system' is set to 'Administrators' (Automated)
    @{ Id = '2.2.57'; Role = ''; Section = 'Privilege Rights'; Key = 'SeShutdownPrivilege'; Name = 'Shut down the system'; Op = 'set'; Value = @('*S-1-5-32-544'); Review = $false }
    # 2.2.58 Ensure 'Synchronize directory service data' is set to 'No One' (DC only) (Automated)
    @{ Id = '2.2.58'; Role = 'DC'; Section = 'Privilege Rights'; Key = 'SeSyncAgentPrivilege'; Name = 'Synchronize directory service data'; Op = 'set'; Value = @(); Review = $false }
    # 2.2.59 Ensure 'Take ownership of files or other objects' is set to 'Administrators' (Automated)
    @{ Id = '2.2.59'; Role = ''; Section = 'Privilege Rights'; Key = 'SeTakeOwnershipPrivilege'; Name = 'Take ownership of files or other objects'; Op = 'set'; Value = @('*S-1-5-32-544'); Review = $false }
    # 2.3.1.2 Ensure 'Accounts: Guest account status' is set to 'Disabled' (MS only) (Automated)
    @{ Id = '2.3.1.2'; Role = 'MS'; Section = 'System Access'; Key = 'EnableGuestAccount'; Name = 'Accounts: Guest account status'; Op = 'set'; Value = 0; Review = $false }
    # 2.3.10.1 Ensure 'Network access: Allow anonymous SID/Name translation' is set to 'Disabled' (Automated)
    @{ Id = '2.3.10.1'; Role = ''; Section = 'System Access'; Key = 'LSAAnonymousNameLookup'; Name = 'Network access: Allow anonymous SID/Name translation'; Op = 'set'; Value = 0; Review = $false }
    # 2.3.11.6 Ensure 'Network security: Force logoff when logon hours expire' is set to 'Enabled' (Manual)
    @{ Id = '2.3.11.6'; Role = ''; Section = 'System Access'; Key = 'ForceLogoffWhenHourExpire'; Name = 'Network security: Force logoff when logon hours expire'; Op = 'set'; Value = 1; Review = $false }
    # 17.1.1 Ensure 'Audit Credential Validation' is set to 'Success and Failure' (Automated)
    @{ Id = '17.1.1'; Role = ''; Section = 'Audit'; Key = '{0CCE923F-69AE-11D9-BED3-505054503030}'; Name = 'Audit Credential Validation'; Op = 'set'; Value = 3; Review = $false }
    # 17.1.2 Ensure 'Audit Kerberos Authentication Service' is set to 'Success and Failure' (DC Only) (Automated)
    @{ Id = '17.1.2'; Role = 'DC'; Section = 'Audit'; Key = '{0CCE9242-69AE-11D9-BED3-505054503030}'; Name = 'Audit Kerberos Authentication Service'; Op = 'set'; Value = 3; Review = $false }
    # 17.1.3 Ensure 'Audit Kerberos Service Ticket Operations' is set to 'Success and Failure' (DC Only) (Automated)
    @{ Id = '17.1.3'; Role = 'DC'; Section = 'Audit'; Key = '{0CCE9240-69AE-11D9-BED3-505054503030}'; Name = 'Audit Kerberos Service Ticket Operations'; Op = 'set'; Value = 3; Review = $false }
    # 17.2.1 Ensure 'Audit Application Group Management' is set to 'Success and Failure' (Automated)
    @{ Id = '17.2.1'; Role = ''; Section = 'Audit'; Key = '{0CCE9239-69AE-11D9-BED3-505054503030}'; Name = 'Audit Application Group Management'; Op = 'set'; Value = 3; Review = $false }
    # 17.2.2 Ensure 'Audit Computer Account Management' is set to include 'Success' (DC only) (Automated)
    @{ Id = '17.2.2'; Role = 'DC'; Section = 'Audit'; Key = '{0CCE9236-69AE-11D9-BED3-505054503030}'; Name = 'Audit Computer Account Management'; Op = 'include'; Value = 1; Review = $false }
    # 17.2.3 Ensure 'Audit Distribution Group Management' is set to include 'Success' (DC only) (Automated)
    @{ Id = '17.2.3'; Role = 'DC'; Section = 'Audit'; Key = '{0CCE9238-69AE-11D9-BED3-505054503030}'; Name = 'Audit Distribution Group Management'; Op = 'include'; Value = 1; Review = $false }
    # 17.2.4 Ensure 'Audit Other Account Management Events' is set to include 'Success' (DC only) (Automated)
    @{ Id = '17.2.4'; Role = 'DC'; Section = 'Audit'; Key = '{0CCE923A-69AE-11D9-BED3-505054503030}'; Name = 'Audit Other Account Management Events'; Op = 'include'; Value = 1; Review = $false }
    # 17.2.6 Ensure 'Audit Security Group Management' is set to include 'Success' (Automated)
    @{ Id = '17.2.6'; Role = ''; Section = 'Audit'; Key = '{0CCE9237-69AE-11D9-BED3-505054503030}'; Name = 'Audit Security Group Management'; Op = 'include'; Value = 1; Review = $false }
    # 17.2.7 Ensure 'Audit User Account Management' is set to 'Success and Failure' (Automated)
    @{ Id = '17.2.7'; Role = ''; Section = 'Audit'; Key = '{0CCE9235-69AE-11D9-BED3-505054503030}'; Name = 'Audit User Account Management'; Op = 'set'; Value = 3; Review = $false }
    # 17.3.1 Ensure 'Audit PNP Activity' is set to include 'Success' (Automated)
    @{ Id = '17.3.1'; Role = ''; Section = 'Audit'; Key = '{0CCE9248-69AE-11D9-BED3-505054503030}'; Name = 'Audit PNP Activity'; Op = 'include'; Value = 1; Review = $false }
    # 17.3.2 Ensure 'Audit Process Creation' is set to include 'Success' (Automated)
    @{ Id = '17.3.2'; Role = ''; Section = 'Audit'; Key = '{0CCE922B-69AE-11D9-BED3-505054503030}'; Name = 'Audit Process Creation'; Op = 'include'; Value = 1; Review = $false }
    # 17.4.1 Ensure 'Audit Directory Service Access' is set to include 'Failure' (DC only) (Automated)
    @{ Id = '17.4.1'; Role = 'DC'; Section = 'Audit'; Key = '{0CCE923B-69AE-11D9-BED3-505054503030}'; Name = 'Audit Directory Service Access'; Op = 'include'; Value = 2; Review = $false }
    # 17.4.3 Ensure 'Audit Directory Service Changes' is set to include 'Success' (DC only) (Automated)
    @{ Id = '17.4.3'; Role = 'DC'; Section = 'Audit'; Key = '{0CCE923C-69AE-11D9-BED3-505054503030}'; Name = 'Audit Directory Service Changes'; Op = 'include'; Value = 1; Review = $false }
    # 17.5.1 Ensure 'Audit Account Lockout' is set to include 'Failure' (Automated)
    @{ Id = '17.5.1'; Role = ''; Section = 'Audit'; Key = '{0CCE9217-69AE-11D9-BED3-505054503030}'; Name = 'Audit Account Lockout'; Op = 'include'; Value = 2; Review = $false }
    # 17.5.2 Ensure 'Audit Group Membership' is set to include 'Success' (Automated)
    @{ Id = '17.5.2'; Role = ''; Section = 'Audit'; Key = '{0CCE9249-69AE-11D9-BED3-505054503030}'; Name = 'Audit Group Membership'; Op = 'include'; Value = 1; Review = $false }
    # 17.5.3 Ensure 'Audit Logoff' is set to include 'Success' (Automated)
    @{ Id = '17.5.3'; Role = ''; Section = 'Audit'; Key = '{0CCE9216-69AE-11D9-BED3-505054503030}'; Name = 'Audit Logoff'; Op = 'include'; Value = 1; Review = $false }
    # 17.5.4 Ensure 'Audit Logon' is set to 'Success and Failure' (Automated)
    @{ Id = '17.5.4'; Role = ''; Section = 'Audit'; Key = '{0CCE9215-69AE-11D9-BED3-505054503030}'; Name = 'Audit Logon'; Op = 'set'; Value = 3; Review = $false }
    # 17.5.5 Ensure 'Audit Other Logon/Logoff Events' is set to 'Success and Failure' (Automated)
    @{ Id = '17.5.5'; Role = ''; Section = 'Audit'; Key = '{0CCE921C-69AE-11D9-BED3-505054503030}'; Name = 'Audit Other Logon/Logoff Events'; Op = 'set'; Value = 3; Review = $false }
    # 17.5.6 Ensure 'Audit Special Logon' is set to include 'Success' (Automated)
    @{ Id = '17.5.6'; Role = ''; Section = 'Audit'; Key = '{0CCE921B-69AE-11D9-BED3-505054503030}'; Name = 'Audit Special Logon'; Op = 'include'; Value = 1; Review = $false }
    # 17.6.1 Ensure 'Audit Detailed File Share' is set to include 'Failure' (Automated)
    @{ Id = '17.6.1'; Role = ''; Section = 'Audit'; Key = '{0CCE9244-69AE-11D9-BED3-505054503030}'; Name = 'Audit Detailed File Share'; Op = 'include'; Value = 2; Review = $false }
    # 17.6.2 Ensure 'Audit File Share' is set to 'Success and Failure' (Automated)
    @{ Id = '17.6.2'; Role = ''; Section = 'Audit'; Key = '{0CCE9224-69AE-11D9-BED3-505054503030}'; Name = 'Audit File Share'; Op = 'set'; Value = 3; Review = $false }
    # 17.6.3 Ensure 'Audit Other Object Access Events' is set to 'Success and Failure' (Automated)
    @{ Id = '17.6.3'; Role = ''; Section = 'Audit'; Key = '{0CCE9227-69AE-11D9-BED3-505054503030}'; Name = 'Audit Other Object Access Events'; Op = 'set'; Value = 3; Review = $false }
    # 17.6.4 Ensure 'Audit Removable Storage' is set to 'Success and Failure' (Automated)
    @{ Id = '17.6.4'; Role = ''; Section = 'Audit'; Key = '{0CCE9245-69AE-11D9-BED3-505054503030}'; Name = 'Audit Removable Storage'; Op = 'set'; Value = 3; Review = $false }
    # 17.7.1 Ensure 'Audit Audit Policy Change' is set to include 'Success' (Automated)
    @{ Id = '17.7.1'; Role = ''; Section = 'Audit'; Key = '{0CCE922F-69AE-11D9-BED3-505054503030}'; Name = 'Audit Audit Policy Change'; Op = 'include'; Value = 1; Review = $false }
    # 17.7.3 Ensure 'Audit Authentication Policy Change' is set to include 'Success' (Automated)
    @{ Id = '17.7.3'; Role = ''; Section = 'Audit'; Key = '{0CCE9230-69AE-11D9-BED3-505054503030}'; Name = 'Audit Authentication Policy Change'; Op = 'include'; Value = 1; Review = $false }
    # 17.7.4 Ensure 'Audit Authorization Policy Change' is set to include 'Success' (Automated)
    @{ Id = '17.7.4'; Role = ''; Section = 'Audit'; Key = '{0CCE9231-69AE-11D9-BED3-505054503030}'; Name = 'Audit Authorization Policy Change'; Op = 'include'; Value = 1; Review = $false }
    # 17.7.5 Ensure 'Audit MPSSVC Rule-Level Policy Change' is set to 'Success and Failure' (Automated)
    @{ Id = '17.7.5'; Role = ''; Section = 'Audit'; Key = '{0CCE9232-69AE-11D9-BED3-505054503030}'; Name = 'Audit MPSSVC Rule-Level Policy Change'; Op = 'set'; Value = 3; Review = $false }
    # 17.7.6 Ensure 'Audit Other Policy Change Events' is set to include 'Failure' (Automated)
    @{ Id = '17.7.6'; Role = ''; Section = 'Audit'; Key = '{0CCE9234-69AE-11D9-BED3-505054503030}'; Name = 'Audit Other Policy Change Events'; Op = 'include'; Value = 2; Review = $false }
    # 17.8.1 Ensure 'Audit Sensitive Privilege Use' is set to 'Success and Failure' (Automated)
    @{ Id = '17.8.1'; Role = ''; Section = 'Audit'; Key = '{0CCE9228-69AE-11D9-BED3-505054503030}'; Name = 'Audit Sensitive Privilege Use'; Op = 'set'; Value = 3; Review = $false }
    # 17.9.1 Ensure 'Audit IPsec Driver' is set to 'Success and Failure' (Automated)
    @{ Id = '17.9.1'; Role = ''; Section = 'Audit'; Key = '{0CCE9213-69AE-11D9-BED3-505054503030}'; Name = 'Audit IPsec Driver'; Op = 'set'; Value = 3; Review = $false }
    # 17.9.2 Ensure 'Audit Other System Events' is set to 'Success and Failure' (Automated)
    @{ Id = '17.9.2'; Role = ''; Section = 'Audit'; Key = '{0CCE9214-69AE-11D9-BED3-505054503030}'; Name = 'Audit Other System Events'; Op = 'set'; Value = 3; Review = $false }
    # 17.9.3 Ensure 'Audit Security State Change' is set to include 'Success' (Automated)
    @{ Id = '17.9.3'; Role = ''; Section = 'Audit'; Key = '{0CCE9210-69AE-11D9-BED3-505054503030}'; Name = 'Audit Security State Change'; Op = 'include'; Value = 1; Review = $false }
    # 17.9.4 Ensure 'Audit Security System Extension' is set to include 'Success' (Automated)
    @{ Id = '17.9.4'; Role = ''; Section = 'Audit'; Key = '{0CCE9211-69AE-11D9-BED3-505054503030}'; Name = 'Audit Security System Extension'; Op = 'include'; Value = 1; Review = $false }
    # 17.9.5 Ensure 'Audit System Integrity' is set to 'Success and Failure' (Automated)
    @{ Id = '17.9.5'; Role = ''; Section = 'Audit'; Key = '{0CCE9212-69AE-11D9-BED3-505054503030}'; Name = 'Audit System Integrity'; Op = 'set'; Value = 3; Review = $false }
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
    Write-Progress -Activity 'CIS Microsoft Windows Server 2022 STIG Benchmark v1.0.0 (archived) - Level 1' -Status ('Setting ' + $Done + ' of ' + $Total + ': ' + $Id) -PercentComplete ([Math]::Min(100, 100 * $Done / $Total))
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
Write-Progress -Activity 'CIS Microsoft Windows Server 2022 STIG Benchmark v1.0.0 (archived) - Level 1' -Completed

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
