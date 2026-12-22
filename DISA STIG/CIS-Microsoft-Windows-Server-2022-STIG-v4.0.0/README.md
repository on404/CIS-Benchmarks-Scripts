# CIS Microsoft Windows Server 2022 STIG Benchmark v4.0.0

Working files for the CIS Microsoft Windows Server 2022 STIG Benchmark v4.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Microsoft_Windows_Server_2022_STIG_Benchmark_v4.0.0.xlsx` | All 278 recommendations with their audit and remediation details |
| `CIS_Microsoft_Windows_Server_2022_STIG_Benchmark_v4.0.0.json` | The same recommendations as JSON |
| `cat1_windows_server_2022_stig_v4.ps1` | PowerShell script with 12 recommendations |
| `cat2_windows_server_2022_stig_v4.ps1` | PowerShell script with 69 recommendations |
| `cat3_windows_server_2022_stig_v4.ps1` | PowerShell script with 6 recommendations |
| `remediation.md` | Remediation steps for every recommendation, also those the scripts leave out |

## Recommendations by level

| Level | Count |
| --- | --- |
| DC CAT I | 9 |
| DC CAT I MS CAT I | 20 |
| DC CAT II | 33 |
| DC CAT II MS CAT II | 190 |
| DC CAT III | 1 |
| DC CAT III MS CAT III | 11 |
| MS CAT I | 2 |
| MS CAT II | 12 |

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
.\cat1_windows_server_2022_stig_v4.ps1 -WhatIf   # preview
.\cat1_windows_server_2022_stig_v4.ps1
.\cat1_windows_server_2022_stig_v4.ps1 -Audit   # compare with the benchmark, write a CSV report, change nothing
.\cat1_windows_server_2022_stig_v4.ps1 -Undo .\cat1_windows_server_2022_stig_v4-backup-DATE.json   # put back the old values
```

Each script holds only its own level.
Users who are signed out are not changed until the script runs while their profile is loaded.
Where CIS does not state the registry type, the script uses DWORD, the normal type for a number in Group Policy.
Where the benchmark accepts a range, a value already in the range is kept; otherwise the script sets the first value it names. The comment above each rule quotes the range.

## Not covered by the scripts (117)

