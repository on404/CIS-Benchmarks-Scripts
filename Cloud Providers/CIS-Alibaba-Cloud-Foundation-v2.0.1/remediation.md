# Remediation steps - CIS Alibaba Cloud Foundation Benchmark v2.0.1

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Avoid the use of the "root" account (Manual)

Level: L1

All users should operate resources at the RAM user level and follow the principle of
least privilege. Follow the remediation instructions of the Ensure RAM policies are
attached only to groups or roles recommendation. For more information about RAM
user, see terms of RAM user.

## 1.2 Ensure no root account access key exists (Manual)

Level: L1

Perform the following to delete or disable active root access keys:
Using the management console
1. Logon to RAM console by using your Alibaba Cloud account (root account).
2. Move the pointer over the account icon in the upper-right corner and click
AccessKey.
3. Click Continue to manage AccessKey.
4. On the Security Management page, find the target access keys and perform
the following operations:
• Click Disable to disable the target access keys temporarily.
• Click Delete to delete the target access keys permanently.

## 1.3 Ensure MFA is enabled for the "root" account (Manual)

Level: L1

Perform the following to enable MFA for “root” account
Using the management console:
1. Logon to RAM console by using your Alibaba Cloud account (root account).
2. Move the pointer over the account icon in the upper-right corner and click
Security Settings.
3. In the Account Protection section, Click Edit.
4. On the displayed page, select a scenario and select TOTP.
5. Click Submit.
6. On the displayed page, click Verify now.
7. Enter the verification code and click Submit.
8. Download and install a mobile application that supports TOTP MFA, such as
Google Authenticator, on your mobile phone.
Note: If you already installed Google Authenticator, click Next.
• For iOS: Install Google Authenticator from the App Store.
• For Android: Install Google Authenticator from the Google Play Store.
Note: You need to install a QR code scanner from the Google Play Store for
Google Authenticator to identify QR codes.
9. After you install Google Authenticator, go back to the Identity
Verification page and click Next.
10. Open Google Authenticator and tap BEGIN SETUP.
• Tap Scan barcode and scan the QR code on the Identity
Verification page.
• Tap Manual entry, enter the username and key, and then tap the check
mark (√) icon.
Note: You can obtain the username and key by moving the pointer over Scan
failed on the Identity Verification page.
11. On the Identity Verification page, enter the 6-digit verification code
obtained from Google Authenticator and click Next.
Note: The verification code is refreshed at an interval of 30 seconds.

## 1.4 Ensure that multi-factor authentication is enabled for all RAM users that have a console password (Automated)

Level: L1

Perform the following to determine if an MFA device is enabled for all RAM users having
a console password:
Using the management console:
1. Logon to RAM console.
2. Choose Identities \> Users.
3. In the User Logon Name/Display Name column, click the username of each
RAM user.
4. In the Console Logon Management section, click Modify Logon
Settings.
5. Select Enabled for Console Password Logon, and Required for
Enable MFA.
Note: After you select Enabled for Console Password Logon, and
Required for Enable MFA when modifying the logon settings of a RAM
user, the user can go to step 7 when logging on to the RAM console for the first
time.
6. In the MFA Device section, click Enable the device.
7. Download and install Google Authenticator on your mobile phone.
• For iOS: Install Google Authenticator from the App Store.
• For Android: Install Google Authenticator from the Google Play Store.
Note: You need to install a QR code scanner from the Google Play Store for
Google Authenticator to identify QR codes.
8. Open Google Authenticator and tap BEGIN SETUP.
• Tap Scan barcode and scan the QR code displayed on the Scan the
code tab in the console.
• Tap Manual entry, enter the username and key, and then tap the
check mark (√) icon.
Note: You can obtain the username and key from the Retrieval manually
enter information tab in the console.
9. On the Scan the code tab, enter the two consecutive security codes obtained
from Google Authenticator and click Enable.
Note: The security code is refreshed at an interval of 30 seconds.
For more information, see Enable an MFA device for a RAM user.

## 1.5 Ensure users not logged on for 90 days or longer are disabled for console logon (Automated)

Level: L1

Perform the following to disable console logon for a user:
Using the management console:
1. Logon to RAM console.
2. Choose Identities \> Users.
3. In the User Logon Name/Display Name column, click the username of the
target RAM user.
4. In the Console Logon Management section, click Modify Logon
Settings.
5. In the Console Password Logon section, select Disabled.
6. Click OK.
Using the CLI

```text
aliyun ram DeleteLoginProfile --UserName <ram_user>
```

## 1.6 Ensure access keys are rotated every 90 days or less (Automated)

Level: L1

Perform the following to disable and delete access keys:
Using the management console:
1. Logon to RAM console.
2. In the left-side navigation pane, click Users under Identities.
3. In the User Logon Name/Display Name column, click the username of the
target RAM user.
4. In the User AccessKeys section, click Create AccessKey.
5. Click OK to create a new AccessKy pair for rotation.
6. Update all applications and systems to use the new AccessKey pair.
7. Disable the original AccessKey pair by following below steps:
a) Log on to RAM console.
b) In the left-side navigation pane, click Users under Identities.
c) On the Users page, click username of the target RAM user in the User
Logon Name/Display Name column.
d) In the User AccessKeys section, find the target AccessKey pair and click
Disable.
8. Confirm that your applications and systems are working.
9. Delete the original AccessKey pair by following below steps:
a) Log on to RAM console.
b) In the left-side navigation pane, click Users under Identities.
c) In the User Logon Name/Display Name column, click the username of the
target RAM user.
d) In the User AccessKeys section, find the target access keys and Click
Delete.
e) In the dialog box that appears, select I am aware of the risk and confirm the
deletion.
10. Click OK.
Using the CLI:
• Run the following command to delete an access key:

```text
aliyun ram DeleteAccessKey --UserAccessKeyId <access_key_ID> --UserName <ram_user >
```

• Run the following command to disable an active access key:

```text
aliyun ram UpdateAccessKey --UserAccessKeyId <access_key_ID> --Status Inactive --UserName <ram_user>
```

• Run the following command to delete an access key:

```text
aliyun ram DeleteAccessKey --UserAccessKeyId <access_key_ID> --UserName <ram_user >
```

Your programs that use access keys may stop working if you rotate the access keys
without replacing them in your program prior to the rotation.

## 1.7 Ensure RAM password policy requires at least one uppercase letter (Automated)

Level: L1

Perform the following to set the password policy as expected:
Using the management console:
1. Logon to RAM console.
2. Choose Settings.
3. In the Password section, click Modify.
4. In the Charset section, select Upper case.
5. Click OK.
Using the CLI:

