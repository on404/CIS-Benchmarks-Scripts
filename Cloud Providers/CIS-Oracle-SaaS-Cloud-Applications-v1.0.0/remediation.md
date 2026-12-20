# Remediation steps - CIS Oracle SaaS Cloud Applications Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Ensure Password Policy Enforces Length and Rotation (Manual)

Level: L1

Pre-upgrade (Security Console):
1. Navigate to Navigator Tools, Security Console, Administration, Password
Policy.
2. Configure the following values:
• Minimum Length: 14
• Require Numbers: No
• Require Special Characters: No
• Password Expiration (Days): 365
• Prevent Reuse of Last Passwords: 5
• Failed Sign-In Attempts Before Lockout: 5
3. Save and communicate changes to all users.
EPM & Post-upgrade (OCI IAM Identity Domain):
1. In the OCI Console, open the Identity Domain Security, Password Policy.
2. Configure equivalent parameters for length, complexity, expiration, reuse
prevention, and lockout.
3. Save policy updates; they take immediate effect for all users.

## 1.2 Ensure MFA is Enforced for All SaaS Users (Manual)

Level: L1

1. If the Fusion environment is upgraded to OCI IAM:
• In Fusion Security Console User Categories, Two-Factor Authentication,
enable MFA for all categories.
2. If the environment is not upgraded or uses a federated IdP:
• Enable MFA in the external IdP or external OCI IAM domain and ensure it
applies to all users accessing Fusion.
3. Communicate enrollment instructions and verify MFA enrollment via Fusion My
Profile, Manage Secure Verification.
4. Perform test logins to confirm MFA prompts are consistently applied.

## 1.3 Ensure Phishing-Resistant MFA Is Enforced for SaaS Administrators and Privileged Accounts (Manual)

Level: L1

1. If identity upgrade is not finalized implement MFA via the external IdP.
2. After the upgrade, in the Security Console open User Categories Two-Factor
Authentication and enable MFA for administrator/privileged categories.
3. Define valid phishing resistant MFA factors (mobile authenticator, FIDO, etc.).
4. Save settings and ensure SaaS users enroll in MFA during their next login.
5. Test that privileged accounts require MFA (OCI IAM) and fallback to IdP
enrollment where needed.

## 1.4 Ensure Fusion Applications Administrators Have Access Only to Fusion Applications Resources (Manual)

Level: L2

1. Identify the group(s) used for Fusion Applications Administrators (e.g.,
FusionAdmins).
2. Remove any existing policies that provide access to non-Fusion OCI services.
3. Create or update the policy to restrict privileges to Fusion Applications only:
• For administrators:
Allow group FusionAdmins to manage fusion-applications-family in
tenancy
• For read-only roles (if needed):
Allow group FusionViewers to read fusion-applications-family in
tenancy

## 1.5 Ensure OCI Console Access Is Restricted to Administrative Accounts (Manual)

Level: L1

1. For each non-admin user:
• Navigate to Identity & Security Domains Edit User Capabilities.
• Uncheck Can use Console password.
• Save changes.
2. Update the Sign-On Policy for the identity domain:
• Add a rule that allows Console login only for users in an Admin group.
• Add a default deny rule for all other users.
3. Test the configuration by attempting Console login with both an admin and a non-
admin account.

## 1.6 Ensure Privileged and Administrative Roles Are Restricted to Known IP Addresses (Manual)

Level: L1

1. Sign in to Fusion Security Console with an administrative account.
2. Navigate to Roles, Search, IT Security Manager (or equivalent privileged
roles).
3. Go to the Administration tab and ensure the checkbox Enable Role for
Access from All IP Addresses is cleared.
4. Verify that the role is correctly assigned to the appropriate network perimeter
under LBAC settings, restricting access to known IP ranges.
5. Test access from a trusted IP and confirm the role remains functional; test from
an unapproved IP to confirm access is denied.

## 1.7 Ensure Privileged Access is Certified Periodically (Manual)

Level: L1

When a role should be removed from a user either:
• Remove unwanted role.
• Leave role and monitor the transactions performed by the user (see below).
1. Review the user's actions since the previous review:
Manual method:
1. Navigate to Tools Reports and Analytics.
2. Select the appropriate dashboards or reports.
3. Review the transactions that the role allows.
Automated method: 1.Create Transaction Controls in Fusion Cloud Applications Risk
Management that continuously monitor those transactions and initiate investigation
workflows when unwanted activity occurs.
1. Deploy the appropriate controls using the instructions in Continuously Monitor
Transactions.

