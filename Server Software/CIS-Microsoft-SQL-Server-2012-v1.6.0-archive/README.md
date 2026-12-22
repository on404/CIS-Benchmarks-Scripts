# CIS Microsoft SQL Server 2012 Benchmark v1.6.0 (archived)

Working files for the CIS Microsoft SQL Server 2012 Benchmark v1.6.0 (archived).

## Files

| File | What it is |
| --- | --- |
| `CIS_Microsoft_SQL_Server_2012_Benchmark_v1.6.0_ARCHIVE.xlsx` | All 42 recommendations with their audit and remediation details |
| `CIS_Microsoft_SQL_Server_2012_Benchmark_v1.6.0_ARCHIVE.json` | The same recommendations as JSON |
| `l1_sql_server_2012_v1.sql` | SQL commands: 30 settings to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 42 |

## Usage

```bash
python3 ../../tools/cis_commands.py l1_sql_server_2012_v1.sql                 # list the settings
python3 ../../tools/cis_commands.py l1_sql_server_2012_v1.sql --only 2.1,2.2   # print the commands to paste
```

Every setting is marked **review**, so nothing runs by itself: read it, replace the example names and `<...>` values, and test it on a test system. There is no undo, so save the current configuration first.
30 of the 42 recommendations have commands. The others are done in a console or need a decision: see `remediation.md`.

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