```text
aliyun ram SetPasswordPolicy --RequireUppercaseCharacters true
```

## 1.8 Ensure RAM password policy requires at least one lowercase letter (Automated)

Level: L1

Perform the following to set the password policy as expected:
Using the management console:
1. Logon to RAM console.
2. Choose Settings.
3. In the Password section, click Modify.
4. In the Charset section, select Upper case.
5. Click OK.
Using the CLI:

```text
aliyun ram SetPasswordPolicy --RequireLowercaseCharacters true
```

## 1.9 Ensure RAM password policy require at least one symbol (Automated)

Level: L1

Perform the following to set the password policy as expected:
Using the management console:
1. Logon to RAM console.
2. Choose Settings.
3. In the Password section, click Modify.
4. In the Charset section, select Symbol.
5. Click OK.
Using the CLI:

```text
aliyun ram SetPasswordPolicy --RequireSymbols true
```

## 1.10 Ensure RAM password policy require at least one number (Automated)

Level: L1

Perform the following to set the password policy as expected:
Using the management console
1. Logon to RAM console.
2. Choose Settings.
3. In the Password section, click Modify.
4. In the Charset section, select Number.
5. Click OK.
Using the CLI

```text
aliyun ram SetPasswordPolicy --RequireNumbers true
```

## 1.11 Ensure RAM password policy requires minimum length of 14 or greater (Automated)

Level: L1

Perform the following to set the password policy:
Using the management console:
1. Logon to RAM console.
2. Choose Settings.
3. In the Password section, click Modify.
4. In the Length section, enter 14 or a greater number.
5. Click OK.
Using the CLI

```text
aliyun ram SetPasswordPolicy --MinimumPasswordLength 14
```

## 1.12 Ensure RAM password policy prevents password reuse (Automated)

Level: L1

Perform the following to set the password policy as expected:
Using the management console:
1. Logon to RAM console.
2. Choose Settings.
3. In the Password section, click Modify.
4. In the Do Not repeat History section field, enter '5'.
5. Click OK.
Using the CLI:

```text
aliyun ram SetPasswordPolicy --PasswordReusePrevention 5
```

## 1.13 Ensure RAM password policy expires passwords in 365 days or greater (Automated)

Level: L1

Perform the following to set the password policy as expected:
Using the management console:
1. Logon to RAM console.
2. Choose Setting.
3. In the Password section, click Modify.
4. check the box under Max Age, enter 365 or a greater number up to 1095.
5. Click OK.
Using the CLI:

```text
aliyun ram SetPasswordPolicy --MaxPasswordAge 365
```

## 1.14 Ensure RAM password policy temporarily blocks logon after 5 incorrect logon attempts within an hour (Automated)

Level: L1

Perform the following to set the password policy as expected:
Using the management console:
1. Logon to RAM console.
2. Choose Settings.
3. In the Password section, click MOdify.
4. In the Max Attempts field, Check the box next to Enable and enter 5 in the
field.
5. Click OK.
Using the CLI:

```text
aliyun ram SetPasswordPolicy --MaxLoginAttemps 5
```

## 1.15 Ensure RAM policies that allow full "*:*" administrative privileges are not created (Automated)

Level: L1

Perform the following to detach the policy that has full administrative privileges and
remove them:
Using the management console:
1. Logon to RAM console.
2. Choose Permissions \> Policies.
3. From the Policy Type drop-down list, select Custom Policy.
4. In the Policy Name column, click the name of the target policy.
5. In the Policy Document section, check whether the policy has a statement
that includes "Effect": "Allow", "Action": "", and "Resource": "".
• If it does not, skip this section.
• If it does, edit the policy to remove such statement or remove the policy
from any RAM users, user groups, or roles that have this policy attached. -
To edit the policy: a. On the Policy Document tab, click Modify
Policy Document. b. Remove the entire “Statement” element which
contains the full : administrative privilege, or modify it to a smaller
permission. - To remove all references from the policy: a. Go to the
References tab, review if there is any reference of the custom policy. b.
For each reference, click Revoke Permission.
6. Click OK.
Using the CLI:
1. Run the following command to list all RAM users, groups, and roles to which the
specified policy (i.e. policy with .) is attached:

```text
aliyun ram ListEntitiesForPolicy --PolicyName <policy_name> --PolicyType Custom
```

2. Run the following command to detach the policy from all RAM users:

```text
aliyun ram DetachPolicyFromUser --PolicyName <policy_name> --PolicyType Custom --UserName <ram_user >
```

3. Run the following command to detach the policy from all RAM user groups:

```text
aliyun ram DetachPolicyFromGroup --PolicyName <policy_name> --PolicyType Custom --GroupName <ram_group>
```

4. Run the following command to detach the policy from all RAM roles:

```text
aliyun ram DetachPolicyFromRole --PolicyName <policy_name> --PolicyType Custom --RoleName <ram_role>
```

## 1.16 Ensure RAM policies are attached only to groups or roles (Automated)

Level: L1

Perform the following to create a RAM user group and assign a policy to it:
Using the management console:
1. Log on to RAM console.
2. Choose Identities \> Users.
3. Click Create Group, and enter the group name, display name, and description.
4. Click OK.
5. In the Group Name/Display Name column, find the target RAM user group
and click Add Permissions.
6. In the Select Policy section, select the target policy or policies and click OK.
Using the CLI:
1. Run the following command to create a RAM user group:

```text
aliyun ram CreateGroup –GroupName <ram_user_group>
```

2. Run the following command to attach a policy to the group:

```text
aliyun ram AttachPolicyToGroup --GroupName <ram_user_group> --PolicyName <policy_name> --PolicyType <System|Custom>
```

Perform the following to add a user to a given group:
Using the management console:
1. Log on to RAM console.
2. Choose Identities \> Groups.
3. In the Group Name/Display Name column, find the target RAM user group
and click Add Group Members.
4. In the User section, select the target RAM user and click OK.
Using the CLI:
Run the following command to add a RAM user to a user group:

```text
aliyun ram AddUserToGroup --GroupName <ram_user_group> --UserName <ram_user >
```

Perform the following to remove a direct association between a user and policy:
Using the management console:
1. Logon to RAM console.
2. Choose Permissions \> Grants.
3. In the Principal column, find the target RAM user and click Revoke
Permission.
4. Click OK.
Using the CLI:
Run the following command to remove a policy from a RAM user:

```text
aliyun ram DetachPolicyFromUser --PolicyName <policy_name> --PolicyType <System|Custom> --UserName <ram_user >
```

## 2.1 Ensure that ActionTrail are configured to export copies of all Log entries (Automated)

