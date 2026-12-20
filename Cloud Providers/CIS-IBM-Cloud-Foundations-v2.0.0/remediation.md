# Remediation steps - CIS IBM Cloud Foundations Benchmark v2.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Monitor account owner for frequent, unexpected, or unauthorized logins (Manual)

Level: L1

Complete the following steps to monitor how many times an account owner logs in to
the account:
First, you need to identify the email of the account owner.
1. In the Cloud UI, go to Manage, Access (IAM), then select Users.
2. Identify the users identified with administrator privileges.
3. Select the account owner. Then, click Details.
4. Copy the email address of the account owner.
Launch the Activity Tracker instance in Frankfurt. This is the instance where login
security events are collected in the account. In the Views section, select the
Everything view. Then, enter the following query in the search bar:

```text
(action login) AND initiator.name:<email address>
```

Replace with the account owner's email address. The view now reports all the login
actions that are reported for the account owner.
Next, you can define an alert on the view to get a notification when N number of events
are received within a 24 hour period. The value of N depends on how you operate your
cloud. You can start with a default value of 25 and increase or decrease depending on
the tasks that the account administrator can perform in the account.

## 1.2 Ensure API keys unused for 180 days are detected and optionally disabled (Manual)

Level: L1

On the Inactive Identities report under API keys tab, review and remove the API
keys no longer in use.
To delete inactive identities that are no longer in use for over 180 days, click the
Actions icon, Remove

## 1.3 Ensure API keys are rotated every 90 days (Manual)

Level: L1

Using Console:
To create new API key, complete the following steps:
1. Log in to IBM Cloud at https://cloud.ibm.com.
2. From the Menu bar, click Manage, Access (IAM), API keys.
3. Click Create an IBM Cloud API key.
To rotate an API key, replace an old API key anywhere it is used with the newly
created API key.
Delete an old API key:
1. Log in to IBM Cloud at https://cloud.ibm.com.
2. From the Menu bar, click Manage, Access (IAM), API keys.
3. Identify the API key you want to delete, and from the Actions menu, select
Delete.
You can also opt to use IBM Cloud Secrets Manager to auto-rotate keys -
https://www.ibm.com/products/secrets-manager

## 1.4 Restrict user API key creation and service ID creation in the account via IAM roles (Manual)

Level: L1

Using Console:
1. Log in to IBM Cloud at https://cloud.ibm.com.
2. Click Manage, Access (IAM).
3. Click Settings.
4. In the Account section of the Settings page, ensure that Restrict API key creation
and Restrict service ID creation are enabled.
5. Once enabled, only users with the correct IAM policies will be able to create user
API keys and service IDs.

## 1.5 Ensure no owner account API key exists (Manual)

Level: L1

To delete an API key, complete the following steps:
1. Login as the administrative user at cloud.ibm.com
2. In the console, go to Manage, Access (IAM)
3. Click on API keys
4. Identify the row of the API key that you want to delete and select Delete from the
Actions List of actions icon menu (found on the right hand side of the row).
5. Then, confirm the deletion by clicking Delete.
6. If you have scenarios where you need a higher level of access, then you should
setup a Trusted Profile with these privileges and use it with a less privileged
identity

## 1.6 Ensure multi-factor authentication (MFA) is enabled for all users in account (Manual)

Level: L1

Using Console:
1. Log in to IBM Cloud at https://cloud.ibm.com.
2. From the Menu bar, click Manage, Access (IAM).
3. Click Settings, Account login.
4. Click Edit for the Account login setting.
5. Select Non-federated users only, or All users depending on which type of
authentication you want to require.
6. Select the checkbox to confirm that you understand the impact of requiring MFA
for users in your account, if you select the non-federated users only option.
7. Click Update.

## 1.7 Ensure multi-factor authentication (MFA) is enabled for the account owner and all administrative users (Manual)

Level: L1

Using Console:
1. Log in to IBM Cloud at https://cloud.ibm.com.
2. From the Menu bar, click Manage, Access (IAM).
3. Click Settings, Account login.
4. Click Edit for the Account login setting.
5. Select Non-federated users only, or All users depending on which type of
authentication you want to require.
6. Select the checkbox to confirm that you understand the impact of requiring MFA
for users in your account, if you select the non-federated users only option.
7. Click Update.

## 1.8 Ensure multi-factor authentication (MFA) is enabled at the account level (Manual)

Level: L1

Using Console:
1. Log in to IBM Cloud at https://cloud.ibm.com.
2. From the Menu bar, click Manage, Access (IAM).
3. Click Settings, Account login.
4. Click Edit for the Account login setting.
5. Select Non-federated users only, or All users depending on which type of
authentication you want to require.
6. Select the checkbox to confirm that you understand the impact of requiring MFA
for users in your account, if you select the non-federated users only option.
7. Click Update.

## 1.9 Ensure contact email is valid (Manual)

Level: L1

Using Console:
1. Log in to IBM Cloud at https://cloud.ibm.com.
2. Click Avatar icon, Profile.
3. Click the Edit link in the Contact information section
4. Update your email to the correct email address.

## 1.10 Ensure contact phone number is valid (Manual)

Level: L1

Using Console:
1. Log in to IBM Cloud at https://cloud.ibm.com.
2. Click Avatar icon, Profile.
3. Click the Edit link in the Contact information section
4. Update your Primary and Alternate phone numbers.

## 1.11 Ensure Trusted Profiles are used in place of ServiceIDs wherever feasible (Manual)

Level: L1

To create new trusted profile, complete the following steps:
1. Log in to the IBM Cloud Console
2. Navigate to Manage, Access (IAM), Trusted profiles
3. Click Create and define the profile’s name, description, trusted entity type (such
as federated users or compute resources), and access conditions.

## 1.12 Ensure Context-Based Restrictions are implemented to enforce secure, conditional access to critical resources based on network location, IP range, or identity attributes (Manual)

Level: L1

To create new trusted profile, complete the following steps:
1. Log in to the IBM Cloud Console:
2. Navigate to Manage, Context-based restrictions, then select Network
zones from the left navigation menu.
3. click Create and define the network zone(s) you want to allow access from,
using allowed or denied IP addresses, subnets, or ranges, VPCs, and IBM Cloud
services.
4. Select Rules from the left navigation menu
5. Click Create and select the service, APIs, and resources you want the rule to
apply to, select the context including the zone you defined, and specify whether
to enable or report on this rule.

## 1.13 Ensure limitations on External Identity Interactions are Enabled (Manual)

Level: L1

1. Log in to the IBM Cloud Console
2. Go to Manage, IAM
3. Select Settings in the left-hand menu
4. Select the Resources tab
5. In the External identity interactions box, select Edit
6. When turning the setting on for the first time in an existing account, it is
recommended to enable the setting in Report-only mode for 30 days, then
monitor ICL logs for any calls made from other accounts. If valid cross-account
flows are found, they can be explicitly allowed by creating a trusted profile with
the appropriate access and allowing the identity in a different account to assume
the trusted profile in your account.
7. After remediating any desired cross-account interactions, set the value of the
setting to Limited.

## 1.14 Ensure IAM users with the same level of access are members of access groups and IAM policies are assigned only to access groups or Trusted Profiles (Manual)

Level: L1

Using Console:
Assign an access policy to an Access Group:
1. Log in to IBM Cloud at https://cloud.ibm.com.
2. From the Menu bar, click Manage, Access(IAM).
3. Click Access Groups or Trusted Profiles
4. Click an Access Group or Trusted Profile name, then click the Access tab
5. Click Assign access.
Add members to an Access Group or Trusted Profile:
1. Log in to IBM Cloud at https://cloud.ibm.com.
2. From the Menu bar, click Manage, Access(IAM).
3. Click Access Groups or Trusted Profiles.
4. Click an Access Group or Trusted Profile name.
5. Click Add.
Delete an access policy for a user:
1. Log in to IBM Cloud at https://cloud.ibm.com.
2. From the Menu bar, click Manage, Access(IAM).
3. Click Users.
4. Click on a user name.
5. Click the Access tab
6. Locate the row containing the access policy you wish to remove. Click the
actions icon corresponding to that row and click Remove.

## 1.15 Ensure a support access group has been created to manage incidents with IBM Support (Manual)

Level: L1

Using Console:
1. In the IBM Cloud console, go to Manage, Access (IAM), and then select Access
Groups.
2. Select Create Access Group.
3. Give the Access Group a descriptive name, for example, Support Center Viewers
or Support Center Admins.
4. Optionally, provide a brief description.
5. Click Create.
6. Once the Access Group is created, click on the Access Policies tab.
7. Click Assign Access.
8. Click on Account Management and select Support Center from the drop down
menu.
9. Select the Support Center role(s) that meet your use case. Descriptions are
provided for each role in the IAM UI.
10. Click add.
11. Click Assign.
12. Click on the Users tab.
13. Click Add users
14. Select users from the list and click Add to group.

