# Remediation steps - CIS Cisco ASA 9.x Firewall Benchmark v1.1.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1.1 Ensure 'Logon Password' is set (Automated)

Level: L1

Run the following to set the login password.

```text
hostname(config)#passwd <login_password>
```

The login_password parameter should be the plain-text password used to log into the
system

## 1.1.2 Ensure 'Enable Password' is set (Automated)

Level: L1

Run the following to set the enable password.

```text
hostname(config)#enable password <enable_password> level <privilege_level>
```

The enable_password parameter should be the plain-text password used to log into the
enable mode
If the privilege level is not configured, the default one is 15

## 1.1.3 Ensure 'Master Key Passphrase' is set (Automated)

Level: L1

• Step 1: Set the master key passphrase with the following command:

```text
hostname (config)# key config-key password-encryption <passphrase>
```

The passphrase is between 8 and 128 characters long
• Step 2: Enable the AES encryption of existing keys of the running-configuration

```text
hostname(config)# password encryption aes
```

• Step 3: Run the following for the encryption of keys in the startup-configuration

```text
hostname(config)# write memory
```

## 1.1.4 Ensure 'Password Recovery' is disabled (Automated)

Level: L1

Run the following to disable the password recovery:

```text
hostname (config)# no service password-recovery
```

## 1.1.5 Ensure 'Password Policy' is enabled (Automated)

Level: L1

• Step 1: Run the following to set the password lifetime in days to less than or
equal to 365

```text
hostname(config)#password-policy lifetime 365
```

• Step 2: Run the following to set the minimum number of characters that must be
changed between the old and the new passwords, to be to be greater than or
equal to 14

```text
hostname(config)#password-policy minimum-changes 14
```

• Step 3: Run the following to set the minimum number of upper case characters in
the password, to be to be greater than or equal to 1

```text
hostname(config)#password-policy minimum-uppercase 1
```

• Step 4: Run the following to set the minimum number of lower case characters in
the password, to be to be greater than or equal to 1

```text
hostname(config)#password-policy minimum-lowercase 1
```

• Step 5: Run the following to set the minimum number of numeric characters in
the password, to be greater than or equal to 1

```text
hostname(config)#password-policy minimum-numeric 1
```

• Step 6: Run the following to set the minimum number of special characters in the
password, to be greater than or equal to 1

```text
hostname(config)#password-policy minimum-special 1
```

• Step 7: Run the following to set the password minimum length, to be greater than
or equal to 14

```text
hostname(config)#password-policy minimum-length 14
```

## 1.2.1 Ensure 'Domain Name' is set (Automated)

Level: L1

• Step 1: Acquire the enterprise domain name (enterprise_domain)
• Step 2: Run the following to configure the domain name

```text
hostname(config)#domain-name <enterprise_domain>
```

## 1.2.2 Ensure 'Host Name' is set (Automated)

Level: L1

• Step 1: Acquire the enterprise naming convention to build the name_of_device
• Step 2: Run the following to configure the device hostname

```text
hostname(config)#hostname <name_of_device>
```

## 1.2.3 Ensure 'Failover' is enabled (Automated)

Level: L1

Follow the steps below to enable active/standby failover. The commands are run in the
system execution space
• Step 1: For each appliance, identify the failover link physical interface
\<failover_interface_physical\> and assign it a name \<failover_interface_name\>
and IP address \<failover_interface_ip\> and subnet mask
\<failover_interface_mask\>. Identify the other device IP address for each
appliance as \<peer_failover_ip\>
• Step 2: For each appliance, identify the state link physical interface
\<state_interface_physical\> and assign it a name \<state_interface_name\> and IP
address \<state_interface_ip\> and subnet mask \<state_interface_mask\>. Identify
the other device IP address for each appliance as \<peer_state_ip\>
• Step 3: Run the following on the Active device to set it as primary node

```text
hostname(config)#failover lan unit primary
```

• Step 4: Run the following on the Standby device to set it as secondary node

```text
hostname(config)#failover lan unit secondary
```

• Step 5: Run the following on both security appliances