Level: L1

Perform the following to enable global (Multi-region) ActionTrail logging:
Using the management Console:
1. Logon to ActionTrail Console.
2. Click on Trails on the left navigation pane.
3. Click Add new trail.
a. Enter a trail name in the Trail name box.
b. Set Yes for Apply Trail to All Regions.
c. Specify an OSS bucket name in the OSS bucket box.
d. Specify an SLS project name in the SLS project box.
e. Click Create.
Using CLI:

```text
aliyun actiontrail CreateTrail --Name <trail_name> --OssBucketName <oss_bucket_for_actiontrail> --RoleName aliyunactiontraildefaultrole --SlsProjectArn <sls_project_arn_for_actiontrail> --SlsWriteRoleArn <sls_role_arn_for_actiontrail> --EventRW <api_type_for_actiontrail>
aliyun actiontrail UpdateTrail --Name <trail_name> --OssBucketName <oss_bucket_for_actiontrail> --RoleName aliyunactiontraildefaultrole --SlsProjectArn <sls_project_arn_for_actiontrail> --SlsWriteRoleArn <sls_role_arn_for_actiontrail> --EventRW <api_type_for_actiontrail>
```

## 2.2 Ensure the OSS used to store ActionTrail logs is not publicly accessible (Automated)

Level: L1

Perform the following to remove any public access that has been granted to the bucket
via an ACL:
Using the Management Console:
1. Logon to OSS Console.
2. Right on the bucket and click Basic Settings.
3. In the Access Control List pane, click the Configure.
4. The Bucket ACL tab shows three kind of grants. Like Private, Public Read,
Public Read/Write.
5. Ensure Private be set to the bucket.
6. Click Save to save the ACL.

## 2.3 Ensure audit logs for multiple cloud resources are integrated with Log Service (Manual)

Level: L1

Perform the following to ensure the logs are integrated with Log Services:
1. Logon to SLS Console.
2. Click Log Service Audit Service in the navigation pane.
3. Go to Access to Cloud Products \> Global Configuration page.
a. Select a location of project for logs.
b. Check the appropriate product logging selection, such as Action Trail,
RDS SQL Audit Logs, OSS Access Logs, SLB Access Log, NAS Access
Log, API Gateway Access log and configure a proper storage period (in
days).
c. Click Save to save the changes.
4. Go to Multi-Account Configurations \> Global Configuration
page.
a. Modify it to input the other resource owner account ID.
b. Click Save to save the changes.
5. Go to Access to Cloud Products \> Status Dashboard page to ensure
the Status is Green.

## 2.4 Ensure Log Service is enabled for Container Service for Kubernetes (Manual)

Level: L1

Perform the following ensure the Log Service for Kubernetes clusters is enabled:
1. Logon to ACK Console.
2. Click Clusters in the left-side navigation pane and click Create Kubernetes
Cluster in the upper-right corner.
3. Scroll to the bottom of the page and select the Using Log Service check box.
The log plug-in will be installed in the newly created Kubernetes cluster.
4. When you select the Using Log Service check box, project options are
displayed. A project is the unit in Log Service to manage logs.
5. After you complete the configuration, click Create in the upper-right corner.
6. In the displayed dialog box, click OK.

## 2.5 Ensure virtual network flow log service is enabled (Manual)

Level: L1

Perform the following ensure the virtual network flow log is enabled:
1. Logon to VPC console.
2. In the left-side navigation pane, click FlowLog.
3. Select the region to which the flow log is to be created.
4. On the FlowLog page, click Create FlowLog.
5. On the Create FlowLog page, set the required parameters by following the
instruction, and then click OK.

## 2.6 Ensure Anti-DDoS access and security log service is enabled (Manual)

Level: L2

Perform the following ensure the Anti-DDoS access and security log is enabled:
1. Logon to Anti-DDoS Pro Console, and go to the Log \> Full Log page.
2. Select the specific website for which you want to enable the Full Log service
and click to turn on the Status switch.

## 2.7 Ensure Web Application Firewall access and security log service is enabled (Manual)

Level: L2

Perform the following ensure the Anti-DDoS access and security log is enabled:
1. Logon to WAF Console.
2. Choose App Market \> App Management.
3. Select the region where your WAF instance is located.
4. Click Upgrade in Real-time Log Query and Analysis Service.
5. Enable Log Service.
6. Select the log storage period and the log storage size, and click Buy Now.
7. Return to the WAF Console and choose App Market \> App Management,
and then click Authorize in Real-time Log Query and Analysis
Service.
8. Click Agree to authorize WAF to write log entries to your exclusive logstore.
9. Return to the WAF Console and choose App Market \> App Management
and then, click Configure in Real-time Log Query and Analysis
Service.
10. On the Log Service page, select the domain name of your website that is
protected by WAF, and turn on the Status switch on the right to enable WAF Log
Service. These log entries can be queried and analyzed in real time.

## 2.8 Ensure Cloud Firewall access and security log analysis is enabled (Manual)

Level: L2

Perform the following ensure the Cloud Firewall access and security log is enabled:
1. Logon to Cloud Firewall Console.
2. In the left-side navigation pane, select Advanced Features \> Log
Analysis.
3. Click Active Now on the Log Analysis page.
4. Select your log storage capacity, and then click Pay to complete the
payment.
5. Go back to Log Analysis page on Cloud Firewall console.
6. Click the Status on the right side to enable the Log Analysis service.

## 2.9 Ensure Security Center Network, Host and Security log analysis is enabled (Manual)

Level: L2

Perform the following ensure the Cloud Firewall access and security log is enabled:
1. Logon to Security Center Console.
2. In the left-side navigation pane, select Investigation \> Log Analysis to
enter the Activate Log Analysis page.
3. Click Active Now on the Activate log Analysis page.
4. On the Purchase page, check Full Log and configure some other settings as
needed.
5. Click Purchase Now.
6. In the Activate log Analysis click Activate log Analysis to complete
the authorization.
7. In the log type menu, check the log types to enable the log collection.

## 2.10 Ensure log monitoring and alerts are set up for RAM Role changes (Manual)

Level: L1

Perform the following to ensure the log monitoring and alerts are set up for RAM Role
Changes:
1. Logon to SLS Console.
2. Click Log Service Audit Service in the navigation pane.
3. Go to Access to Cloud Products \> Global Configuration page.
a. Select a location of project for logs.
b. Check the Action Trail and configure a proper days.
c. Click Save to save the changes.
4. Go to Access to Cloud Products \> Global Configurations click Central
Project.
5. Select Log Management \> Actiontrail Log.
6. In the search/analytics console, input below query

