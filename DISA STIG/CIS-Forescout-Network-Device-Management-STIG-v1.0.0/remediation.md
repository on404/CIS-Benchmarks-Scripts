# Remediation steps - CIS Forescout Network Device Management STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 FORE-NM-000010 Forescout must limit the number of concurrent sessions to one for each administrator account. (Manual)

Level: CAT III

Configure Forescout to require a limit of one session per user.
1. Log on to the Forescout Administrator UI.
2. From the menu, select Tools \>\> Options \>\> CounterAct user profiles \>\>
Password and Sessions \>\> Session.
3. Check "allow only one login session per user".
4. Select the "Terminate existing session upon new login" radio button.
5. Select "Console and web portal sessions cannot exist concurrently".

## 1.2 FORE-NM-000020 Forescout must terminate the account of last resort password when members with access to the password leave the group. (Manual)

Level: CAT II

Establish and document a procedure that requires the changing of the account of last
resort and root account password when users with knowledge of the password leave
the group.
To change the password:
1. Log on to the Forescout Administrator UI.
2. From the menu, select Tools \>\> Options \>\> Console Preferences \>\> Password
and Sessions.
3. Click the Password tab.
4. Click "User must change password at next logon if changed by admin user".
5. Note: the next time the account of last resort is accessed, the user will be
prompted to change their password.
Note: Use of a cryptographically generated password is recommended. Password must
be stored in a locked safe and used only when necessary since individual accounts are
required to be used to ensure non-repudiation.

## 1.3 FORE-NM-000030 Forescout must be configured with only one web account and one CLI account of last resort with limited access and used only when the authentication server is unavailable. (Manual)

Level: CAT II

There are two default accounts of last resort. The CLIAdmin root account can only be
used to access Forescout with the CLI. Accounts created in CounterACT user profile in
the management console do not have access to login to the CLI. The default console
account "Admin" allows access only to the management console. These accounts can
be used as the accounts of last resort or two other accounts may be created for this
purpose as long as a strong password that meets DoD requirements is used for both.
1. Log on to the Forescout Administrator UI.
2. From the menu, select Tools \>\> Options \>\> CounterACT user profiles.
Remove unauthorized local accounts not identified as the account of last resort.

## 1.4 FORE-NM-000040 Forescout must be configured to enforce the limit of three consecutive invalid logon attempts, after which time it must lock out the user account from accessing the device for 15 minutes. (Manual)

Level: CAT II

Configure Forescout or its associated authentication server to enforce the limit of three
consecutive invalid logon attempts by a user during a 15-minute time period.
1. Log on to the Forescout Administrator UI.
2. From the menu, select Tools \>\> Options \>\> CounterACT User Profiles \>\>
Password and Sessions.
3. Ensure the "Lock account after" radio button is selected.
4. Ensure that "3" password failures for "15" minutes is configured.

## 1.5 FORE-NM-000050 Forescout must display the Standard Mandatory DoD Notice and Consent Banner before granting access to the device. (Manual)

Level: CAT III

Log on to the Forescout Administrator UI.
1. Select Tools \>\> Options \>\> CounterACT User Profiles \>\> Password and
Sessions.
2. Select the "Login" tab and check the "Display this Notice and Consent Message
after login" option.
3. Select the "Before login, prompt user to accept these Terms and Conditions".
4. Copy the exact text and formatting for the Standard Mandatory DoD and Consent
Banner into the white box. Be sure to adhere to the exact line spacing required
by DTM-08-060.

## 1.6 FORE-NM-000080 Forescout must generate log records when successful attempts to access privileges occur. (Manual)

Level: CAT III

Configure the syslog trigger.
1. Log on to Forescout Administrator UI with admin or operator credentials.
2. From the menu, select Tools \>\> Options \>\> Modules \>\> Syslog \>\> Syslog
Triggers.
3. Under "User Operations", check "Include user operations".

## 1.7 FORE-NM-000060 Forescout must retain the Standard Mandatory DOD Notice and Consent Banner on the screen until the administrator acknowledges the usage conditions and takes explicit actions to log on for further access. (Manual)

Level: CAT III

