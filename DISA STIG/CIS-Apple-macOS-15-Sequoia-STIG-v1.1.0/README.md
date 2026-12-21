# CIS Apple macOS 15 (Sequoia) STIG Benchmark v1.1.0

Working files for the CIS Apple macOS 15 (Sequoia) STIG Benchmark v1.1.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Apple_macOS_15_Sequoia_STIG_Benchmark_v1.1.0.xlsx` | All 160 recommendations with their audit and remediation details |
| `CIS_Apple_macOS_15_Sequoia_STIG_Benchmark_v1.1.0.json` | The same recommendations as JSON |
| `cat1_apple_macos_15_sequoia_stig_v1.sh` | Shell script: 1 ready to run, 3 to review first |
| `cat2_apple_macos_15_sequoia_stig_v1.sh` | Shell script: 16 ready to run, 22 to review first |
| `cat3_apple_macos_15_sequoia_stig_v1.sh` | Shell script: 0 ready to run, 2 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| CAT I | 11 |
| CAT II | 147 |
| CAT III | 2 |

## Requirements

- Apple macOS 15 (Sequoia) STIG (the script checks this before it changes anything)
- Bash and sudo rights

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./cat1_apple_macos_15_sequoia_stig_v1.sh --show                 # list the settings and their commands
sudo ./cat1_apple_macos_15_sequoia_stig_v1.sh --apply           # run the ready settings
sudo ./cat1_apple_macos_15_sequoia_stig_v1.sh --apply --only ID # run one setting, also a review one
./cat1_apple_macos_15_sequoia_stig_v1.sh --check                 # audit: what passes and fails, nothing changed
sudo ./cat1_apple_macos_15_sequoia_stig_v1.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (27)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.11 | APPL-15-000024 The macOS system must enforce SSH to display a policy banner. (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; a mistake can block sign-in or start-up |
| 1.16 | APPL-15-000051 The macOS system must configure SSHD ClientAliveInterval to 900. (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; a mistake can block sign-in or start-up |
| 1.19 | APPL-15-000054 The macOS system must limit SSHD to FIPS-compliant connections. (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it can cut off remote access; a mistake can block sign-in or start-up |
| 1.20 | APPL-15-000057 The macOS system must limit SSH to FIPS-compliant connections. (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it can cut off remote access |
| 1.25 | APPL-15-000110 The macOS system must configure the SSH ServerAliveInterval to 900. (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines |
| 1.28 | APPL-15-000140 The macOS system must set SSH Active Server Alive Maximum to 0. (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines |
| 1.32 | APPL-15-000190 The macOS system must configure sudo to log events. (Automated) | a command was rejoined from several lines; a mistake can block sign-in or start-up |
| 1.35 | APPL-15-001003 The macOS system must enable security auditing. (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines |
| 1.36 | APPL-15-001010 The macOS system must be configured to shut down upon audit failure. (Manual) | CIS marks it as Manual; a command was rejoined from several lines |
| 1.48 | APPL-15-001029 The macOS system must configure audit retention to seven days. (Automated) | a command was rejoined from several lines |
| 1.49 | APPL-15-001031 The macOS system must configure audit failure notification. (Automated) | a command was rejoined from several lines |
| 1.51 | APPL-15-001030 The macOS system must configure audit capacity warning. (Automated) | a command was rejoined from several lines |
| 1.58 | APPL-15-001150 The macOS system must disable password authentication for SSH. (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; a mistake can block sign-in or start-up |
| 1.61 | APPL-15-002004 The macOS system must disable Location Services. (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines |
| 1.76 | APPL-15-002022 The macOS system must disable Remote Apple Events. (Automated) | part of it is file content or output, not a command |
| 1.88 | APPL-15-002050 The macOS system must disable Screen Sharing and Apple Remote Desktop. (Automated) | it can cut off remote access |
| 1.95 | APPL-15-002068 The macOS system must secure users' home folders. (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; the next step depends on what the command shows |
| 1.127 | APPL-15-003050 The macOS system must enforce multifactor authentication for login. (Automated) | part of it is file content or output, not a command; a mistake can block sign-in or start-up |
| 1.128 | APPL-15-003051 The macOS system must enforce multifactor authentication for the su command. (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; a mistake can block sign-in or start-up |
| 1.129 | APPL-15-003052 The macOS system must enforce multifactor authentication for privilege escalation through the sudo command. (Automated) | part of it is file content or output, not a command; a mistake can block sign-in or start-up |
| 1.133 | APPL-15-004001 The macOS system must configure Apple System Log (ASL) files owned by root and group to wheel. (Automated) | a command was rejoined from several lines |
| 1.134 | APPL-15-004002 The macOS system must configure Apple System Log (ASL) files to mode 640 or less permissive. (Automated) | a command was rejoined from several lines |
| 1.135 | APPL-15-004022 The macOS system must require users to reauthenticate for privilege escalation when using the "sudo" command. (Automated) | a command was rejoined from several lines; a mistake can block sign-in or start-up |
| 1.136 | APPL-15-004030 The macOS system must configure system log files owned by root and group to wheel. (Automated) | a command was rejoined from several lines |
| 1.137 | APPL-15-004040 The macOS system must configure system log files to mode 640 or less permissive. (Automated) | a command was rejoined from several lines |
| 1.138 | APPL-15-004050 The macOS system must configure install.log retention to 365. (Automated) | a command was rejoined from several lines |
| 1.139 | APPL-15-004060 The macOS system must configure sudoers timestamp type. (Automated) | a command was rejoined from several lines; a mistake can block sign-in or start-up |

## Not in the scripts (116)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1 | APPL-15-000001 The macOS system must prevent Apple Watch from terminating a session lock. (Automated) | the benchmark gives no command |
| 1.2 | APPL-15-000002 The macOS system must enforce screen saver password. (Automated) | the benchmark gives no command |
| 1.3 | APPL-15-000003 The macOS system must enforce session lock no more than five seconds after screen saver is started. (Automated) | the benchmark gives no command |
| 1.4 | APPL-15-000005 The macOS system must configure user session lock when a smart token is removed. (Automated) | the benchmark gives no command |
| 1.5 | APPL-15-000007 The macOS system must disable hot corners. (Automated) | the benchmark gives no command |
| 1.6 | APPL-15-000009 The macOS system must prevent AdminHostInfo from being available at LoginWindow. (Automated) | the benchmark gives no command |
| 1.7 | APPL-15-000012 The macOS system must automatically remove or disable temporary or emergency user accounts within 72 hours. (Manual) | the benchmark gives no command |
| 1.8 | APPL-15-000014 The macOS system must enforce time synchronization. (Automated) | the benchmark gives no command |
| 1.9 | APPL-15-000022 The macOS system must limit consecutive failed login attempts to three. (Automated) | the benchmark gives no command |
| 1.10 | APPL-15-000023 The macOS system must display a policy banner at remote login. (Automated) | the benchmark gives no command |
| 1.12 | APPL-15-000025 The macOS system must display the Standard Mandatory DOD Notice and Consent Banner at the login window. (Automated) | the benchmark gives no command |
| 1.14 | APPL-15-000031 The macOS system must configure the audit log folder to not contain access control lists (ACLs). (Automated) | the benchmark gives no command |
| 1.15 | APPL-15-000033 The macOS system must disable FileVault automatic login. (Automated) | the benchmark gives no command |
| 1.17 | APPL-15-000052 The macOS system must configure SSHD ClientAliveCountMax to 1. (Automated) | the benchmark gives no command |
| 1.18 | APPL-15-000053 The macOS system must set login grace time to 30. (Automated) | the benchmark gives no command |
| 1.21 | APPL-15-000060 The macOS system must set account lockout time to 15 minutes. (Automated) | the benchmark gives no command |
| 1.22 | APPL-15-000070 The macOS system must enforce screen saver timeout. (Automated) | the benchmark gives no command |
| 1.23 | APPL-15-000090 The macOS system must disable login to other users' active and locked sessions. (Automated) | the benchmark gives no command |
| 1.24 | APPL-15-000100 The macOS system must disable root login. (Automated) | the benchmark gives no command |
| 1.26 | APPL-15-000120 The macOS system must configure SSHD channel timeout to 900. (Automated) | the benchmark gives no command |
| 1.27 | APPL-15-000130 The macOS system must configure SSHD unused connection timeout to 900. (Automated) | the benchmark gives no command |
| 1.29 | APPL-15-000160 The macOS system must enforce auto logout after 86400 seconds of inactivity. (Automated) | the benchmark gives no command |
| 1.30 | APPL-15-000170 The macOS system must be configured to use an authorized time server. (Manual) | the benchmark gives no command |
| 1.33 | APPL-15-001001 The macOS system must be configured to audit all administrative action events. (Automated) | the benchmark gives no command |
| 1.34 | APPL-15-001002 The macOS system must be configured to audit all login and logout events. (Automated) | the benchmark gives no command |
| 1.43 | APPL-15-001021 The macOS system must be configured to audit all changes of object attributes. (Automated) | the benchmark gives no command |
| 1.44 | APPL-15-001022 The macOS system must be configured to audit all failed read actions on the system. (Automated) | the benchmark gives no command |
| 1.45 | APPL-15-001023 The macOS system must be configured to audit all failed write actions on the system. (Automated) | the benchmark gives no command |
| 1.46 | APPL-15-001020 The macOS system must be configured to audit all deletions of object attributes. (Automated) | the benchmark gives no command |
| 1.47 | APPL-15-001024 The macOS system must be configured to audit all failed program execution on the system. (Automated) | the benchmark gives no command |
| 1.50 | APPL-15-001044 The macOS system must be configured to audit all authorization and authentication events. (Automated) | the benchmark gives no command |
| 1.52 | APPL-15-001060 The macOS system must set smart card certificate trust to moderate. (Automated) | the benchmark gives no command |
| 1.53 | APPL-15-001100 The macOS system must disable root login for SSH. (Automated) | the benchmark gives no command |
| 1.63 | APPL-15-002005 The macOS system must disable Bonjour multicast. (Automated) | the benchmark gives no command |
| 1.64 | APPL-15-002007 The macOS system must disable Internet Sharing. (Automated) | the benchmark gives no command |
| 1.66 | APPL-15-002009 The macOS system must disable AirDrop. (Automated) | the benchmark gives no command |
| 1.67 | APPL-15-002010 The macOS system must disable FaceTime.app. (Automated) | the benchmark gives no command |
| 1.68 | APPL-15-002012 The macOS system must disable the iCloud Calendar services. (Automated) | the benchmark gives no command |
| 1.69 | APPL-15-002013 The macOS system must disable iCloud Reminders. (Automated) | the benchmark gives no command |
| 1.70 | APPL-15-002014 The macOS system must disable iCloud Address Book. (Automated) | the benchmark gives no command |
| 1.71 | APPL-15-002015 The macOS system must disable iCloud Mail. (Automated) | the benchmark gives no command |
| 1.72 | APPL-15-002016 The macOS system must disable iCloud Notes. (Automated) | the benchmark gives no command |
| 1.73 | APPL-15-002020 The macOS system must disable Siri. (Automated) | the benchmark gives no command |
| 1.74 | APPL-15-002017 The macOS system must disable the camera. (Automated) | the benchmark gives no command |
| 1.75 | APPL-15-002021 The macOS system must disable sending diagnostic and usage data to Apple. (Automated) | the benchmark gives no command |
| 1.77 | APPL-15-002024 The macOS system must disable sending search data from Spotlight to Apple. (Automated) | the benchmark gives no command |
| 1.78 | APPL-15-002023 The macOS system must disable sending audio recordings and transcripts to Apple. (Automated) | the benchmark gives no command |
| 1.79 | APPL-15-002035 The macOS system must disable Apple ID setup during Setup Assistant. (Automated) | the benchmark gives no command |
| 1.80 | APPL-15-002036 The macOS system must disable Privacy Setup services during Setup Assistant. (Automated) | the benchmark gives no command |
| 1.82 | APPL-15-002037 The macOS system must disable iCloud storage setup during Setup Assistant. (Automated) | the benchmark gives no command |
| 1.83 | APPL-15-002039 The macOS system must disable Siri Setup during Setup Assistant. (Automated) | the benchmark gives no command |
| 1.84 | APPL-15-002040 The macOS system must disable iCloud Keychain Sync. (Automated) | the benchmark gives no command |
| 1.85 | APPL-15-002041 The macOS system must disable iCloud Document Sync. (Automated) | the benchmark gives no command |
| 1.86 | APPL-15-002042 The macOS system must disable iCloud Bookmarks. (Automated) | the benchmark gives no command |
| 1.87 | APPL-15-002043 The macOS system must disable iCloud Photo Library. (Automated) | the benchmark gives no command |
| 1.89 | APPL-15-002052 The macOS system must disable the System Settings pane for Wallet and Apple Pay. (Automated) | the benchmark gives no command |
| 1.90 | APPL-15-002062 The macOS system must disable Bluetooth when no approved device is connected. (Automated) | the benchmark gives no command |
| 1.91 | APPL-15-002064 The macOS system must enable gatekeeper. (Automated) | the benchmark gives no command |
| 1.92 | APPL-15-002053 The macOS system must disable the system settings pane for Siri. (Automated) | the benchmark gives no command |
| 1.93 | APPL-15-002060 The macOS system must apply gatekeeper settings to block applications from unidentified developers. (Automated) | the benchmark gives no command |
| 1.94 | APPL-15-002063 The macOS system must disable the guest account. (Automated) | the benchmark gives no command |
| 1.96 | APPL-15-002066 The macOS system must disable unattended or automatic login to the system. (Automated) | the benchmark gives no command |
| 1.97 | APPL-15-002069 The macOS system must require an administrator password to modify systemwide preferences. (Automated) | the benchmark gives no command |
| 1.98 | APPL-15-002080 The macOS system must disable Airplay Receiver. (Automated) | the benchmark gives no command |
| 1.99 | APPL-15-002090 The macOS system must disable TouchID for unlocking the device. (Automated) | the benchmark gives no command |
| 1.100 | APPL-15-002100 The macOS system must disable Media Sharing. (Automated) | the benchmark gives no command |
| 1.101 | APPL-15-002110 The macOS system must disable Bluetooth Sharing. (Automated) | the benchmark gives no command |
| 1.102 | APPL-15-002120 The macOS system must disable AppleID and internet Account Modification. (Automated) | the benchmark gives no command |
| 1.103 | APPL-15-002140 The macOS system must disable Content Caching service. (Automated) | the benchmark gives no command |
| 1.104 | APPL-15-002150 The macOS system must disable iCloud Desktop and Document folder sync. (Automated) | the benchmark gives no command |
| 1.105 | APPL-15-002160 The macOS system must disable iCloud Game Center. (Automated) | the benchmark gives no command |
| 1.106 | APPL-15-002170 The macOS system must disable iCloud Private Relay. (Automated) | the benchmark gives no command |
| 1.107 | APPL-15-002180 The macOS system must disable Find My service. (Automated) | the benchmark gives no command |
| 1.108 | APPL-15-002200 The macOS system must disable Personalized Advertising. (Automated) | the benchmark gives no command |
| 1.109 | APPL-15-002210 The macOS system must disable sending Siri and Dictation information to Apple. (Automated) | the benchmark gives no command |
| 1.110 | APPL-15-002220 The macOS system must enforce On Device Dictation. (Automated) | the benchmark gives no command |
| 1.111 | APPL-15-002230 The macOS system must disable Dictation. (Automated) | the benchmark gives no command |
| 1.112 | APPL-15-002240 The macOS system must disable Printer Sharing. (Automated) | the benchmark gives no command |
| 1.113 | APPL-15-002250 The macOS system must disable Remote Management. (Automated) | the benchmark gives no command |
| 1.114 | APPL-15-002260 The macOS system must disable the Bluetooth System Settings pane. (Automated) | the benchmark gives no command |
| 1.115 | APPL-15-002270 The macOS system must disable the iCloud Freeform services. (Automated) | the benchmark gives no command |
| 1.116 | APPL-15-002271 The macOS system must disable iPhone Mirroring. (Automated) | the benchmark gives no command |
| 1.117 | APPL-15-003001 The macOS system must issue or obtain public key certificates from an approved service provider. (Manual) | the benchmark gives no command |
| 1.118 | APPL-15-003007 The macOS system must require that passwords contain a minimum of one numeric character. (Automated) | the benchmark gives no command |
| 1.119 | APPL-15-003008 The macOS system must restrict maximum password lifetime to 60 days. (Automated) | the benchmark gives no command |
| 1.120 | APPL-15-003010 The macOS system must require a minimum password length of 14 characters. (Automated) | the benchmark gives no command |
| 1.121 | APPL-15-003011 The macOS system must require that passwords contain a minimum of one special character. (Automated) | the benchmark gives no command |
| 1.122 | APPL-15-003012 The macOS system must disable password hints. (Automated) | the benchmark gives no command |
| 1.123 | APPL-15-003013 The macOS system must enable firmware password. (Manual) | the benchmark gives no command |
| 1.124 | APPL-15-003014 The macOS system must remove password hints from user accounts. (Automated) | the benchmark gives no command |
| 1.125 | APPL-15-003020 The macOS system must enforce smart card authentication. (Automated) | the benchmark gives no command |
| 1.126 | APPL-15-003030 The macOS system must allow smart card authentication. (Automated) | the benchmark gives no command |
| 1.130 | APPL-15-003060 The macOS system must require that passwords contain a minimum of one lowercase character and one uppercase character. (Automated) | the benchmark gives no command |
| 1.131 | APPL-15-003070 The macOS system must set minimum password lifetime to 24 hours. (Automated) | the benchmark gives no command |
| 1.132 | APPL-15-003080 The macOS system must disable accounts after 35 days of inactivity. (Automated) | the benchmark gives no command |
| 1.140 | APPL-15-005001 The macOS system must ensure System Integrity Protection is enabled. (Automated) | the benchmark gives no command |
| 1.141 | APPL-15-005020 The macOS system must enforce FileVault. (Automated) | the benchmark gives no command |
| 1.142 | APPL-15-005050 The macOS system must enable macOS Application Firewall. (Automated) | the benchmark gives no command |
| 1.143 | APPL-15-005052 The macOS system must configure the login window to prompt for username and password. (Automated) | the benchmark gives no command |
| 1.144 | APPL-15-005054 The macOS system must disable the TouchID prompt during Setup Assistant. (Automated) | the benchmark gives no command |
| 1.145 | APPL-15-005055 The macOS system must disable the Screen Time prompt during Setup Assistant. (Automated) | the benchmark gives no command |
| 1.146 | APPL-15-005056 The macOS system must disable Unlock with Apple Watch during Setup Assistant. (Automated) | the benchmark gives no command |
| 1.147 | APPL-15-005058 The macOS system must disable Handoff. (Automated) | the benchmark gives no command |
| 1.148 | APPL-15-005060 The macOS system must disable proximity-based password sharing requests. (Automated) | the benchmark gives no command |
| 1.149 | APPL-15-005061 The macOS system must disable Erase Content and Settings. (Automated) | the benchmark gives no command |
| 1.150 | APPL-15-005070 The macOS system must enable Authenticated Root. (Automated) | the benchmark gives no command |
| 1.151 | APPL-15-005080 The macOS system must prohibit user installation of software into /users/. (Automated) | the benchmark gives no command |
| 1.152 | APPL-15-005090 The macOS system must authorize USB devices before allowing connection. (Automated) | the benchmark gives no command |
| 1.153 | APPL-15-005100 The macOS system must ensure Secure Boot level is set to "full". (Automated) | the benchmark gives no command |
| 1.154 | APPL-15-005110 The macOS system must enforce enrollment in Mobile Device Management (MDM). (Automated) | the benchmark gives no command |
| 1.155 | APPL-15-005120 The macOS system must enable Recovery Lock. (Automated) | the benchmark gives no command |
| 1.156 | APPL-15-005130 The macOS system must enforce installation of XProtect Remediator and Gatekeeper updates automatically. (Automated) | the benchmark gives no command |
| 1.157 | APPL-15-005140 The macOS system must disable Genmoji. (Automated) | the benchmark gives no command |
| 1.158 | APPL-15-005150 The macOS system must disable Apple Intelligence Image Generation. (Automated) | the benchmark gives no command |
| 1.159 | APPL-15-005160 The macOS system must disable Apple Intelligence Writing Tools. (Automated) | the benchmark gives no command |
| 1.160 | APPL-15-999999 The macOS system must install security-relevant software updates within 30 days unless the time period is directed by an authoritative source (e.g., IAVM, CTOs, DTMs, STIGs). (Manual) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
