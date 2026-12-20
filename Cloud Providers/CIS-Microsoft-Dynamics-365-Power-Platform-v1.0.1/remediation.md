# Remediation steps - CIS Microsoft Dynamics 365 Power Platform Benchmark v1.0.1

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Ensure 'User access to environments is controlled with Security Groups' (Manual)

Level: L1

Ensure that user access to environments is controlled with security groups.
In the Power Platform Admin Center:
1. Log in to https://admin.powerplatform.microsoft.com and select the
appropriate environment.
2. Select Edit on the Details pane of the environment.
3. Select the pencil icon under Security group.
4. Select the appropriate security group.
5. Select Done followed by Save.

## 1.2 Ensure 'User sessions are terminated upon time limit exceeded and user logoff' (Manual)

Level: L1

Ensure that user sessions are terminated upon user logoff and when the idle time limit
is exceeded.
In the Power Platform Admin Center:
1. Log in to https://admin.powerplatform.microsoft.com and select the
appropriate environment.
2. Select Settings.
3. Expand Product then select Privacy + Security.
4. Under Session Expiration move the slider to On.
• Enter the session length and timeout as determined by organizational policy
5. Under Inactivity timeout move the slider to On.
• Enter the duration for timeout and warning as determined by organizational
policy.
6. Click Save.
Note: These settings apply to all users in the environment.

## 1.3 Ensure 'Administrative accounts are separate, unassigned, and cloud-only' (Manual)

Level: L1

Ensure each administrator has an administrative and regular user account.
In the Microsoft 365 Admin Center:
1. Log in to https://admin.microsoft.com as a Global Administrator.
2. Go to Users and then Active users and select Add a user.
3. Fill out the appropriate fields for Name, user, domain, password etc.
4. When prompted to assign licenses select Create user without product
license (not recommended), then click Next.
5. Under the Option settings choose Admin center access followed by the
appropriate role then click Next.
6. Select Finish adding.
Note: Take into account the proper and valid licensing requirements and attribute the
security roles inside power platform with the least privilege approach.

## 1.4 Ensure 'Multifactor authentication for all users' is 'Enabled' (Manual)

Level: L2

Enable multifactor authentication for all users.
In the Microsoft 365 Admin Center:
1. Log in to https://admin.microsoft.com as a Global Administrator.
2. Go to Admin centers and click on Azure Active Directory.
3. Select Enterprise applications then, under Security, select
Conditional Access.
4. Click New policy
5. Select Cloud apps or actions \> All cloud apps (and don't exclude any
apps)
6. Go to Assignments \> Users and groups \> Include \> select All users
(and do not exclude any user).
7. Access Controls \> Grant \> Require multi-factor authentication
(and nothing else)
8. Conditions \> Client Apps \> Configure (Yes) \> Explicitly select Browser,
Mobile apps and desktop clients, Modern authentication
clients, Exchange ActiveSync clients, and Other clients
9. Leave all other conditions blank
10. Make sure the policy is enabled
11. Create

## 2.1 Ensure 'Creation of new trial, production, and sandbox environments' is restricted to 'Administrators' (Manual)

Level: L1

Ensure that the creation of new trial, production, and sandbox environment is restricted
to administrators.
In the Power Platform Admin Center:
1. Log in to https://admin.powerplatform.microsoft.com and select the
appropriate environment.
2. Select the gear icon in the top right corner then select Power Platform
Settings.
3. Under Who can create production and sandbox environments select
Only specific admins.
Note: This restricts creation to Global admins, Dynamics 365 service admins,
Power Platform service admins, and Delegated admins
4. Under Who can create trial environments select Only specific
admins.
Note: This restricts creation to Global admins, Dynamics 365 service admins,
Power Platform service admins, and Delegated admins
5. Click Save

## 2.2 Ensure 'Security roles provide access to the minimum amount of business data required' (Manual)

Level: L1

Change user roles to meet environment needs via security groups.
In the Power Platform Admin Center:
1. Log in to https://admin.powerplatform.microsoft.com and select the
appropriate environment.
2. Select Settings.
3. Expand Users + permissions then select Security roles.
4. Edit the Security Role to fit environmental needs.

## 2.3 Ensure 'Set blocked file extensions' is configured to match the enterprise block list (Manual)

Level: L1

Ensure the 'Set blocked file extensions' is configured to match the organizations block
list.
In the Power Platform Admin Center:
1. Log in to https://admin.powerplatform.microsoft.com and select the
appropriate environment.
2. Select Settings.
3. Expand Product then select Privacy + Security.
4. Add extensions as relevant to the organization.