```text
("event.serviceName": ResourceManager or "event.serviceName": Ram) and ("event.eventName": CreatePolicy or "event.eventName": DeletePolicy or "event.eventName": CreatePolicyVersion or "event.eventName": UpdatePolicyVersion or "event.eventName": SetDefaultPolicyVersion  or "event.eventName": DeletePolicyVersion) | select count(1) as c
```

7. Create a dashboard and set alert for the query result.

## 2.11 Ensure log monitoring and alerts are set up for Cloud Firewall changes (Manual)

Level: L2

Perform the following to ensure the log monitoring and alerts are set up Cloud Firewall
Changes:
1. Logon to SLS Console.
2. Click Log Service Audit Service in the navigation pane.
3. Go to Access to Cloud Products \> Global Configuration page.
a. Select a location of project for logs.
b. Check the Action Trail and configure a proper days.
c. Click Save to save the changes.
4. Go to Access to Cloud Products \> Global Configurations click Central
Project.
5. Select Log Management \> Actiontrail Log.
6. In the search/analytics console, input below query

```text
"event.serviceName": "Cloudfw" and ("event.eventName": CreateVpcFirewallControlPolicy or "event.eventName":
DeleteVpcFirewallControlPolicy or "event.eventName": ModifyVpcFirewallControlPolicy) | select count(1) as c
```

7. Create a dashboard and set alert for the query result.

## 2.12 Ensure log monitoring and alerts are set up for VPC network route changes (Manual)

Level: L1

Perform the following to ensure the log monitoring and alerts are set up for VPC
network route changes:
1. Logon to SLS Console.
2. Click Log Service Audit Service in the navigation pane.
3. Go to Access to Cloud Products \> Global Configuration page.
a. Select a location of project for logs.
b. Check the Action Trail and configure a proper days.
c. Click Save to save the changes.
4. Go to Access to Cloud Products \> Global Configurations click Central
Project.
5. Select Log Management \> Actiontrail Log.
6. In the search/analytics console, input below query

```text
("event.serviceName": Ecs or "event.serviceName": Vpc) and
("event.eventName": CreateRouteEntry or "event.eventName":
DeleteRouteEntry or "event.eventName": ModifyRouteEntry or
"event.eventName": AssociateRouteTable or "event.eventName":
UnassociateRouteTable) | select count(1) as c
```

7. Create a dashboard and set alert for the query result.

## 2.13 Ensure log monitoring and alerts are set up for VPC changes (Manual)

Level: L1

Perform the following to ensure the log monitoring and alerts are set up for VPC
changes:
1. Logon to SLS Console.
2. Click Log Service Audit Service in the navigation pane.
3. Go to Access to Cloud Products \> Global Configuration page.
a. Select a location of project for logs.
b. Check the Action Trail and configure a proper days.
c. Click Save to save the changes.
4. Go to Access to Cloud Products \> Global Configurations click Central
Project.
5. Select Log Management \> Actiontrail Log.
6. In the search/analytics console, input below query

```text
("event.serviceName": Ecs or "event.serviceName": Vpc) and
("event.eventName": CreateVpc or "event.eventName": DeleteVpc or
"event.eventName": DisableVpcClassicLink or "event.eventName":
EnableVpcClassicLink or "event.eventName": DeletionProtection or
"event.eventName": AssociateVpcCidrBlock or "event.eventName": UnassociateVpcCidrBlock or "event.eventName": RevokeInstanceFromCen or "event.eventName": CreateVSwitch or "event.eventName": DeleteVSwitch or "event.eventName": CreateVSwitch) | select count(1) as c
```

7. Create a dashboard and set alert for the query result.

## 2.14 Ensure log monitoring and alerts are set up for OSS permission changes (Manual)

Level: L1

Perform the following to ensure the log monitoring and alerts are set up for OSS
permission changes:
1. Logon to SLS Console.
2. Click Log Service Audit Service in the navigation pane.
3. Go to Access to Cloud Products \> Global Configuration page.
a. Select a location of project for logs.
b. Check the OSS and configure a proper days.
c. Click Save to save the changes.
4. Go to Access to Cloud Products \> Global Configurations click Central
Project.
5. Select Log Management \> OSS Log.
6. In the search/analytics console, input below query

```text
(operation:  PutBucket and request_uri: acl) or operation: PutObjectAcl| select bucket, count (1) as c group by bucket
```

7. Create a dashboard and set alert for the query result.

## 2.15 Ensure log monitoring and alerts are set up for RDS instance configuration changes (Manual)

Level: L1

Perform the following to ensure the log monitoring and alerts are set up for RDS
instance configuration changes:
1. Logon to SLS Console.
2. Click Log Service Audit Service in the navigation pane.
3. Go to Access to Cloud Products \> Global Configuration page.
a. Select a location of project for logs.
b. Check the Action Trail and configure a proper days.
c. Click Save to save the changes.
4. Go to Access to Cloud Products \> Global Configurations click Central
Project.
5. Select Log Management \> Actiontrail Log.
6. In the search/analytics console, input below query

```text
"event.serviceName": rds and ("event.eventName": ModifyHASwitchConfig or "event.eventName": ModifyDBInstanceHAConfig or "event.eventName": SwitchDBInstanceHA or "event.eventName": ModifyDBInstanceSpec or "event.eventName": MigrateSecurityIPMode or "event.eventName": ModifySecurityIps or "event.eventName": ModifyDBInstanceSSL or "event.eventName": MigrateToOtherZone or "event.eventName": UpgradeDBInstanceKernelVersion or "event.eventName": UpgradeDBInstanceEngineVersion or "event.eventName": ModifyDBInstanceMaintainTime or "event.eventName": ModifyDBInstanceAutoUpgradeMinorVersion or "event.eventName": AllocateInstancePublicConnection or "event.eventName": ModifyDBInstanceConnectionString or "event.eventName": ModifyDBInstanceNetworkExpireTime or "event.eventName": ReleaseInstancePublicConnection or "event.eventName": SwitchDBInstanceNetType or "event.eventName": ModifyDBInstanceNetworkType or "event.eventName": ModifyDBInstanceSSL or "event.eventName": ModifyDTCSecurityIpHostsForSQLServer or "event.eventName": ModifySecurityGroupConfiguration or "event.eventName": CreateBackup or "event.eventName": ModifyBackupPolicy or "event.eventName": DeleteBackup or "event.eventName": CreateDdrInstance or "event.eventName": ModifyInstanceCrossBackupPolicy) | select count(1) as cnt
```

7. Create a dashboard and set alert for the query result.

## 2.16 Ensure a log monitoring and alerts are set up for unauthorized API calls (Manual)

