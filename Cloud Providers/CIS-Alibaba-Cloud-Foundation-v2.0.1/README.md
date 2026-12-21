# CIS Alibaba Cloud Foundation Benchmark v2.0.1

Working files for the CIS Alibaba Cloud Foundation Benchmark v2.0.1.

## Files

| File | What it is |
| --- | --- |
| `CIS_Alibaba_Cloud_Foundation_Benchmark_v2.0.1.xlsx` | All 85 recommendations with their audit and remediation details |
| `CIS_Alibaba_Cloud_Foundation_Benchmark_v2.0.1.json` | The same recommendations as JSON |
| `l1_alibaba_cloud_foundation_v2.sh` | Shell script: 8 ready to run, 5 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 66 |
| L2 | 19 |

## Requirements

- The command line for Alibaba Cloud Foundation, already signed in to the right account
- Bash

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_alibaba_cloud_foundation_v2.sh --show                 # list the settings and their commands
./l1_alibaba_cloud_foundation_v2.sh --apply           # run the ready settings
./l1_alibaba_cloud_foundation_v2.sh --apply --only ID # run one setting, also a review one
./l1_alibaba_cloud_foundation_v2.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_alibaba_cloud_foundation_v2.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (5)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.5 | Ensure users not logged on for 90 days or longer are disabled for console logon (Automated) | it has a placeholder to fill in |
| 1.6 | Ensure access keys are rotated every 90 days or less (Automated) | a command was rejoined from several lines; it has a placeholder to fill in |
| 1.15 | Ensure RAM policies that allow full "*:*" administrative privileges are not created (Automated) | a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited |
| 1.16 | Ensure RAM policies are attached only to groups or roles (Automated) | a command was rejoined from several lines; it has a placeholder to fill in |
| 2.1 | Ensure that ActionTrail are configured to export copies of all Log entries (Automated) | a command was rejoined from several lines; it has a placeholder to fill in |

