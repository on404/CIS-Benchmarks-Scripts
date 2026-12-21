# Remediation steps - CIS Everpure FlashArray Purity 6.9.x Benchmark v1.0.1

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Ensure a management SAML SSO configuration is created and enabled (Manual)

Level: L1

To align with the security recommendations, configure the array as a Service Provider
(SP), exchange metadata or certificates with your Identity Provider, and rigorously test
the configuration before enabling SSO.
From the GUI:
Navigate to Settings \> Access \> Users and Policies and scroll to the SAML2
SSO pane.
Click the + (Create SAML2 SSO) icon.
In the Name field, enter a local display name for the SAML2 SSO configuration.
In the Array URL field, enter the FlashArray URL using HTTPS.
Enter either the IdP Metadata URL, or manually enter the IdP Entity ID, IdP
URL, and click Edit next to Verification Certificate to paste your IdP's PEM-
formatted token-signing certificate.
Click Test at the bottom of the window to run a basic configuration test, then click
Save.
From the SAML2 SSO pane, click Test and then E2E Test to run the mandatory
End-to-End test, which will redirect you to sign in with your IdP credentials.
Warning: Only proceed if the End-to-End test successfully passes, otherwise all
array users could be locked out of the GUI.
Click the Configuration edit icon, slide the Enabled toggle to the right (blue),
and click Save.
From the CLI:
Create the SAML provider: Create the configuration using the puresso saml2
create command. You can use an IdP metadata XML file or manually specify
the URLs.
Command Syntax (Metadata): puresso saml2 create --array-url
\<ARRAY_URL\> --idp-metadata-url \<IDP_METADATA_URL\>
\<IDP_NAME\>.
Command Syntax (Manual): puresso saml2 create --array-url
\<ARRAY_URL\> --idp-entity-id \<IDP_ENTITY_ID\> --idp-url
\<IDP_URL\> --verification-certificate \<IDP_NAME\>. (Note: Purity
will prompt interactively for the PEM-formatted verification certificate if the flag is
used).
Test the configuration: Run the puresso saml2 test command to verify the array
URL, IdP connectivity, and certificate correctness.
Enable SAML2 SSO: Once testing passes, enable the configuration.
Command Syntax: puresso saml2 enable \<IDP_NAME\>.

## 1.2 Ensure a management LDAP/Active Directory service is configured and enabled with at least one group mapped (Manual)

Level: L1

To align with the security recommendations, configure the management directory
service with your LDAP/AD server parameters, map your directory groups to Purity//FA
roles, and rigorously test the connection before enabling it.
From the GUI:
Navigate to Settings \> Access \> Users and Policies.
In the Directory Service panel, select the Array Management button, then click
the edit icon.
Enter your LDAP server URIs (using ldaps:// for encrypted connections), Base
DN, Bind User, and Bind Password. Click Save.
In the Roles section of the panel, click the edit icon. Map your Active
Directory/LDAP groups to the corresponding Purity//FA RBAC roles (Array Admin,
Storage Admin, Ops Admin, Read Only) by specifying the Group (Common
Name) and Group Base (Organizational Unit). Click Save.
Click Test to ensure the URIs resolve, the credentials bind successfully, and the
mapped groups are found.
Once the test passes, click the Configuration edit icon again, toggle Enabled to
blue (true), and click Save.
From the CLI:
Configure the directory service: Set the LDAP URIs, base DN, and bind
credentials using the pureds setattr command.
Command Syntax: pureds setattr --uri ldaps://\<AD_SERVER\>:636
--base-dn \<BASE_DN\> --bind-user \<BIND_USER\> --bind-password
management
(Note: Purity will prompt interactively for the bind password to securely ingest it).
Configure role-group mappings: Map your LDAP groups to array roles (e.g.,
array_admin).
Command Syntax: pureds role setattr \<ROLE\> --group \<AD_GROUP\>
--group-base \<OU\>
Example: pureds role setattr array_admin --group pureadmins -
-group-base OU=Storage,DC=company,DC=com.
Test the configuration: Run the directory service test to ensure connectivity and
valid group configurations.
Command Syntax: pureds test
Enable the directory service: Only enable the service after the test successfully
passes.
Command Syntax: pureds enable management

## 1.3 Ensure only authorized local administrative accounts exist and a local emergency-access account is retained (Manual)

Level: L1

To align with the security recommendations, delete any local user accounts that are no
longer authorized to access the FlashArray. Always ensure you maintain at least one
local emergency access account with array_admin privileges in the event directory
services or SAML become unavailable.
From the GUI:
Navigate to Settings \> Access \> Users and Policies.
In the Users panel, click the Edit (three vertical dots) icon for the user account
you want to remove and select Delete User....
In the Delete User pop-up window, click Delete to confirm.
From the CLI:
Delete an unauthorized or stale account using the pureadmin delete
command.
Command Syntax: pureadmin delete \<USERNAME\>
Example: pureadmin delete obsolete_admin (Note: Once deleted, the
user can no longer access the array, and deleted users cannot be restored).

## 1.4 Ensure administrators and directory groups are granted least- privilege roles via management access policies (Manual)

Level: L1

To align with the security recommendations, assign users and groups the minimum role
needed to accomplish their responsibilities by leveraging Purity//FA's built-in or custom
Management Access Policies.
From the GUI:
Navigate to Settings \> Access \> Users and Policies.
For Local Users: In the Users panel, click the edit (three vertical dots) icon for
the user account and select Change Access Policy. Remove any overly
permissive policies and assign the appropriate minimum-privilege policy.
For Directory Service Groups: In the Directory Service panel, click the edit
icon in the Roles section. Change the Active Directory/LDAP group mapping so
that the group is mapped to the appropriate minimum-privilege RBAC role, then
click Save.
From the CLI:
Update a local user's access policy: Attach the correct minimum-privilege
management access policy using pureadmin add, and remove the non-compliant
policy using pureadmin remove.
Command Syntax (Add): pureadmin add --access-policy
\<ACCESS_POLICY\> \<USERNAME\>
Command Syntax (Remove): pureadmin remove --access-policy
\<ACCESS_POLICY\> \<USERNAME\>
Example: pureadmin add --access-policy storage_admin admin1
Update a directory service group mapping: Create or update the named
mapping to attach an LDAP group to the correct Purity//FA access policy.
Command Syntax: pureds role create \<MAPPING_NAME\> --access-
policy \<ACCESS_POLICY\> --group \<AD_GROUP\> --group-base \<OU\>
Example: pureds role create storagemap --access-policy
storage_admin --group purestorageadmins --group-base
OU=Storage,DC=company,DC=com

