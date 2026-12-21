# Remediation steps - CIS Google Workspace Foundations Benchmark v1.3.0 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1.1 Ensure more than one Super Admin account exists (Manual)

Level: L1

ARCHIVED
Create at least one additional account with a Super Admin role.
NOTE: A new account should be created vs adding this role to an existing account since
Administration tasks should be done through separate Admin accounts.

## 1.1.2 Ensure no more than 4 Super Admin accounts exist (Manual)

Level: L1

Reduce the number of accounts with a "Super Admin" role.

## 1.1.3 Ensure super admin accounts are used only for super admin activities (Manual)

Level: L1

For every Super admin that is also a Delegated admin account, either create a
Delegated admin account for the user of elevate or their existing non-admin account
to a Delegated admin account.

## 1.2.1.1 Ensure directory data access is externally restricted (Manual)

Level: L1

To configure this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator
ARCHIVED
2. Open the collapsed menu via "hamburger button \ 3 horizontal lines"
3. Under Directory, select Directory settings
4. Under Sharing settings, select External Directory sharing
5. Select Public data and authenticated user basic profile
fields

## 3.1.1.1.1 Ensure external sharing options for primary calendars are configured (Manual)

Level: L1

To configure this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Apps
3. Select Google Workspace
4. Select Calendar
5. Under Sharing settings, select External sharing options for
primary calendars
6. Select Only free/busy information (hide event details)
7. Select Save

## 3.1.1.1.2 Ensure internal sharing options for primary calendars are configured (Manual)

Level: L2

To configure this setting via the Google Workspace Admin Console:ARCHIVED
1. Log in to https://admin.google.com as an administrator
2. Select Apps
3. Select Google Workspace
4. Select Calendar
5. Under Sharing settings, select Internal sharing options for
primary calendars
6. Select Only free/busy information (hide event details)
7. Select Save

## 3.1.1.1.3 Ensure external invitation warnings for Google Calendar are configured (Manual)

Level: L1

To configure this setting via the Google Workspace Admin Console:
ARCHIVED
1. Log in to https://admin.google.com as an administrator
2. Select Apps
3. Select Google Workspace
4. Select Calendar
5. Under Sharing settings, select External Invitations
6. Set Warn users when inviting guests outside of the domain to
checked
7. Select Save

## 3.1.1.2.1 Ensure external sharing options for secondary calendars are configured (Manual)

Level: L1

To configure this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Apps
3. Select Google Workspace
4. Select Calendar
5. Under General settings, select External sharing options for
secondary calendars
6. Select Only free/busy information (hide event details)
7. Select Save

## 3.1.1.2.2 Ensure internal sharing options for secondary calendars are configured (Manual)

Level: L2

To configure this setting via the Google Workspace Admin Console:ARCHIVED
1. Log in to https://admin.google.com as an administrator
2. Select Apps
3. Select Google Workspace
4. Select Calendar
5. Under General settings, select Internal sharing options for
secondary calendars
6. Select Only free/busy information (hide event details)
7. Select Save

## 3.1.1.3.1 Ensure calendar web offline is disabled (Manual)

Level: L2

To configure this setting via the Google Workspace Admin Console:
ARCHIVED
1. Log in to https://admin.google.com as an administrator
2. Select Apps
3. Select Google Workspace
4. Select Calendar
5. Under Advanced settings, select Calendar web offline
6. Set Allow using Calendar on the web when offline to unchecked
7. Select Save

## 3.1.2.1.1.1 Ensure users are warned when they share a file outside their domain (Manual)

Level: L1

To configure this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Apps
3. Select Drive and Docs
4. Select Sharing Settings
5. Select Sharing Options
6. Under Sharing outside of \<Company\>
7. Set ON - Files owned by users in \<Company\> can be shared
outside of \<Company\>. This applies to files in all shared
drives as well. to checked. Also, set the sub-setting For files owned
by users in \<Company\> warn when sharing outside of
\<Company\> to checked.
8. Select Save

## 3.1.2.1.1.2 Ensure users cannot publish files to the web or make visible to the world as public or unlisted (Manual)

Level: L1

To configure this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Apps
3. Select Google Workspace
4. Select Drive and Docs
5. Under Sharing settings, select Sharing options
6. Under Sharing outside of \<Company\> - ON - Files owned by users
in \<Company\> can be shared outside of \<Company\>. This
applies to files in all shared drives as well, set When
sharing outside of \<Company\> is allowed, users in \<Company\>
can make files and published web content visible to anyone
with the link to unchecked
7. Select Save

## 3.1.2.1.1.3 Ensure document sharing is being controlled by domain with allowlists (Manual)

Level: L2

To configure this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Apps
3. Select Google Workspace
4. Select Drive and Docs
5. Under Sharing settings, select Sharing options
6. Under Sharing outside of \<Company\>, select ALLOWLISTED DOMAINS -
Files owned by users in \<Company\> can be shared with Google
Accounts in compatible allowlisted domains.
7. Set Warn when files owned by users or shared drives in
\<Company\> are shared with users in allowlisted domains to
checked
8. Select Save

