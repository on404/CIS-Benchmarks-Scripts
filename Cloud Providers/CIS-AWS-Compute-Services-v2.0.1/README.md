# CIS AWS Compute Services Benchmark v2.0.1

Working files for the CIS AWS Compute Services Benchmark v2.0.1.

## Files

| File | What it is |
| --- | --- |
| `CIS_AWS_Compute_Services_Benchmark_v2.0.1.xlsx` | All 82 recommendations with their audit and remediation details |
| `CIS_AWS_Compute_Services_Benchmark_v2.0.1.json` | The same recommendations as JSON |
| `l1_aws_compute_services_v2.sh` | Shell script: 1 ready to run, 26 to review first |
| `l2_aws_compute_services_v2.sh` | Shell script: 0 ready to run, 6 to review first |
| `remediation.md` | Remediation steps and commands for every recommendation |

## Recommendations by level

| Level | Count |
| --- | --- |
| L1 | 72 |
| L2 | 10 |

## Requirements

- The command line for AWS Compute Services, already signed in to the right account
- Bash

## Usage

Test on a virtual machine or take a backup first. Without `--apply` nothing is changed.

```bash
./l1_aws_compute_services_v2.sh --show                 # list the settings and their commands
./l1_aws_compute_services_v2.sh --apply           # run the ready settings
./l1_aws_compute_services_v2.sh --apply --only ID # run one setting, also a review one
./l1_aws_compute_services_v2.sh --check                 # audit: what passes and fails, nothing changed
sudo ./l1_aws_compute_services_v2.sh --undo BACKUP --apply # undo a run from its backup folder
```

Each script holds only its own level, so for Level 2 run the Level 1 script as well.
`remediation.md` has the full steps, including those done in a console or a settings file.

`--apply` saves a copy of `/etc` first and prints the `--undo` command. `--check` tests the settings that have a check and lists the rest to check by hand. **Ready** settings run with `--apply`. **Review** settings need a decision or could lock you out, so they only run when you name them with `--only`.

## Review first (32)

