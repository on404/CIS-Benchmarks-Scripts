# CIS Microsoft Windows 10 Enterprise Benchmark v5.0.1

Working files for the CIS Microsoft Windows 10 Enterprise Benchmark v5.0.1.

## Files

| File | What it is |
| --- | --- |
| `CIS_Microsoft_Windows_10_Enterprise_Benchmark_v5.0.1.xlsx` | All 501 recommendations with their audit and remediation details |
| `CIS_Microsoft_Windows_10_Enterprise_Benchmark_v5.0.1.json` | The same recommendations as JSON |
| `l1_windows_10_enterprise_v5.ps1` | PowerShell script with 326 recommendations |
| `l2_windows_10_enterprise_v5.ps1` | PowerShell script with 102 recommendations |
| `bl_windows_10_enterprise_v5.ps1` | PowerShell script with 49 recommendations |
| `ng_windows_10_enterprise_v5.ps1` | PowerShell script with 13 recommendations |
| `remediation.md` | Remediation steps for every recommendation, also those the scripts leave out |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 337 |
| L1+BL , L2+BL , BL | 49 |
| L1+NG , L1+BL+NG , L2+NG , L2+BL+NG , NG | 12 |
| L1+NG , L2+NG , L1+BL+NG , L2+BL+NG , NG | 1 |
| L2 | 102 |

## Features

- One script per level: registry settings, password and lockout policy, user rights and audit policy
- Machine settings (HKLM) and settings for each loaded user profile (HKU)
- `-WhatIf` preview that changes nothing, and `-Only` to run settings by number

## Requirements

- Microsoft Windows 10 Enterprise
- PowerShell 5.1 or higher
- Administrator rights

## Usage

Test on a virtual machine or take a backup first. Some settings can block remote access or sign-in.

```powershell
.\l1_windows_10_enterprise_v5.ps1 -WhatIf   # preview
.\l1_windows_10_enterprise_v5.ps1
.\bl_windows_10_enterprise_v5.ps1 -Audit   # compare with the benchmark, write a CSV report, change nothing
.\bl_windows_10_enterprise_v5.ps1 -Undo .\bl_windows_10_enterprise_v5-backup-DATE.json   # put back the old values
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
Users who are signed out are not changed until the script runs while their profile is loaded.
Where CIS does not state the registry type, the script uses DWORD, the normal type for a number in Group Policy.
Where the benchmark accepts a range, a value already in the range is kept; otherwise the script sets the first value it names. The comment above each rule quotes the range.

## Review first (9)

These settings can lock people out or stop an account from working, so they run only when you name them:

```powershell
.\l1_windows_10_enterprise_v5.ps1 -Only 1.1.2,1.2.3
```

| Number | Recommendation |
| --- | --- |
| 1.1.2 | Ensure 'Maximum password age' is set to '365 or fewer days, but not 0' (Automated) |
| 1.2.3 | Ensure 'Allow Administrator account lockout' is set to 'Enabled' (Manual) |
| 2.2.2 | Ensure 'Access this computer from the network' is set to 'Administrators, Remote Desktop Users' (Automated) |
| 2.2.5 | Ensure 'Allow log on locally' is set to 'Administrators, Users' (Automated) |
| 2.2.6 | Ensure 'Allow log on through Remote Desktop Services' is set to 'Administrators, Remote Desktop Users' (Automated) |
| 2.2.15 | Ensure 'Deny access to this computer from the network' to include 'Guests, Local account' (Automated) |
| 2.2.19 | Ensure 'Deny log on through Remote Desktop Services' to include 'Guests, Local account' (Automated) |
| 2.2.27 | Ensure 'Log on as a batch job' is set to 'Administrators' (Automated) |
| 2.2.28 | Ensure 'Log on as a service' is set to 'No One' (Automated) |

A user right is also left alone, with a warning, when the change would take it from a named user, a service or an app pool. Name the setting with `-Only` to go ahead.
On a domain controller the password and lockout settings are skipped: set those in the Default Domain Policy.

## Not covered by the scripts (11)

Set these by hand or with Group Policy.

| Number | Recommendation | Why |
| --- | --- | --- |
| 2.3.1.4 | Configure 'Accounts: Rename administrator account' (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.3.1.5 | Configure 'Accounts: Rename guest account' (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.3.7.4 | Configure 'Interactive logon: Message text for users attempting to log on' (Automated) | your organization has to choose this value |
| 2.3.7.5 | Configure 'Interactive logon: Message title for users attempting to log on' (Automated) | your organization has to choose this value |
| 2.3.10.8 | Ensure 'Network access: Remotely accessible registry paths and sub-paths' is configured (Automated) | the benchmark lists registry paths but calls them a number (REG_DWORD) |
| 9.1.4 | Ensure 'Windows Firewall: Domain: Logging: Name' is configured (Automated) | your organization has to choose this value |
| 9.2.4 | Ensure 'Windows Firewall: Private: Logging: Name' is configured (Automated) | your organization has to choose this value |
| 9.3.6 | Ensure 'Windows Firewall: Public: Logging: Name' is configured (Automated) | your organization has to choose this value |
| 18.9.19.5 | Ensure 'Turn off background refresh of Group Policy' is set to 'Disabled' (Automated) | the benchmark asks for this value to be absent or to differ from something |
| 18.10.16.7 | Ensure 'Toggle user control over Insider builds' is set to 'Disabled' (Automated) | the benchmark does not state the value |
| 18.10.17.1 | Ensure 'Download Mode' is NOT set to 'Enabled: Internet' (Automated) | the benchmark asks for this value to be absent or to differ from something |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
