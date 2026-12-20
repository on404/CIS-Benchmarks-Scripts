# Remediation steps - CIS Amazon Web Services Foundations Benchmark v7.1.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 2.1.1 Ensure centralized root access in AWS Organizations (Manual)

Level: L2

1. Sign in to the AWS Management Console with the management account.
2. In the console search bar, type Organizations and open AWS Organizations.
• On the Overview page, confirm that an Organization exists and that this account
is listed as the Management account.
3. In AWS Organizations, choose Services. Locate AWS Identity and Access
Management in the list and, if it is not already enabled, choose Enable trusted
access and confirm.
• This allows IAM to integrate with AWS Organizations to manage root access
centrally.
4. In the console search bar, type IAM and open IAM. In the left navigation pane,
choose Root access management. If you see Root access management is
disabled, choose Enable.
• In the enable dialog, confirm that you want to - "Root credentials management"
and if desired - "Privileged root actions in member accounts"
• In the Delegated administrator field, enter the account ID of the account that will
manage root user access and take privileged actions on member accounts. AWS
recommends using an account intended for security or management purposes,
not a general workload account.
• When you enable centralized root access in the console, IAM also enables
trusted access for IAM in AWS Organizations if it isn’t already enabled.
• Choose Enable to save the configuration.

## 2.1.2 Ensure authorization guardrails for all AWS Organization accounts (Manual)

Level: L2

Design or confirm baseline guardrail SCPs.
1. From the AWS Organizations console, go to Policies → Service control policies.
• If you already have standard guardrail SCPs that implement your security
baseline, note their names.
• If you do not have such policies, choose Create policy and create at least one
baseline guardrail SCP that encodes non-negotiable security requirements.
2. Do the same step as above but for RCPs if needed. From the AWS
Organizations console, go to Policies → Resource control policies.
3. Attach guardrail authorization policies to the root and/or OUs. In AWS
Organizations, choose AWS accounts, then select the Root of the organization.
• Go to the Policies tab, then within section for Service control policies, choose
Attach, and select the baseline guardrail SCP(s) you identified or created in step
1.
• If using RCPs, then within section for Resource control policies, choose Attach,
and select the baseline guardrail RCP(s) you identified or created in step 2.
• If your design uses different guardrails per OU (for example, stricter policies for
production OU), select each OU in turn and attach the appropriate guardrail
SCPs and RCPs to those OUs.
• AWS recommends testing authorization policies in a staging OU before attaching
them broadly to the root to avoid unintended service disruption.

## 2.1.3 Ensure Organizations management account is not used for workloads (Manual)

Level: L2

1. Inventory all workload resources currently in the management account (compute,
storage, databases, application services).
2. For each class of workload resource (for example, production, non-production,
shared services), create or confirm dedicated member accounts within the
organization and place them into the appropriate OUs.
3. For each workload resource, design a migration plan to the appropriate member
account.
• Execute the migrations in phases, starting with lower-risk environments (for
example, development/test) before production.
4. Review and adjust IAM roles and permissions in the management account so
that only personnel responsible for organization governance and security have
access
5. Update architecture diagrams, runbooks, and onboarding processes to state that
new workloads must be deployed only into designated workload accounts, not
the management account.

## 2.1.4 Ensure Organizational Units are structured by environment and sensitivity (Manual)

Level: L2

1. Work with security, platform, and application teams to agree on a small set of
top-level OUs such as:
• Security / Management
• Shared Services / Infrastructure
• Prod
• Non-Prod (dev, test, staging)
• You may also define dedicated OUs for highly regulated workloads.
2. In the AWS Organizations console (management account), navigate to AWS
Accounts. Under the root, create the agreed top-level OUs. If needed, create
child OUs under these.
3. Export or list all existing accounts and their current OUs. Create a simple
mapping from each account to its target OU based on environment and
sensitivity.
4. In the AWS Organizations console (management account), navigate to AWS
Accounts. Move accounts into the new environment/sensitivity-based OUs
according to your mapping.
• Start with low-risk accounts (for example, sandbox and non-production) to
validate effects of inherited policies and guardrails before moving production and
high-sensitivity accounts.
5. After accounts have been moved, remove old OUs that no longer reflect the
target structure.
• Ensure no active accounts remain directly under the root unless explicitly justified
and documented.
6. Update architecture docs, onboarding runbooks, and account request processes
to require new accounts to be created in the correct OU based on environment
and sensitivity.

## 2.1.5 Ensure delegated admin manages AWS Organizations policies (Manual)

Level: L2

1. Identify a dedicated member account for governance/policy management (for
example, create a new “Policy Management” account or use an existing Security
account)
2. You must be in the management account with permissions to manage
Organizations resource policies. Navigate to AWS Organizations console, then
click on Settings and browse to "Delegated administrator for AWS Organizations"
section.
3. If no policy exists, click on Delegate. If a policy exists, choose Edit policy.
• In the policy editor, paste or construct a delegation policy statement mentioning
the Principal as the AWS account Root which is being delegated access to, and
the Actions with the list of least-privileged permissions that could be performed
by the delegated AWS account.
• Save and validate the delegation policy.
4. Sign in to the delegated administrator account and open the AWS Organizations
console.
• Confirm that policy management (Policies, Attach/Detach, etc.) is accessible and
that users/roles in this account can perform Organizations tasks without
management-account access.
5. Grant IAM roles/users in the delegated admin account only the permissions
needed for Organizations policy management.
6. Update procedures so that routine Organizations policy tasks are performed from
the delegated account, reserving the management account for tasks that only it
can perform

## 2.1.6 Ensure delegated admins manage AWS Organizations- integrated services (Manual)

Level: L2

Note: This remediation section uses AWS CloudTrail as a concrete example. You must
perform similar procedure for all other AWS services that integrate with AWS
Organizations and support delegated administration that are in use in your environment.
1. In the management account, verify that trusted access for CloudTrail is enabled
in AWS Organizations (AWS Organizations → Services).
2. In the management account CloudTrail console, choose Settings in the left
navigation pane. Scroll to Organization delegated administrators.
3. Click on "Register administrator"
• Enter the account ID of the designated Logging or Security account.
• Click on Register administrator. CloudTrail will automatically create the
necessary service-linked roles and register the account.
4. In the delegated administrator account, open the CloudTrail console and confirm
that the organization trail is visible and administrative actions are accessible.
5. Update operational runbooks so that routine CloudTrail administration is
performed from the delegated admin account, not the management account.

## 2.2 Maintain current AWS account contact details (Manual)

Level: L1

This activity can only be performed via the AWS Console, with a user who has
permission to read and write Billing information (aws-portal:*Billing).
From Console:
1. Sign in to the AWS Management Console and open the Billing and Cost
Management console at https://console.aws.amazon.com/billing/home#/.
2. On the navigation bar, choose your account name, and then choose Account.
3. On the Account Settings page, next to Account Settings, choose Edit.
4. Next to the field that you need to update, choose Edit.
5. After you have entered your changes, choose Save changes.
6. After you have made your changes, choose Done.
7. To edit your contact information, under Contact Information, choose Edit.
8. For the fields that you want to change, type your updated information, and then
choose Update.
From Command Line:
1. Run the following command:

```text
aws account put-contact-information '{
"AddressLine1": "<AddressLine 1>",
"AddressLine2": "<AddressLine 2>",
"City": "<City>",
"CompanyName": "<Company Name>",
"CountryCode": "<Country Code>",
"FullName": "<Full Name>",
"PhoneNumber": "<Phone Number>",
"PostalCode": "<Postal Code>",
"StateOrRegion": "<State or Region>"
}'
```

## 2.3 Ensure security contact information is registered (Manual)

Level: L1

Perform the following to establish security contact information:
From Console:
1. Click on your account name at the top right corner of the console
2. From the drop-down menu click My Account
3. Scroll down to the Alternate Contacts section
4. Enter contact information in the Security section
From Command Line:
Run the following command with the following input parameters: --email-address, --
name, and --phone-number.

```text
aws account put-alternate-contact --alternate-contact-type SECURITY --email-address "" --name "" --phone-number ""
```

Note: Consider specifying an internal email distribution list to ensure emails are
regularly monitored by more than one individual.

## 2.4 Ensure no 'root' user account access key exists (Automated)

Level: L1

Perform the following to delete active 'root' user access keys.
From Console:
1. Sign in to the AWS Management Console as 'root' and open the IAM console at
https://console.aws.amazon.com/iam/
2. Click on \<root_account\> at the top right and select Security Credentials
from the drop down list
3. Click on Access Keys (Access Key ID and Secret Access Key)
4. If there are active keys:
• Deactivate the key under Status
• Click Delete (Deleted keys cannot be recovered)
Note: While a key can be made inactive, it will still appear in CLI audit output and may
result in a false positive. Keys should be deleted to ensure compliance.

## 2.5 Ensure MFA is enabled for the 'root' user account (Automated)

Level: L1

Note: To manage MFA devices for the 'root' AWS account, you must use root
credentials. MFA cannot be managed for the root account using IAM users or roles.
Perform the following to establish MFA for the 'root' user account:
From Console:
1. Sign in to the AWS Management Console using the root user email
2. In the top right corner, click the account name
3. Choose Security Credentials
4. Under the Multi-Factor authentication (MFA), locate the root user
5. Choose Assign MFA device (or Activate MFA, depending on UI version)
6. Select Virtual MFA device
7. Choose one of the following:
• Scan the QR code using your MFA app, or
• Select Show secret key for manual configuration and enter it into your MFA app
8. Enter the first authentication code in Authentication Code 1
9. Wait for a new code, then enter it in Authentication Code 2
10. Click Assign Virtual MFA

## 2.6 Ensure hardware MFA is enabled for the 'root' user account (Manual)

Level: L2

Perform the following to configure hardware MFA for the 'root' user account:
From Console:
1. Sign in to the AWS Management Console using the root account
2. Click on \<root_account\> at the top right and select Security Credentials
from the drop-down list
3. Under Multi-Factor Authentication (MFA), locate the root user
4. If a virtual MFA device is already assigned, remove it before proceeding
5. Click Assign MFA device (or Manage MFA, depending on UI version)
6. Select Security key or hardware MFA device
7. Enter the required device details (e.g., serial number or follow prompts for
security key)
8. Enter authentication codes if required
9. Click Assign MFA

## 2.7 Eliminate use of the 'root' user for administrative and daily tasks (Manual)

Level: L1

If the 'root' user account is being used for daily activities or administrative tasks that do
not require root access:
1. Stop using the root account for routine operations
2. Create and use IAM roles or users with least privilege instead
3. Change the root user password
4. Deactivate or delete any access keys associated with the root user
From Command Line:
1. Run the following command as the root user in the account to delete the root
login profile:

```text
aws iam delete-login-profile
```

This removes the password associated with the root account and prevents console
authentication using the root user.

## 2.8 Ensure IAM password policy requires minimum length of 14 or greater (Automated)

Level: L1

Perform the following to set the password policy as prescribed:
From Console:
1. Login to AWS Console (with appropriate permissions to View Identity Access
Management Account Settings)
2. Go to IAM Service
3. Select Account Settings on the Left Pane
4. Set "Minimum password length" to 14 or greater
5. Select "Apply password policy"
From Command Line:
1. Run the following command:

```text
aws iam update-account-password-policy --minimum-password-length 14
```

Note: Note: All commands starting with "aws iam update-account-password-policy" can
be combined into a single command.

## 2.9 Ensure IAM password policy prevents password reuse (Automated)

Level: L1

Perform the following to set the password policy as prescribed:
From Console:
1. Login to AWS Console (with appropriate permissions to View Identity Access
Management Account Settings)
2. Go to IAM Service
3. Select Account Settings on the left Pane
4. Check Prevent password reuse
5. Set Remember XX password(s) to 24 or greater
From Command Line:
1. Run the following command:

```text
aws iam update-account-password-policy --password-reuse-prevention 24
```

Note: All commands starting with "aws iam update-account-password-policy" can be
combined into a single command.

## 2.10 Ensure multi-factor authentication (MFA) is enabled for all IAM users that have a console password (Automated)

Level: L1

Perform the following to enable MFA:
From Console:
1. Sign in to the AWS Management Console and open the IAM console at
'https://console.aws.amazon.com/iam/'
2. In the left pane, select Users.
3. Select the IAM user
4. Choose the Security credentials tab
5. Under Multi-factor authentication (MFA), select Assign MFA
device
6. Select Virtual MFA device (or hardware/security key as applicable), then
choose Continue
7. Configure the MFA device by:
• Scanning the QR code, or
• Entering the secret key manually
8. Enter two consecutive authentication codes
9. Select Assign MFA

## 2.11 Ensure credentials unused for 45 days or more are disabled (Automated)

Level: L1

From Console:
Perform the following to deactivate or remove unused credentials:
1. Login to the AWS Management Console and open the IAM console
2. Click on the User
3. Select the user
4. Click Security Credentials
Disable Console Access:
5. In the Console sign-in section, select Manage console access
6. If Console last sign-in is greater than 45 days, select Disable access
Deactivate or Delete Access Keys:
7. In the Access keys section:
• Deactivate unused keys, or
• Delete keys that are no longer required
From Command Line:
1. Delete unused access keys:

```text
aws iam delete-access-key --access-key-id <access-key-id> --user-name <user-name>
```

2. Remove console access:

```text
aws iam delete-login-profile --user-name <user-name>
```

## 2.12 Ensure access keys are rotated every 90 days or less (Automated)

Level: L1

