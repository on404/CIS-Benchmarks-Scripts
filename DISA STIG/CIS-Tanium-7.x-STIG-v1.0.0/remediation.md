# Remediation steps - CIS Tanium 7.x STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 TANS-00-000155 The Tanium application must be configured to send audit records from multiple components within the system to a central location for review and analysis. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
application, access the Tanium application web UI and log on with multifactor
authentication.
2. Click "Modules" on the top navigation banner.
3. Click "Connect".
4. Click "Create Connection".
5. In the "Configuration" section under "Source", select "Tanium Audit Source" as
the source from the drop-down menu.
6. In the "Configuration" section under "Destination", select the desired Destination
and fill in the respective fields.
7. In the "Configure Output" section under "Format", select the desired file format
type.
8. In the "Schedule" section, select the desired schedule.
9. Click "Create Connection".

## 1.2 TANS-00-001025 The application must, at a minimum, offload interconnected systems in real time and offload standalone systems weekly. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
application, access the Tanium application web UI and log on with multifactor
authentication.
2. Click "Modules" on the top navigation banner.
3. Select "Connect".
4. Click "Create Connection".
5. Enter "Name".
6. Enter "Description".
7. In the "Configuration" section, select Source: "Tanium Audit Source" and under
"Basic" options, select appropriate audits.
8. In the "Destination" section, select a source from the drop-down menu.
9. Enter "Destination Name".
10. Enter "Host".
11. Select "Network Protocol": "TCP" or "UDP".
12. Enter "Port".
13. Select "Save".

## 1.3 TANS-00-001055 Tanium Client processes must be excluded from On-Access scan. (Manual)

Level: CAT II

Implement exclusion policies within the antivirus software to exclude the On-Access
scanning of Tanium Client process interactions. These processes should be treated as
Low-Risk and not scanned during read or write events.

## 1.4 TANS-00-001065 The Tanium application must be configured for LDAP user/group synchronization to map the authenticated identity to the individual user or group account for PKI-based authentication. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
application, access the Tanium application web user interface (UI) and log on
with multifactor authentication.
2. Click "Administration" on the top navigation banner.
3. Under "Permissions", select "Users".
4. Prepare and maintain documentation identifying the Tanium console users and
their respective User Groups, Roles, Computer Groups, and associated LDAP
security groups.

## 1.5 TANS-00-001075 The Tanium application must uniquely identify and authenticate nonorganizational users (or processes acting on behalf of nonorganizational users). (Manual)

Level: CAT II

Prepare and maintain documentation identifying the Tanium console users and their
respective User Groups, Roles, Computer Groups, and associated LDAP security
groups.

## 1.6 TANS-00-001120 The Tanium application must separate user functionality (including user interface services) from information system management functionality. (Manual)

Level: CAT II

Prepare and maintain documentation identifying the Tanium console users and their
respective User Groups, Roles, Computer Groups, and associated LDAP security
groups.

## 1.7 TANS-00-001155 The Tanium Server and Client applications must have logging enabled. (Manual)

Level: CAT II

For Tanium Server:
1. Using a web browser on a system that has connectivity to the Tanium
application, access the Tanium application web UI and log on with multifactor
authentication.
2. Click "Administration" on the top navigation banner.
3. Under "Configuration", select "Logging".
4. In "Log Verbosity Level for Troubleshooting", set "Tanium Server" and "Tanium
Module Server" to "1".
For Tanium Client:
1. Using a web browser on a system that has connectivity to the Tanium
application, access the Tanium application web UI and log on with multifactor
authentication.
2. Click "Modules" on the top navigation banner.
3. Click "Interact".
4. In the "Explore Data" box, type the following question:
Get Tanium Client Explicit Setting[LogVerbosityLevel] \< 1 and Is Windows
from all machines with Tanium Client Explicit Setting[LogVerbosityLevel] \< 1
5. Select the row with "Is windows" set to "True" and deploy the following action and
settings:
a) Deployment Package: Modify Tanium Client Setting
b) RegType: REG_DWORD
c) ValueName: LogVerbosityLevel
d) ValueData: 1 or higher
Schedule Deployment
a) Distribute over: 1 hour
6. Click "Show Preview to continue".
7. Click "Deploy Action".
8. Select the row with "Is windows" set to "False" and deploy the following action
and settings:
a) Deployment Package: Modify Tanium Client Setting [Non-Windows]
b) RegType: NUMERIC
c) ValueName: LogVerbosityLevel
d) ValueData: 1 or higher
Schedule Deployment
a) Distribute over: 1 hour
9. Click "Show Preview to continue".
10. Click "Deploy Action".

## 1.8 TANS-00-001165 The Tanium application must restrict the ability of individuals to use information systems to launch organization-defined denial-of-service (DoS) attacks against other information systems. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
application, access the Tanium application web UI and log on with multifactor
authentication.
2. Click "Administration" on the top navigation banner.
3. Under "Configuration", select "Platform Settings".
4. Click "Create Setting".
5. Select Server box for Setting Type.
6. In "Create Platform Setting" dialog box, enter require_action_approval does
not exist: Flag for Name.
7. Select Numeric radio button for Value Type.
8. Enter 1 for Value.
9. Click "Save".

## 1.9 TANS-00-001170 The Tanium application must manage bandwidth throttles to limit the effects of information flooding types of denial-of-service (DoS) attacks. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
Application, access the Tanium Application web user interface (UI) and log on
with multifactor authentication.
2. Click "Administration" on the top navigation banner.
3. Under "Configuration", select "Bandwidth Throttles".
4. Click "Add" on the line for "Global Throttle for All Data".
5. Work with the Tanium administrator to configure the required bandwidth throttles.
6. Click "Save".
7. Work with the Tanium administrator to confirm or set the remaining options:
o Global Throttle for Package Files.
o Global Throttle for Sensors.
o Site Throttles.

## 1.10 TANS-00-001185 The Tanium application must generate error messages that provide information necessary for corrective actions without revealing information that could be exploited by adversaries. (Manual)

Level: CAT II

1. Access the Tanium Server.
2. Log on to the server with an account that has administrative privileges.
3. Open a File Explorer window.
4. Navigate to Program Files \>\> Tanium \>\> Tanium Server.
5. Right-click the "Logs" folder.
6. Select "Properties".
7. Select the "Security" tab.
8. Click the "Advanced" button.
9. Disable folder inheritance.
10. Change/verify the owner of the directory to the [Tanium service account].
11. Reduce [Tanium service account] privileges to modify permissions on the
directory.
12. Ensure [Tanium Admins] group has full permissions on the directory.
13. Right-click the TDL_Logs folder.
14. Select "Properties".
15. Select the "Security" tab.
16. Click the "Advanced" button.
17. Disable folder inheritance.
18. Change/verify the owner of the directory to the [Tanium service account].
19. Reduce [Tanium service account] privileges to modify permissions on the
directory.
20. Ensure [Tanium Admins] group has full permissions on the directory.

## 1.11 TANS-00-001190 The Tanium application must reveal error messages only to the information system security officer (ISSO), information system security manager (ISSM), and system administrator (SA). (Manual)

Level: CAT II

1. Access the Tanium Server.
2. Log on to the server with an account that has administrative privileges.
3. Open a File Explorer window.
4. Navigate to Program Files \>\> Tanium \>\> Tanium Server.
5. Right-click the "Logs" folder.
6. Select "Properties".
7. Select the "Security" tab.
8. Click the "Advanced" button.
9. Disable folder inheritance.
10. Change/verify the owner of the directory to the [Tanium service account].
11. Reduce [Tanium service account] privileges to modify permissions on the
directory.
12. Ensure [Tanium Admins] group has full permissions on the directory.
13. Right-click the "TDL_Logs" folder.
14. Select "Properties".
15. Select the "Security" tab.
16. Click the "Advanced" button.
17. Disable folder inheritance.
18. Change/verify the owner of the directory to the [Tanium service account].
19. Reduce [Tanium service account] privileges to modify permissions on the
directory.
20. Ensure [Tanium Admins] group has full permissions on the directory.

## 1.12 TANS-00-001195 The Tanium application must employ automated mechanisms to determine the state of information system components with regard to flaw remediation using the following frequency: continuously, where HBSS is used; 30 days, for any additional internal network scans not covered by HBSS; and annually, for external scans by Computer Network Defense Service Provider (CNDSP). (Manual)

Level: CAT II

Note: If Tanium Patch is not licensed, another scanning solutions can be used.
1. Using a web browser on a system that has connectivity to the Tanium
application, access the Tanium application web UI and log on with multifactor
authentication.
2. Click "Modules" on the top navigation banner.
3. Click "Patch".
4. Expand the left menu.
5. Select "Scan Management".
6. Work with the Tanium administrator to create Scan Configurations that run more
often than 30 days.

## 1.13 TANS-00-001305 The Tanium application must allocate audit record storage capacity in accordance with organization-defined audit record storage requirements. (Manual)

Level: CAT II

