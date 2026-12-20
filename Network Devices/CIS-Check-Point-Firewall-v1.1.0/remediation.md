# Remediation steps - CIS Check Point Firewall Benchmark v1.1.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Ensure Minimum Password Length is set to 14 or higher (Automated)

Level: L1

Run the following command to set the min-password-length setting.
CLI:

```text
Hostname>set password-controls min-password-length 14
```

GUI:

```text
Navigate to User Management > Password Policy
Ensure 'Minimum Password Length' is set to 14 or higher.
```

## 1.2 Ensure Disallow Palindromes is selected (Automated)

Level: L1

Run the following command to set the palindrome-check setting.
CLI:

```text
Hostname>set password-controls palindrome-check on
```

GUI:

```text
Navigate to User Management > Password Policy
Ensure 'Disallow Palindrome' is checked.
```

## 1.3 Ensure Password Complexity is set to 3 (Automated)

Level: L1

Run the following command to set the password-controls complexity setting.
CLI:

```text
Hostname>set password-controls complexity 3
```

GUI:

```text
Navigate to User Management > Password Policy > Password Complexity:
checked the '3 - Require three character types' setting.
```

## 1.4 Ensure Check for Password Reuse is selected and History Length is set to 12 or more (Automated)

Level: L1

Run the following command to set tie history-checking setting.
CLI:

```text
Hostname>set password-controls history-checking on
Hostname>set password-controls history-length 12
```

GUI:

```text
Navigate to User Management > Password Policy > Password History:
checked the 'Check for Password Reuse' setting.
Navigate to User Management > Password Policy > Password History:
Set 'History Length' is set to 12 or more.
```

## 1.5 Ensure Password Expiration is set to 90 days (Automated)

Level: L1

Run the following command to set the history-length setting.
CLI:

```text
Hostname>set password-controls history-length 90
```

GUI:

```text
Navigate to User Management > Password Policy > Mandatory Password Changes: Password Expiration:
Set 'Password expires after' setting to 90 or less
```

## 1.6 Ensure Warn users before password expiration is set to 7 days (Automated)

Level: L1

Run the following command to set the expiration-warning-days setting.
CLI:

```text
Hostname>set password-controls expiration-warning-days 7
```

GUI:

```text
Navigate to User Management > Password Policy > Mandatory Password Changes Set 'Warn users before password expiration' is set to 7 days or less.
```

## 1.7 Ensure Lockout users after password expiration is set to 1 (Automated)

Level: L1

Run the following command to set the expiration-lockout-days setting.
CLI:

```text
Hostname>set password-controls expiration-lockout-days 1
```

GUI:

```text
Navigate to User Management > Password Policy > Mandatory Password Changes > Lockout users after password expiration:
Checked 'Lockout user after' setting and set to 1 day.
```

## 1.8 Ensure Deny access to unused accounts is selected (Automated)

Level: L1

Run the following command to set the deny-on-nonuse setting.
CLI:

```text
Hostname>set password-controls deny-on-nonuse enable on
```

GUI:

```text
Navigate to User Management > Password Policy > Deny access to unused accounts:
Checked the 'Deny access to unused accounts' setting.
```

## 1.9 Ensure Days of non-use before lock-out is set to 30 (Automated)

Level: L1

Run the following command to set the deny-on-nonuse allowed-days setting.
CLI:

```text
Hostname>set password-controls deny-on-nonuse allowed-days 30
```

GUI:

```text
Navigate to User Management > Password Policy > Deny access to unused accounts:
Set 'Days of non-use before lock-out' to 30 or less.
```

Note: This setting only takes effect if 'Deny access to unused accounts' is enabled.

## 1.10 Ensure Force users to change password at first login after password was changed from Users page is selected (Automated)

Level: L1

Run the following command to set force-change-when setting.
CLI:

```text
Hostname>set password-controls force-change-when password
```

GUI:

```text
Navigate to User Management > Password Policy > Mandatory Password Change: Checked the 'Force users to change password at first login after password was changed from Users page' setting.
```

## 1.11 Ensure Deny access after failed login attempts is selected (Automated)

Level: L1

Run the following command to set the deny-on-fail setting.
CLI:

```text
Hostname>set password-controls deny-on-fail enable on
```

GUI:

```text
Navigate to User Management > Password Policy > Deny Access After Failed Login Attempts:
Checked the 'Deny access after failed login attempts' setting.
```