Perform the following to rotate access keys:
From Console:
1. Sign in to the AWS Management Console and open the IAM console
(https://console.aws.amazon.com/iam)
2. Click on Users
3. Select the user
4. Navigate to Security credentials
Rotate Access Keys:
5. Click Create access key
6. Update all applications and tools to use the new access key
7. After confirming successful use of the new key:
• Deactivate the old key
• Delete the old key when no longer needed
From Command Line:
1. Create a new access key:

```text
aws iam create-access-key --user-name <user-name>
```

2. Update all applications and tools to use the new access key
3. Check usage of the old key:

```text
aws iam get-access-key-last-used --access-key-id <access-key-id>
```

4. Deactivate the old key:

```text
aws iam update-access-key --access-key-id <access-key-id> --status Inactive --user-name <user-name>
```

5. After confirming no usage, delete the old key:

```text
aws iam delete-access-key --access-key-id <access-key-id> --user-name <user-name>
```

## 2.13 Ensure IAM users receive permissions only through groups (Automated)

Level: L1

From Console:
Create and configure a group:
1. Sign in to the AWS Management Console and open the IAM
console(https://console.aws.amazon.com/iam/)
2. In the navigation pane, click User Groups and then click Create Group
3. Enter a group name and click Next
4. Select the appropriate policies
5. Click Create Group
Add users to the group:
6. Navigate to User Groups
7. Select the group
8. Click Add users to group
9. Select users and click Add users
Remove direct user policies:
10. Navigate to Users
11. Select the user
12. Go to the Permissions tab
13. Remove any directly attached policies
From Command Line:
1. Create a group:

```text
aws iam create-group --group-name <group-name>
```

2. Attach a policy to the group:

```text
aws iam attach-group-policy --group-name <group-name> --policy-arn <policy-arn>
```

3. Add user to group:

```text
aws iam add-user-to-group --user-name <user-name> --group-name <group-name>
```

4. Detach managed policies from user:

```text
aws iam detach-user-policy --user-name <user-name> --policy-arn <policy-arn>
```

5. Delete inline policies from user:

```text
aws iam delete-user-policy --user-name <user-name> --policy-name <policy-name>
```

## 2.14 Ensure IAM policies that allow full "*:*" administrative privileges are not attached (Automated)

Level: L1

From Console:
1. Sign in to the AWS Management Console and open the IAM console
2. In the navigation pane, click Policies
3. Search for the policy identified in the audit step
4. Select the policy
5. Choose Detach
6. Detach the policy from all Users, Groups, and Roles
7. Delete the policy if it is no longer required
From Command Line:
1. List all entities attached to the policy:

```text
aws iam list-entities-for-policy --policy-arn <policy_arn>
```

2. Detach from users:

```text
aws iam detach-user-policy --user-name <iam_user> --policy-arn <policy_arn>
```

3. Detach from groups:

```text
aws iam detach-group-policy --group-name <iam_group> --policy-arn <policy_arn>
```

4. Detach from roles:

```text
aws iam detach-role-policy --role-name <iam_role> --policy-arn <policy_arn>
```

## 2.15 Ensure a support role has been created to manage incidents with AWS Support (Automated)

Level: L1

From Console:
1. Sign in to the AWS Management Console and open the IAM console
2. Navigate to Roles
3. Click Create role
4. Configure the trusted entity (e.g., your AWS account or identity provider)
5. Attach the AWSSupportAccess policy
6. Complete role creation
7. Assign the role to appropriate users or groups
From Command Line:
1. Create a trust policy (example):

```text
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Principal": {
        "AWS": "arn:aws:iam::<account-id>:root"
      },
      "Action": "sts:AssumeRole"
    }
  ]
}
```

2. Create the role:

```text
aws iam create-role --role-name <role-name> --assume-role-policy-document file://trust-policy.json
```

3. Attach the AWS Support policy:

```text
aws iam attach-role-policy --policy-arn arn:aws:iam::aws:policy/AWSSupportAccess --role-name <role-name>
```

## 2.16 Ensure IAM instance roles are used for AWS resource access from instances (Automated)

Level: L2

From Console:
1. Sign in to the AWS Management Console and navigate to the EC2 dashboard at
https://console.aws.amazon.com/ec2/
2. In the left navigation panel, choose Instances
3. Select the EC2 instance you want to modify
4. Click Actions
5. Click Security
6. Click Modify IAM role
7. Select an existing IAM role or create a new one
8. Click Update IAM role
9. Repeat for all applicable instances
From Command Line:
1. Identify instances without roles (all regions):

```text
for r in $(aws ec2 describe-regions --query "Regions[].RegionName" --output text); do aws ec2 describe-instances --region "$r" --query "Reservations[].Instances[?IamInstanceProfile==null].[InstanceId, '$r']" --output text done
```

2. Attach an instance profile:

```text
aws ec2 associate-iam-instance-profile --region <region-name> --instance-id <Instance-ID> --iam-instance-profile Name="Instance-Profile-Name"
```

3. Verify the role is attached:

```text
aws ec2 describe-instances --region <region-name> --instance-id <Instance-ID> --query 'Reservations[*].Instances[*].IamInstanceProfile'
```

4. Repeat steps 2 and 3 for each EC2 instance in your AWS account that requires
an IAM role to be attached.

## 2.17 Ensure that all expired SSL/TLS certificates stored in AWS IAM are removed (Automated)

Level: L1

From Console:
Removing expired certificates via the AWS Management Console is not currently
supported. Use the CLI to delete IAM-stored certificates.
From Command Line:
1. Run the following command to delete an expired certificate:

```text
aws iam delete-server-certificate --server-certificate-name <CERTIFICATE_NAME>
```

2. A successful command returns no output

## 2.18 Ensure that IAM External Access Analyzer is enabled for all regions (Automated)

Level: L1

From Console:
Perform the following to enable IAM Access Analyzer for IAM policies:
1. Open the IAM console at https://console.aws.amazon.com/iam/
2. Choose Access analyzer
3. Select Create analyzer
4. Select External access analyzer
5. Confirm the region
6. Optionally provide a name and tags
7. Select Create analyzer
8. Repeat for each active region
From Command Line:
1. Create an analyzer in a region:

```text
aws accessanalyzer list-analyzers --type <ACCOUNT|ORGANIZATION> --region <region_name> | grep status
```

2. Repeat for each region as required

## 2.19 Ensure IAM users are managed centrally via identity federation or AWS Organizations for multi-account environments (Manual)

Level: L2

The remediation procedure will vary based on the organization's implementation of
identity federation and or AWS Organizations.
Ensure the following:
1. IAM users are centrally managed through a single identity provider
2. Local IAM users are removed from member accounts, except for service
accounts where required
3. Access to accounts is granted through role assumption
4. Where possible, migrate to AWS IAM Identity Center for centralized access
management
5. Avoid legacy per-account federation configurations

## 2.20 Ensure access to AWSCloudShellFullAccess is restricted (Manual)

Level: L1

From Console
1. Open the IAM console at https://console.aws.amazon.com/iam/
2. In the left pane, select Policies
3. Search for and select AWSCloudShellFullAccess
4. Select the Entities attached tab
5. For each attached entity:
• Select the entity
• Choose Detach
From Command Line (optional automation):

```text
POLICY_ARN="arn:aws:iam::aws:policy/AWSCloudShellFullAccess"
# Detach from users
for u in $(aws iam list-entities-for-policy --policy-arn "$POLICY_ARN" --query "PolicyUsers[].UserName" --output text); do
  echo "Detaching from user: $u"
  aws iam detach-user-policy --user-name "$u" --policy-arn "$POLICY_ARN"
done
# Detach from roles
for r in $(aws iam list-entities-for-policy --policy-arn "$POLICY_ARN" --query "PolicyRoles[].RoleName" --output text); do
  echo "Detaching from role: $r"
  aws iam detach-role-policy --role-name "$r" --policy-arn "$POLICY_ARN"
done
# Detach from groups
for g in $(aws iam list-entities-for-policy --policy-arn "$POLICY_ARN" --query "PolicyGroups[].GroupName" --output text); do
  echo "Detaching from group: $g"
  aws iam detach-group-policy --group-name "$g" --policy-arn "$POLICY_ARN"
done
```

## 2.21 Ensure AWS resource policies do not allow unrestricted access using "Principal": "*" (Manual)

Level: L1

If a resource policy contains "Principal": "*" with "Effect": "Allow" and
lacks sufficient restrictions, modify the policy to limit access.
OPTION 1 – Restrict the Principal Replace the wildcard principal ("Principal": "*") with a
specific account, role, user, or service.
Example: Non-Compliant Policy

```text
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "AllowPublicAccess",
      "Effect": "Allow",
      "Principal": "*",
      "Action": "sqs:SendMessage",
      "Resource": "arn:aws:sqs:us-east-1:123456789012:my-queue"
    }
  ]
}
```

Steps:
1. Retrieve the current policy:

```text
aws sqs get-queue-attributes \
  --queue-url https://sqs.us-east-1.amazonaws.com/123456789012/my-queue \
  --attribute-names Policy \
  --query 'Attributes.Policy'
```

2. Update the policy with a specific principal:

```text
aws sqs set-queue-attributes \
  --queue-url https://sqs.us-east-1.amazonaws.com/123456789012/my-queue \
  --attributes '{
    "Policy": "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Sid\":\"AllowSpecificAccount\",\"Effect\":\"Allow\",\"Principal\":{\"AWS\":\"arn:aws:iam::345678901234:root\"},\"Action\":\"sqs:SendMessage\",\"Resource\":\"arn:aws:sqs:us-east-1:123456789012:my-queue\"}]}"
  }'
```

Resulting Compliant Policy:

```text
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "AllowSpecificAccount",
      "Effect": "Allow",
      "Principal": {
        "AWS": "arn:aws:iam::345678901234:root"
      },
      "Action": "sqs:SendMessage",
      "Resource": "arn:aws:sqs:us-east-1:123456789012:my-queue"
    }
  ]
}
```

OPTION 2 – Restrict Using Conditions If a wildcard principal is required, add restrictive
conditions.
Example compliant policy:

```text
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "AllowServiceIntegration",
      "Effect": "Allow",
      "Principal": "*",
      "Action": "sqs:SendMessage",
      "Resource": "arn:aws:sqs:us-east-1:123456789012:my-queue",
      "Condition": {
        "StringEquals": {
          "aws:SourceAccount": "345678901234"
        }
      }
    }
  ]
}
```

## 3.1.1 Ensure S3 Bucket Policy is set to deny HTTP requests (Automated)

Level: L2

From Console:
1. Sign in to the AWS Management Console and open the Amazon S3 console
2. Select the bucket
3. Select the Permissions tab
4. Select Bucket policy
5. Add one of the following statements to the policy
Deny HTTP requests:

```text
{
    "Sid": <optional>,
    "Effect": "Deny",
    "Principal": "*",
    "Action": "s3:*",
    "Resource": "arn:aws:s3:::<bucket_name>/*",
    "Condition": {
        "Bool": {
            "aws:SecureTransport": "false"
        }
    }
}
```

Enforce TLS version:

```text
{
    "Sid": "<optional>",
    "Effect": "Deny",
    "Principal": "*",
    "Action": "s3:*",
    "Resource": [
        "arn:aws:s3:::<bucket_name>",
        "arn:aws:s3:::<bucket_name>/*"
    ],
    "Condition": {
        "NumericLessThan": {
            "s3:TlsVersion": "1.2"
        }
    }
}
```

6. Save the policy
7. Repeat for all relevant buckets
From Console
Using AWS Policy Generator:
1. Repeat steps 1-4 above
2. Click on Policy Generator at the bottom of the Bucket Policy editor
3. Select S3 Bucket Policy as the policy type
4. Configure the statement:
• Effect = Deny
• Principal = *
• AWS Service = Amazon S3
• Actions = *
• Amazon Resource Name = \<ARN of the S3 Bucket\>
5. Select Generate Policy
6. Copy the generated policy and add it to the bucket policy
From Command Line:
1. Export the existing policy, if one exists:

```text
aws s3api get-bucket-policy --bucket <bucket_name> --query Policy --output text > policy.json
```

If the bucket does not already have a policy, create a new policy.json file containing
a valid bucket policy document.
2. Modify policy.json to include one of the following deny statements within the
Statement array.
Option 1: Deny HTTP requests

```text
{
    "Sid": <optional>,
    "Effect": "Deny",
    "Principal": "*",
    "Action": "s3:*",
    "Resource": "arn:aws:s3:::<bucket_name>/*",
    "Condition": {
        "Bool": {
            "aws:SecureTransport": "false"
        }
    }
}
```

Option 2: Enforce minimum TLS version

```text
{
    "Sid": "<optional>",
    "Effect": "Deny",
    "Principal": "*",
    "Action": "s3:*",
    "Resource": [
        "arn:aws:s3:::<bucket_name>",
        "arn:aws:s3:::<bucket_name>/*"
    ],
    "Condition": {
        "NumericLessThan": {
            "s3:TlsVersion": "1.2"
        }
    }
}
```

3. Apply the modified policy back to the S3 bucket:

```text
aws s3api put-bucket-policy --bucket <bucket_name> --policy file://policy.json
```

## 3.1.2 Ensure MFA Delete is enabled on S3 buckets (Manual)

Level: L2

Perform the steps below to enable MFA delete on an S3 bucket:
Note:
• You cannot enable MFA Delete using the AWS Management Console; you must
use the AWS CLI or API.
• You must use your 'root' account to enable MFA Delete on S3 buckets.
From Command line:
1. Run the s3api put-bucket-versioning command:

```text
aws s3api put-bucket-versioning \
  --bucket my-bucket \
  --versioning-configuration Status=Enabled,MFADelete=Enabled \
  --mfa "arn:aws:iam::<account-id>:mfa/root-account-mfa-device <MFA-code>"
```

## 3.1.3 Ensure all data in Amazon S3 has been discovered, classified, and secured when necessary (Manual)

Level: L2

Perform the steps below to enable and configure Amazon Macie:
From Console:
1. Log on to the Macie console at
https://console.aws.amazon.com/macie/.
2. Click Get started.
3. Click Enable Macie.
Set up a repository for sensitive data discovery results:
1. In the left pane, under Settings, click Discovery results.
2. Make sure Create bucket is selected.
3. Create a bucket and enter a name for it. The name must be unique across all S3
buckets, and it must start with a lowercase letter or a number.
4. Click Advanced.
5. For block all public access, make sure Yes is selected.
6. For KMS encryption, specify the AWS KMS key that you want to use to encrypt
the results. The key must be a symmetric customer master key (CMK) that is in
the same region as the S3 bucket.
7. Click Save.
Create a job to discover sensitive data:
1. In the left pane, click S3 buckets. Macie displays a list of all the S3 buckets for
your account.
2. Check the box for each bucket that you want Macie to analyze as part of the job.
3. Click Create job.
4. Click Quick create.
5. For the Name and Description step, enter a name and, optionally, a description of
the job.
6. Click Next.
7. For the Review and create step, click Submit.
Review your findings:
1. In the left pane, click Findings.
2. To view the details of a specific finding, choose any field other than the check
box for the finding.
If you are using a third-party tool to manage and protect your S3 data, follow the vendor
documentation for implementing and configuring that tool.

## 3.1.4 Ensure that S3 is configured with 'Block Public Access' enabled (Automated)

Level: L1

If utilizing Block Public Access (bucket settings)
From Console:
1. Login to the AWS Management Console and open the Amazon S3 console using
https://console.aws.amazon.com/s3/.
2. Select the check box next to a bucket.
3. Click 'Edit public access settings'.
4. Click 'Block all public access'
5. Repeat for all the buckets in your AWS account that contain sensitive data.
From Command Line:
1. List all of the S3 buckets:

```text
aws s3 ls
```

2. Enable Block Public Access on a specific bucket:

```text
aws s3api put-public-access-block --bucket <bucket-name> --public-access-block-configuration "BlockPublicAcls=true,IgnorePublicAcls=true,BlockPublicPolicy=true,RestrictPublicBuckets=true"
```

If utilizing Block Public Access (account settings)
From Console:
If the output reads true for the separate configuration settings, then Block Public
Access is enabled on the account.
1. Login to the AWS Management Console and open the Amazon S3 console using
https://console.aws.amazon.com/s3/.
2. Click Block Public Access (account settings).
3. Click Edit to change the block public access settings for all the buckets in your
AWS account.
4. Update the settings and click Save.
5. When you're asked for confirmation, enter confirm. Then click Confirm to
save your changes.
From Command Line:
To enable Block Public Access for this account, run the following command:

```text
aws s3control put-public-access-block
--public-access-block-configuration BlockPublicAcls=true, IgnorePublicAcls=true, BlockPublicPolicy=true, RestrictPublicBuckets=true
--account-id <account-id>
```

## 3.1.5 Ensure S3 Buckets Have Encryption at Rest Enabled with Appropriate Key Management (Manual)

Level: L2

1. Create or identify the appropriate customer managed KMS key, with a key
policy restricting usage to the specific IAM roles or users that require it
2. Open the target S3 bucket in the AWS Console
3. Select the Properties tab and edit Default Encryption
4. Choose SSE-KMS and select the customer managed key
5. For existing objects encrypted under SSE-S3, use S3 Batch Operations or a copy
in place operation to re encrypt them under the new key, since default encryption
changes only apply to new objects going forward

## 3.2.1 Ensure that encryption-at-rest is enabled for RDS instances (Automated)

Level: L1

From Console:
1. Login to the AWS Management Console and open the RDS dashboard at
https://console.aws.amazon.com/rds/.
2. In the left navigation panel, click on Databases.
3. Select the Database instance that needs to be encrypted.
4. Click the Actions button placed at the top right and select Take Snapshot.
5. On the Take Snapshot page, enter the name of the database for which you want
to take a snapshot in the Snapshot Name field and click on Take Snapshot.
6. Select the newly created snapshot, click the Action button placed at the top
right, and select Copy snapshot from the Action menu.
7. On the Make Copy of DB Snapshot page, perform the following:
• In the New DB Snapshot Identifier field, enter a name for the new
snapshot.
• Check Copy Tags. The new snapshot must have the same tags as the source
snapshot.
• Select Yes from the Enable Encryption dropdown list to enable encryption.
You can choose to use the AWS default encryption key or a custom key from the
Master Key dropdown list.
8. Click Copy Snapshot to create an encrypted copy of the selected instance's
snapshot.
9. Select the new Snapshot Encrypted Copy and click the Action button located at
the top right. Then, select the Restore Snapshot option from the Action menu.
This will restore the encrypted snapshot to a new database instance.
10. On the Restore DB Instance page, enter a unique name for the new
database instance in the DB Instance Identifier field.
11. Review the instance configuration details and click Restore DB Instance.
12. After the new instance is provisioned:
• Update application configuration to use the new encrypted database endpoint
• Remove the unencrypted instance once migration is complete
Note: This remediation procedure assumes that the database has been taken offline (or
operating in read-only mode) and is static when the snapshot is taken. If the database is
still in use, any changes made between the time the snapshot is made and the new
encrypted database is brought online will be lost.
For production databases, consider implementing replication or planned downtime to
ensure data consistency during migration.
From Command Line:
1. List all RDS database instances:

```text
aws rds describe-db-instances --region <region-name> --query 'DBInstances[*].DBInstanceIdentifier'
```

2. Check if the instance is encrypted:

```text
aws rds describe-db-instances --region <region-name> --db-instance-identifier --query 'DBInstances[*].StorageEncrypted'
```

3. Create a snapshot:

```text
aws rds create-db-snapshot --region <region-name> --db-snapshot-identifier <db-
snapshot-name> --db-instance-identifier <db-name>
```

4. List KMS key aliases:

```text
aws kms list-aliases --region <region-name>
```

5. Create an encrypted copy of the snapshot:

```text
aws rds copy-db-snapshot --region <region> \
  --source-db-snapshot-identifier <source-snapshot> \
  --target-db-snapshot-identifier <target-snapshot> \
  --copy-tags \
  --kms-key-id <kms-key-id>
```

6. Restore the encrypted snapshot (default VPC):

```text
aws rds restore-db-instance-from-db-snapshot --region <region> \
  --db-instance-identifier <new-db-name> \
  --db-snapshot-identifier <snapshot-name>
```

7. (Optional) Create a DB subnet group (if using custom VPC):

```text
aws rds create-db-subnet-group \
  --db-subnet-group-name <name> \
  --db-subnet-group-description <description> \
  --subnet-ids '["subnet-1","subnet-2","subnet-3"]'
```

8. Restore using the subnet group:

```text
aws rds restore-db-instance-from-db-snapshot --region <region> \
  --db-subnet-group-name <subnet-group> \
  --db-instance-identifier <new-db-name> \
  --db-snapshot-identifier <snapshot-name>
```

9. Verify the new database instance:

```text
aws rds describe-db-instances --region <region> --query 'DBInstances[*].DBInstanceIdentifier'
```

10. Confirm encryption is enabled:

```text
aws rds describe-db-instances --region <region> \
  --db-instance-identifier <db-name> \
  --query 'DBInstances[*].StorageEncrypted'
```

## 3.2.2 Ensure the Auto Minor Version Upgrade feature is enabled for RDS instances (Automated)

Level: L1

From Console:
1. Log in to the AWS management console and navigate to the RDS dashboard at
https://console.aws.amazon.com/rds/.
2. In the left navigation panel, click Databases.
3. Select the RDS instance that you want to update.
4. Click on the Modify button located at the top right side.
5. On the Modify DB Instance: \<instance identifier\> page, In the
Maintenance section, select Auto minor version upgrade and click the
Yes radio button.
6. At the bottom of the page, click Continue, and check Apply Immediately to
apply the changes immediately, or select Apply during the next
scheduled maintenance window to avoid any downtime.
7. Review the changes and click Modify DB Instance. The instance status
should change from available to modifying and back to available. Once the
feature is enabled, the Auto Minor Version Upgrade status should change
to Yes.
From Command Line:
1. Run the describe-db-instances command to list all RDS database instance
names available in the selected AWS region:

```text
aws rds describe-db-instances --region <region-name> --query 'DBInstances[*].DBInstanceIdentifier'
```

2. The command output should return each database instance identifier.
3. Run the modify-db-instance command to modify the configuration of a
selected RDS instance. This command will apply the changes immediately.
Remove --apply-immediately to apply changes during the next scheduled
maintenance window and avoid any downtime:

```text
aws rds modify-db-instance --region <region-name> --db-instance-identifier <db-
instance-identifier> --auto-minor-version-upgrade --apply-immediately
```

4. The command output should reveal the new configuration metadata for the RDS
instance, including the AutoMinorVersionUpgrade parameter value.
5. Run the describe-db-instances command to check if the Auto Minor
Version Upgrade feature has been successfully enabled:

```text
aws rds describe-db-instances --region <region-name> --db-instance-identifier <db-
instance-identifier> --query 'DBInstances[*].AutoMinorVersionUpgrade'
```

6. The command output should return the feature's current status set to true,
indicating that the feature is enabled, and that the minor engine upgrades will
be applied to the selected RDS instance.

## 3.2.3 Ensure that RDS instances are not publicly accessible (Automated)

Level: L1

From Console:
1. Log in to the AWS management console and navigate to the RDS dashboard at
https://console.aws.amazon.com/rds/.
2. Under the navigation panel, on the RDS dashboard, click Databases.
3. Select the RDS instance that you want to update.
4. Click Modify from the dashboard top menu.
5. On the Modify DB Instance panel, under the Connectivity section, click on
Additional connectivity configuration and update the value for
Publicly Accessible to Not publicly accessible to restrict public
access.
6. Follow the below steps to update subnet configurations:
• Select the Connectivity and security tab, and click the VPC attribute
value inside the Networking section.
• Select the Details tab from the VPC dashboard's bottom panel and click the
Route table configuration attribute value.
• On the Route table details page, select the Routes tab from the dashboard's
bottom panel and click Edit routes.
• On the Edit routes page, update the Destination of Target which is set to igw-
xxxxx and click Save routes.
7. On the Modify DB Instance panel, click Continue, and in the Scheduling of
modifications section, perform one of the following actions based on your
requirements:
• Select Apply during the next scheduled maintenance window to
apply the changes automatically during the next scheduled maintenance window.
• Select Apply immediately to apply the changes right away. With this option,
any pending modifications will be asynchronously applied as soon as possible,
regardless of the maintenance window setting for this RDS database instance.
Note that any changes available in the pending modifications queue are also
applied. If any of the pending modifications require downtime, choosing this
option can cause unexpected downtime for the application.
8. Repeat steps 3-7 for each RDS instance in the current region.
9. Change the AWS region from the navigation bar to repeat the process for other
regions.
From Command Line:
1. Run the describe-db-instances command to list all available RDS database
identifiers in the selected AWS region:

```text
aws rds describe-db-instances --region <region-name> --query 'DBInstances[*].DBInstanceIdentifier'
```

2. The command output should return each database instance identifier.
3. Run the modify-db-instance command to modify the configuration of a
selected RDS instance, disabling the Publicly Accessible flag for that
instance. This command uses the apply-immediately flag. If you want to
avoid any downtime, the --no-apply-immediately flag can be used:

```text
aws rds modify-db-instance --region <region-name> --db-instance-identifier <db-
instance-name> --no-publicly-accessible --apply-immediately
```

4. The command output should reveal the PubliclyAccessible configuration
under pending values, to be applied at the specified time.
5. Updating the Internet Gateway destination via the AWS CLI is not currently
supported. To update information about the Internet Gateway, please use the
AWS Console procedure.
6. Repeat steps 1-5 for each RDS instance provisioned in the current region.
7. Change the AWS region by using the --region filter to repeat the process for other
regions.

## 3.2.4 Ensure Multi-AZ deployments are used for enhanced availability in Amazon RDS (Manual)

Level: L1

From Console:
1. Login to the AWS Management Console and open the RDS dashboard at AWS
RDS Console.
2. In the left navigation pane, click on Databases.
3. Select the database instance that needs Multi-AZ deployment to be enabled.
4. Click the Modify button at the top right.
5. Scroll down to the Availability & Durability section.
6. Under Multi-AZ deployment, select Yes to enable.
7. Review the changes and click Continue.
8. On the Review page, choose Apply immediately to make the change
without waiting for the next maintenance window, or Apply during the next
scheduled maintenance window.
9. Click Modify DB Instance to apply the changes.
From Command Line:
1. Run the following command to modify the RDS instance and enable Multi-AZ:

```text
aws rds modify-db-instance --region <region-name> --db-instance-identifier <db-name> --multi-az --apply-immediately
```

2. Confirm that the Multi-AZ deployment is enabled by running the following
command:

```text
aws rds describe-db-instances --region <region-name> --db-instance-identifier <db-name> --query 'DBInstances[*].MultiAZ'
```

• The output should return True, indicating that Multi-AZ is enabled.
3. Repeat the procedure for other instances as necessary.

## 3.2.5 Ensure Deletion Protection is Enabled for RDS Instances (Manual)

Level: L2

From Console:
1. Open the target RDS instance in the AWS Console
2. Select Modify
3. Under Deletion Protection, select Enable deletion protection
4. Apply the change, either immediately or during the next maintenance window
depending on operational preference
5. Confirm the setting shows as Enabled on the instance's Configuration tab
From Command Line:
1. For each instance, run the following command:

```text
aws rds modify-db-instance --db-instance-identifier <db-instance-identifier> --deletion-protection
```

By adding the --apply-immediately parameter, the change will be applied without
waiting for the next maintenance window, otherwise it will be applied during the next
scheduled maintenance window.

## 3.3.1 Ensure that encryption is enabled for EFS file systems (Automated)

Level: L1

It is important to note that EFS file system data-at-rest encryption must be turned
on when creating the file system. If an EFS file system has been created without
data-at-rest encryption enabled, then you must create another EFS file system
with the correct configuration and transfer the data.
Steps to create an EFS file system with data encrypted at rest:
From Console:
1. Login to the AWS Management Console and Navigate to the Elastic File
System (EFS) dashboard.
2. Select File Systems from the left navigation panel.
3. Click the Create File System button from the dashboard top menu to start
the file system setup process.
4. On the Configure file system access configuration page, perform the
following actions:
• Choose an appropriate VPC from the VPC dropdown list.
• Within the Create mount targets section, check the boxes for all of the
Availability Zones (AZs) within the selected VPC. These will be your mount
targets.
• Click Next step to continue.
5. Perform the following on the Configure optional settings page:
• Create tags to describe your new file system.
• Choose performance mode based on your requirements.
• Check the Enable encryption box and choose aws/elasticfilesystem
from the Select KMS master key dropdown list to enable encryption for the
new file system, using the default master key provided and managed by AWS
KMS.
• Click Next step to continue.
6. Review the file system configuration details on the review and create page
and then click Create File System to create your new AWS EFS file system.
7. Copy the data from the old unencrypted EFS file system onto the newly created
encrypted file system.
8. Remove the unencrypted file system as soon as your data migration to the newly
created encrypted file system is completed.
9. Change the AWS region from the navigation bar and repeat the entire process for
the other AWS regions.
From CLI:
1. Run the describe-file-systems command to view the configuration
information for the selected unencrypted file system identified in the Audit steps:

```text
aws efs describe-file-systems --region <region> --file-system-id <file-system-id>
```

2. The command output should return the configuration information.
3. To provision a new AWS EFS file system, you need to generate a universally
unique identifier (UUID) to create the token required by the create-file-
system command. To create the required token, you can use a randomly
generated UUID from "https://www.uuidgenerator.net".
4. Run the create-file-system command using the unique token created at the
previous step:

```text
aws efs create-file-system --region <region> --creation-token <uuid> --performance-mode generalPurpose --encrypted
```

5. The command output should return the new file system configuration metadata.
6. Run the create-mount-target command using the EFS file system ID
returned from step 4 as the identifier and the ID of the Availability Zone (AZ) that
will represent the mount target:

```text
aws efs create-mount-target --region <region> --file-system-id <file-system-id> --subnet-id <subnet-id>
```

7. The command output should return the new mount target metadata.
8. Now you can mount your file system from an EC2 instance.
9. Copy the data from the old unencrypted EFS file system to the newly created
encrypted file system.
10. Remove the unencrypted file system as soon as your data migration to the
newly created encrypted file system is completed:

```text
aws efs delete-file-system --region <region> --file-system-id <unencrypted-file-
system-id>
```

11. Change the AWS region by updating the --region and repeat the entire
process for the other AWS regions.

## 4.1 Ensure CloudTrail is enabled in all regions (Manual)

Level: L1

Perform the following to enable global (Multi-region) CloudTrail logging:
From Console:
1. Sign in to the AWS Management Console and open the IAM console at
https://console.aws.amazon.com/cloudtrail.
2. Click on Trails in the left navigation pane.
3. Click Get Started Now if it is presented, then:
• Click Add new trail.
• Enter a trail name in the Trail name box.
• A trail created in the console is a multi-region trail by default.
• Specify an S3 bucket name in the S3 bucket box.
• Specify the AWS KMS alias under the Log file SSE-KMS encryption
section, or create a new key.
• Click Next.
4. Ensure the Management events check box is selected.
5. Ensure both Read and Write are checked under API activity.
6. Click Next.
7. Review your trail settings and click Create trail.
From Command Line:
Create a multi-region trail:

```text
aws cloudtrail create-trail --name <trail-name> --bucket-name <s3-bucket-for-
cloudtrail> --is-multi-region-trail
```

Enable multi-region on an existing trail:

```text
aws cloudtrail update-trail --name <trail-name> --is-multi-region-trail
```

Note: Creating a CloudTrail trail via the CLI without providing any overriding options
configures all read and write Management Events to be logged by default.

## 4.2 Ensure CloudTrail log file validation is enabled (Automated)

Level: L2

Perform the following to enable log file validation on a given trail:
From Console:
1. Sign in to the AWS Management Console and open the IAM console at
https://console.aws.amazon.com/cloudtrail.
2. Click on Trails in the left navigation pane.
3. Click on the target trail.
4. Within the General details section, click edit.
5. Under Advanced settings, check the enable box under Log file
validation.
6. Click Save changes.
From Command Line:
Enable log file validation on a trail:

```text
aws cloudtrail update-trail --name <trail_name> --enable-log-file-validation
```

Note that periodic validation of logs using these digests can be carried out by running
the following command:

```text
aws cloudtrail validate-logs --trail-arn <trail_arn> --start-time <start_time> --end-time <end_time>
```

## 4.3 Ensure AWS Config is enabled in all regions (Automated)

Level: L2

To implement AWS Config configuration:
From Console:
1. Select the region you want to focus on in the top right of the console.
2. Click Services.
3. Click Config.
4. If a Config Recorder is enabled in this region, navigate to the Settings page from
the navigation menu on the left-hand side. If a Config Recorder is not yet enabled
in this region, select "Get Started".
5. Select "Record all resources supported in this region".
6. Choose to include global resources (IAM resources).
7. Specify an S3 bucket in the same account or in another managed AWS account.
8. Create an SNS Topic from the same AWS account or another managed AWS
account.
Note: In AWS Control Tower or Landing Zone Accelerator (LZA) environments, AWS
Config setup and recording may be deployed and managed automatically. Configuration
changes should be performed through the centralized governance framework rather
than directly in individual accounts.
From Command Line:
1. Ensure there is an appropriate S3 bucket, SNS topic, and IAM role per the AWS
Config Service prerequisites.
2. Run this command to create a new configuration recorder:

```text
aws configservice put-configuration-recorder --configuration-recorder name=<config-
recorder-name>,roleARN=arn:aws:iam::<account-id>:role/<iam-role> --recording-group allSupported=true,includeGlobalResourceTypes=true
```

3. Create a delivery channel configuration file locally which specifies the channel
attributes, populated from the prerequisites set up previously:

```text
{
  "name": "<delivery-channel-name>",
  "s3BucketName": "<bucket-name>",
  "snsTopicARN": "arn:aws:sns:<region>:<account-id>:<sns-topic>",
  "configSnapshotDeliveryProperties": {
    "deliveryFrequency": "Twelve_Hours"
  }
}
```

4. Run this command to create a new delivery channel, referencing the json
configuration file made in the previous step:

```text
aws configservice put-delivery-channel --delivery-channel file://<delivery-channel-
file>.json
```

5. Start the configuration recorder by running the following command:

```text
aws configservice start-configuration-recorder --configuration-recorder-name <config-recorder-name>
```

## 4.4 Ensure that server access logging is enabled on the CloudTrail S3 bucket (Manual)

Level: L1

Perform the following to enable server access logging:
From Console:
1. Sign in to the AWS Management Console and open the S3 console at
https://console.aws.amazon.com/s3.
2. Under All Buckets click on the target S3 bucket.
3. Click on Properties in the top right of the console.
4. Under Server access logging, click Edit.
5. Configure bucket logging:
• Check the Enabled box.
• Select a Target Bucket from the list.
• Enter a Target Prefix.
6. Click Save.
From Command Line:
1. Get the name of the S3 bucket that CloudTrail is logging to:

```text
aws cloudtrail describe-trails --region <region-name> --query trailList[*].S3BucketName
```

2. Create a logging configuration file and populate the following values:

```text
{
        "LoggingEnabled": {
                "TargetBucket": "<TargetBucket>",
                "TargetPrefix": "<TargetPrefix>",
                "TargetGrants": [
                        {
                        "Grantee": {
                                "Type": "AmazonCustomerByEmail",
                                "EmailAddress": ""
                                },
                        "Permission": "FULL_CONTROL"
                        }
                ]
        }
}
```

3. Save the file as \<file\>.json
4. Apply the logging configuration:

```text
aws s3api put-bucket-logging --bucket <bucket-name> --bucket-logging-status file://<file>.json
```

## 4.5 Ensure CloudTrail logs are encrypted at rest using KMS CMKs (Automated)

Level: L2

Perform the following to configure CloudTrail to use SSE-KMS:
From Console:
1. Sign in to the AWS Management Console and open the CloudTrail console at
https://console.aws.amazon.com/cloudtrail.
2. In the left navigation pane, choose Trails.
3. Click on a trail.
4. Under the S3 section, click the edit button (pencil icon).
5. Click Advanced.
6. Select an existing CMK from the KMS key Id drop-down menu.
• Note: Ensure the CMK is located in the same region as the S3 bucket.
• Note: You will need to apply a KMS key policy on the selected CMK in order for
CloudTrail, as a service, to encrypt and decrypt log files using the CMK provided.
View the AWS documentation for editing the selected CMK Key policy.
7. Click Save.
8. You will see a notification message stating that you need to have decryption
permissions on the specified KMS key to decrypt log files.
9. Click Yes.
From Command Line:
Run the following command to specify a KMS key ID to use with a trail:

```text
aws cloudtrail update-trail --name <trail-name>  --kms-key-id <cloudtrail-kms-key>
```

Run the following command to attach a key policy to a specified KMS key:

```text
aws kms put-key-policy --key-id <cloudtrail-kms-key> --policy <cloudtrail-kms-key-
policy>
```

## 4.6 Ensure rotation for customer-created symmetric CMKs is enabled (Automated)

Level: L2

From Console:
1. Sign in to the AWS Management Console and open the KMS console at:
https://console.aws.amazon.com/kms.
2. In the left navigation pane, click Customer-managed keys.
3. Select a key with Key spec = SYMMETRIC_DEFAULT that does not have
automatic rotation enabled.
4. Select the Key rotation tab.
5. Check the Automatically rotate this KMS key every year box.
6. Click Save.
7. Repeat steps 3–6 for all customer-managed CMKs that do not have automatic
rotation enabled.
From Command Line:
1. Run the following command to enable key rotation:

```text
aws kms enable-key-rotation --key-id <kms-key-id>
```

## 4.7 Ensure VPC flow logging is enabled in all VPCs (Automated)

Level: L2

Perform the following to enable VPC Flow Logs:
From Console:
1. Sign into the management console.
2. Select Services, then select VPC.
3. In the left navigation pane, select Your VPCs.
4. Select a VPC.
5. In the right pane, select the Flow Logs tab.
6. If no Flow Log exists, click Create Flow Log.
7. For Filter, select Reject.
8. Enter a Role and Destination Log Group.
9. Click Create Log Flow.
10. Click on CloudWatch Logs Group.
Note: Setting the filter to "Reject" will dramatically reduce the accumulation of logging
data for this recommendation and provide sufficient information for the purposes of
breach detection, research, and remediation. However, during periods of least privilege
security group engineering, setting the filter to "All" can be very helpful in discovering
existing traffic flows required for the proper operation of an already running
environment.
From Command Line:
1. Create a policy document, name it role_policy_document.json, and paste
the following content:

```text
{
    "Version": "2012-10-17",
    "Statement": [
        {
            "Sid": "test",
            "Effect": "Allow",
            "Principal": {
                "Service": "vpc-flow-logs.amazonaws.com"
            },
            "Action": "sts:AssumeRole"
        }
    ]
}
```

2. Create another policy document, name it iam_policy.json, and paste the
following content:

```text
{
    "Version": "2012-10-17",
    "Statement": [
        {
            "Effect": "Allow",
            "Action":[
                "logs:CreateLogGroup",
                "logs:CreateLogStream",
                "logs:DescribeLogGroups",
                "logs:DescribeLogStreams",
                "logs:PutLogEvents",
                "logs:GetLogEvents",
                "logs:FilterLogEvents"
            ],
            "Resource": "*"
        }
    ]
}
```

3. Run the following command to create an IAM role:

```text
aws iam create-role --role-name <aws-support-iam-role> --assume-role-policy-document file://<file-path>role_policy_document.json
```

4. Run the following command to create an IAM policy:

```text
aws iam create-policy --policy-name <iam-policy-name> --policy-document file://<file-path>iam-policy.json
```

5. Run the attach-group-policy command, using the IAM policy ARN returned
from the previous step to attach the policy to the IAM role:

```text
aws iam attach-group-policy --policy-arn arn:aws:iam::<aws-account-id>:policy/<iam-
policy-name> --group-name <group-name>
```

• If the command succeeds, no output is returned.
6. Run the describe-vpcs command to get a list of VPCs in the selected region:

```text
aws ec2 describe-vpcs --region <region>
```

• The command output should return a list of VPCs in the selected region.
7. Run the create-flow-logs command to create a flow log for a VPC:

```text
aws ec2 create-flow-logs --resource-type VPC --resource-ids <vpc-id> --traffic-type REJECT --log-group-name <log-group-name> --deliver-logs-permission-arn <iam-role-
arn>
```

8. Repeat step 7 for other VPCs in the selected region.
9. Change the region by updating --region, and repeat the remediation procedure
for each region.

## 4.8 Ensure that object-level logging for write events is enabled for S3 buckets (Automated)

Level: L2

From Console:
1. Login to the AWS Management Console and navigate to the S3 dashboard at
https://console.aws.amazon.com/s3/.
2. In the left navigation panel, click buckets, and then click the name of the S3
bucket you want to examine.
3. Click the Properties tab to see the bucket configuration in detail.
4. In the AWS CloudTrail data events section, select the trail name for
recording activity. You can choose an existing trail or create a new one by
clicking the Configure in CloudTrail button or navigating to the CloudTrail
console.
5. Once the trail is selected, select the Data Events check box.
6. Select S3 from the Data event type drop-down.
7. Select Log all events from the Log selector template drop-down.
8. Repeat steps 2-7 to enable object-level logging of write events for other S3
buckets.
From Command Line:
1. To enable object-level data events logging for S3 buckets within your AWS
account, run the put-event-selectors command using the name of the trail
that you want to reconfigure as identifier:

```text
aws cloudtrail put-event-selectors --region <region-name> --trail-name <trail-name> --event-selectors '[{ "ReadWriteType": "WriteOnly", "IncludeManagementEvents":true, "DataResources": [{ "Type": "AWS::S3::Object", "Values": ["arn:aws:s3:::<s3-bucket-
name>/"] }] }]'
```

2. The command output will be object-level event trail configuration.
3. If you want to enable it for all buckets at once, change the Values parameter to
["arn:aws:s3"] in the previous command.
4. Repeat step 1 for each s3 bucket to update object-level logging of write
events.
5. Change the AWS region by updating the --region command parameter, and
perform the process for the other regions.

## 4.9 Ensure that object-level logging for read events is enabled for S3 buckets (Automated)

Level: L2

From Console:
1. Login to the AWS Management Console and navigate to S3 dashboard at
https://console.aws.amazon.com/s3/.
2. In the left navigation panel, click buckets and then click the name of the S3
bucket that you want to examine.
3. Click the Properties tab to see the bucket configuration in detail.
4. In the AWS Cloud Trail data events section, select the trail name for
recording activity. You can choose an existing trail or create a new one by
clicking the Configure in CloudTrail button or navigating to the CloudTrail
console.
5. Once the trail is selected, select the Data Events check box.
6. Select S3 from the Data event type drop-down.
7. Select Log all events from the Log selector template drop-down.
8. Repeat steps 2-7 to enable object-level logging of read events for other S3
buckets.
From Command Line:
1. To enable object-level data events logging for S3 buckets within your AWS
account, run the put-event-selectors command using the name of the trail
that you want to reconfigure as identifier:

```text
aws cloudtrail put-event-selectors --region <region-name> --trail-name <trail-name> --event-selectors '[{ "ReadWriteType": "ReadOnly", "IncludeManagementEvents":true, "DataResources": [{ "Type": "AWS::S3::Object", "Values": ["arn:aws:s3:::<s3-bucket-
name>/"] }] }]'
```

2. The command output will be object-level event trail configuration.
3. If you want to enable it for all buckets at once, change the Values parameter to
["arn:aws:s3"] in the previous command.
4. Repeat step 1 for each s3 bucket to update object-level logging of read
events.
5. Change the AWS region by updating the --region command parameter, and
perform the process for the other regions.

## 4.10 Ensure all AWS-managed web front-end services have access logging enabled (Manual)

Level: L1

Following instructions enable standard access logging for CloudFront distributions using
the AWS Management Console.
1. Open the CloudFront console from the AWS Management Console.
2. Click Distributions in the left navigation and click on the Distribution ID needing
remediation.
3. Go to the "Logging" tab and click on "Create access log delivery"
• Select "Deliver to" for your preferred location: S3 or CloudWatch log group
• Select the ARN of your log destination resource
• Click on Submit
4. Confirm if you see the access log destination in the logging tab

## 5.1 Ensure unauthorized API calls are monitored (Manual)

Level: L2

If you are using CloudTrail trails and CloudWatch, perform the following steps to set up
the metric filter, alarm, SNS topic, and subscription:
1. Create a metric filter based on the provided filter pattern that checks for
unauthorized API calls and uses the \<trail-log-group-name\> taken from
audit step 1:

```text
aws logs put-metric-filter --log-group-name <trail-log-group-name> --filter-name <unauthorized-api-calls-metric> --metric-transformations metricName=unauthorized_api_calls_metric,metricNamespace=CISBenchmark,metricValue=1 --filter-pattern "{ ($.errorCode ="*UnauthorizedOperation") || ($.errorCode ="AccessDenied*") && ($.sourceIPAddress!="delivery.logs.amazonaws.com") && ($.eventName!="HeadBucket") }"
```

Note: You can choose your own metricName and metricNamespace strings.
Using the same metricNamespace for all Foundations Benchmark metrics will
group them together.
2. Create an SNS topic that the alarm will notify:

```text
aws sns create-topic --name <sns-topic-name>
```

Note: You can execute this command once and then reuse the same topic for all
monitoring alarms.
Note: Capture the TopicArn that is displayed when creating the SNS topic in
step 2.
3. Create an SNS subscription for the topic created in step 2:

```text
aws sns subscribe --topic-arn <sns-topic-arn> --protocol <sns-protocol> --notification-endpoint <sns-subscription-endpoints>
```

Note: You can execute this command once and then reuse the same
subscription for all monitoring alarms.
4. Create an alarm that is associated with the CloudWatch Logs metric filter created
in step 1 and the SNS topic created in step 2:

```text
aws cloudwatch put-metric-alarm --alarm-name  "unauthorized_api_calls_alarm" --metric-name  "unauthorized_api_calls_metric"  --statistic Sum --period 300 --threshold 1 --comparison-operator GreaterThanOrEqualToThreshold --evaluation-periods 1 --namespace "CISBenchmark" --alarm-actions <sns-topic-
arn>
```

## 5.2 Ensure management console sign-in without MFA is monitored (Manual)

Level: L1

If you are using CloudTrail trails and CloudWatch, perform the following steps to set up
the metric filter, alarm, SNS topic, and subscription:
1. Create a metric filter based on the provided filter pattern that checks for AWS
Management Console sign-ins without MFA and uses the \<trail-log-group-
name\> taken from audit step 1.

```text
aws logs put-metric-filter --log-group-name <trail-log-group-name> --filter-name `<no-mfa-console-signin-metric>` --metric-transformations metricName= `<no-mfa-console-signin-metric>`,metricNamespace='CISBenchmark',metricValue=1--filter-pattern '{ ($.eventName = "ConsoleLogin") && ($.additionalEventData.MFAUsed != "Yes") }'
```

Or, to reduce false positives in case Single Sign-On (SSO) is used in the
organization:

```text
aws logs put-metric-filter --log-group-name <trail-log-group-name> --filter-name `<no-mfa-console-signin-metric>` --metric-transformations metricName= `<no-mfa-console-signin-metric>`,metricNamespace='CISBenchmark',metricValue=1--filter-pattern '{ ($.eventName = "ConsoleLogin") && ($.additionalEventData.MFAUsed != "Yes") && ($.userIdentity.type = "IAMUser") && ($.responseElements.ConsoleLogin = "Success") }'
```

Note: You can choose your own metricName and metricNamespace strings.
Using the same metricNamespace for all Foundations Benchmark metrics will
group them together.
2. Create an SNS topic that the alarm will notify:

```text
aws sns create-topic --name <sns-topic-name>
```

Note: You can execute this command once and then reuse the same topic for all
monitoring alarms.
Note: Capture the TopicArn that is displayed when creating the SNS topic in
step 2.
3. Create an SNS subscription for the topic created in step 2:

```text
aws sns subscribe --topic-arn <sns-topic-arn> --protocol <sns-protocol> --notification-endpoint <sns-subscription-endpoints>
```

Note: You can execute this command once and then reuse the same
subscription for all monitoring alarms.
4. Create an alarm that is associated with the CloudWatch Logs metric filter created
in step 1 and the SNS topic created in step 2:

```text
aws cloudwatch put-metric-alarm --alarm-name `<no-mfa-console-signin-alarm>` --metric-name `<no-mfa-console-signin-metric>` --statistic Sum --period 300 --threshold 1 --comparison-operator GreaterThanOrEqualToThreshold --evaluation-periods 1 --namespace 'CISBenchmark' --alarm-actions <sns-topic-
arn>
```

## 5.3 Ensure usage of the 'root' account is monitored (Manual)

Level: L1

If you are using CloudTrail trails and CloudWatch, perform the following steps to set up
the metric filter, alarm, SNS topic, and subscription:
1. Create a metric filter based on the provided filter pattern that checks for 'root'
account usage and uses the \<trail-log-group-name\> taken from audit step
1:

```text
aws logs put-metric-filter --log-group-name `<trail-log-group-name>` --filter-name `<root-usage-metric>` --metric-transformations metricName= `<root-usage-metric>` ,metricNamespace='CISBenchmark',metricValue=1 --filter-pattern '{ $.userIdentity.type = "Root" && $.userIdentity.invokedBy NOT EXISTS && $.eventType != "AwsServiceEvent" }'
```

Note: You can choose your own metricName and metricNamespace strings.
Using the same metricNamespace for all Foundations Benchmark metrics will
group them together.
2. Create an SNS topic that the alarm will notify:

```text
aws sns create-topic --name <sns-topic-name>
```

Note: You can execute this command once and then reuse the same topic for all
monitoring alarms.
Note: Capture the TopicArn that is displayed when creating the SNS topic in
step 2.
3. Create an SNS subscription for the topic created in step 2:

```text
aws sns subscribe --topic-arn <sns-topic-arn> --protocol <sns-protocol> --notification-endpoint <sns-subscription-endpoints>
```

Note: You can execute this command once and then reuse the same
subscription for all monitoring alarms.
4. Create an alarm that is associated with the CloudWatch Logs metric filter created
in step 1 and the SNS topic created in step 2:

```text
aws cloudwatch put-metric-alarm --alarm-name `<root-usage-alarm>` --metric-name `<root-usage-metric>` --statistic Sum --period 300 --threshold 1 --comparison-operator GreaterThanOrEqualToThreshold --evaluation-periods 1 --namespace 'CISBenchmark' --alarm-actions <sns_topic_arn>
```

## 5.4 Ensure IAM policy changes are monitored (Manual)

Level: L1

If you are using CloudTrail trails and CloudWatch, perform the following steps to set up
the metric filter, alarm, SNS topic, and subscription:
1. Create a metric filter based on the provided filter pattern that checks for IAM
policy changes and the \<trail-log-group-name\> taken from audit step 1:

```text
aws logs put-metric-filter --log-group-name `<trail-log-group-name>` --filter-name `<iam-changes-metric>` --metric-transformations metricName= `<iam-changes-metric>`,metricNamespace='CISBenchmark',metricValue=1 --filter-pattern '{($.eventName=DeleteGroupPolicy)||($.eventName=DeleteRolePolicy)||($.eventName=DeleteUserPolicy)||($.eventName=PutGroupPolicy)||($.eventName=PutRolePolicy)||($.eventName=PutUserPolicy)||($.eventName=CreatePolicy)||($.eventName=DeletePolicy)||($.eventName=CreatePolicyVersion)||($.eventName=DeletePolicyVersion)||($.eventName=AttachRolePolicy)||($.eventName=DetachRolePolicy)||($.eventName=AttachUserPolicy)||($.eventName=DetachUserPolicy)||($.eventName=AttachGroupPolicy)||($.eventName=DetachGroupPolicy)}'
```

Note: You can choose your own metricName and metricNamespace strings.
Using the same metricNamespace for all Foundations Benchmark metrics will
group them together.
2. Create an SNS topic that the alarm will notify:

```text
aws sns create-topic --name <sns-topic-name>
```

Note: You can execute this command once and then reuse the same topic for all
monitoring alarms.
Note: Capture the TopicArn that is displayed when creating the SNS topic in
step 2.
3. Create an SNS subscription for the topic created in step 2:

```text
aws sns subscribe --topic-arn <sns-topic-arn> --protocol <sns-protocol> --notification-endpoint <sns-subscription-endpoints>
```

Note: You can execute this command once and then reuse the same
subscription for all monitoring alarms.
4. Create an alarm that is associated with the CloudWatch Logs metric filter created
in step 1 and the SNS topic created in step 2:

```text
aws cloudwatch put-metric-alarm --alarm-name `<iam-changes-alarm>` --metric-name `<iam-changes-metric>` --statistic Sum --period 300 --threshold 1 --comparison-operator GreaterThanOrEqualToThreshold --evaluation-periods 1 --namespace 'CISBenchmark' --alarm-actions <sns-topic-arn>
```

## 5.5 Ensure CloudTrail configuration changes are monitored (Manual)

Level: L1

If you are using CloudTrail trails and CloudWatch, perform the following steps to set up
the metric filter, alarm, SNS topic, and subscription:
1. Create a metric filter based on the provided filter pattern that checks for
CloudTrail configuration changes and the \<trail-log-group-name\> taken
from audit step 1:

```text
aws logs put-metric-filter --log-group-name <trail-log-group-name> --filter-name <cloudtrail-cfg-changes-metric> --metric-transformations metricName=<cloudtrail-cfg-changes-
metric>,metricNamespace='CISBenchmark',metricValue=1 --filter-pattern
'{ ($.eventName = CreateTrail) || ($.eventName = UpdateTrail) || ($.eventName = DeleteTrail) || ($.eventName = StartLogging) || ($.eventName =
StopLogging) }'
```

Note: You can choose your own metricName and metricNamespace strings.
Using the same metricNamespace for all Foundations Benchmark metrics will
group them together.
2. Create an SNS topic that the alarm will notify:

```text
aws sns create-topic --name <sns-topic-name>
```

Note: You can execute this command once and then reuse the same topic for all
monitoring alarms.
Note: Capture the TopicArn that is displayed when creating the SNS topic in
step 2.
3. Create an SNS subscription for the topic created in step 2:

```text
aws sns subscribe --topic-arn <sns-topic-arn> --protocol <sns-protocol> --notification-endpoint <sns-subscription-endpoints>
```

Note: You can execute this command once and then reuse the same
subscription for all monitoring alarms.
4. Create an alarm that is associated with the CloudWatch Logs metric filter created
in step 1 and the SNS topic created in step 2:

```text
aws cloudwatch put-metric-alarm --alarm-name <cloudtrail-cfg-changes-alarm> --metric-name <cloudtrail-cfg-changes-metric> --statistic Sum --period 300 --threshold 1 --comparison-operator GreaterThanOrEqualToThreshold --evaluation-periods 1 --namespace 'CISBenchmark' --alarm-actions <sns-topic-arn>
```

## 5.6 Ensure AWS Management Console authentication failures are monitored (Manual)

Level: L2

If you are using CloudTrail trails and CloudWatch, perform the following steps to set up
the metric filter, alarm, SNS topic, and subscription:
1. Create a metric filter based on the provided filter pattern that checks for AWS
management Console login failures and uses the \<trail-log-group-name\>
taken from audit step 1:

```text
aws logs put-metric-filter --log-group-name <trail-log-group-name> --filter-name <console-signin-failure-metric> --metric-transformations metricName=<console-signin-failure-
metric>,metricNamespace='CISBenchmark',metricValue=1 --filter-pattern
'{ ($.eventName = ConsoleLogin) && ($.errorMessage = "Failed
authentication") }'
```

Note: You can choose your own metricName and metricNamespace strings.
Using the same metricNamespace for all Foundations Benchmark metrics will
group them together.
2. Create an SNS topic that the alarm will notify:

```text
aws sns create-topic --name <sns-topic-name>
```

Note: You can execute this command once and then reuse the same topic for all
monitoring alarms.
Note: Capture the TopicArn that is displayed when creating the SNS topic in
step 2.
3. Create an SNS subscription for the topic created in step 2:

```text
aws sns subscribe --topic-arn <sns-topic-arn> --protocol <sns-protocol> --notification-endpoint <sns-subscription-endpoints>
```

Note: You can execute this command once and then reuse the same
subscription for all monitoring alarms.
4. Create an alarm that is associated with the CloudWatch Logs metric filter created
in step 1 and the SNS topic created in step 2:

```text
aws cloudwatch put-metric-alarm --alarm-name <console-signin-failure-alarm> --metric-name <console-signin-failure-metric> --statistic Sum --period 300 --threshold 1 --comparison-operator GreaterThanOrEqualToThreshold --evaluation-periods 1 --namespace 'CISBenchmark' --alarm-actions <sns-topic-arn>
```

## 5.7 Ensure disabling or scheduled deletion of customer created CMKs is monitored (Manual)

Level: L2

If you are using CloudTrail trails and CloudWatch, perform the following steps to set up
the metric filter, alarm, SNS topic, and subscription:
1. Create a metric filter based on the provided filter pattern that checks for CMKs
that have been disabled or scheduled for deletion and uses the \<trail-log-
group-name\> taken from audit step 1:

```text
aws logs put-metric-filter --log-group-name <trail-log-group-name> --filter-name <disable-or-delete-cmk-changes-metric> --metric-transformations metricName=<disable-or-delete-cmk-changes-
metric>,metricNamespace='CISBenchmark',metricValue=1 --filter-pattern '{($.eventSource = kms.amazonaws.com) && (($.eventName=DisableKey)||($.eventName=ScheduleKeyDeletion)) }'
```

Note: You can choose your own metricName and metricNamespace strings.
Using the same metricNamespace for all Foundations Benchmark metrics will
group them together.
2. Create an SNS topic that the alarm will notify:

```text
aws sns create-topic --name <sns-topic-name>
```

Note: You can execute this command once and then reuse the same topic for all
monitoring alarms.
Note: Capture the TopicArn that is displayed when creating the SNS topic in
step 2.
3. Create an SNS subscription for the topic created in step 2:

```text
aws sns subscribe --topic-arn <sns-topic-arn> --protocol <sns-protocol> --notification-endpoint <sns-subscription-endpoints>
```

Note: You can execute this command once and then reuse the same
subscription for all monitoring alarms.
4. Create an alarm that is associated with the CloudWatch Logs metric filter created
in step 1 and the SNS topic created in step 2:

```text
aws cloudwatch put-metric-alarm --alarm-name <disable-or-delete-cmk-changes-
alarm> --metric-name <disable-or-delete-cmk-changes-metric> --statistic Sum --period 300 --threshold 1 --comparison-operator GreaterThanOrEqualToThreshold --evaluation-periods 1 --namespace 'CISBenchmark' --alarm-actions <sns-topic-
arn>
```

## 5.8 Ensure S3 bucket policy changes are monitored (Manual)

Level: L1

If you are using CloudTrail trails and CloudWatch, perform the following steps to set up
the metric filter, alarm, SNS topic, and subscription:
1. Create a metric filter based on the provided filter pattern that checks for changes
to S3 bucket policies and uses the \<trail-log-group-name\> taken from
audit step 1:

```text
aws logs put-metric-filter --log-group-name <trail-log-group-name> --filter-name <s3-bucket-policy-changes-metric> --metric-transformations metricName=<s3-bucket-policy-changes-
metric>,metricNamespace='CISBenchmark',metricValue=1 --filter-pattern
'{ ($.eventSource = s3.amazonaws.com) && (($.eventName = PutBucketAcl) || ($.eventName = PutBucketPolicy) || ($.eventName = PutBucketCors) || ($.eventName = PutBucketLifecycle) || ($.eventName = PutBucketReplication) || ($.eventName = DeleteBucketPolicy) || ($.eventName = DeleteBucketCors) || ($.eventName = DeleteBucketLifecycle) || ($.eventName = DeleteBucketReplication)) }'
```

Note: You can choose your own metricName and metricNamespace strings.
Using the same metricNamespace for all Foundations Benchmark metrics will
group them together.
2. Create an SNS topic that the alarm will notify:

```text
aws sns create-topic --name <sns-topic-name>
```

Note: You can execute this command once and then reuse the same topic for all
monitoring alarms.
Note: Capture the TopicArn that is displayed when creating the SNS topic in
step 2.
3. Create an SNS subscription for the topic created in step 2:

```text
aws sns subscribe --topic-arn <sns-topic-arn> --protocol <sns-protocol> --notification-endpoint <sns-subscription-endpoints>
```

Note: You can execute this command once and then reuse the same
subscription for all monitoring alarms.
4. Create an alarm that is associated with the CloudWatch Logs metric filter created
in step 1 and the SNS topic created in step 2:

```text
aws cloudwatch put-metric-alarm --alarm-name <s3-bucket-policy-changes-alarm> --metric-name <s3-bucket-policy-changes-metric> --statistic Sum --period 300 --threshold 1 --comparison-operator GreaterThanOrEqualToThreshold --evaluation-periods 1 --namespace 'CISBenchmark' --alarm-actions <sns-topic-
arn>
```

## 5.9 Ensure AWS Config configuration changes are monitored (Manual)

Level: L2

If you are using CloudTrail trails and CloudWatch, perform the following steps to set up
the metric filter, alarm, SNS topic, and subscription:
1. Create a metric filter based on the provided filter pattern that checks for AWS
Configuration changes and uses the \<trail-log-group-name\> taken from
audit step 1:

```text
aws logs put-metric-filter --log-group-name <trail-log-group-name> --filter-name <aws-config-changes-metric> --metric-transformations metricName=<aws-
config-changes-metric>,metricNamespace='CISBenchmark',metricValue=1 --filter-pattern '{ ($.eventSource = config.amazonaws.com) && (($.eventName=StopConfigurationRecorder)||($.eventName=DeleteDeliveryChannel)||($.eventName=PutDeliveryChannel)||($.eventName=PutConfigurationRecorder)) } '
```

Note: You can choose your own metricName and metricNamespace strings.
Using the same metricNamespace for all Foundations Benchmark metrics will
group them together.
2. Create an SNS topic that the alarm will notify:

```text
aws sns create-topic --name <sns-topic-name>
```

Note: You can execute this command once and then reuse the same topic for all
monitoring alarms.
Note: Capture the TopicArn that is displayed when creating the SNS topic in
step 2.
3. Create an SNS subscription for the topic created in step 2:

```text
aws sns subscribe --topic-arn <sns-topic-arn> --protocol <sns-protocol> --notification-endpoint <sns-subscription-endpoints>
```

Note: You can execute this command once and then reuse the same
subscription for all monitoring alarms.
4. Create an alarm that is associated with the CloudWatch Logs metric filter created
in step 1 and the SNS topic created in step 2:

```text
aws cloudwatch put-metric-alarm --alarm-name <aws-config-changes-alarm> --metric-name <aws-config-changes-metric> --statistic Sum --period 300 --threshold 1 --comparison-operator GreaterThanOrEqualToThreshold --evaluation-periods 1 --namespace 'CISBenchmark' --alarm-actions <sns-topic-arn>
```

## 5.10 Ensure security group changes are monitored (Manual)

Level: L2

If you are using CloudTrail trails and CloudWatch, perform the following steps to set up
the metric filter, alarm, SNS topic, and subscription:
1. Create a metric filter based on the provided filter pattern that checks for security
groups changes and uses the \<trail-log-group-name\> taken from audit
step 1:

```text
aws logs put-metric-filter --log-group-name <trail-log-group-name> --filter-name <security-group-changes-metric> --metric-transformations metricName=<security-group-changes-
metric>,metricNamespace="CISBenchmark",metricValue=1 --filter-pattern
"{ ($.eventName = AuthorizeSecurityGroupIngress) || ($.eventName = AuthorizeSecurityGroupEgress) || ($.eventName = RevokeSecurityGroupIngress) || ($.eventName = RevokeSecurityGroupEgress) || ($.eventName = CreateSecurityGroup) || ($.eventName = DeleteSecurityGroup) || ($.eventName = ModifySecurityGroupRules) }"
```

Note: You can choose your own metricName and metricNamespace strings.
Using the same metricNamespace for all Foundations Benchmark metrics will
group them together.
2. Create an SNS topic that the alarm will notify:

```text
aws sns create-topic --name <sns-topic-name>
```

Note: You can execute this command once and then reuse the same topic for all
monitoring alarms.
Note: Capture the TopicArn that is displayed when creating the SNS topic in
step 2.
3. Create an SNS subscription for the topic created in step 2:

```text
aws sns subscribe --topic-arn <sns-topic-arn> --protocol <sns-protocol> --notification-endpoint <sns-subscription-endpoints>
```

Note: You can execute this command once and then reuse the same
subscription for all monitoring alarms.
4. Create an alarm that is associated with the CloudWatch Logs metric filter created
in step 1 and the SNS topic created in step 2:

```text
aws cloudwatch put-metric-alarm --alarm-name <security-group-changes-alarm> --metric-name <security-group-changes-metric> --statistic Sum --period 300 --threshold 1 --comparison-operator GreaterThanOrEqualToThreshold --evaluation-periods 1 --namespace "CISBenchmark" --alarm-actions <sns-topic-arn>
```

## 5.11 Ensure Network Access Control List (NACL) changes are monitored (Manual)

Level: L2

If you are using CloudTrail trails and CloudWatch, perform the following steps to set up
the metric filter, alarm, SNS topic, and subscription:
1. Create a metric filter based on the provided filter pattern that checks for NACL
changes and uses the \<trail-log-group-name\> taken from audit step 1:

```text
aws logs put-metric-filter --log-group-name <trail-log-group-name> --filter-name <nacl-changes-metric> --metric-transformations metricName=<nacl-changes-
metric>,metricNamespace='CISBenchmark',metricValue=1 --filter-pattern
'{ ($.eventName = CreateNetworkAcl) || ($.eventName = CreateNetworkAclEntry) || ($.eventName = DeleteNetworkAcl) || ($.eventName = DeleteNetworkAclEntry) || ($.eventName = ReplaceNetworkAclEntry) || ($.eventName = ReplaceNetworkAclAssociation) }'
```

Note: You can choose your own metricName and metricNamespace strings.
Using the same metricNamespace for all Foundations Benchmark metrics will
group them together.
2. Create an SNS topic that the alarm will notify:

```text
aws sns create-topic --name <sns-topic-name>
```

Note: You can execute this command once and then reuse the same topic for all
monitoring alarms.
Note: Capture the TopicArn that is displayed when creating the SNS topic in
step 2.
3. Create an SNS subscription for the topic created in step 2:

```text
aws sns subscribe --topic-arn <sns-topic-arn> --protocol <sns-protocol> --notification-endpoint <sns-subscription-endpoints>
```

Note: You can execute this command once and then reuse the same
subscription for all monitoring alarms.
4. Create an alarm that is associated with the CloudWatch Logs metric filter created
in step 1 and the SNS topic created in step 2:

```text
aws cloudwatch put-metric-alarm --alarm-name <nacl-changes-alarm> --metric-name <nacl-changes-metric> --statistic Sum --period 300 --threshold 1 --comparison-operator GreaterThanOrEqualToThreshold --evaluation-periods 1 --namespace 'CISBenchmark' --alarm-actions <sns-topic-arn>
```

## 5.12 Ensure changes to network gateways are monitored (Manual)

Level: L1

If you are using CloudTrail trails and CloudWatch, perform the following steps to set up
the metric filter, alarm, SNS topic, and subscription:
1. Create a metric filter based on the provided filter pattern that checks for network
gateways changes and uses the \<trail-log-group-name\> taken from audit
step 1:

```text
aws logs put-metric-filter --log-group-name <trail-log-group-name> --filter-name <network-gw-changes-metric> --metric-transformations metricName=<network-gw-changes-
metric>,metricNamespace='CISBenchmark',metricValue=1 --filter-pattern
'{ ($.eventName = CreateCustomerGateway) || ($.eventName = DeleteCustomerGateway) || ($.eventName = AttachInternetGateway) || ($.eventName = CreateInternetGateway) || ($.eventName = DeleteInternetGateway) || ($.eventName = DetachInternetGateway) }'
```

Note: You can choose your own metricName and metricNamespace strings.
Using the same metricNamespace for all Foundations Benchmark metrics will
group them together.
2. Create an SNS topic that the alarm will notify:

```text
aws sns create-topic --name <sns-topic-name>
```

Note: You can execute this command once and then reuse the same topic for all
monitoring alarms.
Note: Capture the TopicArn that is displayed when creating the SNS topic in
step 2.
3. Create an SNS subscription for the topic created in step 2:

```text
aws sns subscribe --topic-arn <sns-topic-arn> --protocol <sns-protocol> --notification-endpoint <sns-subscription-endpoints>
```

Note: You can execute this command once and then reuse the same
subscription for all monitoring alarms.
4. Create an alarm that is associated with the CloudWatch Logs metric filter created
in step 1 and the SNS topic created in step 2:

```text
aws cloudwatch put-metric-alarm --alarm-name <network-gw-changes-alarm> --metric-name <network-gw-changes-metric> --statistic Sum --period 300 --threshold 1 --comparison-operator GreaterThanOrEqualToThreshold --evaluation-periods 1 --namespace 'CISBenchmark' --alarm-actions <sns-topic-arn>
```

5. Implement logging and alerting mechanisms:

```text
aws sns create-topic --name NetworkGatewayChangesAlerts
aws sns subscribe --topic-arn <sns-topic-arn> --protocol email --notification-endpoint <email-address>
aws cloudwatch put-metric-alarm --alarm-name NetworkGatewayChangesAlarm --metric-name GatewayChanges --namespace AWS/EC2 --statistic Sum --period 300 --threshold 1 --comparison-operator GreaterThanOrEqualToThreshold --evaluation-periods 1 --alarm-actions <sns-topic-arn>
```

## 5.13 Ensure route table changes are monitored (Manual)

Level: L1

If you are using CloudTrail trails and CloudWatch, perform the following steps to set up
the metric filter, alarm, SNS topic, and subscription:
1. Create a metric filter based on the provided filter pattern that checks for route
table changes and uses the \<trail-log-group-name\> taken from audit step
1:

```text
aws logs put-metric-filter --log-group-name <trail-log-group-name> --filter-pattern '{ ($.eventName = CreateRoute) || ($.eventName = CreateRouteTable) || ($.eventName = ReplaceRoute) || ($.eventName = ReplaceRouteTableAssociation) || ($.eventName = DeleteRouteTable) || ($.eventName = DeleteRoute) || ($.eventName = DisassociateRouteTable) }'
```

Note: You can choose your own metricName and metricNamespace strings.
Using the same metricNamespace for all Foundations Benchmark metrics will
group them together.
2. Create an SNS topic that the alarm will notify:

```text
aws sns create-topic --name <sns-topic-name>
```

Note: You can execute this command once and then reuse the same topic for all
monitoring alarms.
Note: Capture the TopicArn that is displayed when creating the SNS topic in
step 2.
3. Create an SNS subscription for the topic created in step 2:

```text
aws sns subscribe --topic-arn <sns-topic-arn> --protocol <sns-protocol> --notification-endpoint <sns-subscription-endpoints>
```

Note: You can execute this command once and then reuse the same
subscription for all monitoring alarms.
4. Create an alarm that is associated with the CloudWatch Logs metric filter created
in step 1 and the SNS topic created in step 2:

```text
aws cloudwatch put-metric-alarm --alarm-name <route-table-changes-alarm> --metric-name <route-table-changes-metric> --statistic Sum --period 300 --threshold 1 --comparison-operator GreaterThanOrEqualToThreshold --evaluation-periods 1 --namespace 'CISBenchmark' --alarm-actions <sns-topic-arn>
```

## 5.14 Ensure VPC changes are monitored (Manual)

Level: L1

If you are using CloudTrail trails and CloudWatch, perform the following steps to set up
the metric filter, alarm, SNS topic, and subscription:
1. Create a metric filter based on the provided filter pattern that checks for VPC
changes and uses the \<trail-log-group-name\> taken from audit step 1:

```text
aws logs put-metric-filter --log-group-name <trail-log-group-name> --filter-name <vpc-changes-metric> --metric-transformations metricName=<vpc-changes-
metric>,metricNamespace='CISBenchmark',metricValue=1 --filter-pattern
'{ ($.eventName = CreateVpc) || ($.eventName = DeleteVpc) || ($.eventName = ModifyVpcAttribute) || ($.eventName = AcceptVpcPeeringConnection) || ($.eventName = CreateVpcPeeringConnection) || ($.eventName = DeleteVpcPeeringConnection) || ($.eventName = RejectVpcPeeringConnection) || ($.eventName = AttachClassicLinkVpc) || ($.eventName = DetachClassicLinkVpc) || ($.eventName = DisableVpcClassicLink) || ($.eventName = EnableVpcClassicLink) }'
```

Note: You can choose your own metricName and metricNamespace strings.
Using the same metricNamespace for all Foundations Benchmark metrics will
group them together.
2. Create an SNS topic that the alarm will notify:

```text
aws sns create-topic --name <sns-topic-name>
```

Note: You can execute this command once and then reuse the same topic for all
monitoring alarms.
Note: Capture the TopicArn that is displayed when creating the SNS topic in
step 2.
3. Create an SNS subscription for the topic created in step 2:

```text
aws sns subscribe --topic-arn <sns-topic-arn> --protocol <sns-protocol> --notification-endpoint <sns-subscription-endpoints>
```

Note: You can execute this command once and then reuse the same
subscription for all monitoring alarms.
4. Create an alarm that is associated with the CloudWatch Logs metric filter created
in step 1 and the SNS topic created in step 2:

```text
aws cloudwatch put-metric-alarm --alarm-name <vpc-changes-alarm> --metric-name <vpc-changes-metric> --statistic Sum --period 300 --threshold 1 --comparison-operator GreaterThanOrEqualToThreshold --evaluation-periods 1 --namespace 'CISBenchmark' --alarm-actions <sns-topic-arn>
```

## 5.15 Ensure AWS Organizations changes are monitored (Manual)

Level: L1

If you are using CloudTrail trails and CloudWatch, perform the following steps to set up
the metric filter, alarm, SNS topic, and subscription:
1. Create a metric filter based on the provided filter pattern that checks for AWS
Organizations changes and uses the \<trail-log-group-name\> taken from
audit step 1:

```text
aws logs put-metric-filter --log-group-name <trail-log-group-name> --filter-name <organizations-changes> --metric-transformations metricName=<organizations-
changes>,metricNamespace='CISBenchmark',metricValue=1 --filter-pattern
'{ ($.eventSource = organizations.amazonaws.com) && (($.eventName = "AcceptHandshake")  || ($.eventName = "AttachPolicy")  || ($.eventName = "CreateAccount") || ($.eventName = "CreateOrganizationalUnit") || ($.eventName = "CreatePolicy") || ($.eventName = "DeclineHandshake") || ($.eventName = "DeleteOrganization") || ($.eventName = "DeleteOrganizationalUnit") || ($.eventName = "DeletePolicy") ||
($.eventName = "DetachPolicy") || ($.eventName = "DisablePolicyType") || ($.eventName = "EnablePolicyType") || ($.eventName = "InviteAccountToOrganization") || ($.eventName = "LeaveOrganization") || ($.eventName = "MoveAccount") || ($.eventName = "RemoveAccountFromOrganization") || ($.eventName = "UpdatePolicy") || ($.eventName = "UpdateOrganizationalUnit")) }'
```

Note: You can choose your own metricName and metricNamespace strings.
Using the same metricNamespace for all Foundations Benchmark metrics will
group them together.
2. Create an SNS topic that the alarm will notify:

```text
aws sns create-topic --name <sns-topic-name>
```

Note: You can execute this command once and then reuse the same topic for all
monitoring alarms.
Note: Capture the TopicArn that is displayed when creating the SNS topic in
step 2.
3. Create an SNS subscription for the topic created in step 2:

```text
aws sns subscribe --topic-arn <sns-topic-arn> --protocol <sns-protocol> --notification-endpoint <sns-subscription-endpoints>
```

Note: You can execute this command once and then reuse the same
subscription for all monitoring alarms.
4. Create an alarm that is associated with the CloudWatch Logs metric filter created
in step 1 and the SNS topic created in step 2:

```text
aws cloudwatch put-metric-alarm --alarm-name <organizations-changes> --metric-name <organizations-changes> --statistic Sum --period 300 --threshold 1 --comparison-operator GreaterThanOrEqualToThreshold --evaluation-periods 1 --namespace 'CISBenchmark' --alarm-actions <sns-topic-arn>
```

## 5.16 Ensure AWS Security Hub is enabled (Automated)

Level: L2

To grant the permissions required to enable Security Hub, attach the Security Hub
managed policy AWSSecurityHubFullAccess to an IAM user, group, or role.
Enabling Security Hub:
From Console:
1. Use the credentials of the IAM identity to sign in to the Security Hub console.
2. When you open the Security Hub console for the first time, choose Go to
Security Hub.
3. The Security standards section on the welcome page lists supported
security standards. Check the box for a standard to enable it.
4. Choose Enable Security Hub.
From Command Line:
1. Run the enable-security-hub command, including --enable-default-
standards to enable the default standards:

```text
aws securityhub enable-security-hub --enable-default-standards
```

2. To enable Security Hub without the default standards, include --no-enable-
default-standards:

```text
aws securityhub enable-security-hub --no-enable-default-standards
```

## 6.1.1 Ensure EBS volume encryption is enabled in all regions (Automated)

Level: L1

From Console:
1. Login to the AWS Management Console and open the Amazon EC2 console
using https://console.aws.amazon.com/ec2/.
2. Under Account attributes, click Data protection and security.
3. Under EBS encryption, Click Manage.
4. Check the Enable box to default encryption.
5. Click Update EBS encryption.
6. Repeat for each region in which EBS volume encryption is not enabled by
default.
Note: EBS volume encryption is configured per region.
From Command Line:
1. Run the following command:

```text
aws --region <region> ec2 enable-ebs-encryption-by-default
```

2. Verify that "EbsEncryptionByDefault": true is displayed.
3. Repeat for each region in which EBS volume encryption is not enabled by
default.
Note: EBS volume encryption is configured per region.

## 6.1.2 Ensure CIFS access is restricted to trusted networks to prevent unauthorized access (Automated)

Level: L1

From Console:
1. Login to the AWS Management Console.
2. Navigate to the EC2 Dashboard and select the Security Groups section under
Network & Security.
3. Identify the security group that allows unrestricted ingress on port 445.
4. Select the security group and click the Edit Inbound Rules button.
5. Locate the rule allowing unrestricted access on port 445 (typically listed as
0.0.0.0/0 or ::/0).
6. Modify the rule to restrict access to specific IP ranges or trusted networks only.
7. Save the changes to the security group.
From Command Line:
1. Run the following command to remove or modify the unrestricted rule for CIFS
access:

```text
aws ec2 revoke-security-group-ingress --region <region-name> --group-id <security-group-id> --protocol tcp --port 445 --cidr 0.0.0.0/0
```

• Optionally, run the authorise-security-group-ingress command
to create a new rule, specifying a trusted CIDR range instead of
0.0.0.0/0.
2. Confirm the changes by describing the security group again and ensuring the
unrestricted access rule has been removed or appropriately restricted:

```text
aws ec2 describe-security-groups --region <region-name> --group-ids <security-group-id> --query "SecurityGroups[*].IpPermissions[?((IpProtocol=='-1') || (FromPort<=\`445\` &&
ToPort>=\`445\`))].{IpProtocol:IpProtocol,FromPort:FromPort,ToPort:ToPort,CIDRv4:IpRanges[*].CidrIp,CIDRv6:Ipv6Ranges[*].CidrIpv6}"
```

3. Repeat the remediation for other security groups and regions as necessary.

## 6.2 Ensure no Network ACLs allow ingress from 0.0.0.0/0 to remote server administration ports (Automated)

Level: L1

From Console:
Perform the following steps to remediate a network ACL:
1. Login to the AWS VPC Console at https://console.aws.amazon.com/vpc/home.
2. In the left pane, click Network ACLs.
3. For each network ACL that needs remediation, perform the following:
4. Select the network ACL.
5. Click the Inbound Rules tab.
6. Click Edit inbound rules.
7. Either A) update the Source field to a range other than 0.0.0.0/0 B) click Delete
to remove the offending inbound rule or C) Add an explicit DENY rule for the
affected ports (e.g., 22, 3389) from 0.0.0.0/0 with a lower rule number than any
broader ALLOW rule
8. Click Save