## 2.4 Ensure 'Access to the environment is restricted by location' (Manual)

Level: L2

Ensure access to the environment is restricted by location.
In the Microsoft 365 Admin Center:
1. Log in to https://admin.microsoft.com as a Global Administrator or
Conditional Access administrator.
2. Go to Admin centers and click on Azure Active Directory.
3. Select Enterprise applications then, under Security, select
Conditional Access.
4. Click New policy and create a name.
5. Go to Assignments \> Users or workload identity \> Users and
groups \>
6. Under Include \> select All users (and do not exclude any user).
7. Under Exclude, select Users and groups, add the organizations emergency
access or break-glass accounts.
8. Select Cloud apps or actions \> Include and click Select apps
9. Choose Microsoft Dataverse Application or Microsoft Dynamics
ERP for Finance and Operations application.
10. Select Conditions \> Location configure to Yes
11. Under Include select Selected locations a. Select the blocked
location created for the organization. b. Click Select.
12. Select Access controls \> click Block Access and click Select.
13. Confirm the settings and set Enable policy to Report-only.
14. Click Create to create and enable the policy.

## 2.5 Ensure 'Cross-tenant isolation is enabled for Power Platform Apps and Flows' (Manual)

Level: L1

Ensure that tenant restrictions for outbound connections are setup:
There are two steps to get started with tenant restrictions. First, make sure that clients
can connect to the right addresses. Second, configure proxy infrastructure.
1. URLs and IP addresses:
a. To use tenant restrictions, clients must be able to connect to the following
Azure AD URLs to authenticate: login.microsoftonline.com,
login.microsoft.com, and login.windows.net.
b. Additionally, to access Office 365, clients must also be able to connect to the
fully qualified domain names (FQDNs), URLs, and IP addresses defined in Office
365 URLs and IP address ranges.
2. Proxy configuration and requirements:
a. The following configuration is required to enable tenant restrictions through the
proxy infrastructure. This guidance is generic, refer to the proxy vendor's
documentation for specific implementation steps.
b. Prerequisites:
1. The proxy must be able to perform TLS interception, HTTP header
insertion, and filter destinations using FQDNs/URLs.
2. Clients must trust the certificate chain presented by the proxy for TLS
communications. For example, if certificates from an internal public key
infrastructure (PKI) are used, the internal issuing root certificate authority
certificate must be trusted.
3. Azure AD Premium 1 licenses are required for use of Tenant Restrictions.
c. Configuration:
4. For each outgoing request to login.microsoftonline.com,
login.microsoft.com, and login.windows.net, insert two HTTP
headers: Restrict-Access-To-Tenants and Restrict-Access-
Context.
Note: Do not include subdomains under *.login.microsoftonline.com in the
proxy configuration. Doing so will include device.login.microsoftonline.com and will
interfere with Client Certificate authentication, which is used in Device Registration and
Device-based Conditional Access scenarios. Configure the proxy server to exclude
device.login.microsoftonline.com and
enterpriseregistration.windows.net from TLS break-and-inspect and header
injection.
3. The headers should include the following elements:
a. For Restrict-Access-To-Tenants, use a value of permitted tenant list, which is a
comma-separated list of tenants that allow users to access. Any domain that is
registered with a tenant can be used to identify the tenant in this list, as well as
the directory ID itself. For an example of all three ways of describing a tenant, the
name/value pair to allow Contoso, Fabrikam, and Microsoft looks like: Restrict-
Access-To-Tenants: contoso.com,fabrikam.onmicrosoft.com,72f988bf-86f1-41af-
91ab-2d7cd011db47
b. For Restrict-Access-Context, use a value of a single directory ID, declaring
which tenant is setting the tenant restrictions.
Example: Declare Contoso as the tenant that set the tenant restrictions policy, the
name/value pair looks like: Restrict-Access-Context: 456ff232-35l2-5h23-b3b3-
3236w0826f3d. Use the environments directory ID here to get logs for these
authentications. If any directory ID other than the environments being set up, those
sign-in logs will appear in another tenant, with all personal information removed. For
more information, see Admin experience.
To prevent users from inserting their own HTTP header with non-approved tenants, the
proxy needs to replace the Restrict-Access-To-Tenants header if it is already present in
the incoming request.
Clients must be forced to use the proxy for all requests to
login.microsoftonline.com, login.microsoft.com, and
login.windows.net. For example, if PAC files are used to direct clients to use the
proxy, end users shouldn't be able to edit or disable the PAC files.
4. Inbound Connections:
a. Browse to the Power Platform admin center, select Help + support.
b. Under the New support request option, fill out the information required
regarding the environment.

