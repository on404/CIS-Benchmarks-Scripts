# Remediation steps - CIS Forescout Network Access Control STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 FORE-NC-000010 Forescout must enforce approved access by employing admissions assessment filters that include, at a minimum, device attributes such as type, IP address, resource group, and/or mission conditions as defined in Forescout System Security Plan (SSP). This is required for compliance with C2C Step 4. (Manual)

Level: CAT I

Use the Forescout Administrator UI to configure the endpoint compliance assessment
policies per the SSP. Example only:
1. Log on to Forescout UI.
2. From the Policy tab, select the top most policy.
3. Select Add \>\> Classification \>\> Primary Classification, and then click "Next".
4. Give the policy a name, then click "Next".
5. If applicable, select the IP Address Range the policy will apply to, click "Ok", and
then click "Next".
6. Select "Finish, then click "Apply".

## 1.2 FORE-NC-000020 Endpoint policy assessment must proceed after the endpoint attempting access has been identified using an approved identification method such as IP address. This is required for compliance with C2C Step 2. (Manual)

Level: CAT I

Use the Forescout Administrator UI to configure the endpoint compliance assessment
policies per the SSP.
1. From the console on the Enterprise Manager console, select the Policy tab.
2. In accordance with the SSP, ensure that the endpoint compliance assessment
policies have been configured and are functioning properly.

## 1.3 FORE-NC-000030 For endpoints that require automated remediation, Forescout must be configured to logically separate endpoints from the trusted network traffic during remediation. This is required for compliance with C2C Step 4. (Manual)

Level: CAT I

Use the Forescout Administrator UI to configure a policy, per the SSP, that isolates
endpoints requiring automated remediation from other endpoints on the trusted network.
The following is an example only.
1. From the Policy tab, select the top most policy.
2. Select Add \>\> Classification \>\> Primary Classification, and then click Next.
3. Give the policy a name, then click Next.
4. Select the IP Address Range the policy will apply to, click "OK," and then click
"Next".
5. Select "Finish", and then click "Apply".
This collects a series of attributes for each endpoint that can then be used in a policy as
the unique identifier. However, by default the IP address is used, for example in the log
records.

## 1.4 FORE-NC-000040 If a device requesting access fails Forescout policy assessment, Forescout must communicate with other components and the switch to either terminate the session or isolate the device from the trusted network for remediation. This is required for compliance with C2C Step 3. (Manual)

Level: CAT I

Use the Forescout Administrator UI to configure policies according to the SSP to filter
assessed devices based on risk. Ensure the policies remediate or segment the at-risk
devices according to the SSP.
1. In the Forescout UI, go to the Policy Tab \>\> Compliance or Control Policies.
2. Select a policy, then click “Edit”.
3. Configure the Compliance Policies to include any of the following actions:
o Terminate the connection and place the device on a denylist to prevent
future connection attempts until action is taken to remove the device from
the denylist.
o Redirect traffic from the remote endpoint to the automated remediation
subnet for connection to the remediation server or segment the endpoint
to a remediation VLAN. Use of ACLs or a VLAN solution is acceptable.
o Allow the device access to limited network services such as public web
servers in the protected DMZ (must be approved by the AO).
o Allow the device and user full entry into the protected networks, but flag it
for future remediation. With this option, an automated reminder must be
used to inform the user of the remediation status.

## 1.5 FORE-NC-000050 Forescout must be configured to notify the user before proceeding with remediation of the user's endpoint device when automated remediation is used. This is required for compliance with C2C Step 3. (Manual)

Level: CAT II

Log on to the Forescout UI.
1. Select the "Policy" tab.
2. Select a compliance policy, then click "Edit".
3. In the Sub-Rules section, select a policy and click "Edit".
4. From the Actions section, click Add \>\> Notify \>\> and select a notification method.

## 1.6 FORE-NC-000060 Forescout must be configured so that all client machines are assessed by Forescout with exceptions that are allowed to bypass Forescout based on account or account type, as approved by the information system security manager (ISSM) and documented in the System Security Plan (SSP). This is required for compliance with C2C Step 1. (Manual)