## 3.1.2.1.1.4 Ensure users are warned when they share a file with users in an allowlisted domain (Manual)

Level: L2

To configure this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Apps
3. Select Drive and Docs
4. Select Sharing Settings
5. Select Sharing Options
6. Under Sharing outside of \<Company\>
7. Set ALLOWLISTED DOMAINS - Files owned by users or shared
drives in BMDT-Group can be shared with Google accounts in
compatible allowlisted domains. to checked. Also, set the sub-setting
Warn when files owned by users or shared drives in
\<Company\> are shared with users in allowlisted domains to
checked.
8. Select Save

## 3.1.2.1.1.5 Ensure Access Checker is configured to limit file access (Manual)

Level: L1

ARCHIVED
To configure this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Apps
3. Select Drive and Docs
4. Select Sharing Settings
5. Select Sharing Options
6. Under Access Checker
7. Set Recipients only. to checked
8. Select Save

## 3.1.2.1.1.6 Ensure only users inside your organization can distribute content externally (Manual)

Level: L1

To configure this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Apps
3. Select Google Workspace
4. Select Drive and Docs
5. Under Sharing settings, select Sharing options
6. Under Distributing content outside of \<Company\>, select - Only
users in \<Company\>
7. Select Save

## 3.1.2.1.2.1 Ensure users can create new shared drives (Manual)

Level: L1

To verify this setting via the Google Workspace Admin Console:
ARCHIVED
1. Log in to https://admin.google.com as an administrator
2. Select Apps
3. Select Google Workspace
4. Select Drive and Docs
5. Under Sharing settings, select Shared drive creation
6. Set Prevent users in \<Company\> from creating new shared
drives to unchecked
7. Select Save

## 3.1.2.1.2.2 Ensure manager access members cannot modify shared drive settings (Manual)

Level: L1

To configure this setting via the Google Workspace Admin Console:
ARCHIVED
1. Log in to https://admin.google.com as an administrator
2. Select Apps
3. Select Google Workspace
4. Select Drive and Docs
5. Select Sharing settings
6. Under Shared drive creation, set Allow members with manager
access to override the settings below to unchecked
7. Select Save

## 3.1.2.1.2.3 Ensure shared drive file access is restricted to members only (Manual)

Level: L1

To configure this setting via the Google Workspace Admin Console:
ARCHIVED
1. Log in to https://admin.google.com as an administrator
2. Select Apps
3. Select Google Workspace
4. Select Drive and Docs
5. Select Sharing settings
6. Under Shared drive creation, set Allow people who aren't shared
drive members to be added to files to unchecked
7. Select Save

## 3.1.2.1.2.4 Ensure viewers and commenters ability to download, print, and copy files is disabled (Manual)

Level: L2

ARCHIVED
To verify this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Apps
3. Select Google Workspace
4. Select Drive and Docs
5. Select Sharing settings
6. Under Shared drive creation, set Allow viewers and commenters
to download, print, and copy files to unchecked
7. Select Save

## 3.1.2.2.1 Ensure offline access to documents is disabled (Manual)

Level: L1

To configure this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Apps
3. Select Google Workspace
4. Select Drive and Docs
5. Select Features and Applications
6. Select Offline
7. Set Control offline access using device policies. to checked
8. Select Save

## 3.1.2.2.2 Ensure desktop access to Drive is disabled (Manual)

Level: L1

To verify this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Apps
3. Select Google Workspace
4. Select Drive and Docs
5. Select Features and Applications
6. Select Google Drive for desktop
7. Set Allow Google Drive for desktop in your organization to
unchecked
8. Select Save

## 3.1.2.2.3 Ensure Add-Ons is disabled (Manual)

Level: L1

ARCHIVED
To verify this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Apps
3. Select Google Workspace
4. Select Drive and Docs
5. Select Features and Applications
6. Select Add-Ons
7. Set Allow users to install Google Docs add-ons from add-ons
store. to unchecked
8. Select Save

## 3.1.3.1.1 Ensure users cannot delegate access to their mailbox (Manual)

Level: L1

To configure this setting via the Google Workspace Admin Console:
ARCHIVED
1. Log in to https://admin.google.com as an administrator
2. Select Apps
3. Select Google Workspace
4. Select Gmail
5. Under User Settings - Mail delegation, set Let users delegate
access to their mailbox to other users in the domain to
unchecked
6. Select Save

## 3.1.3.1.2 Ensure offline access to Gmail is disabled (Manual)

Level: L1

To configure this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Apps
3. Select GmailARCHIVED
4. Select User Settings
5. SelectGmail web offline
6. Set Enable Gmail web offline to unchecked
7. Select Save

## 3.1.3.2.1 Ensure that DKIM is enabled for all mail enabled domains (Manual)

Level: L1

