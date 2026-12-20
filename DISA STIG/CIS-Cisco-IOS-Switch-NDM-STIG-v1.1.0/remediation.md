# Remediation steps - CIS Cisco IOS Switch NDM STIG Benchmark v1.1.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 CISC-ND-000010 The Cisco switch must be configured to limit the number of concurrent management sessions to an organization-defined number. (Automated)

Level: CAT II

Configure the switch to limit the number of concurrent management sessions to an
organization-defined number as shown in the example below:

```text
SW4(config)#ip http max-connections 2
SW4(config)#line vty 0 1
SW4(config)#transport input ssh
SW4(config)#line vty 2 4
SW4(config)#transport input none
```

## 1.2 CISC-ND-000090 The Cisco switch must be configured to automatically audit account creation. (Automated)

Level: CAT II

Configure the switch to log account creation using the following commands:

```text
SW4(config)#archive
SW4(config-archive)#log config
SW4(config-archive-log-cfg)#logging enable
SW4(config-archive-log-cfg)#end
```

## 1.3 CISC-ND-000100 The Cisco switch must be configured to automatically audit account modification. (Automated)

Level: CAT II

Configure the switch to log account modification using the following commands:

```text
SW4(config)#archive
SW4(config-archive)#log config
SW4(config-archive-log-cfg)#logging enable
SW4(config-archive-log-cfg)#end
```

## 1.4 CISC-ND-000110 The Cisco switch must be configured to automatically audit account disabling actions. (Automated)

Level: CAT II

Configure the switch to log account disabling using the following commands:

```text
SW4(config)#archive
SW4(config-archive)#log config
SW4(config-archive-log-cfg)#logging enable
SW4(config-archive-log-cfg)#end
```

## 1.5 CISC-ND-000120 The Cisco switch must be configured to automatically audit account removal actions. (Automated)

Level: CAT II

Configure the switch to log account removal using the following commands:

```text
SW4(config)#archive
SW4(config-archive)#log config
SW4(config-archive-log-cfg)#logging enable
SW4(config-archive-log-cfg)#end
```

## 1.6 CISC-ND-000140 The Cisco switch must be configured to enforce approved authorizations for controlling the flow of management information within the device based on control policies. (Manual)

Level: CAT II

Configure the Cisco switch to restrict management access to specific IP addresses via
SSH as shown in the example below:

```text
SW2(config)#ip access-list extended MANAGEMENT_NET
SW2(config-ext-nacl)#permit x.x.x.0 0.0.0.255
SW2(config-ext-nacl)#exit
SW2(config)#line vty 0 1
SW2(config-line)#transport input ssh
SW2(config-line)#access-class MANAGEMENT_NET in
SW2(config-line)#end
```

## 1.7 CISC-ND-000150 The Cisco switch must be configured to enforce the limit of three consecutive invalid logon attempts, after which time it must lock out the user account from accessing the device for 15 minutes. (Automated)

Level: CAT II

Configure the Cisco switch to enforce the limit of three consecutive invalid logon
attempts as shown in the example below:

```text
SW2(config)#login block-for 900 attempts 3 within 120
```

## 1.8 CISC-ND-000160 The Cisco switch must be configured to display the Standard Mandatory DoD Notice and Consent Banner before granting access to the device. (Manual)

Level: CAT II

Configure the Cisco switch to display the Standard Mandatory DoD Notice and Consent
Banner before granting access as shown in the following example:

```text
SW1(config)#banner login #
Enter TEXT message. End with the character '#'.
You are accessing a U.S. Government (USG) Information System (IS) that is provided for USG-authorized use only.
By using this IS (which includes any device attached to this IS), you consent to the following conditions:
-The USG routinely intercepts and monitors communications on this IS for purposes including, but not limited to, penetration testing, COMSEC monitoring, network operations and defense, personnel misconduct (PM), law enforcement (LE), and counterintelligence (CI) investigations.
-At any time, the USG may inspect and seize data stored on this IS. -Communications using, or data stored on, this IS are not private, are subject to routine monitoring, interception, and search, and may be disclosed or used for any USG-authorized purpose.
-This IS includes security measures (e.g., authentication and access controls) to protect USG interests--not for your personal benefit or privacy. -Notwithstanding the above, using this IS does not constitute consent to PM, LE or CI investigative searching or monitoring of the content of privileged communications, or work product, related to personal representation or services by attorneys, psychotherapists, or clergy, and their assistants. Such communications and work product are private and confidential. See User Agreement for details. #
SW1(config)#end
```

