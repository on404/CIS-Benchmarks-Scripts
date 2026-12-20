# Remediation steps - CIS AWS Compute Services Benchmark v2.0.1

Text between `<` and `>` is a placeholder to replace with your own value.

## 2.1.1 Ensure Consistent Naming Convention is used for Organizational AMI (Manual)

Level: L1

If the AMI name for an AMI does not follow organization policy:
Perform the following to copy and rename the AMI:
From the Console:
1. Login to the EC2 console at https://console.aws.amazon.com/ec2/
2. In the left pane click Images, click AMIs
3. Select the AMI that does not comply to the naming policy
4. Click on Actions
5. Click on Copy AMI
• Destination region - Select the region the AMI is in.
• Name - Enter the new Name
• Description - Enter the new description
• Encryption - Select if it matches your image policy
6. Click on Copy AMI
7. Once the AMI has finished copying, select the AMI that does not comply to the
naming policy
8. Click on Actions
9. Click on Deregister

## 2.1.2 Ensure Amazon Machine Images (AMIs) are encrypted (Automated)

Level: L1

Perform the following to encrypt AMI EBS Snapshots:
From the Console:
1. Login to the EC2 console at https://console.aws.amazon.com/ec2/
2. In the left pane, click AMIs
3. Select the AMI that does not comply to the encryption policy
4. Click on Actions
5. Click on Copy AMI
• Destination region - Select the region the AMI is in
• Name - Enter the new Name
• Description - Enter the new description
• Encryption - Select Encrypt target EBS snapshots
6. Click on Copy AMI
7. Once the AMI has finished copying, select the AMI that does not have encrypted
EBS snapshots
8. Click on Actions
9. Click on Deregister
From the Command Line:
1. Run the following command to copy the AMI with encrypted block devices:

```text
aws ec2 copy-image --name <New_AMI_Name> --source-image-id <Image-ID> --source-region <region> --encrypted
```

2. Run the following command to deregister the older AMI:

```text
aws ec2 deregister-image --image-id <Image-ID>
```

## 2.1.3 Ensure Only Approved Amazon Machine Images (AMIs) are Used (Manual)

Level: L1

Perform the following to remove unauthorized AMIs:
From the Console:
1. Login to the EC2 console at https://console.aws.amazon.com/ec2/
2. In the left pane, click Images, then choose AMIs
3. Confirm that Owned by me is selected
4. Review the list of AMIs
5. If an AMI is listed that is not approved, select it
6. Click Actions, then choose Deregister
7. After all unauthorized AMIs have been deregistered, review all EC2 instances:
• Click Instances, then choose Instances
• Select an EC2 instance for review
8. In the Details tab, review:
• AMI Name
• AMI location
9. If this information is listed as not available, the instance was built with an
unauthorized AMI
10. Follow organizational procedures to secure this instance and replace it with
an instance built from an approved AMI, if applicable
11. Repeat steps 7–10 to verify all instances have been created with approved
AMIs
12. Repeat the process for all other regions

## 2.1.4 Ensure Images (AMI) are not older than 90 days (Automated)

Level: L1

Perform these steps if the Creation date is older than 90 days.
From the Console
1. Login to the EC2 console at https://console.aws.amazon.com/ec2/.
2. In the left pane, under Images, click AMIs.
3. Select the AMI to be updated.
4. Click on Launch
5. Go through the EC2 Instance creation process.
6. Apply all system, security and application updates that are applicable to the EC2
instance.
7. Once completed click on Instance state, `Stop instance1.
8. Click on Actions, Image and templates, Create image
9. Once the image process has complete return to the AMI list but clicking on
Images, AMIs
10. Select the AMI that is older than 90 days.
11. Click on Actions, Deregister
Repeat these steps for any other AMIs older than 90 days.

## 2.1.5 Ensure Images are not Publicly Available (Manual)

Level: L1

Perform the steps below to set an AMIs to Private.
From the Console
1. Login to the EC2 console at https://console.aws.amazon.com/ec2/.
2. In the left pane, under Images, click AMIs.
3. Confirm the Owned by me is set.
4. Select the AMI from the list.
5. Click on the Permissions Tab
6. Click on Edit
7. Click on the radio button Private
Add AWS Account Number if you have a need to share with other Internal AWS
accounts that your Organization owns.

## 2.2.1 Ensure EBS volume encryption is enabled (Automated)

Level: L1

From Console:
1. Login to the EC2 console using https://console.aws.amazon.com/ec2/
2. Under Account attributes, click EBS encryption.
3. Click Manage.
4. Click the Enable checkbox.
5. Click Update EBS encryption
6. Repeat for every region requiring the change.
Note: EBS volume encryption is configured per region.
From Command Line:
1. Run

```text
aws --region <region> ec2 enable-ebs-encryption-by-default
```

2. Verify that "EbsEncryptionByDefault": true is displayed.
3. Repeat every region requiring the change.
Note: EBS volume encryption is configured per region.

## 2.2.2 Ensure Public Access to EBS Snapshots is Disabled (Automated)

Level: L1

Perform the following to set a snapshot to private:
From the Console
1. Login to the EC2 console at https://console.aws.amazon.com/ec2/.
2. In the left pane click Snapshots.
3. Select the snapshot then click 'Actions, Modify Permissions`.
4. Click the radio button for Private
5. Click Save
6. Repeat for any additional Snapshots, Regions and AWS accounts.
From the CLI
1. For each snapshot, run

```text
aws ec2 modify-snapshot-attribute \
   --snapshot-id <snapshot-ID> \
   --attribute createVolumePermission \
   --operation remove --group-name all
```

## 2.2.3 Ensure EBS volume snapshots are encrypted (Automated)

Level: L1

From Console:
1. Login to the EC2 console using https://console.aws.amazon.com/ec2/
2. Under Elastic Block Store, click Snapshots`.
3. Select the snapshot you want to encrypt.
4. Click on Actions select Copy.

```text
Confirm `Snapshot ID`
Set the `Destination Region`
Update the `Description`
Select the check box for `Encryption`
```

5. Check the box for Encrypt this snapshot
6. Set the Master Key
7. Click on Copy
8. Repeat steps 3-7 for the snapshots that need to be encrypted.
9. Delete any of the unencrypted snapshots that are not longer needed.
Note: EBS snapshot volume encryption is configured per snapshot.
From Command Line:
Using the snapshot ids gathered from the Audit section
1. Run - copy-snapshot

```text
aws ec2 copy-snapshot --source-region  <region> --source-snapshot-id <snap-id> --description "Name of the new snapshot" --encrypted
```

2. This will copy the existing unencrypted snapshot and set it to encrypted
The output will show the new SnapshotId
3. Run - describe-snapshots

```text
aws ec2 describe-snapshots --owner-ids <account id> --filter Name=status,Values=completed --query "Snapshots[*].{ID:SnapshotId}"
```

Once the new Snapshot shows in the list confirm encryption is set
4. Run - describe-snapshots

```text
aws ec2 describe-snapshots --snapshot-id <snap-name> --query "Snapshots[*].{Encrypt:Encrypted}"
```

5.Repeat steps 1-4 for the snapshots that need to be encrypted.
Delete snapshots that are no longer needed.
6. Run - delete-snapshot

```text
aws ec2 delete-snapshot --snapshot-id <snap-name>
```

7. Repeat for all unencrypted snapshots that have been copied and encrypted.
Note: EBS snapshot volume encryption is configured per snapshot.

## 2.2.4 Ensure unused EBS volumes are removed (Manual)

Level: L1

From Console:
1. Login to the EC2 console using https://console.aws.amazon.com/ec2/
2. Under Elastic Block Store, click Volumes.
3. Find the State column
4. Sort by Available
5. Select the Volume that you want to delete.
6. Click Actions, Delete volume, Yes, Delete
Note: EBS volumes can be in different regions. Make sure to review all the regions
being utilized.
From Command Line:
Using the list of available volumes identified in the Audit above
1. Run the delete-volume command

```text
aws ec2 delete-volume --volume-id <vol-name>
```

2. This will delete the volume identified.
Note: Using this command will not prompt you for confirmation. It will delete the volume
and you will not be able to recover it. Please make sure you have the correct volume
and that you have created a snapshot if it is something that needs to be archived.
Note: EBS volumes can be in different regions. Make sure to review all the regions
being utilized.

## 2.2.5 Ensure attached EBS volumes are encrypted (Manual)

Level: L1

From Console
1. Under Elastic Block Store, click Snapshots, create a snapshot of the unencrypted
volume
2. Select the snapshot, click Actions, Copy, select Encrypt this snapshot
3. Create a new volume from the encrypted snapshot
4. Detach the original unencrypted volume, attach the new encrypted volume
5. Confirm the new volume is attached using the same device name as the original,
for example /dev/xvda for most root volumes, since an incorrect device name can
prevent the instance from starting
6. For root volumes, the instance must be stopped before detaching and
reattaching, and this should be tested in a non production environment first given
the required downtime

## 2.3 Ensure Tag Policies are Enabled (Manual)

Level: L1

From the Console: You must sign in as an IAM user, assume an IAM role, or sign in as
the root user (not recommended) in the organization’s management account.
1. Login to AWS Organizations using
https://console.aws.amazon.com/organizations/
2. In the Left pane click on Policies
3. Click on Tag policies
4. Click on Enable Tag Policies
5. The page is update with a list of the Available policies and the ability to create
one.
From the Command Line: You must use an IAM user, assume an IAM role, or sign in
as the root user (not recommended) in the organization’s management account.
1. Run the enable-policy-type command

```text
aws organizations enable-policy-type --root-id <RootID>  --policy-type TAG_POLICIES
```

The list of PolicyTypes in the output will now include the specified policy type with the
Status of ENABLED.

## 2.4 Ensure an Organizational EC2 Tag Policy has been Created (Manual)

Level: L1

From the Console: You must sign in as an IAM user, assume an IAM role, or sign in as
the root user (not recommended) in the organization’s management account.
To create a tag policy
1. Login to the AWS Organizations using
https://console.aws.amazon.com/organizations/
2. Left hand side Click on Policies
3. Under Support policy types click on Tag policies
4. Under Available policies click on Create policy
5. Enter policy name
6. Enter policy description (Indicate this is the EC2 tag policy)
7. For New tag key 1, specify the name of a tag key to add.
8. For Tag key capitalization compliance select the box for Use the
capitalization to enable this option mandating a specific capitalization for the tag
key
using this policy.
9. For Resource types to enforce check the box for Prevent non-
compliant operations for this tag
10. Click on Specify resource types
11. Expand EC2
12. Select ec2:image, ec2:instance, ec2:reserved-instances
13. Click Save changes
14. Click Create policy

## 2.5 Ensure no AWS EC2 Instances are Older than 180 days (Manual)

Level: L1

From the Console:
1. Login to EC2 using https://console.aws.amazon.com/ec2/
2. On the left Click INSTANCES, click Instances.
3. Select the EC2 instance identified above in the audit. The Instance State must
be 'running'.
4. Click Actions, click Instance State, click Stop.
5. Wait for the Instance State to read 'stopped'.
6. Click 'Actions' click 'Instance State', click 'Start'
7. Select the Description tab.
8. Check the Launch time.
Confirm that the instance active age is now set to today's date and time.

## 2.6 Ensure detailed monitoring is enable for production EC2 Instances (Manual)

Level: L2

From the Console:
1. Login to EC2 using https://console.aws.amazon.com/ec2/
2. On the left Click INSTANCES, click Instances.
3. Select the EC2 instance you want to review.
4. Select the Monitoring tab.
5. Click on 'Enable Detailed Monitoring`
6. Click on Yes, Enable
7. Repeat steps no. 3 – 6 for any other instances that require detailed monitoring to
be enabled.
From the CLI
1. Run the monitor-instances command using the list of instances collected in the
audit.

