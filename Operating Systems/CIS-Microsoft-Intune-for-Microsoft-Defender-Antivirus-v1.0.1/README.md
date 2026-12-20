# CIS Microsoft Intune for Microsoft Defender Antivirus Benchmark v1.0.1

Working files for the CIS Microsoft Intune for Microsoft Defender Antivirus Benchmark v1.0.1.

## Files

| File | What it is |
| --- | --- |
| `CIS_Microsoft_Intune_for_Microsoft_Defender_Antivirus_Benchmark_v1.0.1.xlsx` | All 55 recommendations with their audit and remediation details |
| `CIS_Microsoft_Intune_for_Microsoft_Defender_Antivirus_Benchmark_v1.0.1.json` | The same recommendations as JSON |
| `l1_intune_for_microsoft_defender_antivirus_v1.ps1` | PowerShell script with 1 recommendations |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 52 |
| L2 | 3 |

## Features

- One script per level, applied through the registry
- Machine settings (HKLM) and settings for each loaded user profile (HKU)
- `-WhatIf` preview that changes nothing

## Requirements

- Microsoft Intune for Microsoft Defender Antivirus
- PowerShell 5.1 or higher
- Administrator rights

## Usage

Test on a virtual machine or take a backup first. Some settings can block remote access or sign-in.

```powershell
.\l1_intune_for_microsoft_defender_antivirus_v1.ps1 -WhatIf   # preview
.\l1_intune_for_microsoft_defender_antivirus_v1.ps1
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
Users who are signed out are not changed until the script runs while their profile is loaded.
Where CIS does not state the registry type, the script uses DWORD, the normal type for a number in Group Policy.
Where the benchmark accepts a range, the script uses the first value it names; the comment above each rule quotes the range.

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