```text
hostname(config)#failover lan interface <failover_interface_name> <failover_interface_physical>
hostname(config)#failover interface ip <failover_interface_name> <failover_interface_ip> <failover_interface_mask> standby <peer_failover_ip>
hostname(config)#interface <failover_interface_physical>
hostname(config-if)#no shutdown
hostname(config)#failover link <state_interface_name> <state_interface_physical>
hostname(config)#failover interface ip <state_interface_name> <state_interface_ip> <state_interface_mask> standby  <peer_state_ip>
hostname(config)#interface <state_interface_physical>
hostname(config-if)#no shutdown
hostname(config)#failover
hostname(config)#write memory
```

• Step 6: Set up IPSEC preshared key

```text
hostname(config)#failover ipsec pre-shared-key ***********
```

## 1.2.4 Ensure 'Unused Interfaces' is disable (Automated)

Level: L1

• Step 1: Identify the physical name \<interface_physical_name\> of the unused
interfaces that are not disabled
• Step 2: For each of the identified interfaces, run the following command

```text
Hostname(config)#interface <interface_physical_name>
Hostname(config-if)#shutdown
```

## 1.3.1 Ensure 'Image Integrity' is correct (Manual)

Level: L1

Download a new image from the Cisco.com website and apply the audit procedure until
obtaining the message 'Verified' at the end of the output.

## 1.3.2 Ensure 'Image Authenticity' is correct (Automated)

Level: L1

• Step 1: Correct the errors on the hardware and software
• Step 2: Run the audit procedure until the system is compliant
• Step 3: Implement secure delivery of hardware and harden the software
distribution server

## 1.4.1.1 Ensure 'aaa local authentication max failed attempts' is set to less than or equal to '3' (Automated)

Level: L1

Run the following to configure the maximum number of consecutive local login failures
to be less than or equal to 3

```text
hostname(config)# aaa local authentication attempts max-fail 3
```

## 1.4.1.2 Ensure "Emergency" account is set (Manual)

Level: L1

Run the following to set a local username and password.

```text
hostname(config)#username <local_username> password <local_password> privilege <level>
```

The privilege level is chosen between 0 and 15. If the privilege is not configured, the
default one is 2.

## 1.4.1.3 Ensure known default accounts do not exist (Automated)

Level: L1

• Step 1: Acquire the Enterprise customized administrative account
\<customized\_admin\_account\> and password \<admin\_password\>
• Step 2: Run the following to create the customized administrative account as well
as the required privilege level \<privilege\_level\>

```text
hostname(config)#username <customized_admin_account> password <admin_password> privilege <privilege_level>
```

• Step 3: Run the following to delete the known default accounts identified during
the audit

```text
hostname(config)# no username <known_default_account>
```

## 1.4.2.1 Ensure 'TACACS+/RADIUS' is configured correctly (Automated)

Level: L2

• Step 1: Acquire the enterprise standard protocol (protocol_name) for
authentication (TACACS+ or RADIUS)
• Step 2: Run the following to configure the AAA server-group for the required
protocol

```text
hostname(config)#aaa-server <server-group_name> protocol <protocol_name>
```

• Step 3: Run the following to configure the AAA server:

```text
hostname(config)#aaa-server <server-group_name> (<interface_name>) host <aaa-
server_ip> <shared_key>
```

server-group_name: the above server-group configured
interface_name: the network interface from which the AAA server will be accessed
aaa-server_ip: the IP address of the AAA server
shared_key: the TACACS+ or RADIUS shared key

## 1.4.3.1 Ensure 'aaa authentication enable console' is configured correctly (Automated)

Level: L1

Configure the aaa authentication for enable access using the TACACS+ server-group
as primary method and the local database as backup method

```text
hostname(config)# aaa authentication enable console <server-group_name> local
```

## 1.4.3.2 Ensure 'aaa authentication http console' is configured correctly (Automated)

Level: L1

Configure the aaa authentication for http using the TACACS+ server-group as primary
method and the local database as backup method.

```text
hostname(config)#aaa authentication http console <server-group_name> local
```

## 1.4.3.3 Ensure 'aaa authentication secure-http-client' is configured correctly (Automated)

