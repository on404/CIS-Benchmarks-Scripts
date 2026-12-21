# CIS AWS End User Compute Services Benchmark v1.2.0

Working files for the CIS AWS End User Compute Services Benchmark v1.2.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_AWS_End_User_Compute_Services_Benchmark_v1.2.0.xlsx` | All 34 recommendations with their audit and remediation details |
| `CIS_AWS_End_User_Compute_Services_Benchmark_v1.2.0.json` | The same recommendations as JSON |
| `l1_aws_end_user_compute_services_v1.sh` | Shell script: 0 ready to run, 7 to review first |
| `l2_aws_end_user_compute_services_v1.sh` | Shell script: 0 ready to run, 1 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 29 |
| L2 | 5 |

## Requirements

- The command line for AWS End User Compute Services, already signed in to the right account
- Bash

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_aws_end_user_compute_services_v1.sh --show                 # list the settings and their commands
./l1_aws_end_user_compute_services_v1.sh --apply           # run the ready settings
./l1_aws_end_user_compute_services_v1.sh --apply --only ID # run one setting, also a review one
./l1_aws_end_user_compute_services_v1.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_aws_end_user_compute_services_v1.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (8)

| Number | Recommendation | Why |
| --- | --- | --- |
| 2.1 | Ensure Administration of WorkSpaces is defined using IAM (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in |
| 2.3 | Ensure WorkSpace volumes are encrypted. (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 2.8 | Ensure the default IP access control group is disassociated. (Automated) | a command was rejoined from several lines; a file has to be edited |
| 2.10 | Ensure that patches and updates are performed on the operating system for Workstations (Automated) | a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited |
| 2.14 | Ensure WorkSpaces that are not being utilized are removed. (Automated) | part of it is file content or output, not a command; it removes or turns off something in your account |
| 2.17 | Ensure WorkSpaces API requests flow through a VPC Endpoint (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command |
| 3.1 | Ensure User Access Logging is enabled (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited |
| 4.2 | Ensure MFA is enabled for WorkDoc users (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |

## Not in the scripts (26)

| Number | Recommendation | Why |
| --- | --- | --- |
| 2.2 | Ensure MFA is enabled for WorkSpaces users (Manual) | the benchmark gives no command |
| 2.4 | Ensure WorkSpaces are deployed in their own virtual private cloud (VPC) (Manual) | the benchmark gives no command |
| 2.5 | Ensure WorkSpaces traffic is controlled and routed through a NAT Gateway. (Manual) | the benchmark gives no command |
| 2.6 | Ensure Web Access to Workspaces is Disabled (Automated) | the benchmark gives no command |
| 2.7 | Ensure access is limited to trusted devices (Manual) | the benchmark gives no command |
| 2.9 | Ensure CloudWatch is set up for WorkSpaces (Manual) | the benchmark gives no command |
| 2.11 | Ensure your WorkSpaces image has the appropriate CIS Operating System Benchmark applied (Manual) | the benchmark gives no command |
| 2.12 | Restrict WorkSpaces Bundle options to organization approved versions (Manual) | the benchmark gives no command |
| 2.13 | Ensure Workspaces images are not older than 90 days. (Manual) | the benchmark gives no command |
| 2.15 | Ensure primary interface ports for Workspaces are not open to all inbound traffic. (Automated) | the benchmark gives no command |
| 2.16 | Ensure FIPS Endpoint encryption is enabled for WorkSpaces. (Manual) | the benchmark gives no command |
| 2.18 | Ensure Radius server is using the recommended security protocol (Automated) | the benchmark gives no command |
| 4.1 | Ensure Administrators of WorkDocs is defined using IAM (Automated) | the benchmark gives no command |
| 4.3 | Ensure Workdocs access is limited to a range of allowable IP addresses (Manual) | the benchmark gives no command |
| 4.4 | Utilize site wide activity feed for monitoring. (Manual) | the benchmark gives no command |
| 4.5 | Ensure new users can only be invited from allowed domains. (Manual) | the benchmark gives no command |
| 4.6 | Ensure only specific users are allowed to invite external users (Manual) | the benchmark gives no command |
| 4.7 | Ensure publicly shareable links is not allowed in WorkDocs (Manual) | the benchmark gives no command |
| 4.8 | Ensure any user that has not accessed WorkDocs in 30 days is set to inactive. (Manual) | the benchmark gives no command |
| 5.1 | Ensure AppStream is utilizing its own virtual private cloud (VPC) (Manual) | the benchmark gives no command |
| 5.2 | Ensure a VPC Endpoint is set for AppStream (Manual) | the benchmark gives no command |
| 5.3 | Ensure maximum session duration is no longer than 10 hours (Automated) | the benchmark gives no command |
| 5.4 | Ensure session disconnect timeout is set to 5 minutes or less (Automated) | the benchmark gives no command |
| 5.5 | Ensure session Idle disconnect timeout is set to 10 minutes or less (Automated) | the benchmark gives no command |
| 5.6 | Ensure internet access is granted and managed through your VPC (Automated) | the benchmark gives no command |
| 5.7 | Ensure Operating system updates are applied to your base image every 30 days. (Manual) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
