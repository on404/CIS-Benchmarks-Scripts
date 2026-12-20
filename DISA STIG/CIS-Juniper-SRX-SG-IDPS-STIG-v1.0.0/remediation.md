# Remediation steps - CIS Juniper SRX SG IDPS STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 JUSX-IP-000001 The Juniper Networks SRX Series Gateway IDPS must provide audit record generation capability for detecting events based on implementation of policy filters, rules, and signatures. (Manual)

Level: CAT II

A Routing Engine configuration option allows the enabling and disabling of IDP alarms.
By default, the IDP attack event triggers the current logs without raising any alarms.
When the option is set and the system is configured appropriately, the IDP logs on the
Packet Forwarding Engine will be forwarded to Routing Engine, which then parses the
IDP attack logs and raises IDP alarms as necessary.
To enable an IDP alarm, use the set security alarms potential-violation idp command.
To turn on logging, you must first turn on notification to log attacks:
set security idp idp-policy recommended rulebase-ips rule-1 then notification log-attacks
Configure Syslog (adding to the firewall stanza).
syslog {
file IDP_Log {
any any;
match RT_IDP;

## 1.2 JUSX-IP-000002 The Juniper Networks SRX Series Gateway IDPS must enforce approved authorizations by restricting or blocking the flow of harmful or suspicious communications traffic within the network as defined in the PPSM CAL and vulnerability assessments. (Manual)

Level: CAT II

Specify an active IDP policy prior to enabling IDP within a security policy. To configure
the active IDP policy, execute the following command in configuration mode:
[edit]
set security idp active-policy
Configure Security Policies for IDP inspection. Once the IDP policy is configured, IDP
must be enabled on a security policy in order for IDP inspection to be performed. IDP
inspection will only be performed on the traffic matching the security policies where IDP
is enabled.
To enable IDP on a security policy, enter the following command:
[edit]
set security policies from-zone \<FROM ZONE NAME\> to-zone \<TO ZONE NAME\>
policy \<POLICY
NAME\> then permit application-services idp

## 1.3 JUSX-IP-000003 The Juniper Networks SRX Series Gateway IDPS must restrict or block harmful or suspicious communications traffic between interconnected networks based on attribute-and content-based inspection of the source, destination, headers, and/or content of the communications traffic. (Manual)

Level: CAT II

Specify an active IDP policy prior to enabling IDP within a security policy. To configure
the active IDP policy, execute the following command in configuration mode:
[edit]
set security idp active-policy
Configure Security Policies for IDP inspection. Once the IDP policy is configured, IDP
must be enabled on a security policy in order for IDP inspection to be performed. IDP
inspection will only be performed on the traffic matching the security policies where IDP
is enabled.
To enable IDP on a security policy, enter the following command:
[edit]
set security policies from-zone \<FROM ZONE NAME\> to-zone \<TO ZONE NAME\>
policy \<POLICY NAME\> then permit application-services idp

## 1.4 JUSX-IP-000004 The Juniper Networks SRX Series Gateway IDPS must provide audit record generation with a configurable severity and escalation level capability. (Manual)

Level: CAT II

Example configuration to set the severity level on the IDP rules:
Define an attack as match criteria.
[edit security idp idp-policy base-policy rulebase-ips rule R1]
set match attacks predefined-attack-groups "TELNET-Critical"
Specify an action for the rule.
[edit security idp idp-policy base-policy rulebase-ips rule R1]
set then action drop-connection
Specify notification and logging options for the rule.
[edit security idp idp-policy base-policy rulebase-ips rule R1]
set then notification log-attacks alert
Set the severity level for the rule.
[edit security idp idp-policy base-policy rulebase-ips rule R1]
set then severity critical

## 1.5 JUSX-IP-000005 The Juniper Networks SRX Series Gateway IDPS must block outbound traffic containing known and unknown DoS attacks by ensuring that rules are applied to outbound communications traffic. (Manual)

Level: CAT II

To enable IDP services on outbound traffic on the device, first create a security policy
for the traffic flowing in one direction, then specify the action to be taken on traffic that
matches conditions specified in the policy.
[edit security policies from-zone to-zone policy idp-app-policy-1]
set match source-address any destination-address any application any
[edit security policies from-zone to-zone untrusted-zone-name\> policy ]
set then permit application-services idp

## 1.6 JUSX-IP-000006 The Juniper Networks SRX Series Gateway IDPS must block outbound traffic containing known and unknown DoS attacks by ensuring that signature-based objects are applied to outbound communications traffic. (Manual)

Level: CAT II

Specify a name for the attack. Specify common properties for the attack. Specify the
attack type and context. Specify the attack direction and the shellcode flag. Set the
protocol and its fields. Specify the protocol binding and ports. Specify the direction.
[edit]
edit security idp custom-attack sig1
set severity major
set recommended-action drop-packet
set time-binding scope source count 10
set attack-type signature context packet
set attack-type signature
set attack-type signature protocol ip ttl value 128 match equal
set attack-type signature protocol-binding tcp minimum-port 50 maximum-port 100
set attack-type signature direction any

## 1.7 JUSX-IP-000007 The Juniper Networks SRX Series Gateway IDPS must block outbound traffic containing known and unknown DoS attacks by ensuring that anomaly-based attack objects are applied to outbound communications traffic. (Manual)

Level: CAT II

Create a protocol anomaly-based attack object:
Specify a name for the attack.
[edit]
security idp custom-attack anomaly1
Specify common properties for the attack.
[edit security idp custom-attack anomaly1]
set severity info
set time-binding scope peer count 2
Specify the attack type and test condition.
[edit]
security idp custom-attack anomaly1
set attack-type anomaly test OPTIONS_UNSUPPORTED
Specify other properties for the anomaly attack.
[edit]
security idp custom-attack anomaly1
set attack-type anomaly service TCP
u set attack-type anomaly direction any
attack-type anomaly shellcode spark

## 1.8 JUSX-IP-000008 The Juniper Networks SRX Series Gateway IDPS must detect, at a minimum, mobile code that is unsigned or exhibiting unusual behavior, has not undergone a risk assessment, or is prohibited for use based on a risk assessment. (Manual)

Level: CAT II

Specify a name for the attack. Specify common properties for the attack. Specify the
attack type and context. Specify the attack direction and the shellcode flag. Set the
protocol and its fields. Specify the protocol binding and ports. Specify the direction.
[edit]
edit security idp custom-attack
set severity major
set recommended-action drop-packet
set time-binding scope source count 10
set attack-type signature context packet
set attack-type signature shellcode intel
set attack-type signature protocol ip ttl value 128 match equal
set attack-type signature protocol-binding tcp minimum-port 50 maximum-port 100
set attack-type signature direction any

## 1.9 JUSX-IP-000009 The Juniper Networks SRX Series Gateway IDPS must block any prohibited mobile code at the enclave boundary when it is detected. (Manual)

Level: CAT II

To enable IDP services to drop traffic when there is a detection event on a zone based
on the IDP policy:
Once the IDP policy is configured, IDP must be enabled on a security policy in order for
IDP inspection to be performed.
Keep in mind that IDP inspection will only be performed on the traffic matching the
security policies where IDP is enabled.
To enable IDP on a security policy, enter the following command:
set security policies from-zone \<FROM ZONE NAME\> to-zone \<TO ZONE NAME\>
policy \<POLICY
NAME\> then permit application-services idp

## 1.10 JUSX-IP-000010 The Juniper Networks SRX Series Gateway IDPS must install updates for predefined signature objects, applications signatures, IDPS policy templates, and device software when new releases are available in accordance with organizational configuration management policy and procedures. (Manual)

Level: CAT I

Since DoD does not allow the management port of security devices to be connected
directly to the Internet, the required security package must be uploaded using the
Juniper SRX offline process.
Directions are available in the document “How to perform offline IDP and Application
signature database update in SRX” on the Juniper Networks support site. DoD network
policy requires a local file repository be used to automate the update for network
devices.
Before uploading updates, the IDP administrator must verify the updates are approved
by the site's CCB procedures and are authorized for installation. Once all files have
been downloaded and approved, install the security package on SRX from root.
Request security idp security-package install source-path /var/db/idpd/sec-download

## 1.11 JUSX-IP-000011 To protect against unauthorized data mining, the Juniper Networks SRX Series Gateway IDPS must prevent code injection attacks launched against data storage objects, including, at a minimum, databases, database records, queries, and fields. (Manual)

Level: CAT II

Configure an attack group for "INJ" and "CMDEXEC" attacks in the signature database
which are recommended. Consult the Junos Security Intelligence Center IDP signatures
website for a list and details of each attack, along with recommended action upon
detection. Then add the attack group to a policy.
Specify the attack group as match criteria in an IDP policy rule. Specify a match criteria
and IDP action to block the IP packet or terminate the connection.

## 1.12 JUSX-IP-000012 To protect against unauthorized data mining, the Juniper Networks SRX Series Gateway IDPS must prevent code injection attacks launched against application objects, including, at a minimum, application URLs and application code. (Manual)

Level: CAT II

Configure an attack group for "INJ" and "CMDEXEC" attacks in the signature database
which are recommended. Consult the Junos Security Intelligence Center IDP signatures
website for a list and details of each attack, along with recommended action upon
detection. Then add the attack group to a policy.
Specify the attack group as match criteria in an IDP policy rule. Specify a match criteria
and IDP action to block the IP packet or terminate the connection.

## 1.13 JUSX-IP-000013 To protect against unauthorized data mining, the Juniper Networks SRX Series Gateway IDPS must prevent SQL injection attacks launched against data storage objects, including, at a minimum, databases, database records, and database fields. (Manual)

Level: CAT II

Configure an attack group for "SQL" attacks in the signature database which are
recommended. Consult the Junos Security Intelligence Center IDP signatures website
for a list and details of each attack, along with recommended action upon detection.
Then add the attack group to a policy.
Specify the attack group as match criteria in an IDP policy rule. Specify a match criteria
and IDP action to block the IP packet or terminate the connection.

## 1.14 JUSX-IP-000014 To protect against unauthorized data mining, the Juniper Networks SRX Series Gateway IDPS must detect code injection attacks launched against data storage objects, including, at a minimum, databases, database records, queries, and fields. (Manual)

Level: CAT II

Configure an attack group for "INJ" and "CMDEXEC" attacks in the signature database
which are recommended. Consult the Junos Security Intelligence Center IDP signatures
website for a list and details of each attack, along with recommended action upon
detection. Then add the attack group to a policy.
Specify the attack group as match criteria in an IDP policy rule.

## 1.15 JUSX-IP-000015 To protect against unauthorized data mining, the Juniper Networks SRX Series Gateway IDPS must detect code injection attacks launched against application objects, including, at a minimum, application URLs and application code. (Manual)

Level: CAT II

Configure an attack group for "INJ", "SQL", and "CMDEXEC" attacks in the signature
database which are recommended. Consult the Junos Security Intelligence Center IDP
signatures website for a list and details of each attack, along with recommended action
upon detection. Then add the attack group to a policy.
Specify the attack group as match criteria in an IDP policy rule.

## 1.16 JUSX-IP-000016 To protect against unauthorized data mining, the Juniper Networks SRX Series Gateway IDPS must detect SQL injection attacks launched against data storage objects, including, at a minimum, databases, database records, and database fields. (Manual)

Level: CAT II

Configure an attack group for "SQL" attacks in the signature database which are
recommended. Consult the Junos Security Intelligence Center IDP signatures website
for a list and details of each attack, along with recommended action upon detection.
Then add the attack group to a policy.
Specify the attack group as match criteria in an IDP policy rule.

## 1.17 JUSX-IP-000017 The Juniper Networks SRX Series Gateway IDPS must protect against or limit the effects of known and unknown types of Denial of Service (DoS) attacks by employing rate-based attack prevention behavior analysis. (Manual)

Level: CAT II

Create a protocol anomaly-based attack object:
Specify a name for the attack.
[edit]
security idp custom-attack anomaly1
Specify common properties for the attack.
[edit security idp custom-attack anomaly1]
set severity info
set time-binding scope peer count 2
Specify the attack type and test condition.
[edit]
security idp custom-attack anomaly1set attack-type anomaly test
OPTIONS_UNSUPPORTED
Specify other properties for the anomaly attack.
[edit]
security idp custom-attack anomaly1]
set attack-type anomaly service TCP
u set attack-type anomaly direction any
attack-type anomaly shellcode spark

## 1.18 JUSX-IP-000018 The Juniper Networks SRX Series Gateway IDPS must protect against or limit the effects of known and unknown types of Denial of Service (DoS) attacks by employing anomaly-based detection. (Manual)

Level: CAT II

Create a protocol anomaly-based attack object:
Specify a name for the attack.
[edit]
security idp custom-attack anomaly1
Specify common properties for the attack.
[edit security idp custom-attack anomaly1]
set severity info
set time-binding scope peer count 2
Specify the attack type and test condition.
[edit]
security idp custom-attack anomaly1set attack-type anomaly test
OPTIONS_UNSUPPORTED
Specify other properties for the anomaly attack.
[edit]
security idp custom-attack anomaly1]
set attack-type anomaly service TCP
u set attack-type anomaly direction any
attack-type anomaly shellcode spark

