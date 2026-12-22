# CIS Microsoft Edge Benchmark v5.0.0 (archived)

Working files for the CIS Microsoft Edge Benchmark v5.0.0 (archived).

## Files

| File | What it is |
| --- | --- |
| `CIS_Microsoft_Edge_Benchmark_v5.0.0_ARCHIVE.xlsx` | All 147 recommendations with their audit and remediation details |
| `CIS_Microsoft_Edge_Benchmark_v5.0.0_ARCHIVE.json` | The same recommendations as JSON |
| `l1_edge_v5.ps1` | PowerShell script with 99 recommendations |
| `l2_edge_v5.ps1` | PowerShell script with 43 recommendations |
| `remediation.md` | Remediation steps for every recommendation, also those the scripts leave out |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 103 |
| L2 | 44 |

## Features

- One script per level, applied through the registry
- Machine settings (HKLM) and settings for each loaded user profile (HKU)
- `-WhatIf` preview that changes nothing, and `-Only` to run settings by number

## Requirements

- Microsoft Edge
- PowerShell 5.1 or higher
- Administrator rights

## Usage

Test on a virtual machine or take a backup first. Some settings can block remote access or sign-in.

```powershell
.\l1_edge_v5.ps1 -WhatIf   # preview
.\l1_edge_v5.ps1
.\l1_edge_v5.ps1 -Audit   # compare with the benchmark, write a CSV report, change nothing
.\l1_edge_v5.ps1 -Undo .\l1_edge_v5-backup-DATE.json   # put back the old values
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
Users who are signed out are not changed until the script runs while their profile is loaded.
Where CIS does not state the registry type, the script uses DWORD, the normal type for a number in Group Policy.
Where the benchmark accepts a range, a value already in the range is kept; otherwise the script sets the first value it names. The comment above each rule quotes the range.

## Not covered by the scripts (5)

Set these by hand or with Group Policy.

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.4.1 | Ensure 'Allow read access via the File System API on these sites' is set to 'Disabled' (Automated) | the benchmark does not state the value |
| 1.78 | Ensure 'Configure the list of names that will bypass the HSTS policy check' is set to 'Disabled' (Automated) | the benchmark does not state the value |
| 1.85 | Ensure 'Control where security restrictions on insecure origins apply' is set to 'Disabled' (Automated) | the benchmark does not state the value |
| 1.131 | Ensure 'Manage exposure of local IP addressess by WebRTC' is set to 'Disabled' (Automated) | the benchmark does not state the value |
| 3.3.1 | Ensure 'Auto-update check period override' is set to any value except '0' (Automated) | the value is not a plain number |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
