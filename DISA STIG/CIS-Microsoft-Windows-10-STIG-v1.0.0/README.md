# CIS Microsoft Windows 10 STIG Benchmark v1.0.0

Working files for the CIS Microsoft Windows 10 STIG Benchmark v1.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Microsoft_Windows_10_STIG_Benchmark_v1.0.0.xlsx` | All 261 recommendations with their audit and remediation details |
| `CIS_Microsoft_Windows_10_STIG_Benchmark_v1.0.0.json` | The same recommendations as JSON |
| `cat1_windows_10_stig_v1.ps1` | PowerShell script with 13 recommendations |
| `cat2_windows_10_stig_v1.ps1` | PowerShell script with 78 recommendations |
| `cat3_windows_10_stig_v1.ps1` | PowerShell script with 10 recommendations |
| `remediation.md` | Remediation steps for every recommendation, also those the scripts leave out |

## Recommendations by level

| Level | Count |
| --- | --- |
| CAT I | 29 |
| CAT II | 214 |
| CAT III | 18 |

## Features

- One script per level, applied through the registry
- Machine settings (HKLM) and settings for each loaded user profile (HKU)
- `-WhatIf` preview that changes nothing, and `-Only` to run settings by number

## Requirements

- Microsoft Windows 10 STIG
- PowerShell 5.1 or higher
- Administrator rights

## Usage

Test on a virtual machine or take a backup first. Some settings can block remote access or sign-in.

```powershell
.\cat1_windows_10_stig_v1.ps1 -WhatIf   # preview
.\cat1_windows_10_stig_v1.ps1
.\cat1_windows_10_stig_v1.ps1 -Audit   # compare with the benchmark, write a CSV report, change nothing
.\cat1_windows_10_stig_v1.ps1 -Undo .\cat1_windows_10_stig_v1-backup-DATE.json   # put back the old values
```

Each script holds only its own level.
Users who are signed out are not changed until the script runs while their profile is loaded.
Where CIS does not state the registry type, the script uses DWORD, the normal type for a number in Group Policy.
Where the benchmark accepts a range, a value already in the range is kept; otherwise the script sets the first value it names. The comment above each rule quotes the range.

## Not covered by the scripts (111)

Set these by hand or with Group Policy.

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.7 | WN10-00-000031 Windows 10 systems must use a BitLocker PIN for pre-boot authentication. (Manual) | the registry check could not be read safely |
| 1.8 | WN10-00-000032 Windows 10 systems must use a BitLocker PIN with a minimum length of six digits for pre-boot authentication. (Manual) | the benchmark allows several values or a choice |
| 1.9 | WN10-00-000035 The operating system must employ a deny-all, permit-by-exception policy to allow the execution of authorized software programs. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.24 | WN10-00-000107 Copilot in Windows must be disabled for Windows 10. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.30 | WN10-00-000140 Inbound exceptions to the firewall on Windows 10 domain workstations must only allow authorized remote management hosts. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.45 | WN10-AC-000005 Windows 10 account lockout duration must be configured to 15 minutes or greater. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.46 | WN10-AC-000010 The number of allowed bad logon attempts must be configured to 3 or less. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.47 | WN10-AC-000015 The period of time before the bad logon counter is reset must be configured to 15 minutes. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.48 | WN10-AC-000020 The password history must be configured to 24 passwords remembered. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.49 | WN10-AC-000025 The maximum password age must be configured to 60 days or less. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.50 | WN10-AC-000030 The minimum password age must be configured to at least 1 day. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.51 | WN10-AC-000035 Passwords must, at a minimum, be 14 characters. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.52 | WN10-AC-000040 The built-in Microsoft password complexity filter must be enabled. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.53 | WN10-AC-000045 Reversible password encryption must be disabled. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.54 | WN10-AU-000005 The system must be configured to audit Account Logon - Credential Validation failures. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.55 | WN10-AU-000010 The system must be configured to audit Account Logon - Credential Validation successes. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.56 | WN10-AU-000030 The system must be configured to audit Account Management - Security Group Management successes. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.57 | WN10-AU-000035 The system must be configured to audit Account Management - User Account Management failures. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.58 | WN10-AU-000040 The system must be configured to audit Account Management - User Account Management successes. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.59 | WN10-AU-000045 The system must be configured to audit Detailed Tracking - PNP Activity successes. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.60 | WN10-AU-000050 The system must be configured to audit Detailed Tracking - Process Creation successes. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.61 | WN10-AU-000054 The system must be configured to audit Logon/Logoff - Account Lockout failures. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.62 | WN10-AU-000060 The system must be configured to audit Logon/Logoff - Group Membership successes. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.63 | WN10-AU-000065 The system must be configured to audit Logon/Logoff - Logoff successes. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.64 | WN10-AU-000070 The system must be configured to audit Logon/Logoff - Logon failures. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.65 | WN10-AU-000075 The system must be configured to audit Logon/Logoff - Logon successes. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.66 | WN10-AU-000080 The system must be configured to audit Logon/Logoff - Special Logon successes. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.67 | WN10-AU-000081 Windows 10 must be configured to audit Object Access - File Share failures. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.68 | WN10-AU-000082 Windows 10 must be configured to audit Object Access - File Share successes. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.69 | WN10-AU-000083 Windows 10 must be configured to audit Object Access - Other Object Access Events successes. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.70 | WN10-AU-000084 Windows 10 must be configured to audit Object Access - Other Object Access Events failures. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.71 | WN10-AU-000085 The system must be configured to audit Object Access - Removable Storage failures. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.72 | WN10-AU-000090 The system must be configured to audit Object Access - Removable Storage successes. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.73 | WN10-AU-000100 The system must be configured to audit Policy Change - Audit Policy Change successes. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.74 | WN10-AU-000105 The system must be configured to audit Policy Change - Authentication Policy Change successes. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.75 | WN10-AU-000107 The system must be configured to audit Policy Change - Authorization Policy Change successes. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.76 | WN10-AU-000110 The system must be configured to audit Privilege Use - Sensitive Privilege Use failures. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.77 | WN10-AU-000115 The system must be configured to audit Privilege Use - Sensitive Privilege Use successes. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.78 | WN10-AU-000120 The system must be configured to audit System - IPSec Driver failures. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.79 | WN10-AU-000130 The system must be configured to audit System - Other System Events successes. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.80 | WN10-AU-000135 The system must be configured to audit System - Other System Events failures. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.81 | WN10-AU-000140 The system must be configured to audit System - Security State Change successes. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.82 | WN10-AU-000150 The system must be configured to audit System - Security System Extension successes. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.83 | WN10-AU-000155 The system must be configured to audit System - System Integrity failures. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.84 | WN10-AU-000160 The system must be configured to audit System - System Integrity successes. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.91 | WN10-AU-000555 Windows 10 must be configured to audit Other Policy Change Events Failures. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.92 | WN10-AU-000560 Windows 10 must be configured to audit other Logon/Logoff Events Successes. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.93 | WN10-AU-000565 Windows 10 must be configured to audit other Logon/Logoff Events Failures. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.94 | WN10-AU-000570 Windows 10 must be configured to audit Detailed File Share Failures. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.95 | WN10-AU-000580 Windows 10 must be configured to audit MPSSVC Rule-Level Policy Change Failures. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.96 | WN10-AU-000575 Windows 10 must be configured to audit MPSSVC Rule-Level Policy Change Successes. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.97 | WN10-AU-000585 Windows 10 must have command line process auditing events enabled for failures. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.107 | WN10-CC-000039 Run as different user must be removed from context menus. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.110 | WN10-CC-000050 Hardened UNC paths must be defined to require mutual authentication and integrity for at least the \\SYSVOL and \\NETLOGON shares. (Manual) | the registry check could not be read safely |
| 1.111 | WN10-CC-000052 Windows 10 must be configured to prioritize ECC Curves with longer key lengths first. (Manual) | the benchmark allows several values or a choice |
| 1.112 | WN10-CC-000055 Simultaneous connections to the internet or a Windows domain must be limited. (Manual) | the Windows default is already right: only check that it was not changed |
| 1.118 | WN10-CC-000070 Virtualization Based Security must be enabled on Windows 10 with the platform security level configured to Secure Boot or Secure Boot with DMA Protection. (Manual) | the registry check could not be read safely |
| 1.119 | WN10-CC-000075 Credential Guard must be running on Windows 10 domain-joined systems. (Manual) | the registry check could not be read safely |
| 1.120 | WN10-CC-000080 Virtualization-based protection of code integrity must be enabled. (Manual) | the registry check could not be read safely |
| 1.121 | WN10-CC-000085 Early Launch Antimalware, Boot-Start Driver Initialization Policy must prevent boot drivers. (Manual) | the registry check could not be read safely |
| 1.126 | WN10-CC-000115 Systems must at least attempt device authentication using certificates. (Manual) | the Windows default is already right: only check that it was not changed |
| 1.142 | WN10-CC-000205 Windows Telemetry must not be configured to Full. (Manual) | the benchmark allows several values or a choice |
| 1.143 | WN10-CC-000206 Windows Update must not obtain updates from other PCs on the internet. (Manual) | the benchmark allows several values or a choice |
| 1.144 | WN10-CC-000210 The Windows Defender SmartScreen for Explorer must be enabled. (Manual) | the benchmark allows several values or a choice |
| 1.145 | WN10-CC-000215 Explorer Data Execution Prevention must be enabled. (Manual) | the Windows default is already right: only check that it was not changed |
| 1.146 | WN10-CC-000220 Turning off File Explorer heap termination on corruption must be disabled. (Manual) | the Windows default is already right: only check that it was not changed |
| 1.147 | WN10-CC-000225 File Explorer shell protocol must run in protected mode. (Manual) | the Windows default is already right: only check that it was not changed |
| 1.151 | WN10-CC-000245 The password manager function in the Edge browser must be disabled. (Manual) | the registry path could not be read safely |
| 1.162 | WN10-CC-000300 Basic authentication for RSS feeds over HTTP must not be used. (Manual) | the Windows default is already right: only check that it was not changed |
| 1.166 | WN10-CC-000320 Users must be notified if a web-based program attempts to install software. (Manual) | the Windows default is already right: only check that it was not changed |
| 1.187 | WN10-SO-000005 The built-in administrator account must be disabled. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.188 | WN10-SO-000010 The built-in guest account must be disabled. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.190 | WN10-SO-000020 The built-in administrator account must be renamed. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.191 | WN10-SO-000025 The built-in guest account must be renamed. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.198 | WN10-SO-000060 The system must be configured to require a strong session key. (Manual) | the benchmark allows several values or a choice |
| 1.199 | WN10-SO-000075 The required legal notice must be configured to display before console logon. (Manual) | the benchmark allows several values or a choice |
| 1.201 | WN10-SO-000080 The Windows dialog box title for the legal banner must be configured. (Manual) | the benchmark allows several values or a choice |
| 1.202 | WN10-SO-000085 Caching of logon credentials must be limited. (Manual) | the benchmark allows several values or a choice |
| 1.203 | WN10-SO-000095 The Smart Card removal option must be configured to Force Logoff or Lock Workstation. (Manual) | the benchmark allows several values or a choice |
| 1.207 | WN10-SO-000140 Anonymous SID/Name translation must not be allowed. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.221 | WN10-SO-000230 The system must be configured to use FIPS-compliant algorithms for encryption, hashing, and signing. (Manual) | the benchmark allows several values or a choice |
| 1.224 | WN10-SO-000250 User Account Control must, at minimum, prompt administrators for consent on the secure desktop. (Manual) | the benchmark allows several values or a choice |
| 1.233 | WN10-UC-000020 Zone information must be preserved when saving attachments. (Manual) | the Windows default is already right: only check that it was not changed |
| 1.234 | WN10-UR-000005 The Access Credential Manager as a trusted caller user right must not be assigned to any groups or accounts. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.235 | WN10-UR-000010 The Access this computer from the network user right must only be assigned to the Administrators and Remote Desktop Users groups. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.236 | WN10-UR-000015 The Act as part of the operating system user right must not be assigned to any groups or accounts. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.237 | WN10-UR-000025 The Allow log on locally user right must only be assigned to the Administrators and Users groups. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.238 | WN10-UR-000030 The Back up files and directories user right must only be assigned to the Administrators group. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.239 | WN10-UR-000035 The Change the system time user right must only be assigned to Administrators and Local Service and NT SERVICE\autotimesvc. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.240 | WN10-UR-000040 The Create a pagefile user right must only be assigned to the Administrators group. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.241 | WN10-UR-000045 The Create a token object user right must not be assigned to any groups or accounts. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.242 | WN10-UR-000050 The Create global objects user right must only be assigned to Administrators, Service, Local Service, and Network Service. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.243 | WN10-UR-000055 The Create permanent shared objects user right must not be assigned to any groups or accounts. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.244 | WN10-UR-000060 The Create symbolic links user right must only be assigned to the Administrators group. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.245 | WN10-UR-000065 The Debug programs user right must only be assigned to the Administrators group. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.246 | WN10-UR-000070 The Deny access to this computer from the network user right on workstations must be configured to prevent access from highly privileged domain accounts and local accounts on domain systems and ... (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.247 | WN10-UR-000075 The "Deny log on as a batch job" user right on domain-joined workstations must be configured to prevent access from highly privileged domain accounts. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.248 | WN10-UR-000080 The Deny log on as a service user right on Windows 10 domain-joined workstations must be configured to prevent access from highly privileged domain accounts. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.249 | WN10-UR-000085 The Deny log on locally user right on workstations must be configured to prevent access from highly privileged domain accounts on domain systems and unauthenticated access on all systems. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.250 | WN10-UR-000090 The Deny log on through Remote Desktop Services user right on Windows 10 workstations must at a minimum be configured to prevent access from highly privileged domain accounts and local accounts on ... (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.251 | WN10-UR-000095 The Enable computer and user accounts to be trusted for delegation user right must not be assigned to any groups or accounts. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.252 | WN10-UR-000100 The Force shutdown from a remote system user right must only be assigned to the Administrators group. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.253 | WN10-UR-000110 The Impersonate a client after authentication user right must only be assigned to Administrators, Service, Local Service, and Network Service. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.254 | WN10-UR-000120 The Load and unload device drivers user right must only be assigned to the Administrators group. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.255 | WN10-UR-000125 The Lock pages in memory user right must not be assigned to any groups or accounts. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.256 | WN10-UR-000130 The Manage auditing and security log user right must only be assigned to the Administrators group. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.257 | WN10-UR-000140 The Modify firmware environment values user right must only be assigned to the Administrators group. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.258 | WN10-UR-000145 The Perform volume maintenance tasks user right must only be assigned to the Administrators group. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.259 | WN10-UR-000150 The Profile single process user right must only be assigned to the Administrators group. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.260 | WN10-UR-000160 The Restore files and directories user right must only be assigned to the Administrators group. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.261 | WN10-UR-000165 The Take ownership of files or other objects user right must only be assigned to the Administrators group. (Manual) | not a registry setting: use Group Policy or Local Security Policy |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