## 1.5 Ensure SSH key-based authentication is configured for CLI access, preferably sourced from LDAP (Manual)

Level: L1

To align with the security recommendations, configure SSH public keys for your
administrative accounts so they can authenticate securely using a private key rather
than a password.
From the GUI:
Navigate to Settings \> Access \> Users and Policies.
In the Users panel, click the Edit (three vertical dots) icon for the user you want
to modify and select Edit User....
In the Edit User pop-up window, select Overwrite and paste the user's SSH
public key into the Public Key field.
Click Save.
From the CLI:
Add a public key: Initiate the configuration for a specific user using the
pureadmin setattr command.
Command Syntax: pureadmin setattr --publickey \<USERNAME\>
Action: Purity//FA will prompt you interactively to enter the public key. Paste the
public key, press Enter to insert a new line, and then press CTRL-D to exit the
prompt and save the key.
Verify the key: Confirm the key was successfully registered.
Command Syntax: pureadmin list --publickey \<USERNAME\>

## 1.6 Ensure brute-force lockout is set to 3 attempts with a lockout duration of at least 1 hour (Automated)

Level: L1

To align with the security recommendations, configure the global password policy to
enforce brute-force lockout protections and ensure the policy is actively enabled.
From the GUI:
Navigate to Settings \> Access \> Password Policy.
Modify the password policy settings: set the Maximum Login Attempts to 3 and
the Lockout Duration to 60 (minutes).
Ensure the policy is toggled to Enabled and click Save. (Note: If a legitimate
administrator is inadvertently locked out, you must unlock their account manually
from the CLI, as there is no specific GUI toggle documented for unlocking
accounts in 6.9.x).
From the CLI:
Configure the lockout thresholds: Set the lockout attributes on the global
password policy (which applies to all local accounts) using the purepolicy
password setattr command.
Command Syntax: purepolicy password setattr --max-login-
attempts \<ATTEMPTS\> --lockout-duration \<DURATION\>
management
Example: purepolicy password setattr --max-login-attempts 3 -
-lockout-duration 60m management
Enable the password policy: Ensure the management password policy is
active.
Command Syntax: purepolicy password enable management
Unlock a locked account: If an administrator account is locked out and needs
to be restored before the duration naturally expires, an array_admin can
immediately reset the lockout.
Command Syntax: pureadmin reset \<USERNAME\> --lockout
Example: pureadmin reset admin1 --lockout

## 1.7 Ensure the password policy enforces 8+ characters, 3+ character groups, and username and dictionary checks (Automated)

Level: L1

To align with the security recommendations, configure the global password policy to
mandate longer passwords, require multiple character groups, and prevent the use of
easily guessable dictionary words or usernames.
From the GUI:
Navigate to Settings \> Access \> Password Policy.
Set the Minimum Password Length to 8 (or more).
Set the Minimum Character Groups to 3.
Ensure the toggles for Enforce Username Check and Enforce Dictionary
Check are enabled.
Click Save.
From the CLI:
Configure Length and Complexity: Set the minimum password length and
character group requirements using the purepolicy password setattr
command.
Command Syntax: purepolicy password setattr --min-password-
length \<LENGTH\> --min-character-groups \<COUNT\> management
Example: purepolicy password setattr --min-password-length 8
--min-character-groups 3 management
Enable Dictionary and Username Checks: Enable the specific security checks
on the management password policy using the purepolicy password
enable command.
Command Syntax: purepolicy password enable --username-check -
-dictionary-check management

## 1.8 Ensure OAuth API clients use least-privilege access policies and access-token TTLs of 60 minutes or less (Manual)

Level: L1

To align with the security recommendations, delete or disable inactive API clients, and
ensure all active clients are bound to restrictive access policies with short-lived tokens.
(Note: Modifying or deleting an active API client will immediately invalidate its issued
tokens, so changes should be coordinated with the teams responsible for those
integrations).
From the GUI:
Navigate to Settings \> Access \> Users and Policies.
In the API Clients panel, select any unused clients and click the trash icon to
delete them.
For active clients, click the edit icon to reduce the assigned access policy or
shorten the token TTL as appropriate.
To create a new compliant client, click the + (Create API Client) icon. In the pop-
up window, enter the client name, select a minimum access policy (e.g.,
readonly), set the time to live (e.g., 1h), and paste the RSA public key in PEM
format, then click Create.
From the CLI:
Disable an unused API client: Use the pureapiclient disable command to
temporarily revoke a client's access.
Command Syntax: pureapiclient disable \<CLIENT_NAME\>
Delete an unused API client: Use the pureapiclient delete command to
permanently remove an obsolete client.
Command Syntax: pureapiclient delete \<CLIENT_NAME\>
Create a new, least-privilege API client: Use the pureapiclient create
command, specifying a restrictive access policy and a short token TTL.
Command Syntax: pureapiclient create --access-policy readonly
--access-token-ttl 1h --public-key \<CLIENT_NAME\>
Action: Purity//FA will prompt you interactively to enter the public key. Paste the
public key, press Enter to insert a new line, and then press CTRL-D to exit the
prompt and create the client.

## 1.9 Ensure static REST API tokens are used only when necessary and configured to expire periodically (Manual)

Level: L1

To align with the security recommendations, delete unauthorized or stale API tokens,
and ensure that any newly issued tokens are configured with a strict validity period
(timeout) so they expire automatically.
From the GUI:
Navigate to Settings \> Access \> Users and Policies.
In the Users panel, click the Edit icon for the user you want to modify.
To delete a token: Select Remove API Token... and click Remove to confirm.
To rotate or create an expiring token: Select Create API Token... (or Recreate
API Token... to overwrite an existing one). In the prompt, enter a validity period in
the Expires In field so the token does not live indefinitely, then click Create.
From the CLI:
Delete an existing API token:
Command Syntax: pureadmin delete --api-token \<USERNAME\>
Create a new API token with an expiration: Ensure you use the --timeout flag
to enforce an expiry period (e.g., s, m, h, d, or w).
Command Syntax: pureadmin create --api-token --timeout
\<PERIOD\> \<USERNAME\>
Example: pureadmin create --api-token --timeout 30d pureuser
Retrieve the new token for the consumer:
Command Syntax: pureadmin list --api-token --expose
\<USERNAME\> (Note: Store the token securely in a secrets manager. Never
embed tokens in plaintext configuration files).