```text
aws ec2 monitor-instances --instance-ids <i-instancename>
```

2. The output will show 'state: pending'
3. Wait a few minutes and run the same command again for that instance and it will
show enabled.

## 2.7 Ensure Default EC2 Security groups are not being used. (Manual)

Level: L1

From the Console:
1. Login to EC2 using https://console.aws.amazon.com/ec2/
2. On the left Click Network & Security, click Security Groups.
3. Select Security Groups
4. Click on the default Security Group you want to review.
5. Click Actions, View details.
6. Select the Inbound rules tab
7. Click on Edit inbound rules
8. Click on Delete for all the rules listed
9. Once there are no rules listed click on 'Save rules`
10. Repeat steps no. 3 – 8 for any other default security groups listed.

## 2.8 Ensure the Use of IMDSv2 is Enforced on All Existing Instances (Manual)

Level: L2

From the Console:
1. At this time the instance metadata setting for existing instances can only be
changed using AWS CLI.
From the CLI
1. Run the modify-instance-metadata-options command using the list of Instances
collect in the audit

```text
aws ec2 modify-instance-metadata-options --instance-id i-1234567abcdefghi0 --http-tokens required --http-endpoint enabled
```

2. The output should show the information for the instance and the metadata
changes:

```text
{
    "InstanceId": "i-1234567abcdefghi0",
    "InstanceMetadataOptions": {
        "State": "pending",
        "HttpTokens": "required",
        "HttpPutResponseHopLimit": 1,
        "HttpEndpoint": "enabled"
    }
}
```

3. Repeat for the other instances and regions collected during the audit.

## 2.9 Ensure use of AWS Systems Manager to manage EC2 instances (Manual)

Level: L2

From the Console
These directions already assume your AWS account is setup.
They will walk you through how to create non-Admin IAM users and groups for System
Manager. **Note - There is additional guidance provided by AWS on the process.
1. Create a user group
a. Login to IAM using https://console.aws.amazon.com/iam/
b. On the left Click Access management, click User groups, and then click
Create Group.
c. On the Create user group page, enter a name for the group
d. Select and add the users required to the Group
e. Attach permissions policies by selecting
ResourceGroupsandTagEditorFullAccess policy.
f. Then for Full access to Systems Manager console, click the
AmazonSSMFullAccess policy.
• OR
g. For access to view Systems Manager data, and not create or update
resources, click the AmazonSSMReadOnlyAccess policy.
h. For access to the Built-In Insights and Dashboard by CloudWatch pages in the
Systems Manager console, add these policies:
• AWSHealthFullAccess
• AWSConfigUserAccess
• CloudWatchReadOnlyAccess
i. Click Create group.
If you need additional users follow the next step. If not skip to Step 3.
2. Create users and assign permissions.
a. Login to IAM using https://console.aws.amazon.com/iam/
b. On the left Click Access management, click Users, and then click Add
users.
c. User name, enter the name that the user will use to sign in to AWS Systems
Manager.
d. To allow the user access to development tools, select the check box next to
Access key - Programmatic access. This creates an access key for the new user.
You can view or download the access keys when you get to the Final page.
e. To allow user access to the AWS Management Console, select the check box
next to AWS Management Console access. If you click Custom password, enter
an initial password for the user. You can optionally select Require password reset
to force the user to create a new password the next time the user signs in.
f. Click Next: Permissions.
g. To Set permissions, click Add user to group.
h. In the group list, click the group you created in step 1
i. Then click Next: Tags.
j. (Optional) Add one or more tags
k. Click Next: Review to see the list of group memberships that the new user
is joining.
l. Click Create user.
3. To add permissions for an existing user
a. In the IAM console, click Users.
b. click the name of the user to add to a group
c. Then click Add permission.
d. For Add user to group, select the box next to the group to add the user to
e. Add any other available permission policies to assign to the user.
f. Click Next: Review to see the list of group memberships that will be added
to the new user.
g. Click Add permissions.
4. Create an IAM instance profile for Systems Manager
a. Login to the IAM console at https://console.aws.amazon.com/iam/
b. In the left, click Roles, and then click Create role.
c. Under Select type of trusted entity, click AWS service.
d. Click EC2, and then click Next: Permissions.
e. On the Attach permissions policies page, do the following: Use the
Search field to locate the AmazonSSMManagedInstanceCore. Select the box
next to it. The console retains your selection even if you search for other policies.
• **Note - If you plan to join instances to an Active Directory managed by AWS
Directory Service, search for AmazonSSMDirectoryServiceAccess and select the
box next to its name
• **Note - If you plan to use EventBridge or CloudWatch Logs to manage or
monitor your instance, search for CloudWatchAgentServerPolicy and select the
box next to its name.
f. Click Next: Tags.
g. Add one or more tag-key value pairs to organize, track, or control access for
this role,
h. Click Next: Review.
i. For Role name, enter a name for your new instance profile
• **Note - Make a note of the role name. You will click this role when you create
new instances that you want to manage by using Systems Manager.
j. For Role description, enter a description for this instance profile.
k. Click Create role.
The system returns you to the Roles page.
5. Attach the Systems Manager instance profile to an existing instance
a. Login to the EC2 console at https://console.aws.amazon.com/ec2/
b. In he left pane, under Instances, click Instances.
c. Select the instance from the list.
d. In the Actions menu, click Security, Modify IAM role.
e. Select the instance profile you created using the procedure in Step 4.
f. Click Save.
6. Attach an IAM instance profile to an Amazon EC2 instance
a. Login to the EC2 console at https://console.aws.amazon.com/ec2/
b. Select or confirm the AWS Region for the instance.
c. Click Launch Instance.
d. Locate the AMI for the instance type you want to create, and then click
Select.
e. Select the type of instance to launch, then click Next: Configure
Instance Details.
f. On the Configure Instance Details page, in the IAM role dropdown
list, select the instance profile you created in Step 4
g. For other options on the page, make selections that meet your requirements
for the instance.
h. Complete the wizard.
If you create other instances that you want to configure using Systems Manager, specify
the instance profile for each instance

## 2.10 Ensure unused ENIs are removed (Manual)

Level: L1

From the Console:
1. Login to EC2 using https://console.aws.amazon.com/ec2/
2. On the left Click NETWORK & SECURITY, click Network Interfaces.
3. Select the ENI that you want to remove
4. Click 'Actions', then 'delete'
5. Click Delete
6. Repeat steps 3 - 5 any other ENIs listed in the audit within the current region.
NOTE Repeat the audit process for all other regions used.
From the CLI
1. Run the delete-network-interface command with the ENI names collected above
in the audit.

```text
aws ec2 delete-network-interface --region us-east-1 --network-interface-id eni-1234abcd
```

2. This will remove the ENI that is not being used.
3. Repeat steps 1 - 2 for any ENIs within the current region.
NOTE Repeat the audit process for all other regions used.

## 2.11 Ensure instances stopped for over 90 days are removed (Manual)

Level: L1

From the Console
1. Login to the EC2 console at https://console.aws.amazon.com/ec2/.
2. In the left pane, click Instances, click Instances.
3. Select the Instance for that hasn't been used for over 90 days.
4. Under the Details tab
5. Click Instance state, click Terminate instance.
6. Click Terminate.
7.Repeat steps no. 3 – 6 the other instances with a launch date equal to or over 90
days.
Repeat all steps for the other regions.

