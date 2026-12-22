# CIS Microsoft Windows Server 2019 STIG Benchmark v4.0.0

Working files for the CIS Microsoft Windows Server 2019 STIG Benchmark v4.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Microsoft_Windows_Server_2019_STIG_Benchmark_v4.0.0.xlsx` | All 275 recommendations with their audit and remediation details |
| `CIS_Microsoft_Windows_Server_2019_STIG_Benchmark_v4.0.0.json` | The same recommendations as JSON |
| `cat1_windows_server_2019_stig_v4.ps1` | PowerShell script with 12 recommendations |
| `cat2_windows_server_2019_stig_v4.ps1` | PowerShell script with 70 recommendations |
| `cat3_windows_server_2019_stig_v4.ps1` | PowerShell script with 6 recommendations |
| `remediation.md` | Remediation steps for every recommendation, also those the scripts leave out |

## Recommendations by level

| Level | Count |
| --- | --- |
| DC CAT I | 9 |
| DC CAT I MS CAT I | 23 |
| DC CAT II | 34 |
| DC CAT II MS CAT II | 181 |
| DC CAT III | 1 |
| DC CAT III MS CAT III | 13 |
| MS CAT I | 2 |
| MS CAT II | 12 |

## Features

- One script per level, applied through the registry
- Machine settings (HKLM) and settings for each loaded user profile (HKU)
- `-WhatIf` preview that changes nothing, and `-Only` to run settings by number

## Requirements

- Microsoft Windows Server 2019 STIG
- PowerShell 5.1 or higher
- Administrator rights

## Usage

Test on a virtual machine or take a backup first. Some settings can block remote access or sign-in.

```powershell
.\cat1_windows_server_2019_stig_v4.ps1 -WhatIf   # preview
.\cat1_windows_server_2019_stig_v4.ps1
.\cat1_windows_server_2019_stig_v4.ps1 -Audit   # compare with the benchmark, write a CSV report, change nothing
.\cat1_windows_server_2019_stig_v4.ps1 -Undo .\cat1_windows_server_2019_stig_v4-backup-DATE.json   # put back the old values
```

Each script holds only its own level.
Users who are signed out are not changed until the script runs while their profile is loaded.
Where CIS does not state the registry type, the script uses DWORD, the normal type for a number in Group Policy.
Where the benchmark accepts a range, a value already in the range is kept; otherwise the script sets the first value it names. The comment above each rule quotes the range.

## Not covered by the scripts (112)

Set these by hand or with Group Policy.

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.8 | WN19-00-000080 Windows Server 2019 must employ a deny-all, permit-by-exception policy to allow the execution of authorized software programs. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.44 | WN19-00-000440 The Windows Server 2019 time service must synchronize with an appropriate DOD time source. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.48 | WN19-AC-000010 Windows Server 2019 account lockout duration must be configured to 15 minutes or greater. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.49 | WN19-AC-000020 Windows Server 2019 must have the number of allowed bad logon attempts configured to three or less. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.50 | WN19-AC-000030 Windows Server 2019 must have the period of time before the bad logon counter is reset configured to 15 minutes or greater. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.51 | WN19-AC-000040 Windows Server 2019 password history must be configured to 24 passwords remembered. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.52 | WN19-AC-000050 Windows Server 2019 maximum password age must be configured to 60 days or less. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.53 | WN19-AC-000060 Windows Server 2019 minimum password age must be configured to at least one day. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.54 | WN19-AC-000070 Windows Server 2019 minimum password length must be configured to 14 characters. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.55 | WN19-AC-000080 Windows Server 2019 must have the built-in Windows password complexity policy enabled. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.56 | WN19-AC-000090 Windows Server 2019 reversible password encryption must be disabled. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.63 | WN19-AU-000070 Windows Server 2019 must be configured to audit Account Logon - Credential Validation successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.64 | WN19-AU-000080 Windows Server 2019 must be configured to audit Account Logon - Credential Validation failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.65 | WN19-AU-000090 Windows Server 2019 must be configured to audit Account Management - Other Account Management Events successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.66 | WN19-AU-000100 Windows Server 2019 must be configured to audit Account Management - Security Group Management successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.67 | WN19-AU-000110 Windows Server 2019 must be configured to audit Account Management - User Account Management successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.68 | WN19-AU-000120 Windows Server 2019 must be configured to audit Account Management - User Account Management failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.69 | WN19-AU-000130 Windows Server 2019 must be configured to audit Detailed Tracking - Plug and Play Events successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.70 | WN19-AU-000140 Windows Server 2019 must be configured to audit Detailed Tracking - Process Creation successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.71 | WN19-AU-000160 Windows Server 2019 must be configured to audit Logon/Logoff - Account Lockout failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.72 | WN19-AU-000170 Windows Server 2019 must be configured to audit Logon/Logoff - Group Membership successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.73 | WN19-AU-000180 Windows Server 2019 must be configured to audit logoff successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.74 | WN19-AU-000190 Windows Server 2019 must be configured to audit logon successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.75 | WN19-AU-000200 Windows Server 2019 must be configured to audit logon failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.76 | WN19-AU-000210 Windows Server 2019 must be configured to audit Logon/Logoff - Special Logon successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.77 | WN19-AU-000220 Windows Server 2019 must be configured to audit Object Access - Other Object Access Events successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.78 | WN19-AU-000230 Windows Server 2019 must be configured to audit Object Access - Other Object Access Events failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.79 | WN19-AU-000240 Windows Server 2019 must be configured to audit Object Access - Removable Storage successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.80 | WN19-AU-000250 Windows Server 2019 must be configured to audit Object Access - Removable Storage failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.81 | WN19-AU-000260 Windows Server 2019 must be configured to audit Policy Change - Audit Policy Change successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.82 | WN19-AU-000270 Windows Server 2019 must be configured to audit Policy Change - Audit Policy Change failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.83 | WN19-AU-000280 Windows Server 2019 must be configured to audit Policy Change - Authentication Policy Change successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.84 | WN19-AU-000290 Windows Server 2019 must be configured to audit Policy Change - Authorization Policy Change successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.85 | WN19-AU-000300 Windows Server 2019 must be configured to audit Privilege Use - Sensitive Privilege Use successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.86 | WN19-AU-000310 Windows Server 2019 must be configured to audit Privilege Use - Sensitive Privilege Use failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.87 | WN19-AU-000320 Windows Server 2019 must be configured to audit System - IPsec Driver successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.88 | WN19-AU-000330 Windows Server 2019 must be configured to audit System - IPsec Driver failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.89 | WN19-AU-000340 Windows Server 2019 must be configured to audit System - Other System Events successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.90 | WN19-AU-000350 Windows Server 2019 must be configured to audit System - Other System Events failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.91 | WN19-AU-000360 Windows Server 2019 must be configured to audit System - Security State Change successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.92 | WN19-AU-000370 Windows Server 2019 must be configured to audit System - Security System Extension successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.93 | WN19-AU-000380 Windows Server 2019 must be configured to audit System - System Integrity successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.94 | WN19-AU-000390 Windows Server 2019 must be configured to audit System - System Integrity failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.102 | WN19-CC-000080 Windows Server 2019 hardened Universal Naming Convention (UNC) paths must be defined to require mutual authentication and integrity for at least the \\SYSVOL and \\NETLOGON shares. (Automated) | the registry check could not be read safely |
| 1.105 | WN19-CC-000110 Windows Server 2019 virtualization-based security must be enabled with the platform security level configured to Secure Boot or Secure Boot with DMA Protection. (Automated) | the registry check could not be read safely |
| 1.106 | WN19-CC-000130 Windows Server 2019 Early Launch Antimalware, Boot-Start Driver Initialization Policy must prevent boot drivers identified as bad. (Automated) | the Windows default is already right: only check that it was not changed |
| 1.118 | WN19-CC-000250 Windows Server 2019 Telemetry must be configured to Security or Basic. (Automated) | the benchmark allows several values or a choice |
| 1.119 | WN19-CC-000260 Windows Server 2019 Windows Update must not obtain updates from other PCs on the Internet. (Automated) | the benchmark allows several values or a choice |
| 1.124 | WN19-CC-000310 Windows Server 2019 Explorer Data Execution Prevention must be enabled. (Automated) | the Windows default is already right: only check that it was not changed |
| 1.125 | WN19-CC-000320 Windows Server 2019 Turning off File Explorer heap termination on corruption must be disabled. (Automated) | the Windows default is already right: only check that it was not changed |
| 1.126 | WN19-CC-000330 Windows Server 2019 File Explorer shell protocol must run in protected mode. (Automated) | the Windows default is already right: only check that it was not changed |
| 1.133 | WN19-CC-000400 Windows Server 2019 must disable Basic authentication for RSS feeds over HTTP. (Automated) | the Windows default is already right: only check that it was not changed |
| 1.137 | WN19-CC-000440 Windows Server 2019 users must be notified if a web-based program attempts to install software. (Automated) | the Windows default is already right: only check that it was not changed |
| 1.148 | WN19-DC-000020 Windows Server 2019 Kerberos user logon restrictions must be enforced. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.149 | WN19-DC-000030 Windows Server 2019 Kerberos service ticket maximum lifetime must be limited to 600 minutes or less. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.150 | WN19-DC-000040 Windows Server 2019 Kerberos user ticket lifetime must be limited to 10 hours or less. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.151 | WN19-DC-000050 Windows Server 2019 Kerberos policy user ticket renewal maximum lifetime must be limited to seven days or less. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.152 | WN19-DC-000060 Windows Server 2019 computer clock synchronization tolerance must be limited to five minutes or less. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.169 | WN19-DC-000230 Windows Server 2019 must be configured to audit Account Management - Computer Account Management successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.170 | WN19-DC-000240 Windows Server 2019 must be configured to audit DS Access - Directory Service Access successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.171 | WN19-DC-000250 Windows Server 2019 must be configured to audit DS Access - Directory Service Access failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.172 | WN19-DC-000260 Windows Server 2019 must be configured to audit DS Access - Directory Service Changes successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.179 | WN19-DC-000340 Windows Server 2019 Access this computer from the network user right must only be assigned to the Administrators, Authenticated Users, and Enterprise Domain Controllers groups on domain controllers. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.180 | WN19-DC-000350 Windows Server 2019 Add workstations to domain user right must only be assigned to the Administrators group on domain controllers. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.181 | WN19-DC-000360 Windows Server 2019 Allow log on through Remote Desktop Services user right must only be assigned to the Administrators group on domain controllers. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.182 | WN19-DC-000370 Windows Server 2019 Deny access to this computer from the network user right on domain controllers must be configured to prevent unauthenticated access. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.183 | WN19-DC-000380 Windows Server 2019 Deny log on as a batch job user right on domain controllers must be configured to prevent unauthenticated access. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.184 | WN19-DC-000390 Windows Server 2019 Deny log on as a service user right must be configured to include no accounts or groups (blank) on domain controllers. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.185 | WN19-DC-000391 Windows Server 2019 must be configured for certificate-based authentication for domain controllers. (Automated) | the benchmark allows several values or a choice |
| 1.186 | WN19-DC-000400 Windows Server 2019 Deny log on locally user right on domain controllers must be configured to prevent unauthenticated access. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.187 | WN19-DC-000401 Windows Server 2019 must be configured for named-based strong mappings for certificates. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.188 | WN19-DC-000410 Windows Server 2019 Deny log on through Remote Desktop Services user right on domain controllers must be configured to prevent unauthenticated access. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.189 | WN19-DC-000420 Windows Server 2019 Enable computer and user accounts to be trusted for delegation user right must only be assigned to the Administrators group on domain controllers. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.197 | WN19-MS-000070 Windows Server 2019 "Access this computer from the network" user right must only be assigned to the Administrators and Authenticated Users groups on domain-joined member servers and standalone or ... (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.198 | WN19-MS-000080 Windows Server 2019 "Deny access to this computer from the network" user right on domain-joined member servers must be configured to prevent access from highly privileged domain accounts and local ... (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.199 | WN19-MS-000090 Windows Server 2019 "Deny log on as a batch job" user right on domain-joined member servers must be configured to prevent access from highly privileged domain accounts and from unauthenticated access ... (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.200 | WN19-MS-000100 Windows Server 2019 "Deny log on as a service" user right on domain-joined member servers must be configured to prevent access from highly privileged domain accounts (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.201 | WN19-MS-000110 Windows Server 2019 "Deny log on locally" user right on domain-joined member servers must be configured to prevent access from highly privileged domain accounts and from unauthenticated access on all ... (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.202 | WN19-MS-000120 Windows Server 2019 "Deny log on through Remote Desktop Services" user right on domain-joined member servers must be configured to prevent access from highly privileged domain accounts and all local ... (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.203 | WN19-MS-000130 Windows Server 2019 "Enable computer and user accounts to be trusted for delegation" user right must not be assigned to any groups or accounts on domain-joined member servers and standalone or ... (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.204 | WN19-MS-000140 Windows Server 2019 must be running Credential Guard on domain-joined member servers. (Automated) | the registry check could not be read safely |
| 1.208 | WN19-SO-000010 Windows Server 2019 must have the built-in guest account disabled. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.210 | WN19-SO-000030 Windows Server 2019 built-in administrator account must be renamed. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.211 | WN19-SO-000040 Windows Server 2019 built-in guest account must be renamed. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.220 | WN19-SO-000130 Windows Server 2019 required legal notice must be configured to display before console logon. (Automated) | the benchmark allows several values or a choice |
| 1.221 | WN19-SO-000140 Windows Server 2019 title for legal banner dialog box must be configured with the appropriate text. (Automated) | the benchmark allows several values or a choice |
| 1.222 | WN19-SO-000150 Windows Server 2019 Smart Card removal option must be configured to Force Logoff or Lock Workstation. (Automated) | the benchmark allows several values or a choice |
| 1.228 | WN19-SO-000210 Windows Server 2019 must not allow anonymous SID/Name translation. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.247 | WN19-SO-000400 Windows Server 2019 User Account Control must, at a minimum, prompt administrators for consent on the secure desktop. (Automated) | the benchmark allows several values or a choice |
| 1.253 | WN19-UC-000010 Windows Server 2019 must preserve zone information when saving attachments. (Automated) | the Windows default is already right: only check that it was not changed |
| 1.254 | WN19-UR-000010 Windows Server 2019 Access Credential Manager as a trusted caller user right must not be assigned to any groups or accounts. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.255 | WN19-UR-000020 Windows Server 2019 Act as part of the operating system user right must not be assigned to any groups or accounts. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.256 | WN19-UR-000030 Windows Server 2019 Allow log on locally user right must only be assigned to the Administrators group. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.257 | WN19-UR-000040 Windows Server 2019 Back up files and directories user right must only be assigned to the Administrators group. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.258 | WN19-UR-000050 Windows Server 2019 Create a pagefile user right must only be assigned to the Administrators group. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.259 | WN19-UR-000060 Windows Server 2019 Create a token object user right must not be assigned to any groups or accounts. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.260 | WN19-UR-000070 Windows Server 2019 Create global objects user right must only be assigned to Administrators, Service, Local Service, and Network Service. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.261 | WN19-UR-000080 Windows Server 2019 Create permanent shared objects user right must not be assigned to any groups or accounts. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.262 | WN19-UR-000090 Windows Server 2019 Create symbolic links user right must only be assigned to the Administrators group. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.263 | WN19-UR-000100 Windows Server 2019 Debug programs: user right must only be assigned to the Administrators group. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.264 | WN19-UR-000110 Windows Server 2019 Force shutdown from a remote system user right must only be assigned to the Administrators group. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.265 | WN19-UR-000120 Windows Server 2019 Generate security audits user right must only be assigned to Local Service and Network Service. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.266 | WN19-UR-000130 Windows Server 2019 Impersonate a client after authentication user right must only be assigned to Administrators, Service, Local Service, and Network Service. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.267 | WN19-UR-000140 Windows Server 2019 Increase scheduling priority: user right must only be assigned to the Administrators group. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.268 | WN19-UR-000150 Windows Server 2019 Load and unload device drivers user right must only be assigned to the Administrators group. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.269 | WN19-UR-000160 Windows Server 2019 Lock pages in memory user right must not be assigned to any groups or accounts. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.270 | WN19-UR-000170 Windows Server 2019 Manage auditing and security log user right must only be assigned to the Administrators group. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.271 | WN19-UR-000180 Windows Server 2019 Modify firmware environment values user right must only be assigned to the Administrators group. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.272 | WN19-UR-000190 Windows Server 2019 Perform volume maintenance tasks user right must only be assigned to the Administrators group. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.273 | WN19-UR-000200 Windows Server 2019 Profile single process user right must only be assigned to the Administrators group. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.274 | WN19-UR-000210 Windows Server 2019 Restore files and directories user right must only be assigned to the Administrators group. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.275 | WN19-UR-000220 Windows Server 2019 Take ownership of files or other objects user right must only be assigned to the Administrators group. (Automated) | not a registry setting: use Group Policy or Local Security Policy |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
