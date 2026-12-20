# Remediation steps - CIS Tanium 7.x Application on TanOS STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 TANS-AP-000005 The Tanium max_soap_sessions_total setting must be explicitly enabled to limit the number of simultaneous sessions. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
Application, access the Tanium Application web user interface (UI) and log on
with multifactor authentication.
2. Click "Administration" on the top navigation banner.
3. Under "Configuration", select "Settings".
4. Click the "Advanced Settings" tab.
5. Click "Create Setting".
6. Select "Server" for "Setting Type".
7. In the "Create Platform Setting" dialog box, enter "max_soap_sessions_total" for
"Name".
8. Select the "Numeric" radio button from "Value Type".
9. Use this formula for determining "Setting Value" {(Number of Users) * 1024 =
max_soap_sessions_total}
10. Click "Save".
11. Add this setting to the system documentation for validation.

## 1.2 TANS-AP-000010 The Tanium max_soap_sessions_per_user setting must be explicitly enabled to limit the number of simultaneous sessions. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
Application, access the Tanium Application web user interface (UI) and log on
with multifactor authentication.
2. Click "Administration" on the top navigation banner.
3. Under "Configuration", select "Settings".
4. Click the "Advanced Settings" tab.
5. Click "Create Setting".
6. Select "Server" for "Setting Type".
7. In the "Create Platform Setting" dialog box, enter
"max_soap_sessions_per_user" for "Name".
8. Select the "Numeric" radio button from "Value Type".
9. Enter "1024" for the "Value:".
10. Click "Save".
11. Add this setting to the system documentation for validation.

## 1.3 TANS-AP-000020 The Tanium Application Server console must be configured to initiate a session lock after a 15-minute period of inactivity. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
Application, access the Tanium Application web user interface (UI) and log on
with multifactor authentication.
2. Click "Administration" on the top navigation banner.
3. Under "Configuration", select "Settings".
4. Click the "Advanced Settings" tab.
5. Click "Create Setting".
6. Select "Server" box for "Setting Type".
7. In the "Create Platform Setting" dialog box enter "max_console_idle_seconds" for
"Name".
8. Select the "Numeric" radio button from "Value Type".
9. Select "Value" and enter a value between the range of "1 - 900".
10. Click "Save".
11. Add this setting to the system documentation for validation.

## 1.4 TANS-AP-000040 The Tanium Server must be set to only allow connections from endpoints when TLS is used. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
Application, access the Tanium Application web user interface (UI) and log on
with multifactor authentication.
2. Click "Administration" on the top navigation banner.
3. Under "Configuration", select "Settings".
4. Click the "Advanced Settings" tab.
5. Click "Create Setting".
6. Select "Server" box for "Setting Type."
7. In "Create Platform Setting" dialog box, enter "require_client_tls_315_flag" for
"Name".
8. Select "Numeric" radio button for "Value Type".
9. Enter "1" for "Value".
10. Click "Save".

## 1.5 TANS-AP-000045 Tanium Trusted Content providers must be documented. (Manual)

Level: CAT II

Prepare and maintain documentation identifying the Tanium trusted content providers
along with the SHA-256 Hash from their respective public keys.

## 1.6 TANS-AP-000050 Content providers must provide their public key to the Tanium administrator to import for validating signed content. (Manual)

Level: CAT II

Note: If only using Tanium-provided content and not accepting content from any other
content providers, this is Not Applicable.
Obtain documentation from the Tanium System Administrator that contains the public
key validation data.
1. Access the Tanium Server interactively.
2. Log on to the TanOS server with the tanadmin role.
3. Press "2" for "Tanium Operations Menu," and then press "Enter".
4. Press "5" for "Manage Custom Signing Keys," and then press "Enter".
5. Press "A" for "List Content Signing Keys," and then press "Enter".
6. Check the provided documentation and either update the document with the
name and SHA-256 hash of the key or remove the key.

## 1.7 TANS-AP-000055 Tanium public keys of content providers must be validated against documented trusted content providers. (Manual)

Level: CAT II

Note: If only using Tanium-provided content and not accepting content from any other
content providers, this is Not Applicable.
Obtain documentation from the Tanium System Administrator that contains the public
key validation data.
1. Access the Tanium Server interactively.
2. Log on to the TanOS server with the tanadmin role.
3. Press "2" for "Tanium Operations Menu," and then press "Enter".
4. Press "5" for "Manage Custom Signing Keys," and then press "Enter".
5. Press "A" for "List Content Signing Keys," and then press "Enter".
6. Check the provided documentation and either update the document with the
name and SHA-256 hash of the key or remove the key.

## 1.8 TANS-AP-000065 The Tanium Application Server must be configured to only use LDAP for account management functions. (Manual)

Level: CAT II

Vendor documentation can be downloaded from the following URL:
https://docs.tanium.com/platform_user/platform_user/console_using_ldap.html?Highligh
t=LDAP
1. Using a web browser on a system that has connectivity to the Tanium
Application, access the Tanium Application web user interface (UI) and log on
with multi-factor authentication.
2. Click "Administration" on the top navigation banner.
3. Under "Configuration," select "LDAP/AD Sync Configurations".
4. Follow the vendor documentation titled "Integrating with LDAP Servers" to
implement correct configuration settings for this requirement.

## 1.9 TANS-AP-000100 Tanium Computer Groups must be used to restrict console users from affecting changes to unauthorized computers. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium Server,
access the Tanium Server web user interface (UI) and log on with multi-factor
authentication.
2. Click "Administration" on the top navigation banner.
3. Select the "Computer Groups" tab.
4. Configure specific Computer Groups to facilitate the management of computers
by authorized individuals for those computers.
Note: Tanium offers two ways to define computer groups. Refer to documentation for
explanation found here:
https://docs.tanium.com/platform_user/platform_user/console_computer_groups.html#C
omputer_Group_types.

## 1.10 TANS-AP-000105 Documentation identifying Tanium console users, their respective User Groups, Computer Groups, and Roles must be maintained. (Manual)

Level: CAT II

Prepare and maintain documentation identifying the Tanium console users and their
respective User Groups, Roles, Computer Groups, and associated LDAP security
groups.

## 1.11 TANS-AP-000110 The Tanium application must be configured to use Tanium User Groups in a manner consistent with the model outlined within the environment's system documentation. (Manual)

Level: CAT II

Consult the documentation identifying the Tanium User Groups and their respective
Role(s).
1. Using a web browser on a system that has connectivity to the Tanium
Application, access the Tanium Application web user interface (UI) and log on
with multi-factor authentication.
2. Click "Administration" on the top navigation banner.
3. Under Permissions, select "User Groups".
4. Click each User Group and add any missing Role(s).
5. For any missing User Groups, make the appropriate adjustments in LDAP.

## 1.12 TANS-AP-000115 Documentation identifying Tanium console users and their respective Computer Group rights must be maintained. (Manual)

Level: CAT II

Prepare and maintain documentation identifying the Tanium console users and their
respective Computer Group rights.

