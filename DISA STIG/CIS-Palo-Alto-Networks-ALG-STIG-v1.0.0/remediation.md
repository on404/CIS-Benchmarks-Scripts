# Remediation steps - CIS Palo Alto Networks ALG STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 PANW-AG-000015 The Palo Alto Networks security platform, if used to provide intermediary services for remote access communications traffic (TLS or SSL decryption), must ensure inbound and outbound traffic is monitored for compliance with remote access security policies. (Manual)

Level: CAT II

Note: These instructions assume that certificates have already been loaded on the
device. Multiple decryption policies can be configured; these instructions explain the
steps involved but do not provide specific details since the exact local policies are not
known. The Administrator must tailor the configuration to match the site-specific
requirements.
1. Go to Policies \>\> Decryption
2. Select "Add".
3. In the "Decryption Policy Rule" window, complete the required fields.
4. In the "Name" tab, complete the "Name" and "Description" fields.
5. In the "Source" tab, complete the "Source Zone" and "Source Address" or
"Source User" fields.
6. In the "Destination" tab, complete the "Destination Zone" and "Destination
Address" or "Destination User" fields.
7. In the "URL Category" tab, select which categories will be decrypted.
8. Select "Any" to decrypt all traffic. This is used for web traffic.
9. In the "Option" tab, select "Decrypt" as the Action. Select the decryption profile.
10. In the Type field, there are three options;
11. Select "SSL Forward Proxy to decrypt and inspect SSL/TLS traffic from internal
users to outside networks".
12. Select "SSH Proxy to decrypt inbound and outbound SSH connections passing
through the device".
13. Select "SSL Inbound Inspection to decrypt and inspect incoming SSL traffic".
Note: This decryption mode can only work if you have control on the internal server
certificate to import the Key Pair on Palo Alto Networks Device.
Decrypted traffic is blocked and restricted according to the policies configured on the
firewall. For each Decryption Policy, there must be a Security Policy in order to inspect
and filter the decrypted traffic. Multiple security policies can be configured; these
instructions explain the steps involved but do not provide specific details since the exact
local policies are not known.
1. Go to Policies \>\> Security
2. Select "Add".
3. In the "Security Policy Rule" window, complete the required fields.
4. In the "Name" tab, complete the "Name" and "Description" fields.
5. In the "Source" tab, complete the "Source Zone" and "Source Address" fields.
6. In the "User" tab, complete the "Source User" and "HIP Profile" fields.
7. In the "Destination" tab, complete the "Destination Zone" and "Destination
Address" fields.
8. In the "Applications" tab, either select the "Any" check box or add the specific
applications. Configured filters and groups can be selected.
9. In the "Actions" tab, select the desired resulting action (allow or deny). If logging
of matches on the rule is required, select the "Log forwarding" profile, and select
"Log at Session End".
10. Commit changes by selecting "Commit" in the upper-right corner of the screen.
11. Select "OK" when the confirmation dialog appears.

## 1.2 PANW-AG-000016 The Palo Alto Networks security platform, if used as a TLS gateway/decryption point or VPN concentrator, must use encryption services that implement NIST FIPS-validated cryptography to protect the confidentiality of remote access sessions. (Manual)

Level: CAT II

To configure the Palo Alto Networks security platform to operate in FIPS mode:
1. Power off the device by unplugging it from the electrical outlet.
2. Connect a console cable from the console port to a computer serial port, and use
a terminal program to connect to the Palo Alto Networks device.
3. The serial parameters are 9600 baud, 8 data bits, no parity, and 1 stop bit.
4. A USB to serial adapter will be necessary if the computer does not have a serial
port.
5. During the boot sequence, this message will appear:
6. "Autoboot to default partition in 5 seconds".
Enter

```text
"maint" to boot to "maint" partition.
```

Enter

```text
"maint" to enter maintenance mode.
```

Press "Enter", and the "Maintenance Recovery tool" menu will appear.
Select "Set FIPS Mode" (or fips-cc for later versions) from the menu; once the device
has finished rebooting, it will be in FIPS mode.
Note: This will remove all installed licenses and disable the serial port.

## 1.3 PANW-AG-000017 The Palo Alto Networks security platform that stores secret or private keys must use FIPS-approved key management technology and processes in the production and control of private/secret cryptographic keys. (Manual)

Level: CAT II

To configure the Palo Alto Networks security platform to operate in FIPS mode:
1. Power off the device by unplugging it from the electrical outlet.
2. Connect a console cable from the console port to a computer serial port, and use
a terminal program to connect to the Palo Alto Networks device.
3. The serial parameters are 9600 baud, 8 data bits, no parity, and 1 stop bit.
4. A USB to serial adapter will be necessary if the computer does not have a serial
port.
5. During the boot sequence, this message will appear:
6. "Autoboot to default partition in 5 seconds".
Enter

```text
"maint" to boot to "maint" partition.
```

Enter

```text
"maint" to enter maintenance mode.
```

Press "Enter", and the "Maintenance Recovery tool" menu will appear.
Select "Set FIPS Mode" (or fips-cc for later versions) from the menu; once the device
has finished rebooting, it will be in FIPS mode.
Note: This will remove all installed licenses and disable the serial port.

## 1.4 PANW-AG-000020 The Palo Alto Networks security platform, if used as a TLS gateway/decryption point or VPN concentrator, must use NIST FIPS-validated cryptography to protect the integrity of remote access sessions. (Manual)

Level: CAT II

If the Palo Alto Networks security platform is used as a TLS gateway/decryption point or
VPN concentrator, it must use NIST FIPS-validated cryptography.
1. Power off the device by unplugging it from the electrical outlet.
2. Connect a console cable from the console port to a computer serial port, and use
a terminal program to connect to the Palo Alto Networks device.
3. The serial parameters are 9600 baud, 8 data bits, no parity, and 1 stop bit.
4. A USB to serial adapter will be necessary if the computer does not have a serial
port.
5. During the boot sequence, this message will appear:
6. "Autoboot to default partition in 5 seconds".
Enter

```text
"maint" to boot to "maint" partition.
```

Enter

```text
"maint" to enter maintenance mode.
```

Press "Enter", and the "Maintenance Recovery tool" menu will appear.
Select "Set FIPS Mode" (or select fips-cc for more recent versions) from the menu; once
the device has finished rebooting, it will be in FIPS mode.
Note: This will remove all installed licenses and disable the serial port.

## 1.5 PANW-AG-000024 The Palo Alto Networks security platform must log violations of security policies. (Manual)

Level: CAT III

Go to Policies \>\> Security
Select "Add" to create a new security policy or select the name of the security policy to
edit it.
Configure the specific parameters of the policy by completing the required information in
the fields of each tab.
In the "Actions" tab, select "Log At Session End". This generates a traffic log entry for
the end of a session and logs drop and deny entries.
Note: Traffic and Security Logs are required to be forwarded to syslog servers.
In the "Log Forwarding" field, select a configured log forwarding profile.
Commit changes by selecting "Commit" in the upper-right corner of the screen.
Select "OK" when the confirmation dialog appears.

## 1.6 PANW-AG-000035 The Palo Alto Networks security platform must only enable User-ID on trusted zones. (Manual)

Level: CAT II

To deny User-ID on untrusted zones:
1. Go to Network \>\> Zones, select the name of the zone.
2. If the Zone is untrusted, In the Zone window, deselect (uncheck) the Enable User
Identification check box.
3. Select "OK".
4. Go to Network \>\> Network Profiles \>\> Interface Mgmt
5. Select "Add" to create a new profile or select the name of a profile to edit it.
6. In the "Interface Management Profile" window, deselect the "User-ID" check box
if it is selected.
7. Select "OK".
Note: This action precludes that particular Interface Management Profile from
supporting User-ID.
An interface does not need an Interface Management Profile to operate; only to be
managed on that interface.
1. Go Network \>\> Interfaces
2. Each interface is listed; note that there are four tabs - Ethernet, VLAN, Loopback,
and Tunnel.
3. Each type can have an Interface Management Profile applied to it.
4. View each interface that is in an untrusted security zone; if it has an Interface
Management Profile applied to it, the Interface Management Profile must be one
that does not have User-ID enabled.

## 1.7 PANW-AG-000036 The Palo Alto Networks security platform must disable WMI probing if it is not used. (Manual)

Level: CAT II

To disable WMI probing if it is not used:
1. Go to Device \>\> User Identification
2. On the "User Mapping" tab, in the "Palo Alto Networks User ID Agent" pane, view
the "Enable Probing" check box.
3. If it is selected, select the "Edit" icon in the upper-right corner of the pane.
4. In the "Palo Alto Networks User ID Agent Setup" window, in the "Client Probing"
tab, deselect the "Enable Probing" check box.

## 1.8 PANW-AG-000037 The Palo Alto Networks security platform must not enable the DNS proxy. (Manual)

Level: CAT II

Do not configure and enable the DNS Proxy capability.
Go to Network \>\> DNS Proxy
If there are no entries in the pane, then this capability has not been enabled.

## 1.9 PANW-AG-000038 The Palo Alto Networks security platform must be configured to prohibit or restrict the use of functions, ports, protocols, and/or services, as defined in the PPSM CAL and vulnerability assessments. (Manual)

