# CIS Microsoft Windows Server 2025 STIG Benchmark v1.0.0

Working files for the CIS Microsoft Windows Server 2025 STIG Benchmark v1.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Microsoft_Windows_Server_2025_STIG_Benchmark_v1.0.0.xlsx` | All 291 recommendations with their audit and remediation details |
| `CIS_Microsoft_Windows_Server_2025_STIG_Benchmark_v1.0.0.json` | The same recommendations as JSON |
| `cat1_windows_server_2025_stig_v1.ps1` | PowerShell script with 10 recommendations |
| `cat2_windows_server_2025_stig_v1.ps1` | PowerShell script with 64 recommendations |
| `cat3_windows_server_2025_stig_v1.ps1` | PowerShell script with 5 recommendations |
| `remediation.md` | Remediation steps for every recommendation, also those the scripts leave out |

## Recommendations by level

| Level | Count |
| --- | --- |
| DC CAT I | 9 |
| DC CAT I MS CAT I | 20 |
| DC CAT II | 34 |
| DC CAT II MS CAT II | 202 |
| DC CAT III | 1 |
| DC CAT III MS CAT III | 11 |
| MS CAT I | 2 |
| MS CAT II | 12 |

## Features

- One script per level, applied through the registry
- Machine settings (HKLM) and settings for each loaded user profile (HKU)
- `-WhatIf` preview that changes nothing, and `-Only` to run settings by number

## Requirements

- Microsoft Windows Server 2025 STIG
- PowerShell 5.1 or higher
- Administrator rights

## Usage

Test on a virtual machine or take a backup first. Some settings can block remote access or sign-in.

```powershell
.\cat1_windows_server_2025_stig_v1.ps1 -WhatIf   # preview
.\cat1_windows_server_2025_stig_v1.ps1
.\cat1_windows_server_2025_stig_v1.ps1 -Audit   # compare with the benchmark, write a CSV report, change nothing
.\cat1_windows_server_2025_stig_v1.ps1 -Undo .\cat1_windows_server_2025_stig_v1-backup-DATE.json   # put back the old values
```

Each script holds only its own level.
Users who are signed out are not changed until the script runs while their profile is loaded.
Where CIS does not state the registry type, the script uses DWORD, the normal type for a number in Group Policy.
Where the benchmark accepts a range, a value already in the range is kept; otherwise the script sets the first value it names. The comment above each rule quotes the range.

## Not covered by the scripts (124)

Set these by hand or with Group Policy.

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.10 | WN25-00-000080 Windows Server 2025 must employ a deny-all, permit-by-exception policy to allow the execution of authorized software programs. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.46 | WN25-00-000440 The Windows Server 2025 time service must synchronize with an appropriate DoW time source. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.50 | WN25-AC-000010 Windows Server 2025 account lockout duration must be configured to 15 minutes or greater. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.51 | WN25-AC-000020 Windows Server 2025 must have the number of allowed bad logon attempts configured to three or less. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.52 | WN25-AC-000030 Windows Server 2025 must have the period of time before the bad logon counter is reset configured to 15 minutes or greater. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.53 | WN25-AC-000040 Windows Server 2025 password history must be configured to 24 passwords remembered. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.54 | WN25-AC-000050 Windows Server 2025 maximum password age must be configured to 60 days or less. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.55 | WN25-AC-000060 Windows Server 2025 minimum password age must be configured to at least one day. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.56 | WN25-AC-000080 Windows Server 2025 must have the built-in Windows password complexity policy enabled. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.57 | WN25-AC-000090 Windows Server 2025 reversible password encryption must be disabled. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.64 | WN25-AU-000070 Windows Server 2025 must be configured to audit Account Logon - Credential Validation successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.65 | WN25-AU-000080 Windows Server 2025 must be configured to audit Account Logon - Credential Validation failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.66 | WN25-AU-000090 Windows Server 2025 must be configured to audit Account Management - Other Account Management Events successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.67 | WN25-AU-000100 Windows Server 2025 must be configured to audit Account Management - Security Group Management successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.68 | WN25-AU-000110 Windows Server 2025 must be configured to audit Account Management - User Account Management successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.69 | WN25-AU-000120 Windows Server 2025 must be configured to audit Account Management - User Account Management failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.70 | WN25-AU-000130 Windows Server 2025 must be configured to audit Detailed Tracking - Plug and Play Events successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.71 | WN25-AU-000140 Windows Server 2025 must be configured to audit Detailed Tracking - Process Creation successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.72 | WN25-AU-000150 Windows Server 2025 must be configured to audit Logon/Logoff - Account Lockout successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.73 | WN25-AU-000160 Windows Server 2025 must be configured to audit Logon/Logoff - Account Lockout failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.74 | WN25-AU-000170 Windows Server 2025 must be configured to audit Logon/Logoff - Group Membership successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.75 | WN25-AU-000180 Windows Server 2025 must be configured to audit logoff successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.76 | WN25-AU-000190 Windows Server 2025 must be configured to audit logon successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.77 | WN25-AU-000200 Windows Server 2025 must be configured to audit logon failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.78 | WN25-AU-000210 Windows Server 2025 must be configured to audit Logon/Logoff - Special Logon successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.79 | WN25-AU-000220 Windows Server 2025 must be configured to audit Object Access - Other Object Access Events successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.80 | WN25-AU-000230 Windows Server 2025 must be configured to audit Object Access - Other Object Access Events failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.81 | WN25-AU-000240 Windows Server 2025 must be configured to audit Object Access - Removable Storage successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.82 | WN25-AU-000250 Windows Server 2025 must be configured to audit Object Access - Removable Storage failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.83 | WN25-AU-000260 Windows Server 2025 must be configured to audit Policy Change - Audit Policy Change successes. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.84 | WN25-AU-000270 Windows Server 2025 must be configured to audit Policy Change - Audit Policy Change failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.85 | WN25-AU-000280 Windows Server 2025 must be configured to audit Policy Change - Authentication Policy Change successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.86 | WN25-AU-000281 Windows Server 2025 must be configured to audit Policy Change - Authorization Policy Change successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.87 | WN25-AU-000300 Windows Server 2025 must be configured to audit Privilege Use - Sensitive Privilege Use successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.88 | WN25-AU-000310 Windows Server 2025 must be configured to audit Privilege Use - Sensitive Privilege Use failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.89 | WN25-AU-000320 Windows Server 2025 must be configured to audit System - IPsec Driver successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.90 | WN25-AU-000330 Windows Server 2025 must be configured to audit System - IPsec Driver failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.91 | WN25-AU-000340 Windows Server 2025 must be configured to audit System - Other System Events successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.92 | WN25-AU-000350 Windows Server 2025 must be configured to audit System - Other System Events failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.93 | WN25-AU-000360 Windows Server 2025 must be configured to audit System - Security State Change successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.94 | WN25-AU-000370 Windows Server 2025 must be configured to audit System - Security System Extension successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.95 | WN25-AU-000380 Windows Server 2025 must be configured to audit System - System Integrity successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.96 | WN25-AU-000390 Windows Server 2025 must be configured to audit System - System Integrity failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.97 | WN25-AU-000583 Windows Server 2025 must be configured to audit handle manipulation failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.98 | WN25-AU-000585 Windows Server 2025 must be configured to audit registry failures. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.99 | WN25-AU-000586 Windows Server 2025 must be configured to audit registry successes. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.100 | WN25-AU-000587 Windows Server 2025 must be configured to audit sensitive privilege use successes. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.101 | WN25-AU-000588 Windows Server 2025 must be configured to audit sensitive privilege use failures. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.106 | WN25-CC-000060 Windows Server 2025 must be configured to ignore NetBIOS name release requests except from WINS servers. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.108 | WN25-CC-000080 Windows Server 2025 hardened Universal Naming Convention (UNC) paths must be defined to require mutual authentication and integrity for at least the \\SYSVOL and \\NETLOGON shares. (Automated) | the registry check could not be read safely |
| 1.111 | WN25-CC-000110 Windows Server 2025 virtualization-based security must be enabled with the platform security level configured to Secure Boot or Secure Boot with DMA Protection. (Automated) | the registry check could not be read safely |
| 1.112 | WN25-CC-000130 Windows Server 2025 Early Launch Antimalware, Boot-Start Driver Initialization Policy must prevent boot drivers identified as bad. (Automated) | the Windows default is already right: only check that it was not changed |
| 1.122 | WN25-CC-000230 Windows Server 2025 AutoPlay must be disabled for all drives. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.124 | WN25-CC-000250 Windows Server 2025 Telemetry must be configured to limit diagnostic data sent to Microsoft. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.125 | WN25-CC-000260 Windows Server 2025 Windows Update must not obtain updates from other PCs on the internet. (Automated) | the benchmark allows several values or a choice |
| 1.127 | WN25-CC-000280 Windows Server 2025 Security event log size must be configured to a value that holds at least one week of audit records. (Automated) | the registry check could not be read safely |
| 1.130 | WN25-CC-000310 Windows Server 2025 Explorer Data Execution Prevention must be enabled. (Automated) | the Windows default is already right: only check that it was not changed |
| 1.131 | WN25-CC-000320 Windows Server 2025 Turning off File Explorer heap termination on corruption must be disabled. (Automated) | the Windows default is already right: only check that it was not changed |
| 1.132 | WN25-CC-000330 Windows Server 2025 File Explorer shell protocol must run in protected mode. (Automated) | the Windows default is already right: only check that it was not changed |
| 1.139 | WN25-CC-000400 Windows Server 2025 must disable Basic authentication for RSS feeds over HTTP. (Automated) | the Windows default is already right: only check that it was not changed |
| 1.143 | WN25-CC-000440 Windows Server 2025 users must be notified if a web-based program attempts to install software. (Automated) | the Windows default is already right: only check that it was not changed |
| 1.154 | WN25-DC-000020 Windows Server 2025 Kerberos user logon restrictions must be enforced. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.155 | WN25-DC-000030 Windows Server 2025 Kerberos service ticket maximum lifetime must be limited to 600 minutes or less. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.156 | WN25-DC-000040 Windows Server 2025 Kerberos user ticket lifetime must be limited to 10 hours or less. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.157 | WN25-DC-000050 Windows Server 2025 Kerberos policy user ticket renewal maximum lifetime must be limited to seven days or less. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.158 | WN25-DC-000060 Windows Server 2025 computer clock synchronization tolerance must be limited to five minutes or less. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.175 | WN25-DC-000230 Windows Server 2025 must be configured to audit Account Management - Computer Account Management successes. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.176 | WN25-DC-000240 Windows Server 2025 must be configured to audit DS Access - Directory Service Access successes. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.177 | WN25-DC-000250 Windows Server 2025 must be configured to audit DS Access - Directory Service Access failures. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.178 | WN25-DC-000260 Windows Server 2025 must be configured to audit DS Access - Directory Service Changes successes. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.179 | WN25-DC-000270 Windows Server 2025 must be configured to audit DS Access - Directory Service Changes failures. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.186 | WN25-DC-000340 The Windows Server 2025 "Access this computer from the network" user right must only be assigned to the Administrators, Authenticated Users, and Enterprise Domain Controllers groups on domain ... (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.187 | WN25-DC-000350 The Windows Server 2025 "Add workstations to domain" user right must only be assigned to the Administrators group on domain controllers. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.188 | WN25-DC-000360 The Windows Server 2025 "Allow log on through Remote Desktop Services" user right must only be assigned to the Administrators group on domain controllers. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.189 | WN25-DC-000370 The Windows Server 2025 "Deny access to this computer from the network" user right on domain controllers must be configured to prevent unauthenticated access. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.190 | WN25-DC-000380 The Windows Server 2025 "Deny log on as a batch job" user right on domain controllers must be configured to prevent unauthenticated access. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.191 | WN25-DC-000390 The Windows Server 2025 "Deny log on as a service" user right must be configured to include no accounts or groups (blank) on domain controllers. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.192 | WN25-DC-000400 The Windows Server 2025 "Deny log on locally" user right on domain controllers must be configured to prevent unauthenticated access. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.193 | WN25-DC-000406 Windows Server 2025 must be configured for name-based strong mappings for certificates. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.194 | WN25-DC-000410 The Windows Server 2025 "Deny log on through Remote Desktop Services" user right on domain controllers must be configured to prevent unauthenticated access. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.195 | WN25-DC-000420 The Windows Server 2025 "Enable computer and user accounts to be trusted for delegation" user right must only be assigned to the Administrators group on domain controllers. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.198 | WN25-MS-000020 Windows Server 2025 local administrator accounts must have their privileged token filtered to prevent elevated privileges from being used over the network on domain-joined member servers. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.200 | WN25-MS-000040 Windows Server 2025 must restrict unauthenticated Remote Procedure Call (RPC) clients from connecting to the RPC server on domain-joined member servers and stand-alone or nondomain-joined systems. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.201 | WN25-MS-000050 Windows Server 2025 must limit the caching of logon credentials to four or less on domain-joined member servers. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.203 | WN25-MS-000070 Windows Server 2025 "Access this computer from the network" user right must only be assigned to the Administrators and Authenticated Users groups on domain-joined member servers and stand-alone or ... (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.204 | WN25-MS-000080 The Windows Server 2025 "Deny access to this computer from the network" user right on domain-joined member servers must be configured to prevent access from highly privileged domain accounts and ... (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.205 | WN25-MS-000090 Windows Server 2025 Deny log on as a batch job user right on domain-joined member servers must be configured to prevent access from highly privileged domain accounts and from unauthenticated access ... (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.206 | WN25-MS-000100 The Windows Server 2025 "Deny log on as a service" user right on domain-joined member servers must be configured to prevent access from highly privileged domain accounts (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.207 | WN25-MS-000110 The Windows Server 2025 "Deny log on locally" user right on domain-joined member servers must be configured to prevent access from highly privileged domain accounts and from unauthenticated access on ... (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.208 | WN25-MS-000120 The Windows Server 2025 "Deny log on through Remote Desktop Services" user right on domain-joined member servers must be configured to prevent access from highly privileged domain accounts and all ... (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.209 | WN25-MS-000130 The Windows Server 2025 "Enable computer and user accounts to be trusted for delegation" user right must not be assigned to any groups or accounts on domain-joined member servers and stand-alone or ... (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.210 | WN25-MS-000140 Windows Server 2025 must be running Credential Guard on domain-joined member servers. (Automated) | the registry check could not be read safely |
| 1.225 | WN25-SO-000010 Windows Server 2025 must have the built-in guest account disabled. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.227 | WN25-SO-000030 The Windows Server 2025 built-in administrator account must be renamed. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.228 | WN25-SO-000040 The Windows Server 2025 built-in guest account must be renamed. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.237 | WN25-SO-000130 The Windows Server 2025 required legal notice must be configured to display before console logon. (Automated) | the benchmark allows several values or a choice |
| 1.238 | WN25-SO-000140 Windows Server 2025 title for legal banner dialog box must be configured with the appropriate text. (Automated) | the benchmark allows several values or a choice |
| 1.239 | WN25-SO-000150 The Windows Server 2025 Smart Card removal option must be configured to Force Logoff or Lock Workstation. (Automated) | the benchmark allows several values or a choice |
| 1.242 | WN25-SO-000180 Windows Server 2025 unencrypted passwords must not be sent to third-party Server Message Block (SMB) servers. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.245 | WN25-SO-000210 Windows Server 2025 must not allow anonymous SID/Name translation. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.263 | WN25-SO-000400 Windows Server 2025 User Account Control (UAC) must, at a minimum, prompt administrators for consent on the secure desktop. (Automated) | the benchmark allows several values or a choice |
| 1.269 | WN25-UC-000010 Windows Server 2025 must preserve zone information when saving attachments. (Automated) | the Windows default is already right: only check that it was not changed |
| 1.270 | WN25-UR-000010 The Windows Server 2025 "Access Credential Manager as a trusted caller" user right must not be assigned to any groups or accounts. (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 1.271 | WN25-UR-000020 The Windows Server 2025 "Act as part of the operating system" user right must not be assigned to any groups or accounts. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.272 | WN25-UR-000030 The Windows Server 2025 "Allow log on locally" user right must only be assigned to the Administrators group. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.273 | WN25-UR-000040 The Windows Server 2025 "Back up files and directories" user right must only be assigned to the Administrators group. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.274 | WN25-UR-000050 The Windows Server 2025 "Create a pagefile" user right must only be assigned to the Administrators group. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.275 | WN25-UR-000060 The Windows Server 2025 "Create a token object" user right must not be assigned to any groups or accounts. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.276 | WN25-UR-000070 The Windows Server 2025 "Create global objects" user right must only be assigned to Administrators, Service, Local Service, and Network Service. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.277 | WN25-UR-000080 The Windows Server 2025 "Create permanent shared objects" user right must not be assigned to any groups or accounts. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.278 | WN25-UR-000090 The Windows Server 2025 "Create symbolic links" user right must only be assigned to the Administrators group. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.279 | WN25-UR-000100 The Windows Server 2025 "Debug programs" user right must only be assigned to the Administrators group. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.280 | WN25-UR-000110 The Windows Server 2025 "Force shutdown from a remote system" user right must only be assigned to the Administrators group. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.281 | WN25-UR-000120 The Windows Server 2025 "Generate security audits" user right must only be assigned to Local Service and Network Service. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.282 | WN25-UR-000130 The Windows Server 2025 "Impersonate a client after authentication" user right must only be assigned to Administrators, Service, Local Service, and Network Service. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.283 | WN25-UR-000140 The Windows Server 2025 "Increase scheduling priority" user right must only be assigned to the Administrators group. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.284 | WN25-UR-000150 The Windows Server 2025 "Load and unload device drivers" user right must only be assigned to the Administrators group. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.285 | WN25-UR-000160 The Windows Server 2025 "Lock pages in memory" user right must not be assigned to any groups or accounts. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.286 | WN25-UR-000170 The Windows Server 2025 "Manage auditing and security log" user right must only be assigned to the Administrators group. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.287 | WN25-UR-000180 The Windows Server 2025 "Modify firmware environment values" user right must only be assigned to the Administrators group. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.288 | WN25-UR-000190 The Windows Server 2025 "Perform volume maintenance tasks" user right must only be assigned to the Administrators group. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.289 | WN25-UR-000200 The Windows Server 2025 "Profile single process" user right must only be assigned to the Administrators group. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.290 | WN25-UR-000210 The Windows Server 2025 "Restore files and directories" user right must only be assigned to the Administrators group. (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 1.291 | WN25-UR-000220 The Windows Server 2025 "Take ownership of files or other objects" user right must only be assigned to the Administrators group. (Manual) | not a registry setting: use Group Policy or Local Security Policy |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
