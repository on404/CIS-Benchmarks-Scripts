# Remediation steps - CIS Microsoft Office Outlook 2013 Benchmark v1.1.0 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1.2.3 Ensure 'Authentication with Exchange server.' is set to 'Enabled:Kerberos/NTLM Password Authentication' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Enabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Account Settings\Exchange\Authentication with Exchange Server
```

Then set the Select the authentication with Exchange server. option to
Kerberos/NTLM Password Authentication.

## 1.1.2.4 Ensure 'Automatically configure profile based on Active Directory Primary SMTP address' is set to Enabled (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Enabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Account Settings\Exchange\Automatically configure profile based on Active Directory Primary SMTP address
```

## 1.1.2.5 Ensure 'Do not allow users to change permissions on folders' is set to Enabled (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Enabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Account Settings\Exchange\Do not allow users to change permissions on folders
```

## 1.1.2.6 Ensure 'Enable RPC encryption' is set to Enabled (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Enabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Account Settings\Exchange\Enable RPC encryption
```

## 1.1.5.1 Ensure 'Automatically download attachments' is set to Disabled (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Disabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Account Settings\Internet Calendars\Automatically download attachments
```

## 1.1.5.2 Ensure 'Do not include Internet Calendar integration in Outlook' is set to Enabled (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Enabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Account Settings\Internet Calendars\Do not include Internet Calendar integration in Outlook
```

## 1.1.6.1 Ensure 'Download full text of articles as HTML attachments' is set to Disabled (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Disabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Account Settings\RSS Feeds\Download full text of articles as HTML attachments
```

## 1.1.6.2 Ensure 'Synchronize Outlook RSS Feeds with Common Feed List' is set to Disabled (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Disabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Account Settings\RSS Feeds\Synchronize Outlook RSS Feeds with Common Feed List
```

## 1.1.6.3 Ensure 'Turn Off RSS Feature' is set to Enabled (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Enabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Account Settings\RSS Feeds\Turn Off RSS Feature
```

## 1.6.1 Ensure 'Check to disable users from adding entries to server list' is set to Enabled:Publish default, disallow others (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Enabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Meeting Workspace\Disable user entries to server list\Disable user entries to server list
```

Then set the Check to disable users from adding entries to server list option to
Publish default, disallow others.

## 1.8.2.1 Ensure 'PST Null Data On Delete' is set to Enabled (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Enabled.

```text
User Configuration<span>\Administrative Templates\Microsoft Outlook 2013\Miscellaneous\PST Settings</span>
```

## 1.9.4.2.2 Ensure ' Outlook Rich Text Options' is set to Enabled (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Enabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Outlook Options\Mail Format\Internet Formatting\Outlook Rich Text Options
```

## 1.9.4.2.3 Ensure 'Plain Text Options' is set to Disabled (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Disabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Outlook Options\Mail Format\Internet Formatting\Plain text options\: Encode attachments in UUENCODE format
```

## 1.9.4.4 Ensure 'Do not allow signatures for e-mail messages' to 'Disabled' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Disabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Outlook Options\Mail Format\Do not allow signatures for e-mail messages
```

## 1.9.6.1.2 Ensure 'Do not allow folders in non-default stores to be set as folder home pages' is set to Enabled (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Enabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Outlook Options\Other\Advanced\Do not allow folders in non-default stores to be set as folder home pages
```

## 1.9.6.1.3 Ensure 'Do not allow Outlook object model scripts to run for public folders' is set to Enabled (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Enabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Outlook Options\Other\Advanced\Do not allow Outlook object model scripts to run for public folders
```

## 1.9.6.1.4 Ensure 'Do not allow Outlook object model scripts to run for shared folders' is set to Enabled (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Enabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Outlook Options\Other\Advanced\Do not allow Outlook object model scripts to run for shared folders
```

## 1.9.6.1.5 Ensure 'Use Unicode format when dragging e-mail message to file system' is set to Disabled (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Disabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Outlook Options\Other\Advanced\Use Unicode format when dragging e-mail message to file system
```

## 1.9.6.3 Ensure 'Make Outlook the default program for E-mail, Contacts, and Calendar' is set to Enabled (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Enabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Outlook Options\Other\Make Outlook the default program for E-mail, Contacts, and Calendar
```

## 1.9.8.1.2.1 Ensure 'Access to published calendars' is set to Enabled (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Enabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Outlook Options\Preferences\Calendar Options\Office.com Sharing Service\Access to published calendars
```

## 1.9.8.1.2.2 Ensure 'Prevent publishing to a DAV server' is set to Enabled (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Enabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Outlook Options\Preferences\Calendar Options\Office.com Sharing Service\Prevent publishing to a DAV server
```

