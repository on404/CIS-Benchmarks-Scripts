# CIS Oracle Database 11g R2 Benchmark v2.2.0 (archived)

Working files for the CIS Oracle Database 11g R2 Benchmark v2.2.0 (archived).

## Files

| File | What it is |
| --- | --- |
| `CIS_Oracle_Database_11g_R2_Benchmark_v2.2.0_ARCHIVE.xlsx` | All 122 recommendations with their audit and remediation details |
| `CIS_Oracle_Database_11g_R2_Benchmark_v2.2.0_ARCHIVE.json` | The same recommendations as JSON |
| `l1_oracle_database_11g_r2_v2.sql` | SQL commands: 113 settings to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 122 |

## Usage

```bash
python3 ../../tools/cis_commands.py l1_oracle_database_11g_r2_v2.sql                 # list the settings
python3 ../../tools/cis_commands.py l1_oracle_database_11g_r2_v2.sql --only 2.2.1,2.2.2   # print the commands to paste
```

Every setting is marked **review**, so nothing runs by itself: read it, replace the example names and `<...>` values, and test it on a test system. There is no undo, so save the current configuration first.
113 of the 122 recommendations have commands. The others are done in a console or need a decision: see `remediation.md`.

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