Configure banner retention.
1. From the UI, select Tools \>\> Options \>\> CounterACT User Profiles \>\> Password
and Sessions.
2. Select the "Login" tab and check the "Before login, prompt user to accept these
Terms and Conditions".
3. Select "Apply" to save the settings.

## 1.8 FORE-NM-000090 Forescout must generate log records when attempts to modify administrator privileges occur. (Manual)

Level: CAT III

Configure the syslog trigger.
1. Log on to Forescout Administrator UI with admin or operator credentials.
2. From the menu, select Tools \>\> Options \>\> Modules \>\> Syslog \>\> Syslog
Triggers.
3. Under User Operations, check "Include user operations".

## 1.9 FORE-NM-000100 Forescout must generate log records when attempts to delete administrator privileges occur. (Manual)

Level: CAT III

Configure the syslog trigger.
1. Log on to Forescout Administrator UI with admin or operator credentials.
2. From the menu, select Tools \>\> Options \>\> Modules \>\> Syslog \>\> Syslog
Triggers.
3. Under User Operations, check "Include user operations".

## 1.10 FORE-NM-000110 Forescout must generate log records showing when successful logon attempts occur. (Manual)

Level: CAT III

Configure the syslog trigger.
1. Log on to Forescout Administrator UI with admin or operator credentials.
2. From the menu, select Tools \>\> Options \>\> Modules \>\> Syslog \>\> Syslog
Triggers.
3. Under User Operations, check "Include user operations".

## 1.11 FORE-NM-000120 Forescout must generate log records for privileged activities or other system-level access. (Manual)

Level: CAT III

Configure the syslog trigger.
1. Log on to Forescout Administrator UI with admin or operator credentials.
2. From the menu, select Tools \>\> Options \>\> Modules \>\> Syslog \>\> Syslog
Triggers.
3. Under User Operations, check "Include user operations".

## 1.12 FORE-NM-000130 Forescout must generate log records showing starting and ending time for administrator access to the system. (Manual)

Level: CAT III

Configure the syslog trigger.
1. Log on to Forescout Administrator UI with admin or operator credentials.
2. From the menu, select Tools \>\> Options \>\> Modules \>\> Syslog \>\> Syslog
Triggers.
3. Under User Operations, check "Include user operations".

## 1.13 FORE-NM-000140 Forescout must generate log records when concurrent logons from different workstations occur. (Manual)

Level: CAT III

Configure the syslog trigger.
1. Log on to Forescout Administrator UI with admin or operator credentials.
2. From the menu, select Tools \>\> Options \>\> Modules \>\> Syslog \>\> Syslog
Triggers.
3. Under User Operations, check "Include user operations".

## 1.14 FORE-NM-000150 The Forescout must configure a remote syslog where audit records are stored on a centralized logging target that is different from the system being audited. (Manual)

Level: CAT III

Configure the syslog.
1. Log on to Forescout Administrator UI with admin or operator credentials.
2. From the menu, select Tools \>\> Options \>\> Modules \>\> Syslog \>\> Send Events
To.
3. Click "Add".
4. Enter the IP address of the site's centralized syslog.
5. Configure Identity, Facility, and Severity as required by the SSP.

## 1.15 FORE-NM-000160 Forescout must be configured to synchronize internal information system clocks using redundant authoritative time sources. (Manual)

Level: CAT II

Configure Forescout to synchronize internal information system clocks with the primary
and secondary time sources located in different geographic regions using redundant
authoritative time sources.
1. Open an SSH session and authenticate to the Forescout command line.
2. Configure the primary and secondary NTP servers with the command "fstool ntp
setup ".
or
1. Open the Forescout console.
2. Navigate to General \>\> Time.
3. Check the box for "Enable sync with NTP server".

## 1.16 FORE-NM-000170 Forescout must be configured to use Coordinated Universal Time (UTC). (Manual)

Level: CAT II

Remove accounts that are not authorized. Do not remove the account of last resort.
1. Log on to the Forescout Administrator UI with admin or operator credentials.
2. From the menu, select Tools \>\> Options \>\> CounterAct User Profiles.
3. Select (highlight) the user profile to be reviewed (group or user) and then select
"Remove".
4. Remove any applicable external group membership or individual users on the
external directory service.

