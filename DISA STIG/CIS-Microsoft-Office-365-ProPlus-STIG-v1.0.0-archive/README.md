# CIS Microsoft Office 365 ProPlus STIG Benchmark v1.0.0 (archived)

Working files for the CIS Microsoft Office 365 ProPlus STIG Benchmark v1.0.0 (archived).

## Files

| File | What it is |
| --- | --- |
| `CIS_Microsoft_Office_365_ProPlus_STIG_Benchmark_v1.0.0_ARCHIVE.xlsx` | All 138 recommendations with their audit and remediation details |
| `CIS_Microsoft_Office_365_ProPlus_STIG_Benchmark_v1.0.0_ARCHIVE.json` | The same recommendations as JSON |
| `cat1_office_365_proplus_stig_v1.ps1` | PowerShell script with 1 recommendations |
| `cat2_office_365_proplus_stig_v1.ps1` | PowerShell script with 104 recommendations |
| `remediation.md` | Remediation steps for every recommendation, also those the scripts leave out |

## Recommendations by level

| Level | Count |
| --- | --- |
| CAT I | 1 |
| CAT II | 137 |

## Features

- One script per level, applied through the registry
- Machine settings (HKLM) and settings for each loaded user profile (HKU)
- `-WhatIf` preview that changes nothing, and `-Only` to run settings by number

## Requirements

- Microsoft Office 365 ProPlus STIG
- PowerShell 5.1 or higher
- Administrator rights

## Usage

Test on a virtual machine or take a backup first. Some settings can block remote access or sign-in.

```powershell
.\cat1_office_365_proplus_stig_v1.ps1 -WhatIf   # preview
.\cat1_office_365_proplus_stig_v1.ps1
.\cat1_office_365_proplus_stig_v1.ps1 -Audit   # compare with the benchmark, write a CSV report, change nothing
.\cat1_office_365_proplus_stig_v1.ps1 -Undo .\cat1_office_365_proplus_stig_v1-backup-DATE.json   # put back the old values
```

Each script holds only its own level.
Users who are signed out are not changed until the script runs while their profile is loaded.
Where CIS does not state the registry type, the script uses DWORD, the normal type for a number in Group Policy.
Where the benchmark accepts a range, a value already in the range is kept; otherwise the script sets the first value it names. The comment above each rule quotes the range.

## Not covered by the scripts (32)

Set these by hand or with Group Policy.

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.6 | O365-CO-000003 The Office client must be prevented from polling the SharePoint Server for published links. (Manual) | the registry value name could not be read |
| 1.7 | O365-CO-000004 Custom user interface (UI) code must be blocked from loading in all Office applications. (Manual) | the registry value name could not be read |
| 1.11 | O365-CO-000008 Office applications must be configured to specify encryption type in password-protected Office 97-2003 files. (Manual) | the registry value name could not be read |
| 1.12 | O365-CO-000009 Office applications must be configured to specify encryption type in password-protected Office Open XML files. (Manual) | the registry value name could not be read |
| 1.13 | O365-CO-000010 Users must be prevented from creating new trusted locations in the Trust Center. (Manual) | the registry value name could not be read |
| 1.16 | O365-CO-000014 Add-on Management must be enabled for all Office 365 ProPlus programs. (Manual) | the registry value name could not be read |
| 1.17 | O365-CO-000015 Consistent MIME handling must be enabled for all Office 365 ProPlus programs. (Manual) | the registry value name could not be read |
| 1.18 | O365-CO-000016 User name and password must be disabled in all Office programs. (Manual) | the registry value name could not be read |
| 1.19 | O365-CO-000017 The Information Bar must be enabled in all Office programs. (Manual) | the registry value name could not be read |
| 1.20 | O365-CO-000018 The Local Machine Zone Lockdown Security must be enabled in all Office programs. (Manual) | the registry value name could not be read |
| 1.21 | O365-CO-000019 The MIME Sniffing safety feature must be enabled in all Office programs. (Manual) | the registry value name could not be read |
| 1.22 | O365-CO-000021 Object Caching Protection must be enabled in all Office programs. (Manual) | the registry value name could not be read |
| 1.23 | O365-CO-000020 Navigate URL must be enabled in all Office programs. (Manual) | the registry value name could not be read |
| 1.24 | O365-CO-000022 Protection from zone elevation must be enabled in all Office programs. (Manual) | the registry value name could not be read |
| 1.25 | O365-CO-000023 ActiveX installation restriction must be enabled in all Office programs. (Manual) | the registry value name could not be read |
| 1.26 | O365-CO-000024 File Download Restriction must be enabled in all Office programs. (Manual) | the registry value name could not be read |
| 1.27 | O365-CO-000025 The Save from URL feature must be enabled in all Office programs. (Manual) | the registry value name could not be read |
| 1.28 | O365-CO-000026 Scripted Windows Security restrictions must be enabled in all Office programs. (Manual) | the registry value name could not be read |
| 1.29 | O365-CO-000027 Flash player activation must be disabled in all Office programs. (Manual) | the registry value name could not be read |
| 1.51 | O365-EX-000022 AutoRepublish warning alert in Excel must be enabled. (Manual) | the registry value name could not be read |
| 1.52 | O365-EX-000023 File extensions must be enabled to match file types in Excel. (Manual) | the registry value name could not be read |
| 1.55 | O365-EX-000026 WEBSERVICE Function Notification in Excel must be configured to disable all, with notifications. (Manual) | the registry value name could not be read |
| 1.62 | O365-EX-000033 Files failing file validation must be opened in Excel in Protected view mode and disallow edits. (Manual) | the registry value name could not be read |
| 1.66 | O365-OU-000001 The Exchange client authentication with Exchange servers must be enabled to use Kerberos Password Authentication. (Manual) | the registry value name could not be read |
| 1.76 | O365-OU-000011 The minimum encryption key length in Outlook must be at least 168. (Manual) | the registry value name could not be read |
| 1.82 | O365-OU-000017 Level 1 file attachments must be blocked from being delivered. (Manual) | the registry value name could not be read |
| 1.83 | O365-OU-000018 Level 2 file attachments must be blocked from being delivered. (Manual) | the registry value name could not be read |
| 1.98 | O365-PT-000002 The ability to run programs from PowerPoint must be disabled. (Manual) | the registry value name could not be read |
| 1.101 | O365-PT-000005 Encrypted macros in PowerPoint Open XML presentations must be scanned. (Manual) | the registry value name could not be read |
| 1.108 | O365-PT-000012 If file validation fails, files must be opened in Protected view in PowerPoint with ability to edit disabled. (Manual) | the registry value name could not be read |
| 1.121 | O365-WD-000002 In Word, encrypted macros must be scanned. (Manual) | the registry value name could not be read |
| 1.124 | O365-WD-000005 If file validation fails, files must be opened in Protected view in Word with ability to edit disabled. (Manual) | the registry value name could not be read |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
