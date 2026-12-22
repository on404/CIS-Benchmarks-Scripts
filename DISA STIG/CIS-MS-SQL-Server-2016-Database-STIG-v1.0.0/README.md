# CIS MS SQL Server 2016 Database STIG Benchmark v1.0.0

Working files for the CIS MS SQL Server 2016 Database STIG Benchmark v1.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_MS_SQL_Server_2016_Database_STIG_Benchmark_v1.0.0.xlsx` | All 28 recommendations with their audit and remediation details |
| `CIS_MS_SQL_Server_2016_Database_STIG_Benchmark_v1.0.0.json` | The same recommendations as JSON |
| `cat1_ms_sql_server_2016_database_stig_v1.sql` | SQL commands: 2 settings to review first |
| `cat2_ms_sql_server_2016_database_stig_v1.sql` | SQL commands: 11 settings to review first |
| `cat3_ms_sql_server_2016_database_stig_v1.sql` | SQL commands: 2 settings to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| CAT I | 5 |
| CAT II | 20 |
| CAT III | 3 |

## Usage

```bash
python3 ../../tools/cis_commands.py cat1_ms_sql_server_2016_database_stig_v1.sql                 # list the settings
python3 ../../tools/cis_commands.py cat1_ms_sql_server_2016_database_stig_v1.sql --only 1.1,1.26   # print the commands to paste
```

Every setting is marked **review**, so nothing runs by itself: read it, replace the example names and `<...>` values, and test it on a test system. There is no undo, so save the current configuration first.
15 of the 28 recommendations have commands. The others are done in a console or need a decision: see `remediation.md`.

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
