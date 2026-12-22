# CIS Microsoft Exchange Server 2013 Benchmark v1.0.0 (archived) (archived)

Working files for the CIS Microsoft Exchange Server 2013 Benchmark v1.0.0 (archived) (archived).

## Files

| File | What it is |
| --- | --- |
| `CIS_Microsoft_Exchange_Server_2013_Benchmark_v1.0.0_ARCHIVE.xlsx` | All 50 recommendations with their audit and remediation details |
| `CIS_Microsoft_Exchange_Server_2013_Benchmark_v1.0.0_ARCHIVE.json` | The same recommendations as JSON |
| `l1_exchange_server_2013_v1.ps1` | PowerShell script: 47 settings to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 50 |

## Usage

```powershell
.\l1_exchange_server_2013_v1.ps1 -Show                       # list the settings and their commands
.\l1_exchange_server_2013_v1.ps1 -Apply -Only 1.1,1.2 -WhatIf   # preview
.\l1_exchange_server_2013_v1.ps1 -Apply -Only 1.1,1.2
```

Every setting is marked **review**, so nothing runs by itself: read it, replace the example names and `<...>` values, and test it on a test system. There is no undo, so save the current configuration first.
47 of the 50 recommendations have commands. The others are done in a console or need a decision: see `remediation.md`.

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
