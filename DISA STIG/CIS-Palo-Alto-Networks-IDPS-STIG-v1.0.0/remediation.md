# Remediation steps - CIS Palo Alto Networks IDPS STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 PANW-IP-000001 The Palo Alto Networks security platform must enable Antivirus, Anti-spyware, and Vulnerability Protection for all authorized traffic. (Manual)

Level: CAT II

Configure an Antivirus Profile, an Anti-spyware Profile, and a Vulnerability Protection
Profile in turn. Use these Profiles in the Security Policy or Policies that allows authorized
traffic.
To create an Antivirus Profile:
1. Go to Objects \>\> Security Profiles \>\> Antivirus
2. Select "Add".
3. In the "Antivirus Profile" window, complete the required fields.
4. Complete the "Name" and "Description" fields.
5. In the "Antivirus" tab, for all Decoders (SMTP, IMAP, POP3, FTP, HTTP, SMB
protocols), set the Action to "drop" or "reset-both".
6. Select "OK".
To create a Vulnerability Protection Profile:
1. Go to Objects \>\> Security Profiles \>\> Vulnerability Protection
2. Select "Add".
3. In the "Vulnerability Protection Profile" window, complete the required fields.
4. In the "Name" field, enter the name of the Vulnerability Protection Profile.
5. In the "Description" field, enter the description of the Vulnerability Protection
Profile.
6. In the "Rules" tab, select "Add".
7. In the "Vulnerability Protection Rule" window,
8. In the "Rule Name" field, enter the Rule name,
9. In the "Threat Name" field, select "any",
10. In the "Action" field, select "drop" or "reset-both".
11. In the "Host type" field, select "any",
12. Select the checkboxes above the "CVE" and "Vendor ID" boxes.
13. In the "Severity" section, select the "critical", "high", and "medium" check boxes.
14. Select "OK".
In the "Vulnerability Protection Profile" window, select the configured rule, then select
"OK".
To configure an Anti-Spyware Profile:
1. Go to Objects \>\> Security Profiles \>\> Anti-Spyware
2. Select the name of a configured Anti-Spyware Profile or select "Add" to create a
new one.
3. In the "Anti-Spyware Profile" window, complete the required fields in all tabs.
4. In the "Rules" tab, select the name of a configured Anti-Spyware Rule or select
"Add" to create a new one.
5. Complete the required fields.
6. For the Category field, select "any".
7. For the Action field, select "Drop" or "reset-both".
8. For the Severity field, select "All" or configured multiple rules, one for each
Severity.
9. Select "OK".
10. Select "OK" again.
11.
12. Go to Policies \>\> Security
13. Select an existing policy rule or select "Add" to create a new one.
14. In the "Actions" tab in the "Profile Setting" section; in the "Profile Type" field,
select "Profiles". The window will change to display the different categories of
Profiles.
15. In the "Actions" tab in the "Profile Setting" section; in the "Antivirus" field, select
the configured Antivirus Profile.
16. In the "Actions" tab in the "Profile Setting" section; in the "Anti-spyware" field,
select the configured or "Strict Anti-spyware" Profile.
17. In the "Actions" tab in the "Profile Setting" section; in the "Vulnerability
Protection" field, select the configured Vulnerability Protection Profile.
18. Commit changes by selecting "Commit" in the upper-right corner of the screen.
Select "OK" when the confirmation dialog appears.

## 1.2 PANW-IP-000007 The Palo Alto Networks security platform must produce audit records containing information to establish the source of the event, including, at a minimum, originating source address. (Manual)

Level: CAT II

Set a unique hostname.
1. Go to Device \>\> Setup \>\> Management
2. In the "General Settings" window, select the "Edit" icon (the gear symbol in the
upper-right corner of the pane).
3. In the "General Settings" window, in the "hostname" field; enter a unique
hostname.
4. Select "OK".
Configure the device to send either the ipv4-address, or ipv6-address with all log
messages.
1. Device \>\> Setup \>\> Management
2. Click the "Edit" icon in the "Logging and Reporting Settings" section.
3. Select the "Log Export and Reporting" tab.
4. Select one of the following options from the "Send Hostname" in the "Syslog"
drop-down list:
5. ipv4-address —Uses the IPv4 address of the interface used to send logs on the
device. By default, this is the management interface of the device.
6. ipv6-address —Uses the IPv6 address of the interface used to send logs on the
device. By default, this is the management interface of the device.
7. Note that the addresses must be consistent with the IP address used by the
management interface.
8. Select "OK".
9. Commit changes by selecting "Commit" in the upper-right corner of the screen.
Select "OK" when the confirmation dialog appears.

## 1.3 PANW-IP-000008 The Palo Alto Networks security platform must capture traffic of detected/dropped malicious code. (Manual)

Level: CAT II

This procedure will only capture the first packet. See the vendor documentation for
further information.
1. Go to Objects \>\> Security Profiles \>\> Antivirus
2. Select the name of a configured Antivirus Profile or select "Add" to create a new
one.
3. In the "Antivirus Profile" window, complete the required fields.
4. In the "Antivirus" tab, select the "Packet Capture" check box.
5. Select "OK".
Configure an Anti-Spyware Profile to capture detected malicious traffic.
1. Go to Objects \>\> Security Profiles \>\> Anti-Spyware
2. Select the name of a configured Anti-Spyware Profile or select "Add" to create a
new one.
3. In the "Anti-Spyware Profile" window, complete the required fields in all tabs.
4. In the "Rules" tab, select the name of a configured Anti-Spyware Rule or select
"Add" to create a new one.
5. In the "Anti-Spyware Rule" window, in the "Packet Capture" field, select
"extended-capture".
6. Select "OK".
7. Select "OK" again.
Configure a Vulnerability Protection Profile to capture detected malicious traffic.
1. Go to Objects \>\> Security Profiles \>\> Vulnerability Protection
2. Select the name of a configured Vulnerability Protection Profile or select "Add" to
create a new one.
3. In the "Vulnerability Protection Profile" window, complete the required fields.
4. In the "Rules" tab, select the name of a configured Vulnerability Protection Rule
or select "Add" to create a new one.
5. In the "Vulnerability Protection Rule" window, in the "Packet Capture" field, select
"extended-capture".
6. Select "OK".
7. Select "OK" again.
Use the Antivirus Profile, Anti-Spyware Profile, and Vulnerability Protection Profile in a
Security Policy.
1. Go to Policies \>\> Security
2. Select an existing policy rule or select "Add" to create a new one.
3. In the "Actions tab in the Profile Setting section:
4. In the "Profile Type" field, select "Profiles". The window will change to display the
different categories of Profiles.
5. In the "Antivirus" field, select the configured Antivirus Profile.
6. In the "Anti-Spyware" field, select the configured Anti-Spyware Profile.
7. In the "Vulnerability Protection" field, select the configured Vulnerability
Protection Profile.
8. Select "OK".
9. Commit changes by selecting "Commit" in the upper-right corner of the screen.
Select "OK" when the confirmation dialog appears.