Set these by hand or with Group Policy.

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.8 | WN22-00-000080 Windows Server 2022 must employ a deny-all, permit-by-exception policy to allow the execution of authorized software programs. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.43 | WN22-00-000440 The Windows Server 2022 time service must synchronize with an appropriate DoW time source. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.47 | WN22-AC-000010 Windows Server 2022 account lockout duration must be configured to 15 minutes or greater. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.48 | WN22-AC-000020 Windows Server 2022 must have the number of allowed bad logon attempts configured to three or less. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.49 | WN22-AC-000030 Windows Server 2022 must have the period of time before the bad logon counter is reset configured to 15 minutes or greater. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.50 | WN22-AC-000040 Windows Server 2022 password history must be configured to 24 passwords remembered. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.51 | WN22-AC-000050 Windows Server 2022 maximum password age must be configured to 60 days or less. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.52 | WN22-AC-000060 Windows Server 2022 minimum password age must be configured to at least one day. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.53 | WN22-AC-000070 Windows Server 2022 minimum password length must be configured to 14 characters. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.54 | WN22-AC-000080 Windows Server 2022 must have the built-in Windows password complexity policy enabled. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.55 | WN22-AC-000090 Windows Server 2022 reversible password encryption must be disabled. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.62 | WN22-AU-000070 Windows Server 2022 must be configured to audit Account Logon - Credential Validation successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.63 | WN22-AU-000080 Windows Server 2022 must be configured to audit Account Logon - Credential Validation failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.64 | WN22-AU-000090 Windows Server 2022 must be configured to audit Account Management - Other Account Management Events successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.65 | WN22-AU-000100 Windows Server 2022 must be configured to audit Account Management - Security Group Management successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.66 | WN22-AU-000110 Windows Server 2022 must be configured to audit Account Management - User Account Management successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.67 | WN22-AU-000120 Windows Server 2022 must be configured to audit Account Management - User Account Management failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.68 | WN22-AU-000130 Windows Server 2022 must be configured to audit Detailed Tracking - Plug and Play Events successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.69 | WN22-AU-000140 Windows Server 2022 must be configured to audit Detailed Tracking - Process Creation successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.70 | WN22-AU-000160 Windows Server 2022 must be configured to audit Logon/Logoff - Account Lockout failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.71 | WN22-AU-000170 Windows Server 2022 must be configured to audit Logon/Logoff - Group Membership successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.72 | WN22-AU-000180 Windows Server 2022 must be configured to audit logoff successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.73 | WN22-AU-000190 Windows Server 2022 must be configured to audit logon successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.74 | WN22-AU-000200 Windows Server 2022 must be configured to audit logon failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.75 | WN22-AU-000210 Windows Server 2022 must be configured to audit Logon/Logoff - Special Logon successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.76 | WN22-AU-000220 Windows Server 2022 must be configured to audit Object Access - Other Object Access Events successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.77 | WN22-AU-000230 Windows Server 2022 must be configured to audit Object Access - Other Object Access Events failures. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.78 | WN22-AU-000240 Windows Server 2022 must be configured to audit Object Access - Removable Storage successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.79 | WN22-AU-000250 Windows Server 2022 must be configured to audit Object Access - Removable Storage failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.80 | WN22-AU-000260 Windows Server 2022 must be configured to audit Policy Change - Audit Policy Change successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.81 | WN22-AU-000270 Windows Server 2022 must be configured to audit Policy Change - Audit Policy Change failures. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.82 | WN22-AU-000280 Windows Server 2022 must be configured to audit Policy Change - Authentication Policy Change successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.83 | WN22-AU-000290 Windows Server 2022 must be configured to audit Policy Change - Authorization Policy Change successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.84 | WN22-AU-000300 Windows Server 2022 must be configured to audit Privilege Use - Sensitive Privilege Use successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.85 | WN22-AU-000310 Windows Server 2022 must be configured to audit Privilege Use - Sensitive Privilege Use failures. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.86 | WN22-AU-000320 Windows Server 2022 must be configured to audit System - IPsec Driver successes. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.87 | WN22-AU-000330 Windows Server 2022 must be configured to audit System - IPsec Driver failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.88 | WN22-AU-000340 Windows Server 2022 must be configured to audit System - Other System Events successes. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.89 | WN22-AU-000350 Windows Server 2022 must be configured to audit System - Other System Events failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.90 | WN22-AU-000360 Windows Server 2022 must be configured to audit System - Security State Change successes. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.91 | WN22-AU-000370 Windows Server 2022 must be configured to audit System - Security System Extension successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.92 | WN22-AU-000380 Windows Server 2022 must be configured to audit System - System Integrity successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.93 | WN22-AU-000390 Windows Server 2022 must be configured to audit System - System Integrity failures. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.94 | WN22-AU-000583 Windows Server 2022 must be configured to audit handle manipulation failures. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.95 | WN22-AU-000585 Windows Server 2022 must be configured to audit registry failures. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.96 | WN22-AU-000586 Windows Server 2022 must be configured to audit registry successes. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.97 | WN22-AU-000587 Windows Server 2022 must be configured to audit sensitive privilege use successes. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.98 | WN22-AU-000588 Windows Server 2022 must be configured to audit sensitive privilege use failures. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.106 | WN22-CC-000080 Windows Server 2022 hardened Universal Naming Convention (UNC) paths must be defined to require mutual authentication and integrity for at least the \\SYSVOL and \\NETLOGON shares. (Automated) | the registry check could not be read safely |
| 1.109 | WN22-CC-000110 Windows Server 2022 virtualization-based security must be enabled with the platform security level configured to Secure Boot or Secure Boot with DMA Protection. (Automated) | the registry check could not be read safely |
| 1.110 | WN22-CC-000130 Windows Server 2022 Early Launch Antimalware, Boot-Start Driver Initialization Policy must prevent boot drivers identified as bad. (Manual) | the Windows default is already right: only check that it was not changed |
| 1.122 | WN22-CC-000250 Windows Server 2022 Diagnostic Data must be configured to send "required diagnostic data" or "optional diagnostic data". (Manual) | the benchmark allows several values or a choice |
| 1.123 | WN22-CC-000260 Windows Server 2022 Windows Update must not obtain updates from other PCs on the internet. (Automated) | the benchmark allows several values or a choice |
| 1.125 | WN22-CC-000280 The Windows Server 2022 security event log size must be configured to a value that holds at least one week's worth of audit records. (Automated) | the registry check could not be read safely |
| 1.128 | WN22-CC-000310 Windows Server 2022 Explorer Data Execution Prevention must be enabled. (Automated) | the Windows default is already right: only check that it was not changed |
| 1.129 | WN22-CC-000320 Windows Server 2022 Turning off File Explorer heap termination on corruption must be disabled. (Automated) | the Windows default is already right: only check that it was not changed |
| 1.130 | WN22-CC-000330 Windows Server 2022 File Explorer shell protocol must run in protected mode. (Automated) | the Windows default is already right: only check that it was not changed |
| 1.137 | WN22-CC-000400 Windows Server 2022 must disable Basic authentication for RSS feeds over HTTP. (Automated) | the Windows default is already right: only check that it was not changed |
| 1.141 | WN22-CC-000440 Windows Server 2022 users must be notified if a web-based program attempts to install software. (Automated) | the Windows default is already right: only check that it was not changed |
| 1.152 | WN22-DC-000020 Windows Server 2022 Kerberos user logon restrictions must be enforced. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.153 | WN22-DC-000030 Windows Server 2022 Kerberos service ticket maximum lifetime must be limited to 600 minutes or less. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.154 | WN22-DC-000040 Windows Server 2022 Kerberos user ticket lifetime must be limited to 10 hours or less. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.155 | WN22-DC-000050 Windows Server 2022 Kerberos policy user ticket renewal maximum lifetime must be limited to seven days or less. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.156 | WN22-DC-000060 Windows Server 2022 computer clock synchronization tolerance must be limited to five minutes or less. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.173 | WN22-DC-000230 Windows Server 2022 must be configured to audit Account Management - Computer Account Management successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.174 | WN22-DC-000240 Windows Server 2022 must be configured to audit DS Access - Directory Service Access successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.175 | WN22-DC-000250 Windows Server 2022 must be configured to audit DS Access - Directory Service Access failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.176 | WN22-DC-000260 Windows Server 2022 must be configured to audit DS Access - Directory Service Changes successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.183 | WN22-DC-000340 Windows Server 2022 Access this computer from the network user right must only be assigned to the Administrators, Authenticated Users, and Enterprise Domain Controllers groups on domain controllers. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.184 | WN22-DC-000350 Windows Server 2022 Add workstations to domain user right must only be assigned to the Administrators group on domain controllers. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.185 | WN22-DC-000360 Windows Server 2022 Allow log on through Remote Desktop Services user right must only be assigned to the Administrators group on domain controllers. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.186 | WN22-DC-000370 Windows Server 2022 Deny access to this computer from the network user right on domain controllers must be configured to prevent unauthenticated access. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.187 | WN22-DC-000380 Windows Server 2022 Deny log on as a batch job user right on domain controllers must be configured to prevent unauthenticated access. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.188 | WN22-DC-000390 Windows Server 2022 Deny log on as a service user right must be configured to include no accounts or groups (blank) on domain controllers. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.189 | WN22-DC-000400 Windows Server 2022 Deny log on locally user right on domain controllers must be configured to prevent unauthenticated access. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.190 | WN22-DC-000406 Windows Server 2022 must be configured for name-based strong mappings for certificates. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.191 | WN22-DC-000410 Windows Server 2022 Deny log on through Remote Desktop Services user right on domain controllers must be configured to prevent unauthenticated access. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.192 | WN22-DC-000420 Windows Server 2022 Enable computer and user accounts to be trusted for delegation user right must only be assigned to the Administrators group on domain controllers. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.200 | WN22-MS-000070 Windows Server 2022 Access this computer from the network user right must only be assigned to the Administrators and Authenticated Users groups on domain-joined member servers and standalone or ... (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.201 | WN22-MS-000080 Windows Server 2022 Deny access to this computer from the network user right on domain-joined member servers must be configured to prevent access from highly privileged domain accounts and local ... (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.202 | WN22-MS-000090 Windows Server 2022 Deny log on as a batch job user right on domain-joined member servers must be configured to prevent access from highly privileged domain accounts and from unauthenticated access ... (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.203 | WN22-MS-000100 Windows Server 2022 Deny log on as a service user right on domain-joined member servers must be configured to prevent access from highly privileged domain accounts (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.204 | WN22-MS-000110 Windows Server 2022 Deny log on locally user right on domain-joined member servers must be configured to prevent access from highly privileged domain accounts and from unauthenticated access on all ... (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.205 | WN22-MS-000120 Windows Server 2022 Deny log on through Remote Desktop Services user right on domain-joined member servers must be configured to prevent access from highly privileged domain accounts and all local ... (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.206 | WN22-MS-000130 Windows Server 2022 Enable computer and user accounts to be trusted for delegation user right must not be assigned to any groups or accounts on domain-joined member servers and standalone or ... (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.207 | WN22-MS-000140 Windows Server 2022 must be running Credential Guard on domain-joined member servers. (Automated) | the registry check could not be read safely |
| 1.211 | WN22-SO-000010 Windows Server 2022 must have the built-in guest account disabled. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.213 | WN22-SO-000030 Windows Server 2022 built-in administrator account must be renamed. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.214 | WN22-SO-000040 Windows Server 2022 built-in guest account must be renamed. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.223 | WN22-SO-000130 Windows Server 2022 required legal notice must be configured to display before console logon. (Automated) | the benchmark allows several values or a choice |
| 1.224 | WN22-SO-000140 Windows Server 2022 title for legal banner dialog box must be configured with the appropriate text. (Automated) | the benchmark allows several values or a choice |
| 1.225 | WN22-SO-000150 Windows Server 2022 Smart Card removal option must be configured to Force Logoff or Lock Workstation. (Automated) | the benchmark allows several values or a choice |
| 1.231 | WN22-SO-000210 Windows Server 2022 must not allow anonymous SID/Name translation. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.250 | WN22-SO-000400 Windows Server 2022 User Account Control (UAC) must, at a minimum, prompt administrators for consent on the secure desktop. (Automated) | the benchmark allows several values or a choice |
| 1.256 | WN22-UC-000010 Windows Server 2022 must preserve zone information when saving attachments. (Automated) | the Windows default is already right: only check that it was not changed |
| 1.257 | WN22-UR-000010 Windows Server 2022 Access Credential Manager as a trusted caller user right must not be assigned to any groups or accounts. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.258 | WN22-UR-000020 Windows Server 2022 Act as part of the operating system user right must not be assigned to any groups or accounts. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.259 | WN22-UR-000030 Windows Server 2022 Allow log on locally user right must only be assigned to the Administrators group. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.260 | WN22-UR-000040 Windows Server 2022 back up files and directories user right must only be assigned to the Administrators group. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.261 | WN22-UR-000050 Windows Server 2022 create a pagefile user right must only be assigned to the Administrators group. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.262 | WN22-UR-000060 Windows Server 2022 create a token object user right must not be assigned to any groups or accounts. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.263 | WN22-UR-000070 Windows Server 2022 create global objects user right must only be assigned to Administrators, Service, Local Service, and Network Service. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.264 | WN22-UR-000080 Windows Server 2022 create permanent shared objects user right must not be assigned to any groups or accounts. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.265 | WN22-UR-000090 Windows Server 2022 create symbolic links user right must only be assigned to the Administrators group. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.266 | WN22-UR-000100 Windows Server 2022 debug programs user right must only be assigned to the Administrators group. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.267 | WN22-UR-000110 Windows Server 2022 force shutdown from a remote system user right must only be assigned to the Administrators group. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.268 | WN22-UR-000120 Windows Server 2022 generate security audits user right must only be assigned to Local Service and Network Service. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.269 | WN22-UR-000130 Windows Server 2022 impersonate a client after authentication user right must only be assigned to Administrators, Service, Local Service, and Network Service. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.270 | WN22-UR-000140 Windows Server 2022 increase scheduling priority: user right must only be assigned to the Administrators group. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.271 | WN22-UR-000150 Windows Server 2022 load and unload device drivers user right must only be assigned to the Administrators group. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.272 | WN22-UR-000160 Windows Server 2022 lock pages in memory user right must not be assigned to any groups or accounts. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.273 | WN22-UR-000170 Windows Server 2022 manage auditing and security log user right must only be assigned to the Administrators group. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.274 | WN22-UR-000180 Windows Server 2022 modify firmware environment values user right must only be assigned to the Administrators group. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.275 | WN22-UR-000190 Windows Server 2022 perform volume maintenance tasks user right must only be assigned to the Administrators group. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.276 | WN22-UR-000200 Windows Server 2022 profile single process user right must only be assigned to the Administrators group. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.277 | WN22-UR-000210 Windows Server 2022 restore files and directories user right must only be assigned to the Administrators group. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.278 | WN22-UR-000220 Windows Server 2022 take ownership of files or other objects user right must only be assigned to the Administrators group. (Automated) | not a registry setting: use Group Policy or Local Security Policy |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