## 1.13 TANS-AP-000120 The Tanium Action Approval feature must be enabled for two-person integrity when deploying actions to endpoints. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
Application, access the Tanium Application web user interface (UI) and log on
with multifactor authentication.
2. Click "Administration" on the top navigation banner.
3. Under "Configuration", select "Settings".
4. Click the "Advanced Settings" tab.
5. If "require_action_approval" does not exist, click "Create Setting".
6. Select "Server" for "Setting Type".
7. In the "Create Platform Setting" dialog box, enter "require_action_approval" for
"Name".
8. Select "Numeric" radio button from "Value Type".
9. Select "Value" and enter "1".
10. Click "Save".

## 1.14 TANS-AP-000130 The Tanium documentation identifying recognized and trusted IOC streams must be maintained. (Manual)

Level: CAT II

Prepare and maintain documentation identifying the Threat Response trusted stream
sources.

## 1.15 TANS-AP-000135 Tanium Threat Response must be configured to receive IOC streams only from trusted sources. (Manual)

Level: CAT II

Consult the documentation on trusted intel subscription feeds.
1. Using a web browser on a system that has connectivity to the Tanium
Application, access the Tanium Application web user interface (UI) and log on
with multi-factor authentication.
2. Click "Modules" on the top navigation banner.
3. Click "Threat Response".
4. Expand the left menu.
5. Click "Intel".
6. Select "Sources".
7. Click "New Source".
8. Select the specified Source from the list.
9. Fill out the specified information based on the documented trusted intel feeds.
10. Select "Create".

## 1.16 TANS-AP-000140 The Tanium documentation identifying recognized and trusted folders for Threat Response Local Directory Source must be maintained. (Manual)

Level: CAT II

Prepare and maintain documentation identifying the Tanium Threat Response Local
Directory Source maintainers.

## 1.17 TANS-AP-000150 The Tanium documentation identifying recognized and trusted SCAP sources must be maintained. (Manual)

Level: CAT II

If the site does not have the Tanium Comply module, or does not use Tanium Comply
for compliance validation, this finding is Not Applicable.
Prepare and maintain documentation identifying the source of SCAP sources that will
be used by the Tanium Comply module.

## 1.18 TANS-AP-000155 The Tanium documentation identifying recognized and trusted OVAL feeds must be maintained. (Manual)

Level: CAT II

If the site does not have Tanium Comply module, or does not use Tanium Comply for
passive vulnerability scanning, this finding is Not Applicable.
Prepare and maintain documentation identifying the source of OVAL feeds that will be
used by Tanium Comply module.

## 1.19 TANS-AP-000160 Tanium Comply must be configured to receive SCAP content only from trusted sources. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
Application, access the Tanium Application web user interface (UI) and log on
with multi-factor authentication.
2. Click "Modules" on the top banner of the console.
3. Click "Comply".
4. Click the menu on the left side of the interface and then click "Compliance" under
"Standards".
5. Delete any compliance benchmarks that come from nontrusted sources.

## 1.20 TANS-AP-000165 Tanium Comply must be configured to receive OVAL feeds only from trusted sources. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
Application, access the Tanium Application web user interface (UI) and log on
with multi-factor authentication.
2. Click "Modules" on the top navigation banner.
3. Click "Comply".
4. Expand the left menu.
5. Under "Standards," click "Vulnerability".
6. Delete any vulnerability sources configured to nontrusted sources, or reconfigure
to point to trusted sources.

## 1.21 TANS-AP-000175 The publicly accessible Tanium application must display the Standard Mandatory DOD Notice and Consent Banner before granting access to the application. (Manual)

Level: CAT II

For Tanium Server versions greater than or equal to 7.5.6.1108:
1. Using a web browser on a system that has connectivity to the Tanium
Application, access the Tanium Application web user interface (UI) and log on
with multifactor authentication.
2. Click "Administration" on the top navigation banner.
3. Under Configuration, select "Settings".
4. Click "Advanced Settings".
5. In the Filter Items box on the top right, search for
"console_PreLoginBannerHTMLText" and select it.
6. In the "Value" field, enter the statement below:

```text
"You are accessing a U.S. Government (USG) Information System (IS) that is provided for USG-authorized use only. By using this IS (which includes any device attached to this IS), you consent to the following conditions: The USG routinely intercepts and monitors communications on this IS for purposes including, but not limited to, penetration testing, COMSEC monitoring, network operations and defense, personnel misconduct (PM), law enforcement (LE), and counterintelligence (CI) investigations. At any time, the USG may inspect and seize data stored on this IS. Communications using, or data stored on, this IS are not private, are subject to routine monitoring, interception, and search, and may be disclosed or used for any USG-authorized purpose. This IS includes security measures (e.g., authentication and access controls) to protect USG interests--not for your personal benefit or privacy. Notwithstanding the above, using this IS does not constitute consent to PM, LE or CI investigative searching or monitoring of the content of privileged communications, or work product, related to personal representation or services by attorneys, psychotherapists, or clergy, and their assistants. Such communications and work product are private and confidential. See User Agreement for details."
```

9. Click "Save".
Note: An html file can be uploaded in place of the above similar to previous versions of
Tanium as shown below.
Tanium Server versions below 7.5.6.110:
1. Create an .html file composed of the DOD-authorized warning banner verbiage.

```text
"<html>You are accessing a U.S. Government (USG) Information System (IS) that is provided for USG-authorized use only. By using this IS (which includes any device attached to this IS), you consent to the following conditions: The USG routinely intercepts and monitors communications on this IS for purposes including, but not limited to, penetration testing, COMSEC monitoring, network operations and defense, personnel misconduct (PM), law enforcement (LE), and counterintelligence (CI) investigations. At any time, the USG may inspect and seize data stored on this IS. Communications using, or data stored on, this IS are not private, are subject to routine monitoring, interception, and search, and may be disclosed or used for any USG-authorized purpose. This IS includes security measures (e.g., authentication and access controls) to protect USG interests--not for your personal benefit or privacy. Notwithstanding the above, using this IS does not constitute consent to PM, LE or CI investigative searching or monitoring of the content of privileged communications, or work product, related to personal representation or services by attorneys, psychotherapists, or clergy, and their assistants. Such communications and work product are private and confidential. See User Agreement for details.</html>"
```

2. Name the file "banner.html".
3. Use SFTP to upload the HTML banner file to the /incoming folder.
4. Log on to the TanOS server with the tanadmin user role.
5. Enter 2: Tanium Operations \>\> X: Advanced Operations \>\> 4: Manage HTML
Banner and follow the prompts to copy the HTML banner file to the appropriate
location.
6. Using a web browser on a system that has connectivity to the Tanium
Application, access the Tanium Application web user interface (UI) and log on
with multifactor authentication.
7. Click "Administration" on the top navigation banner.
8. Under Configuration, select "Settings".
9. Select "Advanced Settings".
10. Search for "console_PreLoginBannerHTML".
11. Confirm "console_PreLoginBannerHTML" a value of "banner.html".
Note: If the above setting is not present, create it using the following steps.
1. Click "Add Setting".
2. Select "Server" for "Setting Type".
3. In "Create Platform Setting" dialog box, enter "console_PreLoginBannerHTML"
for "Platform Setting Name".
4. Select "Text" radio button from "Value Type".
5. Enter "banner.html" for "Value:".
6. Click "Save".

