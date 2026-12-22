# CIS Microsoft Exchange 2016 Edge Transport Server STIG Benchmark v1.0.0

Working files for the CIS Microsoft Exchange 2016 Edge Transport Server STIG Benchmark v1.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Microsoft_Exchange_2016_Edge_Transport_Server_STIG_Benchmark_v1.0.0.xlsx` | All 68 recommendations with their audit and remediation details |
| `CIS_Microsoft_Exchange_2016_Edge_Transport_Server_STIG_Benchmark_v1.0.0.json` | The same recommendations as JSON |
| `cat1_exchange_2016_edge_transport_server_stig_v1.ps1` | PowerShell script: 2 settings to review first |
| `cat2_exchange_2016_edge_transport_server_stig_v1.ps1` | PowerShell script: 36 settings to review first |
| `cat3_exchange_2016_edge_transport_server_stig_v1.ps1` | PowerShell script: 8 settings to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| CAT I | 4 |
| CAT II | 56 |
| CAT III | 8 |

## Usage

```powershell
.\cat1_exchange_2016_edge_transport_server_stig_v1.ps1 -Show                       # list the settings and their commands
.\cat1_exchange_2016_edge_transport_server_stig_v1.ps1 -Apply -Only 1.59,1.60 -WhatIf   # preview
.\cat1_exchange_2016_edge_transport_server_stig_v1.ps1 -Apply -Only 1.59,1.60
```

Every setting is marked **review**, so nothing runs by itself: read it, replace the example names and `<...>` values, and test it on a test system. There is no undo, so save the current configuration first.
46 of the 68 recommendations have commands. The others are done in a console or need a decision: see `remediation.md`.

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
