# Remediation steps - CIS Palo Alto Networks NDM STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 PANW-NM-000015 The Palo Alto Networks security platform must enforce the limit of three consecutive invalid logon attempts. (Manual)

Level: CAT II

Configure the authentication profile associated with the account of last resort with
lockout settings of three failed attempts, which is the only local login account.
1. Go to Device \>\> Authentication Profile.
2. Select the configured authentication profile or select "Add" (in the bottom-left
corner of the pane) to create a new one.
3. In the "Authentication Profile" field, enter the name of the authentication profile
that will be used to control each person's authentication process.
4. The "Lockout Time (min)" field is the lockout duration; this must be set to "15".
5. In the "Failed Attempts" field, enter "3".
6. Select "OK".

## 1.2 PANW-NM-000016 The Palo Alto Networks security platform must display the Standard Mandatory DoD Notice and Consent Banner before granting access to the device. (Manual)

Level: CAT III

1. Go to Device \>\> Setup \>\> Management \>\> General Settings ("Edit" icon) \>\>
Login Banner
2. Type in the required text
3. Select "OK".
4. Commit changes by selecting "Commit" in the upper-right corner of the screen.
5. Select "OK" when the confirmation dialog appears.

## 1.3 PANW-NM-000024 The Palo Alto Networks security platform must generate audit records when successful/unsuccessful attempts to access privileges occur. (Manual)

Level: CAT II

Create a syslog server profile.
1. Go to Device \>\> Server Profiles \>\> Syslog
2. Select "Add"
3. In the "Syslog Server Profile", enter the name of the profile; select "Add".
4. In the "Servers" tab, enter the required information.
5. Name: Name of the syslog server
6. Server: Server IP address where the logs will be forwarded to
7. Port: Default port 514
8. Facility: Select from the drop down list
9. Select "OK".
10. Go to Device \>\> Log Settings \>\> System
11. For each severity level, select which destinations should receive the log
messages. Note: The "Syslog Profile" field must be completed.
12. Commit changes by selecting "Commit" in the upper-right corner of the screen.
13. Select "OK" when the confirmation dialog appears.

## 1.4 PANW-NM-000029 The Palo Alto Networks security platform must produce audit log records containing information (FQDN, unique hostname, management IP address) to establish the source of events. (Manual)

Level: CAT III

Set a unique hostname.
1. Go to Device \>\> Setup \>\> Management
2. in the "General Settings" window, select the "Edit" icon (the gear symbol in the
upper-right corner of the pane).
3. In the "General Settings" window, in the "hostname" field; enter a unique
hostname.
4. Select "OK".
Configure the device to send the FQDN, hostname, ipv4-address, or ipv6-address with
log messages.
1. Device \>\> Setup \>\> Management
2. Click the "Edit" icon in the "Logging and Reporting Settings" section.
3. Select the "Log Export and Reporting" tab.
4. Select one of the following options from the "Send Hostname in the Syslog" drop-
down list:
5. FQDN — (the default) Concatenates the hostname and domain name defined on
the sending device.
6. hostname — Uses the hostname defined on the sending device.
7. ipv4-address —Uses the IPv4 address of the interface used to send logs on the
device. By default, this is the management interface of the device.
8. ipv6-address —Uses the IPv6 address of the interface used to send logs on the
device. By default, this is the management interface of the device.
9. Note that the last two selections must be consistent with the IP address used by
the management interface.
10. Select "OK".
11. Commit changes by selecting "Commit" in the upper-right corner of the screen.
Select "OK" when the confirmation dialog appears.

## 1.5 PANW-NM-000046 The Palo Alto Networks security platform must be configured to prohibit the use of all unnecessary and/or nonsecure functions, ports, protocols, and/or services, as defined in the PPSM CAL and vulnerability assessments. (Manual)

Level: CAT II

