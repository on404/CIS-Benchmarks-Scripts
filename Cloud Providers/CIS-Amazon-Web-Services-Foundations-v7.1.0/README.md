# CIS Amazon Web Services Foundations Benchmark v7.1.0

Working files for the CIS Amazon Web Services Foundations Benchmark v7.1.0.

## Files

| File | What it is |
| --- | --- |
| `CIS_Amazon_Web_Services_Foundations_Benchmark_v7.1.0.xlsx` | All 94 recommendations with their audit and remediation details |
| `CIS_Amazon_Web_Services_Foundations_Benchmark_v7.1.0.json` | The same recommendations as JSON |
| `l1_amazon_web_services_foundations_v7.sh` | Shell script: 2 ready to run, 41 to review first |
| `l2_amazon_web_services_foundations_v7.sh` | Shell script: 1 ready to run, 33 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 49 |
| L2 | 45 |

## Requirements

- The command line for Amazon Web Services Foundations, already signed in to the right account
- Bash

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_amazon_web_services_foundations_v7.sh --show                 # list the settings and their commands
./l1_amazon_web_services_foundations_v7.sh --apply           # run the ready settings
./l1_amazon_web_services_foundations_v7.sh --apply --only ID # run one setting, also a review one
./l1_amazon_web_services_foundations_v7.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_amazon_web_services_foundations_v7.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (74)