## 1.22 TANS-AP-000180 The publicly accessible Tanium application must retain the Standard Mandatory DOD Notice and Consent Banner on the screen until users acknowledge the usage conditions and take explicit actions to log on for further access. (Manual)

Level: CAT II

For Tanium Server versions greater than or equal to 7.5.6.1108:
1. Using a web browser on a system that has connectivity to the Tanium
Application, access the Tanium Application web user interface (UI) and log on
with multifactor authentication.
2. Click "Administration" on the top navigation banner.
3. Under Configuration, select "Settings".
4. Click "Advanced Settings".
5. In the Filter Items box on the top right, search for
"console_PreLoginBannerHTMLText" and select it.
6. In the "Value" field enter the statement below:

```text
"You are accessing a U.S. Government (USG) Information System (IS) that is provided for USG-authorized use only. By using this IS (which includes any device attached to this IS), you consent to the following conditions: The USG routinely intercepts and monitors communications on this IS for purposes including, but not limited to, penetration testing, COMSEC monitoring, network operations and defense, personnel misconduct (PM), law enforcement (LE), and counterintelligence (CI) investigations. At any time, the USG may inspect and seize data stored on this IS. Communications using, or data stored on, this IS are not private, are subject to routine monitoring, interception, and search, and may be disclosed or used for any USG-authorized purpose. This IS includes security measures (e.g., authentication and access controls) to protect USG interests--not for your personal benefit or privacy. Notwithstanding the above, using this IS does not constitute consent to PM, LE or CI investigative searching or monitoring of the content of privileged communications, or work product, related to personal representation or services by attorneys, psychotherapists, or clergy, and their assistants. Such communications and work product are private and confidential. See User Agreement for details."
```

9. Click "Save".
Note: An html file can be uploaded in place of the above, similar to previous versions of
Tanium as seen below.
Tanium Server versions below 7.5.6.1108:
1. Create an .html file composed of the DOD-authorized warning banner verbiage.

```text
"<html>You are accessing a U.S. Government (USG) Information System (IS) that is provided for USG-authorized use only. By using this IS (which includes any device attached to this IS), you consent to the following conditions: The USG routinely intercepts and monitors communications on this IS for purposes including, but not limited to, penetration testing, COMSEC monitoring, network operations and defense, personnel misconduct (PM), law enforcement (LE), and counterintelligence (CI) investigations. At any time, the USG may inspect and seize data stored on this IS. Communications using, or data stored on, this IS are not private, are subject to routine monitoring, interception, and search, and may be disclosed or used for any USG-authorized purpose. This IS includes security measures (e.g., authentication and access controls) to protect USG interests--not for your personal benefit or privacy. Notwithstanding the above, using this IS does not constitute consent to PM, LE or CI investigative searching or monitoring of the content of privileged communications, or work product, related to personal representation or services by attorneys, psychotherapists, or clergy, and their assistants. Such communications and work product are private and confidential. See User Agreement for details.</html>"
```

2. Name the file "banner.html".
3. Use SFTP to upload the HTML banner file to the /incoming folder.
4. Log on to the TanOS server with the tanadmin user role.
5. Enter 2: Tanium Operations \>\> X: Advanced Operations \>\> 4: Manage HTML
Banner and follow the prompts to copy the HTML banner file to the appropriate
location.
6. Using a web browser on a system that has connectivity to the Tanium
Application, access the Tanium Application web user interface (UI) and log on
with multifactor authentication.
7. Click "Administration" on the top navigation banner.
8. Under Configuration, select "Settings".
9. Select "Advanced Settings".
10. Search for "console_PreLoginBannerHTML".
11. Confirm "console_PreLoginBannerHTML" a value of "banner.html".
Note: If the above setting is not present, create it using the following steps.
1. Click "Add Setting".
2. Select "Server" for "Setting Type".
3. In "Create Platform Setting" dialog box, enter "console_PreLoginBannerHTML"
for "Platform Setting Name".
4. Select "Text" radio button from "Value Type".
5. Enter "banner.html" for "Value:".
6. Click "Save".

## 1.23 TANS-AP-000195 Multifactor authentication must be enabled and enforced on the Tanium Server for all access and all accounts. (Manual)

Level: CAT II

Use the vendor documentation titled "Multi-Factor Authentication" to implement correct
configuration settings for this requirement.
Vendor documentation can be downloaded from the following URL:
https://docs.tanium.com/platform_deployment_reference/platform_deployment_referenc
e/smart_card_authentication.html#cac_Tanium_Appliance
1. Access the Tanium Server interactively.
2. Log on to the TanOS server with the tanadmin user role.
3. Enter "2" to access the "Tanium Operations" menu.
4. Enter "2" to access the "Tanium Configuration" Settings menu.
5. Enter "1" to access the "Edit Tanium Server Settings" menu.
6. Validate the value for "ForceSOAPSSLClientCert" is set to "1".
7. Validate the following keys exist and are configured:
7A. "ClientCertificateAuthField"
For example:
X509v3 Subject Alternative Name.
7B. "ClientCertificateAuthRegex"
For example:
.:\s(\d+)@.
Note: This regex may vary.
7C. "ClientCertificateAuth"
For example:
/opt/Tanium/TaniumServer/cac.pem
Note: The path name is case sensitive.
7D. "TrustedHostList"
For example:
Append 127.0.0.1 (for IPv4) and [::1] (for IPv6).

## 1.24 TANS-AP-000260 The Tanium application must alert the ISSO and SA (at a minimum) in the event of an audit processing failure. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
Application, access the Tanium Application web user interface (UI) and log on
with multi-factor authentication.
2. Click "Modules" on the top navigation banner.
3. Click "Connect".
4. Expand the left menu.
5. Click "Connections".
6. Configure a Connection for the "Tanium Audit Source" source from the Tanium
Application to a SIEM tool.
Work with the SIEM administrator to configure an alert when no audit data is received
from Tanium based on the defined schedule of connections.

## 1.25 TANS-AP-000270 The Tanium application must be configured to send audit records from multiple components within the system to a central location for review and analysis of audit records. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
Application, access the Tanium Application web user interface (UI) and log on
with multi-factor authentication.
2. Click "Modules" on the top navigation banner.
3. Click "Connect".
4. Click "Create Connection".
5. In the "Configuration" section under "Source," select "Tanium Audit Source" as
the source from the drop-down menu.
6. In the "Configuration" section under "Destination," select the desired Destination
and fill in the respective fields.
7. In the "Configure Output" section under "Format," select the desired file format
type.
8. In the "Schedule" section, select the desired schedule.
9. Click "Create Connection".