Go to Device \>\> Setup \>\> Services
In the "Services" window, select the "Edit" icon (the gear symbol in the upper-right
corner of the pane).
Note: DNS can be either "Server" or "Proxy"; both are allowed unless local policy
declares otherwise.
Note: The Palo Alto Networks security platform cannot be a DNS server, only a client or
proxy.
NTP is a necessary service.
Note: The Palo Alto Networks security platform cannot be an NTP server, only a client.
1. Go to Device \>\> Setup \>\> Management
2. In the "Management Interface Settings" window, select the "Edit" icon (the gear
symbol in the upper-right corner of the pane).
3. In the "Management Interface Settings" window, select HTTP OCSP, HTTPS,
SSH, SNMP, User-ID, User-ID Syslog Listener-SSL, User-ID Syslog Listener-
UDP if these protocols will be used.
4. Select "OK".
Note: SNMP Versions 1 and 2 are not considered secure; use SNMP Version 3.
1. Device \>\> Setup \>\> Operations tab\>\> Miscellaneous
2. Select SNMP Setup.
3. In the "SNMP Setup" window, select V3.
4. Select "OK".
5. Commit changes by selecting "Commit" in the upper-right corner of the screen.
6. Select "OK" when the confirmation dialog appears.

## 1.6 PANW-NM-000048 The Palo Alto device must be configured with only one local account to be used as the account of last resort in the event the authentication server is unavailable. (Manual)

Level: CAT II

Remove local users other than the designated account of last resort.
Using the Console UI:
1. Navigate to Device \>\> Administrators.
2. Select and delete local users other than the account of last resort.
Note: To protect against brute-force attacks, delete the default admin account by
creating a new superuser administrator account, logging out, and logging back in using
the new account.

## 1.7 PANW-NM-000051 The Palo Alto Networks security platform must implement replay-resistant authentication mechanisms for network access to privileged accounts. (Manual)

Level: CAT II

To configure the Palo Alto Networks security platform to use an LDAP server with
SSL/TLS.
1. Go to Device \>\> Server-Profiles \>\> LDAP
2. Select "Add" (lower left of window).
3. Populate the required fields.
4. Enter the name of the profile in the "Name" field.
In the server box:
1. Enter the name of the server in the "Name" field.
2. Enter the IP Address of the server.
3. Enter the Port number the firewall should use to connect to the LDAP server
(default=389 for LDAP; 636 for LDAP over SSL).
4. Enter the LDAP Domain name to prepend to all objects learned from the server.
The value entered here depends on the specific deployment. If using Active
Directory, enter the NetBIOS domain name, not a FQDN (for example, enter
acme, not acme.com). Note that if collecting data from multiple domains, it is
necessary to create separate server profiles. If using a global catalog server,
leave this field blank.
5. Select the Type of LDAP server connecting to. The correct LDAP attributes in the
group mapping settings will automatically be populated based on the selection.
6. In the Base field, select the DN that corresponds to the point in the LDAP tree
where the firewall is to begin its search for user and group information.
7. Select (check) the SSL checkbox.
8. Select "OK".
9. Commit changes by selecting "Commit" in the upper-right corner of the screen.
Select "OK" when the confirmation dialog appears.

## 1.8 PANW-NM-000053 If multifactor authentication is not available and passwords must be used, the Palo Alto Networks security platform must enforce a minimum 15-character password length. (Manual)

Level: CAT II

1. Go to Device \>\> Setup \>\> Management.
2. In the "Minimum Password Complexity" window, select the "Edit" icon (the gear
symbol in the upper-right corner of the pane).
3. In the "Minimum Length" field, enter "15".
4. Check the "Enabled" box, then select "OK".
5. Commit changes by selecting "Commit" in the upper-right corner of the screen.
6. Select "OK" when the confirmation dialog appears.

## 1.9 PANW-NM-000055 If multifactor authentication is not available and passwords must be used, the Palo Alto Networks security platform must enforce password complexity by requiring that at least one uppercase character be used. (Manual)

Level: CAT II

1. Go to Device \>\> Setup \>\> Management.
2. In the "Minimum Password Complexity" window, select the "Edit" icon (the gear
symbol in the upper-right corner of the pane).
3. In the "Minimum Uppercase Letters" field, enter "1".
4. Check the "Enabled" box, then select "OK".
5. Commit changes by selecting "Commit" in the upper-right corner of the screen.
6. Select "OK" when the confirmation dialog appears.