Level: CAT I

Use the Forescout Administrator UI to configure an exception group that is defined in
the SSP and ensure policy is applied to the group that allows NAC bypass.
Create a group based on the exemptions in the SSP.
1. In the filters pane under Groups, right-click the group editor. Pick or create an
exemption group.
2. Add a name and then add the scope based on IP range or Subnet, or based on
MAC Address.
3. Click "OK" and then click "OK" again. Click "Yes" for "Are you sure?".
Create a policy that uses the exemption group.
1. In the Views pane, click "Authentication & Authorization".
2. Select an existing policy and edit the Scope to add the Exemptions Group.
3. In Exceptions type, select "Group".
4. In the Policy screen, select the exceptions group created in the prior step, click
"OK" several times, and then click "Apply".

## 1.7 FORE-NC-000090 When devices fail the policy assessment, Forescout must create a record with sufficient detail suitable for forwarding to a remediation server for automated remediation or sending to the user for manual remediation. This is required for compliance with C2C Step 3. (Manual)

Level: CAT II

Log on to the Forescout UI.
1. Within the Policy tab, locate the Compliance policies.
2. Within the policy Sub-Rule, ensure all policies that indicate remediation have
been configured to notify the user and/or network administrator of required
action.

## 1.8 FORE-NC-000100 Forescout must place client machines on a blacklist or terminate network communications on devices when critical security issues are found that put the network at risk. This is required for compliance with C2C Step 4. (Manual)

Level: CAT I

Use the Forescout Administrator UI to configure compliance policies to ensure any
device with critical security issues is added to a blacklist, had its network
communication blocked, or isolated from trusted network traffic for remediation.
1. From the Policy tab, identify a Compliance policy.
2. Within the Compliance policy, under Sub-Rule for a device with critical security
issues, ensure that an action that Adds Device to Blacklist and/or Disables
Device is enabled.
If Forescout does not place client machines on a blacklist or terminate network
communications on devices when critical security issues are found that put the network
at risk, this is a finding.

## 1.9 FORE-NC-000110 Forescout must be configured so client machines do not communicate with other network devices in the DMZ or subnet except as needed to perform an access client assessment or to identify themselves. This is required for compliance with C2C Step 2. (Manual)

Level: CAT II

Configure ForeScout so devices being assessed for compliance do not communicate
with other devices in the DMZ or other network segments. There are different
approaches; however, this typically involves isolating noncompliant devices into a
quarantine or assessment zone until they meet compliance requirements.
The following are examples.
Create a Quarantine VLAN:
1. Set up a dedicated VLAN (e.g., "Quarantine_VLAN") for devices under
assessment.
2. This VLAN should have restricted access, blocking communication to other
devices or production network segments.
3. Allow traffic only to specific remediation servers (e.g., patch servers, ForeScout
appliance for assessment).
4. Configure the switches to support dynamic VLAN assignment via CounterACT.
5. Enforce Network Isolation using a VLAN:
• Select the "Quarantine_VLAN".
• CounterACT will instruct the switch (via SNMP or CLI) to move the device to this
VLAN upon detection.
Or
ACL Enforcement Method:
1. If VLANs are not feasible, use the Apply ACL action.
2. Configure an ACL on the switches or routers to block all traffic from the device’s
IP or MAC to other network devices, allowing only traffic to remediation servers
(e.g., IP of patch server, DNS, or CounterACT appliance).
3. Example ACL (syntax depends on the switch/router):

```text
deny ip <device_IP> 0.0.0.0 <network_range> <network_mask>
permit ip <device_IP> 0.0.0.0 <remediation_server_IP> 0.0.0.0
permit ip <device_IP> 0.0.0.0 <forescout_IP> 0.0.0.0
deny ip any any
```

Or
Virtual Firewall Method:
1. Use CounterACT’s Virtual Firewall action to block all traffic from the device
except to specific IPs/ports (e.g., remediation servers, CounterACT).
2. Configure rules in the action settings to allow only necessary outbound traffic.

