# CIS Benchmarks

[![checks](https://github.com/on404/CIS-Controls/actions/workflows/checks.yml/badge.svg)](https://github.com/on404/CIS-Controls/actions/workflows/checks.yml)
[![License: CC BY-NC-SA 4.0](https://img.shields.io/badge/license-CC%20BY--NC--SA%204.0-lightgrey.svg)](LICENSE)

535 CIS Benchmarks as spreadsheets, JSON and remediation files, covering operating systems, cloud providers, server software, desktop software, network devices and mobile devices. Scripts can audit a computer, apply the settings and undo them.

**[Browse the full list of benchmarks](BENCHMARKS.md)**

These are CIS **Benchmarks**, the configuration guides for each product. The **CIS Controls**, a separate CIS framework of security practices, are not in this repo.

> [!WARNING]
> Hardening can lock you out of a computer or break software. Preview every script, read what it does, and test it on a virtual machine with a snapshot first. Only the Ubuntu 24.04 script is tested automatically, on every change; the others have not been run on a real system.

## Requirements

- Windows: PowerShell 5.1 or newer, run as administrator
- Linux, macOS and Unix: bash (the bash 3.2 that comes with macOS works) and `sudo`
- The tools in `tools/`: Python 3.8 or newer

## What is in each folder

Benchmarks are grouped by category, with one folder for each benchmark and version.

| File | What it is |
| --- | --- |
| `CIS_..._Benchmark_v....xlsx` | Every recommendation with its level, title, audit and remediation |
| `CIS_..._Benchmark_v....json` | The same recommendations with the full text, for use in scripts |
| `README.md` | Counts by level, how to run the scripts, and what they leave out |
| `l1_*.ps1`, `l2_*.ps1` | PowerShell scripts for Windows and Windows apps |
| `l1_*.sh`, `l2_*.sh` | Shell scripts for Linux, macOS, Unix, containers, databases and cloud command lines |
| `remediation.md` | Remediation steps to follow by hand, for every recommendation |

Not every benchmark has scripts, and some scripts only list settings to review: those show as **shell script (review only)** in the list. Network devices, phones and web consoles have `remediation.md` only.

### Script names

| Name starts with | Applies to |
| --- | --- |
| `l1_` | Level 1: basic settings for most computers |
| `l2_` | Level 2: stricter settings, used together with Level 1 |
| `bl_` | BitLocker |
| `ng_` | Next Generation Windows Security |
| `cat1_`, `cat2_`, `cat3_` | STIG categories I, II and III |
| `stig_` | STIG settings without a category |
| `all_` | Settings without a level |

Each script holds only its own level. For Level 2, run the Level 1 script as well.

## Windows

Open PowerShell as administrator in the benchmark's folder.

```powershell
# Preview: changes nothing
powershell -ExecutionPolicy Bypass -File .\l1_windows_11_enterprise_v5.ps1 -WhatIf

# Audit: compare with the benchmark and write a CSV report, change nothing
powershell -ExecutionPolicy Bypass -File .\l1_windows_11_enterprise_v5.ps1 -Audit

# Apply: the old values are saved in a backup file first
powershell -ExecutionPolicy Bypass -File .\l1_windows_11_enterprise_v5.ps1

# Undo: put back the old values from that backup file
powershell -ExecutionPolicy Bypass -File .\l1_windows_11_enterprise_v5.ps1 -Undo .\l1_windows_11_enterprise_v5-backup-DATE.json
```

- The scripts set registry values. Password policy, user rights and audit policy are not included, and are listed in each benchmark's README.
- Scripts for a Windows version stop on a different version. `-Force` skips that check.
- User settings apply only to users whose profile is loaded when the script runs.

## Linux, macOS and others

```bash
./l1_ubuntu_linux_24_04_lts_v2.sh --show                   # list the settings and their commands
sudo ./l1_ubuntu_linux_24_04_lts_v2.sh --apply             # run the ready settings
sudo ./l1_ubuntu_linux_24_04_lts_v2.sh --apply --only ID   # run one setting by its number
./l1_ubuntu_linux_24_04_lts_v2.sh --check                  # audit: pass, fail or check by hand
sudo ./l1_ubuntu_linux_24_04_lts_v2.sh --undo l1_ubuntu_linux_24_04_lts_v2-backup-DATE --apply   # undo a run
```

Nothing changes without `--apply`. `--apply` saves a copy of `/etc` first, so `--undo` can put the files back. Settings that add lines to a file add each line only once, so a second run changes nothing. Every setting has one of two labels:

- **ready**: runs with `--apply`
- **review**: needs a decision, has a value to fill in, or could lock you out. It runs only when you name it with `--only`.

| Option | What it does |
| --- | --- |
| `--profile NAME` | Include settings for one kind of computer: `server`, `workstation`, `master`, `worker` or `edge` |
| `--skip ID` | Leave out one setting |
| `--force` | Skip the check for the right operating system |
| `--check` | Audit: test each setting that has a check, write a CSV report, change nothing |
| `--undo DIR` | List what a backup folder would put back; add `--apply` to put it back |
| `--no-backup` | Do not save a copy of `/etc` before `--apply` |
| `--backup-path DIR` | Also back up another folder, such as `/opt/tomcat/conf` |

Each run with `--apply` writes a log in the current folder. Run cloud scripts without `sudo`, signed in to the right account.

> [!CAUTION]
> A backup folder made by `--apply` holds a copy of `/etc`, including `/etc/shadow` with the password hashes. Only root can read it. Keep it on the computer, do not copy or share it, and delete it once you no longer need `--undo`: `sudo rm -rf l1_..._backup-DATE`. The Windows backup files hold only the old registry values.

## Checks and tools

Every push and pull request runs the checks in `.github/workflows/checks.yml`:

- `tools/check_repo.py`: folders and file names, `BENCHMARKS.md` links and counts, every JSON file against `schema/benchmark.schema.json`, and every script setting for broken commands
- `tools/check_powershell.ps1`: the syntax of every PowerShell script
- `tools/test_ubuntu.sh`: on Ubuntu 24.04, runs `--check`, applies one setting twice, checks it, and undoes it

To work with the JSON files:

```bash
python3 tools/cis_json.py list --search ubuntu                         # benchmarks and their counts
python3 tools/cis_json.py show "Operating Systems/CIS-Ubuntu-Linux-24.04-LTS-v2.0.0" --level L1 --format csv > l1.csv
python3 tools/cis_json.py show FOLDER --search ssh --format table      # search titles and text
python3 tools/cis_json.py validate                                     # check every JSON file against the schema
```

## Limits

- The files were extracted from the CIS PDFs automatically. Check anything important against the original PDF.
- Where CIS accepts a range of values, the PowerShell scripts use the first one. A comment above each rule shows the full range.
- Undo covers files only: registry values on Windows, and files in `/etc` (on macOS also `/Library/Preferences`) plus any `--backup-path` on Linux and macOS. Installed or removed packages, services, kernel settings and cloud settings are not undone, so keep a snapshot as well.
- `--check` only tests settings with simple commands (files, permissions, services, packages, sysctl, macOS defaults). The rest are listed as "check by hand"; their audit steps are in the JSON and the spreadsheet.
- Benchmarks marked `archive` are outdated. Use the newest version for real systems.

## Report a mistake

The files were made from PDFs automatically, so some text or commands may be wrong. [Open an issue](https://github.com/on404/CIS-Controls/issues/new/choose) with the benchmark, the recommendation number and what is wrong. For a script that could harm a system, see [SECURITY.md](SECURITY.md). To fix something yourself, see [CONTRIBUTING.md](CONTRIBUTING.md).

## License

The benchmark content, the spreadsheets, the JSON files and the scripts are shared under [CC BY-NC-SA 4.0](LICENSE): credit CIS, no commercial use, and share changed versions under the same license. The tools in `tools/` are under the [MIT license](tools/LICENSE). See [NOTICE.md](NOTICE.md) for the source and what was changed.

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks), and CIS's own terms of use also apply. This repo is not made, reviewed or endorsed by CIS.
# CIS Controls

More than 500 CIS Benchmarks as spreadsheets, JSON and remediation files, covering operating systems, cloud providers, server software, desktop software, network devices and mobile devices.

**[Browse the full list of benchmarks](BENCHMARKS.md)**

> [!WARNING]
> Hardening can lock you out of a computer or break software. Preview every script, read what it does, and test it on a virtual machine with a snapshot first. Most scripts here have not been run on a real system.

## What is in each folder

Benchmarks are grouped by category, with one folder for each benchmark and version.

| File | What it is |
| --- | --- |
| `CIS_..._Benchmark_v....xlsx` | Every recommendation with its level, title, audit and remediation |
| `CIS_..._Benchmark_v....json` | The same recommendations with the full text, for use in scripts |
| `README.md` | Counts by level, how to run the scripts, and what they leave out |
| `l1_*.ps1`, `l2_*.ps1` | PowerShell scripts for Windows and Windows apps |
| `l1_*.sh`, `l2_*.sh` | Shell scripts for Linux, macOS, Unix, containers, databases and cloud command lines |
| `remediation.md` | Remediation steps to follow by hand, for every recommendation |

Not every benchmark has scripts, and some scripts only list settings to review: those show as **shell script (review only)** in the list. Network devices, phones and web consoles have `remediation.md` only.

### Script names

| Name starts with | Applies to |
| --- | --- |
| `l1_` | Level 1: basic settings for most computers |
| `l2_` | Level 2: stricter settings, used together with Level 1 |
| `bl_` | BitLocker |
| `ng_` | Next Generation Windows Security |
| `cat1_`, `cat2_`, `cat3_` | STIG categories I, II and III |
| `stig_` | STIG settings without a category |
| `all_` | Settings without a level |

Each script holds only its own level. For Level 2, run the Level 1 script as well.

## Windows

Open PowerShell as administrator in the benchmark's folder.

```powershell
# Preview: changes nothing
powershell -ExecutionPolicy Bypass -File .\l1_windows_11_enterprise_v5.ps1 -WhatIf

# Audit: compare with the benchmark and write a CSV report, change nothing
powershell -ExecutionPolicy Bypass -File .\l1_windows_11_enterprise_v5.ps1 -Audit

# Apply: the old values are saved in a backup file first
powershell -ExecutionPolicy Bypass -File .\l1_windows_11_enterprise_v5.ps1

# Undo: put back the old values from that backup file
powershell -ExecutionPolicy Bypass -File .\l1_windows_11_enterprise_v5.ps1 -Undo .\l1_windows_11_enterprise_v5-backup-DATE.json
```

- The scripts set registry values. Password policy, user rights and audit policy are not included, and are listed in each benchmark's README.
- Scripts for a Windows version stop on a different version. `-Force` skips that check.
- User settings apply only to users whose profile is loaded when the script runs.

## Linux, macOS and others

```bash
./l1_ubuntu_linux_24_04_lts_v2.sh --show                   # list the settings and their commands
sudo ./l1_ubuntu_linux_24_04_lts_v2.sh --apply             # run the ready settings
sudo ./l1_ubuntu_linux_24_04_lts_v2.sh --apply --only ID   # run one setting by its number
./l1_ubuntu_linux_24_04_lts_v2.sh --check                  # audit: pass, fail or check by hand
sudo ./l1_ubuntu_linux_24_04_lts_v2.sh --undo l1_ubuntu_linux_24_04_lts_v2-backup-DATE --apply   # undo a run
```

Nothing changes without `--apply`. `--apply` saves a copy of `/etc` first, so `--undo` can put the files back. Settings that add lines to a file add each line only once, so a second run changes nothing. Every setting has one of two labels:

- **ready**: runs with `--apply`
- **review**: needs a decision, has a value to fill in, or could lock you out. It runs only when you name it with `--only`.

| Option | What it does |
| --- | --- |
| `--profile NAME` | Include settings for one kind of computer: `server`, `workstation`, `master`, `worker` or `edge` |
| `--skip ID` | Leave out one setting |
| `--force` | Skip the check for the right operating system |
| `--check` | Audit: test each setting that has a check, write a CSV report, change nothing |
| `--undo DIR` | List what a backup folder would put back; add `--apply` to put it back |
| `--no-backup` | Do not save a copy of `/etc` before `--apply` |
| `--backup-path DIR` | Also back up another folder, such as `/opt/tomcat/conf` |

Each run with `--apply` writes a log in the current folder. Run cloud scripts without `sudo`, signed in to the right account.

## Checks and tools

Every push and pull request runs the checks in `.github/workflows/checks.yml`:

- `tools/check_repo.py`: folders and file names, `BENCHMARKS.md` links and counts, every JSON file against `schema/benchmark.schema.json`, and every script setting for broken commands
- `tools/check_powershell.ps1`: the syntax of every PowerShell script
- `tools/test_ubuntu.sh`: on Ubuntu 24.04, runs `--check`, applies one setting twice, checks it, and undoes it

To work with the JSON files:

```bash
python3 tools/cis_json.py list --search ubuntu                         # benchmarks and their counts
python3 tools/cis_json.py show "Operating Systems/CIS-Ubuntu-Linux-24.04-LTS-v2.0.0" --level L1 --format csv > l1.csv
python3 tools/cis_json.py show FOLDER --search ssh --format table      # search titles and text
python3 tools/cis_json.py validate                                     # check every JSON file against the schema
```

## Limits

- The files were extracted from the CIS PDFs automatically. Check anything important against the original PDF.
- Where CIS accepts a range of values, the PowerShell scripts use the first one. A comment above each rule shows the full range.
- Undo covers files only: registry values on Windows, and files in `/etc` (on macOS also `/Library/Preferences`) plus any `--backup-path` on Linux and macOS. Installed or removed packages, services, kernel settings and cloud settings are not undone, so keep a snapshot as well.
- `--check` only tests settings with simple commands (files, permissions, services, packages, sysctl, macOS defaults). The rest are listed as "check by hand"; their audit steps are in the JSON and the spreadsheet.
- Benchmarks marked `archive` are outdated. Use the newest version for real systems.

## Source and terms

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under its own terms of use. Check those terms before you share or reuse these files. This repo is not made or endorsed by CIS.