## 6.3 Ensure no security groups allow ingress from 0.0.0.0/0 to remote server administration ports (Automated)

Level: L1

From Console:
Perform the following to implement the prescribed state:
1. Login to the AWS VPC Console at https://console.aws.amazon.com/vpc/home.
2. In the left pane, click Security Groups.
3. For each security group, perform the following:
• Select the security group.
• Click the Inbound Rules tab.
• Click the Edit inbound rules button.
4. Identify the rules to be edited or removed.
5. Either: A) update the Source field to a range other than 0.0.0.0/0, or B) click
Delete to remove the offending inbound rule.
• Click Save rules.
From Command Line:
1. Check all security groups for insecure inbound rules allowing traffic from
0.0.0.0/0:

```text
aws ec2 describe-security-group-rules --query 'SecurityGroupRules[?CidrIpv4 == "0.0.0.0/0" && IsEgress == `false`]' --output json
```

2. Delete the insecure rule(s) based on their rule ID:

```text
aws ec2 delete-security-group-rules --group-id <security_group_id> --security-group-rule-ids <rule_id_to_delete>
```

3. Recreate necessary security group rules:

```text
aws ec2 authorize-security-group-ingress --group-id <security_group_id> --protocol <tcp、udp、icmp or all> --port <port> --cidr <souce_cidr>
```