Level: CAT II

To configure a security policy:
1. Go to Policies \>\> Security
2. Select "Add".
3. In the "Security Policy Rule" window, complete the required fields.
4. In the "General" tab, complete the "Name" and "Description" fields.
5. In the "Source" tab, complete the "Source Zone" and "Source Address" fields.
6. In the "User" tab, select "Any" or complete the "Source User" field; this is
completed if the policy performs the defined actions based on an individual user
or group of users. If using GlobalProtect with Host Information Profile (HIP)
enabled, select the "HIP Profiles" check box, and add the HIP Object or HIP
Profile.
7. In the "Destination" tab, complete the "Destination Zone" and "Destination
Address" fields.
8. In the "Applications" tab, select the authorized applications.
9. In the "Service/URL Category" tab, select application-default. To add a service,
select the "Service" check box, select "Add", and select a listed service or add a
new service or service group.
10. In the "Actions" tab, select either "Deny" or "Allow" (as required) as the resulting
action. Select the required Log Setting and Profile Settings as necessary.
11. Commit changes by selecting "Commit" in the upper-right corner of the screen.
12. Select "OK" when the confirmation dialog appears.

## 1.10 PANW-AG-000044 The Palo Alto Networks security platform that provides intermediary services for TLS must validate certificates used for TLS functions by performing RFC 5280-compliant certification path validation. (Manual)

Level: CAT II

To configure the Palo Alto Networks security platform to use an OCSP responder:
Go to Device \>\> Certificate Management \>\> OCSP Responder
Select "Add".
In the "OCSP Responder" window, enter the host name or IP address of the OCSP
responder.
Note: If the firewall itself is configured as an OCSP responder, the host name must
resolve to an IP address in the interface that the firewall uses for OCSP services.
To enable OCSP communication on the firewall:
1. Go to Device \>\> Setup \>\> Management
2. In the "Management Interface Settings" pane, select the "Edit" icon.
3. In the "Management Interface Settings" box, under "Services" check HTTP
OCSP to enable it.
4. Select "OK"
Optionally, to configure the device itself as an OCSP responder, add an Interface
Management Profile to the interface used for OCSP services.
1. Go to Network \>\> Network Profiles \>\> Interface Management
2. Select "Add" to create a new profile or click the name of an existing profile.
3. In the "Interface Management Profiles" window, under "Permitted Services",
check HTTP OCSP.
4. Select "OK".
Go to Network \>\> Interfaces
Select the name of the interface that the firewall will use for OCSP services.
Note: When the device itself as an OCSP responder, the OCSP Host Name must
resolve to an IP address in this interface.
In the "Interface" window, under Other Info, in the "Management Profile" field, select the
configured Management Profile.
1. Select "OK".
2. Commit changes by selecting "Commit" in the upper-right corner of the screen.
3. Select "OK" when the confirmation dialog appears.

## 1.11 PANW-AG-000047 The Palo Alto Networks security platform must protect against the use of internal systems for launching denial-of-service (DoS) attacks against external networks or endpoints. (Manual)

Level: CAT II

Configure either a Zone-Based Protection policy or a DoS Protection policy to protect
against DoS attacks originating from the enclave.
To configure a DoS Protection policy, perform the following:
1. Navigate to Objects \>\> Security Profiles \>\> DoS Protection.
2. Select "Add" to create a new profile.
3. In the "DoS Protection Profile" window, complete the required fields.
4. For the "Type", select "Classified".
5. In the "Flood Protection" tab, "SYN Flood" sub-tab, select the "SYN Flood" check
box and select either "Random Early Drop" (preferred in this case) or "SYN
Cookie"; complete the "Alarm Rate", "Activate Rate", "Max Rate", and "Block
Duration" fields.
6. In the "Flood Protection" tab, "UDP Flood" sub-tab, select the "UDP Flood" check
box; complete the "Alarm Rate", "Activate Rate", "Max Rate", and "Block
Duration" fields.
7. In the "Flood Protection" tab, "ICMP Flood" sub-tab, select the "ICMP Flood"
check box; complete the "Alarm Rate", "Activate Rate", "Max Rate", and "Block
Duration" fields.
8. In the "Flood Protection" tab, "ICMPv6 Flood" sub-tab, select the "ICMPv6 Flood"
check box; complete the "Alarm Rate", "Activate Rate", "Max Rate", and "Block
Duration" fields.
9. In the "Flood Protection" tab, "Other IP Flood" sub-tab, select the "Other IP
Flood" check box; complete the "Alarm Rate", "Activate Rate", "Max Rate", and
"Block Duration" fields.
10. In the "Resources Protection" tab, leave the "Maximum Concurrent Sessions"
check box unselected.
11. Select "OK".
12. Navigate to Policies \>\> DoS Protection.
13. Select "Add" to create a new policy.
14. In the "DoS Rule" window, complete the required fields.
15. In the "General" tab, complete the "Name" and "Description" fields.
16. In the "Source" tab, for "Zone", select the "Internal" zone, for "Source Address",
select "Any".
17. In the "Destination" tab, "Zone", select "External" zone, for "Destination Address",
select "Any".
18. In the "Option/Protection" tab:
19. For "Service", select "Any".
20. For "Action", select "Protect".
21. Select the "Classified" check box.
22. In the "Profile" field, select the configured DoS Protection profile for outbound
traffic.
23. In the "Address" field, select source-ip-only.
24. Commit changes by selecting "Commit" in the upper-right corner of the screen.
25. Select "OK" when the confirmation dialog appears.
To configure a Zone-Based Protection policy, perform the following:
1. Navigate to Network \>\> Network Profiles \>\> Zone Protection
2. Select "Add".
3. In the "Zone Protection Profile" window, complete the required fields.
4. In the "General" tab, complete the "Name" and "Description" fields.
5. In the "Flood Protection" tab, select the "SYN" check box, in the "Action" field,
select either "Random Early Drop" (preferred in this case) or "SYN Cookie";
complete the "Alert", "Activate", and "Maximum" fields.
6. In the "Flood Protection" tab, select the "ICMP" check box; complete the "Alert",
"Activate", and "Maximum" fields.
7. In the "Flood Protection" tab, select the "ICMPv6" check box; complete the
"Alert", "Activate", and "Maximum" fields.
8. In the "Flood Protection" tab, select the "Other IP" check box; complete the
"Alert", "Activate", and "Maximum" fields.
9. In the "Flood Protection" tab, select the "UDP" check box; complete the "Alert",
"Activate", and "Maximum" fields.
10. For each of the "Alert", "Activate", and "Maximum" fields, the appropriate values
depend on the expected traffic of the system.
11. In the "Reconnaissance Protection" tab, select the "TCP Port Scan", "Host
Sweep", and "UDP Port Scan" rows. In the "Action" field, select "Block". The
"Interval" and "Threshold" values can either remain as the default values or they
can be changed based on the specific traffic conditions of the network
(preferred).
In the "Packet Based Attack Protection" tab:
1. "TCP/IP Drop" sub-tab, select the "Spoofed IP address", and "Mismatched
overlapping TCP segment" check boxes.
2. In the "IP Option Drop" section, select the "Strict Source Routing", "Loose Source
Routing", "Timestamp", "Unknown", and "Malformed" check boxes.
3. The "Record Route", "Security", and "Stream ID" check boxes can remain
unchecked.
4. For the "Reject Non-SYN TCP" field, select "yes".
5. For the "Asymmetric Path" field, select "bypass".
6. "ICMP Drop" sub-tab, select the "ICMP Ping ID 0", "ICMP Fragment", "ICMP
Large Packet(\>1024)" check boxes.
7. The "Discard ICMP embedded with error message", "Suppress ICMP TTL
Expired Error", and "Suppress ICMP Frag Needed" boxes can remain
unchecked.
8. Since this requirement is specifically to prevent internal systems from launching
DoS attacks against other networks or endpoints, select the following from the
"ICMP Drop" sub-tab: "ICMP Ping ID 0", "ICMP Fragment", "ICMP Large
Packet(\>1024)", "Suppress ICMP TTL Expired Error", "Suppress ICMP Frag
Needed".
9. "IPv6 Drop" sub-tab, select the "Type 0 Routing Header", "IPv4 compatible
address", "Anycast source address", "Needless fragment header", "MTU in
ICMPv6 'Packet Too Big' less than 1280 bytes", "Hop-by-Hop extension",
"Routing extension", "Destination extension", "Invalid IPv6 options in extension
header", and "Non-zero reserved field" check boxes.
10. "ICMPv6" sub-tab, select the "ICMPv6 destination unreachable", "ICMPv6 packet
too big", "ICMPv6 time exceeded", "ICMPv6 parameter problem", and "ICMPv6
redirect" check boxes.
11. Select "OK".
Apply the Zone Protection Profile to any zone that includes egress interfaces to external
networks:
1. Navigate to Network \>\> Zones.
2. Select the zone to be configured.
3. In the "Zone" window, in the "Zone Protection Profile" window, select the
configured Zone Protection Profile.
4. Select "OK".
5. Commit changes by selecting "Commit" in the upper-right corner of the screen.
6. Select "OK" when the confirmation dialog appears.

