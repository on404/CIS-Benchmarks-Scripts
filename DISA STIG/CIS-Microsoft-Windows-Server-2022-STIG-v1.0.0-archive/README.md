# CIS Microsoft Windows Server 2022 STIG Benchmark v1.0.0 (archived)

Working files for the CIS Microsoft Windows Server 2022 STIG Benchmark v1.0.0 (archived).

## Files

| File | What it is |
| --- | --- |
| `CIS_Microsoft_Windows_Server_2022_STIG_Benchmark_v1.0.0_ARCHIVE.xlsx` | All 533 recommendations with their audit and remediation details |
| `CIS_Microsoft_Windows_Server_2022_STIG_Benchmark_v1.0.0_ARCHIVE.json` | The same recommendations as JSON |
| `l1_windows_server_2022_stig_v1.ps1` | PowerShell script with 91 recommendations |
| `l2_windows_server_2022_stig_v1.ps1` | PowerShell script with 2 recommendations |
| `stig_windows_server_2022_stig_v1.ps1` | PowerShell script with 11 recommendations |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 175 |
| L1 Domain Controller , L1 Member Server , STIG Domain Controller | 1 |
| L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server | 150 |
| L1 Domain Controller , L2 Member Server | 1 |
| L1 Domain Controller , STIG Domain Controller | 11 |
| L1 Member Server , STIG Domain Controller , STIG Member Server | 2 |
| L1 Member Server , STIG Member Server | 6 |
| L2 | 68 |
| L2 Domain Controller , L2 Member Server , STIG Domain Controller , STIG Member Server | 2 |
| L2 Member Server , STIG Member Server | 2 |
| NG | 6 |
| NG , STIG Domain Controller , STIG Member Server | 1 |
| NG , STIG Member Server | 1 |
| STIG Domain Controller | 30 |
| STIG Domain Controller , STIG Member Server | 70 |
| STIG Member Server | 7 |

## Usage

The scripts set password and lockout policy, user rights and audit policy. The registry settings of this version are not included: see `remediation.md`.

```powershell
.\l1_windows_server_2022_stig_v1.ps1 -WhatIf   # preview
.\l1_windows_server_2022_stig_v1.ps1 -Audit    # compare with the benchmark, change nothing
.\l1_windows_server_2022_stig_v1.ps1           # apply
.\l1_windows_server_2022_stig_v1.ps1 -Undo .\l1_windows_server_2022_stig_v1-backup-DATE.json
```

These 12 can lock people out, so they run only when named with `-Only`:

| Number | Recommendation |
| --- | --- |
| 1.1.2 | Ensure 'Maximum password age' is set to '365 or fewer days, but not 0' (Automated) |
| 1.2.4 | Ensure 'Allow Administrator account lockout' is set to 'Enabled' (Manual) |
| 2.2.2 | Ensure 'Access this computer from the network' is set to 'Administrators, Authenticated Users, ENTERPRISE DOMAIN CONTROLLERS' (DC only) (Automated) |
| 2.2.3 | Ensure 'Access this computer from the network' is set to 'Administrators, Authenticated Users' (MS only) (Automated) |
| 2.2.7 | Ensure 'Allow log on locally' is set to 'Administrators' (Automated) |
| 2.2.8 | Ensure 'Allow log on through Remote Desktop Services' is set to 'Administrators' (DC only) (Automated) |
| 2.2.9 | Ensure 'Allow log on through Remote Desktop Services' is set to 'Administrators, Remote Desktop Users' (MS only) (Automated) |
| 2.2.22 | Ensure 'Deny access to this computer from the network' to include 'Guests, Local account and member of Administrators group' (MS only) (Automated) |
| 2.2.33 | Ensure 'Deny log on through Remote Desktop Services' is set to 'Guests, Local account' (MS only) (Automated) |
| 2.2.46 | Ensure 'Log on as a batch job' is set to 'Administrators' (DC Only) (Automated) |
| 2.2.47 | Ensure 'Log on as a batch job' is set to 'Administrators' (DC Only) (Automated) |
| 1.1.3 | Ensure 'Maximum password age' is set to '60 or fewer days, but not 0' (STIG only) (Automated) |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