Level: L1

Perform the following to ensure the log monitoring and alerts are set up for unauthorized
API calls:
1. Logon to SLS Console.
2. Click Log Service Audit Service in the navigation pane.
3. Go to Access to Cloud Products \> Global Configuration page.
a. Select a location of project for logs.
b. Check the Action Trail and configure a proper days.
c. Click Save to save the changes.
4. Go to Access to Cloud Products \> Global Configurations click Central
Project.
5. Select Log Management \> Actiontrail Log.
6. In the search/analytics console, input below query

```text
"event.eventType": ApiCall and ("event.errorCode": "NoPermission" or "event.errorCode": "NoPermission.*" or "event.errorCode": "Forbidden" or "event.errorCode": "Forbbiden" or "event.errorCode": "Forbidden.*" or "event.errorCode": "InvalidAccessKeyId" or "event.errorCode": "InvalidAccessKeyId.*" or "event.errorCode": "InvalidSecurityToken" or "event.errorCode": "InvalidSecurityToken.*" or "event.errorCode": "SignatureDoesNotMatch" or "event.errorCode": "InvalidAuthorization" or "event.errorCode": "AccessForbidden" or "event.errorCode": "NotAuthorized")  | select count(1) as cnt
```

7. Create a dashboard and set alert for the query result.

## 2.17 Ensure a log monitoring and alerts are set up for Management Console sign-in without MFA (Manual)

Level: L1

Perform the following to ensure the log monitoring and alerts are set up for
Management Console sign-in without MFA:
1. Logon to SLS Console.
2. Click Log Service Audit Service in the navigation pane.
3. Go to Access to Cloud Products \> Global Configuration page.
a. Select a location of project for logs.
b. Check the Action Trail and configure a proper days.
c. Click Save to save the changes.
4. Go to Access to Cloud Products \> Global Configurations click Central
Project.
5. Select Log Management \> Actiontrail Log.
6. In the search/analytics console, input below query

```text
"event.eventName": ConsoleSignin and "addionalEventData.loginAccount": false
```

7. Create a dashboard and set alert for the query result.

## 2.18 Ensure a log monitoring and alerts are set up for usage of "root" account (Manual)

Level: L1

Perform the following to ensure the log monitoring and alerts are set up for usage of
“root” account:
1. Logon to SLS Console.
2. Click Log Service Audit Service in the navigation pane.
3. Go to Access to Cloud Products \> Global Configuration page.
a. Select a location of project for logs.
b. Check the Action Trail and configure a proper days.
c. Click Save to save the changes.
4. Go to Access to Cloud Products \> Global Configurations click Central
Project.
5. Select Log Management \> Actiontrail Log.
6. In the search/analytics console, input below query

```text
"event.eventName": ConsoleSignin and "event.userIdentity.type" : root-account
```

7. Create a dashboard and set alert for the query result.

## 2.19 Ensure a log monitoring and alerts are set up for Management Console authentication failures (Manual)

Level: L2

Perform the following to ensure the log monitoring and alerts are set up for
Management Console authentication failures:
1. Logon to SLS Console.
2. Click Log Service Audit Service in the navigation pane.
3. Go to Access to Cloud Products \> Global Configuration page.
a. Select a location of project for logs.
b. Check the Action Trail and configure a proper days.
c. Click Save to save the changes.
4. Go to Access to Cloud Products \> Global Configurations click Central
Project.
5. Select Log Management \> Actiontrail Log.
6. In the search/analytics console, input below query

```text
"event.eventName": ConsoleSignin and "event.errorCode" : *  and not "event.errorCode" : "" | select count(1) as cnt
```

7. Create a dashboard and set alert for the query result.

## 2.20 Ensure a log monitoring and alerts are set up for disabling or deletion of customer created CMKs (Manual)

Level: L2

Perform the following to ensure the log monitoring and alerts are set up for disabling or
scheduled deletion of customer created CMKs:
1. Logon to SLS Console.
2. Click Log Service Audit Service in the navigation pane.
3. Go to Access to Cloud Products \> Global Configuration page.
a. Select a location of project for logs.
b. Check the Action Trail and configure a proper days.
c. Click Save to save the changes.
4. Go to Access to Cloud Products \> Global Configurations click Central
Project.
5. Select Log Management \> Actiontrail Log.
6. In the search/analytics console, input below query.

```text
"event.serviceName": Kms and ("event.eventName": DisableKey or "event.eventName": ScheduleKeyDeletion or "event.eventName": DeleteKeyMaterial
```

7. Create a dashboard and set alert for the query result

## 2.21 Ensure a log monitoring and alerts are set up for OSS bucket policy changes (Manual)

Level: L1

Perform the following to ensure the log monitoring and alerts are set up for OSS bucket
policy changes.
1. Logon to SLS Console.
2. Click Log Service Audit Service in the navigation pane.
3. Go to Access to Cloud Products \> Global Configuration page.
a. Select a location of project for logs.
b. Check the Action Trail and configure a proper days.
c. Click Save to save the changes.
4. Go to Access to Cloud Products \> Global Configurations click Central
Project.
5. Select Log Management \> Actiontrail Log.
6. In the search/analytics console, input below query.

```text
"event.eventName": PutBucketLifecycle or "event.eventName": PutBucketPolicy or "event.eventName": PutBucketCors or "event.eventName": PutBucketEncryption or "event.eventName": PutBucketReplication or "event.eventName": DeleteBucketPolicy or "event.eventName": DeleteBucketCors or "event.eventName": DeleteBucketLifecycle or "event.eventName": DeleteBucketEncryption or "event.eventName": DeleteBucketReplication) | select bucket, count(1) as cnt
```

7. Create a dashboard and set alert for the query result.

## 2.22 Ensure a log monitoring and alerts are set up for security group changes (Manual)

Level: L2

Perform the following to ensure the log monitoring and alerts are set up for security
group changes。
1. Logon to SLS Console.
2. Click Log Service Audit Service in the navigation pane.
3. Go to Access to Cloud Products \> Global Configuration page.
a. Select a location of project for logs.
b. Check the Action Trail and configure a proper days.
c. Click Save to save the changes.
4. Go to Access to Cloud Products \> Global Configurations click Central
Project.
5. Select Log Management \> Actiontrail Log.
6. In the search/analytics console, input below query.

```text
(event_name: CreateSecurityGroup or event_name: AuthorizeSecurityGroup or
event_name: AuthorizeSecurityGroupEgress or event_name: RevokeSecurityGroup or
event_name: RevokeSecurityGroupEgress or event_name: JoinSecurityGroup or
event_name: LeaveSecurityGroup or event_name: DeleteSecurityGroup or event_name: ModifySecurityGroupPolicy) | select count(1) as cnt
```

