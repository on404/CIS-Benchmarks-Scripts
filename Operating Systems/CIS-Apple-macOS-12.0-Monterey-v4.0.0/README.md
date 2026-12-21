# CIS Apple macOS 12.0 Monterey Benchmark v4.0.0

Working files for the CIS Apple macOS 12.0 Monterey Benchmark v4.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Apple_macOS_12.0_Monterey_Benchmark_v4.0.0.xlsx` | All 112 recommendations with their audit and remediation details |
| `CIS_Apple_macOS_12.0_Monterey_Benchmark_v4.0.0.json` | The same recommendations as JSON |
| `l1_apple_macos_12_0_monterey_v4.sh` | Shell script: 23 ready to run, 44 to review first |
| `l2_apple_macos_12_0_monterey_v4.sh` | Shell script: 4 ready to run, 13 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 84 |
| L2 | 28 |

## Requirements

- Apple macOS 12.0 Monterey (the script checks this before it changes anything)
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_apple_macos_12_0_monterey_v4.sh --show                 # list the settings and their commands
sudo ./l1_apple_macos_12_0_monterey_v4.sh --apply           # run the ready settings
sudo ./l1_apple_macos_12_0_monterey_v4.sh --apply --only ID # run one setting, also a review one
./l1_apple_macos_12_0_monterey_v4.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_apple_macos_12_0_monterey_v4.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (57)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1 | Ensure All Apple-provided Software Is Current (Automated) | it has a placeholder to fill in; it has alternatives or conditions |
| 2.1.1 | Ensure Show Bluetooth Status in Menu Bar Is Enabled (Automated) | it has a placeholder to fill in; the next step depends on what the command shows |
| 2.1.2 | Ensure Show Wi-Fi status in Menu Bar Is Enabled (Automated) | it has a placeholder to fill in; the next step depends on what the command shows |
| 2.2.1 | Ensure "Set time and date automatically" Is Enabled (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 2.3.1 | Ensure an Inactivity Interval of 20 Minutes Or Less for the Screen Saver Is Enabled (Automated) | it has a placeholder to fill in; it has alternatives or conditions |
| 2.3.2 | Ensure Screen Saver Corners Are Secure (Automated) | it has a placeholder to fill in |
| 2.4.1 | Ensure Remote Apple Events Is Disabled (Automated) | part of it is file content or output, not a command |
| 2.4.3 | Ensure Screen Sharing Is Disabled (Automated) | it can cut off remote access |
| 2.4.5 | Ensure Remote Login Is Disabled (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it can cut off remote access |
| 2.4.7 | Ensure Bluetooth Sharing Is Disabled (Automated) | it has a placeholder to fill in |
| 2.4.9 | Ensure Remote Management Is Disabled (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it restarts the computer or removes data; it can cut off remote access |
| 2.4.11 | Ensure AirDrop Is Disabled When Not Actively Transferring Files (Automated) | it has a placeholder to fill in |
| 2.4.12 | Ensure Media Sharing Is Disabled (Automated) | it has a placeholder to fill in |
| 2.4.13 | Ensure AirPlay Receiver Is Disabled (Automated) | it has a placeholder to fill in; the next step depends on what the command shows |
| 2.5.2.1 | Ensure Firewall Is Enabled (Automated) | it has a placeholder to fill in |
| 2.5.2.2 | Ensure Firewall Stealth Mode Is Enabled (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines |
| 2.5.5 | Ensure Sending Diagnostic and Usage Data to Apple Is Disabled (Automated) | a command was rejoined from several lines; it has a placeholder to fill in |
| 2.5.6 | Ensure Limit Ad Tracking Is Enabled (Automated) | it has a placeholder to fill in |
| 2.5.8 | Ensure a Custom Message for the Login Screen Is Enabled (Automated) | it has a placeholder to fill in |
| 2.5.9 | Ensure an Administrator Password Is Required to Access System-Wide Preferences (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines |
| 2.5.10 | Ensure a Password is Required to Wake the Computer From Sleep or Screen Saver Is Enabled (Automated) | it has a placeholder to fill in |
| 2.8.1.1 | Ensure the OS Is Not Active When Resuming from Standby (Intel) (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 2.8.1.2 | Ensure Sleep and Display Sleep Is Enabled on Apple Silicon Devices (Automated) | it has a placeholder to fill in |
| 2.10 | Audit Siri Settings (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 2.11 | Audit Universal Control Settings (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 2.12 | Audit Touch ID (Manual) | CIS marks it as Manual; it has a placeholder to fill in; the next step depends on what the command shows |
| 3.6 | Ensure Firewall Logging Is Enabled and Configured (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines |
| 5.1.1 | Ensure Home Folders Are Secure (Automated) | it has a placeholder to fill in; it has alternatives or conditions; the next step depends on what the command shows |
| 5.1.2 | Ensure System Integrity Protection Status (SIP) Is Enabled (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines |
| 5.1.3 | Ensure Apple Mobile File Integrity (AMFI) Is Enabled (Automated) | it changes the start-up settings |
| 5.1.5 | Ensure Appropriate Permissions Are Enabled for System Wide Applications (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines |
| 5.1.6 | Ensure No World Writable Files Exist in the System Folder (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines |
| 5.1.7 | Ensure No World Writable Files Exist in the Library Folder (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines |
| 5.2.1 | Ensure Password Account Lockout Threshold Is Configured (Automated) | it has a placeholder to fill in |
| 5.2.2 | Ensure Password Minimum Length Is Configured (Automated) | it has a placeholder to fill in |
| 5.2.3 | Ensure Complex Password Must Contain Alphabetic Characters Is Configured (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 5.2.4 | Ensure Complex Password Must Contain Numeric Character Is Configured (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 5.2.5 | Ensure Complex Password Must Contain Special Character Is Configured (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 5.2.6 | Ensure Complex Password Must Contain Uppercase and Lowercase Characters Is Configured (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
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
| 7.2.1 | Ensure Automatic Opening of Safe Files in Safari Is Disabled (Automated) | it has a placeholder to fill in |
| 7.2.2 | Audit History and Remove History Items (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 7.2.4 | Ensure Warn When Visiting A Fradulent Website in Safari Is Enabled (Automated) | it has a placeholder to fill in |
| 7.2.5 | Ensure Prevent Cross-site Tracking in Safari Is Enabled (Automated) | it has a placeholder to fill in |
| 7.2.6 | Audit Hide IP Address in Safari Setting (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 7.2.7 | Ensure Advertising Privacy Protection in Safari Is Enabled (Automated) | it has a placeholder to fill in |
| 7.2.8 | Ensure Show Full Website Address in Safari Is Enabled (Automated) | it has a placeholder to fill in |

## Not in the scripts (28)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.7 | Ensure Software Update Deferment Is Less Than or Equal to 30 Days (Automated) | there is no Terminal method |
| 1.8 | Ensure Computer Name Does Not Contain PII or Protected Organizational Information (Manual) | there is no Terminal method |
| 1.9 | Ensure the System is Managed by a Mobile Device Management (MDM) Software (Manual) | the benchmark gives no command |
| 2.5.1.1 | Ensure FileVault Is Enabled (Automated) | there is no Terminal method |
| 2.5.1.2 | Ensure all user storage APFS volumes are encrypted (Manual) | the benchmark gives no command |
| 2.5.1.3 | Ensure all user storage CoreStorage volumes are encrypted (Manual) | the benchmark gives no command |
| 2.5.4 | Audit Location Services Access (Manual) | there is no Terminal method |
| 2.6.1.1 | Audit iCloud Keychain (Manual) | there is no Terminal method |
| 2.6.1.2 | Audit iCloud Drive (Manual) | there is no Terminal method |
| 2.6.1.3 | Ensure iCloud Drive Document and Desktop Sync Is Disabled (Automated) | there is no Terminal method |
| 2.6.1.4 | Audit Find My Mac (Manual) | there is no Terminal method |
| 2.6.2 | Audit App Store Password Settings (Manual) | there is no Terminal method |
| 2.7.2 | Ensure Time Machine Volumes Are Encrypted If Time Machine Is Enabled (Automated) | there is no Terminal method |
| 2.9 | Ensure Legacy EFI Is Valid and Updating (Automated) | the benchmark gives no command |
| 2.13 | Audit Notification & Focus Settings (Manual) | there is no Terminal method |
| 2.14 | Audit Passwords System Preference Setting (Manual) | there is no Terminal method |
| 2.15 | Audit Dictation (Manual) | there is no Terminal method |
| 2.16 | Audit Internet Accounts for Authorized Use (Manual) | there is no Terminal method |
| 3.2 | Ensure Security Auditing Flags For User-Attributable Events Are Configured Per Local Organizational Requirements (Automated) | the benchmark gives no command |
| 3.3 | Ensure install.log Is Retained for 365 or More Days and No Maximum Size (Automated) | the benchmark gives no command |
| 3.4 | Ensure Security Auditing Retention Is Enabled (Automated) | the benchmark gives no command |
| 3.7 | Audit Software Inventory (Manual) | the benchmark gives no command |
| 5.1.4 | Ensure Sealed System Volume (SSV) Is Enabled (Automated) | the benchmark gives no command |
| 7.1.1 | Ensure Protect Mail Activity in Mail Is Enabled (Manual) | there is no Terminal method |
| 7.2.3 | Audit Passwords System Preference Setting (Manual) | there is no Terminal method |
| 7.2.9 | Audit AutoFill (Manual) | there is no Terminal method |
| 7.2.10 | Audit Pop-up Windows (Manual) | there is no Terminal method |
| 7.2.11 | Ensure Show Status Bar Is Enabled (Automated) | there is no Terminal method |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