## 1.4 PANW-IP-000010 In the event of a logging failure caused by the lack of audit record storage capacity, the Palo Alto Networks security platform must continue generating and storing audit records if possible, overwriting the oldest audit records in a first-in-first-out manner. (Manual)

Level: CAT II

Note: Overwriting the oldest audit records in a first-in-first-out manner is the default
setting of the Palo Alto Networks security platform.
1. Go to Device \>\> Setup
2. In the "Logging and Reporting Settings" pane, select the "Edit" icon in the upper-
right corner.
3. In the "Logging and Reporting Settings" window, in the "Log Export and
Reporting" tab, deselect (uncheck) the "Stop Traffic when LogDb Full" checkbox.
If it is already not selected, do not change it.
4. Switch back to the "Log Storage" tab.
5. Select "OK".
If no changes were made, it is not necessary or possible to commit a change. If a
change was made, commit changes by selecting "Commit" in the upper-right corner of
the screen. Select "OK" when the confirmation dialog appears.

## 1.5 PANW-IP-000018 The Palo Alto Networks security platform must have a denial-of-service (DoS) Protection Profile for outbound traffic applied to a policy for traffic originating from the internal zone going to the external zone. (Manual)

Level: CAT II

1. Go to Objects \>\> Security Profiles \>\> DoS Protection.
2. Select "Add" to create a new profile.
3. In the "DoS Protection Profile" window, complete the required fields.
4. For the Type, select "Classified".
5. In the "Flood Protection" tab, "Syn Flood" tab, select the "Syn Flood" check box
and select either "Random Early Drop" (preferred in this case) or "SYN Cookie".
6. In the "Flood Protection" tab, "UDP Flood" tab, select the "UDP Flood" check
box; complete the "Alarm Rate", "Activate Rate", "Max Rate", and "Block
Duration" fields.
7. In the "Flood Protection" tab, "ICMP Flood" tab, select the "ICMP Flood" check
box; complete the "Alarm Rate", "Activate Rate", "Max Rate", and "Block
Duration" fields.
8. In the "Flood Protection" tab, "ICMPv6 Flood" tab, select the "ICMPv6 Flood"
check box; complete the "Alarm Rate", "Activate Rate", "Max Rate", and "Block
Duration" fields.
9. In the "Flood Protection" tab, "Other IP Flood" tab, select the "Other IP Flood"
check box; complete the "Alarm Rate", "Activate Rate", "Max Rate", and "Block
Duration" fields.
10. In the "Resources Protection" tab, leave the "Maximum Concurrent Sessions"
check box unselected.
11. Select "OK".
12. Go to Policies \>\> DoS Protection.
13. Select "Add" to create a new policy.
14. In the "DoS Rule" Window, complete the required fields.
15. In the "General" tab, complete the "Name" and "Description" fields.
16. In the "Source" tab, for "Zone", select the "Internal zone", for "Source Address",
select "Any".
17. In the "Destination" tab, "Zone", select "External zone", for "Destination Address",
select "Any".
18. In the "Option/Protection" tab:
19. For "Service", select "Any".
20. For "Action", select "Protect".
21. Select the "Classified" check box.
22. In the "Profile" field, select the configured DoS Protection profile for outbound
traffic.
23. In the "Address field", select "source-ip-only".
24. Commit changes by selecting "Commit" in the upper-right corner of the screen.
Select "OK" when the confirmation dialog appears.

## 1.6 PANW-IP-000020 The Palo Alto Networks security platform must detect and deny any prohibited mobile or otherwise malicious code at the enclave boundary. (Manual)

Level: CAT II

To create an Antivirus Profile:
1. Go to Objects \>\> Security Profiles \>\> Antivirus.
2. Select "Add".
3. In the "Antivirus Profile" window, complete the required fields.
4. Complete the "Name" and "Description" fields.
5. In the "Antivirus" tab, for all Decoders (SMTP, IMAP, POP3, FTP, HTTP, SMB
protocols), set the “Action” to "deny", or “reset-both”.
6. Select "OK".
Use the Profile in a Security Policy:
1. Go to Policies \>\> Security.
2. Select an existing policy rule or select "Add" to create a new one.
3. In the "Actions” tab in the "Profile Setting" section; in the "Profile Type" field,
select "Profiles". The window will change to display the different categories of
Profiles.
4. In the "Actions" tab in the "Profile Setting" section; in the "Antivirus" field, select
the configured Antivirus Profile.
5. Select "OK".
Use the Antivirus Profile in a Security Policy applied to traffic from an outside
(untrusted) zone.
1. Go to Policies \>\> Security.
2. Select an existing policy rule or select "Add" to create a new one.
3. In the "Actions” tab in the Profile Setting section:
4. In the "Profile Type" field, select "Profiles". The window will change to display the
different categories of Profiles.
5. In the "Antivirus" field, select the configured Antivirus Profile.
6. In the "Anti-Spyware" field, select the configured Anti-Spyware Profile.
7. In the "Vulnerability Protection" field, select the configured “Vulnerability
Protection Profile”.
8. Select "OK".
9. Commit changes by selecting "Commit" in the upper-right corner of the screen.
10. Select "OK" when the confirmation dialog appears.

## 1.7 PANW-IP-000024 The Palo Alto Networks security platform must install updates for application software files, signature definitions, detection heuristics, and vendor-provided rules when new releases are available in accordance with organizational configuration management policy and procedures. (Manual)

Level: CAT II

