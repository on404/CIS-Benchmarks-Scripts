# Remediation steps - CIS Cisco ACI NDM STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 CACI-ND-000001 The Cisco ACI must record time stamps for audit records that can be mapped to Coordinated Universal Time (UTC). (Manual)

Level: CAT II

Configure NTP servers to provide UTC time.
1. Navigate to System \>\> System Setting.
2. In the Navigation pane, click "Date and Time".
3. In the Work pane, choose "Display Format, then click "UTC".
4. Click "Update".

## 1.2 CACI-ND-000002 The Cisco ACI must be configured to authenticate SNMP messages using a FIPS-validated Keyed-Hash Message Authentication Code (HMAC). (Manual)

Level: CAT II

From the CLI configuration mode, enable FIPS mode on all nodes and then reboot all
nodes to activate FIPS compliance.

```text
apic1(config)# fips mode enable
```

## 1.3 CACI-ND-000003 The Cisco ACI must display the Standard Mandatory DOD Notice and Consent Banner before granting access to the device. (Manual)

Level: CAT II

The CLI banner is a simple text string to be printed at the terminal before the password
prompt. A banner can be defined for the APIC CLI and a separate banner for the switch
CLI. The GUI banner displays at the APIC URL before user login authentication. The
GUI banner is defined as a URL of a site hosting the desired HTML.
1. In the GUI menu bar, navigate to System \>\> System Settings \>\> APIC
Identification Preferences.
2. In the Navigation pane, select "System Alias and Banners".
3. In the "Work" pane, copy and paste the banner below in the exact format for
each banner type, then click "Submit".
4.
5. To configure an APIC GUI banner, type the URL of a site hosting the desired
HTML into the GUI Banner (URL) textbox. The URL site owner must allow the
site to be placed in an iFrame to display the informational banner. If the owner of
the site sets the x-frame-optiontodenyorsameorigin, the site the URL points to will
not appear. Refer to the vendor guide for more details.
6. Click "Submit".

```text
The banner must read exactly as follows:
"You are accessing a U.S. Government (USG) Information System (IS) that is provided for USG-authorized use only.
By using this IS (which includes any device attached to this IS), you consent to the following conditions:
-The USG routinely intercepts and monitors communications on this IS for purposes including, but not limited to, penetration testing, COMSEC monitoring, network operations and defense, personnel misconduct (PM), law enforcement (LE), and counterintelligence (CI) investigations.
-At any time, the USG may inspect and seize data stored on this IS. -Communications using, or data stored on, this IS are not private, are subject to routine monitoring, interception, and search, and may be disclosed or used for any USG-authorized purpose.
-This IS includes security measures (e.g., authentication and access controls) to protect USG interests--not for your personal benefit or privacy. -Notwithstanding the above, using this IS does not constitute consent to PM, LE or CI investigative searching or monitoring of the content of privileged communications, or work product, related to personal representation or services by attorneys, psychotherapists, or clergy, and their assistants. Such communications and work product are private and confidential. See User Agreement for details."
```

## 1.4 CACI-ND-000004 The Cisco ACI must be configured to enforce the limit of three consecutive invalid logon attempts, after which time it must block any login attempt for 15 minutes. (Manual)

Level: CAT II

1. On the GUI menu bar, choose Admin \>\> AAA.
2. In the Navigation pane, choose "Security".
3. In the Work pane, choose Management Settings \>\> Policy tab.
4. Under Properties, fill out the fields as follows:
o For Lockout User after multiple failed login attempts, choose "Enable".
o For Number of failed attempts before user is locked out, enter "3".
o For Time period in which consecutive attempts were failed (m), enter "15"
(or an organization-defined value).
o For Duration of lockout (m), enter "15".
5. Click "Submit".

## 1.5 CACI-ND-000005 The Cisco ACI must be configured to prohibit the use of all unnecessary and/or nonsecure functions, ports, protocols, and/or services. (Manual)

Level: CAT I