## 1.17 FORE-NM-000190 Forescout must prohibit installation of software without explicit privileged permission by only authorized individuals. (Manual)

Level: CAT II

Remove accounts that are not authorized. Do not remove the account of last resort.
Compare users with the current SSP and ensure only the users that should have the
privilege to update software have the Software Upgrade privilege selected.
1. From the menu, select Tools \>\> Options \>\> User Console and Options.
2. Select (highlight) the user profile to be reviewed (group or user) and then select
Edit \>\> Permissions.
3. Disable or delete unauthorized users.

## 1.18 FORE-NM-000200 Forescout must enforce access restrictions associated with changes to device configuration. (Manual)

Level: CAT II

Remove accounts that are not authorized. Do not remove the account of last resort.
1. Log on to the Forescout Administrator UI with admin or operator credentials.
2. From the menu, select Tools \>\> Options \>\> User Console and Options.
3. Select (highlight) the user profile to be reviewed (group or user) and then select
Edit \>\> Permissions.
4. Check user against current SSP and ensure only the users that should have
privilege to make changes have the CounterACT Appliance Configuration;
CounterACT Appliance Control; Module Control; Multiple CounterACT Appliance
Management; Policy Control; Policy Management; and User Management
privileges selected.
5. Delete or disable unauthorized users.

## 1.19 FORE-NM-000210 Forescout must audit the enforcement actions used to restrict access associated with changes to the device. (Manual)

Level: CAT III

Remove accounts that are not authorized. Do not remove the account of last resort.
Ensure a Least Privilege Permission approach is taken with all accounts created.
1. Log on to the Forescout Administrator UI with admin or operator credentials.
2. From the menu, select Tools \>\> Options \>\> User Console and Options.
3. Select (highlight) the user profile to be reviewed (group or user) and then select
Edit \>\> Permissions.
4. Check user against current SSP and ensure only the users that are allowed
privileges to make changes have the Least Privilege required permissions.
5. Delete or disable unauthorized users.

## 1.20 FORE-NM-000220 Forescout must prevent the installation of patches, service packs, plug-ins, or modules without verification the update has been digitally signed using a certificate that is recognized and approved by the organization. (Manual)

Level: CAT III

When Forescout updates are downloaded, whether from the DOD update server or the
updates.forescout.com portal, each update consists of an MD5 hash. Manually inspect,
compare, and verify the MD5 hash against the Forescout website to ensure that the
software has come from the Forescout server.

## 1.21 FORE-NM-000230 Forescout must limit privileges to change the modules and OSs resident within software libraries. (Manual)

Level: CAT II

Configure Forescout to prevent access to change the software resident within software
libraries for unauthorized personnel.
View each of the Forescout user group accounts that are associated with the external
user directory groups (e.g., RADIUS, Active directory, LDAP). Perform the following
actions for each group.
1. Log on to the Forescout Console and select Tools \>\> Options \>\> Console User
Profiles.
2. Select the user group that is not authorized access according to the SSP.
3. Select "Edit" and the "Permissions" tab.
4. Unselect the options for "Module Management" and "Software Upgrade".

## 1.22 FORE-NM-000240 Forescout must enforce access restrictions associated with changes to the firmware, OS, USB port, and console port. (Manual)

Level: CAT II

Configure Forescout to prevent access to change the software resident within software
libraries for unauthorized personnel.
View each of the Forescout user group accounts associated with the external user
directory groups (e.g., RADIUS, Active directory, LDAP).
Perform the following actions for each group:
1. Log on to the Forescout Console and select Tools \>\> Options \>\> Console User
Profiles.
2. Select the user group that is not authorized access according to the SSP.
3. Select "Edit" and the "Permissions" tab.
4. Verify the options for "Module Management" or "Software Upgrade" are not
selected.

## 1.23 FORE-NM-000250 Forescout must be configured to use an authentication server for the purpose of authenticating users prior to granting administrative access. (Manual)

Level: CAT II

Remove accounts that are not authorized. Do not remove the account of last resort.
1. Log on to the Forescout Administrator UI with admin or operator credentials.
2. From the menu, select Tools \>\> Options \>\> CounterAct User Profiles.
3. Select (highlight) the user profile to be reviewed (group or user) and then select
"Remove".
4. Remove any applicable external group membership or individual users on the
external directory service.