Go to Device \>\> Dynamic Updates.
Select "Check Now" at the bottom of the page to retrieve the latest signatures.
To schedule automatic signature updates.
Note: the steps provided below do not account for local change management policies.
1. Go to Device \>\> Dynamic Updates.
2. Select the text to the right of "Schedule".
3. In the "Applications and Threat Updates Schedule" window; complete the
required information.
4. In the "Recurrence" field, select "Daily".
5. In the "Time" field, enter the time at which you want the device to check for
updates.
6. For the "Action", select "Download and Install".
7. Select "OK".
8. Commit changes by selecting "Commit" in the upper-right corner of the screen.
Select "OK" when the confirmation dialog appears.
If manual updates are used, an Administrator must obtain updates from the Palo Alto
Networks support site and upload them from a workstation or server to the Palo Alto
Networks security platform.
1. Go to Device \>\> Dynamic Updates.
2. Select "Upload" (at the bottom of the pane).
3. In the "Select Package Type for the Upload" window in the "Package Type" field,
select "anti-virus".
4. Browse to and select the appropriate file.
5. Select "OK".
6. Select "Install From File" (at the bottom of the pane).
7. In the "Select Package Type for Installation" window, select "antivirus".
8. Select "OK".
9. In the "Install Application and Threats From File" window, select the previously
uploaded file.
10. Select "OK".

## 1.8 PANW-IP-000026 The Palo Alto Networks security platform must detect and drop any prohibited mobile or otherwise malicious code at internal boundaries. (Manual)

Level: CAT II

To create an Antivirus Profile:
1. Go to Objects \>\> Security Profiles \>\> Antivirus.
2. Select "Add".
3. In the "Antivirus Profile" window, complete the required fields.
4. Complete the "Name" and "Description" fields.
5. In the "Antivirus" tab, for all Decoders (SMTP, IMAP, POP3, FTP, HTTP, SMB
protocols), set the "Action" to "drop" or "reset-both".
6. Select "OK".
Use the Antivirus Profile in a Security Policy:
1. Go to Policies \>\> Security.
2. Select an existing policy rule or select "Add" to create a new one.
3. In the "Actions" tab in the "Profile Setting" section; in the "Profile Type" field,
select "Profiles". The window will change to display the different categories of
Profiles.
4. In the "Actions" tab in the "Profile Setting" section; in the "Antivirus" field, select
the configured Antivirus Profile.
5. Select "OK".
6. Commit changes by selecting "Commit" in the upper-right corner of the screen.
7. Select "OK" when the confirmation dialog appears.
Use the Antivirus Profile in a Security Policy applied to traffic between internal zones.
1. Go to Policies \>\> Security.
2. Select an existing policy rule or select "Add" to create a new one.
3. In the "Actions” tab in the “Profile Setting” section;:
4. Iin the "Profile Type" field, select "Profiles". The window will change to display the
different categories of Profiles.
5. In the "Antivirus" field, select the configured Antivirus Profile.
6. In the "Anti-Spyware" field, select the configured “Anti-Spyware” Profile.
7. In the "Vulnerability Protection" field, select the configured “Vulnerability
Protection Profile”.
8. Select "OK".
9. Commit changes by selecting "Commit" in the upper-right corner of the screen.
10. Select "OK" when the confirmation dialog appears

## 1.9 PANW-IP-000028 The Palo Alto Networks security platform must send an immediate (within seconds) alert to, at a minimum, the SA when malicious code is detected. (Manual)

Level: CAT II

