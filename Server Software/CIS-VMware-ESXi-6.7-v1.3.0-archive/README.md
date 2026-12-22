# CIS VMware ESXi 6.7 Benchmark v1.3.0 (archived)

Working files for the CIS VMware ESXi 6.7 Benchmark v1.3.0 (archived).

## Files

| File | What it is |
| --- | --- |
| `CIS_VMware_ESXi_6.7_Benchmark_v1.3.0_ARCHIVE.xlsx` | All 94 recommendations with their audit and remediation details |
| `CIS_VMware_ESXi_6.7_Benchmark_v1.3.0_ARCHIVE.json` | The same recommendations as JSON |
| `l1_vmware_esxi_6_7_v1.ps1` | PowerShell script: 40 settings to review first |
| `l2_vmware_esxi_6_7_v1.ps1` | PowerShell script: 28 settings to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 62 |
| L2 | 32 |

## Usage

```powershell
.\l1_vmware_esxi_6_7_v1.ps1 -Show                       # list the settings and their commands
.\l1_vmware_esxi_6_7_v1.ps1 -Apply -Only 1.2,1.3 -WhatIf   # preview
.\l1_vmware_esxi_6_7_v1.ps1 -Apply -Only 1.2,1.3
```

Every setting is marked **review**, so nothing runs by itself: read it, replace the example names and `<...>` values, and test it on a test system. There is no undo, so save the current configuration first.
68 of the 94 recommendations have commands. The others are done in a console or need a decision: see `remediation.md`.

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
