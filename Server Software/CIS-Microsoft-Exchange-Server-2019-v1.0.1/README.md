# CIS Microsoft Exchange Server 2019 Benchmark v1.0.1

Working files for the CIS Microsoft Exchange Server 2019 Benchmark v1.0.1.

## Files

| File | What it is |
| --- | --- |
| `CIS_Microsoft_Exchange_Server_2019_Benchmark_v1.0.1.xlsx` | All 55 recommendations with their audit and remediation details |
| `CIS_Microsoft_Exchange_Server_2019_Benchmark_v1.0.1.json` | The same recommendations as JSON |
| `l1_exchange_server_2019_v1.ps1` | PowerShell script: 52 settings to review first |
| `l2_exchange_server_2019_v1.ps1` | PowerShell script: 3 settings to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 52 |
| L2 | 3 |

## Usage

```powershell
.\l1_exchange_server_2019_v1.ps1 -Show                       # list the settings and their commands
.\l1_exchange_server_2019_v1.ps1 -Apply -Only 1.1,1.2 -WhatIf   # preview
.\l1_exchange_server_2019_v1.ps1 -Apply -Only 1.1,1.2
```

Every setting is marked **review**, so nothing runs by itself: read it, replace the example names and `<...>` values, and test it on a test system. There is no undo, so save the current configuration first.
55 of the 55 recommendations have commands. The others are done in a console or need a decision: see `remediation.md`.

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