Level: L1

Configure the secure aaa authentication for http

```text
hostname(config)#aaa authentication secure-http-client
```

## 1.4.3.4 Ensure 'aaa authentication ssh console' is configured correctly (Automated)

Level: L1

Configure the aaa authentication ssh using the TACACS+ server-group as primary
method and the local database as backup method.

```text
hostname(config)#aaa authentication ssh console <server-group_name> local
```

## 1.4.4.1 Ensure 'aaa command authorization' is configured correctly (Automated)

Level: L1

Run the following to determine the remote the TACACS+/RADIUS servers
(server_group_name) as source of authorization and the local database (LOCAL) as
fallback method if the remote servers are not available.

```text
hostname(config)# aaa authorization command <server-group_name> LOCAL
```

This implies that locally, each privilege has its sets of commands configured and
username associated just in accordance with the privilege and command definition in
the remote servers.

## 1.4.4.2 Ensure 'aaa authorization exec' is configured correctly (Automated)

Level: L1

Run the following to enable the AAA authorization exec

```text
hostname(config)# aaa authorization exec authentication-server auto-enable
```

## 1.4.5.1 Ensure 'aaa accounting command' is configured correctly (Automated)

Level: L1

Run the following in order to record all the commands entered at all the privilege levels
and to send them to the AAA servers

```text
hostname(config)# aaa accounting command <server-group_name>
```

## 1.4.5.2 Ensure 'aaa accounting for SSH' is configured correctly (Automated)

Level: L1

Run the following in order to record ssh session start and stop and to send them to the
AAA servers

```text
hostname(config)#aaa accounting ssh console <server-group_name>
```

## 1.4.5.3 Ensure 'aaa accounting for EXEC mode' is configured correctly (Automated)

Level: L1

Run the following in order to record exec mode session start and stop and to send them
to the AAA servers

```text
hostname(config)# aaa accounting enable console <server-group_name>
```

## 1.5.1 Ensure 'ASDM banner' is set (Automated)

Level: L1

Run the following command to set the ASDM banner where \<line_of_message\> is a line
of the banner text.

```text
hostname(config)#banner asdm <line_of_message>
```

Repeat the command for each line if the banner text has several lines.

## 1.5.2 Ensure 'EXEC banner' is set (Automated)

Level: L1

Run the following command to set the EXEC banner where \<line_of_message\> is a line
of the banner text.

```text
hostname(config)#banner exec <line_of_message>
```

Repeat the command for each line if the banner text has several lines.

## 1.5.3 Ensure 'LOGIN banner' is set (Automated)

Level: L1

Run the following command to set the LOGIN banner where \<line_of_message\> is a
line of the banner text.

```text
hostname(config)#banner login <line_of_message>
```

Repeat the command for each line if the banner text has several lines.

## 1.5.4 Ensure 'MOTD banner' is set (Automated)

Level: L1

Run the following command to set the MOTD banner where \<line_of_message\> is a
line of the banner text.

```text
hostname(config)#banner motd <line_of_message>
```

Repeat the command for each line if the banner text has several lines.

## 1.6.1 Ensure 'SSH source restriction' is set to an authorized IP address (Automated)

Level: L1

Run the following to enable SSH access source restriction

```text
hostname(config)#ssh <source_ip> <source_netmask> <interface_name>
```

## 1.6.2 Ensure 'SSH version 2' is enabled (Automated)

Level: L1

Run the following to enable SSH version 2

```text
hostname(config)# ssh version 2
```

## 1.6.3 Ensure 'RSA key pair' is greater than or equal to 2048 bits (Automated)

Level: L2

• Step 1: Acquire the enterprise standard RSA key size greater or equal than 2048
bits
• Step 2: If the audit procedure revealed existing non-compliant key pairs, run the
following to remove them:

```text
hostname(config)#crypto key zeroize rsa
```

• Step 3: Run the following to generate compliant RSA key pair:

```text
hostname(config)# crypto key generate rsa modulus <enterprise_RSA_key_size>
```

• Step 4: Run the following to save the RSA keys to persistent Flash memory

```text
hostname(config)#write memory
```