## 1.8 Ensure Oracle Break Glass for Fusion Cloud Service Is Enabled (Manual)

Level: L2

In console:
1. Activate Break Glass service via Oracle Cloud Subscription management.
2. Define approvers (Fusion Cloud Administrators).
3. Enable notifications for Break Glass request/approval activities.
4. Enable post-access revocation and audit logs are retained

## 1.9 Ensure Basic Authentication Is Blocked for SOAP and REST API Integrations (Manual)

Level: L2

1. Submit a Service Request to Oracle SaaS Operations asking to disable Basic
Authentication for APIs in your Fusion instance.
2. Include details of your current integrations (endpoints, methods) that rely on
Basic Auth.
3. Confirm with Oracle that Basic Auth has been disabled in your environment.
4. Update all integrations to use supported methods (JWT, OAuth, SAML) per
Oracle guidance.
5. Test all APIs to validate they function correctly under the new authentication
method.

## 1.10 Ensure All API Based Integrations Use OAuth Authentication (Manual)

Level: L1

1. Identify integrations currently using Basic Authentication by reviewing Fusion
audit logs and OCI IAM authentication records.
2. Register OAuth clients in the Fusion Identity Domain for each integration,
assigning only the required scopes and authorized resources.
3. Reconfigure integrations to use OAuth tokens in place of Basic Authentication
credentials.
4. Disable or revoke Basic Authentication credentials in Fusion Applications and
IAM domains.
5. Establish a recurring process to review Fusion and IAM logs to detect any
attempted Basic Authentication use.

## 1.11 Ensure Integration Account Secrets Are Rotated on a Regular Schedule (Manual)

Level: L1

1. Develop an inventory of all integration account secrets, including OAuth
credentials, JWT keys, and certificates.
2. Define a rotation schedule (for example, 90 or 180 days) aligned with
organizational policy and compliance requirements.
3. Rotate each credential according to the schedule, updating dependent
integrations and notifying stakeholders.
4. Remove or revoke any unused or expired credentials to reduce the attack
surface.
5. Document the process and maintain records of all credential rotations for audit
purposes.

## 1.12 Ensure EPM Automate Credentials Are Protected via Secure Storage (Manual)

Level: L1

• Use the EPM Automate encrypt command to generate an encrypted password
file and update scripts to reference it instead of plaintext arguments.
• Alternatively, configure integration with an enterprise password vault or OS
secure key store to inject credentials at runtime.
• Regularly rotate credentials and regenerate encrypted storage files.
• Audit existing automation jobs to ensure compliance and remove any residual
plaintext credentials.

## 1.13 Ensure Dormant Accounts and Orphaned Identities Are Automatically Detected and Disabled (Manual)

Level: L2

1. Implement identity governance tooling in OCI Identity Domains or an integrated
IAM solution.
2. Configure policies to flag accounts inactive for more than 90 days or lacking
ownership/role assignments.
3. Set policies to disable such accounts automatically while notifying administrators.
4. Define exceptions for service accounts and apply compensating monitoring
controls.
5. Periodically review policy effectiveness and adjust thresholds as needed.

## 1.14 Ensure Dormant Accounts and Orphaned Identities Are Reviewed and Disabled (Manual)

Level: L1

1. Establish a policy defining thresholds for dormant accounts (for example, 90 days
inactivity).
2. Schedule quarterly reports of user activity and ownership.
3. Review results with application owners.
4. Disable or delete dormant and orphaned accounts once confirmed unnecessary.
5. Document results and keep evidence for audit purposes.

## 2.1 Ensure Network Perimeters are Configured in IAM or the Identity Provider (Manual)

Level: L2

1. Upgraded environments (OCI IAM):
• Go to Identity & Security, Domains, Security, Network Perimeters.
• Create a perimeter with approved IP ranges.
• Attach the perimeter to sign-on policies.
2. Non-upgraded environments (external IdP):
• Configure conditional access rules in the IdP (Azure AD, Okta, etc.).
• Define approved IP ranges or geolocation-based conditions.
• Apply these rules to authentication policies used by Oracle SaaS.

## 2.2 Ensure OCI Console Access Is Restricted to Trusted Networks (Manual)

Level: L1