## 1.12 Ensure Maximum number of failed attempts allowed is set to 5 or fewer (Automated)

Level: L1

Run the following command to set the deny-on-fail failures-allowed setting.
CLI:

```text
Hostname>set password-controls deny-on-fail failures-allowed 5
```

GUI:

```text
Navigate to User Management > Password Policy > Deny Access After Failed Login Attempts:
checked and set ' Maximum number of failed attempts allowed is set to' setting to 5 or fewer.
```

## 1.13 Ensure Allow access again after time is set to 300 or more seconds (Automated)

Level: L1

Run the following command to set the deny-on-fail allow-afte setting.
CLI:

```text
Hostname> set password-controls deny-on-fail allow-after 300
```

GUI:

```text
Navigate to User Management > Password Policy > Deny Access After Failed Login Attempts:
Set the 'Allow access again after time' setting to 300 or more seconds.
```

## 2.1.1 Ensure 'Login Banner' is set (Automated)

Level: L1

Run the following command to enable and set the Banner.
CLI:

```text
Hostname>set message banner on msgvalue "Organization_Banner"
```

GUI:

```text
Navigate to System Management > Messages
Checked the Banner message and configured the organization defined banner.
```

## 2.1.2 Ensure 'Message Of The Day (MOTD)' is set (Automated)

Level: L1

Run the following command to enable and configured the MOTD setting.
CLI:

```text
Hostname> set message motd on msgvalue "MOTD BANNER"
```

GUI:

```text
Navigate to System Management -> Messages -> Message of the day
Checked the Message of the day and add "MOTD Banner".
```

## 2.1.3 Ensure Core Dump is enabled (Automated)

Level: L1

Run the following command to set Core Dump.

```text
Hostname> set core-dump enable
```

GUI:

```text
Navigate to System Management > Core Dump > select Enable Core Dumps
```

## 2.1.4 Ensure Config-state is saved (Automated)

Level: L1

Run the following command to save the configuration.

```text
Hostname> save config
```

## 2.1.5 Ensure unused interfaces are disabled (Automated)

Level: L1

Run the following command disable the unused interface.
CLI:

```text
Hostname> set interface <Interface_Number> state off
```

GUI:

```text
Navigate to Network Management > Network Interfaces > Open unused Interface > unchecked Enable
```

## 2.1.6 Ensure DNS server is configured (Automated)

Level: L1

Run the following command to set DNS server.
CLI:

```text
Hostname> set dns primary <IP_Address>
Hostname> set dns secondary <IP_Address>
Hostname> set dns tertiary <IP_Address>
```

GUI:

```text
Navigate to Network Management > Hosts and DNS > DNS
Set Primary, secondary and tertiary DNS server address.
```

## 2.1.7 Ensure IPv6 is disabled if not used (Automated)

Level: L1

Run the following command to enable or disable IPv6.

```text
Hostname> set ipv6-state on
Hostname> set ipv6-state off
```

## 2.1.8 Ensure Host Name is set (Automated)

Level: L1

Run the following command to set Host Name.
CLI:

```text
Hostname> set hostname <name>
```

GUI:

```text
Navigate to Network Management > Hosts and DNS > System Name > Host Name
```

## 2.1.9 Ensure Telnet is disabled (Automated)

Level: L1

Run the following command to disable the telnet.
CLI:

```text
Hostname> set net-access telnet off
```

GUI:

```text
Navigate to System Management > Network Access > verify Enable Telnet is unchecked.
```

## 2.1.10 Ensure DHCP is disabled (Automated)

Level: L1

Run the following command to disable the DHCP.
CLI:

```text
Hostname> set dhcp server disable
```

GUI:

```text
Navigate to Network Management > DHCP Server > DHCP Server Configuration > veriify Enable DHCP Server is unchecked
```

## 2.2.1 Ensure SNMP agent is disabled (Automated)

Level: L1

Run the following command to configure the SNMP.

```text
CLI:
Hostname> set snmp agent off
```

GUI:

```text
System Management > SNMP > Unhecked the Enable SNMP Agent
```

## 2.2.2 Ensure SNMP version is set to v3-Only (Automated)

Level: L1

Run the following command to configure the SNMP agent-version v3-only
CLI:

```text
Hostname> set snmp agent-version v3-Only
```

GUI:

```text
Navigate to System Management > SNMP > Select V3-Only in Version
```

## 2.2.3 Ensure SNMP traps is enabled (Automated)

Level: L1

Run the following command to Configure the SNMP traps.
CLI:

