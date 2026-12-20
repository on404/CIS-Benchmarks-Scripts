# Remediation steps - CIS AWS Storage Services Benchmark v1.0.1

Text between `<` and `>` is a placeholder to replace with your own value.

## 2.1 Ensure securing AWS Backups (Manual)

Level: L2

## 2.2 Ensure to create backup template and name (Manual)

Level: L2

The AWS backup vault serves as the storage location for your backups. It's crucial to
manage access to these backups to prevent unauthorized access and ensure data
security.

## 2.3 Ensure to create AWS IAM Policies (Manual)

Level: L2

AWS IAM policies, restricting access to backup resources, and implementing additional
security measures to prevent future incidents.

## 2.4 Ensure to create IAM roles for Backup (Manual)

Level: L2

Assess your organization's needs to determine whether to utilize Service Linked Roles
for AWS backups.

## 2.5 Ensure AWS Backup with Service Linked Roles (Manual)

Level: L2

Assess your organization's needs to determine whether to utilize Service Linked Roles
for AWS backups.

## 3.1 Ensure EC2 instance are created with EBS (Manual)

Level: L2

## 3.2 Ensure configuring Security Groups (Manual)

Level: L2

## 3.3 Ensure the proper configuration of EBS storage (Manual)

Level: L2

1. Open the Amazon EC2 Console: Navigate to the EC2 Dashboard in the AWS
Management Console.
2. Select Volumes: Under the "Elastic Block Store" section, select "Volumes".
3. Create Volume:
• Click on "Create Volume".
• Choose the volume type (e.g., General Purpose SSD (gp2), Provisioned
IOPS SSD (io1), etc.).
• Specify the size and availability zone.
• Optionally, configure additional settings such as IOPS, encryption, and
tags.
4. Attach Volume to Instance:
• Select the volume you created.
• Click on "Actions" and choose "Attach Volume".
• Select the instance to which you want to attach the volume and specify the
device name.
5. Format and Mount the Volume (on the instance):
• Connect to your instance using SSH.
• List available disks using the command: lsblk.
• Format the new volume (e.g., sudo mkfs -t ext4 /dev/xvdf for
ext4 filesystem).
• Create a mount point (e.g., sudo mkdir /mnt/data).
• Mount the volume (e.g., sudo mount /dev/xvdf /mnt/data).
6. Configure Automatic Mounting (optional):
• Edit the /etc/fstab file to add an entry for the new volume to ensure it
mounts automatically on reboot.
• Example entry: /dev/xvdf /mnt/data ext4 defaults,nofail 0
2.
By following these steps, you can effectively configure and manage EBS storage for
your AWS instances.

## 3.4 Ensure the creation of a new volume (Manual)

Level: L2

1. Volume Configurations:
• After configuring your volume, ensure the settings meet your
requirements. To secure your file system and prevent data loss, verify that
the "Delete on Termination" option is set to "no," the volume is encrypted,
and the KMS key is correctly specified. For this EBS instance, we are
using the default KMS key.
2. Availability Zone Consistency:
• Ensure your EBS volume is in the same Availability Zone as your EC2
instance. An EBS volume can only be attached to an EC2 instance within
the same Availability Zone. You can mount and unmount EBS volumes to
any EC2 instance within the same zone as needed.

## 3.5 Ensure creating snapshots of EBS volumes (Manual)

Level: L2