## 1.6.4 Ensure 'SCP protocol' is set to Enable for files transfers (Automated)

Level: L2

Run the following command to enable secure copy

```text
hostname(config)# ssh scopy enable
```

## 1.6.5 Ensure 'Telnet' is disabled (Automated)

Level: L1

Run the following to remove the telnet access

```text
hostname(config)#no telnet 0.0.0.0 0.0.0.0 <interface_name>
```

## 1.7.1 Ensure 'HTTP source restriction' is set to an authorized IP address (Automated)

Level: L2

Run the following to enable HTTP access source restriction

```text
hostname(config)#http <source_ip> <source_netmask> <interface_name>
```

## 1.7.2 Ensure 'TLS 1.2' or greater is set for HTTPS access (Automated)

Level: L1

For version 8.x, run the following command to enable AES 256 algorithm

```text
hostname(config)# ssl encryption aes256-sha1
```

For version 9.x, run the following command to enable AES 256 algorithm

```text
hostname(config)# ssl cipher tlsv1.2
```

## 1.7.3 Ensure 'SSL AES 256 encryption' is set for HTTPS access (Automated)

Level: L1

For version 9.x, run the following command to enable AES 256 algorithm

```text
hostname(config)# ssl cipher tlsv1.2 custom AES256-SHA
```

## 1.8.1 Ensure 'console session timeout' is less than or equal to '5' minutes (Automated)

Level: L1

• Step 1: Run the following command to set the console timeout to less than or
equal to 5 minutes

```text
hostname(config)# console timeout 5
```

## 1.8.2 Ensure 'SSH session timeout' is less than or equal to '5' minutes (Automated)

Level: L1

• Step 1: Run the following to set the SSH timeout to 5 minutes

```text
hostname(config)# ssh timeout 5
```

## 1.8.3 Ensure 'HTTP idle timeout' is less than or equal to '5' minutes (Automated)

Level: L1

• Step 1: Run the following to set the HTTP timeout to less than or equal to 5
minutes

```text
hostname(config)# http server idle-timeout 5
```

## 1.9.1.1 Ensure 'NTP authentication' is enabled (Automated)

Level: L1

Run the following command to enable NTP authentication

```text
hostname(config)#ntp authenticate
```

## 1.9.1.2 Ensure 'NTP authentication key' is configured correctly (Automated)

Level: L1

• Step 1: Run the following to set the authentication key ID \<key_id\>

```text
hostname(config)# ntp trusted-key <key_id>
```

• Step 2: Run the following to configure the authentication key
\<authentication_key\>

```text
hostname(config)# ntp authentication-key <key_id> md5 <authentication_key>
```

## 1.9.1.3 Ensure 'trusted NTP server' exists (Automated)

Level: L1

• Step 1: Acquire the authentication key ID \<key_id\>, the IP address of the NTP
server \<ip_address\> and the interface \<interface_name\> used by the appliance
to communicate with the NTP server.
• Step 2: Run the following to configure the trusted NTP server

```text
hostname(config)# ntp server <ip_address> key <key_id> source <interface_name>
```

## 1.9.2 Ensure 'local timezone' is properly configured (Automated)

Level: L1

• Step 1: Acquire standard zone name (enterprise_zone_name) used by the
enterprise (GMT, UTC, EDT, PST)
• Step 2: Run the following to configure the required value

```text
hostname(config)# clock timezone <enterprise_zone_name> <local_offset>
```

## 1.10.1 Ensure 'logging' is enabled (Automated)

Level: L1

Run the following to enable logging

```text
hostname(config)#logging enable>
```

## 1.10.2 Ensure 'logging to monitor' is disabled (Automated)

Level: L1

Run the following command to disable the logging monitor

```text
hostname(config)#no logging monitor
```

## 1.10.3 Ensure 'syslog hosts' is configured correctly (Automated)

Level: L1

Run the following to configure the Syslog server

```text
hostname(config)# logging host <interface_name> <host_ip_address>
```

## 1.10.4 Ensure 'logging with the device ID' is configured correctly (Automated)

Level: L1

Run the following to enable logging with the device hostname:

```text
hostname(config)#logging device-id hostname
```

In a multi-context security appliance, run the following command:

```text
hostname(config)#logging device-id context-name
```

## 1.10.5 Ensure 'logging history severity level' is set to greater than or equal to '5' (Automated)

Level: L1

• Step 1: Run the following command to set the logging level to 5:

```text
hostname(config)# logging history 5
```

The severity level can be chosen between 0 and 7

## 1.10.6 Ensure 'logging with timestamps' is enabled (Automated)

Level: L1

Run the following command to enable the logging timestamp

```text
hostname(config)#logging timestamp
```

## 1.10.7 Ensure 'logging buffer size' is greater than or equal to '524288' bytes (512kb) (Automated)

Level: L1

• Step 1: Run the following command to set the logging buffer-size to 524288
The size is in bytes and is to be chosen between 4096 and 1048576 bytes

```text
hostname(config)# logging buffer-size 524288
```

## 1.10.8 Ensure 'logging buffered severity level' is greater than or equal to '3' (Automated)

Level: L1

• Step 1: Run the following command to set the Logging Buffered to greater than
or equal to 3:

```text
hostname(config)# logging buffered 3
```

The severity level can be chosen between 0 through 7

## 1.10.9 Ensure 'logging trap severity level' is greater than or equal to '5' (Automated)

Level: L1

• Step 1: Run the following command to verify logging trap is equal to 5:

```text
hostname(config)# logging trap 5
```

The severity level can be chosen between 0 and 7

## 1.10.10 Ensure email logging is configured for critical to emergency (Automated)

Level: L1

• Step 1: Run the following to enable email logging for logs with severity level from
critical and above (critical, alert and emergency)

```text
hostname(config)#logging mail critical
```

• Step 2: Obtain from the mail server administrator to create an firewall email
account \<firewall_email_account\> and run the following to enable the account as
email source address in the firewall

```text
hostname(config)#logging from-address <firewall_email_account>
```

• Step 3: Acquire the firewall administrator email account \<firewall_admin_email\>
and run the following for the security appliance to send logs to its administrator
email account

```text
hostname(config)#logging recipient-address <firewall_admin_email>
```

• Step 4: Obtain from the mail server administrator the mail server IP address
\<mail_server_ip\> and run the following to configure it in the firewall

```text
hostname(config)#smtp-server <mail_server_ip>
```

## 1.11.1 Ensure 'snmp-server group' is set to 'v3 priv' (Automated)

Level: L1

Run the following to configure the SNMP v3 group.

```text
hostname(config)# snmp-server group <group_name> v3 priv
```

## 1.11.2 Ensure 'snmp-server user' is set to 'v3 auth SHA' (Automated)

Level: L1

Run the following:

```text
hostname(config)#snmp-server user <snmp_username>  <group-name> v3 auth SHA <authentication_password> priv AES 256 <encryption_password>
```

## 1.11.3 Ensure 'snmp-server host' is set to 'version 3' (Automated)

Level: L1

Run the following to configure the SNMP v3 host

```text
hostname(config)# snmp-server host <interface_name> <host_ip_address> version 3 <snmp_user>
```

## 1.11.4 Ensure 'SNMP traps' is enabled (Automated)

Level: L1

Run the following command to enable SNMP traps

```text
hostname(config)# snmp-server enable traps snmp authentication
hostname(config)# snmp-server enable traps snmp coldstart
hostname(config)# snmp-server enable traps snmp linkdown
hostname(config)# snmp-server enable traps snmp linkup
```

## 1.11.5 Ensure 'SNMP community string' is not the default string (Automated)

Level: L1

Run the following command to configure the SNMP community string

```text
hostname(config)#snmp-server community <snmp_community_string>
```

In a multi-context environment, run the same command in the context.

## 2.1.1 Ensure 'OSPF authentication' is enabled (Automated)

Level: L2

• Step 1: Acquire the interface \<interface_name\> used by the firewall to receive
OSPF routing updates and the area ID \<area_id\>
• Step 2: Agree with the neighbor device on the authencation key \<key_value\> and
determine an authentication key ID \<key_id\>
• Step 3: Run the following to enable OSPF authentication

