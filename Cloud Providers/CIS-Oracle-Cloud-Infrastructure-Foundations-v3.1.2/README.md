# CIS Oracle Cloud Infrastructure Foundations Benchmark v3.1.2

Working files for the CIS Oracle Cloud Infrastructure Foundations Benchmark v3.1.2.

## Files

| File | What it is |
| --- | --- |
| `CIS_Oracle_Cloud_Infrastructure_Foundations_Benchmark_v3.1.2.xlsx` | All 54 recommendations with their audit and remediation details |
| `CIS_Oracle_Cloud_Infrastructure_Foundations_Benchmark_v3.1.2.json` | The same recommendations as JSON |
| `l1_oracle_cloud_infrastructure_foundations_v3.sh` | Shell script: 0 ready to run, 33 to review first |
| `l2_oracle_cloud_infrastructure_foundations_v3.sh` | Shell script: 0 ready to run, 6 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 45 |
| L2 | 9 |

## Requirements

- The command line for Oracle Cloud Infrastructure Foundations, already signed in to the right account
- Bash

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_oracle_cloud_infrastructure_foundations_v3.sh --show                 # list the settings and their commands
./l1_oracle_cloud_infrastructure_foundations_v3.sh --apply           # run the ready settings
./l1_oracle_cloud_infrastructure_foundations_v3.sh --apply --only ID # run one setting, also a review one
./l1_oracle_cloud_infrastructure_foundations_v3.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_oracle_cloud_infrastructure_foundations_v3.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (39)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1 | Ensure service level admins are created to manage resources of particular service (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it has alternatives or conditions |
| 1.2 | Ensure permissions on all resources are given only to the tenancy administrator group (Automated) | part of it is file content or output, not a command; it has a placeholder to fill in; it removes or turns off something in your account |
| 1.8 | Ensure user API keys rotate within 90 days (Automated) | a command was rejoined from several lines; it has a placeholder to fill in; it removes or turns off something in your account |
| 1.12 | Ensure API keys are not created for tenancy administrator users (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account |
| 1.16 | Ensure OCI IAM credentials unused for 45 days or more are disabled (Automated) | part of it is file content or output, not a command; it also needs file content or a setting that is not a command |
| 1.17 | Ensure there is only one active API Key for any single OCI IAM user (Automated) | it has a placeholder to fill in; it removes or turns off something in your account |
| 2.1 | Ensure no security lists allow ingress from 0.0.0.0/0 to port 22 (Automated) | a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited; the next step depends on what the command shows; it removes or turns off something in your account |
| 2.2 | Ensure no security lists allow ingress from 0.0.0.0/0 to port 3389 (Automated) | a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited; the next step depends on what the command shows; it removes or turns off something in your account |
| 2.3 | Ensure no network security groups allow ingress from 0.0.0.0/0 to port 22 (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account |
| 2.4 | Ensure no network security groups allow ingress from 0.0.0.0/0 to port 3389 (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; it removes or turns off something in your account |
| 2.6 | Ensure Oracle Integration Cloud (OIC) access is restricted to allowed sources. (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it also needs file content or a setting that is not a command; a file has to be edited; the next step depends on what the command shows |
| 2.7 | Ensure Oracle Analytics Cloud (OAC) access is restricted to allowed sources or deployed within a Virtual Cloud Network. (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited; the next step depends on what the command shows |
| 2.8 | Ensure Oracle Autonomous Shared Databases (ADB) access is restricted to allowed sources or deployed within a Virtual Cloud Network (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited; the next step depends on what the command shows |
| 3.1 | Ensure Compute Instance Legacy Metadata service endpoint is disabled (Automated) | a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited |
| 4.1 | Ensure default tags are used on resources (Automated) | a command was rejoined from several lines; it has a placeholder to fill in |
| 4.2 | Create at least one notification topic and subscription to receive monitoring alerts (Automated) | a command was rejoined from several lines; part of it is file content or output, not a command; it has a placeholder to fill in |
| 4.3 | Ensure a notification is configured for Identity Provider changes (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 4.4 | Ensure a notification is configured for IdP group mapping changes (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 4.5 | Ensure a notification is configured for IAM group changes (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 4.6 | Ensure a notification is configured for IAM policy changes (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 4.7 | Ensure a notification is configured for user changes (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 4.8 | Ensure a notification is configured for VCN changes (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 4.9 | Ensure a notification is configured for changes to route tables (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 4.10 | Ensure a notification is configured for security list changes (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 4.11 | Ensure a notification is configured for network security group changes (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 4.12 | Ensure a notification is configured for changes to network gateways (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 4.14 | Ensure Cloud Guard is enabled in the root compartment of the tenancy (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 4.15 | Ensure a notification is configured for Oracle Cloud Guard problems detected (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 4.16 | Ensure customer created Customer Managed Key (CMK) is rotated at least annually (Automated) | part of it is file content or output, not a command; it has a placeholder to fill in |
| 4.17 | Ensure write level Object Storage logging is enabled for all buckets (Automated) | a command was rejoined from several lines; part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 4.18 | Ensure a notification is configured for Local OCI User Authentication (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 5.1.1 | Ensure no Object Storage buckets are publicly visible. (Automated) | a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited |
| 5.1.2 | Ensure Object Storage Buckets are encrypted with a Customer Managed Key (CMK). (Automated) | part of it is file content or output, not a command; it has a placeholder to fill in |
| 5.1.3 | Ensure Versioning is Enabled for Object Storage Buckets (Automated) | it has a placeholder to fill in; a file has to be edited |
| 5.2.1 | Ensure Block Volumes are encrypted with Customer Managed Keys (CMK). (Automated) | it has a placeholder to fill in |
| 5.2.2 | Ensure boot volumes are encrypted with Customer Managed Key (CMK). (Automated) | a command was rejoined from several lines; it has a placeholder to fill in |
| 5.3.1 | Ensure File Storage Systems are encrypted with Customer Managed Keys (CMK) (Automated) | it has a placeholder to fill in; a file has to be edited |
| 6.1 | Create at least one compartment in your tenancy to store cloud resources (Automated) | part of it is file content or output, not a command; it has a placeholder to fill in |
| 6.2 | Ensure no resources are created in the root compartment (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |

## Not in the scripts (15)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.3 | Ensure IAM administrators cannot update tenancy Administrators group (Automated) | the benchmark gives no command |
| 1.4 | Ensure IAM password policy requires minimum length of 14 or greater (Automated) | the benchmark gives no command |
| 1.5 | Ensure IAM password policy expires passwords within 365 days (Manual) | the benchmark gives no command |
| 1.6 | Ensure IAM password policy prevents password reuse (Manual) | the benchmark gives no command |
| 1.7 | Ensure MFA is enabled for all users with a console password (Automated) | the benchmark gives no command |
| 1.9 | Ensure user customer secret keys rotate every 90 days (Automated) | the benchmark gives no command |
| 1.10 | Ensure user auth tokens rotate within 90 days or less (Automated) | the benchmark gives no command |
| 1.11 | Ensure user IAM Database Passwords rotate within 90 days (Manual) | the benchmark gives no command |
| 1.13 | Ensure all OCI IAM local user accounts have a valid and current email address (Manual) | the benchmark gives no command |
| 1.14 | Ensure Instance Principal authentication is used for OCI instances, OCI Cloud Databases and OCI Functions to access OCI resources. (Manual) | the benchmark gives no command |
| 1.15 | Ensure storage service-level admins cannot delete resources they manage. (Manual) | the benchmark gives no command |
| 2.5 | Ensure the default security list of every VCN restricts all traffic except ICMP within VCN (Automated) | the benchmark gives no command |
| 3.2 | Ensure Secure Boot is enabled on Compute Instance (Automated) | the benchmark gives no command |
| 3.3 | Ensure In-transit Encryption is enabled on Compute Instance (Automated) | the benchmark gives no command |
| 4.13 | Ensure VCN flow logging is enabled for all subnets (Automated) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
