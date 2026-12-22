# CIS Microsoft Windows 8.1 Workstation Benchmark v2.4.0 (archived)

Working files for the CIS Microsoft Windows 8.1 Workstation Benchmark v2.4.0 (archived).

## Files

| File | What it is |
| --- | --- |
| `CIS_Microsoft_Windows_8.1_Workstation_Benchmark_v2.4.0_ARCHIVE.xlsx` | All 432 recommendations with their audit and remediation details |
| `CIS_Microsoft_Windows_8.1_Workstation_Benchmark_v2.4.0_ARCHIVE.json` | The same recommendations as JSON |
| `l1_windows_8_1_workstation_v2.ps1` | PowerShell script with 74 recommendations |
| `l2_windows_8_1_workstation_v2.ps1` | PowerShell script with 1 recommendations |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 295 |
| L1+BL , L2+BL , BL | 65 |
| L2 | 72 |

## Usage

The scripts set password and lockout policy, user rights and audit policy. The registry settings of this version are not included: see `remediation.md`.

```powershell
.\l1_windows_8_1_workstation_v2.ps1 -WhatIf   # preview
.\l1_windows_8_1_workstation_v2.ps1 -Audit    # compare with the benchmark, change nothing
.\l1_windows_8_1_workstation_v2.ps1           # apply
.\l1_windows_8_1_workstation_v2.ps1 -Undo .\l1_windows_8_1_workstation_v2-backup-DATE.json
```

These 8 can lock people out, so they run only when named with `-Only`:

| Number | Recommendation |
| --- | --- |
| 1.1.2 | Ensure 'Maximum password age' is set to '60 or fewer days, but not 0' (Scored) |
| 2.2.2 | Ensure 'Access this computer from the network' is set to 'Administrators, Remote Desktop Users' (Scored) |
| 2.2.5 | Ensure 'Allow log on locally' is set to 'Administrators, Users' (Scored) |
| 2.2.6 | Ensure 'Allow log on through Remote Desktop Services' is set to 'Administrators, Remote Desktop Users' (Scored) |
| 2.2.16 | Ensure 'Deny access to this computer from the network' to include 'Guests, Local account' (Scored) |
| 2.2.20 | Ensure 'Deny log on through Remote Desktop Services' to include 'Guests, Local account' (Scored) |
| 2.3.1.1 | Ensure 'Accounts: Administrator account status' is set to 'Disabled' (Scored) |
| 2.2.28 | Ensure 'Log on as a batch job' is set to 'Administrators' (Scored) |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