```text
hostname(config)#interface <interface_name>
hostname(config-if)#ospf authentication message-digest
hostname(config-if)#ospf message-digest-key <key_id> md5 <key_value>
hostname(config-if)#exit
hostname(config)#area <area_id> authentication message-digest
```

## 2.1.2 Ensure 'EIGRP authentication' is enabled (Automated)

Level: L2

• Step 1: Acquire the interface \<interface_name\> used by the firewall to receive
EIGRP routing updates and the EIGRP Autonomous System number
\<as_number\>
• Step 2: Agree with the neighbor device on the authencation key \<key_value\> and
determine an authentication key ID \<key_id\>
• Step 3: Run the following to enable RIP authentication

```text
hostname(config)#interface <interface_name>
hostname(config-if)#authentication mode eigrp <as_number> md5
hostname(config-if)#authentication key eigrp <as_number> <key_value> key-id <key_id>
```

## 2.1.3 Ensure 'BGP authentication' is enabled (Automated)

Level: L2

Step 1
Enable BGP.
Step 2
Define the Best Path for a BGP Routing Process.
Step 3
Configure Policy Lists.
Step 4
Configure AS Path Filters.
Step 5
Configure Community Rules.
Step 6
Configure IPv4 Address Family Settings.
Step 7
Configure IPv6 Address Family Settings.

```text
ciscoasa#(config)router bgp 2
ciscoasa(config-router)# bgp default local-preference 500
ciscoasa(config)# policy-list Example-policy-list1 permit
ciscoasa(config)# as-path access-list 35 permit testaspath
ciscoasa(config)# community-list standard excomm1 permit 100 internet no-advertise no-export
ciscoasa(config-router-af)# bgp router-id 10.86.118.3
ciscoasa(config-router-af) aggregate-address 10.86.118.0 255.255.255.0 as-set summary-only suppress-map example1 advertise-map example1 attribute-map example1
```

## 2.2 Ensure 'noproxyarp' is enabled for untrusted interfaces (Automated)

Level: L2

• Step 1: Acquire the name of the untrusted interface \<untrusted_interface_name\>
• Step 2: Run the following command to disable the Proxy-ARP on the untrusted
interface.

```text
hostname(config)# sysopt noproxyarp <untrusted_interface_name>
```

## 2.3 Ensure 'DNS Guard' is enabled (Automated)

Level: L2

Run the following command to enable the DNS Guard function.

```text
hostname(config)# dns-guard
```

## 2.4 Ensure DHCP services are disabled for untrusted interfaces (Automated)

Level: L1

• Step 1: Acquire the name of the untrusted interface \<untrusted_interface_name\>
• Step 2: Run the following command to disable DHCP service on the untrusted
interface

```text
hostname(config)# no dhcpd enable <untrusted_interface_name>
```

• Step 3: Run the following command to disable DHCP Relay service on the
untrusted interface

```text
hostname(config)# no dhcprelay enable <untrusted_interface_name>
```

## 2.5 Ensure ICMP is restricted for untrusted interfaces (Automated)

Level: L1

• Step 1: Acquire the untrusted interface name \<untrusted_interface_name\>, the
trusted subnet and corresponding subnet mask
• Step 2: Run the following command to allow ICMP from the trusted subnet to the
untrusted interface. Repeat the command if there are more than one trusted
subnets identified.

```text
hostname(config)# icmp permit <subnet> <mask> <untrusted_interface_name>
```

• Step 3: Run the following command to deny ICMP from all other sources to the
untrusted interface.

```text
hostname(config)# icmp deny any<untrusted_interface_name>
```

## 3.1 Ensure DNS services are configured correctly (Automated)

Level: L1

• Step 1: Run the following to enable the DNS lookup

```text
hostname(config)# dns domain-lookup <interface_name>
```

\<interface_name\> is the name of the interface connected to the DNS server
• Step 2: Configure the group of DNS servers

```text
hostname(config)# dns server-group DefaultDNS
```

• Step 3: Acquire the enterprise authorized DNS servers' IP addresses
\<dns_ip_address\> and for each of them, run the following command to configure
the DNS server in the DNS server group