From APIC GUI:
1. Navigate to Fabric \>\> Fabric Policies \>\> Pod \>\> Management Access.
2. Fabric \>\> Fabric Policies \>\> Pod Policies \>\> Management Access.
Disable insecure or unnecessary ports/protocols, services, and ciphers that have been
enabled, such as HTTP, FTP, unauthorized TLS versions, and TELNET.

## 1.6 CACI-ND-000006 The Cisco ACI must conduct backups of the configuration weekly or at an organization-defined frequency and store on a separate device. (Manual)

Level: CAT II

From the APIC GUI, create a remote location where the configuration will be stored:
1. Navigate to Admin \>\> Import/Export \>\> Remote Locations \>\> Create Remote
Location.
2. Enable the global AES encryption setting and save the password in a secure
location.
3. Fill out the rest of the form and click "Submit".
Create a Scheduler policy for weekly backups:
1. Navigate to Admin \>\> Schedulers \>\> Fabric \>\> Create Scheduler \>\> Create
Trigger Scheduler.
2. Fill out the rest of the form and click "Submit".
Create a Configuration Export Policy:
1. Navigate to Admin \>\> Import/Export \>\> Export Policies \>\> Configuration \>\>
Create Configuration Export Policy.
2. Fill out the rest of the form and click "Submit".

## 1.7 CACI-ND-000007 The Cisco ACI must obtain its public key certificates from an appropriate certificate policy through an approved service provider. (Manual)

Level: CAT II

From the GUI menu bar:
1. Navigate to Admin \>\> AAA \>\> Security \>\> Public Key Management \>\>
Certificate Authorities.
2. Fill in the form, including the trusted CA root certificate and CA intermediate
certificate. Click "Submit".
3. Navigate to Admin \>\> AAA \>\> Security \>\> Public Key Management \>\> Key
Rings. Fill out the form and click "Submit".
4. Navigate to Admin \>\> AAA \>\> Security \>\> Public Key Management \>\> Key
Rings. Fill out the form and click "Submit".
5. Get the CSR and send it to the CA Organization.
6. On the menu bar, navigate to Admin \>\> AAA \>\> Security \>\> Public Key
Management \>\> Key Rings.
7. Double-click the create Key Ring name and find the Request option. The content
in the Request is the CSR. Click "Submit".
8. Update the Signing Certificate on the Web. On the menu bar, navigate to Fabric
\>\> Fabric Policies \>\> Policies \>\> Pod \>\> Management Access \>\> Default.
9. In the Admin KeyRing drop-down list, choose the desired KeyRing. Click
"Submit". After clicking submit, an error occurs due to certificate reasons.
Refresh with the new certificate.

## 1.8 CACI-ND-000008 The Cisco ACI must use DOD-approved Network Time Protocol (NTP) sources that use authentication that is cryptographically based. (Manual)

Level: CAT II

Configure NTP servers.
Create an NTP policy:
1. Navigate to Fabric \>\> Quickstart, and then click "Create an NTP Policy Link".
2. Fill out the form.
o Provide a name for the policy.
o Set the State to "Enabled".
3. Click "Next" to define the NTP Sources.
4. Define at least two DOD-approved time servers. Leave all the default options and
click "OK". Refer to the note below.
5. Navigate to Fabric \>\> Fabric Policies sub menu \>\> Pods \>\> Policy Groups folder
to add the NTP Policy to the appropriate Fabric Pod Policy or group to assign to
one or more Pods in the fabric.
6. Right-click on the Policy Groups folder. Select an existing Pod Policy Group or
create a new group.
7. Select the policy for NTP created in the previous step.
8. Navigate to Fabric \>\> Fabric Policies sub menu \>\> Pods \>\> Profiles \>\> Pod
Profile \>\> default. If needed, with the default Pod Selector selected in the
navigation pane, change the Fabric Policy Group to the one created in the
previous step.
Note: DOD-approved solutions consist of a combination of a primary and secondary
time source using a combination or multiple instances of the following: a time server
designated for the appropriate DOD network (NIPRNet/SIPRNet); USNO time servers;
and/or the GPS. The secondary time source must be located in a different geographic
region than the primary time source.