## 1.24 FORE-NM-000260 Forescout must be running an operating system release that is currently supported by the vendor. (Manual)

Level: CAT II

Check that Forescout is still running supported operating system versions and that all
vulnerability patches and updates have been applied.
Establish and document a procedure that requires the auditing of OS versions and any
patches and updates have been applied in accordance with Forescout support website
lifecycle page.

## 1.25 FORE-NM-000270 If the network device uses role-based access control, Forescout must enforce organization-defined, role-based access control policies over defined subjects and objects. (Manual)

Level: CAT II

Login to Forescout UI.
1. Select Tools \>\> Options \>\> CounterACT User Profiles.
2. Select username \>\> Edit \>\> Permissions.
Check the SSP against created users and ensure least privilege has been configured
properly. Options include Custom accounts for Console Access and Web Access. Each
access account is then further established with permissions based on the user's
authorizations.

## 1.26 FORE-NM-000280 Forescout must generate log records for a locally developed list of auditable events. (Manual)

Level: CAT II

Configure Forescout auditing messages to ensure auditing is comprehensible for
monitoring and analysis.
1. Log on to Forescout Administrator UI with admin or operator credentials.
2. From the menu, select Tools \>\> Options \>\> Modules \>\> Syslog \>\> Syslog
Triggers.
3. Ensure the proper NAC events and System Logs and Events are selected.

## 1.27 FORE-NM-000290 Forescout must be configured to conduct backups of system-level information contained in the information system when changes occur. (Manual)

Level: CAT II

Configure Forescout to conduct backups of information system documentation,
including security-related documentation, when changes occur or weekly, whichever is
sooner.
Setup a backup server.
1. Open the Forescout Console and select Tools \>\> Advanced \>\> Backup \>\>
Backup Server.
2. Click "SCP" or "SFTP" for the transfer protocol.
3. Add the IP address of the backup destination server.
4. Add the directory to receive the file.
5. Add PKI key (preferred) or add username and DoD compliant password for the
backup account to be used.
6. Enable "Authenticate Destination Sever".
7. Test the file transfer.
8. Click "Apply".
Generate a backup job.
1. Click the "System Backup" tab.
2. Select "Enable System Backup".
3. Under Backup Schedule, add a "Generate backup at" and enter a time to run the
backup in accordance with site procedures.
4. Select "Weekly" for Recurrence Pattern.
When changes to the configuration occur, the admin must immediately create a new
backup by clicking "Backup Now" on the Backup screen.

## 1.28 FORE-NM-000300 Forescout must support organizational requirements to conduct backups of information system documentation, including security-related documentation, when changes occur or weekly, whichever is sooner. (Manual)

Level: CAT II

Configure Forescout to conduct backups.
Setup a backup server.
1. Open the Forescout Console and select Tools \>\> Advanced \>\> Backup \>\>
Backup Server.
2. Click "SCP" or "SFTP" for the transfer protocol.
3. Add the IP address of the backup destination server.
4. Add the directory to receive the file.
5. Add PKI key (preferred) or add username and DoD compliant password for the
backup account to be used.
6. Enable "Authenticate Destination Sever".
7. Test the file transfer.
8. Click "Apply".
Generate a backup job.
1. Click the System Backup tab.
2. Select "Enable System Backup".
3. Under Backup Schedule, add a "Generate backup at" and enter a time to run the
backup in accordance with site procedures.
4. Select "Weekly" for Recurrence Pattern.
When changes to the configuration occur, the admin must immediately create a new
backup by clicking "Backup Now" on the Backup screen.

## 1.29 FORE-NM-000320 Forescout must obtain its public key certificates from an appropriate certificate policy through an approved service provider. (Manual)

Level: CAT II

