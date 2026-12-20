# Remediation steps - CIS Microsoft 365 Foundations Benchmark v8.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1.1 Ensure Administrative accounts are cloud-only (Automated)

Level: L1

Remediation will require first identifying the privileged accounts that are synced from on-
premises and then creating a new cloud-only account for that user. Once a replacement
account is established, the hybrid account should have its role reduced to that of a non-
privileged user or removed depending on the need.

## 1.1.2 Ensure two emergency access accounts have been defined (Manual)

Level: L1

To remediate using the UI:
Step 1 - Create two emergency access accounts:
1. Navigate to Microsoft 365 admin center https://admin.microsoft.com
2. Expand Users \> Active Users
3. Click Add user and create a new user with this criteria:
• Name the account in a way that does NOT identify it with a particular
person.
• Assign the account to the default .onmicrosoft.com domain and not
the organization's.
• The password must be at least 16 characters and generated randomly.
• Do not assign a license.
• Assign the user the Global Administrator role.
4. Repeat the above steps for the second account.
Step 2 - Exclude at least one account from conditional access policies:
1. Navigate to Microsoft Entra admin center https://entra.microsoft.com/
2. Expand Protection \> Conditional Access.
3. Inspect the conditional access policies.
4. For each rule add an exclusion for at least one of the emergency access
accounts.
5. Users \> Exclude \> Users and groups and select one emergency access
account.
Step 3 - Ensure the necessary procedures and policies are in place:
• In order for accounts to be effectively used in a break glass situation the proper
policies and procedures must be authorized and distributed by senior
management.
• FIDO2 Security Keys should be locked in a secure separate fireproof location.
• Passwords should be at least 16 characters, randomly generated and MAY be
separated in multiple pieces to be joined in case of an emergency.
Warning: As of 10/15/2024 MFA is required for all users including Break Glass
Accounts. It is recommended to update these accounts to use passkey
(FIDO2) or configure certificate-based authentication for MFA. Both methods satisfy the
MFA requirement.
Additional suggestions for emergency account management:
• Create access reviews for these users.
• Exclude users from conditional access rules.
• Add the account to a restricted management administrative unit.
Warning: If CA (conditional access) exclusion is managed by a group, this group should
be added to PIM for groups (licensing required) or be created as a role-assignable
group. If it is a regular security group, then users with the Group Administrators role are
able to bypass CA entirely.

## 1.1.3 Ensure that between two and four global admins are designated (Automated)

Level: L1

To remediate using the UI:
1. Navigate to the Microsoft 365 admin center https://admin.microsoft.com
2. Select Users \> Active Users.
3. In the Search field enter the name of the user to be made a Global
Administrator.
4. To create a new Global Admin:
1. Select the user's name.
2. A window will appear to the right.
3. Select Manage roles.
4. Select Admin center access.
5. Check Global Administrator.
6. Click Save changes.
5. To remove a Global Admin:
1. In the Search field, enter the name of the user to be removed.
2. Select the user's name.
3. A window will appear to the right.
4. Under Roles, select Manage roles.
5. Uncheck Global Administrator.
6. Click Save changes.

## 1.1.4 Ensure administrative accounts use licenses with a reduced application footprint (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft 365 admin center https://admin.microsoft.com.
2. Expand Users \> Active users.
3. Click Add a user.
4. Fill out the appropriate fields for Name, user, etc.
5. When prompted to assign licenses select as needed Microsoft Entra ID P1
or Microsoft Entra ID P2, then click Next.
6. Under the Option settings screen you may choose from several types of
privileged roles. Choose Admin center access followed by the appropriate
role then click Next.
7. Select Finish adding.
Note: Utilizing PIM to best practices will satisfy this control. CIS and Microsoft
recommend an organization keep zero permanently active assignments for roles other
than emergency access accounts.

## 1.2.1 Ensure that only organizationally managed/approved public groups exist (Automated)

Level: L2

To remediate using the UI:
1. Navigate to Microsoft 365 admin center https://admin.microsoft.com.
2. Expand Teams & groups \> Active teams & groups.
3. On the Active teams and groups page, select the group's name that is public.
4. On the popup groups name page, Select Settings.
5. Under Privacy, select Private.

## 1.2.2 Ensure sign-in to shared mailboxes is blocked (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft 365 admin center https://admin.microsoft.com/
2. Click to expand Teams & groups and select Shared mailboxes.
3. Take note of all shared mailboxes.
4. Click to expand Users and select Active users.
5. Select a shared mailbox account to open its properties pane and then select
Block sign-in.
6. Check the box for Block this user from signing in.
7. Repeat for any additional shared mailboxes.
To remediate using PowerShell:
1. Connect to Microsoft Graph using Connect-MgGraph -Scopes
"User.ReadWrite.All"
2. Connect to Exchange Online using Connect-ExchangeOnline.
3. To disable sign-in for a single account:

```text
$MBX = Get-EXOMailbox -Identity TestUser@example.com
Update-MgUser -UserId $MBX.ExternalDirectoryObjectId -AccountEnabled:$false
```

The following can be used block sign-in to all Shared Mailboxes:

```text
$MBX = Get-EXOMailbox -RecipientTypeDetails SharedMailbox
$MBX | ForEach-Object { Update-MgUser -UserId $_.ExternalDirectoryObjectId -AccountEnabled:$false }
```

## 1.3.1 Ensure the 'Password expiration policy' is set to 'Set passwords to never expire (recommended)' (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft 365 admin center https://admin.microsoft.com.
2. Expand Settings \> Org Settings.
3. Click on Security & privacy.
4. Check the Set passwords to never expire (recommended) box.
5. Click Save.
To remediate using PowerShell:
1. Connect to the Microsoft Graph service using Connect-MgGraph -Scopes
"Domain.ReadWrite.All".
2. Run the following Microsoft Graph PowerShell command:

```text
Update-MgDomain -DomainId <Domain> -PasswordValidityPeriodInDays 2147483647
```

## 1.3.2 Ensure 'Idle session timeout' is set to '3 hours (or less)' for unmanaged devices (Automated)

Level: L2

Step 1 - Configure Idle session timeout:
To remediate using the UI:
1. Navigate to the Microsoft 365 admin center https://admin.microsoft.com/.
2. Expand Settings \> Org settings.
3. Click Security & Privacy tab.
4. Select Idle session timeout.
5. Check the box Turn on to set the period of inactivity for
users to be signed off of Microsoft 365 web apps
6. Set a maximum value of 3 hours.
7. Click save.
Step 2 - Ensure the Conditional Access policy is in place:
To remediate using the UI:
1. Navigate to Microsoft Entra admin center https://entra.microsoft.com/
2. Expand Protect \> Conditional Access.
3. Click New policy and give the policy a name.
• Select Users \> All users.
• Select Cloud apps or actions \> Select apps and select Office
365
• Select Conditions \> Client apps \> Yes check only Browser
unchecking all other boxes.
• Select Sessions and check Use app enforced restrictions.
4. Set Enable policy to On and click Create.
Note: To ensure that idle timeouts affect only unmanaged devices, both steps 1 and 2
must be completed. Otherwise managed devices will also be impacted by the timeout
policy.

## 1.3.3 Ensure 'External sharing' of calendars is not available (Automated)

Level: L2

To remediate using the UI:
1. Navigate to Microsoft 365 admin center https://admin.microsoft.com.
2. Expand Settings select Org settings.
3. In the Services section click Calendar.
4. Uncheck Let your users share their calendars with people
outside of your organization who have Office 365 or
Exchange.
5. Click Save.
To remediate using PowerShell:
1. Connect to Exchange Online using Connect-ExchangeOnline.
2. Run the following Exchange Online PowerShell command:

```text
Set-SharingPolicy -Identity "Default Sharing Policy" -Enabled $False
```

## 1.3.4 Ensure 'User owned apps and services' is restricted (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft 365 admin center https://admin.microsoft.com.
2. Expand Settings \> Org settings.
3. In Services select User owned apps and services.
4. Uncheck Let users access the Office Store and Let users start
trials on behalf of your organization.
5. Click Save.
To remediate using PowerShell
1. Connect to the Microsoft Graph service using Connect-MgGraph -Scopes
"OrgSettings-AppsAndServices.ReadWrite.All".
2. Run the following Microsoft Graph PowerShell commands:

```text
$uri = "https://graph.microsoft.com/beta/admin/appsAndServices"
$body = @{
    "Settings" = @{
        "isAppAndServicesTrialEnabled" = $false
        "isOfficeStoreEnabled"         = $false
    }
} | ConvertTo-Json
Invoke-MgGraphRequest -Method PATCH -Uri $uri -Body $body
```

## 1.3.5 Ensure internal phishing protection for Forms is enabled (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft 365 admin center https://admin.microsoft.com.
2. Expand Settings \> Org settings.
3. Under Services select Microsoft Forms.
4. Click the checkbox labeled Add internal phishing protection under
Phishing protection.
5. Click Save.
To remediate using PowerShell
1. Connect to the Microsoft Graph service using Connect-MgGraph -Scopes
"OrgSettings-AppsAndServices.ReadWrite.All".
2. Run the following Microsoft Graph PowerShell commands:

```text
$uri = 'https://graph.microsoft.com/beta/admin/forms/settings'
$body = @{ "isInOrgFormsPhishingScanEnabled" = $true } | ConvertTo-Json
Invoke-MgGraphRequest -Method PATCH -Uri $uri -Body $body
```

## 1.3.6 Ensure the customer lockbox feature is enabled (Automated)

Level: L2

To remediate using the UI:
1. Navigate to Microsoft 365 admin center https://admin.microsoft.com.
2. Expand Settings \> Org settings.
3. Select Security & privacy tab.
4. Click Customer lockbox.
5. Check the box Require approval for all data access requests.
6. Click Save.
To remediate using PowerShell:
1. Connect to Exchange Online using Connect-ExchangeOnline.
2. Run the following PowerShell command:

```text
Set-OrganizationConfig -CustomerLockBoxEnabled $true
```

## 1.3.7 Ensure 'third-party storage services' are restricted in 'Microsoft 365 on the web' (Automated)

Level: L2

To remediate using the UI:
1. Navigate to Microsoft 365 admin center https://admin.microsoft.com
2. Go to Settings \> Org Settings \> Services \> Microsoft 365 on the
web
3. Uncheck Let users open files stored in third-party storage
services in Microsoft 365 on the web
To remediate using PowerShell:
1. Connect to Microsoft Graph using Connect-MgGraph -Scopes
"Application.ReadWrite.All"
2. Run the following script:

```text
$SP = Get-MgServicePrincipal -Filter "appId eq 'c1f33bc0-bdb4-4248-ba9b-096807ddb43e'"
# If the service principal doesn't exist then create it first.
if (-not $SP) {
    $SP = New-MgServicePrincipal -AppId "c1f33bc0-bdb4-4248-ba9b-096807ddb43e"
}
Update-MgServicePrincipal -ServicePrincipalId $SP.Id -AccountEnabled:$false
```

## 1.3.8 Ensure that Sways cannot be shared with people outside of your organization (Manual)

Level: L2

To remediate using the UI:
1. Navigate to Microsoft 365 admin center https://admin.microsoft.com.
2. Expand Settings \> Org settings.
3. Under Services select Sway
• Uncheck: Let people in your organization share their
sways with people outside your organization.
4. Click Save.

## 1.3.9 Ensure shared bookings pages are restricted to select users (Automated)

Level: L1

To remediate using PowerShell:
1. Connect to Exchange Online using Connect-ExchangeOnline.
2. Run the following PowerShell command:

```text
Set-OwaMailboxPolicy "OwaMailboxPolicy-Default" -BookingsMailboxCreationEnabled $false
```

Optionally: For a more restrictive state Bookings can be disabled at the organization
level
1. Connect to Exchange Online using Connect-ExchangeOnline.
2. Run the following command:

```text
Set-OrganizationConfig -BookingsEnabled $false
```

Note: Disabling Bookings at the tenant (organization) level will be more impactful to end
users and is not required for compliance.

## 2.1.1 Ensure Safe Links for Office Applications is Enabled (Automated)

Level: L2

To remediate using the UI:
The simplest remediation is to turn on the Standard preset security policy, whose Safe
Links settings Microsoft sets and maintains:
1. Navigate to Microsoft Defender https://security.microsoft.com
2. Under Email & collaboration select Policies & rules
3. Select Threat policies then Preset security policies
4. Under Standard protection, select Manage protection settings
5. On the Email & collaboration security protection page, select All
recipients, or select Specific recipients and add domains and/or
groups broadly scoped enough to avoid leaving most users in the organization
unprotected
6. Complete the remaining pages and confirm the changes on the Review page
Alternatively, create a custom Safe Links policy:
1. Navigate to Microsoft Defender https://security.microsoft.com
2. Under Email & collaboration select Policies & rules
3. Select Threat policies then Safe Links
4. Click on +Create
5. Name the policy then click Next
6. Under Users, groups, and domains, add Domains and/or Groups broadly
scoped enough to avoid leaving most users in the organization unprotected, then
click Next
7. On the URL & click protection settings page, under Email, set the
following:
• Checked On: Safe Links checks a list of known, malicious
links when users click links in email. URLs are
rewritten by default
• Checked Apply Safe Links to email messages sent within
the organization
• Checked Apply real-time URL scanning for suspicious
links and links that point to files
• Checked Wait for URL scanning to complete before
delivering the message
• Unchecked Do not rewrite URLs, do checks via Safe Links
API only.
8. Under Teams, set the following:
• Checked On: Safe Links checks a list of known, malicious
links when users click links in Microsoft Teams. URLs
are not rewritten
9. Under Office 365 apps, set the following:
• Checked On: Safe Links checks a list of known, malicious
links when users click links in Microsoft Office apps.
URLs are not rewritten
10. Under Click protection settings, set the following:
• Checked Track user clicks
• Unchecked Let users click through to the original URL
11. Click Next twice and finally Submit
To remediate using PowerShell:
Note: The Standard and Strict preset security policies must be turned on for the first
time in the Microsoft Defender portal. PowerShell remediation uses a custom policy.
1. Connect using Connect-ExchangeOnline.
2. Run the following PowerShell script to create a policy at highest priority that will
apply to all valid domains on the tenant:

```text
# Create the Policy
$params = @{
    Name                     = "CIS SafeLinks Policy"
    EnableSafeLinksForEmail  = $true
    EnableSafeLinksForTeams  = $true
    EnableSafeLinksForOffice = $true
    TrackClicks              = $true
    AllowClickThrough        = $false
    ScanUrls                 = $true
    EnableForInternalSenders = $true
    DeliverMessageAfterScan  = $true
    DisableUrlRewrite        = $false
}
New-SafeLinksPolicy @params
# Create the rule for all users in all valid domains
$rule = @{
    Name              = "CIS SafeLinks"
    SafeLinksPolicy   = "CIS SafeLinks Policy"
    RecipientDomainIs = (Get-AcceptedDomain).Name
    Priority          = 0
}
New-SafeLinksRule @rule
```

Note: Remediation guidance is intended to help create a qualifying SafeLinks policy
that meets the recommended criteria while providing broad, effective coverage across
the organization. It's understood some individual user exceptions may exist or
exceptions for the entire policy if another product acts as a similar control.

## 2.1.2 Ensure the Common Attachment Types Filter is enabled (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Defender https://security.microsoft.com.
2. Expand Email & collaboration \> Policies & rules.
3. On the Policies & rules page select Threat policies.
4. Under polices select Anti-malware and click on the Default (Default)
policy.
5. On the Policy page that appears on the right hand pane scroll to the bottom and
click on Edit protection settings, check the Enable the common
attachments filter.
• If any of the default file types are missing click Select file types and
add the missing file types in.
• Reference the Default Value section of this document for the list of
extensions that should be blocked.
6. Click Save to save the changes.
To remediate using PowerShell:
1. Connect to Exchange Online using Connect-ExchangeOnline.
2. Run the following to enable the common attachment filter:

```text
Set-MalwareFilterPolicy -Identity Default -EnableFileFilter $true
```

3. Use Set-MalwareFilterPolicy -Identity Default with the -
FileTypes parameter to add any missing file types from the default list.
• FileTypes accepts an array of strings.
• To avoid using it destructively, first retrieve the existing list of file types
using Get-MalwareFilterPolicy and append any missing file types to
the list before using Set-MalwareFilterPolicy to update the policy.

## 2.1.3 Ensure notifications for internal users sending malware is Enabled (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Defender https://security.microsoft.com.
2. Expand E-mail & Collaboration \> Policies & rules.
3. On the Policies & rules page select Threat policies.
4. Under Policies select Anti-malware.
5. Click on the Default (Default) policy.
6. Click on Edit protection settings and change the settings for Notify
an admin about undelivered messages from internal senders to
On and enter the email address of the administrator who should be notified under
Administrator email address.
7. Click Save.
To remediate using PowerShell:
1. Connect to Exchange Online using Connect-ExchangeOnline.
2. Run the following command:

```text
Set-MalwareFilterPolicy -Identity '{Identity Name}' -EnableInternalSenderAdminNotifications $True -InternalSenderAdminAddress {admin@domain1.com}
```

Note: Audit and Remediation guidance may focus on the Default policy however, if a
Custom Policy exists in the organization's tenant, then ensure the setting is set as
outlined in the highest priority policy listed.

## 2.1.4 Ensure Safe Attachments policy is enabled (Automated)

Level: L2

To remediate using the UI:
1. Navigate to Microsoft Defender https://security.microsoft.com.
2. Expand E-mail & Collaboration \> Policies & rules.
3. On the Policies & rules page select Threat policies.
4. Under Policies select Safe Attachments.
5. Click + Create.
6. Create a Policy Name and Description, and then click Next.
7. Select all valid domains and click Next.
8. Select Block.
9. Quarantine policy is AdminOnlyAccessPolicy.
10. Leave Enable redirect unchecked.
11. Click Next and finally Submit.
To remediate using PowerShell:
1. Connect to Exchange Online using Connect-ExchangeOnline.
2. To change an existing policy modify the example below and run the following
PowerShell command:

```text
Set-SafeAttachmentPolicy -Identity 'Example policy' -Action 'Block' -QuarantineTag 'AdminOnlyAccessPolicy' -Enable $true
```

3. Or, edit and run the below example to create a new safe attachments policy.

```text
New-SafeAttachmentPolicy -Name "CIS 2.1.4" -Enable $true -Action 'Block' -QuarantineTag 'AdminOnlyAccessPolicy'
New-SafeAttachmentRule -Name "CIS 2.1.4 Rule" -SafeAttachmentPolicy "CIS 2.1.4" -RecipientDomainIs 'exampledomain[.]com'
```

Note: Policy targets such as users and domains should include domains, or groups that
provide coverage for a majority of users in the organization. Different inclusion and
exclusion use cases are not covered in the benchmark.

## 2.1.5 Ensure Safe Attachments for SharePoint, OneDrive, and Microsoft Teams is Enabled (Automated)

Level: L2

To remediate using the UI:
1. Navigate to Microsoft Defender https://security.microsoft.com
2. Under Email & collaboration select Policies & rules
3. Select Threat policies then Safe Attachments.
4. Click on Global settings
5. Click to Enable Turn on Defender for Office 365 for SharePoint,
OneDrive, and Microsoft Teams
6. Click to Enable Turn on Safe Documents for Office clients
7. Click to Disable Allow people to click through Protected View
even if Safe Documents identified the file as malicious.
8. Click Save
To remediate using PowerShell:
1. Connect to Exchange Online using Connect-ExchangeOnline.
2. Run the following PowerShell command:

```text
Set-AtpPolicyForO365 -EnableATPForSPOTeamsODB $true -EnableSafeDocs $true -AllowSafeDocsOpen $false
```

## 2.1.6 Ensure Exchange Online Spam Policies are set to notify administrators (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Defender https://security.microsoft.com.
2. Expand Email & collaboration \> Policies & rules\> Threat
policies.
3. Under Policies select Anti-spam.
4. Click on the Anti-spam outbound policy (default).
5. Select Edit protection settings then under Notifications:
6. Check Send a copy of suspicious outbound messages or message
that exceed these limits to these users and groups then enter
the desired email addresses.
7. Check Notify these users and groups if a sender is blocked
due to sending outbound spam then enter the desired email addresses.
8. Click Save.
To remediate using PowerShell:
1. Connect to Exchange Online using Connect-ExchangeOnline.
2. Run the following PowerShell command:

```text
$BccEmailAddress = @("<INSERT-EMAIL>")
$NotifyEmailAddress = @("<INSERT-EMAIL>")
Set-HostedOutboundSpamFilterPolicy -Identity Default -BccSuspiciousOutboundAdditionalRecipients $BccEmailAddress -BccSuspiciousOutboundMail $true -NotifyOutboundSpam $true -NotifyOutboundSpamRecipients $NotifyEmailAddress
```

Note: Audit and Remediation guidance may focus on the Default policy however, if a
Custom Policy exists in the organization's tenant, then ensure the setting is set as
outlined in the highest priority policy listed.

## 2.1.7 Ensure that an anti-phishing policy has been created (Automated)

Level: L2

To remediate using the UI:
1. Navigate to Microsoft Defender https://security.microsoft.com.
2. Expand Email & collaboration \> Policies & rules
3. Select Threat policies.
4. Under Policies select Anti-phishing and click Create.
5. Name the policy, continuing and clicking Next as needed:
• Add Groups and/or Domains broad enough to avoid leaving most users
in the organization unprotected. At least one is required; to cover
everyone, add every accepted domain.
• Set Phishing email threshold to 3 - More Aggressive
• Check Enable users to protect and add up to 350 users
• Check Enable domains to protect and check Include domains
I own
• Check Enable mailbox intelligence (Recommended)
• Check Enable Intelligence for impersonation protection
(Recommended)
• Check Enable spoof intelligence (Recommended)
6. Under Actions configure the following:
• Set If a message is detected as user impersonation to
Quarantine the message
• Set If a message is detected as domain impersonation to
Quarantine the message
• Set If Mailbox Intelligence detects an impersonated user
to Quarantine the message
• Leave Honor DMARC record policy when the message is
detected as spoof checked.
• Check Show first contact safety tip (Recommended)
• Check Show user impersonation safety tip
• Check Show domain impersonation safety tip
• Check Show user impersonation unusual characters safety
tip
7. Finally, click Next and Submit the policy.
Note: DefaultFullAccessWithNotificationPolicy is suggested but not
required. Users will be notified that impersonation emails are in the Quarantine.
To remediate using PowerShell:
1. Connect to Exchange Online service using Connect-ExchangeOnline.
2. Run the following Exchange Online PowerShell script to create an AntiPhish
policy:

```text
# Create the Policy
$params = @{
   Name = "CIS AntiPhish Policy"
   PhishThresholdLevel = 3
   EnableTargetedUserProtection = $true
   TargetedUsersToProtect = @('Display Name;user@contoso.com')
   EnableOrganizationDomainsProtection = $true
   EnableMailboxIntelligence = $true
   EnableMailboxIntelligenceProtection = $true
   EnableSpoofIntelligence = $true
   TargetedUserProtectionAction = 'Quarantine'
   TargetedDomainProtectionAction = 'Quarantine'
   MailboxIntelligenceProtectionAction = 'Quarantine'
   TargetedUserQuarantineTag = 'DefaultFullAccessWithNotificationPolicy'
   MailboxIntelligenceQuarantineTag = 'DefaultFullAccessWithNotificationPolicy'
   TargetedDomainQuarantineTag = 'DefaultFullAccessWithNotificationPolicy'
   EnableFirstContactSafetyTips = $true
   EnableSimilarUsersSafetyTips = $true
   EnableSimilarDomainsSafetyTips = $true
   EnableUnusualCharactersSafetyTips = $true
   HonorDmarcPolicy = $true
}
New-AntiPhishPolicy @params
# Create the rule for all users in all valid domains and associate with Policy
New-AntiPhishRule -Name $params.Name -AntiPhishPolicy $params.Name -RecipientDomainIs (Get-AcceptedDomain).Name -Priority 0
```

3. The new policy can be edited in the UI or via PowerShell.
Note: Replace Display Name;user@contoso.com with the senders to protect from
impersonation, such as executives, one DisplayName;EmailAddress entry each, up
to 350.
Note: Remediation guidance is intended to help create a qualifying AntiPhish policy that
meets the recommended criteria while providing broad, effective coverage across the
organization. It's understood some individual user exceptions may exist or exceptions
for the entire policy if another product acts as a similar control.

## 2.1.8 Ensure that SPF records are published for all Exchange Domains (Automated)

Level: L1

To remediate using a DNS provider:
For each domain identified as non-compliant during the audit, make the necessary
updates in your DNS provider or through your third-party SPF management service.
Missing SPF Record: If a domain does not currently have an SPF record, create one
similar to the example below, assuming all email is routed through Exchange Online
(Microsoft 365 or Microsoft 365 GCC):

```text
# Hard fail
v=spf1 include:spf.protection.outlook.com -all
# Soft fail
v=spf1 include:spf.protection.outlook.com ~all
```

Additional Senders: If other authorized email services are used, add their SPF entries
using the include: mechanism as needed. For example:

```text
v=spf1 include:spf.protection.outlook.com include:exampledomain.net -all
```

## 2.1.9 Ensure that DKIM is enabled for all Exchange Online Domains (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Defender https://security.microsoft.com/
2. Expand Email & collaboration \> Policies & rules \> Threat
policies.
3. Under Rules section click Email authentication settings.
4. Select DKIM
5. Select the domain to remediate.
6. Click Create DKIM keys.
7. Microsoft provides the properly formatted CNAME records, copy these for later
use.
8. In another browser tab or window, go to the domain registrar for the domain, and
then create the two CNAME records using the information from the previous step.
9. Return the domain properties flyout and toggle Sign messages for this
domain with DKIM signatures to Enabled.
If successful the status will show Signing DKIM signatures for this domain.

## 2.1.10 Ensure DMARC records for all Exchange Online domains are published (Automated)

Level: L1

To remediate using a DNS provider:
1. For any out of compliance domain sending email, add the following record to
DNS:

```text
Record: _dmarc.domain1.com
Type: TXT
Value: v=DMARC1; p=none; rua=mailto:<rua-report@example.com>
```

2. This will create a basic DMARC policy that will allow the organization to start
monitoring message statistics.
3. One week is enough time for data generated by the reports to be useful in
understanding email trends and traffic. The final step requires implementing a
policy of p=reject OR p=quarantine and pct=100 with the necessary rua
email address defined:

```text
Record: _dmarc.domain1.com
Type: TXT
Value: v=DMARC1; p=reject; pct=100; rua=mailto:<rua-report@example.com>
```

Parked Domains: For any domain not used for sending email, add the following record
to DNS:

```text
Record: _dmarc.domain1.com
Type: TXT
Value: v=DMARC1; p=reject;
```

To remediate the MOERA domain using the UI:
1. Navigate to the Microsoft 365 admin center https://admin.microsoft.com/
2. Expand Settings and select Domains.
3. Select your tenant domain (for example, contoso.onmicrosoft.com).
4. Select DNS records and click + Add record.
5. Add a new record with the TXT name of _dmarc with the appropriate values
outlined above.

## 2.1.11 Ensure comprehensive attachment filtering is applied (Automated)

Level: L2

To remediate using PowerShell:
1. Connect to Exchange Online using Connect-ExchangeOnline.
2. Run the following script after editing InternalSenderAdminAddress:

```text
# Create an attachment policy and associated rule. The rule is
# intentionally disabled allowing the org to enable it when ready
$Policy = @{
    Name                                   = "CIS L2 Attachment Policy"
    EnableFileFilter                       = $true
    ZapEnabled                             = $true
    EnableInternalSenderAdminNotifications = $true
    InternalSenderAdminAddress             = 'admin@contoso.com' # Change this.
}
$L2Extensions = @(
    '7z', 'a3x', 'ace', 'ade', 'adp', 'ani', 'apk', 'app', 'appinstaller',
    'applescript', 'application', 'appref-ms', 'appx', 'appxbundle', 'arj',
    'asd', 'asx', 'bas', 'bat', 'bgi', 'bz2', 'cab', 'chm', 'cmd', 'com',
    'cpl', 'crt', 'cs', 'csh', 'daa', 'dbf', 'dcr', 'deb',
    'desktopthemepackfile', 'dex', 'diagcab', 'dif', 'dir', 'dll', 'dmg',
    'doc', 'docm', 'dot', 'dotm', 'elf', 'eml', 'exe', 'fxp', 'gadget', 'gz',
    'hlp', 'hta', 'htc', 'htm', 'html', 'hwpx', 'ics', 'img', 'inf', 'ins',
    'iqy', 'iso', 'isp', 'jar', 'jnlp', 'js', 'jse', 'kext', 'ksh', 'lha',
    'lib', 'library', 'library-ms', 'lnk', 'lzh', 'macho', 'mam', 'mda', 'mdb',
    'mde', 'mdt', 'mdw', 'mdz', 'mht', 'mhtml', 'mobileconfig', 'mof', 'msc',
    'msi', 'msix', 'msp', 'msrcincident', 'mst', 'ocx', 'odt', 'ops', 'oxps',
    'pcd', 'pif', 'plg', 'pot', 'potm', 'ppa', 'ppam', 'ppkg', 'pps', 'ppsm',
    'ppt', 'pptm', 'prf', 'prg', 'ps1', 'ps11', 'ps11xml', 'ps1xml', 'ps2',
    'ps2xml', 'psc1', 'psc2', 'pub', 'py', 'pyc', 'pyo', 'pyw', 'pyz', 'pyzw',
    'rar', 'reg', 'rev', 'rtf', 'scf', 'scpt', 'scr', 'sct',
    'searchConnector-ms', 'service', 'settingcontent-ms', 'sh', 'shb', 'shs',
    'shtm', 'shtml', 'sldm', 'slk', 'so', 'spl', 'stm', 'svg', 'swf', 'sys',
    'tar', 'theme', 'themepack', 'timer', 'uif', 'url', 'uue', 'vb', 'vbe',
    'vbs', 'vhd', 'vhdx', 'vxd', 'wbk', 'website', 'wim', 'wiz', 'ws', 'wsc',
    'wsf', 'wsh', 'xla', 'xlam', 'xlc', 'xll', 'xlm', 'xls', 'xlsb', 'xlsm',
    'xlt', 'xltm', 'xlw', 'xnk', 'xps', 'xsl', 'xz', 'z'
)
# Create the policy
New-MalwareFilterPolicy @Policy -FileTypes $L2Extensions
# Create the rule for all accepted domains
$Rule = @{
    Name                = $Policy.Name
    Enabled             = $false
    MalwareFilterPolicy = $Policy.Name
    RecipientDomainIs   = (Get-AcceptedDomain).Name
    Priority            = 0
}
New-MalwareFilterRule @Rule
```

3. When ready, enable the rule:

```text
Enable-MalwareFilterRule -Identity "CIS L2 Attachment Policy"
```

To remediate using the UI:
1. Navigate to Microsoft Defender at https://security.microsoft.com/.
2. Select Email & collaboration \> Policies & rules \> Threat
policies \> Anti-malware.
3. Select the policy to update (or create a new one), then select Edit
protection settings.
4. Check Enable the common attachments filter, select Select file
types, and add each extension from the list in the PowerShell procedure.
5. Select Save.

## 2.1.12 Ensure the connection filter IP allow list is not used (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Defender https://security.microsoft.com.
2. Expand Email & collaboration \> Policies & rules\> Threat
policies.
3. Under Policies select Anti-spam.
4. Click on the Connection filter policy (Default).
5. Click Edit connection filter policy.
6. Remove any IP entries from Always allow messages from the
following IP addresses or address range:.
7. Click Save.
To remediate using PowerShell:
1. Connect to Exchange Online using Connect-ExchangeOnline.
2. Run the following PowerShell command:

```text
Set-HostedConnectionFilterPolicy -Identity Default -IPAllowList @{}
```

## 2.1.13 Ensure the connection filter safe list is off (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Defender https://security.microsoft.com.
2. Expand Email & collaboration \> Policies & rules\> Threat
policies.
3. Under Policies select Anti-spam.
4. Click on the Connection filter policy (Default).
5. Click Edit connection filter policy.
6. Uncheck Turn on safe list.
7. Click Save.
To remediate using PowerShell:
1. Connect to Exchange Online using Connect-ExchangeOnline.
2. Run the following PowerShell command:

```text
Set-HostedConnectionFilterPolicy -Identity Default -EnableSafeList $false
```

## 2.1.14 Ensure inbound anti-spam policies do not contain allowed domains (Automated)

Level: L1

Note: Preset policies can't be changed and always pass. Remediate the default policy
and custom policies only.
To remediate using the UI:
1. Navigate to Microsoft Defender https://security.microsoft.com
2. Under Email & collaboration select Policies & rules
3. Select Threat policies then Anti-spam
4. Select a noncompliant inbound anti-spam policy.
5. Select Edit allowed and blocked senders and domains
6. Select Allow domains
7. Delete each domain from the list.
8. Select Done then Save
9. Repeat for each noncompliant inbound anti-spam policy.
To remediate using PowerShell:
1. Connect using Connect-ExchangeOnline.
2. Run the following, replacing \<Policy\> with the Identity of each noncompliant
policy:

```text
Set-HostedContentFilterPolicy -Identity "<Policy>" -AllowedSenderDomains $null
```

## 2.1.15 Ensure outbound anti-spam message limits are in place (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Defender https://security.microsoft.com.
2. Expand Email & collaboration \> Policies & rules\> Threat
policies.
3. Under Policies select Anti-spam and click to open Anti-spam outbound
policy (Default).
4. Select Edit protection settings.
5. Set the following settings to the recommended values, or more restrictive values.
Message limit values of 0 are not compliant, as it represents the service default
• External: Set an external message limit - 500
• Internal: Set an internal message limit - 1000
• Daily: Set a daily message limit - 1000
• Action: Restriction placed on users who reach the message
limit - Restrict the user from sending mail
6. Verify that Notify these users and groups if a sender is blocked
due to sending outbound spam contains a monitored mailbox.
To remediate using PowerShell:
1. Connect to Exchange Online using Connect-ExchangeOnline.
2. Change the example email addresses below and run the following PowerShell
commands:

```text
$params = @{
    RecipientLimitExternalPerHour = 500
    RecipientLimitInternalPerHour = 1000
    RecipientLimitPerDay = 1000
    ActionWhenThresholdReached = 'BlockUser'
    NotifyOutboundSpamRecipients = @('admin@example.com','security@example.com')
}
Set-HostedOutboundSpamFilterPolicy -Identity 'Default' @params
```

## 2.2.1 Ensure emergency access account activity is monitored (Manual)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Defender https://security.microsoft.com
2. Under the Cloud Apps section select Policies -\> Policy management.
3. Click on All policies and then Create policy -\> Activity policy.
4. Give the policy a name and set the following:
• Policy severity to High severity.
• Category to Privileged accounts.
• Act on Single activity.
• Click Select a filter -\> Activity type equals Log on.
• Click Add a filter -\> User Name equals \<Emergency access
account\> as Any role.
• Ensure all emergency access accounts are added to this policy or another.
• Select an alert method such as Send alert as email.
Note: Multiple accounts can be monitored by a single policy or by separate policies.

## 2.4.1 Ensure Priority account protection is enabled and configured (Automated)

Level: L1