## 6.4 Ensure no security groups allow ingress from ::/0 to remote server administration ports (Automated)

Level: L1

From Console:
Perform the following to implement the prescribed state:
1. Login to the AWS VPC Console at https://console.aws.amazon.com/vpc/home.
2. In the left pane, click Security Groups.
3. For each security group, perform the following:
• Select the security group.
• Click the Inbound Rules tab.
• Click the Edit inbound rules button.
• Identify the rules to be edited or removed.
• Either A) update the Source field to a range other than ::/0, or B) Click
Delete to remove the offending inbound rule.
• Click Save rules.
From Command Line:
1. Check all security groups for insecure inbound rules that allow traffic from ::/0 .

```text
aws ec2 describe-security-group-rules --query 'SecurityGroupRules[?CidrIpv6 == `::/0` && IsEgress == `false`]' --output json
```

2. Delete the insecure rule(s) based on the rule ID:

```text
aws ec2 delete-security-group-rules --group-id <security_group_id> --security-group-rule-ids <rule_id_to_delete>
```

3. Recreate necessary security group rules:

```text
aws ec2 authorize-security-group-ingress --group-id <security_group_id> --protocol <tcp, udp, icmp or all> --port <port_number> --cidr <source_cidr>
```

## 6.5 Ensure the default security group of every VPC restricts all traffic (Automated)

