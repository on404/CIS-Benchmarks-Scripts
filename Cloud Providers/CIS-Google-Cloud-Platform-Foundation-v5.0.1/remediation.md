# Remediation steps - CIS Google Cloud Platform Foundation Benchmark v5.0.1

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1.1 Ensure Super Admin Email Address Is Not Tied To A Single User (Manual)

Level: L1

From Google Cloud Admin Console
1. Create a Dedicated Super Admin User Account
• Navigate to the Google Admin console at https://admin.google.com
• Go to Directory → Users in the left navigation menu
• Click Add new user
• Configure the dedicated super admin account:
• First name: GCP Super Admin (or similar)
• Last name: Account
• Primary email: gcp-superadmin@company.com (or similar
dedicated address)
• Password: Set a strong temporary password
• Click Add new user
• Configure additional security settings for this account, for example:
• Enforce 2-Step Verification with hardware security key
2. Assign Super Admin Role to the Dedicated Account
• Still in Google Admin console at https://admin.google.com
• Go to Account --\> Admin roles in the left navigation menu
• Click on Super Admin role
• Click Assigned Admins --\> Assign users
• Search for and select the dedicated account created in Step 1 (e.g., gcp-
superadmin@company.com)
• Click Assign role
• Verify the dedicated account now appears in the Super Admin role
members list
3. Remove Individual User Accounts from Super Admin Role
• In the Super Admin role page, review all currently assigned users
• For each individual user email address:
• Select the user
• Click on Unassign role
• Confirm the removal
• Verify that only the dedicated super admin account remains assigned to
the Super Admin role

## 1.1.2 Ensure Super Admin Account Is Not Used For Google Cloud Administration (Manual)

Level: L1

From Google Cloud Admin Console
1. Create Separate Regular User Account for GCP Administration
• Navigate to Google Admin console at https://admin.google.com
• Go to Directory → Users
• Click Add new user
• Create a regular user account (not a super admin) for GCP administration
• Click Add new user
• Configure additional security settings like enforcing 2-Step Verification
• Important: Do NOT assign this user the Super Admin role in
Workspace/Cloud Identity
2. Grant GCP IAM Roles to the Cloud Admin User Account
• Navigate to Google Cloud Console at https://console.cloud.google.com
• Go to IAM & Admin → IAM
• Select your organization from the organization dropdown at the top
• Click Grant Access
• In the Add principals field, enter the regular user account created in
Step 1
• In the Select a role dropdown, assign appropriate GCP IAM roles.
Example - Organization Administrator for organization-level
administration. Add other roles as needed based on responsibilities
• Click Save
3. Delete All GCP IAM Bindings for Super Admin Users
• Navigate to Google Cloud Console at https://console.cloud.google.com
• Go to IAM & Admin → IAM at the organization level
• Identify all super admin user accounts in the IAM permissions list
• For each super admin account:
• Click the pencil icon (Edit principal) next to the account
• Remove all assigned roles by clicking the trash icon next to each
role
• Click Save
• Repeat for all folders and projects:
• Navigate to each folder's and project's IAM & Admin → IAM page
• Remove super admin accounts from all IAM bindings

## 1.1.3 Ensure Folders Are Structured By Environment And Sensitivity (Manual)

Level: L2

From Google Cloud Admin Console
1. Work with security, platform, and application teams to agree on a small set of
top-level OUs such as:
• Security / Management
• Shared Services / Infrastructure
• Prod
• Non-Prod (dev, test, staging)
• You may also define dedicated OUs for highly regulated workloads.
2. Create Folder Structure in GCP
• Navigate to Google Cloud Console at https://console.cloud.google.com
• Select your organization from the organization dropdown
• Go to IAM & Admin → Manage resources
• Click CREATE FOLDER at the top
• For each top-level folder in your design:
• Enter Folder name (e.g., "Production")
• Select Organization as the parent
• Click CREATE
• For sub-folders (e.g., "Regulated" under "Production"):
• Click CREATE FOLDER
• Enter Folder name (e.g., "Regulated")
• Select the parent folder (e.g., "Production")
• Click CREATE
• Repeat until the complete folder structure is created
3. Export or list all existing projects and their current folders. Create a simple
mapping from each project to its target folder based on environment and
sensitivity.
4. Move Projects to Environment/Sensitivity-Based Folders
• Navigate to IAM & Admin → Manage resources
• Start with low-risk projects (sandbox and non-production):
• Locate the project in the current hierarchy
• Click the three-dot menu next to the project
• Select Move
• In the Select a destination dialog, choose the target folder from
your folder structure
• Click MOVE
• Test that workloads continue to function after the move
• After validating low-risk moves, proceed with production and high-sensitivity
projects.
5. After projects have been moved, remove old folders that no longer reflect the
target structure.
• Ensure no active projects remain directly under the root unless explicitly justified
and documented.
• Update architecture docs, onboarding runbooks, and project request processes
to require new projects to be created in the correct folder based on environment
and sensitivity.

## 1.1.4 Ensure Organization Policies Are Configured For Centralized Constraints (Manual)

Level: L2

IMPORTANT: Before enforcing Organization Policies, it is strongly recommended to use
dry run mode to test policies without blocking any operations. Dry run mode allows you
to preview what resources would be blocked and review violations in Cloud Asset
Inventory before actual enforcement. This prevents unintended disruption to existing
workloads.
From Google Cloud Admin Console
1. Design or confirm baseline Organization policies
• Navigate to Google Cloud Console at https://console.cloud.google.com
• Select your organization from the organization dropdown
• Go to IAM & Admin → Organization Policies
• Review existing policies and identify gaps based on your security
requirements
• Document which constraints need to be configured
2. Configure organization policies at Organization level for each baseline security
constraint identified in Step 1:
• In the Organization Policies page, search for the constraint (e.g.,
compute.requireOsLogin)
• Click Manage policy for that constraint
• Select Override parent's policy to configure the policy
• Configure the policy based on the constraint type:
• For boolean constraints (e.g., require OS Login, skip default
network):
• Click on Add a rule
• Select Enforcement On to enable the constraint
• Add Condition for any exclusions as needed
• For list constraints (e.g., resource locations, allowed domains):
• For Policy enforcement select Merge with Parent or
Replace
• Click on Add a rule
• Under Policy values, select how to enforce:
• Deny all or Allow all
• Custom - add specific allowed or denied values (e.g.,
specific regions, specific domains)
• Example for resource locations: Select Custom, choose
Allow, add in:us-locations and in:eu-locations
• Click Set policy
• Verify the policy shows as "Enforced" in the Organization Policies list
3. Configure Organization Policies at Folder Level (if using folder structure)
If your organization uses folders for environment separation (e.g., Production,
Non-Production):
• Navigate to the specific folder by selecting it in the organization hierarchy
• Go to IAM & Admin → Organization Policies for that folder
• Configure folder-specific policies if different constraints are needed per
environment
• Example: Stricter policies for production folders (deny all external
IPs)
• Example: Relaxed policies for development folders (allow specific
regions)
• Ensure folder-level policies do not weaken organization-level security
controls unless explicitly approved

## 1.2 Ensure that Corporate Login Credentials are Used (Manual)

Level: L1

Remove all consumer Google accounts from IAM policies. Follow the documentation
and setup corporate login accounts.
Prevention: To ensure that no email addresses outside the organization can be
granted IAM permissions to its Google Cloud projects, folders or organization, turn on
the Organization Policy for Domain Restricted Sharing. Learn more at:
https://cloud.google.com/resource-manager/docs/organization-policy/restricting-
domains

## 1.3 Ensure that Multi-Factor Authentication is 'Enabled' for All Non-Service Accounts (Manual)

Level: L1

From Google Cloud Console
For each Google Cloud Platform project:
1. Identify non-service accounts.
2. Setup multi-factor authentication for each account.

## 1.4 Ensure that Security Key Enforcement is Enabled for All Admin Accounts (Manual)

Level: L2

1. Identify users with the Organization Administrator role.
2. Setup Security Key Enforcement for each account. Learn more at:
https://cloud.google.com/security-key/

## 1.5 Ensure That There Are Only GCP-Managed Service Account Keys for Each Service Account (Automated)

Level: L1

From Google Cloud Console
1. Go to the IAM page in the GCP Console using
https://console.cloud.google.com/iam-admin/iam
2. In the left navigation pane, click Service accounts. All service accounts and
their corresponding keys are listed.
3. Click the service account.
4. Click the edit and delete the keys.
From Google Cloud CLI
To delete a user managed Service Account Key,

```text
gcloud iam service-accounts keys delete --iam-account=<user-managed-service-
account-EMAIL> <KEY-ID>
```

Prevention: You can disable service account key creation through the Disable
service account key creation Organization policy by visiting
https://console.cloud.google.com/iam-admin/orgpolicies/iam-
disableServiceAccountKeyCreation. Learn more at: https://cloud.google.com/resource-
manager/docs/organization-policy/restricting-service-accounts
In addition, if you do not need to have service accounts in your project, you can also
prevent the creation of service accounts through the Disable service account
creation Organization policy: https://console.cloud.google.com/iam-
admin/orgpolicies/iam-disableServiceAccountCreation.

## 1.6 Ensure That Service Accounts Have No Admin Privileges (Automated)

Level: L1

From Google Cloud Console
1. Go to IAM & admin/IAM using
https://console.cloud.google.com/iam-admin/iam
2. Under the IAM Tab look for VIEW BY PRINCIPALS
3. Filter PRINCIPALS using type : Service account
4. Look for the Service Account with the Principal nomenclature:
SERVICE_ACCOUNT_NAME@PROJECT_ID.iam.gserviceaccount.com
5. Identify User-Managed user created service account with roles containing
*Admin or *admin or role matching Editor or role matching Owner under
Role Column.
6. Click on Edit (Pencil Icon) for the Service Account, it will open all the roles
which are assigned to the Service Account.
7. Click the Delete bin icon to remove the role from the Principal (service
account in this case)
From Google Cloud CLI

```text
gcloud projects get-iam-policy PROJECT_ID --format json > iam.json
```

