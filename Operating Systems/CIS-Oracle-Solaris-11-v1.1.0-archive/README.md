# CIS Oracle Solaris 11 Benchmark v1.1.0 (archived)

Working files for the CIS Oracle Solaris 11 Benchmark v1.1.0 (archived).

## Files

| File | What it is |
| --- | --- |
| `CIS_Oracle_Solaris_11_Benchmark_v1.1.0_Archive.xlsx` | All 93 recommendations with their audit and remediation details |
| `CIS_Oracle_Solaris_11_Benchmark_v1.1.0_Archive.json` | The same recommendations as JSON |
| `l1_oracle_solaris_11_v1.sh` | Shell script: 35 ready to run, 30 to review first |
| `l2_oracle_solaris_11_v1.sh` | Shell script: 0 ready to run, 2 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 91 |
| L2 | 2 |

## Requirements

- Oracle Solaris 11 (the script checks this before it changes anything)
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_oracle_solaris_11_v1.sh --show                 # list the settings and their commands
sudo ./l1_oracle_solaris_11_v1.sh --apply           # run the ready settings
sudo ./l1_oracle_solaris_11_v1.sh --apply --only ID # run one setting, also a review one
./l1_oracle_solaris_11_v1.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_oracle_solaris_11_v1.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (32)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1 | Use the Latest Package Updates (Not Scored) | CIS marks it as Manual |
| 2.11 | Disable Local-only RPC Port Mapping Service (Scored) | it has alternatives or conditions |
| 2.12 | Configure TCP Wrappers (Not Scored) | CIS marks it as Manual; it has a placeholder to fill in |
| 3.2 | Enable Stack Protection (Scored) | part of it is file content or output, not a command |
| 3.17 | Disable Network Routing (Scored) | it stops this computer from passing on network traffic, which Docker and virtual machines need |
| 4.5 | Configure Solaris Auditing (Scored) | part of it is file content or output, not a command |
| 5.2 | Set Sticky Bit on World Writable Directories (Not Scored) | CIS marks it as Manual; it has a placeholder to fill in |
| 6.2 | Disable "nobody" Access for RPC Encryption Key Storage Service (Scored) | part of it is file content or output, not a command |
| 6.3 | Disable X11 Forwarding for SSH (Scored) | a mistake can block sign-in or start-up |
| 6.4 | Limit Consecutive Login Attempts for SSH (Scored) | a mistake can block sign-in or start-up |
| 6.5 | Disable Rhost-based Authentication for SSH (Scored) | a mistake can block sign-in or start-up |
| 6.6 | Disable root login for SSH (Scored) | a mistake can block sign-in or start-up |
| 6.7 | Blocking Authentication Using Empty/Null Passwords for SSH (Scored) | a mistake can block sign-in or start-up |
| 6.9 | Restrict FTP Use (Scored) | part of it is file content or output, not a command; a mistake can block sign-in or start-up |
| 6.10 | Set Delay between Failed Login Attempts to 4 (Scored) | part of it is file content or output, not a command |
| 6.12 | Set Default Screen Lock for GNOME Users (Scored) | part of it is file content or output, not a command |
| 6.15 | Set Retry Limit for Account Lockout (Scored) | part of it is file content or output, not a command; a mistake can block sign-in or start-up |
| 6.16 | Set EEPROM Security Mode and Log Failed Access (SPARC) (Not Scored) | CIS marks it as Manual |
| 6.17 | Secure the GRUB Menu (Intel) (Scored) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; a mistake can block sign-in or start-up |
| 7.1 | Set Password Expiration Parameters on Active Accounts (Scored) | part of it is file content or output, not a command; a mistake can block sign-in or start-up |
| 7.2 | Set Strong Password Creation Policies (Scored) | part of it is file content or output, not a command; a mistake can block sign-in or start-up |
| 7.3 | Set Default umask for users (Scored) | part of it is file content or output, not a command |
| 7.4 | Set Default File Creation Mask for FTP Users (Scored) | part of it is file content or output, not a command |
| 7.5 | Set "mesg n" as Default for All Users (Scored) | part of it is file content or output, not a command |
| 7.6 | Lock Inactive User Accounts (Scored) | it has a placeholder to fill in; a file has to be edited; the next step depends on what the command shows; a mistake can block sign-in or start-up |
| 8.1 | Create Warnings for Standard Login Services (Scored) | part of it is file content or output, not a command |
| 8.2 | Enable a Warning Banner for the SSH Service (Scored) | a mistake can block sign-in or start-up |
| 9.2 | Verify System File Permissions (Not Scored) | CIS marks it as Manual |
| 9.3 | Verify System Account Default Passwords (Scored) | it has a placeholder to fill in; a mistake can block sign-in or start-up |
| 9.23 | Find SUID/SGID System Executables (Not Scored) | CIS marks it as Manual; part of it is file content or output, not a command; it comes with an example to adapt |
| 10.1 | SN.1 Restrict access to suspend feature (Not Scored) | CIS marks it as Manual |
| 10.2 | SN.2 Remove Support for Internet Services (inetd) (Not Scored) | CIS marks it as Manual |

## Not in the scripts (26)

| Number | Recommendation | Why |
| --- | --- | --- |
| 4.1 | Create CIS Audit Class (Scored) | the benchmark gives no command |
| 4.2 | Enable Auditing of Incoming Network Connections (Scored) | the benchmark gives no command |
| 4.3 | Enable Auditing of File Metadata Modification Events (Scored) | the benchmark gives no command |
| 4.4 | Enable Auditing of Process and Privilege Events (Scored) | the benchmark gives no command |
| 8.3 | Enable a Warning Banner for the GNOME Service (Scored) | the benchmark gives no command |
| 9.4 | Ensure Password Fields are Not Empty (Scored) | the benchmark gives no command |
| 9.5 | Verify No UID 0 Accounts Exist Other than root (Scored) | the benchmark gives no command |
| 9.6 | Ensure root PATH Integrity (Scored) | the benchmark gives no command |
| 9.7 | Check Permissions on User Home Directories (Scored) | the benchmark gives no command |
| 9.8 | Check Permissions on User "." (Hidden) Files (Scored) | the benchmark gives no command |
| 9.9 | Check Permissions on User .netrc Files (Scored) | the benchmark gives no command |
| 9.10 | Check for Presence of User .rhosts Files (Scored) | the benchmark gives no command |
| 9.11 | Check Groups in passwd(4) (Scored) | the benchmark gives no command |
| 9.12 | Check That Users Are Assigned Home Directories (Scored) | the benchmark gives no command |
| 9.13 | Check That Defined Home Directories Exist (Scored) | the benchmark gives no command |
| 9.14 | Check User Home Directory Ownership (Scored) | the benchmark gives no command |
| 9.15 | Check for Duplicate UIDs (Scored) | the benchmark gives no command |
| 9.16 | Check for Duplicate GIDs (Scored) | the benchmark gives no command |
| 9.17 | Check That Reserved UIDs Are Assigned to System Accounts (Scored) | the benchmark gives no command |
| 9.18 | Check for Duplicate User Names (Scored) | the benchmark gives no command |
| 9.19 | Check for Duplicate Group Names (Scored) | the benchmark gives no command |
| 9.20 | Check for Presence of User .netrc Files (Scored) | the benchmark gives no command |
| 9.21 | Check for Presence of User .forward Files (Scored) | the benchmark gives no command |
| 9.22 | Find World Writable Files (Not Scored) | the benchmark gives no command |
| 9.24 | Find Un-owned Files and Directories (Scored) | the benchmark gives no command |
| 9.25 | Find Files and Directories with Extended Attributes (Scored) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
