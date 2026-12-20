# Remediation steps - CIS Microsoft Entra ID STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 ENTR-ID-000030 Microsoft Entra ID must initiate a session lock after a 15-minute period of inactivity. (Manual)

Level: CAT II

1. Sign into entra.microsoft.us.
2. Navigate to the Gear icon (right) and select Settings \>\> Signing out +
notifications.
3. Check the "Enable directory level idle timeout" box.
4. Populate the "Hours" field to "0" and the "Minutes" field to "15".
5. Click "Apply".

## 1.2 ENTR-ID-000090 Microsoft Entra ID must automatically disable accounts after a 35-day period of account inactivity. (Manual)

Level: CAT II

1. Sign in to the Microsoft Entra admin center as at least a Reports Reader.
2. Browse to Identity \>\> Users \>\> All users.
3. Select a user from the list.
4. Use the following procedure to disable inactive user accounts in Entra ID via the
use of the Graph PowerShell SDK.
Installation instructions:
https://learn.microsoft.com/en-us/powershell/microsoftgraph/installation?view=graph-
powershell-1.0
Required roles:
Global Administrator
Install the Microsoft Graph PowerShell SDK.
Install-Module Microsoft.Graph -Scope CurrentUser

```text
Connect-MgGraph -Scopes "User.ReadWrite.All", "Directory.ReadWrite.All", "SignInActivity.Read.All"
```

Set the inactivity threshold (in days)

```text
$inactivityThreshold = 35
```

Get the current date

```text
$currentDate = Get-Date
```

Get all users and their last sign-in activity

```text
$users = Get-MgUser -All -Property "DisplayName", "SignInActivity"
```

Filter for inactive users

```text
$inactiveUsers = $users | Where-Object {
    $_.SignInActivity.LastSignInDateTime -lt ($currentDate.AddDays(-$inactivityThreshold))
}
```

Disable inactive users

```text
foreach ($user in $inactiveUsers) {
    Set-MgUser -UserId $user.Id -AccountEnabled $false
    Write-Host "Disabled user: $($user.DisplayName)"
}
```

## 1.3 ENTR-ID-000140 Microsoft Entra ID must enforce the limit of three consecutive invalid logon attempts by a user during a 15-minute time period. (Manual)

Level: CAT II

To configure account lockout settings, complete these steps:
1. Sign in to the Microsoft Entra admin center as at least an Authentication
Administrator.
2. Browse to Identity \>\> Protection \>\> Authentication methods \>\> Password
protection.
3. Set the Lockout threshold to "3".
4. Set the Lockout duration to "900" (15 minutes).

## 1.4 ENTR-ID-000150 Microsoft Entra ID must display the Standard Mandatory DOD Notice and Consent Banner before granting access to the application. (Manual)

Level: CAT II

To create the standard DOD banner in Entra ID:
1. Sign in to the Microsoft Entra admin center as a Global Administrator.
2. Browse to or search "Company Branding".
3. Select "Customize" under "Default sign-in experience".
4. Browse to the "Sign-in form" tab and place the required DOD banner text in the
"Sign-in page text". Note: This field is limited to 1024 characters.
5. Populate all required fields.
6. Click "Review + Create".

## 1.5 ENTR-ID-000370 Microsoft Entra ID must be configured to transfer logs to another server for storage, analysis, and reporting. (Manual)

Level: CAT II

Configure the Microsoft Entra to transfer Microsoft Entra server logs to another server
for storage, analysis, and reporting at least every seven days.
1. Sign in to the Microsoft Entra admin center as a Global Administrator.
2. Browse to Identity \>\> Monitoring & health \>\> Diagnostic settings.
3. Select "+ Add diagnostic settings".
4. Select at least these required categories:
• SigninLogs.
• AuditLogs.
• ServicePrincipalSignInLogs.
• ManagedIdentitySignInLogs.
• UserRiskEvents.
• RiskyUsers.
• RiskyServicePrincipals.
• ServicePrincipalRiskEvents.
5. Select "Send to Log Analytics workspace". For details on establishing a log
analytics workspace, reference the DOD365 TCG.

## 1.6 ENTR-ID-000440 Microsoft Entra ID must be configured to use multifactor authentication (MFA). (Manual)

Level: CAT I