| Number | Recommendation | Why |
| --- | --- | --- |
| 2.1.2 | Ensure Amazon Machine Images (AMIs) are encrypted (Automated) | a command was rejoined from several lines; it has a placeholder to fill in |
| 2.2.1 | Ensure EBS volume encryption is enabled (Automated) | it has a placeholder to fill in |
| 2.2.2 | Ensure Public Access to EBS Snapshots is Disabled (Automated) | it has a placeholder to fill in; it removes or turns off something in your account |
| 2.2.3 | Ensure EBS volume snapshots are encrypted (Automated) | a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account |
| 2.2.4 | Ensure unused EBS volumes are removed (Manual) | CIS marks it as Manual; it has a placeholder to fill in; the next step depends on what the command shows; it removes or turns off something in your account |
| 2.3 | Ensure Tag Policies are Enabled (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 2.6 | Ensure detailed monitoring is enable for production EC2 Instances (Manual) | CIS marks it as Manual; it has a placeholder to fill in |
| 2.8 | Ensure the Use of IMDSv2 is Enforced on All Existing Instances (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it also needs file content or a setting that is not a command |
| 2.10 | Ensure unused ENIs are removed (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it removes or turns off something in your account |
| 2.12 | Ensure EBS volumes attached to an EC2 instance is marked for deletion upon instance termination (Manual) | CIS marks it as Manual; a command was rejoined from several lines |
| 2.14 | Ensure EC2 Auto Scaling Groups Propagate Tags to EC2 Instances that it launches (Automated) | a command was rejoined from several lines; a file has to be edited |
| 3.2 | Ensure 'assignPublicIp' is set to 'DISABLED' for Amazon ECS services (Automated) | part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in |
| 3.8 | Ensure Amazon ECS Fargate services are using the latest Fargate platform version (Automated) | a command was rejoined from several lines; it has a placeholder to fill in |
| 3.9 | Ensure monitoring is enabled for Amazon ECS clusters (Automated) | a command was rejoined from several lines; it has a placeholder to fill in |
| 3.15 | Ensure ECS task definitions use awsvpc network mode (Manual) | CIS marks it as Manual; a command was rejoined from several lines; part of it is file content or output, not a command; it has a placeholder to fill in; a file has to be edited; it uses a value that you have to set first |
| 3.16 | Ensure ECS Exec sessions have audit logging enabled (Manual) | CIS marks it as Manual; a command was rejoined from several lines; part of it is file content or output, not a command; it has a placeholder to fill in; it uses a value that you have to set first |
| 5.3 | Disable SSH and RDP ports for Lightsail instances when not needed. (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in |
| 5.4 | Ensure SSH is restricted to only IP address that should have this access. (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited |
| 5.5 | Ensure RDP is restricted to only IP address that should have this access. (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited |
| 5.8 | Ensure Lightsail instances are attached to the buckets (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; the next step depends on what the command shows |
| 5.9 | Ensure that your Lightsail buckets are not publicly accessible (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in |
| 12.6 | Ensure Lambda functions are not exposed to everyone. (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it removes or turns off something in your account |
| 12.11 | Ensure that the runtime environment versions used for your Lambda functions do not have end of support dates. (Manual) | CIS marks it as Manual; a command was rejoined from several lines; a file has to be edited; the next step depends on what the command shows |
| 12.13 | Ensure Lambda layers are not shared publicly (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; it removes or turns off something in your account; it uses a value that you have to set first |
| 12.14 | Ensure Lambda recursive invocation detection is enabled (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; it uses a value that you have to set first |
| 12.15 | Ensure Lambda function URLs do not use wildcard CORS origins (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; it uses example details, such as a company name or email, to replace with your own; it uses a value that you have to set first |
| 17.1 | Ensure Image Builder distribution configurations do not publicly share AMIs (Manual) | CIS marks it as Manual; a command was rejoined from several lines; part of it is file content or output, not a command; it has a placeholder to fill in; it removes or turns off something in your account; it uses a value that you have to set first |
| 17.2 | Ensure Image Builder pipelines do not disable the built-in security cleanup script (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; it uses a value that you have to set first |
| 18.1 | Ensure ECR repositories have image scanning enabled (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; it uses a value that you have to set first |
| 18.2 | Ensure ECR repositories have lifecycle policies configured (Manual) | CIS marks it as Manual; part of it is file content or output, not a command; it has a placeholder to fill in; it uses a value that you have to set first |
| 18.3 | Ensure ECR repositories use immutable image tags (Manual) | CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; it uses a value that you have to set first |
| 18.4 | Ensure private ECR repositories do not allow public access via resource policies (Manual) | CIS marks it as Manual; it has a placeholder to fill in; it has alternatives or conditions; a file has to be edited; it removes or turns off something in your account; it uses a value that you have to set first |

## Not in the scripts (49)

| Number | Recommendation | Why |
| --- | --- | --- |
| 2.1.1 | Ensure Consistent Naming Convention is used for Organizational AMI (Manual) | the benchmark gives no command |
| 2.1.3 | Ensure Only Approved Amazon Machine Images (AMIs) are Used (Manual) | the benchmark gives no command |
| 2.1.4 | Ensure Images (AMI) are not older than 90 days (Automated) | the benchmark gives no command |
| 2.1.5 | Ensure Images are not Publicly Available (Manual) | the benchmark gives no command |
| 2.2.5 | Ensure attached EBS volumes are encrypted (Manual) | the benchmark gives no command |
| 2.4 | Ensure an Organizational EC2 Tag Policy has been Created (Manual) | the benchmark gives no command |
| 2.5 | Ensure no AWS EC2 Instances are Older than 180 days (Manual) | the benchmark gives no command |
| 2.7 | Ensure Default EC2 Security groups are not being used. (Manual) | the benchmark gives no command |
| 2.9 | Ensure use of AWS Systems Manager to manage EC2 instances (Manual) | the benchmark gives no command |
| 2.11 | Ensure instances stopped for over 90 days are removed (Manual) | the benchmark gives no command |
| 2.13 | Ensure Secrets and Sensitive Data are not stored directly in EC2 User Data (Manual) | the benchmark gives no command |
| 3.1 | Ensure Amazon ECS task definitions using 'host' network mode do not allow privileged or root user access to the host (Automated) | the benchmark gives no command |
| 3.3 | Ensure Amazon ECS task definitions do not have 'pidMode' set to 'host' (Automated) | the benchmark gives no command |
| 3.4 | Ensure Amazon ECS task definitions do not have 'privileged' set to 'true' (Automated) | the benchmark gives no command |
| 3.5 | Ensure 'readonlyRootFilesystem' is set to 'true' for Amazon ECS task definitions (Automated) | the benchmark gives no command |
| 3.6 | Ensure secrets are not passed as container environment variables in Amazon ECS task definitions (Automated) | the benchmark gives no command |
| 3.7 | Ensure logging is configured for Amazon ECS task definitions (Automated) | the benchmark gives no command |
| 3.10 | Ensure Amazon ECS services are tagged (Automated) | the benchmark gives no command |
| 3.11 | Ensure Amazon ECS clusters are tagged (Automated) | the benchmark gives no command |
| 3.12 | Ensure Amazon ECS task definitions are tagged (Automated) | the benchmark gives no command |
| 3.13 | Ensure only trusted images are used with Amazon ECS (Automated) | the benchmark gives no command |
| 3.14 | Ensure 'assignPublicIp' is set to 'DISABLED' for Amazon ECS task sets (Automated) | the benchmark gives no command |
| 5.1 | Apply updates to any apps running in Lightsail (Manual) | the benchmark gives no command |
| 5.2 | Change default Administrator login names and passwords for applications (Manual) | the benchmark gives no command |
| 5.6 | Disable IPv6 Networking if not in use within your organization. (Manual) | the benchmark gives no command |
| 5.7 | Ensure you are using an IAM policy to manage access to buckets in Lightsail. (Manual) | the benchmark gives no command |
| 5.10 | Enable storage bucket access logging (Manual) | the benchmark gives no command |
| 5.11 | Ensure your Windows Server based lightsail instances are updated with the latest security patches. (Manual) | the benchmark gives no command |
| 5.12 | Change the auto-generated password for Windows based instances. (Manual) | the benchmark gives no command |
| 6.1 | Ensure you are using VPC Endpoints for source code access (Manual) | the benchmark gives no command |
| 8.1 | Ensure AWS Batch is configured with AWS Cloudwatch Logs. (Manual) | the benchmark gives no command |
| 8.2 | Ensure Batch roles are configured for cross-service confused deputy prevention (Manual) | the benchmark gives no command |
| 10.1 | Ensure Managed Platform updates is configured (Manual) | the benchmark gives no command |
| 10.2 | Ensure Persistent logs is setup and configured to S3 (Manual) | the benchmark gives no command |
| 10.3 | Ensure access logs are enabled. (Manual) | the benchmark gives no command |
| 10.4 | Ensure that HTTPS is enabled on load balancer (Manual) | the benchmark gives no command |
| 11.1 | Ensure customer-managed keys are used to encrypt AWS Fargate ephemeral storage data for Amazon ECS (Automated) | the benchmark gives no command |
| 12.1 | Ensure AWS Config is Enabled for Lambda and Serverless (Manual) | the benchmark gives no command |
| 12.2 | Ensure Cloudwatch Lambda insights is enabled (Manual) | the benchmark gives no command |
| 12.3 | Ensure AWS Secrets manager is configured and being used by Lambda for databases (Manual) | the benchmark gives no command |
| 12.4 | Ensure least privilege is used with Lambda function access (Manual) | the benchmark gives no command |
| 12.5 | Ensure every Lambda function has its own IAM Role (Manual) | the benchmark gives no command |
| 12.7 | Ensure Lambda functions are referencing active execution roles. (Manual) | the benchmark gives no command |
| 12.8 | Ensure that Code Signing is enabled for Lambda functions. (Manual) | the benchmark gives no command |
| 12.9 | Ensure there are no Lambda functions with admin privileges within your AWS account (Manual) | the benchmark gives no command |
| 12.10 | Ensure Lambda functions do not allow unknown cross account access via permission policies. (Manual) | the benchmark gives no command |
| 12.12 | Ensure encryption in transit is enabled for Lambda environment variables (Manual) | the benchmark gives no command |
| 12.17 | Ensure Lambda functions accessing private resources or sensitive data are deployed within a customer managed VPC (Manual) | the benchmark gives no command |
| 16.1 | Ensure communications between your applications and clients is encrypted. (Manual) | the benchmark gives no command |

## Acknowledgments

Benchmark content is by the [Center for Internet Security (CIS)](https://www.cisecurity.org/cis-benchmarks) and stays under CIS's own terms of use. This repo is not made or endorsed by CIS.