To configure this setting via the Google Workspace Admin Console:
ARCHIVED
1. Log in to https://admin.google.com as an administrator
2. Select Apps
3. Select Google Workspace
4. Select Gmail
5. Under Authenticate email, select - Generate new record
6. Under Select DKIM key bit length, select the appropriate key bit
length 2048 is recommended if supported
7. Under Prefix selector (optional), enter the appropriate prefix selector
8. Use the text at TXT record value to update the DNS record at your domain host
9. Select Start Authentication

## 3.1.3.2.2 Ensure the SPF record is configured for all mail enabled domains (Manual)

Level: L1

Configure the DNS record for each domain.
If all email in your domain is sent from and received by Google Gmail, add the
following TXT record for each domain:

```text
v=spf1 include:_spf.google.com ~all
```

NOTE: This will likely need to be configured at your domain registrar (Godaddy, etc.).

## 3.1.3.2.3 Ensure the DMARC record is configured for all mail enabled domains (Manual)

Level: L1

Configure the DNS record for each domain.
1. If all email in your domain is sent from and received by Google Gmail, add the
following TXT record for the domain:
ARCHIVED

```text
v=DMARC1; p=none; rua=mailto:<report@domain1.com>
```

NOTE: This will likely need to be configured at your domain registrar (Godaddy, etc.).

## 3.1.3.3.1 Enable quarantine admin notifications for Gmail (Manual)

Level: L1

To configure this setting via the Google Workspace Admin Console:
ARCHIVED
1. Log in to https://admin.google.com as an administrator
2. Select Apps
3. Select Google Workspace
4. Select Gmail
5. Under Manage quarantines, set Notify periodically when messages
are quarantined to checked
As required, give appropriate users the Access Admin Quarantine and\or Access
restricted quarantine roles

## 3.1.3.4.1.1 Ensure protection against encrypted attachments from untrusted senders is enabled (Manual)

Level: L1

To configure this setting via the Google Workspace Admin Console:
ARCHIVED
1. Log in to https://admin.google.com as an administrator
2. Select Apps
3. Select Google Workspace
4. Select Gmail
5. Under Safety - Attachments, set Protect against encrypted
attachments from untrusted senders to checked
6. Select Save

## 3.1.3.4.1.2 Ensure protection against attachments with scripts from untrusted senders is enabled (Manual)

Level: L1

To verify this setting via the Google Workspace Admin Console:
ARCHIVED
1. Log in to https://admin.google.com as an administrator
2. Select Apps
3. Select Google Workspace
4. Select Gmail
5. Under Safety - Attachments, set Protect against attachments with
scripts from untrusted senders to checked
6. Select Save

## 3.1.3.4.1.3 Ensure protection against anomalous attachment types in emails is enabled (Manual)

Level: L1

To configure this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator
ARCHIVED
2. Select Apps
3. Select Google Workspace
4. Select Gmail
5. Under Safety - Attachments, set Protect against anomalous
attachment types in emails to checked
6. Select Save

## 3.1.3.4.2.1 Ensure link identification behind shortened URLs is enabled (Manual)

Level: L1

To verify this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Apps
ARCHIVED
3. Select Google Workspace
4. Select Gmail
5. Under Safety - Links and external images, set Identify links
behind shortened URLs to checked
6. Select Save

## 3.1.3.4.2.2 Ensure scan linked images for malicious content is enabled (Manual)

Level: L1

To configure this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Apps
ARCHIVED
3. Select Google Workspace
4. Select Gmail
5. Under Safety - Links and external images, set Scan linked images
to checked
6. Select Save

## 3.1.3.4.2.3 Ensure warning prompt is shown for any click on links to untrusted domains (Manual)

Level: L1

To configure this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Apps
ARCHIVED3. Select Google Workspace
4. Select Gmail
5. Under Safety - Links and external images, set Show warning
prompt for any click on links to untrusted domains is checked
6. Select Save

## 3.1.3.4.3.1 Ensure protection against domain spoofing based on similar domain names is enabled (Manual)

Level: L1

To verify this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator
ARCHIVED
2. Select Apps
3. Select Google Workspace
4. Select Gmail
5. Under Safety - Spoofing and authentication, set Protect against
domain spoofing based on similar domain names to checked
6. Set Action to Move email to spam
7. Select Save

## 3.1.3.4.3.2 Ensure protection against spoofing of employee names is enabled (Manual)

Level: L1

To verify this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator
ARCHIVED2. Select Apps
3. Select Google Workspace
4. Select Gmail
5. Under Safety - Spoofing and authentication, set Protect against
spoofing of employee names to checked
6. Set Action to Move email to spam
7. Select Save

## 3.1.3.4.3.3 Ensure protection against inbound emails spoofing your domain is enabled (Manual)

Level: L1

To configure this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator
ARCHIVED2. Select Apps
3. Select Google Workspace
4. Select Gmail
5. Under Safety - Spoofing and authentication, set Protect against
inbound emails spoofing your domain to checked
6. Set Action to Move email to spam
7. Select Save