```text
Hostname> set snmp traps trap authorizationError enable
Hostname> set snmp traps trap coldStart enable
Hostname> set snmp traps trap configurationChange enable
Hostname> set snmp traps trap configurationSave enable
Hostname> set snmp traps trap linkUpLinkDown enable
Hostname> set snmp traps trap lowDiskSpace enable
```

GUI:

```text
Navigate to System Management > SNMP > Enabled Traps > Set and select the following traps
uthorizationError, coldStart, configurationChange, configurationSave, linkUpLinkDown and lowDiskSpace
```

## 2.2.4 Ensure SNMP traps receivers is set (Automated)

Level: L1

Run the following command to Configure the SNMP traps receivers.
CLI:

```text
Hostname> add snmp traps receiver 10.10.168.86 version v3
```

GUI:

```text
Navigate to System Management > SNMP > Trap Receivers Setting > Add > Add IP Address Version details.
```

## 2.3.1 Ensure NTP is enabled and IP address is set for Primary and Secondary NTP server (Automated)

Level: L1

Run the following command to enable the NTP and configure the Primary & Secondary NTP
server.
CLI:

```text
Hostname> set ntp active on
Hostname> set ntp server primary ntpserver.time.com version 3
Hostname> set ntp server primary 10.22.13.33 version 3
```

GUI:

```text
System Management > Time > Set Time and Date > Checked Set Time and Date automatically using Network Time Protocol (NTP) and configured the Primary NTP Server and Secondary NTP server
```

## 2.3.2 Ensure timezone is properly configured (Automated)

Level: L1

Run the following command to Configure the Timezone used by the enterprise (GMT, UTC,
EDT, PST).
CLI:

```text
Hostname> set timezone Asia / Kolkata
```

GUI:

```text
System Management > Time > Set Time Zone > Time Zone
```

## 2.4.1 Ensure 'System Backup' is set. (Automated)

Level: L1

Run the following command to Configure the backup.
CLI:

```text
To take the backup local on the device.
Hostname> add backup local
To take the backup of FTP or SCP server.
Hostname>add backup [ftp|scp] ip [IP Address] path [Path to store backup] username [Username] password [Password]
To take the backup on tftp server.
Hostname>add backup tftp [IP address of tftp server]
```

GUI:

```text
Navigate to Maintenance > System Backup  >  Backup > Select (This appliance | SCP Server | FTP Server | TFTP Server)
```

## 2.4.2 Ensure 'Snapshot' is set (Automated)

Level: L1

Run the following command to take the snapshot.
CLI:

```text
To take the snapshot run the following command on the device.
Hostname> add snapshot [snapshot_name]
```

GUI:

```text
Navigate to Maintenance > Snapshot Management > New
Provide the Name and description for the snapshot
```

## 2.4.3 Configuring Scheduled Backups (Manual)

Level: L1

GUI:

```text
Navigate to Maintenance > System Backup > Scheduled Backup > Add Scheduled Backup
Provide the Backup Type and Backup Schedule as per organization's policy.
```

## 2.5.1 Ensure CLI session timeout is set to less than or equal to 10 minutes (Automated)

Level: L1

Run the following command to Configure the Inactivity Timeout for Command Line.
CLI:

```text
Hostname> set inactivity-timeout 10
```

GUI:

```text
Navigate to System Management > Session > Command Line Shell  >  Inactivity Timeout - Set to 10 or less
```

## 2.5.2 Ensure Web session timeout is set to less than or equal to 10 minutes (Automated)

Level: L1

Run the following command to Configure the Inactivity Timeout for Web UI.
CLI:

```text
Hostname> set web session-timeout 10
```

GUI:

```text
Navigate to System Management > Session > Web UI  >  Inactivity Timeout - Set to 10 or less
```

## 2.5.3 Ensure Client Authentication is secured. (Automated)

Level: L1

Comment out or remove the following line from $FWDIR/conf/fwauthd.conf file, or disable
the telnet service listening on port 259 by default, write a rule that prevents connections to
the daemon in the rulebase.

```text
#259    fwssd       in.aclientd     wait    259
```

Edit the following line to include SSL setting in $FWDIR/conf/fwauthd.conf file.

```text
900     fwssd       in.ahclientd    wait    900 ssl:defaultCert
```

## 2.5.4 Ensure Radius or TACACS+ server is configured (Automated)

Level: L1

run the following command to enable and add TACACS+ servers.
CLI:

```text
Hostname> set aaa tacacs-servers state on
Hostname> add aaa tacacs-servers priority <priority_value> server <IP_Address> key <Key> timeout <timeout_value>
```

GUI:

```text
Navigate to User Management > Authentication Servers > TACACS+ configuration > Ensuere Enable TACACS+ authentication is checked
Navigate to User Management > Authentication Servers > TACACS+ configuration > Enable TACACS+ Servers > Add Provide <Server_IP_Address>, <Priority> and <Timeout>.
```

Run the following command to enable and add Radius servers.
CLI:

```text
Hostname>add aaa radius-servers priority <priority_value> host <IP_Address> secret <Key>  port <Port_number> timeout <timeout_value>
```

GUI:

```text
Navigate to User Management > Authentication Servers > Radius Servers > Add Provide <Server_IP_Address>, <Priority>, <UDP_Port> and <Timeout>.
```

## 2.5.5 Ensure allowed-client is set to those necessary for device management (Automated)

Level: L2

Run the following command to remove the IP Address or Network from allowed-client list.
CLI:

```text
Hostname> delete allowed-client host (ipv4-address | ipv6-address) <IP
Address>
Hostname> delete allowed-client network (ipv4-address | ipv6-address) <Network>
```

GUI:

```text
Navigate to System Management > Host Access > Allowed Hosts > Select and Delete the not required IP address or Network
```

## 2.6.1 Ensure mgmtauditlogs is set to on (Automated)

Level: L1

Run the following command to enable the mgmtauditlogs.
CLI:

```text
Hostname> set syslog mgmtauditlogs on
```

GUI:

```text
Navigate to System Management > System Logging > System Logging
checked the Send audit logs to management server upon successful configuration
```

## 2.6.2 Ensure auditlog is set to permanent (Automated)

Level: L1

Run the following command to enable the auditlog.
CLI:

```text
Hostname> set syslog auditlog permanent
```

GUI:

```text
Navigate to System Management > System Logging > System Logging
checked the Send audit logs to syslog upon successful configuration
```

## 2.6.3 Ensure cplogs is set to on (Automated)

Level: L1

Run the following command to enable the cplogs.
CLI:

```text
Hostname> set syslog cplogs on
```

GUI:

```text
Navigate to System Management > System Logging > System Logging
checked the Send Syslog messages to management server
```

## 3.1 Enable the Firewall Stealth Rule (Automated)

Level: L2

Login to the Management Server via SmartDashboard and create or edit the stealth rule,
allowed only required IP address to manage the gateway and make sure it is on top of all
rules.

## 3.2 Configure a Default Drop/Cleanup Rule (Automated)

Level: L2

Create or edit the last rule in the rulebase which is denying all traffic from any source to
any destination.

## 3.3 Use Checkpoint Sections and Titles (Manual)

Level: L1

Add a description for each rule.

## 3.4 Ensure Hit count is Enable for the rules (Automated)

Level: L2

Go to the following path in Smart Console and Enable the Enable Hit Count setting.

```text
Navigate to Global Properties > Hit Count
Checked the 'Enable Hit Count' setting
```

## 3.5 Ensure no Allow Rule with Any in Destination filed present in the Firewall Rules (Automated)

Level: L2

Delete the rule from the firewall which has Any used in the Source field.

## 3.6 Ensure no Allow Rule with Any in Source filed present in the Firewall Rules (Automated)

Level: L2

Delete the rule from the firewall which has Any used in the Destination field.

## 3.7 Ensure no Allow Rule with Any in Services filed present in the Firewall Rules (Automated)

Level: L2

Delete the rule from the firewall which has Any used in the Service field.

## 3.8 Logging should be enable for all Firewall Rules (Manual)

Level: L2

Set the Track field to Log in all firewall rules.

## 3.9 Review and Log Implied Rules (Automated)

Level: L2

Go to the following path in the Smart Console and enabled the Log Implied Rules.

```text
Navigate to Global Properties > Firewall
Enable the Log Implied Rules
```

## 3.10 Ensure Drop Out of State TCP Packets is enabled (Automated)

Level: L2

Go to the following path and checked the Drop Out of State TCP Packets and Log on Drop.

```text
SmartConsole > Global Properties > Stateful Inspection
Checked the Drop Out of State TCP Packets and Log on Drop
```

## 3.11 Ensure Drop Out of State ICMP Packets is enabled (Automated)

Level: L2