## 1.9 CACI-ND-000009 The Cisco Application Policy Infrastructure Controller (APIC) must be configured to use at least two authentication servers for the purpose of authenticating users prior to granting administrative access. (Manual)

Level: CAT I

In the APIC, configure redundant RADIUS providers.
1. On the menu bar, choose Admin \>\> AAA.
2. In the Navigation pane, click "Authentication", and then click the "RADIUS" tab.
3. In the Work pane, choose Actions \>\> Create RADIUS Provider.
4. Specify the RADIUS host name (or IP address), port, protocol, and management
endpoint group.
5. In the Navigation pane, choose System \>\> System Settings \>\> APIC
Connectivity Preferences.
6. In the Work pane, select "ooband".
7. Repeat the above steps for at least one other AAA server.
Create the login domain for RADIUS:
1. In the Navigation pane, choose AAA Authentication \>\> Login Domains.
2. In the Work pane, choose Actions \>\> Create Login Domain.
3. Specify the login domain name, description, realm, and provider group as
appropriate.
Note: The above configuration is an example using the RADIUS protocol. However,
DOD sites may configure the options for LDAP, RADIUS, or TACACS+.

## 1.10 CACI-ND-000011 The Cisco ACI must be running an operating system release that is currently supported by the vendor. (Manual)

Level: CAT I

Refer to the Cisco APIC Upgrade/Downgrade Support Matrix for Cisco APIC upgrade
and downgrade paths.
Install a Cisco APIC Software Maintenance Upgrade Patch Using the GUI.
Use the following procedure to install a software maintenance upgrade (SMU) patch on
a Cisco APIC:
1. Add the firmware image that corresponds to the SMU patch to the Cisco APIC.
The patch will be listed along with any other firmware images (SMU patches and
otherwise).
2. Set up a controller firmware update. On the Version Selection screen, for the
Update Type, choose "Software Maintenance Upgrade (Install)", then choose the
SMU patch in the Select Firmware section.
Installing a Switch Software Maintenance Upgrade Patch Using the GUI:
SMU patch installation or uninstallation uses the same update group as a regular
firmware upgrade. Because one node can belong to only one update group, when an
SMU patch is applied to a specific node, remove that node from the existing group and
create a new group that is dedicated to the node so that other nodes are not impacted.
When performing a regular firmware upgrade for the entire fabric, delete the dedicated
update group used for the SMU patch installation and add the node back to one of the
original groups. If all the nodes in the existing group need the SMU patch, reuse the
same update group without creating a new update group.
1. Add the firmware image that corresponds to the SMU patch to the Cisco APIC.
The Cisco APIC lists the patch along with any other firmware images (SMU
patches and otherwise).
2. Set up a node firmware update. On the Version Selection screen, for the Update
Type, choose "Software Maintenance Upgrade (Install)", then choose the SMU
patch in the Select Firmware section. Click "Begin Download" in the Confirmation
screen to download the patch to the selected switches. The Firmware Updates
tab in the Work pane displays.
3. In the Work pane, click the upgrade group created. The Node Firmware Update
dialog displays with information for the upgrade group.
4. When the status for the switches is "Ready to Install", click "Actions".
Install and Reload: The switches reboot after the SMU patch gets installed. Choose this
action to install only one SMU patch, or if installing the final patch of multiple patches.
Install and Skip Reload: The switches do not reboot after the SMU patch gets installed.
Choose this action to install multiple SMU patches and if this patch is not the final patch.
In this case, repeat this entire procedure for each additional patch and continue to
choose Install and Skip Reload until the final patch is installed. For the final patch,
choose Install and Reload. Optionally, choose "Install and Skip Reload" and manually
reboot the switch after the patch gets installed.

## 1.11 CACI-ND-000012 The Cisco ACI must be configured to assign appropriate user roles or access levels to authenticated users. (Manual)

Level: CAT I