## 1.9.8.1.2.3 Ensure 'Prevent publishing to Office.com' is set to Enabled (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Enabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Outlook Options\Preferences\Calendar Options\Office.com Sharing Service\Prevent publishing to Office.com
```

## 1.9.8.1.2.4 Ensure 'Restrict level of calendar details users can publish' is set to Enabled:Disables 'Full details' and 'Limited details' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Enabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Outlook Options\Preferences\Calendar Options\Office.com Sharing Service\Restrict level of calendar details users can publish
```

Then set the Restrict level of calendar details users can publish option to
Disables 'Full details' and 'Limited details'.

## 1.9.8.1.2.5 Ensure 'Restrict upload method' is set to Enabled (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Enabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Outlook Options\Preferences\Calendar Options\Office.com Sharing Service\Restrict upload method
```

## 1.9.8.3.3 Ensure 'Read e-mail as plain text' is set to Enabled (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Enabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Outlook Options\Preferences\E-mail Options\Read e-mail as plain text
```

## 1.9.8.3.4 Ensure 'Read signed e-mail as plain text' is set to Enabled (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Enabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Outlook Options\Preferences\E-mail Options\Read signed e-mail as plain text
```

## 1.9.8.4.1 Ensure 'Add e-mail recipients to users' Safe Senders Lists' is set to Disabled (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Disabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Outlook Options\Preferences\Junk E-mail\Add e-mail recipients to users' Safe Senders Lists
```

## 1.9.8.4.2 Ensure 'Hide Junk Mail UI' is set to Disabled (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Disabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Outlook Options\Preferences\Junk E-mail\Hide Junk Mail UI
```

## 1.9.8.4.3 Ensure 'Junk E-mail protection level: Select level:' is set to Enabled:High (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Enabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Outlook Options\Preferences\Junk E-mail\Junk E-mail protection level
```

Then set the Junk E-mail protection level: Select level: option to High.

## 1.9.8.4.4 Ensure 'Trust e-mail from contacts' is set to Enabled (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Enabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Outlook Options\Preferences\Junk E-mail\Trust e-mail from contacts
```

## 1.9.11 Ensure 'Internet and Network Paths into Hyperlinks' is set to Disabled (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Disabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Outlook Options\Internet and Network Paths into Hyperlinks
```

## 1.10.1 Ensure 'Do Not Download Photos from Active Directory' is set to Enabled (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Enabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Outlook Social Connector\Do Not Download Photos from Active Directory
```

## 1.10.2 Ensure 'Turn Off Outlook Social Connector" is set to Enabled (Manual)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Enabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Outlook Social Connector\Turn Off Outlook Social Connector
```

## 1.13.1.1 Ensure 'Automatically download content for e-mail from people in Safe Senders and Safe Recipients Lists' is set to Disabled (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Disabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Security\Automatic Picture Download Settings\Automatically download content for e-mail from people in Safe Senders and Safe Recipients Lists
```

## 1.13.1.2 Ensure 'Block Trusted Zones' is set to Enabled (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Enabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Security\Automatic Picture Download Settings\Block Trusted Zones
```

## 1.13.1.3 Ensure 'Display pictures and external content in HTML e-mail' is set to Enabled (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Enabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Security\Automatic Picture Download Settings\Display pictures and external content in HTML e-mail
```

## 1.13.1.4 Ensure 'Do not permit download of content from safe zones' is set to Disabled (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Disabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Security\Automatic Picture Download Settings\Do not permit download of content from safe zones
```

## 1.13.2.1.1 Ensure 'Attachment Secure Temporary Folder' is set to Disabled (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Disabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Security\Cryptography\Signature Status dialog box\Attachment Secure Temporary Folder
```

## 1.13.2.1.2 Ensure 'Missing CRLs' is set to Enabled:Error (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Enabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Security\Cryptography\Signature Status dialog box\Missing CRLs
```

Then set the Indicate a missing CRL as a(n): option to Error.

## 1.13.2.1.3 Ensure 'Missing Root Certificates' is set to Enabled:Warning (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Enabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Security\Cryptography\Signature Status dialog box\Missing root certificates
```

Then set the Indicate a missing root certificate as a(n): option to Warning.

## 1.13.2.1.4 Ensure 'Promote Level 2 errors as errors, not warnings' is set to Disabled (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Disabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Security\Cryptography\Signature Status dialog box\Promote Level 2 errors as errors, not warnings
```