## 1.12 PANW-AG-000049 The Palo Alto Networks security platform must block phone home traffic. (Manual)

Level: CAT II

1. Go to Objects \>\> Security Profiles \>\> Anti-Spyware.
2. Select the name of a configured Anti-Spyware Profile or select "Add" to create a
new one.
3. In the "Anti-Spyware Profile" window, in the "DNS Signatures" tab, in the Action
on "DNS queries" field, select "block" or "sinkhole".
4. If "sinkhole" is selected, complete the "Sinkhole IPv4" and "Sinkhole IPv6" fields.
Note: If DNS Sinkholing is used, the device and network must be configured to support
it.
If this is a new Anti-Spyware Profile, complete the required fields in all tabs.
1. Select "OK".
2. Use the Anti-Spyware Profile in a Security Policy;
3. Edit the Security Policy Rule that allows traffic from client hosts in the trust zone
to the untrust zone to include the sinkhole zone as a destination and attach the
Anti-spyware Profile. Select or configure a rule that allows traffic from the client
host zone to the untrust zone.
4. Go to Policies \>\> Security.
5. Select the appropriate existing policy rule or select "Add" to create a new one.
6. In the "Actions" tab in the "Profile Setting" section; in the "Profile Type" field,
select "Profiles". The window will change to display the different categories of
Profiles.
7. In the "Actions" tab in the "Profile Setting" section; in the "Anti-Spyware" field,
select the configured Anti-Spyware Profile.
8. Select "OK".
9. Commit changes by selecting "Commit" in the upper-right corner of the screen.
10. Select "OK" when the confirmation dialog appears.

## 1.13 PANW-AG-000050 The Palo Alto Networks security platform must deny outbound IP packets that contain an illegitimate address in the source address field. (Manual)

Level: CAT II

Create an anti-spoofing policy for each outgoing zone that drops any traffic when the
source IP does not match the list of allowed IP ranges for each outgoing zone.
1. Navigate to the “Zone Protection Profile” configuration screen.
2. Select the “Packet- Based Attack Protection” tab.
3. Select the “IP Drop” tab.
4. Check the “Spoofed IP Address” box.

## 1.14 PANW-AG-000051 The Palo Alto Networks security platform must deny network communications traffic by default and allow network communications traffic by exception (i.e., deny all, permit by exception). (Manual)

Level: CAT II

Do not configure any policies or rules that violate a deny-all, permit-by-exception policy.
Configure policies that allow traffic through the device based only on the mission and
system requirements.

## 1.15 PANW-AG-000052 The Palo Alto Networks security platform must terminate communications sessions after 15 minutes of inactivity. (Manual)

Level: CAT II

To configure the global values:
1. Go to Device \>\> Setup \>\> Session
2. In the "Session Timeouts" pane, select the "Edit" icon (the gear symbol in the
upper-right corner of the pane).
3. In the "TCP" field, enter "900".
4. Select "OK".
To configure application-specific values:
1. Go to Objects \>\> Applications
2. Select an application name to view additional details about the application.
3. To search for a specific application, enter the "application name" or "description"
in the "Search" field.
4. In the "Application" window, in the "Options" pane, in the "TCP Timeout" field,
select "Customize".
5. In the Application specific window, in the "TCP" and "UDP Timeout" fields, enter
"900" if the existing value is greater than "900". Many applications will not have
one of these two fields.
6. Select "OK".
7. Commit changes by selecting "Commit" in the upper-right corner of the screen.
8. Select "OK" when the confirmation dialog appears.

## 1.16 PANW-AG-000060 The Palo Alto Networks security platform must update malicious code protection mechanisms and signature definitions whenever new releases are available in accordance with organizational configuration management policy and procedures. (Manual)

Level: CAT II

If the device has authorized connectivity to the Palo Alto site, automatic updates can be
used.
1. To schedule automatic updates:
2. Go to Device \>\> Dynamic Updates.
3. Select the text to the right of Schedule.
4. In the "Applications and Threat Updates Schedule" Window; complete the
required information.
5. In the "Recurrence" field, select the desired frequency. If the update frequency is
Weekly, select which day of the week.
6. In the "Time" field, enter the time at which you want the device to check for
updates.
7. For the Action, select "Download and Install".
8. Select "OK".
9. Commit changes by selecting "Commit" in the upper-right corner of the screen.
10. Select "OK" when the confirmation dialog appears.
To retrieve the latest signatures:
1. Go to Device \>\> Dynamic Updates.
2. Select "Check Now" at the bottom of the page.
If the device does not have authorized connectivity to the Palo Alto site, a manual
process must be used. If manual updates are used, an administrator must obtain
updates from the Palo Alto Networks website and upload them from a workstation or
server to the device.
1. Go to Device \>\> Dynamic Updates.
2. Select "Upload" (at the bottom of the pane).
3. In the Select "Package Type" for the "Upload" window in the "Package Type"
field, select "anti-virus".
4. Browse to and select the appropriate file.
5. Select "OK".
6. Select "Install From File" (at the bottom of the pane).
7. In the "Select Package Type for Installation" window, select "antivirus".
8. Select "OK".
9. In the "Install Application and Threats From File" window, select the previously
uploaded file.
10. Select "OK".

## 1.17 PANW-AG-000062 The Palo Alto Networks security platform must drop malicious code upon detection. (Manual)

Level: CAT II

To create an Antivirus Profile:
1. Go to Objects \>\> Security Profiles \>\> Antivirus.
2. Select "Add".
3. In the "Antivirus Profile" window, complete the required fields.
4. Complete the "Name" and "Description" fields.
5. In the "Antivirus" tab, for all Decoders (SMTP, IMAP, POP3, FTP, HTTP, SMB
protocols) set the "Action" to “drop” or "reset-both".
6. Select "OK".
7. Use the Antivirus Profile in a Security Policy:
8. Go to Policies \>\> Security.
9. Select an existing policy rule or select "Add" to create a new one.
10. In the "Actions" tab in the "Profile Setting" section; in the "Profile Type" field,
select "Profiles". The window will change to display the different categories of
Profiles.
11. In the "Actions" tab in the "Profile Setting" section; in the "Antivirus" field, select
the configured Antivirus Profile.
12. Select "OK".
13. Commit changes by selecting "Commit" in the upper-right corner of the screen.
14. Select "OK" when the confirmation dialog appears.

## 1.18 PANW-AG-000063 The Palo Alto Networks security platform must delete or quarantine malicious code in response to malicious code detection. (Manual)

Level: CAT II

To create an Antivirus Profile:
1. Go to Objects \>\> Security Profiles \>\> Antivirus
2. Select "Add".
3. In the "Antivirus Profile" window, complete the required fields.
4. Complete the "Name" and "Description" fields.
5. In the "Antivirus" tab, for all Decoders (SMTP, IMAP, POP3, FTP, HTTP, SMB
protocols) set the "Action" to “drop” or "reset-both". This will drop the data stream
and create a log record.
6. Select "OK".
7. Use the Profile in a Security Policy:
8. Go to Policies \>\> Security
9. Select an existing policy rule or select "Add" to create a new one.
10. In the "Actions" tab in the "Profile Setting" section; in the "Profile Type" field,
select "Profiles". The window will change to display the different categories of
Profiles.
11. In the "Actions" tab in the "Profile Setting" section; in the "Antivirus" field, select
the configured Antivirus Profile.
12. Select "OK".
13. Commit changes by selecting "Commit" in the upper-right corner of the screen.
14. Select "OK" when the confirmation dialog appears.

## 1.19 PANW-AG-000064 The Palo Alto Networks security platform must send an immediate (within seconds) alert to the system administrator, at a minimum, in response to malicious code detection. (Manual)

Level: CAT II

The following is an example of how to configure the device to send messages to e-mail;
this is one option that meets the requirement. If sending messages to an SNMP server
or Syslog servers is used, follow the vendor guidance on how to configure that function.
To create an email server profile:
1. Go to Device \>\> Server Profiles \>\> Email
2. Select "Add".
3. In the Email Server Profile, enter the name of the profile.
4. Select "Add".
5. In the "Servers" tab, enter the required information.
6. In the "Name" field, enter the name of the Email server.
7. In the "Email Display Name" field, enter the name shown in the "From" field of the
email.
8. In the "From" field, enter the "From email address".
9. In the "To" field, enter the email address of the recipient.
10. In the "Additional Recipient" field, enter the email address of another recipient.
You can only add one additional recipient. To add multiple recipients, add the
email address of a distribution list.
11. In the "Gateway" field, enter the IP address or host name of the Simple Mail
Transport Protocol (SMTP) server used to send the email.
12. Select the "OK" button.
After you create the Server Profiles that define where to send your logs, you must
enable log forwarding.
Threat Logs-Enable forwarding of Threat logs by creating a Log Forwarding Profile
(Objects \>\> Log Forwarding) that specifies which severity levels you want to forward
and then adding it to the security policies for which you want to trigger the log
forwarding. A Threat log entry will only be created (and therefore forwarded) if the
associated traffic matches a Security Profile (Antivirus, Anti-spyware, Vulnerability, URL
Filtering, File Blocking, Data Filtering, or DoS Protection).
Configure the log-forwarding profile to select the logs to be forwarded to Email server.
1. Go to Objects \>\> Log forwarding
2. The "Log Forwarding Profile" window appears. Note: It has five columns.
3. In the "Name" Field, enter the name of the Log Forwarding Profile.
4. In the "Threat Settings" Section in the "Email" column, select the Email server
profile for forwarding threat logs to the configured server(s).
5. Select the "OK" button.
6. When the "Log Forwarding Profile" window disappears, the screen will show the
configured log-forwarding profile.
7. For Threat Logs, use the log forwarding profile in the security rules.
8. Go to Policies \>\> Security Rule.
9. Select the rule for which the log forwarding needs to be applied, which in this
case is the Security Policy that is used to detect malicious code (the "Profile"
column does display the Antivirus Profile symbol). Apply the log forwarding
profile to the rule.
10. In the "Actions" tab in the "Log Setting" section; in the "Log Forwarding" field,
select the log forwarding profile from drop-down list.
11. Note: The Log Forwarding field can only have one profile.
12. Commit changes by selecting "Commit" in the upper-right corner of the screen.
13. Select "OK" when the confirmation dialog appears.

