# CIS Fortigate 7.0.x Benchmark v1.2.0 (archived)

Working files for the CIS Fortigate 7.0.x Benchmark v1.2.0 (archived).

## Files

| File | What it is |
| --- | --- |
| `CIS_FortiGate_7.0.x_Benchmark_v1.2.0_ARCHIVE.xlsx` | All 53 recommendations with their audit and remediation details |
| `CIS_FortiGate_7.0.x_Benchmark_v1.2.0_ARCHIVE.json` | The same recommendations as JSON |
| `l1_fortigate_7_0_x_v1.cfg` | Device commands: 22 settings to review first |
| `l2_fortigate_7_0_x_v1.cfg` | Device commands: 14 settings to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 30 |
| L2 | 23 |

## Usage

```bash
python3 ../../tools/cis_commands.py l1_fortigate_7_0_x_v1.cfg                 # list the settings
python3 ../../tools/cis_commands.py l1_fortigate_7_0_x_v1.cfg --only 1.1,1.2   # print the commands to paste
```

Every setting is marked **review**, so nothing runs by itself: read it, replace the example names and `<...>` values, and test it on a test system. There is no undo, so save the current configuration first.
36 of the 53 recommendations have commands. The others are done in a console or need a decision: see `remediation.md`.

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