## 2.12 Ensure EBS volumes attached to an EC2 instance is marked for deletion upon instance termination (Manual)

Level: L1

From the Console:
1. At this time the delete on termination setting for existing instances can
only be changed using AWS CLI.
From the CLI
1. Run the modify-instance-attribute command using the list of instances collected
in the audit.

```text
aws ec2 modify-instance-attribute --instance-id i-123456abcdefghi0 --block-device-mappings "[{\"DeviceName\": \"/dev/sda\",\"Ebs\":{\"DeleteOnTermination\":true}}]"
```

2. Repeat steps no. 1 with the other instances discovered in all AWS regions.
**Note - If you get any errors running the modify-instance-attribute command confirm
the instance id and the Device Name for that instance is correct. The above command
is referencing the typical default device name.

## 2.13 Ensure Secrets and Sensitive Data are not stored directly in EC2 User Data (Manual)

Level: L1

From the Console
1. Login to AWS Console using https://console.aws.amazon.com
2. Click All services and click EC2 under Compute.
3. Click on Instances.
4. If the instance is currently running, stop the instance first.
Note: ensure there is no negative impact from stopping the instance prior to stopping
the instance.
5. For each instance, click Actions -\> Instance Settings -\> Edit user
data
6. For each instance, edit the user data to ensure there are no secrets or sensitive
data stored. A Secret Management solution such as AWS Secrets Manager can
be used here as a more secure mechanism of storing necessary sensitive data.
7. Repeat this remediation for all the other AWS regions.
Note: If the ec2 instances are created via automation or infrastructure-as-code, edit the
user data in those pipelines and code.

## 2.14 Ensure EC2 Auto Scaling Groups Propagate Tags to EC2 Instances that it launches (Automated)

Level: L1

AWS Console
1. Login to AWS Console using https://console.aws.amazon.com
2. Click All services and click EC2 under Compute.
3. Select Auto Scaling Groups.
4. Click Edit for each Auto Scaling Group.
5. Check the Tag new instances Box for the Auto Scaling Group.
6. Click Update.
7. Repeat Steps 1-6 for each AWS Region used.
AWS CLI
1. Run aws autoscaling create-or-update-tags for tags that are not set to
PropogateAtLaunch for each Auto Scaling Group that does not have this
property set to true.

```text
aws autoscaling create-or-update-tags \
    --tags ResourceId=example-autoscaling-group,ResourceType=auto-scaling-group,Key=TagKey,Value=TagValue,PropagateAtLaunch=true
```

2. Repeat Step 1 for each AWS Region used.

## 3.1 Ensure Amazon ECS task definitions using 'host' network mode do not allow privileged or root user access to the host (Automated)

Level: L1

From Console:
1. Login to the ECS console using https://console.aws.amazon.com/ecs/.
2. In the left panel, click Task definitions.
3. Click the name of a task definition.
4. Click on the latest active revision of the task definition.
5. Click Create new revision.
6. Click Create new revision with JSON.
7. For each element under containerDefinitions, set privileged to false,
or remove "privileged": true.
8. For each element under containerDefinitions, set user to an appropriate
non-root user, or remove "user": "root".
9. Click Create.
10. Repeat steps 1-9 for each task definition requiring remediation.
Note: When a task definition is updated, running tasks launched from the previous task
definition remain unchanged. Updating a running task requires redeploying it with the
new task definition.

## 3.2 Ensure 'assignPublicIp' is set to 'DISABLED' for Amazon ECS services (Automated)

Level: L1

From Command Line:
For each service requiring remediation, run the following command to set
assignPublicIp to DISABLED:

```text
aws ecs update-service --cluster <cluster-arn> --service <service-arn> --network-configuration '{"awsvpcConfiguration":{"subnets":["<subnet-
id>"],"securityGroups":["<security-group-id>"],"assignPublicIp":"DISABLED"}}'
```

## 3.3 Ensure Amazon ECS task definitions do not have 'pidMode' set to 'host' (Automated)

Level: L1

From Console:
1. Login to the ECS console using https://console.aws.amazon.com/ecs/.
2. In the left panel, click Task definitions.
3. Click the name of a task definition.
4. Click on the latest active revision of the task definition.
5. Click Create new revision.
6. Click Create new revision with JSON.
7. Set pidMode to task, or remove the pidMode parameter as appropriate.
8. Click Create.
9. Repeat steps 1-8 for each task definition requiring remediation.
Note: When a task definition is updated, running tasks launched from the previous task
definition remain unchanged. Updating a running task requires redeploying it with the
new task definition.

## 3.4 Ensure Amazon ECS task definitions do not have 'privileged' set to 'true' (Automated)

Level: L1

From Console:
1. Login to the ECS console using https://console.aws.amazon.com/ecs/.
2. In the left panel, click Task definitions.
3. Click the name of a task definition.
4. Click on the latest active revision of the task definition.
5. Click Create new revision.
6. Click Create new revision with JSON.
7. For each element under containerDefinitions, set privileged to false,
or remove "privileged": true.
8. Click Create.
9. Repeat steps 1-8 for each task definition requiring remediation.
Note: When a task definition is updated, running tasks launched from the previous task
definition remain unchanged. Updating a running task requires redeploying it with the
new task definition.

## 3.5 Ensure 'readonlyRootFilesystem' is set to 'true' for Amazon ECS task definitions (Automated)

Level: L1

From Console:
1. Login to the ECS console using https://console.aws.amazon.com/ecs/.
2. In the left panel, click Task definitions.
3. Click the name of a task definition.
4. Click on the latest active revision of the task definition.
5. Click Create new revision.
6. Click Create new revision with JSON.
7. For each element under containerDefinitions, set
readonlyRootFilesystem to true.
8. Click Create.
9. Repeat steps 1-8 for each task definition requiring remediation.
Note: When a task definition is updated, running tasks launched from the previous task
definition remain unchanged. Updating a running task requires redeploying it with the
new task definition.

## 3.6 Ensure secrets are not passed as container environment variables in Amazon ECS task definitions (Automated)

Level: L1

From Console:
1. Login to the ECS console using https://console.aws.amazon.com/ecs/.
2. In the left panel, click Task definitions.
3. Click the name of a task definition.
4. Click on the latest active revision of the task definition.
5. Click Create new revision.
6. Click Create new revision with JSON.
7. For each element under containerDefinitions, in the environment
parameter, remove any objects with a name matching AWS_ACCESS_KEY_ID,
AWS_SECRET_ACCESS_KEY, or ECS_ENGINE_AUTH_DATA.
8. Click Create.
9. Repeat steps 1-8 for each task definition requiring remediation.
Note: When a task definition is updated, running tasks launched from the previous task
definition remain unchanged. Updating a running task requires redeploying it with the
new task definition.

## 3.7 Ensure logging is configured for Amazon ECS task definitions (Automated)

Level: L1

From Console
1. Login to the ECS console using https://console.aws.amazon.com/ecs/.
2. In the left panel, click Task definitions.
3. Click the name of a task definition.
4. Click on the latest active revision of the task definition.
5. Click Create new revision.
6. Click Create new revision again.
7. For at least one container, under Logging \> Log collection, check the box
next to Use log collection and further configure the log collection options
as needed.
8. Click Create.
9. Repeat steps 1-8 for each task definition requiring remediation.
Note: When a task definition is updated, running tasks launched from the previous task
definition remain unchanged. Updating a running task requires redeploying it with the
new task definition.

## 3.8 Ensure Amazon ECS Fargate services are using the latest Fargate platform version (Automated)

Level: L1

From Console:
1. Login to the ECS console using https://console.aws.amazon.com/ecs/.
2. In the left panel, click Clusters.
3. Click the name of a cluster.
4. Under Services, from the Filter launch type drop-down menu, select
FARGATE.
5. Click the name of a service.
6. Click Update service.
7. Expand the Compute configuration (advanced) section.
8. Under Platform version, select LATEST from the drop-down menu.
9. Click Update.
10. Repeat steps 1-9 for each ECS cluster and Fargate service requiring
remediation.
From Command Line:
For each service requiring remediation, run the following command to set
platformVersion to LATEST:

```text
aws ecs update-service --cluster <cluster-arn> --service <service-arn> --platform-version LATEST
```

## 3.9 Ensure monitoring is enabled for Amazon ECS clusters (Automated)

Level: L2