## 1.10 FORE-NC-000120 Forescout must enforce the revocation of endpoint access authorizations when devices are removed from an authorization group. This is required for compliance with C2C Step 4. (Manual)

Level: CAT II

Use the Forescout Administrator UI to configure the authorization policy to take a
control action on any devices that have not met authorization requirement or are no
longer authorized.
1. Log on to the Forescout UI.
2. From the Policy tab, check that the authorization policy has a Block Action
enabled on any devices that have not met or are removed from the authorized
group.

## 1.11 FORE-NC-000130 Forescout must enforce the revocation of endpoint access authorizations at the next compliance assessment interval based on changes to the compliance assessment security policy. This is required for compliance with C2C Step 4. (Manual)

Level: CAT II

Use the Forescout Administrator UI to configure the authorization policy to configured to
perform a control action on any devices that have not met authorization requirement or
are no longer authorized.
1. Log on to the Forescout UI.
2. From the Policy tab, check that the authorization policy has a Block Action
enabled on any devices that have not met or are removed from the authorized
group.

## 1.12 FORE-NC-000140 Forescout must deny or restrict access for endpoints that fail critical endpoint security checks. This is required for compliance with C2C Step 4. (Manual)

Level: CAT II

Use the Forescout Administrator UI to configure any pre-connect policies to ensure
endpoints that fail the baseline security configuration requirements are set to either
restrict access or isolate the endpoint.
1. Log on to the Forescout UI.
2. From the Policy tab, check any Pre-Connect policies to ensure devices that fail
the baseline security configuration requirements are set to either restrict access
to production network, are granted access to only remediation network, or are
granted to a limited access network.

## 1.13 FORE-NC-000160 Forescout must off-load log records onto a different system. This is required for compliance with C2C Step 1. (Manual)

Level: CAT II

Configure Syslog server with TCP, as well as configure Syslog to alert if the
communication between the Syslog server and the Forescout appliance loses
connectivity.
1. Go to Tools \>\> Options \>\> Syslog.
2. Click "Add/Edit".
3. Configure the Syslog:
• Navigate to Syslog Server IP address \>\> Server Port \>\> Server Protocol set to
TCP.
• Check the Use TLS setting.
• Configure the Identity, Facility, and Severity.
4. Click "Ok".
5. Click "Apply".
Or
Configure external module (e.g., Splunk) per instructions to send appliance logs from
each Forescout appliance to the separate destination.

## 1.14 FORE-NC-000170 Forescout must generate a critical alert to be sent to the Information System Security Officer (ISSO) and Systems Administrator (SA) (at a minimum) in the event of an audit processing failure. This is required for compliance with C2C Step 1. (Manual)

Level: CAT II

Log on to the Forescout UI.
1. Locate the audit process policies as identified by the site representative.
2. Configure a policy for audit failure to include the notification of security personnel.
This could also include sending a balloon message, notification, or email as
follows.
3. a. Navigate to Options \>\> General \>\> Mail and DNS.
4. b. Configure the appropriate Operator Email and mail relay information to ensure
alerts and notifications are being sent to the appropriate people.
5. c. Additionally, ensure that any policies that need notification actions have one of
the following actions configured:
• Send Email.
• Send Email to User.
• Send Balloon Notification.
• HTTP Notification.
• Splunk: Send Update from CounterACT.

## 1.15 FORE-NC-000180 Forescout must authenticate all endpoint devices before establishing a connection and proceeding with posture assessment. This is required for compliance with C2C Step 4. (Manual)

Level: CAT II

Use the Forescout Administrator UI to configure the Appliance IP Assignments list with
all IP addresses identified within the SSP.
1. Log on to the Forescout UI.
2. Select Tools \>\> Option \>\> Appliance \>\> IP Assignment.
3. Configure IP addresses associated with the SSP and label within the IP
Assignments list, and then select "Apply".

## 1.16 FORE-NC-000190 Forescout must be configured to apply dynamic ACLs that restrict the use of ports when non-entity endpoints are connected using MAC Authentication Bypass (MAB). This is required for compliance with C2C Step 4. (Manual)