Level: L2

Perform the following to implement the prescribed state:
Security Group Members
1. Identify AWS resources that exist within the default security group.
2. Create a set of least-privilege security groups for those resources.
3. Place the resources in those security groups, removing the resources noted in
step 1 from the default security group.
From Console:
1. Login to the AWS VPC Console at https://console.aws.amazon.com/vpc/home.
2. Repeat the following steps for all VPCs, including the default VPC in each AWS
region:
3. In the left pane, click Security Groups.
4. For each default security group, perform the following:
• Select the default security group.
• Click the Inbound Rules tab.
• Remove any inbound rules.
• Click the Outbound Rules tab.
• Remove any Outbound rules.
From Command Line:
1. List all default security groups in the specified region

```text
aws ec2 describe-security-groups --region <region-name> --query 'SecurityGroups[?GroupName == `default`]'
```

2. Check if the inbound rules (IpPermissions) and outbound rules
(IpPermissionsEgress) of the default security group are empty. If the rules are not
empty, proceed and note down the Security Group ID (GroupId) of the security
group with non-empty rules.
3. List the inbound security group rule IDs (SecurityGroupRuleId)

```text
aws ec2 describe-security-group-rules --region <region-name> --query 'SecurityGroupRules[?GroupId == `<default-security-group-id>` && IsEgress == `false`]'
```

