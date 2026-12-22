# CIS Microsoft Windows Server 2022 STIG Benchmark v2.0.0 (archived)

Working files for the CIS Microsoft Windows Server 2022 STIG Benchmark v2.0.0 (archived).

## Files

| File | What it is |
| --- | --- |
| `CIS_Microsoft_Windows_Server_2022_STIG_Benchmark_v2.0.0_ARCHIVE.xlsx` | All 540 recommendations with their audit and remediation details |
| `CIS_Microsoft_Windows_Server_2022_STIG_Benchmark_v2.0.0_ARCHIVE.json` | The same recommendations as JSON |
| `l1_windows_server_2022_stig_v2.ps1` | PowerShell script with 250 recommendations |
| `l2_windows_server_2022_stig_v2.ps1` | PowerShell script with 68 recommendations |
| `stig_windows_server_2022_stig_v2.ps1` | PowerShell script with 3 recommendations |
| `ng_windows_server_2022_stig_v2.ps1` | PowerShell script with 7 recommendations |
| `remediation.md` | Remediation steps for every recommendation, also those the scripts leave out |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 187 |
| L1 Domain Controller , L1 Member Server , STIG Domain Controller | 1 |
| L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server | 144 |
| L1 Domain Controller , L2 Member Server | 1 |
| L1 Domain Controller , STIG Domain Controller | 12 |
| L1 Member Server , STIG Member Server | 7 |
| L2 | 64 |
| L2 Domain Controller , L2 Member Server , STIG Domain Controller , STIG Member Server | 4 |
| L2 Member Server , STIG Member Server | 2 |
| NG | 5 |
| NG , STIG Domain Controller , STIG Member Server | 2 |
| NG , STIG Member Server | 1 |
| STIG Domain Controller | 30 |
| STIG Domain Controller , STIG Member Server | 72 |
| STIG Member Server | 8 |

## Features

- One script per level, applied through the registry
- Machine settings (HKLM) and settings for each loaded user profile (HKU)
- `-WhatIf` preview that changes nothing, and `-Only` to run settings by number

## Requirements

- Microsoft Windows Server 2022 STIG
- PowerShell 5.1 or higher
- Administrator rights

## Usage

Test on a virtual machine or take a backup first. Some settings can block remote access or sign-in.