## 1.20 PANW-AG-000065 The Palo Alto Networks security platform must automatically update malicious code protection mechanisms. (Manual)

Level: CAT II

Go to Device \>\> Dynamic Updates; select "Check Now" at the bottom of the page to
retrieve the latest signatures.
To schedule automatic signature updates. Note: The steps provided below do not
account for local change management policies.
1. Go to Device \>\> Dynamic Updates; select the text to the right of Schedule.
2. In the "Applications and Threat Updates Schedule" window; complete the
required information.
3. In the "Recurrence" field, select Daily.
4. In the "Time" field, enter the time at which you want the device to check for
updates.
5. For the Action, select "Download and Install".
6. Select "OK".
7. Commit changes by selecting "Commit" in the upper-right corner of the screen.
Select "OK" when the confirmation dialog appears.
If using Dynamic Updates is not possible due to mission requirements, implement a
manual process.

## 1.21 PANW-AG-000073 The Palo Alto Networks security platform must deny or restrict detected prohibited mobile code. (Manual)

Level: CAT II

To create an Antivirus Profile:
1. Go to Objects \>\> Security Profiles \>\> Antivirus
2. Select "Add".
3. In the "Antivirus Profile" window, complete the required fields.
4. Complete the "Name" and "Description" fields.
5. In the "Antivirus" tab, for all Decoders (SMTP, IMAP, POP3, FTP, HTTP, SMB
protocols), set the "Action" to “deny" or "reset-both”.
6. Select "OK".
Use the Profile in a Security Policy:
1. Go to Policies \>\> Security
2. Select an existing policy rule or select "Add" to create a new one.
3. In the "Actions" tab in the "Profile Setting" section; in the "Profile Type" field,
select "Profiles". The window will change to display the different categories of
Profiles.
4. In the "Actions" tab in the "Profile Setting" section; in the "Profile Type" field,
select Profiles. The window will change to display the different categories of
Profiles.
5. Select "OK".
6. Commit changes by selecting "Commit" in the upper-right corner of the screen.
7. Select "OK" when the confirmation dialog appears.

## 1.22 PANW-AG-000074 The Palo Alto Networks security platform must prevent the download of prohibited mobile code. (Manual)

Level: CAT II

To create an Antivirus Profile:
1. Go to Objects \>\> Security Profiles \>\> Antivirus
2. Select "Add".
3. In the "Antivirus Profile" window, complete the required fields.
4. Complete the "Name" and "Description" fields.
5. In the "Antivirus" tab, for all Decoders (SMTP, IMAP, POP3, FTP, HTTP, SMB
protocols), set the Action to "drop" or “reset-both”.
6. Select "OK".
Use the Profile in a Security Policy:
1. Go to Policies \>\> Security
2. Select an existing policy rule or select "Add" to create a new one.
3. In the "Actions" tab in the "Profile Setting" section; , in the "Profile Type" field,
select Profiles. The window will change to display the different categories of
Profiles.
4. In the "Actions" tab, in the "Profile Setting" section; in the "Antivirus" field, select
the configured Antivirus Profile.
5. Select "OK".
6. Commit changes by selecting "Commit" in the upper-right corner of the screen.
7. Select "OK" when the confirmation dialog appears.

## 1.23 PANW-AG-000078 The Palo Alto Networks security platform, if used as a TLS gateway/decryption point or VPN concentrator, must control remote access methods (inspect and filter traffic). (Manual)

Level: CAT II

These instructions explain the steps involved, but do not provide specific details since
the exact policies and expected traffic are not known.
Go to Policies \>\> Security
Select "Add".
In the "Security Policy Rule" window, complete the required fields.
Configure the Security Policy in accordance with the policy for the resulting decrypted
traffic.
Commit changes by selecting "Commit" in the upper-right corner of the screen.
Select "OK" when the confirmation dialog appears.

## 1.24 PANW-AG-000079 The Palo Alto Networks security, if used as a TLS gateway/decryption point or VPN concentrator, must provide the capability to immediately disconnect or disable remote access to the information system. (Manual)

Level: CAT II

These instructions explain the steps involved but do not provide specific details since
the exact policies and expected traffic are not known.
Go to Policies \>\> Security
Select "Add".
In the "Security Policy Rule" window, complete the required fields.
1. Configure the Security Policy in accordance with the enclave's or system's policy
for the resulting decrypted traffic.
2. For any traffic that violates the enclave policy, configure the Security Policy rule
to deny the traffic.
3. In the "Security Policy Rule" window, in the "Actions" tab, in the "Action Setting"
section, select "deny".
4. For any traffic that is allowed, configure the Security Policy Rule to allow the
traffic and apply Antivirus and Vulnerability Protection Profiles.
5. In the "Security Policy Rule" window, in the "Actions" tab, in the "Action Setting"
section, select "allow".
6. In the "Security Policy Rule" window, in the "Actions" tab, in the "Profiles Setting"
section, select the necessary Profiles.
7. Commit changes by selecting "Commit" in the upper-right corner of the screen.
8. Select "OK" when the confirmation dialog appears.

## 1.25 PANW-AG-000080 To protect against data mining, the Palo Alto Networks security platform must detect and prevent SQL and other code injection attacks launched against data storage objects, including, at a minimum, databases, database records, queries, and fields. (Manual)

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
11. In the "Host type" field, select "server".
12. Select the check boxes above the "CVE" and "Vendor ID" boxes.
13. In the "Severity" section, select the "critical", "high", and "medium" check boxes.
14. Select "OK".
15. In the "Vulnerability Protection Profile" window, select the configured rule, then
select "OK".
Add a second rule that alerts on low and informational threats.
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
7. Select "OK" when the confirmation dialog appears.

## 1.26 PANW-AG-000081 To protect against data mining, the Palo Alto Networks security platform must detect and prevent code injection attacks launched against application objects including, at a minimum, application URLs and application code. (Manual)

Level: CAT II

Create and apply a Vulnerability Protection Profile to protect application assets by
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
11. In the "Host type" field, select "server".
12. Select the check boxes above the "CVE" and "Vendor ID" boxes.
13. In the "Severity" section, select the "critical", "high", and "medium" check boxes.
14. Select "OK".
15. In the "Vulnerability Protection Profile" window, select the configured rule, then
select "OK".
Add a second rule that alerts on low and informational threats.
Apply the Vulnerability Protection Profile to the Security Policy Rules permitting traffic to
the applications.
1. Go to Policies \>\> Security
2. Select an existing policy rule or select "Add" to create a new one.
3. In the "Actions" tab in the "Profile Setting" section; in the "Profile Type" field,
select "Profiles". The window will change to display the different categories of
Profiles.
4. In the "Actions" tab in the "Profile Setting" section; in the "Vulnerability
Protection" field, select the configured Vulnerability Protection Profile.
5. Select "OK".
6. Commit changes by selecting "Commit" in the upper-right corner of the screen.
7. Select "OK" when the confirmation dialog appears.

## 1.27 PANW-AG-000094 The Palo Alto Networks security platform must off-load audit records onto a different system or media than the system being audited. (Manual)

Level: CAT II

