# CIS Microsoft Windows Server 2012 non-R2 Benchmark v2.0.0 (archived) (archived)

Working files for the CIS Microsoft Windows Server 2012 non-R2 Benchmark v2.0.0 (archived) (archived).

## Files

| File | What it is |
| --- | --- |
| `CIS_Microsoft_Windows_Server_2012_non-R2_Benchmark_v2.0.0_ARCHIVE.xlsx` | All 312 recommendations with their audit and remediation details |
| `CIS_Microsoft_Windows_Server_2012_non-R2_Benchmark_v2.0.0_ARCHIVE.json` | The same recommendations as JSON |
| `l1_windows_server_2012_non_r2_v2.ps1` | PowerShell script with 68 recommendations |
| `l2_windows_server_2012_non_r2_v2.ps1` | PowerShell script with 1 recommendations |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 262 |
| L2 | 50 |

## Usage

The scripts set password and lockout policy, user rights and audit policy. The registry settings of this version are not included: see `remediation.md`.

```powershell
.\l1_windows_server_2012_non_r2_v2.ps1 -WhatIf   # preview
.\l1_windows_server_2012_non_r2_v2.ps1 -Audit    # compare with the benchmark, change nothing
.\l1_windows_server_2012_non_r2_v2.ps1           # apply
.\l1_windows_server_2012_non_r2_v2.ps1 -Undo .\l1_windows_server_2012_non_r2_v2-backup-DATE.json
```

These 4 can lock people out, so they run only when named with `-Only`:

| Number | Recommendation |
| --- | --- |
| 1.1.2 | Ensure 'Maximum password age' is set to '60 or fewer days, but not 0' (Scored) |
| 2.2.21 | Ensure 'Deny log on through Remote Desktop Services' to include 'Guests, Local account' (Scored) |
| 2.3.1.1 | Ensure 'Accounts: Administrator account status' is set to 'Disabled' (Scored) |
| 2.2.29 | Ensure 'Log on as a batch job' is set to 'Administrators' (DC Only) (Scored) |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
