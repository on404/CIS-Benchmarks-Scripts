# CIS VMware ESXi 5.5 Benchmark v1.2.0 (archived)

Working files for the CIS VMware ESXi 5.5 Benchmark v1.2.0 (archived).

## Files

| File | What it is |
| --- | --- |
| `CIS_VMware_ESXi_5.5_Benchmark_v1.2.0_ARCHIVE.xlsx` | All 87 recommendations with their audit and remediation details |
| `CIS_VMware_ESXi_5.5_Benchmark_v1.2.0_ARCHIVE.json` | The same recommendations as JSON |
| `l1_vmware_esxi_5_5_v1.ps1` | PowerShell script: 27 settings to review first |
| `l2_vmware_esxi_5_5_v1.ps1` | PowerShell script: 30 settings to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 53 |
| L2 | 34 |

## Usage

```powershell
.\l1_vmware_esxi_5_5_v1.ps1 -Show                       # list the settings and their commands
.\l1_vmware_esxi_5_5_v1.ps1 -Apply -Only 1.2,1.3 -WhatIf   # preview
.\l1_vmware_esxi_5_5_v1.ps1 -Apply -Only 1.2,1.3
```

Every setting is marked **review**, so nothing runs by itself: read it, replace the example names and `<...>` values, and test it on a test system. There is no undo, so save the current configuration first.
57 of the 87 recommendations have commands. The others are done in a console or need a decision: see `remediation.md`.

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