View the SSP to determine the required organization-defined roles and the least
privilege policies required for each role. For example, audit administrator, crypto
administrator, system administrator, etc. Assign remote users to roles based on SSP
and least privileges. Carefully assign capabilities to each role based on SSP role
assignments. Remote authentication server is required, but roles can be created,
deleted, or associated access privileges to nodes and resources update in the APIC. To
create a new role with reduced permissions, do the following:
To create or modify roles:
1. From the GUI, navigate to Admin \>\> AAA \>\> Security Management \>\> Roles.
2. Create custom roles with appropriate privileges (e.g., read-write access to
specific objects).
3. Associate users with these roles, allowing them to perform specific tasks within
the ACI fabric.
Note: This procedure may use preconfigured rules and privileges. Security Domains,
Rules, and Custom Roles may also be used depending on the desired architecture and
complexity of the implementation. Refer to the vendor documentation to create custom
rules, privileges combinations, Rules, and Security domains. These roles are assigned
to the remote users in the external authentication server.

## 1.12 CACI-ND-000014 The Cisco ACI must be configured with only one local account to be used as the account of last resort in the event the authentication server is unavailable. (Manual)

Level: CAT II

Remove accounts that are not the account of last resort:
1. In the GUI menu bar, navigate to Admin \>\> AAA.
2. In the navigation pane, click "Users".
3. In the Work pane, click "View the Local Users" tab.
4. Select any unauthorized user accounts that are not the account of last resort and
deactivate the user account by using the Account Status control.

## 1.13 CACI-ND-000016 The Cisco ACI must be configured to send log data to a central log server for log retention and forwarding alerts to the administrators and the information system security officer (ISSO). (Manual)

Level: CAT I

Configure the Cisco switch to send log records to a syslog servers.
1: Create a logging server group.

```text
logging server-group <group_name>
server <server_ip> port <port_number> severity <severity_level>
```

2: Configure monitoring sources. Define which types of events (audit, event, fault,
session) to log to the remote servers. Associate the monitoring
source with the server group.

```text
syslog monitoring source <source_name>
syslog monitoring source <source_name> destination <logging_server_group_name>
```

Example configuration:

```text
apic1(config)# logging server-group SYSLOG_SERVER_GROUP
apic1(config)# server 10.0.0.10 port 514 severity informational
apic1(config)# server 10.0.0.20 port 514 severity informational
apic1(config)# syslog monitoring source MyEventSource
apic1(config)# syslog monitoring source MyEventSource destination SYSLOG_SERVER_GROUP
```

## 1.14 CACI-ND-000017 The Cisco ACI must be configured to alert organization-defined personnel or roles upon detection of unauthorized access, modification, or deletion of audit information. (Manual)

Level: CAT II

Configure event notifications based on audit log entries and associate those
notifications with specific user roles or groups within the organization through the AAA
configuration.
Preferred method (required):
1. Configure the APIC to forward audit log events to a centralized Syslog such as a
SIEM platform. (SRG-APP-000515-NDM-000325)
2. Configure the SIEM's capabilities to aggregate, analyze, and correlate audit
events with other system logs for advanced threat detection and incident
response.
Note: Although the ACI can perform this function, it leverages the Call Home feature,
which must be set to disabled by another STIG requirement.

## 1.15 CACI-ND-000018 The Cisco ACI must audit the enforcement actions used to restrict access associated with changes to the device. (Manual)

Level: CAT II