## 1.9 CISC-ND-000210 The Cisco device must be configured to audit all administrator activity. (Automated)

Level: CAT II

Configure the switch to log administrator activity as shown in the example below:

```text
SW1(config)#logging userinfo
SW1(config)#archive
SW1(config-archive)#log config
SW1(config-archive-log-cfg)#logging enable
SW1(config-archive-log-cfg)#end
```

## 1.10 CISC-ND-000280 The Cisco switch must produce audit records containing information to establish when (date and time) the events occurred. (Manual)

Level: CAT II

Configure the switch to include the date and time on all log records as shown in the
example below:

```text
SW1(config)#service timestamps log datetime localtime
```

## 1.11 CISC-ND-000290 The Cisco switch must produce audit records containing information to establish where the events occurred. (Manual)

Level: CAT II

Configure the log-input parameter after any deny statements to provide the location as
to where packets have been dropped via an ACL:

```text
SW1(config)#ip access-list extended BLOCK_INBOUND
SW1(config-ext-nacl)#deny icmp any any log-input
```

## 1.12 CISC-ND-000380 The Cisco switch must be configured to protect audit information from unauthorized modification. (Automated)

Level: CAT II

If persistent logging is enabled, configure the switch to only allow administrators with
privilege level "15" access to the file system as shown in the example below:

```text
SW4(config)#file privilege 15
```

## 1.13 CISC-ND-000330 The Cisco switch must be configured to generate audit records containing the full-text recording of privileged commands. (Automated)

Level: CAT II

Configure the Cisco switch to log all configuration changes as shown in the example
below:

```text
SW4(config)#archive
SW4(config-archive)#log config
SW4(config-archive-log-cfg)#logging enable
SW4(config-archive-log-cfg)#end
```

## 1.14 CISC-ND-000390 The Cisco switch must be configured to protect audit information from unauthorized deletion. (Automated)

Level: CAT II

If persistent logging is enabled, configure the switch to only allow administrators with
privilege level "15" access to the file system as shown in the example below:

```text
SW4(config)#file privilege 15
```

## 1.15 CISC-ND-000460 The Cisco switch must be configured to limit privileges to change the software resident within software libraries. (Automated)

Level: CAT II

If persistent logging is enabled, configure the switch to only allow administrators with
privilege level "15" access to the file system as shown in the example below:

```text
SW4(config)#file privilege 15
```

## 1.16 CISC-ND-000470 The Cisco switch must be configured to prohibit the use of all unnecessary and non-secure functions and services. (Automated)

Level: CAT I

Disable the following services if enabled as shown in the example below:

```text
SW2(config)#no boot network
SW2(config)#no ip boot server
SW2(config)#no ip bootp server
SW2(config)#no ip dns server
SW2(config)#no ip identd
SW2(config)#no ip finger
SW2(config)#no ip http server
SW2(config)#no ip rcmd rcp-enable
SW2(config)#no ip rcmd rsh-enable
SW2(config)#no service config
SW2(config)#no service finger
SW2(config)#no service tcp-small-servers
SW2(config)#no service udp-small-servers
SW2(config)#no service pad
SW2(config)#no service call-home
SW2(config)#end
```

## 1.17 CISC-ND-000490 The Cisco switch must be configured with only one local account to be used as the account of last resort in the event the authentication server is unavailable. (Manual)

Level: CAT II

Step 1: Configure a local account with the necessary privilege level to troubleshoot
network outage and restore operations as shown in the following example:

```text
SW2(config)#username xxxxxxxxxxx privilege 10 common-criteria-policy PASSWORD_POLICY password xxxxxxxxxx
```

Step 2: Configure the authentication order to use the local account if the authentication
server is not reachable as shown in the following example:

```text
SW2(config)#aaa authentication login default group tacacs+ local
```

## 1.18 CISC-ND-000550 The Cisco switch must be configured to enforce a minimum 15-character password length. (Automated)

Level: CAT II