7. Create a dashboard and set alert for the query result.

## 2.23 Ensure that Logstore data retention period is set 365 days or greater (Manual)

Level: L2

Perform below steps to ensure the log retention is set to 365 days or greater.
1. Logon to SLS Console.
2. Find the project in the Projects section, and then click the target project name.
3. On the page that appears, click Modify a Logstore icon next to the Logstore,
and then choose Modify.
4. On the page that appears, click Modify, modify the Data Retention
Period, to 365 or greater and then click Save.

## 3.1 Ensure legacy networks does not exist (Manual)

Level: L1

1. Logon to ECS Console
2. In the left-side navigation pane, choose Instance & Image \> Instances.
3. Click Create Instance.
4. Specify the basic instance information required by following the instruction and
click Next: Networking.
5. Select the Network Type of VPC.

## 3.2 Ensure that SSH access is restricted from the internet (Manual)

Level: L2

1. Logon to ECS Console
2. Go to Security Group
3. Find the Security Group you want to modify
4. Modify Source IP range to specific IP
5. Save

## 3.3 Ensure VPC flow logging is enabled in all VPCs (Manual)

Level: L2

1. Logon to VPC console.
2. In the left-side navigation pane, click FlowLog.
3. Follow the instruction to create FlowLog for each of your VPCs

## 3.4 Ensure routing tables for VPC peering are "least access" (Manual)

Level: L1

1. Logon to VPC console.
2. Open the routing table
3. Remove and add route table entries to ensure that the least number of
subnets or hosts as is required to accomplish the purpose for peering are
routable.

## 3.5 Ensure the security group are configured with fine grained rules (Manual)

Level: L1

1. Logon to ECS Console.
2. In the left-side navigation pane, choose Network & Security \> Security
Groups.
3. Remove any unnecessary rules in all security groups.

## 4.1 Ensure that 'Unattached disks' are encrypted (Manual)

Level: L1

1. Logon to ECS Console
2. In the left-side navigation pane, choose Storage & Snapshots \> Disk.
3. In the upper-right corner of the Disks page, click Create Disk.
4. In the Disk section, check the Disk Encryption box and then select a key
from the drop-down list.

## 4.2 Ensure that ‘Virtual Machine’s disk’ are encrypted (Manual)

Level: L1

Encrypt a system disk when copying an image in the ECS console by following the
below steps:
1. Logon to ECS Console
2. In the left-side navigation pane, choose Instances & Images \> Instances
3. In the top navigation bar, select a region.
4. On the Images page, click the Custom Image tab.
5. Select the target image and click copy Image in the Actions column.
6. In the Copy Image dialog box, check the Encrypt box and then select a key
from the drop-down list.
7. Click OK.
You can encrypt a data disk when creating an instance by following the below steps:
1. Logon to ECS Console
2. In the left-side navigation pane, choose Instances & Images \> Instances
3. On the Instances page, click Create Instance
4. On the Basic Configurations page, find the Storage section and perform
the following steps a) Click Add Disk b) Specify the disk category and capacity
of data disk c) Select Disk Encryption and then select a key from the drop-
down list.

## 4.3 Ensure no security groups allow ingress from 0.0.0.0/0 to port 22 (Manual)

Level: L1

1. Logon to ECS Console .
2. In the left pane, click to expand Network* and Security, click Security
Groups
3. For each security group, perform the following:
a)Select the security group
b)Click Add Rules
c)Click the Inbound tab
d)Identify the rules to be removed
f)Click Delete in the Remove column
g)Click OK

## 4.4 Ensure no security groups allow ingress from 0.0.0.0/0 to port 3389 (Manual)

Level: L1

1. Logon to ECS Console .
2. In the left pane, click to expand Network and Security, click Security Groups
For each security group, perform the following:
1. Select the security group
2. Click Add Rules
3. Click the Inbound tab
4. Identify the rules to be removed
5. Click Delete in the Remove column
6. Click OK

## 4.5 Ensure that the latest OS Patches for all Virtual Machines are applied (Manual)

Level: L1

1. Logon to Security Center Console
2. Select Vulnerabilities
3. Apply all patches for vulnerabilities

## 4.6 Ensure that the endpoint protection for all Virtual Machines is installed (Manual)

Level: L1

Using the Alibaba Cloud Management Console:
1. Logon to Security Center Console
2. Select Settings
3. Click Agent
4. On the Agent tab, select the virtual machines without Security Center agent
installed
5. Click Install

## 5.1 Ensure that OSS bucket is not anonymously or publicly accessible (Automated)

Level: L1