## 1.10 PANW-NM-000056 If multifactor authentication is not available and passwords must be used, the Palo Alto Networks security platform must enforce password complexity by requiring that at least one lowercase character be used. (Manual)

Level: CAT II

1. Go to Device \>\> Setup \>\> Management.
2. In the "Minimum Password Complexity" window, select the "Edit" icon (the gear
symbol in the upper-right corner of the pane).
3. In the "Minimum Lowercase Letters" field, enter "1".
4. Check the "Enabled" box, then select "OK".
5. Commit changes by selecting "Commit" in the upper-right corner of the screen.
6. Select "OK" when the confirmation dialog appears.

## 1.11 PANW-NM-000057 If multifactor authentication is not available and passwords must be used, the Palo Alto Networks security platform must enforce password complexity by requiring that at least one numeric character be used. (Manual)

Level: CAT II

1. Go to Device \>\> Setup \>\> Management.
2. In the "Minimum Password Complexity" window, select the "Edit" icon (the gear
symbol in the upper-right corner of the pane).
3. In the "Minimum Numeric Letters" field, enter "1".
4. Check the "Enabled" box, then select "OK".
5. Commit changes by selecting "Commit" in the upper-right corner of the screen.
6. Select "OK" when the confirmation dialog appears.

## 1.12 PANW-NM-000058 If multifactor authentication is not available and passwords must be used, the Palo Alto Networks security platform must enforce password complexity by requiring that at least one special character be used. (Manual)

Level: CAT II

1. Go to Device \>\> Setup \>\> Management.
2. In the "Minimum Password Complexity" window, select the "Edit" icon (the gear
symbol in the upper-right corner of the pane).
3. In the "Minimum Special Letters" field, enter "1".
4. Check the "Enabled box", then select "OK".
5. Commit changes by selecting "Commit" in the upper-right corner of the screen.
6. Select "OK" when the confirmation dialog appears.

## 1.13 PANW-NM-000059 If multifactor authentication is not available and passwords must be used, the Palo Alto Networks security platform must require that when a password is changed, the characters are changed in at least 8 of the positions within the password. (Manual)

Level: CAT II

1. Go to Device \>\> Setup \>\> Management.
2. In the "Minimum Password Complexity" window, select the "Edit" icon (the gear
symbol in the upper-right corner of the pane).
3. In the "New Password Differs by Characters" field, enter "8".
4. Check the "Enabled box", then select "OK".
5. Commit changes by selecting "Commit" in the upper-right corner of the screen.
6. Select "OK" when the confirmation dialog appears.

## 1.14 PANW-NM-000061 The Palo Alto Networks security platform must prohibit the use of unencrypted protocols for network access to privileged accounts. (Manual)

Level: CAT II

1. Go to Device \>\> Setup \>\> Management
2. In the "Management Interface Settings" window, select the "Edit" icon (the gear
symbol in the upper-right corner of the pane). In the "Management Interface
Settings" window, make sure that HTTP and Telnet are not checked (enabled).
3. If they are not checked, select either "OK" or "Cancel".
4. If either one is checked, select the check box to disable it, then select "OK".
5. If any changes were made, commit changes by selecting "Commit" in the upper-
right corner of the screen.
6. Select "OK" when the confirmation dialog appears.

## 1.15 PANW-NM-000069 The Palo Alto Networks security platform must terminate management sessions after 10 minutes of inactivity except to fulfill documented and validated mission requirements. (Manual)

Level: CAT I

1. Go to Device \>\> Setup \>\> Management.
2. In the "Authentication Settings" pane, select the "Edit" icon (the gear symbol in
the upper-right corner of the pane).
3. In the "Idle Timeout (min)" field, enter "10", then select "OK".
4. Commit changes by selecting "Commit" in the upper-right corner of the screen.
5. Select "OK" when the confirmation dialog appears.

## 1.16 PANW-NM-000075 Administrators in the role of Security Administrator, Cryptographic Administrator, or Audit Administrator must not also have the role of Audit Administrator. (Manual)