Configure the Cisco switch to enforce a minimum 15-character password length as
shown in the example below:

```text
SW1(config)#aaa common-criteria policy PASSWORD_POLICY
SW1(config-cc-policy)#min-length 15
SW1(config-cc-policy)#exit
```

## 1.19 CISC-ND-000570 The Cisco switch must be configured to enforce password complexity by requiring that at least one uppercase character be used. (Automated)

Level: CAT II

Configure the Cisco switch to enforce password complexity by requiring that at least
one uppercase character be used as shown in the example below:

```text
SW1(config)#aaa common-criteria policy PASSWORD_POLICY
SW1(config-cc-policy)#upper-case 1
SW1(config-cc-policy)#exit
```

## 1.20 CISC-ND-000590 The Cisco switch must be configured to enforce password complexity by requiring that at least one numeric character be used. (Automated)

Level: CAT II

Configure the Cisco switch to enforce password complexity by requiring that at least
one numeric character be used as shown in the example below:

```text
SW1(config)#aaa common-criteria policy PASSWORD_POLICY
SW1(config-cc-policy)#numeric-count 1
SW1(config-cc-policy)#exit
```

## 1.21 CISC-ND-000580 The Cisco switch must be configured to enforce password complexity by requiring that at least one lowercase character be used. (Automated)

Level: CAT II

Configure the Cisco switch to enforce password complexity by requiring that at least
one lowercase character be used as shown in the example below:

```text
SW1(config)#aaa common-criteria policy PASSWORD_POLICY
SW1(config-cc-policy)#lower-case 1
SW1(config-cc-policy)#exit
```

## 1.22 CISC-ND-000600 The Cisco switch must be configured to enforce password complexity by requiring that at least one special character be used. (Automated)

Level: CAT II

Configure the Cisco switch to enforce password complexity by requiring that at least
one special character be used as shown in the example below:

```text
SW1(config)#aaa common-criteria policy PASSWORD_POLICY
SW1(config-cc-policy)#special-case 1
SW1(config-cc-policy)#exit
```

## 1.23 CISC-ND-000610 The Cisco switch must be configured to require that when a password is changed, the characters are changed in at least eight of the positions within the password. (Automated)

Level: CAT II

Configure the Cisco switch to enforce password complexity by requiring that when a
password is changed, the characters are changed in at least eight of the positions within
the password as shown in the example below:

```text
SW1(config)#aaa common-criteria policy PASSWORD_POLICY
SW1(config-cc-policy)#char-changes 8
SW1(config-cc-policy)#exit
```

## 1.24 CISC-ND-000620 The Cisco switch must only store cryptographic representations of passwords. (Automated)

Level: CAT I

Configure the switch to encrypt all passwords:

```text
SW4(config)#service password-encryption
SW4(config)#enable secret xxxxxxxxxxxx
SW4(config)#end
```

## 1.25 CISC-ND-000720 The Cisco switch must be configured to terminate all network connections associated with device management after five minutes of inactivity. (Automated)

Level: CAT I

Set the idle timeout value to five minutes or less on all configured login classes as
shown in the example below:

```text
SW1(config)#line vty 0 1
SW1(config-line)#exec-timeout 5 0
SW1(config-line)#exit
SW1(config)#line con 0
SW1(config-line)#exec-timeout 5 0
SW1(config-line)#exit
SW2(config)#ip http timeout-policy idle 300 life nnnn requests nn
```

## 1.26 CISC-ND-000880 The Cisco switch must be configured to automatically audit account enabling actions. (Automated)

Level: CAT II

Configure the switch to log account enabling using the following commands:

```text
SW4(config)#archive
SW4(config-archive)#log config
SW4(config-archive-log-cfg)#logging enable
SW4(config-archive-log-cfg)#end
```

## 1.27 CISC-ND-000980 The Cisco switch must be configured to allocate audit record storage capacity in accordance with organization-defined audit record storage requirements. (Manual)

Level: CAT II

Configure the buffer size for logging as shown in the example below:

```text
SW2(config)#logging buffered xxxxxxxx informational
```

## 1.28 CISC-ND-001000 The Cisco switch must be configured to generate an alert for all audit failure events. (Automated)

Level: CAT II

