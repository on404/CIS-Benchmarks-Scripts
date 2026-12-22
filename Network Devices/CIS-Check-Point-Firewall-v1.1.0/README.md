# CIS Check Point Firewall Benchmark v1.1.0

Working files for the CIS Check Point Firewall Benchmark v1.1.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Check_Point_Firewall_Benchmark_v1.1.0.xlsx` | All 60 recommendations with their audit and remediation details |
| `CIS_Check_Point_Firewall_Benchmark_v1.1.0.json` | The same recommendations as JSON |
| `l1_check_point_firewall_v1.cfg` | Device commands: 37 settings to review first |
| `l2_check_point_firewall_v1.cfg` | Device commands: 1 settings to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 42 |
| L2 | 18 |

## Usage

```bash
python3 ../../tools/cis_commands.py l1_check_point_firewall_v1.cfg                 # list the settings
python3 ../../tools/cis_commands.py l1_check_point_firewall_v1.cfg --only 1.1,1.2   # print the commands to paste
```

Every setting is marked **review**, so nothing runs by itself: read it, replace the example names and `<...>` values, and test it on a test system. There is no undo, so save the current configuration first.
38 of the 60 recommendations have commands. The others are done in a console or need a decision: see `remediation.md`.

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
