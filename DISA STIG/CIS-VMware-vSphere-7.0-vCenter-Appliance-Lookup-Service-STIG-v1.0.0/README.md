# CIS VMware vSphere 7.0 vCenter Appliance Lookup Service STIG Benchmark v1.0.0

Working files for the CIS VMware vSphere 7.0 vCenter Appliance Lookup Service STIG Benchmark v1.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_VMware_vSphere_7.0_vCenter_Appliance_Lookup_Service_STIG_Benchmark_v1.0.0.xlsx` | All 31 recommendations with their audit and remediation details |
| `CIS_VMware_vSphere_7.0_vCenter_Appliance_Lookup_Service_STIG_Benchmark_v1.0.0.json` | The same recommendations as JSON |
| `cat2_vmware_vsphere_7_0_vcenter_appliance_lookup_service_stig_v1.sh` | Shell script: 3 settings to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| CAT II | 31 |

## Usage

```bash
./cat2_vmware_vsphere_7_0_vcenter_appliance_lookup_service_stig_v1.sh --show                    # list the settings and their commands
sudo ./cat2_vmware_vsphere_7_0_vcenter_appliance_lookup_service_stig_v1.sh --apply --only 1.7   # run one setting
```

Every setting is marked **review**, so nothing runs by itself: read it, replace the example names and `<...>` values, and test it on a test system. There is no undo, so save the current configuration first.
3 of the 31 recommendations have commands. The others are done in a console or need a decision: see `remediation.md`.

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