From Console:
1. Login to the ECS console using https://console.aws.amazon.com/ecs/.
2. In the left panel, click Clusters.
3. Click the name of a cluster.
4. Click Update cluster.
5. Under Monitoring, select the radio button next to Container Insights or
`Container Insights with enhanced observability.
6. Click Update.
7. Repeat steps 1-6 for each ECS cluster requiring remediation.
From Command Line:
For each cluster requiring remediation, run the following command to enable
containerInsights:

```text
aws ecs update-cluster-settings --cluster <cluster-arn> --settings name=containerInsights,value=enabled
```

## 3.10 Ensure Amazon ECS services are tagged (Automated)

Level: L1

From Console:
1. Login to the ECS console using https://console.aws.amazon.com/ecs/.
2. In the left panel, click Clusters.
3. Click the name of a cluster.
4. Under Services, click the name of a service.
5. Click Tags.
6. Click Manage tags.
7. Click Add tag.
8. Provide a Key and optional Value for the tag.
9. Click Save.
10. Repeat steps 1-9 for each ECS cluster and service requiring remediation.

## 3.11 Ensure Amazon ECS clusters are tagged (Automated)

Level: L1

From Console:
1. Login to the ECS console using https://console.aws.amazon.com/ecs/.
2. In the left panel, click Clusters.
3. Click the name of a cluster.
4. Click Tags.
5. Click Manage tags.
6. Click Add tag.
7. Provide a Key and optional Value for the tag.
8. Click Save.
9. Repeat steps 1-8 for each ECS cluster requiring remediation.

## 3.12 Ensure Amazon ECS task definitions are tagged (Automated)

Level: L1

From Console:
1. Login to the ECS console using https://console.aws.amazon.com/ecs/.
2. In the left panel, click Task definitions.
3. Click the name of a task definition.
4. Click on the latest active revision of the task definition.
5. Click Create new revision.
6. Click Create new revision again.
7. Expand the Tags section.
8. Click Add tag.
9. Provide a Key and optional Value for the tag.
10. Click Create.
11. Repeat steps 1-10 for each task definition requiring remediation.
Note: When a task definition is updated, running tasks launched from the previous task
definition remain unchanged. Updating a running task requires redeploying it with the
new task definition.

## 3.13 Ensure only trusted images are used with Amazon ECS (Automated)

Level: L1

From Console:
1. Login to the ECS console using https://console.aws.amazon.com/ecs/.
2. In the left panel, click Task definitions.
3. Click the name of a task definition.
4. Click on the latest active revision of the task definition.
5. Click Create new revision.
6. Click Create new revision with JSON.
7. For each element under containerDefinitions, set image to an appropriate
image trusted by your organization.
8. Repeat steps 1-7 for each task definition requiring remediation.
Note: When a task definition is updated, running tasks launched from the previous task
definition remain unchanged. Updating a running task requires redeploying it with the
new task definition.

## 3.14 Ensure 'assignPublicIp' is set to 'DISABLED' for Amazon ECS task sets (Automated)

Level: L1

## 3.15 Ensure ECS task definitions use awsvpc network mode (Manual)

Level: L2

Migrating a task from bridge/host to 'awsvpc' is more involved than re-registering the
task definition — port mappings and other configurations all change with the network
model. Validate in non-production first.
1. Retrieve the existing container definitions:

```text
aws ecs describe-task-definition --task-definition <task-family> --region $AWS_REGION \
  --query 'taskDefinition.containerDefinitions' --output json > /tmp/containers.json
```

2. If the source task definition is bridge mode and has any 'portMappings', edit
'/tmp/containers.json' before re-registering. In awsvpc mode every 'hostPort' must
equal its 'containerPort', but bridge mode commonly uses 'hostPort: 0' (random
port assigned at runtime) or a custom host port. Without this edit the next step
fails.
• For each port mapping, either set 'hostPort' to match 'containerPort', or delete the
'hostPort' line so it defaults correctly.
• You can leave container-level memory in place — awsvpc' accepts it as-is.
3. Register the new revision:

```text
aws ecs register-task-definition --family <task-family> --region $AWS_REGION \
  --network-mode awsvpc \
  --container-definitions file:///tmp/containers.json \
  --requires-compatibilities <launch-type>
```

• Set \<launch-type\> to EC2 if the workload runs on EC2, or
MANAGED_INSTANCES if it runs on ECS Managed Instances (Fargate already
forces awsvpc, so it cannot be the source of a non-compliant taskdef)
4. Update each service to the new revision with awsvpcConfiguration:
• If the service is fronted by an ALB or NLB, the existing target group cannot be
reused — bridge/host services use 'target-type: instance' while awsvpc services
require 'target-type: ip'. Create a new ip-type target group, switch the listener rule
to it, and pass the new target group ARN in '--load-balancers' below.

```text
aws ecs update-service --cluster <cluster> --service <service> --region $AWS_REGION \
  --task-definition <task-family>:<new-revision> \
  --network-configuration 'awsvpcConfiguration={subnets=[subnet-xxx],securityGroups=[sg-xxx],assignPublicIp=DISABLED}' \
  --load-balancers '[{"targetGroupArn":"<new-ip-tg-
arn>","containerName":"<name>","containerPort":<port>}]' \
  --force-new-deployment
```

## 3.16 Ensure ECS Exec sessions have audit logging enabled (Manual)

Level: L1

1. Create the destination CloudWatch log group:

```text
aws logs create-log-group --log-group-name /ecs/exec-audit-logs --region $AWS_REGION
aws logs put-retention-policy --log-group-name /ecs/exec-audit-logs --region $AWS_REGION \
  --retention-in-days 365
```

2. For each cluster that Failed the audit, enable session logging in OVERRIDE
mode pointing at the log group from Step 1:

```text
aws ecs update-cluster --cluster <cluster-name> --region $AWS_REGION \
  --configuration '{
    "executeCommandConfiguration": {
      "logging": "OVERRIDE",
      "logConfiguration": {
        "cloudWatchLogGroupName": "/ecs/exec-audit-logs"
      }
    }
  }'
```

3. ECS Exec settings are evaluated at task launch, so force affected services to
redeploy:

```text
aws ecs update-service --cluster <cluster-name> --service <service-name> --region $AWS_REGION \
  --force-new-deployment
```

4. Verify the configuration was applied:

```text
aws ecs describe-clusters --clusters <cluster-name> --include CONFIGURATIONS --region $AWS_REGION \
  --query 'clusters[].configuration.executeCommandConfiguration' --output json