To remediate using the UI:
Remediate with a 3-step process
Step 1: Enable Priority account protection in Microsoft 365 Defender:
1. Navigate to Microsoft Defender https://security.microsoft.com/
2. Select Setup & configuration \> Settings near the bottom of the left most
panel.
3. Select E-mail & Collaboration \> Priority account protection
4. Ensure Priority account protection is set to On
Step 2: Tag priority accounts:
5. Select User tags
6. Select the PRIORITY ACCOUNT tag and click Edit
7. Select Add members to add users, or groups. Groups are recommended.
8. Repeat the previous 2 steps for any additional tags needed, such as Finance or
HR.
9. Next and Submit.
Step 3: Configure E-mail alerts for Priority Accounts:
10. Expand E-mail & Collaboration on the left column.
11. Select Policies & rules \> Alert policy
12. Select New Alert Policy
13. Enter a valid policy Name & Description. Set Severity to High and
Category to Threat management.
14. Set Activity is to Detected malware in an e-mail message
15. Mail direction is Inbound
16. Select Add Condition and User: recipient tags are
17. In the Selection option field add chosen priority tags such as Priority
account.
18. Select Every time an activity matches the rule.
19. Next and verify valid recipient(s) are selected.
20. Next and select Yes, turn it on right away. Click Submit to save
the alert.
21. Repeat steps 12 - 18 to create a 2nd alert for the Activity field Activity
is: Phishing email detected at time of delivery
Note: Any additional activity types may be added as needed. Above are the minimum
recommended.

## 2.4.2 Ensure Priority accounts have 'Strict protection' presets applied (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Defender https://security.microsoft.com/
2. Expand E-mail & collaboration \> Policies & rules \> Threat
policies.
3. Select Preset security policies.
4. Click to Manage protection settings for Strict protection preset.
5. For Apply Exchange Online Protection select Specific recipients
and include the Accounts/Groups identified as Priority Accounts, or select All
recipients.
6. For Apply Email & collaboration security protection select
Specific recipients and include the Accounts/Groups identified as Priority
Accounts, or select All recipients.
7. For Protected custom users, add the priority accounts and any other
internal or external senders who may be impersonated (up to 350).
8. For Protected custom domains, optionally add domains of key partners and
suppliers (up to 50). Domains the organization owns (accepted domains) are
protected automatically.
9. For Trusted senders and domains, add only senders and domains that are
incorrectly identified as impersonation attempts.
10. Click Next and finally Confirm.

## 2.4.3 Ensure Microsoft Defender for Cloud Apps is enabled and configured (Manual)

Level: L2

To remediate using the UI:
1. Navigate to Microsoft Defender https://security.microsoft.com/
2. Expand Setup & Configuration \> Settings \> Cloud apps.
3. Scroll to Cloud Discovery and select Microsoft Defender for
Endpoint.
4. Check Enforce app access, configure a Notification URL and Save.
Note: Defender for Endpoint requires a Defender for Endpoint license.
Configure App Connectors:
1. Scroll to Connected apps and select App connectors.
2. Click on Connect an app and select Microsoft 365.
3. Check all Azure and Office 365 boxes then click Connect Office 365.
4. Repeat for the Microsoft Azure application.

## 2.4.4 Ensure Zero-hour auto purge for Microsoft Teams is on (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Defender https://security.microsoft.com/
2. Expand Setup & Configuration \> Settings \> Email &
collaboration \> Microsoft Teams protection.
3. Set Zero-hour auto purge (ZAP) to On (Default)
To remediate using PowerShell:
1. Connect to Exchange Online using Connect-ExchangeOnline.
2. Run the following cmdlet:

```text
Set-TeamsProtectionPolicy -Identity "Teams Protection Policy" -ZapEnabled $true
```

## 2.4.5 Ensure 'AIR' remediation is enabled (Manual)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Defender https://security.microsoft.com/
2. Expand Setup & Configuration \> Settings \> Email &
collaboration \> MDO automation settings.
3. Under Message clusters check the following:
• Similar files
• Similar URLs
• Multiple similar attributes
4. Click Save to apply the changes.

## 3.1.1 Ensure Microsoft 365 audit log search is Enabled (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Purview https://purview.microsoft.com/
2. Select Solutions and then Audit to open the audit search.
3. Click blue bar Start recording user and admin activity.
4. Click Yes on the dialog box to confirm.
To remediate using PowerShell:
1. Connect to Exchange Online using Connect-ExchangeOnline.
2. Run the following PowerShell command:

```text
Set-AdminAuditLogConfig -UnifiedAuditLogIngestionEnabled $true
```

## 3.2.1 Ensure DLP policies are enabled (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Purview https://purview.microsoft.com/
2. Click Solutions \> Data loss prevention then Policies.
3. Click Create policy.
4. Create a policy that is specific to the types of data the organization wishes to
protect.

## 3.2.2 Ensure DLP policies are enabled for Microsoft Teams (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Purview compliance portal
https://purview.microsoft.com/
2. Under Solutions select Data loss prevention then Policies.
3. Click Policies tab.
4. Check Default policy for Teams then click Edit policy.
5. The edit policy window will appear click Next
6. At the Choose locations to apply the policy page, turn the status
toggle to On for Teams chat and channel messages location and then click
Next.
7. On Customized advanced DLP rules page, ensure the Default Teams DLP
policy rule Status is On and click Next.
8. On the Policy mode page, select the radial for Turn it on right away and
click Next.
9. Review all the settings for the created policy on the Review your policy and
create it page, and then click submit.
10. Once the policy has been successfully submitted click Done.
Note: Some tenants may not have a default policy for teams as Microsoft started
creating these by default at a particular point in time. In this case a new policy will have
to be created that includes a rule to protect data important to the organization such as
credit cards and PII.

## 3.2.3 Ensure DLP policies are published for Copilot users (Automated)

Level: L1

To remediate using the UI:
Note: Microsoft provides a guided wizard to create the Default DLP policy -
Protect sensitive M365 Copilot interactions policy, which can be used
when no Copilot DLP policy exists in the tenant. The steps below describe how to
create a custom policy from scratch with Copilot included as a location.
1. Navigate to Microsoft Purview compliance portal
https://purview.microsoft.com/
2. Under Solutions select Data loss prevention then Policies.
3. Click Policies tab.
4. Click + Create Policy.
5. Click on Enterprise applications & devices.
6. Under Categories select Custom and then Custom policy for the
regulation.
7. Name the policy, and if appropriate, select an Admin Unit.
8. In Locations select Microsoft 365 Copilot and Copilot Chat.
9. Click on Next to proceed to the Advanced DLP rules page.
10. Click on + Create Rule
1. Name the rule and give a brief description of the data that is being
targeted.
2. Click on + Add condition and select Content Contains
3. Click on Add and select Sensitive info types
4. Select the sensitive information types the organization wants to protect
from being processed in Copilot interactions and click Add.
5. Click on + Add an action and select Restrict Copilot from
processing content
6. Check the box for a relevant restriction.
7. Click on Save.
11. Repeat step 10 to create as many rules as the organization requires
12. Click Next.
13. On the Policy mode page, select the radial for Turn it on right away
and click Next.
14. Click Submit to create the policy once it has been reviewed.
15. Finally, click Done.
Note: Compliance with this recommendation is not achieved until the policy is in
enforcement mode.

## 3.3.1 Ensure Information Protection sensitivity label policies are published (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Purview compliance portal
https://purview.microsoft.com/
2. Select Information protection \> Sensitivity labels.
3. Click Create a label to create a label.
4. Click Publish labels and select any newly created labels to publish
according to the organization's information protection needs.

## 4.1 Ensure devices without a compliance policy are marked 'not compliant' (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Intune admin center https://intune.microsoft.com/
2. Select Devices and then under Manage devices click Compliance
3. Click Compliance settings.
4. Set Mark devices with no compliance policy assigned as to Not
compliant.
To remediate using PowerShell:
1. Connect to Microsoft Graph using Connect-MgGraph -Scopes
"DeviceManagementConfiguration.ReadWrite.All"
2. Run the following commands:

```text
$Uri = 'https://graph.microsoft.com/v1.0/deviceManagement'
$Body = @{
    settings = @{
        secureByDefault = $true
    }
} | ConvertTo-Json
Invoke-MgGraphRequest -Uri $Uri -Method PATCH -Body $Body
```

## 4.2 Ensure device enrollment for personally owned devices is blocked by default (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Intune admin center https://intune.microsoft.com/
2. Select Devices and then under Device onboarding click Enrollment
3. Under Enrollment options select Device platform restriction.
4. Inspect the policies listed under Device type restrictions
• For the Default priority policy, click All Users.
• Select Properties.
5. Click Edit to change Platform settings.
6. In the Personally owned column set each platform to Block.
Note: Blocking platforms that are not used in the organization is a more restrictive best
practice and will also effectively block enrollment of personally owned devices for the
selected platform, ensuring compliance for this recommendation.

## 5.1.2.1 Ensure 'Per-user MFA' is disabled (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Entra admin center https://entra.microsoft.com/.
2. Expand Entra ID \> Users and select All users.
3. Click on Per-user MFA on the top row.
4. Click the empty box next to Display Name to select all accounts.
5. On the far right under quick steps click Disable.

## 5.1.2.2 Ensure users cannot register applications (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Entra admin center https://entra.microsoft.com/.
2. Expand Entra ID \> Users and select Users settings.
3. Set Users can register applications to No.
4. Click Save.
To remediate using PowerShell:
1. Connect to Microsoft Graph using Connect-MgGraph -Scopes
"Policy.ReadWrite.Authorization"
2. Run the following commands:

```text
$param = @{ AllowedToCreateApps = $false }
Update-MgPolicyAuthorizationPolicy -DefaultUserRolePermissions $param
```

## 5.1.2.3 Ensure 'Restrict non-admin users from creating tenants' is set to 'Yes' (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Entra admin center https://entra.microsoft.com/
2. Expand Entra ID \> Users and select User settings.
3. Set Restrict non-admin users from creating tenants to Yes then
Save.
To remediate using PowerShell:
1. Connect to Microsoft Graph using Connect-MgGraph -Scopes
"Policy.ReadWrite.Authorization"
2. Run the following commands:

```text
# Create hashtable and update the auth policy
$params = @{ AllowedToCreateTenants = $false }
Update-MgPolicyAuthorizationPolicy -DefaultUserRolePermissions $params
```

## 5.1.2.4 Ensure access to the Entra admin center is restricted (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Entra admin center https://entra.microsoft.com/
2. Expand Entra ID \> Users and select User settings.
3. Set Restrict access to Microsoft Entra admin center to Yes then
Save.
To remediate using PowerShell:
Note: This beta endpoint has no least privileged Microsoft Graph permission. The
signed-in user must hold the Global Administrator role.
1. Connect to Microsoft Graph using Connect-MgGraph and sign in as a Global
Administrator.
2. Run the following Microsoft Graph PowerShell commands:

```text
$uri = 'https://graph.microsoft.com/beta/admin/entra/uxSetting'
$body = @{ restrictNonAdminAccess = 'true' } | ConvertTo-Json
Invoke-MgGraphRequest -Method PATCH -Uri $uri -Body $body
```

## 5.1.2.5 Ensure the option to remain signed in is hidden (Automated)

Level: L2

To remediate using the UI:
1. Navigate to Microsoft Entra admin center https://entra.microsoft.com/.
2. Expand Entra ID \> Users and select User settings.
3. Set Show keep user signed in to No.
4. Click Save.

## 5.1.2.6 Ensure 'LinkedIn account connections' is disabled (Manual)

Level: L2

To remediate using the UI:
1. Navigate to Microsoft Entra admin center https://entra.microsoft.com/.
2. Expand Entra ID \> Users and select User settings.
3. Under LinkedIn account connections select No.
4. Click Save.

## 5.1.2.7 Ensure self-service sign-up for email-based subscriptions is disabled (Automated)

Level: L1

To remediate using PowerShell:
1. Connect to Microsoft Graph using Connect-MgGraph -Scopes
"Policy.ReadWrite.Authorization".
2. Run the following commands to set
AllowedToSignUpEmailBasedSubscriptions to False:

```text
$params = @{ allowedToSignUpEmailBasedSubscriptions = $false }
Update-MgPolicyAuthorizationPolicy -BodyParameter $params
```

## 5.1.3.1 Ensure users cannot create security groups (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Entra admin center https://entra.microsoft.com/.
2. Expand Entra ID \> Groups and select General.
3. Set Users can create security groups in Azure portals, API or
PowerShell to No.
4. Click Save.
To remediate using PowerShell:
1. Connect to Microsoft Graph using Connect-MgGraph -Scopes
"Policy.ReadWrite.Authorization"
2. Run the following commands:

```text
$params = @{
        defaultUserRolePermissions = @{
                AllowedToCreateSecurityGroups = $false
        }
}
Update-MgPolicyAuthorizationPolicy -BodyParameter $params
```

## 5.1.3.2 Ensure that 'Restrict user ability to access groups features in My Groups' is set to 'Yes' (Manual)

Level: L2

To remediate using the UI:
1. Navigate to Microsoft Entra admin center https://entra.microsoft.com/.
2. Expand Entra ID \> Groups and select General.
3. Under Self Service Group Management, set Restrict user ability
to access groups features in My Groups. Group and User Admin
will have read-only access when the value of this setting is
'Yes' to Yes.
4. Click Save.

## 5.1.3.3 Ensure that 'Owners can manage group membership requests in My Groups' is set to 'No' (Manual)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Entra admin center https://entra.microsoft.com/.
2. Expand Entra ID \> Groups select General.
3. Set Owners can manage group membership requests in My Groups
to No.
4. Click Save.

## 5.1.3.4 Ensure that 'Users can create Microsoft 365 groups in Azure portals, API or PowerShell' is set to 'No' (Automated)

Level: L2

To remediate using the UI:
1. Navigate to Microsoft Entra admin center https://entra.microsoft.com/.
2. Expand Entra ID \> Groups and select General.
3. Set Users can create Microsoft 365 groups in Azure portals,
API or PowerShell to No
4. Click Save.
To remediate using the Microsoft Graph API:
1. Execute a PATCH request to the following relative URI:

```text
v1.0/groupSettings
```

2. Target the object with the templateId of 62375ab9-6b52-47ed-826b-
58e47e0e304b
3. Update EnableGroupCreation to false.
Note: If a group with the above templateId doesn't exist this means the defaults are
present and it would be advisable to use the UI to remediate, as this will automatically
create the Group.Unified object with its defaults. Microsoft's documentation does
cover using a POST request to build this using the API, however.

## 5.1.4.1 Ensure the ability to join devices to Entra is restricted (Automated)

Level: L2

To remediate using the UI:
1. Navigate to Microsoft Entra admin center https://entra.microsoft.com/.
2. Expand Entra ID \> Devices and select Device settings.
3. Set Users may join devices to Microsoft Entra to Selected (and
add members) or None.

## 5.1.4.2 Ensure the maximum number of devices per user is limited (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Entra admin center https://entra.microsoft.com/.
2. Expand Entra ID \> Devices and select Device settings.
3. Set Maximum number of devices per user to 10 or less.

## 5.1.4.3 Ensure the GA role is not added as a local administrator during Entra join (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Entra admin center https://entra.microsoft.com/.
2. Expand Entra ID \> Devices and select Device settings.
3. Set Global administrator role is added as local administrator
on the device during Microsoft Entra join (Preview) to No.

## 5.1.4.4 Ensure local administrator assignment is limited during Entra join (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Entra admin center https://entra.microsoft.com/.
2. Expand Entra ID \> Devices and select Device settings.
3. Set Registering user is added as local administrator on the
device during Microsoft Entra join (Preview) to Selected (and
add members) or None.

## 5.1.4.5 Ensure Local Administrator Password Solution is enabled (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Entra admin center https://entra.microsoft.com/.
2. Expand Entra ID \> Devices and select Device settings.
3. Set Enable Microsoft Entra Local Administrator Password
Solution (LAPS) to Yes.

## 5.1.4.6 Ensure users are restricted from recovering BitLocker keys (Automated)

Level: L2

To remediate using the UI:
1. Navigate to Microsoft Entra admin center https://entra.microsoft.com/.
2. Expand Entra ID \> Devices and select Device settings.
3. Set Restrict users from recovering the BitLocker key(s) for
their owned devices to Yes.
To remediate using PowerShell:
1. Connect to Microsoft Graph using Connect-MgGraph -Scopes
"Policy.ReadWrite.Authorization"
2. Run the following:

```text
$params = @{
        defaultUserRolePermissions = @{
                AllowedToReadBitlockerKeysForOwnedDevice = $false
        }
}
Update-MgPolicyAuthorizationPolicy -BodyParameter $params
```

## 5.1.5.1 Ensure user consent to apps accessing company data on their behalf is not allowed (Automated)

Level: L2

To remediate using the UI:
1. Navigate to Microsoft Entra admin center https://entra.microsoft.com/.
2. Expand Entra ID and select Enterprise apps.
3. Under Security select Consent and permissions \> User consent
settings.
4. Under User consent for applications select Do not allow user
consent.
5. Click the Save option at the top of the window.
To remediate using PowerShell:
1. Connect to Microsoft Graph using Connect-MgGraph -Scopes
"Policy.ReadWrite.Authorization"
2. Run the following script to remove all user consent policies while keeping any
ManagePermissionGrantsForOwnedResource. entries:

```text
$p = (Get-MgPolicyAuthorizationPolicy).DefaultUserRolePermissions
$keep = @($p.PermissionGrantPoliciesAssigned |
    Where-Object { $_ -notlike 'ManagePermissionGrantsForSelf.*' })
$body = @{
    defaultUserRolePermissions = @{
        permissionGrantPoliciesAssigned = $keep
    }
}
Update-MgPolicyAuthorizationPolicy -BodyParameter $body
```

## 5.1.5.2 Ensure the admin consent workflow is enabled (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Entra admin center https://entra.microsoft.com/.
2. Expand Entra ID and select Enterprise apps.
3. Under Security select Consent and permissions.
4. Under Manage select Admin consent settings.
5. Set Users can request admin consent to apps they are unable
to consent to to Yes under Admin consent requests.
6. Under Who can review admin consent requests, use the Reviewers
column to add the users, groups, or roles that will review user generated app
consent requests.
7. Set Selected users will receive email notifications for
requests to Yes.
8. Select Save at the top of the window.