## 1.26 TANS-AP-000280 The Tanium applications must provide the capability to filter audit records for events of interest based upon organization-defined criteria. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
Application, access the Tanium Application web user interface (UI) and log on
with multi-factor authentication.
2. Click "Modules" on the top navigation banner.
3. Click "Connect".
4. Expand the left menu.
5. Click "Connections".
6. Click "Create Connection" or if importing, click "Import".
7. Give the "Connection" a name and description.
8. In the "Configuration" section, select "Event" as the source.
9. Select appropriate source under "Event Group". Any source to generate interest-
based events (Discover, Asset, IM, THR, etc.).
10. Select the appropriate events to send.
Note: Consult with the Tanium System Administrator for the Destination.
11. Select "Listen for this Event".
12. Click "Save".

## 1.27 TANS-AP-000295 Access to Tanium logs on each endpoint must be restricted by permissions. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
Application, access the Tanium Application web user interface (UI) and log on
with multi-factor authentication.
2. Ask the question "Get Tanium Client Directory Permissions from all machines".
Tanium will parse the script and return a row for "Restricted" and a row for "Not
Restricted", with their respective client counts.
3. Click the "Not Restricted" row.
4. Select "Deploy Action".
In the "Deploy Action" dialog box, the package "Client Service Hardening - Set SYSTEM
only permissions on Tanium Client directory" will be selected.
The clients, which have their Tanium Client directory "Not Restricted" will be displayed
in the bottom window.
5. Choose a schedule to deploy the hardening.
6. Under "Targeting Criteria," in the Action Group, select "All Computers" from the
drop-down.
7. Click "Deploy Action".
8. Verify settings.
9. Click "Show Client Status Details".

## 1.28 TANS-AP-000305 The Tanium application must prohibit user installation, modification, or deletion of software without explicit privileged status. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
Application, access the Tanium Application web user interface (UI) and log on
with multi-factor authentication.
2. Click "Administration" on the top navigation banner.
3. Under Permissions, select "Users".
4. Analyze the users configured in the Tanium interface.
5. Determine least privileged access required for each user to perform their
respective duties.
6. Move users to the appropriate LDAP security group to ensure the user is synced
to the appropriate Tanium User Role.
7. If the appropriate LDAP security groups are not already configured, create the
groups and add the appropriate users.
8. Ensure LDAP sync repopulates the Tanium Users' associated Roles accordingly.

## 1.29 TANS-AP-000330 The Tanium cryptographic signing capabilities must be enabled on the Tanium Clients to safeguard the authenticity of communications sessions when answering requests from the Tanium Server. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
Application, access the Tanium Application web user interface (UI) and log on
with multifactor authentication.
2. Click "Administration" on the top navigation banner.
3. Under "Configuration", select "Settings".
4. Click the "Advanced Settings" tab.
5. Click "Create Setting".
6. Select "Client" for "Setting Type."
7. In the "Create Platform Setting" dialog box, enter
"AllQuestionsRequireSignatureFlag" for "Name".
8. Select "Numeric" radio button for "Value Type".
9. Enter "1" for "Value".
10. Click "Save".

## 1.30 TANS-AP-000335 The Tanium cryptographic signing capabilities must be enabled on the Tanium Server. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
Application, access the Tanium Application web user interface (UI) and log on
with multifactor authentication.
2. Click "Administration" on the top navigation banner.
3. Under "Configuration", select "Settings".
4. Click the "Advanced Settings" tab.
5. Click "Create Setting".
6. Select "Server" for "Setting Type."
7. In "Create Platform Setting" dialog box, enter "sign_all_questions_flag" for
"Name".
8. Select the "Numeric" radio button for "Value Type".
9. Enter "1" for "Value".
10. Click "Save".

## 1.31 TANS-AP-000355 Firewall rules must be configured on the Tanium Endpoints for Client-to-Server communications. (Manual)

Level: CAT II

1. Consult with the personnel who maintain the Enterprise Security Suite to
configure host-based and network firewall rules to allow the following:
1A. Tanium Clients or Zone Clients over TCP port 17472, bi-directionally.
2. Consult with the boundary network firewall administrator to create a rule to allow
the following:
2A. TCP traffic on port 17472 from any computer to be managed on a local area
network to any other computer to be managed on the same local area network.

## 1.32 TANS-AP-000360 Firewall rules must be configured on the Tanium Server for Client-to-Server communications. (Manual)

Level: CAT II

1. Consult with the personnel who maintain the Enterprise Security Suite to
configure host-based and network firewall rules to allow the following:
1A. Tanium Clients or Zone Clients over TCP port 17472, bi-directionally.
2. Consult with the boundary network firewall administrator to create a rule to allow
the following:
2A. TCP traffic on port 17472 from any computer to be managed on a local area
network to any other computer to be managed on the same local area network.

## 1.33 TANS-AP-000365 Firewall rules must be configured on the Tanium Zone Server for Client-to-Zone Server communications. (Manual)

Level: CAT II

1. Consult with the personnel who maintain the Enterprise Security Suite to
configure host-based and network firewall rules to allow the following:
1A. Tanium Clients or Zone Clients over TCP port 17472, bi-directionally.

## 1.34 TANS-AP-000370 The Tanium Application Server must be configured to prohibit or restrict the use of organization-defined functions, ports, protocols, and/or services, as defined in the PPSM CAL and vulnerability assessments. (Manual)

Level: CAT II

Submit a formal request to have the Tanium communication ports evaluated and added
to the PPSM CAL.

## 1.35 TANS-AP-000415 The Tanium endpoint must have the Tanium Servers public key in its installation. (Manual)

Level: CAT II

For systems which do not have a valid key for the Tanium Server, redeploy the client
software using the Tanium Client Management (TCM) or work with the Tanium System
Administrator to accomplish this.
Documentation on TCM: https://docs.tanium.com/client/client/index.html.

## 1.36 TANS-AP-000425 The Tanium application must enforce a minimum 15-character password length. (Manual)

Level: CAT II

Console Users:
Per guidance, Enterprise Console users are inherited via LDAP synchronization, as
such passwords are not managed or enforced at the Tanium application level.
Local TanOS account:
1. Access the Tanium Server interactively.
2. Log on to the TanOS server with the tanadmin role.
3. Press "C" for "User Administration Menu," and then press "Enter".
4. Press "L" for "Local Tanium User Management," and then press "Enter".
5. Press "B" for "Security Policy Local Authentication Service," and then press
"Enter".
6. Type "yes," and then press "Enter".
7. Input the following settings, pressing "Enter" after every value:
8. a) Minimum Password Lifetime - 1
9. b) Maximum Password Lifetime - 60
10. c) Minimum Password Length - 15
11. d) Minimum Password History - 5
12. e) Password Lockout - TRUE
13. f) Maximum Password Attempts - 3
14. Type "yes" to accept the new password policy.