```powershell
.\l1_windows_server_2022_stig_v2.ps1 -WhatIf   # preview
.\l1_windows_server_2022_stig_v2.ps1
.\l1_windows_server_2022_stig_v2.ps1 -Audit   # compare with the benchmark, write a CSV report, change nothing
.\l1_windows_server_2022_stig_v2.ps1 -Undo .\l1_windows_server_2022_stig_v2-backup-DATE.json   # put back the old values
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
Users who are signed out are not changed until the script runs while their profile is loaded.
Where CIS does not state the registry type, the script uses DWORD, the normal type for a number in Group Policy.
Where the benchmark accepts a range, a value already in the range is kept; otherwise the script sets the first value it names. The comment above each rule quotes the range.

## Not covered by the scripts (142)

Set these by hand or with Group Policy.

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1.1 | Ensure 'Enforce password history' is set to '24 or more password(s)' (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.1.2 | Ensure 'Maximum password age' is set to '365 or fewer days, but not 0' (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.1.3 | Ensure 'Maximum password age' is set to '60 or fewer days, but not 0' (STIG only) (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.1.4 | Ensure 'Minimum password age' is set to '1 or more day(s)' (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.1.5 | Ensure 'Minimum password length' is set to '14 or more character(s)' (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.1.6 | Ensure 'Password must meet complexity requirements' is set to 'Enabled' (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.1.8 | Ensure 'Store passwords using reversible encryption' is set to 'Disabled' (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.2.1 | Ensure 'Account lockout duration' is set to '15 or more minute(s)' (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.2.2 | Ensure 'Account lockout threshold' is set to '5 or fewer invalid logon attempt(s), but not 0' (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.2.3 | Ensure 'Account lockout threshold' is set to '3 or fewer invalid logon attempt(s), but not 0' (STIG only) (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.2.4 | Ensure 'Allow Administrator account lockout' is set to 'Enabled' (MS only) (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.2.5 | Ensure 'Reset account lockout counter after' is set to '15 or more minute(s)' (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.3.1 | Ensure 'Enforce user logon restrictions' is set to 'Enabled' (STIG DC only) (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.3.2 | Ensure 'Maximum lifetime for service ticket' is set to '600 or fewer minutes, but not 0' (STIG DC only) (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.3.3 | Ensure 'Maximum lifetime for user ticket' is set to '10 or fewer hours, but not 0' (STIG DC only) (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.3.4 | Ensure 'Maximum lifetime for user ticket renewal' is set to '7 or fewer days' (STIG DC only) (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.3.5 | Ensure 'Maximum tolerance for computer clock synchronization' is set to '5 or fewer minutes' (STIG DC only) (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.1 | Ensure 'Access Credential Manager as a trusted caller' is set to 'No One' (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.2 | Ensure 'Access this computer from the network' is set to 'Administrators, Authenticated Users, ENTERPRISE DOMAIN CONTROLLERS' (DC only) (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.3 | Ensure 'Access this computer from the network' is set to 'Administrators, Authenticated Users' (MS only) (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.4 | Ensure 'Act as part of the operating system' is set to 'No One' (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.5 | Ensure 'Add workstations to domain' is set to 'Administrators' (DC only) (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.6 | Ensure 'Adjust memory quotas for a process' is set to 'Administrators, LOCAL SERVICE, NETWORK SERVICE' (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.7 | Ensure 'Allow log on locally' is set to 'Administrators, ENTERPRISE DOMAIN CONTROLLERS' (DC only) (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.8 | Ensure 'Allow log on locally' is set to 'Administrators' (MS only) (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.9 | Ensure 'Allow log on locally' is set to 'Administrators' (STIG only) (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.10 | Ensure 'Allow log on through Remote Desktop Services' is set to 'Administrators' (DC only) (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.11 | Ensure 'Allow log on through Remote Desktop Services' is set to 'Administrators, Remote Desktop Users' (MS only) (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.12 | Ensure 'Back up files and directories' is set to 'Administrators' (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.13 | Ensure 'Change the system time' is set to 'Administrators, LOCAL SERVICE' (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.14 | Ensure 'Change the time zone' is set to 'Administrators, LOCAL SERVICE' (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.15 | Ensure 'Create a pagefile' is set to 'Administrators' (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.16 | Ensure 'Create a token object' is set to 'No One' (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.17 | Ensure 'Create global objects' is set to 'Administrators, LOCAL SERVICE, NETWORK SERVICE, SERVICE' (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.18 | Ensure 'Create permanent shared objects' is set to 'No One' (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.19 | Ensure 'Create symbolic links' is set to 'Administrators' (DC only) (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.20 | Ensure 'Create symbolic links' is set to 'Administrators, NT VIRTUAL MACHINE\Virtual Machines' (MS only) (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.21 | Ensure 'Create symbolic links' is set to 'Administrators, NT VIRTUAL MACHINE\Virtual Machines' (STIG only) (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.22 | Ensure 'Debug programs' is set to 'Administrators' (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.23 | Ensure 'Deny access to this computer from the network' to include 'Guests' (DC only) (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.24 | Ensure 'Deny access to this computer from the network' to include 'Guests, Local account and member of Administrators group' (MS only) (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.25 | Ensure 'Deny access to this computer from the network' to include 'Guests, Enterprise Admins Group, Domains Admins Group, Local account, and member of Administrators group' (STIG MS only) (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.26 | Ensure 'Deny log on as a batch job' to include 'Guests' (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.27 | Ensure 'Deny log on as a batch job' to include 'Guests, Enterprise Admins Group, and Domain Admins Group' (STIG MS only) (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.28 | Ensure 'Deny log on as a service' to include 'Guests' (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.29 | Ensure 'Deny log on as a service' to include 'No one' (STIG DC only) (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.30 | Ensure 'Deny log on as a service' to include 'Enterprise Admins Group and Domain Admins Group' (STIG MS only) (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.31 | Ensure 'Deny log on locally' to include 'Guests' (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.32 | Ensure 'Deny log on locally' to include 'Guests' (STIG DC only) (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.33 | Ensure 'Deny log on locally' to include 'Guests, Enterprise Admins group, and Domain Admins group' (STIG MS only) (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.34 | Ensure 'Deny log on through Remote Desktop Services' to include 'Guests' (DC only) (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.35 | Ensure 'Deny log on through Remote Desktop Services' is set to 'Guests, Local account' (MS only) (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.36 | Ensure 'Deny log on through Remote Desktop Services' is set to 'Guests, Local account, Enterprise Admins Group, and Domain Admins Group' (STIG MS only) (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.37 | Ensure 'Enable computer and user accounts to be trusted for delegation' is set to 'Administrators' (DC only) (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.38 | Ensure 'Enable computer and user accounts to be trusted for delegation' is set to 'No One' (MS only) (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.39 | Ensure 'Enable computer and user accounts to be trusted for delegation' is set to 'No One' (MS only) (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.40 | Ensure 'Force shutdown from a remote system' is set to 'Administrators' (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.41 | Ensure 'Generate security audits' is set to 'LOCAL SERVICE, NETWORK SERVICE' (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.42 | Ensure 'Impersonate a client after authentication' is set to 'Administrators, LOCAL SERVICE, NETWORK SERVICE, SERVICE' (DC only) (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.43 | Ensure 'Impersonate a client after authentication' is set to 'Administrators, LOCAL SERVICE, NETWORK SERVICE, SERVICE' and (when the Web Server (IIS) Role with Web Services Role Service is installed) 'IIS_IUSRS' (MS only) (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.44 | Ensure 'Impersonate a client after authentication' is set to 'Administrators, LOCAL SERVICE, NETWORK SERVICE, SERVICE' (STIG MS only) (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.45 | Ensure 'Increase scheduling priority' is set to 'Administrators, Window Manager\Window Manager Group' (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.46 | Ensure 'Increase scheduling priority' is set to 'Administrators' (STIG only) (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.47 | Ensure 'Load and unload device drivers' is set to 'Administrators' (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.48 | Ensure 'Lock pages in memory' is set to 'No One' (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.49 | Ensure 'Log on as a batch job' is set to 'Administrators' (DC Only) (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.50 | Ensure 'Manage auditing and security log' is set to 'Administrators' and (when Exchange is running in the environment) 'Exchange Servers' (DC only) (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.51 | Ensure 'Manage auditing and security log' is set to 'Administrators' (MS only) (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.52 | Ensure 'Modify an object label' is set to 'No One' (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.53 | Ensure 'Modify firmware environment values' is set to 'Administrators' (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.54 | Ensure 'Perform volume maintenance tasks' is set to 'Administrators' (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.55 | Ensure 'Profile single process' is set to 'Administrators' (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.56 | Ensure 'Profile system performance' is set to 'Administrators, NT SERVICE\WdiServiceHost' (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.57 | Ensure 'Replace a process level token' is set to 'LOCAL SERVICE, NETWORK SERVICE' (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.58 | Ensure 'Restore files and directories' is set to 'Administrators' (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.59 | Ensure 'Shut down the system' is set to 'Administrators' (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.60 | Ensure 'Synchronize directory service data' is set to 'No One' (DC only) (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.61 | Ensure 'Take ownership of files or other objects' is set to 'Administrators' (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.3.1.2 | Ensure 'Accounts: Guest account status' is set to 'Disabled' (MS only) (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.3.1.3 | Ensure 'Accounts: Guest account status' is set to 'Disabled' (STIG DC & MS only) (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.3.1.5 | Configure 'Accounts: Rename administrator account' (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.3.1.6 | Configure 'Accounts: Rename guest account' (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.3.7.4 | Configure 'Interactive logon: Message text for users attempting to log on' (Automated) | your organization has to choose this value |
| 2.3.7.5 | Configure 'Interactive logon: Message title for users attempting to log on' (Automated) | your organization has to choose this value |
| 2.3.7.6 | Ensure 'Interactive logon: Number of previous logons to cache (in case domain controller is not available)' is set to '4 or fewer logon(s)' (MS only) (Automated) | the benchmark does not state the value |
| 2.3.7.10 | Ensure 'Interactive logon: Smart card removal behavior' is set to 'Lock Workstation' or 'Force Logoff' (STIG DC & MS only) (Automated) | the benchmark does not state the value |
| 2.3.10.5 | Ensure 'Network access: Do not allow anonymous enumeration of SAM accounts and shares' is set to 'Enabled' (STIG DC & MS only) (Automated) | the benchmark does not state the value |
| 2.3.11.6 | Ensure 'Network security: Force logoff when logon hours expire' is set to 'Enabled' (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 2.3.14.1 | Ensure 'System cryptography: Force strong key protection for user keys stored on the computer' is set to 'User must enter a password each time they use a key' (Automated) | the benchmark does not state the value |
| 2.3.14.2 | Ensure 'System cryptography: Use FIPS compliant algorithms for encryption, hashing, and signing' is set to 'Enabled' (Automated) | the benchmark does not state the value |
| 2.3.17.2 | Ensure 'User Account Control: Allow UIAccess applications to prompt for elevation without using the secure desktop' is set to 'Disabled' (Automated) | the benchmark does not state the value |
| 5.1 | Ensure 'Microsoft FTP Service (FTPSVC)' is set to 'Not Installed' (STIG only) (Automated) | the benchmark does not state the value |
| 5.2 | Ensure 'Peer Name Resolution Protocol (PNRPsvc)' is set to 'Not Installed' (STIG only) (Automated) | the benchmark does not state the value |
| 5.5 | Ensure 'Simple TCP/IP Services (simptcp)' is set to 'Not Installed' (STIG only) (Automated) | the benchmark does not state the value |
| 17.1.1 | Ensure 'Audit Credential Validation' is set to 'Success and Failure' (Automated) | audit policy: set it with Group Policy or auditpol |
| 17.1.2 | Ensure 'Audit Kerberos Authentication Service' is set to 'Success and Failure' (DC Only) (Automated) | audit policy: set it with Group Policy or auditpol |
| 17.1.3 | Ensure 'Audit Kerberos Service Ticket Operations' is set to 'Success and Failure' (DC Only) (Automated) | audit policy: set it with Group Policy or auditpol |
| 17.2.1 | Ensure 'Audit Application Group Management' is set to 'Success and Failure' (Automated) | audit policy: set it with Group Policy or auditpol |
| 17.2.2 | Ensure 'Audit Computer Account Management' is set to include 'Success' (DC only) (Automated) | audit policy: set it with Group Policy or auditpol |
| 17.2.3 | Ensure 'Audit Distribution Group Management' is set to include 'Success' (DC only) (Automated) | audit policy: set it with Group Policy or auditpol |
| 17.2.4 | Ensure 'Audit Other Account Management Events' is set to include 'Success' (DC only) (Automated) | audit policy: set it with Group Policy or auditpol |
| 17.2.5 | Ensure 'Audit Other Account Management Events' is set to include 'Success' (STIG only) (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 17.2.6 | Ensure 'Audit Security Group Management' is set to include 'Success' (Automated) | audit policy: set it with Group Policy or auditpol |
| 17.2.7 | Ensure 'Audit User Account Management' is set to 'Success and Failure' (Automated) | audit policy: set it with Group Policy or auditpol |
| 17.3.1 | Ensure 'Audit PNP Activity' is set to include 'Success' (Automated) | audit policy: set it with Group Policy or auditpol |
| 17.3.2 | Ensure 'Audit Process Creation' is set to include 'Success' (Automated) | audit policy: set it with Group Policy or auditpol |
| 17.4.1 | Ensure 'Audit Directory Service Access' is set to include 'Failure' (DC only) (Automated) | audit policy: set it with Group Policy or auditpol |
| 17.4.2 | Ensure 'Audit Directory Service Access' is set to include 'Success and Failure' (STIG DC only) (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 17.4.3 | Ensure 'Audit Directory Service Changes' is set to include 'Success' (DC only) (Automated) | audit policy: set it with Group Policy or auditpol |
| 17.5.1 | Ensure 'Audit Account Lockout' is set to include 'Failure' (Automated) | audit policy: set it with Group Policy or auditpol |
| 17.5.2 | Ensure 'Audit Group Membership' is set to include 'Success' (Automated) | audit policy: set it with Group Policy or auditpol |
| 17.5.3 | Ensure 'Audit Logoff' is set to include 'Success' (Automated) | audit policy: set it with Group Policy or auditpol |
| 17.5.4 | Ensure 'Audit Logon' is set to 'Success and Failure' (Automated) | audit policy: set it with Group Policy or auditpol |
| 17.5.5 | Ensure 'Audit Other Logon/Logoff Events' is set to 'Success and Failure' (Automated) | audit policy: set it with Group Policy or auditpol |
| 17.5.6 | Ensure 'Audit Special Logon' is set to include 'Success' (Automated) | audit policy: set it with Group Policy or auditpol |
| 17.6.1 | Ensure 'Audit Detailed File Share' is set to include 'Failure' (Automated) | audit policy: set it with Group Policy or auditpol |
| 17.6.2 | Ensure 'Audit File Share' is set to 'Success and Failure' (Automated) | audit policy: set it with Group Policy or auditpol |
| 17.6.3 | Ensure 'Audit Other Object Access Events' is set to 'Success and Failure' (Automated) | audit policy: set it with Group Policy or auditpol |
| 17.6.4 | Ensure 'Audit Removable Storage' is set to 'Success and Failure' (Automated) | audit policy: set it with Group Policy or auditpol |
| 17.7.1 | Ensure 'Audit Audit Policy Change' is set to include 'Success' (Automated) | audit policy: set it with Group Policy or auditpol |
| 17.7.2 | Ensure 'Audit Audit Policy Change' is set to include 'Success and Failure' (STIG only) (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 17.7.3 | Ensure 'Audit Authentication Policy Change' is set to include 'Success' (Automated) | audit policy: set it with Group Policy or auditpol |
| 17.7.4 | Ensure 'Audit Authorization Policy Change' is set to include 'Success' (Automated) | audit policy: set it with Group Policy or auditpol |
| 17.7.5 | Ensure 'Audit MPSSVC Rule-Level Policy Change' is set to 'Success and Failure' (Automated) | audit policy: set it with Group Policy or auditpol |
| 17.7.6 | Ensure 'Audit Other Policy Change Events' is set to include 'Failure' (Automated) | audit policy: set it with Group Policy or auditpol |
| 17.8.1 | Ensure 'Audit Sensitive Privilege Use' is set to 'Success and Failure' (Automated) | audit policy: set it with Group Policy or auditpol |
| 17.9.1 | Ensure 'Audit IPsec Driver' is set to 'Success and Failure' (Automated) | audit policy: set it with Group Policy or auditpol |
| 17.9.2 | Ensure 'Audit Other System Events' is set to 'Success and Failure' (Automated) | audit policy: set it with Group Policy or auditpol |
| 17.9.3 | Ensure 'Audit Security State Change' is set to include 'Success' (Automated) | audit policy: set it with Group Policy or auditpol |
| 17.9.4 | Ensure 'Audit Security System Extension' is set to include 'Success' (Automated) | audit policy: set it with Group Policy or auditpol |
| 17.9.5 | Ensure 'Audit System Integrity' is set to 'Success and Failure' (Automated) | audit policy: set it with Group Policy or auditpol |
| 18.6.14.2 | Ensure 'Hardened UNC Paths' is set to 'Enabled, with "Require Mutual Authentication" and "Require Integrity" set for all NETLOGON and SYSVOL shares' (STIG only) (Automated) | the benchmark does not state the value |
| 18.9.5.2 | Ensure 'Turn On Virtualization Based Security: Select Platform Security Level' is set to 'Secure Boot' or higher (Automated) | the value is not a plain number |
| 18.9.19.7 | Ensure 'Turn off background refresh of Group Policy' is set to 'Disabled' (Automated) | the value is text or a choice: set it with Group Policy |
| 18.9.51.1.1 | Ensure 'Configure Windows NTP Client' is set to 'Enabled: NT5DS' (STIG only) (Automated) | the benchmark does not state the value |
| 18.10.6.1 | Ensure 'Turn off Inventory Collector' is set to 'Enabled' (STIG only) (Automated) | the benchmark does not state the value |
| 18.10.13.1 | Ensure 'Require pin for pairing' is set to 'Enabled: First Time' OR 'Enabled: Always' (Automated) | the value is not a plain number |
| 18.10.16.1 | Ensure 'Download Mode' is set to 'Enabled' (STIG only) (Automated) | the benchmark does not state the value |
| 18.10.57.2 | Ensure 'Turn on Basic feed authentication over HTTP' is set to 'Not configured' or 'Disabled' (STIG only) (Automated) | the benchmark does not state the value |
| 18.10.75.2.2 | Ensure 'Configure Windows Defender SmartScreen' is set to 'Enabled: Warn' or 'Enabled: Warn and prevent bypass' (STIG only) (Automated) | the benchmark does not state the value |
| 19.7.8.5 | Ensure 'Turn off Spotlight collection on Desktop' is set to 'Enabled' (Automated) | the benchmark does not state the value |
| 20.17 | Ensure 'Deny-all, permit-by-exception policy to allow the execution of authorized software programs' (STIG only) (Manual) | not a registry setting: use Group Policy or Local Security Policy |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