## 3.1.3.4.3.4 Ensure protection against any unauthenticated emails is enabled (Manual)

Level: L1

To verify this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Apps
ARCHIVED
3. Select Google Workspace
4. Select Gmail
5. Under Safety - Spoofing and authentication, set Protect against
any unauthenticated emails to checked
6. Select Save

## 3.1.3.4.3.5 Ensure groups are protected from inbound emails spoofing your domain (Manual)

Level: L1

To configure this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator
ARCHIVED
2. Select Apps
3. Select Google Workspace
4. Select Gmail
5. Under Safety - Spoofing and authentication, set Protect your
Groups from inbound emails spoofing your domain to checked
6. Set Action to Move email to spam
7. Select Save

## 3.1.3.5.1 Ensure POP and IMAP access is disabled for all users (Manual)

Level: L2

To configure this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Apps
3. Select Google Workspace
4. Select Gmail
5. Under End User Access - POP and IMAP Access
6. Set Enable IMAP access for all users to unchecked
7. Set Enable POP access for all users to unchecked
8. Select Save

## 3.1.3.5.2 Ensure automatic forwarding options are disabled (Manual)

Level: L1

To verify this setting via the Google Workspace Admin Console:
ARCHIVED
1. Log in to https://admin.google.com as an administrator
2. Select Apps
3. Select Google Workspace
4. Select Gmail
5. Under End User Access - Automatic forwarding, set Allow users to
automatically forward incoming email to another address to
unchecked
6. Select Save

## 3.1.3.5.3 Ensure per-user outbound gateways is disabled (Manual)

Level: L1

To configure this setting via the Google Workspace Admin Console:
ARCHIVED
1. Log in to https://admin.google.com as an administrator
2. Select Apps
3. Select Google Workspace
4. Select Gmail
5. Under End User Access - Allow per-user outbound gateways, set
Allow users to send mail through an external SMTP server
when configuring a "from" address hosted outside your email
domain to unchecked
6. Select Save

## 3.1.3.5.4 Ensure external recipient warnings are enabled (Manual)

Level: L1

To configure external recipient warnings are enabled, use the Google Workspace
Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Apps
3. Select Google Workspace
4. Select Gmail
5. Select End User Access
6. Select Warn for external recipients
7. Set Highlight any external recipients in a conversation. Warn
users before they reply to email with external recipients
who aren't in their contacts. to checked
8. Select Save

## 3.1.3.6.1 Ensure enhanced pre-delivery message scanning is enabled (Manual)

Level: L1

To configure this setting via the Google Workspace Admin Console:
ARCHIVED
1. Log in to https://admin.google.com as an administrator
2. Select Apps
3. Select Google Workspace
4. Select Gmail
5. Select Spam, phishing, and malware
6. Select Enhanced pre-delivery message scanning.
7. Set Enables improved detection of suspicious content prior to
delivery to checked
8. Select Save

## 3.1.3.6.2 Ensure spam filters are not bypased for internal senders (Manual)

Level: L1

ARCHIVEDTo configure this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Apps
3. Select Google Workspace
4. Select Gmail
5. Select Spam, phishing, and malware
6. Under Spam, select Configure
7. Set Bypass spam filters for messages received from internal
senders. to unchecked
8. Select Save

## 3.1.3.7.1 Ensure comprehensive mail storage is enabled (Manual)

Level: L1

To configure this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Apps
3. Select Google Workspace
4. Select Gmail
5. Select Compliance
6. Select Comprehensive mail storage
7. Set Ensure that a copy of all sent and received mail is
stored in associated users' mailboxes to checked
8. Select Save

## 3.1.3.7.2 Ensure 'Send email over a secure TLS connection' Is Enabled (Manual)

Level: L1

To configure this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Apps
3. Select Google Workspace
4. Select Gmail
5. Select Compliance
6. Select Secure transport (TLS) compliance
7. Select Configure
8. Set Inbound - all messages and Outbound - all messages to
checked
9. Select Save
Note: Enabling the Inbound - all messages and Outbound - all messages
configurations will also, by default, enable Require CA-signed certificate
when delivering outbound messages to the TLS-enabled domains
specified above. This is not a required configuration, but it is recommended.

## 3.1.4.1.1 Ensure external filesharing in Google Chat and Hangouts is disabled (Manual)

Level: L1

To configure this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Apps
ARCHIVED
3. Select Google Chat and classic Hangouts
4. Select Chat File Sharing
5. Under Setting, set External filesharing to No files
6. Select Save

## 3.1.4.1.2 Ensure internal filesharing in Google Chat and Hangouts is disabled (Manual)

Level: L2

To configure this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Apps
ARCHIVED
3. Select Google Chat and classic Hangouts
4. Select Chat File Sharing
5. Under Setting, set Internal filesharing to No files
6. Select Save

## 3.1.4.2.1 Ensure Google Chat externally is restricted to allowed domains (Manual)

Level: L1

