# Remediation steps - CIS Microsoft Azure Foundations Benchmark v7.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 5.1.1 Ensure that 'security defaults' is Enabled in Microsoft Entra ID (Automated)

Level: L1

Note: These steps require at least the Conditional Access Administrator role.
Remediate from Azure Portal
To enable security defaults in your directory:
1. From Azure Home select the Portal Menu.
2. Browse to Microsoft Entra ID \> Properties.
3. Select Manage security defaults.
4. Under Security defaults, select Enabled.
5. Select Save.
Remediate from Azure CLI

```text
az rest --method patch --url 'https://graph.microsoft.com/v1.0/policies/identitySecurityDefaultsEnforcementPolicy' --body '{"isEnabled":true}'
az rest --method get --url 'https://graph.microsoft.com/v1.0/policies/identitySecurityDefaultsEnforcementPolicy' --query "isEnabled"
```

Remediate from PowerShell

```text
Connect-MgGraph -Scopes "Policy.Read.All", "Policy.ReadWrite.SecurityDefaults" Update-MgPolicyIdentitySecurityDefaultEnforcementPolicy -IsEnabled:$true
(Get-MgPolicyIdentitySecurityDefaultEnforcementPolicy).IsEnabled
```

## 5.1.2 Ensure that 'Require Multifactor Authentication to register or join devices with Microsoft Entra' is set to 'Yes' (Manual)

Level: L1

Remediate from Azure Portal
1. From Azure Home select the Portal Menu
2. Select Microsoft Entra ID
3. Under Manage, select Devices
4. Under Manage, select Device settings
5. Under Microsoft Entra join and registration settings, set
Require Multifactor Authentication to register or join
devices with Microsoft Entra to Yes
6. Click Save

## 5.1.3 Ensure that 'Per-user MFA' Status is 'Enabled' or 'Enforced' for All Users (Automated)

Level: L1

Note: These steps require at least the Authentication Policy Administrator role.
Remediate from Azure Portal
1. Go to Microsoft Entra ID.
2. Under Manage, click Users.
3. Click Per-user MFA from the top menu.
4. Click the box next to a user with Status Disabled.
5. Click Enable MFA.
6. Click Enable.
7. Repeat steps 4-6 for each user requiring remediation.
Other options within Azure Portal
• https://learn.microsoft.com/en-us/entra/identity/authentication/tutorial-enable-
azure-mfa
• https://learn.microsoft.com/en-us/entra/identity/authentication/howto-mfa-
mfasettings
• https://learn.microsoft.com/en-us/entra/identity/conditional-access/policy-old-
require-mfa-admin
• https://learn.microsoft.com/en-us/entra/identity/authentication/howto-mfa-
getstarted#enable-multi-factor-authentication-with-conditional-access
Remediate from PowerShell
Run the following commands, repeating the second command for each user whose
status is disabled:

```text
Connect-MgGraph -Scopes "Policy.ReadWrite.AuthenticationMethod"
Invoke-MgGraphRequest -Method PATCH -Uri "/beta/users/<user-principal-
name>/authentication/requirements" -Body '{"perUserMfaState":"enabled"}' -ContentType "application/json"
```

## 5.1.4 Ensure that 'Allow users to remember multifactor authentication on devices they trust' is Disabled (Manual)

Level: L1

Remediate from Azure Portal
1. From Azure Home select the Portal Menu
2. Select Microsoft Entra ID
3. Under Manage, click Users
4. Click the Per-user MFA button on the top bar
5. Click on Service settings
6. Uncheck the box next to Allow users to remember multi-factor
authentication on devices they trust
7. Click Save

## 5.3.1 Ensure that Azure Admin Accounts Are Not Used for Daily Operations (Manual)

Level: L1

If admin accounts are being used for daily operations, consider the following:
• Monitor and alert on unusual activity.
• Enforce the principle of least privilege.
• Revoke any unnecessary administrative access.
• Use Conditional Access to limit access to resources.
• Ensure that administrators have separate admin and user accounts.
• Use Microsoft Entra ID Protection to detect, investigate, and remediate identity-
based risks.
• Use Privileged Identity Management (PIM) in Microsoft Entra ID to limit standing
administrator access to privileged roles, discover who has access, and review
privileged access.

## 5.3.2 Ensure that Guest Users are Reviewed on a Regular Basis (Manual)

Level: L1

Remediate from Azure Portal
1. From Azure Home select the Portal Menu
2. Select Microsoft Entra ID
3. Under Manage, select Users
4. Click on Add filter
5. Select User type
6. Select Guest from the Value dropdown
7. Click Apply
8. Check the box next to all Guest users that are no longer required or are inactive
9. Click Delete
10. Click OK
Remediate from Azure CLI
Before deleting the user, disable it (using the ID from the Audit Procedure) to determine
whether any dependent systems rely on it:

```text
az ad user update --id <exampleaccountid@domain.com> --account-enabled false
```

After confirming there are no dependent systems, delete the user:

```text
az ad user delete --id <exampleaccountid@domain.com>
```

Remediate from PowerShell
Before deleting the user, disable it to determine whether any dependent systems rely on
it:

```text
Connect-MgGraph -Scopes 'User.ReadWrite.All'
Update-MgUser -UserId <exampleaccountid@domain.com> -AccountEnabled:$false
```

After confirming there are no dependent systems, delete the user:

```text
Remove-MgUser -UserId <exampleaccountid@domain.com>
```

## 5.3.3 Ensure That Use of the 'User Access Administrator' Role is Restricted (Automated)

Level: L1

Note: A User Access Administrator assignment at the / scope cannot be removed on
the Access control (IAM) page; removing it requires elevated access.
Remediate from Azure Portal
1. From Azure Home select the Portal Menu.
2. Select Subscriptions.
3. Select a subscription.
4. Select Access control (IAM).
5. In the horizontal menu select Roles.
6. Search for User Access Administrator.
7. In the Details column select View.
8. In the horizontal menu select Assignments.
9. Select the user you wish to remove.
10. Select Remove.
Remediate from Azure CLI
Run the following command for each user to remove:

```text
az role assignment delete --assignee <user-principal-name> --role "User Access Administrator" --scope "/"
```

Remediate from PowerShell
Run the following command for each user to remove:

```text
Remove-AzRoleAssignment -SignInName <user-principal-name> -RoleDefinitionName 'User Access Administrator' -Scope '/'
```

## 5.3.4 Ensure that All 'Privileged' Role Assignments are Periodically Reviewed (Manual)

Level: L1

## 5.3.5 Ensure Disabled User Accounts do not Have Read, Write, or Owner Permissions (Manual)

Level: L1

Remediate from Azure Portal
1. Go to Microsoft Entra ID.
2. Under Manage, click Users.
3. Click Add filter.
4. Click Account enabled.
5. Click the toggle switch to set the value to No.
6. Click Apply.
7. Click the Display name of a disabled user account with read, write, or owner
roles assigned.
8. Click Azure role assignments.
9. Click the name of a read, write, or owner role.
10. Click Assignments.
11. Click Remove in the row for the disabled user account.
12. Click Yes.
13. Repeat steps 7-12 for disabled user accounts requiring remediation.
Remediate from PowerShell
Connect to Azure, then remove each read, write, or owner role from the disabled
account (repeat per role and per account):

```text
Connect-AzAccount
$user = Get-AzADUser -UserPrincipalName "<user@domain.com>"
Remove-AzRoleAssignment -ObjectId $user.Id -RoleDefinitionName "<role-definition-
name>"
```

## 5.3.6 Ensure 'Tenant Creator' Role Assignments are Periodically Reviewed (Manual)

Level: L1

Remediate from Azure Portal
1. Go to Microsoft Entra ID.
2. Under Manage, click Roles and administrators.
3. In the search bar, type Tenant Creator.
4. Click the role.
5. Click the name of an assignment.
6. Check the box next to the Tenant Creator role.
7. Click X Remove assignments.
8. Click Yes.
9. Repeat steps 1-8 for each assignment requiring remediation.

## 5.3.7 Ensure All Non-privileged Role Assignments are Periodically Reviewed (Manual)

Level: L1

Remediate from Azure Portal
1. Go to Subscriptions.
2. Click the name of a subscription.
3. Click Access control (IAM).
4. Click Role assignments.
5. Click Job function roles.
6. Check the box next to any inappropriate assignments.
7. Click Delete.
8. Click Yes.
9. Repeat steps 1-8 for each subscription.

## 5.4 Ensure that No Custom Subscription Administrator Roles Exist (Automated)

Level: L1

Remediate from Azure Portal
1. From Azure Home select the Portal Menu.
2. Select Subscriptions.
3. Select a subscription.
4. Select Access control (IAM).
5. Select Roles.
6. Click Type and select Custom role from the drop-down menu.
7. Check the box next to each role which grants subscription administrator
privileges.
8. Select Delete.
9. Select Yes.
Remediate from Azure CLI
List custom roles:

```text
az role definition list --custom-role-only True
```

Check for entries with assignableScope of the subscription, and an action of *.
To remove a violating role:

```text
az role definition delete --name <role name>
```

Note that any role assignments must be removed before a custom role can be deleted.
Ensure impact is assessed before deleting a custom role granting subscription
administrator privileges.

## 5.5 Ensure that a Dedicated Role is Assigned Permissions for Administering Resource Locks (Manual)

Level: L2

Remediate from Azure Portal
To use the built-in role, assign Locks Contributor by following steps 17-26 below,
selecting Locks Contributor in step 19. To create a custom role instead:
1. In the Azure portal, navigate to a subscription or resource group.
2. Click Access control (IAM).
3. Click + Add.
4. Click Add custom role.
5. In the Custom role name field enter Resource Lock Administrator.
6. In the Description field enter Can Administer Resource Locks.
7. For Baseline permissions select Start from scratch.
8. Click Next.
9. Click Add permissions.
10. In the Search for a permission box, type
Microsoft.Authorization/locks.
11. Click the result.
12. Check the box next to Permission.
13. Click Add.
14. Click Review + create.
15. Click Create.
16. Click OK.
17. Click + Add.
18. Click Add role assignment.
19. In the Search by role name, description, permission, or ID
box, type Resource Lock Administrator.
20. Select the role.
21. Click Next.
22. Click + Select members.
23. Select appropriate members.
24. Click Select.
25. Click Review + assign.
26. Click Review + assign again.
27. Repeat steps 1-26 for each subscription or resource group requiring
remediation.
Remediate from Azure CLI
To use the built-in role, assign it:

```text
az role assignment create --assignee <object-id> --role "Locks Contributor" --scope <scope>
```

To create a custom role at a management group instead, then assign it:

```text
az role definition create --role-definition '{"Name":"Resource Lock Administrator","Description":"Can Administer Resource Locks","Actions":["Microsoft.Authorization/locks/*"],"AssignableScopes":["/providers/Microsoft.Management/managementGroups/<management-group-name>"]}'
az role assignment create --assignee <object-id> --role "Resource Lock Administrator" --scope <scope>
```

Remediate from PowerShell
To use the built-in role, assign it:

```text
New-AzRoleAssignment -ObjectId <object-id> -RoleDefinitionName "Locks Contributor" -Scope <scope>
```

To create a custom role at a management group instead, then assign it:

```text
$role = Get-AzRoleDefinition "User Access Administrator"
$role.Id = $null
$role.Name = "Resource Lock Administrator"
$role.Description = "Can Administer Resource Locks"
$role.Actions.Clear()
$role.Actions.Add("Microsoft.Authorization/locks/*")
$role.AssignableScopes.Clear()
# Scope the role to a management group $role.AssignableScopes.Add("/providers/Microsoft.Management/managementGroups/<manag
ement-group-name>")
New-AzRoleDefinition -Role $role
Get-AzRoleDefinition "Resource Lock Administrator"
New-AzRoleAssignment -ObjectId <object-id> -RoleDefinitionName "Resource Lock Administrator" -Scope <scope>
```

## 5.6 Ensure that 'Subscription leaving Microsoft Entra tenant' and 'Subscription entering Microsoft Entra tenant' is set to 'Permit no one' (Manual)

Level: L2

Remediate from Azure Portal
1. From the Azure Portal Home select the portal menu
2. Select Subscriptions
3. In the horizontal menu select Manage Policies
4. Set Subscription leaving Microsoft Entra tenant and
Subscription entering Microsoft Entra tenant to Permit no one
5. Click Save changes

## 5.7 Ensure there are between 2 and 3 Subscription Owners (Automated)

Level: L1

Remediate from Azure Portal
1. Go to Subscriptions.
2. Click the name of a subscription.
3. Click Access Controls (IAM).
4. Click Role assignments.
5. Click Role : All.
6. Click the arrow next to All.
7. Click Owner.
8. Check the box next to members from whom the owner role should be removed.
9. Click Delete.
10. Click Yes.
11. Repeat steps 1-10 for each subscription requiring remediation.
Remediate from Azure CLI
Run the following command to delete role assignments by role assignment id:

```text
az role assignment delete --ids <role-assignment-ids>
```

## 5.8 Ensure the default management group for new subscriptions is not the root management group (Automated)

Level: L1

Note: These steps require the Hierarchy Settings Administrator or Owner
role on the root management group.
Remediate from Azure Portal
1. Navigate to Management groups.
2. Click the root management group (displayed by default as Tenant Root
Group).
3. Click Settings.
4. Click Change default management group.
5. Select the management group designated for new subscriptions.
6. Click Select.
Remediate from Azure CLI
Set the default management group with update, or with create if the audit returned no
hierarchy settings:

```text
az account management-group hierarchy-settings update --name <tenant-id> --default-management-group /providers/Microsoft.Management/managementGroups/<management-
group-id>
az account management-group hierarchy-settings create --name <tenant-id> --default-management-group /providers/Microsoft.Management/managementGroups/<management-
group-id>
```

Remediate from PowerShell
Set the default management group with Update-
AzManagementGroupHierarchySetting, or with New-
AzManagementGroupHierarchySetting if the audit returned no hierarchy settings:

```text
Update-AzManagementGroupHierarchySetting -GroupName <tenant-id> -DefaultManagementGroup <management-group-id>
New-AzManagementGroupHierarchySetting -GroupName <tenant-id> -DefaultManagementGroup <management-group-id>
```

## 5.9 Ensure creating management groups requires write permission on the root management group (Automated)

Level: L1

Note: These steps require the Hierarchy Settings Administrator or Owner
role on the root management group.
Remediate from Azure Portal
1. Navigate to Management groups.
2. Click the root management group (displayed by default as Tenant Root
Group).
3. Click Settings.
4. Enable Require write permissions for creating new management
groups.
Remediate from Azure CLI
Require authorization with update, or with create if the audit returned no hierarchy
settings:

```text
az account management-group hierarchy-settings update --name <tenant-id> --require-authorization-for-group-creation true
az account management-group hierarchy-settings create --name <tenant-id> --require-authorization-for-group-creation true
```

Remediate from PowerShell
Require authorization with Update-AzManagementGroupHierarchySetting, or
with New-AzManagementGroupHierarchySetting if the audit returned no hierarchy
settings:

```text
Update-AzManagementGroupHierarchySetting -GroupName <tenant-id> -Authorization $true
New-AzManagementGroupHierarchySetting -GroupName <tenant-id> -Authorization $true
```

## 5.10 Ensure Emergency Access Accounts Can Regain Azure Resource Access (Manual)

Level: L1

Remediate from Azure Portal
1. Create at least two cloud-only emergency access accounts (not synchronized
from on-premises) and assign them the Global Administrator role as an active,
permanent assignment (not PIM-eligible), following Microsoft's emergency
access account guidance, and store their credentials under dual control.
2. Configure monitoring so that every sign-in by an emergency access account
raises a high-priority alert.
3. Exclude the emergency access accounts (for example through a dedicated
group) from every Conditional Access policy that blocks or restricts sign-in;
report-only policies need no exclusion.
4. Document the recovery procedure. During a recovery, an emergency access
account signs in, goes to Microsoft Entra ID \> Manage \> Properties,
sets Access management for Azure resources to Yes, then signs out
and back in. It assigns Owner at the specific subscription or management group
being recovered — never the Tenant Root Group — to the account that will own
it, restores normal access, then sets Access management for Azure
resources back to No (removing the root-scope User Access
Administrator assignment) and signs out.
5. Test the procedure at least every 90 days and record each result.
Remediate from Azure CLI
An emergency access account elevates access, then signs out and back in. It assigns
Owner at the subscription or management group being recovered (never the Tenant
Root Group), then removes the elevation afterward:

```text
az rest --method post --url "/providers/Microsoft.Authorization/elevateAccess?api-version=2016-07-01"
az role assignment create --assignee "<recovery-owner-object-id>" --role "Owner" --scope "/subscriptions/<subscription-id>"
az role assignment delete --assignee "<emergency-account-object-id>" --role "User Access Administrator" --scope "/"
```

Remediate from PowerShell
After the emergency access account elevates access in the portal and signs out and
back in, it assigns Owner at the subscription or management group being recovered
(never the Tenant Root Group), then removes the elevation:

```text
New-AzRoleAssignment -ObjectId "<recovery-owner-object-id>" -RoleDefinitionName "Owner" -Scope "/subscriptions/<subscription-id>"
Remove-AzRoleAssignment -SignInName "<emergency-account-upn>" -RoleDefinitionName "User Access Administrator" -Scope "/"
```

## 5.11 Ensure Service Principals Holding Azure Role Assignments Do Not Use Client Secrets (Automated)

Level: L2

Complete the prerequisites in the Description before remediating.
Remediate from Azure Portal
1. Navigate to Microsoft Entra ID \> App registrations \> All
applications.
2. Select an application that the audit identified.
3. Click Certificates & secrets.
4. Click Client secrets.
5. Click Delete next to each client secret.
6. Click Yes.
7. Repeat steps 2-6 for each application the audit identified.
Remove client secrets held directly on a service principal from Azure CLI or PowerShell.
Remediate from Azure CLI
Remove each application client secret, using the key ID the audit listed:

```text
az ad app credential delete --id <app-id> --key-id <key-id>
```

List the client secrets held directly on a service principal, then remove each one:

```text
az ad sp credential list --id <service-principal-object-id> --output table
az ad sp credential delete --id <service-principal-object-id> --key-id <key-id>
```

Remediate from PowerShell
List the application's client secrets, then remove each one:

```text
(Get-AzADApplication -ApplicationId <app-id>).PasswordCredentials | Select-Object KeyId, DisplayName, EndDateTime
Remove-AzADAppCredential -ApplicationId <app-id> -KeyId <key-id>
```

List the client secrets held directly on a service principal, then remove each one:

```text
(Get-AzADServicePrincipal -ObjectId <service-principal-object-
id>).PasswordCredentials | Select-Object KeyId, DisplayName, EndDateTime
Remove-AzADSpCredential -ObjectId <service-principal-object-id> -KeyId <key-id>
```

## 5.12 Ensure Role Assignment Management is Delegated with the 'Role Based Access Control Administrator' Role and Conditions (Automated)

Level: L1

Complete the prerequisites in the Description before remediating.
Remediate from Azure Portal
1. Navigate to Subscriptions.
2. Select a subscription.
3. Click Access control (IAM).
4. Click Role assignments.
5. Check the box next to each assignment the audit identified.
6. Click Delete.
7. Click Yes.
8. Click + Add.
9. Click Add role assignment.
10. Click Privileged administrator roles.
11. Select Role Based Access Control Administrator.
12. Click Next.
13. Click + Select members.
14. Select the delegate.
15. Click Select.
16. Click Next.
17. Under What user can do, select Allow user to only assign
selected roles to selected principals (fewer privileges).
18. Click Select roles and principals.
19. Click Configure on the condition template that fits the delegation, such as
Constrain roles.
20. Select the roles, and the principal types or principals, the delegate may
assign.
21. Click Save.
22. Click Review + assign.
23. Repeat steps 1-22 for each delegate and subscription.
Remove an assignment inherited from a management group at the management group
scope, using Azure CLI or PowerShell.
Remediate from Azure CLI
Save the condition to condition.txt; this example limits the delegate to assigning
and removing the listed roles:

```text
((!(ActionMatches{'Microsoft.Authorization/roleAssignments/write'})) OR (@Request[Microsoft.Authorization/roleAssignments:RoleDefinitionId] ForAnyOfAnyValues:GuidEquals {<role-definition-id>})) AND ((!(ActionMatches{'Microsoft.Authorization/roleAssignments/delete'})) OR (@Resource[Microsoft.Authorization/roleAssignments:RoleDefinitionId] ForAnyOfAnyValues:GuidEquals {<role-definition-id>}))
```

Remove each assignment the audit returned:

```text
az role assignment delete --ids <role-assignment-id>
```

Assign the constrained role, where \<principal-type\> is User, Group, or
ServicePrincipal:

```text
condition=$(cat condition.txt)
az role assignment create --assignee-object-id <object-id> --assignee-principal-type <principal-type> --role "Role Based Access Control Administrator" --scope <scope> --condition "$condition" --condition-version "2.0"
```

Remediate from PowerShell
Remove each assignment the audit returned:

```text
Remove-AzRoleAssignment -ObjectId <object-id> -RoleDefinitionName "<role-name>" -Scope <scope>
```

Assign the constrained role with the condition saved in condition.txt:

```text
New-AzRoleAssignment -ObjectId <object-id> -RoleDefinitionName "Role Based Access Control Administrator" -Scope <scope> -Condition (Get-Content -Path condition.txt -Raw) -ConditionVersion "2.0"
```

## 6.1.1.1 Ensure that a 'Diagnostic Setting' Exists for Subscription Activity Logs (Automated)

Level: L1