## 1.19 JUSX-IP-000019 The Juniper Networks SRX Series Gateway IDPS must protect against or limit the effects of known types of Denial of Service (DoS) attacks by employing signatures. (Manual)

Level: CAT II

Configure an attack group for "FLOOD" and "DOS" attacks in the signature database
which are recommended. Consult the Junos Security Intelligence Center IDP signatures
website for a list and details of each attack, along with recommended action upon
detection. Then add the attack group to a policy.
Specify the attack group as match criteria in an IDP policy rule.

## 1.20 JUSX-IP-000023 The IDPS must send an alert to, at a minimum, the ISSO and ISSM when intrusion detection events are detected that indicate a compromise or potential for compromise. (Manual)

Level: CAT II

Create a custom rule that identifies the Junos application which is prohibited on the
network.
Add the option "alert" onto the rule to send an alert when that rule is invoked. Alerts
should be sent only on critical and other site-selected items to prevent an excess of
alerts.
[edit]
set security idp idp-policy recommended rulebase-ips rule-1 then notification log-attacks
alert

## 1.21 JUSX-IP-000024 The Juniper Networks SRX Series Gateway IDPS must generate an alert to, at a minimum, the ISSO and ISSM when root-level intrusion events that provide unauthorized privileged access are detected. (Manual)