ARCHIVED
To configure this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Apps
3. Select Google Chat and classic Hangouts
4. Select External Chat Settings
5. Select Chat externally
6. Set Allow users to send messages outside \<company\> to ON
7. Set Only allow this for allowlisted domains to checked
8. Select Save

## 3.1.4.3.1 Ensure external spaces in Google Chat and Hangouts are restricted (Manual)

Level: L1

ARCHIVED
To verify this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Apps
3. Select Google Chat and classic Hangouts
4. Select External Spaces
5. Under Setting, set Allow users at \<domain\> to create and join
spaces with people outside their organization to ON
6. Set Only allow users to add people from allowlisted domains to
checked
7. Select Save

## 3.1.4.4.1 Ensure allow users to install Chat apps is disabled (Manual)

Level: L1

To configure this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Apps
3. Select Google Chat and classic Hangouts
4. Select Chat apps
5. Under Chat apps access settings, set Allow users to install
Chat apps to OFF
6. Select Save

## 3.1.4.4.2 Ensure allow users to add and use incoming webhooks is disabled (Manual)

Level: L1

To configure this setting via the Google Workspace Admin Console:
ARCHIVED
1. Log in to https://admin.google.com as an administrator
2. Select Apps
3. Select Google Chat and classic Hangouts
4. Select Chat apps
5. Under Chat apps access settings, set Allow users to add and use
incoming webhooks to OFF

## 3.1.6.1 Ensure accessing groups from outside this organization is set to private (Manual)

Level: L1

To configure this setting via the Google Workspace Admin Console:
ARCHIVED
1. Log in to https://admin.google.com as an administrator
2. Select Apps
3. Select Google Workspace
4. Select Groups for Business
5. Select Sharing options
6. Set Accessing groups from outside this organization to Private
7. Select Save

## 3.1.6.2 Ensure creating groups is restricted (Manual)

Level: L1

To configure this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Apps
3. Select Google Workspace
4. Select Groups for Business
5. Select Creating groups
6. Select Only organization admins can create groups
7. Set Group owners can allow external members Organization
admins can always add external members to unchecked
8. Set Group owners can allow incoming email from outside the
organization to unchecked
9. Select Save

## 3.1.6.3 Ensure default for permission to view conversations is restricted (Manual)

Level: L1

To configure this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator
ARCHIVED
2. Select Apps
3. Select Google Workspace
4. Select Groups for Business
5. Select Sharing options
6. Set Default for permission to view conversations to All group
members
7. Select Save

## 3.1.7.1 Ensure service status for Google Sites is set to off (Manual)

Level: L1

To configure this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator
ARCHIVED
2. Select Apps
3. Select Google Workspace
4. Select Sites
5. Select Service status
6. Set Service status to OFF for everyone
7. Select Save

## 3.1.8.1 Ensure access to external Google Groups is OFF for Everyone (Manual)

Level: L1