Level: CAT II

Do not assign or configure more than one account to the same Administrator. Also,
neither the Security Administrator nor the Cryptographic Administrator can be have the
role of Audit Administrator.
Note that the system allows each account to have only one role assigned. However,
individuals, either accidentally or intentionally, may have more than one account.

## 1.17 PANW-NM-000092 The Palo Alto Networks security platform must automatically lock the account until the locked account is released by an administrator when three unsuccessful logon attempts in 15 minutes are exceeded. (Manual)

Level: CAT II

This should not be configured in Device \>\> Setup \>\> Management \>\> Authentication
Settings; instead, an authentication profile should be configured with lockout settings of
three failed attempts and a lockout time of zero minutes.
1. Go to Device \>\> Authentication Profile
2. Select the configured authentication profile, or select "Add" (in the bottom-left
corner of the pane) to create a new one.
3. In the "Authentication Profile" field, enter the name of the authentication profile
that will be used to control each person's authentication process.
4. The "Lockout Time (min)" field is the lockout duration; this must be set to "0".
This will keep the lockout in effect until it is manually unlocked.
5. In the "Failed Attempts" field, enter "3".
6. Select "OK".
Apply the authentication profile to the Administrator accounts.
1. Go to Device \>\> Administrators
2. Select each configured account, or select "Add" (in the bottom-left corner of the
pane) to create a new one.
3. In the "Authentication Profile" field, enter the configured authentication profile.
4. Select "OK".
This authentication profile should not be applied to the emergency administration
account since it has special requirements.
Commit changes by selecting "Commit" in the upper-right corner of the screen.
Select "OK" when the confirmation dialog appears.

## 1.18 PANW-NM-000096 The Palo Alto Networks security platform must generate an immediate alert when allocated audit record storage volume reaches 75% of repository maximum audit record storage capacity. (Manual)

Level: CAT III

1. Go to Device \>\> Log Settings \>\> Alarms
2. Select the "Edit" icon (the gear symbol in the upper-right corner of the pane).
In the "Alarm Settings" window:
1. Select the "Enable Alarms" box.
2. In the "Traffic Log DB" field, enter "75".
3. In the "Threat Log DB" field, enter "75".
4. In the "Configuration Log DB" field, enter "75".
5. In the "System Log DB" field, enter "75".
6. In the "Alarm DB" field, enter "75".
7. In the "HIP Match Log DB" field, enter "75".
8. Select "OK".
9. Commit changes by selecting "Commit" in the upper-right corner of the screen.
Select "OK" when the confirmation dialog appears.

## 1.19 PANW-NM-000097 The Palo Alto Networks security platform must have alarms enabled. (Manual)

Level: CAT III

1. Go to Device \>\> Log Settings \>\> Alarms.
2. Select the "Edit" icon (the gear symbol in the upper-right corner of the pane).
3. In the "Alarm Settings" window; select the "Enable Alarms" box.
4. Select "OK".
5. Commit changes by selecting "Commit" in the upper-right corner of the screen.
6. Select "OK" when the confirmation dialog appears.

## 1.20 PANW-NM-000098 The Palo Alto Networks security platform must compare internal information system clocks at least every 24 hours with an authoritative time server. (Manual)

Level: CAT III

1. Go to Device \>\> Setup \>\> Services.
2. Select the "Edit" icon (the gear symbol in the upper-right corner of the pane).
3. In the "Services" window, in the NTP tab, in the "Primary NTP Server Address"
field and the "Secondary NTP Server Address" field, enter the IP address or
hostname of the NTP servers.
In the "Authentication Type" field, select one of the following:
• Symmetric Key; this option uses symmetric key exchange, which are shared
secrets. Enter the key ID, algorithm, authentication key, and confirm the
authentication key; for the algorithm, select "SHA1".
• Autokey; this option uses auto key, or public key cryptography.
• Commit changes by selecting "Commit" in the upper-right corner of the screen.
• Select "OK" when the confirmation dialog appears.

## 1.21 PANW-NM-000099 The Palo Alto Networks security platform must synchronize internal information system clocks to the authoritative time source when the time difference is greater than one second. (Manual)