Go to the following path and checked the Drop Out of State ICMP Packets and Log on Drop.

```text
SmartConsole > Global Properties > Stateful Inspection
Checked the Drop Out of State ICMP Packets and Log on Drop
```

## 3.12 Ensure Anti-Spoofing is enabled and action is set to Prevent for all Interfaces (Automated)

Level: L2

For all managed gateways enable the Anti-Spoofing, set the Anti-Spoofing action to Prevent
and set the tracking to Log.

```text
SmartConsole > Gateways & Servers > select managed Gateway > Network Management > Select each interface > General > Modify
- Checked the Perform Anti-Spoofing based on Interface topology
- Set the Anti-Spoofing action to Prevent
- Set the Spoof Tracking to Log
```

## 3.13 Ensure Disk Space Alert is set (Automated)

Level: L1

Go to the following path and configured the Disk Space Alert.

```text
SmartConsole > Gateways & Servers > Select each Gateway > Logs > Local Storage
* Checked the When disk space is below and value MBytes or Percentage is configured as per the Organization Policy.
* Set the Issue alert to Log, Popup Alert, Mail or SNMP trap alert.
```

## 3.14 Ensure Accept RIP is not enabled (Automated)

Level: L2

Go to the following path and Configured the Accept RIP.

```text
SmartConsole > Gateways & Servers > select each Gateway > Firewall
Unchecked the Accept RIP
```

## 3.15 Ensure Accept Domain Name over TCP (Zone Transfer) is not enabled (Automated)

Level: L2

Go to the following path and Configured the Accept Accept Domain Name over TCP (Zone
Transfer).

```text
SmartConsole > Gateways & Servers > select each Gateway > Firewall
Unchecked the Accept Accept Domain Name over TCP (Zone Transfer)
```

## 3.16 Ensure Accept Domain Name over UDP (Queries) is not enabled (Automated)

Level: L2

Go to the following path and Configured the Accept Accept Domain Name over UDP
(Queries).

```text
SmartConsole > Gateways & Servers > select each Gateway > Firewall
Unchecked the Accept Accept Domain Name over UDP (Queries)
```

## 3.17 Ensure Accept ICMP Requests is not enabled (Automated)

Level: L2

Go to the following path and Configured the Accept Accept ICMP Requests.

```text
SmartConsole > Gateways & Servers > select each Gateway > Firewall
Unchecked the Accept Accept ICMP Requests
```

## 3.18 Ensure Allow bi-directional NAT is enabled (Automated)

Level: L2

Go to the following path and Configured the Allow bi-directional NAT.

```text
SmartConsole > Gateways & Servers > select each Gateway > NAT - Network Address Translation
Unchecked the Allow bi-directional NAT
```

## 3.19 Ensure Automatic ARP Configuration NAT is enabled (Automated)

Level: L2

Go to the following path and Configured the Automatic ARP Configuration NAT.

```text
SmartConsole > Gateways & Servers > select each Gateway > NAT - Network Address Translation
Unchecked the Automatic ARP Configuration NAT
```

## 3.20 Ensure Logging is enabled for Track Options of Global Properties (Automated)

Level: L1

Logging is set to Log or Popup Alert or Mail Alert or SNMP Trap Alert for the following
events

```text
SmartConsole > Global Properties > Log and Alert > Track Options
VPN successful key exchange
VPN packet handling errors
VPN configuration & key exchange errors
IP Options drop
Administrative Notification
Connection matched by SAM
Dynamic object resolution failure
Packet is incorrectly tagged
Packet tagging brute force attack
Checked the  Log every authenticated HTTP connection.
```

Appendix: Summary Table
Control Set
Correctly
Yes No
1 Password Policy
1.1 Ensure Minimum Password Length is set to 14 or higher
 
(Automated)
 1.2 Ensure Disallow Palindromes is selected (Automated)
 1.3 Ensure Password Complexity is set to 3 (Automated)
1.4 Ensure Check for Password Reuse is selected and  History
 
Length is set to 12 or more (Automated)
1.5 Ensure Password Expiration is set to 90 days (Automated)  
1.6 Ensure Warn users before password expiration is set to 7
 
days (Automated)
1.7 Ensure Lockout users after password expiration is set to 1
 
(Automated)
1.8 Ensure Deny access to unused accounts is selected
 
(Automated)
1.9 Ensure Days of non-use before lock-out is set to 30
 