To configure this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Apps
3. Select Google Workspace
4. Select `Additional Google services
5. Scroll down to Google Groups
6. Set it to OFF for everyone
7. Select Save

## 3.1.9.1.1 Ensure users access to Google Workspace Marketplace apps is restricted (Manual)

Level: L1

To configure this setting via the Google Workspace Admin Console:
ARCHIVED
1. Log in to https://admin.google.com as an administrator
2. Select Apps
3. Select Google Workspace Marketplace apps
4. Select Settings
5. Under Manage Google Workspace Marketplace allowlist access,
set Settings to install third-party Google Workspace
Marketplace apps: to Allow users to install and run only
selected apps from the Marketplace
6. Select Save

## 4.1.1.1 Ensure 2-Step Verification (Multi-Factor Authentication) is enforced for all users in administrative roles (Manual)

Level: L1

To verify this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Go to Security and click on 2-Step Verification
3. Select the appropriate group with ALL ADMIN ROLES -- Create this group if
needed
4. Under Authentication, set Allow users to turn on 2-Step
Verification to checked
5. Set Enforcement to On
6. Set New user enrollment period is set to 2 weeks
7. Under Frequency, set Allow user to trust device to unchecked
8. Under Methods, set Any except verification codes via text,
phone call to selected
9. Select Save
ARCHIVEDDefault Value:
Allow users to turn on 2-Step Verification is checked
Enforcement is Off
New user enrollment period is None
Frequency - Allow user to trust device is checked
Methods is Any

## 4.1.1.2 Ensure hardware security keys are used for all users in administrative roles and other high-value accounts (Manual)

Level: L2

To configure this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Go to Security and click on Authentication
3. Under Authentication, select 2-Step Verification
4. Select the option to Allow users to turn on 2-Step Verification
5. Under Enforcement, enable either 'On' or else 'On from' and configure a
valid date
6. Under Methods, select Only security key to force the use of a security key
7. Under 2-Step Verification policy suspension grace period,
select 1 day
8. Under Security codes, select Don't allow users to generate
security codes
9. Select Save
ARCHIVED

## 4.1.1.3 Ensure 2-Step Verification (Multi-Factor Authentication) is enforced for all users (Manual)

Level: L1

To configure this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Security
3. Select 2-Step Verification
4. Under Authentication, check - Allow users to turn on 2-Step
Verification
5. Set Enforcement to On
6. Set New user enrollment period to 2 weeks
7. Under Frequency, uncheck - Allow user to trust device
8. Under Methods, select - Any except verification codes via text,
phone call
9. Select Save

## 4.1.2.1 Ensure Super Admin account recovery is disabled (Manual)

Level: L2

To configure this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator.
2. Select Security.
3. Select Authentication.
4. Under Account recovery select Super admin account recovery.
5. Set Allow super admins to recover their account to unchecked
6. Click Save

## 4.1.2.2 Ensure User account recovery is enabled (Manual)

Level: L1

To configure this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator.
2. Select Security.
3. Select User account recovery
4. Select either the pencil icon or the setting itself.
5. Set Allow users and non-super admins to recover their account
to checked.
6. Select Save.

## 4.1.3.1 Ensure Advanced Protection Program is configured (Manual)

Level: L2

To verify this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Security
3. Select Advanced Protection Program
4. Under Enrollment - Allow users to enroll in the Advanced
Protection Program, set Enable user enrollment to selected for the
desired organizational unit or group
5. Under Security Codes, set Do not allow users to generate
security codes to selected for the desired organizational unit or group
6. Select Save

## 4.1.4.1 Ensure login challenges are enforced (Manual)

Level: L2

To configure this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Security
3. Select Login Challenges
4. Under Post-SSO verification, set Logins using SSO are subject
to additional verifications (if appropriate) and 2-Step
Verification (if configured) is checked
5. Select Save
6. Under Login challenges, set Use employee ID to keep my users
more secure to unchecked
7. Select Save

## 4.1.5.1 Ensure password policy is configured for enhanced security (Manual)

Level: L1

To configure this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Security
3. Select Password management
4. Under Strength, set Enforce strong passwords to checked
5. Under Length, set Minimum Length to 14 or greater
6. Under Strength and Length enforcement, set Enforce password
policy at next sign-in is checked
7. Under Reuse, set Allow password reuse to unchecked
8. Under Expiration, set Password reset frequency to 365 Days
9. Select Save

## 4.2.1.1 Ensure application access to Google services is restricted (Manual)

Level: L2

To configure this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Security
3. Select Access and Data Control
4. Select API Controls, then select App access control
5. Under Overview, select MANAGE GOOGLE SERVICES
6. Select ALL applicable Google Services
7. Click Change access
8. Select Restricted: Only trusted apps can access a service

## 4.2.1.2 Review third-party applications periodically (Manual)

Level: L2

To configure this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Security
ARCHIVED
3. Select Access and Data Control
4. Select API Controls, then select App access control
5. Under Overview, select MANAGE THIRD-PARTY APP ACCESS
6. Select Change Access for the application you wish to remove
7. Select Blocked: Can't access any Google service
8. Log in to the Google Cloud Platform - Resource Manager
https://console.cloud.google.com/cloud-resource-manager as an
administrator
9. Now Delete the desired application

## 4.2.1.3 Ensure internal apps can access Google Workspace APIs (Manual)

Level: L1

To configure this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Security
3. Select Access and Data Control
ARCHIVED
4. Select API Controls, then select App access control
5. Under Settings, select Trust internal, domain-owned apps
6. Select Save

## 4.2.1.4 Review domain-wide delegation for applications periodically (Manual)

Level: L2

To configure this setting via the Google Workspace Admin Console:
ARCHIVED1. Log in to https://admin.google.com as an administrator
2. Select Security
3. Select Access and Data Control
4. Select API Controls
5. Under Domain wide delegation, select MANAGE DOMAIN WIDE
DELEGATION
6. Select Change Access for the application you wish to remove
7. Now Delete the desired application

## 4.2.2.1 Ensure blocking access from unapproved geographic locations (Manual)

Level: L1

To configure this setting via the Google Workspace Admin Console:
Create an appropriate Access Level
1. Log in to https://admin.google.com as an administrator
2. Select Security
3. Select Access and Data Control
4. Select Context-Aware Access
5. Select Access levels
6. Select Create Access Level
7. Under Details - Name the Access Level (Suggested using a clear name - ex.
"Restrict to USA")
8. Under Conditions - Select Basic
9. Under Condition 1 - Select Meet attributes
10. Under Condition 1 - Select Add Attribute
11. Click on the Add Attribute drop-down box and select Geographic origin
12. Click on the far right drop-down box and select the region, or regions, to be
allowed (ex. United States)
13. Click Save
Assign the defined Access Level has been assigned to the application(s) that
need the restriction
1. Log in to https://admin.google.com as an administrator
2. Select Security
3. Select Access and Data Control
4. Select Context-Aware Access
5. Select Assign access levels
6. For each application listed that needs this restriction, select Assign
7. Under, Access is granted when a user meets conditions in at
ARCHIVEDleast one of the selected access levels, ensure the previously
named Access Level (ex. "Restrict to USA") is checked
8. Also, ensure Apply to Google desktop and mobile apps is checked
NOTE: CIS recommends geographically restricting assess to the following Google
applications at minimum:
1. Admin Console
2. Drives and Docs
3. Gmail
4. Google Vault

## 4.2.3.1 Ensure DLP policies for Google Drive are configured (Manual)

Level: L1

To configure this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Security
3. Select Access and Data Control
4. Select Data protection
5. Select Manage Rules
6. Select ADD RULE, then select either New rule or New rule from template
New rule
Examples can be found here.
1. Set the rule Name
2. Optionally - Set the rule Description
3. Set the Scope as appropriate
4. Select Continue
5. Set Triggers by checking - File modified under Google Drive
6. Select ADD CONDITION and configure values (Field, Comparison
Operator, Content to match) - Repeat as appropriate
7. Select Continue
8. Under Actions, select the desired action to take for each incident
9. Under Alerting, select the desired severity level
10. Under Alerting, Select - Send to alert center
11. Select Continue
12. Select Create
New rule from template
1. Select the desired rule template
2. Optionally set the Name as desired
ARCHIVED3. Optionally set the `Description as desired
4. Set the Scope as appropriate
5. Select Continue
6. Modify preconfigured Conditions as desired, or add additional conditions
7. Select Continue
8. Under Alerting, Select - Send to alert center
9. Select Continue
10. Select Create

