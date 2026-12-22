# CIS Microsoft IIS 8 Benchmark v1.5.0 (archived)

Working files for the CIS Microsoft IIS 8 Benchmark v1.5.0 (archived).

## Files

| File | What it is |
| --- | --- |
| `CIS_Microsoft_IIS_8_Benchmark_v1.5.0_ARCHIVE.xlsx` | All 55 recommendations with their audit and remediation details |
| `CIS_Microsoft_IIS_8_Benchmark_v1.5.0_ARCHIVE.json` | The same recommendations as JSON |
| `l1_iis_8_v1.ps1` | PowerShell script: 13 settings to review first |
| `l2_iis_8_v1.ps1` | PowerShell script: 7 settings to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 40 |
| L2 | 15 |

## Usage

```powershell
.\l1_iis_8_v1.ps1 -Show                       # list the settings and their commands
.\l1_iis_8_v1.ps1 -Apply -Only 1.2,1.3 -WhatIf   # preview
.\l1_iis_8_v1.ps1 -Apply -Only 1.2,1.3
```

Every setting is marked **review**, so nothing runs by itself: read it, replace the example names and `<...>` values, and test it on a test system. There is no undo, so save the current configuration first.
20 of the 55 recommendations have commands. The others are done in a console or need a decision: see `remediation.md`.

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