Level: CAT II

Configure an attack group for "ROOT" attacks in the signature database which are
recommended. Consult the Junos Security Intelligence Center IDP signatures website
for a list and details of each attack, along with recommended action upon detection.
Then add the attack group to a policy.
Specify the attack group as match criteria in an IDP policy rule.

## 1.22 JUSX-IP-000025 The IDPS must send an alert to, at a minimum, the ISSO and ISSM when DoS incidents are detected. (Manual)

Level: CAT II

Configure alerts for IDP attack by using the [edit security alarms potential-violation]
command.
Add the option "alert" onto the rule to send an alert when that rule is invoked. Alerts
should be sent only on critical and other site-selected items to prevent an excess of
alerts.
[edit]
set security idp idp-policy recommended rulebase-ips rule-1 then notification log-attacks
alert

## 1.23 JUSX-IP-000026 The Juniper Networks SRX Series Gateway IDPS must automatically install updates to signature definitions. (Manual)

Level: CAT II

The following example configures automatic updates of the IDP signature database:
Specify the URL to use.
[edit]
set security idp security-package url \<DoD repository\>
Create a schedule for the automatic downloads.
set security idp security-package automatic interval
set security idp security-package automatic enable
Also, recommend a local log be created to track when automated updates are
performed for troubleshooting purposes.
set system syslog file IDP_OPERATIONS any any match IDP_SCHEDULE