## 4.2.4.1 Ensure Google session control is configured (Manual)

Level: L1

To verify this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Security
3. Select Access and Data Control
4. Select Google session control
5. Set Web session duration to 12 hours or less
6. Select Save

## 4.2.5.1 Ensure Google Cloud session control is configured (Manual)

Level: L2

To configure this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Security
3. Select Access and Data Control
4. Select Google Cloud session control
5. Under Reauthentication policy, set Require reauthentication to
selected and Exempt Trusted apps is unchecked
6. Set Reauthentication frequency to 16 hours (recommended)
7. Set Reauthentication method to Security key
8. Select Override

## 4.2.6.1 Ensure less secure app access is disabled (Manual)

Level: L1

ARCHIVED
To configure this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator
2. Select Security
3. Select Access and Data Control
4. Select Less secure apps
5. Select Disable access to less secure apps (Recommended)
6. Click Save to commit this configuration change.

## 4.3.1 Ensure the Dashboard is reviewed regularly for anomalies (Manual)

Level: L1

The remediation for any anomalies in the various fields varies widely (different sections
of the Google Workspace Admin UI). Please refer to Google's documentation for
specifics (here).
NOTE: Many of these settings will be remedied by implementing other sections of this
Benchmark. For example, an Admin not enrolled in 2-Step Verification can be remedied
by implementing the Remediation procedure for the recommendation Ensure 2-Step
Verification (Multi-Factor Authentication) is enforced for all users in
administrative roles.

## 4.3.2 Ensure the Security health is reviewed regularly for anomalies (Manual)

Level: L1

The remediation for any anomalies in the various settings varies widely (different
sections of the Google Workspace Admin UI). Please refer to Google's documentation
for specifics (here).
NOTE: Many of these settings will be remedied by implementing other sections of this
Benchmark. For example, an Admin not enrolled in 2-Step Verification can be remedied
by implementing the Remediation procedure for the recommendation Ensure 2-Step
Verification (Multi-Factor Authentication) is enforced for all users in
administrative roles.

## 5.1.1.1 Ensure the App Usage Report is reviewed regularly for anomalies (Manual)

Level: L1

The remediation for any anomalies in the various fields varies widely (different sections
of the Google Workspace Admin UI). Please refer to Google's documentation for
specifics (here).
NOTE: Many of these settings will be remedied by implementing other sections of this
Benchmark. For example, an Admin showing recent Gmail (IMAP) - last used time
and/or Gmail (POP) - last used time can be remedied by implementing the Remediation
procedure for the recommendation Ensure POP and IMAP access is disabled for all
ARCHIVED
users.

## 5.1.1.2 Ensure the Security Report is reviewed regularly for anomalies (Manual)

Level: L1

The remediation for any anomalies in the various fields varies widely (different sections
of the Google Workspace Admin UI). Please refer to Google's documentation for
specifics (here).
NOTE: Many of these settings will be remedied by implementing other sections of this
Benchmark. For example, an Admin not enrolled in 2-Step Verification can be remedied
by implementing the Remediation procedure for the recommendation Ensure 2-Step
Verification (Multi-Factor Authentication) is enforced for all users in
administrative roles.

## 6.1 Ensure User's password changed is configured (Manual)

Level: L1

