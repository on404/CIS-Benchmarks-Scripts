# CIS VMware vSphere 8.0 vCenter Appliance Photon OS 4.0 STIG Benchmark v1.0.0

Working files for the CIS VMware vSphere 8.0 vCenter Appliance Photon OS 4.0 STIG Benchmark v1.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_VMware_vSphere_8.0_vCenter_Appliance_Photon_OS_4.0_STIG_Benchmark_v1.0.0.xlsx` | All 106 recommendations with their audit and remediation details |
| `CIS_VMware_vSphere_8.0_vCenter_Appliance_Photon_OS_4.0_STIG_Benchmark_v1.0.0.json` | The same recommendations as JSON |
| `cat1_vmware_vsphere_8_0_vcenter_appliance_photon_os_4_0_stig_v1.sh` | Shell script: 2 settings to review first |
| `cat2_vmware_vsphere_8_0_vcenter_appliance_photon_os_4_0_stig_v1.sh` | Shell script: 11 settings to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| CAT I | 13 |
| CAT II | 90 |
| CAT III | 3 |

## Usage

```bash
./cat1_vmware_vsphere_8_0_vcenter_appliance_photon_os_4_0_stig_v1.sh --show                    # list the settings and their commands
sudo ./cat1_vmware_vsphere_8_0_vcenter_appliance_photon_os_4_0_stig_v1.sh --apply --only 1.6   # run one setting
```

Every setting is marked **review**, so nothing runs by itself: read it, replace the example names and `<...>` values, and test it on a test system. There is no undo, so save the current configuration first.
13 of the 106 recommendations have commands. The others are done in a console or need a decision: see `remediation.md`.

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