## 1.24 JUSX-IP-000027 The Juniper Networks SRX Series Gateway IDPS must perform real-time monitoring of files from external sources at network entry/exit points. (Manual)

Level: CAT II

Configure a dynamic custom attack group which includes attack objects for malicious
code monitoring of files. There are many ways to accomplish this; thus, the following is
only an example:
[edit]
security idp dynamic-attack-group Malicious-Activity
set category values [ SHELLCODE VIRUS WORMS SPYWARE TROJAN]

## 1.25 JUSX-IP-000028 The Juniper Networks SRX Series Gateway IDPS must drop packets or disconnect the connection when malicious code is detected. (Manual)

Level: CAT II

This requirement can be met through a custom rule within a policy or drop action option
on the zone configuration to which the policy is applied. The following is an example of
the command that can be added to the IDP policy. The policy is called Malicious-Activity
and the rule is called R1 in this example.
[edit]
set security idp idp-policy Malicious-Activity rulebase-ips rule R1 then action drop-
connection

## 1.26 JUSX-IP-000029 The Juniper Networks SRX Series Gateway IDPS must send an immediate alert to, at a minimum, the Security Control Auditor (SCA) when malicious code is detected. (Manual)

Level: CAT II

This requirement can be met using an alert. Alerts must be enabled and configured and
then added to the IDP policy rulebase command as an option. The following is an
example of the command that can be added to the IDP policy. The policy is called
Malicious-Activity and the rule is called R1 in this example.
[edit]
set security idp idp-policy Malicious-Activity rulebase-ips rule R1 then notification log-
attacks alert

## 1.27 JUSX-IP-000030 The Juniper Networks SRX Series Gateway IDPS must have only active Juniper Networks licenses. (Manual)

Level: CAT II

Update the expired licenses immediately following the procedures on the vendor
website.

## 1.28 JUSX-IP-000031 The Juniper Networks SRX Series Gateway IDPS must either forward the traffic from inbound connections to be more deeply inspected for malicious code and Layer 7 threats, or the Antivirus and Unified Threat Management (UTM) license must be installed, active, and policies and rules configured. (Manual)

Level: CAT II

Configure at least one policy for the UTM and AV policy using the commands and
options for the [edit security utm] hierarchy.
If the UTM and AV licenses are not installed, IDPS must be installed in the architecture
so that traffic is forwarded for deeper AV and UTM inspection. This can be
accomplished by using a zone stanza to direct the traffic to an interface or IP destination
address.
