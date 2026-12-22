# CIS IBM Db2 13 for z OS Benchmark v1.0.0

Working files for the CIS IBM Db2 13 for z OS Benchmark v1.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_IBM_Db2_13_for_z_OS_Benchmark_v1.0.0.xlsx` | All 78 recommendations with their audit and remediation details |
| `CIS_IBM_Db2_13_for_z_OS_Benchmark_v1.0.0.json` | The same recommendations as JSON |
| `l1_ibm_db2_13_for_z_os_v1.sql` | SQL commands: 38 settings to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 78 |

## Usage

```bash
python3 ../../tools/cis_commands.py l1_ibm_db2_13_for_z_os_v1.sql                 # list the settings
python3 ../../tools/cis_commands.py l1_ibm_db2_13_for_z_os_v1.sql --only 2.2.2,2.2.3   # print the commands to paste
```

Every setting is marked **review**, so nothing runs by itself: read it, replace the example names and `<...>` values, and test it on a test system. There is no undo, so save the current configuration first.
38 of the 78 recommendations have commands. The others are done in a console or need a decision: see `remediation.md`.

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