Level: CAT III

1. Go to Device \>\> Setup \>\> Services.
2. Select the "Edit" icon (the gear symbol in the upper-right corner of the pane).
3. In the "Services" window, in the "Primary NTP Server Address" field and the
"Secondary NTP Server Address" field, enter the IP address or hostname of the
NTP servers.
In the "Authentication Type" field, select one of the following:
• None (default); this option disables NTP authentication.
• Symmetric Key; this option uses symmetric key exchange, which are shared
secrets. Enter the key ID, algorithm, authentication key, and confirm the
authentication key.
• Autokey; this option uses auto key, or public key cryptography.
• Commit changes by selecting "Commit" in the upper-right corner of the screen.
• Select "OK" when the confirmation dialog appears.

## 1.22 PANW-NM-000100 The Palo Alto Networks security platform must be configured to synchronize internal information system clocks with the primary and secondary time sources located in different geographic regions using redundant authoritative time sources. (Manual)

Level: CAT II

1. Go to Device \>\> Setup \>\> Services.
2. Select the "Edit" icon (the gear symbol in the upper-right corner of the pane).
3. In the "Services" window, in the "Primary NTP Server Address" field and the
"Secondary NTP Server Address" field, enter the IP address or hostname of the
NTP servers.
In the "Authentication Type" field, select one of the following:
• None (default); this option disables NTP authentication.
• Symmetric Key; this option uses symmetric key exchange, which are shared
secrets. Enter the key ID, algorithm, authentication key, and confirm the
authentication key.
• Autokey; this option uses auto key, or public key cryptography.
• Commit changes by selecting "Commit" in the upper-right corner of the screen.
• Select "OK" when the confirmation dialog appears.

## 1.23 PANW-NM-000101 The Palo Alto Networks security platform must record time stamps for audit records that can be mapped to Coordinated Universal Time (UTC) or Greenwich Mean Time (GMT). (Manual)

Level: CAT II

1. Go to Device \>\> Setup \>\> Management
2. In the "General Settings" window, select the "Edit" icon (the gear symbol in the
upper-right corner of the pane).
3. In the "General Settings" window, in the "Time Zone" field, select "GMT" or
"UTC" from the list of time zones.
4. Select "OK".
5. Commit changes by selecting "Commit" in the upper-right corner of the screen.
Select "OK" when the confirmation dialog appears.

## 1.24 PANW-NM-000110 The Palo Alto Networks security platform must accept and verify Personal Identity Verification (PIV) credentials. (Manual)

Level: CAT II

Import the DOD CA certificates and subordinate certificates for all of the certificate
authorities.
1. Go to Device \>\> Certificate Management \>\> Certificates.
2. Select the Import icon at the bottom of the pane.
3. In the Import Certificate window, complete the required information.
4. Select "OK".
Create a certificate profile.
1. Go to Device \>\> Setup \>\> Management.
2. In the Authentication Settings pane, select the select the "Edit" icon (the gear
symbol in the upper-right corner).
3. In the Authentication Settings window, complete the required information.
4. In the Authentication Profile field, select "None".
5. In the Certificate Profile field, select "New Certificate Profile". This will change the
Authentication Settings window to the Certificate Profile window.
6. Leave the username field blank.
7. Leave the domain field blank.
8. In the Certificate Profile window, complete the required fields.
9. In the CA Certificates section, select "Add" to import the DOD certificate
authorities.
10. Select the Use OCSP checkbox.
11. When importing the top level DOD CA Certificate, for the Default OCSP URL
field, add the DOD/DISA OCSP URL.
12. Select "OK".
13. Select "OK" again.
14. Commit changes by selecting "Commit" in the upper-right corner of the screen.
15. Select "OK" when the confirmation dialog appears.

## 1.25 PANW-NM-000117 The Palo Alto Networks security platform must only allow the use of secure protocols that implement cryptographic mechanisms to protect the integrity of maintenance and diagnostic communications for nonlocal maintenance sessions. (Manual)

Level: CAT II