Configure the Cisco switch to send critical to emergency log messages to the syslog
server as shown in the example below:

```text
SW4(config)#logging trap critical
```

Note: The parameter "critical" can replaced with a lesser severity level (i.e., error,
warning, notice, informational).

## 1.29 CISC-ND-001030 The Cisco switch must be configured to synchronize its clock with the primary and secondary time sources using redundant authoritative time sources. (Manual)

Level: CAT II

Configure the Cisco switch to synchronize its clock with redundant authoritative time
sources as shown in the example below:

```text
SW2(config)#ntp server x.x.x.x
SW2(config)#ntp server y.y.y.y
```

## 1.30 CISC-ND-001130 The Cisco switch must be configured to authenticate SNMP messages using a FIPS-validated Keyed-Hash Message Authentication Code (HMAC). (Automated)

Level: CAT II

Configure the Cisco switch to authenticate SNMP messages as shown in the example
below:

```text
SW4(config)#snmp-server group V3GROUP v3 auth read V3READ write V3WRITE
SW4(config)#snmp-server user V3USER V3GROUP v3 auth sha xxxxxxx
SW4(config)#snmp-server view V3READ iso included
SW4(config)#snmp-server view V3WRITE iso included
SW4(config)#snmp-server host x.x.x.x version 3 auth V3USER
```

## 1.31 CISC-ND-001140 The Cisco switch must be configured to encrypt SNMP messages using a FIPS 140-2 approved algorithm. (Automated)

Level: CAT II

Configure the Cisco switch to encrypt SNMP messages using a FIPS 140-2 approved
algorithm as shown in the example below:

```text
SW4(config)#snmp-server group V3GROUP v3 priv read V3READ write V3WRITE
SW4(config)#snmp-server user V3USER V3GROUP v3 auth sha xxxxxx priv aes 256 xxxxxx
```

## 1.32 CISC-ND-001150 The Cisco switch must be configured to authenticate Network Time Protocol (NTP) sources using authentication that is cryptographically based. (Automated)

Level: CAT II

Configure the Cisco switch to authenticate NTP sources using authentication that is
cryptographically based as shown in the example below:

```text
SW2(config)#ntp authenticate
SW2(config)#ntp authentication-key 1 hmac-sha2-256 xxxxxx
SW2(config)#ntp trusted-key 1
SW2(config)#ntp server x.x.x.x key 1
SW2(config)#ntp server y.y.y.y key 1
```

## 1.33 CISC-ND-001200 The Cisco switch must be configured to use FIPS-validated Keyed-Hash Message Authentication Code (HMAC) to protect the integrity of remote maintenance sessions. (Automated)

Level: CAT I

Configure SSH to use FIPS-validated HMAC for remote maintenance sessions as
shown in the following example:
SSH Example

```text
SW1(config)#ip ssh version 2
SW1(config)#iip ssh server algorithm mac hmac-sha2-512 hmac-sha2-256
```

## 1.34 CISC-ND-001210 The Cisco switch must be configured to implement cryptographic mechanisms to protect the confidentiality of remote maintenance sessions. (Manual)

Level: CAT I

Configure the Cisco switch to implement cryptographic mechanisms to protect the
confidentiality of remote maintenance sessions using a FIPS 140-2 approved algorithm
as shown in the example below:

```text
SW1(config)#ip ssh server algorithm encryption aes256-ctr aes192-ctr aes128-ctr
```

## 1.35 CISC-ND-001220 The Cisco switch must be configured to protect against known types of denial-of-service (DoS) attacks by employing organization-defined security safeguards. (Manual)

Level: CAT II

Configure the Cisco switch to protect against known types of DoS attacks on the route
processor. Implementing a CoPP policy as shown in the example below is a best
practice method.
Step 1: Configure ACL specific traffic types:

