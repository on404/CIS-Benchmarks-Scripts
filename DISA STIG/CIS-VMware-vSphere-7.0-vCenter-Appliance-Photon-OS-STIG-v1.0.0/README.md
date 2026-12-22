# CIS VMware vSphere 7.0 vCenter Appliance Photon OS STIG Benchmark v1.0.0

Working files for the CIS VMware vSphere 7.0 vCenter Appliance Photon OS STIG Benchmark v1.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_VMware_vSphere_7.0_vCenter_Appliance_Photon_OS_STIG_Benchmark_v1.0.0.xlsx` | All 113 recommendations with their audit and remediation details |
| `CIS_VMware_vSphere_7.0_vCenter_Appliance_Photon_OS_STIG_Benchmark_v1.0.0.json` | The same recommendations as JSON |
| `cat2_vmware_vsphere_7_0_vcenter_appliance_photon_os_stig_v1.sh` | Shell script: 40 settings to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| CAT I | 1 |
| CAT II | 110 |
| CAT III | 2 |

## Usage

```bash
./cat2_vmware_vsphere_7_0_vcenter_appliance_photon_os_stig_v1.sh --show                    # list the settings and their commands
sudo ./cat2_vmware_vsphere_7_0_vcenter_appliance_photon_os_stig_v1.sh --apply --only 1.4   # run one setting
```

Every setting is marked **review**, so nothing runs by itself: read it, replace the example names and `<...>` values, and test it on a test system. There is no undo, so save the current configuration first.
40 of the 113 recommendations have commands. The others are done in a console or need a decision: see `remediation.md`.

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