Generate a certificate signing request by completing the following procedures:
1. Navigate to Tools \>\> Options \>\> Certificates \>\> System Certificates.
2. On the right of the screen click "Generate CSR".
3. Complete the following fields (bolded fields are necessary for the Common
Criteria evaluation and underlined fields have the required selection made):
• Common Name –
• Organization –
• Organizational Unit –
• Locality –
• State –
• Country Code –
• Email Address -
• Key Length –
• Signature Algorithm –
• Key Usages – \< Checking all items that apply Client Authentication, Server
Authentication and Email Signing\>
• Validity –
4. Click "Next".
5. When the CSR is generated, scroll down to ensure the public key and common
name are present.
6. Click "Scope option – ALL", and then click "Next".
7. Enter a name for system certificate.
8. Check "Enable presenting this certificate".
9. Click "Finish".
10. Click "Apply", and then click "Yes" to save the changes.

## 1.30 FORE-NM-000330 Forescout must use DOD-approved PKI rather than proprietary or self-signed device certificates. (Manual)

Level: CAT I

Replace the self-signed certificate with a CA-signed certificates for greater security. To
obtain a CA-signed certificate:
Generate a certificate signing request (CSR) to obtain a CA-signed certificate for the
nodes in your deployment.
1. Navigate to Tools \>\> Options \>\> Certificates \>\> System Certificates.
2. On the right of the screen click "Generate CSR".
3. Enter the values for generating a CSR.
• Key Length –
• Signature Algorithm –
• Examples:
• RSA: rsa size \<512 | 1024 | 2048 | 4096\>\>
• ECDSA: size \<256 | 384\>\>
• Key Usages – \< Checking all items that apply Client Authentication, Server
Authentication and Email Signing\>
• Validity –
4. Click "Next".
To import the required trusted CA certificates by completing the following procedures:
1. Login to the console.
2. Navigate to Tools \>\> Options \>\> Certificates \>\> Trusted Certificates.
3. Click "Add".
4. Specify the Certificate file.
5. Ensure "Enable trusting this certificate" is checked.
6. Click "Next".
7. Click "Next" after reviewing the certificate data.
8. Ensure "All subsystems" is selected, and then click "Next".
9. Ensure "All Forescout devices" is selected, and then click "Finish".
10. Click "Apply".

## 1.31 FORE-NM-000340 Forescout must disable the Request Customer Verification setting. (Manual)

Level: CAT III

In the Password and Sessions login options, disable the "request customer verification"
option.
1. Log on to the Forescout Administrator UI.
2. From the menu, select Tools \>\> Options \>\> CounterACT User Profiles \>\>
Password and Sessions.
3. Ensure the option for "request customer verification" is unchecked.

## 1.32 FORE-NM-000350 Forescout must be configured to authenticate SNMP messages using a FIPS-validated Keyed-Hash Message Authentication Code (HMAC). (Manual)

Level: CAT I

Configure Forescout to authenticate SNMP endpoint devices before establishing a local,
remote, and/or network connection using bidirectional authentication that is
cryptographically based.
1. Select Tools \>\> Options \>\> Switch.
2. Select a network device and review the "SNMP" tab.
3. Ensure the "SNMPv3" option is selected and the "HMAC-SHA" authentication
protocol is selected.
4. Ensure the "use privacy" radio button is selected and "AES-128" or higher is
selected from the drop-down box.

## 1.33 FORE-NM-000370 Forescout must enforce password complexity by requiring that at least one uppercase character be used. (Manual)

Level: CAT II

Configure Forescout to require a minimum of one uppercase character.
1. From the menu, select Tools \>\> Options \>\> CounterACT User Profiles \>\>
Password and Sessions.
2. Check the first "password must contain at least" option.
3. Add a 1 (or higher) in the "upper case alphabetic characters" configuration box.

## 1.34 FORE-NM-000380 Forescout must enforce password complexity by requiring that at least one lowercase character be used. (Manual)

Level: CAT II

Configure Forescout to require a minimum of one lowercase character.
1. From the menu, select Tools \>\> Options \>\> CounterACT User Profiles \>\>
Password and Sessions.
2. Check the second "password must contain at least" option.
3. Add a 1 (or higher) in the "lower case alphabetic characters" configuration box.

## 1.35 FORE-NM-000390 Forescout must enforce a minimum 15-character password length. (Manual)

Level: CAT II

