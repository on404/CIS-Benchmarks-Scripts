# CIS FortiGate 7.4.x Benchmark v1.0.1

Working files for the CIS FortiGate 7.4.x Benchmark v1.0.1.

## Files

| File | What it is |
| --- | --- |
| `CIS_FortiGate_7.4.x_Benchmark_v1.0.1.xlsx` | All 64 recommendations with their audit and remediation details |
| `CIS_FortiGate_7.4.x_Benchmark_v1.0.1.json` | The same recommendations as JSON |
| `l1_fortigate_7_4_x_v1.cfg` | Device commands: 30 settings to review first |
| `l2_fortigate_7_4_x_v1.cfg` | Device commands: 15 settings to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 39 |
| L2 | 25 |

## Usage

```bash
python3 ../../tools/cis_commands.py l1_fortigate_7_4_x_v1.cfg                 # list the settings
python3 ../../tools/cis_commands.py l1_fortigate_7_4_x_v1.cfg --only 1.1,1.2   # print the commands to paste
```

Every setting is marked **review**, so nothing runs by itself: read it, replace the example names and `<...>` values, and test it on a test system. There is no undo, so save the current configuration first.
45 of the 64 recommendations have commands. The others are done in a console or need a decision: see `remediation.md`.

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