To create an EBS snapshot on AWS, follow these steps:
1. Access the AWS Management Console:
• Log in to your AWS account and navigate to the AWS Management
Console.
2. Navigate to the EC2 Dashboard:
• In the AWS Management Console, select "EC2" from the services menu to
open the EC2 Dashboard.
3. Select the Volume:
• In the left-hand navigation pane, under "Elastic Block Store," click on
"Volumes."
• Find the volume you want to snapshot from the list and select it by clicking
the checkbox next to it.
4. Create a Snapshot:
• With the volume selected, click on the "Actions" button at the top of the
page.
• From the dropdown menu, select "Create Snapshot."
5. Configure the Snapshot:
• In the "Create Snapshot" dialog box, provide a description for the
snapshot. This helps identify the snapshot later.
• Review the volume ID to ensure it is the correct volume.
6. Initiate the Snapshot Creation:
• Click the "Create Snapshot" button to start the snapshot creation process.
7. Monitor the Snapshot:
• Navigate to the "Snapshots" section under "Elastic Block Store" in the left-
hand navigation pane.
• Find your snapshot in the list and monitor its status. The snapshot creation
process might take some time, depending on the size of the volume and
the amount of data.
8. Verify Completion:
• Once the snapshot status changes to "completed," it indicates that the
snapshot has been successfully created and is available for use.
By following these steps, you can create an EBS snapshot to ensure you have a backup
of your volume at a specific point in time.

## 3.6 Ensure Proper IAM Configuration for EC2 Instances (Manual)

Level: L2

1. Restrict Overly Permissive Policies:
• Identify and modify any IAM policies that are overly permissive. Update
policies to grant the least privilege necessary for users to perform their
tasks.
• Use IAM policy simulator to test and validate the changes to ensure they
do not disrupt operations.
2. Enable Multi-Factor Authentication (MFA):
• For all users with console access, enable MFA. This adds an additional
layer of security.
• Navigate to the IAM Dashboard, select "Users," and enable MFA under
the "Security credentials" tab for each user.
3. Rotate Access Keys:
• Regularly rotate access keys for IAM users to reduce the risk of
compromised credentials.
• In the IAM Dashboard, select "Users," go to the "Security credentials" tab,
and create new access keys. Then, disable and delete old access keys
after confirming the new keys are functioning correctly.
4. Remove Unnecessary Users and Roles:
• Delete any IAM users or roles that are no longer needed to minimize
potential security risks.
• Review each user and role, and remove those that are inactive or no
longer required.
5. Implement Role-Based Access Control (RBAC):
• Group users by their roles and assign permissions based on job functions.
• Use IAM groups to manage permissions collectively rather than
individually for each user.
6. Regularly Review and Update IAM Policies:
• Set up a regular schedule to review and update IAM policies to ensure
they remain aligned with security best practices and organizational
changes.
• Use AWS Config and AWS Config Rules to continuously monitor policy
changes and ensure compliance.
7. Enable AWS CloudTrail and AWS Config:
• Ensure that AWS CloudTrail is enabled to log all IAM activities. Configure
it to capture and analyze logs for unauthorized access and policy changes.
• Enable AWS Config to continuously monitor IAM resource configurations
and compliance with best practices.
8. Conduct Security Awareness Training:
• Provide regular security training for all users to educate them on best
practices for using IAM and the importance of security measures like MFA
and least privilege access.
9. Implement IAM Access Analyzer:
• Use IAM Access Analyzer to identify and remediate permissions that allow
external access to your resources.
• Regularly review the findings and adjust permissions to ensure that only
the necessary external access is granted.

## 3.7 Ensure creating IAM User (Manual)

Level: L2