## Not in the scripts (72)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1 | Avoid the use of the "root" account (Manual) | the benchmark gives no command |
| 1.2 | Ensure no root account access key exists (Manual) | the benchmark gives no command |
| 1.3 | Ensure MFA is enabled for the "root" account (Manual) | the benchmark gives no command |
| 1.4 | Ensure that multi-factor authentication is enabled for all RAM users that have a console password (Automated) | the benchmark gives no command |
| 2.2 | Ensure the OSS used to store ActionTrail logs is not publicly accessible (Automated) | the benchmark gives no command |
| 2.3 | Ensure audit logs for multiple cloud resources are integrated with Log Service (Manual) | the benchmark gives no command |
| 2.4 | Ensure Log Service is enabled for Container Service for Kubernetes (Manual) | the benchmark gives no command |
| 2.5 | Ensure virtual network flow log service is enabled (Manual) | the benchmark gives no command |
| 2.6 | Ensure Anti-DDoS access and security log service is enabled (Manual) | the benchmark gives no command |
| 2.7 | Ensure Web Application Firewall access and security log service is enabled (Manual) | the benchmark gives no command |
| 2.8 | Ensure Cloud Firewall access and security log analysis is enabled (Manual) | the benchmark gives no command |
| 2.9 | Ensure Security Center Network, Host and Security log analysis is enabled (Manual) | the benchmark gives no command |
| 2.10 | Ensure log monitoring and alerts are set up for RAM Role changes (Manual) | the benchmark gives no command |
| 2.11 | Ensure log monitoring and alerts are set up for Cloud Firewall changes (Manual) | the benchmark gives no command |
| 2.12 | Ensure log monitoring and alerts are set up for VPC network route changes (Manual) | the benchmark gives no command |
| 2.13 | Ensure log monitoring and alerts are set up for VPC changes (Manual) | the benchmark gives no command |
| 2.14 | Ensure log monitoring and alerts are set up for OSS permission changes (Manual) | the benchmark gives no command |
| 2.15 | Ensure log monitoring and alerts are set up for RDS instance configuration changes (Manual) | the benchmark gives no command |
| 2.16 | Ensure a log monitoring and alerts are set up for unauthorized API calls (Manual) | the benchmark gives no command |
| 2.17 | Ensure a log monitoring and alerts are set up for Management Console sign-in without MFA (Manual) | the benchmark gives no command |
| 2.18 | Ensure a log monitoring and alerts are set up for usage of "root" account (Manual) | the benchmark gives no command |
| 2.19 | Ensure a log monitoring and alerts are set up for Management Console authentication failures (Manual) | the benchmark gives no command |
| 2.20 | Ensure a log monitoring and alerts are set up for disabling or deletion of customer created CMKs (Manual) | the benchmark gives no command |
| 2.21 | Ensure a log monitoring and alerts are set up for OSS bucket policy changes (Manual) | the benchmark gives no command |
| 2.22 | Ensure a log monitoring and alerts are set up for security group changes (Manual) | the benchmark gives no command |
| 2.23 | Ensure that Logstore data retention period is set 365 days or greater (Manual) | the benchmark gives no command |
| 3.1 | Ensure legacy networks does not exist (Manual) | the benchmark gives no command |
| 3.2 | Ensure that SSH access is restricted from the internet (Manual) | the benchmark gives no command |
| 3.3 | Ensure VPC flow logging is enabled in all VPCs (Manual) | the benchmark gives no command |
| 3.4 | Ensure routing tables for VPC peering are "least access" (Manual) | the benchmark gives no command |
| 3.5 | Ensure the security group are configured with fine grained rules (Manual) | the benchmark gives no command |
| 4.1 | Ensure that 'Unattached disks' are encrypted (Manual) | the benchmark gives no command |
| 4.2 | Ensure that ‘Virtual Machine’s disk’ are encrypted (Manual) | the benchmark gives no command |
| 4.3 | Ensure no security groups allow ingress from 0.0.0.0/0 to port 22 (Manual) | the benchmark gives no command |
| 4.4 | Ensure no security groups allow ingress from 0.0.0.0/0 to port 3389 (Manual) | the benchmark gives no command |
| 4.5 | Ensure that the latest OS Patches for all Virtual Machines are applied (Manual) | the benchmark gives no command |
| 4.6 | Ensure that the endpoint protection for all Virtual Machines is installed (Manual) | the benchmark gives no command |
| 5.1 | Ensure that OSS bucket is not anonymously or publicly accessible (Automated) | the benchmark gives no command |
| 5.2 | Ensure that there are no publicly accessible objects in storage buckets (Manual) | the benchmark gives no command |
| 5.3 | Ensure that logging is enabled for OSS buckets (Automated) | the benchmark gives no command |
| 5.4 | Ensure that 'Secure transfer required' is set to 'Enabled' (Automated) | the benchmark gives no command |
| 5.5 | Ensure that the shared URL signature expires within an hour (Manual) | the benchmark gives no command |
| 5.6 | Ensure that URL signature is allowed only over https (Manual) | the benchmark gives no command |
| 5.7 | Ensure network access rule for storage bucket is not set to publicly accessible (Automated) | the benchmark gives no command |
| 5.8 | Ensure server-side encryption is set to ‘Encrypt with Service Key’ (Manual) | the benchmark gives no command |
| 5.9 | Ensure server-side encryption is set to ‘Encrypt with BYOK’ (Manual) | the benchmark gives no command |
| 6.1 | Ensure that RDS instance requires all incoming connections to use SSL (Automated) | the benchmark gives no command |
| 6.2 | Ensure that RDS Instances are not open to the world (Automated) | the benchmark gives no command |
| 6.3 | Ensure that 'Auditing' is set to 'On' for applicable database instances (Automated) | the benchmark gives no command |
| 6.4 | Ensure that 'Auditing' Retention is 'greater than 6 months' (Automated) | the benchmark gives no command |
| 6.5 | Ensure that 'TDE' is set to 'Enabled' on for applicable database instance (Automated) | the benchmark gives no command |
| 6.6 | Ensure RDS instance TDE protector is encrypted with BYOK (Use your own key) (Automated) | the benchmark gives no command |
| 6.7 | Ensure parameter 'log_connections' is set to 'ON' for PostgreSQL Database (Automated) | the benchmark gives no command |
| 6.8 | Ensure server parameter 'log_disconnections' is set to 'ON' for PostgreSQL Database Server (Automated) | the benchmark gives no command |
| 6.9 | Ensure server parameter 'log_duration is set to 'ON' for PostgreSQL Database Server (Automated) | the benchmark gives no command |
| 7.1 | Ensure Log Service is set to ‘Enabled’ on Kubernetes Engine Clusters (Automated) | the benchmark gives no command |
| 7.2 | Ensure CloudMonitor is set to Enabled on Kubernetes Engine Clusters (Automated) | the benchmark gives no command |
| 7.3 | Ensure role-based access control (RBAC) authorization is Enabled on Kubernetes Engine Clusters (Automated) | the benchmark gives no command |
| 7.4 | Ensure Cluster Check triggered at least once per week for Kubernetes Clusters (Automated) | the benchmark gives no command |
| 7.5 | Ensure Kubernetes web UI / Dashboard is not enabled (Automated) | the benchmark gives no command |
| 7.6 | Ensure Basic Authentication is not enabled on Kubernetes Engine Clusters (Automated) | the benchmark gives no command |
| 7.7 | Ensure Network policy is enabled on Kubernetes Engine Clusters (Automated) | the benchmark gives no command |
| 7.8 | Ensure ENI multiple IP mode support for Kubernetes Cluster (Automated) | the benchmark gives no command |
| 7.9 | Ensure Kubernetes Cluster is created with Private cluster enabled (Automated) | the benchmark gives no command |
| 8.1 | Ensure that Security Center is Advanced or Enterprise Edition (Automated) | the benchmark gives no command |
| 8.2 | Ensure that all assets are installed with security agent (Automated) | the benchmark gives no command |
| 8.3 | Ensure that Automatic Quarantine is enabled (Manual) | the benchmark gives no command |
| 8.4 | Ensure that Webshell detection is enabled on all web servers (Manual) | the benchmark gives no command |
| 8.5 | Ensure that notification is enabled on all high risk items (Automated) | the benchmark gives no command |
| 8.6 | Ensure that Config Assessment is granted with privilege (Manual) | the benchmark gives no command |
| 8.7 | Ensure that scheduled vulnerability scan is enabled on all servers (Automated) | the benchmark gives no command |
| 8.8 | Ensure that Asset Fingerprint automatically collects asset fingerprint data (Manual) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