## 1.37 TANS-AP-000470 Tanium must enforce 24 hours/one day as the minimum password lifetime. (Manual)

Level: CAT II

Console Users:
Per guidance, Enterprise Console users are inherited via LDAP synchronization as such
passwords are not managed or enforced at the Tanium application level.
Local TanOS account:
1. Access the Tanium Server interactively.
2. Log on to the TanOS server with the tanadmin role.
3. Press "C" for "User Administration Menu," and then press "Enter".
4. Press "L" for "Local Tanium User Management," and then press "Enter".
5. Press "B" for "Security Policy Local Authentication Service," and then press
"Enter".
6. Type "yes" and press "Enter".
7. Input the following settings, pressing "Enter" after every value:
8. a) Minimum Password Lifetime - 1
9. b) Maximum Password Lifetime - 60
10. c) Minimum Password Length - 15
11. d) Minimum Password History - 5
12. e) Password Lockout - TRUE
13. f) Maximum Password Attempts - 3
14. Type "yes" to accept the new password policy.

## 1.38 TANS-AP-000475 The Tanium application must enforce a 60-day maximum password lifetime restriction. (Manual)

Level: CAT II

Console Users:
Per guidance, Enterprise Console users are inherited via LDAP synchronization as such
passwords are not managed or enforced at the Tanium application level.
Local TanOS account:
1. Access the Tanium Server interactively.
2. Log on to the TanOS server with the tanadmin role.
3. Enter "" for "User Administration Menu," and then press "Enter".
4. Enter "L" for "Local Tanium User Management," and then press "Enter".
5. Enter "B" for "Security Policy Local Authentication Service," and then press
"Enter".
6. Type "yes," and then press "Enter".
7. Input the following settings, pressing "Enter" after every value:
8. a) Minimum Password Lifetime - 1
9. b) Maximum Password Lifetime - 60
10. c) Minimum Password Length - 15
11. d) Minimum Password History - 5
12. e) Password Lockout - TRUE
13. f) Maximum Password Attempts - 3
14. Type "yes" to accept the new password policy.

## 1.39 TANS-AP-000480 The Tanium Server certificates must have Extended Key Usage entries for the serverAuth object TLS Web Server Authentication and the clientAuth object TLS Web Client Authentication. (Manual)

Level: CAT II

Request or regenerate the certificate being used to include both the "Server
Authentication" and "Client Authentication" objects.

## 1.40 TANS-AP-000490 The Tanium application must be configured for LDAP user/group synchronization to map the authenticated identity to the individual user or group account for PKI-based authentication. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
Application, access the Tanium Application web user interface (UI) and log on
with multi-factor authentication.
2. Click "Administration" on the top navigation banner.
3. Under "Configuration," select "LDAP/AD Sync Configurations".
4. Verify a sync exists under "Enabled Servers".
5. If no sync exists, click "Add Server".
6. Fill in the correct information for connecting to the organizations LDAP server.
Work with a systems administrator to get this information if necessary.
7. Click "Save".
8. If a sync exists and it is disabled, click the edit icon.
9. Change the status to "enabled".
10. Click "Save".

## 1.41 TANS-AP-000505 The Tanium application must uniquely identify and authenticate nonorganizational users (or processes acting on behalf of nonorganizational users). (Manual)

Level: CAT II

Prepare and maintain documentation identifying the Tanium console users and their
respective User Groups, Roles, Computer Groups, and associated LDAP security
groups.

## 1.42 TANS-AP-000555 The Tanium application must separate user functionality (including user interface services) from information system management functionality. (Manual)

Level: CAT II

Prepare and maintain documentation identifying the Tanium console users and their
respective User Groups, Roles, Computer Groups, and associated LDAP security
groups.

## 1.43 TANS-AP-000600 The Tanium Server and Client applications must have logging enabled. (Manual)

Level: CAT II

Tanium Server:
1. Using a web browser on a system that has connectivity to the Tanium
Application, access the Tanium Application web user interface (UI) and log on
with multi-factor authentication.
2. Click "Administration" on the top navigation banner.
3. Under "Configuration," select "Common".
4. Select "Log Level".
5. In "Log Verbosity Level for Troubleshooting," verify current level for "Tanium
Server" is set.
Tanium Client:
1. Using a web browser on a system that has connectivity to the Tanium
Application, access the Tanium Application web user interface (UI) and log on
with multi-factor authentication.
2. Click "Modules" on the top navigation banner.
3. Click "Interact".
4. In the "Explore Data" box, type the following question:
5. 4A. Get Tanium Client Explicit Setting[LogVerbosityLevel] \< 1 and Is Windows
from all machines with Tanium Client Explicit Setting[LogVerbosityLevel] \< 1
6. Select the row with "Is windows" set to "True" and deploy the following action and
settings:
7. a) Deployment Package: Modify Tanium Client Setting
8. b) RegType: REG_DWORD
9. c) ValueName: LogVerbosityLevel
10. d) ValueData: 1 or higher
11. Schedule Deployment
12. a) Distribute over: 1 hour
13. Click "Show Preview to continue".
14. Click "Deploy Action".
15. Select the row with "Is windows" set to "False" and deploy the following action
and settings:
16. a) Deployment Package: Modify Tanium Client Setting [Non-Windows]
17. b) RegType: NUMERIC
18. c) ValueName: LogVerbosityLevel
19. d) ValueData: 1 or higher
20. Schedule Deployment
21. a) Distribute over: 1 hour
22. Click "Show Preview to continue".
23. Click "Deploy Action".

## 1.44 TANS-AP-000630 The Tanium application must restrict the ability of individuals to use information systems to launch organization-defined denial-of-service (DoS) attacks against other information systems. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
Application, access the Tanium Application web user interface (UI) and log on
with multifactor authentication.
2. Click "Administration" on the top navigation banner.
3. Under "Configuration", select "Settings".
4. Click the "Advanced Settings" tab.
5. Click "Create Setting".
6. Select "Server" for "Setting Type".
7. In "Create Platform Setting" dialog box, enter "require_action_approval" does not
exist: Flag" for " Name".
8. Select the "Numeric" radio button for "Value Type".
9. Enter "1" for "Value".
10. Click "Save".

## 1.45 TANS-AP-000635 The Tanium application must manage bandwidth throttles to limit the effects of information flooding types of Denial of Service (DoS) attacks. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
Application, access the Tanium Application web user interface (UI) and log on
with multi-factor authentication.
2. Click "Administration" on the top navigation banner.
3. Under "Configuration," select "Bandwidth Throttles".
4. Click "Add" on the line for "Global Throttle for All Data".
5. Work with Tanium Administrator to configure the required bandwidth throttles.
6. Click "Save".
7. Work with the Tanium Administrator to confirm or set settings for the remaining
options:
7A. Global Throttle for Package Files.
7B. Global Throttle for Sensors.
7C. Site Throttles.

## 1.46 TANS-AP-000655 The Tanium application must reveal error messages only to the ISSO, ISSM, and SA. (Manual)