## 1.10 Ensure administrative audit logs are forwarded to remote syslog or monitored via the REST API (Manual)

Level: L1

To align with the security recommendations, implement continuous monitoring by
configuring external syslog forwarding or REST API integration, and establish a process
to review unexpected configurations.
From the GUI:
To Configure Syslog Forwarding:
Navigate to Settings \> System.
In the Syslog Servers panel, click the + (Create) icon.
Enter the URI of your remote syslog server (e.g., tcp://10.10.10.10:514) and click
Create.
To Configure REST API Monitoring:
Integrate your SIEM or monitoring tool using the Pure Storage REST API
endpoints to continuously poll for audit trail events.
Establish a Review Process: Ensure your monitoring team or SIEM alerts
analyze the logs specifically for unexpected Users, Origin arrays, or Commands
that change system state.
From the CLI:
To Configure Syslog Forwarding: Create a remote syslog server destination
using the purelog syslog create command.
Command Syntax: purelog syslog create --uri \<URI\>
\<SERVER_NAME\>
Establish a Review Process: If manually reviewing, use the pureaudit list
command periodically. You can isolate specific users or times using the --filter
flag (e.g., pureaudit list --filter "user='pureuser'").

## 1.11 Ensure administrative session logs are forwarded to remote syslog or monitored via the REST API (Manual)

Level: L1

To align with the security recommendations, implement continuous monitoring by
configuring external syslog forwarding or REST API integration for session logs, and
establish a process to review logs for weak authentication methods or unexpected
access.
From the GUI:
Establish a Review Process: Create a standard operating procedure to
regularly review the Session Log pane under Settings \> Access specifically
looking for unexpected IP locations or failed authentication events.
To Configure Syslog Forwarding: Navigate to Settings \> System. In the
Syslog Servers panel, click the + (Create) icon, enter your remote syslog server
URI, and click Create.
To Configure REST API Monitoring: Integrate your SIEM or monitoring tool
using the Pure Storage REST API endpoints to continuously poll for session
events.
Note: If credentials are believed to be compromised, immediately rotate the affected
account's password using the Users pane and rotate API tokens.
From the CLI:
Establish a Review Process: Implement an operational procedure to
periodically run puresession list and review the output for unexpected session
activity.
To Configure Syslog Forwarding: Create a remote syslog server destination
using the purelog syslog create command.
Command Syntax: purelog syslog create --uri \<URI\>
\<SERVER_NAME\>
Example: purelog syslog create --uri tcp://10.10.10.10:514
syslog-server01

## 1.12 Ensure system alerts are actively monitored via remote syslog or email alert watchers (Manual)

Level: L1

To align with the security recommendations, implement a continuous alerting process by
configuring an email alert watcher or remote syslog forwarding (or both).
From the GUI:
To Configure Alert Watchers (Email):
Navigate to Settings \> System and select Alerts and Notifications in the
navigation pane.
Add the appropriate internal email address for your organization's monitoring or
administrative team to receive alert notifications.
To Configure Syslog Forwarding:
Navigate to Settings \> System.
In the Syslog Servers panel, create a syslog server by entering the URI of your
remote syslog server (e.g., tcp://10.10.10.10:514) and saving the configuration.
From the CLI:
To Configure Alert Watchers (Email): Add a designated email address using
the purealert watcher create command.
Command Syntax: purealert watcher create \<EMAIL_ADDRESS\>
Example: purealert watcher create soc-alerts@mycompany.com
To Configure Syslog Forwarding: Create a remote syslog server destination
using the purelog syslog create command.
Command Syntax: purelog syslog create --uri \<URI\>
\<SERVER_NAME\>
Example: purelog syslog create --uri tcp://10.10.10.10:514
syslog-server01

## 1.13 Ensure at least one alert watcher is configured to receive alerts of all severities (Automated)

Level: L1

To align with the security recommendations, configure an organizational email address
to monitor array alerts.
From the GUI:
Navigate to Settings \> System and select Alerts and Notifications.
In the Alert Watchers panel, click the + (Create) icon, enter the desired email
address, and click Create.
To adjust the notification level, click the More Options menu next to the newly
created watcher, select Edit, choose the minimum severity, and click Save.
Ensure the Enabled switch is toggled on.
From the CLI:
Create the watcher: Run the purealert watcher create command.
Command Syntax: purealert watcher create \<EMAIL_ADDRESS\>
Set the severity level: Configure the minimum notification severity through an
alert-watcher policy rule.
Command Syntax: purepolicy alert-watcher rule add --
email \<EMAIL_ADDRESS\> --minimum-notification-severity
{critical|info|warning} \<ALERT_POLICY\>
Alternatively, update an existing rule: purepolicy alert-watcher
rule setattr --rule-name \<RULE\> --minimum-
notification-severity {critical|info|warning}
\<ALERT_POLICY\>
Example: purepolicy alert-watcher rule add --email soc-
alerts@mycompany.com --minimum-notification-severity
info alert_policy_main
Enable the watcher: Ensure the watcher is actively receiving alerts using the
purealert watcher enable command.
Command Syntax: purealert watcher enable \<EMAIL_ADDRESS\>

## 1.14 Ensure at least one remote management syslog server is configured (Automated)

Level: L1

To align with the security recommendations, configure at least one management syslog
server to allow for real-time detection and response to unexpected events.
From the GUI:
Navigate to Settings \> System.
In the Syslog Servers panel, click the + (Create) icon.
Enter the URI of your remote syslog server (e.g., tls://10.10.10.10:6514) and
provide a name.
Click Create to apply the configuration.
From the CLI:
Configure a remote syslog server destination using the purelog syslog
create command.
Command Syntax: purelog syslog create --uri \<URI\> \<NAME\>
Example: purelog syslog create --uri tls://10.10.10.10:6514
syslog-server01

## 2.1 Ensure array TLS certificates are CA-signed, adequately sized, and rotated at least every 90 days (Manual)

Level: L1

To align with the security recommendations, generate a properly sized Certificate
Signing Request (CSR), have it signed by your CA for a maximum of 90 days, import it,
and manage your roots of trust using external certificates.
From the GUI:
Navigate to Settings \> System and locate the SSL Certificate / Array Certificates
panel.
Click the menu icon and select Construct Certificate Signing Request. Fill in
the required attributes and ensure the key size meets the 2048-bit RSA or 256-bit
ECDSA minimums. Click Create and download the CSR.
Submit the CSR to your organization's trusted Certificate Authority and request
that the signed certificate has a lifetime of 90 days or less.
Once the CA returns the signed certificate, return to the GUI, click the menu icon,
and select Import Certificate to replace the existing certificate.
To configure roots of trust, navigate to the External Certificates panel and
import the trusted CA's public certificates.
Establish an operational process to rotate the array-type certificates every 90
days.
From the CLI:
Prepare the Key & CSR: Construct a Certificate Signing Request using the
purecert csr create command. (Note: Purity uses RSA 2048 by default. If
you need to change the key algorithm to ECDSA or increase the key size, first
run purecert self-signed setattr --new-key --key-algorithm
\<ALGORITHM\> --key-size \<SIZE\> before generating the CSR.)
Command Syntax: purecert csr create \<NAME\> --common-name
\<FQDN\>
Submit the generated CSR block to your Certificate Authority and request a
signed certificate with a validity period of 90 days or less.
Import the Signed Certificate: Once the CA returns the signed certificate,
import it using the purecert imported setattr command. (Append the --
intermediate-certificate flag if required).
Command Syntax: purecert imported setattr \<NAME\>
Import Roots of Trust: Ensure any CA root certificates are imported as external
certificates rather than array certificates.
Establish a continuous operational process (such as a scheduled automation
script) to rotate these certificates every 90 days.

## 2.2 Ensure SAML SSO uses HTTPS with encrypted assertions and signed requests (Manual)

Level: L2

To align with the security recommendations, update your SAML2 SSO configuration to
require HTTPS, signed requests, and encrypted assertions using dedicated credentials.
From the GUI:
Navigate to Settings \> Access \> Users and Policies and scroll to the SAML2
SSO pane.
Click the edit icon for the Configuration.
Update the Array URL and IdP URL fields to ensure they begin with https://.
Enable Signed Requests: Slide the Sign Request toggle to the right (blue) and
enter your array's signing certificate name in the Signing Credential field.
Enable Encrypted Assertions: Slide the Encrypt Assertion toggle to the right
(blue) and enter your array's decryption certificate name in the Decryption
Credential field.
If the Verification Certificate is expired or self-signed, click Edit to paste the
new PEM-formatted certificate from your IdP.
Click Save. (Note: Always perform an E2E Test from the GUI after making SAML
changes to ensure administrative access is not interrupted).
From the CLI:
Secure the SAML configuration: Update the URLs to HTTPS and set the
signing/decryption credentials with puresso saml2 setattr, then turn on
request signing and assertion encryption with puresso saml2 enable.
Command Syntax (set URLs and credentials): puresso saml2 setattr --
array-url https://\<ARRAY_FQDN\> --idp-url https://\<IDP_URL\>
--signing-credential \<CRED_NAME\> --decryption-credential
\<CRED_NAME\> \<IDP_NAME\>
Command Syntax (enable signing and encryption): puresso saml2 enable -
-sign-request --encrypt-assertion \<IDP_NAME\>
Update the Verification Certificate: If the IdP certificate is expired or self-
signed, replace it using the --verification-certificate flag.
Command Syntax: puresso saml2 setattr --verification-
certificate \<IDP_NAME\>
Action: Paste the new PEM-formatted certificate at the interactive prompt, press
Enter, and then press Ctrl-D.

## 2.3 Ensure Active Directory accounts are configured to require TLS (Manual)

Level: L1

To align with the security recommendations, update your Active Directory account
configuration to explicitly require TLS for all domain controller communications.
From the GUI:
Navigate to Settings \> Access \> Users and Policies or Storage \> Servers
depending on where the AD account is applied.
Edit the Active Directory configuration (e.g., in the Configure Remote Directory
Service window).
Under the TLS Mode setting, select the required radio button to force TLS
communication with the domain controller.
Click Create (or Save) to apply the configuration.
From the CLI:
Update the Active Directory account to require TLS using the puread account
setattr command.
Command Syntax: puread account setattr --tls required \<NAME\>
Example: puread account setattr --tls required server1::ad-ad

## 2.4 Ensure LDAP directory services use LDAPS with a configured CA root of trust (Automated)

Level: L1

To align with the security recommendations, update your directory service configuration
to enforce LDAPS and configure the appropriate CA certificate for trust.
From the GUI:
Navigate to Settings \> Access \> Users and Policies.
In the Directory Service panel, select either the Array Management or Data
button, then click the edit icon.
Update the URIs field to use the ldaps:// scheme (e.g.,
ldaps://ldap.company.com:636) and click Save.
To configure the root of trust, click Edit next to CA Certificate within the
Directory Service panel. Paste the PEM-formatted certificate from your
Certificate Authority and click Save. (Note: The CA certificate is only
used/applicable for the Array Management service, not the Data service).
From the CLI:
Update the URI to LDAPS: Modify the directory service URI using the pureds
setattr command.
Command Syntax: pureds setattr --uri ldaps://\<LDAP_SERVER\>:
\<PORT\> \<SERVICE-NAME\>
Example: pureds setattr --uri ldaps://dc01.domain.com:636
management
Verify the Configuration:
Run pureds list to ensure the URI successfully updated.

## 2.5 Ensure syslog servers use TLS with a configured CA root of trust (Automated)

Level: L1

To align with the security recommendations, configure your syslog servers to use TLS
encryption and import a CA certificate to authenticate the remote servers.
From the GUI:
Navigate to Settings \> System.
In the Syslog Servers panel, remove any existing plaintext syslog entries.
Enter the URI of your remote syslog server using the tls:// scheme (e.g.,
tls://10.10.10.10:6514).
Click the Add button to add the URI to the list of syslog server output locations.
From the CLI:
Delete the existing plaintext syslog server:
Command Syntax: purelog syslog delete \<SERVER_NAME\>
Add a TLS-encrypted syslog server:
Command Syntax: purelog syslog create --uri
tls://\<SYSLOG_HOST\>:\<PORT\> \<NAME\>
Import the CA certificate for syslog: Purity//FA's syslog agent uses this
certificate to authenticate itself to the remote syslog servers.
Command Syntax: purelog syslog global setattr --ca-
certificate
Action: Paste the PEM-formatted certificate at the interactive prompt.
Verify the new configuration:
Command Syntax: purelog syslog list

## 2.6 Ensure the SMTP relay host is configured with STARTTLS encryption and authentication (Automated)

Level: L1

To align with the security recommendations, update your SMTP configuration to specify
your relay host, enforce TLS encryption, and configure authentication credentials.
From the GUI:
Navigate to Settings \> System and locate the Alert Routing (Relay Host) panel.
Enter your SMTP Relay Host address.
Set the Encryption Mode to starttls.
If authentication is required, enter the Username and Password.
Click Save.
From the CLI:
Configure the relay host and enforce TLS: Use the puresmtp setattr command
to specify your server and set the encryption mode to starttls.
Command Syntax: puresmtp setattr --relay-host \<HOST\> --
encryption-mode starttls
Example: puresmtp setattr --relay-host smtp.mycompany.com --
encryption-mode starttls
Configure Authentication (if required): If your SMTP server requires
authentication, append the --username and --password flags.
Command Syntax: puresmtp setattr --username \<USERNAME\> --
password
Action: Purity will prompt you interactively to enter and retype the password.

## 2.7 Ensure SNMP, if enabled, uses SNMPv3 with SHA authentication and AES privacy (Automated)

Level: L1

To align with the security recommendations, update your SNMP configuration to utilize
SNMPv3 with strong authentication and privacy protocols, and ensure passphrases
meet the 8-character minimum complexity requirement.
From the GUI:
Navigate to Settings \> System.
In the SNMP panel, click the menu icon and select Add SNMP Manager (or click
Edit for an existing manager).
Complete the following fields in the dialog box:
SNMP Version: Select v3.
User: Enter the recognized User ID.
Auth Protocol: Select SHA.
Auth Passphrase: Enter a complex passphrase of at least 8 characters.
Privacy Protocol: Select AES.
Privacy Passphrase: Enter a complex passphrase of at least 8 characters.
Click Create (or Save). (Note: To secure the built-in localhost agent, click the
Edit (pencil) icon next to it and apply the same v3, SHA, and AES settings).
From the CLI:
Configure an SNMP Manager: Create or update an SNMP manager to enforce
v3, SHA, and AES using the puresnmp create or puresnmp setattr
command.
Command Syntax: puresnmp create --host \<HOST\> --version v3 --
user \<USER\> --auth-protocol SHA --auth-passphrase --
privacy-protocol AES --privacy-passphrase \<MANAGER_NAME\>
Action: Purity will prompt you interactively to enter and retype the authentication
and privacy passphrases. Ensure both are at least 8 characters long.
Secure the local agent: Update the built-in localhost agent to require SNMPv3.
Command Syntax: puresnmp setattr --version v3 --user \<USER\> -
-auth-protocol SHA --auth-passphrase --privacy-protocol AES
--privacy-passphrase localhost

## 2.8 Ensure at least 3 NTP servers and an NTP symmetric key are configured (Automated)

Level: L2

To align with the security recommendations, configure at least three NTP servers and
secure the communication using an NTP symmetric key.
From the GUI:
Navigate to Settings \> System.
In the Time panel, locate the NTP Servers section.
In the New NTP Server(s) text box, type the hostname or IP address of your
NTP servers (you can enter multiple servers as comma-separated values).
Click the Add button. Ensure you have added at least three servers.
From the CLI:
Configure at least three NTP servers: Specify the servers using the
purearray setattr command.
Command Syntax: purearray setattr --ntpserver \<SERVER1\>,
\<SERVER2\>,\<SERVER3\>
Example: purearray setattr --ntpserver
ntp1.example.com,ntp2.example.com,ntp3.example.com
Configure the NTP symmetric key: Secure the NTP communication by setting
a symmetric key using the --ntp-symmetric-key flag. (Note: The key must not
contain the "#" character and cannot be longer than 20 characters for an ASCII
string or 64 characters for a hex-encoded string).
Command Syntax: purearray setattr --ntp-symmetric-key
\<KEY_STRING\>

## 2.9 Ensure product diagnostic tests for environmental integrations are run periodically (Manual)

Level: L1

To align with the security recommendations, implement an automated script or a manual
maintenance schedule to continuously verify that environmental integrations are fully
functional.
From the GUI:
Establish a periodic manual review process to execute available GUI diagnostic
tests.
Test Directory Services: Navigate to Settings \> Access \> Users and Policies.
In the Directory Service panel, click Test to verify that URIs resolve and the
array can bind to the LDAP/AD tree.
Test SAML2 SSO: Navigate to Settings \> Access \> Users and Policies. In the
SAML2 SSO pane, click Test (and specifically run the E2E Test) to verify the SP
configuration, IdP connectivity, and verification certificate validity.
From the CLI:
Establish a scheduled process (such as a cron job via the REST API or SSH) to
periodically execute the following built-in diagnostic commands:
SAML2 SSO: puresso saml2 test \<IDP-NAME\>
Directory Services: pureds test
Syslog Servers: purelog syslog test (or purearray test syslogserver)
SMTP Alert Watchers: purealert watcher test \<EMAIL_ADDRESS\>
NTP Servers: purearray test ntp

## 3.1 Ensure NFS export policies restrict client access and enforce secure authentication (no wildcards, root squash, no sys auth) (Automated)

Level: L1

To align with the security recommendations, update your NFS export policy rules to
constrain client IPs, enforce root squash, and require Kerberos security.
From the GUI:
Navigate to Storage \> Policies.
In the Export Policies panel, click the name of the NFS policy to modify.
In the Rules panel, click the + (Create Rule) icon to add a new, secure rule.
(Note: Modifying existing NFS rules via the GUI is done by adding a new rule and
removing the non-compliant one).
Set the Client field to a specific IP subnet (e.g., 192.168.10.0/24).
Select root-squash for the Access level.
Select NFSv4 for the Version.
Select krb5p (or krb5i) for Security, and ensure auth_sys is unchecked.
Click Create (or Add) to apply the rule.
Delete the old, overly permissive rule by clicking the trash can (Remove Rule)
icon next to it. (Note: Ensure that the User Mapping Enabled toggle is set to
true in the policy's Details panel, as this is strictly required for Kerberos
authentication).
From the CLI:
Create a secure rule: Use the purepolicy nfs rule add command to create a rule
with explicit client restrictions, root squash, and Kerberos security.
Command Syntax: purepolicy nfs rule add --client \<SUBNET\> --
root-squash --version nfsv4 --security krb5p \<POLICY_NAME\>
Example: purepolicy nfs rule add --client 192.168.10.0/24 --
root-squash --version nfsv4 --security krb5p
nfs_secure_policy
Remove overly permissive rules: Use the purepolicy nfs rule remove
command to delete the old, non-compliant rule.
Command Syntax: purepolicy nfs rule remove --rule-name
\<RULE_NAME\> \<POLICY_NAME\>
Apply the policy to an export (if creating a new export): Attach the secure
policy to your managed directory using the puredir export create
command.
Command Syntax: puredir export create --dir
\<FILESYSTEM:DIRECTORY\> --policy \<POLICY_NAME\> \<EXPORT_NAME\>
Example: puredir export create --dir FS1:Data --policy
nfs_secure_policy DataShare

## 3.2 Ensure SMB client policies require encryption, restrict client access, and disable anonymous access (Automated)

Level: L1

To align with the security recommendations, update your SMB client policy rules to
constrain client IPs, require SMB encryption, and ensure anonymous access remains
disabled.
From the GUI:
Navigate to Storage \> Policies.
In the Export Policies panel, click the name of the SMB policy to modify.
In the Rules panel, click the + (Create Rule) icon to add a new, secure rule.
(Note: Modifying existing SMB rules via the GUI is done by adding a new rule
and removing the non-compliant one).
Set the Client field to a specific IP subnet (e.g., 192.168.10.0/24).
Ensure the SMB Encryption Required toggle is enabled (blue).
Ensure the Anonymous Access Allowed toggle is disabled (gray).
Click Create (or Add) to apply the rule.
Delete the old, overly permissive rule by clicking the trash can (Remove Rule)
icon next to it.
From the CLI:
Create a secure rule: Use the purepolicy smb rule add command to create a
rule with explicit client restrictions and required encryption. (Note: Omitting the
anonymous access flag restricts anonymous users by default).
Command Syntax: purepolicy smb rule add --client \<SUBNET\> --
smb-encryption-required \<POLICY_NAME\>
Example: purepolicy smb rule add --client 192.168.10.0/24 --
smb-encryption-required smb_secure_policy
Remove overly permissive rules: Use the purepolicy smb rule remove
command to delete the old, non-compliant rule.
Command Syntax: purepolicy smb rule remove --rule-name
\<RULE_NAME\> \<POLICY_NAME\>
Apply the policy to an export (if creating a new export): Attach the secure
policy to your managed directory using the puredir export create
command.
Command Syntax: puredir export create --dir
\<FILESYSTEM:DIRECTORY\> --policy \<POLICY_NAME\> \<EXPORT_NAME\>
Example: puredir export create --dir FS1:Data --policy
smb_secure_policy DataShare

## 3.3 Ensure native Active Directory integration is used for NFS and SMB identity and authentication (Manual)

Level: L1

To align with the security recommendations, join the FlashArray file server to your Active
Directory domain.
From the GUI:
Navigate to Storage \> Servers and click your file server to access its settings.
In the Remote Directory Service panel, click the Edit Configuration icon to the
right and select Active Directory.
In the Configure Remote Directory Service window, enter a Name, the Domain
DNS Name, and the Computer Name for the array.
Enter the AD User and AD Password for an Active Directory account with
permission to create a new computer account (or select the Use Existing
Account toggle if pre-created by your AD admin).
Ensure TLS Mode is set to required.
Click Create to apply the configuration and join the domain.
From the CLI:
Join the file server to Active Directory using the puread account create
command.
Command Syntax: puread account create --domain \<DOMAIN\> --
computer-name \<COMPUTER_NAME\> \<NAME\>
Example: puread account create --domain sales.local --
computer-name SalesDocs server1::SalesAD (Note: The CLI will prompt
interactively for the Active Directory administrator credentials to perform the join;
Purity//FA does not store these credentials).
Verify the configuration by running the puread account list command.

## 3.4 Ensure a hard-limit quota policy is enforced on the root managed directory of every file system (Automated)

Level: L2

To align with the security recommendations, create a quota policy with an enforced hard
limit and attach it to the root managed directory of each file system.
From the GUI:
Navigate to Storage \> Policies.
In the Quota Policies panel, click the + (Create Policy) icon.
In the pop-up window, enter a Name for the policy.
In the rules section, specify the Quota Limit (e.g., 5T).
Click the Enabled toggle icon next to Enforced so that it turns blue. This ensures
new writes are blocked when the limit is exceeded. Click Create.
Click the name of your newly created quota policy.
In the Members panel, click the menu icon and select Add Member.
Select the root directory (e.g., fs1:root) of your file system and click Add to apply
the policy.
From the CLI:
Create the quota policy:
Command Syntax: purepolicy quota create \<POLICY_NAME\>
Example: purepolicy quota create root_hard_quota
Add an enforced rule to the policy: Add a rule with your desired size limit and
ensure the --enforced flag is used.
Command Syntax: purepolicy quota rule add --quota-limit
\<SIZE\> --enforced \<POLICY_NAME\>
Example: purepolicy quota rule add --quota-limit 5T --
enforced root_hard_quota
Attach the policy to the root directory: Apply the policy to the root managed
directory of your file system.
Command Syntax: purepolicy quota add --dir \<FILESYSTEM\>:root
\<POLICY_NAME\>
Example: purepolicy quota add --dir FS1:root root_hard_quota

## 3.5 Ensure space consumption and performance are monitored for anomalies (Manual)

Level: L1

To align with the security recommendations, implement a regular monitoring process
using the built-in Analysis dashboards or automated CLI scripts to track capacity and
performance trends.
From the GUI:
Establish a continuous manual monitoring routine using the Analysis \> Capacity
and Analysis \> Performance pages to monitor capacity trends and
bandwidth/IOPS metrics.
Ensure you have configured syslog servers or email alert watchers (as covered
in earlier sections) so that built-in capacity alerts (e.g., warnings when storage
consumption reaches 90% of usable capacity) are proactively pushed to your
monitoring teams.
From the CLI:
Implement a scheduled automation script to periodically pull space and
performance metrics to an external monitoring system using the following
commands:
Array Space: purearray list --space
Array Performance: purearray monitor
File System / Directory Space: puredir list --space

## 3.6 Ensure SMB audit policies with syslog and file log targets are attached to production file systems (Manual)

Level: L1

To align with the security recommendations, establish file log targets, create an audit
policy, attach it to your production managed directories, and externally configure SACLs
for SMB exports.
From the GUI:
Create the File Log Target: Navigate to Settings \> System. In the File Log
Targets panel, click the + (Create) icon. Provide a name, select an empty
managed directory to store the logs, configure a retention policy (Keep For or
Keep Size), and click Create.
Create the Syslog Target (if not already configured): In the Syslog Servers
panel, add your remote syslog server URI.
Create the Audit Policy: Navigate to Storage \> Policies. In the Audit Policies
panel, click the + (Create Policy) icon. Provide a name, ensure the Enabled
toggle is active, select the File Log Target and Syslog Target you created in the
Log Targets prompt, and click Create.
Attach the Policy to Directories: Click your newly created audit policy to open
it. In the Members panel, click the menu icon, select Add member..., select your
production managed directories, and click Add.
Configure SACLs: Instruct your file server administrators to connect to the SMB
export using a Windows client and utilize Windows MMC to configure the SACLs
that dictate which file operations generate audit events.
From the CLI:
Create Log Targets:
Command Syntax: purelog file create --dir
\<FILESYSTEM:DIRECTORY\> --keep-for \<PERIOD\> \<NAME\>
Command Syntax: purelog syslog create --uri tls://\<HOST\>:
\<PORT\> \<SYSLOG_NAME\>
Create the Audit Policy:
Command Syntax: purepolicy audit file create --targets
\<TARGET1\>,\<TARGET2\> \<POLICY_NAME\>
Example: purepolicy audit file create --targets
local_dir_target,syslog_target smb_audit_policy
Attach to Directories:
Command Syntax: purepolicy audit file add --dir
\<FILESYSTEM:DIRECTORY\> \<POLICY_NAME\>
Example: purepolicy audit file add --dir FS1:Data
smb_audit_policy
Enable the Policy:
Command Syntax: purepolicy audit file enable \<POLICY_NAME\>
Configure SACLs: Establish appropriate SACLs externally using Windows
MMC.

## 4.1 Ensure manual eradication is disabled and the eradication delay is at least 8 days for production data (Automated)

Level: L1

To align with the security recommendations, extend the disabled eradication delay to at
least 8 days and engage SafeMode retention locks to disable manual eradication.
From the GUI:
Navigate to Settings \> System.
In the Eradication Configuration panel, click the edit icon in the upper right
corner.
Set the Disabled Delay to at least 8 days (14 days is mathematically
recommended to provide a 2-week buffer).
Click Save.
To actively disable manual eradication, you must enable SafeMode retention
locks on your data. Navigate to Protection \> Protection Groups, click the name
of your protection group to open its details, and in the SafeMode pane, click the
edit icon to ratchet the retention lock. (Note: Array-wide SafeMode enrollment
requires contacting Everpure Technical Services with at least two administrators
and PIN codes).
From the CLI:
Set the Eradication Delay: Configure the disabled delay using the purearray
eradication-config setattr command.
Command Syntax: purearray eradication-config setattr --
disabled-delay \<DAYS\>d
Example: purearray eradication-config setattr --disabled-
delay 14d
Disable Manual Eradication: Enforce manual eradication prevention by
ratcheting the SafeMode retention lock on your protection groups using the
purepgroup retention-lock ratchet command.
Command Syntax: purepgroup retention-lock ratchet \<PGROUP\>
Example: purepgroup retention-lock ratchet pgroup1

## 4.2 Ensure production volumes and hosts are protected by ratcheted (SafeMode) protection groups with daily snapshots (Manual)

Level: L1

To align with the security recommendations, create a volume-based protection group,
establish daily snapshot and replication schedules with at least 7 days of retention, and
ratchet the group to enable SafeMode.
From the GUI:
Navigate to Protection \> Protection Groups.
In the Source Protection Groups panel, click the + (Create Protection Group)
icon, enter a name, and click Create.
Click on the newly created protection group to open its details.
In the Members pane, click the menu icon, select Add..., select your production
volumes, and click Add.
In the Snapshot Schedule and Replication Schedule panes, click the Edit (pen
and paper) icon. Toggle the schedule to Enabled (blue), configure it to
create/replicate a snapshot at least every 1 days (or more frequent), and
configure the retention to retain snapshots for at least 7 days. Click Save.
In the SafeMode pane, click the edit icon and click the Ratcheted toggle button
to enable (blue) the SafeMode feature. (Note: Once ratcheted, a protection group
cannot be unlocked without explicit authorization and intervention from Everpure
Technical Services).
From the CLI:
Create the protection group:
Command Syntax: purepgroup create \<PGROUP\>
Add volume members:
Command Syntax: purevol add --pgroup \<PGROUP\> \<VOLUMES\>
Configure the schedules (at least daily):
Command Syntax: purepgroup schedule --snap-frequency 1d --
replicate-frequency 1d \<PGROUP\>
Configure the retention (at least 7 days):
Command Syntax: purepgroup retain --all-for 1d --per-day 1 --
days 7 \<PGROUP\>
Enable the schedules:
Command Syntax: purepgroup enable \<PGROUP\>
Ratchet the protection group to enable SafeMode:
Command Syntax: purepgroup retention-lock ratchet \<PGROUP\>

## 4.3 Ensure an enabled snapshot policy taking at least one daily snapshot is attached to every directory (Automated)

Level: L1

To align with the security recommendations, establish a snapshot policy that takes daily
snapshots with a 7-day retention period, and attach it to your file system managed
directories.
From the GUI:
Navigate to Protection \> Policies.
In the Snapshot Policies panel, click the + (Create Policy) icon. Provide a name,
ensure the Enabled toggle is active (blue), and click Create.
Click on the newly created policy name to open its details.
In the Rules panel, click the + (Create Rule) icon (or menu icon \> Create...) to
add a new rule.
Set Create 1 snapshot every to 1d (or a shorter interval like 12h).
Set And keep for to 1w (or 7d or a longer duration like 30d).
Provide a Client Name (e.g., daily) which will be visible to users recovering files,
then click Add.
In the Members panel, click the menu icon, select Add Member..., select your
managed directories, and click Add to attach the policy.
From the CLI:
Create the Policy: Create a new snapshot policy using the purepolicy
snapshot create command.
Command Syntax: purepolicy snapshot create \<POLICY_NAME\>
Example: purepolicy snapshot create data_snap
Add a Compliant Rule: Add a rule configuring the frequency (--every), retention
(--keep-for), and client name (--client-name).
Command Syntax: purepolicy snapshot rule add --every
\<FREQUENCY\> --keep-for \<RETENTION\> --client-name \<NAME\>
\<POLICY_NAME\>
Example: purepolicy snapshot rule add --every 1d --keep-for
7d --client-name daily data_snap
Attach to Directories: Attach the policy to your file system directories using the
puredir snapshot add command.
Command Syntax: puredir snapshot add --policy \<POLICY_NAME\>
\<FILESYSTEM:DIRECTORY\>
Example: puredir snapshot add --policy data_snap FS1:Data

## 4.4 Ensure default protection is configured at the array level and for every pod (Automated)

Level: L1

To align with the security recommendations, assign a ratcheted protection group to the
array root and all pods so that newly provisioned data receives baseline SafeMode
protection automatically.
From the GUI:
Navigate to Protection \> Array.
In the Default Protection panel, click the Edit (Set Default Protection) icon on
the right of the appropriate row (the - row for the root of the array, or the row for a
specific pod).
In the Available Protection Groups column, select the protection groups to be
added so they appear in the Selected Protection Groups column.
Click Set.
Navigate to Protection \> Protection Groups and select your assigned default
protection group.
In the SafeMode pane, if the status is unlocked, click the edit icon and toggle the
Ratcheted button to enabled (blue).
From the CLI:
Set the Default Protection List: Define the default protection groups for the
array root or a pod using the purearray default-protection set
command.
Command Syntax (Array Root): purearray default-protection set --
pgroup \<PGROUP\> ""
Command Syntax (Pod): purearray default-protection set --pgroup
\<POD\>::\<PGROUP\> \<POD\>
Example: purearray default-protection set --pgroup pod1::pg1
pod1
Ratchet the Protection Group: Ensure SafeMode is enabled on the default
protection group to prevent manual eradication.
Command Syntax: purepgroup retention-lock ratchet \<PGROUP\>

## 4.5 Ensure at least one encrypted array connection is configured for replication (Manual)

Level: L1

To align with the security recommendations, establish an encrypted array connection
using an encrypted pre-shared key, and ensure your production data is actively
replicating.
From the GUI:
Get the Connection Key: Log in to the target array, navigate to Protection \>
Array, click the menu icon in the Connected Arrays panel, and select Create
Encrypted Connection Key. Copy the key.
Connect the Arrays: Log in to the source array, navigate to Protection \> Array,
click the menu icon in the Connected Arrays panel, and select Connect Array.
Enter the target array's Management Address, select the Type (Async or Sync
Replication), provide the Encrypted Connection Key, ensure Replication
Transport is set to Ethernet (IP), and toggle Encrypted to enabled (blue). Click
Connect.
(Optional - Encrypt an Existing Connection): Click the menu icon for an existing
connection and select Edit Connected Array, toggle Encrypted to enabled
(blue), and click Save. You will be required to provide a newly generated
encrypted connection key from the target array.
Protect the Data: Navigate to Storage \> Volumes or Storage \> File Systems
and assign your data to a pod or protection group configured for replication.
From the CLI:
Get the Encrypted Key: On the target array, run the command purearray list --
connection-key --encrypted to generate a one-time-use encrypted pre-shared
key.
Connect the Arrays: On the source array, run the purearray connect command
with the --encrypted flag.
Command Syntax: purearray connect --management-address
\<IP_OR_FQDN\> --type \<async-replication|sync-replication\> --
encrypted
Action: Purity will prompt you interactively to paste the encrypted connection key.
Encrypt an Existing Connection: If an unencrypted connection already exists,
you can secure it using the purearray connection enable command.
Command Syntax: purearray connection enable --encrypted
\<ARRAY_NAME\>
Action: Purity will prompt you interactively to paste a newly generated encrypted
connection key from the target array.

## 4.6 Ensure a snapshot offload target using HTTPS is configured when no array connection is available (Manual)

Level: L2

To align with the security recommendations, establish an offload target to act as a
secondary backup repository and ensure secure transmission by enforcing HTTPS for
any custom endpoints.
From the GUI:
Navigate to Protection \> Array.
In the Offload Targets panel, click the + (connect) icon.
In the Connect Offload Target window, select the Protocol (s3 or azure).
For Azure Blob: Type a target Name, the Microsoft Azure Account name, the
Container name, and the Secret Access Key.
For S3: Type a target Name, the AWS Access Key ID, the Bucket name, and
the Secret Access Key.
If a custom endpoint/URI is required, ensure it begins with https://.
If this is the first time a FlashArray is connecting to this specific bucket or
container and it is currently empty, select the check box to Initialize the target.
Click Connect.
From the CLI:
Connect to Azure Blob: Connect the array to a Microsoft Azure Blob container
using the pureoffload azure connect command. (Note: Purity//FA will
prompt you interactively to enter the secret access key twice).
Command Syntax: pureoffload azure connect --account-name
\<ACCOUNT\> --container-name \<CONTAINER\> \<TARGET_NAME\>
Connect to S3: Connect the array to an S3 bucket using the pureoffload s3
connect command. If using a custom URI, enforce HTTPS using the --uri flag.
(Note: Purity//FA will prompt you interactively to enter the secret access key
twice).
Command Syntax: pureoffload s3 connect --access-key-id
\<KEY_ID\> --bucket \<BUCKET\> --uri https://\<URI\>
\<TARGET_NAME\>
Initialize the target (Optional): Append the --initialize flag to either command if
this is the first time the array is connecting to the empty Azure container or S3
bucket.

## 4.7 Ensure the health of array connections and offload targets is continuously monitored (Manual)

Level: L1

Because this is a continuous monitoring procedure, remediation involves establishing
regular manual or automated review processes to track connection metrics and respond
to anomalies.
From the GUI (for manual monitoring):
Navigate to Protection \> Array.
In the Connected Arrays panel, monitor the Status column. A status of
connecting indicates an unhealthy connection (typically due to network issues),
while quarantined indicates an unstable synchronous replication path that has
been temporarily embargoed.
In the Offload Targets panel, monitor the Status column. A status of connecting
indicates an unhealthy network connection to the bucket/container, while Not
Connected indicates the offload app itself is not running.
Navigate to Health \> Alerts to proactively review any generated alerts citing
degraded connections or unhealthy paths.
From the CLI (for manual monitoring or scripted checks): Establish a scheduled
process (such as a cron job via REST API or SSH) to periodically execute the following
diagnostic commands:
Monitor Array Connections: Run purearray connection list periodically.
Investigate any paths that do not report a connected status.
Monitor Offload Targets: Run pureoffload list periodically to ensure external
storage targets are successfully reachable.
Monitor ActiveDR/ActiveCluster: Run purepod replica-link list to check for
unhealthy ActiveDR links, and purepod list --mediator to ensure the Pure1 Cloud
Mediator is Online and not Unreachable.
Monitor Alerts: Run purealert list to view recent system alerts regarding
connectivity drops. (Note: The puremessage command was deprecated in
Purity//FA 6.8.0 and its functionality is now handled by purealert).