1. Define a Network Source with trusted IP ranges or VCN subnets:
• Navigate to Identity & Security, Network Sources, Create Network
Source.
• Add approved IPs or CIDRs.
2. Update the Sign-On Policy for the identity domain:
• Add a rule that allows console login only if request.networkSource.name
matches the trusted network source.
• Add a default deny rule for all other networks.
3. Test access from both inside and outside the trusted network.
4. Maintain a secure break-glass account exempt from the restriction.

## 2.3 Ensure Access to Fusion is restricted via Access Control List (ACL) (Manual)

Level: L1

1. In the Oracle Cloud Infrastructure Console, access the Fusion SaaS
environment’s network configuration
2. Enable the Access Control List feature if not already active
3. Add the organization’s trusted public IP addresses, CIDR ranges, and/or OCI
Virtual Cloud Networks (VCNs) to the ACL
4. Save the configuration and confirm that the ACL is enforced
5. Remove any broad or unnecessary ranges that could allow access from
untrusted sources
6. Document any exceptions that must remain open, including justification and
approval
7. Validate the changes by testing access from both allowed and disallowed
networks to ensure enforcement is functioning as expected

## 2.4 Ensure Location-Based Access Control (LBAC) is enabled (Manual)

Level: L1

1. Use an account with the IT Security Manager role to configure LBAC
2. In the Security Console, open the Location Based Access tab and select Enable
Location Based Access
3. Add trusted IP addresses or CIDR ranges, including the administrator’s current
IP to avoid lockout
4. Save the configuration and confirm the change
5. Mark the IT Security Manager role as public to preserve console access even
from unregistered networks
6. If disabling LBAC, deselect the option; allowlist entries remain stored for reuse
7. Validate by testing login from both trusted and untrusted IPs

## 2.5 Ensure Geolocation Filtering with WAF for SaaS is enforced (Manual)

Level: L2

1. Submit a Service Request to Oracle SaaS Operations requesting geolocation
filtering to be enabled for the Fusion environment.
2. Provide Oracle with the list of countries or regions that should be allowed or
blocked.
3. After configuration by Oracle, confirm that the rules are applied and enforced.
4. Test by accessing Fusion from both allowed and blocked regions to ensure
expected behavior.
5. Document exceptions if broader access must remain temporarily enabled.

## 2.6 Ensure IP-Based Filtering with WAF for SaaS is Enforced (Manual)

Level: L2

1. Submit a Service Request to Oracle SaaS Operations requesting IP-based
filtering to be enabled for the Fusion environment.
2. Provide Oracle with a list of approved IP addresses or CIDR ranges representing
trusted enterprise or VPN networks.
3. Review and approve Oracle’s implementation of the filtering policy.
4. Remove any unnecessary or overly broad ranges.
5. Validate enforcement by testing API and UI access from both allowed and
disallowed IP addresses.
6. Document exceptions if temporary external access is required.

## 2.7 Ensure Qualified Target Filtering with WAF for SaaS is Enforced (Manual)

Level: L2

1. Submit a Service Request to Oracle SaaS Operations requesting Qualified
Target Filtering to be enabled for the Fusion environment.
2. Provide Oracle with the list of Fusion modules requiring differentiated access
(e.g., Supplier Portal, Candidate Experience) and their corresponding IP or
geolocation restrictions.
3. Review Oracle’s implementation to ensure policies match business and security
requirements.
4. Test access for both corporate and external traffic (supplier, applicant) to confirm
correct behavior.
5. Document exceptions where broader access must be maintained.

## 3.1 Ensure Fusion Applications Login, Logout and Session Events are Captured, Exported, and Forwarded to Central Logging (Manual)

Level: L2

1.Configure export Export audit events to OCI Logging (or to Object Storage +
Streaming). If using Oracle’s documented methods (REST API / Audit export), configure
the export schedule and confirm delivery. 2.Establish ingestion pipeline: Create or verify
the Service Connector Hub (OCI Logging → Streaming → SIEM) or object-storage-
based ingestion.

## 3.2 Ensure EPM Audit Data is Exported and Centrally Stored (Manual)

Level: L2

• Configure automated export of EPM audit data (for example, with EPM Automate
Access Log downloads).
• Store exported files securely outside the transactional environment.
• Test and validate that exports and any forwarding pipelines complete
successfully, without data loss.

## 3.3 Ensure to enable Audit on BI Publisher and OTBI Activity (Execution, Modification, and Usage Analytics) (Manual)