Account authentication is managed by Entra ID. The following steps will create a
Conditional Access policy to require all users to use MFA:
1. Sign in to the Microsoft Entra admin center as at least a Conditional Access
Administrator.
2. In the search bar, search for "Conditional Access".
3. Select "Create new policy".
4. Give the policy a name. It is recommended that organizations create a
meaningful standard for the names of policies.
5. Under "Assignments", select "Users" or "workload identities".
6. a. Under "Include", select "All users".
7. b. Under "Exclude", select "Users" and "groups", and then choose the
organization's emergency access or break-glass accounts.
8. Navigate to Target resources \>\> Cloud apps \>\> Include. Select "All cloud apps".
9. a. Under "Exclude", select any applications that do not require MFA.
10. Navigate to Access controls \>\> Grant. Select "Grant access, Require multifactor
authentication", and then click "Select".
11. Confirm the settings and set "Enable policy" to "Report-only".
12. Select "Create" to enable the policy.
13. After confirming the policy, deploy the policy by either moving the "Enable" policy
toggle from "Report-only" to "On" or alternately, deploying the policy using a
Conditional Access template.

## 1.7 ENTR-ID-000610 Microsoft Entra ID must enforce a 60-day maximum password lifetime restriction. (Manual)

Level: CAT II

Change the default Entra ID password expiration time period to 60 days by using the
Graph script located here:
https://learn.microsoft.com/en-us/powershell/module/microsoft.graph.users/update-
mguser
Use the "Get-MgDomain" command, and update it to 60 days using the "Update-
MgDomain -DomainId \<DomainName\>
-PasswordValidityPeriodInDays 60" command.
Note: For any PowerShell scripts that are Graph, note that Graph endpoints differ
depending on where the tenant is located.
• For commercial tenants, graph endpoints are graph.microsoft.com.
• For GCC High tenants (IL4), graph endpoints are graph.microsoft.us.
• For DOD tenants (IL5), graph endpoints are dod-graph.microsoft.us.

## 1.8 ENTR-ID-000835 Microsoft Entra ID must notify system administrators (SAs) and the information system security officer (ISSO) when privileges are being requested. (Manual)

Level: CAT II

Configure PIM to email notifications to the SA and ISSO when privileges are requested.
1. Sign in to the Microsoft Entra admin center as at least an Authentication Policy
Administrator.
2. Search for "Microsoft Entra Privileged Identity Management".
3. Navigate to "Management" and select "Microsoft Entra roles".
4. Expand the "Manage" menu and select roles.
5. For each role that is either active or eligible perform the following:
6. a. Select the role.
7. b. Navigate to role settings.
8. c. Select "Edit".
9. d. Navigate to the "Notification" tab.
10. e. Under "Send notifications when eligible members activate this role:" add the
SA and ISSO email addresses under "Additional recipients".
11. f. Select "Update".

## 1.9 ENTR-ID-001900 Microsoft Entra ID must use Privileged Identity Management (PIM). (Manual)

Level: CAT II

Configure PIM to just-in-time (JIT) access and employ the principle of least privilege
access.
When assigning privileged roles to accounts, select the assignment type of "Eligible".

## 1.10 ENTR-ID-003350 Microsoft Entra ID must, for password-based authentication, verify when users create or update passwords that the passwords are not found on the list of commonly used, expected, or compromised passwords. (Manual)

Level: CAT II

As an authorized administrator, browse to
https://portal.azure.us/#view/Microsoft_AAD_ConditionalAccess/PasswordProtectionBla
de.
Enable the Custom banned password list by selecting "Yes" next to the "Enforce custom
list" option.
Populate the "Custom banned password list".
The list must be one word per line, with a maximum of 1000 words. The words are case
insensitive, and common character substitutions (o for 0, etc) are automatically
considered.
Appendix: Summary Table
CIS Benchmark Recommendation Set
Correctly
Yes No
1 STIG RULES
1.1 ENTR-ID-000030 (Manual)  
1.2 ENTR-ID-000090 (Manual)  
 1.3 ENTR-ID-000140 (Manual)
1.4 ENTR-ID-000150 (Manual)  
1.5 ENTR-ID-000370 (Manual)  
1.6 ENTR-ID-000440 (Manual)  
 1.7 ENTR-ID-000610 (Manual)
1.8 ENTR-ID-000835 (Manual)  
1.9 ENTR-ID-001900 (Manual)  
1.10 ENTR-ID-003350 (Manual)  
Appendix: Change History
Date Version Changes for this version
08/13/2025 1.0.0 Initial CIS Release
