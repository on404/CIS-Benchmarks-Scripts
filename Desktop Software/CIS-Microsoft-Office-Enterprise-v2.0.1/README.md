# CIS Microsoft Office Enterprise Benchmark v2.0.1

Working files for the CIS Microsoft Office Enterprise Benchmark v2.0.1.

## Files

| File | What it is |
| --- | --- |
| `CIS_Microsoft_Office_Enterprise_Benchmark_v2.0.1.xlsx` | All 240 recommendations with their audit and remediation details |
| `CIS_Microsoft_Office_Enterprise_Benchmark_v2.0.1.json` | The same recommendations as JSON |
| `l1_office_enterprise_v2.ps1` | PowerShell script with 199 recommendations |
| `l2_office_enterprise_v2.ps1` | PowerShell script with 11 recommendations |
| `remediation.md` | Remediation steps for every recommendation, also those the scripts leave out |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 229 |
| L2 | 11 |

## Features

- One script per level, applied through the registry
- Machine settings (HKLM) and settings for each loaded user profile (HKU)
- `-WhatIf` preview that changes nothing, and `-Only` to run settings by number

## Requirements

- Microsoft Office Enterprise
- PowerShell 5.1 or higher
- Administrator rights

## Usage

Test on a virtual machine or take a backup first. Some settings can block remote access or sign-in.

```powershell
.\l1_office_enterprise_v2.ps1 -WhatIf   # preview
.\l1_office_enterprise_v2.ps1
.\l1_office_enterprise_v2.ps1 -Audit   # compare with the benchmark, write a CSV report, change nothing
.\l1_office_enterprise_v2.ps1 -Undo .\l1_office_enterprise_v2-backup-DATE.json   # put back the old values
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
Users who are signed out are not changed until the script runs while their profile is loaded.
Where CIS does not state the registry type, the script uses DWORD, the normal type for a number in Group Policy.
Where the benchmark accepts a range, a value already in the range is kept; otherwise the script sets the first value it names. The comment above each rule quotes the range.

## Not covered by the scripts (30)

Set these by hand or with Group Policy.

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1.4.1.1 | Ensure 'Add-on Management' is set to 'Enabled' (Automated) | check the registry name by hand: it may have been split by a line break |
| 1.1.4.1.2 | Ensure 'Bind to object' is set to 'Enabled' (Automated) | the registry value name could not be read |
| 1.1.4.1.3 | Ensure 'Consistent Mime Handling' is set to 'Enabled' (Automated) | the registry value name could not be read |
| 1.1.4.1.4 | Ensure 'Disable user name and password' is set to 'Enabled' (Automated) | the registry value name could not be read |
| 1.1.4.1.5 | Ensure 'Information Bar' is set to 'Enabled' (Automated) | the registry value name could not be read |
| 1.1.4.1.6 | Ensure 'Local Machine Zone Lockdown Security' is set to 'Enabled' (Automated) | the registry value name could not be read |
| 1.1.4.1.7 | Ensure 'Mime Sniffing Safety Feature' is set to 'Enabled' (Automated) | the registry value name could not be read |
| 1.1.4.1.8 | Ensure 'Navigate URL' is set to 'Enabled' (Automated) | the registry value name could not be read |
| 1.1.4.1.9 | Ensure 'Object Caching Protection' is set to 'Enabled' (Automated) | check the registry name by hand: it may have been split by a line break |
| 1.1.4.1.10 | Ensure 'Protection From Zone Elevation' is set to 'Enabled' (Automated) | check the registry name by hand: it may have been split by a line break |
| 1.1.4.1.11 | Ensure 'Restrict ActiveX Install' is set to 'Enabled' (Automated) | check the registry name by hand: it may have been split by a line break |
| 1.1.4.1.12 | Ensure 'Restrict File Download' is set to 'Enabled' (Automated) | check the registry name by hand: it may have been split by a line break |
| 1.1.4.1.13 | Ensure 'Saved from URL' is set to 'Enabled' (Automated) | check the registry name by hand: it may have been split by a line break |
| 1.1.4.1.14 | Ensure 'Scripted Window Security Restrictions' is set to 'Enabled' (Automated) | check the registry name by hand: it may have been split by a line break |
| 1.3.1 | Ensure 'Block Flash activation in Office documents' is set to 'Enabled: Block all activation' (Automated) | the registry value name could not be read |
| 1.3.2 | Ensure 'Restrict legacy JScript execution for Office' is set to 'Enabled' (Automated) | the registry name has a placeholder to fill in |
| 2.1.4.1 | Ensure 'Default file format' is set to 'Enabled: Access 2007' (Automated) | check the registry name by hand: it may have been split by a line break |
| 2.2.4.7.2.2.3 | Ensure 'Excel 2 macrosheets and add-in files' is set to 'Enabled: Open/Save blocked, use open policy' (Automated) | the benchmark does not state the value |
| 2.3.12.1.2 | Ensure 'Disable UI extending from documents and templates' is set to 'Enabled' (Automated) | the value is text or a choice: set it with Group Policy |
| 2.3.27.3.4 | Ensure 'Allow mix of policy and user locations' is set to 'Disabled' (Automated) | check the registry name by hand: it may have been split by a line break |
| 2.3.27.13 | Ensure 'Encryption type for password protected Office 97-2003 files' is set to 'Enabled' (Automated) | the value is text or a choice: set it with Group Policy |
| 2.3.27.14 | Ensure 'Encryption type for password protected Office Open XML files' is set to 'Enabled' (Automated) | the value is text or a choice: set it with Group Policy |
| 2.3.27.15 | Ensure 'Load Controls in Forms3' is set to 'Enabled: 4' (Automated) | the benchmark does not state the value |
| 2.5.10.4.2.2 | Ensure 'Plain Text Options' is set to 'Disabled' (Automated) | check the registry name by hand: it may have been split by a line break |
| 2.5.10.6.3 | Ensure 'Make Outlook the default program for E-mail, Contacts, and Calendar' is set to 'Enabled' (Automated) | check the registry name by hand: it may have been split by a line break |
| 2.5.14.2.1.1 | Ensure 'Attachment Secure Temporary Folder' is set to 'Disabled' (Automated) | the value is text or a choice: set it with Group Policy |
| 2.5.14.3.1.5 | Ensure 'Remove file extensions blocked as Level 1' is set to 'Enabled: ;' (Automated) | the value is text or a choice: set it with Group Policy |
| 2.5.14.3.1.6 | Ensure 'Remove file extensions blocked as Level 2' is set to 'Enabled: ;' (Automated) | the value is text or a choice: set it with Group Policy |
| 2.11.8.6.1 | Ensure 'Default file format' is set to 'Enabled: Word Document (*.docx)' (Automated) | the value is text or a choice: set it with Group Policy |
| 2.11.8.7.2.6 | Ensure 'Dynamic Data Exchange' is set to 'Disabled' (Automated) | the benchmark does not state the value |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