1. Remove Unauthorized Users:
• Go to the IAM Dashboard, select "Users," and review the list of users.
• Identify any unauthorized or unverified users and delete their accounts to
prevent unauthorized access.
2. Enable Multi-Factor Authentication (MFA):
• For each IAM user, go to the "Security credentials" tab and enable MFA.
• Ensure all users have MFA configured to enhance security and reduce the
risk of unauthorized access.
3. Update User Policies:
• Review the policies attached to each IAM user.
• Modify policies to follow the principle of least privilege, ensuring users
have only the permissions necessary for their role.
• Remove any overly permissive policies that could lead to security risks.
4. Rotate Access Keys:
• For IAM users with long-lived access keys, create new keys and update
the applications or services using them.
• Delete the old access keys to reduce the risk of compromised credentials.
• Encourage regular rotation of access keys as a security best practice.
5. Review and Correct IAM Roles and Groups:
• Ensure IAM roles are assigned only to authorized users and that trust
relationships are properly configured.
• Check group memberships and remove users who should not be part of
specific groups.
• Update role policies to adhere to the principle of least privilege.
6. Configure AWS IAM Access Analyzer:
• Enable IAM Access Analyzer to continuously monitor and analyze access
to your IAM resources.
• Address any findings related to unauthorized or overly broad access
permissions.
7. Implement and Enforce IAM Policies:
• Create and enforce organizational IAM policies that require identity
verification for all users.
• Use AWS Organizations and Service Control Policies (SCPs) to enforce
these policies across all accounts within your organization.
8. Enable AWS Config and Create Compliance Rules:
• Enable AWS Config to monitor IAM configurations and compliance.
• Create AWS Config rules to ensure all users have MFA enabled, policies
adhere to least privilege, and access keys are rotated regularly.
9. Conduct Regular Training:
• Provide regular security awareness training for all users to emphasize the
importance of secure IAM practices.
• Educate users on how to properly use IAM features and the significance of
identity verification.
10. Schedule Regular Reviews and Audits:
• Establish a schedule for regular audits of IAM configurations and access
controls.
• Document findings and remediation actions taken during each audit.
• Continuously improve your IAM practices based on audit results and
evolving security threats.

## 3.8 Ensure the Creation of IAM Groups (Manual)

Level: L2

1. CloudTrail and AWS Config Configuration:
• If CloudTrail or AWS Config is not enabled, configure them to capture and
monitor IAM activities and configurations respectively. Enable logging and
set up appropriate rules to track IAM group changes and ensure
compliance.
2. Review CloudTrail Logs for Anomalies:
• Regularly review CloudTrail logs to identify any unauthorized or
unexpected changes to IAM groups.
• Investigate any anomalies detected in the logs, such as unauthorized user
additions or policy modifications, and take appropriate action to rectify
them.
3. AWS Config Remediation Rules:
• Define AWS Config rules to automatically detect non-compliant IAM group
configurations.
• Configure remediation actions within AWS Config to automatically revert
any deviations from the desired IAM group settings back to the compliant
state.
4. IAM Group Cleanup:
• Periodically review IAM groups to ensure they are still necessary and
relevant.
• Remove any unused or obsolete IAM groups to reduce the attack surface
and simplify permission management.
5. Permissions Review:
• Regularly review the permissions assigned to IAM groups to ensure they
follow the principle of least privilege.
• Remove any excessive permissions or policies that are not required for the
group's intended purpose.
6. Security Best Practices:
• Implement security best practices for IAM, such as enforcing multi-factor
authentication (MFA) for privileged IAM users and regularly rotating
access keys.
• Train IAM administrators and users on security best practices to prevent
inadvertent misconfigurations and unauthorized access.
7. Documentation and Monitoring:
• Document IAM group configurations, policies, and access controls to
maintain an audit trail and facilitate future audits.
• Set up monitoring alerts to notify administrators of any suspicious activities
related to IAM groups.

## 3.9 Ensure Granular Policy Creation (Manual)

Level: L2

1. Policy Refinement:
• Review existing IAM policies to identify those that are overly broad or lack
granularity.
• Refine these policies to restrict permissions to only the resources and
actions necessary for each user or group.
2. IAM Policy Simulator:
• Utilize the IAM Policy Simulator in the AWS Management Console to test
the effectiveness of policy changes.
• Simulate various access scenarios to ensure that policies are granting the
intended level of access without unintended consequences.
3. Access Reviews:
• Conduct regular access reviews to ensure that IAM policies remain aligned
with the principle of least privilege.
• Identify and remove any unnecessary permissions or policies that grant
excessive access to resources.
4. AWS Config Remediation:
• Configure AWS Config rules to automatically remediate non-compliant IAM
policies.
• Set up remediation actions to adjust policies to adhere to granular access
control principles automatically.
5. Employee Training:
• Provide training and guidance to IAM administrators on best practices for
crafting granular policies.
• Ensure that administrators understand the importance of restricting
permissions to only what is necessary for each user or group.
6. Monitoring and Alerting:
• Implement continuous monitoring solutions to detect and alert on any
deviations from granular access control policies.
• Set up alerts to notify administrators of any unauthorized changes to IAM
policies in real-time.
7. Documentation and Documentation:
• Document changes made to IAM policies and keep records of policy
adjustments.
• Maintain up-to-date documentation on IAM policies and access controls for
reference during audits and compliance assessments.

