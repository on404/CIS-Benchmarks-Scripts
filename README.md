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
| `remediation.md` | Remediation steps to follow by hand |

Not every benchmark has scripts. Network devices, phones and web consoles have `remediation.md` only.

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

# Apply
powershell -ExecutionPolicy Bypass -File .\l1_windows_11_enterprise_v5.ps1
```

- The scripts set registry values. Password policy, user rights and audit policy are not included, and are listed in each benchmark's README.
- Scripts for a Windows version stop on a different version. `-Force` skips that check.
- User settings apply only to users whose profile is loaded when the script runs.

## Linux, macOS and others

```bash
./l1_ubuntu_linux_24_04_lts_v2.sh --show                   # list the settings and their commands
sudo ./l1_ubuntu_linux_24_04_lts_v2.sh --apply             # run the ready settings
sudo ./l1_ubuntu_linux_24_04_lts_v2.sh --apply --only ID   # run one setting by its number
```

Nothing changes without `--apply`. Every setting has one of two labels:

- **ready**: runs with `--apply`
- **review**: needs a decision, has a value to fill in, or could lock you out. It runs only when you name it with `--only`.

| Option | What it does |
| --- | --- |
| `--profile NAME` | Include settings for one kind of computer: `server`, `workstation`, `master`, `worker` or `edge` |
| `--skip ID` | Leave out one setting |
| `--force` | Skip the check for the right operating system |

Each run with `--apply` writes a log in the current folder. Run cloud scripts without `sudo`, signed in to the right account.

## Limits

- The files were extracted from the CIS PDFs automatically. Check anything important against the original PDF.
- Where CIS accepts a range of values, the PowerShell scripts use the first one. A comment above each rule shows the full range.
- The scripts have no undo. Use a snapshot or backup to go back.
- Benchmarks marked `archive` are outdated. Use the newest version for real systems.

## Source and terms

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under its own terms of use. Check those terms before you share or reuse these files. This repo is not made or endorsed by CIS.
