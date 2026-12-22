# CIS Microsoft SQL Server 2012 Database Engine Benchmark v1.0.0 (archived)

Working files for the CIS Microsoft SQL Server 2012 Database Engine Benchmark v1.0.0 (archived).

## Files

| File | What it is |
| --- | --- |
| `CIS_Microsoft_SQL_Server_2012_Database_Engine_Benchmark_v1.0.0_ARCHIVE.xlsx` | All 41 recommendations with their audit and remediation details |
| `CIS_Microsoft_SQL_Server_2012_Database_Engine_Benchmark_v1.0.0_ARCHIVE.json` | The same recommendations as JSON |
| `all_sql_server_2012_database_engine_v1.sql` | SQL commands: 1 settings to review first |
| `l1_sql_server_2012_database_engine_v1.sql` | SQL commands: 31 settings to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 40 |
| not stated | 1 |

## Usage

```bash
python3 ../../tools/cis_commands.py all_sql_server_2012_database_engine_v1.sql                 # list the settings
python3 ../../tools/cis_commands.py all_sql_server_2012_database_engine_v1.sql --only 5.2   # print the commands to paste
```

Every setting is marked **review**, so nothing runs by itself: read it, replace the example names and `<...>` values, and test it on a test system. There is no undo, so save the current configuration first.
32 of the 41 recommendations have commands. The others are done in a console or need a decision: see `remediation.md`.

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
