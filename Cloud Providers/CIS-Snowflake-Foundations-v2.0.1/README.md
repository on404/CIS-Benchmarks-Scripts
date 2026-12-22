# CIS Snowflake Foundations Benchmark v2.0.1

Working files for the CIS Snowflake Foundations Benchmark v2.0.1.

## Files

| File | What it is |
| --- | --- |
| `CIS_Snowflake_Foundations_Benchmark_v2.0.1.xlsx` | All 41 recommendations with their audit and remediation details |
| `CIS_Snowflake_Foundations_Benchmark_v2.0.1.json` | The same recommendations as JSON |
| `l1_snowflake_foundations_v2.sql` | SQL commands: 21 settings to review first |
| `l2_snowflake_foundations_v2.sql` | SQL commands: 6 settings to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 31 |
| L2 | 10 |

## Usage

```bash
python3 ../../tools/cis_commands.py l1_snowflake_foundations_v2.sql                 # list the settings
python3 ../../tools/cis_commands.py l1_snowflake_foundations_v2.sql --only 1.3,1.4   # print the commands to paste
```

Every setting is marked **review**, so nothing runs by itself: read it, replace the example names and `<...>` values, and test it on a test system. There is no undo, so save the current configuration first.
27 of the 41 recommendations have commands. The others are done in a console or need a decision: see `remediation.md`.

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