Create a syslog server profile:
1. Go to Device \>\> Server Profiles \>\> Syslog
2. Select "Add".
3. In the Syslog Server Profile, enter the name of the profile.
4. Select "Add".
5. In the "Servers" tab, enter the required information.
6. Name: Name of the syslog server
7. Server: Server IP address where the logs will be forwarded to
8. Port: Default port 514
9. Facility: Select from the drop-down list.
10. Select the "OK" button.
After the Server Profiles are created that define where to send the logs, enable log
forwarding.
The way forwarding is enabled depends on the log type:
Traffic Logs-Enable forwarding of Traffic logs by creating a Log Forwarding Profile
(Objects \>\> Log Forwarding) and adding it to the security policies you want to trigger
the log forwarding. Only traffic that matches a specific rule within the security policy will
be logged and forwarded.
Configure the log-forwarding profile to select the logs to be forwarded to syslog server.
1. Go to Objects \>\> Log forwarding
2. The "Log Forwarding Profile" window appears. Note that it has five columns.
3. In the "Syslog" column, select the syslog server profile for forwarding threat logs
to the configured server(s).
4. Select the "OK" button.
When the "Log Forwarding Profile" window disappears, the screen will show the
configured log-forwarding profile.
Threat Logs-Enable forwarding of Threat logs by creating a Log Forwarding Profile
(Objects \>\> Log Forwarding) that specifies which severity levels you want to forward
and then adding it to the security policies for which you want to trigger the log
forwarding. A Threat log entry will only be created (and therefore forwarded) if the
associated traffic matches a Security Profile (Antivirus, Anti-spyware, Vulnerability, URL
Filtering, File Blocking, Data Filtering, or DoS Protection).
Configure the log-forwarding profile to select the logs to be forwarded to syslog server.
1. Go to Objects \>\> Log forwarding
2. The "Log Forwarding Profile" window appears. Note that it has five columns. In
the "Syslog" column, select the syslog server profile for forwarding threat logs to
the configured server(s).
3. Select the "OK" button.
When the Log Forwarding Profile window disappears, the screen will show the
configured log-forwarding profile.
System Logs-Enable forwarding of System logs by specifying a Server Profile in the log
settings configuration.
1. Go to Device \>\> Log Settings \>\> System
2. The list of severity levels is displayed.
3. You must select a Server Profile for each severity level you want to forward.
4. Select each severity level in turn; with each selection, the Log "Systems -
Setting" window will appear.
5. In the "Log Systems - Setting" window, in the "Syslog" drop-down box, select the
configured Server Profile.
6. Select the "OK" button.
Config Logs-Enable forwarding of Config logs by specifying a Server Profile in the log
settings configuration:
1. Go to Device \>\> Log Settings \>\> Config
2. Select the "Edit" icon (the gear symbol in the upper-right corner of the pane).
3. In the "Log Settings Config" window, in the "Syslog" drop-down box, select the
configured Server Profile.
4. Select the "OK" button.
For Traffic Logs and Threat Logs, use the log forwarding profile in the security rules:
1. Go to Policies \>\> Security Rule
2. Select the rule for which the log forwarding needs to be applied. Apply the
security profiles to the rule.
3. Go to Actions \>\> Log forwarding
4. Select the log forwarding profile from drop-down list.
5. Commit changes by selecting "Commit" in the upper-right corner of the screen.
6. Select "OK" when the confirmation dialog appears.

## 1.28 PANW-AG-000101 The Palo Alto Networks security platform being used for TLS/SSL decryption using PKI-based user authentication must only accept end entity certificates issued by DoD PKI or DoD-approved PKI Certificate Authorities (CAs) for the establishment of protected sessions. (Manual)

Level: CAT II

Import the intermediate CA certificates.
1. To load a CA certificate on the Palo Alto Networks firewall:
2. Go to Device \>\> Certificate Management \>\> Certificates
3. On the "Device Certificate" tab, select "Import".
4. In the "Import Certificate" window, complete the required information.
5. In the "Certificate Name" field, enter the name of the certificate.
6. In the "Certificate File" field, select "Browse", then browse to and select the
appropriate file.
7. In the "File Format" field, select "Base64 Encoded Certificate (PEM)".
8. Select "OK".
Create a Client Certificate Profile:
1. Go to Device \>\>Certificate Management\>\> Certificate Profile
2. Select "Add".
3. In the Certificate Profile, complete the required fields.
4. In the "Name" field, enter the name of the Certificate Profile.
5. In the "Username" field, select "Subject".
6. Note: The adjacent field will contain common-name.
7. Add all of the DoD Intermediate Certificates.
8. Select the "Use OCSP" check box.
9. Select the "Block session if certificate status is unknown" check box.
10. Select the "Block session if certificate status cannot be retrieved within timeout".
Create an Authentication Profile:
1. Go to Device \>\> Authentication Profile
2. Select, "Add".
3. In the "Authentication Profile" window, complete the required fields.
4. In the "Authentication" field, add either "RADIUS" or "LDAP" based on the local
requirements.
5. In the Server Profile filed, select the server profile for the authentication server.

## 1.29 PANW-AG-000102 The Palo Alto Networks security platform must protect against denial-of-service (DoS) attacks from external sources. (Manual)

Level: CAT I

Configure either a Zone-Based protection policy or a DoS protection policy. Zone
protections are, at a minimum, applied on each ingress interface.
To configure a Zone-Based protection policy, perform the following:
1. Navigate to Network \>\> Network Profiles \>\> Zone Protection and select "Add".
2. In the "Zone Protection Profile" window, complete the required fields.
3. In the "General" tab, complete the "Name" and "Description" fields.
4. Configure Flood Protection:
5. a. In the "Flood Protection" tab, select the "Syn" check box, in the "Action" field,
select either "Random Early Drop" (preferred in this case) or "SYN Cookie";
complete the "Alert", "Activate", and "Maximum" fields.
6. b. In the "Flood Protection" tab, select the "ICMP" check box; complete the
"Alert", "Activate", and "Maximum" fields.
7. c. In the "Flood Protection" tab, select the "ICMPv6" check box; complete the
"Alert", "Activate", and "Maximum" fields.
8. d. In the "Flood Protection" tab, select the "Other IP" check box; complete the
"Alert", "Activate", and "Maximum" fields.
9. e. In the "Flood Protection" tab, select the "UDP" check box; complete the "Alert",
"Activate", and "Maximum" fields.
10. f. For each of the "Alert", "Activate", and "Maximum" fields, the appropriate
values depends on the expected traffic of the system.
11. Configure Reconnaissance Protection:
12. a. In the "Reconnaissance Protection" tab, select the "TCP Port Scan", "Host
Sweep", and "UDP Port Scan" rows.
13. b. Select the action of Block IP.
14. c. The Interval and Threshold values can either remain as the default values or
they can be changed based on the specific traffic conditions of the network.
15. Configure Packet Based Attack Protection settings:
16. a. Select the "Packet Based Attack Protection" tab and select the following at a
minimum.
17. b. IP Drop tab: Select the "Spoofed IP address", "Strict Source Routing", "Loose
Source Routing", "Unknown", and "Malformed".
18. c. TCP Drop tab: Select "Mismatched overlapping TCP segment" and "TCP
Timestamp", and for the "Reject Non-SYN TCP" field, select "yes". For the
"Asymmetric Path" field, select "bypass".
19. d. ICMP Drop tab: Select the "ICMP Ping ID 0, ICMP Fragment", and "ICMP
Large Packet(\>1024)" check-boxes. The "Suppress ICMP TTL Expired Error"
and "Suppress ICMP Frag Needed" check-boxes can remain unchecked unless
this profile will be applied to an internal or DMZ.
20. e. IPv6 Drop tab: Select the "Type 0 Routing Header", "IPv4 compatible
address", "Anycast source address", "Needless fragment header", "MTU in
ICMPv6 'Packet Too Big' less than 1280 bytes", "Hop-by-Hop extension",
"Routing extension", "Destination extension", "Invalid IPv6 options in extension
header", and "Non-zero reserved field" check-boxes.
21. f. In the "ICMPv6" tab, select the "ICMPv6 destination unreachable", "ICMPv6
packet too big", "ICMPv6 time exceeded", "ICMPv6 parameter problem", and
"ICMPv6 redirect" check-boxes.
22. g. Click "OK".
23. Apply the Zone Protection Profile to any zone that includes ingress interfaces to
external networks:
24. a. Select Network \>\> Zones and select the ingress zone.
25. b. In the "Zone" window, in the "Zone Protection Profile" window, select the
configured Zone Protection Profile.
26. c. Click "OK".
27. d. Select Network \>\> Zones and select the DMZ zone.
28. e. In the "Zone" window, in the "Zone Protection Profile" window, select the
configured Zone Protection Profile.
29. f. Click "OK".
30. Commit the changes.
To configure a DoS Protection policy:
1. Navigate to Objects \>\> Security Profiles \>\> DoS Protection.
2. Select "Add" to create a new profile.
3. In the "DoS Protection Profile" window, complete the required fields. For the
"Type", select "Classified".
4. Configure Flood Protection by enabling each type of flood protection and
configuring the following at a minimum:
5. a. SYN Flood tab: Select "SYN Cookie" as the action.
6. b. UDP Flood tab: Select "UDP Flood and complete the "Alarm Rate", "Activate
Rate", "Max Rate", and "Block Duration" fields.
7. c. ICMP Flood tab: Select "ICMP Flood" and complete the "Alarm Rate",
"Activate Rate", "Max Rate", and "Block Duration" fields.
8. d. ICMPv6 Flood tab: Select "ICMPv6 Flood" and complete the "Alarm Rate",
"Activate Rate", "Max Rate", and "Block Duration" fields.
9. e. Other IP Flood tab: Select "Other IP Flood" check box and complete the
"Alarm Rate", "Activate Rate", "Max Rate", and "Block Duration" fields.
10. Configure Resources Protection in the Resources Protection tab with the
following settings:
11. a. Select "Maximum Concurrent Sessions".
12. b. Complete the "Max Concurrent Sessions" field. If the DoS profile type is
aggregate, this limit applies to the entire traffic hitting the DoS rule on which the
DoS profile is applied.
13. c. Click "OK", and then click "Commit".
14. Create a DoS protection policy.
15. a. Navigate to Policies \>\> DoS Protection and select "Add" to create a new
policy.
16. b. In the "DoS Rule" Window, complete the required fields.
17. c. In the "General" tab, complete the "Name" and "Description" fields.
18. d. In the "Source" tab, for "Zone", select the "External zone", and for "Source
Address", select "Any".
19. e. In the "Destination" tab, "Zone", select "Internal zone", and for "Destination
Address", select "Any".
20. f. In the "Option/Protection" tab, for "Service", select "Any", and for "Action",
select "Protect".
21. g. Select the "Classified" check-box.
22. h. In the "Profile" field, select the configured DoS Protection profile for the
inbound traffic.
23. i. In the "Address" field, select destination-ip-only.
24. j. Click "OK", and then click "Commit".

