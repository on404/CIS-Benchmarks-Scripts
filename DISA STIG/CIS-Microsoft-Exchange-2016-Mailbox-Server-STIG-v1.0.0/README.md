# CIS Microsoft Exchange 2016 Mailbox Server STIG Benchmark v1.0.0

Working files for the CIS Microsoft Exchange 2016 Mailbox Server STIG Benchmark v1.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Microsoft_Exchange_2016_Mailbox_Server_STIG_Benchmark_v1.0.0.xlsx` | All 62 recommendations with their audit and remediation details |
| `CIS_Microsoft_Exchange_2016_Mailbox_Server_STIG_Benchmark_v1.0.0.json` | The same recommendations as JSON |
| `cat2_exchange_2016_mailbox_server_stig_v1.ps1` | PowerShell script: 25 settings to review first |
| `cat3_exchange_2016_mailbox_server_stig_v1.ps1` | PowerShell script: 16 settings to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| CAT I | 1 |
| CAT II | 45 |
| CAT III | 16 |

## Usage

```powershell
.\cat2_exchange_2016_mailbox_server_stig_v1.ps1 -Show                       # list the settings and their commands
.\cat2_exchange_2016_mailbox_server_stig_v1.ps1 -Apply -Only 1.1,1.3 -WhatIf   # preview
.\cat2_exchange_2016_mailbox_server_stig_v1.ps1 -Apply -Only 1.1,1.3
```

Every setting is marked **review**, so nothing runs by itself: read it, replace the example names and `<...>` values, and test it on a test system. There is no undo, so save the current configuration first.
41 of the 62 recommendations have commands. The others are done in a console or need a decision: see `remediation.md`.

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