## 5.1.5.3 Ensure password addition is blocked for applications (Automated)

Level: L2

To remediate using the UI:
1. Navigate to Microsoft Entra admin center https://entra.microsoft.com/.
2. Expand Entra ID and select Enterprise apps.
3. Under Security select Application policies.
4. Select Block password addition.
5. Set Status to On.
6. Set Applies to to one of the following:
• All applications
• All applications with exclusions (if using exclusions, ensure
they are reviewed annually).
7. Set Only apply to apps created after to a desired date or leave it
unconfigured.
8. Select Save and close to apply the changes.
To remediate using the Microsoft Graph API:
Important: The PATCH request replaces the passwordCredentials array in full.
Retrieve the current policy first and include all existing entries in the request body to
avoid overwriting other configured restrictions or exclusions.
1. Execute a GET request to retrieve the current policy:

```text
v1.0/policies/defaultAppManagementPolicy
```

2. Modify the returned JSON to reflect the following changes:
• Set isEnabled to true.
• Under applicationRestrictions.passwordCredentials, locate the
entry where restrictionType is passwordAddition and set the following:
• state to enabled
• restrictForAppsCreatedAfterDateTime to 0001-01-
01T00:00:00Z or a desired date.
• Under servicePrincipalRestrictions.passwordCredentials, locate
the entry where restrictionType is passwordAddition and set the
following:
• state to enabled
• restrictForAppsCreatedAfterDateTime to 0001-01-
01T00:00:00Z or a desired date.
3. Execute a PATCH request to the same URI with the modified JSON in the request
body to apply the changes.
Note: The References section includes a link to the API documentation with full
remediation examples in multiple languages including HTTP, PowerShell, and Python.

## 5.1.5.4 Ensure password lifetime for applications does not exceed 180 days (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Entra admin center https://entra.microsoft.com/.
2. Expand Entra ID and select Enterprise apps.
3. Under Security select Application policies.
4. Select Restrict max password lifetime.
5. Set Status to On.
6. Set the maximum lifetime to 180 days or less.
7. Set Applies to to one of the following:
• All applications
• All applications with exclusions (if using exclusions, ensure
they are reviewed annually).
8. Set Only apply to apps created after to a desired date or leave it
unconfigured.
9. Select Save and close to apply the changes.
To remediate using the Microsoft Graph API:
Important: The PATCH request replaces the passwordCredentials array in full.
Retrieve the current policy first and include all existing entries in the request body to
avoid overwriting other configured restrictions or exclusions.
1. Execute a GET request to retrieve the current policy:

```text
v1.0/policies/defaultAppManagementPolicy
```

2. Modify the returned JSON to reflect the following changes:
• Set isEnabled to true.
• Under applicationRestrictions.passwordCredentials, locate
the entry where restrictionType is passwordLifetime and set the
following:
• state to enabled
• maxLifetime to P180D or a shorter duration.
• restrictForAppsCreatedAfterDateTime to 0001-01-
01T00:00:00Z or a desired date.
• Under servicePrincipalRestrictions.passwordCredentials,
locate the entry where restrictionType is passwordLifetime and
set the following:
• state to enabled
• maxLifetime to P180D or a shorter duration.
• restrictForAppsCreatedAfterDateTime to 0001-01-
01T00:00:00Z or a desired date.
3. Execute a PATCH request to the same URI with the modified JSON in the request
body to apply the changes.
Note: The References section includes a link to the API documentation with full
remediation examples in multiple languages including HTTP, PowerShell, and Python.

## 5.1.5.5 Ensure new application passwords are system-generated (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Entra admin center https://entra.microsoft.com/.
2. Expand Entra ID and select Enterprise apps.
3. Under Security select Application policies.
4. Select Block custom passwords.
5. Set Status to On.
6. Set Applies to to one of the following:
• All applications
• All applications with exclusions (if using exclusions, ensure
they are reviewed annually).
7. Set Only apply to apps created after to a desired date or leave it
unconfigured.
8. Select Save and close to apply the changes.
To remediate using the Microsoft Graph API:
Important: The PATCH request replaces the passwordCredentials array in full.
Retrieve the current policy first and include all existing entries in the request body to
avoid overwriting other configured restrictions or exclusions.
1. Execute a GET request to retrieve the current policy:

```text
v1.0/policies/defaultAppManagementPolicy
```

2. Modify the returned JSON to reflect the following changes:
• Set isEnabled to true.
• Under applicationRestrictions.passwordCredentials, locate
the entry where restrictionType is customPasswordAddition and
set the following:
• state to enabled
• restrictForAppsCreatedAfterDateTime to 0001-01-
01T00:00:00Z or a desired date.
• Under servicePrincipalRestrictions.passwordCredentials,
locate the entry where restrictionType is
customPasswordAddition and set the following:
• state to enabled
• restrictForAppsCreatedAfterDateTime to 0001-01-
01T00:00:00Z or a desired date.
3. Execute a PATCH request to the same URI with the modified JSON in the request
body to apply the changes.
Note: The References section includes a link to the API documentation with full
remediation examples in multiple languages including HTTP, PowerShell, and Python.

## 5.1.5.6 Ensure maximum certificate lifetime for applications does not exceed 180 days (Automated)

Level: L2

To remediate using the UI:
1. Navigate to Microsoft Entra admin center https://entra.microsoft.com/.
2. Expand Entra ID and select Enterprise apps.
3. Under Security select Application policies.
4. Select Restrict max certificate lifetime.
5. Set Status to On.
6. Set Applies to to one of the following:
• All applications
• All applications with exclusions (if using exclusions, ensure
they are reviewed annually).
7. Set Only apply to apps created after to a desired date or leave it
unconfigured.
8. Set Maximum lifetime (in days) to 180 days or less.
9. Select Save and close to apply the changes.
To remediate using the Microsoft Graph API:
1. Execute a GET request to retrieve the current policy:

```text
v1.0/policies/defaultAppManagementPolicy
```

2. Modify the returned JSON to reflect the following changes:
• Set isEnabled to true.
• Under applicationRestrictions.keyCredentials, locate the
entry where restrictionType is asymmetricKeyLifetime and set
the following:
• state to enabled
• maxLifetime to P180D or a shorter duration.
• restrictForAppsCreatedAfterDateTime to 0001-01-
01T00:00:00Z or a desired date.
• Under servicePrincipalRestrictions.keyCredentials, locate
the entry where restrictionType is asymmetricKeyLifetime and
set the following:
• state to enabled
• maxLifetime to P180D or a shorter duration.
• restrictForAppsCreatedAfterDateTime to 0001-01-
01T00:00:00Z or a desired date.
3. Execute a PATCH request to the same URI with the modified JSON in the request
body to apply the changes.
Note: The References section includes a link to the API documentation with full
remediation examples in multiple languages including HTTP, PowerShell, and Python.

## 5.1.5.7 Ensure workload identities are not permanently assigned privileged roles (Automated)

Level: L2

Note: Before removing a role, confirm with the workload owner what the workload
requires, and grant a non-privileged role, a least-privileged Exchange Online custom
role group, or narrowly scoped Microsoft Graph application permissions where these
meet the requirement. Use a time-bound assignment only where no alternative exists,
and set an end time within the maximum duration allowed by the role's PIM settings.
Changing role assignments requires at least the Privileged Role Administrator role.
To remediate using the UI:
1. Navigate to Microsoft Entra admin center https://entra.microsoft.com.
2. Expand Entra ID \> Roles & admins and select All roles.
3. Select Add filters and apply the Privileged filter.
4. For each non-compliant direct service principal assignment, select the role, select
the Active assignments tab if present, and perform one of the following:
• Select Remove for the assignment and confirm.
• Select Update, clear Permanently assigned, set an Assignment
ends date based on business need, and select Save. This option requires
PIM.
5. For each workload identity that inherits a privileged role through a group, open
the group, select Members, select the workload identity, and select Remove.

## 5.1.5.8 Ensure Microsoft-owned service principals don't have credentials configured (Automated)

Level: L1

Note: Before removing a credential, determine who added it and why by reviewing the
Microsoft Entra audit logs for Add service principal credentials and Update
service principal activities on the affected service principal. A credential that no
administrator can account for should be handled as a potential compromise, including a
review of the service principal's sign-in logs.
To remediate using PowerShell:
1. Connect to Microsoft Graph using Connect-MgGraph -Scopes
"Application.ReadWrite.All".
2. Run the audit script and note the AppId and KeyId of each non-compliant
credential.
3. For each credential with a CredentialType of Password, run the following
script:

```text
$Uri = "https://graph.microsoft.com/v1.0/servicePrincipals" +
    "(appId='<AppId>')/removePassword"
$Body = @{ keyId = "<KeyId>" } | ConvertTo-Json
Invoke-MgGraphRequest -Uri $Uri -Method POST -Body $Body
```

4. For each service principal with non-compliant certificate credentials, run the
following script. When remediating the Office 365 SharePoint Online service
principal with an active hybrid configuration, set $KeepKeyIds to the KeyId of
each permitted STS certificate. Otherwise, leave it empty. The script saves a
backup of the existing keyCredentials, including their public keys, and makes
no change if a listed KeyId isn't found. The PATCH request replaces the entire
keyCredentials collection.

```text
$AppId = "<AppId>"
$KeepKeyIds = @()
$Uri = "https://graph.microsoft.com/v1.0/servicePrincipals(appId='$AppId')"
$Get = Invoke-MgGraphRequest -Uri "$Uri`?`$select=keyCredentials"
$Current = @($Get.keyCredentials)
$Current | ConvertTo-Json -Depth 5 | Set-Content ".\$AppId-backup.json"
$Keep = @($Current | Where-Object { $_.keyId -in $KeepKeyIds })
if ($Keep.Count -ne $KeepKeyIds.Count) {
    throw "A KeyId in KeepKeyIds wasn't found. No changes made."
}
$Body = @{ keyCredentials = $Keep } | ConvertTo-Json -Depth 5
Invoke-MgGraphRequest -Uri $Uri -Method PATCH -Body $Body
```

5. Run the audit procedure again and verify that the tenant is compliant.
Note: For the Office 365 Exchange Online service principal, Microsoft provides the
ConfigureExchangeHybridApplication.ps1 script. After deploying the dedicated
Exchange hybrid application, run .\ConfigureExchangeHybridApplication.ps1
-ResetFirstPartyServicePrincipalKeyCredentials to remove all certificates
from the shared service principal.

## 5.1.5.9 Ensure user assignment is required for Microsoft administrative and developer applications (Automated)

Level: L2

Note: Assign the users and groups who need each application before requiring
assignment. For Microsoft Graph Command Line Tools, make sure the account
performing the remediation is assigned, directly or through an assigned group.
Otherwise, that account can't sign in to Microsoft Graph PowerShell again unless it
holds the Global Administrator role.
To remediate using PowerShell:
1. Connect to Microsoft Graph as at least a Cloud Application Administrator:

```text
Connect-MgGraph -Scopes "Application.ReadWrite.All","AppRoleAssignment.ReadWrite.All"
```

2. Define the application IDs in scope:

```text
$ids = @(
    '04b07795-8ddb-461a-bbee-02f9e1bf7b46'
    '1950a258-227b-4e31-a9cf-717495945fc2'
    '9bc3ab49-b65d-410a-85ad-de819febfddc'
    '90f610bf-206d-4950-b61d-37fa6fd1b224'
    '1b730954-1685-4b74-9bfd-dac224a7b894'
    'fb78d390-0c51-40cd-8e17-fdbfab77341b'
    '12128f48-ec9e-42f0-b203-ea49fb6af367'
    '872cd9fa-d31f-45e0-9eab-6e460a02d1f1'
    '04f0c124-f2bc-4f59-8241-bf6df9866bbd'
    'aebc6443-996d-45c2-90f0-388ff96faa56'
    '14d82eec-204b-4c2f-b7e8-296a70dab67e'
)
```

3. Create any missing service principals, and record the object ID of each:

```text
$base = 'v1.0/servicePrincipals'
$spIds = @{}
foreach ($id in $ids) {
    $get = Invoke-MgGraphRequest -Uri "$base`?`$filter=appId eq '$id'"
    $sp = $get.value[0]
    if (-not $sp) {
        $new = @{ appId = $id }
        $sp = Invoke-MgGraphRequest -Method POST -Uri $base -Body $new
    }
    $spIds[$id] = $sp.id
}
```

4. Define a group or user to assign and the applications its members need. Assign
each group only the applications its members use. For example, a group of
developers might need Visual Studio and Microsoft Azure CLI but not Microsoft
Exchange REST API Based Powershell, while a group of Exchange
administrators might need only Microsoft Exchange REST API Based
Powershell. In tenants without Microsoft Entra ID P1 or P2, assign users directly.

```text
$principalId = '<group or user object ID>'
$appIds = @(
    '<application ID>'
    '<application ID>'
)
```

5. Assign the group or user to each of those applications. A newly created object
can take several minutes to replicate, so the request is retried with an increasing
delay while it returns 404 Not Found:

```text
foreach ($appId in $appIds) {
    $spId = $spIds[$appId]
    $params = @{
        Method             = 'POST'
        Uri                = "$base/$spId/appRoleAssignedTo"
        SkipHttpErrorCheck = $true
        StatusCodeVariable = 'sc'
        Body               = @{
            principalId = $principalId
            resourceId  = $spId
            appRoleId   = '00000000-0000-0000-0000-000000000000'
        }
    }
    $wait = 5
    for ($try = 1; $try -le 5; $try++) {
        $r = Invoke-MgGraphRequest @params
        if ($sc -ne 404 -or $try -eq 5) { break }
        Start-Sleep -Seconds $wait
        $wait *= 2
    }
    if ($sc -eq 201) {
        '{0}: {1}' -f $r.resourceDisplayName, $r.principalDisplayName
    } else {
        '{0}: {1} {2}' -f $appId, $sc, $r.error.message
    }
}
```

Note: 00000000-0000-0000-0000-000000000000 is the default access role ID,
which is used when an application defines no app roles.
6. Repeat steps 4 and 5 for each additional group or user. Review any errors, and
confirm that every application in $ids has at least one assignment before
continuing. Requiring assignment for an application with no assignments blocks
every user except Global Administrators.
7. Require assignment for each application:

```text
$body = @{ appRoleAssignmentRequired = $true }
foreach ($id in $ids) {
    $uri = "v1.0/servicePrincipals(appId='$id')"
    Invoke-MgGraphRequest -Method PATCH -Uri $uri -Body $body
}
```

Optionally, to block an application that no one in the organization uses, disable sign-in
for it instead requiring assignment.
In PowerShell, use the following commands:

```text
$id = '<application ID>'
$uri = "v1.0/servicePrincipals(appId='$id')"
$body = @{ accountEnabled = $false }
$headers = @{ Prefer = 'create-if-missing' }
Invoke-MgGraphRequest -Method PATCH -Uri $uri -Body $body -Headers $headers
```

Note: In the Entra admin center, the accountEnabled setting is called Enabled for
users to sign-in? and can be also set to No there if the service principal exists.

## 5.1.6.1 Ensure that collaboration invitations are sent to allowed domains only (Automated)

Level: L2

To remediate using the UI:
1. Navigate to Microsoft Entra admin center https://entra.microsoft.com/.
2. Expand Entra ID \> External Identities and select External
collaboration settings.
3. Under Collaboration restrictions, select Allow invitations only to the
specified domains (most restrictive) is selected. Then specify the
allowed domains under Target domains.

## 5.1.6.2 Ensure that guest user access is restricted (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Entra admin center https://entra.microsoft.com/.
2. Expand Entra ID \> External Identities and select External
collaboration settings.
3. Under Guest user access set Guest user access restrictions to one of
the following:
• Guest users have limited access to properties and
memberships of directory objects
• Guest user access is restricted to properties and
memberships of their own directory objects (most
restrictive)
To remediate using PowerShell:
1. Connect to Microsoft Graph using Connect-MgGraph -Scopes
"Policy.ReadWrite.Authorization"
2. Run the following command to set the guest user access restrictions to default:

```text
# Guest users have limited access to properties and memberships of directory objects
Update-MgPolicyAuthorizationPolicy -GuestUserRoleId '10dae51f-b6af-4016-8d66-8c2a99b929b3'
```

3. Or, run the following command to set it to the "most restrictive":

```text
# Guest user access is restricted to properties and memberships of their own directory objects (most restrictive)
Update-MgPolicyAuthorizationPolicy -GuestUserRoleId '2af84b1e-32c8-42b7-82bc-daa82404023b'
```

Note: Either of the above configures a passing state.

## 5.1.6.3 Ensure guest user invitations are limited (Automated)

Level: L2

To remediate using the UI:
1. Navigate to Microsoft Entra admin center https://entra.microsoft.com/.
2. Expand Entra ID \> External Identities and select External
collaboration settings.
3. Under Guest invite settings set Guest invite restrictions to one of the
desired compliant states:
• Only users assigned to specific admin roles can invite
guest users
• No one in the organization can invite guest users
including admins (most restrictive)
To remediate using PowerShell:
1. Connect to Microsoft Graph using Connect-MgGraph -Scopes
"Policy.ReadWrite.Authorization"
2. Run one of the following PowerShell commands depending on the desired
compliant state:
To set to Only users assigned to specific admin roles can invite
guest users:

```text
Update-MgPolicyAuthorizationPolicy -AllowInvitesFrom 'adminsAndGuestInviters'
```

To set to No one in the organization can invite guest users
including admins (most restrictive):

```text
Update-MgPolicyAuthorizationPolicy -AllowInvitesFrom "none"
```

## 5.1.6.4 Ensure default cross-tenant access settings block outbound B2B direct connect (Automated)

Level: L1