Level: CAT II

1. Access the Tanium Server interactively.
2. Log on to the TanOS server with the tanadmin role, or any additional user with
administrative privileges.
3. Enter "C" for "User Administration Menu," and then press "Enter".
4. Enter "U" for "TanOS User Management," and then press "Enter".
5. Work with Tanium System Administrator to either document approved accounts
or remove nonapproved accounts.

## 1.47 TANS-AP-000700 Tanium must notify system administrator (SA) and the information system security officer (ISSO) when accounts are created. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
Application, access the Tanium Application web UI and log on with multifactor
authentication.
2. Click "Modules" on the top navigation banner.
3. Click "Connect".
4. Click "Create Connection" in the "Connections" section.
5. Configure sources to send audit logs from the Tanium Server to a SIEM tool or
email destination.
6. Work with email administrator to configure email destination.
7. Work with the SIEM administrator to configure an alert when accounts are
created.

## 1.48 TANS-AP-000705 Tanium must notify system administrators (SAs) and the information system security officer (ISSO) when accounts are modified. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
Application, access the Tanium Application web UI and log on with multifactor
authentication.
2. Click "Modules" on the top navigation banner.
3. Click "Connect".
4. Click "Create Connection" in the "Connections" section.
5. Configure sources to send audit logs from the Tanium Server to a SIEM tool or
email destination.
6. Work with email administrator to configure email destination.
7. Work with the SIEM administrator to configure an alert when accounts are
modified.

## 1.49 TANS-AP-000710 Tanium must notify system administrators (SAs) and the information system security officer (ISSO) for account disabling actions. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
Application, access the Tanium Application web UI and log on with multifactor
authentication.
2. Click "Modules" on the top navigation banner.
3. Click "Connect".
4. Click "Create Connection" in the "Connections" section.
5. Configure sources to send audit logs from the Tanium Server to a SIEM tool or
email destination.
6. Work with email administrator to configure email destination.
7. Work with the SIEM administrator to configure an alert when accounts are
modified.

## 1.50 TANS-AP-000715 Tanium must notify system administrators (SAs) and the information system security officer (ISSO) for account removal actions. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
Application, access the Tanium Application web UI and log on with multifactor
authentication.
2. Click "Modules" on the top navigation banner.
3. Click "Connect".
4. Configure sources to send audit logs from the Tanium Server to a SIEM tool or
email destination.
5. Work with email administrator to configure email destination.
6. Work with the SIEM administrator to configure an alert when accounts are
deleted.

## 1.51 TANS-AP-000720 The Tanium application must set an inactive timeout for sessions. (Manual)

Level: CAT II

In the event the "max_console_idle_seconds" setting exists, but is not "900" or less:
1. Using a web browser on a system that has connectivity to the Tanium
Application, access the Tanium Application web user interface (UI) and log on
with multifactor authentication.
2. Click "Administration" on the top navigation banner.
3. Under "Configuration", select "Settings".
4. Click the "Advanced Settings" tab.
5. In the "Filter Items" box, enter "max_console_idle_seconds".
6. Select the "max_console_idle_seconds" setting.
7. Enter "900" or less for "Value".
8. Click "Save".
In the event the "max_console_idle_seconds" setting does not exist:
1. Using a web browser on a system that has connectivity to the Tanium
Application, access the Tanium Application web user interface (UI) and log on
with multifactor authentication.
2. Click "Administration" on the top navigation banner.
3. Under "Configuration", select "Settings".
4. Click the "Advanced Settings" tab.
5. Click "Create Setting" in the top right.
6. Select "Server" for "Setting Type".
7. In "Create Platform Setting" dialog box, enter "max_console_idle_seconds" for
"Name".
8. Select "Numeric" for the "Value Type".
9. Enter "900" or less for the "Value".
10. Click "Save".

## 1.52 TANS-AP-000765 The Tanium Application Server must be configured with a connector to sync to Microsoft Active Directory for account management functions. (Manual)

Level: CAT II

Console Users:
1. Using a web browser on a system that has connectivity to the Tanium
Application, access the Tanium Application web UI and log on with multifactor
authentication.
2. Click "Administration" on the top navigation banner.
3. Under "Configuration," select "LDAP/AD Sync Configurations".
4. Click "Add Server".
5. Complete the settings using guidance from
https://docs.tanium.com/platform_user/platform_user/console_using_ldap.html.
6. Click "Show Preview to Continue".
7. Review the users and groups to be imported.
8. Click "Save".
Local TanOS Accounts:
1. Access the Tanium Server interactively.
2. Log on to the TanOS server with the tanadmin role, or any additional user with
administrative privileges.
3. Enter "C" for "User Administration Menu," and then press "Enter".
4. Enter "L" for "Local Tanium User Management," and then press "Enter".
5. Press "2" for "Manage Local User(s)," and then press "Enter".
6. Work with Tanium System Administrator to either document approved accounts
or remove nonapproved accounts.

## 1.53 TANS-AP-000780 Tanium must notify the system administrator (SA) and information system security officer (ISSO) of account enabling actions. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
Application, access the Tanium Application web UI and log on with multifactor
authentication.
2. Click "Modules" on the top navigation banner.
3. Click "Connect".
4. Configure sources to send audit logs from the Tanium Server to a SIEM tool or
email destination.
5. Work with email administrator to configure email destination.
6. Work with the SIEM administrator to configure an alert when account-enabling
actions are performed.

## 1.54 TANS-AP-000800 Control of the Tanium Client service must be restricted to SYSTEM access only for all managed clients. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
Application, access the Tanium Application web user interface (UI) and log on
with multi-factor authentication.
2. Click "Modules" on the top navigation banner.
3. Click "Interact".
4. In "Categories" section, select "Client Service Hardening".
5. In "Dashboards" section, select "Control Service State Permissions".
6. The results will show a "Count" of clients matching the "Service Control is set to
default permissions" query.
7. Select the result line for "Service Control is set to default permissions".
8. Choose "Deploy Action".
9. Deployment Package drop-down select "Client Service Hardening - Allow Only
Local SYSTEM to Control Service".
10. Configure the schedule to repeat at least every hour for the requested action.
11. Under "Targeting Criteria" in the Action Group, select "All Computers" from the
drop-down.
12. Click "Show preview to continue".
13. Noncompliant systems will be displayed at the bottom.
14. Click "Deploy Action".
15. Verify settings.
16. Click "Show Client Status Details".