## 1.16 Ensure Minimal Number of Users are Granted Administrative Privileges (Manual)

Level: L1

Using Console:
To remove excessive number of Users with Administrative privileges, follow the
following steps.
1. Log in to IBM Cloud at https://cloud.ibm.com.
2. From the Menu bar, click Manage, Access(IAM).
3. Click Users and select an User by clicking on the User name.
4. Click on the Access Policies tab.
5. View the access policies assigned to the User to verify if that User has
Administrator Role. assigned on all Platform Services or all IAM-enabled
services.
6. Review Access Groups and Trusted Profiles to determine which grant
Administrator privileges.
7. For Access Groups and Trusted Profiles that grant Administrator privileges,
review which users are members of the Access Groups or allowed to assume the
Trusted Profiles.
8. If there are users who have Administrator privileges but do not have a legitimate
need for them, remove the user’s access policy or remove the user from the
Access Group or Trusted. Profile. Alternatively you may remove the user from
the account.

## 1.17 Ensure Minimal Number of Service IDs are Granted Administrative Privileges (Manual)

Level: L1

Using Console:
To remove excessive number of Users with Administrative privileges, follow the
following steps.
1. Log in to IBM Cloud at https://cloud.ibm.com.
2. From the Menu bar, click Manage, Access(IAM).
3. Click Service IDs and select a Service ID by clicking on the Service ID name.
4. Click on the Access Policies tab.
5. View the access policies assigned to the Service IDUser to verify if that Service
ID has Administrator Role assigned on all IAM-Enabled services or all Platform
Service
6. Review Access Groups and Trusted Profiles to determine which grant
Administrator privileges.
7. For Access Groups and Trusted Profiles that grant Administrator privileges,
review which Service IDs are members of the Access Groups or allowed to
assume the Trusted Profiles.
8. If there are Service IDs that have Administrator privileges but do not have a
legitimate need for them, remove the Service ID’s access policy or remove the
Service ID from the Access Group or Trusted Profile. Alternatively you may
remove the Service ID from the account.

## 1.18 Ensure IAM Does Not Allow Public Access to Cloud Services (Manual)

Level: L1

Using Console:
To disable the Public Access Group:
1. Log in to IBM Cloud at https://cloud.ibm.com.
2. From the Menu bar, click Manage, Access (IAM).
3. Click Settings, Public Access.
4. Disable Public Access to disable the Public Access Group.
To keep the Public Access Group enabled and verify that no access policies exist:
1. Log in to IBM Cloud at https://cloud.ibm.com.
2. From the Menu bar, click Manage, Access (IAM).
3. Click Settings.
4. In the public access section of IAM Settings, observe the Public access group
setting.
5. If the Public access group setting is disabled, IAM is not providing public access.
6. If the Public access group setting is enabled, proceed to the Access groups page
by clicking Access Groups.
7. From the list of Access Groups, select Public Access by clicking on the Access
Group name.
8. Ensure that there are no access policies present in the list of access policies.
9. To delete an access policy, click on the action menu icon for the access policy
and click Remove.

## 1.19 Ensure Inactive User Accounts are Suspend (Manual)

Level: L1

Using Console:
1. Log in to IBM Cloud at https://cloud.ibm.com.
2. From the Menu bar, click Manage, Access (IAM).
3. To view a list of users in the account, click Users.
4. The user list will also show the status for each user in the account.
5. To suspend a user, click on a user name.
6. Under User details, select Suspended in the User status drop down.
7. Click Apply.

## 1.20 Enable audit logging for IBM Cloud Identity and Access Management (Manual)

Level: L1

You must create an instance of the IBM Cloud Activity Tracker with IBM Cloud Logs
service in the Frankfurt region to start tracking IAM events. Use a minimum of a 7-day
event search.
Using Console:
1. Log in to IBM Cloud at https://cloud.ibm.com.
2. Go to the Menu icon. Then, select Observability to access the Observability
dashboard.
3. Select Activity Tracker from the page navigation menu
4. Click Create instance to create an instance of IBM Cloud Activity Tracker
with IBM Cloud Logs.
5. In the Select a region drop down, choose Frankfurt.
6. Select a pricing plan, service name, resource group, and provide optional tags.
Choose a plan that offers a minimum of 7-day event search.
7. Click Create

## 2.1.1.1 Ensure Cloud Object Storage encryption is done with customer managed keys (Manual)

Level: L2

Using API/CLI:
Objects can be uploaded with your own key by using a PUT object request with key
specific headers.
Please refer to Server-Side Encryption with Customer-Provided Keys for additional
information.

## 2.1.1.2 Ensure Cloud Object Storage Encryption is set to On with BYOK (Manual)

Level: L2

You will not be able to add Key Protect as the key management service once data is
already written to a Cloud Object Storage bucket. In order to ensure that objects are
encrypted using Key Protect root keys you will need to create a new Cloud Object
Storage bucket, set it to use Key Protect key management service and then
upload/copy the existing objects to this new bucket.

## 2.1.1.3 Ensure Cloud Object Storage Encryption is set to On with KYOK (Manual)

Level: L2

You will not be able to add Hyper Protect Crypto Services as the key management
service once data is already written to a Cloud Object Storage bucket. In order to
ensure that objects are encrypted using Hyper Protect Crypto Services root keys you
will need to create a new Cloud Object Storage bucket, set it to use Hyper Protect
Crypto Services key management service and then upload/copy the existing objects to
this new bucket.

## 2.1.2 Ensure network access for Cloud Object Storage is restricted to specific IP range (Manual)

Level: L2

Follow the steps outlined to add an IP to the list of Authorized IPs in context restriction
rules.
Using Console
From the IBM Cloud console dashboard, you can restrict access to your content by
setting a context-based restriction.
Set a list of authorized IP addresses
1. Start by selecting Storage to view your resource list.
2. Next, select the service instance with the target bucket from within the Storage
menu. The Object Storage Console will be displayed.
3. Select the bucket to navigate to the bucket details interface.
4. Select Permissions from the navigation menu.
5. Select the Context-based restrictions tab.
6. Click on Create rule and follow the instructions here:
https://cloud.ibm.com/docs/account?topic=account-context-restrictions-
create&interface=ui
Note that all objects in this bucket are only accessible from those IP addresses.

## 2.1.3 Ensure network access for Cloud Object Storage is set to be exposed only on Private end-points (Manual)

Level: L1

Follow the steps outlined to add an IP/subnet to the list of Authorized IPs in bucket
context-based restriction policies.
Using Console:
From the IBM Cloud console dashboard, you can restrict access to your content by
setting a Context-based Restriction.
Set a list of authorized IP addresses
1. Start by selecting Storage to view your resource list.
2. Next, select the service instance with the target bucket from within the Storage
menu. The Object Storage Console will be displayed.
3. Select the bucket to navigate to the bucket details interface.
4. Select Permissions from the navigation menu.
5. Select the Context-based restrictions tab.
6. Click on Create rule and follow the instructions here:
https://cloud.ibm.com/docs/account?topic=account-context-restrictions-
create&interface=ui
Note that all objects in this bucket are only accessible from those IP addresses.

## 2.1.4 Ensure Cloud Object Storage bucket access is restricted by using IAM and S3 access control (Manual)

Level: L1

Granting Access to a COS Bucket using IAM
Using Console:
To create a new bucket-level policy:
1. Navigate to the Access IAM console from the Manage menu.
2. Select Users from the left navigation menu.
3. Select a user.
4. Select the Access Policies tab to view the user's existing policies, assign a
new policy, or edit an existing policy.
5. Click Assign access to create a new policy.
6. Choose Assign access to resources.
7. First, select Cloud Object Storage from the services menu.
8. Then, select the appropriate service instance. Enter bucket
in the Resource type field and the bucket name in the Resource ID field.
9. Select the wanted service access role. Selecting the lozenge with the number of
actions show the actions available to the role.
10. Click Assign
Using CLI:
From a terminal run the following command:

```text
ibmcloud iam user-policy-create <user-name> \
      --roles <role> \
      --service-name cloud-object-storage \
      --service-instance <resource-instance-id> \
      --resource-type bucket \
      --resource <bucket-name>
```

To list existing policies:

```text
ibmcloud iam user-policies <user-name>
```

To edit an existing policy:

```text
ibmcloud iam user-policy-update <user-name> <policy-id> \
      --roles <role> \
      --service-name cloud-object-storage \
      --service-instance <resource-instance-id> \
      --resource-type bucket \
      --resource <bucket-name>
```

The same set of accesses can be assigned to a service id as well. Please follow the
procedure documented in https://cloud.ibm.com/docs/cloud-object-storage?topic=cloud-
object-storage-iam-bucket-permissions#iam-service-id
Granting S3 ACLs to buckets
Grant the S3 ACLs via API or CLI. A Typical API call is shown:

```text
curl -X "PUT" "https://{endpoint}/{bucket-name}?acl" \
     -H "Authorization: Bearer {token}" \
     -H "x-amz-acl: <scope>"
```

## 2.1.5 Ensure Public (anonymous) Access to IBM Cloud Object Storage buckets is Disabled (Manual)

Level: L1

To disable public access for buckets, complete the following steps:
Using Console:
1. Log in to IBM Cloud at https://cloud.ibm.com.
2. From the Menu bar, click Manage, Access (IAM).
3. Click Access groups.
4. Click Public Access to see a list of all public access policies currently in use.
5. Find the policy that corresponds to the bucket that you want to return to enforced
access control.
6. From the list of actions, select Remove.
7. Confirm that you want to remove the policy.

## 2.2.1.1 Ensure IBM Cloud® Block Storage for Virtual Private Cloud is encrypted with BYOK (Manual)

Level: L2

You will not be able to add Key Protect as the key management service once data is
already written to a Cloud Block Storage Volume. In order to ensure that the data is
encrypted using Key Protect keys you will need to create a new Cloud Block Storage
volume, set it to use Key Protect key management service and then upload/copy the
existing data to this new volume.

## 2.2.1.2 Ensure IBM Cloud® Block Storage for Virtual Private Cloud is encrypted with KYOK (Manual)

Level: L2

You will not be able to add Hyper Protect Crypto Services as the key management
service once data is already written to a Cloud Block Storage Volumes. In order to
ensure that data is encrypted using Hyper Protect Crypto Services you will need to
create a new Cloud Block Storage volume, set it to use Hyper Protect Crypto Services
key management service and then upload/copy the existing data to this new volume.

## 2.2.2.1 Ensure IBM Cloud® File Storage for Virtual Private Cloud is encrypted with provider managed keys (Manual)

Level: L1

You will not be able to change the encryption option once data is already written to a
File Share. In order to change your encryption setting you will need to create a new File
Share, set it to use your desired encryption setting and then upload/copy the existing
data to this new share.

## 2.2.2.2 Ensure IBM Cloud® File Storage for Virtual Private Cloud is encrypted with BYOK (Manual)

Level: L2

You will not be able to add Key Protect as the key management service once data is
already written to a File Share. In order to ensure that the data is encrypted using Key
Protect keys you will need to create a new File Share, set it to use Key Protect key
management service and then upload/copy the existing data to this new volume.

## 2.2.2.3 Ensure IBM Cloud® File Storage for Virtual Private Cloud is encrypted with KYOK (Manual)

Level: L2

You will not be able to add Hyper Protect Crypto Services as the key management
service once data is already written to a file share. In order to ensure that data is
encrypted using Hyper Protect Crypto Services you will need to create a new file share,
set it to use Hyper Protect Crypto Services key management service and then
upload/copy the existing data to this new volume.

## 2.2.3 Ensure boot volumes are encrypted with Customer managed keys (Manual)

Level: L2

You will not be able to change encryption option once data is already written to a Cloud
Block Storage Volume. In order to ensure that data is encrypted using customer
managed keys you will need to create a new Cloud Block Storage volume, set it to use
either Key Protect or Hyper Protect key management service and then upload/copy the
existing objects to this new volume.

## 2.2.4 Ensure secondary volumes are encrypted with customer managed keys (Manual)

Level: L2

You will not be able to change encryption option once data is already written to a Cloud
Block Storage Volume. In order to ensure that data is encrypted using customer
managed keys you will need to create a new Cloud Block Storage volume, set it to use
either Key Protect or Hyper Protect key management service and then upload/copy the
existing data to this new volume.

## 2.2.5 Ensure unattached volumes are encrypted with customer managed keys (Manual)

Level: L2

You will not be able to change encryption option once data is already written to a Cloud
Block Storage Volume. In order to ensure that data is encrypted using customer
managed keys you will need to create a new Cloud Block Storage volume, set it to use
either Key Protect or Hyper Protect key management service and then upload/copy the
existing data to this new volume.

## 3.1 Ensure auditing is configured in the IBM Cloud account (Manual)

Level: L1

1. If a route is not configured within IBM Cloud® Activity Tracker Event Routing for
each of the locations where you operate in IBM Cloud (including global), you
must create or update a route.
To create a route, choose any of the following options:
o Creating a route using the CONSOLE.
o Creating a route using the CLI.
o Creating a route using the API.
2. If a target is not configured within IBM Cloud® Activity Tracker Event Routing for
each of the locations where you which to receive your audit events, you must
create or update a target.
To create a target, choose any of the following options:
o Creating a IBM Cloud Logs target using the CONSOLE.
o Creating a IBM Cloud Logs target using the CLI.
o Creating a IBM Cloud Logs target using the API.
3. If any of the targets have a status or write status of ERROR, you must update the
configured target to resolve the authentication issue with the destination.
To update a target, choose any of the following options:
o Updating a IBM Cloud Logs target using the CONSOLE.
o Updating a IBM Cloud Logs target using the CLI.
o Updating a IBM Cloud Logs target using the API.

## 3.2 Ensure data retention for audit events (Manual)

Level: L2

1. If the Cloud Logs instance cannot connect to the Cloud Object Storage bucket,
you must define a service to service (S2S) authorization between IBM Cloud
Logs and IBM Cloud Object Storage to allow IBM Cloud Logs to read and write
data into the data bucket. For more information, see Creating a S2S
authorization to grant access to a bucket.
2. If no Data Bucket is defined, you must define the Data Bucket within Cloud Logs
as follows:
a. Log in to IBM Cloud at https://cloud.ibm.com.
b. From the Menu bar, select Observability.
c. Select Logging, Instances. You might need to click the Cloud Logs tab to
see your IBM Cloud Logs instances.
d. Select the instance to which you want to configure a data bucket.
e. In the Storage section, click edit.
f. In the Logs data section, configure the Bucket CRN, and the Bucket endpoint.
• Select Insert CRN from search to get the list of buckets in your account.
You can choose a CRN from the list.
• Select View endpoints in docs to find the endpoints per location. Choose
the endpoint based on your bucket configuration.
g. Click Save to save the configuration.
3. If no Metrics Bucket is defined, you must define the Data Bucket within Cloud
Logs as follows:
a. Log in to IBM Cloud at https://cloud.ibm.com.
b. From the Menu bar, select Observability.
c. Select Logging, Instances. You might need to click the Cloud Logs tab to
see your IBM Cloud Logs instances.
d. Select the instance to which you want to configure a metrics bucket.
e. In the Storage section, click edit.
f. In the Events to metrics data section, configure the Bucket CRN, and the
Bucket endpoint.
• Select Insert CRN from search to get the list of buckets in your account.
You can choose a CRN from the list.
• Select View endpoints in docs to find the endpoints per location. Choose
the endpoint based on your bucket configuration.
g. Click Save to save the configuration.
4. If you cannot find an instance of IBM Cloud Object Storage (COS) in your
account, provision one.
5. If you have a bucket that does not have full control over the data encryption keys,
configure one of the supported options. IBM® Cloud Object Storage provides
several options to encrypt your data.
6. If you have a bucket that does not have an expiration rule to automatically delete
objects, configure one for the bucket based on your compliance and
organizational requirements. The minimum expiration must be 365 days. For
more information, see Delete stale data with expiration rules.
7. If you have a bucket that does not have an archive policy to store long-term data
that is rarely accessed, configure one for the bucket based on your compliance
and organizational requirements. For more information, see Archive cold data
with transition rules.
8. If you have a bucket that does not have Activity Tracker events enabled so that
you can monitor any interaction of users and services with the bucket, enable
Activity Tracker events for the bucket.
9. If you have a bucket that does not enable monitoring with IBM Cloud Monitoring
with Sysdig, configure the bucket.
10. If you want to create a bucket, see create and configure a bucket.
o Configure one of the supported options to add additional encryption
capabilities. For more information, see IBM® Cloud Object Storage
provides several options to encrypt your data.
o Configure an expiration rule to automatically delete objects. Configure a
rule for the bucket based on your compliance and organizational
requirements. The minimum expiration must be 365 days. For more
information, see Delete stale data with expiration rules.
o Configure an archive policy to store long-term data that is rarely accessed.
Configure a policy for the bucket based on your compliance and
organizational requirements. For more information, see Archive cold data
with transition rules.
o Enable Activity Tracker events on the bucket so that you can monitor any
interaction of users and services with the bucket. For more information,
see enable Activity Tracker events for the bucket.
o Enable monitoring for the bucket.
o Define a service to service (S2S) authorization between IBM Cloud Logs
and IBM Cloud Object Storage to allow IBM Cloud Logs to read and write
data into the data bucket. For more information, see Creating a S2S
authorization to grant access to a bucket.

## 3.3 Ensure that events are collected and processed to identify anomalies or abnormal events (Manual)