## 1.13.2.1.5 Ensure 'Retrieving CRLs (Certificate Revocation Lists)' is set to Enabled:When online always retrieve the CRL (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Enabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Security\Cryptography\Signature Status dialog box\Retrieving CRLs (Certificate Revocation Lists)
```

Then set the . . . option to When online always retrieve the CRL.

## 1.13.2.2 Ensure 'Do not display 'Publish to GAL' button' is set to Enabled (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Enabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Security\Cryptography\Do not display 'Publish to GAL' button
```

## 1.13.2.3 Ensure 'Do not provide Continue option on Encryption warning dialog boxes' is set to Enabled (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Enabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Security\Cryptography\Do not provide Continue option on Encryption warning dialog boxes
```

## 1.13.2.4 Ensure 'Message Formats' is set to Enabled:S/MIME and Fortezza (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Enabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Security\Cryptography\Message Formats
```

Then set the Support the following message formats: option to S/MIME and
Fortezza.

## 1.13.2.5 Ensure 'Minimum Encryption Settings:' is set to Enabled:168 (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Enabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Security\Cryptography\Minimum encryption settings
```

Then set the Minimum key size (in bits): option to 168.

## 1.13.2.6 Ensure 'S/MIME interoperability with external clients' is set to Enabled:Handle internally (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Enabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Security\Cryptography\S/MIME interoperability with external clients
```

Then set the Behavior for handling S/MIME messages: option to Handle internally.

## 1.13.2.7 Ensure 'S/MIME receipt requests behavior' is set to Enabled:Never send S/MIME receipts (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Enabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Security\Cryptography\S/MIME receipt requests behavior
```

Then set the Handle messages with S/MIME receipt requests in the following
manner: option to Never send S/MIME receipts.

## 1.13.2.8 Ensure 'Send all signed messages as clear signed messages' is set to Enabled (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Enabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Security\Cryptography\Send all signed messages as clear signed messages
```

## 1.13.2.9 Ensure 'Signature Warning' is set to Enabled:Always warn about invalid signatures (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Enabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Security\Cryptography\Signature Warning
```

Then set the Signature Warning option to Always warn about invalid signatures.

## 1.13.3.1.1 Ensure 'Allow users to demote attachments to Level 2' is set to Disabled (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Disabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Security\Security Form Settings\Attachment Security\Allow users to demote attachments to Level 2
```

## 1.13.3.1.2 Ensure 'Display Level 1 attachments' is set to Disabled (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Disabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Security\Security Form Settings\Attachment Security\Display Level 1 attachments
```

## 1.13.3.1.3 Ensure 'Do not prompt about Level 1 attachments when closing an item' is set to Disabled (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Disabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Security\Security Form Settings\Attachment Security\Do not prompt about Level 1 attachments when closing an item
```

## 1.13.3.1.4 Ensure 'Do not prompt about Level 1 attachments when sending an item' is set to Disabled (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Disabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Security\Security Form Settings\Attachment Security\Do not prompt about Level 1 attachments when sending an item
```

## 1.13.3.1.5 Ensure 'Remove file extensions blocked as Level 1' is set to Disabled (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Disabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Security\Security Form Settings\Attachment Security\Remove file extensions blocked as Level 1\: Removed Extensions:
```

## 1.13.3.1.6 Ensure 'Remove file extensions blocked as Level 2' is set to Disabled (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Disabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Security\Security Form Settings\Attachment Security\Remove file extensions blocked as Level 2\: Removed Extensions:
```

## 1.13.3.2.1 Ensure 'Allow scripts in one-off Outlook forms' is set to Disabled (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Disabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Security\Security Form Settings\Custom Form Security\Allow scripts in one-off Outlook forms
```

## 1.13.3.2.2 Ensure 'Outlook Object Model Custom Actions Execution Prompt' is set to Enabled:Automatically Deny (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Enabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Security\Security Form Settings\Custom Form Security\Set Outlook object model custom actions execution prompt\Set Outlook object model custom actions execution prompt
```

Then set the When executing a custom action: option to Automatically Deny.

## 1.13.3.3.1.1 Ensure 'Configure Trusted Add-ins' to 'Disabled' (Manual)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Disabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Security\Security Form Settings\Programmatic Security\Trusted Add-ins\Configure trusted add-ins
```