## 3.1 Ensure 'Environments with Critical Data are Encrypted with Customer Managed Keys' (Manual)

Level: L2

Configure Customer Managed Keys.
In the Power Platform Admin Center:**
1. Log in to https://admin.powerplatform.microsoft.com and select the
appropriate environment.
2. Select Settings at the top of the screen.
3. Expand Encryption then select Data encryption
• A new window will open and may be slow to load
4. Ensure Encryption status is set to Active
5. Under Change Encryption Key insert the new key followed by Change
Note: It is important to safeguard the encryption key.
6. Click Close

## 3.2 Ensure 'Extract customer data privileges from Microsoft Dynamics 365 is controlled' (Manual)

Level: L1

To configure the extract customer data privileges from Microsoft Dynamics 365
privilege, use the Power Platform Admin Center:
1. Log in to https://admin.powerplatform.microsoft.com and select the
appropriate environment.
2. Select Settings
3. Expand Users + permissions then click Security roles.
4. Select Edit under More Actions for each security role
5. Select the Business Management tab then review the permissions under
Privacy Related Privileges.
6. Enable or disable privilege based on organizational policy.
Note: Enabling these privileges will allow users to extract customer data from Microsoft
Dynamics 365. For more information, review the corresponding user documentation.

## 3.3 Ensure 'Dynamics 365 restricts incoming email actions for public queue mailboxes' (Manual)

Level: L1

Ensure that the option Email messages from Dynamics 365 apps Leads,
Contacts, and Accounts selected.
In the Power Platform Admin Center:
1. Log in to https://admin.powerplatform.microsoft.com and select the
appropriate environment.
2. Select Settings at the top.
3. Expand Business followed by Queues.
This will open in a new window.
4. Click on the email boxes to modify.
5. Under EMAIL SETTINGS set Convert Incoming Email to Activities to
Email messages from Dynamics 365 Leads, Contacts, and
Accounts
6. Click Save.
Note: Avoid setting the option to All email messages as Dynamics 365 apps will
track junk mail as well as business conversations.

## 3.4 Ensure 'DLP policies are enabled and restrict the connectors usage' (Manual)

Level: L1

Ensure DLP policies are enabled.
In the Power Platform Admin Center:
1. Log in to https://admin.powerplatform.microsoft.com.
2. Expand Policies in the left pane then select Data policies.
3. Click New Policy to initiate the policy wizard.
4. Name the policy, then click next.
5. At the Custom Connectors choose which connectors should fit in every data
group: a. Business b. Non-business (Default) c. Blocked d. Ignore.
6. For the Scope ensure to select all applicable environments.
7. Click Create policy.

## 4.1 Ensure 'System Administrator security role changes are reviewed periodically' (Manual)

Level: L1

Ensure no unauthorized users have been added to the System Administrator Security
Role.
In the Power Platform Admin Center:
1. Log in to https://admin.powerplatform.microsoft.com and select the
appropriate environment.
2. Select Edit on the Details pane of the environment.
3. Select Settings at the top of the window.
4. Expand Users + permissions then select Security roles.
5. Click on System Administrator (not the three dots and edit)
6. Add/Remove users as appropriate.

## 4.2 Ensure 'Environment Activity logging is Enabled' (Manual)

Level: L1

Ensure that the Environment Activity logging is Enabled.
In the Power Platform Admin Center:
1. Log in to https://admin.powerplatform.microsoft.com and select the
appropriate environment.
2. Select Settings at the top of the window.
3. Expand Audit and logs then select Audit settings.
4. Select the following:
• Start Auditing
• Log access
• Read logs
5. Set the retention for logs to the appropriate timeframe according to organizational
policy.
6. Click Save.
Note: Logs are found in the Security and Compliance Center

## 4.3 Ensure 'App creation notification is enabled in the environment' (Manual)

Level: L1

Ensure that App creation notifications are set to enabled.
In the Microsoft 365 Security & Compliance Center:
• Log in to the Microsoft 365 Security & Compliance Center
https://compliance.microsoft.com/ as a tenant Administrator.
• Go to Policies \> Alert Policy \> +New Alert policy.
• Name policy and select the Severity and Category for the policy.
• In the Activity section scroll down to PowerApps app or search for Publish.
• Name the alert and select users (emails) to send alerts to.
Ensure that a notification is triggered when a new app is created in the environment.