Consult with the Tanium system administrator or database administrator to determine
the volume on which the Tanium SQL databases are installed.
1. Using a web browser on a system that has connectivity to the Tanium
application, access the Tanium application web UI and log on with multifactor
authentication.
2. Click "Modules" in the top navigation banner.
3. Select "Interact".
4. Enter "Get Disk Free Space from all machines with Computer Name containing"
[Your SQL Computer Name].
5. Press "Enter".
6. Select "Save this question" located under the Question box.
7. Enter a name (e.g., SQL Disk Free Space).
8. Select "Create Saved Question".
9. Click "Modules" in the top navigation banner.
10. Select "Connect".
11. Select "Create Connection".
12. In the "Configuration" section, select "Saved Question" from the Source drop-
down menu.
13. Enter the "Saved Question Name" created above or select from the drop-down
menu.
14. Select the "Computer Group" name from the drop-down menu.
15. Select the desired destination from the drop-down menu (must be a SIEM tool).
16. In the "General Information" section, provide a name and description.
17. Click "Save".
Work with the SIEM administrator to configure an alert when Disk Free Space of the
Tanium SQL Server reaches below 25% of maximum.
Consult with the Tanium system administrator or database administrator to determine
the volume on which the Tanium SQL databases are installed.
1. Using a web browser on a system that has connectivity to the Tanium
Application, access the Tanium Application UI and log on with multifactor
authentication.
2. Click "Modules" in the top navigation banner.
3. Select "Interact".
4. Enter "Get Disk Free Space from all machines with Computer Name containing"
[Your SQL Computer Name].
5. Press "Enter".
6. Select "Save this question" located under the Question box.
7. Enter a name (e.g., SQL Disk Free Space).
8. Select "Create Saved Question".
9. Click "Modules" in the top navigation banner.
10. Select "Connect".
11. Select "Create Connection".
12. In the "Configuration" section, select "Saved Question" from the Source drop-
down menu.
13. Enter the "Saved Question Name" created above or select from the drop-down
menu.
14. Select the "Computer Group" name from the drop-down menu.
15. Select the desired destination from the drop-down menu (must be a SIEM tool).
16. In the "General Information" section, provide a name and description.
17. Click "Save".

## 1.14 TANS-00-001310 The Tanium application must offload audit records onto a different system or media than the system being audited. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
application, access the Tanium application web UI and log in using multifactor
authentication.
2. Click "Modules" on the top of the console.
3. Click "Connect".
4. Click "Create Connection".
5. In the "Configuration" section under "Source", select "Tanium Audit Source" as
the source from the drop-down menu.
6. In the "Configuration" section under "Destination", select the desired Destination
and fill in the respective fields.
7. In the "Configure Output" section under "Format", select the desired file format
type.
8. In the "Schedule" section, select the desired schedule.
9. Click "Save".

## 1.15 TANS-00-001315 The Tanium application must provide an immediate warning to the system administrator and information system security officer (at a minimum) when allocated audit record storage volume reaches 75% of repository maximum audit record storage capacity. (Manual)

Level: CAT II

Consult with the Tanium system administrator or database administrator to determine
the volume on which the Tanium SQL databases are installed.
1. Using a web browser on a system that has connectivity to the Tanium
application, access the Tanium application web UI and log on with multifactor
authentication.
2. Click "Modules" on the top navigation banner.
3. Select "Interact".
4. Enter "Get Disk Free Space from all machines with Computer Name containing"
[Your SQL Computer Name].
5. Click "Enter".
6. Confirm question.
7. Select "Save" to the right of the Question Results.
8. Enter a name (e.g., SQL Disk Free Space).
9. Click "Save".
10. Click "Modules" on the top navigation banner.
11. Select "Connect".
12. Select "Create Connection".
13. In the Configuration section, select "Saved Question" from the Source drop-down
menu.
14. Enter the "Saved Question Name" created above or select from the drop-down
menu.
15. Select the "Computer Group" name from the drop-down menu.
16. Select the desired destination from the drop-down menu (must be a SIEM tool).
17. In the "General Information" section, provide a name and description.
18. Click "Save".
Work with the SIEM administrator to configure an alert when Disk Free Space of the
Tanium SQL Server reaches below 25% of maximum.

## 1.16 TANS-00-001320 The Tanium application must provide an immediate real-time alert to the system administrator and information system security officer, at a minimum, of all audit failure events requiring real-time alerts. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
application, access the Tanium application web UI and log on with multifactor
authentication.
2. Click "Modules" on the top navigation banner.
3. Click "Connect".
4. Click "Create Connection".
5. In the Configuration section, select "Tanium Audit Source" as the "Event Source"
from the "Source" drop-down menu.
6. In the "Destination" section, select "Socket Receiver" from the drop-down menu.
7. Enter "Destination Name".
8. Enter "Host".
9. Enter "Network Protocol".
10. Enter "Port".
11. Click "Save".
Consult documentation at https://docs.tanium.com/connect/connect/siem.html#siem for
reference on configuring other applicable SIEM connections.
Work with the SIEM administrator to configure alerts based on audit failures.

## 1.17 TANS-00-001385 The Tanium application must prohibit user installation of software without explicit privileged status. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
application, access the Tanium application web UI and log on with multifactor
authentication.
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

## 1.18 TANS-00-001395 The application must enforce access restrictions associated with changes to application configuration. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
application, access the Tanium application web user interface (UI) and log on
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
8. Ensure LDAP sync repopulates the Tanium users' associated Roles accordingly.

## 1.19 TANS-00-001405 The application must employ a deny-all, permit-by-exception (allowlist) policy to allow the execution of authorized software programs. (Manual)

Level: CAT II

If Enforce is not used to manage allowlisting, no fix is needed.
1. Using a web browser on a system that has connectivity to the Tanium
application, access the Tanium application web UI and log on with multifactor
authentication.
2. Click "Modules" on the top navigation banner.
3. Click "Enforce".
4. Expand the left menu.
5. From the Enforce menu, go to Policy Configurations.
6. Click "Action" and then "Create".
7. In the "General Information" section:
o Enter a Name and Description for the policy.
o Select AppLocker from the Policy Type options. Policy types can be
filtered by operating system (All, Windows, Mac, Linux).
8. (Optional) If there is already a policy of this type, that policy can serve as the
starting point for a new policy. Select the policy in the "Starting Point" pull-down
menu.
If requirements for this policy are missing, that information is displayed in the
"Configuration Status" section. Refer to Configure Endpoint Encryption settings
for BitLocker requirements.
9. In the "Settings" section:
o Enter Support URL (optional).
o Import Rules from XML (optional).
o Select Rule Type (at least 1).
10. For each Rule Type:
o Choose: Blocking.
o Click "Create" under "Block" section.
11. Click "Create".

## 1.20 TANS-00-001420 The Tanium application must accept Personal Identity Verification (PIV) credentials. (Manual)

Level: CAT II

1. Access the Tanium Server.
2. Log on to the server with an account that has administrative privileges.
3. Run regedit as Administrator.
4. Navigate to HKEY_LOCAL_MACHINE \>\> SOFTWARE \>\> Wow6432Node \>\> Tanium
\>\> Tanium Server.
5. Validate the value for REG_DWORD ForceSOAPSSLClientCert is set to 1.
6. Navigate to HKEY_LOCAL_MACHINE \>\> SOFTWARE \>\> Wow6432Node \>\> Tanium
\>\> Tanium Server.
7. Configure the following keys:

```text
REG_SZ "ClientCertificateAuthField"
For example:
X509v3 Subject Alternative Name.
REG_SZ "ClientCertificateAuthRegex"
For example-DoD:
.+?Name:\s*?(\S+@[._a-zA-Z0-9]+).*
Note: This regex may vary.
REG_SZ "ClientCertificateAuth"
For example:
C:\Program Files\Tanium\Tanium Server\dod.pem
```

## 1.21 TANS-00-001425 The Tanium application must electronically verify Personal Identity Verification (PIV) credentials. (Manual)

Level: CAT II

1. Access the Tanium Server.
2. Log on to the server with an account that has administrative privileges.
3. Run regedit as Administrator.
4. Navigate to HKEY_LOCAL_MACHINE \>\> SOFTWARE \>\> Wow6432Node \>\> Tanium
\>\> Tanium Server.
5. Validate the value for REG_DWORD ForceSOAPSSLClientCert is set to 1.
6. Navigate to HKEY_LOCAL_MACHINE \>\> SOFTWARE \>\> Wow6432Node \>\> Tanium
\>\> Tanium Server.
7. Configure the following keys:

```text
REG_SZ "ClientCertificateAuthField"
For example:
X509v3 Subject Alternative Name.
REG_SZ "ClientCertificateAuthRegex"
For example-DoD:
.+?Name:\s*?(\S+@[._a-zA-Z0-9]+).*
Note: This regex may vary.
REG_SZ "ClientCertificateAuth"
For example:
C:\Program Files\Tanium\Tanium Server\dod.pem
```

## 1.22 TANS-00-001455 The Tanium application must accept Personal Identity Verification (PIV) credentials from other federal agencies. (Manual)

Level: CAT II

Use the vendor documentation titled "Smart card authentication" to implement correct
configuration settings for this requirement.
Vendor documentation can be downloaded from the following URL:
https://docs.tanium.com/platform_deployment_reference/platform_deployment_referenc
e/smart_card_authentication.html?Highlight=cac
1. Access the Tanium Server.
2. Log on to the server with an account that has administrative privileges.
3. Run regedit as Administrator.
4. Navigate to HKEY_LOCAL_MACHINE \>\> SOFTWARE \>\> Wow6432Node \>\> Tanium
\>\> Tanium Server.
5. Validate the value for REG_DWORD ForceSOAPSSLClientCert is set to 1.
6. Navigate to HKEY_LOCAL_MACHINE \>\> SOFTWARE \>\> Wow6432Node \>\> Tanium
\>\> Tanium Server.
7. Configure the following keys:

```text
REG_SZ "ClientCertificateAuthField"
For example:
X509v3 Subject Alternative Name.
REG_SZ "ClientCertificateAuthRegex"
For example-DoD:
.+?Name:\s*?(\S+@[._a-zA-Z0-9]+).*
Note: This regex may vary.
REG_SZ "ClientCertificateAuth"
For example:
C:\Program Files\Tanium\Tanium Server\dod.pem
```

## 1.23 TANS-00-001565 The Tanium application must install security-relevant software updates within the time period directed by an authoritative source (e.g., IAVM, CTOs, DTMs, and STIGs). (Manual)

Level: CAT II

Consult with the Tanium system administrator to review the documented time window
designated for updates.
If a window of time is not defined or does not specify a reoccurring frequency, work with
the Tanium administrator to document this.
1. Using a web browser on a system that has connectivity to the Tanium
application, access the Tanium application web UI and log on with multifactor
authentication.
2. Click "Administration" on the top navigation banner.
3. Under "Configuration", select "Solutions".
If any module has the text "Update to" a newer (greater) version number compared to
the installed version number in the Tanium Modules section of the page, work with the
Tanium administrator to update those modules or content.
If the Tanium application is an "airgap" installation, work with the Tanium technical
system administrator to determine if the modules are up to date.

## 1.24 TANS-00-001600 Tanium must alert the ISSO, ISSM, and other individuals designated by the local organization when the following Indicators of Compromise (IOCs) or potential compromise are detected: real-time intrusion detection; threats identified by authoritative sources (e.g., CTOs); and Category I, II, IV, and VII incidents in accordance with CJCSM 6510.01B. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
application, access the Tanium application web UI and log on with multifactor
authentication.
2. Click "Modules" on the top navigation banner.
3. Click "Threat Response".
4. Expand the left menu.
5. Click "Alerts".
6. Filter on status "Unresolved".
7. Resolve any open IOC-based alerts and change status to applicable status.

## 1.25 TANS-00-001750 Tanium Server processes must be excluded from On-Access scan. (Manual)

Level: CAT II

Implement exclusion policies within the antivirus software solution to exclude the On-
Access scanning of Tanium Server process interactions. These processes should be
treated as Low-Risk and not scanned during read or write events.

## 1.26 TANS-00-001780 The Tanium application must authenticate endpoint devices (servers) before establishing a local, remote, and/or network connection using bidirectional authentication that is cryptographically based. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
application, access the Tanium application web UI and log on with multifactor
authentication.
2. Click "Administration" on the top navigation banner.
3. Under "Configuration", select "Platform Settings".
4. In the "Filter items" search box, type "TLSMode" and "ReportingTLSMode".
5. Click "Enter".
6. Change the value for both "TLSMode" and "ReportingTLSMode" to "1".

## 1.27 TANS-CL-000001 The Tanium endpoint must have the Tanium Server's pki.db in its installation. (Manual)

Level: CAT II

For systems that do not have a valid key for the Tanium Server, redeploy the client
software from Tanium using Tanium Client Management or work with the Tanium
system administrator to accomplish this.
1. Configure a deployment.
2. Deploy the package or installer.
3. Target appropriate systems.

## 1.28 TANS-CL-000002 Access to Tanium logs on each endpoint must be restricted by permissions. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
application, access the Tanium application web UI and log on with multifactor
authentication.
2. Click "Modules" on the top navigation banner.
3. Click "Interact".
4. Within "Interact", under "Explore Data", ask the question "Get Tanium Client
Directory Permissions from all machines".
Tanium will parse the script and return a row for "Restricted" and a row for "Not
Restricted", with their respective client counts.
5. Click the "Not Restricted" row.
6. Select "Deploy Action".
o In the "Deploy Action" dialog box, the package "Client Service Hardening -
Set SYSTEM only permissions on Tanium Client directory" will be
selected.
o The clients, which have their Tanium Client directory "Not Restricted", will
be displayed in the bottom window.
7. Choose a schedule to deploy the hardening.
8. Under "Targeting Criteria", in the "Action Group", select "All Computers" from the
drop-down menu.
9. Click "Deploy Action".
10. Verify settings.
11. Click "Show Client Status Details".

## 1.29 TANS-CL-000003 The Tanium cryptographic signing capabilities must be enabled on the Tanium Clients to safeguard the authenticity of communications sessions when answering requests from the Tanium Server. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
application, access the Tanium application web UI and log on with multifactor
authentication.
2. Click "Administration" on the top navigation banner.
3. Under "Configuration", select "Platform Settings".
4. Click "Create Setting".
5. Select "Client" box for "Setting Type".
6. In "Create Platform Setting" dialog box, enter
AllQuestionsRequireSignatureFlag for Name.
7. Select Numeric radio button for Value Type.
8. Enter 1 for Value.
9. Click "Save".

## 1.30 TANS-CL-000004 Firewall rules must be configured on the Tanium endpoints for client-to-server communications. (Manual)

Level: CAT II

1. Consult with the personnel who maintain the Enterprise Security Suite to
configure host-based and network firewall rules to allow the following:
Tanium Clients or Zone Clients over TCP port 17472, bidirectionally.
2. Consult with the boundary network firewall administrator to create a rule to allow
the following:
TCP traffic on port 17472 from any computer to be managed on a local area network to
any other computer to be managed on the same local area network.

## 1.31 TANS-CL-000005 Control of the Tanium Client service must be restricted to SYSTEM access only for all managed clients. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
application, access the Tanium application web UI and log on with multifactor
authentication.
2. Click "Modules" on the top navigation banner.
3. Click "Interact".
4. In "Categories" section, select box for "Client Service Hardening".
5. In "Dashboards" section, select "Control Service State Permissions".
6. The results will show a "Count" of clients matching the "Service Control is set to
default permissions" query.
7. Select the result line for "Service Control is set to default permissions".
8. Choose "Deploy Action".
9. In the Deployment Package drop-down, select "Client Service Hardening - Allow
Only Local SYSTEM to Control Service".
10. Configure the schedule to repeat at least every 12 hours for the requested action.
11. Under "Targeting Criteria", in the Action Group, select "All Computers" from the
drop-down menu.
12. Click "Show preview to continue".
13. Noncompliant systems will be displayed at the bottom.
14. Click "Deploy Action".
15. Verify settings.
16. Click "Show Client Status Details".

## 1.32 TANS-CL-000006 The ability to uninstall the Tanium Client service must be disabled on all managed clients. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
application, access the Tanium application web UI and log on with multifactor
authentication.
2. Click "Modules" on the top navigation banner.
3. Click "Interact".
4. In "Categories" section, select box for "Client Service Hardening".
5. In "Dashboard" section, select "Hide From Add-Remove Program".
6. The results will show a "Count" of clients matching the "Tanium Client Visible in
Add-Remove Programs" query.
7. Select the result line.
8. Choose "Deploy Action".
9. The "Deploy Action" dialog box will display "Client Service Hardening - Hide
Client from Add-Remove Programs" as the package. The computer names
comprising the "Count" of noncompliant systems will be displayed in the bottom.
10. From the Deployment Package drop-down, select "Client Service Hardening -
Hide Client from Add-Remove Programs".
11. Configure the schedule to repeat at least every 12 hours for the requested action.
12. Under "Targeting Criteria", in the Action Group, select "All Computers" from the
drop-down menu.
13. Click "Show preview to continue". Noncompliant systems will be displayed in the
bottom.
14. Click "Deploy Action".
15. Verify settings.
16. Click "Show Client Status Details".

## 1.33 TANS-CL-000007 The permissions on the Tanium Client directory must be restricted to only the SYSTEM account on all managed clients. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
application, access the Tanium application web UI and log on with multifactor
authentication.
2. Click "Modules" on the top navigation banner.
3. Click "Interact".
4. In "Categories" section, select box for "Client Service Hardening".
5. In "Dashboard" section, select "Set Client Directory Permissions".
o The results will show a "Count" of clients' compliant and noncompliant
hardening for the "Tanium Client Directory Permissions".
o Noncompliant clients will have a count other than "0" for "Not Restricted"
or "Error: No Permissions".
6. Select each of the "Not Restricted" or "Error: No Permissions" statuses.
7. Select "Deploy Action".
8. In the "Deploy Action" dialog box, change the package to "Client Service
Hardening - Set SYSTEM only permissions on the Tanium Client directory" as
the package.
9. Configure the schedule to repeat at least every 12 hours for the requested action.
10. Under "Targeting Criteria", in the Action Group, select "All Computers" from the
drop-down menu.
11. Click "Show preview to continue". Noncompliant systems will be displayed in the
bottom.
12. Click "Deploy Action".
13. Verify settings.
14. Click "Show Client Status Details".

## 1.34 TANS-CL-000008 Tanium Client directory and subsequent files must be excluded from On-Access scan. (Manual)

Level: CAT II

Implement exclusion policies within the antivirus software solution to exclude the On-
Access scanning of Tanium Client directory and subsequent file interactions.

## 1.35 TANS-CL-000014 Tanium endpoint files must be excluded from host-based intrusion prevention system (HIPS) intervention. (Manual)

Level: CAT II

Implement exclusion policies within the HIPS software solution to exclude the Tanium
client program files from HIPS intervention.

## 1.36 TANS-CN-000001 The Tanium application must retain the session lock until the user reestablishes access using established identification and authentication procedures. (Manual)

Level: CAT II