## 1.30 PANW-AG-000105 The Palo Alto Networks security platform must use a Vulnerability Protection Profile that blocks any critical, high, or medium threats. (Manual)

Level: CAT II

1. To add a Vulnerability Protection Profile:
2. Go to Objects \>\> Security Profiles \>\> Vulnerability Protection
3. Select "Add".
4. In the "Vulnerability Protection Profile" window, complete the required fields.
5. In the "Name" field, enter the name of the Vulnerability Protection Profile.
6. In the "Description" field, enter the description of the Vulnerability Protection
Profile.
7. In the "Rules" tab, select "Add".
8. In the "Vulnerability Protection Rule" window,
9. In the "Rule Name" field, enter the Rule name,
10. In the "Threat Name" field, enter "any" (this will match all signatures),
11. In the "Action" field, select "block".
12. In the "Host type" field, select "any",
13. Select the checkboxes above the "CVE" and "Vendor ID" boxes.
14. In the "Severity" section, select the "critical", "high", and "medium" check boxes.
15. Select "OK".
16. In the "Vulnerability Protection Profile" window, select the configured rule, then
select "OK".
Use the Profile in a Security Policy:
1. Go to Policies \>\> Security
2. Select an existing policy rule or select "Add" to create a new one.
3. In the "Actions" tab in the "Profile Setting" section; in the "Profile Type" field,
select "Profiles". The window will change to display the different categories of
Profiles.
4. In the "Actions" tab in the "Profile Setting" section; in the "Vulnerability
Protection" field, select the configured Vulnerability Protection Profile.
5. Select "OK".
6. Commit changes by selecting "Commit" in the upper-right corner of the screen.
7. Select "OK" when the confirmation dialog appears.

## 1.31 PANW-AG-000107 The Palo Alto Networks security platform must only allow incoming communications from organization-defined authorized sources forwarded to organization-defined authorized destinations. (Manual)

Level: CAT II

To create or edit a Security Policy:
1. Go to Policies \>\> Security.
2. Select "Add" to create a new security policy, or select the name of the security
policy to edit it.
3. Configure the specific parameters of the policy by completing the required
information in the fields of each tab.
4. Commit changes by selecting "Commit" in the upper-right corner of the screen.
5. Select "OK" when the confirmation dialog appears.

## 1.32 PANW-AG-000109 The Palo Alto Networks security platform must identify and log internal users associated with prohibited outgoing communications traffic. (Manual)

Level: CAT II

User-ID can integrate with the enclave's systems using different methods; therefore, the
exact configuration is dependent on the method chosen.
Determine which method User-ID will use to integrate with the enclave's systems -
Server Monitoring, Client Probing, Syslog User-ID Agent, Terminal Services Agent, or
Captive Portal.
Configure how groups and users are retrieved from the directory and which users
groups are to be included in policies.
Configure the Security Policies that controls traffic from client hosts in the trust zone to
the untrust zone.
1. Go to Policies \>\> Security
2. Select "Add" to create a new policy or select the Name of the Policy to edit it.
3. In the "Security Policy Rule" window, complete the required fields.
4. In the "General" tab, complete the "Name" and "Description" fields.
5. In the "Source" tab, complete the "Source Zone" and "Source Address" fields.
6. In the "User" tab, select "any".
7. In the "Destination" tab, complete the "Destination Zone" and "Destination
Address" fields.
8. In the "Applications" tab, select the authorized applications.
9. In the "Service/URL Category" tab, select "application-default".
10. To add a service, select the "Service" check box, select "Add" and select a listed
service or add a new service or service group.
11. In the "Actions" tab, select either "Deny" or "Allow (as required)" as the resulting
action.
12. Select the required Log Setting and Profile Settings as necessary.
13. Commit changes by selecting "Commit" in the upper-right corner of the screen.
14. Select "OK" when the confirmation dialog appears.

## 1.33 PANW-AG-000111 The Palo Alto Networks security platform must be configured to integrate with a system-wide intrusion detection system. (Manual)

Level: CAT III

To create a NetFlow Server Profile:
1. Go to Device \>\> Server Profiles \>\> NetFlow
2. Select "Add".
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
same for Ethernet, VLAN, Loopback, and Tunnel interfaces.
1. Go to Network \>\> Interfaces \>\> Ethernet
2. Select the interface that the traffic traverses.
3. In the "Ethernet Interface" window, in the "Netflow Profile" field, select the
configured Netflow Profile.
4. Select "OK".
5. Commit changes by selecting "Commit" in the upper-right corner of the screen.
6. Select "OK" when the confirmation dialog appears.

## 1.34 PANW-AG-000112 The Palo Alto Networks security platform must detect use of network services that have not been authorized or approved by the ISSM and ISSO, at a minimum. (Manual)

Level: CAT II

To create or edit a Security Policy:
1. Go to Policies \>\> Security
2. Select "Add" to create a new security policy, or select the name of the security
policy to edit it.
3. Configure the specific parameters of the policy by completing the required
information in the fields of each tab.
4. Commit changes by selecting "Commit" in the upper-right corner of the screen.
5. Select "OK" when the confirmation dialog appears.

## 1.35 PANW-AG-000113 The Palo Alto Networks security platform must generate a log record when unauthorized network services are detected. (Manual)

Level: CAT II

To configure a Security Policy to log denied traffic:
1. Go to Policies \>\> Security
2. Select "Add" to create a new security policy, or select the name of the security
policy to edit it.
3. Configure the specific parameters of the policy by completing the required
information in the fields of each tab.
4. In the "Actions" tab, select the Log forwarding profile and select "Log at Session
End".
5. "Log at Session Start" may be selected under specific circumstances, but "Log at
Session End" is preferred.
6. Commit changes by selecting "Commit" in the upper-right corner of the screen.
7. Select "OK" when the confirmation dialog appears.

## 1.36 PANW-AG-000114 The Palo Alto Networks security platform must generate an alert to, at a minimum, the ISSO and ISSM when unauthorized network services are detected. (Manual)

Level: CAT II

Configure a Server Profile for use with Log Forwarding Profile(s); if email is used, the
ISSO and ISSM must be recipients.
1. To create an email server profile:
2. Go to Device \>\> Server Profiles \>\> Email
3. Select "Add".
4. In the Email Server Profile, enter the name of the profile.
5. Select "Add".
6. In the "Servers" tab, enter the required information:
7. In the "Name" field, enter the name of the Email server
8. In the "Email Display Name" field, enter the name shown in the "From" field of the
email.
9. In the "From" field, enter the From email address.
10. In the "To" field, enter the email address of the recipient.
11. In the "Additional Recipient" field, enter the email address of another recipient.
Only one additional recipient can be added. To add multiple recipients, add the
email address of a distribution list.
12. In the "Gateway" field, enter the "IP address" or "host name" of the Simple Mail
Transport Protocol (SMTP) server used to send the email.
13. Select the "OK" button.
Configure a Log Forwarding Profile:
1. Go to Objects \>\> Log Forwarding
2. Go to Policies \>\> Security
3. Select "Add" to create a new security policy or select the name of the security
policy to edit it.
4. Configure the specific parameters of the policy by completing the required
information in the fields of each tab.
5. In the "Actions" tab, select the Log forwarding profile and select "Log at Session
End".
6. "Log at Session Start" may be selected under specific circumstances, but "Log at
Session End" is preferred.
7. Commit changes by selecting "Commit" in the upper-right corner of the screen.
8. Select "OK" when the confirmation dialog appears.

## 1.37 PANW-AG-000115 The Palo Alto Networks security platform must continuously monitor inbound communications traffic crossing internal security boundaries. (Manual)

Level: CAT II

The network architecture diagrams must identify where traffic crosses from one internal
zone to another. The specific security policy is based on the authorized endpoints,
applications, and protocols.
To create or edit a Security Policy:
1. Go to Policies \>\> Security
2. Select "Add" to create a new security policy, or select the name of the security
policy to edit it.
3. Configure the specific parameters of the policy by completing the required
information in the fields of each tab.
4. Commit changes by selecting "Commit" in the upper-right corner of the screen.
5. Select "OK" when the confirmation dialog appears.

