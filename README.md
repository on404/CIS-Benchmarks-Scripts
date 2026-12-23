# CIS Benchmarks

[![checks](https://github.com/on404/CIS-Benchmarks-Scripts/actions/workflows/checks.yml/badge.svg)](https://github.com/on404/CIS-Benchmarks-Scripts/actions/workflows/checks.yml)
[![License: CC BY-NC-SA 4.0](https://img.shields.io/badge/license-CC%20BY--NC--SA%204.0-lightgrey.svg)](LICENSE)

CIS Benchmarks as spreadsheets, JSON and remediation files, covering operating systems, cloud providers, server software, desktop software, network devices and mobile devices. Scripts can audit a computer, apply the settings and undo them.

**[Browse the full list of benchmarks](BENCHMARKS.md)**

**[Get the desktop app](https://github.com/on404/CIS-Benchmarks-GUI)** to read the benchmarks, audit a computer, fix what fails and undo it in a window, on Windows, macOS and Linux. It uses the scripts in this repo. [Download](https://github.com/on404/CIS-Benchmarks-GUI/releases/latest)

These are CIS **Benchmarks**, the configuration guides for each product. The **CIS Controls**, a separate CIS framework of security practices, are not in this repo.

> [!WARNING]
> Hardening can lock you out of a computer or break software. Preview every script, read what it does, and test it on a virtual machine with a snapshot first. On every change, CI runs the Level 1 scripts for Ubuntu 24.04, Ubuntu 22.04, Debian 12 and Rocky Linux 9, and audits Windows Server 2025 with its scripts; the others have not been run on a real system.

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
| `l1_*.cfg`, `l2_*.cfg` | Commands for network devices, each setting commented out |
| `l1_*.sql`, `l2_*.sql` | Commands for SQL Server, Oracle, Db2 and Snowflake, each setting commented out |
| `l1_*.txt`, `l2_*.txt` | Commands for IBM i and z/OS, each setting commented out |
| `remediation.md` | Remediation steps to follow by hand, for every recommendation |

Some scripts only list settings to review: those show as **(review only)** in the list. Phones, web consoles and products that CIS describes only as steps to click have `remediation.md` only.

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

- The scripts set registry values. For Windows 10, 11 and Server 2016 to 2025 they also set password and lockout policy, user rights and audit policy; most STIG, Intune and archived benchmarks set registry values only.
- For some older versions (such as Windows 7, 8.1, Server 2008 R2 and 2012) it is the other way around: the scripts set the policies, and the registry settings are in `remediation.md`.
- Settings that can lock people out are marked review and run only when named: `-Only 2.2.2,2.2.5`. Each benchmark's README lists them.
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

Nothing changes without `--apply`. `--apply` saves a copy of `/etc` first, so `--undo` can put the files back, also after a run that was cut off. After each setting it runs the check, and reports the setting as failed when it did not take effect. Settings that add lines to a file add each line only once, so a second run changes nothing. Every setting has one of two labels:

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

## Network devices, databases, Exchange, IIS, Microsoft 365 and VMware

These settings can cut off a device or an application, so every one is marked **review** and nothing runs by itself. There is no `--check` and no undo: save the configuration first.

```bash
# .cfg, .sql and .txt files: list the settings, then print the commands of the ones you want
python3 tools/cis_commands.py "Network Devices/CIS-Cisco-IOS-XE-17.x-v2.2.2/l1_cisco_ios_xe_17_x_v2.cfg"
python3 tools/cis_commands.py "Network Devices/CIS-Cisco-IOS-XE-17.x-v2.2.2/l1_cisco_ios_xe_17_x_v2.cfg" --only 1.1.1,2.1.2
```

```powershell
# Exchange, IIS, Microsoft 365, SharePoint and VMware
.\l1_iis_10_v1.ps1 -Show                          # list the settings and their commands
.\l1_iis_10_v1.ps1 -Apply -Only 1.3 -WhatIf       # preview
.\l1_iis_10_v1.ps1 -Apply -Only 1.3
```

A setting with a value left to fill in, such as `<server>`, is refused until you replace it.

## Checks and tools

Every push and pull request runs the checks in `.github/workflows/checks.yml`:

- `tools/check_repo.py`: folders and file names, archive labels, `BENCHMARKS.md` links and counts, every JSON file against `schema/benchmark.schema.json`, every script setting for broken commands, and ready settings for commands known to break systems
- ShellCheck on every `.sh` and on the commands of every ready setting, and `tools/check_powershell.ps1` plus PSScriptAnalyzer on every `.ps1`
- `tools/test_linux.sh`: on Ubuntu 24.04, and in Ubuntu 22.04, Debian 12 and Rocky Linux 9 containers, lists the settings, runs `--check`, applies one setting twice, checks it, and undoes it, also after a run that was cut off. In the containers it also applies and undoes every ready setting
- `tools/test_windows.ps1`: on Windows Server 2025, runs every Windows Server 2025 script with `-Audit` and `-WhatIf`

See [CHANGELOG.md](CHANGELOG.md) for what changed.

To work with the JSON files:

```bash
python3 tools/cis_json.py list --search ubuntu                         # benchmarks and their counts
python3 tools/cis_json.py show "Operating Systems/CIS-Ubuntu-Linux-24.04-LTS-v2.0.0" --level L1 --format csv > l1.csv
python3 tools/cis_json.py show FOLDER --search ssh --format table      # search titles and text
python3 tools/cis_json.py validate                                     # check every JSON file against the schema
```

## Limits

- The files were extracted from the CIS PDFs automatically. Check anything important against the original PDF.
- Where CIS accepts a range of values, the PowerShell scripts keep a value that is already in the range, and otherwise set the first one. A comment above each rule shows the full range.
- Undo covers registry values and security policies on Windows, and files in `/etc` (on macOS also `/Library/Preferences`) plus any `--backup-path` on Linux and macOS. Installed or removed packages, services, kernel settings and cloud settings are not undone, so keep a snapshot as well.
- `--check` only tests settings with simple commands (files, permissions, services, packages, sysctl, macOS defaults). The rest are listed as "check by hand"; their audit steps are in the JSON and the spreadsheet.
- Benchmarks marked `archive` are outdated. Use the newest version for real systems.

## Report a mistake

The files were made from PDFs automatically, so some text or commands may be wrong. [Open an issue](https://github.com/on404/CIS-Benchmarks-Scripts/issues/new/choose) with the benchmark, the recommendation number and what is wrong. For a script that could harm a system, see [SECURITY.md](SECURITY.md). To fix something yourself, see [CONTRIBUTING.md](CONTRIBUTING.md).

## License

The benchmark content, the spreadsheets, the JSON files and the scripts are shared under [CC BY-NC-SA 4.0](LICENSE): credit CIS, no commercial use, and share changed versions under the same license. The tools in `tools/` are under the [MIT license](tools/LICENSE). See [NOTICE.md](NOTICE.md) for the source and what was changed.

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks), and CIS's own terms of use also apply. This repo is not made, reviewed or endorsed by CIS.