Level: CAT II

Use the Forescout Administrator UI to configure the policy which identifies nonentity
endpoints to complete a control action when a device is added to the MAR.
1. Log on to Forescout UI.
2. In the Policy tab, locate the Authentication and Authorization policy set.
3. Select a policy that identifies nonentity endpoints. Highlight the policy, then select
"Edit".
4. From the Sub-Rules section, ensure that when a device is added to the MAR, the
policy also applies one of the following actions:
5. -Access Port ACL.
6. -Endpoint Address ACL.
7. -WLAN Role.
8. -VLAN Change.

## 1.17 FORE-NC-000210 Forescout must reveal error messages only to the Information System Security Officer (ISSO), Information System Security Manager (ISSM), and System Administrator (SA). This is required for compliance with C2C Step 1. (Manual)

Level: CAT II

Use the Forescout Administrator UI to configure the individuals authorized by the SSP
to receive error messages.
1. Log on to the Forescout UI.
2. Within the highlighted policy, under the Actions section, select "Add" or "Edit".
3. Find the Notify section and select from any one of the below options for notifying
authorized (IAW SSP) personnel:
• HTTP Notification
• Send Email
• Send Notification

## 1.18 FORE-NC-000230 Forescout must configure TCP for the syslog protocol to allow for detection by the central event server if communications is lost. This is required for compliance with C2C Step 1. (Manual)

Level: CAT II

Configure Syslog server with TCP, as well as configure Syslog to alert if the
communication between the Syslog server and the Forescout appliance loses
connectivity.
1. Go to Tools \>\> Options \>\> Syslog.
2. Click Add/Edit.
3. Configure the Syslog:
• Syslog Server IP address
• Server Port
• Server Protocol set to TCP
• Check the Use TLS setting
• Configure the Identity, Facility, and Severity.
4. Click "OK".
5. Click "Apply".

## 1.19 FORE-NC-000240 Forescout switch module must only allow a maximum of one registered MAC address per access port. This is required for compliance with C2C Step 4. (Manual)

Level: CAT II

Forescout has the ability to configure the amount of maximum connected endpoints per
port. Allowing only one MAC address per port will break VOIP. Function is handled by
the switch.
1. Log on to the Forescout UI.
2. Go to Tools \>\> Options \>\> Switch \>\> Permissions \>\> Advanced.
3. Set the Maximum connected endpoints per port to one.

## 1.20 FORE-NC-000260 For TLS connections, Forescout must automatically terminate the session when a client certificate is requested and the client does not have a suitable certificate. This is required for compliance with C2C Step 1. (Manual)

Level: CAT II

Use the Forescout Administrator UI to configure the certificate options to require the Re-
verify TLS Sessions is set to every 1 day, or in accordance with the SSP.
1. Log on to the Forescout UI.
2. Select Tools \>\> Options \>\> Certificates.
3. Check that in the Ongoing TLS Sessions section, view the Re-verify TLS
Sessions.
4. Change the Re-verify TLS Sessions to Every 1 Day or in accordance with the
site's SSP, then click "Apply".
5. Next, select the HPS Inspection Engine \>\> SecureConnector.
6. In the Client-Server Connection, ensure the Minimum Supported TLS Version is
set to TLS version 1.2.

## 1.21 FORE-NC-000270 Forescout must use TLS 1.2, at a minimum, to protect the confidentiality of information passed between the endpoint agent and Forescout for the purposes of client posture assessment. This is required for compliance with C2C Step 1. (Manual)

Level: CAT II

Configure the SecureConnector to ensure the minimum supported TLS version is set to
TLS 1.2.
Log on to the Forescout UI.
1. Select Tools \>\> Options \>\> Certificates.
2. Check the Ongoing TLS Sessions section, view the Re-verify TLS Sessions.
3. Change the Re-verify TLS Sessions to Every 1 Day or in accordance with the
site's SSP, then click "Apply".
4. Next, select the HPS Inspection Engine \>\> SecureConnector.
5. In the Client-Server Connection, ensure the Minimum Supported TLS Version is
set to TLS version 1.2.