1. Go to Device \>\> Setup \>\> Management.
2. In the "Management Interface Settings" window, select the "Edit" icon (the gear
symbol in the upper-right corner).
3. In the "Management Interface Settings" window, make sure that Telnet or HTTP
are not selected.
4. Select "OK".
5. Commit changes by selecting "Commit" in the upper-right corner of the screen.
6. Select "OK" when the confirmation dialog appears.

## 1.26 PANW-NM-000118 The Palo Alto Networks security platform must not use SNMP Versions 1 or 2. (Manual)

Level: CAT I

Go to Device \>\> Setup \>\> Operations; in the Miscellaneous pane, select SNMP Setup.
In the SNMP Setup window, complete the required fields.
For the Version, select V3.
1. Configure a view and assign it to a user.
2. In the upper half of the SNMP Setup window, select "Add".
3. In the Views window, complete the required fields; obtain the values for the OID
and Mask fields from product documentation or vendor support.
4. In the Option field, select "include".
5. Select "OK".
6. In the lower half of the SNMP Setup window, select "Add".
7. Complete the required fields.
8. Select "OK".
9. Obtain the engineID of the Palo Alto device by issuing an SNMPv3 GET from the
management workstation against the OID of the Palo Alto device.
10. Configure the SNMPv3 Trap Server profile; go to Device \>\> Server Profiles \>\>
SNMP Trap; select "Add".
11. In the SNMP Trap Server Profile window, complete the required fields.
12. Select "OK".
13. Commit changes by selecting "Commit" in the upper-right corner of the screen.
14. Select "OK" when the confirmation dialog appears.

## 1.27 PANW-NM-000128 The Palo Alto Networks security platform must off-load audit records onto a different system or media than the system being audited. (Manual)

Level: CAT II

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
10. Select "OK".
After creating the Server Profiles that define where to logs, enable log forwarding.
The way to enable forwarding depends on the log type:
Traffic Logs—Enable forwarding of Traffic logs by creating a Log Forwarding Profile
(Objects \>\> Log Forwarding) and adding it to the security policies to trigger the log
forwarding. Only traffic that matches a specific rule within the security policy will be
logged and forwarded.
Configure the log-forwarding profile to select the logs to be forwarded to syslog server.
1. Go to Objects \>\> Log forwarding
2. The Log Forwarding Profile window appears. Note that it has five columns. In the
Syslog column, select the syslog server profile for forwarding threat logs to the
configured server(s).
3. Select "OK".
When the Log Forwarding Profile window disappears, the screen will show the
configured log-forwarding profile.
Threat Logs—Enable forwarding of Threat logs by creating a Log Forwarding Profile
(Objects \>\> Log Forwarding) that specifies which severity levels to forward and then
adding it to the security policies, which triggers the log forwarding. A Threat log entry
will only be created (and therefore forwarded) if the associated traffic matches a
Security Profile (Antivirus, Anti-spyware, Vulnerability, URL Filtering, File Blocking, Data
Filtering, or DoS Protection).
Configure the log-forwarding profile to select the logs to be forwarded to syslog server.
1. Go to Objects \>\> Log forwarding
2. The Log Forwarding Profile window appears. Note that it has five columns. In the
"Syslog" column, select the syslog server profile for forwarding threat logs to the
configured server(s).
3. Select "OK".
When the Log Forwarding Profile window disappears, the screen will show the
configured log-forwarding profile.
System Logs—Enable forwarding of System logs by specifying a Server Profile in the
log settings configuration.
1. Go to Device \>\> Log Settings \>\> System Logs
2. The list of severity levels is displayed.
3. Select a Server Profile for each severity level to forward.
4. Select each severity level in turn; with each selection, the "Log Systems -
Setting" window will appear.
5. In the "Log Systems - Setting" window, in the "Syslog drop-down" box, select the
configured Server Profile.
6. Select "OK".
Config Logs—Enable forwarding of Config logs by specifying a Server Profile in the log
settings configuration.
1. Go to Device \>\> Log Settings \>\> Config Logs
2. Select the "Edit" icon (the gear symbol in the upper-right corner of the pane).
3. In the "Log Settings Config" window, in the "Syslog drop-down" box, select the
configured Server Profile.
4. Select "OK".
For Traffic Logs and Threat Logs, use the log forwarding profile in the security rules.
1. Go to Policies \>\> Security Rule
2. Select the rule for which the log forwarding needs to be applied.
3. Apply the security profiles to the rule.
4. Go to Actions \>\> Log forwarding
5. Select the log forwarding profile from drop-down list.
6. Commit changes by selecting "Commit" in the upper-right corner of the screen.
Select "OK" when the confirmation dialog appears.

