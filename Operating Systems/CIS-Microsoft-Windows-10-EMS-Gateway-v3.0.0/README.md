# CIS Microsoft Windows 10 EMS Gateway Benchmark v3.0.0

Working files for the CIS Microsoft Windows 10 EMS Gateway Benchmark v3.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Microsoft_Windows_10_EMS_Gateway_Benchmark_v3.0.0.xlsx` | All 542 recommendations with their audit and remediation details |
| `CIS_Microsoft_Windows_10_EMS_Gateway_Benchmark_v3.0.0.json` | The same recommendations as JSON |
| `l1_windows_10_ems_gateway_v3.ps1` | PowerShell script with 514 recommendations |
| `remediation.md` | Remediation steps for every recommendation, also those the scripts leave out |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 542 |

## Features

- One script per level: registry settings, password and lockout policy, user rights and audit policy
- Machine settings (HKLM) and settings for each loaded user profile (HKU)
- `-WhatIf` preview that changes nothing, and `-Only` to run settings by number

## Requirements

- Microsoft Windows 10 EMS Gateway
- PowerShell 5.1 or higher
- Administrator rights

## Usage

Test on a virtual machine or take a backup first. Some settings can block remote access or sign-in.

```powershell
.\l1_windows_10_ems_gateway_v3.ps1 -WhatIf   # preview
.\l1_windows_10_ems_gateway_v3.ps1
.\l1_windows_10_ems_gateway_v3.ps1 -Audit   # compare with the benchmark, write a CSV report, change nothing
.\l1_windows_10_ems_gateway_v3.ps1 -Undo .\l1_windows_10_ems_gateway_v3-backup-DATE.json   # put back the old values
```

Each script holds only its own level.
Users who are signed out are not changed until the script runs while their profile is loaded.
Where CIS does not state the registry type, the script uses DWORD, the normal type for a number in Group Policy.
Where the benchmark accepts a range, a value already in the range is kept; otherwise the script sets the first value it names. The comment above each rule quotes the range.

## Review first (8)

These settings can lock people out or stop an account from working, so they run only when you name them:

```powershell
.\l1_windows_10_ems_gateway_v3.ps1 -Only 1.1.2,1.2.3
```

| Number | Recommendation |
| --- | --- |
| 1.1.2 | Ensure 'Maximum password age' is set to '365 or fewer days, but not 0' (Automated) |
| 1.2.3 | Ensure 'Allow Administrator account lockout' is set to 'Enabled' (Manual) |
| 2.2.2 | Ensure 'Access this computer from the network' is set to 'Administrators, Remote Desktop Users' (Automated) |
| 2.2.5 | Ensure 'Allow log on locally' is set to 'Administrators, Users' (Automated) |
| 2.2.6 | Ensure 'Allow log on through Remote Desktop Services' is set to 'Administrators, Remote Desktop Users' (Automated) |
| 2.2.16 | Ensure 'Deny access to this computer from the network' to include 'Guests, Local account' (Automated) |
| 2.2.20 | Ensure 'Deny log on through Remote Desktop Services' to include 'Guests, Local account' (Automated) |
| 2.2.28 | Ensure 'Log on as a batch job' is set to 'Administrators' (Automated) |

A user right is also left alone, with a warning, when the change would take it from a named user, a service or an app pool. Name the setting with `-Only` to go ahead.
On a domain controller the password and lockout settings are skipped: set those in the Default Domain Policy.

## Not covered by the scripts (17)

Set these by hand or with Group Policy.

| Number | Recommendation | Why |
| --- | --- | --- |
| 2.2.14 | Configure 'Create symbolic links' (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.2.29 | Configure 'Log on as a service' (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.3.1.4 | Configure 'Accounts: Rename administrator account' (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.3.1.5 | Configure 'Accounts: Rename guest account' (Automated) | not a registry setting: use Group Policy or Local Security Policy |
| 2.3.7.5 | Configure 'Interactive logon: Message text for users attempting to log on' (Automated) | your organization has to choose this value |
| 2.3.7.6 | Configure 'Interactive logon: Message title for users attempting to log on' (Automated) | your organization has to choose this value |
| 2.3.10.8 | Ensure 'Network access: Remotely accessible registry paths and sub-paths' is configured (Automated) | the benchmark lists registry paths but calls them a number (REG_DWORD) |
| 18.6.24.1.1 | Ensure 'Let Windows apps access cellular data' is set to 'Enabled: Force Deny' (Automated) | the benchmark does not state the value |
| 18.9.7.1.3 | Ensure 'Display a custom message when installation is prevented by a policy setting' is set to 'Enabled: <Text>' (Automated) | it needs your own text: set it with Group Policy |
| 18.9.7.1.4 | Ensure 'Display a custom message title when device installation is prevented by a policy setting' is set to 'Enabled: <Text>' (Automated) | it needs your own text: set it with Group Policy |
| 18.9.7.1.10 | Ensure 'Prevent installation of devices using drivers that match these device setup classes: Also apply to matching devices that are already installed.' is set to 'True' (checked) (Automated) | the benchmark does not state the value |
| 18.9.19.7 | Ensure 'Turn off background refresh of Group Policy' is set to 'Disabled' (Automated) | the benchmark asks for this value to be absent or to differ from something |
| 18.10.16.1 | Ensure 'Download Mode' is NOT set to 'Enabled: Internet' (Automated) | the benchmark asks for this value to be absent or to differ from something |
| 18.10.42.5.2 | Ensure 'Join Microsoft MAPS' is set to 'Disabled' (Automated) | the benchmark does not state the value |
| 20.2 | Ensure 'Event Logs are protected' (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 20.4 | Ensure 'Only Authorized Software is Installed' (Manual) | not a registry setting: use Group Policy or Local Security Policy |
| 20.12 | Ensure 'Unnecessary websites are blocked' (Manual) | the benchmark does not state the value |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