Use the vendor documentation titled "Smart card authentication" to implement correct
configuration settings for this requirement.
Vendor documentation can be downloaded from
https://docs.tanium.com/platform_deployment_reference/platform_deployment_referenc
e/smart_card_authentication.html?Highlight=cac.
1. Access the Tanium Server.
2. Log on to the server with an account that has administrative privileges.
3. Run regedit as Administrator.
4. Navigate to HKEY_LOCAL_MACHINE \>\> SOFTWARE \>\> Wow6432Node \>\> Tanium
\>\> Tanium Server.
5. Validate the value for REG_DWORD ForceSOAPSSLClientCert is set to 1.
6. Navigate to HKEY_LOCAL_MACHINE \>\> SOFTWARE \>\> Wow6432Node \>\> Tanium
\>\> Tanium Server.
7. Configure the following keys:

```text
REG_SZ "ClientCertificateAuthField"
For example:
X509v3 Subject Alternative Name.
REG_SZ "ClientCertificateAuthRegex"
For example-DoD:
.+?Name:\s*?(\S+@[._a-zA-Z0-9]+).*
Note: This regex may vary.
REG_SZ "ClientCertificateAuth"
For example:
C:\Program Files\Tanium\Tanium Server\dod.pem
```

## 1.37 TANS-CN-000002 The Tanium Application Server must be configured with a connector to sync to Microsoft Active Directory for account management functions. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
application, access the Tanium application web UI and log on with multifactor
authentication.
2. Click "Administration" on the top navigation banner.
3. Under "Configuration", select "LDAP/AD Sync Configurations".
4. Click "Add Server".
5. Complete the settings using guidance from
https://docs.tanium.com/platform_user/platform_user/console_using_ldap.html.
6. Click "Show Preview to Continue".
7. Review the users and groups to be imported.
8. Click "Save".

## 1.38 TANS-CN-000003 The Tanium Application Server must be configured to only use LDAP for account management functions. (Manual)

Level: CAT II

Vendor documentation can be downloaded from
https://docs.tanium.com/platform_user/platform_user/console_using_ldap.html?Highligh
t=LDAP.
1. Using a web browser on a system that has connectivity to the Tanium
application, access the Tanium application web UI and log on with multifactor
authentication.
2. Click "Administration" on the top navigation banner.
3. Under "Configuration", select "LDAP/AD Sync Configurations".
4. Follow the vendor documentation titled "Integrating with LDAP Servers" to
implement correct configuration settings for this requirement.

## 1.39 TANS-CN-000004 Tanium Computer Groups must be used to restrict console users from effecting changes to unauthorized computers. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium Server,
access the Tanium Server web UI and log on with multifactor authentication.
2. Click "Administration" on the top navigation banner.
3. Select the "Computer Groups" tab.
4. Configure specific Computer Groups to facilitate the management of computers
by authorized individuals for those computers.
Note: Tanium offers two ways to define computer groups. Refer to the following
documentation for explanation:
https://docs.tanium.com/platform_user/platform_user/console_computer_groups.html#C
omputer_Group_types

## 1.40 TANS-CN-000005 Documentation identifying Tanium console users, their respective User Groups, Computer Groups, and Roles must be maintained. (Manual)

Level: CAT II

Prepare and maintain documentation identifying the Tanium console users and their
respective User Groups, Roles, Computer Groups, and associated LDAP security
groups.

## 1.41 TANS-CN-000006 The Tanium application must be configured to use Tanium User Groups in a manner consistent with the model outlined in the environment's system documentation. (Manual)

Level: CAT II

Consult the documentation identifying the Tanium User Groups and their respective
Role(s).
1. Using a web browser on a system that has connectivity to the Tanium
application, access the Tanium application web UI and log on with multifactor
authentication.
2. Click "Administration" on the top navigation banner.
3. Under "Permissions", select "User Groups".
4. Click each User Group and add any missing Role(s).
5. For any missing User Groups, make the appropriate adjustments in LDAP.

## 1.42 TANS-CN-000008 Documentation identifying Tanium console users and their respective Computer Group rights must be maintained. (Manual)

Level: CAT II

Prepare and maintain documentation identifying the Tanium console users and their
respective Computer Group rights.

## 1.43 TANS-CN-000010 Multifactor authentication must be enabled on the Tanium Server for network access with privileged accounts. (Manual)

Level: CAT I

Use the vendor documentation titled "Smartcard authentication" to implement correct
configuration settings for this requirement. The documentation is at
https://docs.tanium.com/platform_deployment_reference/platform_deployment_referenc
e/smart_card_authentication.html?Highlight=cac.
1. Access the Tanium Server.
2. Log on to the server with an account that has administrative privileges.
3. Run regedit as Administrator.
4. Navigate to HKEY_LOCAL_MACHINE \>\> SOFTWARE \>\> WOW6432Node \>\> Tanium
\>\> Tanium Server.
5. Validate the value for REG_DWORD ForceSOAPSSLClientCert is set to 1.
6. Navigate to HKEY_LOCAL_MACHINE \>\> SOFTWARE \>\> WOW6432Node \>\> Tanium
\>\> Tanium Server.
7. Configure the following keys:

```text
REG_SZ "ClientCertificateAuthField"
For example:
X509v3 Subject Alternative Name
REG_SZ "ClientCertificateAuthRegex"
For example-DoD:
.+?Name:\s*?(\S+@[._a-zA-Z0-9]+).*
Note: This regex may vary.
REG_SZ "ClientCertificateAuth"
For example:
C:\Program Files\Tanium\Tanium Server\cac.pem
REG_SZ "TrustedHostList"
For example:
Append 127.0.0.1 (for IPv4) and [::1] (for IPv6)
```

## 1.44 TANS-CN-000014 Firewall rules must be configured on the Tanium Server for Console-to-Server communications. (Manual)

Level: CAT II

1. Configure host-based firewall rules on the Tanium Server to include the following
required traffic:
Allow TCP traffic on port 433 to the Tanium Server from designated Tanium console
user clients.
Configure the network firewall to allow the above traffic.

## 1.45 TANS-CN-000015 The publicly accessible Tanium application must display the Standard Mandatory DoD Notice and Consent Banner before granting access to the application. (Manual)

Level: CAT II

1. Create a .html file composed of the DoD-authorized warning banner verbiage:

```text
"You are accessing a U.S. Government (USG) Information System (IS) that is provided for USG-authorized use only. By using this IS (which includes any device attached to this IS), you consent to the following conditions: The USG routinely intercepts and monitors communications on this IS for purposes including, but not limited to, penetration testing, COMSEC monitoring, network operations and defense, personnel misconduct (PM), law enforcement (LE), and counterintelligence (CI) investigations. At any time, the USG may inspect and seize data stored on this IS. Communications using, or data stored on, this IS are not private, are subject to routine monitoring, interception, and search, and may be disclosed or used for any USG-authorized purpose. This IS includes security measures (e.g., authentication and access controls) to protect USG interests--not for your personal benefit or privacy. Notwithstanding the above, using this IS does not constitute consent to PM, LE or CI investigative searching or monitoring of the content of privileged communications, or work product, related to personal representation or services by attorneys, psychotherapists, or clergy, and their assistants. Such communications and work product are private and confidential. See User Agreement for details."
```

2. Name the file warning_banner.html".
3. Copy the .html file to the Tanium Server's http folder \<drive\>:\Program
Files\Tanium\Tanium Server\http\.
4. Using a web browser on a system that has connectivity to the Tanium
application, access the Tanium application web UI and log on with multifactor
authentication.
5. Click "Administration" on the top navigation banner.
6. Under "Configuration", select "Platform Settings".
7. Click "Create Setting".
8. Select "Server" box from "Setting Type".
9. In "Create Platform Setting" dialog box, enter console_PreLoginBannerHTML for
Name.
10. Select Text radio button from Value Type.
11. Enter warning_banner.html for Value:.
12. Click "Save".

## 1.46 TANS-CN-000016 The Tanium application must alert the information system security officer and system administrator (at a minimum) in the event of an audit processing failure. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
application, access the Tanium application web UI and log on with multifactor
authentication.
2. Click "Modules" on the top navigation banner.
3. Click "Connect".
4. Expand the left menu.
5. Click "Connections".
6. Configure a Connection for the "Tanium Audit Source" source from the Tanium
Application to a SIEM tool.
Work with the SIEM administrator to configure an alert when no audit data is received
from Tanium based on the defined schedule of connections.

## 1.47 TANS-CN-000019 Tanium must notify system administrator and information system security officer (ISSO) when accounts are created. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
application, access the Tanium application web UI and log on with multifactor
authentication.
2. Click "Modules" on the top navigation banner.
3. Click "Connect".
4. Click "Create Connection" in the "Connections" section.
5. Configure sources to send audit logs from the Tanium SQL Server to a SIEM tool
or email destination.
6. Work with the email administrator to configure an email destination.
7. Work with the SIEM administrator to configure an alert when accounts are
created.

## 1.48 TANS-CN-000020 Tanium must notify system administrators and the information system security officer (ISSO) when accounts are modified. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
application, access the Tanium application web UI and log on with multifactor
authentication.
2. Click "Modules" on the top navigation banner.
3. Click "Connect".
4. Click "Create Connection" in the "Connections" section.
5. Configure sources to send audit logs from the Tanium SQL Server to a SIEM tool
or email destination.
6. Work with the email administrator to configure an email destination.
7. Work with the SIEM administrator to configure an alert when accounts are
modified.