```text
hostname(config-dns-server-group)#name-server <dns_ip_address>
```

## 3.2 Ensure intrusion prevention is enabled for untrusted interfaces (Automated)

Level: L1

• Step 1: Acquire the Enterprise standard action \<prevention_action\> to be
performed when an attack signature is matched. It is to be chosen between 'drop'
(The packet is dropped) and 'reset' (The packet is dropped and the connection
closed)
• Step 2: Run the following to enable the audit policy against the attack signatures
with the Enterprise standard action

```text
hostname(config)# ip audit name <audit_name> attack action alarm <prevention_action>
```

• Step 3: Identify the untrusted interface \<interface_name\>
• Step 4: Run the following to enable the intrusion prevention on the untrusted
interface

```text
hostname(config)# ip audit interface <interface_name> <audit_name>
```

## 3.3 Ensure packet fragments are restricted for untrusted interfaces (Automated)

Level: L1

• Step 1: Acquire the name of the untrusted interface \<interface_name\>
• Step 2: Run the following command to deny fragments on the interface.

```text
hostname(config)#fragment chain 1 <interface_name>
```

## 3.4 Ensure non-default application inspection is configured correctly (Manual)

Level: L1

Run the following to enable the inspection of the protocol:

```text
hostname(config)# policy-map global_policy
hostname(config-pmap)# class inspection_default
hostname(config-pmap-c)# inspect <protocol_name>
hostname(config-pmap-c)# exit
hostname(config-pmap)# exit
hostname(config)#service-policy global_policy global
```

## 3.5 Ensure DOS protection is enabled for untrusted interfaces (Manual)

Level: L1

• Step 1: Acquire the enterprise standard values for maximum connections,
maximum embryonic connections, maximum connections per client and
maximum embryonic connections per client
• Step 2: Run the following to configure the class to identify the traffic on which
DOS protection should be performed.

```text
hostname(config)# class-map <class_name>
hostname(config-cmap)# match any
```

Step 3: Run the following to configure the policy that will determine the maximum
connections to be applied on the class previously configured

```text
hostname(config)# policy-map <policy_name>
hostname(config-pmap)# class <class_name>
hostname(config-pmap-c)# set connection conn-max <enterprise_max_number>
hostname(config-pmap-c)# set connection embryonic-conn-max <enterprise_max_number>
hostname(config-pmap-c)# set connection  per-client-embryonic-max <enterprise_max_number>
hostname(config-pmap-c)# set connection per-client-max <enterprise_max_number>
```

The enterprise_max_number parameter is to be taken between 0 and 65535.
• Step 4: Run the following to apply the policy previously configured on the
untrusted

```text
hostname(config-pmap-c)# service-policy <policy_name> interface <untrusted_interface_name>
```

## 3.6 Ensure 'threat-detection statistics' is set to 'tcp-intercept' (Automated)

Level: L1

Run the following to enable threat detection statistics for TCP Intercept

```text
hostname(config)# threat-detection statistics tcp-intercept
```

## 3.7 Ensure 'ip verify' is set to 'reverse-path' for untrusted interfaces (Automated)

Level: L1

• Step 1: Acquire the name of the untrusted interface \<interface_name\>
• Step 2: Run the following command to enable protection against IP spoofing

```text
hostname(config)# ip verify reverse-path interface <interface_name>
```

## 3.8 Ensure 'security-level' is set to '0' for Internet-facing interface (Automated)

Level: L1

• Step 1: Acquire the physical name of the Internet facing interface
\<interface_physical_name\>
• Step 2: Run the following command assigned the security-level 0

```text
hostname(config)#interface <interface_physical_name>
hostname(config-if)#security-level 0
```

## 3.9 Ensure Botnet protection is enabled for untrusted interfaces (Automated)

Level: L2

• Step 1: Run the following command to ensure that the DNS server is available.

```text
hostname#sh run | i name-server
```

If there is no DNS server, configure the DNS server according to the related
recommendation.
• Step 2: Run the following commands to enable the security appliance to
download and use for inspection the lists of known malware websites