Configure the ACI Fabric to send messages to redundant external syslog servers.
Create Syslog Remote Location:
1. Navigate to Admin \>\> External Data Collectors \>\> Monitoring Destinations \>\>
Syslog.
2. From the Actions Menu, select "Create Syslog Monitoring Destination Group".
3. Provide a name for the Syslog Group (e.g., syslog servers).
4. Leave all other options as default and click "Next".
5. Under Create Remote Destinations, click the "+" icon.
6. a. Enter hostname or IP address.
7. b. Set the Severity level to "Information".
8. c. Set the Management EPG as default (Out-of-band).
9. d. Click "OK".
10. If necessary, add additional Remove Destinations.
11. Click "Finish".
Create Fabric Level Syslog Source:
The fabric Syslog policy will export alerts for monitoring details including physical ports,
switch components (fans, memory, PSUs, etc.), and linecards.
1. Navigate to Fabric \>\> Fabric Policies submenu \>\> Policies \>\> Monitoring \>\>
Common Policy \>\> Callhome/Smart Callhome/SNMP/Syslog/TACACs.
2. From the Actions Menu, select "Create Syslog Source".
3. a. Provide a name for the source (e.g., fabric_common_syslog).
4. b. Set the Severity level to "Information".
5. c. Check all Log types.
6. d. Set the Dest Group to the Syslog Destination Group previously created.
7. e. Click "Submit".
Creating Access Level Syslog Policy:
The Access Syslog policy will export alerts for monitoring details including VLAN Pools,
Domains, Interface Policy Groups, and Interface & Switch Selectors Policies.
1. Navigate to Fabric \>\> Access Policies submenu \>\> Policies \>\> Monitoring \>\>
default \>\> Callhome/Smart Callhome/SNMP/Syslog/TACACs.
2. In the Work pane, set the Source Type to "Syslog".
3. Click the "+" icon to add a Syslog Source.
4. a. Provide a name for the source (e.g., access_default_syslog).
5. b. Set severity level to "Information" unless desired to increase logging details.
6. c. Check any additional Log types such as Audit Logs (optional).
7. d. Set the Dest Group to the Syslog Destination Group previously created.
8. e. Click "Submit".
Creating Tenant Level Syslog Policies:
Tenant-level logging includes all tenant-related policies, including Application Profiles,
EPGs, Bridge domains, VRFs, external networking, etc. To simplify the syslog
configuration across multiple tenants, leverage Common Tenant syslog configuration
and share that across other tenants. This would provide a consistent level of logging for
all tenants. Alternately, the site may create the respective Syslog policy within each
tenant. The following configures a single consistent syslog policy using the Common
Tenant:
1. Navigate to Tenants \>\> common \>\> Policies \>\> Mentoring \>\> default \>\>
Callhome/Smart Callhome/SNMP/Syslog/TACACs.
2. In the Work pane, set the Source Type to "Syslog".
3. Click the "+" icon to add a Syslog Source.
4. a. Provide a name for the source (e.g., tenant_default_syslog).
5. b. Set the severity level as "Information".
6. c. Check all log types.
7. d. Set the Dest Group to the Syslog Destination Group previously created.
8. e. Click "Submit".
9. Navigate to Tenants \>\> Your_Tenant \>\> Policy tab.
10. Set the Monitoring Policy drop-down box to be the default policy from the
common tenant.

## 1.16 CACI-ND-000020 The Cisco ACI must allocate audit record storage capacity in accordance with organization-defined audit record storage requirements. (Manual)

Level: CAT II