## 1.49 TANS-CN-000021 Tanium must notify the system administrator and information system security officer (ISSO) of account enabling actions. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
application, access the Tanium application web UI and log on with multifactor
authentication.
2. Click "Modules" on the top navigation banner.
3. Click "Connect".
4. Configure sources to send audit logs from the Tanium SQL Server to a SIEM tool
or email destination.
5. Work with the email administrator to configure an email destination.
6. Work with the SIEM administrator to configure an alert when account-enabling
actions are performed.

## 1.50 TANS-CN-000027 Multifactor authentication must be enabled and enforced on the Tanium Server for all access and all accounts. (Manual)

Level: CAT II

Use the vendor documentation titled "Smart card authentication" to implement correct
configuration settings for this requirement.
Vendor documentation can be downloaded from
https://docs.tanium.com/platform_deployment_reference/platform_deployment_referenc
e/smart_card_authentication.html?Highlight=cac.
1. Access the Tanium Server.
2. Log on to the server with an account that has administrative privileges.
3. Run regedit as Administrator.
4. Navigate to HKEY_LOCAL_MACHINE \>\> SOFTWARE \>\> WOW6432Node \>\> Tanium
\>\> Tanium Server.
5. Configure the value for REG_DWORD ForceSOAPSSLClientCert to 1.
6. Navigate to HKEY_LOCAL_MACHINE \>\> SOFTWARE \>\> WOW6432Node \>\> Tanium
\>\> Tanium Server.
7. Configure the following keys:

```text
REG_SZ "ClientCertificateAuthField"
For example:
X509v3 Subject Alternative Name
REG_SZ "ClientCertificateAuthRegex"
For example-DoD:
.+?Name:\s*?(\S+@[._a-zA-Z0-9]+).*
Note: This regex may vary.
REG_SZ "ClientCertificateAuth"
For example:
E:\Program Files\Tanium\Tanium Server\cac.pem
REG_SZ "TrustedHostList"
For example:
Append 127.0.0.1 (for IPv4) and [::1] (for IPv6)
```

## 1.51 TANS-CN-000032 Tanium must notify system administrators and the information system security officer (ISSO) for account disabling actions. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
application, access the Tanium application web UI and log on with multifactor
authentication.
2. Click "Modules" on the top navigation banner.
3. Click "Connect".
4. Click "Create Connection" in the "Connections" section.
5. Configure sources to send audit logs from the Tanium SQL Server to a SIEM tool
or email destination.
6. Work with the email administrator to configure an email destination.
7. Work with the SIEM administrator to configure an alert when accounts are
modified.

## 1.52 TANS-CN-000033 Tanium must notify system administrators and the information system security officer (ISSO) for account removal actions. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
application, access the Tanium application web UI and log on with multifactor
authentication.
2. Click "Modules" on the top navigation banner.
3. Click "Connect".
4. Configure sources to send audit logs from the Tanium SQL Server to a SIEM tool
or email destination.
5. Work with the email administrator to configure an email destination.
6. Work with the SIEM administrator to configure an alert when accounts are
deleted.

## 1.53 TANS-CN-000036 The Tanium application must prohibit user installation, modification, or deletion of software without explicit privileged status. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
application, access the Tanium application web UI and log on with multifactor
authentication.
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

## 1.54 TANS-DB-000001 The Tanium database(s) must be installed on a separate system. (Manual)

Level: CAT II

Move the Tanium database from the Tanium Server or Tanium Module Server to a
separate server. Steps to move the Tanium database can be found at
https://docs.tanium.com/platform_install/platform_install/installing_tanium_server.html#s
et_up_DB_server.

## 1.55 TANS-DB-000002 The Tanium application database must be dedicated to only the Tanium application. (Manual)

Level: CAT II

Move the Tanium database from the server hosting multiple databases for products
other than Tanium or remove other product databases co-located with Tanium
database(s).

## 1.56 TANS-DB-000003 The access to the Tanium SQL database must be restricted. Only the designated database administrator(s) can have elevated privileges to the Tanium SQL database. (Manual)

Level: CAT II

1. Access the Tanium SQL server interactively.
2. Log on to the server with an account that has administrative privileges.
3. Open SQL Server Management Studio.
4. Connect to a Tanium instance of SQL Server.
5. In the left pane, click "Databases".
6. Select the Tanium database.
7. Click "Security".
8. Click "Users".
9. In the "Users" pane, review the roles assigned to the user accounts. (Note: This
does not apply to service accounts.)
10. Select the Tanium_archive database.
11. Click "Security".
12. Click "Users".
13. Adjust user roles as necessary. (Note: This does not apply to service accounts.)

## 1.57 TANS-DB-000004 The Tanium Server installer's account database permissions must be reduced to an appropriate level. (Manual)

Level: CAT II

1. Access the Tanium SQL server interactively.
2. Log on to the server with an account that has administrative privileges.
3. Open SQL Server Management Studio.
4. Connect to Tanium instance of SQL Server.
5. In the left pane, click "Databases".
6. Select the Tanium database.
7. Click "Security".
8. Click "Users".
9. In the "Users" pane, right-click the Tanium Server service user account.
10. On the shortcut menu, click "Properties".
11. Under Database role membership, change role from "sysadmin" to "db_owner".
12. Click "OK".
13. In the left pane, click "Databases".
14. Select the Tanium_archive database.
15. Click "Security".
16. Click "Users".
17. In the "Users" pane, right-click the Tanium Server service user account.
18. On the shortcut menu, click "Properties".
19. Under Database role membership, change role from "sysadmin" to "db_owner".
20. Click "OK"
21. If using Postgres:
Configure PostgreSQL to enforce access restrictions associated with changes to the
configuration of PostgreSQL or database(s).
Use ALTER ROLE to remove accesses from roles:

```text
$ psql -c "ALTER ROLE <role_name> NOSUPERUSER"
```

## 1.58 TANS-DB-000005 Firewall rules must be configured on the Tanium Server for server-to-database communications. (Manual)

Level: CAT II

1. Configure host-based firewall rules on the Tanium Server to include the following
required traffic: Allow TCP traffic on port 1433 from the Tanium Server to the
Remote SQL Server.
2. Configure the network firewall to allow the above traffic.

## 1.59 TANS-SV-000002 The Tanium Application Server console must be configured to initiate a session lock after a 15-minute period of inactivity. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
application, access the Tanium application web UI and log on with multifactor
authentication.
2. Click "Administration" on the top navigation banner.
3. Under "Configuration", select "Platform Settings".
4. Click "Create Setting".
5. Select "Server" box for "Setting Type".
6. In "Create Platform Setting" dialog box enter max_console_idle_seconds for
Name.
7. Select Numeric radio button from Value Type.
8. Select Value and enter a value between the range of 1 - 900.
9. Click "Save".
10. Add this setting to the system documentation for validation.

## 1.60 TANS-SV-000003 Tanium Trusted Content providers must be documented. (Manual)

Level: CAT II

Prepare and maintain documentation identifying the Tanium trusted content providers
along with the SHA-256 hash from their respective public keys.

## 1.61 TANS-SV-000004 Content providers must provide their public key to the Tanium administrator to import for validating signed content. (Manual)

Level: CAT II

Obtain the public key from the content providers and validate the keys are present in the
Tanium folders.
If the public keys are found for nontrusted content providers, remove the associated
signing key and remove any content imported by that provider.
1. Access the Tanium Server.
2. Log on to the server with an account that has administrative privileges.
3. Open an Explorer window.
4. Navigate to the following folder: Program Files \>\> Tanium \>\> Tanium Server \>\>
content_public_keys \>\> content folder.
5. Copy any trusted source's .pub keys into the folder and document them.
6. Remove any nontrusted source's .pub keys from the folder.

## 1.62 TANS-SV-000005 Tanium public keys of content providers must be validated against documented trusted content providers. (Manual)

Level: CAT II

1. Access the Tanium Server.
2. Log on to the server with an account that has administrative privileges.
3. Open an Explorer window.
4. Navigate to the following folder: Program Files \>\> Tanium \>\> Tanium Server \>\>
content_public_keys \>\> content folder.
5. If a public key, other than the default Tanium public key, resides in the content
folder, use a hashing utility (e.g., TaniumFileInfo.exe) to determine the hash of
the public key.
6. Document the owner, the name of the key, and the associated hash of the public
key.

## 1.63 TANS-SV-000006 The Tanium Action Approval feature must be enabled for two-person integrity when deploying actions to endpoints. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
application, access the Tanium application web UI and log on with multifactor
authentication.
2. Click "Administration" on the top navigation banner.
3. Under "Configuration", select "Platform Settings".
4. If "require_action_approval" does not exist: click "Create Setting".
5. Select Server box for Setting Type.
6. In "Create Platform Setting" dialog box, enter require_action_approval for
Name.
7. Select Numeric radio button from Value Type.
8. Select Value and enter 1.
9. Click "Save".

## 1.64 TANS-SV-000007 The Tanium documentation identifying recognized and trusted indicator of compromise (IOC) streams must be maintained. (Manual)

Level: CAT II

Prepare and maintain documentation identifying the Threat Response trusted stream
sources.

## 1.65 TANS-SV-000008 Tanium Threat Response must be configured to receive IOC streams only from trusted sources. (Manual)

Level: CAT II