```text
hostname(config)#dynamic-filter updater-client enable
hostname(config)#dynamic-filter use-database
```

• Step 3: Run the following command to create a class map for the security
appliance to match the DNS traffic

```text
hostname(config)#class-map <dns_class_map_name>
hostname(config-cmap)#match port udp eq domain
```

• Step 4: Run the following to create the policy-map in order to ask the appliance
to inspect the matched DNS traffic and to compare the domain name in the DNS
traffic with the list of known malware related domain names.

```text
hostname(config)#policy-map <dns_policy_map_name>
hostname(config-pmap)# class <dns_class_map_name>
hostname(config-pmap-c)# inspect dns preset_dns_map dynamic-filter-snoop
```

• Step 5: Run the following for the inspection to be applied on the untrusted
interface

```text
hostname(config)# service-policy <dns_policy_map_name> interface <untrusted_interface_name>
```

• Step 6: Run the following to monitor the Botnet traffic crossing the untrusted
interface

```text
hostname(config)# dynamic-filter enable interface <untrusted_interface_name>
```

• Step 7: Run the following to drop any identified Botnet traffic on the untrusted
interface

```text
hostname(config)# dynamic-filter drop blacklist interface <untrusted_interface_name>
```

## 3.10 Ensure ActiveX filtering is enabled (Automated)

Level: L2

• Step 1: Acquire the TCP port used for the HTTP traffic containing ActiveX
objects, the IP address \<internal_users_ip\> and mask \<internal_users_mask\> of
internal users generating the HTTP traffic, and the IP address
\<external_servers_ip\> and mask \<external_servers_mask\> of the external
servers to which the internal users connect and that are source of ActiveX
objects.
• Step 2: Run the following command to filter ActiveX applets.

```text
hostname(config)# filter activex <port> <internal_users_ip> <internal_users_mask> <external_servers_ip> <external_servers_mask>
```

## 3.11 Ensure Java applet filtering is enabled (Automated)

Level: L2

• Step 1: Acquire the TCP port used for the HTTP traffic containing Java objects,
the IP address \<internal_users_ip\> and mask \<internal_users_mask\> of internal
users generating the HTTP traffic, and the IP address \<external_servers_ip\> and
mask \<external_servers_mask\> of the external servers to which the internal
users connect and that are source of Java objects.
• Step 2: Run the following command to filter Java applets.

```text
hostname(config)# filter java <port> <internal_users_ip> <internal_users_mask> <external_servers_ip> <external_servers_mask>
```

## 3.12 Ensure explicit deny in access lists is configured correctly (Automated)

Level: L1

• Step 1: Acquire the name \<access-list_name\> of the access-list that is not
compliant from the audit procedure
• Step 2: Run the following to configure the explicit deny.

```text
hostname(config)#<access-list_name> extended deny ip any any log
```

The statement will be placed at the end of the access-list

## 3.13 Ensure VPN traffic goes through the relevant ACL (Manual)

Level: L2

Summary
• Step 1: determine on which interface(s) the IPSEC tunnel ends
• Step 2: determine the ACL applied to the interface
• Step 3: add an ACE to the ACL to permit the traffic temporarily
• Step 4: disable the bypass
Step 1

```text
hostname# show run full | grep crypto.map..*.interface.
crypto map my_remote_sites interface outside
```

In this example, the crypto map my_remote_sites is applied to the interface outside: the
IPSEC tunnel terminates on the interface outside.
Step 2

```text
hostname# sh run access-group | grep interface.outside
access-group outside_acl in interface outside
```

The ACL outside_acl is applied to the interface outside.
Step 3
Note: this considers that the remote site networks are defined in an object called obj-
remote-site and the local site networks in an object called obj-local-site. The ACE is
added as the first entry in this case but could be after an initial series of denies to known
"bad" destinations.

```text
hostname(config)# access-list outside_acl line 1 permit ip object obj-remote-site object obj-local-site log notifications
hostname(config)# access-list outside_acl line 2 remark Temporary permit from remote site. Restrict as soon as possible.
```

Step 4

```text
hostname(config)# no sysopt connection permit-vpn
```