Remediate from Azure Portal
1. Go to Monitor.
2. Click Activity log.
3. Click Export Activity Logs.
4. Select a subscription.
5. Click + Add diagnostic setting.
6. Enter a Diagnostic setting name.
7. Under Categories, select the log categories to export.
8. Under Destination details, select one or more destinations: Send to Log
Analytics workspace, Archive to a storage account, Stream to
an event hub, or Send to partner solution.
9. Click Save.
10. Repeat steps 4-9 for each subscription.
Remediate from Azure CLI
Run the following command for each subscription:

```text
az monitor diagnostic-settings subscription create --subscription <subscription-id> --name <diagnostic-setting-name> --location <location> --workspace <log-analytics-
workspace-resource-id> --logs '[{"category":"Administrative","enabled":true},{"category":"Security","enabled":true},{"category":"ServiceHealth","enabled":true},{"category":"Alert","enabled":true},{"category":"Recommendation","enabled":true},{"category":"Policy","enabled":true},{"category":"Autoscale","enabled":true},{"category":"ResourceHealth","enabled":true}]'
```

To send the log to a storage account or event hub instead of, or in addition to, a
workspace, add --storage-account \<storage-account-resource-id\> or --
event-hub-auth-rule \<event-hub-authorization-rule-id\> with --event-
hub-name \<event-hub-name\>.
Remediate from PowerShell
Run the following commands for each subscription:

```text
$logCategories = @()
foreach ($category in 'Administrative','Security','ServiceHealth','Alert','Recommendation','Policy','Autoscale','ResourceHealth') {
    $logCategories += New-AzDiagnosticSettingSubscriptionLogSettingsObject -Category $category -Enabled $true
}
New-AzSubscriptionDiagnosticSetting -SubscriptionId <subscription-id> -Name <diagnostic-setting-name> -WorkspaceId <log-analytics-workspace-resource-id> -Log $logCategories
```

To send the log to a storage account or event hub, add -StorageAccountId
\<storage-account-resource-id\> or -EventHubAuthorizationRuleId
\<event-hub-authorization-rule-id\> with -EventHubName \<event-hub-
name\>.

## 6.1.1.2 Ensure Diagnostic Setting Captures Appropriate Categories (Automated)

Level: L1

Remediate from Azure Portal
1. Go to Monitor.
2. Click Activity log.
3. Click Export Activity Logs.
4. Select a subscription.
5. Click Edit setting next to a diagnostic setting that has a destination.
6. Under Categories, check Administrative, Alert, Policy, and
Security.
7. Click Save.
8. Repeat steps 4-7 for each subscription.
Remediate from Azure CLI
Run the following command for each subscription, using the name of the existing
diagnostic setting, and add any other categories it already exports to the --logs list:

```text
az monitor diagnostic-settings subscription update --subscription <subscription-id> --name <diagnostic-setting-name> --logs '[{"category":"Administrative","enabled":true},{"category":"Alert","enabled":true},{"category":"Policy","enabled":true},{"category":"Security","enabled":true}]'
```

Remediate from PowerShell
Run the following commands for each subscription, using the name of the existing
diagnostic setting, and add any other categories it already exports to the list:

```text
$logCategories = @()
foreach ($category in 'Administrative','Alert','Policy','Security') {
    $logCategories += New-AzDiagnosticSettingSubscriptionLogSettingsObject -Category $category -Enabled $true
}
Update-AzSubscriptionDiagnosticSetting -SubscriptionId <subscription-id> -Name <diagnostic-setting-name> -Log $logCategories
```

## 6.1.1.3 Ensure the Storage Account Containing the Container with Activity Logs is Encrypted with Customer-managed Key (CMK) (Manual)

Level: L2

Remediate from Azure Portal
1. Go to Monitor.
2. Select Activity log.
3. Select Export Activity Logs.
4. Select a Subscription.
5. Note the name of the Storage Account for the diagnostic setting.
6. Navigate to Storage accounts.
7. Click on the storage account.
8. Under Security + networking, click Encryption.
9. Next to Encryption type, select Customer-managed keys.
10. Complete the steps to configure a customer-managed key for encryption of
the storage account.
Remediate from Azure CLI

```text
az storage account update --name <name of the storage account> --resource-group <resource group for a storage account> --encryption-key-source=Microsoft.Keyvault --encryption-key-vault <Key Vault URI> --encryption-key-name <KeyName> --encryption-key-version <Key Version>
```

Remediate from PowerShell

```text
Set-AzStorageAccount -ResourceGroupName <resource group name> -Name <storage account name> -KeyvaultEncryption -KeyVaultUri <key vault URI> -KeyName <key name>
```

## 6.1.1.4 Ensure that Logging for Azure Key Vault is 'Enabled' (Automated)

Level: L1

Remediate from Azure Portal
1. Go to Key vaults.
2. Click the name of a key vault.
3. Under Monitoring, click Diagnostic settings.
4. Click Edit setting next to a diagnostic setting, or click Add diagnostic
setting and enter a Diagnostic setting name.
5. Under Category groups, check audit and allLogs.
6. Under Destination details, select at least one destination.
7. Click Save.
8. Repeat steps 2-7 for each key vault requiring remediation.
Remediate from Azure CLI
For each key vault requiring remediation, run the following command:

```text
az monitor diagnostic-settings create --name <diagnostic-setting-name> --resource <key-vault-resource-id> --workspace <log-analytics-workspace-resource-id> --logs '[{"categoryGroup":"audit","enabled":true},{"categoryGroup":"allLogs","enabled":true}]'
```

• To update an existing setting, use its name and supply all of its existing
destinations, log categories, and metrics (--metrics) again, because the
command replaces the whole setting.
• For a storage account or event hub destination, replace --workspace with --
storage-account \<storage-account-resource-id\> or --event-hub
\<event-hub-name\> --event-hub-rule \<event-hub-authorization-
rule-id\>.
Remediate from PowerShell
For each key vault requiring remediation, run the following commands:

```text
$logSettings = @()
$logSettings += New-AzDiagnosticSettingLogSettingsObject -Enabled $true -CategoryGroup audit
$logSettings += New-AzDiagnosticSettingLogSettingsObject -Enabled $true -CategoryGroup allLogs
New-AzDiagnosticSetting -Name <diagnostic-setting-name> -ResourceId <key-vault-
resource-id> -WorkspaceId <log-analytics-workspace-resource-id> -Log $logSettings
```

• To update an existing setting, use its name and supply all of its existing
destinations, log categories, and metrics (-Metric) again, because the
command replaces the whole setting.
• For a storage account or event hub destination, replace -WorkspaceId with -
StorageAccountId \<storage-account-resource-id\> or -
EventHubName \<event-hub-name\> -EventHubAuthorizationRuleId
\<event-hub-authorization-rule-id\>.

## 6.1.1.5 Ensure that Network Security Group Flow Logs are Captured and Sent to Log Analytics (LEGACY) (Manual)

Level: L2

Remediate from Azure Portal
1. Go to Network Watcher.
2. Under Logs, select Migrate flow logs.
3. Select the subscriptions that contain network security group flow logs.
4. For each subscription, select the regions to migrate.
5. Click Download script and JSON file, then run the script as described
under Remediate from PowerShell.
6. After the migration completes, go to Network Watcher \> Flow logs and filter
Flow log type to Network security group.
7. Select the migrated network security group flow logs and click Delete.
8. Confirm that the new virtual network flow logs meet Ensure that Virtual
Network Flow Logs are Captured and Sent to Log Analytics.
Remediate from Azure CLI
For a network security group flow log that cannot be migrated yet, enable it and its
traffic analytics in place:

```text
az network watcher flow-log update --location <location> --name <flow-log-name> --enabled true --traffic-analytics true --workspace <log-analytics-workspace-id>
```

Remediate from PowerShell
Extract MigrateFlowLogs.zip and run the script in PowerShell 7 with the Az
PowerShell module:

```text
.\MigrationFromNsgToAzureFlowLogging.ps1
```

1. Enter 1 to run the analysis, and enter .\RegionSubscriptionConfig.json
when prompted for the scope file.
2. Review the analysis report, then enter 2 (migration with aggregation) or 3
(migration without aggregation).
3. Enter n at the rollback prompt to keep the migration.
For a network security group flow log that cannot be migrated yet, enable it and its
traffic analytics in place:

```text
Set-AzNetworkWatcherFlowLog -Location <location> -Name <flow-log-name> -TargetResourceId <network-security-group-id> -StorageId <storage-account-id> -Enabled $true -EnableTrafficAnalytics -TrafficAnalyticsWorkspaceId <log-analytics-
workspace-id> -Force
```

## 6.1.1.6 Ensure that Virtual Network Flow Logs are Captured and Sent to Log Analytics (Manual)

Level: L2

Remediate from Azure Portal
1. Go to Network Watcher.
2. Under Logs, click Flow logs.
3. Click + Create.
4. Select a subscription.
5. Next to Flow log type, select Virtual network.
6. Click + Select target resource.
7. Select Virtual network.
8. Select a virtual network.
9. Click Confirm selection.
10. Select a storage account, or create a new storage account.
11. Set the retention in days for the storage account.
12. Click Next.
13. Under Analytics, for Flow logs version, select Version 2.
14. Check the box next to Enable traffic analytics.
15. Select a processing interval.
16. Select a Log Analytics Workspace.
17. Click Next.
18. Optionally, add Tags.
19. Click Review + create.
20. Click Create.
21. Repeat steps 1-20 for each subscription or virtual network requiring
remediation.

## 6.1.1.7 Ensure that a Microsoft Entra Diagnostic Setting Exists to Send Microsoft Graph Activity Logs to an Appropriate Destination (Manual)

Level: L2

Remediate from Azure Portal
1. Go to Microsoft Entra ID.
2. Under Monitoring, click Diagnostic settings.
3. Click + Add diagnostic setting.
4. Provide a Diagnostic setting name.
5. Under Logs \> Categories, check the box next to
MicrosoftGraphActivityLogs.
6. Configure an appropriate destination for the logs.
7. Click Save.

## 6.1.1.8 Ensure that a Microsoft Entra Diagnostic Setting Exists to Send Microsoft Entra Activity Logs to an Appropriate Destination (Manual)

Level: L2

Remediate from Azure Portal
1. Go to Microsoft Entra ID.
2. Under Monitoring, click Diagnostic settings.
3. Click + Add diagnostic setting.
4. Provide a Diagnostic setting name.
5. Under Logs \> Categories, check the box next to each of the following logs:
• AuditLogs
• SignInLogs
• NonInteractiveUserSignInLogs
• ServicePrincipalSignInLogs
• ManagedIdentitySignInLogs
• ProvisioningLogs
6. Where the related product is in use, also check the box next to each of the
following logs:
• ADFSSignInLogs (Active Directory Federation Services)
• RiskyUsers, UserRiskEvents, RiskyServicePrincipals, and
ServicePrincipalRiskEvents (Microsoft Entra ID Protection)
• NetworkAccessTrafficLogs, EnrichedOffice365AuditLogs,
RemoteNetworkHealthLogs, and NetworkAccessAlerts (Global
Secure Access)
7. Configure an appropriate destination for the logs.
8. Click Save.

## 6.1.1.9 Ensure that Intune Logs are Captured and Sent to Log Analytics (Manual)

Level: L2

Remediate from Azure Portal
1. Go to Intune.
2. Click Reports.
3. Under Azure monitor, click Diagnostic settings.
4. Click + Add diagnostic setting.
5. Provide a Diagnostic setting name.
6. Under Logs \> Categories, check the box next to each of the following logs:
• AuditLogs
• OperationalLogs
• DeviceComplianceOrg
• Devices
• Windows365AuditLogs
7. Under Destination details, check the box next to Send to Log
Analytics workspace.
8. Select a Subscription.
9. Select a Log Analytics workspace.
10. Click Save.

## 6.1.2.1 Ensure that Activity Log Alert Exists for Create Policy Assignment (Automated)

Level: L1

Note: These steps use the subscription scope this recommendation requires, as the
Audit Note explains; resource groups or resources may be listed alongside the
subscription but add no coverage, because the subscription scope already includes
them. To broaden it, create the same rule in every subscription, for example with a
custom DeployIfNotExists policy or infrastructure as code, as the 'Logging and
Monitoring' section overview describes.
Remediate from Azure Portal
1. Navigate to the Monitor blade.
2. Select Alerts.
3. Select Create.
4. Select Alert rule.
5. Choose a subscription.
6. Select Apply.
7. Select the Condition tab.
8. Click See all signals.
9. Select Create policy assignment (Policy assignment).
10. Click Apply.
11. Select the Actions tab.
12. Click Select action groups to select an existing action group, or
Create action group to create a new action group.
13. Follow the prompts to choose or create an action group.
14. Select the Details tab.
15. Select a Resource group, provide an Alert rule name and an optional
Alert rule description.
16. Click Review + create.
17. Click Create.
Remediate from Azure CLI

```text
az monitor activity-log alert create --resource-group "<resource group name>" --condition category=Administrative and operationName=Microsoft.Authorization/policyAssignments/write --scope "/subscriptions/<subscription ID>" --name "<activity log rule name>" --subscription <subscription ID> --action-group <action group ID>
```

Remediate from PowerShell
Create the conditions object.

```text
$conditions = @()
$conditions += New-AzActivityLogAlertAlertRuleAnyOfOrLeafConditionObject -Equal Administrative -Field category
$conditions += New-AzActivityLogAlertAlertRuleAnyOfOrLeafConditionObject -Equal Microsoft.Authorization/policyAssignments/write -Field operationName
```

Get the Action Group information and store it in a variable, then create a new
Action object.

```text
$actionGroup = Get-AzActionGroup -ResourceGroupName <resource group name> -Name <action group name>
$actionObject = New-AzActivityLogAlertActionGroupObject -Id $actionGroup.Id
```

Create the Scope variable.

```text
$scope = "/subscriptions/<subscription ID>"
```

Create the Activity Log Alert Rule for
Microsoft.Authorization/policyAssignments/write

```text
New-AzActivityLogAlert -Name "<activity alert rule name>" -ResourceGroupName "<resource group name>" -Condition $conditions -Scope $scope -Location global -Action $actionObject -SubscriptionId <subscription ID> -Enabled $true
```

## 6.1.2.2 Ensure that Activity Log Alert exists for Delete Policy Assignment (Automated)

Level: L1

Note: These steps use the subscription scope this recommendation requires, as the
Audit Note explains; resource groups or resources may be listed alongside the
subscription but add no coverage, because the subscription scope already includes
them. To broaden it, create the same rule in every subscription, for example with a
custom DeployIfNotExists policy or infrastructure as code, as the 'Logging and
Monitoring' section overview describes.
Remediate from Azure Portal
1. Navigate to the Monitor blade.
2. Select Alerts.
3. Select Create.
4. Select Alert rule.
5. Choose a subscription.
6. Select Apply.
7. Select the Condition tab.
8. Click See all signals.
9. Select Delete policy assignment (Policy assignment).
10. Click Apply.
11. Select the Actions tab.
12. Click Select action groups to select an existing action group, or
Create action group to create a new action group.
13. Follow the prompts to choose or create an action group.
14. Select the Details tab.
15. Select a Resource group, provide an Alert rule name and an optional
Alert rule description.
16. Click Review + create.
17. Click Create.
Remediate from Azure CLI

```text
az monitor activity-log alert create --resource-group "<resource group name>" --condition category=Administrative and operationName=Microsoft.Authorization/policyAssignments/delete --scope "/subscriptions/<subscription ID>" --name "<activity log rule name>" --subscription <subscription id> --action-group <action group ID>
```

Remediate from PowerShell
Create the conditions object

```text
$conditions = @()
$conditions += New-AzActivityLogAlertAlertRuleAnyOfOrLeafConditionObject -Equal Administrative -Field category
$conditions += New-AzActivityLogAlertAlertRuleAnyOfOrLeafConditionObject -Equal Microsoft.Authorization/policyAssignments/delete -Field operationName
```

Retrieve the Action Group information and store in a variable, then create the
Action object.

```text
$actionGroup = Get-AzActionGroup -ResourceGroupName <resource group name> -Name <action group name>
$actionObject = New-AzActivityLogAlertActionGroupObject -Id $actionGroup.Id
```

Create the Scope variable.

```text
$scope = "/subscriptions/<subscription id>"
```

Create the Activity Log Alert Rule for
Microsoft.Authorization/policyAssignments/delete.

```text
New-AzActivityLogAlert -Name "<activity log alert rule name>" -ResourceGroupName "<resource group name>" -Condition $conditions -Scope $scope -Location global -Action $actionObject -SubscriptionId <subscription ID> -Enabled $true
```

## 6.1.2.3 Ensure that Activity Log Alert Exists for Create or Update Network Security Group (Automated)

Level: L1

Note: These steps use subscription scope. To narrow it, select one or more resource
groups or resources on the Portal Scope tab, or put their resource IDs in the --scope
value (Azure CLI) or the $scope value (PowerShell), for example
/subscriptions/\<subscription ID\>/resourceGroups/\<resource group
name\>; to broaden it, create the same rule in every subscription, for example with a
custom DeployIfNotExists policy or infrastructure as code, as the 'Logging and
Monitoring' section overview describes.
Remediate from Azure Portal
1. Navigate to the Monitor blade.
2. Select Alerts.
3. Select Create.
4. Select Alert rule.
5. Choose a subscription.
6. Select Apply.
7. Select the Condition tab.
8. Click See all signals.
9. Select Create or Update Network Security Group (Network
Security Group).
10. Click Apply.
11. Select the Actions tab.
12. Click Select action groups to select an existing action group, or
Create action group to create a new action group.
13. Follow the prompts to choose or create an action group.
14. Select the Details tab.
15. Select a Resource group, provide an Alert rule name and an optional
Alert rule description.
16. Click Review + create.
17. Click Create.
Remediate from Azure CLI

```text
az monitor activity-log alert create --resource-group "<resource group name>" --condition category=Administrative and operationName=Microsoft.Network/networkSecurityGroups/write --scope "/subscriptions/<subscription ID>" --name "<activity log rule name>" --subscription <subscription id> --action-group <action group ID>
```

Remediate from PowerShell
Create the Conditions object.

```text
$conditions = @()
$conditions += New-AzActivityLogAlertAlertRuleAnyOfOrLeafConditionObject -Equal Administrative -Field category
$conditions += New-AzActivityLogAlertAlertRuleAnyOfOrLeafConditionObject -Equal Microsoft.Network/networkSecurityGroups/write -Field operationName
```

Retrieve the Action Group information and store in a variable, then create the
Actions object.

```text
$actionGroup = Get-AzActionGroup -ResourceGroupName <resource group name> -Name <action group name>
$actionObject = New-AzActivityLogAlertActionGroupObject -Id $actionGroup.Id
```

Create the Scope object

```text
$scope = "/subscriptions/<subscription id>"
```

Create the Activity Log Alert Rule for
Microsoft.Network/networkSecurityGroups/write

```text
New-AzActivityLogAlert -Name "<activity log alert rule name>" -ResourceGroupName "<resource group name>" -Condition $conditions -Scope $scope -Location global -Action $actionObject -SubscriptionId <subscription ID> -Enabled $true
```

## 6.1.2.4 Ensure that Activity Log Alert Exists for Delete Network Security Group (Automated)

Level: L1

Note: These steps use subscription scope. To narrow it, select one or more resource
groups or resources on the Portal Scope tab, or put their resource IDs in the --scope
value (Azure CLI) or the $scope value (PowerShell), for example
/subscriptions/\<subscription ID\>/resourceGroups/\<resource group
name\>; to broaden it, create the same rule in every subscription, for example with a
custom DeployIfNotExists policy or infrastructure as code, as the 'Logging and
Monitoring' section overview describes.
Remediate from Azure Portal
1. Navigate to the Monitor blade.
2. Select Alerts.
3. Select Create.
4. Select Alert rule.
5. Choose a subscription.
6. Select Apply.
7. Select the Condition tab.
8. Click See all signals.
9. Select Delete Network Security Group (Network Security Group).
10. Click Apply.
11. Select the Actions tab.
12. Click Select action groups to select an existing action group, or
Create action group to create a new action group.
13. Follow the prompts to choose or create an action group.
14. Select the Details tab.
15. Select a Resource group, provide an Alert rule name and an optional
Alert rule description.
16. Click Review + create.
17. Click Create.
Remediate from Azure CLI

```text
az monitor activity-log alert create --resource-group "<resource group name>" --condition category=Administrative and operationName=Microsoft.Network/networkSecurityGroups/delete --scope "/subscriptions/<subscription ID>" --name "<activity log rule name>" --subscription <subscription id> --action-group <action group ID>
```

Remediate from PowerShell
Create the Conditions object.

```text
$conditions = @()
$conditions += New-AzActivityLogAlertAlertRuleAnyOfOrLeafConditionObject -Equal Administrative -Field category
$conditions += New-AzActivityLogAlertAlertRuleAnyOfOrLeafConditionObject -Equal Microsoft.Network/networkSecurityGroups/delete -Field operationName
```

Retrieve the Action Group information and store in a variable, then create the
Actions object.

```text
$actionGroup = Get-AzActionGroup -ResourceGroupName <resource group name> -Name <action group name>
$actionObject = New-AzActivityLogAlertActionGroupObject -Id $actionGroup.Id
```

Create the Scope object

```text
$scope = "/subscriptions/<subscription id>"
```

Create the Activity Log Alert Rule for
Microsoft.Network/networkSecurityGroups/delete

```text
New-AzActivityLogAlert -Name "<activity log alert rule name>" -ResourceGroupName "<resource group name>" -Condition $conditions -Scope $scope -Location global -Action $actionObject -SubscriptionId <subscription ID> -Enabled $true
```