To verify this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator.
2. Select Rules
3. Under Google protects you by default select View list.
4. Scroll to User's password changed and select it.
5. Within the Actions pane, click the edit pencil on the right side of the pane.
6. Select Send to alert center (This will result in the alert being set to On).
7. Set the alert severity to Medium
8. To enable emails when this alert condition is met, select Send email
notifications. Once enabled, the All super administrators option is
selected by default.
9. Click Review to confirm the values.
10. Click Update Rule.
11. Confirm that the User's password changed shows an Alert status of On in
the list.

## 6.2 Ensure Government-backed attacks is configured (Manual)

Level: L1

To verify this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator.
2. Select Rules
3. Under Google protects you by default select View list.
4. Scroll to Government-backed attacks and select it.
5. Within the Actions pane, click the edit pencil on the right side of the pane.
6. Select Send to alert center (This will result in the alert being set to On).
7. Set the alert severity to High
8. To enable emails when this alert condition is met, select Send email
notifications. Once enabled, the All super administrators option is
selected by default.
9. Click Review to confirm the values.
10. Click Update Rule.
11. Confirm that the Government-backed attacks shows an Alert status of On in
the list.

## 6.3 Ensure User suspended due to suspicious activity is configured (Manual)

Level: L1

To verify this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator.
2. Select Rules
3. Under Google protects you by default select View list.
4. Scroll to User suspended due to suspicious activity and select it.
5. Within the Actions pane, click the edit pencil on the right side of the pane.
6. Select Send to alert center (This will result in the alert being set to On).
7. Set the alert severity to High
8. To enable emails when this alert condition is met, select Send email
notifications. Once enabled, the All super administrators option is
selected by default.
9. Click Review to confirm the values.
10. Click Update Rule.
11. Confirm that the User suspended due to suspicious activity shows
an Alert status of On in the list.

## 6.4 Ensure User granted Admin privilege is configured (Manual)

Level: L1

To verify this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator.
2. Select Rules
3. Under Google protects you by default select View list.
4. Scroll to User granted Admin privilege and select it.
5. Within the Actions pane, click the edit pencil on the right side of the pane.
6. Select Send to alert center (This will result in the alert being set to On).
7. Set the alert severity to Medium
8. To enable emails when this alert condition is met, select Send email
notifications. Once enabled, the All super administrators option is
selected by default.
9. Click Review to confirm the values.
10. Click Update Rule.
11. Confirm that the User granted Admin privilege shows an Alert status of
On in the list.

## 6.5 Ensure Suspicious programmatic login is configured (Manual)

Level: L1

To verify this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator.
2. Select Rules
3. Under Google protects you by default select View list.
4. Scroll to Suspicious programmatic login and select it.
5. Within the Actions pane, click the edit pencil on the right side of the pane.
6. Select Send to alert center (This will result in the alert being set to On).
7. Set the alert severity to Low
8. To enable emails when this alert condition is met, select Send email
notifications. Once enabled, the All super administrators option is
selected by default.
9. Click Review to confirm the values.
10. Click Update Rule.
11. Confirm that the Suspicious programmatic login shows an Alert status of
On in the list.

## 6.6 Ensure Suspicious login is configured (Manual)

Level: L1

To verify this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator.
2. Select Rules
3. Under Google protects you by default select View list.
4. Scroll to Suspicious login and select it.
5. Within the Actions pane, click the edit pencil on the right side of the pane.
6. Select Send to alert center (This will result in the alert being set to On).
7. Set the alert severity to Low
8. To enable emails when this alert condition is met, select Send email
notifications. Once enabled, the All super administrators option is
selected by default.
9. Click Review to confirm the values.
10. Click Update Rule.
11. Confirm that the Suspicious login shows an Alert status of On in the list.

## 6.7 Ensure Leaked password is configured (Manual)

Level: L1

To verify this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator.
2. Select Rules
3. Under Google protects you by default select View list.
4. Scroll to Leaked password and select it.
5. Within the Actions pane, click the edit pencil on the right side of the pane.
6. Select Send to alert center (This will result in the alert being set to On).
7. Set the alert severity to High
8. To enable emails when this alert condition is met, select Send email
notifications. Once enabled, the All super administrators option is
selected by default.
9. Click Review to confirm the values.
10. Click Update Rule.
11. Confirm that the Leaked password shows an Alert status of On in the list.

## 6.8 Ensure Gmail potential employee spoofing is configured (Manual)

Level: L1

To verify this setting via the Google Workspace Admin Console:
1. Log in to https://admin.google.com as an administrator.
2. Select Rules
3. Under Google protects you by default select View list.
4. Scroll to Gmail potential employee spoofing and select it.
5. Within the Actions pane, click the edit pencil on the right side of the pane.
6. Select Send to alert center (This will result in the alert being set to On).
7. Set the alert severity to Medium
8. To enable emails when this alert condition is met, select Send email
notifications. Once enabled, the All super administrators option is
selected by default.
9. Click Review to confirm the values.
10. Click Update Rule.
11. Confirm that the Gmail potential employee spoofing shows an Alert
status of On in the list.
