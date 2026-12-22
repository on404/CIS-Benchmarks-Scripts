# CIS Microsoft Exchange 2019 Edge Server STIG Benchmark v1.0.0

Working files for the CIS Microsoft Exchange 2019 Edge Server STIG Benchmark v1.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Microsoft_Exchange_2019_Edge_Server_STIG_Benchmark_v1.0.0.xlsx` | All 68 recommendations with their audit and remediation details |
| `CIS_Microsoft_Exchange_2019_Edge_Server_STIG_Benchmark_v1.0.0.json` | The same recommendations as JSON |
| `cat1_exchange_2019_edge_server_stig_v1.ps1` | PowerShell script: 2 settings to review first |
| `cat2_exchange_2019_edge_server_stig_v1.ps1` | PowerShell script: 47 settings to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| CAT I | 3 |
| CAT II | 65 |

## Usage

```powershell
.\cat1_exchange_2019_edge_server_stig_v1.ps1 -Show                       # list the settings and their commands
.\cat1_exchange_2019_edge_server_stig_v1.ps1 -Apply -Only 1.65,1.66 -WhatIf   # preview
.\cat1_exchange_2019_edge_server_stig_v1.ps1 -Apply -Only 1.65,1.66
```

Every setting is marked **review**, so nothing runs by itself: read it, replace the example names and `<...>` values, and test it on a test system. There is no undo, so save the current configuration first.
49 of the 68 recommendations have commands. The others are done in a console or need a decision: see `remediation.md`.

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
