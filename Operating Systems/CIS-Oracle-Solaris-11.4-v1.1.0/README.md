# CIS Oracle Solaris 11.4 Benchmark v1.1.0

Working files for the CIS Oracle Solaris 11.4 Benchmark v1.1.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Oracle_Solaris_11.4_Benchmark_v1.1.0.xlsx` | All 90 recommendations with their audit and remediation details |
| `CIS_Oracle_Solaris_11.4_Benchmark_v1.1.0.json` | The same recommendations as JSON |
| `l1_oracle_solaris_11_4_v1.sh` | Shell script: 39 ready to run, 26 to review first |
| `l2_oracle_solaris_11_4_v1.sh` | Shell script: 0 ready to run, 2 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 88 |
| L2 | 2 |

## Requirements

- Oracle Solaris 11.4 (the script checks this before it changes anything)
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_oracle_solaris_11_4_v1.sh --show                 # list the settings and their commands
sudo ./l1_oracle_solaris_11_4_v1.sh --apply           # run the ready settings
sudo ./l1_oracle_solaris_11_4_v1.sh --apply --only ID # run one setting, also a review one
./l1_oracle_solaris_11_4_v1.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_oracle_solaris_11_4_v1.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (28)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1 | Use the Latest Package Updates (Manual) | CIS marks it as Manual |
| 2.1 | Configure TCP Wrappers (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 2.8 | Disable NIS Client Services (Automated) | it has alternatives or conditions |
| 2.9 | Disable NIS Server Services (Automated) | it has alternatives or conditions |
| 3.17 | Disable Network Routing (Automated) | it stops this computer from passing on network traffic, which Docker and virtual machines need |
| 4.5 | Configure Solaris Auditing (Automated) | part of it is file content or output, not a command |
| 5.1 | Set Sticky Bit on World Writable Directories (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 6.2 | Set EEPROM Security Mode and Log Failed Access (SPARC) (Manual) | CIS marks it as Manual |
| 6.5 | Remove Autologin Capabilities from the GNOME desktop (Automated) | a mistake can block sign-in or start-up |
| 6.7 | Disable Rhost-based Authentication for SSH (Automated) | a mistake can block sign-in or start-up |
| 6.8 | Restrict FTP Use (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; a mistake can block sign-in or start-up |
| 6.9 | Disable root login for SSH (Automated) | a mistake can block sign-in or start-up |
| 6.11 | Blocking Authentication Using Empty/Null Passwords for SSH (Automated) | a mistake can block sign-in or start-up |
| 6.12 | Limit Consecutive Login Attempts for SSH (Automated) | a mistake can block sign-in or start-up |
| 6.13 | Disable X11 Forwarding for SSH (Automated) | a mistake can block sign-in or start-up |
| 6.15 | Secure the GRUB Menu (Intel) (Automated) | part of it is file content or output, not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 6.17 | Set Retry Limit for Account Lockout (Automated) | a mistake can block sign-in or start-up |
| 7.1 | Set Password Expiration Parameters on Active Accounts (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; a mistake can block sign-in or start-up |
| 7.2 | Set Strong Password Creation Policies (Automated) | part of it is file content or output, not a command; a mistake can block sign-in or start-up |
| 7.4 | Set Default File Creation Mask for FTP Users (Automated) | part of it is file content or output, not a command |
| 7.5 | Set "mesg n" as Default for All Users (Automated) | part of it is file content or output, not a command |
| 7.6 | Lock Inactive User Accounts (Automated) | it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 8.3 | Enable a Warning Banner for the SSH Service (Automated) | a mistake can block sign-in or start-up |
| 9.4 | Verify System Account Default Passwords (Automated) | it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 9.5 | Verify System File Permissions (Manual) | CIS marks it as Manual |
| 9.22 | Find SUID/SGID System Executables (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it comes with an example to adapt |
| 10.1 | SN.1 Restrict access to suspend feature (Manual) | CIS marks it as Manual |
| 10.2 | SN.2 Remove Support for Internet Services (inetd) (Manual) | CIS marks it as Manual |

## Not in the scripts (23)

| Number | Recommendation | Why |
| --- | --- | --- |
| 4.1 | Create CIS Audit Class (Automated) | the benchmark gives no command |
| 6.10 | Disable Host-based Authentication for Login-based Services (Automated) | the benchmark gives no command |
| 8.4 | Enable a Warning Banner for the GNOME Service (Automated) | the benchmark gives no command |
| 9.2 | Check for Duplicate User Names (Automated) | the benchmark gives no command |
| 9.3 | Check That Defined Home Directories Exist (Automated) | the benchmark gives no command |
| 9.6 | Ensure Password Fields are Not Empty (Automated) | the benchmark gives no command |
| 9.7 | Verify No UID 0 Accounts Exist Other than root (Automated) | the benchmark gives no command |
| 9.8 | Ensure root PATH Integrity (Automated) | the benchmark gives no command |
| 9.9 | Check Permissions on User Home Directories (Automated) | the benchmark gives no command |
| 9.10 | Check Permissions on User "." (Hidden) Files (Automated) | the benchmark gives no command |
| 9.11 | Check Permissions on User .netrc Files (Automated) | the benchmark gives no command |
| 9.12 | Check for Presence of User .rhosts Files (Automated) | the benchmark gives no command |
| 9.13 | Check Groups in passwd (Automated) | the benchmark gives no command |
| 9.14 | Check That Users Are Assigned Home Directories (Automated) | the benchmark gives no command |
| 9.15 | Check User Home Directory Ownership (Automated) | the benchmark gives no command |
| 9.16 | Check for Duplicate UIDs (Automated) | the benchmark gives no command |
| 9.17 | Check for Duplicate GIDs (Automated) | the benchmark gives no command |
| 9.18 | Check for Duplicate Group Names (Automated) | the benchmark gives no command |
| 9.19 | Check for Presence of User .netrc Files (Automated) | the benchmark gives no command |
| 9.20 | Check for Presence of User .forward Files (Automated) | the benchmark gives no command |
| 9.21 | Find World Writable Files (Manual) | the benchmark gives no command |
| 9.23 | Find Un-owned Files and Directories (Automated) | the benchmark gives no command |
| 9.24 | Find Files and Directories with Extended Attributes (Automated) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
