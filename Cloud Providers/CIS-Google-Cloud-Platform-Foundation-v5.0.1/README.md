# CIS Google Cloud Platform Foundation Benchmark v5.0.1

Working files for the CIS Google Cloud Platform Foundation Benchmark v5.0.1.

## Files

| File | What it is |
| --- | --- |
| `CIS_Google_Cloud_Platform_Foundation_Benchmark_v5.0.1.xlsx` | All 93 recommendations with their audit and remediation details |
| `CIS_Google_Cloud_Platform_Foundation_Benchmark_v5.0.1.json` | The same recommendations as JSON |
| `l1_google_cloud_platform_foundation_v5.sh` | Shell script: 1 ready to run, 44 to review first |
| `l2_google_cloud_platform_foundation_v5.sh` | Shell script: 0 ready to run, 23 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 54 |
| L2 | 39 |

## Requirements

- The command line for Google Cloud Platform Foundation, already signed in to the right account
- Bash

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_google_cloud_platform_foundation_v5.sh --show                 # list the settings and their commands
./l1_google_cloud_platform_foundation_v5.sh --apply           # run the ready settings
./l1_google_cloud_platform_foundation_v5.sh --apply --only ID # run one setting, also a review one
./l1_google_cloud_platform_foundation_v5.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_google_cloud_platform_foundation_v5.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (67)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.5 | Ensure That There Are Only GCP-Managed Service Account Keys for Each Service Account (Automated) | part of it is file content or output, not a command; it has a placeholder to fill in; a file has to be edited; it removes or turns off something in your account |
| 1.6 | Ensure That Service Accounts Have No Admin Privileges (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited |
| 1.7 | Ensure That IAM Users Are Not Assigned the Service Account User or Service Account Token Creator Roles at Project Level (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 1.10 | Ensure That Cloud KMS Cryptokeys Are Not Anonymously or Publicly Accessible (Automated) | a command was rejoined from several lines; it has a placeholder to fill in; it removes or turns off something in your account |
| 1.11 | Ensure KMS Encryption Keys Are Rotated Within a Period of 90 Days (Automated) | a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited |
| 1.13 | Ensure API Keys Only Exist for Active Services (Automated) | it has a placeholder to fill in; it removes or turns off something in your account |
| 1.15 | Ensure API Keys Are Restricted to Only APIs That Application Needs Access (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 1.16 | Ensure API Keys Are Rotated Every 90 Days (Automated) | it has a placeholder to fill in; it removes or turns off something in your account |
| 1.17 | Ensure Essential Contacts is Configured for Organization (Automated) | it has a placeholder to fill in |
| 1.18 | Ensure Secrets are Not Stored in Cloud Functions Environment Variables by Using Secret Manager (Manual) | CIS marks it as Manual; it has a placeholder to fill in; a file has to be edited; the next step depends on what the command shows; it removes or turns off something in your account |
| 2.1 | Ensure That Cloud Audit Logging Is Configured Properly (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it has alternatives or conditions; a file has to be edited |
| 2.3 | Ensure That Sinks Are Configured for All Log Entries (Automated) | a command was rejoined from several lines; it has a placeholder to fill in |
| 2.4 | Ensure That Retention Policies on Cloud Storage Buckets Used for Exporting Logs Are Configured Using Bucket Lock (Automated) | a command was rejoined from several lines; it has a placeholder to fill in |
| 2.13 | Ensure That Cloud DNS Logging Is Enabled for All VPC Networks (Automated) | a command was rejoined from several lines; it has a placeholder to fill in |
| 2.16 | Ensure 'Access Approval' is 'Enabled' (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 2.17 | Ensure Logging is enabled for HTTP(S) Load Balancer (Automated) | a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited |
| 3.1 | Ensure That the Default Network Does Not Exist in a Project (Automated) | it has a placeholder to fill in; it removes or turns off something in your account |
| 3.2 | Ensure Legacy Networks Do Not Exist for Older Projects (Automated) | a command was rejoined from several lines; it has a placeholder to fill in; it has alternatives or conditions; it removes or turns off something in your account |
| 3.3 | Ensure That DNSSEC Is Enabled for Cloud DNS (Automated) | it has a placeholder to fill in |
| 3.4 | Ensure That RSASHA1 Is Not Used for the Key-Signing Key in Cloud DNS DNSSEC (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 3.5 | Ensure That RSASHA1 Is Not Used for the Zone-Signing Key in Cloud DNS DNSSEC (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 3.6 | Ensure That SSH Access Is Restricted From the Internet (Automated) | a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited |
| 3.7 | Ensure That RDP Access Is Restricted From the Internet (Automated) | a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited |
| 3.8 | Ensure VPC Service Controls Is Enabled for Supported Google Cloud Services (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 3.9 | Ensure Private Service Connect is Used for Access to Google APIs (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; it stops this computer from passing on network traffic, which Docker and virtual machines need |
| 3.10 | Ensure that VPC Flow Logs is Enabled for Every Subnet in a VPC Network (Automated) | a command was rejoined from several lines; it has a placeholder to fill in |
| 3.11 | Ensure No HTTPS or SSL Proxy Load Balancers Permit SSL Policies With Weak Cipher Suites (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it has alternatives or conditions |
| 4.1 | Ensure That Instances Are Not Configured To Use the Default Service Account (Automated) | a command was rejoined from several lines; it has a placeholder to fill in |
| 4.2 | Ensure That Instances Are Not Configured To Use the Default Service Account With Full Access to All Cloud APIs (Automated) | a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited |
| 4.3 | Ensure “Block Project-Wide SSH Keys” Is Enabled for VM Instances (Automated) | a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited |
| 4.4 | Ensure Oslogin Is Enabled for a Project (Automated) | it has a placeholder to fill in; a file has to be edited; it removes or turns off something in your account |
| 4.5 | Ensure ‘Enable Connecting to Serial Ports’ Is Not Enabled for VM Instance (Automated) | a command was rejoined from several lines; it has a placeholder to fill in |
| 4.6 | Ensure That IP Forwarding Is Not Enabled on Instances (Automated) | it has a placeholder to fill in; a file has to be edited |
| 4.7 | Ensure VM Disks for Critical VMs Are Encrypted With Customer-Supplied Encryption Keys (CSEK) (Automated) | it has a placeholder to fill in |
| 4.8 | Ensure Compute Instances Are Launched With Shielded VM Enabled (Automated) | a command was rejoined from several lines; it has a placeholder to fill in; it has alternatives or conditions |
| 4.9 | Ensure That Compute Instances Do Not Have Public IP Addresses (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; it removes or turns off something in your account |
| 4.11 | Ensure That Compute Instances Have Confidential Computing Enabled (Automated) | a command was rejoined from several lines; it has a placeholder to fill in |
| 4.12 | Ensure the Latest Operating System Updates Are Installed On Your Virtual Machines in All Projects (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited |
| 5.1 | Ensure That Cloud Storage Bucket Is Not Anonymously or Publicly Accessible (Automated) | it has a placeholder to fill in |
| 5.2 | Ensure That Cloud Storage Buckets Have Uniform Bucket- Level Access Enabled (Automated) | it has a placeholder to fill in; a file has to be edited |
| 6.1.1 | Ensure That a MySQL Instance Does Not Allow Anyone To Connect With Administrative Privileges (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 6.1.2 | Ensure ‘Skip_show_database’ Database Flag for Cloud SQL MySQL Instance Is Set to ‘On’ (Automated) | it has a placeholder to fill in; a file has to be edited |
| 6.1.3 | Ensure That the ‘Local_infile’ Database Flag for a Cloud SQL MySQL Instance Is Set to ‘Off’ (Automated) | it has a placeholder to fill in; a file has to be edited |
| 6.2.1 | Ensure ‘Log_error_verbosity’ Database Flag for Cloud SQL PostgreSQL Instance Is Set to ‘DEFAULT’ or Stricter (Automated) | a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited |
| 6.2.2 | Ensure That the ‘Log_connections’ Database Flag for Cloud SQL PostgreSQL Instance Is Set to ‘On’ (Automated) | it has a placeholder to fill in; a file has to be edited |
| 6.2.3 | Ensure That the ‘Log_disconnections’ Database Flag for Cloud SQL PostgreSQL Instance Is Set to ‘On’ (Automated) | it has a placeholder to fill in; a file has to be edited |
| 6.2.4 | Ensure ‘Log_statement’ Database Flag for Cloud SQL PostgreSQL Instance Is Set Appropriately (Automated) | a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited |
| 6.2.5 | Ensure that the ‘Log_min_messages’ Flag for a Cloud SQL PostgreSQL Instance is set at minimum to 'Warning' (Automated) | a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited |
| 6.2.6 | Ensure ‘Log_min_error_statement’ Database Flag for Cloud SQL PostgreSQL Instance Is Set to ‘Error’ or Stricter (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited |
| 6.2.7 | Ensure That the ‘Log_min_duration_statement’ Database Flag for Cloud SQL PostgreSQL Instance Is Set to '-1' (Disabled) (Automated) | a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited |
| 6.2.8 | Ensure That 'cloudsql.enable_pgaudit' Database Flag for each Cloud Sql Postgresql Instance Is Set to 'on' For Centralized Logging (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited |
| 6.3.1 | Ensure 'external scripts enabled' Database Flag for Cloud SQL SQL Server Instance Is Set to 'off' (Automated) | a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited |
| 6.3.2 | Ensure 'cross db ownership chaining' Database Flag for Cloud SQL SQL Server Instance Is Set to 'off' (Automated) | a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited |
| 6.3.3 | Ensure 'user Connections' Database Flag for Cloud SQL SQL Server Instance Is Set to a Non-limiting Value (Automated) | a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited |
| 6.3.4 | Ensure 'user options' Database Flag for Cloud SQL SQL Server Instance Is Not Configured (Automated) | a command was rejoined from several lines; it has a placeholder to fill in; it has alternatives or conditions; a file has to be edited |
| 6.3.5 | Ensure 'remote access' Database Flag for Cloud SQL SQL Server Instance Is Set to 'off' (Automated) | it has a placeholder to fill in; a file has to be edited |
| 6.3.6 | Ensure '3625 (trace flag)' Database Flag for all Cloud SQL SQL Server Instances Is Set to 'on' (Automated) | it has a placeholder to fill in; a file has to be edited |
| 6.3.7 | Ensure 'contained database authentication' Database Flag for Cloud SQL SQL Server Instance Is Set to 'off' (Automated) | a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited |
| 6.4 | Ensure That the Cloud SQL Database Instance Requires All Incoming Connections To Use SSL (Automated) | it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 6.5 | Ensure That Cloud SQL Database Instances Do Not Implicitly Whitelist All Public IP Addresses (Automated) | a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited |
| 6.6 | Ensure Cloud SQL Database Instances Have IAM Database Authentication Enabled (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 6.7 | Ensure That Cloud SQL Database Instances Do Not Have Public IPs (Automated) | a command was rejoined from several lines; it has a placeholder to fill in |
| 6.8 | Ensure That Cloud SQL Database Instances Are Configured With Automated Backups (Automated) | a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited |
| 6.9 | Ensure Cloud SQL Database Instances Have Deletion Protection Enabled (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 7.1 | Ensure That BigQuery Datasets Are Not Anonymously or Publicly Accessible (Automated) | it has a placeholder to fill in |
| 7.2 | Ensure That All BigQuery Tables Are Encrypted With Customer-Managed Encryption Key (CMEK) (Automated) | a command was rejoined from several lines; it has a placeholder to fill in |
| 8.1 | Ensure that Dataproc Cluster is encrypted using Customer- Managed Encryption Key (Automated) | a command was rejoined from several lines; it has a placeholder to fill in; it removes or turns off something in your account |

## Not in the scripts (25)

| Number | Recommendation | Why |
| --- | --- | --- |
| 1.1.1 | Ensure Super Admin Email Address Is Not Tied To A Single User (Manual) | the benchmark gives no command |
| 1.1.2 | Ensure Super Admin Account Is Not Used For Google Cloud Administration (Manual) | the benchmark gives no command |
| 1.1.3 | Ensure Folders Are Structured By Environment And Sensitivity (Manual) | the benchmark gives no command |
| 1.1.4 | Ensure Organization Policies Are Configured For Centralized Constraints (Manual) | the benchmark gives no command |
| 1.2 | Ensure that Corporate Login Credentials are Used (Manual) | the benchmark gives no command |
| 1.3 | Ensure that Multi-Factor Authentication is 'Enabled' for All Non-Service Accounts (Manual) | the benchmark gives no command |
| 1.4 | Ensure that Security Key Enforcement is Enabled for All Admin Accounts (Manual) | the benchmark gives no command |
| 1.8 | Ensure User-Managed/External Keys for Service Accounts Are Rotated Every 90 Days or Fewer (Automated) | the benchmark gives no command |
| 1.9 | Ensure That Separation of Duties Is Enforced While Assigning Service Account Related Roles to Users (Automated) | the benchmark gives no command |
| 1.12 | Ensure That Separation of Duties Is Enforced While Assigning KMS Related Roles to Users (Automated) | the benchmark gives no command |
| 1.14 | Ensure API Keys Are Restricted To Use by Only Specified Hosts and Apps (Manual) | the benchmark gives no command |
| 2.2 | Ensure Google Workspace/Cloud Identity Data Sharing with Google Cloud is Enabled for Admin Audit Logging (Manual) | the benchmark gives no command |
| 2.5 | Ensure Log Metric Filter and Alerts Exist for Project Ownership Assignments/Changes (Automated) | the benchmark gives no command |
| 2.6 | Ensure That the Log Metric Filter and Alerts Exist for Audit Configuration Changes (Automated) | the benchmark gives no command |
| 2.7 | Ensure That the Log Metric Filter and Alerts Exist for Custom Role Changes (Automated) | the benchmark gives no command |
| 2.8 | Ensure That the Log Metric Filter and Alerts Exist for VPC Network Firewall Rule Changes (Automated) | the benchmark gives no command |
| 2.9 | Ensure That the Log Metric Filter and Alerts Exist for VPC Network Route Changes (Automated) | the benchmark gives no command |
| 2.10 | Ensure That the Log Metric Filter and Alerts Exist for VPC Network Changes (Automated) | the benchmark gives no command |
| 2.11 | Ensure That the Log Metric Filter and Alerts Exist for Cloud Storage IAM Permission Changes (Automated) | the benchmark gives no command |
| 2.12 | Ensure That the Log Metric Filter and Alerts Exist for SQL Instance Configuration Changes (Automated) | the benchmark gives no command |
| 2.15 | Ensure 'Access Transparency' is 'Enabled' (Manual) | the benchmark gives no command |
| 3.12 | Use Identity Aware Proxy (IAP) to Ensure Only Traffic From Google IP Addresses are 'Allowed' (Manual) | the benchmark gives no command |
| 4.10 | Ensure That App Engine Applications Enforce HTTPS Connections (Manual) | the benchmark gives no command |
| 7.3 | Ensure That a Default Customer-Managed Encryption Key (CMEK) Is Specified for All BigQuery Data Sets (Automated) | the benchmark gives no command |
| 7.4 | Ensure all data in BigQuery has been classified (Manual) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