## 6.1.2.5 Ensure that Activity Log Alert Exists for Create or Update Security Solution (Automated)

Level: L1

Note: These steps use subscription scope. To narrow it, select one or more resource
groups or resources on the Portal Scope tab, or put their resource IDs in the --scope
value (Azure CLI) or the $scope value (PowerShell), for example
/subscriptions/\<subscription ID\>/resourceGroups/\<resource group
name\>; to broaden it, create the same rule in every subscription, for example with a
custom DeployIfNotExists policy or infrastructure as code, as the 'Logging and
Monitoring' section overview describes.
Remediate from Azure Portal
1. Navigate to the Monitor blade.
2. Select Alerts.
3. Select Create.
4. Select Alert rule.
5. Choose a subscription.
6. Select Apply.
7. Select the Condition tab.
8. Click See all signals.
9. Select Create or Update Security Solutions (Security
Solutions).
10. Click Apply.
11. Select the Actions tab.
12. Click Select action groups to select an existing action group, or
Create action group to create a new action group.
13. Follow the prompts to choose or create an action group.
14. Select the Details tab.
15. Select a Resource group, provide an Alert rule name and an optional
Alert rule description.
16. Click Review + create.
17. Click Create.
Remediate from Azure CLI

```text
az monitor activity-log alert create --resource-group "<resource group name>" --condition category=Administrative and operationName=Microsoft.Security/securitySolutions/write --scope "/subscriptions/<subscription ID>" --name "<activity log rule name>" --subscription <subscription id> --action-group <action group ID>
```

Remediate from PowerShell
Create the Conditions object.

```text
$conditions = @()
$conditions += New-AzActivityLogAlertAlertRuleAnyOfOrLeafConditionObject -Equal Administrative -Field category
$conditions += New-AzActivityLogAlertAlertRuleAnyOfOrLeafConditionObject -Equal Microsoft.Security/securitySolutions/write -Field operationName
```

Retrieve the Action Group information and store in a variable, then create the
Actions object.

```text
$actionGroup = Get-AzActionGroup -ResourceGroupName <resource group name> -Name <action group name>
$actionObject = New-AzActivityLogAlertActionGroupObject -Id $actionGroup.Id
```

Create the Scope object

```text
$scope = "/subscriptions/<subscription ID>"
```

Create the Activity Log Alert Rule for
Microsoft.Security/securitySolutions/write

```text
New-AzActivityLogAlert -Name "<activity log alert rule name>" -ResourceGroupName "<resource group name>" -Condition $conditions -Scope $scope -Location global -Action $actionObject -SubscriptionId <subscription ID> -Enabled $true
```

## 6.1.2.6 Ensure that Activity Log Alert Exists for Delete Security Solution (Automated)

Level: L1

Note: These steps use subscription scope. To narrow it, select one or more resource
groups or resources on the Portal Scope tab, or put their resource IDs in the --scope
value (Azure CLI) or the $scope value (PowerShell), for example
/subscriptions/\<subscription ID\>/resourceGroups/\<resource group
name\>; to broaden it, create the same rule in every subscription, for example with a
custom DeployIfNotExists policy or infrastructure as code, as the 'Logging and
Monitoring' section overview describes.
Remediate from Azure Portal
1. Navigate to the Monitor blade.
2. Select Alerts.
3. Select Create.
4. Select Alert rule.
5. Choose a subscription.
6. Select Apply.
7. Select the Condition tab.
8. Click See all signals.
9. Select Delete Security Solutions (Security Solutions).
10. Click Apply.
11. Select the Actions tab.
12. Click Select action groups to select an existing action group, or
Create action group to create a new action group.
13. Follow the prompts to choose or create an action group.
14. Select the Details tab.
15. Select a Resource group, provide an Alert rule name and an optional
Alert rule description.
16. Click Review + create.
17. Click Create.
Remediate from Azure CLI

```text
az monitor activity-log alert create --resource-group "<resource group name>" --condition category=Administrative and operationName=Microsoft.Security/securitySolutions/delete --scope "/subscriptions/<subscription ID>" --name "<activity log rule name>" --subscription <subscription id> --action-group <action group ID>
```

Remediate from PowerShell
Create the Conditions object.

```text
$conditions = @()
$conditions += New-AzActivityLogAlertAlertRuleAnyOfOrLeafConditionObject -Equal Administrative -Field category
$conditions += New-AzActivityLogAlertAlertRuleAnyOfOrLeafConditionObject -Equal Microsoft.Security/securitySolutions/delete -Field operationName
```

Retrieve the Action Group information and store in a variable, then create the
Actions object.

```text
$actionGroup = Get-AzActionGroup -ResourceGroupName <resource group name> -Name <action group name>
$actionObject = New-AzActivityLogAlertActionGroupObject -Id $actionGroup.Id
```

Create the Scope object

```text
$scope = "/subscriptions/<subscription ID>"
```

Create the Activity Log Alert Rule for
Microsoft.Security/securitySolutions/delete

```text
New-AzActivityLogAlert -Name "<activity log alert rule name>" -ResourceGroupName "<resource group name>" -Condition $conditions -Scope $scope -Location global -Action $actionObject -SubscriptionId <subscription ID> -Enabled $true
```

## 6.1.2.7 Ensure that Activity Log Alert Exists for Create or Update SQL Server Firewall Rule (Automated)

Level: L1

Note: These steps use subscription scope. To narrow it, select one or more resource
groups or resources on the Portal Scope tab, or put their resource IDs in the --scope
value (Azure CLI) or the $scope value (PowerShell), for example
/subscriptions/\<subscription ID\>/resourceGroups/\<resource group
name\>; to broaden it, create the same rule in every subscription, for example with a
custom DeployIfNotExists policy or infrastructure as code, as the 'Logging and
Monitoring' section overview describes.
Remediate from Azure Portal
1. Navigate to the Monitor blade.
2. Select Alerts.
3. Select Create.
4. Select Alert rule.
5. Choose a subscription.
6. Select Apply.
7. Select the Condition tab.
8. Click See all signals.
9. Select Create/Update server firewall rule (Server Firewall
Rule).
10. Click Apply.
11. Select the Actions tab.
12. Click Select action groups to select an existing action group, or
Create action group to create a new action group.
13. Follow the prompts to choose or create an action group.
14. Select the Details tab.
15. Select a Resource group, provide an Alert rule name and an optional
Alert rule description.
16. Click Review + create.
17. Click Create.
Remediate from Azure CLI

```text
az monitor activity-log alert create --resource-group "<resource group name>" --condition category=Administrative and operationName=Microsoft.Sql/servers/firewallRules/write --scope "/subscriptions/<subscription ID>" --name "<activity log rule name>" --subscription <subscription id> --action-group <action group ID>
```

Remediate from PowerShell
Create the Conditions object.

```text
$conditions = @()
$conditions += New-AzActivityLogAlertAlertRuleAnyOfOrLeafConditionObject -Equal Administrative -Field category
$conditions += New-AzActivityLogAlertAlertRuleAnyOfOrLeafConditionObject -Equal Microsoft.Sql/servers/firewallRules/write -Field operationName
```

Retrieve the Action Group information and store in a variable, then create the
Actions object.

```text
$actionGroup = Get-AzActionGroup -ResourceGroupName <resource group name> -Name <action group name>
$actionObject = New-AzActivityLogAlertActionGroupObject -Id $actionGroup.Id
```

Create the Scope object

```text
$scope = "/subscriptions/<subscription ID>"
```

Create the Activity Log Alert Rule for
Microsoft.Sql/servers/firewallRules/write

```text
New-AzActivityLogAlert -Name "<activity log alert rule name>" -ResourceGroupName "<resource group name>" -Condition $conditions -Scope $scope -Location global -Action $actionObject -SubscriptionId <subscription ID> -Enabled $true
```

## 6.1.2.8 Ensure that Activity Log Alert Exists for Delete SQL Server Firewall Rule (Automated)

Level: L1

Note: These steps use subscription scope. To narrow it, select one or more resource
groups or resources on the Portal Scope tab, or put their resource IDs in the --scope
value (Azure CLI) or the $scope value (PowerShell), for example
/subscriptions/\<subscription ID\>/resourceGroups/\<resource group
name\>; to broaden it, create the same rule in every subscription, for example with a
custom DeployIfNotExists policy or infrastructure as code, as the 'Logging and
Monitoring' section overview describes.
Remediate from Azure Portal
1. Navigate to the Monitor blade.
2. Select Alerts.
3. Select Create.
4. Select Alert rule.
5. Choose a subscription.
6. Select Apply.
7. Select the Condition tab.
8. Click See all signals.
9. Select Delete server firewall rule (Server Firewall Rule).
10. Click Apply.
11. Select the Actions tab.
12. Click Select action groups to select an existing action group, or
Create action group to create a new action group.
13. Follow the prompts to choose or create an action group.
14. Select the Details tab.
15. Select a Resource group, provide an Alert rule name and an optional
Alert rule description.
16. Click Review + create.
17. Click Create.
Remediate from Azure CLI

```text
az monitor activity-log alert create --resource-group "<resource group name>" --condition category=Administrative and operationName=Microsoft.Sql/servers/firewallRules/delete --scope "/subscriptions/<subscription ID>" --name "<activity log rule name>" --subscription <subscription id> --action-group <action group ID>
```

Remediate from PowerShell
Create the Conditions object.

```text
$conditions = @()
$conditions += New-AzActivityLogAlertAlertRuleAnyOfOrLeafConditionObject -Equal Administrative -Field category
$conditions += New-AzActivityLogAlertAlertRuleAnyOfOrLeafConditionObject -Equal Microsoft.Sql/servers/firewallRules/delete -Field operationName
```

Retrieve the Action Group information and store in a variable, then create the
Actions object.

```text
$actionGroup = Get-AzActionGroup -ResourceGroupName <resource group name> -Name <action group name>
$actionObject = New-AzActivityLogAlertActionGroupObject -Id $actionGroup.Id
```

Create the Scope object

```text
$scope = "/subscriptions/<subscription ID>"
```

Create the Activity Log Alert Rule for
Microsoft.Sql/servers/firewallRules/delete

```text
New-AzActivityLogAlert -Name "<activity log alert rule name>" -ResourceGroupName "<resource group name>" -Condition $conditions -Scope $scope -Location global -Action $actionObject -SubscriptionId <subscription ID> -Enabled $true
```

## 6.1.2.9 Ensure that Activity Log Alert Exists for Create or Update Public IP Address (Automated)

Level: L1

Note: These steps use subscription scope. To narrow it, select one or more resource
groups or resources on the Portal Scope tab, or put their resource IDs in the --scope
value (Azure CLI) or the $scope value (PowerShell), for example
/subscriptions/\<subscription ID\>/resourceGroups/\<resource group
name\>; to broaden it, create the same rule in every subscription, for example with a
custom DeployIfNotExists policy or infrastructure as code, as the 'Logging and
Monitoring' section overview describes.
Remediate from Azure Portal
1. Navigate to the Monitor blade.
2. Select Alerts.
3. Select Create.
4. Select Alert rule.
5. Choose a subscription.
6. Select Apply.
7. Select the Condition tab.
8. Click See all signals.
9. Select Create or Update Public Ip Address (Public Ip Address).
10. Click Apply.
11. Select the Actions tab.
12. Click Select action groups to select an existing action group, or
Create action group to create a new action group.
13. Follow the prompts to choose or create an action group.
14. Select the Details tab.
15. Select a Resource group, provide an Alert rule name and an optional
Alert rule description.
16. Click Review + create.
17. Click Create.
Remediate from Azure CLI

```text
az monitor activity-log alert create --resource-group "<resource group name>" --condition category=Administrative and operationName=Microsoft.Network/publicIPAddresses/write --scope "/subscriptions/<subscription ID>" --name "<activity log rule name>" --subscription <subscription id> --action-group <action group ID>
```

Remediate from PowerShell
Create the Conditions object.

```text
$conditions = @()
$conditions += New-AzActivityLogAlertAlertRuleAnyOfOrLeafConditionObject -Equal Administrative -Field category
$conditions += New-AzActivityLogAlertAlertRuleAnyOfOrLeafConditionObject -Equal Microsoft.Network/publicIPAddresses/write -Field operationName
```

Retrieve the Action Group information and store in a variable, then create the
Actions object.

```text
$actionGroup = Get-AzActionGroup -ResourceGroupName <resource group name> -Name <action group name>
$actionObject = New-AzActivityLogAlertActionGroupObject -Id $actionGroup.Id
```

Create the Scope object

```text
$scope = "/subscriptions/<subscription ID>"
```

Create the Activity Log Alert Rule for
Microsoft.Network/publicIPAddresses/write

```text
New-AzActivityLogAlert -Name "<activity log alert rule name>" -ResourceGroupName "<resource group name>" -Condition $conditions -Scope $scope -Location global -Action $actionObject -SubscriptionId <subscription ID> -Enabled $true
```

## 6.1.2.10 Ensure that Activity Log Alert Exists for Delete Public IP Address (Automated)

Level: L1

Note: These steps use subscription scope. To narrow it, select one or more resource
groups or resources on the Portal Scope tab, or put their resource IDs in the --scope
value (Azure CLI) or the $scope value (PowerShell), for example
/subscriptions/\<subscription ID\>/resourceGroups/\<resource group
name\>; to broaden it, create the same rule in every subscription, for example with a
custom DeployIfNotExists policy or infrastructure as code, as the 'Logging and
Monitoring' section overview describes.
Remediate from Azure Portal
1. Navigate to the Monitor blade.
2. Select Alerts.
3. Select Create.
4. Select Alert rule.
5. Choose a subscription.
6. Select Apply.
7. Select the Condition tab.
8. Click See all signals.
9. Select Delete Public Ip Address (Public Ip Address).
10. Click Apply.
11. Select the Actions tab.
12. Click Select action groups to select an existing action group, or
Create action group to create a new action group.
13. Follow the prompts to choose or create an action group.
14. Select the Details tab.
15. Select a Resource group, provide an Alert rule name and an optional
Alert rule description.
16. Click Review + create.
17. Click Create.
Remediate from Azure CLI

```text
az monitor activity-log alert create --resource-group "<resource group name>" --condition category=Administrative and operationName=Microsoft.Network/publicIPAddresses/delete --scope "/subscriptions/<subscription ID>" --name "<activity log rule name>" --subscription <subscription id> --action-group <action group ID>
```

Remediate from PowerShell
Create the Conditions object.

```text
$conditions = @()
$conditions += New-AzActivityLogAlertAlertRuleAnyOfOrLeafConditionObject -Equal Administrative -Field category
$conditions += New-AzActivityLogAlertAlertRuleAnyOfOrLeafConditionObject -Equal Microsoft.Network/publicIPAddresses/delete -Field operationName
```

Retrieve the Action Group information and store in a variable, then create the
Actions object.

```text
$actionGroup = Get-AzActionGroup -ResourceGroupName <resource group name> -Name <action group name>
$actionObject = New-AzActivityLogAlertActionGroupObject -Id $actionGroup.Id
```

Create the Scope object

```text
$scope = "/subscriptions/<subscription ID>"
```

Create the Activity Log Alert Rule for
Microsoft.Network/publicIPAddresses/delete

```text
New-AzActivityLogAlert -Name "<activity log alert rule name>" -ResourceGroupName "<resource group name>" -Condition $conditions -Scope $scope -Location global -Action $actionObject -SubscriptionId <subscription ID> -Enabled $true
```

## 6.1.2.11 Ensure that an Activity Log Alert Exists for Service Health (Automated)

Level: L1

Note: These steps create a rule for every event type, service and region in the
subscription. To narrow it, clear event types on the Portal Condition tab, keeping
security advisories; to broaden it, create the same rule in every subscription, for
example by assigning the built-in policy 'Configure subscriptions to enable service
health alert monitoring rule' at a management group, as the 'Logging and Monitoring'
section overview describes.
Remediate from Azure Portal
1. Go to Monitor.
2. Click Alerts.
3. Click + Create.
4. Select Alert rule from the drop-down menu.
5. Choose a subscription.
6. Click Apply.
7. Select the Condition tab.
8. Click See all signals.
9. Select Service health.
10. Click Apply.
11. Open the drop-down menu next to Event types.
12. Check the box next to Select all.
13. Select the Actions tab.
14. Click Select action groups to select an existing action group, or
Create action group to create a new action group.
15. Follow the prompts to choose or create an action group.
16. Select the Details tab.
17. Select a Resource group, provide an Alert rule name and an optional
Alert rule description.
18. Click Review + create.
19. Click Create.
20. Repeat steps 1-19 for each subscription requiring remediation.
Remediate from Azure CLI
For each subscription requiring remediation, run the following command to create a
ServiceHealth alert rule for a subscription:

```text
az monitor activity-log alert create --subscription <subscription-id> --resource-group <resource-group> --name <alert-rule> --condition category=ServiceHealth --scope /subscriptions/<subscription-id> --action-group <action-group>
```

Remediate from PowerShell
Create the Conditions object:

```text
$conditions = @()
$conditions += New-AzActivityLogAlertAlertRuleAnyOfOrLeafConditionObject -Field category -Equal ServiceHealth
```

Retrieve the Action Group information and store in a variable:

```text
$actionGroup = Get-AzActionGroup -ResourceGroupName <resource-group> -Name <action-
group>
```

Create the Actions object:

```text
$actionObject = New-AzActivityLogAlertActionGroupObject -Id $actionGroup.Id
```

Create the Scope object:

```text
$scope = "/subscriptions/<subscription-id>"
```

Create the activity log alert rule:

```text
New-AzActivityLogAlert -Name <alert-rule> -ResourceGroupName <resource-group> -Condition $conditions -Scope $scope -Location global -Action $actionObject -SubscriptionId <subscription-id> -Enabled $true
```

Repeat for each subscription requiring remediation.

## 6.1.2.12 Ensure that Activity Log Alert Exists for Create Role Assignment (Automated)

Level: L1

Note: These steps use the subscription scope this recommendation requires, as the
Audit Note explains; resource groups or resources may be listed alongside the
subscription but add no coverage, because the subscription scope already includes
them. To broaden it, create the same rule in every subscription, for example with a
custom DeployIfNotExists policy or infrastructure as code, as the 'Logging and
Monitoring' section overview describes.
Remediate from Azure Portal
1. Navigate to Monitor.
2. Click Alerts.
3. Click Create.
4. Select Alert rule.
5. On the Scope tab, select the subscription.
6. Click Apply.
7. Select the Condition tab.
8. Click See all signals.
9. Select Create role assignment (Role Assignment).
10. Click Apply.
11. Leave Event level, Status and Event initiated by set to All.
12. Select the Actions tab.
13. Click Select action groups to select an existing action group, or
Create action group to create one.
14. Select the Details tab.
15. Select a Resource group, then enter an Alert rule name and an
optional Alert rule description.
16. Click Review + create.
17. Click Create.
18. Repeat steps 1-17 for each subscription.
Remediate from Azure CLI
Run the following command for each subscription:

```text
az monitor activity-log alert create --subscription <subscription-id> --resource-group <resource-group> --name <alert-rule-name> --scope /subscriptions/<subscription-id> --condition category=Administrative and operationName=Microsoft.Authorization/roleAssignments/write --action-group <action-
group-id>
```

Remediate from PowerShell
Run the following commands for each subscription:

```text
$conditions = @()
$conditions += New-AzActivityLogAlertAlertRuleAnyOfOrLeafConditionObject -Field category -Equal Administrative
$conditions += New-AzActivityLogAlertAlertRuleAnyOfOrLeafConditionObject -Field operationName -Equal Microsoft.Authorization/roleAssignments/write
$actionGroup = Get-AzActionGroup -ResourceGroupName <action-group-resource-group> -Name <action-group-name>
$action = New-AzActivityLogAlertActionGroupObject -Id $actionGroup.Id
New-AzActivityLogAlert -SubscriptionId <subscription-id> -ResourceGroupName <resource-group> -Name <alert-rule-name> -Location global -Scope "/subscriptions/<subscription-id>" -Condition $conditions -Action $action -Enabled $true
```

## 6.1.2.13 Ensure that Activity Log Alert Exists for Delete Role Assignment (Automated)

Level: L1

Note: These steps use the subscription scope this recommendation requires, as the
Audit Note explains; resource groups or resources may be listed alongside the
subscription but add no coverage, because the subscription scope already includes
them. To broaden it, create the same rule in every subscription, for example with a
custom DeployIfNotExists policy or infrastructure as code, as the 'Logging and
Monitoring' section overview describes.
Remediate from Azure Portal
1. Navigate to Monitor.
2. Click Alerts.
3. Click Create.
4. Select Alert rule.
5. On the Scope tab, select the subscription.
6. Click Apply.
7. Select the Condition tab.
8. Click See all signals.
9. Select Delete role assignment (Role Assignment).
10. Click Apply.
11. Leave Event level, Status and Event initiated by set to All.
12. Select the Actions tab.
13. Click Select action groups to select an existing action group, or
Create action group to create one.
14. Select the Details tab.
15. Select a Resource group, then enter an Alert rule name and an
optional Alert rule description.
16. Click Review + create.
17. Click Create.
18. Repeat steps 1-17 for each subscription.
Remediate from Azure CLI
Run the following command for each subscription:

```text
az monitor activity-log alert create --subscription <subscription-id> --resource-group <resource-group> --name <alert-rule-name> --scope /subscriptions/<subscription-id> --condition category=Administrative and operationName=Microsoft.Authorization/roleAssignments/delete --action-group <action-group-id>
```

Remediate from PowerShell
Run the following commands for each subscription:

```text
$conditions = @()
$conditions += New-AzActivityLogAlertAlertRuleAnyOfOrLeafConditionObject -Field category -Equal Administrative
$conditions += New-AzActivityLogAlertAlertRuleAnyOfOrLeafConditionObject -Field operationName -Equal Microsoft.Authorization/roleAssignments/delete
$actionGroup = Get-AzActionGroup -ResourceGroupName <action-group-resource-group> -Name <action-group-name>
$action = New-AzActivityLogAlertActionGroupObject -Id $actionGroup.Id
New-AzActivityLogAlert -SubscriptionId <subscription-id> -ResourceGroupName <resource-group> -Name <alert-rule-name> -Location global -Scope "/subscriptions/<subscription-id>" -Condition $conditions -Action $action -Enabled $true
```

## 6.1.2.14 Ensure that Activity Log Alert Exists for Create or Update Policy Exemption (Automated)

Level: L1

Note: These steps use the subscription scope this recommendation requires, as the
Audit Note explains; resource groups or resources may be listed alongside the
subscription but add no coverage, because the subscription scope already includes
them. To broaden it, create the same rule in every subscription, for example with a
custom DeployIfNotExists policy or infrastructure as code, as the 'Logging and
Monitoring' section overview describes.
Remediate from Azure Portal
1. Navigate to Monitor.
2. Click Alerts.
3. Click Create.
4. Select Alert rule.
5. On the Scope tab, select the subscription.
6. Click Apply.
7. Select the Condition tab.
8. Click See all signals.
9. Select Create policy exemption (Policy exemption).
10. Click Apply.
11. Leave Event level, Status and Event initiated by set to All.
12. Select the Actions tab.
13. Click Select action groups to select an existing action group, or
Create action group to create one.
14. Select the Details tab.
15. Select a Resource group, then enter an Alert rule name and an
optional Alert rule description.
16. Click Review + create.
17. Click Create.
18. Repeat steps 1-17 for each subscription.
Remediate from Azure CLI
Run the following command for each subscription:

```text
az monitor activity-log alert create --subscription <subscription-id> --resource-group <resource-group> --name <alert-rule-name> --scope /subscriptions/<subscription-id> --condition category=Administrative and operationName=Microsoft.Authorization/policyExemptions/write --action-group <action-group-id>
```

Remediate from PowerShell
Run the following commands for each subscription:

```text
$conditions = @()
$conditions += New-AzActivityLogAlertAlertRuleAnyOfOrLeafConditionObject -Field category -Equal Administrative
$conditions += New-AzActivityLogAlertAlertRuleAnyOfOrLeafConditionObject -Field operationName -Equal Microsoft.Authorization/policyExemptions/write
$actionGroup = Get-AzActionGroup -ResourceGroupName <action-group-resource-group> -Name <action-group-name>
$action = New-AzActivityLogAlertActionGroupObject -Id $actionGroup.Id
New-AzActivityLogAlert -SubscriptionId <subscription-id> -ResourceGroupName <resource-group> -Name <alert-rule-name> -Location global -Scope "/subscriptions/<subscription-id>" -Condition $conditions -Action $action -Enabled $true
```

## 6.1.2.15 Ensure that Activity Log Alert Exists for Delete Diagnostic Setting (Automated)

Level: L1

Note: These steps use the subscription scope this recommendation requires, as the
Audit Note explains; resource groups or resources may be listed alongside the
subscription but add no coverage, because the subscription scope already includes
them. To broaden it, create the same rule in every subscription, for example with a
custom DeployIfNotExists policy or infrastructure as code, as the 'Logging and
Monitoring' section overview describes.
Remediate from Azure Portal
1. Navigate to Monitor.
2. Click Alerts.
3. Click Create.
4. Select Alert rule.
5. On the Scope tab, select the subscription.
6. Click Apply.
7. Select the Condition tab.
8. Click See all signals.
9. Select Delete diagnostic setting (Diagnostic Settings).
10. Click Apply.
11. Leave Event level, Status and Event initiated by set to All.
12. Select the Actions tab.
13. Click Select action groups to select an existing action group, or
Create action group to create one.
14. Select the Details tab.
15. Select a Resource group, then enter an Alert rule name and an
optional Alert rule description.
16. Click Review + create.
17. Click Create.
18. Repeat steps 1-17 for each subscription.
Remediate from Azure CLI
Run the following command for each subscription:

```text
az monitor activity-log alert create --subscription <subscription-id> --resource-group <resource-group> --name <alert-rule-name> --scope /subscriptions/<subscription-id> --condition category=Administrative and operationName=Microsoft.Insights/diagnosticSettings/delete --action-group <action-
group-id>
```

Remediate from PowerShell
Run the following commands for each subscription:

```text
$conditions = @()
$conditions += New-AzActivityLogAlertAlertRuleAnyOfOrLeafConditionObject -Field category -Equal Administrative
$conditions += New-AzActivityLogAlertAlertRuleAnyOfOrLeafConditionObject -Field operationName -Equal Microsoft.Insights/diagnosticSettings/delete
$actionGroup = Get-AzActionGroup -ResourceGroupName <action-group-resource-group> -Name <action-group-name>
$action = New-AzActivityLogAlertActionGroupObject -Id $actionGroup.Id
New-AzActivityLogAlert -SubscriptionId <subscription-id> -ResourceGroupName <resource-group> -Name <alert-rule-name> -Location global -Scope "/subscriptions/<subscription-id>" -Condition $conditions -Action $action -Enabled $true
```

## 6.1.2.16 Ensure that Activity Log Alert Exists for Delete Resource Lock (Automated)

Level: L1

Note: These steps use the subscription scope this recommendation requires, as the
Audit Note explains; resource groups or resources may be listed alongside the
subscription but add no coverage, because the subscription scope already includes
them. To broaden it, create the same rule in every subscription, for example with a
custom DeployIfNotExists policy or infrastructure as code, as the 'Logging and
Monitoring' section overview describes.
Remediate from Azure Portal
1. Navigate to Monitor.
2. Click Alerts.
3. Click Create.
4. Select Alert rule.
5. On the Scope tab, select the subscription.
6. Click Apply.
7. Select the Condition tab.
8. Click See all signals.
9. Select Delete management locks (Management locks).
10. Click Apply.
11. Leave Event level, Status and Event initiated by set to All.
12. Select the Actions tab.
13. Click Select action groups to select an existing action group, or
Create action group to create one.
14. Select the Details tab.
15. Select a Resource group, then enter an Alert rule name and an
optional Alert rule description.
16. Click Review + create.
17. Click Create.
18. Repeat steps 1-17 for each subscription.
Remediate from Azure CLI
Run the following command for each subscription:

```text
az monitor activity-log alert create --subscription <subscription-id> --resource-group <resource-group> --name <alert-rule-name> --scope /subscriptions/<subscription-id> --condition category=Administrative and operationName=Microsoft.Authorization/locks/delete --action-group <action-group-id>
```

Remediate from PowerShell
Run the following commands for each subscription:

```text
$conditions = @()
$conditions += New-AzActivityLogAlertAlertRuleAnyOfOrLeafConditionObject -Field category -Equal Administrative
$conditions += New-AzActivityLogAlertAlertRuleAnyOfOrLeafConditionObject -Field operationName -Equal Microsoft.Authorization/locks/delete
$actionGroup = Get-AzActionGroup -ResourceGroupName <action-group-resource-group> -Name <action-group-name>
$action = New-AzActivityLogAlertActionGroupObject -Id $actionGroup.Id
New-AzActivityLogAlert -SubscriptionId <subscription-id> -ResourceGroupName <resource-group> -Name <alert-rule-name> -Location global -Scope "/subscriptions/<subscription-id>" -Condition $conditions -Action $action -Enabled $true
```

## 6.1.2.17 Ensure that Activity Log Alert Exists for Update Key Vault Access Policy (Automated)

Level: L1

Note: These steps use subscription scope. To narrow it, select one or more resource
groups or resources on the Portal Scope tab, or put their resource IDs in the --scope
(Azure CLI) or -Scope (PowerShell) value, for example
/subscriptions/\<subscription-id\>/resourceGroups/\<resource-group\>;
to broaden it, create the same rule in every subscription, for example with a custom
DeployIfNotExists policy or infrastructure as code, as the 'Logging and Monitoring'
section overview describes.
Remediate from Azure Portal
1. Navigate to Monitor.
2. Click Alerts.
3. Click Create.
4. Select Alert rule.
5. On the Scope tab, select the subscription.
6. Click Apply.
7. Select the Condition tab.
8. Click See all signals.
9. Select Update Access Policy (Access Policies).
10. Click Apply.
11. Leave Event level, Status and Event initiated by set to All.
12. Select the Actions tab.
13. Click Select action groups to select an existing action group, or
Create action group to create one.
14. Select the Details tab.
15. Select a Resource group, then enter an Alert rule name and an
optional Alert rule description.
16. Click Review + create.
17. Click Create.
18. Repeat steps 1-17 for each subscription.
Remediate from Azure CLI
Run the following command for each subscription:

```text
az monitor activity-log alert create --subscription <subscription-id> --resource-group <resource-group> --name <alert-rule-name> --scope /subscriptions/<subscription-id> --condition category=Administrative and operationName=Microsoft.KeyVault/vaults/accessPolicies/write --action-group <action-group-id>
```

Remediate from PowerShell
Run the following commands for each subscription:

```text
$conditions = @()
$conditions += New-AzActivityLogAlertAlertRuleAnyOfOrLeafConditionObject -Field category -Equal Administrative
$conditions += New-AzActivityLogAlertAlertRuleAnyOfOrLeafConditionObject -Field operationName -Equal Microsoft.KeyVault/vaults/accessPolicies/write
$actionGroup = Get-AzActionGroup -ResourceGroupName <action-group-resource-group> -Name <action-group-name>
$action = New-AzActivityLogAlertActionGroupObject -Id $actionGroup.Id
New-AzActivityLogAlert -SubscriptionId <subscription-id> -ResourceGroupName <resource-group> -Name <alert-rule-name> -Location global -Scope "/subscriptions/<subscription-id>" -Condition $conditions -Action $action -Enabled $true
```

## 6.1.3.1 Ensure Application Insights are Configured (Automated)

Level: L2

Remediate from Azure Portal
1. Navigate to Application Insights.
2. Under the Basics tab within the PROJECT DETAILS section, select the
Subscription.
3. Select the Resource group.
4. Within the INSTANCE DETAILS, enter a Name.
5. Select a Region.
6. Next to Resource Mode, select Workspace-based.
7. Within the WORKSPACE DETAILS, select the Subscription for the log
analytics workspace.
8. Select the appropriate Log Analytics Workspace.
9. Click Next:Tags \>.
10. Enter the appropriate Tags as Name, Value pairs.
11. Click Next:Review+Create.
12. Click Create.
Remediate from Azure CLI

```text
az monitor app-insights component create --app <app name> --resource-group <resource group name> --location <location> --kind "web" --retention-time <INT days to retain logs> --workspace <log analytics workspace ID> --subscription <subscription ID>
```

Remediate from PowerShell

```text
New-AzApplicationInsights -Kind "web" -ResourceGroupName <resource group name> -Name <app insights name> -location <location> -RetentionInDays <INT days to retain
logs> -SubscriptionID <subscription ID> -WorkspaceResourceId <log analytics workspace ID>
```

## 6.1.4 Ensure that Azure Monitor Resource Logging is Enabled for All Services that Support it (Manual)

Level: L1

Azure Subscriptions should log every access and operation for all resources. Logs
should be sent to Storage and a Log Analytics Workspace or equivalent third-party
system. Logs should be kept in readily-accessible storage for a minimum of one year,
and then moved to inexpensive cold storage for a duration of time as necessary. If
retention policies are set but storing logs in a Storage Account is disabled (for example,
if only Event Hubs or Log Analytics options are selected), the retention policies have no
effect. Enable all monitoring at first, and then be more aggressive moving data to cold
storage if the volume of data becomes a cost concern.
Remediate from Azure Portal
The specific steps for configuring resources within the Azure console vary depending on
resource, but typically the steps are:
1. Go to the resource
2. Click on Diagnostic settings
3. In the blade that appears, click Add diagnostic setting
4. Configure the diagnostic settings
5. Click on Save
Remediate from Azure CLI
For each resource, run the following making sure to use a resource appropriate
JSON encoded category for the --logs option.

```text
az monitor diagnostic-settings create --name <diagnostic settings name> --resource <resource ID> --logs "[{category:<resource specific
category>,enabled:true,rentention-policy:{enabled:true,days:180}}]" --metrics "[{category:AllMetrics,enabled:true,retention-policy:{enabled:true,days:180}}]" <[--event-hub <event hub ID> --event-hub-rule <event hub auth rule ID> | --storage-account <storage account ID> |--workspace <log analytics workspace ID> | --marketplace-partner-id <full resource ID of third-party solution>]>
```

Remediate from PowerShell
Create the log settings object

```text
$logSettings = @()
$logSettings += New-AzDiagnosticSettingLogSettingsObject -Enabled $true -RetentionPolicyDay 180 -RetentionPolicyEnabled $true -Category <resource specific
category>
$logSettings += New-AzDiagnosticSettingLogSettingsObject -Enabled $true -RetentionPolicyDay 180 -RetentionPolicyEnabled $true -Category <resource specific category number 2>
```

Create the metric settings object

```text
$metricSettings = @()
$metricSettings += New-AzDiagnosticSettingMetricSettingsObject -Enabled $true -RetentionPolicyDay 180 -RetentionPolicyEnabled $true -Category AllMetrics
```

Create the diagnostic setting for a specific resource

```text
New-AzDiagnosticSetting -Name "<diagnostic settings name>" -ResourceId <resource
ID> -Log $logSettings -Metric $metricSettings
```

## 6.1.5 Ensure Basic, Free, and Consumption SKUs are not used on Production artifacts requiring monitoring and SLA (Manual)

Level: L2

Each resource has its own process for upgrading from Basic/Free/Consumption to
Standard (or higher) SKUs. Follow the official Microsoft documentation for the relevant
service.
• Public IP Address: https://learn.microsoft.com/en-us/azure/virtual-network/ip-
services/public-ip-upgrade.
• Basic Load Balancer: https://learn.microsoft.com/en-us/azure/load-balancer/load-
balancer-basic-upgrade-guidance.
• Azure Cache for Redis: https://learn.microsoft.com/en-us/azure/azure-cache-for-
redis/cache-how-to-scale.
• Azure SQL Database: https://learn.microsoft.com/en-us/azure/azure-
sql/database/scale-resources.
• VPN Gateway: https://learn.microsoft.com/en-us/azure/vpn-gateway/gateway-
sku-resize.
• Virtual Network Gateway (VPN): https://learn.microsoft.com/azure/vpn-
gateway/gateway-sku-resize
• Azure Bastion: https://learn.microsoft.com/azure/bastion/bastion-faq#is-there-a-
basic-sku (No Basic SKU exists; upgrade = redeploy with Standard SKU.
Developer tier is not supported for production; deploy using Standard SKU.)
• Application Gateway: https://learn.microsoft.com/azure/application-
gateway/upgrade-application-gateway
• Azure Container Registry: https://learn.microsoft.com/azure/container-
registry/container-registry-skus
• Event Hubs: https://learn.microsoft.com/azure/event-hubs/event-hubs-scale
• Service Bus: https://learn.microsoft.com/azure/service-bus-messaging/service-
bus-scaling
• API Management: https://learn.microsoft.com/azure/api-management/upgrade-
and-scale
• Azure Monitor (Log Analytics Workspace):
https://learn.microsoft.com/azure/azure-monitor/logs/cost-logs#pricing-tiers (The
legacy Free tier cannot be upgraded. A new workspace must be created using
the Pay-As-You-Go or Commitment Tier pricing model.)

## 6.1.6 Ensure that 'Public Network Access' for Ingestion and Queries is 'Disabled' for Log Analytics Workspaces (Automated)

Level: L2

Complete the prerequisites in the Description before remediating.
Remediate from Azure Portal
1. Sign in to the Azure portal.
2. Navigate to Log Analytics workspaces.
3. Click the name of a workspace.
4. Under Settings, click Network Isolation.
5. Set Allow public network access for ingestion to No.
6. Set Allow public network access for queries to No.
7. Click Save.
8. Repeat steps 2-7 for each workspace requiring remediation.
Remediate from Azure CLI
For each workspace requiring remediation, run the following command:

```text
az monitor log-analytics workspace update --resource-group <resource-group-name> --workspace-name <workspace-name> --ingestion-access Disabled --query-access Disabled
```

Remediate from PowerShell
For each workspace requiring remediation, run the following command:

```text
Set-AzOperationalInsightsWorkspace -ResourceGroupName <resource-group-name> -Name <workspace-name> -PublicNetworkAccessForIngestion Disabled -PublicNetworkAccessForQuery Disabled
```

## 6.2 Ensure that Resource Locks are set for Mission-Critical Azure Resources (Manual)

Level: L2

Remediate from Azure Portal
1. Navigate to the specific Azure Resource or Resource Group.
2. For each mission-critical resource, click Locks.
3. Click Add.
4. Give the lock a name and a description, then select the type, Read-only or
Delete as appropriate.
5. Click OK.
Remediate from Azure CLI
To lock a resource, provide the name of the resource, its resource type, and its
resource group name:

```text
az lock create --name <lock-name> --lock-type CanNotDelete --resource-group <resource-group-name> --resource-name <resource-name> --resource-type <resource-
type>
```

To apply a read-only lock, use --lock-type ReadOnly.
Remediate from PowerShell

```text
New-AzResourceLock -LockLevel CanNotDelete -LockName <lock-name> -ResourceName <resource-name> -ResourceType <resource-type> -ResourceGroupName <resource-group-
name> -Force
```

To apply a read-only lock, use -LockLevel ReadOnly.

## 7.1.1 Ensure that RDP Access from the Internet is Evaluated and Restricted (Automated)

Level: L1

Remediate from Azure Portal
1. Go to Network security groups.
2. Click the name of a network security group.
3. Under Settings, click Inbound security rules.
4. Check the box next to any inbound security rule matching:
• Port: 3389 or range including 3389
• Protocol: TCP or Any
• Source: 0.0.0.0/0, Internet, or Any
• Action: Allow
5. Click Delete.
6. Click Yes.
7. Repeat steps 1-6 for each network security group requiring remediation.
Remediate from Azure CLI
For each network security group rule requiring remediation, run the following command
to delete the rule:

```text
az network nsg rule delete --resource-group <resource-group> --nsg-name <network-
security-group> --name <rule>
```

## 7.1.2 Ensure that WinRM Access from the Internet is Evaluated and Restricted (Automated)

Level: L1

Remediate from Azure Portal
1. Go to Network security groups.
2. Click the name of a network security group.
3. Under Settings, click Inbound security rules.
4. Identify any inbound security rule matching:
• Port: 5985, 5986, Any, or range including 5985 or 5986
• Protocol: TCP or Any
• Source: 0.0.0.0/0, ::/0, Internet, or Any
• Action: Allow
5. For a matching rule that also allows other ports (Any, a broad range, or several
ports), click the rule, then either remove 5985 and 5986 from Destination
port ranges or set Source to IP Addresses and enter the trusted
addresses in Source IP addresses/CIDR ranges. Click Save.
6. For a matching rule that exists only for WinRM, check the box next to the rule,
click Delete, then click Yes.
7. Repeat steps 1-6 for each network security group requiring remediation.
Remediate from Azure CLI
For a rule that exists only for WinRM, delete it:

```text
az network nsg rule delete --resource-group <resource-group> --nsg-name <network-
security-group> --name <rule>
```

For a rule that also allows other ports, restrict its source or remove 5985 and 5986 from
its destination ports instead:

```text
az network nsg rule update --resource-group <resource-group> --nsg-name <network-
security-group> --name <rule> --source-address-prefixes <trusted-address-range>
az network nsg rule update --resource-group <resource-group> --nsg-name <network-
security-group> --name <rule> --destination-port-ranges <ports-without-5985-5986>
```

Remediate from PowerShell
For a rule that exists only for WinRM, delete it:

```text
Get-AzNetworkSecurityGroup -ResourceGroupName <resource-group> -Name <network-
security-group> | Remove-AzNetworkSecurityRuleConfig -Name <rule> | Set-AzNetworkSecurityGroup
```

For a rule that also allows other ports, restrict its source instead, or assign the
remaining ports to DestinationPortRange the same way:

```text
$nsg = Get-AzNetworkSecurityGroup -ResourceGroupName <resource-group> -Name <network-security-group>
($nsg.SecurityRules | Where-Object { $_.Name -eq '<rule>' }).SourceAddressPrefix = [System.String[]]@('<trusted-address-range>')
$nsg | Set-AzNetworkSecurityGroup
```

## 7.1.3 Ensure that HTTP(S) access from the Internet is evaluated and restricted (Automated)

Level: L1

Remediate from Azure Portal
1. Go to Network security groups.
2. Click the name of a network security group.
3. Under Settings, click Inbound security rules.
4. Check the box next to any inbound security rule matching:
• Port: 80, 443, or range including 80 or 443
• Protocol: TCP or Any
• Source: 0.0.0.0/0, Internet, or Any
• Action: Allow
5. Click Delete.
6. Click Yes.
7. Repeat steps 1-6 for each network security group requiring remediation.
Remediate from Azure CLI
For each network security group rule requiring remediation, run the following command
to delete the rule:

```text
az network nsg rule delete --resource-group <resource-group> --nsg-name <network-
security-group> --name <rule>
```

## 7.1.4 Ensure that UDP Port Access from the Internet is Evaluated and Restricted (Automated)

Level: L1