## 3.10 Ensure Resource Access via Tag-based Policies (Manual)

Level: L2

1. Policy Adjustment:
• Review existing IAM policies associated with EC2 resources to ensure
they include tag-based conditions where applicable.
• Modify policies to incorporate tag-based conditions for granular access
control, ensuring that access is granted or denied based on resource
attributes.
2. IAM Policy Simulator Validation:
• Utilize the IAM Policy Simulator to validate the effectiveness of policy
adjustments.
• Test various access scenarios to verify that policies accurately reflect the
intended access control based on EC2 resource tags.
3. AWS Config Remediation:
• Configure AWS Config rules to automatically remediate IAM policies that
do not include tag-based conditions.
• Set up remediation actions to adjust policies to adhere to tag-based
access control principles automatically.
4. Employee Training:
• Provide training to IAM administrators on best practices for crafting IAM
policies based on tags.
• Ensure that administrators understand the importance of utilizing tag-
based conditions for granular access control in EC2.
5. Monitoring and Alerting:
• Implement continuous monitoring solutions to detect and alert on any
deviations from tag-based access control policies.
• Set up alerts to notify administrators of any unauthorized modifications or
policy changes that do not adhere to tag-based access control principles.
6. Documentation and Documentation:
• Document changes made to IAM policies to include tag-based conditions.
• Maintain up-to-date documentation on IAM policies and access controls for
reference during audits and compliance assessments.

## 3.11 Ensure Secure Password Policy Implementation (Manual)

Level: L2

1. Revise and Update Password Policies:
• Navigate to the IAM dashboard in the AWS Management Console.
• Go to the "Account settings" section to review and adjust the password
policy.
• Strengthen the policy by setting requirements for password length,
complexity (including uppercase, lowercase, numbers, and special
characters), and rotation policies.
2. Enforce Password Changes:
• If the audit reveals passwords that do not comply with the updated policy,
require users to change their passwords immediately.
• Implement mandatory password updates at regular intervals to ensure
ongoing compliance with the policy.
3. Enable AWS Config for Continuous Compliance:
• Use AWS Config to continuously monitor and record IAM password
policies.
• Set up AWS Config rules that automatically check compliance with your
organization’s password policy standards.
4. Utilize Multi-Factor Authentication (MFA):
• Enable MFA for an additional layer of security on all user accounts,
especially for accounts with elevated permissions.
• Regularly audit the use of MFA across your AWS environment to ensure it
is enabled and functioning correctly.
5. Automate Alerts and Responses:
• Set up real-time alerts for any non-compliant changes to password policies
or unexpected password resets.
• Automate responses where possible to enforce compliance immediately
when a deviation from the password policy is detected.

## 3.12 Ensure Monitoring EC2 and EBS with CloudWatch (Manual)

Level: L2

1. Enable CloudWatch Monitoring:
• Access the AWS Management Console, navigate to the EC2 dashboard,
and select the instances and EBS volumes.
• Enable detailed monitoring on each EC2 instance and EBS volume to
collect data at a higher granularity.
2. Configure CloudWatch Alarms:
• In the CloudWatch console, set up alarms based on key performance
metrics such as CPU utilization, disk read/write operations, and network
traffic.
• Configure these alarms to notify administrators via email or SMS when
thresholds are breached, allowing for immediate action.
3. Establish Baselines:
• Analyze historical performance data from CloudWatch to establish
baseline performance metrics for each instance and volume.
• Use these baselines to identify abnormal behavior or performance
degradation over time.
4. Automate Responses:
• Utilize AWS CloudWatch Events and AWS Lambda to automate
responses to specific alarms, such as scaling operations or initiating
recovery processes.
• Ensure these automated scripts are tested and reflect the operational
policies of your organization.

