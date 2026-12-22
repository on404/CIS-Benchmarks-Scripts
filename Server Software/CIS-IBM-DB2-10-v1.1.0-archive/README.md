# CIS IBM DB2 10 Benchmark v1.1.0 (archived)

Working files for the CIS IBM DB2 10 Benchmark v1.1.0 (archived).

## Files

| File | What it is |
| --- | --- |
| `CIS_IBM_DB2_10_Benchmark_v1.1.0_ARCHIVE.xlsx` | All 110 recommendations with their audit and remediation details |
| `CIS_IBM_DB2_10_Benchmark_v1.1.0_ARCHIVE.json` | The same recommendations as JSON |
| `l1_ibm_db2_10_v1.sql` | SQL commands: 33 settings to review first |
| `l2_ibm_db2_10_v1.sql` | SQL commands: 3 settings to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 , L2 , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS | 1 |
| L1 Linux Host OS , L2 Linux Host OS | 1 |
| L1 RDBMS , L2 , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS | 8 |
| L1 RDBMS , L2 RDBMS , L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS | 64 |
| L1 Windows Host OS , L1 Linux Host OS , L2 Windows Host OS , L2 Linux Host OS | 1 |
| L1 Windows Host OS , L2 Windows Host OS | 2 |
| L1 Windows Host OS , L2 Windows Host OS , L1 Linux Host OS , L2 Linux Host OS | 16 |
| L2 | 17 |

## Usage

```bash
python3 ../../tools/cis_commands.py l1_ibm_db2_10_v1.sql                 # list the settings
python3 ../../tools/cis_commands.py l1_ibm_db2_10_v1.sql --only 6.1,6.2   # print the commands to paste
```

Every setting is marked **review**, so nothing runs by itself: read it, replace the example names and `<...>` values, and test it on a test system. There is no undo, so save the current configuration first.
36 of the 110 recommendations have commands. The others are done in a console or need a decision: see `remediation.md`.

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