Level: L1

UI instructions that you can use to create custom views when one or more are missing
in the account:
1. Log in to your IBM Cloud account at https://cloud.ibm.com.
2. Go to the Menu icon. Then, select Observability to access the
Observability dashboard.
3. Click Logging. By default Instances are displayed.
4. Click the Cloud Logs tab.
5. The list of instances that are available on IBM Cloud is displayed.
If the instances are not displayed, click Instances, Cloud Logs to display the
list of logging instances.
6. Click Open dashboard for your selected instance.
7. In the left navigation, click the Explore logs icon, Logs.
8. The last view you had opened will be displayed. If no view was previously open,
all views will be displayed.
9. Select the fields to be included in the view. By default you can select
Applications, Subsystems, and log Severities.
10. (Optional) Add additional filters click + Add Filter and select and configure
additional field and filter values.
11. Select if you want you view to only include Priority Logs (those in the Priority
insights pipeline) or All Logs, that is, logs that are stored in IBM Cloud Object
Storage. Logs in IBM Cloud Object Storage includes logs collected through all
the data pipelines.
12. (Optional) Add a Lucene or DataPrime query to further filter your data.
13. Specify the time interval for the view, for example Last 2 Days.
14. Save your view by clicking the three dots ...
a. Enter a name for your view.
b. If you want to save the query and filter values you configured, check Save query
and filters.
c. If you want your view to be the default view, check Set as default view. This sets
the view as the default for you as the user. It does not set the view as the default view
for the entire account.
d. Set the privacy of your view. Private views can only be seen by you. You can set a
view as Private or Shared.
15. If you are missing views to monitor events from core IBM Cloud core platform
services, such as IAM, create custom views for each of the following services.
Use the search criteria provided.
o Check that each view displays events with actions listed in the Events that
are generated section.
o Check the description of each view and ensure that it is clear and reflects
the type of events that are available through the view.
o Name your view according to your organization’s naming convention.
Service to check: IAM Identity

```text
Query: *_platform:iam-identity*
Events that are generated: [Events that are generated when a user or app logs in to the IBM Cloud](https://cloud.ibm.com/docs/account?topic=account-
at_events_iam#at_events_iam_login)
```

Service to check: IAM Access Management (IAM AM)

```text
Query: *_platform:iam-am*
Events that are generated: [Events that are generated when you manage IAM policies](https://cloud.ibm.com/docs/account?topic=account-
at_events_iam#at_events_iam_policies)
```

Service to check: IAM Groups

```text
Query: *_platform:iam-groups*
Events that are generated: [Events that are generated when you manage access groups](https://cloud.ibm.com/docs/account?topic=account-
at_events_iam#at_events_iam_access)
```

16. If you are missing views to monitor events from enabled IBM Cloud services,
create custom views for each one of them.
o Use the following search query to filter data in the custom view:

```text
_platform:<Service Name>
```

o Add a description to each view.
o Name your view according to your organization’s naming convention.
To see the list of available services, see Cloud services.
17. If views are not organized and grouped by folder, create as many folders as you
want, and assign views.
1. In the Cloud Logs web UI, select All Views.
2. To create a new folder, click the folder icon. Enter a folder name, and click
Create.
3. Move views to folders by dragging them to the folder.
18. If you are missing views to monitor events from enabled IBM Cloud services that
report failures, create custom views for each one of them.
Use the following search query to filter data in the custom view:

```text
_platform:<Service Name> AND outcome:failure
```

Add a description to each view.
Name your view according to your organization’s naming convention.
To see the list of available services, see Cloud services.
19. If you are missing views to monitor events that report high level of threat actions
in your account, create custom views for each one of them.
Use the following search query to filter data in the custom view:

```text
_platform:<Service Name> AND severity:critical
```

Add a description to each view.
Name your view according to your organization’s naming convention.
To see the list of available services, see Cloud services.
20. If you are missing views to monitor events that report actions that modify the
state of resources in your account, create custom views for each one of them.
Use the following search query to filter data in the custom view:

```text
_platform:<Service Name> AND severity:warning
```

Add a description to each view.
Name your view according to your organization’s naming convention.
To see the list of available services, see Cloud services.
21. If you are missing views to monitor events that report unauthorized or forbidden
permissions in your account, create custom views for each one of them.
Use the following search query to filter data in the custom view that reports
unauthorized access to run the action due to lack of permissions (RC 401):

```text
reason.reasonCode:401
```

Use the following search query to filter data in the custom view that reports
forbidden access to run the action due to missing credentials (RC 403):

```text
reason.reasonCode:403
```

Add a description to each view.
Name your view according to your organization’s naming convention.
22. If you are missing views to monitor events that report user management actions
in your account, create custom views for each one of them.
Use the following search query to filter data in the custom view that report user
management actions in the account:

```text
(_platform:BSS AND action:user-management)
```

Use the following search query to filter data in the custom view to report user
management and related IAM actions in your account:

```text
-(_platform:iam-identity AND (action login)) AND  (_platform:iam OR (_platform:BSS AND action:user-management))
```

Add a description to each view.
Name your view according to your organization’s naming convention.
23. If you are missing views to monitor events that report successful logins in your
account, create a custom view.
Use the following search query to filter data in the custom view:

```text
_platform:iam-identity AND (action login)
```

Add a description to the view.
Name your view according to your organization’s naming convention.

## 3.4 Ensure alerts are defined on custom views to notify of unauthorized requests, critical account actions, and high-impact operations in your account (Manual)

Level: L2

UI instructions that you can use to create alerts on custom views:
1. Log in to IBM Cloud at https://cloud.ibm.com.
2. Go to the Menu icon. Then, select Observability to access the
Observability dashboard.
3. Click Logging. By default Instances are displayed.
4. Click the Cloud Logs tab.
5. The list of instances that are available on IBM Cloud is displayed. If the instances
are not displayed, click Instances, Cloud Logs to display the list of logging
instances.
6. Click Open dashboard for your selected instance.
7. Configure alerts for any missing alerts.
UI Instructions that you can use to create missing outbound integration to
connect IBM Cloud Logs with IBM Cloud Event Notifications:
1. Log in to IBM Cloud at https://cloud.ibm.com.
2. In the console, click the Navigation Menu icon, Resource list.
3. Select your instance of IBM Cloud Logs.
4. In the IBM Cloud Logs navigation, click the Integrations icon, Outbound
integrations.
5. In the outbound integrations section, find Event Notifications and click Add.
6. On the Integrations page, click Add new.
7. If an IAM authorization between IBM Cloud Logs and Event Notifications doesn't
exist in your account, you must configure one by clicking IAM Authorizations.
Follow the prompts to grant access between the services. For more information,
see Creating a S2S authorization to work with the IBM Cloud Event Notifications
service.
8. Enter a name for the integration.
9. Select the Event Notifications service instance that you want to connect to your
IBM Cloud Logs instance.
10. Select the Endpoint Type as public or private. For more information, see
Service endpoints for Event Notifications
11. To confirm the connection, click Save.

## 3.5 Ensure the account owner can login only from a list of authorized countries/IP ranges (Manual)

Level: L1

Complete the following steps to monitor the locations from which the account owner
logs in to the account:
First, you need to identify the email of the account owner.
1. In the Cloud UI, go to Manage, Access (IAM), then select Users.
2. Identify the user that has the tag owner.
3. Select the account owner. Then, click Details.
4. Copy the email address of the account owner and the list of authorized IP
addresses.
5. Launch the IBM Cloud Logs instance in the region where Frankfurt and global
events are routed. This is the instance where login security events are collected
in the account.
6. Create an alert based on any deviations where the Account Owner logs in from
an unauthorized IP address. For example, use the following query: (action
login) AND initiator.name:\<email address\> AND -
initiator.host.address:(\<list of IP addresses\>). Replace with the
account owner's email address. Replace \<list of IP addresses\> with the list of IP
addresses that are separated by OR, for example, (xxx.xxx.xxx.xxx OR
xxx.xxx.xxx.xxx) and configured for the account owner.
Complete the following steps to monitor for context-based restriction violations that are
not being enforced:
First, you need to identify the email of the account owner.
1. In the Cloud UI, go to Manage, Access (IAM), then select Users.
2. Identify the user that has the tag owner.
3. Select the account owner. Then, click Details.
4. Copy the email address of the account owner and the list of authorized IP
addresses.
5. Launch the IBM Cloud Logs instance in the region where Frankfurt and global
events are routed. This is the instance where login security events are collected
in the account.
6. Create an alert that monitors for any context-based restriction deviations where
the Account Owner's email is identified in an event for a context-based restriction
that is not being enforced but would have resulted in a deny.
• Use the query field to narrow the results to report-only context-based restrictions
events. Search for action:context-based-restrictions.policy.eval
responseData.isEnforced:==false responseData.decision:Deny.
• isEnforced:==false indicates that the rule is in report-only mode.
• responseData.decision:Deny indicates that, if you enable the rule, this access
request is blocked.