Configuring the ACI Fabric to send messages to redundant external syslog servers.
Create Syslog Remote Location:
1. Navigate to Admin \>\> External Data Collectors \>\> Monitoring Destinations \>\>
Syslog.
2. From the Actions Menu, select "Create Syslog Monitoring Destination Group".
3. Provide a name for the Syslog Group (e.g., syslog servers).
4. Leave all other options default and click "Next".
5. Under Create Remote Destinations, click the "+" icon.
6. a. Enter hostname or IP address.
7. b. Set the Severity level to "Information".
8. c. Set the Management EPG as default (Out-of-band).
9. d. Click "OK".
10. If necessary, add additional Remove Destinations.
11. Click "Finish".
Create Fabric Level Syslog Source:
The fabric Syslog policy will export alerts for monitoring details including physical ports,
switch components (fans, memory, PSUs, etc.) and linecards.
1. Navigate to Fabric \>\> Fabric Policies submenu \>\> Policies \>\> Monitoring \>\>
Common Policy \>\> Callhome/Smart Callhome/SNMP/Syslog/TACACs.
2. From the Actions Menu, select "Create Syslog Source".
3. a. Provide a name for the source (e.g., fabric_common_syslog).
4. b. Set the Severity level to "Information".
5. c. Check all Log types.
6. d. Set the Dest Group to the Syslog Destination Group previously created.
7. e. Click "Submit".
Creating Access Level Syslog Policy:
The Access Syslog policy will export alerts for monitoring details including VLAN Pools,
Domains, Interface Policy Groups, and Interface & Switch Selectors Policies.
1. Navigate to Fabric \>\> Access Policies submenu \>\> Policies \>\> Monitoring \>\>
default \>\> Callhome/Smart Callhome/SNMP/Syslog/TACACs.
2. In the Work pane, set the Source Type to "Syslog".
3. Click the "+" icon to add a Syslog Source.
4. a. Provide a name for the source (e.g., access_default_syslog).
5. b. Set severity level to "Information" unless desired to increase logging details.
6. c. Check any additional Log types such as Audit Logs (optional).
7. d. Set the Dest Group to the Syslog Destination Group previously created.
8. e. Click "Submit".
Creating Tenant Level Syslog Policies:
Tenant-level logging includes all tenant-related policies, including Application Profiles,
EPGs, Bridge domains, VRFs, external networking, etc. To simplify the syslog
configuration across multiple tenants, leverage Common Tenant syslog configuration
and share that across other tenants. This would provide a consistent level of logging for
all tenants. Alternately, the site may create the respective Syslog policy within each
tenant. The following configures a single consistent syslog policy using the Common
Tenant.
1. Navigate to Tenants \>\> common \>\> Policies \>\> Mentoring \>\> default \>\>
Callhome/Smart Callhome/SNMP/Syslog/TACACs.
2. In the Work pane, set the Source Type to "Syslog".
3. Click the "+" icon to add a Syslog Source.
4. a. Provide a name for the source (e.g., tenant_default_syslog).
5. b. Set the severity level as "Information".
6. c. Check all log types.
7. d. Set the Dest Group to the Syslog Destination Group previously created.
8. e. Click "Submit".
9. Navigate to Tenants \>\> Your_Tenant \>\> Policy tab.
10. Set the Monitoring Policy drop-down box to be the default policy from the
common tenant.

## 1.17 CACI-ND-000021 The Cisco ACI must implement replay-resistant authentication mechanisms for network access to privileged accounts. (Manual)

Level: CAT II

Configure the default fabric TLS Protocol:
1. On the menu bar, choose Fabric \>\> Fabric Policies.
2. In the Navigation pane, choose Policies \>\> Pod \>\> Management Access \>\>
default.
3. In the Work pane, find the HTTPS section.
4. For SSL Protocols, check the boxes for TLS 1.2 or higher. Uncheck or leave
unchecked for any other SSL or TLS version.

## 1.18 CACI-ND-000024 The Cisco ACI must automatically audit account creation. (Manual)

Level: CAT II

To change the logging level to 6:
1. Select a service from the "Services" field in the "Changing Logging Level"
window.
2. Choose the new logging level for the service from the "Logging Level" field.
3. Click "Apply".

## 1.19 CACI-ND-000029 The Cisco ACI must generate log records for a locally developed list of auditable events. (Manual)

Level: CAT II

Configure locally required events for auditing in compliance with the SSP:
1. Navigate to the "Contracts" section within the tenant.
2. Within the filter directives, verify the "Log" is enabled for permit or deny actions
on that filter.

## 1.20 CACI-ND-000043 The Cisco ACI must be configured to allow user selection of long passwords and passphrases, including spaces and all printable characters, for password-based authentication. (Manual)

Level: CAT II

1. Navigate to Admin \>\> AAA \>\> Security.
2. Click the "Management Settings" tab.
3. In the Properties Section, ensure "Password Strength Check" is checked.

## 1.21 CACI-ND-000045 The Cisco ACI must enforce a minimum 15-character password length. (Manual)

Level: CAT II

