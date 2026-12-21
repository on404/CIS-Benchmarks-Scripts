# CIS DigitalOcean Services Benchmark v1.0.1

Working files for the CIS DigitalOcean Services Benchmark v1.0.1.

## Files

| File | What it is |
| --- | --- |
| `CIS_DigitalOcean_Services_Benchmark_v1.0.1.xlsx` | All 21 recommendations with their audit and remediation details |
| `CIS_DigitalOcean_Services_Benchmark_v1.0.1.json` | The same recommendations as JSON |
| `l2_digitalocean_services_v1.sh` | Shell script: 0 ready to run, 4 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 7 |
| L2 | 14 |

## Requirements

- The command line for DigitalOcean Services, already signed in to the right account
- Bash

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l2_digitalocean_services_v1.sh --show                 # list the settings and their commands
./l2_digitalocean_services_v1.sh --apply           # run the ready settings
./l2_digitalocean_services_v1.sh --apply --only ID # run one setting, also a review one
./l2_digitalocean_services_v1.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l2_digitalocean_services_v1.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (4)

| Number | Recommendation | Why |
| --- | --- | --- |
| 2.1 | Ensure Backups are Enabled (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; it removes or turns off something in your account; it uses a value that you have to set first; it restarts the computer or removes data |
| 2.5 | Ensure Operating System is Updated (Manual) | CIS marks it as Manual |
| 2.7 | Ensure SSH Keys are Used to Authenticate (Automated) | it also needs file content or a setting that is not a command; it has alternatives or conditions |
| 6.1 | Ensure Drive is Encrypted with LUKS on Top of Volume (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command |

## Not in the scripts (17)

| Number | Recommendation | Why |
| --- | --- | --- |
| 2.2 | Ensure a Firewall is Created (Automated) | the benchmark gives no command |
| 2.3 | Ensure the Droplet is Connected to a Firewall (Automated) | the benchmark gives no command |
| 2.4 | Ensure Operating System on Droplet is Upgraded (Manual) | the benchmark gives no command |
| 2.6 | Ensure Auditd is Enabled (Automated) | the benchmark gives no command |
| 2.8 | Ensure Unused SSH Keys are Deleted (Automated) | the benchmark gives no command |
| 3.1 | Ensure Log Forwarding is Enabled (Manual) | the benchmark gives no command |
| 3.2 | Ensure an Upgrade Window is Defined (Automated) | the benchmark gives no command |
| 3.3 | Ensure High Availability Control Plane is Enabled (Automated) | the benchmark gives no command |
| 4.1 | Ensure Security History is Monitored (Manual) | the benchmark gives no command |
| 4.2 | Ensure Resource Monitoring is Enabled (Automated) | the benchmark gives no command |
| 5.1 | Ensure Access Control to Spaces are Set (Manual) | the benchmark gives no command |
| 5.2 | Ensure Access and Secret Keys are Created (Manual) | the benchmark gives no command |
| 5.3 | Ensure Spaces Bucket Lifecycle Policy is Set (Automated) | the benchmark gives no command |
| 5.4 | Ensure File Listing Permissions are Set (Manual) | the benchmark gives no command |
| 5.5 | Ensure Spaces CDN is Enabled (Manual) | the benchmark gives no command |
| 5.6 | Ensure CORS is Enabled (Manual) | the benchmark gives no command |
| 5.7 | Ensure Unneeded Spaces Bucket are Destroyed (Manual) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
