# CIS Microsoft Windows Server 2016 STIG Benchmark v4.0.0

Working files for the CIS Microsoft Windows Server 2016 STIG Benchmark v4.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Microsoft_Windows_Server_2016_STIG_Benchmark_v4.0.0.xlsx` | All 273 recommendations with their audit and remediation details |
| `CIS_Microsoft_Windows_Server_2016_STIG_Benchmark_v4.0.0.json` | The same recommendations as JSON |
| `cat1_windows_server_2016_stig_v4.ps1` | PowerShell script with 12 recommendations |
| `cat2_windows_server_2016_stig_v4.ps1` | PowerShell script with 70 recommendations |
| `cat3_windows_server_2016_stig_v4.ps1` | PowerShell script with 6 recommendations |
| `remediation.md` | Remediation steps for every recommendation, also those the scripts leave out |

## Recommendations by level

| Level | Count |
| --- | --- |
| DC CAT I | 10 |
| DC CAT I MS CAT I | 23 |
| DC CAT II | 32 |
| DC CAT II MS CAT II | 181 |
| DC CAT III | 1 |
| DC CAT III MS CAT III | 12 |
| MS CAT I | 2 |
| MS CAT II | 12 |

## Features

- One script per level, applied through the registry
- Machine settings (HKLM) and settings for each loaded user profile (HKU)
- `-WhatIf` preview that changes nothing, and `-Only` to run settings by number

## Requirements

- Microsoft Windows Server 2016 STIG
- PowerShell 5.1 or higher
- Administrator rights

## Usage

Test on a virtual machine or take a backup first. Some settings can block remote access or sign-in.

```powershell
.\cat1_windows_server_2016_stig_v4.ps1 -WhatIf   # preview
.\cat1_windows_server_2016_stig_v4.ps1
.\cat1_windows_server_2016_stig_v4.ps1 -Audit   # compare with the benchmark, write a CSV report, change nothing
.\cat1_windows_server_2016_stig_v4.ps1 -Undo .\cat1_windows_server_2016_stig_v4-backup-DATE.json   # put back the old values
```

Each script holds only its own level.
Users who are signed out are not changed until the script runs while their profile is loaded.
Where CIS does not state the registry type, the script uses DWORD, the normal type for a number in Group Policy.
Where the benchmark accepts a range, a value already in the range is kept; otherwise the script sets the first value it names. The comment above each rule quotes the range.

## Not covered by the scripts (109)

Set these by hand or with Group Policy.

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.8 | WN16-00-000090 Windows Server 2016 must employ a deny-all, permit-by-exception policy to allow the execution of authorized software programs. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.44 | WN16-00-000450 The time service must synchronize with an appropriate DoD time source. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.48 | WN16-AC-000010 Windows 2016 account lockout duration must be configured to 15 minutes or greater. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.49 | WN16-AC-000020 Windows Server 2016 must have the number of allowed bad logon attempts configured to three or less. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.50 | WN16-AC-000030 Windows Server 2016 must have the period of time before the bad logon counter is reset configured to 15 minutes or greater. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.51 | WN16-AC-000040 Windows Server 2016 password history must be configured to 24 passwords remembered. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.52 | WN16-AC-000050 Windows Server 2016 maximum password age must be configured to 60 days or less. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.53 | WN16-AC-000060 Windows Server 2016 minimum password age must be configured to at least one day. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.54 | WN16-AC-000070 Windows Server 2016 minimum password length must be configured to 14 characters. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.55 | WN16-AC-000080 Windows Server 2016 must have the built-in Windows password complexity policy enabled. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.56 | WN16-AC-000090 Windows Server 2016 reversible password encryption must be disabled. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.63 | WN16-AU-000070 Windows Server 2016 must be configured to audit Account Logon - Credential Validation successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.64 | WN16-AU-000080 Windows Server 2016 must be configured to audit Account Logon - Credential Validation failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.65 | WN16-AU-000100 Windows Server 2016 must be configured to audit Account Management - Other Account Management Events successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.66 | WN16-AU-000120 Windows Server 2016 must be configured to audit Account Management - Security Group Management successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.67 | WN16-AU-000140 Windows Server 2016 must be configured to audit Account Management - User Account Management successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.68 | WN16-AU-000150 Windows Server 2016 must be configured to audit Account Management - User Account Management failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.69 | WN16-AU-000160 Windows Server 2016 must be configured to audit Detailed Tracking - Plug and Play Events successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.70 | WN16-AU-000170 Windows Server 2016 must be configured to audit Detailed Tracking - Process Creation successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.71 | WN16-AU-000230 Windows Server 2016 must be configured to audit Logon/Logoff - Account Lockout failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.72 | WN16-AU-000240 Windows Server 2016 must be configured to audit Logon/Logoff - Group Membership successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.73 | WN16-AU-000250 Windows Server 2016 must be configured to audit Logon/Logoff - Logoff successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.74 | WN16-AU-000260 Windows Server 2016 must be configured to audit Logon/Logoff - Logon successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.75 | WN16-AU-000270 Windows Server 2016 must be configured to audit Logon/Logoff - Logon failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.76 | WN16-AU-000280 Windows Server 2016 must be configured to audit Logon/Logoff - Special Logon successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.77 | WN16-AU-000285 Windows 2016 must be configured to audit Object Access - Other Object Access Events successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.78 | WN16-AU-000286 Windows 2016 must be configured to audit Object Access - Other Object Access Events failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.79 | WN16-AU-000290 Windows Server 2016 must be configured to audit Object Access - Removable Storage successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.80 | WN16-AU-000300 Windows Server 2016 must be configured to audit Object Access - Removable Storage failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.81 | WN16-AU-000310 Windows Server 2016 must be configured to audit Policy Change - Audit Policy Change successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.82 | WN16-AU-000320 Windows Server 2016 must be configured to audit Policy Change - Audit Policy Change failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.83 | WN16-AU-000330 Windows Server 2016 must be configured to audit Policy Change - Authentication Policy Change successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.84 | WN16-AU-000340 Windows Server 2016 must be configured to audit Policy Change - Authorization Policy Change successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.85 | WN16-AU-000350 Windows Server 2016 must be configured to audit Privilege Use - Sensitive Privilege Use successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.86 | WN16-AU-000360 Windows Server 2016 must be configured to audit Privilege Use - Sensitive Privilege Use failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.87 | WN16-AU-000370 Windows Server 2016 must be configured to audit System - IPsec Driver successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.88 | WN16-AU-000380 Windows Server 2016 must be configured to audit System - IPsec Driver failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.89 | WN16-AU-000390 Windows Server 2016 must be configured to audit System - Other System Events successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.90 | WN16-AU-000400 Windows Server 2016 must be configured to audit System - Other System Events failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.91 | WN16-AU-000410 Windows Server 2016 must be configured to audit System - Security State Change successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.92 | WN16-AU-000420 Windows Server 2016 must be configured to audit System - Security System Extension successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.93 | WN16-AU-000440 Windows Server 2016 must be configured to audit System - System Integrity successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.94 | WN16-AU-000450 Windows Server 2016 must be configured to audit System - System Integrity failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.102 | WN16-CC-000090 Hardened UNC paths must be defined to require mutual authentication and integrity for at least the \\SYSVOL and \\NETLOGON shares. (Automated) | the registry check could not be read safely |
| 1.104 | WN16-CC-000110 Windows Server 2016 virtualization-based security must be enabled with the platform security level configured to Secure Boot or Secure Boot with DMA Protection. (Automated) | the registry check could not be read safely |
| 1.105 | WN16-CC-000140 Early Launch Antimalware, Boot-Start Driver Initialization Policy must prevent boot drivers identified as bad. (Automated) | the Windows default is already right: only check that it was not changed |
| 1.117 | WN16-CC-000290 Windows Telemetry must be configured to Security or Basic. (Automated) | the benchmark allows several values or a choice |
| 1.122 | WN16-CC-000340 Explorer Data Execution Prevention must be enabled. (Automated) | the Windows default is already right: only check that it was not changed |
| 1.123 | WN16-CC-000350 Turning off File Explorer heap termination on corruption must be disabled. (Automated) | the Windows default is already right: only check that it was not changed |
| 1.124 | WN16-CC-000360 File Explorer shell protocol must run in protected mode. (Automated) | the Windows default is already right: only check that it was not changed |
| 1.132 | WN16-CC-000430 Basic authentication for RSS feeds over HTTP must not be used. (Automated) | the Windows default is already right: only check that it was not changed |
| 1.136 | WN16-CC-000470 Users must be notified if a web-based program attempts to install software. (Automated) | the Windows default is already right: only check that it was not changed |
| 1.147 | WN16-DC-000020 Kerberos user logon restrictions must be enforced. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.148 | WN16-DC-000030 The Kerberos service ticket maximum lifetime must be limited to 600 minutes or less. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.149 | WN16-DC-000040 The Kerberos user ticket lifetime must be limited to 10 hours or less. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.150 | WN16-DC-000050 The Kerberos policy user ticket renewal maximum lifetime must be limited to seven days or less. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.151 | WN16-DC-000060 The computer clock synchronization tolerance must be limited to 5 minutes or less. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.168 | WN16-DC-000230 Windows Server 2016 must be configured to audit Account Management - Computer Account Management successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.169 | WN16-DC-000240 Windows Server 2016 must be configured to audit DS Access - Directory Service Access successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.170 | WN16-DC-000250 Windows Server 2016 must be configured to audit DS Access - Directory Service Access failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.171 | WN16-DC-000260 Windows Server 2016 must be configured to audit DS Access - Directory Service Changes successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.178 | WN16-DC-000340 The Access this computer from the network user right must only be assigned to the Administrators, Authenticated Users, and Enterprise Domain Controllers groups on domain controllers. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.179 | WN16-DC-000350 The Add workstations to domain user right must only be assigned to the Administrators group. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.180 | WN16-DC-000360 The Allow log on through Remote Desktop Services user right must only be assigned to the Administrators group. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.181 | WN16-DC-000370 The Deny access to this computer from the network user right on domain controllers must be configured to prevent unauthenticated access. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.182 | WN16-DC-000380 The Deny log on as a batch job user right on domain controllers must be configured to prevent unauthenticated access. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.183 | WN16-DC-000390 The Deny log on as a service user right must be configured to include no accounts or groups (blank) on domain controllers. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.184 | WN16-DC-000400 The Deny log on locally user right on domain controllers must be configured to prevent unauthenticated access. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.186 | WN16-DC-000410 The Deny log on through Remote Desktop Services user right on domain controllers must be configured to prevent unauthenticated access. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.187 | WN16-DC-000420 The Enable computer and user accounts to be trusted for delegation user right must only be assigned to the Administrators group on domain controllers. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.194 | WN16-MS-000120 Windows Server 2016 must be running Credential Guard on domain-joined member servers. (Automated) | the registry check could not be read safely |
| 1.196 | WN16-MS-000340 The "Access this computer from the network" user right must only be assigned to the Administrators and Authenticated Users groups on member servers. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.197 | WN16-MS-000370 The "Deny access to this computer from the network" user right on member servers must be configured to prevent access from highly privileged domain accounts and local accounts on domain systems and ... (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.198 | WN16-MS-000380 The "Deny log on as a batch job" user right on member servers must be configured to prevent access from highly privileged domain accounts on domain systems and from unauthenticated access on all ... (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.199 | WN16-MS-000390 The "Deny log on as a service" user right on member servers must be configured to prevent access from highly privileged domain accounts on domain systems (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.200 | WN16-MS-000400 The "Deny log on locally" user right on member servers must be configured to prevent access from highly privileged domain accounts on domain systems and from unauthenticated access on all systems. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.201 | WN16-MS-000410 The "Deny log on through Remote Desktop Services" user right on member servers must be configured to prevent access from highly privileged domain accounts and all local accounts on domain systems and ... (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.202 | WN16-MS-000420 The "Enable computer and user accounts to be trusted for delegation" user right must not be assigned to any groups or accounts on member servers. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.206 | WN16-SO-000010 Windows Server 2016 built-in guest account must be disabled. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.208 | WN16-SO-000030 Windows Server 2016 built-in administrator account must be renamed. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.209 | WN16-SO-000040 Windows Server 2016 built-in guest account must be renamed. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.218 | WN16-SO-000150 The required legal notice must be configured to display before console logon. (Automated) | the benchmark allows several values or a choice |
| 1.219 | WN16-SO-000160 The Windows dialog box title for the legal banner must be configured with the appropriate text. (Automated) | the benchmark allows several values or a choice |
| 1.220 | WN16-SO-000180 The Smart Card removal option must be configured to Force Logoff or Lock Workstation. (Automated) | the benchmark allows several values or a choice |
| 1.226 | WN16-SO-000250 Anonymous SID/Name translation must not be allowed. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.245 | WN16-SO-000480 User Account Control must, at a minimum, prompt administrators for consent on the secure desktop. (Automated) | the benchmark allows several values or a choice |
| 1.251 | WN16-UC-000030 Zone information must be preserved when saving attachments. (Automated) | the Windows default is already right: only check that it was not changed |
| 1.252 | WN16-UR-000010 The Access Credential Manager as a trusted caller user right must not be assigned to any groups or accounts. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.253 | WN16-UR-000030 The Act as part of the operating system user right must not be assigned to any groups or accounts. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.254 | WN16-UR-000050 The Allow log on locally user right must only be assigned to the Administrators group. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.255 | WN16-UR-000070 The Back up files and directories user right must only be assigned to the Administrators group. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.256 | WN16-UR-000080 The Create a pagefile user right must only be assigned to the Administrators group. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.257 | WN16-UR-000090 The Create a token object user right must not be assigned to any groups or accounts. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.258 | WN16-UR-000100 The Create global objects user right must only be assigned to Administrators, Service, Local Service, and Network Service. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.259 | WN16-UR-000110 The Create permanent shared objects user right must not be assigned to any groups or accounts. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.260 | WN16-UR-000120 The Create symbolic links user right must only be assigned to the Administrators group. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.261 | WN16-UR-000130 The Debug programs user right must only be assigned to the Administrators group. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.262 | WN16-UR-000200 The Force shutdown from a remote system user right must only be assigned to the Administrators group. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.263 | WN16-UR-000210 The Generate security audits user right must only be assigned to Local Service and Network Service. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.264 | WN16-UR-000220 The Impersonate a client after authentication user right must only be assigned to Administrators, Service, Local Service, and Network Service. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.265 | WN16-UR-000230 The Increase scheduling priority user right must only be assigned to the Administrators group. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.266 | WN16-UR-000240 The Load and unload device drivers user right must only be assigned to the Administrators group. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.267 | WN16-UR-000250 The Lock pages in memory user right must not be assigned to any groups or accounts. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.268 | WN16-UR-000260 The Manage auditing and security log user right must only be assigned to the Administrators group. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.269 | WN16-UR-000270 The Modify firmware environment values user right must only be assigned to the Administrators group. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.270 | WN16-UR-000280 The Perform volume maintenance tasks user right must only be assigned to the Administrators group. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.271 | WN16-UR-000290 The Profile single process user right must only be assigned to the Administrators group. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.272 | WN16-UR-000300 The Restore files and directories user right must only be assigned to the Administrators group. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.273 | WN16-UR-000310 The Take ownership of files or other objects user right must only be assigned to the Administrators group. (Automated) | not a registry setting: use Group Policy or Local Security Policy |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