Remediate from Azure Portal
1. Go to Network security groups.
2. Click the name of a network security group.
3. Under Settings, click Inbound security rules.
4. Check the box next to any inbound security rule matching:
• Port: Port: 53, 123, 161, 389, or 1900, or range including 53, 123, 161,
389, or 1900.
• Protocol: UDP or Any
• Source: 0.0.0.0/0, Internet, or Any
• Action: Allow
5. Click Delete.
6. Click Yes.
7. Repeat steps 1-6 for each network security group requiring remediation.
Remediate from Azure CLI
For each network security group rule requiring remediation, run the following command
to delete the rule:

```text
az network nsg rule delete --resource-group <resource-group> --nsg-name <network-
security-group> --name <rule>
```

## 7.1.5 Ensure that SSH Access from the Internet is Evaluated and Restricted (Automated)

Level: L1

Remediate from Azure Portal
1. Go to Network security groups.
2. Click the name of a network security group.
3. Under Settings, click Inbound security rules.
4. Check the box next to any inbound security rule matching:
• Port: 22 or range including 22
• Protocol: TCP or Any
• Source: 0.0.0.0/0, Internet, or Any
• Action: Allow
5. Click Delete.
6. Click Yes.
7. Repeat steps 1-6 for each network security group requiring remediation.
Remediate from Azure CLI
For each network security group rule requiring remediation, run the following command
to delete the rule:

```text
az network nsg rule delete --resource-group <resource-group> --nsg-name <network-
security-group> --name <rule>
```

## 7.1.6 Ensure that Database Port Access from the Internet is Evaluated and Restricted (Automated)

Level: L1

Remediate from Azure Portal
1. Go to Network security groups.
2. Click the name of a network security group.
3. Under Settings, click Inbound security rules.
4. Identify any inbound security rule matching:
• Port: 1433, 1434, 1521, 3306, 5432, 6379, 27017, Any, or a range
including any of these ports
• Protocol: TCP, UDP, or Any
• Source: 0.0.0.0/0, ::/0, Internet, or Any
• Action: Allow
5. For a matching rule that also allows other ports (Any, a broad range, or several
ports), click the rule, then either replace Destination port ranges with
explicit ports or ranges that exclude the database ports, or set Source to IP
Addresses and enter the trusted addresses in Source IP addresses/CIDR
ranges. Click Save.
6. For a matching rule that exists only for database access, check the box next to
the rule, click Delete, then click Yes.
7. Repeat steps 1-6 for each network security group requiring remediation.
Remediate from Azure CLI
For a rule that exists only for database access, delete it:

```text
az network nsg rule delete --resource-group <resource-group> --nsg-name <network-
security-group> --name <rule>
```

For a rule that also allows other ports, restrict its source or remove the database ports
from its destination ports instead:

```text
az network nsg rule update --resource-group <resource-group> --nsg-name <network-
security-group> --name <rule> --source-address-prefixes <trusted-address-range>
az network nsg rule update --resource-group <resource-group> --nsg-name <network-
security-group> --name <rule> --destination-port-ranges <ports-without-database-
ports>
```

Remediate from PowerShell
For a rule that exists only for database access, delete it:

```text
Get-AzNetworkSecurityGroup -ResourceGroupName <resource-group> -Name <network-
security-group> | Remove-AzNetworkSecurityRuleConfig -Name <rule> | Set-AzNetworkSecurityGroup
```

For a rule that also allows other ports, restrict its source instead, or assign the
remaining ports to DestinationPortRange the same way:

```text
$nsg = Get-AzNetworkSecurityGroup -ResourceGroupName <resource-group> -Name <network-security-group>
($nsg.SecurityRules | Where-Object { $_.Name -eq '<rule>' }).SourceAddressPrefix = [System.String[]]@('<trusted-address-range>')
$nsg | Set-AzNetworkSecurityGroup
```

## 7.2.1 Ensure 'HTTP2' is Set to 'Enabled' on Azure Application Gateway (Automated)

Level: L1

Remediate from Azure Portal
1. Go to Application gateways.
2. Click the name of an application gateway.
3. Under Settings, click Configuration.
4. Under HTTP2, click Enabled.
5. Click Save.
6. Repeat steps 1-5 for each application gateway requiring remediation.
Remediate from Azure CLI
For each application gateway requiring remediation, run the following command to
enable HTTP2:

```text
az network application-gateway update --resource-group <resource-group> --name <application-gateway> --http2 Enabled
```

Remediate from PowerShell
Run the following command to get the application gateway in a resource group with a
given name:

```text
$gateway = Get-AzApplicationGateway -ResourceGroupName <resource-group> -Name <application-gateway>
```

Run the following command to enable HTTP2:

```text
$gateway.EnableHttp2 = $true
```

Run the following command to apply the update:

```text
Set-AzApplicationGateway -ApplicationGateway $gateway
```

Repeat for each application gateway requiring remediation.

## 7.2.2 Ensure the SSL Policy's 'Min protocol version' is Set to 'TLSv1_2' or Higher on Azure Application Gateway (Automated)

Level: L1

Note: The PowerShell method updates the gateway and its SSL profiles in one
operation, which avoids a failed update when an SSL profile still carries a legacy policy.
Remediate from Azure Portal
1. Navigate to Application gateways.
2. Click the name of an application gateway.
3. Under Settings, click Listeners.
4. Under SSL Policy, next to the Selected SSL Policy name, click change.
5. Select Predefined.
6. Select AppGwSslPolicy20220101S, or another policy with a Min protocol
version of TLSv1_2 or higher.
7. Click Save.
8. Under Settings, click SSL settings.
9. Click the name of an SSL profile.
10. Click the SSL Policy tab.
11. If Enable listener-specific SSL Policy is checked, select
Predefined.
12. Select AppGwSslPolicy20220101S, or another policy with a Min
protocol version of TLSv1_2 or higher.
13. Click Save.
14. Repeat steps 9-13 for each SSL profile.
15. Repeat steps 1-14 for each application gateway requiring remediation.
Remediate from Azure CLI
For each application gateway requiring remediation, set the gateway SSL policy:

```text
az network application-gateway ssl-policy set --resource-group <resource-group> --gateway-name <application-gateway> --policy-type Predefined --name AppGwSslPolicy20220101S
```

For each SSL profile with a listener-specific SSL policy, set its policy:

```text
az network application-gateway ssl-profile update --resource-group <resource-group> --gateway-name <application-gateway> --name <ssl-profile> --policy-type Predefined --policy-name AppGwSslPolicy20220101S
```

Remediate from PowerShell
For each application gateway requiring remediation, update the gateway and SSL
profile policies:

```text
$gw = Get-AzApplicationGateway -ResourceGroupName "<resource-group>" -Name "<application-gateway>"
Set-AzApplicationGatewaySslPolicy -ApplicationGateway $gw -PolicyType Predefined -PolicyName AppGwSslPolicy20220101S
foreach ($p in $gw.SslProfiles | Where-Object { $_.SslPolicy }) {
    Set-AzApplicationGatewaySslProfilePolicy -SslProfile $p -PolicyType Predefined -PolicyName AppGwSslPolicy20220101S
}
Set-AzApplicationGateway -ApplicationGateway $gw
```

## 7.2.3 Ensure the SSL Policy's 'Min protocol version' is Set to 'TLSv1_3' on Azure Application Gateway (Automated)

Level: L2

Note: The PowerShell method updates the gateway and its SSL profiles in one
operation, which avoids a failed update when an SSL profile still carries a legacy policy.
Remediate from Azure Portal
1. Navigate to Application gateways.
2. Click the name of an application gateway.
3. Under Settings, click Listeners.
4. Under SSL Policy, next to the Selected SSL Policy name, click change.
5. Select CustomV2.
6. Select TLSv1_3 for Min protocol version.
7. Click Save.
8. Under Settings, click SSL settings.
9. Click the name of an SSL profile.
10. Click the SSL Policy tab.
11. If Enable listener-specific SSL Policy is checked, select
CustomV2.
12. Select TLSv1_3 for Min protocol version.
13. Click Save.
14. Repeat steps 9-13 for each SSL profile.
15. Repeat steps 1-14 for each application gateway requiring remediation.
Remediate from Azure CLI
For each application gateway requiring remediation, set the gateway SSL policy:

```text
az network application-gateway ssl-policy set --resource-group <resource-group> --gateway-name <application-gateway> --policy-type CustomV2 --min-protocol-version TLSv1_3
```

For each SSL profile with a listener-specific SSL policy, set its policy:

```text
az network application-gateway ssl-profile update --resource-group <resource-group> --gateway-name <application-gateway> --name <ssl-profile> --policy-type CustomV2 --min-protocol-version TLSv1_3
```

Remediate from PowerShell
For each application gateway requiring remediation, update the gateway and SSL
profile policies:

```text
$gw = Get-AzApplicationGateway -ResourceGroupName "<resource-group>" -Name "<application-gateway>"
Set-AzApplicationGatewaySslPolicy -ApplicationGateway $gw -PolicyType CustomV2 -MinProtocolVersion TLSv1_3 -CipherSuite @()
foreach ($p in $gw.SslProfiles | Where-Object { $_.SslPolicy }) {
    Set-AzApplicationGatewaySslProfilePolicy -SslProfile $p -PolicyType CustomV2 -MinProtocolVersion TLSv1_3 -CipherSuite @()
}
Set-AzApplicationGateway -ApplicationGateway $gw
```

## 7.2.4 Ensure Bot Protection is Enabled in Azure Web Application Firewall Policy on Azure Application Gateway (Automated)

Level: L2

Remediate from Azure Portal
1. Go to Application gateways.
2. Click the name of an application gateway.
3. Under Settings, click Web application firewall.
4. Under Associated web application firewall policy, click the policy
name.
5. Under Settings, click Managed rules.
6. Click Assign.
7. Under Bot Management ruleset, click to display the drop-down menu.
8. Select a Microsoft_BotManagerRuleSet.
9. Click Save.
10. Click X to close the panel.
11. Repeat steps 1-10 for each application gateway and firewall policy requiring
remediation.
Remediate from Azure CLI
For each firewall policy requiring remediation, run the following command to enable bot
protection:

```text
az network application-gateway waf-policy managed-rule rule-set add --resource-group <resource-group> --policy-name <firewall-policy> --type Microsoft_BotManagerRuleSet --version <0.1|1.0|1.1>
```

## 7.2.5 Ensure Request Body Inspection is Enabled in Azure Web Application Firewall policy on Azure Application Gateway (Automated)

Level: L2

Remediate from Azure Portal
1. Go to Application gateways.
2. Click the name of an application gateway.
3. Under Settings, click Web application firewall.
4. Under Associated web application firewall policy, click the policy
name.
5. Under Settings, click Policy settings.
6. Check the box next to Enforce request body inspection.
7. Click Save.
8. Repeat steps 1-7 for each application gateway and firewall policy requiring
remediation.
Remediate from Azure CLI
For each firewall policy requiring remediation, run the following command to enable
request body inspection:

```text
az network application-gateway waf-policy update --ids <firewall-policy> --policy-settings request-body-check=true
```

## 7.2.6 Ensure Azure Web Application Firewall (WAF) is Enabled on Azure Application Gateway (Automated)

Level: L2

Note: Basic tier application gateways cannot be upgraded to the WAF V2 tier. Create a
new WAF V2 tier application gateway to replace a Basic tier application gateway.
Remediate from Azure Portal
To remediate a Standard V2 tier application gateway:
1. Go to Application gateways.
2. Click Add filter.
3. From the Filter drop-down menu, select SKU size.
4. Check the box next to Standard_v2 only.
5. Click Apply.
6. Click the name of an application gateway.
7. Under Settings, click Web application firewall.
8. Under Configure, next to Tier, click WAF V2.
9. Select an existing or create a new WAF policy.
10. Click Save.
11. Repeat steps 1-10 for each Standard V2 tier application gateway requiring
remediation.

## 7.3 Ensure that Public IP Addresses are Evaluated on a Periodic Basis (Manual)

Level: L1

Remediation will vary significantly depending on your organization's security
requirements for the resources attached to each individual Public IP address.

## 7.4 Ensure Subnets Are Associated with Network Security Groups (Automated)

Level: L1

If using Azure Bastion, complete the prerequisites in the Description before associating
a network security group with AzureBastionSubnet.
Remediate from Azure Portal
1. Go to Virtual networks.
2. Click the name of a virtual network.
3. Under Settings, click Subnets.
4. Click the name of a subnet requiring remediation.
5. Under Security, next to Network security group, click None to display
the drop-down menu.
6. Select a network security group.
7. Click Save.
8. Repeat steps 1-7 for each virtual network and subnet requiring remediation.
Remediate from Azure CLI
For each subnet requiring remediation, run the following command to associate it with a
network security group:

```text
az network vnet subnet update --resource-group <resource-group> --vnet-name <virtual-network> --name <subnet> --network-security-group <network-security-group>
```

## 7.5 Ensure that Network Watcher is 'Enabled' for Azure Regions That are in Use (Automated)

Level: L2

Opting out of Network Watcher automatic enablement is a permanent change. Once
you opt-out you cannot opt-in without contacting support.
To manually enable Network Watcher in each region where you want to use Network
Watcher capabilities, follow the steps below.
Remediate from Azure Portal
1. Use the Search bar to search for and click on the Network Watcher service.
2. Click Create.
3. Select a Region from the drop-down menu.
4. Click Add.
Remediate from Azure CLI

```text
az network watcher configure --locations <region> --enabled true --resource-group <resource_group>
```

## 7.6 Ensure that Virtual Network Flow Log Retention Days is Set to Greater than or Equal to 90 (Automated)

Level: L2

Remediate from Azure Portal
1. Go to Network Watcher.
2. Under Logs, select Flow logs.
3. Click Add filter.
4. From the Filter drop-down menu, select Flow log type.
5. From the Value drop-down menu, check Virtual network only.
6. Click Apply.
7. Click the name of a virtual network flow log.
8. Under Storage Account, set Retention days to 0, 90, or a number greater
than 90. If Retention days is set to 0, the logs are retained indefinitely with no
retention policy.
9. Repeat steps 7 and 8 for each virtual network flow log requiring remediation.
Remediate from Azure CLI
Run the following command update the retention policy for a flow log in a network
watcher, setting retention to 0, 90, or a number greater than 90:

```text
az network watcher flow-log update --location <location> --name <flow-log> --retention <number-of-days>
```

Repeat for each virtual network flow log requiring remediation.

## 7.7 Ensure 'Authentication type' is Set to 'Microsoft Entra ID' Only for Azure VPN Gateway Point-to-Site Configuration (Automated)

Level: L2

Note: The Audience value below is the Microsoft-registered Azure VPN Client app ID;
substitute a custom audience app ID if the organization registered one.
Remediate from Azure Portal
1. Go to Virtual network gateways.
2. Click the name of a VPN gateway.
3. Under Settings, click Point-to-site configuration.
4. Set Tunnel type to a value that includes OpenVPN (SSL).
5. In Authentication type, select Microsoft Entra ID in addition to the
existing selection.
6. Set Tenant to https://login.microsoftonline.com/\<tenant-id\>,
Audience to c632b3df-fb67-4d84-bdcf-b95ad541b5c8, and Issuer to
https://sts.windows.net/\<tenant-id\>/.
7. Click Save, then click Download VPN client and deploy the Azure VPN
Client profile to every point-to-site user.
8. After every user connects with Microsoft Entra ID, clear Azure certificate
and RADIUS authentication, set Tunnel type to OpenVPN (SSL), and
click Save.
9. Repeat steps 1-8 for each VPN gateway requiring remediation.
Remediate from Azure CLI
For each VPN gateway requiring remediation, add Microsoft Entra ID alongside the
existing authentication type and protocols:

```text
az network vnet-gateway update --resource-group <resource-group> --name <gateway-
name> --client-protocol <existing-protocols> OpenVPN --vpn-auth-type <existing-
auth-type> AAD --aad-tenant "https://login.microsoftonline.com/<tenant-id>" --aad-audience "c632b3df-fb67-4d84-bdcf-b95ad541b5c8" --aad-issuer "https://sts.windows.net/<tenant-id>/"
```

Deploy the Azure VPN Client profile to every user. After all users connect with Microsoft
Entra ID, remove the other authentication types:

```text
az network vnet-gateway update --resource-group <resource-group> --name <gateway-
name> --client-protocol OpenVPN --vpn-auth-type AAD
```

## 7.8 Ensure that Network Security Groups override the default 'VirtualNetwork' allow rules (Automated)

Level: L2

Complete the prerequisites in the Description before remediating.
Remediate from Azure Portal
1. Go to Network security groups.
2. Click the name of a network security group associated with a workload subnet or
network interface.
3. Under Settings, click Inbound security rules, then click Add.
4. Set Source to Any, Source port ranges to *, Destination to Any,
Service to Custom, Destination port ranges to *, Protocol to Any,
Action to Deny, and Priority to an unused number higher than every
existing Allow rule, such as the highest free number at or below 4096.
5. Click Add.
6. Under Settings, click Outbound security rules and repeat steps 3-5 to
add an equivalent outbound deny-all rule, unless the subnet is one where
Microsoft prohibits or advises against outbound restriction (Application Gateway
v2 without Network Isolation, or Microsoft Entra Domain Services).
7. Repeat for each network security group requiring remediation.
Remediate from Azure CLI
Add the inbound deny-all rule on each in-scope group, and the outbound deny-all rule
except where Microsoft prohibits or advises against outbound restriction; use an unused
priority higher than the group's allow rules (the highest free number at or below 4096):

```text
az network nsg rule create --resource-group <resource-group> --nsg-name <network-
security-group> --name DenyAllInbound --priority <priority> --direction Inbound --access Deny --protocol '*' --source-address-prefixes '*' --source-port-ranges '*' --destination-address-prefixes '*' --destination-port-ranges '*'
az network nsg rule create --resource-group <resource-group> --nsg-name <network-
security-group> --name DenyAllOutbound --priority <priority> --direction Outbound --access Deny --protocol '*' --source-address-prefixes '*' --source-port-ranges '*' --destination-address-prefixes '*' --destination-port-ranges '*'
```

Remediate from PowerShell
Add the deny-all rules with an unused priority higher than the group's allow rules, then
save the network security group (omit the outbound rule where Microsoft prohibits or
advises against outbound restriction):

```text
$nsg = Get-AzNetworkSecurityGroup -Name <network-security-group> -ResourceGroupName <resource-group>
Add-AzNetworkSecurityRuleConfig -NetworkSecurityGroup $nsg -Name 'DenyAllInbound' -Access Deny -Protocol '*' -Direction Inbound -Priority <priority> -SourceAddressPrefix '*' -SourcePortRange '*' -DestinationAddressPrefix '*' -DestinationPortRange '*'
Add-AzNetworkSecurityRuleConfig -NetworkSecurityGroup $nsg -Name 'DenyAllOutbound' -Access Deny -Protocol '*' -Direction Outbound -Priority <priority> -SourceAddressPrefix '*' -SourcePortRange '*' -DestinationAddressPrefix '*' -DestinationPortRange '*'
Set-AzNetworkSecurityGroup -NetworkSecurityGroup $nsg
```

## 7.9 Ensure Azure Network Security Perimeter is Used to Secure Azure Platform-as-a-service Resources (Manual)

Level: L2

Complete the prerequisites in the Description before remediating.
Remediate from Azure Portal
Create and associate PaaS resources with a new network security perimeter:
1. Go to Network Security Perimeters.
2. Click + Create.
3. Select a Subscription and Resource group, provide a Name, select a
Region, and provide a Profile name.
4. Click Next.
5. Click + Add.
6. Check the box next to a PaaS resource to associate it with the network security
perimeter.
7. Click Select.
8. Click Next.
9. Configure appropriate Inbound access rules for your organization.
10. Click Next.
11. Configure appropriate Outbound access rules for your organization.
12. Click Review + create.
13. Click Create.
Associate PaaS resources with an existing network security perimeter:
1. Go to Network Security Perimeters.
2. Click the name of a network security perimeter.
3. Under Settings, click Associated resources.
4. Click + Add.
5. Select Associate resources with a new profile or Associate
resources with an existing profile.
6. To associate resources with a new profile:
a) Provide a Name.
b) Click Next.
c) Click + Add.
d) Check the box next to a PaaS resource to associate it with the network
security perimeter.
e) Click Select.
f) Click Next.
g) Configure appropriate Inbound access rules for your organization.
h) Click Next.
i) Configure appropriate Outbound access rules for your organization.
j) Click Review + create.
k) Click Create.
7. To associate resources with an existing profile:
a) Next to Profile, click Select to display the drop-down menu.
b) Select a profile.
c) Click + Add.
d) Check the box next to a PaaS resource to associate it with the network
security perimeter.
e) Click Select.
f) Click Associate.
Enforce each association and remove unrestricted inbound rules:
1. Go to Network Security Perimeters.
2. Click the name of a network security perimeter.
3. Under Settings, click Associated resources.
4. Click the ... at the end of an associated resource's row, then click Change
access mode.
5. Select Enforced, then click Apply.
6. Repeat steps 4-5 for each associated resource.
7. Under Settings, click Profiles, click each profile, and remove any inbound
access rule that allows 0.0.0.0/0.
Remediate from Azure CLI
1. If no suitable network security perimeter exists, run the following command to
create one:

```text
az network perimeter create --resource-group <resource-group> --name <network-security-perimeter> --location <location>
```

2. Run the following command to list the perimeter's profiles:

```text
az network perimeter profile list --resource-group <resource-group> --perimeter-name <network-security-perimeter>
```

3. If no suitable profile exists, run the following command to create one:

```text
az network perimeter profile create --resource-group <resource-group> --perimeter-name <network-security-perimeter> --name <profile>
```

4. For each legitimate inbound caller, run the following command to create an
access rule:

```text
az network perimeter profile access-rule create --resource-group <resource-
group> --perimeter-name <network-security-perimeter> --profile-name <profile> --access-rule-name <access-rule> --direction Inbound --address-prefixes "<address-prefix>"
```

5. For each noted resource without an association, run the following command to
associate it in Enforced mode:

```text
az network perimeter association create --resource-group <resource-group> --perimeter-name <network-security-perimeter> --association-name <association> --private-link-resource "{id:<paas-resource-id>}" --profile "{id:<profile-
id>}" --access-mode Enforced
```

6. For each existing association not in Enforced mode, run the following
command:

```text
az network perimeter association update --resource-group <resource-group> --perimeter-name <network-security-perimeter> --association-name <association> --access-mode Enforced
```

7. For each inbound access rule that allows 0.0.0.0/0, run the following
command to delete it:

```text
az network perimeter profile access-rule delete --resource-group <resource-
group> --perimeter-name <network-security-perimeter> --profile-name <profile> --access-rule-name <access-rule>
```

## 7.10 Ensure Azure Web Application Firewall (WAF) is Enabled on Azure Front Door (Automated)

Level: L2

Remediate from Azure Portal
1. Click Create a resource, search for Web Application Firewall
(WAF), select it, and click Create.
2. On the Basics tab, set Policy for to Global WAF (Front Door), set
Front door tier to the tier of the profile, and set Policy state to
Enabled.
3. On the Managed rules and Policy settings tabs, configure the rule sets
and settings the application requires.
4. On the Association tab, click Associate a Front door profile, select
the profile, set Association scope to Domain, select every domain in the
profile, and click Add.
5. Click Review + create, then click Create.
6. Repeat steps 1-5 for each Azure Front Door profile requiring remediation.
Remediate from Azure CLI
Run the following command to create a WAF policy. For a Standard tier profile, use
Standard_AzureFrontDoor as the SKU:

```text
az network front-door waf-policy create --name <waf-policy-name> --resource-group <resource-group> --sku Premium_AzureFrontDoor --disabled false --mode Prevention
```

Run the following command to associate the WAF policy with the profile's domains,
listing every endpoint and custom domain ID:

```text
az afd security-policy create --resource-group <resource-group> --profile-name <profile-name> --security-policy-name <security-policy-name> --domains <domain-id-
1> <domain-id-2> --waf-policy <waf-policy-id>
```

## 7.11 Ensure 'Default outbound access' is Set to 'Disabled' for Virtual Network Subnets (Automated)

Level: L2

Complete the prerequisites in the Description before remediating.
Remediate from Azure Portal
1. Go to Virtual networks.
2. Click the name of a virtual network.
3. Under Settings, click Subnets.
4. Click the name of a subnet requiring remediation.
5. Set Default outbound access to Disabled.
6. Click Save.
7. Repeat steps 1-6 for each virtual network and subnet requiring remediation.
Remediate from Azure CLI
For each subnet requiring remediation, run the following command to make it private:

```text
az network vnet subnet update --resource-group <resource-group> --vnet-name <virtual-network> --name <subnet> --default-outbound false
```

Remediate from PowerShell
For each subnet requiring remediation, run the following commands to make it private:

```text
$vnet = Get-AzVirtualNetwork -ResourceGroupName <resource-group> -Name <virtual-
network>
($vnet.Subnets | Where-Object { $_.Name -eq '<subnet>' }).DefaultOutboundAccess = $false
$vnet | Set-AzVirtualNetwork
```

## 7.12 Ensure that Network Security Group Flow Log Retention Days is Set to Greater than or equal to 90 (LEGACY) (Automated)

Level: L2

Remediate from Azure Portal
1. Go to Network Watcher.
2. Under Logs, select Flow logs.
3. Click the name of a network security group flow log requiring remediation.
4. If the flow log was left disabled by migration to virtual network flow logs, click
Delete and confirm, then skip to the next flow log.
5. Set Status to On.
6. Set Retention days to 0 or to 90 or more.
7. Click Save.
8. Repeat steps 1-7 for each network security group flow log requiring remediation.
Remediate from Azure CLI
For each network security group flow log still in use, run the following command, setting
--retention to 0 or to 90 or more:

```text
az network watcher flow-log update --location <location> --name <flow-log-name> --enabled true --retention <number-of-days>
```

For each flow log left disabled by migration to virtual network flow logs, delete it instead:

```text
az network watcher flow-log delete --location <location> --name <flow-log-name>
```

## 8.1.1.1 Ensure Microsoft Defender CSPM is Set to 'On' (Automated)

Level: L2

Remediate from Azure Portal
1. Go to Microsoft Defender for Cloud.
2. Under Management, click Environment settings.
3. Click the name of a subscription.
4. Select the Defender plans blade.
5. Under Cloud Security Posture Management (CSPM), in the row for
Defender CSPM, set the toggle switch for Status to On.
6. Click Save.
Remediate from Azure CLI
Run the following command to enable Defender CSPM:

```text
az security pricing create --name CloudPosture --tier Standard --extensions name=ApiPosture isEnabled=true
```

Remediate from PowerShell
Run the following command to enable Defender CSPM:

```text
Set-AzSecurityPricing -Name CloudPosture -PricingTier Standard -Extension '[{"name":"ApiPosture","isEnabled":"True"}]'
```

## 8.1.2.1 Ensure Microsoft Defender for APIs is Set to 'On' (Automated)

Level: L2

Remediate from Azure Portal
1. Go to Microsoft Defender for Cloud.
2. Under Management, click Environment settings.
3. Click the name of a subscription.
4. Select the Defender plans blade.
5. Under Cloud Workload Protection (CWP), in the row for APIs, set the
toggle switch for Status to On.
6. Select a plan.
7. Click Save to save the plan selection.
8. Click Save to enable Defender for APIs.
Remediate from Azure CLI
Run the following command to enable Defender for APIs:

```text
az security pricing create --name Api --tier Standard --subplan <subplan>
```

Valid subplan values: P1, P2, P3, P4, and P5.
Remediate from PowerShell
Run the following command to enable Defender for APIs:

```text
Set-AzSecurityPricing -Name Api -PricingTier Standard -SubPlan <subplan>
```

Valid SubPlan values: P1, P2, P3, P4, and P5.

## 8.1.3.1 Ensure that Defender for Servers is Set to 'On' (Automated)

Level: L2

Remediate from Azure Portal
1. Go to Microsoft Defender for Cloud.
2. Under Management, select Environment settings.
3. Click on a subscription name.
4. Click Defender plans in the left pane.
5. Under Cloud Workload Protection (CWP), locate Servers in the Plan
column and set Status to On.
6. Select Save.
7. Repeat steps 1-6 for each subscription requiring remediation.
Remediate from Azure CLI
Run the following command, setting --subplan to P2 where any Plan 2
recommendation in this benchmark applies:

```text
az security pricing create --name VirtualMachines --tier Standard --subplan <P1-or-
P2>
```

Remediate from PowerShell
Run the following command, setting -SubPlan to P2 where any Plan 2
recommendation in this benchmark applies:

```text
Set-AzSecurityPricing -Name 'VirtualMachines' -PricingTier 'Standard' -SubPlan '<P1-or-P2>'
```

## 8.1.3.2 Ensure that 'Vulnerability assessment for machines' Component Status is set to 'On' (Manual)

Level: L2

Remediate from Azure Portal
1. From Azure Home select the Portal Menu
2. Select Microsoft Defender for Cloud
3. Under Management, select Environment Settings
4. Select a subscription
5. Click on Settings & Monitoring
6. Set the Status of Vulnerability assessment for machines to On
7. Click Continue
Repeat the above for any additional subscriptions.

## 8.1.3.3 Ensure that 'Endpoint protection' Component Status is set to 'On' (Automated)

Level: L2

Remediate from Azure Portal
1. From Azure Home select the Portal Menu.
2. Go to Microsoft Defender for Cloud.
3. Under Management, select Environment Settings.
4. Click on the subscription name.
5. Click Settings & monitoring.
6. Set the Status for Endpoint protection to On.
7. Click Continue.
Remediate from Azure CLI
Use the below command to enable Standard pricing tier for Storage Accounts

```text
az account get-access-token --query "{subscription:subscription,accessToken:accessToken}" --out tsv | xargs -L1 bash -c 'curl -X PUT -H "Authorization: Bearer $1" -H "Content-Type: application/json" https://management.azure.com/subscriptions/<subscriptionID>/providers/Microsoft.Security/settings/WDATP?api-version=2022-05-01 -d@"input.json"'
```

Where input.json contains the Request body json data as mentioned below.

```text
{
  "id": "/subscriptions/<Your_Subscription_Id>/providers/Microsoft.Security/settings/WDATP",
  "kind": "DataExportSettings",
  "type": "Microsoft.Security/settings",
  "properties": {
    "enabled": true
  }
}
```

## 8.1.3.4 Ensure that 'Agentless scanning for machines' Component Status is Set to 'On' (Automated)

Level: L2

Remediate from Azure Portal
1. From the Azure Portal Home page, select Microsoft Defender for Cloud
2. Under Management select Environment Settings
3. Select a subscription
4. Under Settings \> Defender Plans, click Settings & monitoring
5. Under the Component column, locate the row for Agentless scanning for
machines
6. Select On
7. Click Continue in the top left
8. Select Save
Repeat the above for any additional subscriptions.
Remediate from Azure CLI
This command sets Defender for Servers to Plan 2 and turns the component on. Before
running it, run the audit command and add one --extensions name=\<extension-
name\> isEnabled=\<True-or-False\> argument for each other extension it lists, so
that their settings are unchanged.

```text
az security pricing create --name VirtualMachines --tier Standard --subplan P2 --extensions name=AgentlessVmScanning isEnabled=True
```

Remediate from PowerShell
This command sets Defender for Servers to Plan 2 and turns the component on. Before
running it, run the audit command and add an entry to the -Extension array for each
other extension it lists, so that their settings are unchanged.

```text
Set-AzSecurityPricing -Name 'VirtualMachines' -PricingTier 'Standard' -SubPlan 'P2' -Extension '[{"name":"AgentlessVmScanning","isEnabled":"True","additionalExtensionProperties":null}]'
```

Where Defender CSPM provides the component instead of Defender for Servers Plan
2, use the Azure Portal procedure. Set-AzSecurityPricing does not enable the
Defender CSPM agentless extensions.

## 8.1.3.5 Ensure that 'File Integrity Monitoring' Component Status is Set to 'On' (Automated)

Level: L2

Remediate from Azure Portal
1. From the Azure Portal Home page, select Microsoft Defender for Cloud
2. Under Management select Environment Settings
3. Select a subscription
4. Under Settings \> Defender Plans, click Settings & monitoring
5. Under the Component column, locate the row for File Integrity
Monitoring
6. Select On
7. Select Edit configuration and select the Log Analytics workspace that
stores the change events, or select Create new
8. Select Apply
9. Click Continue in the top left
10. Select Save
Repeat the above for any additional subscriptions.
Remediate from Azure CLI
This command sets Defender for Servers to Plan 2 and turns the component on. Before
running it, run the audit command for VirtualMachines without the --query
argument, and add one --extensions name=\<extension-name\>
isEnabled=\<True-or-False\> argument for each other extension it lists, so that
their settings are unchanged. This command does not select the Log Analytics
workspace; select it in the Azure Portal as described above.

```text
az security pricing create --name VirtualMachines --tier Standard --subplan P2 --extensions name=FileIntegrityMonitoring isEnabled=True
```

Remediate from PowerShell
This command sets Defender for Servers to Plan 2 and turns the component on. Before
running it, run the PowerShell audit command and add an entry to the -Extension
array for each other extension it lists, so that their settings are unchanged. This
command does not select the Log Analytics workspace; select it in the Azure Portal as
described above.

```text
Set-AzSecurityPricing -Name 'VirtualMachines' -PricingTier 'Standard' -SubPlan 'P2' -Extension '[{"name":"FileIntegrityMonitoring","isEnabled":"True","additionalExtensionProperties":null}]'
```

## 8.1.4.1 Ensure That Microsoft Defender for Containers Is Set To 'On' (Automated)

Level: L2

Remediate from Azure Portal
1. Go to Microsoft Defender for Cloud.
2. Under Management, click Environment settings.
3. Click the name of a subscription.
4. Under Settings, click Defender plans.
5. Under Cloud Workload Protection (CWP), in the row for Containers,
click On in the Status column.
6. If Monitoring coverage displays Partial, click Settings under Partial.
7. Set the status of each of the components to On.
8. Click Continue.
9. Click Save.
10. Repeat steps 1-9 for each subscription.
Remediate from Azure CLI
Note: Microsoft Defender for Container Registries ('ContainerRegistry') is deprecated
and has been replaced by Microsoft Defender for Containers ('Containers').
Run the below command to enable the Microsoft Defender for Containers plan and its
components:

```text
az security pricing create -n 'Containers' --tier 'standard' --extensions name=ContainerRegistriesVulnerabilityAssessments isEnabled=True --extensions name=AgentlessDiscoveryForKubernetes isEnabled=True --extensions name=AgentlessVmScanning isEnabled=True --extensions name=ContainerSensor isEnabled=True
```

Remediate from PowerShell
Note: Microsoft Defender for Container Registries ('ContainerRegistry') is deprecated
and has been replaced by Microsoft Defender for Containers ('Containers').
Run the below command to enable the Microsoft Defender for Containers plan and its
components:

```text
Set-AzSecurityPricing -Name 'Containers' -PricingTier 'Standard' -Extension '[{"name":"ContainerRegistriesVulnerabilityAssessments","isEnabled":"True"},{"name":"AgentlessDiscoveryForKubernetes","isEnabled":"True"},{"name":"AgentlessVmScanning","isEnabled":"True"},{"name":"ContainerSensor","isEnabled":"True"}]'
```

## 8.1.5.1 Ensure That Microsoft Defender for Storage Is Set To 'On' (Automated)

Level: L2

Remediate from Azure Portal
1. Go to Microsoft Defender for Cloud.
2. Under Management, select Environment Settings.
3. Click on the subscription name.
4. Select the Defender plans blade.
5. Set Status to On for Storage.
6. Select Save.
Remediate from Azure CLI
Ensure the output of the below command is Standard

```text
az security pricing create -n StorageAccounts --tier 'standard'
```

Remediate from PowerShell

```text
Set-AzSecurityPricing -Name 'StorageAccounts' -PricingTier 'Standard'
```

## 8.1.6.1 Ensure That Microsoft Defender for App Services Is Set To 'On' (Automated)

Level: L2

Remediate from Azure Portal
1. Go to Microsoft Defender for Cloud
2. Under Management, select Environment Settings
3. Click on the subscription name
4. Select Defender plans
5. Set App Service Status to On
6. Select Save
Remediate from Azure CLI
Run the following command:

```text
az security pricing create -n Appservices --tier 'standard'
```

Remediate from PowerShell
Run the following command:

```text
Set-AzSecurityPricing -Name "AppServices" -PricingTier "Standard"
```

## 8.1.7.1 Ensure That Microsoft Defender for Azure Cosmos DB Is Set To 'On' (Automated)

Level: L2

Remediate from Azure Portal
1. Go to Microsoft Defender for Cloud.
2. Under Management, select Environment Settings.
3. Click on the subscription name.
4. Select the Defender plans blade.
5. On the Databases row click on Select types \>.
6. Set the toggle switch next to Azure Cosmos DB to On.
7. Click Continue.
8. Click Save.
Remediate from Azure CLI
Run the following command for each subscription:

```text
az security pricing create --name CosmosDbs --tier Standard --subscription <subscription-id>
```

Remediate from PowerShell
Run the following command for each subscription to set the Standard pricing tier for
Azure Cosmos DB:

```text
Set-AzSecurityPricing -Name 'CosmosDbs' -PricingTier 'Standard'
```

## 8.1.7.2 Ensure That Microsoft Defender for Open-Source Relational Databases Is Set To 'On' (Automated)

Level: L2

Remediate from Azure Portal
1. Go to Microsoft Defender for Cloud.
2. Under Management, select Environment Settings.
3. Click on the subscription name.
4. Select the Defender plans blade.
5. Click Select types \> in the row for Databases.
6. Set the toggle switch next to Open-source relational databases to On.
7. Select Continue.
8. Select Save.
Remediate from Azure CLI
Run the following command:

```text
az security pricing create -n 'OpenSourceRelationalDatabases' --tier 'standard'
```

Remediate from PowerShell
Use the below command to enable Standard pricing tier for Open-source relational
databases

```text
set-azsecuritypricing -name "OpenSourceRelationalDatabases" -pricingtier "Standard"
```

## 8.1.7.3 Ensure That Microsoft Defender for (Managed Instance) Azure SQL Databases Is Set To 'On' (Automated)

Level: L2

Remediate from Azure Portal
1. Go to Microsoft Defender for Cloud.
2. Under Management, select Environment Settings.
3. Click on the subscription name.
4. Select the Defender plans blade.
5. Click Select types \> in the row for Databases.
6. Set the toggle switch next to Azure SQL Databases to On.
7. Select Continue.
8. Select Save.
Remediate from Azure CLI
Run the following command for each subscription:

```text
az security pricing create --name SqlServers --tier Standard --subscription <subscription-id>
```

Remediate from PowerShell
Run the following command for each subscription:

```text
Set-AzSecurityPricing -Name 'SqlServers' -PricingTier 'Standard'
```

## 8.1.7.4 Ensure That Microsoft Defender for SQL Servers on Machines Is Set To 'On' (Automated)

Level: L2

Remediate from Azure Portal
1. Go to Microsoft Defender for Cloud.
2. Under Management, select Environment Settings.
3. Click on the subscription name.
4. Select the Defender plans blade.
5. Click Select types \> in the row for Databases.
6. Set the toggle switch next to SQL servers on machines to On.
7. Select Continue.
8. Select Save.
Remediate from Azure CLI
Run the following command:

```text
az security pricing create -n SqlServerVirtualMachines --tier 'standard'
```

Remediate from PowerShell
Run the following command:

```text
Set-AzSecurityPricing -Name 'SqlServerVirtualMachines' -PricingTier 'Standard'
```

## 8.1.8.1 Ensure That Microsoft Defender for Key Vault Is Set To 'On' (Automated)

Level: L2

Remediate from Azure Portal
1. Go to Microsoft Defender for Cloud.
2. Under Management, select Environment Settings.
3. Click on the subscription name.
4. Select the Defender plans blade.
5. Select On under Status for Key Vault.
6. Select Save.
Remediate from Azure CLI
Enable the Standard pricing tier for Key Vault with the per-key-vault plan:

```text
az security pricing create -n 'KeyVaults' --tier 'Standard' --subplan 'PerKeyVault'
```

Remediate from PowerShell
Enable the Standard pricing tier for Key Vault with the per-key-vault plan:

```text
Set-AzSecurityPricing -Name 'KeyVaults' -PricingTier 'Standard' -SubPlan 'PerKeyVault'
```

## 8.1.9.1 Ensure That Microsoft Defender for Resource Manager Is Set To 'On' (Automated)

Level: L2

Remediate from Azure Portal
1. Go to Microsoft Defender for Cloud.
2. Under Management, select Environment Settings.
3. Click on the subscription name.
4. Select the Defender plans blade.
5. Select On under Status for Resource Manager.
6. Select Save.
Remediate from Azure CLI
Enable the Standard pricing tier for Defender for Resource Manager with the per-
subscription plan:

```text
az security pricing create -n 'Arm' --tier 'Standard' --subplan 'PerSubscription'
```

Remediate from PowerShell
Enable the Standard pricing tier for Defender for Resource Manager with the per-
subscription plan:

```text
Set-AzSecurityPricing -Name 'Arm' -PricingTier 'Standard' -SubPlan 'PerSubscription'
```

## 8.1.10.1 Ensure That Microsoft Defender for AI Services Is Set To 'On' (Automated)

Level: L2

Remediate from Azure Portal
1. Go to Microsoft Defender for Cloud.
2. Under Management, select Environment Settings.
3. Click on the subscription name.
4. Select the Defender plans blade.
5. Select On under Status for AI services.
6. Select Save.
Remediate from Azure CLI
Enable the Standard pricing tier for AI services:

```text
az security pricing create -n 'AI' --tier 'Standard'
```

Remediate from PowerShell
Enable the Standard pricing tier for AI services:

```text
Set-AzSecurityPricing -Name 'AI' -PricingTier 'Standard'
```

## 8.1.10.2 Ensure that 'Suspicious prompt evidence' Component Status is Set to 'On' (Automated)

Level: L2

Note: These steps require the Owner or Contributor role on each subscription. The
Azure CLI and PowerShell commands set the plan to Standard, which turns it on
where it is off.
Remediate from Azure Portal
1. Navigate to Microsoft Defender for Cloud \> Environment settings.
2. Click the name of a subscription.
3. On the Defender plans page, locate AI services and click Settings.
4. Set Enable user prompt evidence to On.
5. Click Continue.
6. Click Save.
7. Repeat steps 1-6 for each subscription.
Remediate from Azure CLI
Run the following command for each subscription. For each other extension the Audit
listed, repeat --extensions with its name, current isEnabled value, and any
additionalExtensionProperties so the update leaves it unchanged.

```text
az security pricing create -n 'AI' --tier 'Standard' --subscription <subscription-
id> --extensions name=AIPromptEvidence isEnabled=True
```

Remediate from PowerShell
Run the following commands for each subscription. They set AIPromptEvidence to
True, adding it if absent, and resubmit the plan's other extensions unchanged.