Log on to the Forescout Administrator UI.
1. From the menu, select Tools \>\> Options \>\> CounterACT User Profiles \>\>
Password and Sessions.
2. Configure the "minimum length" for "15".

## 1.36 FORE-NM-000400 Forescout must enforce password complexity by requiring that at least one numeric character be used. (Manual)

Level: CAT II

Configure Forescout to require a minimum of one numeric character.
1. From the menu, select Tools \>\> Options \>\> CounterACT User Profiles \>\>
Password and Sessions.
2. Check the third "password must contain at least" option.
3. Add a 1 (or higher) in the "digits" configuration box.

## 1.37 FORE-NM-000410 Forescout must enforce password complexity by requiring that at least one special character be used. (Manual)

Level: CAT II

Configure Forescout to require a minimum of one special character.
1. From the menu, select Tools \>\> Options \>\> CounterACT User Profiles \>\>
Password and Sessions.
2. Check the fourth "password must contain at least" option.
3. Add a 1 (or higher) in the "in the special character" configuration box.

## 1.38 FORE-NM-000420 Forescout must require that when a password is changed, the characters are changed in at least eight of the positions within the password. (Manual)

Level: CAT III

Configure Forescout to be required that when a password is changed, the characters
are changed in at least eight of the positions within the password.
1. From the menu, select Tools \>\> Options \>\> CounterACT User Profiles \>\>
Password and Sessions.
2. Check the fifth "password must contain at least" option.
3. Add a 1 (or higher) in the "repeated characters or digits" configuration box.

## 1.39 FORE-NM-000430 Forescout must use FIPS 140-2 approved algorithms for authentication to a cryptographic module. (Manual)

Level: CAT I

To enable FIPS mode on the Forescout appliance, start by opening a secure shell to the
CLI of the management appliance using Putty or another tool.
Log on using the CLIAdmin credentials established upon initial configuration.
To enable FIPS mode, type "fstool fips". At the prompt to alert the user FIPS 140-2 will
be enabled, type "Yes" to accept.
Note: Use of FIPS mode is not mandatory in DoD. However, it is the primary method for
mitigation of this requirement and ensuring FIPS compliance.

## 1.40 FORE-NM-000440 Forescout must terminate all network connections associated with a device management session at the end of the session, or the session must be terminated after 10 minutes of inactivity except to fulfill documented and validated mission requirements. (Manual)

Level: CAT I

Forescout is inherently designed to terminate upon exit or session disconnection, thus
this part of the requirement does not have a fix.
To configure Forescout to terminate the connection after 10 minutes of inactivity
perform the following steps.
1. Go to the Enterprise Manager Console.
2. From the menu, select Tools \>\> Options \>\> CounterACT User Profiles \>\>
Password and Sessions.
3. Ensure the "User In-activity Timeout" check box is selected and the associated
setting is set to "10 minutes".

## 1.41 FORE-NM-000450 Forescout must only allow authorized administrators to view or change the device configuration, system files, and other files stored either in the device or on removable media (such as a flash drive). (Manual)

Level: CAT I

Review the SSP or other documentation for a list of user accounts and privileges. Set
the file permissions on files on Forescout or on removable media used by the device so
that only authorized administrators can read or change their contents. This is completed
by limiting access to SUDO accounts and command line admin accounts.
1. Review accounts with incorrect update privileges to Forescout appliance
configuration by selecting Tools \>\> Options \>\> CounterACT User Profiles.
2. Select a user to edit.
3. Select the "Permissions" tab.
4. Ensure the "CounterACT Appliance Configuration" and "CounterACT Appliance
Control" radio buttons are set to "View only".

## 1.42 FORE-NM-000460 Forescout must be configured to send log data to a central log server for the purpose of forwarding alerts to the administrators and the Information System Security Officer (ISSO). (Manual)

Level: CAT I

Establish and document a procedure that periodically checks to ensure audit logs are in
keeping with the security best practices of detailed security audit logs.
1. Log on to the Forescout UI.
2. Select Tools \>\> Options \>\> Modules \>\> Syslog \>\> Add.
3. Configure the:
4. Server Address
5. Server Port
6. Select Use TLS
7. Configure Identify, Facility, and Severity and then select OK \>\> Apply.