## 3.6 Ensure Activity Tracker data is encrypted at rest (Manual)

Level: L1

If you have Cloud Object Storage buckets in use that do not meet your enterprise or
industry encryption compliance requirements, use one of these options to implement the
necessary encryption settings:
A. Implement Server-Side Encryption with Customer-Provided Keys (SSE-C)
B. Implement Server-Side Encryption with IBM Key Protect (SSE-KP)
C. Implement Server-Side Encryption with Hyper Protect Crypto Services

## 4.1 Ensure IBM Cloud Databases disk encryption is enabled with customer managed keys (Manual)

Level: L1

There is no zero-downtime remediation procedure . Customer must restore a backup
with a new encryption key or create a net new database instance with Bring Your Own
Key enabled.
To restore a backup with a new encryption key:
1. Ensure you have the Viewer Privileges on the IBM Cloud Databases deployment
to read a backup file and X privileges on IBM Cloud platform to create a resource
2. Ensure you have service to service authorization set up between IBM Cloud
Databases and IBM Key Protect, directions for granting this access can be found
here
3. Be sure to replace SERVICE_INSTANCE_NAME and KEY PROTECT KEY CRN
with a new service instance name and your desired Key Protect key CRN
respectively before running this command. For more information, please view our
documentation.

```text
ibmcloud resource service-instance-create SERVICE_INSTANCE_NAME databases-for-postgresql standard us-south -p '{"backup_id":"xyz-inital-backup","disk_encryption_key_crn":"DISK_ENCRYPTION_KEY_CRN"}'
```

4. This will create a new database instance from backup with the requested
customer managed encryption key.

## 4.2 Ensure network access to IBM Cloud Databases service is set to be exposed on “Private end points only” (Manual)

Level: L1

Using Console:
1. Log on to your IBM Cloud account
2. Go to the Menu icon, Resource List to access your list of account resources
3. Click the Database service you are interested in to open the service dashboard.
4. Ensure you are on the Manage page in the left pane.
5. Click the Settings tab in the middle of the page and scroll down to Service
endpoints
6. Select Private endpoint toggle to be turned on and Public endpoint to be
turned off.
7. Click Update Endpoints
Using CLI:
You can use the ibmcloud resource service-instance-update command in the CLI,
specifying the endpoint with the --service-endpoints flag. This can be done online with
no downtime

```text
ibmcloud resource service-instance-update <service-name> --service-endpoints <endpoint-type>
```

Changing the type of endpoints available on your deployment does not cause any
downtime from a database perspective. However, if you disable an endpoint that is
being used by you or your applications, those connections are dropped.
From the API:
You can use the Resource Controller API, with a PATCH request to the
/resource_instances/{id} endpoint.
Figure out more detail here, should be copy and paste for every service

## 4.3 Ensure incoming connections are limited to allowed sources (Manual)

Level: L1

Configure restrictions using the following procedure:
Using Console:
1. Log on to your IBM Cloud account
2. On the top bar, click on Manage and then on Context-Based Restrictions
3. On the left, click on Network zones and then on the Create button.
4. Give the rule a name and fill out the other details as appropriate. Complete
creation.
5. On the left, click on Network rules and then on the Create button
6. Select the appropriate database resource, such as Databases for
PostgreSQL. Click on next.
7. When asked for APIs to protect, deselect All and select Data Plane instead.
Click on next.
8. Under Resources, select Specific resources, and then in the dropdown, select
instance
9. Click on Select a value, and you can choose a database to match. Click on
review and then on continue.
10. Select the check mark for the zone that you want to give access to (the one
created at the start of the process), then click on the Add button. You will see it
on the right side. Click on continue.
11. Give it a descriptive name, and then click on Create.
Using CLI:
1. Create a zone for IP 192.0.2.2

```text
ibmcloud cbr zone-create --addresses=192.0.2.2 --name=my_zone
```

2. Note the ID of the zone from the response, or from the zones list

```text
ibmcloud cbr zones
```

3. Create the rule that only allows the defined zone to connect to our PostgreSQL
database

```text
ibmcloud cbr rule-create --enforcement-mode enabled --context-attributes networkZoneId=ac31d7c9911cd0b98bb77490b2254258  --service-name databases-for-postgresql --service-instance 8e4ce809-5edd-47c0-b4cd-8737f030f29d --api-types crn:v1:bluemix:public:context-based-restrictions::::api-type:data-plane --description my_cbr_rule
```

4. Examine the list of rules.

```text
ibmcloud cbr rules
```

Note that the direct “Using IP Allowlists on your Deployment” mechanism, as described
in https://cloud.ibm.com/docs/cloud-databases?topic=cloud-databases-
allowlisting&interface=ui, has been deprecated in favor of CBR.

## 5.1 Ensure IBM Cloudant encryption is enabled with customer managed keys (Manual)

Level: L2

The process to remediate a configuration where there is no use of a customer-managed
encryption is as follows:
1. Provision a new Cloudant Dedicated Hardware plan instance using a customer-
managed key as shown in details above.
2. Create new Cloudant instance(s) on the Dedicated Hardware plan instance that
is using a customer-managed key as needed.
3. Replicate data over from the Cloudant instances not using a customer-managed
key to the instances on the Dedicaed Hardware environment using the customer-
managed key. This process requires use of the Cloudant replication feature as
shown in the Cloudant documentation.
4. Delete any Cloudant instances on environments that do not use customer-
managed keys once the replication is complete.

## 6.1.1 Enable TLS 1.2 at minimum for all inbound traffic on IBM Cloud Internet Services Proxy (Manual)

Level: L1

IBM Cloud Console
1. Log in to IBM Cloud at https://cloud.ibm.com.
2. Click Menu icon -- Resource list
3. Select the Cloud Internet Service Instance that needs to be remediated from the
domains drop down.
4. Choose the Security section from the left panel.
5. Click on the TLS tab in the Security panel.
6. Change the TLS version on Traffic Encryption - Minimum TLS Version to TLS
1.2(default)
IBM Cloud CLI
1. Set min_tls_version to 1.2

```text
     ibmcloud cis tls-settings-update  <DOMAIN_ID> -i <Instance-Name> --min-tls-version 1.2
```

## 6.1.2 Ensure Web application firewall is ENABLED in IBM Cloud Internet Services (CIS) (Manual)

Level: L1

The Web Application Firewall can be enabled in Cloud Internet Services using the
following procedure
Using Console
1. Login to the IBM Cloud at https://cloud.ibm.com
2. Click Menu icon, Resource list
3. Select the Cloud Internet Service Instance
4. Select the domain that needs to be audited from the domains drop down
5. Choose the Security section from the left panel.
6. Click on the WAF tab in the Security panel.
7. Deploy the following WAF managed rulesets by clicking the Deploy button next
to them
o CIS Managed Ruleset
o CIS OWASP Core Ruleset
8. After rulesets are deployed or if they are already deployed, make sure they are
enabled by clicking on the toggle under the Status column.
Note: For WAF to be inline of the request flow, the DNS records or global load
balancers need to have proxies enabled. Only when the records are proxied, the
traffic will flow through the Cloud Internet Services reverse proxy and will get
inspected.

## 6.1.3 Ensure DDoS protection is Active on IBM Cloud Internet Services (Manual)

Level: L1

The different types of mechanisms to set if DDoS is enabled are as follows:
Using Console:
1. Log in to IBM Cloud at https://cloud.ibm.com.
2. Click Menu icon, Resource list
3. Select the Cloud Internet Service Instance
4. Click on Reliability on the Left Navigation panel.
5. Click on the Global Load Balancers tab.
6. Change the toggle for the Proxied column to green.
7. Click on the DNS tab.
8. Change the toggle for Proxy column for the relevant DNS records to green.
Using CLI:
1. Run the following ibmcloud cli commands to set the value of the proxied
property to true
• Global Load Balancer

```text
ibmcloud cis glb-update <DNS Domain Id> <DNS GLB ID> --json '{
        "name": "tt.advanced-cert-test.batflare.com",
        "fallback_pool": "9f3fa92d0c7c59d96b179450aff0fc8e",
        "default_pools": ["9f3fa92d0c7c59d96b179450aff0fc8e"],
        "proxied": true
}'
Updating GLB '8d9b09da038741ca319fa3ec0262bb19' in domain '681c5cf97f44e5da2f66924f5a4db5b2' for service instance 'WAF Epoch June 12th' ...
OK
ID                            8d9b09da038741ca319fa3ec0262bb19
Name                          tt.advanced-cert-test.batflare.com
Created On                    0001-01-01 00:00:00 +0000 UTC
Modified On                   2025-08-19 18:58:47.038104 +0000 UTC Description
Proxied                       true
TTL                           30
Fallback Pool                 9f3fa92d0c7c59d96b179450aff0fc8e
Default Pools                 9f3fa92d0c7c59d96b179450aff0fc8e
Region Pools
Session Affinity              none
Session Affinity TTL          0
Session Affinity Attributes
    Samesite                  Auto
    Secure                    Auto
    Drain Duration            0
Steering Policy               off
Available Pools               0/1
```

