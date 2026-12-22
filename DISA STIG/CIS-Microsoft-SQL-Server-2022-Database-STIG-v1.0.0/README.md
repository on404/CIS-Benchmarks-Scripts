# CIS Microsoft SQL Server 2022 Database STIG Benchmark v1.0.0

Working files for the CIS Microsoft SQL Server 2022 Database STIG Benchmark v1.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Microsoft_SQL_Server_2022_Database_STIG_Benchmark_v1.0.0.xlsx` | All 22 recommendations with their audit and remediation details |
| `CIS_Microsoft_SQL_Server_2022_Database_STIG_Benchmark_v1.0.0.json` | The same recommendations as JSON |
| `cat1_sql_server_2022_database_stig_v1.sql` | SQL commands: 2 settings to review first |
| `cat2_sql_server_2022_database_stig_v1.sql` | SQL commands: 10 settings to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| CAT I | 4 |
| CAT II | 18 |

## Usage

```bash
python3 ../../tools/cis_commands.py cat1_sql_server_2022_database_stig_v1.sql                 # list the settings
python3 ../../tools/cis_commands.py cat1_sql_server_2022_database_stig_v1.sql --only 1.1,1.21   # print the commands to paste
```

Every setting is marked **review**, so nothing runs by itself: read it, replace the example names and `<...>` values, and test it on a test system. There is no undo, so save the current configuration first.
12 of the 22 recommendations have commands. The others are done in a console or need a decision: see `remediation.md`.

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
