# CIS Microsoft 365 Foundations Benchmark v8.0.0

Working files for the CIS Microsoft 365 Foundations Benchmark v8.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Microsoft_365_Foundations_Benchmark_v8.0.0.xlsx` | All 167 recommendations with their audit and remediation details |
| `CIS_Microsoft_365_Foundations_Benchmark_v8.0.0.json` | The same recommendations as JSON |
| `l1_365_foundations_v8.ps1` | PowerShell script: 49 settings to review first |
| `l2_365_foundations_v8.ps1` | PowerShell script: 29 settings to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 117 |
| L2 | 50 |

## Usage

```powershell
.\l1_365_foundations_v8.ps1 -Show                       # list the settings and their commands
.\l1_365_foundations_v8.ps1 -Apply -Only 1.2.2,1.3.1 -WhatIf   # preview
.\l1_365_foundations_v8.ps1 -Apply -Only 1.2.2,1.3.1
```

Every setting is marked **review**, so nothing runs by itself: read it, replace the example names and `<...>` values, and test it on a test system. There is no undo, so save the current configuration first.
78 of the 167 recommendations have commands. The others are done in a console or need a decision: see `remediation.md`.

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