The following is an example of how to configure the device to send messages to e-mail;
this is one option that meets the requirement. If sending messages to an SNMP server
or Syslog servers is used, follow the vendor guidance on how to configure that function.
To create an email server profile:
1. Go to Device \>\> Server Profiles \>\> Email
2. Select "Add".
3. In the "Email Server Profile" field, enter the name of the profile.
4. Select "Add".
5. In the "Servers" tab, enter the required information.
6. In the "Name" field, enter the name of the Email server.
7. In the "Email Display" Name field, enter the name shown in the "From" field of the
email.
8. In the "From" field, enter the "From email address".
9. In the "To" field, enter the email address of the recipient.
10. In the "Additional Recipient" field, enter the email address of another recipient.
You can only add one additional recipient. To add multiple recipients, add the
email address of a distribution list.
11. In the "Gateway" field, enter the IP address or host name of the Simple Mail
Transport Protocol (SMTP) server used to send the email.
12. Select "OK".
After you create the Server Profiles that define where to send your logs, you must
enable log forwarding.
Threat Logs—Enable forwarding of Threat logs by creating a Log Forwarding Profile
(Objects \>\> Log Forwarding) that specifies which severity levels you want to forward
and then adding it to the security policies for which you want to trigger the log
forwarding. A Threat log entry will only be created (and therefore forwarded) if the
associated traffic matches a Security Profile (Antivirus, Anti-spyware, Vulnerability, URL
Filtering, File Blocking, Data Filtering, or DoS Protection).
Configure the log-forwarding profile to select the logs to be forwarded to Email server.
1. Go to Objects \>\> Log forwarding
2. The "Log Forwarding Profile" window appears. Note that it has five columns.
3. In the "Name" Field, enter the name of the Log Forwarding Profile.
4. In the "Threat Settings Section" in the "Email" column, select the Email server
profile for forwarding threat logs to the configured server(s).
5. Select "OK".
When the "Log Forwarding Profile" window disappears, the screen will show the
configured log-forwarding profile.
For Threat Logs, use the log forwarding profile in the security rules.
1. Go to Policies \>\> Security Rule
2. Select the rule for which the log forwarding needs to be applied, which in this
case is the Security Policy that is used to detect malicious code (the "Profile
column" does display the Antivirus Profile symbol). Apply the log forwarding
profile to the rule.
3. In the "Actions" tab in the "Log Setting" section; in the "Log Forwarding" field,
select the log forwarding profile from drop-down list. Note that the "Log
Forwarding" field can only have one profile.
4. Commit changes by selecting "Commit" in the upper-right corner of the screen.
Select "OK" when the confirmation dialog appears.

## 1.10 PANW-IP-000029 The Palo Alto Networks security platform must automatically install updates to signature definitions, detection heuristics, and vendor-provided rules. (Manual)

Level: CAT II

1. Go to Device \>\> Dynamic Updates.
2. Select "Check Now" at the bottom of the page to retrieve the latest signatures.
3. To schedule automatic signature updates.
Note: the steps provided below do not account for local change management policies.
1. Go to Device \>\> Dynamic Updates.
2. Select the text to the right of "Schedule".
3. In the "Applications and Threat Updates Schedule" Window; complete the
required information.
4. In the "Recurrence" field, select "Daily".
5. In the "Time" field, enter the time at which you want the device to check for
updates.
6. For the "Action", select "Download and Install".
7. Select "OK".
8. Commit changes by selecting "Commit" in the upper-right corner of the screen.
Select "OK" when the confirmation dialog appears.

## 1.11 PANW-IP-000030 The Palo Alto Networks security platform must block outbound ICMP Destination Unreachable, Redirect, and Address Mask reply messages. (Manual)

Level: CAT II

Create a zone protection profile for each outgoing zone that drops any ICMP
Destination Unreachable, Redirect, and Address Mask reply messages.
1. Navigate to the "Zone Protection Profile" configuration screen.
2. Select the "Packet Based Attack Protection" tab.
3. Select the "ICMP Drop" tab.
4. Check the "Discard ICMP embedded with error message" box.

## 1.12 PANW-IP-000031 The Palo Alto Networks security platform must block malicious ICMP packets. (Manual)

Level: CAT II

To configure the security policy:
1. Go to Policies \>\> Security
2. Select "Add".
3. In the "Security Policy Rule" window, complete the required fields.
4. In the "General" tab, complete the "Name" and "Description" fields.
5. In the "Source" tab, complete the "Source Zone" and "Source Address" fields.
6. For the "Source Zone" field, select "external".
7. For the "Source Address" field, select "any".
8. In the "Destination" tab, complete the "Destination Zone" and "Destination
Address" fields.
9. For the "Destination Zone" field, select the internal and DMZ zones. Note: the
exact number and name of zones is specific to the network.
10. For the "Destination Address" field, select "any".
11. In the "Applications" tab, select "icmp", "ipv6-icmp", "traceroute".
12. In the "Actions" tab, select "Deny" as the resulting action. Select the required Log
Setting and Profile Settings as necessary.
13. Commit changes by selecting "Commit" in the upper-right corner of the screen.
Select "OK" when the confirmation dialog appears.

## 1.13 PANW-IP-000032 To protect against unauthorized data mining, the Palo Alto Networks security platform must detect and prevent SQL and other code injection attacks launched against data storage objects, including, at a minimum, databases, database records, queries, and fields. (Manual)

Level: CAT II

Create and apply a Vulnerability Protection Profile to protect database assets by
blocking and alerting on attacks. This profile has two rules; the first blocks critical, high,
and medium threats, and the second alerts on low and informational threats.
1. Go to Objects \>\> Security Profiles \>\> Vulnerability Protection
2. Select "Add".
3. In the "Vulnerability Protection Profile" window, complete the required fields.
4. In the "Name" field, enter the name of the Vulnerability Protection Profile.
5. In the "Description" field, enter the description of the Vulnerability Protection
Profile.
6. In the "Rules" tab, select "Add".
7. In the "Vulnerability Protection Rule" window,
8. In the "Rule Name" field, enter the Rule name,
9. In the "Threat Name" field, select "any",
10. In the "Action" field, select "block".
11. In the "Host type" field, select "server",
12. Select the checkboxes above the "CVE" and "Vendor ID" boxes.
13. In the "Severity" section, select the "critical", "high", and "medium" check boxes.
14. Select "OK".
15. In the "Vulnerability Protection Profile" window, select the configured rule, then
select "OK".
16. Add a second rule that alerts on low and informational threats.
Apply the Vulnerability Protection Profile to the Security Policy Rules permitting traffic to
the databases.
1. Go to Policies \>\> Security
2. Select an existing policy rule or select "Add" to create a new one.
3. In the "Actions" tab in the "Profile Setting" section; in the "Profile Type" field,
select "Profiles". The window will change to display the different categories of
Profiles.
4. In the "Actions" tab in the "Profile Setting" section; in the "Vulnerability
Protection" field, select the configured Vulnerability Protection Profile.
5. Select "OK".
6. Commit changes by selecting "Commit" in the upper-right corner of the screen.
Select "OK" when the confirmation dialog appears.

## 1.14 PANW-IP-000033 To protect against unauthorized data mining, the Palo Alto Networks security platform must detect and prevent code injection attacks launched against application objects including, at a minimum, application URLs and application code. (Manual)

Level: CAT II

Create and apply a Vulnerability Protection Profile to protect database assets by
blocking and alerting on attacks. This example profile has two rules; the first blocks
critical, high, and medium threats, and the second alerts on low and informational
threats.
Creating the Protection Profiles:
1. Go to Objects \>\> Security Profiles \>\> Vulnerability Protection and select "Add".
2. In the "Vulnerability Protection Profile" window, complete the following required
fields:
3. In the "Name" field, enter the name of the Vulnerability Protection Profile.
4. In the "Description" field, enter the description of the Vulnerability Protection
Profile.
5. In the "Rules" tab, select "Add".
6. In the "Vulnerability Protection Rule" window, complete the required fields:
7. In the "Rule Name" field, enter the Rule name.
8. In the "Threat Name" field, select "any".
9. In the "Action" field, select "block".
10. In the "Host type" field, select "server".
11. Select the checkboxes above the "CVE" and "Vendor ID" boxes.
12. In the "Severity" section, select the "critical", "high", and "medium" check boxes.
13. Select "OK".
14. In the "Vulnerability Protection Profile" window, select the configured rule, then
select "OK".
15. Add a second rule that alerts on low and informational threats.
Apply the Vulnerability Protection Profile to the Security Policy Rules permitting traffic to
the databases.
1. Go to Policies \>\> Security.
2. Select an existing policy rule.
3. In the "Actions" tab in the "Profile Setting" section; in the "Profile Type" field,
select "Profiles". The window will change to display the different categories of
Profiles.
4. In the "Actions" tab in the "Profile Setting" section; in the "Vulnerability
Protection" field, select the configured Vulnerability Protection Profile.
5. Select "OK".
Commit changes by selecting "Commit" in the upper-right corner of the screen. Select
"OK" when the confirmation dialog appears.

## 1.15 PANW-IP-000039 The Palo Alto Networks security platform must off-load log records to a centralized log server. (Manual)

Level: CAT III

To create a syslog server profile:
1. Go to Device \>\> Server Profiles \>\> Syslog
2. Select "Add".
3. In the Syslog Server Profile, enter the name of the profile.
4. Select "Add".
5. In the "Servers" tab, enter the required information.
6. Name: Name of the syslog server
7. Server: Server IP address where the logs will be forwarded to
8. Port: Default port 514
9. Facility: Select from the drop down list
10. Select "OK".
After you create the Server Profiles that define where to send your logs, you must
enable log forwarding.
The way to enable forwarding depends on the log type:
Traffic Logs— Enable forwarding of Traffic logs by creating a Log Forwarding Profile
(Objects \>\> Log Forwarding) and adding it to the security policies you want to trigger
the log forwarding. Only traffic that matches a specific rule within the security policy will
be logged and forwarded.
Configure the log-forwarding profile to select the logs to be forwarded to syslog server.
1. Go to Objects \>\> Log forwarding
2. The "Log Forwarding Profile" window appears. Note that it has five columns. In
the "Syslog" column, select the syslog server profile for forwarding threat logs to
the configured server(s).
3. Select "OK".
When the "Log Forwarding Profile" window disappears, the screen will show the
configured log-forwarding profile.
Threat Logs—You enable forwarding of Threat logs by creating a Log Forwarding
Profile (Objects \>\> Log Forwarding) that specifies which severity levels you want to
forward and then adding it to the security policies for which you want to trigger the log
forwarding. A Threat log entry will only be created (and therefore forwarded) if the
associated traffic matches a Security Profile (Antivirus, Anti-spyware, Vulnerability, URL
Filtering, File Blocking, Data Filtering, or DoS Protection).
Configure the log-forwarding profile to select the logs to be forwarded to syslog server.
1. Go to Objects \>\> Log forwarding.
2. The "Log Forwarding Profile" window appears. Note that it has five columns. In
the "Syslog" column, select the syslog server profile for forwarding threat logs to
the configured server(s).
3. Select "OK".
When the "Log Forwarding Profile" window disappears, the screen will show the
configured log-forwarding profile.
System Logs—You enable forwarding of System logs by specifying a Server Profile in
the log settings configuration.
1. Go to Device \>\> Log Settings \>\> System Logs. The list of severity levels is
displayed.
2. Select a Server Profile for each severity level to forward.
3. Select each severity level in turn; with each selection, the "Log Systems -
Setting" window will appear.
4. In the "Log Systems - Setting" window, in the "Syslog" drop-down box, select the
configured Server Profile.
5. Select "OK".
Config Logs—You enable forwarding of Config logs by specifying a Server Profile in the
log settings configuration.
1. Go to Device \>\> Log Settings \>\> Config Logs
2. Select the "Edit" icon (the gear symbol in the upper-right corner of the pane).
3. In the "Log Settings Config" window, in the "Syslog" drop-down box, select the
configured Server Profile.
4. Select "OK".
For Traffic Logs and Threat Logs, use the log forwarding profile in the security rules.
1. Go to Policies \>\> Security Rule
2. Select the rule for which the log forwarding needs to be applied. Apply the
security profiles to the rule.
3. Go to Actions \>\> Log forwarding
4. Select the log forwarding profile from drop-down list.
5. Commit changes by selecting "Commit" in the upper-right corner of the screen.
Select "OK" when the confirmation dialog appears.

## 1.16 PANW-IP-000041 The Palo Alto Networks security platform must protect against or limit the effects of known and unknown types of denial-of-service (DoS) attacks by employing rate-based attack prevention behavior analysis (traffic thresholds). (Manual)

Level: CAT II

1. Go to Objects \>\> Security Profiles \>\> DoS Protection.
2. Select "Add" to create a new profile.
3. In the "DoS Protection Profile" window, complete the required fields.
4. For the "Type", select "Classified".
5. In the "Flood Protection" tab, "Syn Flood" tab, select the "Syn Flood" check box
and select "SYN Cookie".
6. In the "Flood Protection" tab, "UDP Flood" tab, select the "UDP Flood" check
box; complete the "Alarm Rate", "Activate Rate", "Max Rate", and "Block
Duration" fields.
7. In the "Flood Protection" tab, "ICMP Flood" tab, select the "ICMP Flood" check
box; complete the "Alarm Rate", "Activate Rate", "Max Rate", and "Block
Duration" fields.
8. In the "Flood Protection" tab, "ICMPv6 Flood" tab, select the "ICMPv6 Flood"
check box; complete the "Alarm Rate", "Activate Rate", "Max Rate", and "Block
Duration" fields.
9. In the "Flood Protection" tab, "Other IP Flood" tab, select the "Other IP Flood"
check box; complete the "Alarm Rate", "Activate Rate", "Max Rate", and "Block
Duration" fields.
10. In the "Resources Protection" tab, select the "Maximum Concurrent Sessions"
check box.
11. In the "Resources Protection" tab, complete the "Max Concurrent Sessions" field.
If the DoS profile type is aggregate, this limit applies to the entire traffic hitting the
DoS rule on which the DoS profile is applied. If the DoS profile type is classified,
this limit applies to the entire traffic on a classified basis (source IP, destination
IP or source-and-destination IP) hitting the DoS rule on which the DoS profile is
applied.
12. Select "OK".
13. Go to Policies \>\> DoS Protection.
14. Select "Add" to create a new policy.
15. In the "DoS Rule" Window, complete the required fields.
16. In the "General" tab, complete the "Name" and "Description" fields.
17. In the "Source" tab, for "Zone", select the "External zone, for Source Address",
select "Any".
18. In the "Destination" tab, "Zone", select "Internal zone, for Destination Address",
select "Any".
19. In the "Option/Protection" tab,
20. For "Service", select "Any".
21. For "Action", select "Protect".
22. Select the "Classified" check box.
23. In the "Profile" field, select the configured DoS Protection profile for inbound
traffic.
24. In the "Address" field, select "destination-ip-only".
25. Commit changes by selecting "Commit" in the upper-right corner of the screen.
Select "OK" when the confirmation dialog appears.

## 1.17 PANW-IP-000043 The Palo Alto Networks security platform must use a Vulnerability Protection Profile that blocks any critical, high, or medium threats. (Manual)

Level: CAT II

To create a Vulnerability Protection Profile:
1. Go to Objects \>\> Security Profiles \>\> Vulnerability Protection.
2. Select "Add".
3. In the "Vulnerability Protection Profile" window, complete the required fields.
4. In the "Name" field, enter the name of the Vulnerability Protection Profile.
5. In the "Description" field, enter the description of the Vulnerability Protection
Profile.
6. In the "Rules" tab, select "Add".
7. In the "Vulnerability Protection Rule" window.
8. In the "Rule Name" field, enter the Rule name.
9. In the "Threat Name" field, select "any".
10. In the "Action" field, select "block".
11. In the "Host type" field, select "any".
12. Select the checkboxes above the "CVE" and "Vendor ID" boxes.
13. In the "Severity" section, select the "critical", "high", and "medium" check boxes.
14. Select "OK".
15. In the "Vulnerability Protection Profile" window, select the configured rule, then
select "OK".
Use the Profile in a Security Policy.
1. Go to Policies \>\> Security.
2. Select an existing policy rule or select "Add" to create a new one.
3. In the "Actions" tab in the "Profile Setting" section; in the "Profile Type" field,
select "Profiles". The window will change to display the different categories of
Profiles.
4. In the "Actions" tab in the "Profile Setting" section; in the "Vulnerability
Protection" field, select the configured Vulnerability Protection Profile.
5. Select "OK".
6. Commit changes by selecting "Commit" in the upper-right corner of the screen.
Select "OK" when the confirmation dialog appears.

## 1.18 PANW-IP-000045 Palo Alto Networks security platform components, including sensors, event databases, and management consoles must integrate with a network-wide monitoring capability. (Manual)

Level: CAT II

To create a NetFlow Server Profile:
1. Go to Device \>\> Server Profiles \>\> NetFlow
2. Select Add.
3. In the "NetFlow Server Profile" window, complete the required fields.
4. In the "Name" field, enter the name of the NetFlow Server Profile.
5. In the "Minutes" field, enter the number of minutes after which the NetFlow
template is refreshed.
6. In the "Packets" field, enter the number of packets after which the NetFlow
template is refreshed.
7. In the "Active Timeout" field, enter the frequency (in minutes) the device exports
records.
8. Select the "PAN-OS Field Types" check box to export "App-ID" and "User-ID"
fields.
9. Select "Add" to add a NetFlow collector.
10. In the "Name" field, enter the name of the server.
11. In the "NetFlow Server" field, enter the hostname or IP address of the server.
12. In the "Port" field enter the port used by the NetFlow collector (default 2055).
13. Select "OK".
Assign the NetFlow server profile to the interfaces that carry the traffic to be analyzed.
These steps assume that it is one of the Ethernet interfaces. The configuration is the
same for Ethernet, VLAN, Loopback and Tunnel interfaces.
1. Go to Network \>\> Interfaces \>\> Ethernet
2. Select the interface that the traffic traverses.
3. In the "Ethernet Interface" window, in the "NetFlow Profile" field, select the
configured NetFlow Profile.
4. Select "OK".
5. Commit changes by selecting "Commit" in the upper-right corner of the screen.
Select "OK" when the confirmation dialog appears.

## 1.19 PANW-IP-000046 The Palo Alto Networks security platform must detect use of network services that have not been authorized or approved by the ISSM and ISSO, at a minimum. (Manual)

Level: CAT II

Obtain the list of network services that have not been authorized or approved by the
ISSM and ISSO. For each prohibited network service, configure a security policy that
denies traffic associated with it and logs the denied traffic.
To create or edit a Security Policy:
1. Go to Policies \>\> Security
2. Select "Add" to create a new security policy or select the name of the security
policy to edit it.
3. Configure the specific parameters of the policy by completing the required
information in the fields of each tab.
4. Commit changes by selecting "Commit" in the upper-right corner of the screen.
Select "OK" when the confirmation dialog appears.

## 1.20 PANW-IP-000047 The Palo Alto Networks security platform must generate a log record when unauthorized network services are detected. (Manual)

Level: CAT II

Obtain the list of network services that have not been authorized or approved by the
ISSM and ISSO. For each prohibited network service, configure a security policy that
denies traffic associated with it and logs the denied traffic.
To configure a Security Policy to log denied traffic:
1. Go to Policies \>\> Security
2. Select "Add" to create a new security policy or select the name of the security
policy to edit it.
3. Configure the specific parameters of the policy by completing the required
information in the fields of each tab.
4. In the "Actions" tab, select the Log forwarding profile and select "Log at Session
End".
5. "Log at Session Start" may be selected under specific circumstances, but "Log at
Session End" is preferred.
6. Commit changes by selecting "Commit" in the upper-right corner of the screen.
7. Select "OK" when the confirmation dialog appears.

## 1.21 PANW-IP-000048 The Palo Alto Networks security platform must generate an alert to the ISSO and ISSM, at a minimum, when unauthorized network services are detected. (Manual)

Level: CAT II

Obtain the list of network services that have not been authorized or approved by the
ISSM and ISSO. For each prohibited network service, configure a security policy that
generates an alert to, at a minimum, the ISSO and ISSM when unauthorized network
services are detected.
Configure a Server Profile for use with Log Forwarding Profile(s); if email is used, the
ISSO and ISSM must be recipients.
To create an email server profile:
1. Go to Device \>\> Server Profiles \>\> Email
2. Select "Add".
3. In the Email Server Profile, enter the name of the profile.
4. Select "Add".
5. In the "Servers" tab, enter the required information:
6. In the "Name" field, enter the name of the Email server
7. In the "Email Display Name" field, enter the name shown in the "From" field of the
email.
8. In the "From" field, enter the From email address.
9. In the "To" field, enter the email address of the recipient.
10. In the "Additional Recipient" field, enter the email address of another recipient.
You can only add one additional recipient. To add multiple recipients, add the
email address of a distribution list.
11. In the "Gateway" field, enter the IP address or host name of the Simple Mail
Transport Protocol (SMTP) server used to send the email.
12. Select "OK".
Configure a Log Forwarding Profile; this is under Objects \>\> Log Forwarding
1. Go to Policies \>\> Security
2. Select "Add" to create a new security policy or select the name of the security
policy to edit it.
3. Configure the specific parameters of the policy by completing the required
information in the fields of each tab.
4. In the "Actions" tab, select the Log forwarding profile and select "Log at Session
End".
5. "Log at Session Start" may be selected under specific circumstances, but "Log at
Session End" is preferred.
6. Commit changes by selecting "Commit" in the upper-right corner of the screen.
7. Select "OK" when the confirmation dialog appears.

## 1.22 PANW-IP-000049 The Palo Alto Networks security platform must continuously monitor inbound communications traffic for unusual/unauthorized activities or conditions. (Manual)

Level: CAT II

The network architecture diagrams must identify where traffic crosses from one internal
zone to another. The specific security policy is based on the authorized endpoints,
applications, and protocols.
To create or edit a Security Policy:
1. Go to Policies \>\> Security
2. Select "Add" to create a new security policy or select the name of the security
policy to edit it.
3. Configure the specific parameters of the policy by completing the required
information in the fields of each tab.
4. Commit changes by selecting "Commit" in the upper-right corner of the screen.
Select "OK" when the confirmation dialog appears.

## 1.23 PANW-IP-000050 The Palo Alto Networks security platform must continuously monitor outbound communications traffic for unusual/unauthorized activities or conditions. (Manual)

Level: CAT II

The network architecture diagrams must identify where traffic crosses from one internal
zone to another. The specific security policy is based on the authorized endpoints,
applications, and protocols.
To create or edit a Security Policy:
1. Go to Policies \>\> Security
2. Select "Add" to create a new security policy or select the name of the security
policy to edit it.
3. Configure the specific parameters of the policy by completing the required
information in the fields of each tab.
4. Commit changes by selecting "Commit" in the upper-right corner of the screen.
Select "OK" when the confirmation dialog appears.

## 1.24 PANW-IP-000051 The Palo Alto Networks security platform must send an alert to, at a minimum, the ISSO and ISSM when intrusion detection events are detected which indicate a compromise or potential for compromise. (Manual)

Level: CAT II

Configure a Server Profile for use with Log Forwarding Profile(s); If email is used, the
ISSO and ISSM must be recipients.
To create an email server profile:
1. Go to Device \>\> Server Profiles \>\> Email
2. Select "Add".
3. In the Email Server Profile, enter the name of the profile.
4. Select "Add".
5. In the "Servers" tab, enter the required information.
6. In the "Name" field, enter the name of the Email server.
7. In the "Email Display" Name field, enter the name shown in the "From" field of the
email.
8. In the "From" field, enter the From email address.
9. In the "To" field, enter the email address of the recipient.
10. In the "Additional Recipient" field, enter the email address of another recipient.
You can only add one additional recipient. To add multiple recipients, add the
email address of a distribution list.
11. In the "Gateway" field, enter the IP address or host name of the Simple Mail
Transport Protocol (SMTP) server used to send the email.
12. Select "OK".
Configure a Log Forwarding Profile; this is under Objects \>\> Log Forwarding.
1. Go to Policies \>\> Security
2. Select "Add" to create a new security policy or select the name of the security
policy to edit it.
3. Configure the specific parameters of the policy by completing the required
information in the fields of each tab.
4. In the "Actions" tab, select the Log forwarding profile and select "Log at Session
End".
5. "Log at Session Start" may be selected under specific circumstances, but "Log at
Session End" is preferred.
6. Commit changes by selecting "Commit" in the upper-right corner of the screen.
7. Select "OK" when the confirmation dialog appears.

## 1.25 PANW-IP-000052 The Palo Alto Networks security platform must send an alert to, at a minimum, the ISSO and ISSM when threats identified by authoritative sources (e.g., IAVMs or CTOs) are detected. (Manual)

Level: CAT II

Configure a Server Profile for use with Log Forwarding Profile(s); If email is used, the
ISSO and ISSM must be recipients.
To create an email server profile:
1. Go to Device \>\> Server Profiles \>\> Email
2. Select "Add".
3. In the Email Server Profile, enter the name of the profile.
4. Select "Add".
5. In the "Servers" tab, enter the required information:
6. In the "Name" field, enter the name of the Email server.
7. In the "Email Display Name" field, enter the name shown in the "From" field of the
email.
8. In the "From" field, enter the From email address.
9. In the "To" field, enter the email address of the recipient.
10. In the "Additional Recipient" field, enter the email address of another recipient.
You can only add one additional recipient. To add multiple recipients, add the
email address of a distribution list.
11. In the "Gateway" field, enter the IP address or host name of the Simple Mail
Transport Protocol (SMTP) server used to send the email.
12. Select "OK".
Configure a Log Forwarding Profile; this is under Objects \>\> Log Forwarding.
1. Go to Policies \>\> Security
2. Select "Add" to create a new security policy or select the name of the security
policy to edit it.
3. Configure the specific parameters of the policy by completing the required
information in the fields of each tab.
4. In the "Actions" tab, select the Log forwarding profile and select "Log at Session
End".
5. "Log at Session Start" may be selected under specific circumstances, but "Log at
Session End" is preferred.
6. Commit changes by selecting "Commit" in the upper-right corner of the screen.
7. Select "OK" when the confirmation dialog appears.

## 1.26 PANW-IP-000053 The Palo Alto Networks security platform must generate an alert to, at a minimum, the ISSO and ISSM when rootkits or other malicious software which allows unauthorized privileged or non-privileged access is detected. (Manual)

Level: CAT II

This requires the use of an Antivirus Profile, an Anti-spyware Profile, and a Vulnerability
Protection Profile.
Configure a Server Profile for use with Log Forwarding Profile(s); If email is used, the
ISSO and ISSM must be recipients.
Configure a Log Forwarding Profile; this is under Objects \>\> Log Forwarding.
Configure an Antivirus Profile, an Anti-spyware Profile, and a Vulnerability Protection
Profile in turn.
Note: A custom Anti-spyware Profile or the Strict Anti-spyware Profile must be used
instead of the Default Anti-spyware Profile. The selected Anti-spyware Profile must use
the block action at the critical, high, and medium severity threat levels.
Use the Antivirus Profile, Anti-spyware Profile, and the Vulnerability Protection Profile in
a Security Policy that filters traffic to Internal and DMZ zones:
1. Go to Policies \>\> Security
2. Select an existing policy rule or select "Add" to create a new one.
3. In the "Actions" tab in the "Profile Setting" section; in the "Profile Type" field,
select "Profiles". The window will change to display the different categories of
Profiles.
4. In the "Actions" tab in the "Profile Setting" section; in the "Antivirus" field, select
the configured Antivirus Profile.
5. In the "Actions" tab in the "Profile Setting" section; in the "Anti-spyware" field,
select the configured or "Strict Anti-spyware" Profile.
6. In the "Actions" tab in the "Profile Setting" section; in the "Vulnerability
Protection" field, select the configured Vulnerability Protection Profile.
7. In the "Actions" tab in the "Log Setting" section, select "Log At Session End".
This generates a traffic log entry for the end of a session and logs drop and deny
entries.
8. In the "Actions" tab in the "Log Setting" section; in the "Log Forwarding" field,
select the log forwarding profile from drop-down list.
9. Select "OK".
10. Commit changes by selecting "Commit" in the upper-right corner of the screen.
Select "OK" when the confirmation dialog appears.

## 1.27 PANW-IP-000055 The Palo Alto Networks security platform must send an alert to, at a minimum, the ISSO and ISSM when denial of service incidents are detected. (Manual)

Level: CAT II

Configure a Server Profile for use with Log Forwarding Profile(s); If email is used, the
ISSO and ISSM must be recipients.
Configure a Log Forwarding Profile; this is under Objects \>\> Log Forwarding.
1. Go to Policies \>\> DoS Protection
2. Select "Add" to create a new policy or select the Name of the Policy to edit it.
3. In the "DoS Rule" window, complete the required fields.
4. In the "Option/Protection" tab, in the "Log Forwarding" field, select the configured
Log Forwarding Profile.
5. Select "OK".
6. Commit changes by selecting "Commit" in the upper-right corner of the screen.
Select "OK" when the confirmation dialog appears.

## 1.28 PANW-IP-000056 The Palo Alto Networks security platform must generate an alert to, at a minimum, the ISSO and ISSM when new active propagation of malware infecting DoD systems or malicious code adversely affecting the operations and/or security of DoD systems is detected. (Manual)

Level: CAT II

Configure a Server Profile for use with Log Forwarding Profile(s); If email is used, the
ISSO and ISSM must be recipients.
Configure a Log Forwarding Profile; this is under Objects \>\> Log Forwarding.
1. Go to Objects \>\> Security Profiles \>\> Antivirus
2. Select "Add" to create a new Antivirus Profile or select the name of the profile to
edit it.
Use the Antivirus Profile in a Security Policy.
1. Go to Policies \>\> Security
2. Select an existing policy rule or select "Add" to create a new one.
3. In the "Actions" tab in the "Profile Setting" section; in the "Profile Type" field,
select "Profiles". The window will change to display the different categories of
Profiles.
4. In the "Actions" tab in the "Profile Setting" section; in the "Antivirus" field, select
the configured Antivirus Profile.
5. Select "OK".
6. In the "Actions" tab in the "Log Setting" section, select "Log At Session End".
7. In the "Actions" tab in the "Log Setting" section; in the "Log Forwarding" field,
select the log forwarding profile from drop-down list.
8. Select "OK".
9. Commit changes by selecting "Commit" in the upper-right corner of the screen.
Select "OK" when the confirmation dialog appears.

## 1.29 PANW-IP-000058 The Palo Alto Networks security platform must off-load log records to a centralized log server in real-time. (Manual)

Level: CAT III

To create a syslog server profile:
1. Go to Device \>\> Server Profiles \>\> Syslog
2. Select "Add".
3. In the Syslog Server Profile, enter the name of the profile.
4. Select "Add".
5. In the "Servers" tab, enter the required information.
6. Name: Name of the syslog server
7. Server: Server IP address where the logs will be forwarded to
8. Port: Default port 514
9. Facility: Select from the drop-down list.
10. Select "OK.
After you create the Server Profiles that define where to send your logs, you must
enable log forwarding.
The way you enable forwarding depends on the log type:
Traffic Logs—You enable forwarding of Traffic logs by creating a Log Forwarding Profile
(Objects \>\> Log Forwarding) and adding it to the security policies you want to trigger
the log forwarding. Only traffic that matches a specific rule within the security policy will
be logged and forwarded.
Configure the log-forwarding profile to select the logs to be forwarded to syslog server.
1. Go to Objects \>\> Log forwarding.
2. The "Log Forwarding Profile" window appears. Note that it has five columns. In
the "Syslog" column, select the syslog server profile for forwarding threat logs to
the configured server(s).
3. Select "OK.
When the "Log Forwarding Profile" window disappears, the screen will show the
configured log-forwarding profile.
Threat Logs—You enable forwarding of Threat logs by creating a Log Forwarding
Profile (Objects \>\> Log Forwarding) that specifies which severity levels you want to
forward and then adding it to the security policies for which you want to trigger the log
forwarding. A Threat log entry will only be created (and therefore forwarded) if the
associated traffic matches a Security Profile (Antivirus, Anti-spyware, Vulnerability, URL
Filtering, File Blocking, Data Filtering, or DoS Protection).
Configure the log-forwarding profile to select the logs to be forwarded to syslog server.
1. Go to Objects \>\> Log forwarding
2. The "Log Forwarding Profile" window appears. Note that it has five columns. In
the "Syslog" column, select the syslog server profile for forwarding threat logs to
the configured server(s).
3. Select "OK".
When the "Log Forwarding Profile" window disappears, the screen will show the
configured log-forwarding profile.
System Logs—You enable forwarding of System logs by specifying a Server Profile in
the log settings configuration.
1. Go to Device \>\> Log Settings \>\> System Logs
2. The list of severity levels is displayed.
3. You must select a Server Profile for each severity level you want to forward.
4. Select each severity level in turn; with each selection, the "Log Systems -
Setting" window will appear.
5. In the "Log Systems - Setting" window, in the "Syslog" drop-down box, select the
configured Server Profile.
6. Select "OK.
Config Logs—You enable forwarding of Config logs by specifying a Server Profile in the
log settings configuration.
1. Go to Device \>\> Log Settings \>\> Config Logs
2. Select the "Edit" icon (the gear symbol in the upper-right corner of the pane).
3. In the "Log Settings Config" window, in the "Syslog" drop-down box, select the
configured Server Profile.
4. Select "OK.
For Traffic Logs and Threat Logs, use the log forwarding profile in the security rules.
1. Go to Policies \>\> Security Rule
2. Select the rule for which the log forwarding needs to be applied. Apply the
security profiles to the rule.
3. Go to Actions \>\> Log forwarding
4. Select the log forwarding profile from drop-down list.
5. Commit changes by selecting "Commit" in the upper-right corner of the screen.
6. Select "OK" when the confirmation dialog appears.