The anonymous or public access to OSS bucket can be restricted through both Bucket
ACL and Bucket Policy.
Using the Bucket ACL:
1. Logon to OSS console.
2. In the bucket-list pane, click on a target OSS bucket
3. Click on Basic Setting in top middle of the console
4. Under ACL section, click on configure
5. Click Private
6. Click Save
Using Bucket Policy:
1. Logon to OSS console.
2. Click Bucket, and then click the name of target bucket.
3. Click the Files tab. On the page that appears, click Authorize.
4. In the Authorize dialog box that appears, click Authorize.
5. In the Authorize dialog box that appears, choose the Anonymous Accounts
(*) for Accounts and choose None for Authorized Operation`.
6. Click OK.

## 5.2 Ensure that there are no publicly accessible objects in storage buckets (Manual)

Level: L1

Using the Management Console:
1. Logon to OSS console.
2. In the bucket-list pane, click on a target OSS bucket
3. Click on Files in top middle of the console
4. Hover on More in the right column on a target object
5. Click Set ACL
6. Click Private
7. Click Save

## 5.3 Ensure that logging is enabled for OSS buckets (Automated)

Level: L1

Perform the following to enable OSS bucket logging:
Through the management console:
1. Logon to OSS console.
2. In the bucket-list pane, click on a target OSS bucket
3. Under Log, click configure
4. Configure bucket logging
5. Click the Enabled checkbox
6. Select Target Bucket from list
7. Enter a Target Prefix
8. Click Save

## 5.4 Ensure that 'Secure transfer required' is set to 'Enabled' (Automated)

Level: L1

USing the management console:
1. Logon to OSS console.
2. In the bucket-list pane, click on a target OSS bucket
3. Click on Files in top middle of the console
4. Click on Authorize
5. Click on Whole Bucket,*, None (Authorized Operation) and http
(Conditions:Access Method)
6. Click on Save

## 5.5 Ensure that the shared URL signature expires within an hour (Manual)

Level: L1

Through the management console:
1. Logon to OSS console.
2. In the bucket-list pane, click on a target OSS bucket
3. Click on Files in top middle of the console
4. Click on View Details in the right column on a target object
5. Set Validity Period to a value less than 3600

## 5.6 Ensure that URL signature is allowed only over https (Manual)

Level: L1

Using the management console:
1. Logon to OSS console.
2. In the bucket-list pane, click on a target OSS bucket
3. Click on Files in top middle of the console
4. Click on View Details in the right column on a target object
5. Set HTTPS to Enabled

## 5.7 Ensure network access rule for storage bucket is not set to publicly accessible (Automated)

Level: L2

Using the management console:
1. Logon to OSS console.
2. In the bucket-list pane, click on a target OSS bucket
3. Click on Files in top middle of the console
4. Click on Authorize
5. Click on Whole Bucket,*,None, Condition IP = specified IP address or IP address
segment
6. Click on Save

## 5.8 Ensure server-side encryption is set to ‘Encrypt with Service Key’ (Manual)

Level: L2

Using the management console:
Perform the following to configure the OSS bucket to use SSE-KMS:
1. Logon to OSS console.
2. In the bucket-list pane, click on the target OSS bucket
3. Click Basic Setting in top middle of the console
4. Under the Server-side Encryption section, click on configure
5. Click KMS and select KMS service key(alias/acs/oss)

## 5.9 Ensure server-side encryption is set to ‘Encrypt with BYOK’ (Manual)

Level: L2

Perform the following to configure the OSS bucket to use SSE-KMS:
Using the management console:
1. Logon to OSS console.
2. In the bucket-list pane, click on the target OSS bucket
3. Click on Basic Setting in top middle of the console
4. Under the Server-side Encryption section, click on configure
5. Click on KMS and select an existing CMK from the KMS key Id drop-down menu
6. Click save

## 6.1 Ensure that RDS instance requires all incoming connections to use SSL (Automated)

Level: L1

Using the management console:
1. Logon to RDS Console.
2. Select the region where the target instance is located.
3. Click the ID of the target instance to enter the Basic Information page.
4. In the left-side navigation pane, click Data Security.
5. Click the SSL Encryption tab.
6. Click the switch next to Disabled in the SSL Encryption parameter.
7. In the Configure SSL dialog box, select the endpoint for which you want to enable
SSL encryption and then click OK.
8. Click Download CA Certificate to download an SSL certificate.
9. The downloaded SSL certificate is a package including the following files: p7b
file: is used to import the CA certificate on Windows OS. PEM file: is used to
import the CA certificate on other systems or for other applications. JKS file: is a
Java truststore certificate file used for importing CA certificate chains in Java
programs. The password is apsaradb.

## 6.2 Ensure that RDS Instances are not open to the world (Automated)

Level: L1

Using the management console:
1. Logon to RDS Console.
2. In the upper left corner, select the region where the target instance is located.
3. Locate the target instance and click its ID.
4. In the left-side navigation pane, click Data Security to visit the Security page.
5. On the Whitelist Settings tab page, follow below instructions based on
your scenario:
• To access the RDS instance from an ECS instance located within a VPC, click
Edit for the default VPC whitelist.
• To access the RDS instance from an ECS instance located within a classic
network, click Edit for the default Classic Network whitelist.
• To access the RDS instance from a server or computer located in a public
network, click Edit for the default Classic Network whitelist.
6. In the displayed Edit Whitelist dialog box, remove any 0.0.0.0 or /0 entries, and
only add the IP addresses that need to access the instance, and then click OK.
• If you add an IP address range, such as 10.10.10.0/24, any IP address in
10.10.10.X format can access the RDS instance.
• If you add multiple IP addresses or IP address ranges, separate them with a
comma (without spaces), for example, 192.168.0.1,172.16.213.9.
• You can click Add Internal IP Addresses of ECS Instance to display the IP
addresses of all the ECS instances under your Alibaba Cloud account and add to
the whitelist.

## 6.3 Ensure that 'Auditing' is set to 'On' for applicable database instances (Automated)

Level: L2

Using the management console:
1. Logon to RDS Console.
2. In the upper-left corner, select the region of the target instance.
3. Locate the target instance, and click the instance ID.
4. In the left-side navigation pane, select SQL Explorer.
5. Click Activate Now.
6. Specify the SQL log storage duration (for how long you want to keep the SQL
log), and click Activate.

## 6.4 Ensure that 'Auditing' Retention is 'greater than 6 months' (Automated)

Level: L1

Using the management console:
1. Logon to RDS Console.
2. In the upper-left corner, select the region of the target instance.
3. Locate the target instance, and click the instance ID.
4. In the left-side navigation pane, select SQL Explore.
5. Click Service Setting button on the top right corner.
6. In the service setting page, enable ‘Activate SQL Explore’, set the storage
duration as ‘6 months’ or longer.

## 6.5 Ensure that 'TDE' is set to 'Enabled' on for applicable database instance (Automated)

Level: L1

Using the management console:
1. Logon to RDS Console.
2. In the upper-left corner, select the region of the target instance.
3. Locate the target instance, and click the instance ID to enter the Basic
Information page.
4. In the left-side navigation pane, click Data Security to go to the Security
page.
5. Click the TDE tab.
6. On the TDE tab, find TDE Status and click the switch next to Disabled.
7. In the displayed dialog box, choose automatically generated key or custom key,
click Confirm.
• Encrypt a table
a. For RDS for MySQL, connect to the instance and run the following command to
encrypt tables.

```text
alter table <tablename> engine=innodb, block_format=encrypted
```

b. For RDS for SQL Server, click Configure TDE, select the databases to encrypt, add
them to the right, and click OK.
• Decrypt data
a. To decrypt a MySQL table encrypted by TDE, run the following command:

```text
alter table <tablename> engine=innodb, block_format=default
```

b. To decrypt a SQL Server table encrypted by TDE, click Configure TDE and move the
database to the left.

## 6.6 Ensure RDS instance TDE protector is encrypted with BYOK (Use your own key) (Automated)

Level: L2

Using the management console:
1. Logon to RDS Console.
2. In the upper-left corner, select the region of the target instance.
3. Locate the target instance, and click the instance ID to enter the Basic
Information page.
4. In the left-side navigation pane, click Data Security to go to the Security
page.
5. Click the TDE tab.
6. On the TDE tab, find TDE Status and click the switch next to Disabled.
7. In the displayed dialog box, choose custom key, click Confirm.

## 6.7 Ensure parameter 'log_connections' is set to 'ON' for PostgreSQL Database (Automated)

Level: L1

Using the management console:
1. Logon to RDS Console.
2. In the upper-left corner, select the region of the target instance.
3. Locate the target instance, and click the instance ID to enter the Basic
Information page.
4. In the left-side navigation pane, select Parameters.
5. Click the Edit icon of log_connection parameter next the Actual Value
column.
6. Enter On as the Actual Value and click Confirm.
7. Click Apply Changes.
8. In the message that appears, click Confirm.

## 6.8 Ensure server parameter 'log_disconnections' is set to 'ON' for PostgreSQL Database Server (Automated)

Level: L1

Using the management console:
1. Login to RDS Console.
2. In the upper-left corner, select the region of the target instance.
3. Locate the target instance, and click the instance ID to enter the Basic
Information page.
4. In the left-side navigation pane, select Parameters.
5. Click the Edit icon of log_disconnections parameter next the Actual
Value column.
6. Enter On as the Actual Value and click Confirm.
7. Click Apply Changes.
8. In the message that appears, click Confirm.

## 6.9 Ensure server parameter 'log_duration is set to 'ON' for PostgreSQL Database Server (Automated)

Level: L1

Using the management console:
1. Logon to RDS Console.
2. In the upper-left corner, select the region of the target instance.
3. Locate the target instance, and click the instance ID to enter the Basic
Information page.
4. In the left-side navigation pane, select Parameters.
5. Click the Edit icon of log_durantion parameter next the Actual Value
column.
6. Enter On as the Actual Value and click Confirm.
7. Click Apply Changes.
8. In the message that appears, click Confirm.

## 7.1 Ensure Log Service is set to ‘Enabled’ on Kubernetes Engine Clusters (Automated)

Level: L1

Using the management console:
1. Logon to ACK console
2. Click Create Kubernetes Cluster and set Enable Log Service to
Enabled when creating cluster

## 7.2 Ensure CloudMonitor is set to Enabled on Kubernetes Engine Clusters (Automated)

Level: L1

Using the management console:
1. Logon to ACK console
2. Click the Create Kubernetes Cluster button and set CloudMonitor
Agent to Enabled under creation options.

## 7.3 Ensure role-based access control (RBAC) authorization is Enabled on Kubernetes Engine Clusters (Automated)

Level: L1

Using the management console:
1. Logon to ACK console
2. Select the target RAM sub-account and configure the RBAC roles on specific
clusters or namespaces.

## 7.4 Ensure Cluster Check triggered at least once per week for Kubernetes Clusters (Automated)

Level: L1

Using the management console:
1. Logon to ACK console
2. Select the target cluster and open the More pop-menu for advance options on
cluster
3. Select Global Check and click the Start button to trigger the checking

## 7.5 Ensure Kubernetes web UI / Dashboard is not enabled (Automated)

Level: L1

Using the management console:
1. Logon to ACK console
2. Select the target cluster and select the kube-system namespace in the
Namespace pop-menu
3. Input dashboard in the deploy filter bar, make sure there is no result exist after
the filter, delete the dashboard deployment by selecting the Delete in More
pop-menu.

## 7.6 Ensure Basic Authentication is not enabled on Kubernetes Engine Clusters (Automated)

Level: L1

1. ssh into any master node in cluster
2. Make sure the basic-auth-file not exist in apiserver manifest with below
command:

```text
cat /etc/kubernetes/manifests/kube-apiserver.yaml | grep basic-auth-file
```

3. If you found basic-auth-file existing in apiserver manitfest, please override the
manifest file with new manifest content to not include the basic-auth-file and then
restart the apiserver, you need repeat the action on all of the master nodes

## 7.7 Ensure Network policy is enabled on Kubernetes Engine Clusters (Automated)

Level: L1

Only the Terway network plugin support the Network Policy feature, so please make
sure not choose Flannel as network plugin when creating cluster.
Using the management console:
1. Logon to ACK console
2. Click the Create Kubernetes Cluster button and select Terway in
Network Plugin option.

## 7.8 Ensure ENI multiple IP mode support for Kubernetes Cluster (Automated)

Level: L1

Only the Terway network plugin support the Network Policy feature, so please make
sure not choose Flannel as network plugin when creating cluster.
Using the management console:
1. Logon to ACK console
2. Click the Create Kubernetes Cluster button and select Terway in
Network Plugin option.

## 7.9 Ensure Kubernetes Cluster is created with Private cluster enabled (Automated)

Level: L1

Using the management console:
1. Logon to ACK console
2. Click the Create Kubernetes Cluster button and make sure Public
Access is not enabled.

## 8.1 Ensure that Security Center is Advanced or Enterprise Edition (Automated)

Level: L2

Using the management console:
1. Logon to Security Center Console.
2. Select Overview.
3. Click Upgrade.
4. Select Advanced or Enterprise Edition.
5. Finish order placement.

## 8.2 Ensure that all assets are installed with security agent (Automated)

Level: L2

Using the management console:
1. Logon to Security Center Console.
2. Select Settings.
3. Click Agent.
4. On Client to be installed tab, select all items on the list.
5. Click On-click installation to install the agent all asset.

## 8.3 Ensure that Automatic Quarantine is enabled (Manual)

Level: L2

Using the management console:
1. Logon to Security Center Console.
2. Select Settings.
3. Click General.
4. Enable Virus Blocking.

## 8.4 Ensure that Webshell detection is enabled on all web servers (Manual)

Level: L1

Using the management console:
1. Logon to Security Center Console.
2. Select Settings.
3. Click General.
4. Click Manage in Webshell Detection.
5. Add all web servers.

## 8.5 Ensure that notification is enabled on all high risk items (Automated)

Level: L1

Using the management console:
1. Logon to Security Center Console.
2. Select Settings.
3. Click Notification.
4. Enable all high-risk items on Notification setting.

## 8.6 Ensure that Config Assessment is granted with privilege (Manual)

Level: L1

Using the management console:
1. Logon to Security Center Console.
2. Select Config Assessment.
3. Click Authorize.

## 8.7 Ensure that scheduled vulnerability scan is enabled on all servers (Automated)

Level: L1

1. Login to Security Center Console.
2. Select Vulnerabilities.
3. Click Settings.
4. Apply all type of vulnerabilities.
5. Enable High and Medium vulnerabilities scan level.

## 8.8 Ensure that Asset Fingerprint automatically collects asset fingerprint data (Manual)

Level: L1

Using the management console:
1. Logon to Security Center Console
2. Select Investigation\> Asset Fingerprints
3. Click Setting and set the Refresh Frequencies
4. Set refresh frequency Automatic collection to Collected once a day