• DNS Records

```text
ibmcloud cis dns-record-update <DOMAIN_ID> <DNS_RECORD_ID> --proxied true Updating DNS Record '98d434c268fd613ac28937176a8b86b5' in domain '681c5cf97f44e5da2f66924f5a4db5b2' for service instance 'WAF Epoch June 12th' ...
OK
ID            98d434c268fd613ac28937176a8b86b5
Created On    2024-12-13 23:37:25.43331 +0000 UTC
Modified On   2024-12-13 23:37:35.834688 +0000 UTC
Name          advanced-cert-test.batflare.com
Type          A
Content       1.2.3.4
Domain ID
Domain Name
Proxied       true
TTL           1
```

## 6.2.1 Ensure no VPC access control lists allow ingress from 0.0.0.0/0 to port 22 (Manual)

Level: L1

Using Console:
1. Login to the IBM Cloud Portal at https://cloud.ibm.com.
2. Select the Navigation Menu, then click Infrastructure, Network, Access
control lists.
3. For the ACL that need to be remediated, perform the following:
a. Select the access control list name.
b. Identify the Inbound rule to be removed.
c. Using the Options icon, select Delete.

## 6.2.2 Ensure the default security group of every VPC restricts all traffic (Manual)

Level: L1

Using Console:
1. Login to the IBM Cloud Portal at https://cloud.ibm.com.
2. At the Menu icon, select VPC Infrastructure, VPC Layout, Security Groups.
3. For the default security group, perform the following:
a. Identify the Inbound rule.
b. Update the rule to only allow the required traffic flow.

## 6.2.3 Ensure no VPC security groups allow ingress from 0.0.0.0/0 to port 3389 (Manual)

Level: L1

Using Console:
1. Login to the IBM Cloud Portal at https://cloud.ibm.com.
2. At the Menu icon, select Infrastructure, Network, Security Groups.
3. For each security group, perform the following:
a. Select the access control list name.
b. Identify the Inbound rule to be removed.
c. Using the Options icon, select Delete.

## 6.2.4 Ensure no VPC security groups allow ingress from 0.0.0.0/0 to port 22 (Manual)

Level: L1

Using Console:
1. Login to the IBM Cloud Portal at https://cloud.ibm.com.
2. At the Menu icon, select Infrastructure, Network, Security Groups.
3. For each security group, perform the following:
a. Select the security group name.
b. Identify the Inbound rule to be removed.
c. Using the Options icon, select Delete.

## 6.2.5 Ensure no VPC access control lists allow ingress from 0.0.0.0/0 to port 3389 (Manual)

Level: L1

1. Login to the IBM Cloud Portal at https://cloud.ibm.com.
2. At the Menu icon, select Infrastructure, Network, Access Control Lists.
3. For the ACL that need to be remediated, perform the following:
a. Select the access control list name.
b. Identify the Inbound rule to be removed.
c. Using the Options icon, select Delete.

## 7.1.1 Ensure data in Kubernetes secrets is encrypted using a Key Management Service (KMS) provider (Manual)

Level: L2

Using Console:
The following remediation steps assume you are not using cross account KMS
encryption.
1. Create a KMS instance and root key.
2. Log in to the IBM Cloud console.
3. To view a list of your resources, go to Menu, Containers, Clusters.
4. From the Clusters page, select your cluster.
5. In the Cluster details section, under Cluster encryption click Enable. If you
already enabled the KMS provider, click Update.
6. Select the Root key that you want to use for the encryption, by KMS instance or
Root key CRN.
7. Click Enable (or Update).
8. Verify that the KMS enablement process is finished. The process is finished
when that the Master Status is Ready and Key management service is
enabled.
9. After the KMS provider is enabled in the cluster, all cluster secrets are
automatically encrypted.
Using Command Line:
The following remediation steps assume you are not using cross account KMS
encryption.
1. Create a KMS instance and root key.
2. Obtain the ID of the KMS instance that you previously created.

```text
ibmcloud ks kms instance ls
```

3. Get the ID of the root key that you previously created.

```text
ibmcloud ks kms crk ls --instance-id <KMS_instance_ID>
```

4. Enable the KMS provider to encrypt secrets in your cluster. Complete the options
with the information that you previously retrieved. The KMS provider's private
cloud service endpoint is used by default to download the encryption keys. To
use the public cloud service endpoint instead, include the --public-endpoint
option. The enablement process can take some time to complete.

```text
ibmcloud ks kms enable -c <cluster_name_or_ID> --instance-id <kms_instance_ID> --crk <root_key_ID> [--public-endpoint]
```

5. Verify that the KMS enablement process is finished. The process is finished
when that the Master Status is Ready and Key management service is
enabled.
6. After the KMS provider is enabled in the cluster, all cluster secrets are
automatically encrypted.

## 7.1.2 Ensure TLS 1.2+ for all inbound traffic at IBM Cloud Kubernetes Service Ingress (Automated)

Level: L1

1. Edit the configuration file for the ibm-k8s-controller-config ConfigMap
resource by running the following command:

```text
kubectl edit cm ibm-k8s-controller-config -n kube-system
```

2. In the data section, remove the ssl-protocols key, or ensure it is set to ssl-
protocols: "TLSv1.2 TLSv1.3".
3. In the data section, add ssl-redirect: "true".

```text
apiVersion: v1
data:
 ssl-protocols: "TLSv1.2 TLSv1.3"
 ssl-redirect: “true”
kind: ConfigMap
metadata:
 name: ibm-k8s-controller-config
 namespace: kube-system
```

4. Edit the configuration for your Ingress resource by running the following
command:

```text
kubectl edit ingress <my_ingress> -n <my_namespace>
```

5. In the annotations section, add nginx.ingress.kubernetes.io/ssl-
redirect: "true".

```text
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata:
 name: myingress
 annotations:
    nginx.ingress.kubernetes.io/ssl-redirect: "true"
spec:
 tls:
 - hosts:
   - myhost
   secretName: mytlssecret
 rules:
 - host: myhost
    http:
      paths:
      - backend:
          service:
            name: myservice
            port:
              number: 8080
        path: /
```

## 7.1.3 Ensure IBM Cloud Kubernetes Service worker nodes are updated to the latest version to ensure patching of vulnerabilities (Automated)

Level: L1

Using Console:
1. Complete the prerequisite steps for VPC worker nodes.
2. Log in to the IBM Cloud console.
3. Optional: Add capacity to your cluster by resizing the worker pool. The pods on
the worker node can be rescheduled and continue running on the added worker
nodes during the update.
4. To view a list of your clusters, go to Menu, Containers, Clusters.
5. From the clusters page, select your cluster.
6. Select the Worker Nodes tab.
7. Select the checkbox for each worker node that you want to update. An action bar
is displayed over the table header row.
8. From the action bar, click Update.
Using Command Line:
1. Complete the prerequisite steps for VPC worker nodes.
2. Optional: Add capacity to your cluster by resizing the worker pool. The pods on
the worker node can be rescheduled and continue running on the added worker
nodes during the update.
3. List the worker nodes in your cluster and note the note the details of the worker
node that you want to update.

```text
ibmcloud ks worker ls --cluster <cluster_name_or_ID>
```

4. Replace the worker node to update the worker node to the latest patch version at
the same major.minor version (such as from 1.31.8_1530 to 1.31.9_1533)..

```text
ibmcloud ks worker replace --cluster <cluster_name_or_ID> --worker <worker_node_ID>
```

Using the --update option will update the VPC worker node to the same major.minor
version as the master (such as from 1.31 to 1.32).

```text
ibmcloud ks worker replace --cluster <cluster_name_or_ID> --worker <worker_node_ID> --update
```

5. Repeat these steps for each worker node that you want to update.
6. Optional: After the replaced worker nodes are in a Ready status, resize the
worker pool to meet the cluster capacity that you want.

## 7.1.4 Ensure IBM Cloud Kubernetes Service cluster has image pull secrets enabled (Automated)

Level: L1

1. Run the following command to create an IBM Cloud IAM service ID for the
cluster, create a policy for the service ID that assigns the Reader service access
role in IBM Cloud Container Registry, and then create an API key for the service
ID. The API key is then stored in a Kubernetes image pull secret.
Note: This process happens automatically when you create a cluster, but sometimes
errors can occur during the cluster creation process.

```text
ibmcloud ks cluster pull-secret apply --cluster <cluster_name_or_ID>
```

2. Verify that the image pull secrets are created in your cluster.

```text
kubectl get secrets | grep icr-io
```