Note: If the default was changed to allow access, add an organizational setting for each
approved partner organization before blocking it. Sign-in logs show which external
organizations users currently connect to.
To remediate using the UI:
1. Navigate to Microsoft Entra admin center https://entra.microsoft.com/.
2. Expand Entra ID \> External Identities and select Cross-tenant
access settings.
3. Select the Default settings tab.
4. Under Outbound access settings, select Edit outbound defaults.
5. Select the B2B direct connect tab.
6. Select Users and groups and set the following:
• Access status to Block access
• Applies to to All \<tenant name\> users
7. Select External applications and set the following:
• Access status to Block access
• Applies to to All external applications
8. Select Save.
To remediate using PowerShell:
1. Connect to Microsoft Graph using Connect-MgGraph -Scopes
"Policy.ReadWrite.CrossTenantAccess".
2. Run the following commands to block outbound B2B direct connect for all users
and all applications. This replaces the current usersAndGroups and
applications settings for B2B direct connect, so save the output of the audit
command first:

```text
$Uri = "https://graph.microsoft.com/v1.0/policies/crossTenantAccessPolicy/default" $Block = @{
    usersAndGroups = @{
        accessType = "blocked"
        targets    = @(@{ target = "AllUsers"; targetType = "user" })
    }
    applications   = @{
        accessType = "blocked"
        targets    = @(
            @{ target = "AllApplications"; targetType = "application" }
        )
    }
}
$Body = @{ b2bDirectConnectOutbound = $Block } | ConvertTo-Json -Depth 5
Invoke-MgGraphRequest -Method PATCH -Uri $Uri -Body $Body
```

## 5.1.6.5 Ensure default cross-tenant access settings limit outbound B2B collaboration (Automated)

Level: L2

Note: Before restricting access, add an organizational setting for each approved partner
organization. Sign-in logs show which external organizations users currently access.
To remediate using the UI:
1. Navigate to Microsoft Entra admin center https://entra.microsoft.com/.
2. Expand Entra ID \> External Identities and select Cross-tenant
access settings.
3. Select the Default settings tab.
4. Under Outbound access settings, select Edit outbound defaults.
5. Select the B2B collaboration tab.
6. To allow only Microsoft Rights Management Services:
• Select Users and groups, and set Access status to Allow
access and Applies to to All \<tenant name\> users, or to
Select \<tenant name\> users and groups as the organization
requires.
• Select External applications, and set Access status to Allow
access and Applies to to Select external applications.
• Select Add Microsoft applications, enter the app ID 00000012-
0000-0000-c000-000000000000, and select Microsoft Rights
Management Services. Remove any other applications listed.
7. Or, to block all access:
• Select Users and groups, and set Access status to Block
access and Applies to to All \<tenant name\> users.
• Select External applications, and set Access status to Block
access and Applies to to All external applications.
8. Select Save.
To remediate using PowerShell:
1. Connect to Microsoft Graph using Connect-MgGraph -Scopes
"Policy.ReadWrite.CrossTenantAccess".
2. Run one of the following sets of commands. Each replaces the current
usersAndGroups and applications settings for B2B collaboration, so save
the output of the audit command first.
To allow outbound B2B collaboration for all users to Microsoft Rights
Management Services only. To apply the setting to selected groups instead,
replace the AllUsers target with one target per group object ID, with
targetType group:

```text
$Uri = "https://graph.microsoft.com/v1.0/policies/crossTenantAccessPolicy/default" $Rms = "00000012-0000-0000-c000-000000000000"
$Outbound = @{
    usersAndGroups = @{
        accessType = "allowed"
        targets    = @(@{ target = "AllUsers"; targetType = "user" })
    }
    applications   = @{
        accessType = "allowed"
        targets    = @(@{ target = $Rms; targetType = "application" })
    }
}
$Body = @{ b2bCollaborationOutbound = $Outbound } | ConvertTo-Json -Depth 5
Invoke-MgGraphRequest -Method PATCH -Uri $Uri -Body $Body
```

To block outbound B2B collaboration for all users and all applications:

```text
$Uri = "https://graph.microsoft.com/v1.0/policies/crossTenantAccessPolicy/default" $Outbound = @{
    usersAndGroups = @{
        accessType = "blocked"
        targets    = @(@{ target = "AllUsers"; targetType = "user" })
    }
    applications   = @{
        accessType = "blocked"
        targets    = @(
            @{ target = "AllApplications"; targetType = "application" }
        )
    }
}
$Body = @{ b2bCollaborationOutbound = $Outbound } | ConvertTo-Json -Depth 5
Invoke-MgGraphRequest -Method PATCH -Uri $Uri -Body $Body
```

## 5.1.8.1 Ensure that password hash sync is enabled for hybrid deployments (Automated)

Level: L1

To remediate using the on-prem Microsoft Entra Connect tool:
1. Log in to the on premises server that hosts the Microsoft Entra Connect tool
2. Double-click the Azure AD Connect icon that was created on the desktop
3. Click Configure.
4. On the Additional tasks page, select Customize synchronization
options and click Next.
5. Enter the username and password for your global administrator.
6. On the Connect your directories screen, click Next.
7. On the Domain and OU filtering screen, click Next.
8. On the Optional features screen, check Password hash
synchronization and click Next.
9. On the Ready to configure screen click Configure.
10. Once the configuration completes, click Exit.

## 5.2.2.1 Ensure 'MFA Strength' is required for all users (Automated)

Level: L1

To remediate using the UI:
1. Navigate to the Microsoft Entra admin center
https://entra.microsoft.com.
2. Expand Entra ID \> Conditional Access and select Policies.
3. Click New policy.
• Under Users include All users.
• Under Exclude exclude any break-glass accounts.
• Under Target resources include All resources (formerly
'All cloud apps') and do not create any exclusions.
• Leave Conditions unconfigured.
• Under Grant select Grant Access, check Require authentication
strength, and select Multifactor authentication in the
dropdown box. Passwordless MFA or Phishing-resistant MFA
may be selected instead. Do not select other grant controls.
• Click Select at the bottom of the pane.
4. Under Enable policy set it to Report-only.
5. Click Create.
6. After allowing the policy to run in Report-only mode for at least one week,
review the Sign-in logs for any unexpected impact, then return to the policy
and set Enable policy to On.

## 5.2.2.2 Ensure 'Phishing-resistant MFA strength' is required for all users (Automated)

Level: L2

Warning: Before setting the policy to On, ensure users are registered for a phishing-
resistant method. Also ensure a separate policy targeting Register security
information exists whose authentication strength allows only Temporary Access
Pass and phishing-resistant combinations.
To remediate using the UI:
1. Navigate to the Microsoft Entra admin center
https://entra.microsoft.com.
2. Expand Entra ID \> Conditional Access and select Policies.
3. Click New policy.
• Under Users include All users.
• Under Exclude exclude any break-glass accounts.
• If Microsoft Entra Connect or Microsoft Entra Connect Cloud Sync is used,
under Exclude select Directory roles and exclude Directory
Synchronization Accounts.
• Under Target resources include All resources (formerly
'All cloud apps') and do not create any exclusions.
• Leave Conditions unconfigured.
• Under Grant select Grant Access, check Require authentication
strength, and select Phishing-resistant MFA in the dropdown box.
Do not select other grant controls.
• Click Select at the bottom of the pane.
4. Under Enable policy set it to Report-only.
5. Click Create.
6. After allowing the policy to run in Report-only mode for at least one week,
review the Sign-in logs for any unexpected impact, then return to the policy
and set Enable policy to On.

## 5.2.2.3 Ensure legacy authentication is blocked (Automated)

Level: L1

To remediate using the UI:
1. Navigate to the Microsoft Entra admin center
https://entra.microsoft.com.
2. Expand Entra ID \> Conditional Access and select Policies.
3. Create a new policy by selecting New policy.
• Under Users include All users.
• Under Exclude exclude any break-glass accounts.
• Under Target resources include All resources (formerly
'All cloud apps') and do not create any exclusions.
• Under Conditions select Client apps and check the boxes for
Exchange ActiveSync clients and Other clients.
• Under Grant select Block Access.
• Click Select.
4. Set the policy On and click Create.

## 5.2.2.4 Ensure Sign-in frequency is enabled and browser sessions are not persistent for Administrative users (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Entra admin center https://entra.microsoft.com/.
2. Expand Entra ID \> Roles & admins and select Roles & admins. Identify
each role with one or more active or eligible assignments.
3. Assign each custom role, and each role scoped to an administrative unit or
object, to a role-assignable group instead of to individual users.
4. Expand Entra ID \> Conditional Access and select Policies.
5. Click New policy to create a policy.
• Under Users select Select users and groups.
• Check Directory roles and include every built-in role identified in step
2.
• Check Users and groups and include the groups from step 3.
• Under Exclude select Users and groups and choose the
organization's break-glass accounts, and under Directory roles
exclude Directory Synchronization Accounts.
• Under Target resources include All resources (formerly
'All cloud apps') and do not create any exclusions.
• Under Session check Sign-in frequency, select Periodic
reauthentication, and set it to 4 Hours or less.
• Check Persistent browser session and select Never
persistent.
• Click Select.
6. For a new policy, under Enable policy set it to Report-only and click
Create. After allowing the policy to run in Report-only mode for at least one
week, review the Sign-in logs for any unexpected impact, then return to the
policy and set Enable policy to On.
7. For an existing policy, click Save.
Note: Including built-in roles that have no current assignments ensures that future
assignments are covered without updating the policy.

## 5.2.2.5 Ensure 'Phishing-resistant MFA strength' is required for Administrators (Automated)

Level: L1

Warning: Ensure administrators are registered for a phishing-resistant method before
setting the policy to On.
To remediate using the UI:
1. Navigate to the Microsoft Entra admin center
https://entra.microsoft.com.
2. Expand Entra ID \> Roles & admins and select Roles & admins. Identify
each role with one or more assignments.
3. Assign each custom role, and each role scoped to an administrative unit, to a
role-assignable group instead of to individual users.
4. Expand Entra ID \> Conditional Access and select Policies.
5. Click New policy.
• Under Users select Select users and groups.
• Check Directory roles and include every built-in role identified in step
2.
• Check Users and groups and include the groups from step 3.
• Under Exclude exclude any break-glass accounts, and under
Directory roles exclude Directory Synchronization
Accounts.
• Under Target resources include All resources (formerly
'All cloud apps').
• Leave Conditions unconfigured.
• Under Grant select Grant Access, check Require authentication
strength, and select Phishing-resistant MFA in the dropdown box.
Do not select other grant controls.
• Click Select.
6. Under Enable policy set it to Report-only.
7. Click Create.
8. After allowing the policy to run in Report-only mode for at least one week,
review the Sign-in logs for any unexpected impact, then return to the policy
and set Enable policy to On.
Note: Including built-in roles that have no current assignments ensures that future
assignments are covered without updating the policy.

## 5.2.2.6 Ensure 'Require risk remediation' is enforced for high risk users (Automated)

Level: L1

To remediate using the UI:
1. Navigate to the Microsoft Entra admin center
https://entra.microsoft.com.
2. Expand Entra ID \> Conditional Access and select Policies.
3. Create a new policy by selecting New policy.
• Under Users choose All users
• Under Exclude exclude any break-glass accounts.
• Under Target resources choose All resources (formerly
'All cloud apps') and do not create any exclusions.
• Under Conditions choose User risk then Yes and select the user risk
level High.
• Under Grant select Grant access and check Require risk
remediation. Require authentication strength is checked
automatically. Select Multifactor authentication in its dropdown
box. Passwordless MFA or Phishing-resistant MFA may be
selected instead.
• Click Select.
• Under Session verify Sign-in frequency is set to Every time. This
session control is applied automatically and is mandatory.
4. Under Enable policy set it to Report-only.
5. Click Create.
6. After allowing the policy to run in Report-only mode for at least one week,
review the Sign-in logs for any unexpected impact, then return to the policy
and set Enable policy to On.

## 5.2.2.7 Enable Identity Protection sign-in risk policies (Automated)

Level: L1

To remediate using the UI:
1. Navigate to the Microsoft Entra admin center
https://entra.microsoft.com.
2. Expand Entra ID \> Conditional Access and select Policies.
3. Create a new policy by selecting New policy.
• Under Users choose All users.
• Under Exclude exclude any break-glass accounts.
• Under Target resources choose All resources (formerly
'All cloud apps') and do not create any exclusions.
• Under Conditions choose Sign-in risk then Yes and check the risk
level boxes High and Medium.
• Under Grant click Grant access then select Require multifactor
authentication.
• Under Session select Sign-in Frequency and set to Every time.
• Click Select.
4. Under Enable policy set it to Report-only.
5. Click Create.
6. After allowing the policy to run in Report-only mode for at least one week,
review the Sign-in logs for any unexpected impact, then return to the policy
and set Enable policy to On.

## 5.2.2.8 Ensure 'sign-in risk' is blocked for medium and high risk (Automated)

Level: L2

To remediate using the UI:
1. Navigate to the Microsoft Entra admin center
https://entra.microsoft.com.
2. Expand Entra ID \> Conditional Access and select Policies.
3. Create a new policy by selecting New policy.
• Under Users include All users.
• Under Exclude exclude any break-glass accounts.
• Under Target resources include All resources (formerly
'All cloud apps') and do not set any exclusions.
• Under Conditions choose Sign-in risk values of High and Medium
and click Done.
• Under Grant choose Block access and click Select.
4. Under Enable policy set it to Report-only.
5. Click Create.
6. After allowing the policy to run in Report-only mode for at least one week,
review the Sign-in logs for any unexpected impact, then return to the policy
and set Enable policy to On.

## 5.2.2.9 Ensure a managed device is required for authentication (Automated)

Level: L1

To remediate using the UI:
1. Navigate to the Microsoft Entra admin center
https://entra.microsoft.com.
2. Expand Entra ID \> Conditional Access and select Policies.
3. Create a new policy by selecting New policy.
• Under Users include All users.
• Under Exclude exclude any break-glass accounts.
• Under Target resources include All resources (formerly
'All cloud apps').
• Under Grant select Grant access.
• Select the checkbox Require device to be marked as
compliant.
• Optionally, also select Require Microsoft Entra hybrid joined
device if the organization uses hybrid joined devices.
• Choose Require one of the selected controls.
• Click Select at the bottom.
4. Under Enable policy set it to Report-only.
5. Click Create.
6. After allowing the policy to run in Report-only mode for at least one week,
review the Sign-in logs for any unexpected impact, then return to the policy
and set Enable policy to On.
Note: Guest user accounts, if collaborating with the organization, should be considered
when testing this policy.

## 5.2.2.10 Ensure a managed device is required to register security information (Automated)

Level: L1

To remediate using the UI:
1. Navigate to the Microsoft Entra admin center
https://entra.microsoft.com.
2. Expand Entra ID \> Conditional Access and select Policies.
3. Create a new policy by selecting New policy.
• Under Users include All users.
• Under Exclude exclude any break-glass accounts.
• Under Target resources select User actions and check Register
security information.
• Under Grant select Grant access.
• Select the checkbox Require device to be marked as
compliant.
• Optionally, also select Require Microsoft Entra hybrid joined
device if the organization uses hybrid joined devices.
• Choose Require one of the selected controls.
• Click Select at the bottom.
4. Under Enable policy set it to Report-only.
5. Click Create.
6. After allowing the policy to run in Report-only mode for at least one week,
review the Sign-in logs for any unexpected impact, then return to the policy
and set Enable policy to On.

## 5.2.2.11 Ensure sign-in frequency for Intune Enrollment is set to 'Every time' (Automated)

Level: L1

Note: If the Microsoft Intune Enrollment cloud app isn't available then it must be
created. To add the app for new tenants, a Microsoft Entra administrator must create a
service principal object, with app ID d4ebce55-015a-49b5-a083-c84d1797ae8c, in
PowerShell or Microsoft Graph.
To remediate using the UI:
1. Navigate to the Microsoft Entra admin center
https://entra.microsoft.com.
2. Expand Entra ID \> Conditional Access and select Policies.
3. Create a new policy by selecting New policy.
• Under Users include All users.
• Under Exclude exclude any break-glass accounts.
• Under Target resources select Resources (formerly cloud
apps), choose Select resources and add Microsoft Intune
Enrollment to the list.
• Under Grant select Grant access.
• Check either Require multifactor authentication or Require
authentication strength.
• Under Session check Sign-in frequency and select Every time.
4. Under Enable policy set it to Report-only.
5. Click Create.
6. After allowing the policy to run in Report-only mode for at least one week,
review the Sign-in logs for any unexpected impact, then return to the policy
and set Enable policy to On.

## 5.2.2.12 Ensure the device code sign-in flow is blocked (Automated)

Level: L1

To remediate using the UI:
1. Navigate to the Microsoft Entra admin center
https://entra.microsoft.com.
2. Expand Entra ID \> Conditional Access and select Policies.
3. Create a new policy by selecting New policy.
• Under Users include All users.
• Under Exclude exclude any break-glass accounts.
• Under Target resources \> Resources (formerly cloud apps)
include All resources (formerly 'All cloud apps').
• If device code flow is used for device registration, under Exclude select
Device Registration Service.
• Under Conditions \> Authentication flows set Configure to Yes
and check Device code flow.
• Click Save.
• Under Grant select Block access and click Select.
4. Under Enable policy set it to Report-only.
5. Click Create.
6. After allowing the policy to run in Report-only mode for at least one week,
review the Sign-in logs for any unexpected impact, then return to the policy
and set Enable policy to On.

## 5.2.2.13 Ensure that periodic reauthentication is required for all users (Automated)

Level: L1

To remediate using the UI:
1. Navigate to the Microsoft Entra admin center
https://entra.microsoft.com.
2. Expand Entra ID \> Conditional Access and select Policies.
3. Create a new policy by selecting New policy.
• Under Users include All users.
• Under Exclude exclude any break-glass accounts.
• Under Target resources \> Resources (formerly cloud apps)
include All resources (formerly 'All cloud apps').
• Under Session select Sign-in frequency and set Periodic
reauthentication to 7 days or less.
4. Under Enable policy set it to Report-only.
5. Click Create.
6. After allowing the policy to run in Report-only mode for at least one week,
review the Sign-in logs for any unexpected impact, then return to the policy
and set Enable policy to On.