## 1.38 PANW-AG-000116 The Palo Alto Networks security platform must continuously monitor outbound communications traffic crossing internal security boundaries. (Manual)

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
5. Select "OK" when the confirmation dialog appears.

## 1.39 PANW-AG-000118 The Palo Alto Networks security platform must generate an alert to, at a minimum, the ISSO and ISSM when threats identified by authoritative sources (e.g., IAVMs or CTOs) are detected. (Manual)

Level: CAT II

Configure a Server Profile for use with Log Forwarding Profile(s); if email is used, the
ISSO and ISSM must be recipients.
To create an email server profile:
1. Go to Device \>\> Server Profiles \>\> Email
2. Select "Add".
3. In the Email Server Profile, enter the name of the profile.
4. Select "Add".
5. In the "Servers" tab, enter the required information:
6. In the "Name" field, enter the name of the Email server
7. In the "Email Display Name" field, enter the name shown in the From field of the
email.
8. In the "From" field, enter the From email address.
9. In the "To" field, enter the email address of the recipient.
10. In the "Additional Recipient" field, enter the email address of another recipient.
Only one additional recipient can be added. To add multiple recipients, add the
email address of a distribution list.
11. In the "Gateway" field, enter the IP address or host name of the Simple Mail
Transport Protocol (SMTP) server used to send the email.
12. Select the "OK" button.
Configure a Log Forwarding Profile:
1. Go to Objects \>\> Log Forwarding
2. Go to Policies \>\> Security
3. Select "Add" to create a new security policy or select the name of the security
policy to edit it.
4. Configure the specific parameters of the policy by completing the required
information in the fields of each tab.
5. In the "Actions" tab, select the Log forwarding profile and select "Log at Session
End". "Log at Session Start" may be selected under specific circumstances, but
"Log at Session End" is preferred.
6. Commit changes by selecting "Commit" in the upper-right corner of the screen.
7. Select "OK" when the confirmation dialog appears.

## 1.40 PANW-AG-000119 The Palo Alto Networks security platform must generate an alert to, at a minimum, the ISSO and ISSM when rootkits or other malicious software which allows unauthorized privileged access is detected. (Manual)

Level: CAT II

This requires the use of an Antivirus Profile, an Anti-spyware Profile, and a Vulnerability
Protection Profile.
Configure a Server Profile for use with Log Forwarding Profile(s); if email is used, the
ISSO and ISSM must be recipients.
Configure a Log Forwarding Profile:
1. Go to Objects \>\> Log Forwarding
2. Configure an Antivirus Profile, an Anti-spyware Profile, and a Vulnerability
Protection Profile in turn. Note: A custom Anti-spyware Profile or the Strict Anti-
spyware Profile must be used instead of the Default Anti-spyware Profile. The
selected Anti-spyware Profile must use the block action at the critical, high, and
medium severity threat levels.
3. Use the Antivirus Profile, Anti-spyware Profile, and the Vulnerability Protection
Profile in a Security Policy that filters traffic to Internal and DMZ zones;
4. Go to Policies \>\> Security
5. Select an existing policy rule or select "Add" to create a new one.
6. In the "Actions" tab in the "Profile Setting" section; in the "Profile Type" field,
select "Profiles". The window will change to display the different categories of
Profiles.
7. In the "Actions" tab in the "Profile Setting" section; in the "Antivirus" field, select
the configured Antivirus Profile.
8. In the "Actions" tab in the "Profile Setting" section; in the "Anti-spyware" field,
select the configured or Strict Anti-spyware Profile.
9. In the "Actions" tab in the "Profile Setting" section; in the "Vulnerability
Protection" field, select the configured Vulnerability Protection Profile.
10. In the "Actions" tab in the "Log Setting" section, select "Log At Session End".
This generates a traffic log entry for the end of a session and logs drop and deny
entries.
11. In the "Actions" tab in the "Log Setting" section; in the "Log Forwarding field",
select the log forwarding profile from drop-down list.
12. Select "OK".
13. Commit changes by selecting "Commit" in the upper-right corner of the screen.
14. Select "OK" when the confirmation dialog appears.

## 1.41 PANW-AG-000120 The Palo Alto Networks security platform must generate an alert to, at a minimum, the ISSO and ISSM when rootkits or other malicious software that allows unauthorized nonprivileged access is detected. (Manual)

Level: CAT II

This requires the use of an Antivirus Profile, an Anti-spyware Profile, and a Vulnerability
Protection Profile.
1. Configure a Server Profile for use with Log Forwarding Profile(s); if email is used,
the ISSO and ISSM must be recipients.
2. Configure a Log Forwarding Profile:
3. Go to Objects \>\> Log Forwarding.
4. Configure an Antivirus Profile, an Anti-spyware Profile, and a Vulnerability
Protection Profile in turn.
Note: A custom Anti-spyware Profile or the Strict Anti-spyware Profile must be used
instead of the Default Anti-spyware Profile. The selected Anti-spyware Profile must use
the block action at the critical, high, and medium severity threat levels.
Use the Antivirus Profile, Anti-spyware Profile, and Vulnerability Protection Profile in a
Security Policy that filters traffic to Internal and DMZ zones:
1. Go to Policies \>\> Security.
2. Select an existing policy rule or select "Add" to create a new one.
3. In the "Actions" tab in the "Profile Setting" section, in the "Profile Type" field,
select "Profiles". The window will change to display the different categories of
Profiles.
4. In the "Actions" tab in the "Profile Setting" section, in the "Antivirus" field, select
the configured Antivirus Profile.
5. In the "Actions" tab in the "Profile Setting" section, in the "Anti-spyware" field,
select the configured or Strict Anti-spyware Profile.
6. In the "Actions" tab in the "Profile Setting" section, in the "Vulnerability
Protection" field, select the configured Vulnerability Protection Profile.
7. In the "Actions" tab in the "Log Setting" section, select "Log At Session End".
This generates a traffic log entry for the end of a session and logs drop and deny
entries.
8. In the "Actions" tab in the "Log Setting" section, in the "Log Forwarding" field,
select the log forwarding profile from the drop-down list.
9. Select "OK".
10. Commit changes by selecting "Commit" in the upper-right corner of the screen.
11. Select "OK" when the confirmation dialog appears.

## 1.42 PANW-AG-000121 The Palo Alto Networks security platform must generate a log record that can be used to send an alert to, at a minimum, the information system security officer (ISSO) and information system security manager (ISSM) when denial-of-service (DoS) incidents are detected. (Manual)

Level: CAT II

Configure a Log Forwarding Profile:
1. Go to Objects \>\> Log Forwarding.
2. Go to Policies \>\> DoS Protection.
3. Select "Add" to create a new policy or select the Name of the Policy to edit it.
4. In the "DoS Rule" Window, complete the required fields.
5. In the "Option/Protection" tab, in the "Log Forwarding" field, select the configured
Log Forwarding Profile.
6. Select "OK".
7. Commit changes by selecting "Commit" in the upper-right corner of the screen.
8. Select "OK" when the confirmation dialog appears.
Alternately, a Zone Protection Profile can be used either instead of or in addition to a
DoS Protection Policy.
1. Go to Network\>\>Zone.
2. Select “Add” or select an existing Zone.
3. In the Zone window, in the Zone Protection Profile field, select or create a Zone
Protection Profile.
4. Configure the applicable fields in the Flood Protection, Reconnaissance
Protection, and Packet Based Attack Protection as needed.
5. In the Zone window, in the Log Setting field, select a configured log forwarding
profile.
6. Commit changes by selecting "Commit" in the upper-right corner of the screen.
7. Select "OK" when the confirmation dialog appears.
8.

## 1.43 PANW-AG-000122 The Palo Alto Networks security platform must generate an alert to, at a minimum, the ISSO and ISSM when new active propagation of malware infecting DoD systems or malicious code adversely affecting the operations and/or security of DoD systems is detected. (Manual)

Level: CAT II

Configure a Server Profile for use with Log Forwarding Profile(s); if email is used, the
ISSO and ISSM must be recipients.
Configure a Log Forwarding Profile:
1. Go to Objects \>\> Log Forwarding
2. Go to Objects \>\> Security Profiles \>\> Antivirus
3. Select "Add" to create a new Antivirus Profile or select the name of the profile to
edit it.
Use the Antivirus Profile in a Security Policy:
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
10. Select "OK" when the confirmation dialog appears.

## 1.44 PANW-AG-000127 The Palo Alto Networks security platform must block traceroutes and ICMP probes originating from untrusted networks (e.g., ISP and other non-DoD networks). (Manual)

Level: CAT II

Although the default inter-zone Security Policy will deny this traffic, a specific Security
Policy should be used.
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
9. For the "Destination Zone" field, select the internal and DMZ zones. Note: The
exact number and name of zones are specific to the network.
10. For the "Destination Address" field, select "any".
11. In the "Applications" tab, select "icmp", "ipv6-icmp", "traceroute".
12. In the "Actions tab", select "Deny" as the resulting action. Select the required Log
Setting and Profile Settings as necessary.
13. Commit changes by selecting "Commit" in the upper-right corner of the screen.
14. Select "OK" when the confirmation dialog appears.

