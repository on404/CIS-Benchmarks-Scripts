# CIS Cisco ACI Layer 2 Switch STIG Benchmark v1.0.0

Working files for the CIS Cisco ACI Layer 2 Switch STIG Benchmark v1.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Cisco_ACI_Layer_2_Switch_STIG_Benchmark_v1.0.0.xlsx` | All 13 recommendations with their audit and remediation details |
| `CIS_Cisco_ACI_Layer_2_Switch_STIG_Benchmark_v1.0.0.json` | The same recommendations as JSON |
| `cat2_cisco_aci_layer_2_switch_stig_v1.cfg` | Device commands: 5 settings to review first |
| `cat3_cisco_aci_layer_2_switch_stig_v1.cfg` | Device commands: 1 settings to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| CAT I | 1 |
| CAT II | 10 |
| CAT III | 2 |

## Usage

```bash
python3 ../../tools/cis_commands.py cat2_cisco_aci_layer_2_switch_stig_v1.cfg                 # list the settings
python3 ../../tools/cis_commands.py cat2_cisco_aci_layer_2_switch_stig_v1.cfg --only 1.9,1.10   # print the commands to paste
```

Every setting is marked **review**, so nothing runs by itself: read it, replace the example names and `<...>` values, and test it on a test system. There is no undo, so save the current configuration first.
6 of the 13 recommendations have commands. The others are done in a console or need a decision: see `remediation.md`.

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