## 5.2.2.14 Ensure trusted 'named locations' are defined (Automated)

Level: L2

To remediate using the UI:
1. Navigate to the Microsoft Entra admin center
https://entra.microsoft.com.
2. Expand Entra ID \> Conditional Access and select Policies.
3. Under Manage, click Named locations.
4. Click on IP ranges location to add a new location.
5. Enter a name for this location setting in the Name field.
6. Click on the + icon.
7. Add only a trusted IP Address Range in CIDR notation inside the text box that
appears.
8. Click on the Add button.
9. Repeat steps 6 through 8 for each additional IP range.
10. Select the Mark as trusted location checkbox.
11. Once finished, click on Create.
Note: There is no single prescribed method for applying a named location to a
Conditional Access policy, as the correct configuration depends on the specific access
control requirements. Implementers should have a clear understanding of how named
locations function before applying them to production policies.

## 5.2.2.15 Ensure exclusionary geographic access controls are utilized (Automated)

Level: L2

To remediate using the UI:
1. Navigate to the Microsoft Entra admin center
https://entra.microsoft.com.
2. Expand Entra ID \> Conditional Access and select Policies.
3. Create a new policy by selecting New policy.
• Under Users include All users
• Under Exclude exclude any break-glass accounts.
• Under Target resources include All resources (formerly
'All cloud apps') and do not create any resource exclusions.
• Under Network set Configure to Yes:
• Select Include, then either select Any network or location, or add
entries for the locations that should be blocked
• Select Exclude, then add entries for the locations that should be
allowed, or select All trusted networks and locations
4. Under Access Controls, select Grant select Block Access.
5. Under Enable policy set it to Report-only.
6. Click Create.
7. After allowing the policy to run in Report-only mode for at least one week,
review the Sign-in logs for any unexpected impact, then return to the policy
and set Enable policy to On.

## 5.2.2.16 Ensure Token Protection is enforced for session tokens (Automated)

Level: L2

To remediate using the UI:
1. Navigate to the Microsoft Entra admin center
https://entra.microsoft.com.
2. Expand Entra ID \> Conditional Access and select Policies.
3. Select New policy.
4. Select Users:
1. Under Include, select the users or groups to apply this policy.
2. Under Exclude exclude any break-glass accounts.
5. Select Target resources \> Resources \> Include \> Select resources
1. Under Select specific resources, select the following applications:
1. Office 365 Exchange Online (00000002-0000-0ff1-ce00-
000000000000)
2. Office 365 SharePoint Online (00000003-0000-0ff1-ce00-
000000000000)
3. Microsoft Teams Services (cc15fd57-2c6c-4117-a88c-
83b1d56b4bbe)
2. Choose Select
6. Select Conditions:
1. Under Device platforms
1. Set Configure to Yes.
2. Include \> Select device platforms \> Windows.
3. Select Done.
2. Under Client apps:
1. Set Configure to Yes
2. Under Modern authentication clients, only select Mobile apps
and desktop clients.
3. Select Done
7. Under Access controls \> Session, select Require token protection
for sign-in sessions (Generally available for Windows.
Preview for MacOS, iOS) and click Select.
8. Under Enable policy set it to Report-only.
9. Click Create.
10. After allowing the policy to run in Report-only mode for at least one week,
review the Sign-in logs for any unexpected impact, then return to the policy
and set Enable policy to On.
Note: In step 5, the application name can be searched for by using the GUID in the
event the display name does not return any results.

## 5.2.2.17 Ensure authentication transfer is blocked (Automated)

Level: L1

To remediate using the UI:
1. Navigate to the Microsoft Entra admin center
https://entra.microsoft.com.
2. Expand Entra ID \> Conditional Access.
3. Create a new policy by selecting New policy.
• Under Users include All users.
• Under Exclude exclude any break-glass accounts.
• Under Target resources \> Resources (formerly cloud apps)
include All resources (formerly 'All cloud apps') and do not
create any exclusions.
• Under Conditions \> Authentication flows set Configure to Yes
and check Authentication transfer.
• Click Save.
• Under Grant select Block access and click Select.
4. Under Enable policy set it to Report-only until the organization is ready to
enable it.
5. Click Create.
6. After allowing the policy to run in Report-only mode for at least one week,
review the Sign-in logs for any unexpected impact, then return to the policy
and set Enable policy to On.

## 5.2.2.18 Ensure that periodic reauthentication is required for guest users (Automated)

Level: L1

To remediate using the UI:
1. Navigate to the Microsoft Entra admin center
https://entra.microsoft.com.
2. Expand Entra ID \> Conditional Access and select Policies.
3. Create a new policy by selecting New policy.
• Under Users choose Select users and groups and check Guest
or external users.
• Select B2B collaboration guest users, Local guest users,
and Other external users. Optionally select B2B collaboration
member users and Service provider users, after reviewing the
impacts described in this recommendation.
• Under Specify external Microsoft Entra organizations
select All.
• Under Target resources include All resources (formerly
'All cloud apps').
• Under Session select Sign-in frequency, choose Periodic
reauthentication, and set it to 1 Days or to a number of Hours that
does not exceed 24.
4. Under Enable policy set it to Report-only.
5. Click Create.
6. After allowing the policy to run in Report-only mode for at least one week,
review the Sign-in logs for any unexpected impact, then return to the policy
and set Enable policy to On.

## 5.2.3.1 Ensure Microsoft Authenticator is configured to protect against MFA fatigue (Automated)

Level: L1

To remediate using the UI:
1. Navigate to the Microsoft Entra admin center
https://entra.microsoft.com.
2. Click to expand Entra ID \> Authentication methods and select
Policies.
3. Select Microsoft Authenticator
4. Under Enable and Target ensure the setting is set to Enable.
5. Select Configure
6. Set the following Microsoft Authenticator settings:
• Show application name in push and passwordless
notifications Status is set to Enabled, Target All users
• Show geographic location in push and passwordless
notifications Status is set to Enabled, Target All users
Note: Valid groups such as break glass accounts can be excluded per organization
policy.

## 5.2.3.2 Ensure custom banned passwords lists are used (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Entra admin center https://entra.microsoft.com/
2. Expand Entra ID \> Authentication methods and select Password
protection.
3. Set Enforce custom list to Yes
4. In Custom banned password list create a list using suggestions outlined in
this document.
5. Click Save
Note: Below is a list of examples that can be used as a starting place. The references
section contains more suggestions.
• Brand names
• Product names
• Locations, such as company headquarters
• Company-specific internal terms
• Abbreviations that have specific company meaning

## 5.2.3.3 Ensure password protection is enabled for on-prem Active Directory (Automated)

Level: L1

To remediate using the UI:
• Download and install the Azure AD Password Proxies and DC Agents
from the following location:
https://www.microsoft.com/download/details.aspx?id=57071 After installed follow
the steps below.
1. Navigate to Microsoft Entra admin center https://entra.microsoft.com/.
2. Expand Entra ID \> Authentication methods and select Password
protection.
3. Set Enable password protection on Windows Server Active
Directory to Yes and Mode to Enforced.

## 5.2.3.4 Ensure all member users are 'MFA capable' (Automated)

Level: L1

Remediation steps will depend on the status of the personnel in question or
configuration of Conditional Access policies and will not be covered in detail.
Administrators should review each user identified on a case-by-case basis using the
conditions below.
User has never signed on:
• Employment status should be reviewed, and appropriate action taken on the user
account's roles, licensing and enablement.
Conditional Access policy applicability:
• Ensure a CA policy is in place requiring all users to use MFA.
• Ensure the user is not excluded from the CA MFA policy.
• Ensure the policy's state is set to On.
• Use What if to determine applicable CA policies. (Protection \> Conditional
Access \> Policies)
• Review the user account in Sign-in logs. Under the Activity Details
pane click the Conditional Access tab to view applied policies.
Note: Conditional Access is covered step by step in section 5.2.2

## 5.2.3.5 Ensure weak authentication methods are disabled (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Entra admin center https://entra.microsoft.com/.
2. Expand Entra ID \> Authentication methods and select Policies.
3. Inspect each method that is out of compliance and remediate:
• Click on the method to open it.
• Change the Enable toggle to the off position.
• Click Save.
Note: If the save button remains greyed out after toggling a method off, then first turn it
back on and then change the position of the Target selection (all users or select
groups). Turn the method off again and save. This was observed to be a bug in the UI
at the time this document was published.
To remediate using Powershell:
1. Connect to Graph using Connect-MgGraph -Scopes
"Policy.ReadWrite.AuthenticationMethod"
2. Run the following to disable both authentication methods:

```text
$params = @(
        @{ Id = "Sms"; State = "disabled" },
        @{ Id = "Voice"; State = "disabled" }
)
Update-MgPolicyAuthenticationMethodPolicy -AuthenticationMethodConfigurations $params
```

## 5.2.3.6 Ensure system-preferred multifactor authentication is enabled (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Entra admin center https://entra.microsoft.com/.
2. Expand Entra ID \> Authentication methods and select Settings.
3. Set the System-preferred multifactor authentication State to Enabled and
include All users.
4. Any users exclusions should be documented and reviewed annually.

## 5.2.3.7 Ensure the email OTP authentication method is disabled (Automated)

Level: L2

To remediate using the UI:
1. Navigate to Microsoft Entra admin center https://entra.microsoft.com/.
2. Expand Entra ID \> Authentication methods and select Policies.
3. Click on Email OTP.
4. Change the Enable toggle to the off position\
5. Click Save.
Note: If the save button remains greyed out after toggling a method off, then first turn it
back on and then change the position of the Target selection (all users or select
groups). Turn the method off again and save. This was observed to be a bug in the UI
at the time this document was published.
To remediate using Powershell:
1. Connect to Graph using Connect-MgGraph -Scopes
"Policy.ReadWrite.AuthenticationMethod"
2. Run the following:

```text
$params = @(
        @{ Id = "Email"; State = "disabled" }
)
Update-MgPolicyAuthenticationMethodPolicy -AuthenticationMethodConfigurations $params
```

## 5.2.3.8 Ensure that Account 'Lockout threshold' is '10' or less (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Entra admin center https://entra.microsoft.com/.
2. Expand Entra ID \> Authentication methods and select Password
protection.
3. Set Lockout threshold to 10 or less.
Note: In hybrid environments using pass-through authentication (PTA), Microsoft
recommends to configure the AD DS account lockout threshold to be at least two to
three times greater than the value set here to ensure Entra smart lockout activates
before AD DS lockout.

## 5.2.3.9 Ensure that Account 'Lockout duration in seconds' is at least 60 seconds (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Entra admin center https://entra.microsoft.com/.
2. Expand Entra ID \> Authentication methods and select Password
protection.
3. Set the Lockout duration in seconds to 60 or higher.
4. Click Save.
Note: In hybrid environments using pass-through authentication (PTA), ensure the AD
DS account lockout duration is shorter than the value set here. Note that Entra lockout
duration is configured in seconds while AD DS lockout duration is configured in minutes;
account for the unit difference when comparing the two values.

## 5.2.3.10 Ensure Microsoft Authenticator on companion applications is disabled (Automated)

Level: L1

To remediate using the UI:
1. Navigate to the Microsoft Entra admin center
https://entra.microsoft.com.
2. Expand Entra ID \> Authentication methods and select Policies.
3. Under Method select Microsoft Authenticator.
4. Select Configure.
5. Set Microsoft Authenticator on companion applications: Status
to Disabled.
6. Select Save.

## 5.2.4.1 Ensure self-service password reset is not enabled for all users (Manual)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Entra admin center https://entra.microsoft.com/.
2. Expand Entra ID \> Password reset and select Properties.
3. Set Self service password reset enabled to None. If some users still
need SSPR, set it to Selected and select a group that contains only those
users.
4. Click Save.

## 5.2.4.2 Ensure 2 methods are required for password reset when available (Manual)

Level: L2

To remediate using the UI:
1. Navigate to Microsoft Entra admin center https://entra.microsoft.com/.
2. Expand Entra ID \> Authentication methods and select Policies.
3. Note whether Email OTP, SMS, or Voice call is set to Yes in the Enabled
column.
4. Expand Entra ID \> Password reset and select Authentication
methods.
5. Set Number of methods required to reset to 2 if any of them is
enabled, or to 1 if all three are disabled.
6. Click Save.

## 5.2.4.3 Ensure SSPR registration and authentication re- confirmation are required (Manual)

Level: L1

To remediate using the UI:
Note: Remediation is needed only if Self service password reset enabled is
set to Selected or All.
1. Navigate to Microsoft Entra admin center https://entra.microsoft.com/.
2. Expand Entra ID \> Password reset and select Registration.
3. Set Require users to register when signing in? to Yes.
4. Set Number of days before users are asked to re-confirm their
authentication information to any organization-approved value other
than 0.
5. Click Save.

## 5.2.4.4 Ensure that users are notified on password resets (Manual)

Level: L1

To remediate using the UI:
Note: Remediation is needed only if Self service password reset enabled is
set to Selected or All.
1. Navigate to Microsoft Entra admin center https://entra.microsoft.com/.
2. Expand Entra ID \> Password reset and select Notifications.
3. Set Notify users on password resets? to Yes
4. Click Save.

## 5.2.4.5 Ensure all admins are notified when other admins reset their password (Manual)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Entra admin center https://entra.microsoft.com/.
2. Expand Entra ID \> Password reset and select Notifications.
3. Set Notify all admins when other admins reset their password?
to Yes
4. Click Save

## 5.2.4.6 Ensure self-service password reset is disabled for administrators (Automated)

Level: L1

To remediate using the Microsoft Graph API:
Note: The request requires the Policy.ReadWrite.Authorization permission.
For delegated access, the signed-in user must also hold at least the Privileged Role
Administrator role.
1. Execute a PATCH request to the following relative URI:

```text
v1.0/policies/authorizationPolicy
```

2. Use the following request body:

```text
{
  "allowedToUseSSPR": false
}
```

## 5.3.1 Ensure privileged role assignments are activated and not assigned (Automated)

Level: L2

To remediate using the UI:
1. Navigate to Microsoft Entra admin center https://entra.microsoft.com/.
2. Expand Entra ID \> Roles & admins and select All roles.
3. For each user or group role assignment that is out of compliance:
• Click on the role to open it in PIM.
• Select the Active assignments tab.
• Under action click Update or Remove.
• If Update is selected, set the Assignment type to Eligible
and click Save.
• If Remove is selected, the assignment will be removed and the
principal will no longer hold the role.
4. For each privileged role with a non-compliant service principal active assignment:
• Open the Active assignments tab.
• Click Update to modify the service principal assignment.
• Uncheck Permanently assigned and set an appropriate end time to
create a time-bound assignment based on business needs.
• Click Save to apply the changes.
5. Repeat for any other privileged role assignments that are out of compliance.
Note: CIS Safeguard 6.8, Define and Maintain Role-Based Access Control,
recommends reviewing access on a recurring schedule, at least annually and more
frequently as needed. This practice is strongly encouraged for service principals when
defining time-bound assignments.

## 5.3.2 Ensure 'Access reviews' for guest users are configured (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Entra admin center https://entra.microsoft.com/
2. Expand ID Governance and select Access reviews
3. Click New access review.
4. In the Resource review box click Select.
5. In Review Type set the following:
• Select what to review choose Teams + Groups.
• Review Scope to All Microsoft 365 groups with guest
users.
• Scope to Guest users only then click Next: Reviews.
6. In Reviews set the following:
• Select reviewers to Group members or Selected users and
groups, ensuring that at least one reviewer is assigned and that the guest
is not performing a self-review.
• Duration (in days) to 14 days or less.
• Review recurrence to Monthly or more frequent.
• Start date for the review, ensuring the review becomes active before
the next audit date.
• End to Never, then click Next: Settings.
7. In Settings set the following:
• Auto apply results to resource is checked.
• If reviewers don't respond to Remove access
• Justification required is checked.
• E-mail notifications is checked.
• Reminders is checked.
• Click Next: Review + Create
8. Click Create.
To remediate using the Microsoft Graph API:
To create a new access review, execute a POST request to the following relative URI.
To update an existing review, execute a PATCH request to the same URI appended with
the review's id:

```text
v1.0/identityGovernance/accessReviews/definitions
```

The request body must include properties that satisfy the audit criteria above. The
Graph API documentation provides complete sample request bodies in multiple
languages including HTTP, PowerShell, and Python. See Reference 3 for details.

## 5.3.3 Ensure 'Access reviews' for privileged roles are configured (Automated)

Level: L1

Note: An access review is created for each role selected after completing the process.
To remediate using the UI:
1. Navigate to Microsoft Entra admin center https://entra.microsoft.com/
2. Expand ID Governance \> Privileged Identity Management.
3. Select Microsoft Entra Roles under Manage.
4. Select Access reviews and click New.
• Provide a name and description.
• Set Frequency to Monthly or more frequently.
• Set Duration (in days) to at most 14.
• Set End to Never.
• Set Users scope to All users and groups.
• In Role select the directory roles outlined in the Additional Information
section.
• Set Assignment type to All active and eligible
assignments.
• Set Reviewers to member(s) responsible for this type of review, other
than self.
5. In Upon completion settings set the following:
• Auto apply results to resource to Enable.
• If reviewers don't respond to No change.
6. In Advanced settings set the following:
• Require reason on approval to Enable
• Mail notifications to Enable
• Reminders to Enable
7. Click Start to save and begin the review series.
Warning: Care should be taken when configuring the If reviewers don't
respond setting for Global Administrator reviews, if misconfigured break-glass
accounts could automatically have roles revoked. Additionally, reviewers should be
educated on the purpose of break-glass accounts to prevent accidental manual removal
of roles.
To remediate using the Microsoft Graph API:
To create a new access review, execute a POST request to the following relative URI.
To update an existing review, execute a PATCH request to the same URI appended with
the review's id:

```text
v1.0/identityGovernance/accessReviews/definitions
```

The request body must include properties that satisfy the audit criteria above. The
Graph API documentation provides complete sample request bodies in multiple
languages including HTTP, PowerShell, and Python. See Reference 3 for details

## 5.3.4 Ensure approval is required for Global Administrator role activation (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Entra admin center https://entra.microsoft.com/.
2. Expand ID Governance \> Privileged Identity Management.
3. Under Manage select Microsoft Entra Roles.
4. Under Manage select Roles.
5. Select Global Administrator in the list.
6. Select Role settings and click Edit.
7. Check the Require approval to activate box.
8. Add at least one approver.
9. Click Update.

## 5.3.5 Ensure approval is required for Privileged Role Administrator activation (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Entra admin center https://entra.microsoft.com/.
2. Expand ID Governance \> Privileged Identity Management.
3. Under Manage select Microsoft Entra Roles.
4. Under Manage select Roles.
5. Select Privileged Role Administrator in the list.
6. Select Role settings and click Edit.
7. Check the Require approval to activate box.
8. Add at least one approver.
9. Click Update.

## 6.1.1 Ensure 'AuditDisabled' organizationally is set to 'False' (Automated)

Level: L1

To remediate using PowerShell:
1. Connect to Exchange Online using Connect-ExchangeOnline.
2. Run the following PowerShell command:

```text
Set-OrganizationConfig -AuditDisabled $false
```

## 6.1.2 Ensure mailbox audit actions are configured (Automated)

Level: L1

To remediate using PowerShell:
Note: This script expects the Audit Procedure script above to have already been run in
the same PowerShell session, as it reuses the $Results variable it produces to target
only the mailboxes identified as non-compliant.
1. Connect to Exchange Online using Connect-ExchangeOnline.
2. Run the Audit Procedure script above in the same session, if it has not already
been run.
3. Run the following PowerShell script to remediate every non-compliant
UserMailbox identified by the audit:

```text
# This script expects the Audit Procedure script to have already been run in this PowerShell
# session. It reuses the $Results variable produced by that script.
$NonCompliant = $Results | Where-Object { $_.IsCISCompliant -eq $false }
foreach ($result in $NonCompliant) {
    $NewAuditAdmin = $result.AuditAdmin + $result.AdminMissing
    $NewAuditDelegate = $result.AuditDelegate + $result.DelegateMissing
    $NewAuditOwner = $result.AuditOwner + $result.OwnerMissing
    Set-Mailbox -Identity $result.UPN -AuditEnabled $true `
        -AuditAdmin $NewAuditAdmin -AuditDelegate $NewAuditDelegate `
        -AuditOwner $NewAuditOwner
}
```

4. The script will enable AuditEnabled and add only the missing prescribed audit
actions for each sign-in type (Owner, Delegate, Admin) to each Non-Compliant
UserMailbox, leaving any existing custom audit actions on those mailboxes
untouched.

## 6.1.3 Ensure 'AuditBypassEnabled' is not enabled on mailboxes (Automated)

Level: L1

To remediate using PowerShell:
1. Connect to Exchange Online using Connect-ExchangeOnline.
2. The following example PowerShell script will disable AuditBypass for all
mailboxes which currently have it enabled:

```text
# Get mailboxes with AuditBypassEnabled set to $true
$MBXAudit = Get-MailboxAuditBypassAssociation -ResultSize unlimited | Where-Object { $_.AuditBypassEnabled -eq $true }
foreach ($mailbox in $MBXAudit) {
    $mailboxName = $mailbox.Name
    Set-MailboxAuditBypassAssociation -Identity $mailboxName -AuditBypassEnabled $false
    Write-Host "Audit Bypass disabled for mailbox Identity: $mailboxName" -ForegroundColor Green
}
```

## 6.2.1 Ensure all forms of mail forwarding are blocked and/or disabled (Automated)

Level: L1

Note: Remediation is a two step procedure as follows:
STEP 1: Transport rules
To remediate using the UI:
1. Select Exchange to open the Exchange admin center.
2. Select Mail Flow then Rules.
3. For each rule that redirects email to external domains, select the rule and click
the 'Delete' icon.
To remediate using PowerShell:
1. Connect to Exchange Online using Connect-ExchangeOnline.
2. Run the following PowerShell command:

```text
Remove-TransportRule {RuleName}
```

STEP 2: Anti-spam outbound policy
To remediate using the UI:
1. Navigate to Microsoft 365 Defender https://security.microsoft.com/
2. Expand E-mail & collaboration then select Policies & rules.
3. Select Threat policies \> Anti-spam.
4. Select Anti-spam outbound policy (default)
5. Click Edit protection settings
6. Set Automatic forwarding rules dropdown to Off - Forwarding is
disabled and click Save
7. Repeat steps 4-6 for any additional higher priority, custom policies.
To remediate using PowerShell:
1. Connect to Exchange Online using Connect-ExchangeOnline.
2. Run the following PowerShell command:

```text
Set-HostedOutboundSpamFilterPolicy -Identity {policyName} -AutoForwardingMode Off
```

3. To remove AutoForwarding from all outbound policies you can also run:

```text
Get-HostedOutboundSpamFilterPolicy | Set-HostedOutboundSpamFilterPolicy -AutoForwardingMode Off
```

## 6.2.2 Ensure mail transport rules do not whitelist specific domains (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Exchange admin center https://admin.exchange.microsoft.com
2. Click to expand Mail Flow and then select Rules.
3. For each rule that sets the spam confidence level to -1 for a specific domain,
select the rule and click Delete.
To remediate using PowerShell:
1. Connect to Exchange online using Connect-ExchangeOnline.
2. To remove a specific non-compliant rule:

```text
Remove-TransportRule -Identity "RuleName"
```

Note: If the rule serves a legitimate purpose beyond domain whitelisting, consider
modifying it to remove the SenderDomainIs condition or the SetSCL -1 action rather
than deleting it entirely.

## 6.2.3 Ensure email from external senders is identified (Automated)

Level: L1

To remediate using PowerShell:
1. Connect to Exchange online using Connect-ExchangeOnline.
2. Run the following PowerShell command:

```text
Set-ExternalInOutlook -Enabled $true
```

## 6.3.1 Ensure users installing Outlook add-ins is not allowed (Automated)

Level: L2

To remediate using the UI:
1. Navigate to Exchange admin center https://admin.exchange.microsoft.com.
2. Click to expand Roles and select User roles.
3. Select Default Role Assignment Policy.
4. In the properties pane on the right click on Manage permissions.
5. Under Other roles uncheck any non-compliant roles: My Custom Apps, My
Marketplace Apps, and My ReadWriteMailbox Apps.
6. Click Save changes.
To remediate using PowerShell:
1. Connect to Exchange Online using Connect-ExchangeOnline.
2. Run the following script:

```text
$TargetRoles = @(
    "My Custom Apps", "My Marketplace Apps", "My ReadWriteMailbox Apps"
)
$DefaultPolicy = Get-RoleAssignmentPolicy |
    Where-Object { $_.IsDefault -eq $true }
$Assignments = Get-ManagementRoleAssignment -RoleAssignee $DefaultPolicy.Identity |
    Where-Object { $_.Role -in $TargetRoles }
foreach ($Assignment in $Assignments) {
    Remove-ManagementRoleAssignment -Identity $Assignment.Identity -Confirm:$false
}
```

## 6.3.2 Ensure the ability to add personal email accounts and calendars is disabled (Automated)

Level: L1

To remediate using PowerShell:
1. Connect to Exchange Online using Connect-ExchangeOnline.
2. Run the following:

```text
$DefaultPolicy = Get-OwaMailboxPolicy | Where-Object { $_.IsDefault }
Set-OwaMailboxPolicy -Identity $DefaultPolicy.Identity -PersonalAccountsEnabled $false -PersonalAccountCalendarsEnabled $false
```

## 6.5.1 Ensure modern authentication for Exchange Online is enabled (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft 365 admin center https://admin.microsoft.com.
2. Expand Settings and select Org Settings.
3. Select Modern authentication.
4. Check Turn on modern authentication for Outlook 2013 for
Windows and later (recommended) to enable modern authentication.
To remediate using PowerShell:
1. Run the Microsoft Exchange Online PowerShell Module.
2. Connect to Exchange Online using Connect-ExchangeOnline.
3. Run the following PowerShell command:

```text
Set-OrganizationConfig -OAuth2ClientProfileEnabled $True
```

## 6.5.2 Ensure MailTips are enabled for end users (Automated)

Level: L1

To remediate using PowerShell:
1. Connect to Exchange Online using Connect-ExchangeOnline.
2. Run the following PowerShell command:

```text
$TipsParams = @{
    MailTipsAllTipsEnabled                 = $true
    MailTipsExternalRecipientsTipsEnabled  = $true
    MailTipsGroupMetricsEnabled            = $true
    MailTipsLargeAudienceThreshold         = '25'
}
Set-OrganizationConfig @TipsParams
```

## 6.5.3 Ensure additional storage providers are restricted in Outlook on the web (Automated)

Level: L2

To remediate using PowerShell:
1. Connect to Exchange Online using Connect-ExchangeOnline.
2. Run the following PowerShell command:

```text
Set-OwaMailboxPolicy -Identity OwaMailboxPolicy-Default -AdditionalStorageProvidersAvailable $false
```

## 6.5.4 Ensure SMTP AUTH is disabled (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Exchange admin center https://admin.exchange.microsoft.com.
2. Expand Settings and select Mail flow.
3. Check Turn off SMTP AUTH protocol for your organization to
disable the protocol.
To remediate using PowerShell:
1. Connect to Exchange Online using Connect-ExchangeOnline.
2. Run the following PowerShell command:

```text
Set-TransportConfig -SmtpClientAuthenticationDisabled $true
```

## 6.5.5 Ensure Direct Send submissions are rejected (Automated)

Level: L2

To remediate using PowerShell:
1. Connect to Exchange Online using Connect-ExchangeOnline.
2. Run the following PowerShell command:

```text
Set-OrganizationConfig -RejectDirectSend $true
```

## 7.2.1 Ensure modern authentication for SharePoint applications is required (Automated)

Level: L1

To remediate using the UI:
1. Navigate to SharePoint admin center
https://admin.microsoft.com/sharepoint.
2. Expand Policies and select Access control.
3. Select Apps that don't use modern authentication.
4. Select the radio button for Block access.
5. Click Save.
To remediate using PowerShell:
1. Connect to SharePoint Online using Connect-SPOService -Url
https://tenant-admin.sharepoint.com replacing tenant with your value.
2. Run the following SharePoint Online PowerShell command:

```text
Set-SPOTenant -LegacyAuthProtocolsEnabled $false
```

## 7.2.2 Ensure external content sharing is restricted (Automated)

Level: L1

To remediate using the UI:
1. Navigate to SharePoint admin center
https://admin.microsoft.com/sharepoint
2. Expand Policies \> Sharing.
3. Locate the External sharing section.
4. Under SharePoint, move the slider bar to New and existing guests or a
less permissive level.
• OneDrive will also be moved to the same level and can never be more
permissive than SharePoint.
To remediate using PowerShell:
1. Connect to SharePoint Online service using Connect-SPOService.
2. Run the following cmdlet to establish the minimum recommended state:

```text
Set-SPOTenant -SharingCapability ExternalUserSharingOnly
```

Note: Other acceptable values for this parameter that are more restrictive include:
Disabled and ExistingExternalUserSharingOnly.

## 7.2.3 Ensure OneDrive content sharing is restricted (Automated)

Level: L2

To remediate using the UI:
1. Navigate to SharePoint admin center
https://admin.microsoft.com/sharepoint
2. Expand Policies \> Sharing.
3. Locate the External sharing section.
4. Under OneDrive, set the slider bar to Only people in your organization.
To remediate using PowerShell:
1. Connect to SharePoint Online service using Connect-SPOService.
2. Run the following cmdlet:

```text
Set-SPOTenant -OneDriveSharingCapability Disabled
```

Alternative remediation method using PowerShell:
1. Connect to SharePoint Online.
2. Run one of the following:

```text
# Replace [tenant] with your tenant id
Set-SPOSite -Identity https://[tenant]-my.sharepoint.com/ -SharingCapability Disabled
# Or run this to filter to the specific site without supplying the tenant name. $OneDriveSite = Get-SPOSite -Filter { Url -like "*-my.sharepoint.com/" }
Set-SPOSite -Identity $OneDriveSite -SharingCapability Disabled
```

## 7.2.4 Ensure that SharePoint guest users cannot share items they don't own (Automated)

Level: L2

To remediate using the UI:
1. Navigate to SharePoint admin center
https://admin.microsoft.com/sharepoint
2. Expand Policies \> Sharing.
3. Expand More external sharing settings, uncheck Allow guests to
share items they don't own.
4. Click Save.
To remediate using PowerShell:
1. Connect to SharePoint Online service using Connect-SPOService.
2. Run the following SharePoint Online PowerShell command:

```text
Set-SPOTenant -PreventExternalUsersFromResharing $True
```

## 7.2.5 Ensure SharePoint external sharing is restricted (Automated)

Level: L2

To remediate using the UI:
1. Navigate to SharePoint admin center
https://admin.microsoft.com/sharepoint.
2. Expand Policies \> Sharing.
3. Expand More external sharing settings and check Limit external
sharing by domain.
4. Select Add domains, choose Allow only specific domains, enter the list
of approved domain names, and select Done.
5. Click Save at the bottom of the page.
To remediate using PowerShell:
1. Connect to SharePoint Online using Connect-SPOService.
2. Run the following PowerShell command:

```text
Set-SPOTenant -SharingDomainRestrictionMode AllowList -SharingAllowedDomainList "domain1.com domain2.com"
```

## 7.2.6 Ensure link sharing is restricted in SharePoint and OneDrive (Automated)

Level: L1

To remediate using the UI:
1. Navigate to SharePoint admin center
https://admin.microsoft.com/sharepoint
2. Expand Policies \> Sharing.
3. Scroll to File and folder links.
4. Set Choose the type of link that's selected by default when
users share files and folders in SharePoint and OneDrive to
Specific people (only the people the user specifies) or Only
people in your organization.
To remediate using PowerShell:
1. Connect to SharePoint Online using Connect-SPOService.
2. Run one of the following PowerShell commands depending on the desired
compliant state:
To set the default sharing link to specific people:

```text
Set-SPOTenant -DefaultSharingLinkType Direct
```

To set the default sharing link to people in the organization:

```text
Set-SPOTenant -DefaultSharingLinkType Internal
```

## 7.2.7 Ensure external sharing is restricted by security group (Automated)

Level: L2

To remediate using the UI:
1. Navigate to SharePoint admin center
https://admin.microsoft.com/sharepoint
2. Expand Policies \> Sharing.
3. Scroll to and expand More external sharing settings.
4. Set the following:
• Check Allow only users in specific security groups to
share externally
• Click Manage security groups, then add at least one security group
authorized for external sharing.
To remediate using PowerShell:
1. Connect to SharePoint Online using Connect-SPOService.
2. Run the following command, replacing \<GroupObjectId\> with the GUID of the
security group to be authorized for external sharing:

```text
Set-SPOTenant -WhoCanShareAuthenticatedGuestAllowList "<GroupObjectId>"
```

Note: To authorize multiple security groups, provide a comma-delimited list of Object
IDs: "\<GroupObjectId1\>","\<GroupObjectId2\>".
Note: Users in the designated security groups must also be permitted to invite guests in
Microsoft Entra. Verify this at Identity \> External Identities \> External
collaboration settings.

## 7.2.8 Ensure guest access to a site or OneDrive will expire automatically (Automated)

Level: L1

To remediate using the UI:
1. Navigate to SharePoint admin center
https://admin.microsoft.com/sharepoint
2. Expand Policies \> Sharing.
3. Scroll to and expand More external sharing settings.
4. Set Guest access to a site or OneDrive will expire
automatically after this many days to 30
To remediate using PowerShell:
1. Connect to SharePoint Online service using Connect-SPOService.
2. Run the following cmdlet:

```text
Set-SPOTenant -ExternalUserExpireInDays 30 -ExternalUserExpirationRequired $True
```

## 7.2.9 Ensure reauthentication with verification code is restricted (Automated)

Level: L1

To remediate using the UI:
1. Navigate to SharePoint admin center
https://admin.microsoft.com/sharepoint
2. Expand Policies \> Sharing.
3. Scroll to and expand More external sharing settings.
4. Set People who use a verification code must reauthenticate
after this many days to 15 or less.
To remediate using PowerShell:
1. Connect to SharePoint Online service using Connect-SPOService.
2. Run the following cmdlet:

```text
Set-SPOTenant -EmailAttestationRequired $true -EmailAttestationReAuthDays 15
```

## 7.2.10 Ensure the SharePoint default sharing link permission is set (Automated)

Level: L1

To remediate using the UI:
1. Navigate to SharePoint admin center
https://admin.microsoft.com/sharepoint
2. Expand Policies \> Sharing.
3. Scroll to File and folder links.
4. Set Choose the permission that's selected by default for
sharing links to View.
To remediate using PowerShell:
1. Connect to SharePoint Online service using Connect-SPOService.
2. Run the following cmdlet:

```text
Set-SPOTenant -DefaultLinkPermission View
```

## 7.3.1 Ensure Office 365 SharePoint infected files are disallowed for download (Automated)

Level: L2

To remediate using PowerShell:
1. Connect to SharePoint Online using Connect-SPOService -Url
https://tenant-admin.sharepoint.com, replacing "tenant" with the
appropriate value.
2. Run the following PowerShell command to set the recommended value:

```text
Set-SPOTenant -DisallowInfectedFileDownload $true
```

Note: The Global Reader role cannot access SharePoint using PowerShell according to
Microsoft. See the reference section for more information.

## 8.1.1 Ensure external file sharing in Teams is enabled for only approved cloud storage services (Automated)

