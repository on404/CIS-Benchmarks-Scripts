# CIS Microsoft Windows Server 2022 Benchmark v5.1.0

Working files for the CIS Microsoft Windows Server 2022 Benchmark v5.1.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Microsoft_Windows_Server_2022_Benchmark_v5.1.0.xlsx` | All 408 recommendations with their audit and remediation details |
| `CIS_Microsoft_Windows_Server_2022_Benchmark_v5.1.0.json` | The same recommendations as JSON |
| `l1_windows_server_2022_v5.ps1` | PowerShell script with 316 recommendations |
| `l2_windows_server_2022_v5.ps1` | PowerShell script with 72 recommendations |
| `ng_windows_server_2022_v5.ps1` | PowerShell script with 7 recommendations |
| `remediation.md` | Remediation steps for every recommendation, also those the scripts leave out |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 327 |
| L2 | 73 |
| NG | 8 |

## Features

- One script per level: registry settings, password and lockout policy, user rights and audit policy
- Machine settings (HKLM) and settings for each loaded user profile (HKU)
- `-WhatIf` preview that changes nothing, and `-Only` to run settings by number

## Requirements

- Microsoft Windows Server 2022
- PowerShell 5.1 or higher
- Administrator rights

## Usage

Test on a virtual machine or take a backup first. Some settings can block remote access or sign-in.

```powershell
.\l1_windows_server_2022_v5.ps1 -WhatIf   # preview
.\l1_windows_server_2022_v5.ps1
.\l1_windows_server_2022_v5.ps1 -Audit   # compare with the benchmark, write a CSV report, change nothing
.\l1_windows_server_2022_v5.ps1 -Undo .\l1_windows_server_2022_v5-backup-DATE.json   # put back the old values
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
Users who are signed out are not changed until the script runs while their profile is loaded.
Where CIS does not state the registry type, the script uses DWORD, the normal type for a number in Group Policy.
Where the benchmark accepts a range, a value already in the range is kept; otherwise the script sets the first value it names. The comment above each rule quotes the range.

## Review first (11)

These settings can lock people out or stop an account from working, so they run only when you name them:

```powershell
.\l1_windows_server_2022_v5.ps1 -Only 1.1.2,1.2.3
```

| Number | Recommendation |
| --- | --- |
| 1.1.2 | Ensure 'Maximum password age' is set to '365 or fewer days, but not 0' (Automated) |
| 1.2.3 | Ensure 'Allow Administrator account lockout' is set to 'Enabled' (MS only) (Manual) |
| 2.2.2 | Ensure 'Access this computer from the network' is set to 'Administrators, Authenticated Users, ENTERPRISE DOMAIN CONTROLLERS' (DC only) (Automated) |
| 2.2.3 | Ensure 'Access this computer from the network' is set to 'Administrators, Authenticated Users' (MS only) (Automated) |
| 2.2.7 | Ensure 'Allow log on locally' is set to 'Administrators, ENTERPRISE DOMAIN CONTROLLERS' (DC only) (Automated) |
| 2.2.8 | Ensure 'Allow log on locally' is set to 'Administrators' (MS only) (Automated) |
| 2.2.9 | Ensure 'Allow log on through Remote Desktop Services' is set to 'Administrators' (DC only) (Automated) |
| 2.2.10 | Ensure 'Allow log on through Remote Desktop Services' is set to 'Administrators, Remote Desktop Users' (MS only) (Automated) |
| 2.2.21 | Ensure 'Deny access to this computer from the network' to include 'Guests, Local account and member of Administrators group' (MS only) (Automated) |
| 2.2.26 | Ensure 'Deny log on through Remote Desktop Services' is set to 'Guests, Local account' (MS only) (Automated) |
| 2.2.36 | Ensure 'Log on as a batch job' is set to 'Administrators' (DC Only) (Automated) |

A user right is also left alone, with a warning, when the change would take it from a named user, a service or an app pool. Name the setting with `-Only` to go ahead.
On a domain controller the password and lockout settings are skipped: set those in the Default Domain Policy.

## Not covered by the scripts (13)

Set these by hand or with Group Policy.

| Number | Recommendation | Why |
| --- | --- | --- |
| 2.2.18 | Ensure 'Create symbolic links' is set to 'Administrators, NT VIRTUAL MACHINE\Virtual Machines' (MS only) (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.3.1.3 | Configure 'Accounts: Rename administrator account' (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.3.1.4 | Configure 'Accounts: Rename guest account' (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.3.7.4 | Configure 'Interactive logon: Message text for users attempting to log on' (Automated) | your organization has to choose this value |
| 2.3.7.5 | Configure 'Interactive logon: Message title for users attempting to log on' (Automated) | your organization has to choose this value |
| 2.3.7.6 | Ensure 'Interactive logon: Number of previous logons to cache (in case domain controller is not available)' is set to '4 or fewer logon(s)' (MS only) (Automated) | the benchmark does not state the value |
| 9.1.4 | Ensure 'Windows Firewall: Domain: Logging: Name' is configured (Automated) | your organization has to choose this value |
| 9.2.4 | Ensure 'Windows Firewall: Private: Logging: Name' is configured (Automated) | your organization has to choose this value |
| 9.3.6 | Ensure 'Windows Firewall: Public: Logging: Name' is configured (Automated) | your organization has to choose this value |
| 18.9.5.2 | Ensure 'Turn On Virtualization Based Security: Select Platform Security Level' is set to 'Secure Boot' or higher (Automated) | the value is not a plain number |
| 18.9.19.5 | Ensure 'Turn off background refresh of Group Policy' is set to 'Disabled' (Automated) | the value is text or a choice: set it with Group Policy |
| 18.10.14.1 | Ensure 'Require pin for pairing' is set to 'Enabled: First Time' OR 'Enabled: Always' (Automated) | the value is not a plain number |
| 19.7.8.5 | Ensure 'Turn off Spotlight collection on Desktop' is set to 'Enabled' (Automated) | the benchmark does not state the value |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