```text
Set-AzContext -Subscription <subscription-id>
$extensions = @(((Get-AzSecurityPricing -Name 'AI').Extensions | ConvertFrom-Json) | Select-Object name, isEnabled, additionalExtensionProperties)
$row = $extensions | Where-Object { $_.name -eq 'AIPromptEvidence' }
if ($row) { $row.isEnabled = 'True' } else { $extensions += [pscustomobject]@{ name = 'AIPromptEvidence'; isEnabled = 'True'; additionalExtensionProperties = $null } } Set-AzSecurityPricing -Name 'AI' -PricingTier 'Standard' -Extension (ConvertTo-Json -InputObject $extensions -Compress -Depth 5)
```

## 8.1.11 Ensure that Microsoft Defender for Cloud is Configured to Check VM Operating Systems for Updates (Automated)

Level: L1

Remediate from Azure Portal
1. Go to Microsoft Defender for Cloud.
2. Select Recommendations.
3. Select Machines should be configured to periodically check
for missing system updates.
4. Select the unhealthy machines, then click Fix.
5. Select System updates should be installed on your machines
(powered by Azure Update Manager).
6. Select the unhealthy machines, then click Fix to install the missing updates.
Remediate from Azure CLI
For each Windows virtual machine requiring remediation, run the following command:

```text
az vm update --resource-group <resource-group> --name <vm-name> --set osProfile.windowsConfiguration.patchSettings.assessmentMode=AutomaticByPlatform
```

For each Linux virtual machine requiring remediation, run the following command:

```text
az vm update --resource-group <resource-group> --name <vm-name> --set osProfile.linuxConfiguration.patchSettings.assessmentMode=AutomaticByPlatform
```

## 8.1.12 Ensure Continuous Export of Microsoft Defender for Cloud alerts is configured to a SIEM (Manual)

Level: L2

Remediate from Azure Portal
Connect Microsoft Defender for Cloud to a SIEM such as Microsoft Sentinel or another
log analytics solution.
1. Go to Microsoft Defender for Cloud.
2. Under Management, click Environment Settings.
3. Expand the Tenant Root Group(s) to reveal subscriptions.
For each subscription listed:
1. Click the subscription name to open the Defender Plans settings
2. In the settings on the left, click Continuous Export
3. Select Event Hub, Log Analytics Workspace, or both depending on your
environment.
4. Set Export enabled to On
5. Under Exported data types, ensure that at least Security Alerts (Medium
and High) is checked.
6. Under Export target, set the target Event Hub or Log Analytics Workspace which
is tied to a SIEM that is configured to monitor and alert for security alerts.
Ensure security alerts are included in the security operations workflow and incident
response plan.

## 8.1.13 Ensure that non-deprecated Microsoft Cloud Security Benchmark policies are not set to 'Disabled' (Manual)

Level: L1

No remediation is required for deprecated MCSB policies set to Disabled.
For non-deprecated policies found to be set to Disabled, restore the effect to its
default value or document an approved organizational exception.
Remediate from Azure Portal
1. From Azure Home, select the Portal Menu.
2. Select Microsoft Defender for Cloud.
3. Under Management, select Environment settings.
4. Click on the appropriate Management Group or Subscription.
5. Click Security policies in the left column.
6. Click Microsoft cloud security benchmark.
7. Click Add filter, select Effect, check Disabled, and click Apply.
8. Confirm the displayed policy is not deprecated before proceeding.
9. Click the blue ellipsis ... to the right of the policy name and select Manage effect
and parameters.
10. Under Policy effect, select Audit.
11. Click Save, then click Refresh.
12. Repeat steps 8–11 for each non-deprecated disabled policy.
13. Repeat steps 1–12 for each Management Group or Subscription requiring
remediation.

## 8.1.14 Ensure that Microsoft Defender for Cloud Sends Security Alert Emails to Users with the 'Owner' Role (Automated)

Level: L1

Remediate from Azure Portal
1. From Azure Home select the Portal Menu.
2. Select Microsoft Defender for Cloud.
3. Under Management, select Environment settings.
4. Click the appropriate management group, subscription, or workspace.
5. Click Email notifications.
6. In the All users with the following roles drop-down, select Owner.
7. Click Save.
8. Repeat steps 1-7 for each subscription requiring remediation.
Remediate from Azure CLI
For each subscription requiring remediation, save the current security contact, because
the write below replaces the whole object:

```text
az rest --method get --uri "https://management.azure.com/subscriptions/<subscription-
id>/providers/Microsoft.Security/securityContacts/default?api-version=2023-12-01-preview" --query "{properties:properties}" > input.json
```

In input.json, add Owner to notificationsByRole.roles and set state to On,
keeping every existing role, email, and notification source. The result has this shape:

```text
{
  "properties": {
    "emails": "<existing-email-addresses>",
    "isEnabled": true,
    "notificationsByRole": {
      "state": "On",
      "roles": ["Owner", "<existing-roles>"]
    },
    "notificationsSources": [
      {
        "sourceType": "Alert",
        "minimalSeverity": "<existing-severity>"
      },
      {
        "sourceType": "AttackPath",
        "minimalRiskLevel": "<existing-risk-level>"
      }
    ]
  }
}
```

Run the following command to write the edited contact back:

```text
az rest --method put --uri "https://management.azure.com/subscriptions/<subscription-
id>/providers/Microsoft.Security/securityContacts/default?api-version=2023-12-01-preview" --body @input.json
```

## 8.1.15 Ensure 'Additional email addresses' is Configured with a Security Contact Email (Automated)

Level: L1

Remediate from Azure Portal
1. From Azure Home select the Portal Menu.
2. Select Microsoft Defender for Cloud.
3. Under Management, select Environment Settings.
4. Click on the appropriate Management Group, Subscription, or Workspace.
5. Click on Email notifications.
6. Enter a valid security contact email address (or multiple addresses separated by
commas) in the Additional email addresses field.
7. Click Save.
Remediate from Azure CLI
Use the below command to set Security contact emails to On.

```text
az account get-access-token --query "{subscription:subscription,accessToken:accessToken}" --out tsv | xargs -L1 bash -c 'curl -X PUT -H "Authorization: Bearer $1" -H "Content-Type: application/json" https://management.azure.com/subscriptions/$0/providers/Microsoft.Security/securityContacts/default?api-version=2020-01-01-preview -d@"input.json"'
```

Where input.json contains the data below, replacing validEmailAddress with a
single email address or multiple comma-separated email addresses:

```text
    {
      "id": "/subscriptions/<Your_Subscription_Id>/providers/Microsoft.Security/securityContacts/default",
      "name": "default",
      "type": "Microsoft.Security/securityContacts",
      "properties": {
        "email": "<validEmailAddress>",
        "alertNotifications": "On",
        "alertsToAdmins": "On"
      }
    }
```

## 8.1.16 Ensure that 'Notify about alerts with the following severity (or higher)' is Enabled (Automated)

Level: L1

Remediate from Azure Portal
1. From Azure Home select the Portal Menu.
2. Select Microsoft Defender for Cloud.
3. Under Management, select Environment settings.
4. Click on the appropriate Subscription.
5. Click on Email notifications.
6. Under Notification types, check box next to Notify about alerts
with the following severity (or higher) and select an appropriate
severity level from the drop-down menu.
7. Click Save.
8. Repeat steps 1-7 for each Subscription requiring remediation.
Remediate from Azure CLI
Use the below command to enable Send email notification for high
severity alerts:

```text
az account get-access-token --query "{subscription:subscription,accessToken:accessToken}" --out tsv | xargs -L1 bash -c 'curl -X PUT -H "Authorization: Bearer $1" -H "Content-Type: application/json" https://management.azure.com/subscriptions/<$0>/providers/Microsoft.Security/securityContacts/default1?api-version=2017-08-01-preview -d@"input.json"'
```

Where input.json contains the data below, replacing validEmailAddress with a
single email address or multiple comma-separated email addresses:

```text
{
  "id": "/subscriptions/<subscriptionId>/providers/Microsoft.Security/securityContacts/default",
  "name": "default",
  "type": "Microsoft.Security/securityContacts",
  "properties": {
  "email": "<validEmailAddress>",
  "alertNotifications": "On",
  "alertsToAdmins": "On"
  }
}
```

## 8.1.17 Ensure that 'Notify about attack paths with the following risk level (or higher)' is Enabled (Automated)

Level: L1

Remediate from Azure Portal
1. From Azure Home select the Portal Menu.
2. Select Microsoft Defender for Cloud.
3. Under Management, select Environment settings.
4. Click on the appropriate Subscription.
5. Click on Email notifications.
6. Under Notification types, check the box next to Notify about attack paths
with the following risk level (or higher), and select an
appropriate risk level from the drop-down menu.
7. Repeat steps 1-6 for each Subscription.

## 8.1.18 Ensure that Microsoft Defender External Attack Surface Monitoring (EASM) is Enabled (Manual)

Level: L2

Remediate from Azure Portal
1. Go to Microsoft Defender EASM.
2. Click + Create.
3. Under Project details, select a subscription.
4. Select or create a resource group.
5. Under Instance details, enter a name for the workspace.
6. Select a region.
7. Click Review + create.
8. Click Create.
9. Once the deployment has completed, go to Microsoft Defender EASM.
10. Click the workspace name.
11. Configure the workspace appropriately for your environment and
organization.

## 8.2.1 Ensure That Microsoft Defender for IoT Hub Is Set To 'On' (Manual)

Level: L2

Remediate from Azure Portal
1. Go to IoT Hub.
2. Select an IoT Hub to validate.
3. Select Overview in Defender for IoT.
4. Click on Secure your IoT solution, and complete the onboarding.

## 8.3.1.1 Ensure that Azure Key Vault Managed HSM is Used when Required (Manual)

Level: L2

Requisite Permissions - read section overview!
Creating a Managed HSM needs Azure Resource Manager permissions. Downloading
the security domain to activate it needs the Managed HSM local RBAC role Managed
HSM Administrator, which the administrators named at creation hold.
Remediate from Azure CLI
Run the following command to store the object ID of the signed-in user, or prepare a
space-separated list of administrator object IDs instead:

```text
oid=$(az ad signed-in-user show --query id --output tsv)
```

Run the following command to create a Managed HSM:

```text
az keyvault create --resource-group <resource-group> --hsm-name <hsm-name> --location <location> --retention-days <retention-days> --administrators $oid
```

The HSM must then be activated by downloading its security domain, encrypted with at
least three and at most ten RSA public keys. Generate each key pair, for example with
OpenSSL:

```text
openssl req -newkey rsa:2048 -nodes -keyout cert_1.key -x509 -days 365 -out cert_1.cer
```

As an HSM administrator, run the following command to download the security domain
and activate the Managed HSM, setting --sd-quorum to the number of private keys
required to decrypt it:

```text
az keyvault security-domain download --hsm-name <hsm-name> --sd-wrapping-keys <cert-1>.cer <cert-2>.cer <cert-3>.cer --sd-quorum <quorum> --security-domain-file <hsm-name>-SD.json
```

Store the security domain file and the RSA private keys offline under separate custody;
they are required for disaster recovery.

## 8.3.1.2 Ensure that Logging for Azure Key Vault Managed HSM is 'Enabled' (Automated)

Level: L1

Remediate from Azure Portal
1. Go to Managed HSM Pools.
2. Click the name of a Managed HSM.
3. Under Monitoring, click Diagnostic settings.
4. Click Edit setting next to a diagnostic setting, or click Add diagnostic
setting and enter a Diagnostic setting name.
5. Under Category groups, check audit.
6. Under Destination details, select at least one destination.
7. Click Save.
8. Repeat steps 1-7 for each Managed HSM requiring remediation.
Remediate from Azure CLI
For each Managed HSM requiring remediation, run the following command:

```text
az monitor diagnostic-settings create --name <diagnostic-setting-name> --resource <managed-hsm-resource-id> --workspace <log-analytics-workspace-resource-id> --logs '[{"category":"AuditEvent","enabled":true}]'
```

• To update an existing setting, use its name and supply all of its existing
destinations, log categories, and metrics (--metrics) again, because the
command replaces the whole setting.
• For a storage account or event hub destination, replace --workspace with --
storage-account \<storage-account-resource-id\> or --event-hub
\<event-hub-name\> --event-hub-rule \<event-hub-authorization-
rule-id\>.
Remediate from PowerShell
For each Managed HSM requiring remediation, run the following commands:

```text
$logSettings = New-AzDiagnosticSettingLogSettingsObject -Enabled $true -Category AuditEvent
New-AzDiagnosticSetting -Name <diagnostic-setting-name> -ResourceId <managed-hsm-
resource-id> -WorkspaceId <log-analytics-workspace-resource-id> -Log $logSettings
```

• To update an existing setting, use its name and supply all of its existing
destinations, log categories, and metrics (-Metric) again, because the
command replaces the whole setting.
• For a storage account or event hub destination, replace -WorkspaceId with -
StorageAccountId \<storage-account-resource-id\> or -
EventHubName \<event-hub-name\> -EventHubAuthorizationRuleId
\<event-hub-authorization-rule-id\>.

## 8.3.1.3 Ensure Keys in Azure Key Vault Premium are HSM- Protected (Automated)

Level: L2

Note: Creating and disabling keys needs the Key Vault Crypto Officer role, or
the Create and Update key permissions on a vault that uses access policies.
Remediate from Azure CLI
For each software-protected RSA key, create an HSM-protected replacement of the
same size (for an EC key, use --kty EC-HSM --curve \<curve\>):

```text
az keyvault key create --vault-name <key-vault> --name <new-key-name> --kty RSA-HSM --size <key-size>
```

Move each workload that uses the software-protected key to the new key, then disable
the software-protected key:

```text
az keyvault key set-attributes --vault-name <key-vault> --name <key-name> --enabled false
```

Remediate from PowerShell
For each software-protected RSA key, create an HSM-protected replacement of the
same size (for an EC key, use -KeyType EC -CurveName \<curve\>):

```text
Add-AzKeyVaultKey -VaultName <key-vault> -Name <new-key-name> -Destination HSM -KeyType RSA -Size <key-size>
```

Move each workload that uses the software-protected key to the new key, then disable
the software-protected key:

```text
Update-AzKeyVaultKey -VaultName <key-vault> -Name <key-name> -Enable $false
```

## 8.3.1.4 Ensure 'Purge protection' is Set to 'Enabled' for Azure Key Vault Managed HSM (Automated)

Level: L1

Note: Enabling purge protection requires Azure Resource Manager write access to the
Managed HSM, such as the Managed HSM Contributor role, and cannot be
reversed.
Remediate from Azure CLI
For each Managed HSM requiring remediation, run the following command to enable
purge protection:

```text
az keyvault update-hsm --resource-group <resource-group> --hsm-name <hsm-name> --enable-purge-protection true
```

Remediate from PowerShell
For each Managed HSM requiring remediation, run the following command to enable
purge protection:

```text
Update-AzKeyVaultManagedHsm -ResourceGroupName <resource-group> -Name <hsm-name> -EnablePurgeProtection
```

## 8.3.1.5 Ensure 'Public Network Access' is 'Disabled' for Azure Key Vault Managed HSM (Automated)

Level: L2

Complete the prerequisites in the Description before remediating.
Remediate from Azure Portal
1. Go to Managed HSM Pools.
2. Click the name of a Managed HSM.
3. Under Settings, click Networking.
4. Click the Public access tab.
5. Under Public network access, click Manage.
6. Next to Public network access, select Disable.
7. Click Save.
8. Repeat steps 1-7 for each Managed HSM requiring remediation.
Remediate from Azure CLI
For each Managed HSM requiring remediation, run the following command to disable
public network access:

```text
az keyvault update-hsm --resource-group <resource-group> --hsm-name <hsm-name> --public-network-access Disabled
```

Remediate from PowerShell
For each Managed HSM requiring remediation, run the following command to disable
public network access:

```text
Update-AzKeyVaultManagedHsm -ResourceGroupName <resource-group> -Name <hsm-name> -PublicNetworkAccess Disabled
```

## 8.3.1.6 Ensure Private Endpoints are Used to Access Azure Key Vault Managed HSM (Automated)

Level: L2

Note: A private endpoint carries client traffic only when the private DNS zone
privatelink.managedhsm.azure.net is linked to the client's virtual network and
holds a record for the HSM, so configure that zone with each endpoint.
Remediate from Azure CLI
For each Managed HSM requiring remediation, run the following command to create a
private endpoint:

```text
az network private-endpoint create --resource-group <resource-group> --vnet-name <vnet-name> --subnet <subnet-name> --name <private-endpoint-name> --private-connection-resource-id <hsm-resource-id> --group-id managedhsm --connection-name <connection-name> --location <region>
```

Remediate from PowerShell
For each Managed HSM requiring remediation, run the following commands to create a
private endpoint:

```text
$hsm = Get-AzKeyVaultManagedHsm -ResourceGroupName <resource-group> -Name <hsm-
name>
$subnet = Get-AzVirtualNetwork -ResourceGroupName <vnet-resource-group> -Name <vnet-name> | Get-AzVirtualNetworkSubnetConfig -Name <subnet-name>
$connection = New-AzPrivateLinkServiceConnection -Name <connection-name> -PrivateLinkServiceId $hsm.ResourceId -GroupId managedhsm
New-AzPrivateEndpoint -ResourceGroupName <resource-group> -Name <private-endpoint-
name> -Location <region> -Subnet $subnet -PrivateLinkServiceConnection $connection
```

## 8.3.2 Ensure that the Expiration Date is Set for all Keys in Key Vaults using RBAC (Automated)

Level: L1

Requisite RBAC Permissions for Keys - read section overview!
Remediation Role = Key Vault Crypto Officer
Remediate from Azure Portal
1. Go to Key vaults.
2. For each Key vault, under Objects, select Keys.
3. In the main pane, ensure that the status of the key(s) is Enabled.
4. Click on the Key without Expiration date.
5. Click the checkbox Set expiration date and set an appropriate
Expiration date on the Key.
6. Click Apply.
Remediate from Azure CLI
Update the Expiration date for the key using the below command:

```text
az keyvault key set-attributes --name <keyName> --vault-name <vaultName> --expires Y-m-d'T'H:M:S'Z'
```

Remediate from PowerShell

```text
Set-AzKeyVaultKeyAttribute -VaultName <VaultName> -Name <KeyName> -Expires <DateTime>
```

## 8.3.3 Ensure that the Expiration Date is set for All Keys in Key Vaults using access policies (legacy) (Automated)

Level: L1

Requisite Access Policy Permissions for Keys - read section overview!
Remediation Permissions = Keys: List, Get, Update
Remediate from Azure Portal
1. Go to Key vaults.
2. For each Key vault, under Objects, select Keys.
3. In the main pane, ensure that the status of the key(s) is Enabled.
4. Click on the secret(s) without Expiration date.
5. Click on the current version key
6. Click the checkbox Set expiration date and set an appropriate
Expiration date on the key.
7. Click Apply.
Remediate from Azure CLI
Update the Expiration date for the key using the below command:

```text
az keyvault key set-attributes --name <keyName> --vault-name <vaultName> --expires Y-m-d'T'H:M:S'Z'
```

Remediate from PowerShell

```text
Set-AzKeyVaultKeyAttribute -VaultName <Vault Name> -Name <Key Name> -Expires <DateTime>
```

## 8.3.4 Ensure that the Expiration Date is set for All Secrets in Key Vaults using RBAC (Automated)

Level: L1

Requisite RBAC Permissions for Secrets - read section overview!
Remediation Role = Key Vault Secrets Officer
Remediate from Azure Portal
1. Go to Key vaults.
2. For each Key vault, under Objects, select Secrets.
3. In the main pane, ensure that the status of the secret(s) is Enabled.
4. Click on the secret(s) without Expiration date.
5. Click on the current version secret
6. Click the checkbox Set expiration date and set an appropriate
Expiration date on the secret.
7. Click Apply.
Remediate from Azure CLI
Update the Expiration date for the secret using the below command:

```text
az keyvault secret set-attributes --name <secret_name> --vault-name <vault_name> --expires Y-m-d'T'H:M:S'Z'
```

Remediate from PowerShell

```text
Set-AzKeyVaultSecretAttribute -VaultName <vault_name> -Name <secret_name> -Expires <date_time>
```

## 8.3.5 Ensure that the Expiration Date is set for All Secrets in Key Vaults using access policies (legacy) (Automated)

Level: L1

Requisite Access Policy Permissions for Secrets - read section overview!
Remediation Permissions = Secrets: List, Get, Set
Remediate from Azure Portal
1. Go to Key vaults.
2. For each Key vault, click on Secrets.
3. In the main pane, ensure that the status of the secret(s) is Enabled.
4. Click on the secret(s) without Expiration date.
5. Click on the current version secret
6. Click the checkbox Set expiration date and set an appropriate
Expiration date on the secret.
7. Click Apply.
Remediate from Azure CLI
Update the Expiration date for the secret using the below command:

```text
az keyvault secret set-attributes --name <secret_name> --vault-name <vault_name> --expires Y-m-d'T'H:M:S'Z'
```

Remediate from PowerShell
For each Key vault with the EnableRbacAuthorization setting set to False or
empty, run the following command.

```text
Set-AzKeyVaultSecret -VaultName <vault_name> -Name <secret_name> -Expires <date_time>
```

## 8.3.6 Ensure Certificate 'Validity Period (in months)' is Less Than or Equal to '12' (Automated)

Level: L1

Requisite Permissions - read section overview!
RBAC Role = Key Vault Certificates Officer
Access policy permissions = Certificates: List, Get, Update
Remediate from Azure Portal
1. Go to Key vaults.
2. Click the name of a key vault.
3. Under Objects, click Certificates.
4. Click the name of a certificate.
5. Click Issuance Policy.
6. Set Validity Period (in months) to an integer between 1 and 12,
inclusive.
7. Click Save.
8. Repeat steps 1-7 for each key vault and certificate requiring remediation.
Remediate from PowerShell
For each certificate requiring remediation, run the following command to set
ValidityInMonths to an integer between 1 and 12, inclusive:

