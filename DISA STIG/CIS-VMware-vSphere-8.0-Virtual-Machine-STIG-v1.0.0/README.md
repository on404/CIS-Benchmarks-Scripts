# CIS VMware vSphere 8.0 Virtual Machine STIG Benchmark v1.0.0

Working files for the CIS VMware vSphere 8.0 Virtual Machine STIG Benchmark v1.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_VMware_vSphere_8.0_Virtual_Machine_STIG_Benchmark_v1.0.0.xlsx` | All 25 recommendations with their audit and remediation details |
| `CIS_VMware_vSphere_8.0_Virtual_Machine_STIG_Benchmark_v1.0.0.json` | The same recommendations as JSON |
| `cat2_vmware_vsphere_8_0_virtual_machine_stig_v1.ps1` | PowerShell script: 16 settings to review first |
| `cat3_vmware_vsphere_8_0_virtual_machine_stig_v1.ps1` | PowerShell script: 8 settings to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| CAT II | 17 |
| CAT III | 8 |

## Usage

```powershell
.\cat2_vmware_vsphere_8_0_virtual_machine_stig_v1.ps1 -Show                       # list the settings and their commands
.\cat2_vmware_vsphere_8_0_virtual_machine_stig_v1.ps1 -Apply -Only 1.4,1.5 -WhatIf   # preview
.\cat2_vmware_vsphere_8_0_virtual_machine_stig_v1.ps1 -Apply -Only 1.4,1.5
```

Every setting is marked **review**, so nothing runs by itself: read it, replace the example names and `<...>` values, and test it on a test system. There is no undo, so save the current configuration first.
24 of the 25 recommendations have commands. The others are done in a console or need a decision: see `remediation.md`.

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