## 1.28 PANW-NM-000131 The Palo Alto Networks security platform must use automated mechanisms to alert security personnel to threats identified by authoritative sources (e.g., CTOs) and IAW CJCSM 6510.01B. (Manual)

Level: CAT II

For SNMP traps, follow the following steps:
1. Configure the SNMP Trap Destinations; go to Device \>\> Server Profiles \>\>
SNMP Trap.
2. Select "Add".
3. In the "SNMP Trap Server Profile" window, enter the required information.
4. For SNMP Version, select "V3".
5. Enter the name of the SNMP Server Profile.
6. Select "Add".
7. Server—Specify the SNMP trap destination name (up to 31 characters).
8. Manager—Specify the IP address of the trap destination.
9. User—Specify the SNMP user.
10. EngineID—Specify the engine ID of the firewall. The input is a string in
hexadecimal representation. The engine ID is any number between 5 to 64
bytes. When represented as a hexadecimal string, this is between 10 and 128
characters (2 characters for each byte) with two additional characters for 0x that
must be used as a prefix in the input string.
11. Auth Password—Specify the user’s authentication password (minimum 8
characters, maximum of 256 characters, and no character restrictions). Only
Secure Hash Algorithm (SHA) is supported.
12. Priv Password—Specify the user’s encryption password (minimum 8 characters,
maximum of 256 characters, and no character restrictions). Only Advanced
Encryption Standard (AES) is supported.
13. Select "OK".
Configure generating "Traps for Threat" events:
1. Go to Objects \>\> Log Forwarding.
2. Select "Add".
3. In the "Log Forwarding Profile" window, enter the required information.
4. Enter the name of the Log Forwarding Profile.
5. In the "Threat Settings" section, in the "SNMP Trap" field for each Severity, select
the SNMP Trap Server Profile.
6. Select "OK".
Add the Log Forwarding Profile to the security policies to trigger log forwarding to the
SNMP server.
1. Go to Policies \>\> Security.
2. Select the rule for which the log forwarding needs to be applied. Apply the
security profiles to the rule.
3. Go to "Actions" (tab); in the "Log forwarding" field, select the "log forwarding"
profile.
4. Commit changes by selecting "Commit" in the upper-right corner of the screen.
5. Select "OK" when the confirmation dialog appears.

## 1.29 PANW-NM-000136 The Palo Alto Networks security platform must employ centrally managed authentication server(s). (Manual)

Level: CAT II