## 7.1.5 Ensure IBM Cloud Kubernetes Service clusters have the monitoring service enabled (Automated)

Level: L2

From Console:
1. Log in to the IBM Cloud console.
2. To view a list of your clusters, go to Menu, Containers, Clusters.
3. From the Clusters page, select your cluster.
4. Select the Overview tab
5. Under Integrations, go to the Monitoring item and click Connect.
6. Select the Monitoring checkbox and select the IBM Cloud Monitoring instance
that you want to use (or create a new instance). Click Save.
From Command Line:
1. If required, provision an IBM Cloud Monitoring instance.
2. Obtain the access key for the monitoring instance.

```text
ibmcloud resource service-key APIKEY_NAME
```

3. Obtain the ingestion URL from the IBM Cloud Monitoring collector endpoints.
4. If the ibm-observe namespace is not available in your cluster, create it with:

```text
kubectl create namespace ibm-observe
```

5. Add the Sysdig helm repository.

```text
helm repo add sysdig https://charts.sysdig.com
```

6. Update the repos to retrieve the latest versions of all Helm charts.

```text
helm repo update
```

7. Verify the Helm chart sysdig/sysdig-deploy is listed when listing the helm
charts for the sysdig repo.

```text
helm search repo sysdig
```

8. Define a yaml file and include the values to deploy the IBM Cloud Monitoring
agent. The following yaml is a template that you can use, updating the fields as
appropriate. More details available here.

```text
global:
  clusterConfig:
    name: CLUSTER_NAME
  sysdig:
    accessKey: SERVICE_ACCESS_KEY
agent:
  collectorSettings:
    collectorHost: INGESTION_ENDPOINT
nodeAnalyzer:
  enabled: false
```

9. Run the following command to install the agent by using the Helm chart and the
variables yaml file.

```text
helm install -n ibm-observe sysdig-agent sysdig/sysdig-deploy -f <agent-values yaml file>
```

10. Verify that the monitoring agent is created successfully.

```text
kubectl get pods -n ibm-observe
```

## 7.1.6 Ensure IBM Cloud Kubernetes Service clusters have the logging service enabled (Manual)

Level: L2

From Console:
1. Log in to the IBM Cloud console.
2. To view a list of your clusters, go to Menu, Containers, Clusters.
3. From the Clusters page, select your cluster.
4. Select the Overview tab
5. Under Integrations, go to the Logging item and click Connect.
6. Select the IBM Cloud Logs instance that you want to use (or create a new
instance). Click Connect.
From Command Line:
The following steps deploy the agent using a service ID API key. You can also deploy
the agent using a trusted profile. For more information, see Deploying the Logging
agent for Kubernetes clusters using a Helm chart.
1. If required, follow the steps at create some buckets to store your data to create
new IBM Cloud Object Storage buckets.
2. If required, follow the steps in provisioning an instance to set up an IBM Cloud
Logs instance.
3. Create a service ID.

```text
ibmcloud iam service-id-create kubernetes-logs-agent --description "Service ID for sending logs from IKS"
```

4. Grant the Sender role for IBM Cloud Logs to the created service ID.

```text
ibmcloud iam service-policy-create kubernetes-logs-agent --service-name logs --roles Sender
```

5. Create an IAM API key by running the following command. You can customize
the key name (kubernetes-logs-agent-apikey) and description (--d) if
needed.

```text
ibmcloud iam service-api-key-create kubernetes-logs-agent-apikey kubernetes-logs-agent --description "API key for sending logs to the IBM Cloud Logs service"
```

6. Determine the logging ingestion endpoint for your IBM Cloud Logs instance.

```text
ibmcloud resource service-instances --service-name logs --long --output JSON | jq '[.[] | {name: .name, id: .id, region: .region_id, ingestion_endpoint: .extensions.external_ingress}]'
```

7. Define a yaml file and include the values to deploy the IBM Cloud Logs agent
daemonset. The following yaml is a template that you can use, updating the
fields as appropriate. More details available here.

```text
metadata:
  name: "logs-agent"
image:
  version: "1.6.1"  # required
clusterName: "ENTER_CLUSTER_NAME" # Enter the name of your cluster. This information is used to improve the metadata and help with your filtering. env:
  # ingestionHost is a required field. For example:
  # ingestionHost: "<logs instance>.ingress.us-east.logs.cloud.ibm.com"
  ingestionHost: "" # required
  # If you are using private CSE proxy, then use port number "3443"
  # If you are using private VPE Gateway, then use port number "443"
  # If you are using the public endpoint, then use port number "443"
  ingestionPort: "" # required
  iamMode: ""
  # trustedProfileID - trusted profile id - required for iam trusted profile mode
  trustedProfileID: "Profile-yyyyyyyy-xxxx-xxxx-yyyy-zzzzzzzzzzzz" # required if iamMode is set to TrustedProfile
```

8. Log in to the cluster. For more information, see access your cluster.
9. Perform a Helm dry run to see the resources that will be created by the Helm
chart. If you are using the iamMode=IAMAPIKey then the complete command is:

```text
helm install <install-name> --dry-run oci://icr.io/ibm-observe/logs-agent-helm --version <chart-version> --values <PATH>/logs-values.yaml -n ibm-observe --create-namespace --set secret.iamAPIKey=<APIKey-value> --hide-secret
```

10. Once the resources to be created are verified, then run the Helm install without
the --dry-run option. If you are using the iamMode=IAMAPIKey then the complete
command is:

```text
helm install <install-name> oci://icr.io/ibm-observe/logs-agent-helm --version <chart-version> --values <PATH>/logs-values.yaml -n ibm-observe --create-namespace --set secret.iamAPIKey=<APIKey-value>
```

11. Verify the log agents are started.

```text
kubectl -n ibm-observe get ds logs-agent
```

12. Verify that a logs-agent pod is ready for each node in your cluster.

```text
kubectl get pods -n ibm-observe -o wide
```

13. Go to the web UI for your IBM Cloud Logs instance and verify logs are being
delivered to your target destination by querying for log records tagged with
kubernetes.cluster_name:\<CLUSTER_NAME\>.

## 8.1.1.1 Ensure IBM Key Protect has automated rotation for customer managed keys enabled (Automated)

Level: L2

Using Console:
1. Log in to the IBM Cloud console.
2. Go to Menu, Resource List to view a list of your resources.
3. From your IBM Cloud resource list, select your provisioned instance of Key
Protect.
4. On the application details page, use the Keys table to browse the keys in your
service. If you have many keys, you can narrow your search by using the search
bars to only search for enabled keys (since other kinds of keys cannot be
rotated), keys in a particular key ring, and keys with a particular alias.
5. Once the key has been found, click the overflow menu (three dots) to open a list
of options for the key that you want to rotate.
6. From the options menu, click Rotate to open the Rotation side panel.
7. If your rotation policy is Enabled, you can edit this policy by changing the number
of months selected. This will set the 30-day interval for your root key. If a key is
set to be rotated every 2 months, for example, it will be rotated every 60 days,
regardless of the number of days in a particular month. If your rotation policy is
Disabled, and the key was created at a time when your instance had a rotation
policy, a rotation interval number can be seen. This is the rotation policy that was
written to your key in a Disabled state at key creation time. You can also change
the rotation interval at this time.
8. Click Set policy. The policy is now in effect.
If you want to rotate the key immediately, click Rotate key. Note: these actions
are not mutually exclusive. If your key has an existing rotation policy, the
interface displays the key's existing rotation period.
Using API:
Create or update a rotation policy for your root key by making a PUT call to the following
endpoint. https://\<region\>.kms.cloud.ibm.com/api/v2/keys/\<key_ID\>/policies
Create or update a rotation policy for a specified key by running the following cURL
command.

```text
curl -X PUT https://<region>.kms.cloud.ibm.com/api/v2/keys/<key_ID_or_alias>/policies   -H 'authorization: Bearer <IAM_token>'   -H 'bluemix-instance: <instance_ID>' -H 'content-type: application/vnd.ibm.kms.policy+json'   -d '{
    "metadata": {
      "collectionType": "application/vnd.ibm.kms.policy+json",
      "collectionTotal": 2
    },
    "resources": [
      {
        "type": "application/vnd.ibm.kms.policy+json",
        "rotation": {
          "enabled": <true|false>,
          "interval_month": <rotation_interval>
        }
      },
      {
        "type": "application/vnd.ibm.kms.policy+json",
        "dualAuthDelete": {
          "enabled": <true|false>
        }
      }
    ]
  }'
```

## 8.1.1.2 Ensure Keys in the IBM Cloud® Key Protect Service are configured for high availability (Manual)

Level: L1

To get a list of Key Protect instances from the IBM Cloud console, complete the
following steps. Log in to your IBM Cloud account.
Using Console:
1. Click Catalog to view the list of services that are available on IBM Cloud.
2. From the All-Categories navigation pane, click the Security and Identity
category.
3. From the list of services, click the Key Protect tile.
4. Select a service plan, and click Create to provision an instance of Key Protect in
the account, region that has cross-region support, and resource group where you
are logged in.