Consult the documentation on trusted intel subscription feeds.
1. Using a web browser on a system that has connectivity to the Tanium
application, access the Tanium application web UI and log on with multifactor
authentication.
2. Click "Modules" on the top navigation banner.
3. Click "Threat Response".
4. Expand the left menu.
5. Click "Intel".
6. Select "Sources".
7. Click "New Source".
8. Select the specified Source from the list.
9. Fill out the specified information based on the documented trusted intel feeds.
10. Select "Create".

## 1.66 TANS-SV-000010 The Tanium applications must be configured to filter audit records for events of interest based on organization-defined criteria. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
application, access the Tanium application web UI and log on with multifactor
authentication.
2. Click "Modules" on the top navigation banner.
3. Click "Connect".
4. Expand the left menu.
5. Click "Connections".
6. Click "Create Connection" or if importing, click "Import".
7. Give the "Connection" a name and description.
8. In the "Configuration" section, select "Event" as the source.
9. Select appropriate source under "Event Group" - any source to generate interest-
based events (Discover, Asset, IM, THR, etc).
10. Select the appropriate events to send. Note: Consult with the Tanium system
administrator for the Destination.
11. Select "Listen for this Event".
12. Click "Save".

## 1.67 TANS-SV-000014 The Tanium cryptographic signing capabilities must be enabled on the Tanium Server. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
application, access the Tanium application web UI and log on with multifactor
authentication.
2. Click "Administration" on the top navigation banner.
3. Under "Configuration", select "Platform Settings".
4. Click "Create Setting".
5. Select Server box for Setting Type.
6. In "Create Platform Setting" dialog box, enter sign_all_questions_flag for
Name.
7. Select Numeric radio button for Value Type.
8. Enter 1 for Value.
9. Click "Save".

## 1.68 TANS-SV-000015 The Tanium Server must be configured to allow only signed content to be imported. (Manual)

Level: CAT II

Contact Tanium for a corrected license file.
1. Double-click the new tanium.license file and select Notepad to open the file.
2.. Select "Edit" and then select "Find" from the menu in Notepad.
2. Type allow_unsigned_import in the search box and select "Find Next".
3. Verify allow unsigned_import is followed by :false.
4. Access the Tanium Server through interactive logon.
5. Open Windows Explorer and browse to the installation drive of the Tanium
Server (e.g., E:\Program Files\Tanium\Tanium Server).
6. Locate the tanium.license file and copy it to a backup location.
7. Copy the new tanium.license file to the installation drive and directory of the
Tanium Server (e.g., E:\Program Files\Tanium\Tanium Server).

## 1.69 TANS-SV-000016 All installation files originally downloaded to the Tanium Server must be configured to download to a location other than the Tanium Server directory. (Manual)

Level: CAT II

1. Access the Tanium Server.
2. Log on to the server with an account that has administrative privileges.
3. Create a new folder outside of the Tanium Server directory (e.g.,
E:\Stage\Downloads).
4. Run regedit as Administrator.
5. Navigate to HKEY_LOCAL_MACHINE \>\> SOFTWARE \>\> WOW6432Node \>\> Tanium
\>\> Tanium Server.
6. Add or change the value name DownloadPath with value type REG_SZ to point to
the location of the relocated installation package files (e.g.,
E:\Stage\Downloads).
7. Move the files from the original directory (E:\Program Files\Tanium\Tanium
Server\Downloads) to the location created for the installation package files.
8. Move the files from the original directory (E:\Program Files\Tanium\Tanium
Server\Downloads) to the location created for the installation package files.

## 1.70 TANS-SV-000017 Firewall rules must be configured on the Tanium Server for client-to-server communications. (Manual)

Level: CAT II

1. Consult with the personnel who maintain the Enterprise Security Suite to
configure host-based and network firewall rules to allow the following:
Tanium Clients or Zone Clients over TCP port 17472, bidirectionally.
2. Consult with the boundary network firewall administrator to create a rule to allow
the following:
TCP traffic on port 17472 from any computer to be managed on a local area network to
any other computer to be managed on the same local area network.

## 1.71 TANS-SV-000018 Firewall rules must be configured on the Tanium Zone Server for Client-to-Zone Server communications. (Manual)

Level: CAT II

Consult with the personnel who maintain the Enterprise Security Suite to configure host-
based and network firewall rules to allow the following:
Tanium Clients or Zone Clients over TCP port 17472, bidirectionally.

## 1.72 TANS-SV-000019 The Tanium Application Server must be configured to prohibit or restrict the use of organization-defined functions, ports, protocols, and/or services, as defined in the PPSM Category Assurance List (CAL) and vulnerability assessments. (Manual)

Level: CAT II

Submit a formal request to have the Tanium communication ports evaluated and added
to the PPSM CAL.

## 1.73 TANS-SV-000020 The Tanium Server certificates must have Extended Key Usage entries for the serverAuth object TLS Web Server Authentication and the clientAuth object TLS Web Client Authentication. (Manual)

Level: CAT II

Request or regenerate the certificate being used to include both the "Server
Authentication" and "Client Authentication" objects.

## 1.74 TANS-SV-000024 The Tanium Server directory must be restricted with appropriate permissions. (Manual)

Level: CAT II

1. Access the Tanium Server.
2. Log on to the server with an account that has administrative privileges.
3. Open an Explorer window.
4. Navigate to Program Files \>\> Tanium.
5. Right-click the "Tanium Server" folder.
6. Select "Properties".
7. Select the "Security" tab.
8. Click the "Advanced" button.
9. Disable folder inheritance.
10. Change the owner of the directory to the service account [Tanium service
account].
11. Remove User permissions.
12. Give [Tanium service account] full permissions.
13. Give [Tanium Admins] group full permissions.

## 1.75 TANS-SV-000025 The Tanium Server http directory and subdirectories must be restricted with appropriate permissions. (Manual)

Level: CAT II

1. Access the Tanium Server.
2. Log on to the server with an account that has administrative privileges.
3. Open an Explorer window.
4. Navigate to Program Files \>\> Tanium \>\> Tanium Server.
5. Right-click the "Tanium Server\http folder.
6. Select "Properties".
7. Select the "Security" tab.
8. Click the "Advanced" button.
9. Verify/Disable folder inheritance.
10. Change/verify the owner of the directory to the [Tanium service account].
11. Change/verify the [Tanium Admins] group has full permissions.
12. Reduce System to "Read-Only" permissions.
13. Right-click the Tanium Server\http\libraries folder.
14. Select the "Security" tab.
15. Click the "Advanced" button.
16. Verify/disable folder inheritance.
17. Change/verify the owner of the directory to the [Tanium service account].
18. Reduce System to "Read-Only" permissions.
19. Reduce [Tanium service account] to "Read-Only" permissions.
20. Change/verify the [Tanium Admins] group has full permissions.
21. Right-click the Tanium Server\http\taniumjs folder.
22. Select the "Security" tab.
23. Click the "Advanced" button.
24. Verify/disable folder inheritance.
25. Change/verify the owner of the directory to the [Tanium service account].
26. Reduce System to "Read-Only" permissions.
27. Reduce [Tanium service account] to "Read-Only" permissions.
28. Change/verify the [Tanium Admins] group has full permissions.
29. Right-click the Tanium Server\http\tux folder.
30. Select the "Security" tab.
31. Click the "Advanced" button.
32. Verify/disable folder inheritance.
33. Change/verify the owner of the directory to the [Tanium service account].
34. Reduce System to "Read-Only" permissions.
35. Reduce [Tanium service account] to "Read-Only" permissions.
36. Change/verify the [Tanium Admins] group has full permissions.
37. Right-click the Tanium Server\http\tux-console folder.
38. Select the "Security" tab.
39. Click the "Advanced" button.
40. Verify/disable folder inheritance.
41. Change/verify the owner of the directory to the [Tanium service account].
42. Reduce System to "Read-Only" permissions.
43. Reduce [Tanium service account] to "Read-Only" permissions.
44. Change/verify the [Tanium Admins] group has full permissions.
45. Right-click the Tanium Server\Logs folder.
46. Select the "Security" tab.
47. Click the "Advanced" button.
48. Verify/disable folder inheritance.
49. Change/verify the owner of the directory to the [Tanium service account].
50. Reduce [Tanium service account] to "Modify" permissions.
51. Change/verify the [Tanium Admins] group has full permissions.
52. Right-click the Tanium Server\http\TDL_Logs folder.
53. Select the "Security" tab.
54. Click the "Advanced" button.
55. Verify/disable folder inheritance.
56. Change/verify the owner of the directory to the [Tanium service account].
57. Reduce [Tanium service account] to "Modify" permissions.
58. Change/verify the [Tanium Admins] group has full permissions.
59. Right-click the "Tanium Server\Certs" folder.
60. Select the "Security" tab.
61. Click the "Advanced" button.
62. Verify/disable folder inheritance.
63. Change/verify the owner of the directory to the [Tanium service account].
64. Reduce System to "Read-Only" permissions.
65. Change/verify the [Tanium Admins] group has full permissions.
66. Navigate to Tanium Server \>\> Certs.
67. For the following files, verify/reduce System and [Tanium Service Account] to
"Read-Only" permissions:

```text
installedcacert.crt
installed-server.crt
installed-server.key
SOAPServer.crt
SOAPServer.key
```

68. Right-click the Tanium Server\content_public_keys folder.
69. Select the "Security" tab.
70. Click the "Advanced" button.
71. Verify/disable folder inheritance.
72. Change/verify the owner of the directory to the [Tanium service account].
73. Reduce System to "Read-Only" permissions - apply to child objects.
74. Reduce [Tanium service account] to "Read-Only" permissions - apply to child
objects.
75. Change/verify the [Tanium Admins] group has full permissions.