The device allows three different authentication protocols: RADIUS, LDAP, and
Kerberos. In this explanation, LDAP is used.
To configure the Palo Alto Networks security platform to use an LDAP server, follow
these steps:
1. Go to Device \>\> Server-Profiles \>\> LDAP.
2. Select "Add" (lower left of window).
3. Populate the required fields.
4. a. Enter the name of the profile in the "Name" field.
5. b. In the server box enter the name of the server in the "Name" field.
6. c. Enter the IP Address of the server.
7. d. Enter the Port number the firewall should use to connect to the LDAP server
(default=389 for LDAP; 636 for LDAP over SSL).
8. e. Enter the LDAP Domain name to prepend to all objects learned from the
server. The value entered here depends on the specific deployment. If using
Active Directory, enter the NetBIOS domain name; not an FQDN (for example,
enter acme, not acme.com). Note that if collecting data from multiple domains, it
is necessary to create separate server profiles. If using a global catalog server,
leave this field blank.
9. Select the Type of LDAP server that will be connected. The correct LDAP
attributes in the group mapping settings will automatically be populated based on
the selection.
10. In the Base field, select the DN that corresponds to the point in the LDAP tree
where the firewall is to begin its search for user and group information.
11. Select the SSL checkbox.
12. Select "OK".
To create an Authentication Profile using the newly created LDAP server, follow these
steps:
1. Go to Device \>\> Authentication Profile.
2. Select "Add" (lower left of window).
3. Populate the required fields as needed.
4. a. In the Authentication field, select "LDAP".
5. b. In the Server Profile field, select the configured LDAP server profile.
6. c. In the Login Attribute field, enter “sAMAccountName”.
7. Select "OK".
Apply the authentication profile to the Administrator accounts.
1. Go to Device \>\> Administrators.
2. Select each configured account or select "Add" (in the bottom-left corner of the
pane) to create a new one.
3. In the "Authentication Profile" field, enter the configured LDAP authentication
profile.
4. Select "OK".
Note: The name of the administrator must match the name of the user in the LDAP
server.
Note: The authentication profile must not be applied to the emergency administration
account since it has special requirements.
Commit changes by selecting "Commit" in the upper-right corner of the screen.
Select "OK" when the confirmation dialog appears.
Note that the emergency administration account is the only account that is configured
locally on the device itself.

## 1.30 PANW-NM-000141 The Palo Alto Networks security platform must use DoD-approved PKI rather than proprietary or self-signed device certificates. (Manual)

Level: CAT II

Obtain a Device Certificate from the DoD PKI or from a DoD-approved PKI:
1. Go to Device \>\> Certificate Management \>\> Certificates
2. Select "Import" (at the bottom of the pane).
3. In the "Import Certificate" pane, complete each field.
4. Select "OK".

## 1.31 PANW-NM-000142 The Palo Alto Networks security platform must not use Password Profiles. (Manual)

Level: CAT II

Go to Device \>\> Password Profiles
If the screen is blank (no configured Password Profiles), do nothing.
If there are configured Password Profiles, identify which accounts are using them and
bring this to the attention of the ISSO immediately.
Delete the Password Profiles when authorized to make changes to the device in
accordance with local change management policies.

## 1.32 PANW-NM-000143 The Palo Alto Networks security platform must not use the default admin account password. (Manual)

Level: CAT I

1. Go to Device \>\> Administrators
2. Select the admin user.
3. In the "Old Password" field, enter "admin".
4. In the "New Password" field, enter the new password.
5. In the "Confirm New Password" field, enter the new password.
6. Select "OK".
7. Commit changes by selecting "Commit" in the upper-right corner of the screen.
8. Select "OK" when the confirmation dialog appears.

## 1.33 PANW-NM-000144 The Palo Alto Networks security platform must generate an audit log record when the Data Plane CPU utilization is 100%. (Manual)

Level: CAT II

1. Go to Device \>\> Setup \>\> Management
2. In the "Logging and Reporting Settings" pane, select the "Edit" icon (the gear
symbol in the upper-right corner of the pane).
3. In the "Log Export and Reporting" tab, select the "Enable Log on High DP Load"
check box.
4. Select "OK".
5. Commit changes by selecting "Commit" in the upper-right corner of the screen.
6. Select "OK" when the confirmation dialog appears.

## 1.34 PANW-NM-000145 The Palo Alto Networks security platform must authenticate Network Time Protocol sources. (Manual)

Level: CAT II

1. Go to Device \>\> Setup \>\> Services
2. Select the "Edit" icon (the gear symbol in the upper-right corner of the pane).
3. In the "Services" window, in the NTP tab, in the "Primary NTP Server Address"
field and the "Secondary NTP Server Address" field, enter the IP address or
hostname of the NTP servers.
In the "Authentication Type" field, select one of the following:
• Symmetric Key; this option uses symmetric key exchange, which are shared
secrets. Enter the key ID, algorithm, authentication key, and confirm the
authentication key; for the algorithm, select "SHA1".
• Autokey; this option uses auto key, or public key cryptography.
• Commit changes by selecting "Commit" in the upper-right corner of the screen.
• Select "OK" when the confirmation dialog appears.