4. Delete the inbound security group rules based on their rule IDs

```text
aws ec2 revoke-security-group-ingress --group-id <default-security-group-id> --security-group-rule-ids <inbound-rule-id-1> <inbound-rule-id-2>
```

5. List the outbound security group rule IDs (SecurityGroupRuleId)

```text
aws ec2 describe-security-group-rules --region <region-name> --query 'SecurityGroupRules[?GroupId == `<default-security-group-id>` && IsEgress == `true`]'
```

6. Delete the outbound security group rules based on their rule IDs

```text
aws ec2 revoke-security-group-egress --group-id <default-security-group-id> --security-group-rule-ids <outbound-rule-id-1> <outbound-rule-id-2>
```

Recommended
IAM groups allow you to edit the "name" field. After remediating default group rules for
all VPCs in all regions, edit this field to add text similar to "DO NOT USE. DO NOT ADD
RULES."

## 6.6 Ensure routing tables for VPC peering are "least access" (Manual)

Level: L2

Remove and add route table entries to ensure that the least number of subnets or hosts
required to accomplish the purpose of peering are routable.
From Command Line:
1. For each \<route-table-id\> that contains routes that are non-compliant with
your routing policy (granting more access than desired), delete the non-compliant
route:

```text
aws ec2 delete-route --route-table-id <route-table-id> --destination-cidr-block <non-compliant-destination-cidr>
```

2. Create a new compliant route:

```text
aws ec2 create-route --route-table-id <route-table-id> --destination-cidr-block <compliant-destination-cidr> --vpc-peering-connection-id <peering-connection-id>
```

## 6.7 Ensure that the EC2 Metadata Service only allows IMDSv2 (Automated)

Level: L1

From Console:
1. Sign in to the AWS Management Console and navigate to the EC2 dashboard at
https://console.aws.amazon.com/ec2/.
2. In the left navigation panel, under the INSTANCES section, choose Instances.
3. Select the EC2 instance that you want to examine.
4. Choose Actions \> Instance Settings \> Modify instance
metadata options.
5. Set Instance metadata service to Enable.
6. Set IMDSv2 to Required.
7. Repeat steps 1-6 to perform the remediation process for other EC2 instances in
all applicable AWS region(s).
From Command Line:
1. Run the describe-instances command, applying the appropriate filters to list
the IDs of all existing EC2 instances currently available in the selected region:

```text
aws ec2 describe-instances --region <region-name> --output table --query "Reservations[*].Instances[*].InstanceId"
```

2. The command output should return a table with the requested instance IDs.
3. Run the modify-instance-metadata-options command with an instance
ID obtained from the previous step to update the Instance Metadata Version:

```text
aws ec2 modify-instance-metadata-options --instance-id <instance-id> --http-tokens required --region <region-name>
```

4. Repeat steps 1-3 to perform the remediation process for other EC2 instances in
the same AWS region.
5. Change the region by updating --region and repeat the process for other
regions.

## 6.8 Ensure VPC Endpoints are used for access to AWS Services (Manual)

Level: L2

In this example, we are going to add S3 gateway endpoint and SQS interface endpoint
to a VPC. You can follow similar remediation instructions for other services.
1. Create S3 Gateway Endpoint

```text
aws ec2 create-vpc-endpoint \
  --region REGION \
  --route-table-ids ROUTE_TABLE_ID \
  --vpc-id VPC_ID  \
  --service-name com.amazonaws.REGION.s3 \
  --vpc-endpoint-type Gateway \
  --query "VpcEndpoint.VpcEndpointId" \
  --output text
```

• Provide values for REGION, ROUTE_TABLE_ID, VPC_ID
• AWS automatically creates the routes for the AWS service in the route table
provided as part of above command.
2. Verify that the gateway routes have been adequately created

```text
aws ec2 describe-route-tables \
  --region REGION --route-table-ids ROUTE_TABLE_ID \
  --query "RouteTables[0].Routes[?DestinationPrefixListId=='pl-xxxxxxxx']"
```

• Provide values for REGION, ROUTE_TABLE_ID
• pl-xxxxxxxx : replace with the specific prefix list for S3 in that region
3. Create an SQS Interface Endpoint

```text
aws ec2 create-vpc-endpoint \
  --vpc-id VPC_ID \
  --service-name com.amazonaws.REGION.sqs \
  --vpc-endpoint-type Interface \
  --subnet-ids PRIVATE_SUBNET_1_ID PRIVATE_SUBNET_2_ID \
  --security-group-ids SECURITY_GROUP_ID \
  --vpc-endpoint-policy VPC_ENDPOINT_POLICY \
  --query "VpcEndpoint.VpcEndpointId" \
  --output text
```

• SECURITY_GROUP_ID: Update security groups for interface endpoint. Ensure
the interface endpoint security group allows inbound traffic from your workloads.
• VPC_ENDPOINT_POLICY: Create a restrictive Endpoint policy to ensure only
certain AWS services could be reached and only specific actions can be
performed.
• AWS automatically creates Elastic Network Interfaces (ENIs) for the interface
endpoint which allows any traffic from \<PRIVATE_SUBNET_1_ID\>
\<PRIVATE_SUBNET_2_ID\> intended for SQS to be routed through the Interface
Gateway.
4. Test and validate endpoint connectivity from an EC2 instance in a private subnet:
• Test S3 (gateway endpoint)