## 3.13 Ensure creating an SNS subscription (Manual)

Level: L2

## 4.1 EFS (Manual)

Level: L2

To create an Amazon EFS (Elastic File System), follow these steps:
1. Open the Amazon EFS Console: Sign in to your AWS Management Console
and navigate to the Amazon EFS service.
2. Create File System: Click on the "Create file system" button to start the creation
process.
3. Configure File System: Select your desired VPC (Virtual Private Cloud) and
availability zones for the file system. Optionally, you can configure settings like
throughput mode and lifecycle management.
4. Configure Access Points: Set up access points if needed, to control access
permissions and streamline access management.
5. Review and Create: Review your settings and click on the "Create" button to
create the file system.
6. Mount the File System: Once created, use the provided mount targets and
instructions to mount the file system to your EC2 instances or other resources.

## 4.2 Ensure Implementation of EFS (Manual)

Level: L2

To remediate the issues of manual file system management, follow these steps to
create and use Amazon EFS:
1. Open the Amazon EFS Console: Sign in to the AWS Management Console and
navigate to the Amazon EFS service.
2. Create a New File System: Click on "Create file system" to start the setup
process.
3. Configure Settings: Select your desired VPC, availability zones, throughput
mode, and any additional settings like lifecycle management.
4. Set Up Access Points: Configure access points to control permissions and
simplify access management.
5. Review and Create: Verify your settings and click "Create" to finalize the file
system setup.
6. Mount the File System: Use the provided mount targets and instructions to
attach the file system to your EC2 instances or other resources.

## 4.3 Ensure EFS and VPC Integration (Manual)

Level: L2

Create an EC2 instance in each availability zone within your VPC.

## 4.4 Ensure controlling Network access to EFS Services (Manual)

Level: L2

Implement network security access controls.

## 4.5 Ensure using Security Groups for VPC (Manual)

Level: L2

## 4.6 Ensure Secure Ports (Manual)

Level: L2

## 4.7 Ensure File-Level Access Control with Mount Targets (Manual)

Level: L2

Control access by modifying mount targets in each availability zone.

## 4.8 Ensure managing mount target security groups (Manual)

Level: L2

## 4.9 Ensure using VPC endpoints - EFS (Manual)

Level: L2

Use VPC Endpoints in tandem with AWS Private Link to secure your EFS connections.

## 4.10 Ensure managing AWS EFS access points (Manual)

Level: L2

Implement AWS EFS access points

## 4.11 Ensure accessing Points and IAM Policies (Manual)

Level: L2

## 4.12 Ensure configuring IAM for AWS Elastic Disaster Recovery (Manual)

Level: L2

Configure IAM Credentials for AWS Elastic Disaster Recovery.

## 5.1 FSX (AWS Elastic File Cache) (Manual)

Level: L2

You can link your cache to S3 data repositories or to any file system that supports the
NFSv3 protocol. The NFS data repository can either be on premises or in the cloud and
you can link a maximum of eight repositories. All the linked repositories must be using
the same file system; either S3 or NFS. When linked to a data repository, Amazon File
Cache transparently presents S3 or NFS objects as files and directories. Amazon File
Cache is compatible to be used interchangeably with Amazon Elastic Compute Service,
Amazon Elastic Container Service, and Amazon Elastic Kubernetes Service.

## 5.2 Amazon Elastic File Cache (Manual)

Level: L2

## 5.3 Ensure the creation of an FSX Bucket (Manual)

Level: L2

## 5.4 Ensure the creation of Elastic File Cache (Manual)

Level: L2

## 5.5 Ensure installation and configuration of Lustre Client (Manual)

Level: L2

## 5.6 Ensure EC2 Kernel compatibility with Lustre (Manual)

Level: L2

## 5.7 Ensure mounting FSx cache (Manual)

Level: L2

## 5.8 Ensure exporting cache to S3 (Manual)

Level: L2

## 5.9 Ensure cleaning up FSx Resources (Manual)

Level: L2