## 1.55 TANS-AP-000805 The ability to uninstall the Tanium Client service must be disabled on all managed clients. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
Application, access the Tanium Application web user interface (UI) and log on
with multi-factor authentication.
2. Click "Modules" on the top navigation banner.
3. Click "Interact".
4. In the "Categories" section, select "Client Service Hardening".
5. In "Dashboard" section, select "Hide From Add-Remove Program".
6. The results will show a "Count" of clients matching the "Tanium Client Visible in
Add-Remove Programs" query.
7. Select the result line.
8. Choose "Deploy Action".
9. The "Deploy Action" dialog box will display "Client Service Hardening - Hide
Client from Add-Remove Programs" as the package. The computer names
comprising the "count" of noncompliant systems will be displayed in the bottom.
10. Deployment Package drop-down select "Client Service Hardening - Hide Client
from Add-Remove Programs".
11. Configure the schedule to repeat at least every hour for the requested action.
12. Under "Targeting Criteria", in the "Action Group," select "All Computers" from the
drop-down.
13. Click "Show preview to continue". Noncompliant systems will be displayed in the
bottom.
14. Click "Deploy Action".
15. Verify settings.
16. Click "Show Client Status Details".

## 1.56 TANS-AP-000810 The permissions on the Tanium Client directory must be restricted to only the SYSTEM account on all managed clients. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
Application, access the Tanium Application web user interface (UI) and log on
with multi-factor authentication.
2. Click "Modules" on the top navigation banner.
3. Click "Interact".
4. In the "Categories" section, select "Client Service Hardening".
5. In the "Dashboard" section, select "Set Client Directory Permissions".
The results will show a "Count" of clients' compliant and noncompliant hardening for the
"Tanium Client Directory Permissions".
Noncompliant clients will have a count other than "0" for "Not Restricted" or "Error: No
Permissions".
6. Select each of the "Not Restricted" or "Error: No Permissions." Statuses.
7. Select "Deploy Action".
8. In the "Deploy Action" dialog box, change the package to "Client Service
Hardening - Set SYSTEM only permissions on the Tanium Client directory" as
the package.
9. Configure the schedule to repeat at least every hour for the requested action.
10. Under "Targeting Criteria", in the Action Group, select "All Computers" from the
drop-down.
11. Click "Show preview to continue". Noncompliant systems will be displayed in the
bottom.
12. Click "Deploy Action".
13. Verify settings.
14. Click "Show Client Status Details".

## 1.57 TANS-AP-000860 The Tanium application must allocate audit record storage capacity in accordance with organization-defined audit record storage requirements. (Manual)

Level: CAT II

1. Access the TanOS interactively.
2. Press "A" for "Appliance Configuration Menu," and then press "Enter".
3. Press "4" for "Syslog Configuration," and then press "Enter".
4. Press "5" for "Configure syslog forwarding," and then press "Enter".
5. Enter the destination host (IP address or hostname) provided by the SIEM
administrator, and then press "Enter".
6. Enter the destination port number and press "Enter".
7. If TLS is required for this syslog destination, enter "Yes", otherwise enter "No",
and press "Enter".
8. Enter the destination protocol, "udp" or "tcp", and press "Enter".
9. Work with the SIEM administrator to validate events are being received, and to
configure notifications for low free disk space.

## 1.58 TANS-AP-000865 The Tanium application must offload audit records onto a different system or media than the system being audited. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
Application, access the Tanium Application web user interface (UI) and log on
using multi-factor authentication.
2. Click "Modules" on the top of the console.
3. Click "Connect".
4. Click "Create Connection".
5. In the "Configuration" section under "Source", select "Tanium Audit Source" as
the source from the drop-down menu.
6. In the "Configuration" section under "Destination", select the desired destination
and fill in the respective fields.
7. In the "Configure Output" section under "Format", select the desired file format
type.
8. In the "Schedule" section, select the desired schedule.
9. Click "Save".

## 1.59 TANS-AP-000870 The Tanium application must provide an immediate warning to the SA and ISSO (at a minimum) when allocated audit record storage volume reaches 75 percent of repository maximum audit record storage capacity. (Manual)

Level: CAT II

1. Access the Tanium Server interactively.
2. Log on to the TanOS console as the user "tanadmin".
3. Enter "3" to access the "Tanium Support" menu.
4. Enter "5" to Run a Health Check.

## 1.60 TANS-AP-000875 The Tanium application must provide an immediate real-time alert to the system administrator (SA) and information system security officer (ISSO), at a minimum, of all audit failure events requiring real-time alerts. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
Application, access the Tanium Application web user interface (UI) and log on
with multifactor authentication.
2. Click "Modules" on the top navigation banner.
3. Click "Connect".
4. Configure sources to send audit logs from the Tanium Server to a SIEM tool or
email destination.
5. Work with email administrator to configure email destination.
6. Work with the SIEM administrator to configure alerts based on audit failures.
Consult documentation located at
https://docs.tanium.com/connect/connect/siem.html#siem for reference on configuring
other applicable SIEM connections.

## 1.61 TANS-AP-000940 The Tanium application must prohibit user installation of software without explicit privileged status. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
Application, access the Tanium Application web user interface (UI) and log on
with multifactor authentication.
2. Click "Administration" on the top navigation banner.
3. Under Permissions, select "Users".
4. Analyze the users configured in the Tanium interface.
5. Determine least privileged access required for each user to perform their
respective duties.
6. Move users to the appropriate LDAP security group to ensure the user is synced
to the appropriate Tanium User Role.
7. If the appropriate LDAP security groups are not already configured, create the
groups and add the appropriate users.
8. Ensure LDAP sync repopulates the Tanium users' associated roles accordingly.

## 1.62 TANS-AP-000950 The application must enforce access restrictions associated with changes to application configuration. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
Application, access the Tanium Application web user interface (UI) and log on
with multi-factor authentication.
2. Click "Administration" on the top navigation banner.
3. Under "Permissions", select "Users".
4. Analyze the users configured in the Tanium interface.
5. Determine least privileged access required for each user to perform their
respective duties.
6. Move users to the appropriate LDAP security group to ensure the user is synced
to the appropriate Tanium User Role.
7. If the appropriate LDAP security groups are not already configured, create the
groups and add the appropriate users.
8. Ensure LDAP sync repopulates the Tanium Users' associated Roles accordingly.

## 1.63 TANS-AP-000975 Firewall rules must be configured on the Tanium module server to allow Server-to-Module Server communications from the Tanium Server. (Manual)

Level: CAT II

Configure the network firewall to allow TCP traffic on port 17477 from the Tanium
Server to the Tanium Module Server.

## 1.64 TANS-AP-000980 Firewall rules must be configured on the Tanium Server for Server-to-Module Server communications. (Manual)

Level: CAT II

Configure the network firewall to allow TCP traffic on port 17477 from the Tanium
Module Server to the Tanium Server.

## 1.65 TANS-AP-000985 Firewall rules must be configured on the Tanium Server for Server-to-Zone Server communications. (Manual)

Level: CAT II

1. Configure host-based firewall rules on the Tanium Zone server to include the
following required traffic:
1A. Allow Tanium Server to Zone Server over TCP port 17472.
2. Configure the network firewall to allow the above traffic.
Note: By default, the Zone Server uses 17472 for traffic from Zone Server Hubs and
Tanium Clients. However, as a best practice to improve the security of the Zone Server,
different ports can be configured for the hubs and clients.

## 1.66 TANS-AP-001090 The SSLHonorCipherOrder must be configured to disable weak encryption algorithms on the Tanium Server. (Manual)