```text
aws s3 ls s3://your-test-bucket --region REGION
```

• Test SQS (interface endpoint)

```text
aws sqs list-queues --region REGION
```

## 7.1.1 Ensure least privilege IAM policies are used for generative AI model invocation (Manual)

Level: L1

1. Identify which specific models or inference profiles each role requires.
2. Edit the policy to replace "Resource": "*" with the explicit model/inference profile
ARNs:

```text
aws iam create-policy-version \
  --policy-arn <policy-arn> \
  --policy-document file://scoped-policy.json \
  --set-as-default
```

3. Test the application against the updated policy before deleting the prior version.
4. Delete the prior wildcard version once confirmed:

```text
aws iam delete-policy-version --policy-arn <policy-arn> --version-id <old-version-
id>
```

## 7.1.2 Ensure separation between generative AI model invocation and model management IAM roles (Manual)

Level: L1

1. Create a role scoped only to invocation actions for application runtime use:

```text
aws iam create-role --role-name <invocation-role-name> --assume-role-policy-document file://trust-policy.json
aws iam put-role-policy --role-name <invocation-role-name> --policy-name InvocationOnly --policy-document file://invocation-policy.json
```

2. Create a separate role scoped only to management actions for administrative
use.
3. Update application configuration to assume the invocation-only role.
4. Remove management actions from any role currently used for runtime
invocation, or delete the combined policy and reattach the split versions.

## 7.1.3 Ensure Bedrock Agent execution roles are scoped to least privilege (Manual)

Level: L1

1. Enumerate the specific Lambda functions, APIs, and data sources each action
group calls.
2. Rewrite the execution role's policy to grant access only to those specific resource
ARNs:

```text
aws iam put-role-policy \
  --role-name <execution-role-name> \
  --policy-name ScopedActionGroupAccess \
  --policy-document file://scoped-policy.json
```

3. Remove any broader or wildcard statements from the prior policy.
4. Re-test each action group against the narrowed role to confirm no required
functionality broke.

## 7.1.4 Ensure service control policies restrict generative AI model invocation to an approved model list (Manual)

Level: L2

1. Define the organization's approved foundation model list by ARN or ARN pattern.
2. Author an SCP JSON document with a Deny statement on the four Bedrock
invocation actions, conditioned on the resource ARN not matching the approved
list.
3. Create the policy and attach it to the relevant organizational unit(s):

```text
aws organizations create-policy --name <policy-name> --type SERVICE_CONTROL_POLICY --content file://scp-approved-models.json
aws organizations attach-policy --policy-id <policy-id> --target-id <ou-or-account-
id>
```

Test that invocation of an approved model succeeds and invocation of a non-approved
model returns an AccessDeniedException.

## 7.1.5 Ensure Bedrock service-role trust policies carry aws:SourceAccount and aws:SourceArn conditions (Automated)

Level: L2

1. For the role that needs remediation, author a trust policy that pins the service
principal to your account and the applicable resource-type ARN. For a classic
Bedrock role, save this as bedrock-trust-policy.json, substituting your account ID,
region, and resource type:

```text
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "BedrockConfusedDeputyGuard",
      "Effect": "Allow",
      "Principal": { "Service": "bedrock.amazonaws.com" },
      "Action": "sts:AssumeRole",
      "Condition": {
        "StringEquals": { "aws:SourceAccount": "<account-id>" },
        "ArnLike": { "aws:SourceArn": "arn:aws:bedrock:<region>:<account-
id>:<resource-type>/*" }
      }
    }
  ]
}
```

The two condition operators differ by design: aws:SourceAccount is a fixed account ID
matched with StringEquals, while aws:SourceArn uses ArnLike so a resource-type
wildcard can be pinned to a specific resource ID later.
2. Apply the trust policy to the role:

```text
aws iam update-assume-role-policy --role-name <role-name> --policy-document file://bedrock-trust-policy.json
```