## 1.76 TANS-SV-000026 The permissions on the Tanium Server registry keys must be restricted to only the Tanium service account and the [Tanium Admins] group. (Manual)

Level: CAT II

1. Access the Tanium Server.
2. Log on to the server with an account that has administrative privileges.
3. Run regedit as Administrator.
4. Navigate to HKEY_LOCAL_MACHINE \>\> SOFTWARE \>\> Wow6432Node \>\> Tanium
\>\> Tanium Server.
5. Right-click "Tanium Server".
6. Select "Properties".
7. Click the "Security" tab.
8. Click the "Advanced" button.
9. Provide the [Tanium service account] with full permissions.
10. Provide the [Tanium Admins] group with full permissions.
11. Reduce permissions for any other accounts with full permissions.
12. Remove permissions for User accounts.

## 1.77 TANS-SV-000027 The Tanium Server Logs and TDL_Logs directories must be restricted with appropriate permissions. (Manual)

Level: CAT II

1. Access the Tanium Server.
2. Log on to the server with an account that has administrative privileges.
3. Open an Explorer window.
4. Navigate to Program Files \>\> Tanium \>\> Tanium Server.
5. Right-click the Logs folder.
6. Select "Properties".
7. Click the "Security" tab.
8. Click the "Advanced" button.
9. Disable folder inheritance.
10. Change/verify the owner of the directory to the [Tanium service account].
11. Reduce [Tanium service account] privileges to modify permissions on the
directory.
12. Ensure [Tanium Admins] group has full permissions on the directory.
13. Right-click the TDL_Logs folder.
14. Select "Properties".
15. Click the "Security" tab.
16. Click the "Advanced" button.
17. Disable folder inheritance.
18. Change/verify the owner of the directory to the [Tanium service account].
19. Reduce [Tanium service account] privileges to modify permissions on the
directory.
20. Ensure [Tanium Admins] group has full permissions on the directory.

## 1.78 TANS-SV-000031 Firewall rules must be configured on the Tanium module server to allow Server-to-Module Server communications from the Tanium Server. (Manual)

Level: CAT II

1. Configure host-based firewall rules on the Tanium Module Server to include the
following required traffic:
Allow TCP traffic on port 17477 from the Tanium Server to the Tanium Module
Server.
2. Configure the network firewall to allow the above traffic.

## 1.79 TANS-SV-000032 Firewall rules must be configured on the Tanium Server for Server-to-Module Server communications. (Manual)

Level: CAT II

1. Configure host-based firewall rules on the Tanium Server to allow the following
required traffic:
Allow TCP traffic on port 17477 to the Tanium Module Server from the Tanium
Server.
2. Configure the network firewall to allow the above traffic.

## 1.80 TANS-SV-000033 Firewall rules must be configured on the Tanium Server for Server-to-Zone Server communications. (Manual)

Level: CAT II

1. Configure host-based firewall rules on the Tanium Zone server to include the
following required traffic:
Allow Tanium Server to Zone Server over TCP port 17472.
2. Configure the network firewall to allow the above traffic.
Note: By default, the Zone Server uses 17472 for traffic from Zone Server Hubs and
Tanium Clients. However, as a best practice to improve the security of the Zone Server,
different ports can be configured for the hubs and clients.

## 1.81 TANS-SV-000035 The SSLHonorCipherOrder must be configured to disable weak encryption algorithms on the Tanium Server. (Manual)

Level: CAT II

1. Access the Tanium Server.
2. Log on to the server with an account that has administrative privileges.
3. Access the server's registry by typing: regedit .
4. Navigate to HKEY_LOCAL_MACHINE \>\> SOFTWARE \>\> Wow6432Node \>\> Tanium
\>\> Tanium Server.
5. Add or modify the DWORD SSLHonorCipherOrder to have a value of 0x00000001
(hex).

## 1.82 TANS-SV-000036 The Tanium Server certificate must be signed by a DoD certificate authority (CA). (Manual)

Level: CAT II

Request or regenerate the certificate from a DoD root CA.

## 1.83 TANS-SV-000040 Tanium Server directory and subsequent files must be excluded from On-Access scan. (Manual)

Level: CAT II

Implement exclusion policies within the antivirus software solution to exclude the On-
Access scanning of Tanium Server directory and subsequent file interactions.

## 1.84 TANS-SV-000044 The SSLCipherSuite must be configured to disable weak encryption algorithms on the Tanium Server. (Manual)

Level: CAT II

1. Access the Tanium Server.
2. Log on to the server with an account that has administrative privileges.
3. Access the server's registry by typing: regedit \<enter\>.
4. Navigate to HKEY_LOCAL_MACHINE \>\> SOFTWARE \>\> Wow6432Node \>\> Tanium
\>\> Tanium Server.
5. Add a new string (REG_SZ) or modify the string SSLCipherSuite to have a value
of:

```text
ECDHE-RSA-AES256-GCM-SHA384:ECDHE-RSA-AES128-GCM-SHA256:ECDHE-RSA-AES256-SHA384:ECDHE-RSA-AES128-SHA256:!aNULL:!eNULL:!EXPORT:!DES:!RC4:!MD5:!PSK
```

## 1.85 TANS-SV-000045 The Tanium "max_soap_sessions_total" setting must be explicitly enabled to limit the number of simultaneous sessions. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
application, access the Tanium application web UI and log on with multifactor
authentication.
2. Click "Administration" on the top navigation banner.
3. Under "Configuration", select "Platform Settings".
4. Click "Create Setting".
5. Select Server box for Setting Type.
6. In "Create Platform Setting" dialog box, enter max_soap_sessions_total for
Name.
7. Select Numeric radio button from Value Type.
8. Use this formula for determining "Setting Value": {(Number of Users) *
1024 = max_soap_sessions_total}
9. Click "Save".
10. Add this setting to the system documentation for validation.

## 1.86 TANS-SV-000046 The Tanium "max_soap_sessions_per_user" setting must be explicitly enabled to limit the number of simultaneous sessions. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
application, access the Tanium application web UI and log on with multifactor
authentication.
2. Click "Administration" on the top navigation banner.
3. Under "Configuration", select "Platform Settings".
4. Click "Create Setting".
5. Select Server box for Setting Type.
6. In "Create Platform Setting" dialog box, enter max_soap_sessions_per_user for
Name.
7. Select Numeric radio button from Value Type.
8. Enter 1024 for the Value:.
9. Click "Save".
10. Add this setting to the system documentation for validation.

## 1.87 TANS-SV-000048 The Tanium documentation identifying recognized and trusted folders for Threat Response Local Directory Source must be maintained. (Manual)

Level: CAT II

Prepare and maintain documentation identifying the Tanium Threat Response Local
Directory Source maintainers.

## 1.88 TANS-SV-000049 The Tanium Threat Response Local Directory Source must be configured to restrict access to only authorized maintainers of threat intel. (Manual)

Level: CAT II

1. Access the Tanium Module Server interactively.
2. Log on to the server with an account that has administrative privileges.
3. Open an Explorer window.
4. Navigate to Program Files \>\> Tanium \>\> Tanium Module Server \>\> services \>\>
threat-response-files.
5. Right-click the folder and choose "Properties".
6. Select the "Security" tab.
7. Click the "Advanced" button.
If the accounts listed in the "Security" tab do not match the list of accounts, with the
exception of SYSTEM, remove the additionally listed accounts.
If the accounts listed in the "Security" tab are missing accounts from the documentation,
with the exception of SYSTEM, add the additionally listed accounts with a minimum of
READ permission.

## 1.89 TANS-SV-000050 The Tanium documentation identifying recognized and trusted Security Content Automation Protocol (SCAP) sources must be maintained. (Manual)

Level: CAT II

If the site does not have the "Tanium Comply" module or does not use "Tanium Comply"
for compliance validation, this finding is not applicable.
Prepare and maintain documentation identifying the source of SCAP sources that will
be used by the "Tanium Comply" module.

## 1.90 TANS-SV-000051 The Tanium documentation identifying recognized and trusted Open Vulnerability and Assessment Language (OVAL) feeds must be maintained. (Manual)

Level: CAT II

If the site does not have the "Tanium Comply" module or does not use "Tanium Comply"
for passive vulnerability scanning, this finding is not applicable.
Prepare and maintain documentation identifying the source of OVAL feeds that will be
used by the "Tanium Comply" module.

## 1.91 TANS-SV-000052 Tanium Comply must be configured to receive Security Content Automation Protocol (SCAP) content only from trusted sources. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
application, access the Tanium application web UI and log on with multifactor
authentication.
2. Click "Modules" on the top banner of the console.
3. Click "Comply".
4. Click the menu on the left side of the interface. Under "Standards", click
"Compliance".
5. Delete any compliance benchmarks that come from nontrusted sources.

## 1.92 TANS-SV-000053 Tanium Comply must be configured to receive Open Vulnerability and Assessment Language (OVAL) feeds only from trusted sources. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
application, access the Tanium application web UI and log on with multifactor
authentication.
2. Click "Modules" on the top navigation banner.
3. Click "Comply".
4. Expand the left menu.
5. Under "Standards", click "Vulnerability".
6. Delete any vulnerability sources configured to nontrusted sources or reconfigure
them to point to trusted sources.

## 1.93 TANS-SV-000062 The Tanium application must limit the bandwidth used in communicating with endpoints to prevent a denial-of-service (DoS) condition at the server. (Manual)