```text
Set-AzKeyVaultCertificatePolicy -VaultName $vault.VaultName -Name <certificate-
name> -ValidityInMonths <validity-in-months>
```

## 8.3.7 Ensure Automatic Key Rotation is Enabled within Azure Key Vault (Automated)

Level: L2

Requisite Permissions - read section overview!
RBAC Role = Key Vault Crypto Officer
Access policy permission = Rotation Policy Operations: Set Rotation Policy
Note: Azure CLI and PowerShell use the ISO8601 duration format for time spans. The
format is P\<timespanInISO8601Format\>(Y,M,D). The leading P is required and is
referred to as period. The (Y,M,D) are for the duration of Year, Month, and Day,
respectively. A time frame of 2 years, 2 months, 2 days would be P2Y2M2D. For Azure
CLI and PowerShell, it is easiest to supply the policy flags in a .json file, for
example:

```text
{
  "lifetimeActions": [
    {
      "trigger": {
        "timeAfterCreate": "P<timespanInISO8601Format>(Y,M,D)",
        "timeBeforeExpiry" : null
      },
      "action": {
        "type": "Rotate"
      }
    },
    {
      "trigger": {
        "timeBeforeExpiry" : "P<timespanInISO8601Format>(Y,M,D)"
      },
      "action": {
        "type": "Notify"
      }
    }
  ],
  "attributes": {
    "expiryTime": "P<timespanInISO8601Format>(Y,M,D)"
  }
}
```

Remediate from Azure Portal
1. Go to Key Vaults.
2. Select a Key Vault.
3. Under Objects, select Keys.
4. Select a key.
5. From the top row, select Rotation policy.
6. Select an appropriate Expiry time.
7. Set Enable auto rotation to Enabled.
8. Set an appropriate Rotation option and Rotation time.
9. Optionally, set a Notification time.
10. Click Save.
11. Repeat steps 1-10 for each Key Vault and Key.
Remediate from Azure CLI
Run the following command for each key to enable automatic rotation:

```text
az keyvault key rotation-policy update --vault-name <vault-name> --name <key-name> --value <path/to/policy.json>
```

Remediate from PowerShell
Run the following command for each key to enable automatic rotation:

```text
Set-AzKeyVaultKeyRotationPolicy -VaultName <vault-name> -Name <key-name> -PolicyPath <path/to/policy.json>
```

## 8.3.8 Ensure 'Purge protection' is Set to 'Enabled' (Automated)

Level: L1

Requisite Permissions - read section overview!
Data-plane access not required. Can be audited and remediated with Azure Resource
Manager permissions.
Note: Once enabled, purge protection cannot be disabled.
Remediate from Azure Portal
1. Go to Key Vaults.
2. Click the name of a key vault.
3. Under Settings, click Properties.
4. Select the radio button next to Enable purge protection (enforce a
mandatory retention period for deleted vaults and vault
objects).
5. Click Save.
6. Repeat steps 1-5 for each key vault requiring remediation.
Remediate from Azure CLI
For each key vault requiring remediation, run the following command to enable purge
protection:

```text
az resource update --resource-group <resource-group> --name <key-vault> --resource-type "Microsoft.KeyVault/vaults" --set properties.enablePurgeProtection=true
```

Remediate from PowerShell
For each key vault requiring remediation, run the following command to enable purge
protection:

```text
Update-AzKeyVault -ResourceGroupName <resource-group> -VaultName <key-vault> -EnablePurgeProtection
```

## 8.3.9 Ensure that Role Based Access Control for Azure Key Vault is Enabled (Automated)

Level: L2

Requisite Permissions - read section overview!
Data-plane access not required. Can be audited and remediated with Azure Resource
Manager permissions.
Remediate from Azure Portal
Key Vaults can be configured to use Azure role-based access control on
creation.
For existing Key Vaults:
1. From Azure Home open the Portal Menu in the top left corner
2. Select Key Vaults
3. Select a Key Vault to audit
4. Under Settings select Access configuration
5. Set the Permission model radio button to Azure role-based access
control, taking note of the warning message
6. Click Save
7. Select Access Control (IAM)
8. Select the Role Assignments tab
9. Reapply permissions as needed to groups or users
Remediate from Azure CLI
To enable RBAC Authorization for each Key Vault, run the following Azure CLI
command:

```text
az keyvault update --resource-group <resource_group> --name <vault_name> --enable-rbac-authorization true
```

Remediate from PowerShell
To enable RBAC authorization on each Key Vault, run the following PowerShell
command:

```text
Update-AzKeyVault -ResourceGroupName <resource_group> -VaultName <vault_name> -EnableRbacAuthorization $True
```

## 8.3.10 Ensure the Default Network Access Rule for Key Vaults is Set to Deny (Automated)

Level: L1

Complete the prerequisites in the Description before remediating.
Remediate from Azure Portal
1. Go to Key vaults.
2. Click the name of a key vault.
3. Under Settings, click Networking.
4. On the Firewalls and virtual networks tab, next to Allow access
from:, select Allow public access from specific virtual
networks and IP addresses.
5. Add the virtual networks and IP addresses that require access.
6. Click Apply.
7. Repeat steps 1-6 for each key vault requiring remediation.
Remediate from Azure CLI
For each key vault requiring remediation, run the following command to set the default
network action to deny:

```text
az keyvault update --resource-group <resource-group> --name <key-vault> --default-action Deny
```

Remediate from PowerShell
For each key vault requiring remediation, run the following command to set the default
network action to deny:

```text
Update-AzKeyVaultNetworkRuleSet -VaultName <key-vault> -DefaultAction Deny
```

## 8.3.11 Ensure Public Network Access is Disabled (Automated)

Level: L1

Requisite Permissions - read section overview!
Data-plane access not required. Can be audited and remediated with Azure Resource
Manager permissions.
Remediate from Azure Portal
1. Go to Key vaults.
2. Click the name of a key vault.
3. Under Settings, click Networking.
4. Under Firewalls and virtual networks, next to Allow access from:,
click the radio button next to Disable public access.
5. Click Apply.
6. Repeat steps 1-5 for each key vault requiring remediation.
Remediate from Azure CLI
For each key vault requiring remediation, run the following command to disable public
network access:

```text
az keyvault update --resource-group <resource-group> --name <key-vault> --public-network-access Disabled
```

Remediate from PowerShell
For each key vault requiring remediation, run the following command to disable public
network access:

```text
Update-AzKeyVault -ResourceGroupName <resource-group> -VaultName <vault-name> -PublicNetworkAccess "Disabled"
```

## 8.3.12 Ensure Private Endpoints are Used to Access Azure Key Vault (Automated)

Level: L2

Requisite Permissions - read section overview!
Data-plane access not required. Can be audited and remediated with Azure Resource
Manager permissions.
Please see the additional information about the requirements needed before
starting this remediation procedure.
Remediate from Azure Portal
1. From Azure Home open the Portal Menu in the top left.
2. Select Key Vaults.
3. Select a Key Vault to audit.
4. Select Networking in the left column.
5. Select Private endpoint connections from the top row.
6. Select + Create.
7. Select the subscription the Key Vault is within, and other desired configuration.
8. Select Next.
9. For resource type select Microsoft.KeyVault/vaults.
10. Select the Key Vault to associate the Private Endpoint with.
11. Select Next.
12. In the Virtual Networking field, select the network to assign the
Endpoint.
13. Select other configuration options as desired, including an existing or new
application security group.
14. Select Next.
15. Select the private DNS the Private Endpoints will use.
16. Select Next.
17. Optionally add Tags.
18. Select Next : Review + Create.
19. Review the information and select Create. Follow the Audit Procedure to
determine if it has successfully applied.
20. Repeat steps 3-19 for each Key Vault.
Remediate from Azure CLI
1. To create an endpoint, run the following command:

```text
az network private-endpoint create --resource-group <resourceGroup --vnet-name <vnetName> --subnet <subnetName> --name <PrivateEndpointName>  --private-connection-resource-id "/subscriptions/<AZURE SUBSCRIPTION
ID>/resourceGroups/<resourceGroup>/providers/Microsoft.KeyVault/vaults/<keyVaultNam
e>" --group-ids vault --connection-name <privateLinkConnectionName> --location <azureRegion> --manual-request
```

2. To manually approve the endpoint request, run the following command:

```text
az keyvault private-endpoint-connection approve --resource-group <resourceGroup> --vault-name <keyVaultName> --name <privateLinkName>
```

3. Determine the Private Endpoint's IP address to connect the Key Vault to the
Private DNS you have previously created:
4. Look for the property networkInterfaces then id; the value must be placed in the
variable \<privateEndpointNIC\> within step 7.

```text
az network private-endpoint show -g <resourceGroupName> -n <privateEndpointName>
```

5. Look for the property networkInterfaces then id; the value must be placed on
\<privateEndpointNIC\> in step 7.

```text
az network nic show --ids <privateEndpointName>
```

6. Create a Private DNS record within the DNS Zone you created for the Private
Endpoint:

```text
az network private-dns record-set a add-record -g <resourcecGroupName> -z "privatelink.vaultcore.azure.net" -n <keyVaultName> -a <privateEndpointNIC>
```

7. nslookup the private endpoint to determine if the DNS record is correct:

```text
nslookup <keyVaultName>.vault.azure.net
nslookup <keyVaultName>.privatelink.vaultcore.azure.n
```

## 8.4.1 Ensure an Azure Bastion Host Exists (Automated)

Level: L2

Remediate from Azure Portal
1. Click on Bastions
2. Select the Subscription
3. Select the Resource group
4. Type a Name for the new Bastion host
5. Select a Region
6. Choose Standard next to Tier
7. Use the slider to set the Instance count
8. Select the Virtual network or Create new
9. Select the Subnet named AzureBastionSubnet. Create a Subnet named
AzureBastionSubnet using a /26 CIDR range if it doesn't already exist.
10. Select the appropriate Public IP address option.
11. If Create new is selected for the Public IP address option, provide a
Public IP address name.
12. If Use existing is selected for Public IP address option, select an IP
address from Choose public IP address
13. Click Next: Tags \>
14. Configure the appropriate Tags
15. Click Next: Advanced \>
16. Select the appropriate Advanced options
17. Click Next: Review + create \>
18. Click Create
Remediate from Azure CLI

```text
az network bastion create --location <location> --name <name of bastion host> --public-ip-address <public IP address name or ID> --resource-group <resource group name or ID> --vnet-name <virtual network containing subnet called "AzureBastionSubnet"> --scale-units <integer> --sku Standard [--disable-copy-paste true|false] [--enable-ip-connect true|false] [--enable-tunneling true|false]
```

Remediate from PowerShell
Create the appropriate Virtual network settings and Public IP Address
settings.

```text
$subnetName = "AzureBastionSubnet"
$subnet = New-AzVirtualNetworkSubnetConfig -Name $subnetName -AddressPrefix <IP address range in CIDR notation making sure to use a /26>
$virtualNet = New-AzVirtualNetwork -Name <virtual network name> -ResourceGroupName <resource group name> -Location <location> -AddressPrefix <IP address range in CIDR
notation> -Subnet $subnet
$publicip = New-AzPublicIpAddress -ResourceGroupName <resource group name> -Name <public IP address name> -Location <location> -AllocationMethod Dynamic -Sku Standard
```

Create the Azure Bastion service using the information within the created variables
from above.

```text
New-AzBastion -ResourceGroupName <resource group name> -Name <bastion name> -PublicIpAddress $publicip -VirtualNetwork $virtualNet -Sku "Standard" -ScaleUnit <integer>
```

## 8.4.2 Ensure 'Shareable Link' is Disabled on Azure Bastion Hosts (Automated)

Level: L1

Remediate from Azure Portal
1. Go to Bastions.
2. Click the name of a Standard or Premium Bastion host.
3. Click Configuration.
4. Clear the Shareable Link check box.
5. Click Apply.
6. Repeat steps 1-5 for each Bastion host requiring remediation.
Remediate from Azure CLI
For each Bastion host requiring remediation, run the following command to disable
Shareable Link:

```text
az network bastion update --resource-group <resource-group> --name <bastion-host> --shareable-link false
```

Remediate from PowerShell
For each Bastion host requiring remediation, run the following commands to disable
Shareable Link:

```text
$bastion = Get-AzBastion -ResourceGroupName <resource-group> -Name <bastion-host> Set-AzBastion -InputObject $bastion -EnableShareableLink $false -Force
```

## 8.5 Ensure Azure DDoS Protection is Enabled on Public IP Addresses (Automated)

Level: L1

Note: IP Protection requires a Standard SKU public IP address. A Basic SKU address,
or an address from a public IP prefix linked to a public load balancer frontend, can be
protected only through DDoS Network Protection on its virtual network.
Remediate from Azure Portal
1. Go to Public IP addresses.
2. Click the name of a public IP address.
3. In the Overview pane, select the Properties tab, then click DDoS
protection.
4. Under Protection type, select IP.
5. Click Save.
6. Repeat steps 1-5 for each public IP address requiring remediation.
Remediate from Azure CLI
For each public IP address requiring remediation, run the following command to enable
DDoS IP Protection:

```text
az network public-ip update --resource-group <resource-group> --name <public-ip-
address> --ddos-protection-mode Enabled
```

Remediate from PowerShell
For each public IP address requiring remediation, run the following commands to enable
DDoS IP Protection:

```text
$publicIp = Get-AzPublicIpAddress -ResourceGroupName <resource-group> -Name <public-ip-address>
$publicIp.DdosSettings.ProtectionMode = 'Enabled'
Set-AzPublicIpAddress -PublicIpAddress $publicIp
```

## 8.6 Ensure Azure DDoS Network Protection is Enabled on Virtual Networks (Automated)

Level: L2

Remediate from Azure Portal
1. Go to Virtual networks.
2. Click the name of a virtual network.
3. Under Settings, click DDoS protection.
4. Next to DDoS Network Protection, click Enable.
5. Provide a DDoS protection plan resource ID, or select a DDoS protection plan
from the drop-down menu.
6. Click Save.
7. Repeat steps 1-6 for each virtual network requiring remediation.
Remediate from Azure CLI
For each virtual network requiring remediation, run the following command to enable
DDoS protection:

```text
az network vnet update --resource-group <resource-group> --name <virtual-network> --ddos-protection true --ddos-protection-plan <ddos-protection-plan>
```

Remediate from PowerShell
For each virtual network requiring remediation, run the following commands to enable
DDoS protection:

```text
$vnet = Get-AzVirtualNetwork -ResourceGroupName <resource-group> -Name <virtual-
network>
$vnet.DdosProtectionPlan = New-Object Microsoft.Azure.Commands.Network.Models.PSResourceId
$vnet.DdosProtectionPlan.Id = '<ddos-protection-plan-id>' $vnet.EnableDdosProtection = $true
$vnet | Set-AzVirtualNetwork
```

## 9.1.1 Ensure That Soft Delete for Blobs on Azure Blob Storage Storage Accounts is Enabled (Automated)

Level: L1

Remediate from Azure Portal
1. Go to Storage accounts.
2. Click on a storage account.
3. Under Data management, click Data protection.
4. Select Turn on soft delete for blobs (Enable soft delete for
blobs on accounts with a hierarchical namespace).
5. Enter a retention period of 7 days or more.
6. Click Save.
7. Repeat steps 1-6 for each storage account requiring remediation.
Remediate from Azure CLI
For each storage account requiring remediation (any account whose kind is not
FileStorage), run the following command, setting \<retention-days\> to 7 or more:

```text
az storage account blob-service-properties update --account-name <storage-account> --resource-group <resource-group> --enable-delete-retention true --delete-retention-days <retention-days>
```

Remediate from PowerShell
For each storage account requiring remediation (any account whose Kind is not
FileStorage), run the following command, setting \<retention-days\> to 7 or more:

```text
Enable-AzStorageBlobDeleteRetentionPolicy -ResourceGroupName <resource-group> -StorageAccountName <storage-account> -RetentionDays <retention-days>
```

## 9.2.1.1 Ensure that 'Public Network Access' is 'Disabled' for Storage Accounts (Automated)

Level: L1

Remediate from Azure Portal
First, follow Microsoft documentation and create shared access signature tokens for
your blob containers. Then,
1. Go to Storage Accounts.
2. For each storage account, under the Security + networking section, click
Networking.
3. Set Public network access to Disabled.
4. Click Save.
Remediate from Azure CLI
Set 'Public Network Access' to Disabled on the storage account

```text
az storage account update --name <storage-account> --resource-group <resource-
group> --public-network-access Disabled
```

Remediate from PowerShell
For each Storage Account, run the following to set the PublicNetworkAccess setting
to Disabled

```text
Set-AzStorageAccount -ResourceGroupName <resource group name> -Name <storage account name> -PublicNetworkAccess Disabled
```

## 9.2.1.2 Ensure Default Network Access Rule for Storage Accounts is Set to Deny (Automated)

Level: L1

Remediate from Azure Portal
1. Navigate to Storage accounts.
2. Select the storage account to remediate.
3. In the service menu, under Security + networking, select Networking.
4. Select Manage.
5. Select Enable, then select Enabled from selected networks.
6. Add the virtual networks, IP address ranges, or resource instances that require
access.
7. Select Save.
8.
9. Repeat for each storage account requiring remediation.
Remediate from Azure CLI
Add an allow rule for each network that requires access before changing the default
action, or connectivity to the account will be interrupted:

```text
az storage account network-rule add --resource-group <resource-group> --account-name <storage-account> --subnet <subnet-resource-id>
```

Then set the default network action to Deny:

```text
az storage account update --name <storage-account> --resource-group <resource-
group> --default-action Deny
```

Remediate from PowerShell
Add an allow rule for each network that requires access before changing the default
action, or connectivity to the account will be interrupted:

```text
Add-AzStorageAccountNetworkRule -ResourceGroupName <resource-group> -Name <storage-
account> -VirtualNetworkResourceId <subnet-resource-id>
```

Then set the default network action to Deny:

```text
Update-AzStorageAccountNetworkRuleSet -ResourceGroupName <resource-group> -Name <storage-account> -DefaultAction Deny
```

Note: Setting Public network access to Disabled (with access provided through
private endpoints), or securing the account with a network security perimeter, restricts
public access at least as strongly as the default-deny rule this recommendation
configures. A network security perimeter supports HTTPS-based storage operations
only; NFS, SMB, and SFTP access is blocked while the perimeter is in Enforced mode.

## 9.2.2.1 Ensure that 'Default to Microsoft Entra authorization in the Azure portal' is Set to 'Enabled' (Automated)

Level: L1

Note: The Az.Storage storage account cmdlets do not expose this setting, so no
PowerShell method is given.
Remediate from Azure Portal
1. Go to Storage accounts.
2. Click the name of a storage account.
3. Under Settings, click Configuration.
4. Set Default to Microsoft Entra authorization in the Azure
portal to Enabled.
5. Click Save.
6. Repeat steps 1-5 for each storage account requiring remediation.
Remediate from Azure CLI
For each storage account requiring remediation, run the following command:

```text
az storage account update --resource-group <resource-group> --name <storage-
account> --set defaultToOAuthAuthentication=true
```

## 9.2.3 Ensure that 'Secure transfer required' is Set to 'Enabled' (Automated)

Level: L1

Remediate from Azure Portal
1. Go to Storage accounts.
2. Click on a storage account.
3. Under Settings, click Configuration.
4. Set Secure transfer required to Enabled.
5. Click Save.
6. Repeat steps 1-5 for each storage account requiring remediation.
Remediate from Azure CLI
For each storage account requiring remediation, run the following command:

```text
az storage account update --resource-group <resource-group> --name <storage-
account> --https-only true
```

Remediate from PowerShell
For each storage account requiring remediation, run the following command:

```text
Set-AzStorageAccount -ResourceGroupName <resource-group> -Name <storage-account> -EnableHttpsTrafficOnly $true
```

## 9.2.4 Ensure the 'Minimum TLS version' for Storage Accounts is Set to 'Version 1.2' (Automated)

Level: L1

Remediate from Azure Portal
1. Go to Storage accounts.
2. Click on a storage account.
3. Under Settings, click Configuration.
4. Set Minimum TLS version to Version 1.2.
5. Click Save.
6. Repeat steps 1-5 for each storage account requiring remediation.
Remediate from Azure CLI
For each storage account requiring remediation, run the following command:

```text
az storage account update --resource-group <resource-group> --name <storage-
account> --min-tls-version TLS1_2
```

Remediate from PowerShell
For each storage account requiring remediation, run the following command:

```text
Set-AzStorageAccount -ResourceGroupName <resource-group> -Name <storage-account> -MinimumTlsVersion TLS1_2
```

## 9.2.5 Ensure that 'Allow Blob anonymous access' is Set to 'Disabled' (Automated)

Level: L1

Remediate from Azure Portal
1. Go to Storage accounts.
2. Click on a storage account.
3. Under Settings, click Configuration.
4. Set Allow Blob anonymous access to Disabled.
5. Click Save.
6. Repeat steps 1-5 for each storage account requiring remediation.
Remediate from Azure CLI
For each storage account requiring remediation, run the following command:

```text
az storage account update --resource-group <resource-group> --name <storage-
account> --allow-blob-public-access false
```

Remediate from PowerShell
For each storage account requiring remediation, run the following command:

```text
Set-AzStorageAccount -ResourceGroupName <resource-group> -Name <storage-account> -AllowBlobPublicAccess $false
```
