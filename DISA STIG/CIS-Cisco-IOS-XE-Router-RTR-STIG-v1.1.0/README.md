# CIS Cisco IOS XE Router RTR STIG Benchmark v1.1.0

Working files for the CIS Cisco IOS XE Router RTR STIG Benchmark v1.1.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Cisco_IOS_XE_Router_RTR_STIG_Benchmark_v1.1.0.xlsx` | All 97 recommendations with their audit and remediation details |
| `CIS_Cisco_IOS_XE_Router_RTR_STIG_Benchmark_v1.1.0.json` | The same recommendations as JSON |
| `cat1_cisco_ios_xe_router_rtr_stig_v1.cfg` | Device commands: 9 settings to review first |
| `cat2_cisco_ios_xe_router_rtr_stig_v1.cfg` | Device commands: 56 settings to review first |
| `cat3_cisco_ios_xe_router_rtr_stig_v1.cfg` | Device commands: 28 settings to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| CAT I | 10 |
| CAT II | 58 |
| CAT III | 29 |

## Usage

```bash
python3 ../../tools/cis_commands.py cat1_cisco_ios_xe_router_rtr_stig_v1.cfg                 # list the settings
python3 ../../tools/cis_commands.py cat1_cisco_ios_xe_router_rtr_stig_v1.cfg --only 1.5,1.18   # print the commands to paste
```

Every setting is marked **review**, so nothing runs by itself: read it, replace the example names and `<...>` values, and test it on a test system. There is no undo, so save the current configuration first.
93 of the 97 recommendations have commands. The others are done in a console or need a decision: see `remediation.md`.

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