## 1.22 FORE-NC-000290 Communications between Forescout endpoint agent and the switch must transmit access authorization information via a protected path using a cryptographic mechanism. This is required for compliance with C2C Step 1. (Manual)

Level: CAT II

Log on to the Forescout UI.
1. Select Tools \>\> Option \>\> HPS Inspection Engine \>\> SecureConnector.
2. In the Client-Server Connection, check the Minimum Supported TLS Version is
set to TLS version 1.2.

## 1.23 FORE-NC-000440 Forescout must perform continuous detection and tracking of endpoint devices attached to the network. This is required for compliance with C2C Step 1. (Manual)

Level: CAT II

Log on to the Forescout UI.
1. Go to Tools \>\> Options \>\> Appliance \>\> IP Assignment.
2. Enter all IP addresses to be managed in the IP Assignment to enable the
continuous monitoring capabilities of Forescout.

## 1.24 FORE-NC-000450 Forescout must deny network connection for endpoints that cannot be authenticated using an approved method. This is required for compliance with C2C Step 4. (Manual)

Level: CAT II

Use the Forescout Administrator UI to configure a policy to deny network access using
a control action for any endpoints that cannot be authenticated using an approved
method as defined in the SSP.
1. Log on to Forescout UI.
2. From the Policy tab, select the Authentication and Authorization policy.
3. Find the 802.1x Authorization policy and click Edit.
4. From the Sub-Rules section, check that all of the options for authentication are
selected including the following:
5. -Machine Authenticated
6. -User+Machine Authenticated
7. -User+Managed Machine
8. -User+NotMachine Authenticated
If these are all configured, check that the final step is not authorized by one of the
previous steps, and block traffic in accordance with the SSP by selecting "Add\>".
1. Give the policy a name like "Deny Access".
2. In the Condition box, click "Add" and select "802.1x RADIUS Authentication
State".
3. Check the box labeled "RADIUS-Rejected", and then click "OK".
4. In the Actions box, click "Add" and select a block action in accordance with the
SSP.

## 1.25 FORE-NC-000460 Forescout must use a bidirectional authentication mechanism configured with a FIPS-validated Advanced Encryption Standard (AES) cipher block algorithm to authenticate with the endpoint device. This is required for compliance with C2C Step 1. (Manual)

Level: CAT II

To enable FIPS mode, log in to the CLI account a use the "fstool fips" command.
Note that use of FIPS mode is not mandatory in DoD. However, it is the primary method
for mitigation of this requirement and ensuring FIPS compliance.
Log on using the CLIAdmin credentials established upon initial configuration.
To enable FIPS mode, type "fstool fips". A prompt alerting the user that FIPS 140-2 will
be enabled will be displayed. Type "Yes" for FIPS to accept this prompt.
Note: Use of FIPS mode is not mandatory in DoD. However, it is the primary method for
mitigation of this requirement and ensuring FIPS compliance.

## 1.26 FORE-NC-000470 When connecting with endpoints, Forescout must be configured to use FIPS 140-2/3 validated algorithms for encryption processes and communications. This is required for compliance with C2C Step 1. (Manual)

Level: CAT I

To enable FIPS mode log into the CLI account a use the "fstool fips" command. Use the
Forescout Administrator UI to set SecureConnector to use TLS version 1.2 or higher for
Client-Server Connections.
To configure FIPS Mode:
1. Log on using the CLIAdmin credentials established upon initial configuration.
2. To enable FIPS mode, type "fstool fips". A prompt will be generated alerting the
user FIPS 140-2 will be enabled. Type "Yes" for FIPS to accept this prompt.
To configure TLS:
1. Log on to the Forescout management tool.
2. Select Tools \>\> Option \>\> HPS Inspection Engine \>\> SecureConnector.
3. In the Client-Server Connection, set the Minimum Supported TLS Version to TLS
version 1.3.