Level: CAT II

1. Using a web browser on a system that has connectivity to the Tanium
application, access the Tanium application web UI and log on with multifactor
authentication.
2. Click "Administration" on the top navigation banner.
3. Under "Configuration", select "Bandwidth Throttles".
4. Click "Add" on the line for "Global Throttle for All Data".
5. Work with the Tanium administrator to configure the required bandwidth throttles.
6. Click "Save".
7. Work with the Tanium administrator to confirm or set settings for the remaining
options:
o Global Throttle for Package Files.
o Global Throttle for Sensors.
o Site Throttles.

## 1.94 TANS-SV-000065 Tanium Server files must be excluded from host-based intrusion prevention intervention. (Manual)

Level: CAT II

Implement exclusion policies within the HIPS software solution to exclude the Tanium
Server program files from HIPS intervention.

## 1.95 TANS-SV-000067 The Tanium application must set an inactive timeout for sessions. (Manual)

Level: CAT II

If the "max_console_idle_seconds" setting exists but is not 900 or less:
1. Using a web browser on a system that has connectivity to the Tanium
application, access the Tanium application web UI and log on with multifactor
authentication.
2. Click "Administration" on the top navigation banner.
3. Under "Configuration", select "Platform Settings".
4. In the "Filter Items" box, enter max_console_idle_seconds.
5. Select the max_console_idle_seconds setting.
6. For Value, enter 900 or less.
7. Click the "Save" button.
If the "max_console_idle_seconds" setting does not exist:
1. Using a web browser on a system that has connectivity to the Tanium
application, access the Tanium application web UI and log on with multifactor
authentication.
2. Click "Administration" on the top navigation banner.
3. Under "Configuration", select "Platform Settings".
4. Click the "Create Setting" button at the top right.
5. Select Server box for Setting Type.
6. In Create Platform Setting dialog box, enter max_console_idle_seconds
for Name.
7. Select Numeric for the Value Type.
8. For the Value, enter 900 or less.
9. Click "Save".

## 1.96 TANS-SV-000068 The Tanium application service must be protected from being stopped by a nonprivileged user. (Manual)

Level: CAT II

1. Access the Tanium Server.
2. Log on to the server with an account that has administrative privileges.
3. Open the CMD prompt as admin.
4. Run sc sdset "Tanium Server"
D:(A;;CCDCLCSWRPWPDTLOCRSDRCWDWO;;;BA)(A;;CCLCSWRPWPDTLOCRRC;;;SY
)(A;;CCLCSWLOCRRC;;;AU)S:(AU;FA;CCDCLCSWRPWPDTLOCRSDRCWDWO;;;WD).
5. Run the above on all other Tanium Servers, including Tanium Servers in an
Active-Active pair.

## 1.97 TANS-SV-000070 The Tanium Application, SQL, and Module servers must all be configured to communicate using TLS 1.2 Strict Only. (Manual)

Level: CAT I

1. Access the Tanium Server.
2. Log on to the server with an account that has administrative privileges.
3. Access the server's registry by typing regedit.
4. Press "Enter".
5. Navigate to: HKEY_LOCAL_MACHINE \>\> SYSTEM \>\> CurrentControlSet \>\>
Control \>\> SecurityProviders \>\> SCHANNEL \>\> Protocols \>\> SSL 2.0
\>\> Client.
6. Right-click in the right window pane.
7. Select: New \>\> DWORD (32-bit) Value.
8. In the Name field, enter DisabledByDefault.
9. Press "Enter".
10. Right-click the newly created Name.
11. Select "Modify...".
12. Enter 1 in Value data: and ensure that under Base, the Hexadecimal radio
button is selected.
13. Click "OK".
14. Right-click in the right window pane.
15. Select: New \>\> DWORD (32-bit) Value.
16. In the Name field, enter Enabled.
17. Press "Enter".
18. Right-click the newly created Name.
19. Select "Modify...".
20. Leave default value of 0 in Value data:.
21. Ensure that under Base, the Hexadecimal radio button is selected.
22. Click "OK".
23. Navigate to: HKEY_LOCAL_MACHINE \>\> SYSTEM \>\> CurrentControlSet \>\>
Control \>\> SecurityProviders \>\> SCHANNEL \>\> Protocols \>\> SSL 2.0
\>\> Server.
24. Right-click in the right window pane.
25. Select: New \>\> DWORD (32-bit) Value.
26. In the Name field, enter DisabledByDefault.
27. Press "Enter".
28. Right-click the newly created Name.
29. Select "Modify...".
30. Enter 1 in Value data: and ensure that under Base, the Hexadecimal radio
button is selected.
31. Click "OK".
32. Right-click in the right window pane.
33. Select: New \>\> DWORD (32-bit) Value.
34. In the Name field, enter Enabled.
35. Press "Enter".
36. Right-click the newly created Name.
37. Select "Modify...".
38. Leave default value of 0 in Value data:.
39. Ensure that under Base, the Hexadecimal radio button is selected.
40. Click "OK".
41. Repeat the above steps for SSL 3.0, TLS 1.0, and TLS 1.1.
42. Navigate to: HKEY_LOCAL_MACHINE \>\> SYSTEM \>\> CurrentControlSet \>\>
Control \>\> SecurityProviders \>\> SCHANNEL \>\> Protocols \>\> TLS 1.2
\>\> Client.
43. Right-click in the right window pane.
44. Select: New \>\> DWORD (32-bit) Value.
45. In the Name field, enter DisabledByDefault.
46. Press "Enter".
47. Right-click the newly created Name.
48. Select "Modify...".
49. Enter 0 in Value data: and ensure that under Base, the Hexadecimal radio
button is selected.
50. Click "OK".
51. Right-click in the right window pane.
52. Select: New \>\> DWORD (32-bit) Value.
53. In the Name field, enter Enabled.
54. Press "Enter".
55. Right-click the newly created "Name".
56. Select "Modify...".
57. Leave default value of 1 in Value data:.
58. Ensure that under Base, the Hexadecimal radio button is selected.
59. Click "OK".
60. Navigate to: HKEY_LOCAL_MACHINE \>\> SYSTEM \>\> CurrentControlSet \>\>
Control \>\> SecurityProviders \>\> SCHANNEL \>\> Protocols \>\> TLS 1.2
\>\> Server.
61. Right-click in the right window pane.
62. Select: New \>\> DWORD (32-bit) Value.
63. In the Name field, enter DisabledByDefault.
64. Press "Enter".
65. Right-click the newly created Name.
66. Select "Modify...".
67. Enter 0 in Value data: and ensure that under Base, the Hexadecimal radio
button is selected.
68. Click "OK".
69. Right-click in the right window pane.
70. Select: New \>\> DWORD (32-bit) Value.
71. In the Name field, enter Enabled.
72. Press "Enter".
73. Right-click the newly created Name.
74. Select "Modify...".
75. Leave default value of 1 in Value data:.
76. Ensure that under Base, the Hexadecimal radio button is selected.
77. Click "OK".

## 1.98 TANS-SV-000101 The SchUseStrongCrypto registry value must be set. (Manual)

Level: CAT I

1. Access the Tanium Server, Tanium Module Server, and Tanium SQL Server.
2. Log on to the server with an account that has administrative privileges.
3. Run regedit as Administrator.
4. Use the following locations for steps 5-13.
Navigate to: HKEY_LOCAL_MACHINE \>\> SOFTWARE \>\> Wow6432Node \>\>
Microsoft \>\> .NETFramework \>\> v4.0.xxxxx (the subversion number may
vary, but it is a 4.0 version; example: 4.0.30319) for Tanium Application Server.
Navigate to: HKEY_LOCAL_MACHINE \>\> SOFTWARE \>\> Microsoft \>\>
.NETFramework \>\> v4.0.xxxxx (the subversion number may vary, but it is a
4.0 version; example: 4.0.30319) for Tanium SQL Server.
Navigate to: HKEY_LOCAL_MACHINE \>\> SOFTWARE \>\> Microsoft \>\>
.NETFramework \>\> v4.0.xxxxx (the subversion number may vary, but it is a
4.0 version; example: 4.0.30319) for Tanium Module Server.
5. Right-click in the right window pane.
6. Select: New \>\> DWORD (32-bit) Value.
7. In the Name field, enter SchUseStrongCrypto.
8. Press "Enter".
9. Right-click the newly created Name.
10. Select "Modify...".
11. Enter 1 in Value data:.
12. Ensure that under Base, the Hexadecimal radio button is selected.
13. Click "OK".

## 1.99 TANS-SV-000107 The SSLCipherSuite registry value must be set. (Manual)

Level: CAT I

1. Access the Tanium Server.
2. Log on to the server with an account that has administrative privileges.
3. Run regedit as Administrator.
4. Navigate to: HKEY_LOCAL_MACHINE \>\> Software \>\> Wow6432Node \>\> Tanium
\>\> Tanium Server.
5. Right-click in the right window pane.
6. Select: New \>\> String Value.
7. In the Name field, enter SSLCipherSuite.
8. Press "Enter".
9. Right-click the newly created Name.
10. Select "Modify".
11. Add the following: ECDHE-RSA-AES256-GCM-SHA384:ECDHE-RSA-AES256-
SHA384:ECDHE-RSAAES128-GCM-SHA256:ECDHE-RSA-AES128-
SHA256:!aNULL:!eNULL:!EXPORT:!DES:!RC4:!MD5:!PSK
12. Click "OK".