```text
SW1(config)#ip access-list extended CoPP_CRITICAL
SW1(config-ext-nacl)#remark our control plane adjacencies are critical
SW1(config-ext-nacl)#permit ospf host x.x.x.x any
SW1(config-ext-nacl)#permit ospf host x.x.x.x any
SW1(config-ext-nacl)#permit pim host x.x.x.x any
SW1(config-ext-nacl)#permit pim host x.x.x.x any
SW1(config-ext-nacl)#permit igmp any 224.0.0.0 15.255.255.255
SW1(config-ext-nacl)#permit tcp host x.x.x.x eq bgp host x.x.x.x
SW1(config-ext-nacl)#deny ip any any
SW1(config-ext-nacl)#exit
SW1(config)#ip access-list extended CoPP_IMPORTANT
SW1(config-ext-nacl)#permit tcp host x.x.x.x eq tacacs any
SW1(config-ext-nacl)#permit tcp x.x.x.x 0.0.0.255 any eq 22
SW1(config-ext-nacl)#permit udp host x.x.x.x any eq snmp
SW1(config-ext-nacl)#permit udp host x.x.x.x eq ntp any
SW1(config-ext-nacl)#deny ip any any
SW1(config-ext-nacl)#exit
SW1(config)#ip access-list extended CoPP_NORMAL
SW1(config-ext-nacl)#remark we will want to rate limit ICMP traffic
SW1(config-ext-nacl)#permit icmp any any echo
SW1(config-ext-nacl)#permit icmp any any echo-reply
SW1(config-ext-nacl)#permit icmp any any time-exceeded
SW1(config-ext-nacl)#permit icmp any any unreachable
SW1(config-ext-nacl)#deny ip any any
SW1(config-ext-nacl)#exit
SW1(config)#ip access-list extended CoPP_UNDESIRABLE
SW1(config-ext-nacl)#remark management plane traffic that should not be received
SW1(config-ext-nacl)#permit udp any any eq ntp
SW1(config-ext-nacl)#permit udp any any eq snmp
SW1(config-ext-nacl)#permit tcp any any eq 22
SW1(config-ext-nacl)#permit tcp any any eq 23
SW1(config-ext-nacl)#remark control plane traffic not configured on switch
SW1(config-ext-nacl)#permit eigrp any any
SW1(config-ext-nacl)#permit udp any any eq rip
SW1(config-ext-nacl)#deny ip any any
SW1(config-ext-nacl)#exit
SW1(config)#ip access-list extended CoPP_DEFAULT
SW1(config-ext-nacl)#permit ip any any
SW1(config-ext-nacl)#exit
```

Step 2: Configure class-maps referencing each of the ACLs:

```text
SW1(config)#class-map match-all CoPP_CRITICAL
SW1(config-cmap)#match access-group name CoPP_CRITICAL
SW1(config-cmap)#class-map match-any CoPP_IMPORTANT
SW1(config-cmap)#match access-group name CoPP_IMPORTANT
SW1(config-cmap)#match protocol arp
SW1(config-cmap)#class-map match-all CoPP_NORMAL
SW1(config-cmap)#match access-group name CoPP_NORMAL
SW1(config-cmap)#class-map match-any CoPP_UNDESIRABLE
SW1(config-cmap)#match access-group name CoPP_UNDESIRABLE
SW1(config-cmap)#class-map match-all CoPP_DEFAULT
SW1(config-cmap)#match access-group name CoPP_DEFAULT
SW1(config-cmap)#exit
```

Step 3: Configure a policy-map referencing the configured class-maps and apply
appropriate bandwidth allowance and policing attributes:

```text
SW1(config)#policy-map CONTROL_PLANE_POLICY
SW1(config-pmap)#class CoPP_CRITICAL
SW1(config-pmap-c)#police 512000 8000 conform-action transmit exceed-action transmit
SW1(config-pmap-c-police)#class CoPP_IMPORTANT
SW1(config-pmap-c)#police 256000 4000 conform-action transmit exceed-action drop
SW1(config-pmap-c-police)#class CoPP_NORMAL
SW1(config-pmap-c)#police 128000 2000 conform-action transmit exceed-action drop
SW1(config-pmap-c-police)#class CoPP_UNDESIRABLE
SW1(config-pmap-c)#police 8000 1000 conform-action drop exceed-action drop
SW1(config-pmap-c-police)#class CoPP_DEFAULT
SW1(config-pmap-c)#police 64000 1000 conform-action transmit exceed-action drop
SW1(config-pmap-c-police)#exit
SW1(config-pmap-c)#exit
SW1(config-pmap)#exit
```

Step 4: Apply the policy-map to the control plane:

```text
SW1(config)#control-plane
SW1(config-cp)#service-policy input CONTROL_PLANE_POLICY
SW1(config-cp)#end
```

## 1.36 CISC-ND-001250 The Cisco switch must be configured to generate log records when administrator privileges are deleted. (Automated)

Level: CAT II

Configure the Cisco switch to generate log records when administrator privileges are
deleted as shown in the example below:

```text
SW4(config)#archive
SW4(config-archive)#log config
SW4(config-archive-log-cfg)#logging enable
SW4(config-archive-log-cfg)#end
```

## 1.37 CISC-ND-001260 The Cisco switch must be configured to generate audit records when successful/unsuccessful logon attempts occur. (Automated)

Level: CAT II

Configure the Cisco switch to generate audit records when successful/unsuccessful
logon attempts occur as shown in the example below:

```text
R5(config)#login on-failure log
R5(config)#login on-success log
```

## 1.38 CISC-ND-001270 The Cisco switch must be configured to generate log records for privileged activities. (Automated)

Level: CAT II

Configure the Cisco switch to generate log records for privileged activities as shown in
the example below:

```text
SW4(config)#archive
SW4(config-archive)#log config
SW4(config-archive-log-cfg)#logging enable
SW4(config-archive-log-cfg)#end
```

## 1.39 CISC-ND-001370 The Cisco switch must be configured to use at least two authentication servers to authenticate users prior to granting administrative access. (Manual)

Level: CAT I

Step 1: Configure the Cisco switch to use at least two authentication servers as shown
in the example below:

```text
SW4(config)#radius host 10.1.48.2 key xxxxxx
SW4(config)#radius host 10.1.48.3 key xxxxxx
```

Step 2: Configure the authentication order to use the authentication servers as the
primary source for authentication as shown in the example below:

```text
SW4(config)#aaa authentication CONSOLE local
SW4(config)#aaa authentication login LOGIN_AUTHENTICATION group radius local
```

Step 3: Configure all network connections associated with device management to use
the authentication servers for login authentication:

```text
SW4(config)#line vty 0 1
SW4(config-line)#login authentication LOGIN_AUTHENTICATION
SW4(config-line)#exit
SW4(config)#line con 0
SW4(config-line)#login authentication CONSOLE
SW4(config-line)#exit
SW4(config)#ip http authentication aaa login-authentication LOGIN_AUTHENTICATION
```

## 1.40 CISC-ND-001410 The Cisco switch must be configured to support organizational requirements to conduct backups of the configuration when changes occur. (Manual)

Level: CAT II

Configure the Cisco switch to send the configuration to a SCP server when a
configuration change occurs as shown in the example below:

```text
SW4(config)#event manager applet BACKUP_CONFIG
SW4(config-applet)#event syslog pattern "%SYS-5-CONFIG_I"
SW4(config-applet)#action 1 cli command "enable"
SW4(config-applet)#action 2 info type switchname
SW4(config-applet)#action 3 cli command "copy run scp" pattern "remote host"
SW4(config-applet)#action 4 cli command "x.x.x.x" pattern "filename"
SW4(config-applet)#action 5 cli command "$_info_switchname-config"
SW4(config-applet)#action 6 syslog priority informational msg "Configuration backup was executed"
SW4(config-applet)#end
```

## 1.41 CISC-ND-001440 The Cisco switch must be configured to obtain its public key certificates from an appropriate certificate policy through an approved service provider. (Manual)

Level: CAT II

Configure the switch to obtain its public key certificates from an appropriate certificate
policy through an approved service provider as show in the example below:

```text
SW2(ca-trustpoint)#enrollment url http://trustpoint1.example.com
```

## 1.42 CISC-ND-001450 The Cisco switch must be configured to send log data to at least two central log servers for the purpose of forwarding alerts to the administrators and the information system security officer (ISSO). (Manual)

Level: CAT I

Configure the switch to send log messages to the syslog servers as shown in the
example below:

```text
SW4(config)#logging host x.x.x.x
SW4(config)#logging host x.x.x.x
```

## 1.43 CISC-ND-001470 The Cisco switch must be running an IOS release that is currently supported by Cisco Systems. (Manual)

Level: CAT I

Upgrade the switch to a supported release.