## 8.1.1.3 Ensure all data stores are encrypted in the IBM Cloud® (Manual)

Level: L1

After you designate a root key in Key Protect and grant access between your services,
you can enable envelope encryption for a specified storage bucket by using the IBM
Cloud Object Storage GUI.
Tip: To enable advanced configuration options for your storage bucket, ensure that an
authorization exists between your IBM Cloud Object Storage and Key Protect instances.
Using Console:
To add envelope encryption to your storage bucket:
1. From your IBM Cloud® Object Storage dashboard, click Create bucket.
2. Specify the bucket's details.
3. In the Advanced Configuration section, select Add Key Protect Keys.
4. From the list of Key Protect service instances, select the instance that contains
the root key that you want to use for key wrapping.
5. For Key Name, select the alias of the root key.
6. Click Create to confirm the bucket creation.
From the IBM Cloud® Object Storage GUI, you can browse the buckets that are
protected by a Key Protect root key.

## 8.2.1 Ensure certificates imported into or generated through IBM Cloud® Secrets Manager are automatically renewed before expiration (Automated)

Level: L1

Using Console:
1. Log in to the IBM Cloud® console.
2. Go to Menu, Resource List to view a list of your resources.
3. Click on Security and click on the Secrets Manager instance that you want to
use
4. If you're ordering a public certificate, enable the rotation options.
a. To rotate the certificate automatically, switch the rotation toggle to On. Your
certificate is automatically reordered 31 days before its expiration date. b. To
request a new private key for the certificate on each rotation, switch the rekey
toggle to On.
5. If you're editing an existing public certificate, schedule automatic rotation by
updating its details.
a. In the Secrets table, view a list of your existing Public certificates. b. In the
row for the certificate that you want to edit, click the Actions menu, Edit
details c. Use the Automatic rotation option to add or remove a rotation
policy for the secret
6. If you're creating private certificates, enable the rotation options.
a. To rotate the certificate automatically, switch the rotation toggle to ON b. Select
an interval and unit that specifies the number of days between scheduled
rotations. Note: Note: Depending on the certificate template that is associated
with your private certificate, some restrictions on the rotation interval for the
certificate might apply. For example, the rotation interval can't exceed the time-
to-live (TTL) that is defined in the template. For more information, see Certificate
templates.
7. If you're editing an existing private certificate, schedule automatic rotation by
updating its details.
a. In the Secrets table, view a list of your existing Private certificates. b. In the
row for the certificate that you want to edit, click the Actions menu, Edit
details c. Use the Automatic rotation option to add or remove a rotation policy
for the secret

## 8.2.2 Ensure access settings to secrets follow least privilege rule and allow access for a limited time to applications and non- administrative users as needed (Manual)

Level: L1

Using Console:
Remove a user from an Access Group
1. Log in to the IBM Cloud® console.
2. Go to Manage, Access (IAM), Access Groups
a. Select your Access Group and click the Actions menu to open a list of options
for that access group.
b. Click Manage group.
c. Select the user you would like to remove and click the Actions menu to remove
it.

## 8.2.3 Ensure notification service is enabled in the IBM Cloud Secrets Manager to notify life cycle events (Manual)

Level: L2

Using Console:
1. Log in to the IBM Cloud® console.
2. Go to Menu, Resource List to view a list of your resources.
3. Click on Security and click on the Secrets Manager instance that you want to
use
4. In the Secrets Manager navigation, click Settings.
5. In the Event Notifications section and click Connect.
6. In the side panel, review the source details for the connection.
7. Select the resource group and Event Notifications service instance that you want
to connect.
8. To confirm the connection, click `Connect'.
9. A success message is displayed to indicate that Secrets Manager is now
connected to Event Notifications.
If an IAM authorization between Secrets Manager and Event Notifications doesn't exist
in your account, a dialog is displayed. Follow the prompts to grant access between the
services.
1. To grant access between Secrets Manager and Event Notifications, click
Authorize.
2. In the side panel, select Event Notifications as the target service.
3. From the list of instances, select the Event Notifications service instance that you
want to authorize.
4. Select the Event Source Manager role.
5. Click Review.
6. Click Assign.

## 8.2.4 Ensure secrets stored in the IBM Cloud® Secrets Manager are rotated periodically (Automated)

Level: L2

Using Console:
1. Log in to the IBM Cloud® console.
2. Go to Menu, Resource List to view a list of your resources.
3. Click on Security and click on the Secrets Manager instance that you want to
use
4. If you're adding a secret, enable the rotation option.
5. If you're editing an existing secret, enable automatic rotation by updating its
details.
6. In the Secrets table, view a list of your existing secrets.
7. In the row for the secret that you want to edit, click the Actions menu, Edit
details
8. Use the Automatic rotation option to enable or disable automatic rotation for
the secret.

## 9.1 Ensure the Default Network Security Group of Every Workspace Restricts All Traffic (Manual)

Level: L1

Using Console:
1. Login to the IBM Cloud Portal at https://cloud.ibm.com and select Power
Virtual Server user interface.
2. In the navigation panel, click Workspaces, then for each workspace that contains
Network Security Groups, open the Workspace details page.
3. From the workspace details page, click view virtual servers.
4. In the left navigation panel, expand Networking and then select Network
Security Groups.
5. For the default security group, perform the following:
a. Identify the rule that allows inbound (ingress) traffic flows.
b. Remove the rule.

## 9.2 Ensure no workspace security groups allow ingress from 0.0.0.0/0 to port 3389 (Manual)

Level: L1

1. Login to the IBM Cloud Portal at https://cloud.ibm.com and select Power
Virtual Server user interface.
2. In the navigation panel, click Workspaces, then select the workspace that
contains the Network Security Groups to review and open the Workspace
details page.
3. From the workspace details page, click view virtual servers.
4. For each network security group, perform the following:
a. Select the network security group name.
b. Identify the Inbound rule to be removed, then select Delete.

## 9.3 Ensure no workspace network security groups allow ingress from 0.0.0.0/0 to port 22 (Manual)

Level: L1

1. Login to the IBM Cloud Portal at https://cloud.ibm.com and select Power
Virtual Server user interface.
2. In the navigation panel, click Workspaces, then select the workspace that
contains the Network Security Groups to review and open the Workspace
details page.
3. From the workspace details page, click view virtual servers.
4. For each network security group, perform the following:
a. Select the network security group name.
b. Identify the Inbound rule to be removed, then select Delete.

## 9.4 Ensure no workspace network security groups allow inbound traffic from the Internet from 0.0.0.0/0 to any infrastructure ports (Manual)

Level: L1

1. Login to the IBM Cloud Portal at https://cloud.ibm.com and select Power
Virtual Server user interface.
2. In the navigation panel, click Workspaces, then select the workspace that
contains the Network Security Groups to review and open the Workspace
details page.
3. From the workspace details page, click view virtual servers.
4. For each network security group, perform the following:
a. Select the network security group name.
b. Identify the Inbound rule to be removed, then select Delete.

## 9.5 Ensure no workspace network security groups allow inbound traffic from the Internet from 0.0.0.0/0 to any administrative ports (Manual)

Level: L1

1. Login to the IBM Cloud Portal at https://cloud.ibm.com and select Power
Virtual Server user interface.
2. In the navigation panel, click Workspaces, then select the workspace that
contains the Network Security Groups to review and open the Workspace
details page.
3. From the workspace details page, click view virtual servers.
4. For each network security group, perform the following:
a. Select the network security group name.
b. Identify the Inbound rule to be removed, then select Delete.

## 9.6 Ensure no workspace network security groups allow inbound traffic from the Internet from 0.0.0.0/0 to any fileshare port (Manual)

Level: L1

1. Login to the IBM Cloud Portal at https://cloud.ibm.com and select Power
Virtual Server user interface.
2. In the navigation panel, click Workspaces, then select the workspace that
contains the Network Security Groups to review and open the Workspace
details page.
3. From the workspace details page, click view virtual servers.
4. For each network security group, perform the following:
a. Select the network security group name.
b. Identify the Inbound rule to be removed, then select Delete.

## 9.7 Ensure no workspace network security groups allow inbound traffic from the Internet allowing access from 0.0.0.0/0 to telnet port (23) or RSH port (514) (Manual)

Level: L1

1. Login to the IBM Cloud Portal at https://cloud.ibm.com and select Power Virtual
Server user interface.
2. In the navigation panel, click Workspaces, then select the workspace that
contains the Network Security Groups to review and open the Workspace
details page.
3. From the workspace details page, click view virtual servers.
4. For each network security group, perform the following:
a. Select the network security group name.
b. Identify the Inbound rule to be removed, then select Delete.