1. Navigate to Admin \>\> AAA \>\> Security.
2. Click the "Management Settings" tab.
3. In the Properties section, ensure "Password Strength Check'" is checked.
4. In the dialog box that opens, ensure "Password Minimum Length" is set to "15".

## 1.22 CACI-ND-000054 Cisco ACI SSH sessions must be terminated after five minutes of inactivity. (Manual)

Level: CAT I

Set the GUI idle timeout which affects SSH on both APIC and Switches:
1. Navigate to Admin \>\> AAA \>\> Security \>\> Management Settings.
2. In the Properties section, ensure "Web Token Timeout (s)" is set to 300 or less.

## 1.23 CACI-ND-000051 The Cisco ACI must use FIPS 140-2/140-3 approved algorithms for authentication to a cryptographic module. (Manual)

Level: CAT I

When FIPS is enabled, it is applied across the Cisco Application Policy Infrastructure
Controller (APIC).
1. On the menu bar, select System \>\> System Settings.
2. In the Navigation pane, select "Fabric Security".
3. In the Work pane, in the Properties area, select the desired FIPS mode.
4. Reboot to complete the configuration.

## 1.24 CACI-ND-000056 The Cisco ACI must be configured to synchronize system clocks within and between systems or system components. (Manual)

Level: CAT II

Create an NTP policy:
1. Navigate to Fabric \>\> Quickstart and click "Create an NTP Policy Link".
2. Fill out the form.
o Provide a name for the policy.
o Set the State to "Enabled".
3. Click "Next" to define the NTP Sources.
4. Define at least two DOD-approved time servers. Leave all the default options and
click "OK". Refer to note below.
5. Navigate to Fabric \>\> Fabric Policies submenu \>\> Pods \>\> Policy Groups folder
to add the NTP Policy to the appropriate Fabric Pod Policy or group to assign to
one or more Pods in the fabric.
6. Right-click on the Policy Groups folder. Select an existing Pod Policy Group or
create a new group.
7. Select the policy for NTP created in the previous step.
8. Navigate to Fabric \>\> Fabric Policies submenu \>\> Pods \>\> Profiles \>\> Pod
Profile \>\> default. If needed, with the default Pod Selector selected in the
navigation pane, change the Fabric Policy Group to the one created in the
previous step.
Note: DOD-approved solutions consist of a combination of a primary and secondary
time source using a combination or multiple instances of the following: a time server
designated for the appropriate DOD network (NIPRNet/SIPRNet), USNO time servers,
and/or GPS. The secondary time source must be located in a different geographic
region than the primary time source.

## 1.25 CACI-ND-000057 The Cisco ACI must be configured to disable the auxiliary USB port. (Manual)

Level: CAT II

Disable the USB port on all switches within the Cisco ACI fabric:
1. Navigate to Fabric \>\> Access Policies \>\> Policies \>\> Switch \>\> USB
Configuration \>\> default.
2. Check the "Disable USB Port" box; this will disable the USB port on all switches
within the Cisco ACI fabric.

## 1.26 CACI-ND-000060 The Cisco ACI must limit the number of concurrent sessions to one for each administrator account. (Manual)

Level: CAT II

In the APIC, configure redundant RADIUS providers:
1. On the menu bar, choose Admin \>\> AAA.
2. In the Navigation pane, click "Authentication" and then click the "RADIUS" tab.
3. In the Work pane, choose Actions \>\> Create RADIUS Provider.
4. Specify the RADIUS host name (or IP address), port, protocol, and management
endpoint group.
5. In the Navigation pane, choose System \>\> System Settings \>\> APIC
Connectivity Preferences. In the Work pane, select "ooband".
6. Repeat the above steps for at least one other AAA server.
Create the login domain for RADIUS:
1. In the Navigation pane, choose AAA Authentication \>\> Login Domains.
2. In the Work pane, choose Actions \>\> Create Login Domain.
3. Specify the login domain name, description, realm, and provider group as
appropriate.
Note: The above configuration is an example using the RADIUS protocol. However,
DOD sites may configure the options for LDAP, RADIUS, or TACACS+.
