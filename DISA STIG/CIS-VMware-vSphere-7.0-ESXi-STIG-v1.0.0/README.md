# CIS VMware vSphere 7.0 ESXi STIG Benchmark v1.0.0

Working files for the CIS VMware vSphere 7.0 ESXi STIG Benchmark v1.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_VMware_vSphere_7.0_ESXi_STIG_Benchmark_v1.0.0.xlsx` | All 73 recommendations with their audit and remediation details |
| `CIS_VMware_vSphere_7.0_ESXi_STIG_Benchmark_v1.0.0.json` | The same recommendations as JSON |
| `cat1_vmware_vsphere_7_0_esxi_stig_v1.ps1` | PowerShell script: 3 settings to review first |
| `cat2_vmware_vsphere_7_0_esxi_stig_v1.ps1` | PowerShell script: 44 settings to review first |
| `cat3_vmware_vsphere_7_0_esxi_stig_v1.ps1` | PowerShell script: 2 settings to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| CAT I | 3 |
| CAT I CAT II | 1 |
| CAT II | 63 |
| CAT III | 6 |

## Usage

```powershell
.\cat1_vmware_vsphere_7_0_esxi_stig_v1.ps1 -Show                       # list the settings and their commands
.\cat1_vmware_vsphere_7_0_esxi_stig_v1.ps1 -Apply -Only 1.36,1.47 -WhatIf   # preview
.\cat1_vmware_vsphere_7_0_esxi_stig_v1.ps1 -Apply -Only 1.36,1.47
```

Every setting is marked **review**, so nothing runs by itself: read it, replace the example names and `<...>` values, and test it on a test system. There is no undo, so save the current configuration first.
49 of the 73 recommendations have commands. The others are done in a console or need a decision: see `remediation.md`.

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
