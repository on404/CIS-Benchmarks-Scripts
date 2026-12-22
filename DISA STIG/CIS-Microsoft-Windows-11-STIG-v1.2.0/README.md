# CIS Microsoft Windows 11 STIG Benchmark v1.2.0

Working files for the CIS Microsoft Windows 11 STIG Benchmark v1.2.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Microsoft_Windows_11_STIG_Benchmark_v1.2.0.xlsx` | All 263 recommendations with their audit and remediation details |
| `CIS_Microsoft_Windows_11_STIG_Benchmark_v1.2.0.json` | The same recommendations as JSON |
| `cat1_windows_11_stig_v1.ps1` | PowerShell script with 13 recommendations |
| `cat2_windows_11_stig_v1.ps1` | PowerShell script with 74 recommendations |
| `cat3_windows_11_stig_v1.ps1` | PowerShell script with 10 recommendations |
| `remediation.md` | Remediation steps for every recommendation, also those the scripts leave out |

## Recommendations by level

| Level | Count |
| --- | --- |
| CAT I | 27 |
| CAT II | 219 |
| CAT III | 17 |

## Features

- One script per level, applied through the registry
- Machine settings (HKLM) and settings for each loaded user profile (HKU)
- `-WhatIf` preview that changes nothing, and `-Only` to run settings by number

## Requirements

- Microsoft Windows 11 STIG
- PowerShell 5.1 or higher
- Administrator rights

## Usage

Test on a virtual machine or take a backup first. Some settings can block remote access or sign-in.

```powershell
.\cat1_windows_11_stig_v1.ps1 -WhatIf   # preview
.\cat1_windows_11_stig_v1.ps1
.\cat1_windows_11_stig_v1.ps1 -Audit   # compare with the benchmark, write a CSV report, change nothing
.\cat1_windows_11_stig_v1.ps1 -Undo .\cat1_windows_11_stig_v1-backup-DATE.json   # put back the old values
```

Each script holds only its own level.
Users who are signed out are not changed until the script runs while their profile is loaded.
Where CIS does not state the registry type, the script uses DWORD, the normal type for a number in Group Policy.
Where the benchmark accepts a range, a value already in the range is kept; otherwise the script sets the first value it names. The comment above each rule quotes the range.

## Not covered by the scripts (119)

Set these by hand or with Group Policy.

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.7 | WN11-00-000031 Windows 11 systems must use a BitLocker PIN for pre-boot authentication. (Automated) | the registry check could not be read safely |
| 1.8 | WN11-00-000032 Windows 11 systems must use a BitLocker PIN with a minimum length of six digits for pre-boot authentication. (Automated) | the benchmark allows several values or a choice |
| 1.9 | WN11-00-000035 The operating system must employ a deny-all, permit-by-exception policy to allow the execution of authorized software programs. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.28 | WN11-00-000126 Windows 11 systems must block consumer account user authentication. (Automated) | the registry check could not be read safely |
| 1.31 | WN11-00-000140 Inbound exceptions to the firewall on Windows 11 domain workstations must only allow authorized remote management hosts. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.39 | WN11-00-000210 Bluetooth must be turned off unless approved by the organization. (Manual) | the registry check could not be read safely |
| 1.43 | WN11-00-000260 The Windows 11 time service must synchronize with an appropriate DOD time source. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.45 | WN11-AC-000005 Windows 11 account lockout duration must be configured to 15 minutes or greater. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.46 | WN11-AC-000010 The number of allowed bad logon attempts must be configured to three or less. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.47 | WN11-AC-000015 The period of time before the bad logon counter is reset must be configured to 15 minutes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.48 | WN11-AC-000020 The password history must be configured to 24 passwords remembered. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.49 | WN11-AC-000025 The maximum password age must be configured to 60 days or less. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.50 | WN11-AC-000030 The minimum password age must be configured to at least 1 day. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.51 | WN11-AC-000035 Passwords must, at a minimum, be 14 characters. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.52 | WN11-AC-000040 The built-in Microsoft password complexity filter must be enabled. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.53 | WN11-AC-000045 Reversible password encryption must be disabled. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.54 | WN11-AU-000005 The system must be configured to audit Account Logon - Credential Validation failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.55 | WN11-AU-000010 The system must be configured to audit Account Logon - Credential Validation successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.56 | WN11-AU-000030 The system must be configured to audit Account Management - Security Group Management successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.57 | WN11-AU-000035 The system must be configured to audit Account Management - User Account Management failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.58 | WN11-AU-000040 The system must be configured to audit Account Management - User Account Management successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.59 | WN11-AU-000045 The system must be configured to audit Detailed Tracking - PNP Activity successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.60 | WN11-AU-000050 The system must be configured to audit Detailed Tracking - Process Creation successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.61 | WN11-AU-000054 The system must be configured to audit Logon/Logoff - Account Lockout failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.62 | WN11-AU-000060 The system must be configured to audit Logon/Logoff - Group Membership successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.63 | WN11-AU-000065 The system must be configured to audit Logon/Logoff - Logoff successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.64 | WN11-AU-000070 The system must be configured to audit Logon/Logoff - Logon failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.65 | WN11-AU-000075 The system must be configured to audit Logon/Logoff - Logon successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.66 | WN11-AU-000080 The system must be configured to audit Logon/Logoff - Special Logon successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.67 | WN11-AU-000081 Windows 11 must be configured to audit Object Access - File Share failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.68 | WN11-AU-000082 Windows 11 must be configured to audit Object Access - File Share successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.69 | WN11-AU-000083 Windows 11 must be configured to audit Object Access - Other Object Access Events successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.70 | WN11-AU-000084 Windows 11 must be configured to audit Object Access - Other Object Access Events failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.71 | WN11-AU-000085 The system must be configured to audit Object Access - Removable Storage failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.72 | WN11-AU-000090 The system must be configured to audit Object Access - Removable Storage successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.73 | WN11-AU-000100 The system must be configured to audit Policy Change - Audit Policy Change successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.74 | WN11-AU-000105 The system must be configured to audit Policy Change - Authentication Policy Change successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.75 | WN11-AU-000107 The system must be configured to audit Policy Change - Authorization Policy Change successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.76 | WN11-AU-000110 The system must be configured to audit Privilege Use - Sensitive Privilege Use failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.77 | WN11-AU-000115 The system must be configured to audit Privilege Use - Sensitive Privilege Use successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.78 | WN11-AU-000120 The system must be configured to audit System - IPsec Driver failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.79 | WN11-AU-000130 The system must be configured to audit System - Other System Events successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.80 | WN11-AU-000135 The system must be configured to audit System - Other System Events failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.81 | WN11-AU-000140 The system must be configured to audit System - Security State Change successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.82 | WN11-AU-000150 The system must be configured to audit System - Security System Extension successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.83 | WN11-AU-000155 The system must be configured to audit System - System Integrity failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.84 | WN11-AU-000160 The system must be configured to audit System - System Integrity successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.91 | WN11-AU-000555 Windows 11 must be configured to audit Other Policy Change Events Failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.92 | WN11-AU-000560 Windows 11 must be configured to audit other Logon/Logoff Events Successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.93 | WN11-AU-000565 Windows 11 must be configured to audit other Logon/Logoff Events Failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.94 | WN11-AU-000570 Windows 11 must be configured to audit Detailed File Share Failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.95 | WN11-AU-000575 Windows 11 must be configured to audit MPSSVC Rule-Level Policy Change Successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.96 | WN11-AU-000580 Windows 11 must be configured to audit MPSSVC Rule-Level Policy Change Failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.97 | WN11-AU-000581 Windows 11 must be configured to audit file system failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.98 | WN11-AU-000582 Windows 11 must be configured to audit file system successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.99 | WN11-AU-000583 Windows 11 must be configured to audit handle manipulation failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.100 | WN11-AU-000584 Windows 11 must be configured to audit handle manipulation successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.101 | WN11-AU-000585 Windows 11 must have command line process auditing events enabled for failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.102 | WN11-AU-000586 Windows 11 must be configured to audit registry successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.103 | WN11-AU-000587 Windows 11 must be configured to audit sensitive privilege use successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.104 | WN11-AU-000588 Windows 11 must be configured to audit sensitive privilege use failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.105 | WN11-AU-000589 Windows 11 must be configured to audit registry failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.115 | WN11-CC-000039 Run as different user must be removed from context menus. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.118 | WN11-CC-000050 Hardened UNC Paths must be defined to require mutual authentication and integrity for at least the \\SYSVOL and \\NETLOGON shares. (Automated) | the registry check could not be read safely |
| 1.119 | WN11-CC-000052 Windows 11 must be configured to prioritize ECC Curves with longer key lengths first. (Manual) | the benchmark allows several values or a choice |
| 1.120 | WN11-CC-000055 Simultaneous connections to the internet or a Windows domain must be limited. (Automated) | the registry check could not be read safely |
| 1.126 | WN11-CC-000070 Virtualization-based Security must be enabled on Windows 11 with the platform security level configured to Secure Boot or Secure Boot with DMA Protection. (Automated) | the registry check could not be read safely |
| 1.127 | WN11-CC-000075 Credential Guard must be running on Windows 11 domain-joined systems. (Automated) | the registry check could not be read safely |
| 1.128 | WN11-CC-000080 Virtualization-based protection of code integrity must be enabled. (Automated) | the registry check could not be read safely |
| 1.129 | WN11-CC-000085 Early Launch Antimalware, Boot-Start Driver Initialization Policy must prevent boot drivers. (Automated) | the registry check could not be read safely |
| 1.134 | WN11-CC-000115 Systems must at least attempt device authentication using certificates. (Automated) | the registry check could not be read safely |
| 1.150 | WN11-CC-000205 Windows Telemetry must not be configured to Full. (Automated) | the benchmark allows several values or a choice |
| 1.151 | WN11-CC-000206 Windows Update must not obtain updates from other PCs on the internet. (Automated) | the benchmark allows several values or a choice |
| 1.152 | WN11-CC-000210 The Microsoft Defender SmartScreen for Explorer must be enabled. (Automated) | the benchmark allows several values or a choice |
| 1.153 | WN11-CC-000215 Explorer Data Execution Prevention must be enabled. (Automated) | the registry check could not be read safely |
| 1.154 | WN11-CC-000220 File Explorer heap termination on corruption must be disabled. (Automated) | the registry check could not be read safely |
| 1.155 | WN11-CC-000225 File Explorer shell protocol must run in protected mode. (Automated) | the registry check could not be read safely |
| 1.165 | WN11-CC-000300 Basic authentication for RSS feeds over HTTP must not be used. (Automated) | the registry check could not be read safely |
| 1.169 | WN11-CC-000320 Users must be notified if a web-based program attempts to install software. (Automated) | the registry check could not be read safely |
| 1.190 | WN11-SO-000010 The built-in guest account must be disabled. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.192 | WN11-SO-000020 The built-in administrator account must be renamed. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.193 | WN11-SO-000025 The built-in guest account must be renamed. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.200 | WN11-SO-000060 The system must be configured to require a strong session key. (Automated) | the benchmark allows several values or a choice |
| 1.202 | WN11-SO-000075 The required legal notice must be configured to display before console logon. (Automated) | the benchmark allows several values or a choice |
| 1.203 | WN11-SO-000080 The Windows message title for the legal notice must be configured. (Automated) | the benchmark allows several values or a choice |
| 1.204 | WN11-SO-000085 Caching of logon credentials must be limited. (Automated) | the benchmark allows several values or a choice |
| 1.205 | WN11-SO-000095 The Smart Card removal option must be configured to Force Logoff or Lock Workstation. (Automated) | the benchmark allows several values or a choice |
| 1.209 | WN11-SO-000140 Anonymous SID/Name translation must not be allowed. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.223 | WN11-SO-000230 The system must be configured to use FIPS-compliant algorithms for encryption, hashing, and signing. (Automated) | the benchmark allows several values or a choice |
| 1.226 | WN11-SO-000250 User Account Control must prompt administrators for consent on the secure desktop. (Automated) | the benchmark allows several values or a choice |
| 1.235 | WN11-UC-000020 Zone information must be preserved when saving attachments. (Automated) | the registry check could not be read safely |
| 1.236 | WN11-UR-000005 The "Access Credential Manager as a trusted caller" user right must not be assigned to any groups or accounts. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.237 | WN11-UR-000010 The "Access this computer from the network" user right must only be assigned to the Administrators and Remote Desktop Users groups. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.238 | WN11-UR-000015 The "Act as part of the operating system" user right must not be assigned to any groups or accounts. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.239 | WN11-UR-000025 The "Allow log on locally" user right must only be assigned to the Administrators and Users groups. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.240 | WN11-UR-000030 The "Back up files and directories" user right must only be assigned to the Administrators group. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.241 | WN11-UR-000035 The "Change the system time" user right must only be assigned to Administrators and Local Service. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.242 | WN11-UR-000040 The "Create a pagefile" user right must only be assigned to the Administrators group. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.243 | WN11-UR-000045 The "Create a token object" user right must not be assigned to any groups or accounts. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.244 | WN11-UR-000050 The "Create global objects" user right must only be assigned to Administrators, Service, Local Service, and Network Service. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.245 | WN11-UR-000055 The "Create permanent shared objects" user right must not be assigned to any groups or accounts. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.246 | WN11-UR-000060 The "Create symbolic links" user right must only be assigned to the Administrators group. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.247 | WN11-UR-000065 The "Debug programs" user right must only be assigned to the Administrators group. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.248 | WN11-UR-000070 The "Deny access to this computer from the network" user right on workstations must be configured to prevent access from highly privileged domain accounts and local accounts on domain systems and ... (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.249 | WN11-UR-000075 The "Deny log on as a batch job" user right on domain-joined workstations must be configured to prevent access from highly privileged domain accounts. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.250 | WN11-UR-000080 The "Deny log on as a service" user right on Windows 11 domain-joined workstations must be configured to prevent access from highly privileged domain accounts. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.251 | WN11-UR-000085 The "Deny log on locally" user right on workstations must be configured to prevent access from highly privileged domain accounts on domain systems and unauthenticated access on all systems. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.252 | WN11-UR-000090 The "Deny log on through Remote Desktop Services" user right on Windows 11 workstations must be configured to prevent access from highly privileged domain accounts and local accounts on domain ... (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.253 | WN11-UR-000095 The "Enable computer and user accounts to be trusted for delegation" user right must not be assigned to any groups or accounts. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.254 | WN11-UR-000100 The "Force shutdown from a remote system" user right must only be assigned to the Administrators group. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.255 | WN11-UR-000110 The "Impersonate a client after authentication" user right must only be assigned to Administrators, Service, Local Service, and Network Service. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.256 | WN11-UR-000120 The "Load and unload device drivers" user right must only be assigned to the Administrators group. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.257 | WN11-UR-000125 The "Lock pages in memory" user right must not be assigned to any groups or accounts. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.258 | WN11-UR-000130 The "Manage auditing and security log" user right must only be assigned to the Administrators group. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.259 | WN11-UR-000140 The "Modify firmware environment values" user right must only be assigned to the Administrators group. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.260 | WN11-UR-000145 The "Perform volume maintenance tasks" user right must only be assigned to the Administrators group. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.261 | WN11-UR-000150 The "Profile single process" user right must only be assigned to the Administrators group. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.262 | WN11-UR-000160 The "Restore files and directories" user right must only be assigned to the Administrators group. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.263 | WN11-UR-000165 The "Take ownership of files or other objects" user right must only be assigned to the Administrators group. (Automated) | not a registry setting: use Group Policy or Local Security Policy |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