## 1.45 PANW-AG-000141 The Palo Alto Networks security platform providing encryption intermediary services must implement NIST FIPS-validated cryptography to generate cryptographic hashes. (Manual)

Level: CAT II

Power off the device by unplugging it from the electrical outlet.
Connect a console cable from the console port to a computer serial port, and use a
terminal program to connect to the Palo Alto Networks device.
The serial parameters are "9600 baud", "8 data bits", "no parity", and "1 stop bit".
A USB to serial adapter will be necessary if the computer does not have a serial port.
During the boot sequence, this message will appear:
Autoboot to default partition in 5 seconds.
Enter

```text
"maint" to boot to "maint" partition.
```

Enter

```text
"maint" to enter maintenance mode.
```

Press "Enter", and the "Maintenance Recovery tool" menu will appear.
Select "Set FIPS Mode" (or fips-cc for later versions) from the menu; once the device
has finished rebooting, it will be in FIPS mode.
Note: This will remove all installed licenses and disable the serial port.

## 1.46 PANW-AG-000143 The Palo Alto Networks security platform, if used for TLS/SSL decryption, must use NIST FIPS-validated cryptography to implement encryption. (Manual)

Level: CAT II

Power off the device by unplugging it from the electrical outlet.
Connect a console cable from the console port to a computer serial port, and use a
terminal program to connect to the Palo Alto Networks device.
The serial parameters are "9600 baud", "8 data bits", "no parity", and "1 stop bit".
A USB to serial adapter will be necessary if the computer does not have a serial port.
During the boot sequence, this message will appear:
Autoboot to default partition in 5 seconds.
Enter

```text
"maint" to boot to "maint" partition.
```

Enter

```text
"maint" to enter maintenance mode.
```

Press "Enter", and the "Maintenance Recovery tool" menu will appear.
Select "Set FIPS Mode" (or fips-cc for later versions) from the menu; once the device
has finished rebooting, it will be in FIPS mode.
Note: This will remove all installed licenses and disable the serial port.

## 1.47 PANW-AG-000144 The Palo Alto Networks security platform must, at a minimum, off-load threat and traffic log records onto a centralized log server in real time. (Manual)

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
10. Select the "OK" button.
After you create the Server Profiles that define where to send the logs, log forwarding
must be enabled.
The way forwarding is enabled depends on the log type:
Traffic Logs-Enable forwarding of Traffic logs by creating a Log Forwarding Profile
(Objects \>\> Log Forwarding) and adding it to the security policies to trigger the log
forwarding. Only traffic that matches a specific rule within the security policy will be
logged and forwarded.
Configure the log-forwarding profile to select the logs to be forwarded to syslog server.
1. Go to Objects \>\> Log forwarding
2. The "Log Forwarding Profile" window appears. Note that it has five columns.
3. In the "Syslog" column, select the syslog server profile for forwarding threat logs
to the configured server(s).
4. Select the "OK" button.
When the "Log Forwarding Profile" window disappears, the screen will show the
configured log-forwarding profile.
Threat Logs-Enable forwarding of Threat logs by creating a Log Forwarding Profile
(Objects \>\> Log Forwarding) that specifies which severity levels to forward and then
adding it to the security policies for which to trigger the log forwarding. A Threat log
entry will only be created (and therefore forwarded) if the associated traffic matches a
Security Profile (Antivirus, Anti-spyware, Vulnerability, URL Filtering, File Blocking, Data
Filtering, or DoS Protection).
Configure the log-forwarding profile to select the logs to be forwarded to syslog server.
1. Go to Objects \>\> Log forwarding
2. The "Log Forwarding Profile" window appears. Note that it has five columns.
3. In the "Syslog" column, select the syslog server profile for forwarding threat logs
to the configured server(s).
4. Select the "OK" button.
When the "Log Forwarding Profile" window disappears, the screen will show the
configured log-forwarding profile.
For Traffic Logs and Threat Logs, use the log forwarding profile in the security rules.
1. Go to Policies \>\> Security Rule
2. Select the rule for which the log forwarding needs to be applied. Apply the
security profiles to the rule.
3. Go to Actions \>\> Log forwarding
4. Select the log forwarding profile from drop-down list.
5. Commit changes by selecting "Commit" in the upper-right corner of the screen.
6. Select "OK" when the confirmation dialog appears.

## 1.48 PANW-AG-000147 The Palo Alto Networks security platform must inspect inbound and outbound SMTP and Extended SMTP communications traffic (if authorized) for protocol compliance and protocol anomalies. (Manual)

Level: CAT II

If SMTP or ESMTP is authorized, configure a security policy to allow it and inspect it.
1. Go to Policies \>\> Security
2. Select "Add" to create a new security policy or select the name of the security
policy to edit it.
3. In the "Security Policy Rule" window, complete the required fields.
4. In the "Name" tab, complete the "Name" and "Description" fields.
5. In the "Source" tab, complete the "Source Zone" and "Source Address" fields.
6. In the "User" tab, complete the "Source User" and "HIP Profile" fields.
7. In the "Destination" tab, complete the "Destination Zone" and "Destination
Address" fields.
8. In the "Applications" tab, either select the "Any" check box or add SMTP.
Configured filters and groups can be selected if the group includes SMTP.
9. In the "Actions" tab, select "allow".
10. In the "Actions" tab in the "Profile Setting" section; in the "Profile Type" field,
select "Profiles". The window will change to display the different categories of
Profiles.
11. In the "Profile Setting" section; in each of the "Profile" fields, select the configured
Profile.
Note: An Antivirus Profile and an Antispyware Profile are required.

## 1.49 PANW-AG-000148 The Palo Alto Networks security platform must inspect inbound and outbound FTP and FTPS communications traffic (if authorized) for protocol compliance and protocol anomalies. (Manual)

Level: CAT II

If FTP and FTPS is authorized for use in the site's System Security Plan (SSP),
configure a security policy to allow it and inspect it.
Since Secure File Transfer Protocol is a form of FTP that adds TLS and SSL
cryptographic protocols, it is necessary to decrypt TLS in order for the device to inspect
the FTP stream.
1. Go to Policies \>\> Decryption
2. Select "Add".
3. In the "Decryption Policy Rule" window, complete the required fields.
4. In the "Name" tab, complete the "Name" and "Description" fields.
5. In the "Source" tab, complete the "Source Zone" and "Source Address" or
"Source User" fields.
6. In the "Destination" tab, complete the "Destination Zone" and "Destination
Address" or "Destination User" fields.
7. In the "Option" tab, select "Decrypt" as the Action. Select the decryption profile.
8. In the "Type" field, there are three options;
9. Select "SSL Forward Proxy to decrypt and inspect SSL/TLS traffic from internal
users to outside networks".
10. Select "SSH Proxy to decrypt inbound and outbound SSH connections passing
through the device".
11. Select "SSL Inbound Inspection to decrypt and inspect incoming SSL traffic".
Note: This decryption mode can only work if you have control on the internal
server certificate to import the Key Pair on Palo Alto Networks Device.
12. Go to Policies \>\> Security
13. Select "Add" to create a new security policy or select the name of the security
policy to edit it.
14. In the "Security Policy Rule" window, complete the required fields.
15. In the "Name" tab, complete the "Name" and "Description" fields.
16. In the "Source" tab, complete the "Source Zone" and "Source Address" fields.
17. In the "User" tab, complete the "Source User" and "HIP Profile" fields.
18. In the "Destination" tab, complete the "Destination Zone" and "Destination
Address" fields.
19. In the "Applications" tab, either select the "Any" check box or add "ftp", "tftp", and
"gridftp". Configured filters and groups can be selected if the group includes
these protocols.
20. In the "Actions" tab, select "allow".
21. In the "Actions" tab in the "Profile Setting" section; in the "Profile Type" field,
select "Profiles". The window will change to display the different categories of
Profiles.
22. In the "Profile Setting" section; in each of the Profile fields, select the configured
Profile.
Note: An Antivirus Profile and an Antispyware Profile are required.

## 1.50 PANW-AG-000149 The Palo Alto Networks security platform must inspect inbound and outbound HTTP traffic (if authorized) for protocol compliance and protocol anomalies. (Manual)

Level: CAT II

If HTTP is authorized, configure a security policy to allow it and inspect it.
1. Go to Policies \>\> Security
2. Select "Add" to create a new security policy or select the name of the security
policy to edit it.
3. In the "Security Policy Rule" window, complete the required fields.
4. In the "Name" tab, complete the "Name" and "Description" fields.
5. In the "Source" tab, complete the "Source Zone" and "Source Address" fields.
6. In the "User" tab, complete the "Source User" and "HIP Profile" fields.
7. In the "Destination" tab, complete the "Destination Zone" and "Destination
Address" fields.
8. In the "Applications" tab, either select the "Any" check box or add web-browsing.
Configured filters and groups can be selected if the group includes web-
browsing.
9. In the "Actions" tab, select "allow".
10. In the "Actions" tab in the "Profile Setting" section; in the "Profile Type" field,
select "Profiles". The window will change to display the different categories of
Profiles.
11. In the "Profile Setting" section; in each of the Profile fields, select the configured
Profile.
Note: An Antivirus Profile and an Antispyware Profile are required.
