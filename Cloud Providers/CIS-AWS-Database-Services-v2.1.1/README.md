# CIS AWS Database Services Benchmark v2.1.1

Working files for the CIS AWS Database Services Benchmark v2.1.1.

## Files

| File | What it is |
| --- | --- |
| `CIS_AWS_Database_Services_Benchmark_v2.1.1.xlsx` | All 98 recommendations with their audit and remediation details |
| `CIS_AWS_Database_Services_Benchmark_v2.1.1.json` | The same recommendations as JSON |
| `l1_aws_database_services_v2.sh` | Shell script: 0 ready to run, 81 to review first |
| `l2_aws_database_services_v2.sh` | Shell script: 0 ready to run, 4 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 93 |
| L2 | 5 |

## Requirements

- The command line for AWS Database Services, already signed in to the right account
- Bash

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_aws_database_services_v2.sh --show                 # list the settings and their commands
./l1_aws_database_services_v2.sh --apply           # run the ready settings
./l1_aws_database_services_v2.sh --apply --only ID # run one setting, also a review one
./l1_aws_database_services_v2.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_aws_database_services_v2.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (85)

| Number | Recommendation | Why |
| --- | --- | --- |
| 2.3 | Ensure Data in Transit Encryption is Enforced (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 2.4 | Ensure IAM Roles and Policies are Created (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it has a placeholder to fill in; it removes or turns off something in your account |
| 2.5 | Ensure Database Audit Logging is Enabled (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 2.6 | Ensure Passwords are Regularly Rotated (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 2.9 | Ensure Database is not Publicly accessible (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 2.10 | Ensure Database has IAM Auth is Enabled (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 2.11 | Ensure Database has delete protection enabled (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 3.1 | Ensure to Choose the Appropriate Database Engine (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it has a placeholder to fill in |
| 3.2 | Ensure to Create The Appropriate Deployment Configuration (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it has a placeholder to fill in |
| 3.3 | Ensure to Create a Virtual Private Cloud (VPC) (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 3.4 | Ensure to Configure Security Groups (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it has a placeholder to fill in; it removes or turns off something in your account |
| 3.5 | Enable Encryption at Rest (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 3.6 | Enable Encryption in Transit (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; it has alternatives or conditions |
| 3.7 | Ensure to Implement Access Control and Authentication (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 3.8 | Ensure to Regularly Patch Systems (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 3.9 | Ensure Monitoring and Logging is Enabled (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; it comes with an example to adapt |
| 3.10 | Ensure to Enable Backup and Recovery (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 3.11 | Ensure to Regularly Review Security Configuration (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 3.12 | Ensure Database is not Publicly accessible (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 3.13 | Ensure Database has IAM Auth is Enabled (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 3.14 | Ensure Database has delete protection enabled (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 4.1 | Ensure AWS Identity and Access Management (IAM) is in use (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it removes or turns off something in your account |
| 4.2 | Ensure Fine-Grained Access Control is implemented (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 4.3 | Ensure DynamoDB Encryption at Rest (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 4.4 | Ensure DynamoDB Encryption in Transit (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 4.5 | Ensure VPC Endpoints are configured (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 4.6 | Ensure DynamoDB Streams and AWS Lambda for Automated Compliance Checking is Enabled (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 4.7 | Ensure Monitor and Audit Activity is enabled (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; it comes with an example to adapt |
| 4.8 | Ensure Database has delete protection enabled (Manual) | CIS marks it as Manual |
| 4.9 | Ensure Database has Backup enabled (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it has a placeholder to fill in |
| 5.1 | Ensure Secure Access to ElastiCache (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it removes or turns off something in your account |
| 5.2 | Ensure Network Security is Enabled (Manual) | CIS marks it as Manual; it has a placeholder to fill in; the next step depends on what the command shows |
| 5.4 | Ensure Automatic Updates and Patching are Enabled (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 5.7 | Ensure Security Configurations are Reviewed Regularly (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 5.8 | Ensure Authentication and Access Control is Enabled (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it removes or turns off something in your account |
| 5.9 | Ensure Audit Logging is Enabled (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it has a placeholder to fill in |
| 5.10 | Ensure Security Configurations are Reviewed Regularly (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 5.11 | Ensure ElastiCache has Cluster Mode Enabled (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 5.12 | Ensure ElastiCache is deployed across multiple Availability Zones (AZs) (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 5.13 | Ensure ElastiCache has automatic backups enabled (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in |
| 6.1 | Ensure Network Security is Enabled (Manual) | CIS marks it as Manual; it has a placeholder to fill in; the next step depends on what the command shows |
| 6.2 | Ensure Data at Rest and in Transit is Encrypted (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 6.3 | Ensure Authentication and Access Control is Enabled (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 6.4 | Ensure Audit Logging is Enabled (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 6.5 | Ensure Security Configurations are Reviewed Regularly (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 6.6 | Ensure Monitoring and Alerting is Enabled (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; it comes with an example to adapt |
| 6.7 | Ensure MemoryDB has automatic backups enabled (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 7.3 | Ensure Encryption at Rest is Enabled (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 7.4 | Ensure Encryption in Transit is Enabled (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; it restarts the computer or removes data |
| 7.5 | Ensure to Implement Access Control and Authentication (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 7.6 | Ensure Audit Logging is Enabled (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in |
| 7.7 | Ensure Regular Updates and Patches (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 7.8 | Ensure to Implement Monitoring and Alerting (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it comes with an example to adapt |
| 7.9 | Ensure to Implement Backup and Disaster Recovery (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 7.10 | Ensure to Configure Backup Window (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 7.11 | Ensure to Conduct Security Assessments (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 7.12 | Ensure DocumentDB has delete protection enabled (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 8.1 | Ensure Keyspace Security is Configured (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it removes or turns off something in your account |
| 8.2 | Ensure Network Security is Enabled (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 8.3 | Ensure Data at Rest and in Transit is Encrypted (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in |
| 8.4 | Ensure Amazon Keyspaces tables have Point-in-Time Recovery (PITR) enabled (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 9.1 | Ensure Network Security is Enabled (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 9.2 | Ensure Data at Rest is Encrypted (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 9.3 | Ensure Data in Transit is Encrypted (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; it restarts the computer or removes data |
| 9.4 | Ensure Authentication and Access Control is Enabled (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 9.5 | Ensure Audit Logging is Enabled (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; it restarts the computer or removes data |
| 9.6 | Ensure Security Configurations are Reviewed Regularly (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 9.7 | Ensure Monitoring and Alerting is Enabled (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it comes with an example to adapt |
| 9.8 | Ensure Neptune Database is not Publicly accessible (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in |
| 9.9 | Ensure Neptune Database has automatic backups enabled (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 9.10 | Ensure Database has delete protection enabled (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 10.1 | Ensure Data Ingestion is Secure (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 10.2 | Ensure Data at Rest is Encrypted (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 10.3 | Ensure Encryption in Transit is Configured (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 10.4 | Ensure Access Control and Authentication is Enabled (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it removes or turns off something in your account |
| 10.5 | Ensure Fine-Grained Access Control is Enabled (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 10.6 | Ensure Audit Logging is Enabled (Manual) | CIS marks it as Manual; it has a placeholder to fill in; the next step depends on what the command shows |
| 10.8 | Ensure Monitoring and Alerting is Enabled (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it comes with an example to adapt |
| 10.9 | Ensure to Review and Update the Security Configuration (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 10.10 | Ensure Database has automated Backups enabled (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it has a placeholder to fill in |
| 11.1 | Ensure to Implement Identity and Access Management (IAM) (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it removes or turns off something in your account |
| 11.2 | Ensure Network Access is Secure (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 11.3 | Ensure Data at Rest is Encrypted (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 11.6 | Ensure Monitoring and Logging is Enabled (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it comes with an example to adapt |
| 11.7 | Ensure to Enable Backup and Recovery (Manual) | CIS marks it as Manual; it has a placeholder to fill in |

## Not in the scripts (13)

| Number | Recommendation | Why |
| --- | --- | --- |
| 2.1 | Ensure the Use of Security Groups (Manual) | the benchmark gives no command |
| 2.2 | Ensure Data at Rest is Encrypted (Manual) | the benchmark gives no command |
| 2.7 | Ensure Least Privilege Access (Manual) | the benchmark gives no command |
| 2.8 | Ensure Automatic Backups and Retention Policies are configured (Manual) | the benchmark gives no command |
| 5.3 | Ensure Encryption at Rest and in Transit is configured (Manual) | the benchmark gives no command |
| 5.5 | Ensure Virtual Private Cloud (VPC) is Enabled (Manual) | the benchmark gives no command |
| 5.6 | Ensure Monitoring and Logging is Enabled (Manual) | the benchmark gives no command |
| 7.1 | Ensure Network Architecture Planning (Manual) | the benchmark gives no command |
| 7.2 | Ensure VPC Security is Configured (Manual) | the benchmark gives no command |
| 9.11 | Ensure Neptune DB instances are deployed across multiple Availability Zones (AZs) (Manual) | the benchmark gives no command |
| 10.7 | Ensure Regular Updates and Patches are Installed (Manual) | the benchmark gives no command |
| 11.4 | Ensure Data in Transit is Encrypted (Manual) | the benchmark gives no command |
| 11.5 | Ensure to Implement Access Control and Authentication (Manual) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