(Automated)
1.10 Ensure Force users to change password at first login after
password was changed from Users page is selected  
(Automated)
1.11 Ensure Deny access after failed login attempts is selected
 
(Automated)
1.12 Ensure Maximum number of failed attempts allowed is set
 
to 5 or fewer (Automated)
1.13 Ensure Allow access again after time is set to 300 or more
 
seconds (Automated)
2 Device Setup
2.1 General Settings
2.1.1 Ensure 'Login Banner' is set (Automated)  
2.1.2 Ensure 'Message Of The Day (MOTD)' is set (Automated)  
2.1.3 Ensure Core Dump is enabled (Automated)  
2.1.4 Ensure Config-state is saved (Automated)  
2.1.5 Ensure unused interfaces are disabled (Automated)  
2.1.6 Ensure DNS server is configured (Automated)  
2.1.7 Ensure IPv6 is disabled if not used (Automated)  
2.1.8 Ensure Host Name is set (Automated)  
2.1.9 Ensure Telnet is disabled (Automated)  
2.1.10 Ensure DHCP is disabled (Automated)  
2.2 SNMP
2.2.1 Ensure SNMP agent is disabled (Automated)  
2.2.2 Ensure SNMP version is set to v3-Only (Automated)  
2.2.3 Ensure SNMP traps is enabled (Automated)  
2.2.4 Ensure SNMP traps receivers is set (Automated)  
2.3 NTP
2.3.1 Ensure NTP is enabled and IP address is set for Primary and
 
Secondary NTP server (Automated)
2.3.2 Ensure timezone is properly configured (Automated)  
2.4 Backup
2.4.1 Ensure 'System Backup' is set. (Automated)  
2.4.2 Ensure 'Snapshot' is set (Automated)  
2.4.3 Configuring Scheduled Backups (Manual)  
2.5 Authentication Settings
2.5.1 Ensure CLI session timeout is set to less than or equal to 10
 
minutes (Automated)
2.5.2 Ensure Web session timeout is set to less than or equal to 10
 
minutes (Automated)
2.5.3 Ensure Client Authentication is secured. (Automated)  
2.5.4 Ensure Radius or TACACS+ server is configured
 
(Automated)
2.5.5 Ensure allowed-client is set to those necessary for device
 
management (Automated)
2.6 Logging
2.6.1 Ensure mgmtauditlogs is set to on (Automated)  
2.6.2 Ensure auditlog is set to permanent (Automated)  
2.6.3 Ensure cplogs is set to on (Automated)  
3 Firewall Secure Settings
3.1 Enable the Firewall Stealth Rule (Automated)  
3.2 Configure a Default Drop/Cleanup Rule (Automated)  
3.3 Use Checkpoint Sections and Titles (Manual)  
3.4 Ensure Hit count is Enable for the rules (Automated)  
3.5 Ensure no Allow Rule with Any in Destination filed present
 
in the Firewall Rules (Automated)
3.6 Ensure no Allow Rule with Any in Source filed present in the
 
Firewall Rules (Automated)
3.7 Ensure no Allow Rule with Any in Services filed present in
 
the Firewall Rules (Automated)
3.8 Logging should be enable for all Firewall Rules (Manual)  
3.9 Review and Log Implied Rules (Automated)  
3.10 Ensure Drop Out of State TCP Packets is enabled
 
(Automated)
3.11 Ensure Drop Out of State ICMP Packets is enabled
 
(Automated)
3.12 Ensure Anti-Spoofing is enabled and action is set to Prevent
 
for all Interfaces (Automated)
3.13 Ensure Disk Space Alert is set (Automated)  
3.14 Ensure Accept RIP is not enabled (Automated)  
3.15 Ensure Accept Domain Name over TCP (Zone Transfer) is
 
not enabled (Automated)
3.16 Ensure Accept Domain Name over UDP (Queries) is not
 
enabled (Automated)
3.17 Ensure Accept ICMP Requests is not enabled (Automated)  
3.18 Ensure Allow bi-directional NAT is enabled (Automated)  
3.19 Ensure Automatic ARP Configuration NAT is enabled
 
(Automated)
3.20 Ensure Logging is enabled for Track Options of Global
 
Properties (Automated)
Appendix: Change History
Date Version Changes for this version
Jun 5, 2018 1.0.0 NEXT _Listing Order, Status_ on **[section]
1.10 Apply latest Gaia OS patches**
were updated.
Jan 8, 2019 1.1.0 ADD - Create subsection for
Restricting Access (Ticket 6082)