3. After the underlying Bedrock resource is created, tighten aws:SourceArn from the
resource-type wildcard (for example agent/* or runtime/*) to the specific resource
ID (for example agent/ABCD1234EF or runtime/cis-test-cm4FYnE6vx), then re-
apply as in step 3.

## 7.1.6 Ensure Amazon Bedrock long-term API keys are rotated every 90 days or less (Automated)

Level: L1

Remediate a failing key by rotation (if the workload still needs it) or deletion (if it does
not).
1. Identify the failing credential from the audit output and record its UserName and
ServiceSpecificCredentialId.
2. If the workload no longer requires the key, deactivate it, confirm nothing breaks,
then delete it. Deactivation is reversible; deletion is not, so observe for a suitable
window before deleting:

```text
aws iam update-service-specific-credential --user-name <user-name> --service-specific-credential-id <credential-id> --status Inactive
aws iam delete-service-specific-credential --user-name <user-name> --service-specific-credential-id <credential-id>
```

3. If the workload still requires the key, rotate it. Create a replacement for the same
IAM user with an expiration of 90 days or less:

```text
aws iam create-service-specific-credential --user-name <user-name> --service-name bedrock.amazonaws.com --credential-age-days 90
```

The response returns a new ServiceApiKeyValue. Distribute it to the workload, confirm
the workload has picked it up, then deactivate and delete the old credential as in step 2.

## 7.2.1 Ensure a guardrail is associated with every generative AI invocation point (Manual)

Level: L1

For an agent:

```text
aws bedrock-agent update-agent \
  --region <region> \
  --agent-id <agent-id> \
  --guardrail-configuration '{"guardrailIdentifier":"<guardrail-
id>","guardrailVersion":"<version>"}'
```

For a flow node, update the node's guardrailConfiguration block in the flow
definition and redeploy the flow version.
For direct invocation, update application code to pass guardrailIdentifier and
guardrailVersion as parameters on every InvokeModel/Converse call, and confirm
by re-sending a known-blocked test input.

## 7.2.2 Ensure generative AI environments are monitored for invocation points operating without a guardrail (Manual)

Level: L1

1. Implement a scheduled job (EventBridge-triggered Lambda, AWS Config custom
rule, or third-party CSPM) that runs the 7.2.1 enumeration on a defined interval.
2. Route findings to a monitored destination and assign an owner for triage.
3. For any resource found without a guardrail, apply the remediation from 7.2.1 and
confirm on the next scheduled run.

## 7.2.3 Ensure guardrail evaluation occurs independently of agent reasoning for agentic workloads (Manual)

Level: L2

1. Migrate agentic workloads to route actions through a gateway or orchestration
layer supporting external guardrail enforcement (e.g., Bedrock AgentCore
Gateway).
2. Configure the gateway to apply guardrail evaluation to every agent action before
execution.
3. Remove reliance on in-prompt or in-code guardrail invocation as the sole
enforcement point.
4. Test by attempting a prompt-injection scenario designed to skip the in-agent
check, and confirm the gateway-level check still blocks it.

## 7.2.4 Ensure Amazon Bedrock guardrails enforce content and prompt-attack filters (Automated)

Level: L1

Reconfigure the guardrail so its content policy enforces the harmful-content categories
and Prompt Attack.
1. Apply the content policy. Substitute your guardrail ID and set each strength to
your organization-approved value:

```text
aws bedrock update-guardrail \
  --region <region> \
  --guardrail-identifier <guardrail-id> \
  --name <guardrail-name> \
  --blocked-input-messaging "<message shown when a prompt is blocked>" \
  --blocked-outputs-messaging "<message shown when a response is blocked>" \
  --content-policy-config '{
    "filtersConfig": [
      {"type":"HATE","inputStrength":"HIGH","outputStrength":"HIGH"},
      {"type":"INSULTS","inputStrength":"HIGH","outputStrength":"HIGH"},
      {"type":"SEXUAL","inputStrength":"HIGH","outputStrength":"HIGH"},
      {"type":"VIOLENCE","inputStrength":"HIGH","outputStrength":"HIGH"},
      {"type":"MISCONDUCT","inputStrength":"HIGH","outputStrength":"HIGH"},
      {"type":"PROMPT_ATTACK","inputStrength":"HIGH","outputStrength":"NONE"}
    ]
  }'
```

Configurable options:
• Filter strength — set each input and output strength to low, medium, or high per
your validated false-positive tolerance; do not leave a category at none unless its
exclusion is documented. Prompt Attack takes an input strength only; its output
strength must be none.
• Safeguard tier — the default tier is CLASSIC. The STANDARD tier adds broader
prompt-leakage and code-domain coverage but requires cross-Region inference;
to use it, add a tierName of STANDARD inside the content policy and configure a
cross-Region guardrail profile. Choose the tier your organization has approved.
Note: an UpdateGuardrail call that omits a filter category removes it, and omitting the
sensitive-information or contextual-grounding policy blocks in the same call leaves
those policies unchanged only if they are supplied separately — supply the complete
configuration for every policy the guardrail should carry.

## 7.2.5 Ensure Amazon Bedrock guardrails filter sensitive information for workloads that handle personal data (Manual)

Level: L2

Configure the guardrail's sensitive-information policy to cover the entity types the
workload handles.
1. Apply the sensitive-information policy. Substitute your guardrail ID; list the built-in
PII types your workload handles and any organization-specific regex patterns:

```text
aws bedrock update-guardrail \
  --region <region> \
  --guardrail-identifier <guardrail-id> \
  --name <guardrail-name> \
  --blocked-input-messaging "<message shown when a prompt is blocked>" \
  --blocked-outputs-messaging "<message shown when a response is blocked>" \
  --sensitive-information-policy-config '{
    "piiEntitiesConfig": [
      {"type":"EMAIL","action":"ANONYMIZE"},
      {"type":"PHONE","action":"ANONYMIZE"},
      {"type":"NAME","action":"ANONYMIZE"},
      {"type":"US_SOCIAL_SECURITY_NUMBER","action":"BLOCK"},
      {"type":"CREDIT_DEBIT_CARD_NUMBER","action":"BLOCK"}
    ],
    "regexesConfig": [
      {"name":"internal-account-id","pattern":"ACCT-[0-9]{8}","action":"ANONYMIZE"}
    ]
  }'
```

Configurable options:
• Entity list — choose the built-in PII types that match your workload's data. The
available types are listed in the guardrails sensitive-information documentation;
include only those the workload can encounter to limit false positives.
• Action per entity — BLOCK rejects the whole request when the entity is detected;
ANONYMIZE masks the matched value and lets the request proceed. Choose
per entity: block for data that must never appear, anonymize where the workload
can operate on masked values.
• Regex patterns — add a named pattern for each organization-specific identifier
not covered by a built-in type. Scope patterns tightly and test them against
representative traffic to avoid matching benign text.
Note: supplying the sensitive-information policy on an UpdateGuardrail call does not
alter the content or contextual-grounding policies, but any entity or regex omitted from
this policy block is removed — provide the complete set the guardrail should carry.

## 7.2.6 Ensure Bedrock guardrails serving retrieval-augmented workloads applies contextual grounding checks (Manual)

Level: L2

Configure the guardrail's contextual grounding policy with grounding and relevance
thresholds.
1. Apply the contextual grounding policy. Substitute your guardrail ID and set each
threshold to your organization-approved value:

```text
aws bedrock update-guardrail \
  --region <region> \
  --guardrail-identifier <guardrail-id> \
  --name <guardrail-name> \
  --blocked-input-messaging "<message shown when a prompt is blocked>" \
  --blocked-outputs-messaging "<message shown when a response is blocked>" \
  --contextual-grounding-policy-config '{
    "filtersConfig": [
      {"type":"GROUNDING","threshold":0.75},
      {"type":"RELEVANCE","threshold":0.75}
    ]
  }'
```

Configurable options:
• Threshold — a value from 0 to 1 for each filter. Do not set 0, which disables the
check.

## 7.3.1 Ensure Amazon Bedrock resources have encryption at rest with appropriate key management (Manual)

Level: L2

Remediation moves an in-scope resource onto a customer-managed KMS key.
Guardrails can be encrypted in place; other type of bedrock resources may need to be
recreated with the key specified, because the key is maybe fixed at creation time and
existing data is not re-encrypted automatically.
1. Create or identify a customer-managed KMS key, with a key policy that restricts
use to the specific IAM principals and the Bedrock service role that require it:

```text
aws kms create-key --region <region> --key-usage ENCRYPT_DECRYPT --key-spec SYMMETRIC_DEFAULT --description "Bedrock resource encryption key"
```

Note the key ARN from the response.
2. For a guardrail, update it in place. One caveat drives the call: update-guardrail
replaces the guardrail's entire configuration rather than patching one field, so the
request must re-supply the existing name, messaging, and policy settings
alongside the key, or those settings are cleared. Retrieve the current
configuration first:

```text
aws bedrock get-guardrail --region <region> --guardrail-identifier <guardrail-id>
```

Then apply the key with the existing settings:

```text
aws bedrock update-guardrail --region <region> \
  --guardrail-identifier <guardrail-id> \
  --name <current-name> \
  --blocked-input-messaging "<current-blocked-input-message>" \
  --blocked-outputs-messaging "<current-blocked-outputs-message>" \
  --content-policy-config <current-content-policy> \
  --kms-key-id <key-arn>
```

## 7.3.2 Ensure Amazon Bedrock account data retention matches the workload's data sensitivity (Manual)

Level: L2

1. Set the account mode to none:

```text
aws bedrock put-account-data-retention --region <region> --mode none
```

The response echoes the new mode and the update time:

```text
{
    "mode": "none",
    "updatedAt": "2026-09-03T22:21:33.394000+00:00"
}
```

Repeat in every Region where the account invokes Amazon Bedrock.

## 7.4.1 Ensure CloudTrail captures Amazon Bedrock data-plane events (Automated)

Level: L2

Add a Bedrock data-event selector to a CloudTrail trail. The example uses knowledge
base retrieval (AWS::Bedrock::KnowledgeBase); covering any other Bedrock resource
type follows the same steps, changing only the resources.type value.
One caveat drives the procedure: put-event-selectors overwrites a trail's entire selector
configuration in a single call — it does not append. The payload you submit must
therefore include the trail's existing selectors alongside the new Bedrock selector;
submitting the Bedrock selector on its own would drop the logging the trail already
performs.
1. If the account has no trail, create a multi-region trail and start logging:

```text
aws cloudtrail create-trail --region <region> --name <trail-name> --s3-bucket-name <cloudtrail-s3-bucket> --is-multi-region-trail --include-global-service-events --enable-log-file-validation
aws cloudtrail start-logging --region <region> --name <trail-name>
```

2. Retrieve the trail's current selectors so you can preserve them:

```text
aws cloudtrail get-event-selectors --region <region> --trail-name <trail-name-or-
arn>
```

3. Build the payload by adding one Bedrock data-event selector to the trail's existing
selectors, and save it as selectors.json. In the example below the first block
preserves all-management-event logging and the second is the Bedrock selector
being added:

```text
[
  { "Name": "Log all management events",
    "FieldSelectors": [ { "Field": "eventCategory", "Equals": ["Management"] } ] },
  { "Name": "Bedrock KnowledgeBase data events",
    "FieldSelectors": [
      { "Field": "eventCategory", "Equals": ["Data"] },
      { "Field": "resources.type", "Equals": ["AWS::Bedrock::KnowledgeBase"] }
    ] }
]
```

A trail uses either advanced or basic event selectors, not both. If the trail currently uses
basic selectors, re-express its existing logging as advanced selectors in this same
payload — the first block above (Log all management events) is the advanced-selector
equivalent of basic all-management-event logging.
4. Apply the payload:

```text
aws cloudtrail put-event-selectors --region <region> --trail-name <trail-name-or-
arn> --advanced-event-selectors file://selectors.json
```

5. To cover another Bedrock resource type in use in the account, follow the same
process: add another block of the identical shape to the payload, changing only
the resources.type value, and re-apply. CloudTrail validates resources.type when
the selectors are applied and rejects any value it does not recognize, so use the
exact resource type strings from the integration page.

## 7.4.2 Ensure Amazon Bedrock model invocation logging is enabled in every operational Region (Automated)

Level: L2

Run once per operational Region. Substitute the placeholders for your Region, account
ID, and the log group and role names. The steps below configure a CloudWatch Logs
destination, which is the most common choice. An Amazon S3 bucket is a supported
alternative (or additional) destination — see the configuration options in Step 3 — but is
not shown here.
1. Create the CloudWatch Logs log group that will receive the invocation logs:

```text
aws logs create-log-group --log-group-name <log-group-name> --region <region>
```

2. Create the IAM role Bedrock assumes to write to that log group. The trust policy
must allow the bedrock.amazonaws.com service principal and carry
aws:SourceAccount and aws:SourceArn conditions to prevent the confused-
deputy problem; Bedrock validates this role when logging is enabled in Step 3, so
the conditions and permissions must be correct before proceeding.
Trust policy (bedrock-logging-trust-policy.json):

```text
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Principal": { "Service": "bedrock.amazonaws.com" },
      "Action": "sts:AssumeRole",
      "Condition": {
        "StringEquals": { "aws:SourceAccount": "<account-id>" },
        "ArnLike": { "aws:SourceArn": "arn:aws:bedrock:<region>:<account-id>:*" }
      }
    }
  ]
}
```

Create the role:

```text
aws iam create-role --role-name <bedrock-logging-role> --assume-role-policy-document file://bedrock-logging-trust-policy.json
```

The permissions policy grants only the two CloudWatch Logs write actions (create log
stream and put log events), scoped to the fixed Bedrock log stream
aws/bedrock/modelinvocations inside the log group created in Step 1.
Permissions policy (bedrock-logging-permissions.json

```text
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Action": ["logs:CreateLogStream", "logs:PutLogEvents"],
      "Resource": "arn:aws:logs:<region>:<account-id>:log-group:<log-group-
name>:log-stream:aws/bedrock/modelinvocations"
    }
  ]
}
```

Attach it to the role:

```text
aws iam put-role-policy --role-name <bedrock-logging-role> --policy-name bedrock-logging-permissions --policy-document file://bedrock-logging-permissions.json
3. Enable model invocation logging, pointing at the CloudWatch destination and setting the modality delivery flags. Save the configuration as logging-config.json:
```

{ "cloudWatchConfig": { "logGroupName": "\<log-group-name\>", "roleArn":
"arn:aws:iam::\<account-id\>:role/\<bedrock-logging-role\>" }, "textDataDeliveryEnabled":
true, "imageDataDeliveryEnabled": true, "embeddingDataDeliveryEnabled": true,
"videoDataDeliveryEnabled": true }

```text
  The logging configuration supports the following options — set them to match the
  workload before applying:
  - Destination — supply a CloudWatch config (a log group name plus the role ARN from
  Step 2), an S3 config (a bucket name, for delivery to Amazon S3 instead of or in
  addition to CloudWatch), or both. At least one is required. S3 delivery requires a
  bucket policy that lets the Bedrock service principal write to the bucket; if you
  choose S3, configure that separately.
  - Large-data overflow — CloudWatch log events cap each request/response body at 100
  KB. To capture larger payloads or binary image/video data when using the CloudWatch
  destination, add an optional large-data delivery S3 bucket inside the CloudWatch
  config; bodies over 100 KB are then delivered to that bucket instead of being
  truncated.
  - Modality flags — enable delivery for text, image, embedding, and video for every
  modality the workload uses. Leave a modality disabled only if the workload does not
  process it, or if policy requires that its content never be persisted in plain
  text.
  Apply the configuration:
aws bedrock put-model-invocation-logging-configuration --region <region> --logging-
```

config file://logging-config.json

## 7.4.3 Ensure Amazon Bedrock model invocation log destinations protect the sensitive data they receive (Manual)

Level: L2

Apply the protection appropriate to each destination type. Run per destination, in every
operational Region.
Option A — CloudWatch Logs destination (recommended): attach a data protection
policy that masks in-scope data.
Save the policy as dp-policy.json. Set the data-identifier list to the sensitive-data types
the workload actually handles. The policy carries two statements: the audit statement
records a finding (and a free CloudWatch metric) when a match is detected, and the
deidentify statement masks the match at read time.

```text
{
  "Name": "bedrock-invocation-log-protection",
  "Version": "2021-06-01",
  "Statement": [
    {
      "Sid": "audit",
      "DataIdentifier": [
        "arn:aws:dataprotection::aws:data-identifier/EmailAddress",
        "arn:aws:dataprotection::aws:data-identifier/CreditCardNumber",
        "arn:aws:dataprotection::aws:data-identifier/Ssn-US",
        "arn:aws:dataprotection::aws:data-identifier/AwsSecretKey"
      ],
      "Operation": { "Audit": { "FindingsDestination": {} } }
    },
    {
      "Sid": "deidentify",
      "DataIdentifier": [
        "arn:aws:dataprotection::aws:data-identifier/EmailAddress",
        "arn:aws:dataprotection::aws:data-identifier/CreditCardNumber",
        "arn:aws:dataprotection::aws:data-identifier/Ssn-US",
        "arn:aws:dataprotection::aws:data-identifier/AwsSecretKey"
      ],
      "Operation": { "Deidentify": { "MaskConfig": {} } }
    }
  ]
}
```

Configuration options to set before applying:
• Data identifiers — list the managed data identifiers that match the data your
workload processes, using the same list in both statements, and make the set
equivalent to or a superset of the sensitive-information filters configured on the
workload's guardrails. AWS validates these ARNs when the policy is applied and
rejects unknown values. The example covers email addresses, credit-card
numbers, US social security numbers, and AWS secret keys; consult the
managed-data-identifier reference for the full set.
• Findings destination — the audit statement above emits only the free
CloudWatch metric. To also send audit findings somewhere for review, populate
FindingsDestination with a CloudWatch Logs, S3, or Firehose target.
Apply it:

```text
aws logs put-data-protection-policy --log-group-identifier <log-group-name> --policy-document file://dp-policy.json --region <region>
```

Then grant logs:Unmask only to the minimal set of principals who legitimately need to
read raw content, and attach the policy before enabling logging so that data is masked
from first ingestion.
Option B — S3 destination: because S3 log content cannot be masked, prefer moving
sensitive content to a CloudWatch Logs destination (Option A) where it can be masked.
If an S3 destination must be used, satisfy one of the two compliant paths:
• Redact downstream — route the delivered logs through a server-side redaction
pipeline that removes sensitive data before any reader can access them.
• Restrict and accept — limit bucket access to a small, audited set of principals
and record a documented, signed-off acceptance of the residual raw-content risk.
Apply the bucket access-restriction and encryption-at-rest measures and
preserve the delivery bucket policy that Bedrock requires to write the logs.
Option C — alternative: do not persist the sensitive content. If a workload's policy is that
sensitive content must never be stored in plain text, disable delivery for the modality that
carries it — for example, set the relevant modality delivery flag to false in the logging
configuration — or leave logging disabled, rather than relying solely on masking.

## 7.4.4 Ensure Amazon Bedrock knowledge base ingestion log delivery is enabled (Automated)

Level: L1

Enable ingestion log delivery for each knowledge base that lacks it. Run per knowledge
base, in every operational Region.
Prerequisite — grant the configuring principal permission to enable vended delivery for
the knowledge base and to write the delivery configuration. Save as vended-log-
delivery.json, substituting the knowledge base ARN:

```text
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "AuthorizeBedrockVendedDelivery",
      "Effect": "Allow",
      "Action": "bedrock:AllowVendedLogDeliveryForResource",
      "Resource": "arn:aws:bedrock:<region>:<account-id>:knowledge-base/<id>"
    },
    {
      "Sid": "ConfigureLogDelivery",
      "Effect": "Allow",
      "Action": [
        "logs:PutDeliverySource",
        "logs:PutDeliveryDestination",
        "logs:CreateDelivery"
      ],
      "Resource": "*"
    }
  ]
}
```

Attach it to the configuring role:

```text
aws iam put-role-policy --role-name <configuring-role-name> --policy-name bedrock-kb-ingestion-log-delivery --policy-document file://vended-log-delivery.json
```

1. Bind a delivery source to the knowledge base ARN with the ingestion log type:

```text
aws logs put-delivery-source --region <region> --name kb-ingestion-src --resource-arn arn:aws:bedrock:<region>:<account-id>:knowledge-base/<id> --log-type APPLICATION_LOGS
```

This call authorizes vended delivery for the knowledge base and fails with a
ValidationException if the ARN does not exist or does not permit delivery, so a
successful call confirms the binding is valid.
2. Ensure a destination exists and register it as a delivery destination. The example
uses a CloudWatch Logs log group, the simplest destination — a log group name
under the /aws/vendedlogs/ prefix lets the delivery service manage the log
group's write permission for you, so no separate resource policy is needed:

```text
aws logs create-log-group --log-group-name /aws/vendedlogs/bedrock-kb-ingestion --region <region>
aws logs put-delivery-destination --region <region> --name kb-ingestion-dest --delivery-destination-configuration '{"destinationResourceArn":"arn:aws:logs:<region>:<account-id>:log-group:/aws/vendedlogs/bedrock-kb-ingestion:*"}'
```

3. Pair the source to the destination with a delivery:

```text
aws logs create-delivery --region <region> --delivery-source-name kb-ingestion-src --delivery-destination-arn arn:aws:logs:<region>:<account-id>:delivery-destination:kb-ingestion-dest
```

## 7.5.1 Ensure Amazon Bedrock is accessed through interface VPC endpoints (Automated)

Level: L2

Provision an interface endpoint, with a scoped policy and private DNS, for each Bedrock
API family the workload uses. Run per VPC, in every operational Region.
Pre-requisite: for private DNS, the VPC's DNS attributes must be enabled:

```text
aws ec2 modify-vpc-attribute --region <region> --vpc-id <vpc-id> --enable-dns-support
aws ec2 modify-vpc-attribute --region <region> --vpc-id <vpc-id> --enable-dns-hostnames
```

1. Author a least-privilege endpoint policy for the family. Save as bedrock-runtime-
endpoint-policy.json. Name the principals that legitimately call Bedrock from the
VPC and the specific actions they need:

```text
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "AllowScopedInvokeOnly",
      "Effect": "Allow",
      "Principal": { "AWS": "arn:aws:iam::<account-id>:role/<caller-role>" },
      "Action": [
        "bedrock:InvokeModel",
        "bedrock:InvokeModelWithResponseStream",
        "bedrock:Converse",
        "bedrock:ConverseStream"
      ],
      "Resource": "arn:aws:bedrock:<region>::foundation-model/*"
    }
  ]
}
```

2. Create the endpoint for the family with private DNS enabled and the policy
attached. The endpoint's security group must admit HTTPS (TCP 443) from the
caller subnets:

```text
aws ec2 create-vpc-endpoint --region <region> --vpc-endpoint-type Interface --vpc-id <vpc-id> --service-name com.amazonaws.<region>.bedrock-runtime --subnet-ids <subnet-id-az1> <subnet-id-az2> --security-group-ids <sg-id> --private-dns-enabled --policy-document file://bedrock-runtime-endpoint-policy.json
```

Repeat for each family in use — the control plane (service name
com.amazonaws.\<region\>.bedrock), and where knowledge bases or agents are
operated, com.amazonaws.\<region\>.bedrock-agent and
com.amazonaws.\<region\>.bedrock-agent-runtime — and in each operational Region.
Regulated workloads may substitute the FIPS service variants
(com.amazonaws.\<region\>.bedrock-fips and com.amazonaws.\<region\>.bedrock-
runtime-fips) where offered.
3. To bring an existing endpoint that still carries the default full-access policy into
compliance, replace its policy in place:

```text
aws ec2 modify-vpc-endpoint --region <region> --vpc-endpoint-id <vpce-id> --policy-document file://bedrock-runtime-endpoint-policy.json
```

4. If an existing endpoint was created without private DNS, enable it (after
confirming the VPC DNS attributes above):

```text
aws ec2 modify-vpc-endpoint --region <region> --vpc-endpoint-id <vpce-id> --private-dns-enabled
```

## 7.5.2 Ensure Amazon Bedrock jobs run in a private VPC with no public egress (Automated)

Level: L2

A job's VPC configuration can only be set when the job is created, so an existing job
with no vpcConfig — or one pointing at a public subnet — cannot be fixed in place.
Prepare the isolated network and the role permissions, then resubmit the job.
1. Prepare isolated subnets. Use, or create, private subnets whose route tables
have no default route to an internet gateway or a NAT gateway. The subnets
must still have a private path to the backend services a job needs — example
Amazon S3 for its input, output, and metrics — so establish that routing, typically
a VPC endpoint reachable from the subnet's route table. Without it the job cannot
reach AWS services and will fail even though it is correctly isolated.
2. Resubmit each job with a vpcConfig that references the isolated subnets and the
security group. The examples below cover model customization, custom model
import, and batch inference; any other job type that supports a VPC configuration
takes the same --vpc-config parameter.
• The job's service role also needs EC2 permissions to create and delete
the elastic network interfaces Bedrock places in the subnets, scoped to
those subnets and security groups. Attach the policy with these
permissions to the role before resubmitting.
Model customization job:

```text
aws bedrock create-model-customization-job --region <region> --job-name <job-name> --custom-model-name <custom-model-name> --role-arn <role-arn> --base-model-identifier <base-model-arn> --training-data-config '{"s3Uri":"s3://<training-
bucket>/train/"}' --output-data-config '{"s3Uri":"s3://<output-bucket>/out/"}' --vpc-config 'subnetIds=<subnet-az1>,<subnet-az2>,securityGroupIds=<sg-id>'
```

Custom model import job:

```text
aws bedrock create-model-import-job --region <region> --job-name <job-name> --imported-model-name <imported-model-name> --role-arn <role-arn> --model-data-source 's3DataSource={s3Uri=s3://<model-artifact-bucket>/model/}' --vpc-config 'subnetIds=<subnet-az1>,<subnet-az2>,securityGroupIds=<sg-id>'
```

Batch inference (model invocation) job:

```text
aws bedrock create-model-invocation-job --region <region> --job-name <job-name> --role-arn <role-arn> --model-id <model-id> --input-data-config 's3InputDataConfig={s3InputFormat=JSONL,s3Uri=s3://<input-bucket>/in/}' --output-data-config 's3OutputDataConfig={s3Uri=s3://<output-bucket>/out/}' --vpc-config 'subnetIds=<subnet-az1>,<subnet-az2>,securityGroupIds=<sg-id>'
```

## 7.5.3 Ensure vector stores backing Amazon Bedrock knowledge bases are not Publicly accessible (Automated)

Level: L2

Make the backing store's endpoint private on whatever service hosts it. The steps below
cover OpenSearch Serverless; for a knowledge base on another store type, apply the
analogous private-network configuration on that service and then re-audit.
For OpenSearch Serverless, a network policy matches collections by name and can be
edited at any time, so a collection whose endpoint is public is made private by updating
— or, if none matches, creating — the network policy that governs it; the collection and
the knowledge base are not recreated.
1. Identify the network policy that governs the collection, from the Audit Procedure,
and retrieve its current version to supply on update:

```text
aws opensearchserverless get-security-policy --type network --region <region> --name <policy-name>
```

Note the policyVersion in the response.
2. Author a private policy document, private-network-policy.json. Set
AllowFromPublic to false, match the collection by name, and grant Bedrock as a
source service so the knowledge base can still reach the collection. Omit any
public dashboard rule.

```text
[
  {
    "Description": "Private access for Bedrock knowledge base vector store",
    "Rules": [
      { "ResourceType": "collection", "Resource": ["collection/<collection-
name>"] }
    ],
    "AllowFromPublic": false,
    "SourceServices": ["bedrock.amazonaws.com"]
  }
]
```

If your own workloads also query the collection directly, first create an OpenSearch
Serverless-managed VPC endpoint and add its identifier under SourceVPCEs alongside
SourceServices.
3. Apply the policy using the version captured in step 1:

```text
aws opensearchserverless update-security-policy --type network --region <region> --name <policy-name> --policy-version <policy-version> --policy file://private-network-policy.json
```

If no network policy currently governs the collection, create one instead with the same
document:

```text
aws opensearchserverless create-security-policy --type network --region <region> --name <policy-name> --policy file://private-network-policy.json
```

4. If any of your own tooling reached the collection over the public internet, repoint it
through the VPC endpoint before or alongside the change so it does not lose
access.

## 7.5.4 Ensure Amazon Bedrock Marketplace model endpoints are network-isolated and deployed in a VPC (Automated)

Level: L2

Both the isolation flag and the VPC binding are immutable on the SageMaker model, so
an existing non-compliant endpoint cannot be patched — it must be redeployed and re-
registered, which for a running endpoint means recreating the hosted instances.
1. Prepare the isolated network. Use, or create, private subnets and a security
group for the endpoint. Because network isolation blocks the container from all
network access, stage the model artifacts where SageMaker can load them over
the private path — typically an S3 bucket reachable through an S3 VPC endpoint
from the subnets — and confirm the model needs no network egress at inference
time.
2. Create the SageMaker model with network isolation enabled and a VPC
configuration. Point the container at the Marketplace model's image and staged
artifacts:

```text
aws sagemaker create-model --region <region> --model-name <model-name> --execution-role-arn <role-arn> --primary-container Image=<container-image>,ModelDataUrl=<s3-
model-artifact-uri> --enable-network-isolation --vpc-config SecurityGroupIds=<sg-
id>,Subnets=<subnet-az1>,<subnet-az2>
```

3. Create an endpoint configuration that references the model, then create the
endpoint. For a model-based configuration the isolation and VPC settings come
from the model, so they are not repeated here:

```text
aws sagemaker create-endpoint-config --region <region> --endpoint-config-name <endpoint-config-name> --production-variants VariantName=AllTraffic,ModelName=<model-
name>,InitialInstanceCount=1,InstanceType=<ml.instance-
type>,InitialVariantWeight=1.0
aws sagemaker create-endpoint --region <region> --endpoint-name <endpoint-name> --endpoint-config-name <endpoint-config-name>
```

4. Register the endpoint with Bedrock Marketplace so it can be invoked through the
Bedrock APIs. The model-source identifier is the Marketplace model's hub-
content ARN:

```text
aws bedrock register-marketplace-model-endpoint --region <region> --endpoint-identifier <sagemaker-endpoint-arn> --model-source-identifier <marketplace-model-
arn>
```

5. Remove the endpoint being replaced. Deregister it from Bedrock Marketplace if it
was registered, then delete the old SageMaker endpoint so it stops serving
traffic.
