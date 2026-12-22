# CIS MS SQL Server 2016 Instance STIG Benchmark v1.0.0

Working files for the CIS MS SQL Server 2016 Instance STIG Benchmark v1.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_MS_SQL_Server_2016_Instance_STIG_Benchmark_v1.0.0.xlsx` | All 101 recommendations with their audit and remediation details |
| `CIS_MS_SQL_Server_2016_Instance_STIG_Benchmark_v1.0.0.json` | The same recommendations as JSON |
| `cat1_ms_sql_server_2016_instance_stig_v1.sql` | SQL commands: 4 settings to review first |
| `cat2_ms_sql_server_2016_instance_stig_v1.sql` | SQL commands: 37 settings to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| CAT I | 15 |
| CAT II | 84 |
| CAT III | 2 |

## Usage

```bash
python3 ../../tools/cis_commands.py cat1_ms_sql_server_2016_instance_stig_v1.sql                 # list the settings
python3 ../../tools/cis_commands.py cat1_ms_sql_server_2016_instance_stig_v1.sql --only 1.2,1.31   # print the commands to paste
```

Every setting is marked **review**, so nothing runs by itself: read it, replace the example names and `<...>` values, and test it on a test system. There is no undo, so save the current configuration first.
41 of the 101 recommendations have commands. The others are done in a console or need a decision: see `remediation.md`.

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
