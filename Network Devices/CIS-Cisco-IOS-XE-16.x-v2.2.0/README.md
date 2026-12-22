# CIS Cisco IOS XE 16.x Benchmark v2.2.0

Working files for the CIS Cisco IOS XE 16.x Benchmark v2.2.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Cisco_IOS_XE_16.x_Benchmark_v2.2.0.xlsx` | All 85 recommendations with their audit and remediation details |
| `CIS_Cisco_IOS_XE_16.x_Benchmark_v2.2.0.json` | The same recommendations as JSON |
| `l1_cisco_ios_xe_16_x_v2.cfg` | Device commands: 53 settings to review first |
| `l2_cisco_ios_xe_16_x_v2.cfg` | Device commands: 30 settings to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 55 |
| L2 | 30 |

## Usage

```bash
python3 ../../tools/cis_commands.py l1_cisco_ios_xe_16_x_v2.cfg                 # list the settings
python3 ../../tools/cis_commands.py l1_cisco_ios_xe_16_x_v2.cfg --only 1.1.1,1.1.2   # print the commands to paste
```

Every setting is marked **review**, so nothing runs by itself: read it, replace the example names and `<...>` values, and test it on a test system. There is no undo, so save the current configuration first.
83 of the 85 recommendations have commands. The others are done in a console or need a decision: see `remediation.md`.

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