Level: CAT II

1. Access the Tanium Server interactively.
2. Log on to the server with the tanadmin role.
3. Enter 2: Tanium Operations \>\> 2: Tanium Configuration Settings \>\> 1: Edit
Tanium Server Settings.
4. Enter number associated with key "SSLHonorCipherOrder" to edit its value.
5. Add or modify the "SSLHonorCipherOrder" key to have a value of "1".

## 1.67 TANS-AP-001095 The SSLCipherSuite must be configured to disable weak encryption algorithms on the Tanium Server. (Manual)

Level: CAT II

1. Access the Tanium Server interactively.
2. Log on to the server with the tanadmin role.
3. Enter 2: Tanium Operations \>\> 2: Tanium Configuration Settings \>\> 1: Edit
Tanium Server Settings.
4. Enter the number associated with key "SSLCipherSuite" to edit its value.
5. Add or modify the "SSLCipherSuite" key to have a value of:
ECDHE-RSA-AES256-GCM-SHA384:ECDHE-RSA-AES128-GCM-SHA256:ECDHE-
RSA-AES256-SHA384:ECDHE-RSA-AES128-
SHA256:!aNULL:!eNULL:!EXPORT:!DES:!RC4:!MD5:!PSK

## 1.68 TANS-AP-001130 The Tanium Server certificate must be signed by a DOD Certificate Authority. (Manual)

Level: CAT II

Request or regenerate the certificate from a DOD Root Certificate Authority.

## 1.69 TANS-AP-001150 The Tanium application must limit the bandwidth used in communicating with endpoints to prevent a denial of service (DoS) condition at the server. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
Application, access the Tanium Application web user interface (UI) and log on
with multi-factor authentication.
2. Click "Administration" on the top navigation banner.
3. Under Configuration, select "Bandwidth Throttles".
4. Click "Add" on the line for "Global Throttle for All Data".
5. Work with Tanium Administrator to configure the required bandwidth throttles.
6. Click "Save".
7. Work with the Tanium Administrator to confirm or set settings for the remaining
options:
8. a) Global Throttle for Package Files
9. b) Global Throttle for Sensors
10. c) Site Throttles

## 1.70 TANS-AP-001215 The Tanium application must install security-relevant software updates within the time period directed by an authoritative source (e.g., IAVM, CTOs, DTMs, and STIGs). (Manual)

Level: CAT II

Consult with the Tanium System Administrator to review the documented time window
designated for updates.
If a window of time is not defined, or does not specify a reoccurring frequency, work with
the Tanium Administrator to document.
1. Using a web browser on a system that has connectivity to the Tanium
Application, access the Tanium Application web user interface (UI) and log on
with multi-factor authentication.
2. Click "Administration" on the top navigation banner.
3. Under Configuration, select "Solutions".
If any module has the text, "Update to" a newer (greater) version number compared to
the Installed version number in the Tanium Modules section of the page, work with the
Tanium Administrator to update those modules or content.
If the Tanium application is an "airgap" installation, work with the Tanium Technical
System Administrator to determine if the modules are up to date.

## 1.71 TANS-AP-001250 Tanium must alert the ISSO, ISSM, and other individuals designated by the local organization when the following Indicators of Compromise (IOCs) or potential compromise are detected: real time intrusion detection; threats identified by authoritative sources (e.g., CTOs); and Category I, II, IV, and VII incidents in accordance with CJCSM 6510.01B. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
Application, access the Tanium Application web user interface (UI) and log on
with multi-factor authentication.
2. Click "Modules" on the top navigation banner.
3. Click "Threat Response".
4. Expand the left menu.
5. Click "Alerts".
6. Filter on status "Unresolved".
7. Resolve any open IOC-based alerts and change status to applicable status.

## 1.72 TANS-AP-001405 The application must, at a minimum, offload interconnected systems in real time and offload standalone systems weekly. (Manual)

Level: CAT II

1.Using a web browser on a system that has connectivity to the Tanium Application,
access the Tanium Application web user interface (UI) and log on with multi-factor
authentication.
2. Click "Modules" on the top navigation banner.
3. Select "Connect".
4. Click "Create Connection".
5. Enter "Name".
6. Enter "Description".
7. In the "Configuration" section, select "Source: Tanium Audit Source" and then
under "Basic" options select appropriate audits.
8. In the Destination section, select a source from the drop-down menu.
9. Enter "Destination Name".
10. Enter "Host".
11. Select "Network Protocol", then "TCP" or "UDP".
12. Enter "Port".
13. In the Schedule section, select "Enable Schedule".
14. Select "Basic".
15. Select the drop-down under "Frequency" and choose, "One run per day, on
selected days of the week".
16. Select a day.
17. Select a time.
18. Select "Save".

## 1.73 TANS-AP-001410 Tanium Client processes must be excluded from on-access scan. (Manual)

Level: CAT II

Implement exclusion policies within the antivirus software solution to exclude the on-
access scanning of Tanium Client process interactions. These processes should be
treated as low-risk and not scanned during read or write events.

## 1.74 TANS-AP-001415 Tanium Client directory and subsequent files must be excluded from on-access scan. (Manual)

Level: CAT II

Implement exclusion policies within the antivirus software solution to exclude the on-
access scanning of Tanium Client directory and subsequent files interactions.

## 1.75 TANS-AP-001420 Tanium endpoint files must be excluded from host-based intrusion prevention intervention. (Manual)

Level: CAT II

In the host-based intrusion prevention system, ensure the following folders are
excluded:
Windows (64-bit OS versions) - \Program Files (x86)\Tanium\Tanium Client
Windows (32-bit OS versions) - \Program Files\Tanium\Tanium Client
macOS - /Library/Tanium/TaniumClient
Linux, Solaris, AIX - /opt/Tanium/TaniumClient
In the host-based intrusion prevention system, ensure the following processes are
excluded:
Windows, macOS, Linux - \<Tanium Client\>/Tools/StdUtils directory or all the files that it
contains, including:
Windows, macOS, Linux - 7za.exe (Windows) or 7za (macOS, Linux)
Windows, macOS, Linux - runasuser.exe (Windows only)
Windows, macOS, Linux - runasuser64.exe (Windows only)
Windows, macOS, Linux - TaniumExecWrapper.exe (Windows) or TaniumExecWrapper
(macOS, Linux)
Windows, macOS, Linux - TaniumFileInfo.exe (Windows only)
Windows, macOS, Linux - TPowerShell.exe (Windows only)
macOS, Linux, Solaris, AIX - \<Tanium Client\>/TaniumClient
macOS, Linux, Solaris, AIX - \<Tanium Client\>/taniumclient
macOS, Linux - \<Tanium Client\>/distribute-tools.sh
macOS, Linux - \<Tanium Client\>/TaniumCX
Windows - \<Tanium Client\>\TaniumClient.exe
Windows - \<Tanium Client\>\TaniumCX.exe