Level: L2

1. How To Configure And Use Audit In BI Publisher For Fusion SaaS Cloud
Customers? (Doc ID 2059102.1) – KB61120
• Login BI with an BI Administrator user
• Navigate to: Administration -\> Manage BI Publisher -\> Runtime
Configuration -\> Properties -\> Data Model
• If the following parameter is set to True: Enable SQL session trace = True
2. How to Track Delete , Archive and Unarchive Events in BI (KB86271)
• Go to Navigator
• Under Tools select Audit Reports
• Enter the
o Date After
o User
▪ Product = Oracle Business Intelligence Enterprise Edition
▪ Event Type (Optional)
• Click on Search
• Following are the list of "Event Type": BI Analysis Accessed, BI Dashboard
Accessed, BI Catalog Object Created, BI Catalog Object Deleted, BI
Catalog Object Updated, BI Catalog Object ACL Set`
3. Enable OTBI Usage & Performance Auditing (Doc ID 2731495.1) - KB5355
Starting with Fusion Applications Release 20D, two new subject areas are
provided to monitor OTBI usage and performance:
• OTBI Usage Real Time: Monitors OTBI usage, including user, analysis and
dashboard, and subject area usage trends.
• OTBI Performance Real Time: Monitors usage trends and OTBI analysis
execution time, execution errors, and database physical SQL execution statistics.
• Captures OTBI Query execution data including ad-hoc queries, saved analyses
and dashboards
• Six months of OTBI execution data is available in 20D.
• Data older than six months is purged weekly.
• Subject areas are secured by duty roles.
• Does not contain BI Catalog change audit data.
4. Centralize and Monitor
• Export BI and OTBI audit data to a SIEM, Centralized Logging Store, or OCI
Logging Analytics.

## 3.4 Ensure BPM Approval Rule and Workflow Configuration Changes Are Audited (Manual)

Level: L2

1. Enable auditing for SOA/BPM components in Fusion’s audit configuration as per
Doc ID 2053746.1.
2. Ensure all BPM rule changes are routed through change management or
governance workflow.
3. Configure scheduled extraction of BPM audit logs for integration with centralized
audit monitoring (OCI Logging, SIEM, or Analytics).
4. Implement periodic review (monthly/quarterly) of approval rule changes by
business process owners and security administrators.
5. Set up alerts or dashboards for critical workflow-change events.

## 3.5 Ensure Logging Pipelines are Monitored for Failures to Prevent Silent Loss of Audit Events (Manual)

Level: L2

1. Configure OCI Monitoring alarms on Service Connector Hub pipelines to trigger
when ingestion or forwarding fails.
2. Establish alert rules in Centralized Log Management (CLM) or SIEM Platform to
detect periods with no incoming audit events.
3. Route alarms to administrators via Notifications, email, or ticketing systems.
4. Test the monitoring setup by intentionally pausing or misconfiguring a pipeline
and verifying that alerts are generated.
5. Document the monitoring and escalation process in the organization’s
operational runbooks.

## 4.1.1 Ensure Changes to Audit Policy Settings Are Monitored (Manual)

Level: L1

1. Re-enable the Audit Policy.
1. Navigate to My Enterprise, Setup and Maintenance, Manage Audit
Policies
2. Tap Configure Business Object Attributes in the Oracle Fusion
Applications section.
3. Re-enable the policy.
2. Review activity that occurred while the Audit Policy was disabled:
o Manual method: Review the transactions that could be created or
approved while the Audit Policy was disabled.
1. Navigate to Tools, Reports and Analytics.
2. Select the appropriate dashboards or reports.
o Automated method: Create Transaction Controls in Fusion Cloud
Applications Risk Management that continuously monitor those
transactions and initiate investigation workflows when unwanted activity
occurs.
1. Deploy the appropriate controls using the instructions in
Continuously Monitor Transactions.

## 4.1.2 Ensure Configuration Changes to HCM Security Profile Setups Are Monitored (Manual)

Level: L1

If audit has been disabled or was never enabled, see the instructions in Ensure
Changes to Audit Policy Settings are Monitored.
If unwanted changes were made to a profile:
1. Restore the profile's intended settings.
2. Review activity that occurred while those changes were in effect:
o Manual method: Review the transactions that could be created or
approved while the changes were in effect:
1. Navigate to Tools, Reports and Analytics.
2. Select the appropriate dashboards or reports.
o Automated method: Create Transaction Controls in Fusion Cloud
Applications Risk Management that continuously monitor those
transactions and initiate investigation workflows when unwanted activity
occurs:
1. Deploy the appropriate controls using the instructions in
Continuously Monitor Transactions.

## 4.1.3 Ensure Unused Custom Roles Are Disabled or Monitored (Manual)

Level: L1

If a role that was previously unassigned is now discovered to be assigned to a user:
1. Either:
o Make the role inactive.
o Leave the role active and monitor the transactions performed if the role is
assigned to a user (see below).
2. Review the user's actions since then:
o Manual method: Review the transactions that the role allows:
1. Navigate to Tools Reports and Analytics.
2. Select the appropriate dashboards or reports.
o Automated method: Create Transaction Controls in Fusion Cloud
Applications Risk Management that continuously monitor those
transactions and initiate investigation workflows when unwanted activity
occurs:
1. Deploy the appropriate controls using the instructions in
Continuously Monitor Transactions.

## 4.2.1 Ensure Changes to Payment Setups Are Monitored (Manual)

Level: L1

If audit has been disabled or was never enabled, see the instructions in Ensure
Changes to Audit Policy Settings are Monitored.
If unwanted changes were made to a Payment setup:
1. Restore the intended settings.
2. Review activity that occurred while those changes were in effect:
o Manual method: Review the transactions that could be created or
approved while the changes were in effect:
1. Navigate to Tools, Reports and Analytics.
2. Select the appropriate dashboards or reports.
o Automated method: Create Transaction Controls in Fusion Cloud
Applications Risk Management that continuously monitor those
transactions and initiate investigation workflows when unwanted activity
occurs:
1. Deploy the appropriate controls using the instructions in
Continuously Monitor Transactions.

## 4.2.2 Ensure Unused Business Setups Are Disabled (Manual)

Level: L1

If a business setup that was previously unused is now discovered to have been used,
1. Either:
o Make the setup inactive.
o Leave the setup active and monitor the transactions performed if the setup
is used in transactions (see below).
2. Review those transactions:
o Manual method: Review the transactions that include the setup:
1. Navigate to Tools, Reports and Analytics.
2. Select the appropriate dashboards or reports.
o Automated method: Create Transaction Controls in Fusion Cloud
Applications Risk Management that continuously monitor those
transactions and initiate investigation workflows when unwanted activity
occurs:
1. Deploy the appropriate controls using the instructions in
Continuously Monitor Transactions.

## 4.3 Ensure Configuration Changes to Roles Built for IT Superusers Are Monitored (Manual)

Level: L1

When a user is assigned to the role:
1. Either:
o Remove unwanted assignments.
o Leave assignments and monitor the transactions performed by assigned
users (see below).
2. Review the user's actions since then:
o Manual method: Review the transactions that the role allows:
1. Navigate to Tools, Reports and Analytics.
2. Select the appropriate dashboards or reports.
o Automated method: Create Transaction Controls in Fusion Cloud
Applications Risk Management that continuously monitor those
transactions and initiate investigation workflows when unwanted activity
occurs:
1. Deploy the appropriate controls using the instructions in
Continuously Monitor Transactions.

## 4.4 Ensure Uploaded Files Are Scanned for Viruses and Restricted by Extension Policy (Manual)

Level: L1

• Use epmautomate setVirusScanOnFileUploads true to enable virus
scanning before files are uploaded. ￼
• If needed, define or refine a policy of allowed and disallowed extension types to
block risky formats.
• Test uploads to validate scanning and blocking is working as expected.
• Ensure that role assignment is controlled so only trusted Service Administrators
can modify scan settings.
• Document exception handling (for business-justified file types) and apply
compensating controls.

## 5.1.1 Ensure Transactions Created/Updated by Fusion Administrators Are Monitored (Manual)

Level: L1

1. Reverse the transaction if possible.
2. Identify the configurations that allowed the transaction and alter them if possible -
for details see the preceding recommendations.

## 5.1.2 Ensure Assignments of Substantial Access to Fusion Users Are Monitored (Manual)

Level: L1

When a user is assigned the privileges:
1. Either:
o Remove unwanted assignments.
o Leave assignments and monitor the transactions performed by assigned
users (see below).
2. Review the user's actions since then:
o Manual method: Review the transactions that the privileges allow:
1. Navigate to Tools, Reports and Analytics.
2. Select the appropriate dashboards or reports.
o Automated method: Create Transaction Controls in Fusion Cloud
Applications Risk Management that continuously monitor those
transactions and initiate investigation workflows when unwanted activity
occurs:
1. Deploy the appropriate controls using the instructions in
Continuously Monitor Transactions.

## 5.1.3 Ensure Assignments of Substantial Access to EPM Administrators Are Monitored (Manual)

Level: L1

When a user is assigned to one of the privileges:
• Remove unwanted assignments.
• Ensure that the user complies with all data handling policies.

## 5.2.1 Ensure Assignments of Substantial Access to Business Users Are Monitored (Manual)

Level: L1

When a user is assigned to one of the privileges:
• Remove unwanted assignments.
• Ensure that the user complies with all data handling policies.

## 5.3.1 Ensure SoD Within Fusion Is Monitored (Manual)

Level: L1

When a user is assigned the privileges:
1. Either:
o Remove unwanted assignments.
o Leave assignments and monitor the transactions performed by assigned
users (see below).
2. Review the user's actions since then:
o Manual method: Review the transactions that the privileges allow:
1. Navigate to Tools, Reports and Analytics.
2. Select the appropriate dashboards or reports.
o Automated method: Create Transaction Controls in Fusion Cloud
Applications Risk Management that continuously monitor those
transactions and initiate investigation workflows when unwanted activity
occurs:
1. Deploy the appropriate controls using the instructions in
Continuously Monitor Transactions.

## 5.3.2 Ensure SoD Across Fusion and EPM Is Monitored (Manual)

Level: L1

When a user is assigned the privileges:
1. Either:
o Remove unwanted assignments.
o Leave assignments and monitor the transactions performed by assigned
users (see below).
2. Review the user's actions since then:
o Manual method: Review the transactions that the privileges allow:
1. Navigate to Tools, Reports and Analytics.
2. Select the appropriate dashboards or reports.
o Automated method: Create Transaction Controls in Fusion Cloud
Applications Risk Management that continuously monitor those
transactions and initiate investigation workflows when unwanted activity
occurs:
1. Deploy the appropriate controls using the instructions in
Continuously Monitor Transactions.

## 5.3.3 Ensure SoD Across Fusion and OCI Is Monitored (Manual)

Level: L1

When a user is assigned the privileges:
1. Either:
o Remove unwanted assignments.
o Leave assignments and monitor the transactions performed by assigned
users (see below).
2. Review the user's actions since then:
o Manual method: Review the transactions that the privileges allow:
1. Navigate to Tools, Reports and Analytics.
2. Select the appropriate dashboards or reports.
o Automated method: Create Transaction Controls in Fusion Cloud
Applications Risk Management that continuously monitor those
transactions and initiate investigation workflows when unwanted activity
occurs:
1. Deploy the appropriate controls using the instructions in
Continuously Monitor Transactions.

## 5.3.4 Ensure Fusion ERP Transactions Allowed by SoD Violations Are Monitored (Manual)

Level: L1

1. Reverse the transaction if possible.
2. Identify the configurations that allowed the transaction and alter them if possible -
for details see the preceding recommendations.

## 5.3.5 Ensure Fusion HCM Transactions Allowed by SoD Violations Are Monitored (Manual)

Level: L1

1. Reverse the transaction if possible.
2. Identify the configurations that allowed the transaction and alter them if possible -
for details see the preceding recommendations.

## 5.3.6 Ensure Shared EPM Accounts Are Monitored (Manual)

Level: L1

When an account is shared:
1. Either:
o Inactivate the account.
o Change the account password and share the new password with only one
user.
o Allow sharing to continue and monitor the transactions performed by the
users (see below).
2. Review actions since the account was shared.

## 5.3.7 Ensure Potential Ghost Employees Are Monitored (Manual)

Level: L1

When a user is paid without working:
1. Either:
o Terminate the user's employment.
o Allow employment to continue and monitor the transactions performed by
the user and their hiring managers (see below).
2. Review actions since then:
o Manual method: Review the transactions performed by the user and their
hiring managers:
1. Navigate to Tools, Reports and Analytics.
2. Select the appropriate dashboards or reports.
o Automated method: Create Transaction Controls in Fusion Cloud
Applications Risk Management that continuously monitor those
transactions and initiate investigation workflows when unwanted activity
occurs:
1. Deploy the appropriate controls using the instructions in
Continuously Monitor Transactions.
