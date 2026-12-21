# CIS Apple macOS 12.0 Monterey Cloud-tailored Benchmark v1.1.0

Working files for the CIS Apple macOS 12.0 Monterey Cloud-tailored Benchmark v1.1.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Apple_macOS_12.0_Monterey_Cloud-tailored_Benchmark_v1.1.0.xlsx` | All 55 recommendations with their audit and remediation details |
| `CIS_Apple_macOS_12.0_Monterey_Cloud-tailored_Benchmark_v1.1.0.json` | The same recommendations as JSON |
| `l1_apple_macos_12_0_monterey_cloud_tailored_v1.sh` | Shell script: 16 ready to run, 25 to review first |
| `l2_apple_macos_12_0_monterey_cloud_tailored_v1.sh` | Shell script: 2 ready to run, 7 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 45 |
| L2 | 10 |

## Requirements

- Apple macOS 12.0 Monterey Cloud-tailored (the script checks this before it changes anything)
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_apple_macos_12_0_monterey_cloud_tailored_v1.sh --show                 # list the settings and their commands
sudo ./l1_apple_macos_12_0_monterey_cloud_tailored_v1.sh --apply           # run the ready settings
sudo ./l1_apple_macos_12_0_monterey_cloud_tailored_v1.sh --apply --only ID # run one setting, also a review one
./l1_apple_macos_12_0_monterey_cloud_tailored_v1.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_apple_macos_12_0_monterey_cloud_tailored_v1.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (32)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1 | Ensure All Apple-provided Software Is Current (Automated) | it has a placeholder to fill in; it has alternatives or conditions |
| 2.1.1 | Ensure "Set time and date automatically" Is Enabled (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 2.2.1 | Ensure an Inactivity Interval of 20 Minutes Or Less for the Screen Saver Is Enabled (Automated) | it has a placeholder to fill in; it has alternatives or conditions |
| 2.3.1 | Ensure Remote Apple Events Is Disabled (Automated) | part of it is file content or output, not a command |
| 2.4.1.1 | Ensure Firewall Is Enabled (Automated) | it has a placeholder to fill in |
| 2.4.2 | Ensure Sending Diagnostic and Usage Data to Apple Is Disabled (Automated) | a command was rejoined from several lines; it has a placeholder to fill in |
| 2.4.3 | Ensure Limit Ad Tracking Is Enabled (Automated) | it has a placeholder to fill in |
| 2.4.5 | Ensure a Custom Message for the Login Screen Is Enabled (Automated) | it has a placeholder to fill in |
| 2.4.6 | Ensure a Password is Required to Wake the Computer From Sleep or Screen Saver Is Enabled (Automated) | it has a placeholder to fill in |
| 3.6 | Ensure Firewall Logging Is Enabled and Configured (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines |
| 5.1.1 | Ensure Home Folders Are Secure (Automated) | it has a placeholder to fill in; it has alternatives or conditions; the next step depends on what the command shows |
| 5.1.2 | Ensure Apple Mobile File Integrity (AMFI) Is Enabled (Automated) | it changes the start-up settings |
| 5.1.4 | Ensure Appropriate Permissions Are Enabled for System Wide Applications (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines |
| 5.1.5 | Ensure No World Writable Files Exist in the System Folder (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines |
| 5.1.6 | Ensure No World Writable Files Exist in the Library Folder (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines |
| 5.2.1 | Ensure Password Account Lockout Threshold Is Configured (Automated) | it has a placeholder to fill in |
| 5.2.2 | Ensure Password Minimum Length Is Configured (Automated) | it has a placeholder to fill in |
| 5.2.3 | Ensure Complex Password Must Contain Alphabetic Characters Is Configured (Automated) | it has a placeholder to fill in |
| 5.2.4 | Ensure Complex Password Must Contain Numeric Character Is Configured (Automated) | it has a placeholder to fill in |
| 5.2.5 | Ensure Complex Password Must Contain Special Character Is Configured (Automated) | it has a placeholder to fill in |
| 5.2.6 | Ensure Complex Password Must Contain Uppercase and Lowercase Characters Is Configured (Automated) | it has a placeholder to fill in |
| 5.2.7 | Ensure Password Age Is Configured (Automated) | it has a placeholder to fill in |
| 5.2.8 | Ensure Password History Is Configured (Automated) | it has a placeholder to fill in |
| 5.3 | Ensure the Sudo Timeout Period Is Set to Zero (Automated) | it has a placeholder to fill in; a file has to be edited; a mistake can block sign-in or start-up |
| 5.4 | Ensure a Separate Timestamp Is Enabled for Each User/tty Combo (Automated) | it has a placeholder to fill in; a file has to be edited; a mistake can block sign-in or start-up |
| 5.5 | Ensure the "root" Account Is Disabled (Automated) | part of it is file content or output, not a command |
| 5.7 | Ensure an Administrator Account Cannot Log In to Another User's Active and Locked Session (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines |
| 5.8 | Ensure a Login Window Banner Exists (Automated) | a file has to be edited |
| 5.9 | Ensure Users' Accounts Do Not Have a Password Hint (Automated) | it has a placeholder to fill in |
| 5.10 | Ensure Secure Keyboard Entry Terminal.app Is Enabled (Automated) | it has a placeholder to fill in |
| 6.1.5 | Ensure the Guest Home Folder Does Not Exist (Automated) | it restarts the computer or removes data |
| 6.2 | Ensure Show All Filename Extensions Setting is Enabled (Automated) | it has a placeholder to fill in |

## Not in the scripts (5)

| Number | Recommendation | Why |
| --- | --- | --- |
| 2.1.2 | Ensure the Time Service Is Enabled (Automated) | the benchmark gives no command |
| 3.2 | Ensure Security Auditing Flags For User-Attributable Events Are Configured Per Local Organizational Requirements (Automated) | the benchmark gives no command |
| 3.3 | Ensure install.log Is Retained for 365 or More Days and No Maximum Size (Automated) | the benchmark gives no command |
| 3.4 | Ensure Security Auditing Retention Is Enabled (Automated) | the benchmark gives no command |
| 5.1.3 | Ensure Signed System Volume (SSV) Is Enabled (Automated) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
