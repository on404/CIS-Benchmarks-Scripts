# CIS Apple macOS 15.0 Sequoia Benchmark v3.0.0

Working files for the CIS Apple macOS 15.0 Sequoia Benchmark v3.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Apple_macOS_15.0_Sequoia_Benchmark_v3.0.0.xlsx` | All 130 recommendations with their audit and remediation details |
| `CIS_Apple_macOS_15.0_Sequoia_Benchmark_v3.0.0.json` | The same recommendations as JSON |
| `l1_apple_macos_15_0_sequoia_v3.sh` | Shell script: 20 ready to run, 31 to review first |
| `l2_apple_macos_15_0_sequoia_v3.sh` | Shell script: 4 ready to run, 9 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 92 |
| L2 | 38 |

## Requirements

- Apple macOS 15.0 Sequoia (the script checks this before it changes anything)
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_apple_macos_15_0_sequoia_v3.sh --show                 # list the settings and their commands
sudo ./l1_apple_macos_15_0_sequoia_v3.sh --apply           # run the ready settings
sudo ./l1_apple_macos_15_0_sequoia_v3.sh --apply --only ID # run one setting, also a review one
./l1_apple_macos_15_0_sequoia_v3.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_apple_macos_15_0_sequoia_v3.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (40)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1 | Ensure Apple-provided Software Updates Are Installed (Automated) | it has a placeholder to fill in; it has alternatives or conditions |
| 2.2.2 | Ensure Firewall Stealth Mode Is Enabled (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines |
| 2.3.2.1 | Ensure Set Time and Date Automatically Is Enabled (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 2.3.3.1 | Ensure Screen Sharing Is Disabled (Automated) | it can cut off remote access |
| 2.3.3.4 | Ensure Remote Login Is Disabled (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it can cut off remote access |
| 2.3.3.5 | Ensure Remote Management Is Disabled (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it restarts the computer or removes data; it can cut off remote access |
| 2.3.3.6 | Ensure Remote Apple Events Is Disabled (Automated) | part of it is file content or output, not a command |
| 2.3.3.10 | Ensure Bluetooth Sharing Is Disabled (Automated) | it has a placeholder to fill in |
| 2.6.8 | Ensure an Administrator Password Is Required to Access System-Wide Preferences (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines |
| 2.7.1 | Ensure Screen Saver Hot Corners Are Secure For Current User (Automated) | part of it is file content or output, not a command; it has a placeholder to fill in |
| 2.10.1.1 | Ensure the OS Is Not Active When Resuming from Standby (Intel) (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 2.10.1.2 | Ensure Sleep and Display Sleep Is Enabled on Apple Silicon Devices (Automated) | it has a placeholder to fill in |
| 2.11.2 | Ensure Require Password After Screen Saver Begins or Display Is Turned Off Is Enabled for 5 Seconds or Immediately (Automated) | it has a placeholder to fill in |
| 2.11.3 | Ensure a Custom Message for the Login Screen Is Enabled (Automated) | it has a placeholder to fill in |
| 2.12.1 | Ensure Users' Accounts Do Not Have a Password Hint (Automated) | it has a placeholder to fill in |
| 2.12.2 | Audit Touch ID (Manual) | CIS marks it as Manual; it has a placeholder to fill in; the next step depends on what the command shows |
| 4.3 | Ensure NFS Server Is Disabled (Automated) | it restarts the computer or removes data |
| 5.1.1 | Ensure Home Folders Are Secure (Automated) | it has a placeholder to fill in; it has alternatives or conditions; the next step depends on what the command shows |
| 5.1.2 | Ensure System Integrity Protection Status (SIP) Is Enabled (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines |
| 5.1.3 | Ensure Apple Mobile File Integrity (AMFI) Is Enabled (Automated) | it changes the start-up settings |
| 5.1.5 | Ensure Appropriate Permissions Are Enabled for System Wide Applications (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines |
| 5.1.6 | Ensure No World Writable Folders Exist in the System Folder (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines |
| 5.1.7 | Ensure No World Writable Folders Exist in the Library Folder (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines |
| 5.2.1 | Ensure Password Account Lockout Threshold Is Configured (Automated) | it has a placeholder to fill in |
| 5.2.2 | Ensure Password Minimum Length Is Configured (Automated) | it has a placeholder to fill in |
| 5.2.3 | Ensure Complex Password Must Contain Alphabetic Characters Is Configured (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 5.2.4 | Ensure Complex Password Must Contain Numeric Character Is Configured (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 5.2.5 | Ensure Complex Password Must Contain Special Character Is Configured (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 5.2.6 | Ensure Complex Password Must Contain Uppercase and Lowercase Characters Is Configured (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 5.2.7 | Ensure Password Age Is Configured (Automated) | it has a placeholder to fill in |
| 5.2.8 | Ensure Password History Is Set to at least 24 (Automated) | it has a placeholder to fill in |
| 5.4 | Ensure the Sudo Timeout Period Is Set to Zero (Automated) | it has a placeholder to fill in; a file has to be edited; a mistake can block sign-in or start-up |
| 5.5 | Ensure a Separate Timestamp Is Enabled for Each User/tty Combo (Automated) | it has a placeholder to fill in; a file has to be edited; a mistake can block sign-in or start-up |
| 5.7 | Ensure an Administrator Account Cannot Login to Another User's Active and Locked Session (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines |
| 5.8 | Ensure a Login Window Banner Exists (Automated) | a file has to be edited |
| 5.9 | Ensure the Guest Home Folder Does Not Exist (Automated) | it restarts the computer or removes data |
| 5.10 | Ensure XProtect Is Running and Updated (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 5.11 | Ensure Logging Is Enabled for Sudo (Automated) | a file has to be edited; a mistake can block sign-in or start-up |
| 6.1.1 | Audit Show All Filename Extensions (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 6.3.5 | Audit Hide IP Address in Safari Setting (Manual) | CIS marks it as Manual; it has a placeholder to fill in |

## Not in the scripts (66)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.6 | Ensure Software Update Deferment Is Less Than or Equal to 30 Days (Automated) | there is no Terminal method |
| 2.1.1.1 | Audit iCloud Passwords & Keychain (Manual) | there is no Terminal method |
| 2.1.1.2 | Audit iCloud Drive (Manual) | there is no Terminal method |
| 2.1.1.3 | Ensure iCloud Drive Document and Desktop Sync Is Disabled (Automated) | there is no Terminal method |
| 2.1.1.4 | Audit Security Keys Used With Apple Accounts (Manual) | there is no Terminal method |
| 2.1.1.5 | Audit Freeform Sync to iCloud (Manual) | there is no Terminal method |
| 2.1.1.6 | Audit Find My Mac (Manual) | there is no Terminal method |
| 2.1.2 | Audit App Store Password Settings (Manual) | there is no Terminal method |
| 2.3.1.1 | Ensure AirDrop Is Disabled When Not Actively Transferring Files (Automated) | there is no Terminal method |
| 2.3.1.2 | Ensure AirPlay Receiver Is Disabled (Automated) | there is no Terminal method |
| 2.3.2.2 | Ensure the Time Service Is Enabled (Automated) | the benchmark gives no command |
| 2.3.3.9 | Ensure Media Sharing Is Disabled (Automated) | there is no Terminal method |
| 2.3.3.11 | Ensure Computer Name Does Not Contain PII or Protected Organizational Information (Manual) | there is no Terminal method |
| 2.3.4.1 | Ensure Backup Automatically is Enabled If Time Machine Is Enabled (Automated) | the benchmark gives no command |
| 2.3.4.2 | Ensure Time Machine Volumes Are Encrypted If Time Machine Is Enabled (Automated) | there is no Terminal method |
| 2.3.5.1 | Ensure 'allowUIConfigurationProfileInstallation' Is Set to Disabled (Manual) | there is no Terminal method |
| 2.4.1 | Audit Menu Bar and Control Center Icons (Manual) | there is no Terminal method |
| 2.5.1.1 | Configure Access Apple Private Cloud Compute for Organizational Compliance (Manual) | the benchmark gives no command |
| 2.5.1.2 | Ensure External Intelligence Extensions Is Disabled (Automated) | there is no Terminal method |
| 2.5.1.3 | Ensure Writing Tools Is Disabled (Automated) | there is no Terminal method |
| 2.5.1.4 | Ensure Mail Summarization Is Disabled (Automated) | there is no Terminal method |
| 2.5.1.5 | Ensure Notes Summarization Is Disabled (Automated) | there is no Terminal method |
| 2.5.1.6 | Ensure Safari Reader Summarization Is Disabled (Automated) | there is no Terminal method |
| 2.5.1.7 | Ensure Mail Smart Replies Is Disabled (Automated) | there is no Terminal method |
| 2.5.2.1 | Ensure Siri Is Disabled (Automated) | there is no Terminal method |
| 2.5.2.2 | Ensure Listen for (Siri) Is Disabled (Manual) | there is no Terminal method |
| 2.6.1.3 | Audit Location Services Access (Manual) | there is no Terminal method |
| 2.6.2.1 | Audit Full Disk Access for Applications (Manual) | there is no Terminal method |
| 2.6.3.1 | Ensure Share Mac Analytics Is Disabled (Automated) | there is no Terminal method |
| 2.6.3.2 | Ensure Improve Siri & Dictation Is Disabled (Automated) | there is no Terminal method |
| 2.6.3.3 | Ensure Improve Assistive Voice Features Is Disabled (Automated) | there is no Terminal method |
| 2.6.3.4 | Ensure 'Share with app developers' Is Disabled (Automated) | there is no Terminal method |
| 2.6.3.5 | Ensure Share iCloud Analytics Is Disabled (Manual) | there is no Terminal method |
| 2.6.4 | Ensure Limit Ad Tracking Is Enabled (Automated) | there is no Terminal method |
| 2.6.6 | Ensure FileVault Is Enabled and Cannot be Disabled (Automated) | there is no Terminal method |
| 2.6.7 | Audit Lockdown Mode (Manual) | there is no Terminal method |
| 2.7.2 | Audit iPhone Mirroring (Manual) | there is no Terminal method |
| 2.8.1 | Audit Universal Control Settings (Manual) | there is no Terminal method |
| 2.9.1 | Ensure Help Apple Improve Search Is Disabled (Automated) | there is no Terminal method |
| 2.11.1 | Ensure an Inactivity Interval of 15 Minutes Or Less for the Screen Saver Is Enabled (Automated) | there is no Terminal method |
| 2.13.4 | Ensure Local Admin MCX Bypass Is Disabled (Automated) | there is no Terminal method |
| 2.14.1 | Audit Game Center Settings (Manual) | there is no Terminal method |
| 2.15.1 | Audit Notification Settings (Manual) | there is no Terminal method |
| 2.16.1 | Audit Wallet & Apple Pay Settings (Manual) | there is no Terminal method |
| 2.17.1 | Audit Internet Accounts for Authorized Use (Manual) | there is no Terminal method |
| 2.18.1 | Ensure On-Device Dictation Is Enabled (Automated) | there is no Terminal method |
| 3.2 | Ensure Security Auditing Flags For User-Attributable Events Are Configured Per Local Organizational Requirements (Automated) | the benchmark gives no command |
| 3.3 | Ensure install.log Is Retained for 365 or More Days and No Maximum Size (Automated) | the benchmark gives no command |
| 3.4 | Ensure Security Auditing Logs Are Retained for 30 Days (Automated) | the benchmark gives no command |
| 3.6 | Audit Software Inventory (Manual) | the benchmark gives no command |
| 5.1.4 | Ensure Signed System Volume (SSV) Is Enabled (Automated) | the benchmark gives no command |
| 5.3.1 | Ensure all internal user storage APFS volumes are encrypted (Automated) | the benchmark gives no command |
| 5.3.2 | Ensure all APFS and HFS+ external user storage volumes are encrypted (Automated) | the benchmark gives no command |
| 5.3.3 | Audit Connected FAT32 and ExFAT Drives (Manual) | the benchmark gives no command |
| 6.2.1 | Ensure Protect Mail Activity in Mail Is Enabled (Manual) | there is no Terminal method |
| 6.3.1 | Ensure Automatic Opening of Safe Files in Safari Is Disabled (Automated) | there is no Terminal method |
| 6.3.2 | Audit History and Remove History Items (Manual) | there is no Terminal method |
| 6.3.3 | Ensure Warn When Visiting A Fraudulent Website in Safari Is Enabled (Automated) | there is no Terminal method |
| 6.3.4 | Ensure Prevent Cross-site Tracking in Safari Is Enabled (Automated) | there is no Terminal method |
| 6.3.6 | Ensure Advertising Privacy Protection in Safari Is Enabled (Automated) | there is no Terminal method |
| 6.3.7 | Ensure Show Full Website Address in Safari Is Enabled (Automated) | there is no Terminal method |
| 6.3.8 | Audit AutoFill (Manual) | there is no Terminal method |
| 6.3.9 | Audit Pop-up Windows (Manual) | there is no Terminal method |
| 6.3.10 | Ensure Show Status Bar Is Enabled (Automated) | there is no Terminal method |
| 6.4.1 | Ensure Secure Keyboard Entry Terminal.app Is Enabled (Automated) | there is no Terminal method |
| 6.5.1 | Audit Passwords (Manual) | there is no Terminal method |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