Level: L2

To remediate using the UI:
1. Navigate to Microsoft Teams admin center
https://admin.teams.microsoft.com.
2. Select Settings & policies \> Global (Org-wide default)
settings.
3. Click Teams to open the Teams settings section.
4. Under files set storages providers to Off unless they have first been authorized
by the organization.
To remediate using PowerShell:
1. Connect to Teams PowerShell using Connect-MicrosoftTeams
2. Run the following PowerShell command to disable external providers that are not
authorized. (the example disables Citrix Files, DropBox, Box, Google Drive and
Egnyte)

```text
$Params = @{
    Identity = 'Global'
    AllowGoogleDrive = $false
    AllowShareFile = $false
    AllowBox = $false
    AllowDropBox = $false
    AllowEgnyte = $false
}
Set-CsTeamsClientConfiguration @Params
```

## 8.1.2 Ensure email into Teams channels is restricted (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Teams admin center
https://admin.teams.microsoft.com.
2. Select Settings & policies \> Global (Org-wide default)
settings.
3. Click Teams to open the Teams settings section.
4. Under Email integration do one of the following:
• Set Users can send emails to a channel email address to
Off.
• Set Users can send emails to a channel email address to
On, and enter one or more approved domains in Accept channel
email from these SMTP domains.
5. Click Save.
To remediate using PowerShell:
1. Connect to Teams PowerShell using Connect-MicrosoftTeams.
2. Run one of the following PowerShell commands depending on the desired
compliant state:
To disable email into channels:

```text
Set-CsTeamsClientConfiguration -Identity Global -AllowEmailIntoChannel $false
```

Note: Limit the allowlist to known, trusted senders that have a business need to post to
channels, such as an alert provider or a trusted supplier. Avoid public email domains,
which allow anyone with an account on that service to email channels.
To restrict email into channels to approved domains, replacing the example domains
with a semicolon-separated list of approved domains:

```text
$params = @{
    Identity              = 'Global'
    AllowEmailIntoChannel = $true
    RestrictedSenderList  = 'contoso.com;fabrikam.com'
}
Set-CsTeamsClientConfiguration @params
```

Note: RestrictedSenderList replaces the existing list. Record the current value
before running the command, and include any domains that should remain.

## 8.2.1 Ensure external domains are restricted in the Teams admin center (Automated)

Level: L2

Note: Configuring this setting at the organization level in Organization settings to
either Off, Block all external domains or Allow only specific external
domains is also a compliant remediation for this control.
To remediate using the UI:
1. Navigate to Microsoft Teams admin center
https://admin.teams.microsoft.com/.
2. Expand External collaboration and select External access.
3. Open the Policies tab.
4. Click on the Global (Org-wide default) settings policy.
5. Set Manage external domains for this policy to Off.
6. Click Save.
To remediate using PowerShell:
1. Connect to Teams PowerShell using Connect-MicrosoftTeams
2. Run the following command to configure the Global (Org-wide default)
policy.

```text
Set-CsExternalAccessPolicy -Identity Global -EnableFederationAccess $false
```

## 8.2.2 Ensure communication with unmanaged Teams users is disabled (Automated)

Level: L1

Note: Configuring this setting at the organization level in Organization settings to
Off is also a compliant remediation for this control.
To remediate using the UI:
1. Navigate to Microsoft Teams admin center
https://admin.teams.microsoft.com/.
2. Expand External collaboration and select External access.
3. Open the Policies tab.
4. Click on the Global (Org-wide default) settings policy.
5. Set People in my org can chat and have meetings with external
users who have unmanaged Microsoft accounts to Off.
6. Click Save.
To remediate using PowerShell:
1. Connect to Teams PowerShell using Connect-MicrosoftTeams
2. Run the following command:

```text
Set-CsExternalAccessPolicy -Identity Global -EnableTeamsConsumerAccess $false
```

## 8.2.3 Ensure external Teams users cannot initiate conversations (Automated)

Level: L1

Note: Configuring this setting at the organization level in Organization settings to
Off is also a compliant remediation for this control.
To remediate using the UI:
1. Navigate to Microsoft Teams admin center
https://admin.teams.microsoft.com/.
2. Expand External collaboration and select External access.
3. Open the Policies tab.
4. Click on the Global (Org-wide default) settings policy.
5. Locate the parent setting People in my org can chat and have meetings with
external users who have unmanaged Microsoft accounts.
6. Uncheck People in my org can join external meetings and
receive new chats from users who have unmanaged Microsoft
accounts.
7. Click Save.
To remediate using PowerShell:
1. Connect to Teams PowerShell using Connect-MicrosoftTeams
2. Run the following command:

```text
Set-CsExternalAccessPolicy -Identity Global -EnableTeamsConsumerInbound $false
```

## 8.2.4 Ensure the organization cannot communicate with accounts in trial Teams tenants (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Teams admin center
https://admin.teams.microsoft.com/.
2. Expand External collaboration and select External access.
3. Select the Organization settings tab.
4. Set People in my organization can communicate with accounts
in trial Teams tenant to Off.
To remediate using PowerShell:
1. Connect to Teams PowerShell using Connect-MicrosoftTeams
2. Run the following command:

```text
Set-CsTenantFederationConfiguration -ExternalAccessWithTrialTenants "Blocked"
```

## 8.4.1 Ensure app permission policies are configured (Manual)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Teams admin center
https://admin.teams.microsoft.com.
2. Expand Teams apps and select Manage apps.
3. In the upper right click Actions \> Org-wide app settings.
4. For Third-party apps set it to Third-party apps not available.
5. For Custom apps set Let users install and use available apps
by default to Off.
6. For Custom apps set Let users interact with custom apps in
preview to Off.

## 8.5.1 Ensure anonymous users can't join a meeting (Automated)

Level: L2

To remediate using the UI:
1. Navigate to Microsoft Teams admin center
https://admin.teams.microsoft.com.
2. Click Settings & policies and select the Global (Org-wide default)
settings tab.
3. Select Meetings to open the meeting settings section.
4. Under meeting join & lobby set Anonymous users can join a meeting
unverified to Off.
To remediate using PowerShell:
1. Connect to Teams PowerShell using Connect-MicrosoftTeams
2. Run the following command to set the recommended state:

```text
Set-CsTeamsMeetingPolicy -Identity Global -AllowAnonymousUsersToJoinMeeting $false
```

## 8.5.2 Ensure anonymous users and dial-in callers can't start a meeting (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Teams admin center
https://admin.teams.microsoft.com.
2. Click Settings & policies and select the Global (Org-wide default)
settings tab.
3. Select Meetings to open the meeting settings section.
4. Under meeting join & lobby set Anonymous users and dial-in callers
can start a meeting to Off.
To remediate using PowerShell:
1. Connect to Teams PowerShell using Connect-MicrosoftTeams.
2. Run the following command to set the recommended state:

```text
Set-CsTeamsMeetingPolicy -Identity Global -AllowAnonymousUsersToStartMeeting $false
```

## 8.5.3 Ensure only people in my org can bypass the lobby (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Teams admin center
https://admin.teams.microsoft.com.
2. Click Settings & policies and select the Global (Org-wide default)
settings tab.
3. Select Meetings to open the meeting settings section.
4. Under meeting join & lobby set Who can bypass the lobby to one of the
following:
• People who were invited
• People in my org
• Only organizers and co-organizers
To remediate using PowerShell:
1. Connect to Teams PowerShell using Connect-MicrosoftTeams.
2. Run one of the following PowerShell commands depending on the desired
compliant state:
To set to People who were invited:

```text
Set-CsTeamsMeetingPolicy -Identity Global -AutoAdmittedUsers "InvitedUsers"
```

To set to People in my org:

```text
Set-CsTeamsMeetingPolicy -Identity Global -AutoAdmittedUsers "EveryoneInCompanyExcludingGuests"
```

To set to Only organizers and co-organizers:

```text
Set-CsTeamsMeetingPolicy -Identity Global -AutoAdmittedUsers "OrganizerOnly"
```

## 8.5.4 Ensure users dialing in can't bypass the lobby (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Teams admin center
https://admin.teams.microsoft.com.
2. Click Settings & policies and select the Global (Org-wide default)
settings tab.
3. Select Meetings to open the meeting settings section.
4. Under meeting join & lobby set People dialing in can bypass the
lobby to Off.
To remediate using PowerShell:
1. Connect to Teams PowerShell using Connect-MicrosoftTeams.
2. Run the following command to set the recommended state:

```text
Set-CsTeamsMeetingPolicy -Identity Global -AllowPSTNUsersToBypassLobby $false
```

## 8.5.5 Ensure meeting chat does not allow anonymous users (Automated)

Level: L2

To remediate using the UI:
1. Navigate to Microsoft Teams admin center
https://admin.teams.microsoft.com.
2. Click Settings & policies and select the Global (Org-wide default)
settings tab.
3. Select Meetings to open the meeting settings section.
4. Under meeting engagement set Meeting chat to On for everyone but
anonymous users.
To remediate using PowerShell:
1. Connect to Teams PowerShell using Connect-MicrosoftTeams.
2. Run the following command to set the minimum recommended state:

```text
Set-CsTeamsMeetingPolicy -Identity Global -MeetingChatEnabledType "EnabledExceptAnonymous"
```

Note: The audit section outlines additional compliant states which are more restrictive
than the recommended state.

## 8.5.6 Ensure only organizers and co-organizers can present (Automated)

Level: L2

To remediate using the UI:
1. Navigate to Microsoft Teams admin center
https://admin.teams.microsoft.com.
2. Click Settings & policies and select the Global (Org-wide default)
settings tab.
3. Select Meetings to open the meeting settings section.
4. Under content sharing set Who can present to Only organizers and
co-organizers.
To remediate using PowerShell:
1. Connect to Teams PowerShell using Connect-MicrosoftTeams.
2. Run the following command to set the recommended state:

```text
Set-CsTeamsMeetingPolicy -Identity Global -DesignatedPresenterRoleMode "OrganizerOnlyUserOverride"
```

## 8.5.7 Ensure external participants can't give or request control (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Teams admin center
https://admin.teams.microsoft.com.
2. Click Settings & policies and select the Global (Org-wide default)
settings tab.
3. Select Meetings to open the meeting settings section.
4. Under content sharing set External participants can give or
request control to Off.
To remediate using PowerShell:
1. Connect to Teams PowerShell using Connect-MicrosoftTeams.
2. Run the following command to set the recommended state:

```text
Set-CsTeamsMeetingPolicy -Identity Global -AllowExternalParticipantGiveRequestControl $false
```

## 8.5.8 Ensure external meeting chat is off (Automated)

Level: L2

To remediate using the UI:
1. Navigate to Microsoft Teams admin center
https://admin.teams.microsoft.com.
2. Click Settings & policies and select the Global (Org-wide default)
settings tab..
3. Select Meetings to open the meeting settings section.
4. Under meeting engagement set External meeting chat to Off.
To remediate using PowerShell:
1. Connect to Teams PowerShell using Connect-MicrosoftTeams.
2. Run the following command to set the recommended state:

```text
Set-CsTeamsMeetingPolicy -Identity Global -AllowExternalNonTrustedMeetingChat $false
```

## 8.5.9 Ensure meeting recording is off by default (Automated)

Level: L2

To remediate using the UI:
1. Navigate to Microsoft Teams admin center
https://admin.teams.microsoft.com.
2. Click Settings & policies and select the Global (Org-wide default)
settings tab.
3. Select Meetings to open the meeting settings section.
4. Under Recording & transcription set Meeting recording to Off.
To remediate using PowerShell:
1. Connect to Teams PowerShell using Connect-MicrosoftTeams.
2. Run the following command to set the recommended state:

```text
Set-CsTeamsMeetingPolicy -Identity Global -AllowCloudRecording $false
```

## 8.6.1 Ensure users can report security concerns in Teams (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Teams admin center
https://admin.teams.microsoft.com.
2. Click Settings & policies and select the Global (Org-wide default)
settings tab.
3. Select Messaging to open the messaging settings section.
4. Set Report a security concern to On.
5. Next, navigate to Microsoft Defender https://security.microsoft.com.
6. Expand Setup & configuration \> Settings and select Email &
collaboration.
7. Select Teams user reported settings.
8. Under Microsoft Teams check the box for Monitor reported items in
Microsoft Teams.
9. Under Reported item destinations set Send the reported items
to to My reporting mailbox only and select the organization's monitored
reporting mailbox.
10. Click Save.
To remediate using PowerShell:
1. Connect to Teams PowerShell using Connect-MicrosoftTeams.
2. Connect to Exchange Online PowerShell using Connect-ExchangeOnline.
3. Run the following cmdlet:

```text
Set-CsTeamsMessagingPolicy -Identity Global -AllowSecurityEndUserReporting $true
```

4. To configure the Teams reported item destination, edit and run this script:

```text
$usersub = "userreportedmessages@fabrikam.com" # Change this.
$params = @{
 Identity = "DefaultReportSubmissionPolicy"
 ReportChatMessageEnabled = $false
 ReportChatMessageToCustomizedAddressEnabled = $true
 ReportChatMessageAddresses = $usersub
}
Set-ReportSubmissionPolicy @params
```

Note: The report submission policy is created the first time anyone opens the user
reported settings in the Defender portal. If Get-ReportSubmissionPolicy returns
nothing, use the UI method or open the settings page once before running the script.

## 9.1.1 Ensure guest user access is restricted (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Fabric https://app.powerbi.com/admin-portal
2. Select Tenant settings.
3. Scroll to Export and Sharing settings.
4. Set Guest users can access Microsoft Fabric to one of these states:
• Disabled
• Enabled with Specific security groups selected and defined.
Important: If the organization doesn't actively use this feature it is recommended to
keep it Disabled.

## 9.1.2 Ensure external user invitations are restricted (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Fabric https://app.powerbi.com/admin-portal
2. Select Tenant settings.
3. Scroll to Export and Sharing settings.
4. Set Users can invite guest users to collaborate through item
sharing and permissions to one of these states:
• Disabled
• Enabled with Specific security groups selected and defined.
Important: If the organization doesn't actively use this feature it is recommended to
keep it Disabled.

## 9.1.3 Ensure guest access to content is restricted (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Fabric https://app.powerbi.com/admin-portal
2. Select Tenant settings.
3. Scroll to Export and Sharing settings.
4. Set Guest users can browse and access Fabric content to one of
these states:
• Disabled
• Enabled with Specific security groups selected and defined.
Important: If the organization doesn't actively use this feature it is recommended to
keep it Disabled.

## 9.1.4 Ensure 'Publish to web' is restricted (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Fabric https://app.powerbi.com/admin-portal
2. Select Tenant settings.
3. Scroll to Export and Sharing settings.
4. Set Publish to web to one of these states:
• Disabled
• Enabled with Choose how embed codes work set to Only allow
existing codes AND Specific security groups selected and
defined
Important: If the organization doesn't actively use this feature it is recommended to
keep it Disabled.

## 9.1.5 Ensure 'Interact with and share R and Python' visuals is 'Disabled' (Automated)

Level: L2

To remediate using the UI:
1. Navigate to Microsoft Fabric https://app.powerbi.com/admin-portal
2. Select Tenant settings.
3. Scroll to R and Python visuals settings.
4. Set Interact with and share R and Python visuals to Disabled

## 9.1.6 Ensure 'Allow users to apply sensitivity labels for content' is 'Enabled' (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Fabric https://app.powerbi.com/admin-portal
2. Select Tenant settings.
3. Scroll to Information protection.
4. Set Allow users to apply sensitivity labels for content to one
of these states:
• Enabled
• Enabled with Specific security groups selected and defined.

## 9.1.7 Ensure shareable links are restricted (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Fabric https://app.powerbi.com/admin-portal
2. Select Tenant settings.
3. Scroll to Export and Sharing settings.
4. Set Allow shareable links to grant access to everyone in your
organization to one of these states:
• Disabled
• Enabled with Specific security groups selected and defined.
Important: If the organization doesn't actively use this feature it is recommended to
keep it Disabled.

## 9.1.8 Ensure enabling of external data sharing is restricted (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Fabric https://app.powerbi.com/admin-portal
2. Select Tenant settings.
3. Scroll to Export and Sharing settings.
4. Set Allow specific users to turn on external data sharing to
one of these states:
• Disabled
• Enabled with Specific security groups selected and defined.
Important: If the organization doesn't actively use this feature it is recommended to
keep it Disabled.

## 9.1.9 Ensure 'Block ResourceKey Authentication' is 'Enabled' (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Fabric https://app.powerbi.com/admin-portal
2. Select Tenant settings.
3. Scroll to Developer settings.
4. Set Block ResourceKey Authentication to Enabled

## 9.1.10 Ensure access to APIs by service principals is restricted (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Fabric https://app.powerbi.com/admin-portal
2. Select Tenant settings.
3. Scroll to Developer settings.
4. Set Service principals can call Fabric public APIs to one of the
following:
• Disabled
• Enabled with Specific security groups selected and defined.
Important: If the organization doesn't actively use this feature it is recommended to
keep it Disabled.

## 9.1.11 Ensure service principals cannot create and use profiles (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Fabric https://app.powerbi.com/admin-portal
2. Select Tenant settings.
3. Scroll to Developer settings.
4. Set Allow service principals to create and use profiles to one
of the following:
• Disabled
• Enabled with Specific security groups selected and defined.
Important: If the organization doesn't actively use this feature it is recommended to
keep it Disabled.

## 9.1.12 Ensure service principals ability to create workspaces, connections and deployment pipelines is restricted (Automated)

Level: L1

To remediate using the UI:
1. Navigate to Microsoft Fabric https://app.powerbi.com/admin-portal
2. Select Tenant settings.
3. Scroll to Developer settings.
4. Set Service principals can create workspaces, connections,
and deployment pipelines to one of the following:
• Disabled
• Enabled with Specific security groups selected and defined.
Important: If the organization doesn't actively use this feature it is recommended to
keep it Disabled.