| Number | Recommendation | Why |
| --- | --- | --- |
| 2.2 | Maintain current AWS account contact details (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it has a placeholder to fill in; a file has to be edited |
| 2.3 | Ensure security contact information is registered (Manual) | CIS marks it as Manual; a command was rejoined from several lines |
| 2.7 | Eliminate use of the 'root' user for administrative and daily tasks (Manual) | CIS marks it as Manual; it removes or turns off something in your account |
| 2.11 | Ensure credentials unused for 45 days or more are disabled (Automated) | it has a placeholder to fill in; it removes or turns off something in your account |
| 2.12 | Ensure access keys are rotated every 90 days or less (Automated) | a command was rejoined from several lines; it has a placeholder to fill in; it removes or turns off something in your account |
| 2.13 | Ensure IAM users receive permissions only through groups (Automated) | it has a placeholder to fill in; it removes or turns off something in your account |
| 2.14 | Ensure IAM policies that allow full "*:*" administrative privileges are not attached (Automated) | it has a placeholder to fill in; it has alternatives or conditions; it removes or turns off something in your account |
| 2.15 | Ensure a support role has been created to manage incidents with AWS Support (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 2.16 | Ensure IAM instance roles are used for AWS resource access from instances (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 2.17 | Ensure that all expired SSL/TLS certificates stored in AWS IAM are removed (Automated) | it has a placeholder to fill in; it removes or turns off something in your account |
| 2.18 | Ensure that IAM External Access Analyzer is enabled for all regions (Automated) | a command was rejoined from several lines; it has a placeholder to fill in |
| 2.20 | Ensure access to AWSCloudShellFullAccess is restricted (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; it removes or turns off something in your account |
| 2.21 | Ensure AWS resource policies do not allow unrestricted access using "Principal": "*" (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command |
| 3.1.1 | Ensure S3 Bucket Policy is set to deny HTTP requests (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it has alternatives or conditions |
| 3.1.2 | Ensure MFA Delete is enabled on S3 buckets (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 3.1.4 | Ensure that S3 is configured with 'Block Public Access' enabled (Automated) | a command was rejoined from several lines; part of it is file content or output, not a command; it has a placeholder to fill in; a file has to be edited |
| 3.2.1 | Ensure that encryption-at-rest is enabled for RDS instances (Automated) | a command was rejoined from several lines; part of it is file content or output, not a command; it has a placeholder to fill in; the next step depends on what the command shows |
| 3.2.2 | Ensure the Auto Minor Version Upgrade feature is enabled for RDS instances (Automated) | a command was rejoined from several lines; part of it is file content or output, not a command; it has a placeholder to fill in; the next step depends on what the command shows |
| 3.2.3 | Ensure that RDS instances are not publicly accessible (Automated) | a command was rejoined from several lines; part of it is file content or output, not a command; it has a placeholder to fill in; it has alternatives or conditions; a file has to be edited |
| 3.2.4 | Ensure Multi-AZ deployments are used for enhanced availability in Amazon RDS (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; the next step depends on what the command shows |
| 3.2.5 | Ensure Deletion Protection is Enabled for RDS Instances (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in |
| 3.3.1 | Ensure that encryption is enabled for EFS file systems (Automated) | a command was rejoined from several lines; part of it is file content or output, not a command; it has a placeholder to fill in; the next step depends on what the command shows; it removes or turns off something in your account |
| 4.1 | Ensure CloudTrail is enabled in all regions (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it has a placeholder to fill in |
| 4.2 | Ensure CloudTrail log file validation is enabled (Automated) | a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited |
| 4.3 | Ensure AWS Config is enabled in all regions (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 4.4 | Ensure that server access logging is enabled on the CloudTrail S3 bucket (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited |
| 4.5 | Ensure CloudTrail logs are encrypted at rest using KMS CMKs (Automated) | part of it is file content or output, not a command; it has a placeholder to fill in; a file has to be edited |
| 4.6 | Ensure rotation for customer-created symmetric CMKs is enabled (Automated) | it has a placeholder to fill in |
| 4.7 | Ensure VPC flow logging is enabled in all VPCs (Automated) | a command was rejoined from several lines; part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 4.8 | Ensure that object-level logging for write events is enabled for S3 buckets (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 4.9 | Ensure that object-level logging for read events is enabled for S3 buckets (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 5.1 | Ensure unauthorized API calls are monitored (Manual) | CIS marks it as Manual; a command was rejoined from several lines; part of it is file content or output, not a command; it has a placeholder to fill in |
| 5.2 | Ensure management console sign-in without MFA is monitored (Manual) | CIS marks it as Manual; a command was rejoined from several lines; part of it is file content or output, not a command; it has a placeholder to fill in |
| 5.3 | Ensure usage of the 'root' account is monitored (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in |
| 5.4 | Ensure IAM policy changes are monitored (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in |
| 5.5 | Ensure CloudTrail configuration changes are monitored (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 5.6 | Ensure AWS Management Console authentication failures are monitored (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 5.7 | Ensure disabling or scheduled deletion of customer created CMKs is monitored (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; it removes or turns off something in your account |
| 5.8 | Ensure S3 bucket policy changes are monitored (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 5.9 | Ensure AWS Config configuration changes are monitored (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 5.10 | Ensure security group changes are monitored (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 5.11 | Ensure Network Access Control List (NACL) changes are monitored (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 5.12 | Ensure changes to network gateways are monitored (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 5.13 | Ensure route table changes are monitored (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in |
| 5.14 | Ensure VPC changes are monitored (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 5.15 | Ensure AWS Organizations changes are monitored (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 6.1.1 | Ensure EBS volume encryption is enabled in all regions (Automated) | it has a placeholder to fill in |
| 6.1.2 | Ensure CIFS access is restricted to trusted networks to prevent unauthorized access (Automated) | a command was rejoined from several lines; part of it is file content or output, not a command; it has a placeholder to fill in; a file has to be edited; it removes or turns off something in your account |
| 6.3 | Ensure no security groups allow ingress from 0.0.0.0/0 to remote server administration ports (Automated) | a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited; it removes or turns off something in your account |
| 6.4 | Ensure no security groups allow ingress from ::/0 to remote server administration ports (Automated) | a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited; it removes or turns off something in your account |
| 6.5 | Ensure the default security group of every VPC restricts all traffic (Automated) | a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited; it removes or turns off something in your account |
| 6.6 | Ensure routing tables for VPC peering are "least access" (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; it removes or turns off something in your account |
| 6.7 | Ensure that the EC2 Metadata Service only allows IMDSv2 (Automated) | a command was rejoined from several lines; it has a placeholder to fill in |
| 6.8 | Ensure VPC Endpoints are used for access to AWS Services (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 7.1.1 | Ensure least privilege IAM policies are used for generative AI model invocation (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it has a placeholder to fill in; a file has to be edited; it removes or turns off something in your account |
| 7.1.2 | Ensure separation between generative AI model invocation and model management IAM roles (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in |
| 7.1.3 | Ensure Bedrock Agent execution roles are scoped to least privilege (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 7.1.4 | Ensure service control policies restrict generative AI model invocation to an approved model list (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 7.1.5 | Ensure Bedrock service-role trust policies carry aws:SourceAccount and aws:SourceArn conditions (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 7.1.6 | Ensure Amazon Bedrock long-term API keys are rotated every 90 days or less (Automated) | a command was rejoined from several lines; it has a placeholder to fill in; it removes or turns off something in your account |
| 7.2.1 | Ensure a guardrail is associated with every generative AI invocation point (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it has a placeholder to fill in |
| 7.2.4 | Ensure Amazon Bedrock guardrails enforce content and prompt-attack filters (Automated) | part of it is file content or output, not a command; it has a placeholder to fill in |
| 7.2.5 | Ensure Amazon Bedrock guardrails filter sensitive information for workloads that handle personal data (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it has a placeholder to fill in |
| 7.2.6 | Ensure Bedrock guardrails serving retrieval-augmented workloads applies contextual grounding checks (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it has a placeholder to fill in |
| 7.3.1 | Ensure Amazon Bedrock resources have encryption at rest with appropriate key management (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in |
| 7.3.2 | Ensure Amazon Bedrock account data retention matches the workload's data sensitivity (Manual) | CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 7.4.1 | Ensure CloudTrail captures Amazon Bedrock data-plane events (Automated) | a command was rejoined from several lines; part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 7.4.2 | Ensure Amazon Bedrock model invocation logging is enabled in every operational Region (Automated) | a command was rejoined from several lines; part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account |
| 7.4.3 | Ensure Amazon Bedrock model invocation log destinations protect the sensitive data they receive (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 7.4.4 | Ensure Amazon Bedrock knowledge base ingestion log delivery is enabled (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 7.5.1 | Ensure Amazon Bedrock is accessed through interface VPC endpoints (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 7.5.2 | Ensure Amazon Bedrock jobs run in a private VPC with no public egress (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 7.5.3 | Ensure vector stores backing Amazon Bedrock knowledge bases are not Publicly accessible (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in |
| 7.5.4 | Ensure Amazon Bedrock Marketplace model endpoints are network-isolated and deployed in a VPC (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |

## Not in the scripts (17)

| Number | Recommendation | Why |
| --- | --- | --- |
| 2.1.1 | Ensure centralized root access in AWS Organizations (Manual) | the benchmark gives no command |
| 2.1.2 | Ensure authorization guardrails for all AWS Organization accounts (Manual) | the benchmark gives no command |
| 2.1.3 | Ensure Organizations management account is not used for workloads (Manual) | the benchmark gives no command |
| 2.1.4 | Ensure Organizational Units are structured by environment and sensitivity (Manual) | the benchmark gives no command |
| 2.1.5 | Ensure delegated admin manages AWS Organizations policies (Manual) | the benchmark gives no command |
| 2.1.6 | Ensure delegated admins manage AWS Organizations- integrated services (Manual) | the benchmark gives no command |
| 2.4 | Ensure no 'root' user account access key exists (Automated) | the benchmark gives no command |
| 2.5 | Ensure MFA is enabled for the 'root' user account (Automated) | the benchmark gives no command |
| 2.6 | Ensure hardware MFA is enabled for the 'root' user account (Manual) | the benchmark gives no command |
| 2.10 | Ensure multi-factor authentication (MFA) is enabled for all IAM users that have a console password (Automated) | the benchmark gives no command |
| 2.19 | Ensure IAM users are managed centrally via identity federation or AWS Organizations for multi-account environments (Manual) | the benchmark gives no command |
| 3.1.3 | Ensure all data in Amazon S3 has been discovered, classified, and secured when necessary (Manual) | the benchmark gives no command |
| 3.1.5 | Ensure S3 Buckets Have Encryption at Rest Enabled with Appropriate Key Management (Manual) | the benchmark gives no command |
| 4.10 | Ensure all AWS-managed web front-end services have access logging enabled (Manual) | the benchmark gives no command |
| 6.2 | Ensure no Network ACLs allow ingress from 0.0.0.0/0 to remote server administration ports (Automated) | the benchmark gives no command |
| 7.2.2 | Ensure generative AI environments are monitored for invocation points operating without a guardrail (Manual) | the benchmark gives no command |
| 7.2.3 | Ensure guardrail evaluation occurs independently of agent reasoning for agentic workloads (Manual) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