## 6.1 Amazon Simple Storage Service (Manual)

Level: L2

## 6.2 Ensure direct data addition to S3 (Manual)

Level: L2

## 6.3 Ensure Storage Classes are Configured (Manual)

Level: L2

## 7.1 Ensure Elastic Disaster Recovery is Configured (Manual)

Level: L2

1. Update Disaster Recovery Plans:
• Action: Log in to the AWS Management Console.
• Procedure:
• Navigate to the AWS Elastic Disaster Recovery service.
• Locate and review the current disaster recovery plans.
• Update the plans to ensure they are comprehensive and cover all
critical workloads.
• Ensure that the plans specify clear recovery time objectives (RTO)
and recovery point objectives (RPO).
• Save and document the updated plans.
2. Correct Backup Configurations:
• Action: Verify and adjust backup settings.
• Procedure:
• In the AWS Elastic Disaster Recovery dashboard, review the list of
protected servers and workloads.
• Enable backups for any critical servers and workloads that are not
currently being backed up.
• Adjust the backup schedule and frequency to meet organizational
requirements.
• Ensure backups are stored in the correct AWS regions as specified
in the disaster recovery plan.
3. Conduct Recovery Procedure Drills:
• Action: Test and refine recovery procedures.
• Procedure:
• Identify a non-production environment to conduct recovery drills.
• Simulate a disaster scenario to test the recovery procedures.
• Execute the recovery process for each critical workload.
• Measure and document the time taken to recover each workload.
• Compare the measured recovery times against the RTO and RPO.
• Identify and address any issues or delays encountered during the
recovery process.
• Update the recovery procedures based on the findings from the drill.
4. Ensure Backup Integrity:
• Action: Monitor and verify the integrity of backups.
• Procedure:
• Open the AWS CloudWatch console.
• Set up CloudWatch Alarms to monitor the status of backups.
• Configure alerts for any failed or incomplete backups.
• Regularly review CloudWatch logs to verify that backups are
successfully completed and stored.
• Resolve any issues identified in the logs, such as incomplete or
failed backups.
5. Enhance Backup Storage and Security:
• Action: Improve the storage and security of backup data.
• Procedure:
• Access the AWS S3 or Glacier console, depending on where
backups are stored.
• Ensure all backup data is encrypted in transit and at rest.
• Adjust storage settings to confirm that data is being stored in
secure, durable storage solutions.
• Review and update access control policies to ensure only
authorized personnel can access backup data.
• Implement any additional security measures necessary to protect
the backup data.
6. Ensure Compliance with Policies and Regulations:
• Action: Align disaster recovery practices with compliance requirements.
• Procedure:
• Review organizational and regulatory compliance requirements
relevant to disaster recovery.
• Adjust disaster recovery practices and configurations to ensure
compliance with these requirements.
• Document the compliance efforts, including specific steps taken to
meet industry standards and regulations.
• Prepare and maintain reports or evidence of compliance for any
upcoming audits or assessments.

## 7.2 Ensure AWS Disaster Recovery Configuration (Manual)

Level: L2

## 7.3 Ensure functionality of Endpoint Detection and Response (EDR) (Manual)

Level: L2

## 7.4 Ensure configuration of replication settings (Manual)

Level: L2

## 7.5 Ensure proper IAM configuration for AWS Elastic Disaster Recovery (Manual)

Level: L2

## 7.6 Ensure installation of the AWS Replication Agent (Manual)

Level: L2

## 7.7 Ensure proper configuration of the Launch Settings (Manual)

Level: L2

## 7.8 Ensure execution of a recovery drill (Manual)

Level: L2

## 7.9 Ensure Continuous Disaster Recovery Operations (Manual)

Level: L2

## 7.10 Ensure execution of a Disaster Recovery Failover (Manual)

Level: L2

## 7.11 Ensure execution of a failback (Manual)

Level: L2

## 7.12 Ensure CloudWatch Metrics for AWS EDR (Manual)

Level: L2

## 7.13 Ensure working of EDR (Manual)

Level: L2
