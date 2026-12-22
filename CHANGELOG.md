# Changelog

## Unreleased

### Fixed

- **Windows: `-Undo` now works in every script.** 95 scripts still had the older shared code, where `-Undo` failed in Windows PowerShell 5.1. All registry and policy scripts now share one code, and all have `-Only`.
- **A run that was cut off can be undone.** The Windows scripts save each old value before they change it. The shell scripts write the undo list when they are stopped, and `--undo` builds it when it is missing.
- **Windows Server: Credential Guard stays on for member servers.** 18.9.5.5 (member servers) and 18.9.5.6 (domain controllers) both ran on every server, so the last one turned it off. Rules marked "DC only" or "MS only" now run only there.
- Windows: a value that is already in the range the benchmark accepts passes `-Audit` and is kept. Before, a stricter value was replaced.
- Windows: rules that wrote a description to the registry (`does not exist`, `containing a ...`) now remove the value or are left out, and paths with stray spaces or page text are corrected.
- Shell: a setting whose check still fails after its commands ran is now reported as failed, not done. Kernel settings have a check.
- Shell: ready settings that only reloaded a service, that start a firewall, or that delete files people may need are now **review**.
- Shell: password length and other settings with commands that were cut off in the PDF are repaired, an empty folder no longer makes a setting fail, and no setting adds the same line again on a second run.
- The TencentOS script looked for CentOS and stopped.
- **Shell: three ready settings emptied `/etc/resolv.conf`,** which stops DNS: 1.5.8 in the two Amazon Linux 2 STIG folders and 3.4 in the RHEL 8 STIG. They are now **review**, and so are settings that replace a value CIS also accepts, or that are lost at a restart.
- Windows: rules marked "STIG DC only" or "STIG MS only" now run only there, and 19 Office STIG rules with page text in the registry path now write to the right place.
- Shell: checks that could never pass (`route.flush`, or steps that are alternatives) are gone.
- Script names that did not match their folder: `aapache`, `aparch`, `casandra`, `redhat`, `mongodb7`, `mongodb8`.
- `check_repo.py` checks all of this, and `--shellcheck` runs ShellCheck on the commands inside the scripts, which it could not see before.
- **Ready settings that could break a system.** The DoD PKI settings in the Ubuntu 20.04 STIG (4.6), Ubuntu 24.04 STIG (1.102) and Debian 11 STIG (4.6) commented out every certificate authority in `/etc/ca-certificates.conf`, which breaks HTTPS and `apt` unless the DoD certificates are installed. They are now **review**.
- `sed -iE` in the Ubuntu 20.04 and Debian 11 STIG scripts is now `sed -i -E`. sed read `E` as a backup suffix, so the command failed.
- `find ... -perm /022 -type d -exec chmod -R 755` in five STIG settings no longer uses `-R`, which could reset every file in a system folder to 755 and strip setuid from `sudo` and `passwd`.
- Package commands in settings now have `-y`. Settings run without a terminal, so `apt`, `dnf`, `yum`, `tdnf` and `zypper` stopped at their prompt and every install or removal failed.
- Ubuntu 22.04: eight kernel-module settings wrote to `/etc/modprobe.d/60-` because the file name wrapped onto the next line in the PDF. Four of them (cramfs, freevxfs, hfsplus, jffs2) are now ready, as in Ubuntu 24.04.
- `--check` tests for file modes and owners (`cis_mode`, `cis_owner`) split paths with spaces in two.

### Changed

- The repo is now **on404/CIS-Benchmarks-Scripts** (it was CIS-Controls, but it holds the CIS Benchmarks, not the CIS Controls). GitHub redirects the old address.
- 68 versions with a newer version of the same benchmark in the repo, and MongoDB 3.4, are now labelled **archive** (folder `-archive`, files `_ARCHIVE`, title "(archived)").
- Folder and file names fixed:
  - `Storage Device` is now `Storage Devices`.
  - Misspelled product names fixed: Aapache and Aparch Tomcat, Casandra, APACHE-CASSANDRA, Redhat, MONGODB, Mongodb, MongoDB7, MongoDB8, Openshift, VMWare, Fortigate.
  - Leftovers from the PDF names removed (`_PDF`, `_FINAL_UPDATE`, `__imported__`, `._ARCHIVE`, `_Archive`, `_ARCHVE`, `V1.2.0`), and the missing `_Benchmark` added.
  - Links to the renamed folders change.
- The NGINX v3.1.0 README says it is the German edition.

### Added

- Scripts for 164 more benchmarks, with the same folders and `l1_`, `l2_` and `cat1_` names: network devices (`.cfg`), SQL Server, Oracle, Db2 and Snowflake (`.sql`), IBM i and z/OS (`.txt`), Exchange, IIS, Microsoft 365, SharePoint and VMware (`.ps1`), Solaris and the vCenter appliance (`.sh`). Every setting in them is marked review.
- Password, lockout, user rights and audit policy scripts for 20 older Windows benchmarks that had none.
- `tools/cis_commands.py` lists a command file and prints the settings you choose. `check_repo.py` fails when a line in a command file is not commented out.
- Windows 10, 11 and Server 2016 to 2025 scripts now also set password and lockout policy, user rights (`secedit`) and audit policy (`auditpol`). They work with `-Audit`, `-WhatIf` and `-Undo`, and a value that is already stricter is kept.
- `-Only` in those scripts runs settings by number. Settings that can lock people out are marked review and need it.
- `tools/test_windows.ps1` also applies four settings on the runner, audits them and undoes them.
- `check_repo.py` checks: every older version must be labelled archive, one product must not be spelled two ways, file names must follow `CIS_<Product>_Benchmark_v<version>`, and ready settings must not contain commands known to break systems. The `BENCHMARKS.md` section check, which always passed, now checks each row's section.
- CI: ShellCheck, PSScriptAnalyzer, script tests on Ubuntu 22.04, Debian 12 and Rocky Linux 9 (`tools/test_linux.sh`), and an `-Audit` and `-WhatIf` run on Windows Server 2025 (`tools/test_windows.ps1`).
- CI uses `actions/checkout` v6.1.0, pinned to its commit, with `persist-credentials: false`. `jsonschema` is pinned in `tools/requirements.txt`, and Dependabot keeps both up to date.

### Known gaps

- 137 recommendations have no Audit text and 174 no Remediation text, mostly in VMware ESXi 8.0 v1.3.0 (archive) and AWS Storage Services v1.0.1. Seven recommendations have no level. These need the CIS PDFs to fill in.