## 1.13.3.3.2 Ensure 'Configure Outlook object model prompt when accessing an address book: Guard behavior:' is set to Enabled:Automatically Deny (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Enabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Security\Security Form Settings\Programmatic Security\Configure Outlook object model prompt when accessing an address book
```

Then set the Configure Outlook object model prompt when accessing an address
book: ``Guard behavior: option to Automatically Deny.

## 1.13.3.3.3 Ensure 'Configure Outlook object model prompt When accessing the Formula property of a UserProperty object: Guard behavior:' is set to Enabled:Automatically Deny (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Enabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Security\Security Form Settings\Programmatic Security\Configure Outlook object model prompt When accessing the Formula property of a UserProperty object
```

Then set the Configure Outlook object model prompt When accessing the Formula
property of a UserProperty object: ``Guard behavior: option to Automatically
Deny.

## 1.13.3.3.4 Ensure 'Configure Outlook object model prompt when executing Save As: Guard behavior:' is set to Enabled:Automatically Deny (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Enabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Security\Security Form Settings\Programmatic Security\Configure Outlook object model prompt when executing Save As
```

Then set the Configure Outlook object model prompt when executing Save As:
``Guard behavior: option to Automatically Deny.

## 1.13.3.3.5 Ensure 'Configure Outlook object model prompt when reading address information: Guard behavior:' is set to Enabled:Automatically Deny (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Enabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Security\Security Form Settings\Programmatic Security\Configure Outlook object model prompt when reading address information
```

Then set the Configure Outlook object model prompt when reading address
information: Guard behavior: option to Automatically Deny.

## 1.13.3.3.6 Ensure 'Configure Outlook object model prompt when responding to meeting and task requests: Guard behavior:' is set to Enabled:Automatically Deny (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Enabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Security\Security Form Settings\Programmatic Security\Configure Outlook object model prompt when responding to meeting and task requests\Configure Outlook object model prompt when responding to meeting and task requests
```

Then set the Configure Outlook object model prompt when responding to meeting
and task requests: ``Guard behavior: option to Automatically Deny.

## 1.13.3.3.7 Ensure 'Configure Outlook object model prompt when sending mail: Guard behavior:' is set to Enabled:Automatically Deny (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Enabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Security\Security Form Settings\Programmatic Security\Configure Outlook object model prompt when sending mail
```

Then set the Configure Outlook object model prompt when sending mail: ``Guard
behavior: option to Automatically Deny.

## 1.13.3.4 Ensure 'Outlook Security Mode' is set to Enabled (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Enabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Security\Security Form Settings\Outlook Security Mode
```

Then set the Outlook Security Policy: option to Use Outlook Security Group
Policy.

## 1.13.4.1 Ensure 'Allow hyperlinks in suspected phishing e- mail messages' is set to Disabled (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Disabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Security\Trust Center\Allow hyperlinks in suspected phishing e-mail messages
```

## 1.13.4.2 Ensure 'Apply macro security settings to macros, add-ins and additional actions' is set to Enabled (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Enabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Security\Trust Center\Apply macro security settings to macros, add-ins and additional actions
```

## 1.13.4.3 Ensure 'Security Ensureting for Macros' is set to Enabled:Never warn, disable all (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Enabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Security\Trust Center\Security setting for macros
```

Then set the Security Level option to Never warn, disable all.

## 1.13.5 Ensure 'Allow Active X One Off Forms' is set to Enabled:Load only Outlook Controls (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Enabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Security\Allow Active X One Off Forms
```

Then set the Allow Active X One Off Forms option to Load only Outlook Controls.

## 1.13.6 Ensure 'Configure Add-In Trust Level' is set to Enabled:Trust all loaded and installed COM addins (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Enabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Security\Configure Add-In Trust Level
```

Then set the Configure Add-In Trust Level option to Trust all loaded and
installed COM addins.

## 1.13.7 Ensure 'Disable 'Remember password' for Internet e- mail accounts' is set to Enabled (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Enabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Security\Disable 'Remember password' for Internet e-mail accounts
```

## 1.13.8 Ensure 'Do not automatically sign replies' is set to Enabled (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Enabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Security\Do not automatically sign replies
```

## 1.13.9 Ensure 'Prevent users from customizing attachment security settings' is set to Enabled (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Enabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Security\Prevent users from customizing attachment security settings
```

## 1.13.10 Ensure "Prompt User To Choose Security Settings If Default settings Fail' is set to Disabled (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Disabled.

```text
User Configuration\Administrative Templates\Microsoft Outlook 2013\Security\Prompt User To Choose Security Settings If Default Settings Fail
```
