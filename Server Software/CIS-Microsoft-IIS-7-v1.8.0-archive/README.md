# CIS Microsoft IIS 7 Benchmark v1.8.0 (archived)

Working files for the CIS Microsoft IIS 7 Benchmark v1.8.0 (archived).

## Files

| File | What it is |
| --- | --- |
| `CIS_Microsoft_IIS_7_Benchmark_v1.8.0_ARCHIVE.xlsx` | All 54 recommendations with their audit and remediation details |
| `CIS_Microsoft_IIS_7_Benchmark_v1.8.0_ARCHIVE.json` | The same recommendations as JSON |
| `all_iis_7_v1.ps1` | PowerShell script: 1 settings to review first |
| `l1_iis_7_v1.ps1` | PowerShell script: 13 settings to review first |
| `l2_iis_7_v1.ps1` | PowerShell script: 6 settings to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| Base Profile | 1 |
| Base Profile , L1 IIS 7.0 , L1 IIS 7.5 | 1 |
| L1 | 39 |
| L2 | 13 |

## Usage

```powershell
.\all_iis_7_v1.ps1 -Show                       # list the settings and their commands
.\all_iis_7_v1.ps1 -Apply -Only 7.1 -WhatIf   # preview
.\all_iis_7_v1.ps1 -Apply -Only 7.1
```

Every setting is marked **review**, so nothing runs by itself: read it, replace the example names and `<...>` values, and test it on a test system. There is no undo, so save the current configuration first.
20 of the 54 recommendations have commands. The others are done in a console or need a decision: see `remediation.md`.

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