```

## 5.1 Apply updates to any apps running in Lightsail (Manual)

Level: L1

To process and apply the latest updates for the application you are using is a manual
process. Often dependent on the application itself and the operating system you are
utilizing for the Lightsail instance.
From the Console:
1. Login to AWS Console using https://console.aws.amazon.com
2. Click All services, click Lightsail under Compute.
3. This will open up the Lightsail console.
4. Select the Instance you want to update.
5. Make sure the instance status is running.
6. Click on Snapshots
7. Under Manual snapshots click on + Create snapshot
8. Give it a name you will recognize
9. Click on create

```text
while in process it will show 'Snapshotting...'
```

10. Once the date and time and snapshot name appears it is completed.
11. Click on Connect
12. Run the updates for the application discovered above in the Audit.
13. Repeat steps no. 4 – 12 to apply any application updates required on the
Lightsail instances that you are running.

## 5.2 Change default Administrator login names and passwords for applications (Manual)

Level: L1

To process and apply the latest updates for the application you are using is a manual
process. Often dependent on the application itself and the operating system you are
utilizing for the Lightsail instance.
From the Console:
1. Login to AWS Console using https://console.aws.amazon.com
2. Click All services, click Lightsail under Compute.
3. This will open up the Lightsail console.
4. Select the Instance you want to update the default administrator
settings.
5. Make sure the instance status is running.
6. Click on Snapshots
7. Under Manual snapshots click on + Create snapshot
8. Give it a name you will recognize
9. Click on create

```text
while in process it will show Snapshotting...
```

10. Once the date and time and snapshot name appears it is completed.
11. Click on Connect
12. Run the process to change either the default administrator name or
password or both.
13. Repeat steps no. 4 – 12 to apply any application default administrator
changes required on the Lightsail instances that you are running.

## 5.3 Disable SSH and RDP ports for Lightsail instances when not needed. (Manual)

Level: L1

From the Console:
1. Login to AWS Console using https://console.aws.amazon.com
2. Click All services, click Lightsail under Compute.
3. This will open up the Lightsail console.
4. Select the Windows or Linux Instance you want to review.
5. Go to the Networking section.
6. If it is a Windows instance confirm that SSH has been removed. If it is a Linux
instance confirm RDP has been removed.
7. If either ssh(Port 22) is in the Windows system and RDP(Port 3389) is in the
Linux system click the bucket icon to delete it.
8. If the server needs HTTP, TCP Port 80 confirm that the application forwards Port
80 to HTTPS, TCP Port 443.
9. If the server does not need HTTP click the bucket icon to delete it.
10. Confirm that there are no other unused or unneeded ports.
11. If the system has other ports that are not required or in use click the bucket
icon to delete it.
From the Command Line:
1. Run aws lightsail close-instance-public-ports
For Windows:

```text
aws lightsail close-instance-public-ports --instance-name <Windows_Instance_Name> --port-info fromPort=22,protocol=TCP,toPort=22
```

For Linux:

```text
aws lightsail close-instance-public-ports --instance-name <Linux_Instance_Name> --port-info fromPort=3389,protocol=TCP,toPort=3389
```

For HTTP:

```text
aws lightsail close-instance-public-ports --instance-name <ANY_Instance_Name> --port-info fromPort=80,protocol=TCP,toPort=80
```

2. Repeat for all instance names identified in the audit that have SSH, RDP or
HTTP's open and are not required based on the OS or the use of the system.

## 5.4 Ensure SSH is restricted to only IP address that should have this access. (Manual)

Level: L1

From the Console:
1. Login to AWS Console using https://console.aws.amazon.com
2. Click All services, click Lightsail under Compute.
3. This will open up the Lightsail console.
4. Select the Linux Instance you want to review.
5. Go to the Networking section.
6. Under IPv4 networking find the SSH rule as shown below.

```text
Application     Protocol        Port or range / Code    Restricted to
SSH             TCP             22                      Any IPv4 address
```

7. Click on the edit icon
8. Click on the check box next to Restrict to IP address
9. Under Source IP address (192.0.2.0) or range (192.0.2.0-
192.0.2.255 or 192.0.2.0/24) type the IP address' you want.
From the Command Line:
1. Run aws lightsail put-ins

```text
aws lightsail put-instance-public-ports --instance-name <instance_name> --port-info fromPort=22,protocol=TCP,toPort=22,cidrs=110.111.221.100/32,110.111.221.202/32
```

This command will enter the IP addresses that should have access to the instances
identified above in the Audit.
2. Run aws lightsail get-instance-port-states for the Linux instance to
confirm the new setting.

```text
aws lightsail get-instance-port-states --instance-name <instance_name>
```

This command will provide a list of available Ports and show how the cidr value for Port
22 is now set.

```text
{
    "fromPort": 22,
    "toPort": 22,
    "protocol": "tcp",
    "state": "open",
    "cidrs": [
        "110.111.221.100/32",
        "110.111.221.202/32"
    ],
    "cidrListAliases": []
},
```

3. Repeat the remediation below for all other instances identified in the Audit.

## 5.5 Ensure RDP is restricted to only IP address that should have this access. (Manual)

Level: L1

From the Console:
1. Login to AWS Console using https://console.aws.amazon.com
2. Click All services, click Lightsail under Compute.
3. This will open up the Lightsail console.
4. Select the Windows Instance you want to review.
5. Go to the Networking section.
6. Under IPv4 networking find the SSH rule as shown below.

```text
Application     Protocol        Port or range / Code    Restricted to
RDP             TCP             3389                    Any IPv4 address
```

7. Click on the edit icon
8. Click on the check box next to Restrict to IP address
9. Under Source IP address (192.0.2.0) or range (192.0.2.0-
192.0.2.255 or 192.0.2.0/24) type the IP address' you want.
From the Command Line:
1. Run aws lightsail put-ins

```text
aws lightsail put-instance-public-ports --instance-name <instance_name> --port-info fromPort=3389,protocol=TCP,toPort=3389,cidrs=110.111.221.100/32,110.111.221.202/32
```

This command will enter the IP addresses that should have access to the instances
identified above in the Audit.
2. Run aws lightsail get-instance-port-states for the Windows
instance to confirm the new setting.

```text
aws lightsail get-instance-port-states --instance-name <instance_name>
```

This command will provide a list of available Ports and show how the cidr value for Port
3389 is now set.

```text
"portStates": [
        {
            "fromPort": 3389,
            "toPort": 3389,
            "protocol": "tcp",
            "state": "open",
            "cidrs": [
                "110.111.221.100/32",
                "110.111.221.202/32"
            ],
            "cidrListAliases": []
        }
```

3. Repeat the remediation below for all other Windows instances identified in the
Audit.

## 5.6 Disable IPv6 Networking if not in use within your organization. (Manual)

Level: L1

From the Console:
1. Login to AWS Console using https://console.aws.amazon.com
2. Click All services, click Lightsail under Compute.
3. This will open up the Lightsail console.
4. Select the Windows or Linux Instance you want to review.
5. Go to the Networking section.
6. Under IPv6 networking click on the check mark next to IPv6 networking is
enabled.
7. In the Disable IPv6 for this instance?
8. Click on Yes, disable

## 5.7 Ensure you are using an IAM policy to manage access to buckets in Lightsail. (Manual)

Level: L1

From the Console:
1. Login to AWS Console using https://console.aws.amazon.com
2. Click All services, click IAM under Security, Identity, & Compliance.
3. Click Policies
4. Click Create policy
5. Click on the JSON tab
6. Copy and paste the policy below into the JSON editor replacing the text in there
and filling in the Lightsail bucket names.
**You can find the Lightsail bucket name in the Lightsail console, Storage, Under
buckets.

```text
{
 "Version": "2012-10-17",
 "Statement": [
 {
 "Sid": "LightsailAccess",
 "Effect": "Allow",
 "Action": "lightsail:*",
 "Resource": "*"
 },
 {
 "Sid": "S3BucketAccess",
 "Effect": "Allow",
 "Action": "s3:*",
 "Resource": [
 "arn:aws:s3:::<BucketName>/*",
 "arn:aws:s3:::<BucketName>"
 ]
 }
 ]
}
```

7. Click Next tags
8. Add tags based on your companies outlined Tagging policy that should be in
place based on the AWS Foundations Benchmark.
9. Click Next review
10. Click in Name* and give it a name that contains "Lightsail"
11. Review the summary.
12. Click Create policy
13. Click in the Filter policies by property or policy name and
press enter
14. Type Lightsail and press enter
15. Click on the Policy name that you just created.
16. Click on the Policy usage tab
17. Click Attach
18. Add in the Users or Group that should have this permission.
19. Click Attach policy

## 5.8 Ensure Lightsail instances are attached to the buckets (Manual)

Level: L1

From the Console:
1. Login to AWS Console using https://console.aws.amazon.com
2. Click All services, click Lightsail under Compute.
3. This will open up the Lightsail console.
4. Confirm that the instance you want to connect to the Storage bucket is in a
running state
5. If it is move on to Step 6. If it is not click on the instance name, then click on
Start. Wait for the status to read Running
6. Select Storage.
7. All Lightsail buckets are listed here.
8. Click on the bucket you want to associate with the instances.
9. Click Permissions.
10. Scroll down to Resource access.
11. Click on Attach instance
12. Click on Choose an instance
13. Select the instance
14. Click Attach
15. Repeat this for any other instances and buckets that need to be attached.
From the Command Line:
1. Run aws lightsail create-bucket

```text
aws lightsail create-bucket --bucket-name test-cli-bucket2 --bundle-id small_1_0
```

This command will create a bucket.
If you want to review the bundle size ids run this command.

```text
aws lightsail get-bucket-bundles
"bundles": [
        {
            "bundleId": "small_1_0",
            "name": "Object Storage 5GB",
            "price": 1.0,
            "storagePerMonthInGb": 5,
            "transferPerMonthInGb": 25,
            "isActive": true
        },
        {
            "bundleId": "medium_1_0",
            "name": "Object Storage 100GB",
            "price": 3.0,
            "storagePerMonthInGb": 100,
            "transferPerMonthInGb": 250,
            "isActive": true
        },
        {
            "bundleId": "large_1_0",
            "name": "Object Storage 250GB",
            "price": 5.0,
            "storagePerMonthInGb": 250,
            "transferPerMonthInGb": 500,
            "isActive": true
```

Change the "bundleId" to the size of storage you need.
Repeat and create all the S3 buckets that you need for Lightsail.

## 5.9 Ensure that your Lightsail buckets are not publicly accessible (Manual)

Level: L1

From the Console:
1. Login to AWS Console using https://console.aws.amazon.com
2. Click All services, click Lightsail under Compute.
3. This will open up the Lightsail console.
4. Select Storage.
5. All Lightsail buckets are listed here.
6. Click on the bucket name that has All objects are public (read-Only)
listed.
7. Click on Permissions
8. Click on Change permissions
9. Select All objects are private
10. Click Save
11. Repeat for any other Buckets within Lightsail that are set with All objects
are public (read-Only) and/or Individual objects can be made
public and read only
From the Command Line:
1. Run aws lightsail update-bucket

```text
aws lightsail update-bucket --bucket-name <name from list in audit> --access-rules getObject="private",allowPublicOverrides=false
```

2. The confirmation that the change was made will print out after running that
command.
3. Repeat for any other buckets listed in the audit.

## 5.10 Enable storage bucket access logging (Manual)

Level: L1

From the Console:
1. Login to AWS Console using https://console.aws.amazon.com
2. Click All services, click Lightsail under Compute.
3. This will open up the Lightsail console.
4. Select Storage.
5. All Lightsail buckets are listed here.
6. Click on a bucket name
7. Click Logging.
8. Click on the X next to Access logging is inactive
9. Select a different bucket specific to store the logging information.
10. Note the path or create a path that matches your organization style.
11. Click save
12. Click OK
13. Repeat steps 6-12 for all Lightsail buckets.

## 5.11 Ensure your Windows Server based lightsail instances are updated with the latest security patches. (Manual)

Level: L1

From the Console:
1. Login to AWS Console using https://console.aws.amazon.com
2. Click All services, click Lightsail under Compute.
3. This will open up the Lightsail console.
4. Select the Windows Instance you want to review.
5. Make sure the instance status is running.
6. Connect to the instance using Connect using RDP.
7. Log in using the credentials you have set for this instance.
8. Open a command prompt
9. Type sconfig, and then press Enter.

```text
Windows Update Settings are at number 5 and by default are set to Automatic.
```

If this is not the current setting continue with step 10. If this is the current setting skip to
step 12
10. Type 5, and then press Enter.
11. Type A for Automatic and then press Enter. Wait until the setting is saved
and you return back to the server configuration menu.
12. Type 6, and then press Enter.
13. Type A to search for (A)ll updates in the new command window, and then
press Enter.
14. Type A again to install (A)ll updates, and then press Enter.
When finished, you see a message with the installation results and more instructions (if
those apply).

## 5.12 Change the auto-generated password for Windows based instances. (Manual)

Level: L1

From the Console:
1. Login to AWS Console using https://console.aws.amazon.com
2. Click All services, click Lightsail under Compute.
3. This will open up the Lightsail console.
4. Select the Windows Instance you want to review.
5. Make sure the instance status is running.
6. Connect to the instance using Connect using RDP.
7. Log in using the credentials provided within the Lightsail console set for this
instance.
8. Use the Windows Server password manager to change your password securely
by press Ctrl + Alt + Del
9. Then choose Change a password.
** Be sure to keep a record of your password, because Lightsail doesn't store the
new password you are setting.
10. Type in the New Password
11. Click Save

## 6.1 Ensure you are using VPC Endpoints for source code access (Manual)

Level: L1

To create an interface endpoint for an App Runner
From the Console
1. Login to the AWS Console using https://console.aws.amazon.com/vpc/
2. On the left hand side, click Endpoints.
3. Click Create endpoint.
4. Under Service category, choose AWS services.
5. For Service name, select com.amazonaws."region".apprunner. "Region"
will reflect the region that your are operating in.
6. For VPC, select the VPC from which you'll access App Runner.
7. For Subnets, select one subnet per Availability Zone.
8. For Security group, select the security groups to associate with the App Runner
endpoint network interfaces.
9. For Policy, select Custom to attach a VPC endpoint policy that controls the
permissions that principals have for performing actions on resources over the
VPC endpoint.
10. Click Create endpoint.

## 8.1 Ensure AWS Batch is configured with AWS Cloudwatch Logs. (Manual)

Level: L1

From the Console
1. Login to the AWS Console using
https://console.aws.amazon.com/batch/.
2. In the left column under Console settings, Click on Permissions
3. In the Job logs section click on Edit
4. Click the Authorize Batch to use CloudWatch
5. Click Save

## 8.2 Ensure Batch roles are configured for cross-service confused deputy prevention (Manual)

Level: L1

From the Console
1. Login to the AWS Console using https://console.aws.amazon.com/iam/
2. On the left hand side under Access management, Click on Roles
3. Search for any roles identified above in the audit.
4. Click on the role and update the Action AssumeRole, aws:SourceArn to contain
the full ARN of the resource

```text
"aws:SourceArn": [
            "arn:aws:batch:us-east-1:123456789012:compute-environment/testCE",
```

5. Repeat for any roles defined in the Audit.

## 10.1 Ensure Managed Platform updates is configured (Manual)

Level: L1

From the Console:
1. Login to AWS Console using https://console.aws.amazon.com/elasticbeanstalk
2. On the left hand side click Environments
3. Click on the Environment name that you want to update
4. Under the environment_name-env in the left column click Configuration
5. Scroll down under Configurations
6. Under category look for Managed updates
7. Click on Edit
8. On the Managed Platform Updates page

```text
Managed updates - click the Enable checkbox
Weekly update window - set preferred maintenance window
Update level- set it to Minor and patch
Instance replacement - click the Enabled checkbox
```

9. Click Apply
10. Repeat steps 3-8 for each environment within the current region that needs
Managed updates set.
11. Then repeat the remediation process for all other regions identified in the
Audit.

## 10.2 Ensure Persistent logs is setup and configured to S3 (Manual)

Level: L1

From the Console:
1. Login to AWS Console using https://console.aws.amazon.com/elasticbeanstalk
2. On the left hand side click Environments
3. Click on the Environment name that you want to update
4. Under the environment_name-env in the left column click Configuration
5. Scroll down under Configurations
6. Under category look for Software
7. Click on Edit
8. On the Modify software page

```text
Instance log streaming to CloudWatch Logs
Log streaming - click the Enabled checkbox
Set the required retention based on Organization requirements
Lifecycle - Keep logs after terminating environment
```

9. Click Apply
10. Repeat steps 3-8 for each environment within the current region that needs
Managed updates set.

## 10.3 Ensure access logs are enabled. (Manual)

Level: L1

From the Console:
1. Login to AWS Console using https://console.aws.amazon.com/ec2
2. On the left hand scroll down to Load Balancing and click on Load Balancers
3. Click on the Load balancer associated with the Elastic Beanstalk Environment

```text
Typically they have AWSEB in the name.
If you utilized Elastic Beanstalk to create the Load balancer the Source Security Group listed in the Description will reference `Elastic Beanstalk~
```

4. Under the Description tab scroll down to the Attributes section
5. Under Access logs - Disabled click on Configure access logs.
6. Click the check box next to Enable access logs.
7. enter the se bucket name you have setup for the Elastic Beanstalk access logs.
**Note - if you don't have a s3 bucket already created enter an organization
name in accordance with policy and have it identify with Elastic Beanstalk. Then
click the check box next to Create this location for me
8. Click Save
9. Scroll down under the description tab and confirm that the Access logs are set as
described above.
10. Repeat steps 3-11 for each Load balancer created and used with Elastic
Beanstalk environment within the current region.
11. Then repeat the remediation process for all other regions identified in the
Audit.

## 10.4 Ensure that HTTPS is enabled on load balancer (Manual)

Level: L1

From the Console:
1. Login to AWS Console using https://console.aws.amazon.com/elasticbeanstalk
2. On the left hand side click Environments
3. Click on the Environment name that you want to review
4. Under the "environment_name-env" in the left column click Configuration
5. Scroll down under Configurations
6. Under category look for Load balancer
7. Click Edit
8. Under the Listeners section
9. Click Add listener

```text
Set listener port
Set Listener protocol to HTTPS
Set Instance Port
Sent Instance protocol to HTTPS
Select your SSL certificate
```

10. Click Add
11. Make sure it is listed as enabled. If you have other listeners not using HTTPS
make sure to turn off enabled
12. Click Apply to save the configuration changes.
13. Repeat steps 3-12 for each environment within the current region.
14. Then repeat the remediation for all other regions.

## 11.1 Ensure customer-managed keys are used to encrypt AWS Fargate ephemeral storage data for Amazon ECS (Automated)

Level: L2

From Console:
1. Login to the ECS console using https://console.aws.amazon.com/ecs/.
2. In the left panel, click Clusters.
3. Click the name of a cluster.
4. Click Update cluster.
5. Expand the Encryption section.
6. Under Fargate ephemeral storage, select a customer-managed KMS key.
Note: Ensure the KMS key has appropriate Fargate service permissions.
7. Click Update.
8. Repeat steps 1-7 for each ECS cluster requiring remediation.

## 12.1 Ensure AWS Config is Enabled for Lambda and Serverless (Manual)

Level: L2

From the Console:
1. Login to AWS Console using https://console.aws.amazon.com
2. Click All services, click Config under Management & Governance.
3. This will open up the Config dashboard.
4. Click Conformance packs
5. Click on Deploy conformance pack
6. Click on Use sample template
7. Click the down arrow under Sample template
8. Scroll down and click on Operational Best Practices for Serverless
9. Click Next
10. Give it a Conformance pack name Serverless.
11. Click Next
12. Click Deploy conformance pack
13. Click on Deploy conformance pack
14. Click on Use sample template
15. Click the down arrow under Sample template
16. Scroll down and click on Security Best Practices for Lambda
17. Click Next
18. Give it a Conformance pack name LambaSecurity.
19. Click Next
20. Click Deploy conformance pack
21. Repeat steps 2-20 for all regions used.

## 12.2 Ensure Cloudwatch Lambda insights is enabled (Manual)

Level: L1

From the Console:
1. Login to AWS Console using https://console.aws.amazon.com/lambda/
2. Click Functions.
3. Click on the name of the function.
4. Click on the Configuration tab
5. Click on 'Monitoring and operations tools'.
6. In the Monitoring and operations tools section click Edit to update the
monitoring configuration
7. In the CloudWatch Lambda Insights section click the Enhanced monitoring
button to enable
***Note - When you enable the feature using the AWS Management Console,
Amazon Lambda adds the required permissions to your function's execution role.
8. Click Save
9. Repeat steps 2-8 for each Lambda function within the current region that fails the
Audit.
10. Then repeat the Audit process for all other regions.

## 12.3 Ensure AWS Secrets manager is configured and being used by Lambda for databases (Manual)

Level: L1

From the Console:
1. Login to AWS Console using https://console.aws.amazon.com
2. Click All services, click Secrets Manager under Security, Identity and
Compliance.
3. Click on Secrets.
4. Click on Store a new secret
5. Select the Secret type
6. Enter the information

```text
For the `3 db types` listed enter the credentials and select the database.
For `other database` enter the credentials, select the db type and enter the connection parameters.
```

For Other type of secret (Lambda) create the keys and values used. - example
Username yepyep Password yepyep choose an encryption key or create a new one if
you add a new key it will take you to the KMS console. Once you create the new
key you can then select it here.
7. Click Next
8. Give the secret a name associated with your organization style and lambda
9. Click Next
10. Configure the auto rotation

```text
Rotation schedule leave as default
Select the lambda function you use to rotate the key
```

11. Click Next
12. Review all the settings
13. Click Store

## 12.4 Ensure least privilege is used with Lambda function access (Manual)

Level: L1

As building out the IAM permissions for Lambda here are some things to consider.
• Set granular IAM permissions for Lambda functions.
• Limit user access via IAM permissions to only necessary resources and
operations.
• Remove unused or outdated IAM Users, Roles and Permissions.
• Periodically review and adjust IAM permissions.
• Do not allow all-access permissions for Lambda functions as a short cut."

## 12.5 Ensure every Lambda function has its own IAM Role (Manual)

Level: L1

From the Console
1. Login to the AWS console using
https://console.aws.amazon.com/lambda/
2. In the left column, under AWS Lambda, click Functions.
3. Under Function name click on the name of the function that you want to
change/update.
4. Click the Configuration tab
5. Under General configuration on the left column, click Permissions.
6. Under the Execution role section, click Edit.
7. Scroll down to Execution role
To use an existing IAM role

```text
- Click `Use an existing role`
- Select the role from the `Existing role` dropdown.
- The IAM role can't be associated with another Lambda function and must follow the Principle of Least Privilege.
```

To use a new IAM role

```text
- Click `Create a new role from AWS policy templates`
- Provide a unique name based on company policy in the `Role name`
- Select the policy templates from the `Policy templates` dropdown.
```

8. Click Save
9. Repeat steps 2 – 8 for all the Lambda functions listed within the AWS region that
do not have a unique IAM Execution Role.
10. Repeat this remediation process for all the AWS Regions.

## 12.6 Ensure Lambda functions are not exposed to everyone. (Manual)

Level: L1

From the Console
1. Login to the AWS Console using
https://console.aws.amazon.com/lambda/.
2. In the left column, under AWS Lambda, click Functions.
3. Under Function name click on the name of the function that you want to review
4. Click the Configuration tab
5. In the left column, click Permissions.
6. In the Resource-based policy section, perform the following actions:
• Under Policy statements
• Select the policy statement that allows anonymous access
• Click Delete to remove the non-compliant statement from the resource-based
policy attached
• Within the Delete statement confirmation box, click Remove
• Click Add permissions to add a new policy statement that grants permissions to a
trusted entity only.
• On the Add permissions page configure the new policy statement to grant access
to another AWS account, IAM user, IAM role, or to another AWS service.
• Click Save
7. Repeat steps no. 2 – 6 for each Lambda function that fails the Audit above, within
the current region.
8. Repeat this Audit for all the other AWS regions.
From the Command line
1. Run 'aws lambda remove-permission'

```text
aws lambda remove-permission --function-name "name_of_function" --statement-id "SID_of_Statement"
```

This command will remove the access policy that is failing the audit for that function.
2. Run aws lambda add-permission

```text
aws lambda add-permission --function-name "name_of_function" --statement-id "correctaccess" --principal "012345678910" --action lambda:InvokeFunction
```

This adds a new policy to the function.
***Note The --principal parameter can be the The ID of the trusted AWS account,
another AWS account, IAM user, IAM role, or another AWS service.
3. The command output should display the new policy created.
4. Repeat steps 1-2 for each Lambda function from the audit for all regions.

## 12.7 Ensure Lambda functions are referencing active execution roles. (Manual)

Level: L1

From the Console
1. Login to the AWS Console using
https://console.aws.amazon.com/lambda/.
2. In the left column, under AWS Lambda, click Functions.
3. Under Function name click on the name of the function that you want to
update.
4. Click the Configuration tab
5. In the left column, click Permissions.
6. In the Execution role section, click Edit
7. In the Edit basic settings page, perform one of the following actions:

```text
- Click Use an existing role if you already a execution role for the selected Lambda function.
- Select the IAM role from the `Existing role` dropdown list.
- Click Save.
```

Or

```text
- Click To create a custom role, go to the `IAM console`.
- Click AWS Service
- Click `Lambda`.
- Click `Next: Permissions
- Attach the permission policies needed
- Click Next: Tags
- Add tags (optional) based on your Organizational policy
- Click Next: Review
- Enter a Role name and a Role description so you can attach the policy to the Lambda function
- Click `Create role`
- Refresh the Edit basic settings page
- Select the new IAM role you just created from the `Existing role` dropdown list. - Click Save.
```

8. Repeat steps 2 – 7 to update the execution role for each misconfigured Amazon
Lambda function within the current AWS region.
9. Repeat this Audit for all the other AWS regions.

## 12.8 Ensure that Code Signing is enabled for Lambda functions. (Manual)

Level: L1

From the Console
1. Login to the AWS console using
https://console.aws.amazon.com/signer
2. Click on Create Signing Profile if none are set up. If you already have
some created in the left panel click on Signing Profiles, Create Signing
Profile.
***Note a Signing Profile is a trusted publisher and is analogous to the use of a
digital signing certificate to generate signatures for your application code.
3. On the Create Signing Profile setup page provide

```text
Profile name
Specify the Signature Validity period (6 months up to 12 months is recomended)
```

4. Click on Create Profile
5. Go to the Amazon Lambda console https://console.aws.amazon.com/lambda/.
6. In the left panel, under Additional resources, click on Code signing
configurations.
7. Click on Create configuration
8. On the Create code signing configuration setup page:
• Description box - provide a short description to identify this configuration
• Click inside the Signing profile version ARN box and select the Signing
Profile created above.
• For Signature validation policy, click the signature validation policy
suitable for your Lambda function. **Note - A signature check can fail if the code
is not signed by an allowed Signing Profile, or if the signature has expired or has
been revoked.
• Click Enforce – blocking the deployment of the code and also issue a warning.
• Click Create configuration
9. Go to the Amazon Lambda console https://console.aws.amazon.com/lambda/.
10. Click Functions.
11. Under Function name click on the name of the function that you want to
review
12. Click the Configuration tab
13. In the left menu click Code signing.
14. Click Edit
15. On the Edit code signing, select the code signing configuration created
above from the drop down
16. Click Save
The Lambda function is now configured to use code signing.
17. Next Upload a signed .zip file or provide an S3 URL of a signed .zip made by
a signing job in AWS Signer.
18. To start a signing job, go to AWS Signer console at
https://console.aws.amazon.com/signer.
19. In the left panel, click on Signing Jobs.
20. Start a Signing Job to generate a signature for your code package and place
the signed code package in the specified destination path.
21. Start Signing Job setup page:

```text
- Select the Signing Profile created in dropdown list.
- Code asset source location, specify the Amazon S3 location of the code package (.zip file) to be signed. Only S3 buckets available in the current region are displayed and can be used
- Signature destination path with prefix where the signed code package should be uploaded.
- Start Job to deploy your new Signing Job
- Job status reads Succeeded, you can find the signed .zip package in your assigned S3 bucket.
```

22. Publish the signed code package to the selected Lambda function.
23. Amazon Lambda will perform signature checks to verify that the code has not
been altered since signing
Note, this final signing and publishing step (steps 17 through 23) is required even for
functions where a code signing configuration is already attached and correctly set to
Enforce, since attaching a configuration does not retroactively validate code that was
deployed before the configuration existed. Any function flagged in the audit for predating
its code signing configuration must go through this signing and publishing step to
become compliant, not just have the configuration attached.
25. Repeat steps for each Lambda function that was captured in the Audit.

## 12.9 Ensure there are no Lambda functions with admin privileges within your AWS account (Manual)

Level: L1

From the Console
1. Login in to the AWS Console using
https://console.aws.amazon.com/lambda/
2. In the left column, under AWS Lambda, click Functions.
3. Under Function name click on the name of the function that you want to
remediate
4. Click the Configuration tab
5. Click on Permissions in the left column.
6. In the Execution role section, click the Edit
7. Edit basic settings configuration page:

```text
- associate the function with an existing, compliant IAM role
- click Use an existing role from the Execution role
- select the required role from the Existing role dropdown
- click Save
```

OR

```text
- apply a new execution role to your Lambda function
- click Create a new role from AWS policy templates
- Provide a name for the new role based on org policy
- select only the necessary permission set(s) from the Policy templates - optional dropdown list.
- click Save
```

8. Repeat steps for each Lambda function within the current region that failed the
Audit.

## 12.10 Ensure Lambda functions do not allow unknown cross account access via permission policies. (Manual)

Level: L1

From the Console
1. Login to the AWS Console using
https://console.aws.amazon.com/lambda/.
2. In the left column, under AWS Lambda, click Functions.
3. Under Function name click on the name of the function that you want to review
4. Click the Configuration tab
5. In the left column, click Permissions.
6. In the Resource-based policy statements section, select the policy
statement that allows the unknown AWS Account cross-account access
7. Click Edit
8. On the Edit permissions page, replace or remove the AWS Account(s) ARN
of the unauthorized principal in the Principal box
9. Click Save
10. Repeat steps for each Lambda function that failed the Audit

## 12.11 Ensure that the runtime environment versions used for your Lambda functions do not have end of support dates. (Manual)

Level: L1

From the Console
1. Login to the AWS Console using
https://console.aws.amazon.com/lambda/.
2. In the left column, under AWS Lambda, click Functions.
3. Under Function name click on the name of the function that you want to review
4. Click Code tab
5. Go to the Runtime settings section.
6. Click Edit
7. On the Edit runtime settings page, select the latest supported version of the
runtime environment from the dropdown list.
**Note - make sure the correct architecture is also selected.
8. Click Save
9. Select the Code tab
10. Click Test from the Code source section.
11. Once the testing is completed, the execution result of your Lambda function
will be listed
12. Repeat steps for each Lambda function that failed the Audit within the current
region.
From the Command Line
1. Run aws lambda update-function-configuration using the name of the
Function you need to remediate

```text
aws lambda update-function-configuration --output table --query 'Functions[*].FunctionName'
```

This command will provide a table titled ListFunctions
2. Run aws lambda get-function-configuration using the Function names
returned in the table.

```text
aws lambda get-function-configuration --function-name "name_of_fuunction" --function-name "name_of_function" --runtime "python3.9"
```

3. The command output should return the metadata available for the reconfigured
function.
4. Repeat steps 1-2 to upgrade the runtime environment for each Amazon Lambda
function found in the Audit.

## 12.12 Ensure encryption in transit is enabled for Lambda environment variables (Manual)

Level: L1

From the Console
1. Login to the AWS Console using
https://console.aws.amazon.com/lambda/.
2. In the left column, under AWS Lambda, click Functions.
3. Under Function name click on the name of the function that you want to review
4. Click the Configuration tab
5. In the left column, click Environment variables.
6. In the Environment variables section, click Edit
7. Click the check box for Enable helpers for encryption in transit
8. Click the Encrypt option for all the variable that need to be encrypted.
9. Repeat steps 2 – 8 for each Lambda function identified in the Audit within the
current AWS region.
10. Repeat this remediation for all the other AWS regions.

## 12.13 Ensure Lambda layers are not shared publicly (Manual)

Level: L1

1. For each layer that Failed the audit, identify the statement ID granting public
access from the policy output in audit step 2 (look for the Sid field).
2. Remove the public permission:

```text
aws lambda remove-layer-version-permission --layer-name <layer-name> --region $AWS_REGION \
  --version-number <version> --statement-id <statement-id>
```

3. If cross-account access is legitimately required, grant it to specific account IDs
instead of *:

```text
aws lambda add-layer-version-permission --layer-name <layer-name> --region $AWS_REGION \
  --version-number <version> --statement-id "allow-account-123" \
  --action lambda:GetLayerVersion --principal "123456789012"
```

## 12.14 Ensure Lambda recursive invocation detection is enabled (Manual)

Level: L1

1. For each function that Failed the audit, re-enable recursive loop detection:

```text
aws lambda put-function-recursion-config --function-name <function-name> --region $AWS_REGION \
  --recursive-loop Terminate
```

2. Verify by repeating audit step 2 on the function.

## 12.15 Ensure Lambda function URLs do not use wildcard CORS origins (Manual)

Level: L1

1. For each function URL that Failed the audit, update the CORS configuration to
allow only specific origins:

```text
aws lambda update-function-url-config --function-name <function-name> --region $AWS_REGION \
  --cors '{
    "AllowOrigins": ["https://app.example.com", "https://admin.example.com"],
    "AllowMethods": ["GET", "POST"],
    "AllowHeaders": ["Content-Type", "Authorization"],
    "AllowCredentials": true
  }'
```

2. Verify by repeating audit step 2 on the function.

## 12.16 Ensure AWS Lambda Function URLs are configured to use AWS IAM authentication (Automated)

Level: L1

Update the Lambda Function URL configuration:

```text
aws lambda update-function-url-config --function-name <function-
```

name\> --auth-type AWS_IAM

## 12.17 Ensure Lambda functions accessing private resources or sensitive data are deployed within a customer managed VPC (Manual)

Level: L2

From the Console
1. Navigate to the non compliant function, open Configuration, then VPC, then Edit
2. Select the target VPC and at least two private subnets across different
Availability Zones
3. Select or create security groups enforcing least privilege for inbound and
outbound traffic
4. Save the configuration

## 16.1 Ensure communications between your applications and clients is encrypted. (Manual)

Level: L1

Confirm that the communication you have configured between you application and
clients that run inside of SimSpace Weaver are encrypted.

## 17.1 Ensure Image Builder distribution configurations do not publicly share AMIs (Manual)

Level: L1

1. For each distribution configuration that Failed the audit, retrieve its current
distributions block and remove the userGroups: ["all"] entry from each region's
amiDistributionConfiguration.launchPermission. The remediation requires a full
updated distribution config to be sent — the AWS API doesn't support patching
individual fields:

```text
# Retrieve current config
aws imagebuilder get-distribution-configuration --distribution-configuration-arn <arn> \
  --region $AWS_REGION --query 'distributionConfiguration' > /tmp/dist-config.json
# Edit /tmp/dist-config.json: in each distributions[].amiDistributionConfiguration.launchPermission,
# remove the "userGroups": ["all"] entry. To restrict to specific accounts, replace with:
#   "userIds": ["<account-id-1>", "<account-id-2>"]
# To make AMIs private to the source account only, remove the launchPermission key entirely.
# Apply the updated config
aws imagebuilder update-distribution-configuration --distribution-configuration-arn <arn> \
  --region $AWS_REGION --distributions file:///tmp/dist-config.json
```

2. Verify by repeating audit step 2 on the distribution configuration.
3. Trigger a test run of any affected pipeline and verify the resulting AMI is not
public:

```text
aws ec2 describe-images --owners self --filters Name=is-public,Values=true --region $AWS_REGION \
  --query 'Images[?starts_with(Name, `<image-builder-
prefix>`)].[ImageId,Name,Public]' --output table
```

## 17.2 Ensure Image Builder pipelines do not disable the built-in security cleanup script (Manual)

Level: L2

1. For components that Failed — remove the action that creates the skip_cleanup_*
file from the component's data and publish a new component version, then
update affected recipes to reference the new component version:

```text
aws imagebuilder create-component --name <component-name> --region $AWS_REGION \
  --semantic-version <next-version> --platform Linux \
  --data file://component-fixed.yaml
```

2. For recipes that Failed — image recipes are immutable, so create a new recipe
version whose userDataOverride adds the perform_cleanup flag file before any
other commands.
• Publish the new recipe version with the corrected override:

```text
aws imagebuilder create-image-recipe --name <recipe-name> --region $AWS_REGION \
  --semantic-version <next-version> --parent-image <parent-image> \
  --components '[{"componentArn": "<component-arn>"}]' \
  --additional-instance-configuration "userDataOverride=$(base64 -w0 user-data-fixed.sh)"
```

• Update any pipelines using the old recipe to reference the new version.

## 18.1 Ensure ECR repositories have image scanning enabled (Manual)

Level: L1

Before remediating, teams should determine the appropriate scanning level for their
workload:
• Basic scanning — Free, Clair-based, scans OS packages only. Suitable for
teams with cost sensitivity or where container images are thin OS layers only.
• Enhanced scanning — Amazon Inspector-powered, scans OS packages plus
programming language libraries, supports continuous rescanning. Suitable for
teams deploying application code in containers where library CVEs are a
concern. Incurs Amazon Inspector per-image assessment charges.
Apply the remediation for whichever level you select.
Option A — Enable Enhanced scanning (recommended for application workloads):

```text
aws ecr put-registry-scanning-configuration --region $AWS_REGION \
  --scan-type ENHANCED \
  --rules '[{"scanFrequency":"CONTINUOUS_SCAN","repositoryFilters":[{"filter":"*","filterType":"WILDCARD"}]}]'
```

• The put-registry-scanning-configuration call auto-enables Amazon Inspector for
ECR. Valid scan frequencies under Enhanced scanning are SCAN_ON_PUSH
(scan only when images are pushed) or CONTINUOUS_SCAN (push + ongoing
rescans as new CVEs are disclosed — recommended).
Option B — Enable Basic scanning per repository:
For each repository that Failed the audit, enable scan-on-push:

```text
aws ecr put-image-scanning-configuration --region $AWS_REGION \
  --repository-name <repo-name> \
  --image-scanning-configuration scanOnPush=true
```

## 18.2 Ensure ECR repositories have lifecycle policies configured (Manual)

Level: L2

For each repository that Failed the audit, apply a lifecycle policy. The example below
expires untagged images after 14 days and keeps only the last 30 tagged versions:

```text
aws ecr put-lifecycle-policy --repository-name <repo-name> --region $AWS_REGION \
  --lifecycle-policy-text '{
    "rules": [
      {
        "rulePriority": 1,
        "description": "Expire untagged images after 14 days",
        "selection": {
          "tagStatus": "untagged",
          "countType": "sinceImagePushed",
          "countUnit": "days",
          "countNumber": 14
        },
        "action": {"type": "expire"}
      },
      {
        "rulePriority": 2,
        "description": "Keep only last 30 tagged images",
        "selection": {
          "tagStatus": "tagged",
          "tagPrefixList": ["v"],
          "countType": "imageCountMoreThan",
          "countNumber": 30
        },
        "action": {"type": "expire"}
      }
    ]
  }'
```

## 18.3 Ensure ECR repositories use immutable image tags (Manual)

Level: L1

For each repository that Failed the audit, set image tag immutability:

```text
aws ecr put-image-tag-mutability --repository-name <repo-name> --region $AWS_REGION \
  --image-tag-mutability IMMUTABLE
```

## 18.4 Ensure private ECR repositories do not allow public access via resource policies (Manual)

Level: L1

1. For each repository that Failed the audit, retrieve the current policy and edit the
offending statement so the principal is restricted to specific accounts (or removed
if no cross-account access is needed):

```text
# Retrieve current policy
aws ecr get-repository-policy --repository-name <repo-name> --region $AWS_REGION \
  --query 'policyText' --output text > /tmp/repo-policy.json
```

Edit '/tmp/repo-policy.json'. Replace "Principal": "*" (or "Principal":
{"AWS": "*"}) with one of the following, depending on the intent:
• No cross-account access needed — delete the entire statement.
• Specific external accounts — "Principal": { "AWS":
["arn:aws:iam::\<account-id-1\>:root", "arn:aws:iam::\<account-
id-2\>:root"] }
• All accounts within your AWS Organization — keep "Principal": "*" but
add a Condition: "Condition": { "StringEquals":
{ "aws:PrincipalOrgID": "\<o-xxxxxxxxxx\>" } }
2. Apply the corrected policy:

```text
aws ecr set-repository-policy --repository-name <repo-name> --region $AWS_REGION \
  --policy-text file:///tmp/repo-policy.json
```

• If the repository should have no policy at all, delete it instead:

```text
aws ecr delete-repository-policy --repository-name <repo-name> --region $AWS_REGION
```

3. For a Failed registry policy, apply the same logic via aws ecr put-registry-
policy --policy-text file:///tmp/registry-policy.json or
remove with aws ecr delete-registry-policy --region
$AWS_REGION.