1. Using a text editor, Remove Role which contains roles/*Admin or
roles/*admin or matched roles/editor or matches 'roles/owner`. Add a
role to the bindings array that defines the group members and the role for those
members.
For example, to grant the role roles/appengine.appViewer to the ServiceAccount
which is roles/editor, you would change the example shown below as follows:

```text
{
"bindings": [
{
   "members": [
     "serviceAccount:our-project-123@appspot.gserviceaccount.com",
    ],
    "role": "roles/appengine.appViewer"
},
{
    "members": [
     "user:email1@gmail.com"
    ],
    "role": "roles/owner"
   },
{
    "members": [
      "serviceAccount:our-project-123@appspot.gserviceaccount.com",
      "serviceAccount:123456789012-compute@developer.gserviceaccount.com"
    ],
    "role": "roles/editor"
}
],
"etag": "BwUjMhCsNvY="
}
```

2. Update the project's IAM policy:

```text
gcloud projects set-iam-policy PROJECT_ID iam.json
```

## 1.7 Ensure That IAM Users Are Not Assigned the Service Account User or Service Account Token Creator Roles at Project Level (Automated)

Level: L1

From Google Cloud Console
1. Go to the IAM page in the GCP Console by visiting:
https://console.cloud.google.com/iam-admin/iam.
2. Click on the filter table text bar. Type Role: Service Account User
3. Click the Delete Bin icon in front of the role Service Account User for
every user listed as a result of a filter.
4. Click on the filter table text bar. Type Role: Service Account Token
Creator
5. Click the Delete Bin icon in front of the role Service Account Token
Creator for every user listed as a result of a filter.
From Google Cloud CLI
1. Using a text editor, remove the bindings with the
roles/iam.serviceAccountUser or
roles/iam.serviceAccountTokenCreator.
For example, you can use the iam.json file shown below as follows:

```text
{
"bindings": [
{
   "members": [
     "serviceAccount:our-project-123@appspot.gserviceaccount.com",
    ],
    "role": "roles/appengine.appViewer"
},
{
    "members": [
     "user:email1@gmail.com"
    ],
    "role": "roles/owner"
   },
{
    "members": [
      "serviceAccount:our-project-123@appspot.gserviceaccount.com",
      "serviceAccount:123456789012-compute@developer.gserviceaccount.com"
    ],
    "role": "roles/editor"
}
],
"etag": "BwUjMhCsNvY="
    }
```

2. Update the project's IAM policy:

```text
gcloud projects set-iam-policy PROJECT_ID iam.json
```

## 1.8 Ensure User-Managed/External Keys for Service Accounts Are Rotated Every 90 Days or Fewer (Automated)

Level: L1

From Google Cloud Console
Delete any external (user-managed) Service Account Key older than 90 days:
1. Go to APIs & Services\Credentials using
https://console.cloud.google.com/apis/credentials
2. In the Section Service Account Keys, for every external (user-managed)
service account key where creation date is greater than or equal to the past
90 days, click Delete Bin Icon to Delete Service Account key
Create a new external (user-managed) Service Account Key for a Service
Account:
1. Go to APIs & Services\Credentials using
https://console.cloud.google.com/apis/credentials
2. Click Create Credentials and Select Service Account Key.
3. Choose the service account in the drop-down list for which an External (user-
managed) Service Account key needs to be created.
4. Select the desired key type format among JSON or P12.
5. Click Create. It will download the private key. Keep it safe.
6. Click Close if prompted.
7. The site will redirect to the APIs & Services\Credentials page. Make a
note of the new ID displayed in the Service account keys section.

## 1.9 Ensure That Separation of Duties Is Enforced While Assigning Service Account Related Roles to Users (Automated)

Level: L2

From Google Cloud Console
1. Go to IAM & Admin/IAM using
https://console.cloud.google.com/iam-admin/iam.
2. For any member having both Service Account Admin and Service
account User roles granted/assigned, click the Delete Bin icon to remove
either role from the member.
Removal of a role should be done based on the business requirements.

## 1.10 Ensure That Cloud KMS Cryptokeys Are Not Anonymously or Publicly Accessible (Automated)

Level: L1

From Google Cloud CLI
1. List all Cloud KMS Cryptokeys.

```text
gcloud kms keys list --keyring=[key_ring_name] --location=global --format=json | jq '.[].name'
```

2. Remove IAM policy binding for a KMS key to remove access to allUsers and
allAuthenticatedUsers using the below command.

```text
gcloud kms keys remove-iam-policy-binding [key_name] --keyring=[key_ring_name] --location=global --member='allAuthenticatedUsers' --role='[role]'
gcloud kms keys remove-iam-policy-binding [key_name] --keyring=[key_ring_name] --location=global --member='allUsers' --role='[role]'
```

## 1.11 Ensure KMS Encryption Keys Are Rotated Within a Period of 90 Days (Automated)

Level: L1

From Google Cloud Console
1. Go to Cryptographic Keys by visiting:
https://console.cloud.google.com/security/kms.
2. Click on the specific key ring
3. From the list of keys, choose the specific key and Click on Right side pop
up the blade (3 dots).
4. Click on Edit rotation period.
5. On the pop-up window, Select a new rotation period in days which
should be less than 90 and then choose Starting on date (date from which
the rotation period begins).
From Google Cloud CLI
1. Update and schedule rotation by ROTATION_PERIOD and
NEXT_ROTATION_TIME for each key:

```text
gcloud kms keys update new --keyring=KEY_RING --location=LOCATION --next-rotation-time=NEXT_ROTATION_TIME --rotation-period=ROTATION_PERIOD
```

## 1.12 Ensure That Separation of Duties Is Enforced While Assigning KMS Related Roles to Users (Automated)

Level: L2

From Google Cloud Console
1. Go to IAM & Admin/IAM using
https://console.cloud.google.com/iam-admin/iam
2. For any member having Cloud KMS Admin and any of the Cloud KMS
CryptoKey Encrypter/Decrypter, Cloud KMS CryptoKey Encrypter,
Cloud KMS CryptoKey Decrypter roles granted/assigned, click the Delete
Bin icon to remove the role from the member.
Note: Removing a role should be done based on the business requirement.

## 1.13 Ensure API Keys Only Exist for Active Services (Automated)

Level: L2

From Google Cloud Console
1. Go to APIs & Services\Credentials using
https://console.cloud.google.com/apis/credentials.
2. In the section API Keys, to delete API Keys: Click the Delete Bin Icon in
front of every API Key Name.
From Google Cloud Command Line
1. Run the following from within the project you wish to audit

```text
gcloud services api-keys list --filter
```

2. Run the following command, providing the ID of the key or fully qualified identifier
for the key for \<key_id\>:

```text
gcloud services api-keys delete <key_id>
```

## 1.14 Ensure API Keys Are Restricted To Use by Only Specified Hosts and Apps (Manual)

Level: L2

From Google Cloud Console
Leaving Keys in Place
1. Go to APIs & Services\Credentials using
https://console.cloud.google.com/apis/credentials
2. In the section API Keys, Click the API Key Name. The API Key properties
display on a new page.
3. In the Key restrictions section, set the application restrictions to any of
HTTP referrers, IP addresses, Android apps, iOS apps.
4. Click Save.
5. Repeat steps 2,3,4 for every unrestricted API key.
Note: Do not set HTTP referrers to wild-cards (* or *.[TLD] or .[TLD]/)
allowing access to any/wide HTTP referrer(s) Do not set IP addresses and
referrer to any host (0.0.0.0 or 0.0.0.0/0 or ::0)
Removing Keys
Another option is to remove the keys entirely.
1. Go to APIs & Services\Credentials using
https://console.cloud.google.com/apis/credentials
2. In the section API Keys, select the checkbox next to each key you wish to
remove
3. Select Delete and confirm.

## 1.15 Ensure API Keys Are Restricted to Only APIs That Application Needs Access (Automated)

Level: L2

From Google Cloud Console
1. Go to APIs & Services\Credentials using
https://console.cloud.google.com/apis/credentials
2. In the section API Keys, Click the API Key Name. The API Key properties
display on a new page.
3. In the Key restrictions section go to API restrictions.
4. Click the Select API drop-down to choose an API.
5. Click Save.
6. Repeat steps 2,3,4,5 for every unrestricted API key
Note: Do not set API restrictions to Google Cloud APIs, as this option allows
access to all services offered by Google cloud.
From Google Cloud CLI
1. List all API keys.

```text
gcloud services api-keys list
```

2. Note the UID of the key to add restrictions to.
3. Run the update command with the appropriate API target service or flags file with
API target services and methods to add the required restrictions.
Command with appropriate API target service:

```text
gcloud services api-keys update <UID> --api-target=service=<service>
```

Command with flags file:

```text
gcloud services api-keys update <UID> --flags-file=<flags_file>.yaml
```

Content of flags file:

```text
- --api-target:
    service: "foo.service.com"
- --api-target:
    service: "bar.service.com"
    methods:
    - "foomethod"
    - "barmethod"
```

Note: Flags can be found by running:

```text
gcloud services api-keys update --help
```

Note: Services can be found by running:

```text
gcloud services list
```

or in this documentation https://cloud.google.com/sdk/gcloud/reference/services/api-
keys/update

## 1.16 Ensure API Keys Are Rotated Every 90 Days (Automated)

Level: L2

From Google Cloud Console
1. Go to APIs & Services\Credentials using
https://console.cloud.google.com/apis/credentials
2. In the section API Keys, Click the API Key Name. The API Key properties
display on a new page.
3. Click REGENERATE KEY to rotate API key.
4. Click Save.
5. Repeat steps 2,3,4 for every API key that has not been rotated in the last 90
days.
Note: Do not set HTTP referrers to wild-cards (* or *.[TLD] or .[TLD]/) allowing
access to any/wide HTTP referrer(s) Do not set IP addresses and referrer to any
host (0.0.0.0 or 0.0.0.0/0 or ::0)
From Google Cloud CLI
There is not currently a way to regenerate and API key using gcloud commands. To
'regenerate' a key you will need to create a new one, duplicate the restrictions from the
key being rotated, and delete the old key.
1. List existing keys.

```text
gcloud services api-keys list
```

2. Note the UID and restrictions of the key to regenerate.
3. Run this command to create a new API key. \<key_name\> is the display name of
the new key.

```text
gcloud services api-keys create --display-name="<key_name>"
```

Note the UID of the newly created key
4. Run the update command to add required restrictions.
Note - the restriction may vary for each key. Refer to this documentation for the
appropriate flags. https://cloud.google.com/sdk/gcloud/reference/services/api-
keys/update

```text
gcloud services api-keys update <UID of new key>
```

5. Delete the old key.

```text
gcloud services api-keys delete <UID of old key>
```

## 1.17 Ensure Essential Contacts is Configured for Organization (Automated)

Level: L1

From Google Cloud Console
1. Go to Essential Contacts by visiting https://console.cloud.google.com/iam-
admin/essential-contacts
2. Make sure the organization appears in the resource selector at the top of the
page. The resource selector tells you what project, folder, or organization you are
currently managing contacts for.
3. Click +Add contact
4. In the Email and Confirm Email fields, enter the email address of the contact.
5. From the Notification categories drop-down menu, select the notification
categories that you want the contact to receive communications for.
6. Click Save
From Google Cloud CLI
1. To add an organization Essential Contacts run a command:

```text
gcloud essential-contacts create --email="<EMAIL>" \
  --notification-categories="<NOTIFICATION_CATEGORIES>" \
  --organization=<ORGANIZATION_ID>
```

## 1.18 Ensure Secrets are Not Stored in Cloud Functions Environment Variables by Using Secret Manager (Manual)

Level: L1

Enable Secret Manager API for your Project
From Google Cloud Console
1. Within the project you wish to enable, select the Navigation hamburger menu in
the top left. Hover over APIs & Services to under the heading Serverless,
then select Enabled APIs & Services in the menu that opens up.
2. Click the button + Enable APIS and Services
3. In the Search bar, search for Secret Manager API and select it.
4. Click the blue box that says Enable.
From Google Cloud CLI
1. Within the project you wish to enable the API in, run the following command.

```text
gcloud services enable Secret Manager API
```

Reviewing Environment Variables That Should Be Migrated to Secret Manager
From Google Cloud Console
1. Log in to the Google Cloud Web Portal (https://console.cloud.google.com/)
2. Go to Cloud Functions
3. Click on a function name from the list
4. Click on Edit and review the Runtime environment for variables that should be
secrets. Leave this list open for the next step.
From Google Cloud CLI
1. To view a list of your cloud functions run

```text
gcloud functions list
```

2. For each cloud function run the following command.

```text
gcloud functions describe <function_name>
```

3. Review the settings of the buildEnvironmentVariables and environmentVariables.
Keep this information for the next step.
Migrating Environment Variables to Secrets within the Secret Manager
From Google Cloud Console
1. Go to the Secret Manager page in the Cloud Console.
2. On the Secret Manager page, click Create Secret.
3. On the Create secret page, under Name, enter the name of the Environment
Variable you are replacing. This will then be the Secret Variable you will
reference in your code.
4. You will also need to add a version. This is the actual value of the variable that
will be referenced from the code. To add a secret version when creating the initial
secret, in the Secret value field, enter the value from the Environment Variable
you are replacing.
5. Leave the Regions section unchanged.
6. Click the Create secret button.
7. Repeat for all Environment Variables
From Google Cloud CLI
1. Run the following command with the Environment Variable name you are
replacing in the \<secret-id\>. It is most secure to point this command to a file
with the Environment Variable value located in it, as if you entered it via
command line it would show up in your shell’s command history.

```text
gcloud secrets create <secret-id> --data-file="/path/to/file.txt"
```

Granting your Runtime's Service Account Access to Secrets
From Google Cloud Console
1. Within the project containing your runtime login with account that has the
'roles/secretmanager.secretAccessor' permission.
2. Select the Navigation hamburger menu in the top left. Hover over Security
then select Secret Manager in the menu that opens up.
3. Click the name of a secret listed in this screen.
4. If it is not already open, click Show Info Panel in this screen to open the panel.
5.In the info panel, click Add principal. 6.In the New principals field,
enter the service account your function uses for its identity. (If you need help
locating or updating your runtime's service account, please see the
'docs/securing/function-identity#runtime_service_account' reference.)
5. In the Select a role dropdown, choose Secret Manager and then Secret
Manager Secret Accessor.
From Google Cloud CLI As of the time of writing, using Google CLI to list Runtime
variables is only in beta. Because this is likely to change we are not including it here.
Modifying the Code to use the Secrets in Secret Manager
From Google Cloud Console This depends heavily on which language your runtime is
in. For the sake of the brevity of this recommendation, please see the '/docs/creating-
and-accessing-secrets#access' reference for language specific instructions.
From Google Cloud CLI This depends heavily on which language your runtime is in.
For the sake of the brevity of this recommendation, please see the' /docs/creating-and-
accessing-secrets#access' reference for language specific instructions.
Deleting the Insecure Environment Variables
Be certain to do this step last. Removing variables from code actively referencing
them will prevent it from completing successfully.
From Google Cloud Console
1. Select the Navigation hamburger menu in the top left. Hover over Security
then select Secret Manager in the menu that opens up.
2. Click the name of a function. Click Edit.
3. Click Runtime, build and connections settings to expand the advanced
configuration options.
4. Click Security. Hover over the secret you want to remove, then click Delete.
5. Click Next. Click Deploy. The latest version of the runtime will now reference
the secrets in Secret Manager.
From Google Cloud CLI

```text
gcloud functions deploy <Function name>--remove-env-vars <env vars>
```

If you need to find the env vars to remove, they are from the step where ‘gcloud
functions describe \<function_name\>’ was run.

## 2.1 Ensure That Cloud Audit Logging Is Configured Properly (Automated)

Level: L1

From Google Cloud Console
1. Go to Audit Logs by visiting https://console.cloud.google.com/iam-admin/audit.
2. Follow the steps at https://cloud.google.com/logging/docs/audit/configure-data-
access to enable audit logs for all Google Cloud services. Ensure that no
exemptions are allowed.
From Google Cloud CLI
1. To read the project's IAM policy and store it in a file run a command:

```text
gcloud projects get-iam-policy PROJECT_ID > /tmp/project_policy.yaml
```

Alternatively, the policy can be set at the organization or folder level. If setting the policy
at the organization level, it is not necessary to also set it for each folder or project.

```text
gcloud organizations get-iam-policy ORGANIZATION_ID > /tmp/org_policy.yaml
gcloud resource-manager folders get-iam-policy FOLDER_ID > /tmp/folder_policy.yaml
```

2. Edit policy in /tmp/policy.yaml, adding or changing only the audit logs
configuration to: Note: Admin Activity Logs are enabled by default, and
cannot be disabled. So they are not listed in these configuration changes.

```text
auditConfigs:
- auditLogConfigs:
  - logType: DATA_WRITE
  - logType: DATA_READ
  service: allServices
```

Note: exemptedMembers: is not set as audit logging should be enabled for all the
users
3. To write new IAM policy run command:

```text
gcloud organizations set-iam-policy ORGANIZATION_ID /tmp/org_policy.yaml
gcloud resource-manager folders set-iam-policy FOLDER_ID /tmp/folder_policy.yaml gcloud projects set-iam-policy PROJECT_ID /tmp/project_policy.yaml
```

If the preceding command reports a conflict with another change, then repeat these
steps, starting with the first step.

## 2.2 Ensure Google Workspace/Cloud Identity Data Sharing with Google Cloud is Enabled for Admin Audit Logging (Manual)

Level: L1

1. Log in to the Google Admin Console as a Super Admin.
2. From the Home page, go to Account \> Account settings.
3. Click on the Legal and compliance section.
4. Locate the setting titled Sharing options - Google Cloud Platform Sharing
Options.
• Click on Enabled
• Click on Save
5. (Optional but Recommended) Navigate to the GCP Console \> Logging \> Logs
Explorer and verify that the logs are arriving from the admin portal.

## 2.3 Ensure That Sinks Are Configured for All Log Entries (Automated)

Level: L1

From Google Cloud Console
1. Go to Logs Router by visiting https://console.cloud.google.com/logs/router.
2. Click on the arrow symbol with CREATE SINK text.
3. Fill out the fields for Sink details.
4. Choose Cloud Logging bucket in the Select sink destination drop down menu.
5. Choose a log bucket in the next drop down menu.
6. If an inclusion filter is not provided for this sink, all ingested logs will be routed to
the destination provided above. This may result in higher than expected resource
usage.
7. Click Create Sink.
For more information, see
https://cloud.google.com/logging/docs/export/configure_export_v2#dest-create.
From Google Cloud CLI
To create a sink to export all log entries in a Google Cloud Storage bucket:

```text
gcloud logging sinks create <sink-name> storage.googleapis.com/DESTINATION_BUCKET_NAME
```

Sinks can be created for a folder or organization, which will include all projects.

```text
gcloud logging sinks create <sink-name> storage.googleapis.com/DESTINATION_BUCKET_NAME --include-children --folder=FOLDER_ID | --organization=ORGANIZATION_ID
```

Note:
1. A sink created by the command-line above will export logs in storage buckets.
However, sinks can be configured to export logs into BigQuery, or Cloud
Pub/Sub, or Custom Destination.
2. While creating a sink, the sink option --log-filter is not used to ensure the
sink exports all log entries.
3. A sink can be created at a folder or organization level that collects the logs of all
the projects underneath bypassing the option --include-children in the
gcloud command.

## 2.4 Ensure That Retention Policies on Cloud Storage Buckets Used for Exporting Logs Are Configured Using Bucket Lock (Automated)

Level: L2

From Google Cloud Console
1. If sinks are not configured, first follow the instructions in the recommendation:
Ensure that sinks are configured for all Log entries.
2. For each storage bucket configured as a sink, go to the Cloud Storage browser at
https://console.cloud.google.com/storage/browser/\<BUCKET_NAM
E\>.
3. Select the Bucket Lock tab near the top of the page.
4. In the Retention policy entry, click the Add Duration link. The Set a retention
policy dialog box appears.
5. Enter the desired length of time for the retention period and click Save policy.
6. Set the Lock status for this retention policy to Locked.
From Google Cloud CLI
1. To list all sinks destined to storage buckets:

```text
gcloud logging sinks list --folder=FOLDER_ID | --organization=ORGANIZATION_ID | --project=PROJECT_ID
```

2. For each storage bucket listed above, set a retention policy and lock it:

```text
gsutil retention set [TIME_DURATION] gs://[BUCKET_NAME]
gsutil retention lock gs://[BUCKET_NAME]
```

For more information, visit https://cloud.google.com/storage/docs/using-bucket-lock#set-
policy.

## 2.5 Ensure Log Metric Filter and Alerts Exist for Project Ownership Assignments/Changes (Automated)

Level: L1

From Google Cloud Console
Create the prescribed log metric:
1. Go to Logging/Logs-based Metrics by visiting
https://console.cloud.google.com/logs/metrics and click "CREATE METRIC".
2. Click the down arrow symbol on the Filter Bar at the rightmost corner and
select Convert to Advanced Filter.
3. Clear any text and add:

```text
(protoPayload.serviceName="cloudresourcemanager.googleapis.com")
AND (ProjectOwnership OR projectOwnerInvitee)
OR (protoPayload.serviceData.policyDelta.bindingDeltas.action="REMOVE"
AND protoPayload.serviceData.policyDelta.bindingDeltas.role="roles/owner")
OR (protoPayload.serviceData.policyDelta.bindingDeltas.action="ADD"
AND protoPayload.serviceData.policyDelta.bindingDeltas.role="roles/owner")
```

4. Click Submit Filter. The logs display based on the filter text entered by the
user.
5. In the Metric Editor menu on the right, fill out the name field. Set Units to 1
(default) and the Type to Counter. This ensures that the log metric counts the
number of log entries matching the advanced logs query.
6. Click Create Metric.
Create the display prescribed Alert Policy:
1. Identify the newly created metric under the section User-defined Metrics at
https://console.cloud.google.com/logs/metrics.
2. Click the 3-dot icon in the rightmost column for the desired metric and select
Create alert from Metric. A new page opens.
3. Fill out the alert policy configuration and click Save. Choose the alerting
threshold and configuration that makes sense for the user's organization. For
example, a threshold of zero(0) for the most recent value will ensure that a
notification is triggered for every owner change in the project:

```text
Set `Aggregator` to `Count`
Set `Configuration`:
- Condition: above
- Threshold: 0
- For: most recent value
```

4. Configure the desired notifications channels in the section Notifications.
5. Name the policy and click Save.
From Google Cloud CLI
Create a prescribed Log Metric:
• Use the command: gcloud beta logging metrics create
• Reference for Command Usage:
https://cloud.google.com/sdk/gcloud/reference/beta/logging/metrics/create
Create prescribed Alert Policy
• Use the command: gcloud alpha monitoring policies create
• Reference for Command Usage:
https://cloud.google.com/sdk/gcloud/reference/alpha/monitoring/policies/create

## 2.6 Ensure That the Log Metric Filter and Alerts Exist for Audit Configuration Changes (Automated)

Level: L1

From Google Cloud Console
Create the prescribed log metric:
1. Go to Logging/Logs-based Metrics by visiting
https://console.cloud.google.com/logs/metrics and click "CREATE METRIC".
2. Click the down arrow symbol on the Filter Bar at the rightmost corner and
select Convert to Advanced Filter.
3. Clear any text and add:

```text
protoPayload.methodName="SetIamPolicy" AND protoPayload.serviceData.policyDelta.auditConfigDeltas:*
```

4. Click Submit Filter. Display logs appear based on the filter text entered by
the user.
5. In the Metric Editor menu on the right, fill out the name field. Set Units to 1
(default) and Type to Counter. This will ensure that the log metric counts the
number of log entries matching the user's advanced logs query.
6. Click Create Metric.
Create a prescribed Alert Policy:
1. Identify the new metric the user just created, under the section User-defined
Metrics at https://console.cloud.google.com/logs/metrics.
2. Click the 3-dot icon in the rightmost column for the new metric and select
Create alert from Metric. A new page opens.
3. Fill out the alert policy configuration and click Save. Choose the alerting
threshold and configuration that makes sense for the organization. For example,
a threshold of zero(0) for the most recent value will ensure that a notification is
triggered for every owner change in the project:

```text
Set `Aggregator` to `Count`
Set `Configuration`:
- Condition: above
- Threshold: 0
- For: most recent value
```

4. Configure the desired notifications channels in the section Notifications.
5. Name the policy and click Save.
From Google Cloud CLI
Create a prescribed Log Metric:
• Use the command: gcloud beta logging metrics create
• Reference for command usage:
https://cloud.google.com/sdk/gcloud/reference/beta/logging/metrics/create Create
prescribed Alert Policy
• Use the command: gcloud alpha monitoring policies create
• Reference for command usage:
https://cloud.google.com/sdk/gcloud/reference/alpha/monitoring/policies/create

## 2.7 Ensure That the Log Metric Filter and Alerts Exist for Custom Role Changes (Automated)

Level: L1

From Console:
Create the prescribed log metric:
1. Go to Logging/Logs-based Metrics by visiting
https://console.cloud.google.com/logs/metrics and click "CREATE METRIC".
2. Click the down arrow symbol on the Filter Bar at the rightmost corner and
select Convert to Advanced Filter.
3. Clear any text and add:

```text
resource.type="iam_role"
AND (protoPayload.methodName =  "google.iam.admin.v1.CreateRole"
OR protoPayload.methodName="google.iam.admin.v1.DeleteRole"
OR protoPayload.methodName="google.iam.admin.v1.UpdateRole"
OR protoPayload.methodName="google.iam.admin.v1.UndeleteRole")
```

1. Click Submit Filter. Display logs appear based on the filter text entered by
the user.
2. In the Metric Editor menu on the right, fill out the name field. Set Units to 1
(default) and Type to Counter. This ensures that the log metric counts the
number of log entries matching the advanced logs query.
3. Click Create Metric.
Create a prescribed Alert Policy:
1. Identify the new metric that was just created under the section User-defined
Metrics at https://console.cloud.google.com/logs/metrics.
2. Click the 3-dot icon in the rightmost column for the metric and select Create
alert from Metric. A new page displays.
3. Fill out the alert policy configuration and click Save. Choose the alerting
threshold and configuration that makes sense for the user's organization. For
example, a threshold of zero(0) for the most recent value ensures that a
notification is triggered for every owner change in the project:

```text
Set `Aggregator` to `Count`
Set `Configuration`:
- Condition: above
- Threshold: 0
- For: most recent value
```

1. Configure the desired notification channels in the section Notifications.
2. Name the policy and click Save.
From Google Cloud CLI
Create the prescribed Log Metric:
• Use the command: gcloud logging metrics create
Create the prescribed Alert Policy:
• Use the command: gcloud alpha monitoring policies create \<policy name\>

## 2.8 Ensure That the Log Metric Filter and Alerts Exist for VPC Network Firewall Rule Changes (Automated)

Level: L2

From Google Cloud Console
Create the prescribed log metric:
1. Go to Logging/Logs-based Metrics by visiting
https://console.cloud.google.com/logs/metrics and click "CREATE METRIC".
2. Click the down arrow symbol on the Filter Bar at the rightmost corner and
select Convert to Advanced Filter.
3. Clear any text and add:

```text
resource.type="gce_firewall_rule"
AND (protoPayload.methodName:"compute.firewalls.patch"
OR protoPayload.methodName:"compute.firewalls.insert"
OR protoPayload.methodName:"compute.firewalls.delete")
```

4. Click Submit Filter. Display logs appear based on the filter text entered by
the user.
5. In the Metric Editor menu on the right, fill out the name field. Set Units to 1
(default) and Type to Counter. This ensures that the log metric counts the
number of log entries matching the advanced logs query.
6. Click Create Metric.
Create the prescribed Alert Policy:
1. Identify the newly created metric under the section User-defined Metrics at
https://console.cloud.google.com/logs/metrics.
2. Click the 3-dot icon in the rightmost column for the new metric and select
Create alert from Metric. A new page displays.
3. Fill out the alert policy configuration and click Save. Choose the alerting
threshold and configuration that makes sense for the user's organization. For
example, a threshold of zero(0) for the most recent value ensures that a
notification is triggered for every owner change in the project:

```text
Set `Aggregator` to `Count`
Set `Configuration`:
- Condition: above
- Threshold: 0
- For: most recent value
```

4. Configure the desired notifications channels in the section Notifications.
5. Name the policy and click Save.
From Google Cloud CLI
Create the prescribed Log Metric
• Use the command: gcloud logging metrics create
Create the prescribed alert policy:
• Use the command: gcloud alpha monitoring policies create

## 2.9 Ensure That the Log Metric Filter and Alerts Exist for VPC Network Route Changes (Automated)

Level: L2

From Google Cloud Console
Create the prescribed Log Metric:
1. Go to Logging/Logs-based Metrics by visiting
https://console.cloud.google.com/logs/metrics and click "CREATE METRIC".
2. Click the down arrow symbol on the Filter Bar at the rightmost corner and
select Convert to Advanced Filter
3. Clear any text and add:

```text
resource.type="gce_route"
AND (protoPayload.methodName:"compute.routes.delete"
OR protoPayload.methodName:"compute.routes.insert")
```

4. Click Submit Filter. Display logs appear based on the filter text entered by
the user.
5. In the Metric Editor menu on the right, fill out the name field. Set Units to 1
(default) and Type to Counter. This ensures that the log metric counts the
number of log entries matching the user's advanced logs query.
6. Click Create Metric.
Create the prescribed alert policy:
1. Identify the newly created metric under the section User-defined Metrics at
https://console.cloud.google.com/logs/metrics.
2. Click the 3-dot icon in the rightmost column for the new metric and select
Create alert from Metric. A new page displays.
3. Fill out the alert policy configuration and click Save. Choose the alerting
threshold and configuration that makes sense for the user's organization. For
example, a threshold of zero(0) for the most recent value ensures that a
notification is triggered for every owner change in the project:

```text
Set `Aggregator` to `Count`
Set `Configuration`:
- Condition: above
- Threshold: 0
- For: most recent value
```

4. Configure the desired notification channels in the section Notifications.
5. Name the policy and click Save.
From Google Cloud CLI
Create the prescribed Log Metric:
• Use the command: gcloud logging metrics create
Create the prescribed the alert policy:
• Use the command: gcloud alpha monitoring policies create

## 2.10 Ensure That the Log Metric Filter and Alerts Exist for VPC Network Changes (Automated)

Level: L2

From Google Cloud Console
Create the prescribed log metric:
1. Go to Logging/Logs-based Metrics by visiting
https://console.cloud.google.com/logs/metrics and click "CREATE METRIC".
2. Click the down arrow symbol on Filter Bar at the rightmost corner and select
Convert to Advanced Filter.
3. Clear any text and add:

```text
resource.type="gce_network"
AND (protoPayload.methodName:"compute.networks.insert"
OR protoPayload.methodName:"compute.networks.patch"
OR protoPayload.methodName:"compute.networks.delete"
OR protoPayload.methodName:"compute.networks.removePeering"
OR protoPayload.methodName:"compute.networks.addPeering")
```

4. Click Submit Filter. Display logs appear based on the filter text entered by
the user.
5. In the Metric Editor menu on the right, fill out the name field. Set Units to 1
(default) and Type to Counter. This ensures that the log metric counts the
number of log entries matching the user's advanced logs query.
6. Click Create Metric.
Create the prescribed alert policy:
1. Identify the newly created metric under the section User-defined Metrics at
https://console.cloud.google.com/logs/metrics.
2. Click the 3-dot icon in the rightmost column for the new metric and select
Create alert from Metric. A new page appears.
3. Fill out the alert policy configuration and click Save. Choose the alerting
threshold and configuration that makes sense for the user's organization. For
example, a threshold of 0 for the most recent value will ensure that a notification
is triggered for every owner change in the project:

```text
Set `Aggregator` to `Count`
Set `Configuration`:
- Condition: above
- Threshold: 0
- For: most recent value
```

4. Configure the desired notification channels in the section Notifications.
5. Name the policy and click Save.
From Google Cloud CLI
Create the prescribed Log Metric:
• Use the command: gcloud logging metrics create
Create the prescribed alert policy:
• Use the command: gcloud alpha monitoring policies create

## 2.11 Ensure That the Log Metric Filter and Alerts Exist for Cloud Storage IAM Permission Changes (Automated)

Level: L2

From Google Cloud Console
Create the prescribed log metric:
1. Go to Logging/Logs-based Metrics by visiting
https://console.cloud.google.com/logs/metrics and click "CREATE METRIC".
2. Click the down arrow symbol on the Filter Bar at the rightmost corner and
select Convert to Advanced Filter.
3. Clear any text and add:

```text
resource.type="gcs_bucket"
AND protoPayload.methodName="storage.setIamPermissions"
```

4. Click Submit Filter. Display logs appear based on the filter text entered by
the user.
5. In the Metric Editor menu on right, fill out the name field. Set Units to 1
(default) and Type to Counter. This ensures that the log metric counts the
number of log entries matching the user's advanced logs query.
6. Click Create Metric.
Create the prescribed Alert Policy:
1. Identify the newly created metric under the section User-defined Metrics at
https://console.cloud.google.com/logs/metrics.
2. Click the 3-dot icon in the rightmost column for the new metric and select
Create alert from Metric. A new page appears.
3. Fill out the alert policy configuration and click Save. Choose the alerting
threshold and configuration that makes sense for the user's organization. For
example, a threshold of zero(0) for the most recent value will ensure that a
notification is triggered for every owner change in the project:

```text
Set `Aggregator` to `Count`
Set `Configuration`:
- Condition: above
- Threshold: 0
- For: most recent value
```

4. Configure the desired notifications channels in the section Notifications.
5. Name the policy and click Save.
From Google Cloud CLI
Create the prescribed Log Metric:
• Use the command: gcloud beta logging metrics create
Create the prescribed alert policy:
• Use the command: gcloud alpha monitoring policies create

## 2.12 Ensure That the Log Metric Filter and Alerts Exist for SQL Instance Configuration Changes (Automated)

Level: L2

From Google Cloud Console
Create the prescribed Log Metric:
1. Go to Logging/Logs-based Metrics by visiting
https://console.cloud.google.com/logs/metrics and click "CREATE METRIC".
2. Click the down arrow symbol on the Filter Bar at the rightmost corner and
select Convert to Advanced Filter.
3. Clear any text and add:

```text
protoPayload.methodName="cloudsql.instances.update"
```

4. Click Submit Filter. Display logs appear based on the filter text entered by
the user.
5. In the Metric Editor menu on right, fill out the name field. Set Units to 1
(default) and Type to Counter. This ensures that the log metric counts the
number of log entries matching the user's advanced logs query.
6. Click Create Metric.
Create the prescribed alert policy:
1. Identify the newly created metric under the section User-defined Metrics at
https://console.cloud.google.com/logs/metrics.
2. Click the 3-dot icon in the rightmost column for the new metric and select
Create alert from Metric. A new page appears.
3. Fill out the alert policy configuration and click Save. Choose the alerting
threshold and configuration that makes sense for the user's organization. For
example, a threshold of zero(0) for the most recent value will ensure that a
notification is triggered for every owner change in the user's project:

```text
Set `Aggregator` to `Count`
Set `Configuration`:
- Condition: above
- Threshold: 0
- For: most recent value
```

4. Configure the desired notification channels in the section Notifications.
5. Name the policy and click Save.
From Google Cloud CLI
Create the prescribed log metric:
• Use the command: gcloud logging metrics create
Create the prescribed alert policy:
• Use the command: gcloud alpha monitoring policies create
• Reference for command usage:
https://cloud.google.com/sdk/gcloud/reference/alpha/monitoring/policies/create

## 2.13 Ensure That Cloud DNS Logging Is Enabled for All VPC Networks (Automated)

Level: L1

From Google Cloud CLI
Add New DNS Policy With Logging Enabled
For each VPC network that needs a DNS policy with logging enabled:

```text
gcloud dns policies create enable-dns-logging --enable-logging --description="Enable DNS Logging" --networks=VPC_NETWORK_NAME
```

The VPC_NETWORK_NAME can be one or more networks in comma-separated list
Enable Logging for Existing DNS Policy
For each VPC network that has an existing DNS policy that needs logging enabled:

```text
gcloud dns policies update POLICY_NAME --enable-logging --networks=VPC_NETWORK_NAME
```

The VPC_NETWORK_NAME can be one or more networks in comma-separated list

## 2.14 Ensure Cloud Asset Inventory Is Enabled (Automated)

Level: L1

From Google Cloud Console
Enable the Cloud Asset API:
1. Go to API & Services/Library by visiting
https://console.cloud.google.com/apis/library
2. Search for Cloud Asset API and select the result for Cloud Asset API
3. Click the ENABLE button.
From Google Cloud CLI
Enable the Cloud Asset API:
1. Enable the Cloud Asset API through the services interface:

```text
gcloud services enable cloudasset.googleapis.com
```

## 2.15 Ensure 'Access Transparency' is 'Enabled' (Manual)

Level: L2

From Google Cloud Console
Add privileges to enable Access Transparency
1. From the Google Cloud Home, within the project you wish to check, click on the
Navigation hamburger menu in the top left. Hover over the 'IAM and Admin'.
Select IAM in the top of the column that opens.
2. Click the blue button the says +add at the top of the screen.
3. In the principals field, select a user or group by typing in their associated
email address.
4. Click on the role field to expand it. In the filter field enter Access
Transparency Admin and select it.
5. Click save.
Verify that the Google Cloud project is associated with a billing account
1. From the Google Cloud Home, click on the Navigation hamburger menu in the
top left. Select Billing.
2. If you see This project is not associated with a billing
account you will need to enter billing information or switch to a project with a
billing account.
Enable Access Transparency
1. From the Google Cloud Home, click on the Navigation hamburger menu in the
top left. Hover over the IAM & Admin Menu. Select settings in the middle of
the column that opens.
2. Click the blue button labeled Enable Access Transparency for
Organization

## 2.16 Ensure 'Access Approval' is 'Enabled' (Manual)

Level: L2

From Google Cloud Console
1. From the Google Cloud Home, within the project you wish to enable, click on the
Navigation hamburger menu in the top left. Hover over the Security Menu.
Select Access Approval in the middle of the column that opens.
2. The status will be displayed here. On this screen, there is an option to click
Enroll. If it is greyed out and you see an error bar at the top of the screen that
says Access Transparency is not enabled please view the
corresponding reference within this section to enable it.
3. In the second screen click Enroll.
Grant an IAM Group or User the role with permissions to Add Users to be Access
Approval message Recipients
1. From the Google Cloud Home, within the project you wish to enable, click on the
Navigation hamburger menu in the top left. Hover over the IAM and Admin.
Select IAM in the middle of the column that opens.
2. Click the blue button the says + ADD at the top of the screen.
3. In the principals field, select a user or group by typing in their associated
email address.
4. Click on the role field to expand it. In the filter field enter Access Approval
Approver and select it.
5. Click save.
Add a Group or User as an Approver for Access Approval Requests
1. As a user with the Access Approval Approver permission, within the project
where you wish to add an email address to which request will be sent, click on
the Navigation hamburger menu in the top left. Hover over the Security Menu.
Select Access Approval in the middle of the column that opens.
2. Click Manage Settings
3. Under Set up approval notifications, enter the email address
associated with a Google Cloud User or Group you wish to send Access
Approval requests to. All future access approvals will be sent as emails to this
address.
From Google Cloud CLI
1. To update all services in an entire project, run the following command from an
account that has permissions as an 'Approver for Access Approval Requests'

```text
gcloud access-approval settings update --project=<project name> --enrolled_services=all --notification_emails='<email recipient for access approval
requests>@<domain name>'
```

## 2.17 Ensure Logging is enabled for HTTP(S) Load Balancer (Automated)

Level: L2

From Google Cloud Console
1. From Google Cloud home open the Navigation Menu in the top left.
2. Under the Networking heading select Network services.
3. Select the HTTPS load-balancer you wish to audit.
4. Select Edit then Backend Configuration.
5. Select Edit on the corresponding backend service.
6. Click Enable Logging.
7. Set Sample Rate to a desired value. This is a percentage as a decimal point.
1.0 is 100%.
From Google Cloud CLI
1. Run the following command

```text
gcloud compute backend-services update <serviceName> --region=REGION --enable-logging --logging-sample-rate=<percentageAsADecimal>
```

## 3.1 Ensure That the Default Network Does Not Exist in a Project (Automated)

Level: L2

From Google Cloud Console
1. Go to the VPC networks page by visiting:
https://console.cloud.google.com/networking/networks/list.
2. Click the network named default.
3. On the network detail page, click EDIT.
4. Click DELETE VPC NETWORK.
5. If needed, create a new network to replace the default network.
From Google Cloud CLI
For each Google Cloud Platform project,
1. Delete the default network:

```text
gcloud compute networks delete default
```

2. If needed, create a new network to replace it:

```text
gcloud compute networks create NETWORK_NAME
```

Prevention:
The user can prevent the default network and its insecure default firewall rules from
being created by setting up an Organization Policy to Skip default network
creation at https://console.cloud.google.com/iam-admin/orgpolicies/compute-
skipDefaultNetworkCreation.

## 3.2 Ensure Legacy Networks Do Not Exist for Older Projects (Automated)

Level: L1

From Google Cloud CLI
1.Create a new non-legacy network

```text
gcloud compute networks create <NEW_NETWORK_NAME> --subnet-mode=custom --project=<PROJECT_ID>
```

2.Create required subnets (for custom mode networks)

```text
gcloud compute networks subnets create <SUBNET_NAME> \
    --network=<NEW_NETWORK_NAME> \
    --region=<REGION> \
    --range=<IP_CIDR_RANGE> \
    --project=<PROJECT_ID>
```

3.Migrate existing resources
• Compute Engine VMs: Create new VMs in the new network or use the gcloud
compute instances move command (if supported)
• Firewall rules: Recreate required firewall rules
• Routes: Recreate any custom routes
• Cloud VPN / Cloud Interconnect: Reconfigure to use the new network
4.Verify no resources remain in the legacy network

```text
gcloud compute instances list --filter="network=<LEGACY_NETWORK_NAME>" --project=<PROJECT_ID>
```

5. Delete the legacy network

```text
gcloud compute networks delete <LEGACY_NETWORK_NAME> --project=<PROJECT_ID>
```

## 3.3 Ensure That DNSSEC Is Enabled for Cloud DNS (Automated)

Level: L1

From Google Cloud Console
1. Go to Cloud DNS by visiting https://console.cloud.google.com/net-
services/dns/zones.
2. For each zone of Type Public, set DNSSEC to On.
From Google Cloud CLI
Use the below command to enable DNSSEC for Cloud DNS Zone Name.

```text
gcloud dns managed-zones update ZONE_NAME --dnssec-state on
```

## 3.4 Ensure That RSASHA1 Is Not Used for the Key-Signing Key in Cloud DNS DNSSEC (Automated)

Level: L1

From Google Cloud CLI
1. If it is necessary to change the settings for a managed zone where it has been
enabled, DNSSEC must be turned off and re-enabled with different settings. To
turn off DNSSEC, run the following command:

```text
gcloud dns managed-zones update ZONE_NAME --dnssec-state off
```

2. To update key-signing for a reported managed DNS Zone, run the following
command:

```text
gcloud dns managed-zones update ZONE_NAME --dnssec-state on --ksk-algorithm KSK_ALGORITHM --ksk-key-length KSK_KEY_LENGTH --zsk-algorithm ZSK_ALGORITHM --zsk-key-length ZSK_KEY_LENGTH --denial-of-existence DENIAL_OF_EXISTENCE
```

Supported algorithm options and key lengths are as follows.

```text
Algorithm                        KSK Length               ZSK Length
---------                        ----------               ----------
RSASHA1                          1024,2048                1024,2048
RSASHA256                        1024,2048                1024,2048
RSASHA512                        1024,2048                1024,2048
ECDSAP256SHA256                  256                      256
ECDSAP384SHA384                  384                      384
```

## 3.5 Ensure That RSASHA1 Is Not Used for the Zone-Signing Key in Cloud DNS DNSSEC (Automated)

Level: L1

From Google Cloud CLI
1. If the need exists to change the settings for a managed zone where it has been
enabled, DNSSEC must be turned off and then re-enabled with different settings.
To turn off DNSSEC, run following command:

```text
gcloud dns managed-zones update ZONE_NAME --dnssec-state off
```

2. To update zone-signing for a reported managed DNS Zone, run the following
command:

```text
gcloud dns managed-zones update ZONE_NAME --dnssec-state on --ksk-algorithm KSK_ALGORITHM --ksk-key-length KSK_KEY_LENGTH --zsk-algorithm ZSK_ALGORITHM --zsk-key-length ZSK_KEY_LENGTH --denial-of-existence DENIAL_OF_EXISTENCE
```

Supported algorithm options and key lengths are as follows.

```text
Algorithm                 KSK Length            ZSK Length
---------                 ----------            ----------
RSASHA1                   1024,2048             1024,2048
RSASHA256                 1024,2048             1024,2048
RSASHA512                 1024,2048             1024,2048
ECDSAP256SHA256           256                   384
ECDSAP384SHA384           384                   384
```

## 3.6 Ensure That SSH Access Is Restricted From the Internet (Automated)

Level: L2

From Google Cloud Console
1. Go to VPC Network.
2. Go to the Firewall Rules.
3. Click the Firewall Rule you want to modify.
4. Click Edit.
5. Modify Source IP ranges to specific IP.
6. Click Save.
From Google Cloud CLI
1.Update the Firewall rule with the new SOURCE_RANGE from the below command:

```text
gcloud compute firewall-rules update FirewallName --allow=[PROTOCOL[:PORT[-PORT]],...] --source-ranges=[CIDR_RANGE,...]
```

## 3.7 Ensure That RDP Access Is Restricted From the Internet (Automated)

Level: L2

From Google Cloud Console
1. Go to VPC Network.
2. Go to the Firewall Rules.
3. Click the Firewall Rule to be modified.
4. Click Edit.
5. Modify Source IP ranges to specific IP.
6. Click Save.
From Google Cloud CLI
1.Update RDP Firewall rule with new SOURCE_RANGE from the below command:

```text
gcloud compute firewall-rules update FirewallName --allow=[PROTOCOL[:PORT[-PORT]],...] --source-ranges=[CIDR_RANGE,...]
```

## 3.8 Ensure VPC Service Controls Is Enabled for Supported Google Cloud Services (Manual)

Level: L2

Note: The following remediation instructions use Cloud Storage (GCS) as an example.
Similar steps should be followed for other services supported by VPC Service Controls
(BigQuery, Cloud SQL, Bigtable, etc.) by substituting the appropriate service API and
project resources.
From Google Cloud CLI
1: Create an Access Context Manager Policy:

```text
# Check if policy exists
gcloud access-context-manager policies list --organization=<ORG_ID>
# If no policy exists, create one
gcloud access-context-manager policies create \
  --organization=<ORG_ID> \
  --title="VPC Service Controls Policy"
```

2. Create a Service Perimeter to protect Cloud Storage buckets:

```text
# Get policy ID
POLICY_ID=$(gcloud access-context-manager policies list \
  --organization=<ORG_ID> \
  --format="value(name)")
# Create perimeter in dry-run mode first
gcloud access-context-manager perimeters create <PERIMETER_NAME> \
  --title="Production Data Perimeter" \
  --resources=projects/<PROJECT_NUMBER> \
  --restricted-services=storage.googleapis.com \
  --policy=${POLICY_ID} \
  --perimeter-type=regular \
  --async
```

3. Add multiple projects and services to the perimeter:

```text
gcloud access-context-manager perimeters update <PERIMETER_NAME> \
  --add-resources=projects/<PROJECT_NUMBER_1>,projects/<PROJECT_NUMBER_2> \
  --add-restricted-services=bigquery.googleapis.com,sqladmin.googleapis.com \
  --policy=${POLICY_ID}
```

4. Test with dry-run mode before enforcement:

```text
# Create dry-run spec
gcloud access-context-manager perimeters dry-run create <PERIMETER_NAME> \
  --policy=${POLICY_ID} \
  --resources=projects/<PROJECT_NUMBER> \
  --restricted-services=storage.googleapis.com
```

5. Monitor dry-run logs to identify blocked requests:

```text
# Query VPC Service Controls logs for dry-run violations
gcloud logging read \
'protoPayload.metadata."@type"="type.googleapis.com/google.cloud.audit.VpcServiceControlAuditMetadata"
  AND protoPayload.metadata.dryRun=true' \
  --limit=50 \
  --format=json \
  --project=<PROJECT_ID>
```

6: After testing, enforce the perimeter:

```text
gcloud access-context-manager perimeters dry-run enforce <PERIMETER_NAME> \
  --policy=${POLICY_ID}
```

7: Create access levels for conditional access (optional but recommended):

```text
gcloud access-context-manager levels create <ACCESS_LEVEL_NAME> \
  --title="Corporate Network Access" \
  --basic-level-spec=<ACCESS_LEVEL_SPEC_FILE>.yaml \
  --policy=${POLICY_ID}
```

Example access level spec file (access_level.yaml):

```text
combiningFunction: AND
conditions:
  - ipSubnetworks:
      - "203.0.113.0/24"  # Corporate IP range
    members:
      - "user:admin@example.com"
```

Then add the access level to the perimeter:

```text
gcloud access-context-manager perimeters update <PERIMETER_NAME> \
  --add-access-levels=<ACCESS_LEVEL_NAME> \
  --policy=${POLICY_ID}
```

## 3.9 Ensure Private Service Connect is Used for Access to Google APIs (Manual)

Level: L2

From Google Cloud CLI
1. Create Private Service Connect endpoint for Google APIs
Reserve an internal IP address for the PSC endpoint:

```text
gcloud compute addresses create psc-apis-endpoint \
  --global \
  --purpose=PRIVATE_SERVICE_CONNECT \
  --addresses=192.168.1.5 \
  --network=projects/PROJECT_ID/global/networks/VPC_NAME
```

• Choose an IP address from RFC 1918 private range that doesn't conflict with
existing subnet ranges in your VPC. Use gcloud compute networks
subnets list --network=VPC_NAME to check existing subnet ranges.
2. Create the PSC endpoint forwarding rule targeting Google's all-apis service
attachment:

```text
gcloud compute forwarding-rules create pscapis \
  --global \
  --network=VPC_NAME \
  --address=psc-apis-endpoint \
  --target-google-apis-bundle=all-apis
```

3. Configure DNS to resolve googleapis.com to PSC endpoint
Create a private DNS zone for googleapis.com:

```text
gcloud dns managed-zones create googleapis-private-zone \
  --description="Private zone for googleapis.com" \
  --dns-name=googleapis.com. \
  --networks=VPC_NAME \
  --visibility=private
```

Add wildcard A record pointing to the PSC endpoint IP:

```text
gcloud dns record-sets create '*.googleapis.com.' \
  --zone=googleapis-private-zone \
  --type=A \
  --ttl=300 \
  --rrdatas=192.168.1.5
```

• Replace 192.168.1.5 with the PSC endpoint IP from Step 1.
• Optional: If your organization uses Container Registry (gcr.io) or Artifact Registry
(pkg.dev), create additional DNS zones following the same pattern:
4. Configure VPC firewall rules to restrict PSC endpoint access
Create firewall rule allowing only specific subnets to access the PSC endpoint:

```text
gcloud compute firewall-rules create allow-psc-apis-from-app-subnet \
  --network=VPC_NAME \
  --allow=tcp:443 \
  --source-ranges=10.0.0.0/24 \
  --destination-ranges=192.168.1.5/32 \
  --description="Allow HTTPS to PSC endpoint from application subnet only"
```

• Adjust --source-ranges to match your application subnet CIDR.
• Use --source-tags for tag-based restrictions.
5. Test connectivity from a VM
From a VM in the VPC (without external IP), test that Google API calls resolve to the
private PSC endpoint:

```text
# Test DNS resolution using getent
getent hosts storage.googleapis.com
# Should return: 192.168.1.5 storage.googleapis.com (PSC endpoint IP, not public IP)
# Test Cloud Storage access
gsutil ls gs://BUCKET_NAME
# Should succeed without requiring external IP or NAT gateway
```

6. Remove NAT gateway or external IPs (after validation)
Once PSC connectivity is validated, remove unnecessary NAT gateways or external IPs
that were previously required for Google API access.

## 3.10 Ensure that VPC Flow Logs is Enabled for Every Subnet in a VPC Network (Automated)

Level: L2

From Google Cloud Console
1. Go to the VPC network GCP Console visiting
https://console.cloud.google.com/networking/networks/list
2. Click the name of a subnet, The Subnet details page displays.
3. Click the EDIT button.
4. Set Flow Logs to On.
5. Expand the Configure Logs section.
6. Set Aggregation Interval to 5 SEC.
7. Check the box beside Include metadata.
8. Set Sample rate to 100.
9. Click Save.
Note: It is not possible to configure a Log filter from the console.
From Google Cloud CLI
1. To enable VPC Flow Logs for a network subnet, run the following command:

```text
gcloud compute networks subnets update [SUBNET_NAME] --region [REGION] --enable-flow-logs --logging-aggregation-interval=interval-5-sec --logging-flow-sampling=1 --logging-metadata=include-all
```

2.Verify a specific subnet:

```text
gcloud compute networks subnets describe SUBNET_NAME \
  --region=REGION \
  --format="get(logConfig.enable,logConfig.flowSampling
```

## 3.11 Ensure No HTTPS or SSL Proxy Load Balancers Permit SSL Policies With Weak Cipher Suites (Manual)

Level: L1

From Google Cloud Console
If the TargetSSLProxy or TargetHttpsProxy does not have an SSL policy configured,
create a new SSL policy. Otherwise, modify the existing insecure policy.
1. Navigate to the SSL Policies page by visiting:
https://console.cloud.google.com/net-security/sslpolicies
2. Click on the name of the insecure policy to go to its SSL policy details
page.
3. Click EDIT.
4. Set Minimum TLS version to TLS 1.2.
5. Set Profile to Modern or Restricted.
6. Alternatively, if teh user selects the profile Custom, make sure that the following
features are disabled:

```text
TLS_RSA_WITH_AES_128_GCM_SHA256
TLS_RSA_WITH_AES_256_GCM_SHA384
TLS_RSA_WITH_AES_128_CBC_SHA
TLS_RSA_WITH_AES_256_CBC_SHA
TLS_RSA_WITH_3DES_EDE_CBC_SHA
```

From Google Cloud CLI
1. For each insecure SSL policy, update it to use secure cyphers:

```text
gcloud compute ssl-policies update NAME [--profile COMPATIBLE|MODERN|RESTRICTED|CUSTOM] --min-tls-version 1.2 [--custom-features FEATURES]
```

2. If the target proxy has a GCP default SSL policy, use the following command
corresponding to the proxy type to update it.

```text
gcloud compute target-ssl-proxies update TARGET_SSL_PROXY_NAME --ssl-policy SSL_POLICY_NAME
gcloud compute target-https-proxies update TARGET_HTTPS_POLICY_NAME --ssl-policy SSL_POLICY_NAME
```

## 3.12 Use Identity Aware Proxy (IAP) to Ensure Only Traffic From Google IP Addresses are 'Allowed' (Manual)

Level: L2

From Google Cloud Console
1. Go to the Cloud Console VPC network \> Firewall rules.
2. Select the checkbox next to the following rules:
• default-allow-http
• default-allow-https
• default-allow-internal
3. Click Delete.
4. Click Create firewall rule and set the following values:
• Name: allow-iap-traffic
• Targets: All instances in the network
• Source IP ranges (press Enter after you paste each value in the box, copy
each full CIDR IP address):
• IAP Proxy Addresses 35.235.240.0/20
• Google Health Check 130.211.0.0/22
• Google Health Check 35.191.0.0/16
• Protocols and ports:
• Specified protocols and ports required for access and management
of your app. For example most health check connection protocols
would be covered by;
• tcp:80 (Default HTTP Health Check port)
• tcp:443 (Default HTTPS Health Check port) Note: if you have
custom ports used by your load balancers, you will need to list
them here
5. When you're finished updating values, click Create.

## 4.1 Ensure That Instances Are Not Configured To Use the Default Service Account (Automated)

Level: L1

From Google Cloud Console
1. Go to the VM instances page by visiting:
https://console.cloud.google.com/compute/instances.
2. Click on the instance name to go to its VM instance details page.
3. Click STOP and then click EDIT.
4. Under the section API and identity management, select a service account
other than the default Compute Engine service account. You may first need to
create a new service account.
5. Click Save and then click START.
From Google Cloud CLI
1. Stop the instance:

```text
gcloud compute instances stop <INSTANCE_NAME>
```

2. Update the instance:

```text
gcloud compute instances set-service-account <INSTANCE_NAME> --service-account=<SERVICE_ACCOUNT>
```

3. Restart the instance:

```text
gcloud compute instances start <INSTANCE_NAME>
```

## 4.2 Ensure That Instances Are Not Configured To Use the Default Service Account With Full Access to All Cloud APIs (Automated)

Level: L1

From Google Cloud Console
1. Go to the VM instances page by visiting:
https://console.cloud.google.com/compute/instances.
2. Click on the impacted VM instance.
3. If the instance is not stopped, click the Stop button. Wait for the instance to be
stopped.
4. Next, click the Edit button.
5. Scroll down to the Service Account section.
6. Select a different service account or ensure that Allow full access to all
Cloud APIs is not selected.
7. Click the Save button to save your changes and then click START.
From Google Cloud CLI
1. Stop the instance:

```text
gcloud compute instances stop <INSTANCE_NAME>
```

2. Update the instance:

```text
gcloud compute instances set-service-account <INSTANCE_NAME> --service-account=<SERVICE_ACCOUNT> --scopes [SCOPE1, SCOPE2...]
```

3. Restart the instance:

```text
gcloud compute instances start <INSTANCE_NAME>
```

## 4.3 Ensure “Block Project-Wide SSH Keys” Is Enabled for VM Instances (Automated)

Level: L1

From Google Cloud Console
1. Go to the VM instances page by visiting:
https://console.cloud.google.com/compute/instances. It will list all the instances in
your project.
2. Click on the name of the Impacted instance
3. Click Edit in the toolbar
4. Under SSH Keys, go to the Block project-wide SSH keys checkbox
5. To block users with project-wide SSH keys from connecting to this instance,
select Block project-wide SSH keys
6. Click Save at the bottom of the page
7. Repeat steps for every impacted Instance
From Google Cloud CLI
To block project-wide public SSH keys, set the metadata value to TRUE:

```text
gcloud compute instances add-metadata <INSTANCE_NAME> --metadata block-project-ssh-keys=TRUE
```

## 4.4 Ensure Oslogin Is Enabled for a Project (Automated)

Level: L1

From Google Cloud Console
1. Go to the VM compute metadata page by visiting:
https://console.cloud.google.com/compute/metadata.
2. Click Edit.
3. Add a metadata entry where the key is enable-oslogin and the value is TRUE.
4. Click Save to apply the changes.
5. For every instance that overrides the project setting, go to the VM Instances
page at https://console.cloud.google.com/compute/instances.
6. Click the name of the instance on which you want to remove the metadata value.
7. At the top of the instance details page, click Edit to edit the instance settings.
8. Under Custom metadata, remove any entry with key enable-oslogin and
the value is FALSE
9. At the bottom of the instance details page, click Save to apply your changes to
the instance.
From Google Cloud CLI
1. Configure oslogin on the project:

```text
gcloud compute project-info add-metadata --metadata enable-oslogin=TRUE
```

2. Remove instance metadata that overrides the project setting.

```text
gcloud compute instances remove-metadata <INSTANCE_NAME> --keys=enable-oslogin
```

Optionally, you can enable two factor authentication for OS login. For more information,
see: https://cloud.google.com/compute/docs/oslogin/setup-two-factor-authentication.

## 4.5 Ensure ‘Enable Connecting to Serial Ports’ Is Not Enabled for VM Instance (Automated)

Level: L1

From Google Cloud Console
1. Login to Google Cloud console
2. Go to Computer Engine
3. Go to VM instances
4. Click on the Specific VM
5. Click EDIT
6. Unselect Enable connecting to serial ports below Remote access
block.
7. Click Save
From Google Cloud CLI
Use the below command to disable

```text
gcloud compute instances add-metadata <INSTANCE_NAME> --zone=<ZONE> --metadata=serial-port-enable=false
```

or

```text
gcloud compute instances add-metadata <INSTANCE_NAME> --zone=<ZONE> --metadata=serial-port-enable=0
```

Prevention:
You can prevent VMs from having serial port access enable by Disable VM serial
port access organization policy:
https://console.cloud.google.com/iam-admin/orgpolicies/compute-
disableSerialPortAccess.

## 4.6 Ensure That IP Forwarding Is Not Enabled on Instances (Automated)

Level: L1

You only edit the canIpForward setting at instance creation or using CLI.
From Google Cloud CLI
1. Use the instances export command to export the existing instance properties:

```text
gcloud compute instances export <INSTANCE_NAME> \
    --project <PROJECT_ID> \
    --zone <ZONE> \
    --destination=<FILE_PATH>
```

NoteReplace the following:
INSTANCE_NAME the name for the instance that you want to export.
PROJECT_ID: the project ID for this request.
ZONE: the zone for this instance.
FILE_PATH: the output path where you want to save the instance configuration file on
your local workstation.
2. Use a text editor to modify this file
Replace
canIpForward: true
with
canIpForward: false
3. Run this command to import the file you just modified

```text
gcloud compute instances update-from-file INSTANCE_NAME \
    --project PROJECT_ID \
    --zone ZONE \
    --source=FILE_PATH \
    --most-disruptive-allowed-action=REFRESH
```

If the update request is valid and the required resources are available, the instance
update process begins. You can monitor the status of this operation by viewing the audit
logs.
This update requires only a REFRESH not a full restart.

## 4.7 Ensure VM Disks for Critical VMs Are Encrypted With Customer-Supplied Encryption Keys (CSEK) (Automated)

Level: L2

Currently there is no way to update the encryption of an existing disk. Therefore you
should create a new disk with Encryption set to Customer supplied.
From Google Cloud Console
1. Go to Compute Engine Disks by visiting:
https://console.cloud.google.com/compute/disks.
2. Click CREATE DISK.
3. Set Encryption type to Customer supplied,
4. Provide the Key in the box.
5. Select Wrapped key.
6. Click Create.
From Google Cloud CLI
In the gcloud compute tool, encrypt a disk using the --csek-key-file flag during instance
creation. If you are using an RSA-wrapped key, use the gcloud beta component:

```text
gcloud compute instances create <INSTANCE_NAME> --csek-key-file <example-file.json>
```

To encrypt a standalone persistent disk:

```text
gcloud compute disks create <DISK_NAME> --csek-key-file <example-file.json>
```

## 4.8 Ensure Compute Instances Are Launched With Shielded VM Enabled (Automated)

Level: L2

To be able turn on Shielded VM on an instance, your instance must use an image
with Shielded VM support.
From Google Cloud Console
1. Go to the VM instances page by visiting:
https://console.cloud.google.com/compute/instances.
2. Click on the instance name to see its VM instance details page.
3. Click STOP to stop the instance.
4. When the instance has stopped, click EDIT.
5. In the Shielded VM section, select Turn on vTPM and Turn on Integrity
Monitoring.
6. Optionally, if you do not use any custom or unsigned drivers on the instance, also
select Turn on Secure Boot.
7. Click the Save button to modify the instance and then click START to restart it.
From Google Cloud CLI
You can only enable Shielded VM options on instances that have Shielded VM support.
For a list of Shielded VM public images, run the gcloud compute images list command
with the following flags:

```text
gcloud compute images list --project gce-uefi-images --no-standard-images
```

1. Stop the instance:

```text
gcloud compute instances stop <INSTANCE_NAME>
```

2. Update the instance:

```text
gcloud compute instances update <INSTANCE_NAME> --shielded-vtpm --shielded-vm-integrity-monitoring
```

3. Optionally, if you do not use any custom or unsigned drivers on the instance, also
turn on secure boot.

```text
gcloud compute instances update <INSTANCE_NAME> --shielded-vm-secure-boot
```

4. Restart the instance:

```text
gcloud compute instances start <INSTANCE_NAME>
```

Prevention:
You can ensure that all new VMs will be created with Shielded VM enabled by setting
up an Organization Policy to for Shielded VM at
https://console.cloud.google.com/iam-admin/orgpolicies/compute-requireShieldedVm.
Learn more at: https://cloud.google.com/security/shielded-cloud/shielded-
vm#organization-policy-constraint.

## 4.9 Ensure That Compute Instances Do Not Have Public IP Addresses (Automated)

Level: L2

From Google Cloud Console
1. Go to the VM instances page by visiting:
https://console.cloud.google.com/compute/instances.
2. Click on the instance name to go the the Instance detail page.
3. Click Edit.
4. For each Network interface, ensure that External IP is set to None.
5. Click Done and then click Save.
From Google Cloud CLI
1. Describe the instance properties:

```text
gcloud compute instances describe <INSTANCE_NAME> --zone=<ZONE>
```

2. Identify the access config name that contains the external IP address. This
access config appears in the following format:

```text
networkInterfaces:
- accessConfigs:
 - kind: compute#accessConfig
   name: External NAT
   natIP: 130.211.181.55
   type: ONE_TO_ONE_NAT
```

3. Delete the access config.

```text
gcloud compute instances delete-access-config <INSTANCE_NAME> --zone=<ZONE> --access-config-name <ACCESS_CONFIG_NAME>
```

In the above example, the ACCESS_CONFIG_NAME is External NAT. The name of
your access config might be different.
Prevention: You can configure the Define allowed external IPs for VM
instances Organization Policy to prevent VMs from being configured with public IP
addresses. Learn more at: https://console.cloud.google.com/orgpolicies/compute-
vmExternalIpAccess

## 4.10 Ensure That App Engine Applications Enforce HTTPS Connections (Manual)

Level: L2

Add a line to the app.yaml file controlling the application which enforces secure
connections. For example

```text
handlers:
- url: /.*
  **secure: always**
  redirect_http_response_code: 301
  script: auto
```

[https://cloud.google.com/appengine/docs/standard/python3/config/appref]

## 4.11 Ensure That Compute Instances Have Confidential Computing Enabled (Automated)

Level: L2

Confidential Computing can only be enabled when an instance is created. You must
delete the current instance and create a new one.
From Google Cloud Console
1. Go to the VM instances page by visiting:
https://console.cloud.google.com/compute/instances.
2. Click CREATE INSTANCE.
3. Fill out the desired configuration for your instance.
4. Under the Confidential VM service section, check the option Enable the
Confidential Computing service on this VM instance.
5. Click Create.
From Google Cloud CLI
Create a new instance with Confidential Compute enabled.

```text
gcloud compute instances create <INSTANCE_NAME>   --zone <ZONE>   --confidential-compute  --maintenance-policy=TERMINATE
```

## 4.12 Ensure the Latest Operating System Updates Are Installed On Your Virtual Machines in All Projects (Manual)

Level: L2

From Google Cloud Console
Enabling OS Patch Management on a Project by Project Basis
Install OS Config API for the Project
1. Navigate into a project. In the expanded portal menu located at the top left of the
screen hover over "APIs & Services". Then in the menu right of that select "API
Libraries"
2. Search for "VM Manager (OS Config API) or scroll down in the left hand column
and select the filter labeled "Compute" where it is the last listed. Open this API.
3. Click the blue 'Enable' button.
Add MetaData Tags for OSConfig Parsing
1. From the main Google Cloud console, open the portal menu in the top left.
Mouse over Computer Engine to expand the menu next to it.
2. Under the "Settings" heading, select "Metadata".
3. In this view there will be a list of the project wide metadata tags for VMs. Click
edit and 'add item' in the key column type 'enable-osconfig' and in the value
column set it to 'true'.
From Command Line
1. For project wide tagging, run the following command

```text
gcloud compute project-info add-metadata \
  --project <PROJECT_ID>\
  --metadata=enable-osconfig=TRUE
```

Please see the reference /compute/docs/troubleshooting/vm-manager/verify-
setup#metadata-enabled at the bottom for more options like instance specific tagging.
Note: Adding a new tag via commandline may overwrite existing tags. You will need to
do this at a time of low usage for the least impact.
Install and Start the Local OSConfig for Data Parsing
There is no way to centrally manage or start the Local OSConfig agent. Please view the
reference of manage-os#agent-install to view specific operating system commands.
Setup a project wide Service Account
Please view Recommendation 4.1 to view how to setup a service account. Rerun the
audit procedure to test if it has taken effect.
Enable NAT or Configure Private Google Access to allow Access to Public Update
Hosting
For the sake of brevity, please see the attached resources to enable NAT or Private
Google Access. Rerun the audit procedure to test if it has taken effect.
From Command Line:
Install OS Config API for the Project
1. In each project you wish to audit run gcloud services enable
osconfig.googleapis.com
Install and Start the Local OSConfig for Data Parsing
Please view the reference of manage-os#agent-install to view specific operating system
commands.
Setup a project wide Service Account
Please view Recommendation 4.1 to view how to setup a service account. Rerun the
audit procedure to test if it has taken effect.
Enable NAT or Configure Private Google Access to allow Access to Public Update
Hosting
For the sake of brevity, please see the attached resources to enable NAT or Private
Google Access. Rerun the audit procedure to test if it has taken effect.
Determine if Instances can connect to public update hosting
Linux
Debian Based Operating Systems

```text
sudo apt update
```

The output should have a numbered list of lines with Hit: URL of updates.
Redhat Based Operating Systems

```text
yum check-update
```

The output should show a list of packages that have updates available.
Windows

```text
ping http://windowsupdate.microsoft.com/
```

The ping should successfully be delivered and received.

## 5.1 Ensure That Cloud Storage Bucket Is Not Anonymously or Publicly Accessible (Automated)

Level: L1

From Google Cloud Console
1. Go to Storage browser by visiting
https://console.cloud.google.com/storage/browser.
2. Click on the bucket name to go to its Bucket details page.
3. Click on the Permissions tab.
4. Click Delete button in front of allUsers and allAuthenticatedUsers to
remove that particular role assignment.
From Google Cloud CLI
Remove allUsers and allAuthenticatedUsers access.

```text
gsutil iam ch -d allUsers gs://BUCKET_NAME
gsutil iam ch -d allAuthenticatedUsers gs://BUCKET_NAME
```

Prevention:
You can prevent Storage buckets from becoming publicly accessible by setting up the
Domain restricted sharing organization policy at:
https://console.cloud.google.com/iam-admin/orgpolicies/iam-
allowedPolicyMemberDomains .

## 5.2 Ensure That Cloud Storage Buckets Have Uniform Bucket- Level Access Enabled (Automated)

Level: L2

From Google Cloud Console
1. Open the Cloud Storage browser in the Google Cloud Console by visiting:
https://console.cloud.google.com/storage/browser
2. In the list of buckets, click on the name of the desired bucket.
3. Select the Permissions tab near the top of the page.
4. In the text box that starts with This bucket uses fine-grained access
control..., click Edit.
5. In the pop-up menu that appears, select Uniform.
6. Click Save.
From Google Cloud CLI
Use the on option in a uniformbucketlevelaccess set command:

```text
gsutil uniformbucketlevelaccess set on gs://BUCKET_NAME/
```

Prevention
You can set up an Organization Policy to enforce that any new bucket has uniform
bucket level access enabled. Learn more at:
https://cloud.google.com/storage/docs/setting-org-policies#uniform-bucket

## 6.1.1 Ensure That a MySQL Instance Does Not Allow Anyone To Connect With Administrative Privileges (Manual)

Level: L1

From Google Cloud Console
1. Go to the Cloud SQL Instances page in the Google Cloud Platform Console
using https://console.cloud.google.com/sql/
2. Select the instance to open its Overview page.
3. Select Access Control \> Users.
4. Click the More actions icon for the user to be updated.
5. Select Change password, specify a New password, and click OK.
From Google Cloud CLI
1. Set a password to a MySql instance:

```text
gcloud sql users set-password root --host=<host> --instance=<instance_name> --prompt-for-password
```

2. A prompt will appear, requiring the user to enter a password:

```text
Instance Password:
```

3. With a successful password configured, the following message should be seen:

```text
Updating Cloud SQL user...done.
```

## 6.1.2 Ensure ‘Skip_show_database’ Database Flag for Cloud SQL MySQL Instance Is Set to ‘On’ (Automated)

Level: L1

From Google Cloud Console
1. Go to the Cloud SQL Instances page in the Google Cloud Console by visiting
https://console.cloud.google.com/sql/instances.
2. Select the Mysql instance for which you want to enable to database flag.
3. Click Edit.
4. Scroll down to the Flags section.
5. To set a flag that has not been set on the instance before, click Add a
Database Flag, choose the flag skip_show_database from the drop-down
menu, and set its value to on.
6. Click Save to save your changes.
7. Confirm your changes under Flags on the Overview page.
From Google Cloud CLI
1. List all Cloud SQL database Instances

```text
gcloud sql instances list
```

2. Configure the skip_show_database database flag for every Cloud SQL Mysql
database instance using the below command.

```text
gcloud sql instances patch <INSTANCE_NAME> --database-flags skip_show_database=on
```

Note:
This command will overwrite all database flags previously set. To keep those and add
new ones, include the values for all flags you want set on the instance; any flag not
specifically included is set to its default value. For flags that do not take a value, specify
the flag name followed by an equals sign ("=").

## 6.1.3 Ensure That the ‘Local_infile’ Database Flag for a Cloud SQL MySQL Instance Is Set to ‘Off’ (Automated)

Level: L1

From Google Cloud Console
1. Go to the Cloud SQL Instances page in the Google Cloud Console by visiting
https://console.cloud.google.com/sql/instances.
2. Select the MySQL instance where the database flag needs to be enabled.
3. Click Edit.
4. Scroll down to the Flags section.
5. To set a flag that has not been set on the instance before, click Add a
Database Flag, choose the flag local_infile from the drop-down menu,
and set its value to off.
6. Click Save.
7. Confirm the changes under Flags on the Overview page.
From Google Cloud CLI
1. List all Cloud SQL database instances using the following command:

```text
gcloud sql instances list
```

2. Configure the local_infile database flag for every Cloud SQL Mysql
database instance using the below command:

```text
gcloud sql instances patch <INSTANCE_NAME> --database-flags local_infile=off
```

Note: This command will overwrite all database flags that were previously set. To keep
those and add new ones, include the values for all flags to be set on the instance; any
flag not specifically included is set to its default value. For flags that do not take a value,
specify the flag name followed by an equals sign ("=").

## 6.2.1 Ensure ‘Log_error_verbosity’ Database Flag for Cloud SQL PostgreSQL Instance Is Set to ‘DEFAULT’ or Stricter (Automated)

Level: L2

From Google Cloud Console
1. Go to the Cloud SQL Instances page in the Google Cloud Console by visiting
https://console.cloud.google.com/sql/instances.
2. Select the PostgreSQL instance for which you want to enable the database flag.
3. Click Edit.
4. Scroll down to the Flags section.
5. To set a flag that has not been set on the instance before, click Add a
Database Flag, choose the flag log_error_verbosity from the drop-down
menu and set appropriate value.
6. Click Save to save your changes.
7. Confirm your changes under Flags on the Overview page.
From Google Cloud CLI
1. Configure the log_error_verbosity database flag for every Cloud SQL PosgreSQL
database instance using the below command.

```text
gcloud sql instances patch INSTANCE_NAME --database-flags log_error_verbosity=<TERSE|DEFAULT|VERBOSE>
```

Note: This command will overwrite all database flags previously set. To keep those and
add new ones, include the values for all flags you want set on the instance; any flag not
specifically included is set to its default value. For flags that do not take a value, specify
the flag name followed by an equals sign ("=").

## 6.2.2 Ensure That the ‘Log_connections’ Database Flag for Cloud SQL PostgreSQL Instance Is Set to ‘On’ (Automated)

Level: L1

From Google Cloud Console
1. Go to the Cloud SQL Instances page in the Google Cloud Console by visiting
https://console.cloud.google.com/sql/instances.
2. Select the PostgreSQL instance for which you want to enable the database flag.
3. Click Edit.
4. Scroll down to the Flags section.
5. To set a flag that has not been set on the instance before, click Add a
Database Flag, choose the flag log_connections from the drop-down
menu and set the value as on.
6. Click Save.
7. Confirm the changes under Flags on the Overview page.
From Google Cloud CLI
1. Configure the log_connections database flag for every Cloud SQL
PosgreSQL database instance using the below command.

```text
gcloud sql instances patch <INSTANCE_NAME> --database-flags "log_connections"=on
```

Note: This command will overwrite all previously set database flags. To keep those and
add new ones, include the values for all flags to be set on the instance; any flag not
specifically included is set to its default value. For flags that do not take a value, specify
the flag name followed by an equals sign ("=").

## 6.2.3 Ensure That the ‘Log_disconnections’ Database Flag for Cloud SQL PostgreSQL Instance Is Set to ‘On’ (Automated)

Level: L1

From Google Cloud Console
1. Go to the Cloud SQL Instances page in the Google Cloud Console by visiting
https://console.cloud.google.com/sql/instances.
2. Select the PostgreSQL instance where the database flag needs to be enabled.
3. Click Edit.
4. Scroll down to the Flags section.
5. To set a flag that has not been set on the instance before, click Add a
Database Flag, choose the flag log_disconnections from the drop-down
menu and set the value as on.
6. Click Save.
7. Confirm the changes under Flags on the Overview page.
From Google Cloud CLI
1. Configure the log_disconnections database flag for every Cloud SQL
PosgreSQL database instance using the below command:

```text
gcloud sql instances patch <INSTANCE_NAME> --database-flags log_disconnections=on
```

Note: This command will overwrite all previously set database flags. To keep those and
add new ones, include the values for all flags to be set on the instance; any flag not
specifically included is set to its default value. For flags that do not take a value, specify
the flag name followed by an equals sign ("=").

## 6.2.4 Ensure ‘Log_statement’ Database Flag for Cloud SQL PostgreSQL Instance Is Set Appropriately (Automated)

Level: L2

From Google Cloud Console
1. Go to the Cloud SQL Instances page in the Google Cloud Console by visiting
https://console.cloud.google.com/sql/instances.
2. Select the PostgreSQL instance for which you want to enable the database flag.
3. Click Edit.
4. Scroll down to the Flags section.
5. To set a flag that has not been set on the instance before, click Add a
Database Flag, choose the flag log_statement from the drop-down menu
and set appropriate value.
6. Click Save to save your changes.
7. Confirm your changes under Flags on the Overview page.
From Google Cloud CLI
1. Configure the log_statement database flag for every Cloud SQL PosgreSQL
database instance using the below command.

```text
gcloud sql instances patch <INSTANCE_NAME> --database-flags log_statement=<ddl|mod|all|none>
```

Note: This command will overwrite all database flags previously set. To keep those and
add new ones, include the values for all flags you want set on the instance; any flag not
specifically included is set to its default value. For flags that do not take a value, specify
the flag name followed by an equals sign ("=").

## 6.2.5 Ensure that the ‘Log_min_messages’ Flag for a Cloud SQL PostgreSQL Instance is set at minimum to 'Warning' (Automated)

Level: L1

From Google Cloud Console
1. Go to the Cloud SQL Instances page in the Google Cloud Console by visiting
https://console.cloud.google.com/sql/instances
2. Select the PostgreSQL instance for which you want to enable the database flag.
3. Click Edit.
4. Scroll down to the Flags section.
5. To set a flag that has not been set on the instance before, click Add a
Database Flag, choose the flag log_min_messages from the drop-down
menu and set appropriate value.
6. Click Save to save the changes.
7. Confirm the changes under Flags on the Overview page.
From Google Cloud CLI
1. Configure the log_min_messages database flag for every Cloud SQL
PosgreSQL database instance using the below command.

```text
gcloud sql instances patch <INSTANCE_NAME> --database-flags log_min_messages=<DEBUG5|DEBUG4|DEBUG3|DEBUG2|DEBUG1|INFO|NOTICE|WARNING|ERROR|LOG|FATAL|PANIC>
```

Note: This command will overwrite all database flags previously set. To keep those and
add new ones, include the values for all flags to be set on the instance; any flag not
specifically included is set to its default value. For flags that do not take a value, specify
the flag name followed by an equals sign ("=").

## 6.2.6 Ensure ‘Log_min_error_statement’ Database Flag for Cloud SQL PostgreSQL Instance Is Set to ‘Error’ or Stricter (Automated)

Level: L1

From Google Cloud Console
1. Go to the Cloud SQL Instances page in the Google Cloud Console by visiting
https://console.cloud.google.com/sql/instances.
2. Select the PostgreSQL instance for which you want to enable the database flag.
3. Click Edit.
4. Scroll down to the Flags section.
5. To set a flag that has not been set on the instance before, click Add item,
choose the flag log_min_error_statement from the drop-down menu and
set appropriate value.
6. Click Save to save your changes.
7. Confirm your changes under Flags on the Overview page.
From Google Cloud CLI
1. Configure the log_min_error_statement database flag for every Cloud SQL
PosgreSQL database instance using the below command.

```text
gcloud sql instances patch <INSTANCE_NAME> --database-flags log_min_error_statement=<DEBUG5|DEBUG4|DEBUG3|DEBUG2|DEBUG1|INFO|NOTICE|WARNING|ERR
OR>
```

Note: This command will overwrite all database flags previously set. To keep those and
add new ones, include the values for all flags you want set on the instance; any flag not
specifically included is set to its default value. For flags that do not take a value, specify
the flag name followed by an equals sign ("=").

## 6.2.7 Ensure That the ‘Log_min_duration_statement’ Database Flag for Cloud SQL PostgreSQL Instance Is Set to '-1' (Disabled) (Automated)

Level: L1

From Google Cloud Console
1. Go to the Cloud SQL Instances page in the Google Cloud Console by visiting
https://console.cloud.google.com/sql/instances.
2. Select the PostgreSQL instance where the database flag needs to be enabled.
3. Click Edit.
4. Scroll down to the Flags section.
5. To set a flag that has not been set on the instance before, click Add item,
choose the flag log_min_duration_statement from the drop-down menu
and set a value of -1.
6. Click Save.
7. Confirm the changes under Flags on the Overview page.
From Google Cloud CLI
1. List all Cloud SQL database instances using the following command:

```text
gcloud sql instances list
```

2. Configure the log_min_duration_statement flag for every Cloud SQL
PosgreSQL database instance using the below command:

```text
gcloud sql instances patch <INSTANCE_NAME> --database-flags log_min_duration_statement=-1
```

Note: This command will overwrite all database flags previously set. To keep those and
add new ones, include the values for all flags to be set on the instance; any flag not
specifically included is set to its default value. For flags that do not take a value, specify
the flag name followed by an equals sign ("=").

## 6.2.8 Ensure That 'cloudsql.enable_pgaudit' Database Flag for each Cloud Sql Postgresql Instance Is Set to 'on' For Centralized Logging (Automated)

Level: L1

Initialize the pgAudit flag
From Google Cloud Console
1. Go to https://console.cloud.google.com/sql/instances.
2. Select the instance to open its Overview page.
3. Click Edit.
4. Scroll down and expand Flags.
5. To set a flag that has not been set on the instance before, click Add item.
6. Enter cloudsql.enable_pgaudit for the flag name and set the flag to on.
7. Click Done.
8. Click Save to update the configuration.
9. Confirm your changes under Flags on the Overview page.
From Google Cloud CLI
Run the below command by providing \<INSTANCE_NAME\> to enable
cloudsql.enable_pgaudit flag.

```text
gcloud sql instances patch <INSTANCE_NAME> --database-flags cloudsql.enable_pgaudit=on
```

Note: RESTART is required to get this configuration in effect.
Creating the extension
1. Connect to the the server running PostgreSQL or through a SQL client of your
choice.
2. Run the following command as a superuser.

```text
CREATE EXTENSION pgaudit;
```

Updating the previously created pgaudit.log flag for your Logging Needs
From Console:
Note: there are multiple options here. This command will enable logging for all
databases on a server. Please see the customizing database audit logging reference for
more flag options.
1. Go to https://console.cloud.google.com/sql/instances.
2. Select the instance to open its Overview page.
3. Click Edit.
4. Scroll down and expand Flags.
5. To set a flag that has not been set on the instance before, click Add item.
6. Enter pgaudit.log=all for the flag name and set the flag to on.
7. Click Done.
8. Click Save to update the configuration.
9. Confirm your changes under Flags on the Overview page.
From Command Line:
Run the command

```text
gcloud sql instances patch <INSTANCE_NAME> --database-flags \
  cloudsql.enable_pgaudit=on,pgaudit.log=all
```

Determine if logs are being sent to Logs Explorer
1. From the Google Console home page, open the hamburger menu in the top left.
2. In the menu that pops open, scroll down to Logs Explorer under Operations.
3. In the query box, paste the following and search

```text
resource.type="cloudsql_database"
logName="projects/<your-project-name>/logs/cloudaudit.googleapis.com%2Fdata_access"protoPayload.request.@type="type.googleapis.com/google.cloud.sql.audit.v1.PgAuditEntry"
```

If it returns any log sources, they are correctly setup.

## 6.3.1 Ensure 'external scripts enabled' Database Flag for Cloud SQL SQL Server Instance Is Set to 'off' (Automated)

Level: L1

From Google Cloud Console
1. Go to the Cloud SQL Instances page in the Google Cloud Console by visiting
https://console.cloud.google.com/sql/instances.
2. Select the SQL Server instance for which you want to enable to database flag.
3. Click Edit.
4. Scroll down to the Flags section.
5. To set a flag that has not been set on the instance before, click Add item,
choose the flag external scripts enabled from the drop-down menu, and
set its value to off.
6. Click Save to save your changes.
7. Confirm your changes under Flags on the Overview page.
From Google Cloud CLI
1. Configure the external scripts enabled database flag for every Cloud
SQL SQL Server database instance using the below command.

```text
gcloud sql instances patch <INSTANCE_NAME> --database-flags "external scripts enabled"=off
```

Note: This command will overwrite all database flags previously set. To keep those and
add new ones, include the values for all flags you want set on the instance; any flag not
specifically included is set to its default value. For flags that do not take a value, specify
the flag name followed by an equals sign ("=").

## 6.3.2 Ensure 'cross db ownership chaining' Database Flag for Cloud SQL SQL Server Instance Is Set to 'off' (Automated)

Level: L1

From Google Cloud Console
1. Go to the Cloud SQL Instances page in the Google Cloud Console by visiting
https://console.cloud.google.com/sql/instances.
2. Select the SQL Server instance for which you want to enable to database flag.
3. Click Edit.
4. Scroll down to the Flags section.
5. To set a flag that has not been set on the instance before, click Add item,
choose the flag cross db ownership chaining from the drop-down menu,
and set its value to off.
6. Click Save.
7. Confirm the changes under Flags on the Overview page.
From Google Cloud CLI
1. Configure the cross db ownership chaining database flag for every Cloud
SQL SQL Server database instance using the below command:

```text
gcloud sql instances patch <INSTANCE_NAME> --database-flags "cross db ownership chaining"=off
```

Note: This command will overwrite all database flags previously set. To keep those and
add new ones, include the values for all flags to be set on the instance; any flag not
specifically included is set to its default value. For flags that do not take a value, specify
the flag name followed by an equals sign ("=").

## 6.3.3 Ensure 'user Connections' Database Flag for Cloud SQL SQL Server Instance Is Set to a Non-limiting Value (Automated)

Level: L1

From Google Cloud Console
1. Go to the Cloud SQL Instances page in the Google Cloud Console by visiting
https://console.cloud.google.com/sql/instances.
2. Select the SQL Server instance for which you want to enable to database flag.
3. Click Edit.
4. Scroll down to the Flags section.
5. To set a flag that has not been set on the instance before, click Add item,
choose the flag user connections from the drop-down menu, and set its
value to your organization recommended value.
6. Click Save to save your changes.
7. Confirm your changes under Flags on the Overview page.
From Google Cloud CLI
1. Configure the user connections database flag for every Cloud SQL SQL
Server database instance using the below command.

```text
gcloud sql instances patch <INSTANCE_NAME> --database-flags "user connections=[0-32,767]"
```

Note: This command will overwrite all database flags previously set. To keep those and
add new ones, include the values for all flags you want set on the instance; any flag not
specifically included is set to its default value. For flags that do not take a value, specify
the flag name followed by an equals sign ("=").

## 6.3.4 Ensure 'user options' Database Flag for Cloud SQL SQL Server Instance Is Not Configured (Automated)

Level: L1

From Google Cloud Console
1. Go to the Cloud SQL Instances page in the Google Cloud Console by visiting
https://console.cloud.google.com/sql/instances.
2. Select the SQL Server instance for which you want to enable to database flag.
3. Click Edit.
4. Scroll down to the Flags section.
5. Click the X next user options flag shown
6. Click Save to save your changes.
7. Confirm your changes under Flags on the Overview page.
From Google Cloud CLI
1. List all Cloud SQL database Instances

```text
gcloud sql instances list
```

2. Clear the user options database flag for every Cloud SQL SQL Server
database instance using either of the below commands.
Clearing all flags to their default value

```text
gcloud sql instances patch <INSTANCE_NAME> --clear-database-flags
```

OR
To clear only user options database flag, configure the database flag by overriding
the user options. Exclude user options flag and its value, and keep all other
flags you want to configure.

```text
gcloud sql instances patch <INSTANCE_NAME> --database-flags [FLAG1=VALUE1,FLAG2=VALUE2]
```

Note: This command will overwrite all database flags previously set. To keep those and
add new ones, include the values for all flags you want set on the instance; any flag not
specifically included is set to its default value. For flags that do not take a value, specify
the flag name followed by an equals sign ("=").

## 6.3.5 Ensure 'remote access' Database Flag for Cloud SQL SQL Server Instance Is Set to 'off' (Automated)

Level: L1

From Google Cloud Console
1. Go to the Cloud SQL Instances page in the Google Cloud Console by visiting
https://console.cloud.google.com/sql/instances.
2. Select the SQL Server instance for which you want to enable to database flag.
3. Click Edit.
4. Scroll down to the Flags section.
5. To set a flag that has not been set on the instance before, click Add item,
choose the flag remote access from the drop-down menu, and set its value to
off.
6. Click Save to save your changes.
7. Confirm your changes under Flags on the Overview page.
From Google Cloud CLI
1. Configure the remote access database flag for every Cloud SQL SQL Server
database instance using the below command

```text
gcloud sql instances patch <INSTANCE_NAME> --database-flags "remote access"=off
```

Note: This command will overwrite all database flags previously set. To keep those and
add new ones, include the values for all flags you want set on the instance; any flag not
specifically included is set to its default value. For flags that do not take a value, specify
the flag name followed by an equals sign ("=").

## 6.3.6 Ensure '3625 (trace flag)' Database Flag for all Cloud SQL SQL Server Instances Is Set to 'on' (Automated)

Level: L1

From Google Cloud Console
1. Go to the Cloud SQL Instances page in the Google Cloud Console by visiting
https://console.cloud.google.com/sql/instances.
2. Select the SQL Server instance for which you want to enable to database flag.
3. Click Edit.
4. Scroll down to the Flags section.
5. To set a flag that has not been set on the instance before, click Add item,
choose the flag 3625 from the drop-down menu, and set its value to on.
6. Click Save to save your changes.
7. Confirm your changes under Flags on the Overview page.
From Google Cloud CLI
1. Configure the 3625 database flag for every Cloud SQL SQL Server database
instance using the below command.

```text
gcloud sql instances patch <INSTANCE_NAME> --database-flags "3625=on"
```

Note: This command will overwrite all database flags previously set. To keep those and
add new ones, include the values for all flags you want set on the instance; any flag not
specifically included is set to its default value. For flags that do not take a value, specify
the flag name followed by an equals sign ("=").

## 6.3.7 Ensure 'contained database authentication' Database Flag for Cloud SQL SQL Server Instance Is Set to 'off' (Automated)

Level: L1

From Google Cloud Console
1. Go to the Cloud SQL Instances page in the Google Cloud Console by visiting
https://console.cloud.google.com/sql/instances.
2. Select the SQL Server instance for which you want to enable to database flag.
3. Click Edit.
4. Scroll down to the Flags section.
5. If the flag contained database authentication is present and its value is
set to 'on', then change it to 'off'.
6. Click Save.
7. Confirm the changes under Flags on the Overview page.
From Google Cloud CLI
1. If any Cloud SQL for SQL Server instance has the database flag contained
database authentication set to 'on', then change it to 'off' using the below
command:

```text
gcloud sql instances patch <INSTANCE_NAME> --database-flags "contained database authentication=off"
```

Note: This command will overwrite all database flags previously set. To keep those and
add new ones, include the values for all flags to be set on the instance; any flag not
specifically included is set to its default value. For flags that do not take a value, specify
the flag name followed by an equals sign ("=").

## 6.4 Ensure That the Cloud SQL Database Instance Requires All Incoming Connections To Use SSL (Automated)

Level: L1

From Google Cloud Console
Mode:ENCRYPTED_ONLY
1. Go to https://console.cloud.google.com/sql/instances.
2. Click on an instance name to see its configuration overview.
3. In the left-side panel, select Connections.
4. In the security section, select SSL mode as Allow only SSL
connections.
5. Under Configure SSL server certificates click Create new
certificate and save the setting
From Google Cloud Console
Mode :TRUSTED_CLIENT_CERTIFICATE_REQUIRED
1.Go to https://console.cloud.google.com/sql/instances.
2.Click the instance name to open its overview
3.Click Connections in the left navigation menu
4.Select the Security tab
5.Under SSL mode, select Require trusted client certificates
6.Under Configure SSL server certificates, click Create new certificate
7.Under Configure SSL client certificates, click Create a client certificate for each
connecting client
8.Follow the instructions shown to deploy certs to connecting clients, then click Save
From Google Cloud CLI
Mode: ENCRYPTED_ONLY
1.To enforce SSL encryption for an instance run the commands:

```text
gcloud sql instances patch INSTANCE_NAME --ssl-mode= ENCRYPTED_ONLY
```

2.Verify the made changes:

```text
gcloud sql instances list --format=json
```

From Google Cloud CLI
Mode:TRUSTED_CLIENT_CERTIFICATE_REQUIRED
1.Enforce mode:

```text
gcloud sql instances patch INSTANCE_NAME \
  --ssl-mode=TRUSTED_CLIENT_CERTIFICATE_REQUIRED
```

2.Create client certificate

```text
gcloud sql ssl client-certs create CERT_NAME \
  client-key.pem \
  --instance=INSTANCE_NAME
```

3.Download client public cert

```text
gcloud sql ssl client-certs describe CERT_NAME \
  --instance=INSTANCE_NAME \
  --format="value(cert)" > client-cert.pem
```

4.Download server CA cert:

```text
gcloud sql ssl server-ca-certs list \
  --format="value(cert)" \
  --instance=INSTANCE_NAME > server-ca.pem
```

5.Verify mode using the commands;

```text
gcloud sql instances list --format=json
```

6.Expected in settings.ipConfiguration:

```text
"sslMode": "TRUSTED_CLIENT_CERTIFICATE_REQUIRED"
```

7.To roll back to the previous certificate configuration, use the commands:

```text
gcloud sql ssl server-ca-certs rollback \
--instance=INSTANCE_NAME
```

Note: RESTART is required for type MySQL Generation 1 Instances (backendType:
FIRST_GEN) to get this configuration in effect.

## 6.5 Ensure That Cloud SQL Database Instances Do Not Implicitly Whitelist All Public IP Addresses (Automated)

Level: L1

From Google Cloud Console
1. Go to the Cloud SQL Instances page in the Google Cloud Console by visiting
https://console.cloud.google.com/sql/instances.
2. Click the instance name to open its Instance details page.
3. Under the Configuration section click Edit configurations
4. Under Configuration options expand the Connectivity section.
5. Click the delete icon for the authorized network 0.0.0.0/0.
6. Click Save to update the instance.
From Google Cloud CLI
Update the authorized network list by dropping off any addresses.

```text
gcloud sql instances patch <INSTANCE_NAME> --authorized-networks=IP_ADDR1,IP_ADDR2...
```

Prevention:
To prevent new SQL instances from being configured to accept incoming connections
from any IP addresses, set up a Restrict Authorized Networks on Cloud SQL
instances Organization Policy at: https://console.cloud.google.com/iam-
admin/orgpolicies/sql-restrictAuthorizedNetworks.

## 6.6 Ensure Cloud SQL Database Instances Have IAM Database Authentication Enabled (Manual)

Level: L1

From Google Cloud CLI
1. For PostgreSQL instances, use the Google Cloud CLI to enable IAM
authentication:

```text
gcloud sql instances patch <INSTANCE_NAME> \
  --database-flags=cloudsql.iam_authentication=on
```

Note: This command will overwrite all database flags previously set. To keep existing
flags and add new ones, include the values for all flags to be set on the instance; any
flag not specifically included is set to its default value. For flags that do not take a value,
specify the flag name followed by an equals sign ("=").
For MySQL instances, use the flag cloudsql_iam_authentication=on and follow
similar steps.
2. Create Database Users Configured for IAM Authentication**
For Cloud SQL PostgreSQL, create IAM-authenticated users using the Google Cloud
CLI:
For user accounts:

```text
gcloud sql users create <user-email> \
  --instance=<INSTANCE_NAME> \
  --type=CLOUD_IAM_USER
```

For service accounts:

```text
gcloud sql users create <service-account-name>@<project-id> \
  --instance=<INSTANCE_NAME> \
  --type=CLOUD_IAM_SERVICE_ACCOUNT
```

Note: Service account usernames should be specified as \<service-account-
name\>@\<project-id\> without the .iam.gserviceaccount.com suffix.
3. Grant Necessary Privileges to the Database Users
Connect to the database and assign required permissions to the IAM users via standard
SQL GRANT commands:

```text
GRANT CONNECT ON DATABASE <dbname> TO "<user-email>";
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO "<user-
email>";
```

For service accounts:

```text
GRANT CONNECT ON DATABASE <dbname> TO "<service-account-name>@<project-id>";
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO "<service-
account-name>@<project-id>";
```

4. Ensure IAM Principals Have Required GCP Permissions
The IAM principal (user or service account) that connects needs the following GCP IAM
roles:
For user accounts:

```text
gcloud projects add-iam-policy-binding <PROJECT_ID> \
  --member=user:<user-email> \
  --role=roles/cloudsql.client
gcloud projects add-iam-policy-binding <PROJECT_ID> \
  --member=user:<user-email> \
  --role=roles/cloudsql.instanceUser
```

For service accounts:

```text
gcloud projects add-iam-policy-binding <PROJECT_ID> \
  --member=serviceAccount:<SERVICE_ACCOUNT>@<PROJECT_ID>.iam.gserviceaccount.com \
  --role=roles/cloudsql.client
gcloud projects add-iam-policy-binding <PROJECT_ID> \
  --member=serviceAccount:<SERVICE_ACCOUNT>@<PROJECT_ID>.iam.gserviceaccount.com \
  --role=roles/cloudsql.instanceUser
```

Where:
• roles/cloudsql.client allows connecting to Cloud SQL instances
• roles/cloudsql.instanceUser allows logging in to Cloud SQL instances
with IAM credentials
5. Test the Configuration
Connect to the database using IAM authentication via Cloud SQL Proxy (install Cloud
SQL Proxy v1 if not already available):

```text
gcloud beta sql connect <INSTANCE_NAME> \
  --user=<user-email> \
  --database=<dbname>
```

## 6.7 Ensure That Cloud SQL Database Instances Do Not Have Public IPs (Automated)

Level: L2

From Google Cloud Console
1. Go to the Cloud SQL Instances page in the Google Cloud Console:
https://console.cloud.google.com/sql/instances
2. Click the instance name to open its configuration overview.
3. Select the Connections tab.
4. Deselect the Public IP checkbox.
5. Click Save to update the instance.
From Google Cloud CLI
1. For every instance remove its public IP and assign a private IP instead:

```text
gcloud sql instances patch <INSTANCE_NAME> --network=<VPC_NETWORK_NAME> --no-assign-ip
```

2. Confirm the changes using the following command::

```text
gcloud sql instances describe <INSTANCE_NAME>
```

Prevention:
To prevent new SQL instances from getting configured with public IP addresses, set up
a Restrict Public IP access on Cloud SQL instances Organization policy
at: https://console.cloud.google.com/iam-admin/orgpolicies/sql-restrictPublicIp.

## 6.8 Ensure That Cloud SQL Database Instances Are Configured With Automated Backups (Automated)

Level: L1

From Google Cloud Console
1. Go to the Cloud SQL Instances page in the Google Cloud Console by visiting
https://console.cloud.google.com/sql/instances.
2. Select the instance where the backups need to be configured.
3. Click Edit.
4. In the Backups section, check `Enable automated backups', and choose a
backup window.
5. Click Save.
From Google Cloud CLI
1. List all Cloud SQL database instances using the following command:

```text
gcloud sql instances list --format=json | jq '. | map(select(.instanceType != "READ_REPLICA_INSTANCE")) | .[].name'
```

NOTE: gcloud command has been added with the filter to exclude read-replicas
instances, as GCP do not provide Automated Backups for read-replica instances.
2. Enable Automated backups for every Cloud SQL database instance using the
below command:

```text
gcloud sql instances patch <INSTANCE_NAME> --backup-start-time <[HH:MM]>
```

The backup-start-time parameter is specified in 24-hour time, in the UTC±00 time
zone, and specifies the start of a 4-hour backup window. Backups can start any time
during the backup window.

## 6.9 Ensure Cloud SQL Database Instances Have Deletion Protection Enabled (Manual)

Level: L1

From Google Cloud CLI
1. To enable deletion protection on an existing Cloud SQL instance:

```text
gcloud sql instances patch <INSTANCE_NAME> \
  --deletion-protection
```

2. To enable deletion protection when creating a new Cloud SQL instance:

```text
gcloud sql instances create <INSTANCE_NAME> \
  --deletion-protection \
  --database-version=<DATABASE_VERSION> \
  --tier=<MACHINE_TYPE> \
  --region=<REGION>
```

## 7.1 Ensure That BigQuery Datasets Are Not Anonymously or Publicly Accessible (Automated)

Level: L1

From Google Cloud Console
1. Go to BigQuery by visiting: https://console.cloud.google.com/bigquery.
2. Select the dataset from 'Resources'.
3. Click SHARING near the right side of the window and select Permissions.
4. Review each attached role.
5. Click the delete icon for each member allUsers or
allAuthenticatedUsers. On the popup click Remove.
From Google Cloud CLI
List the name of all datasets.

```text
bq ls
```

Retrieve the data set details:

```text
bq show --format=prettyjson PROJECT_ID:DATASET_NAME > PATH_TO_FILE
```

In the access section of the JSON file, update the dataset information to remove all
roles containing allUsers or allAuthenticatedUsers.
Update the dataset:

```text
bq update --source PATH_TO_FILE PROJECT_ID:DATASET_NAME
```

Prevention:
You can prevent Bigquery dataset from becoming publicly accessible by setting up the
Domain restricted sharing organization policy at:
https://console.cloud.google.com/iam-admin/orgpolicies/iam-
allowedPolicyMemberDomains .

## 7.2 Ensure That All BigQuery Tables Are Encrypted With Customer-Managed Encryption Key (CMEK) (Automated)

Level: L2

From Google Cloud CLI Use the following command to copy the data. The source and
the destination needs to be same in case copying to the original table.

```text
bq cp --destination_kms_key <customer_managed_key> source_dataset.source_table destination_dataset.destination_table
```

## 7.3 Ensure That a Default Customer-Managed Encryption Key (CMEK) Is Specified for All BigQuery Data Sets (Automated)

Level: L2

From Google Cloud CLI
The default CMEK for existing data sets can be updated by specifying the default key in
the EncryptionConfiguration.kmsKeyName field when calling the
datasets.insert or datasets.patch methods

## 7.4 Ensure all data in BigQuery has been classified (Manual)

Level: L2

Enable profiling:
1. Go to Cloud DLP by visiting
https://console.cloud.google.com/dlp/landing/dataProfiles/configurations
2. Click "Create Configuration"
3. For projects follow https://cloud.google.com/dlp/docs/profile-project. For
organizations or folders follow https://cloud.google.com/dlp/docs/profile-org-folder
Review findings:
• Columns or tables with high data risk have evidence of sensitive information
without additional protections. To lower the data risk score, consider doing the
following:
• For columns containing sensitive data, apply a BigQuery policy tag to restrict
access to accounts with specific access rights.
• De-identify the raw sensitive data using de-identification techniques like masking
and tokenization.
Incorporate findings into your security and governance operations:
• Enable sending findings into your security and posture services. You can publish
data profiles to Security Command Center and Chronicle.
• Automate remediation or enable alerting of new or changed data risk with
Pub/Sub.

## 8.1 Ensure that Dataproc Cluster is encrypted using Customer- Managed Encryption Key (Automated)

Level: L2

From Google Cloud Console
1. Login to the GCP Console and navigate to the Dataproc Cluster page by visiting
https://console.cloud.google.com/dataproc/clusters.
2. Select the project from the projects dropdown list.
3. On the Dataproc Cluster page, click on the Create Cluster to create a
new cluster with Customer managed encryption keys.
4. On Create a cluster page, perform below steps:
• Inside Set up cluster section perform below steps: -In the Name textbox,
provide a name for your cluster.
• From Location select the location in which you want to deploy a cluster.
• Configure other configurations as per your requirements.
• Inside Configure Nodes and Customize cluster section configure the
settings as per your requirements.
• Inside Manage security section, perform below steps:
• From Encryption, select Customer-managed key.
• Select a customer-managed key from dropdown list.
• Ensure that the selected KMS Key have Cloud KMS CryptoKey
Encrypter/Decrypter role assign to Dataproc Cluster service account
("serviceAccount:service-\<project_number\>@compute-
system.iam.gserviceaccount.com").
• Click on Create to create a cluster.
• Once the cluster is created migrate all your workloads from the older cluster to
the new cluster and delete the old cluster by performing the below steps:
• On the Clusters page, select the old cluster and click on Delete
cluster.
• On the Confirm deletion window, click on Confirm to delete the
cluster.
• Repeat step above for other Dataproc clusters available in the selected
project.
• Change the project from the project dropdown list and repeat the remediation
procedure for other Dataproc clusters available in other projects.
From Google Cloud CLI
Before creating cluster ensure that the selected KMS Key have Cloud KMS CryptoKey
Encrypter/Decrypter role assign to Dataproc Cluster service account
("serviceAccount:service-\<project_number\>@compute-
system.iam.gserviceaccount.com"). Run clusters create command to create new cluster
with customer-managed key:

```text
gcloud dataproc clusters create <cluster_name> --region=us-central1 --gce-pd-kms-key=<key_resource_name>
```

The above command will create a new cluster in the selected region.
Once the cluster is created migrate all your workloads from the older cluster to the new
cluster and Run clusters delete command to delete cluster:

```text
gcloud dataproc clusters delete <cluster_name> --region=us-central1
```

Repeat step no. 1 to create a new Dataproc cluster. Change the project by running the
below command and repeat the remediation procedure for other projects:

```text
gcloud config set project <project_ID>"
```
