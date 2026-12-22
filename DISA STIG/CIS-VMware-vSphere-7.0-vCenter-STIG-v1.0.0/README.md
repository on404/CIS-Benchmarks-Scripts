# CIS VMware vSphere 7.0 vCenter STIG Benchmark v1.0.0

Working files for the CIS VMware vSphere 7.0 vCenter STIG Benchmark v1.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_VMware_vSphere_7.0_vCenter_STIG_Benchmark_v1.0.0.xlsx` | All 57 recommendations with their audit and remediation details |
| `CIS_VMware_vSphere_7.0_vCenter_STIG_Benchmark_v1.0.0.json` | The same recommendations as JSON |
| `cat2_vmware_vsphere_7_0_vcenter_stig_v1.ps1` | PowerShell script: 12 settings to review first |
| `cat3_vmware_vsphere_7_0_vcenter_stig_v1.ps1` | PowerShell script: 1 settings to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| CAT I | 2 |
| CAT II | 53 |
| CAT III | 2 |

## Usage

```powershell
.\cat2_vmware_vsphere_7_0_vcenter_stig_v1.ps1 -Show                       # list the settings and their commands
.\cat2_vmware_vsphere_7_0_vcenter_stig_v1.ps1 -Apply -Only 1.4,1.31 -WhatIf   # preview
.\cat2_vmware_vsphere_7_0_vcenter_stig_v1.ps1 -Apply -Only 1.4,1.31
```

Every setting is marked **review**, so nothing runs by itself: read it, replace the example names and `<...>` values, and test it on a test system. There is no undo, so save the current configuration first.
13 of the 57 recommendations have commands. The others are done in a console or need a decision: see `remediation.md`.

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
