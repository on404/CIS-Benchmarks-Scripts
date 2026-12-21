# CIS IBM Cloud Foundations Benchmark v2.0.0

Working files for the CIS IBM Cloud Foundations Benchmark v2.0.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_IBM_Cloud_Foundations_Benchmark_v2.0.0.xlsx` | All 73 recommendations with their audit and remediation details |
| `CIS_IBM_Cloud_Foundations_Benchmark_v2.0.0.json` | The same recommendations as JSON |
| `l1_ibm_cloud_foundations_v2.sh` | Shell script: 0 ready to run, 8 to review first |
| `l2_ibm_cloud_foundations_v2.sh` | Shell script: 0 ready to run, 3 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 53 |
| L2 | 20 |

## Requirements

- The command line for IBM Cloud Foundations, already signed in to the right account
- Bash

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_ibm_cloud_foundations_v2.sh --show                 # list the settings and their commands
./l1_ibm_cloud_foundations_v2.sh --apply           # run the ready settings
./l1_ibm_cloud_foundations_v2.sh --apply --only ID # run one setting, also a review one
./l1_ibm_cloud_foundations_v2.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_ibm_cloud_foundations_v2.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (11)

| Number | Recommendation | Why |
| --- | --- | --- |
| 2.1.4 | Ensure Cloud Object Storage bucket access is restricted by using IAM and S3 access control (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited |
| 4.1 | Ensure IBM Cloud Databases disk encryption is enabled with customer managed keys (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in |
| 4.2 | Ensure network access to IBM Cloud Databases service is set to be exposed on “Private end points only” (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; it has alternatives or conditions |
| 4.3 | Ensure incoming connections are limited to allowed sources (Manual) | CIS marks it as Manual; a command was rejoined from several lines |
| 6.1.3 | Ensure DDoS protection is Active on IBM Cloud Internet Services (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 7.1.1 | Ensure data in Kubernetes secrets is encrypted using a Key Management Service (KMS) provider (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in |
| 7.1.2 | Ensure TLS 1.2+ for all inbound traffic at IBM Cloud Kubernetes Service Ingress (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited |
| 7.1.3 | Ensure IBM Cloud Kubernetes Service worker nodes are updated to the latest version to ensure patching of vulnerabilities (Automated) | a command was rejoined from several lines; it has a placeholder to fill in |
| 7.1.4 | Ensure IBM Cloud Kubernetes Service cluster has image pull secrets enabled (Automated) | it has a placeholder to fill in |
| 7.1.5 | Ensure IBM Cloud Kubernetes Service clusters have the monitoring service enabled (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 7.1.6 | Ensure IBM Cloud Kubernetes Service clusters have the logging service enabled (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it has alternatives or conditions |

## Not in the scripts (62)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1 | Monitor account owner for frequent, unexpected, or unauthorized logins (Manual) | the benchmark gives no command |
| 1.2 | Ensure API keys unused for 180 days are detected and optionally disabled (Manual) | the benchmark gives no command |
| 1.3 | Ensure API keys are rotated every 90 days (Manual) | the benchmark gives no command |
| 1.4 | Restrict user API key creation and service ID creation in the account via IAM roles (Manual) | the benchmark gives no command |
| 1.5 | Ensure no owner account API key exists (Manual) | the benchmark gives no command |
| 1.6 | Ensure multi-factor authentication (MFA) is enabled for all users in account (Manual) | the benchmark gives no command |
| 1.7 | Ensure multi-factor authentication (MFA) is enabled for the account owner and all administrative users (Manual) | the benchmark gives no command |
| 1.8 | Ensure multi-factor authentication (MFA) is enabled at the account level (Manual) | the benchmark gives no command |
| 1.9 | Ensure contact email is valid (Manual) | the benchmark gives no command |
| 1.10 | Ensure contact phone number is valid (Manual) | the benchmark gives no command |
| 1.11 | Ensure Trusted Profiles are used in place of ServiceIDs wherever feasible (Manual) | the benchmark gives no command |
| 1.12 | Ensure Context-Based Restrictions are implemented to enforce secure, conditional access to critical resources based on network location, IP range, or identity attributes (Manual) | the benchmark gives no command |
| 1.13 | Ensure limitations on External Identity Interactions are Enabled (Manual) | the benchmark gives no command |
| 1.14 | Ensure IAM users with the same level of access are members of access groups and IAM policies are assigned only to access groups or Trusted Profiles (Manual) | the benchmark gives no command |
| 1.15 | Ensure a support access group has been created to manage incidents with IBM Support (Manual) | the benchmark gives no command |
| 1.16 | Ensure Minimal Number of Users are Granted Administrative Privileges (Manual) | the benchmark gives no command |
| 1.17 | Ensure Minimal Number of Service IDs are Granted Administrative Privileges (Manual) | the benchmark gives no command |
| 1.18 | Ensure IAM Does Not Allow Public Access to Cloud Services (Manual) | the benchmark gives no command |
| 1.19 | Ensure Inactive User Accounts are Suspend (Manual) | the benchmark gives no command |
| 1.20 | Enable audit logging for IBM Cloud Identity and Access Management (Manual) | the benchmark gives no command |
| 2.1.1.1 | Ensure Cloud Object Storage encryption is done with customer managed keys (Manual) | the benchmark gives no command |
| 2.1.1.2 | Ensure Cloud Object Storage Encryption is set to On with BYOK (Manual) | the benchmark gives no command |
| 2.1.1.3 | Ensure Cloud Object Storage Encryption is set to On with KYOK (Manual) | the benchmark gives no command |
| 2.1.2 | Ensure network access for Cloud Object Storage is restricted to specific IP range (Manual) | the benchmark gives no command |
| 2.1.3 | Ensure network access for Cloud Object Storage is set to be exposed only on Private end-points (Manual) | the benchmark gives no command |
| 2.1.5 | Ensure Public (anonymous) Access to IBM Cloud Object Storage buckets is Disabled (Manual) | the benchmark gives no command |
| 2.2.1.1 | Ensure IBM Cloud® Block Storage for Virtual Private Cloud is encrypted with BYOK (Manual) | the benchmark gives no command |
| 2.2.1.2 | Ensure IBM Cloud® Block Storage for Virtual Private Cloud is encrypted with KYOK (Manual) | the benchmark gives no command |
| 2.2.2.1 | Ensure IBM Cloud® File Storage for Virtual Private Cloud is encrypted with provider managed keys (Manual) | the benchmark gives no command |
| 2.2.2.2 | Ensure IBM Cloud® File Storage for Virtual Private Cloud is encrypted with BYOK (Manual) | the benchmark gives no command |
| 2.2.2.3 | Ensure IBM Cloud® File Storage for Virtual Private Cloud is encrypted with KYOK (Manual) | the benchmark gives no command |
| 2.2.3 | Ensure boot volumes are encrypted with Customer managed keys (Manual) | the benchmark gives no command |
| 2.2.4 | Ensure secondary volumes are encrypted with customer managed keys (Manual) | the benchmark gives no command |
| 2.2.5 | Ensure unattached volumes are encrypted with customer managed keys (Manual) | the benchmark gives no command |
| 3.1 | Ensure auditing is configured in the IBM Cloud account (Manual) | the benchmark gives no command |
| 3.2 | Ensure data retention for audit events (Manual) | the benchmark gives no command |
| 3.3 | Ensure that events are collected and processed to identify anomalies or abnormal events (Manual) | the benchmark gives no command |
| 3.4 | Ensure alerts are defined on custom views to notify of unauthorized requests, critical account actions, and high-impact operations in your account (Manual) | the benchmark gives no command |
| 3.5 | Ensure the account owner can login only from a list of authorized countries/IP ranges (Manual) | the benchmark gives no command |
| 3.6 | Ensure Activity Tracker data is encrypted at rest (Manual) | the benchmark gives no command |
| 5.1 | Ensure IBM Cloudant encryption is enabled with customer managed keys (Manual) | the benchmark gives no command |
| 6.1.1 | Enable TLS 1.2 at minimum for all inbound traffic on IBM Cloud Internet Services Proxy (Manual) | the benchmark gives no command |
| 6.1.2 | Ensure Web application firewall is ENABLED in IBM Cloud Internet Services (CIS) (Manual) | the benchmark gives no command |
| 6.2.1 | Ensure no VPC access control lists allow ingress from 0.0.0.0/0 to port 22 (Manual) | the benchmark gives no command |
| 6.2.2 | Ensure the default security group of every VPC restricts all traffic (Manual) | the benchmark gives no command |
| 6.2.3 | Ensure no VPC security groups allow ingress from 0.0.0.0/0 to port 3389 (Manual) | the benchmark gives no command |
| 6.2.4 | Ensure no VPC security groups allow ingress from 0.0.0.0/0 to port 22 (Manual) | the benchmark gives no command |
| 6.2.5 | Ensure no VPC access control lists allow ingress from 0.0.0.0/0 to port 3389 (Manual) | the benchmark gives no command |
| 8.1.1.1 | Ensure IBM Key Protect has automated rotation for customer managed keys enabled (Automated) | the benchmark gives no command |
| 8.1.1.2 | Ensure Keys in the IBM Cloud® Key Protect Service are configured for high availability (Manual) | the benchmark gives no command |
| 8.1.1.3 | Ensure all data stores are encrypted in the IBM Cloud® (Manual) | the benchmark gives no command |
| 8.2.1 | Ensure certificates imported into or generated through IBM Cloud® Secrets Manager are automatically renewed before expiration (Automated) | the benchmark gives no command |
| 8.2.2 | Ensure access settings to secrets follow least privilege rule and allow access for a limited time to applications and non- administrative users as needed (Manual) | the benchmark gives no command |
| 8.2.3 | Ensure notification service is enabled in the IBM Cloud Secrets Manager to notify life cycle events (Manual) | the benchmark gives no command |
| 8.2.4 | Ensure secrets stored in the IBM Cloud® Secrets Manager are rotated periodically (Automated) | the benchmark gives no command |
| 9.1 | Ensure the Default Network Security Group of Every Workspace Restricts All Traffic (Manual) | the benchmark gives no command |
| 9.2 | Ensure no workspace security groups allow ingress from 0.0.0.0/0 to port 3389 (Manual) | the benchmark gives no command |
| 9.3 | Ensure no workspace network security groups allow ingress from 0.0.0.0/0 to port 22 (Manual) | the benchmark gives no command |
| 9.4 | Ensure no workspace network security groups allow inbound traffic from the Internet from 0.0.0.0/0 to any infrastructure ports (Manual) | the benchmark gives no command |
| 9.5 | Ensure no workspace network security groups allow inbound traffic from the Internet from 0.0.0.0/0 to any administrative ports (Manual) | the benchmark gives no command |
| 9.6 | Ensure no workspace network security groups allow inbound traffic from the Internet from 0.0.0.0/0 to any fileshare port (Manual) | the benchmark gives no command |
| 9.7 | Ensure no workspace network security groups allow inbound traffic from the Internet allowing access from 0.0.0.0/0 to telnet port (23) or RSH port (514) (Manual) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
