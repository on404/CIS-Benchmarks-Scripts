# Remediation steps - CIS Cisco IOS Router NDM STIG Benchmark v1.1.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 CISC-ND-000010 The Cisco router must be configured to limit the number of concurrent management sessions to an organization-defined number. (Manual)

Level: CAT II

Configure the router to limit the number of concurrent management sessions to an
organization-defined number as shown in the example below.

```text
R4(config)#ip http max-connections 2
R4(config)#line vty 0 1
R4(config-line)#transport input ssh
R4(config-line)#exit
R4(config)#line vty 2 4
R4(config-line)# transport input none
R4(config-line)#end
```

## 1.2 CISC-ND-000090 The Cisco router must be configured to automatically audit account creation. (Automated)

Level: CAT II

Configure the router to log account creation using the following commands:

```text
R4(config)#archive
R4(config-archive)#log config
R4(config-archive-log-cfg)#logging enable
R4(config-archive-log-cfg)#end
```

## 1.3 CISC-ND-000100 The Cisco router must be configured to automatically audit account modification. (Automated)

Level: CAT II

Configure the router to log account modification using the following commands:

```text
R4(config)#archive
R4(config-archive)#log config
R4(config-archive-log-cfg)#logging enable
R4(config-archive-log-cfg)#end
```

## 1.4 CISC-ND-000110 The Cisco router must be configured to automatically audit account disabling actions. (Automated)

Level: CAT II

Configure the router to log account disabling using the following commands:

```text
R4(config)#archive
R4(config-archive)#log config
R4(config-archive-log-cfg)#logging enable
R4(config-archive-log-cfg)#end
```

## 1.5 CISC-ND-000120 The Cisco router must be configured to automatically audit account removal actions. (Automated)

Level: CAT II

Configure the router to log account removal using the following commands:

```text
R4(config)#archive
R4(config-archive)#log config
R4(config-archive-log-cfg)#logging enable
R4(config-archive-log-cfg)#end
```

## 1.6 CISC-ND-000140 The Cisco router must be configured to enforce approved authorizations for controlling the flow of management information within the device based on control policies. (Manual)

Level: CAT II

Configure the Cisco router to restrict management access to specific IP addresses via
SSH as shown in the example below.

```text
SW2(config)#ip access-list standard MANAGEMENT_NET
SW2(config-std-nacl)#permit x.x.x.0 0.0.0.255
SW2(config-std-nacl)#exit
SW2(config)#line vty 0 1
SW2(config-line)#transport input ssh
SW2(config-line)#access-class MANAGEMENT_NET in
SW2(config-line)#end
```

## 1.7 CISC-ND-000150 The Cisco router must be configured to enforce the limit of three consecutive invalid logon attempts, after which time it must lock out the user account from accessing the device for 15 minutes. (Automated)

Level: CAT II

Configure the Cisco router to enforce the limit of three consecutive invalid logon
attempts as shown in the example below.

```text
R2(config)#login block-for 900 attempts 3 within 120
```

## 1.8 CISC-ND-000160 The Cisco router must be configured to display the Standard Mandatory DoD Notice and Consent Banner before granting access to the device. (Manual)

Level: CAT II

Configure the Cisco router to display the Standard Mandatory DoD Notice and Consent
Banner before granting access as shown in the following example:

```text
R1(config)#banner login #
Enter TEXT message. End with the character '#'.
You are accessing a U.S. Government (USG) Information System (IS) that is provided for USG-authorized use only.
By using this IS (which includes any device attached to this IS), you consent to the following conditions:
-The USG routinely intercepts and monitors communications on this IS for purposes including, but not limited to, penetration testing, COMSEC monitoring, network operations and defense, personnel misconduct (PM), law enforcement (LE), and counterintelligence (CI) investigations.
-At any time, the USG may inspect and seize data stored on this IS. -Communications using, or data stored on, this IS are not private, are subject to routine monitoring, interception, and search, and may be disclosed or used for any USG-authorized purpose.
-This IS includes security measures (e.g., authentication and access controls) to protect USG interests--not for your personal benefit or privacy. -Notwithstanding the above, using this IS does not constitute consent to PM, LE or CI investigative searching or monitoring of the content of privileged communications, or work product, related to personal representation or services by attorneys, psychotherapists, or clergy, and their assistants. Such communications and work product are private and confidential. See User Agreement for details. #
R1(config)#end
```

## 1.9 CISC-ND-000210 The Cisco device must be configured to audit all administrator activity. (Automated)

Level: CAT II

Configure the router to log administrator activity as shown in the example below.

```text
R1(config)#logging userinfo
R1(config)#archive
R1(config-archive)#log config
R1(config-archive-log-cfg)#logging enable
R1(config-archive-log-cfg)#end
```

## 1.10 CISC-ND-000280 The Cisco router must produce audit records containing information to establish when (date and time) the events occurred. (Automated)

Level: CAT II

Configure the router to include the date and time on all log records as shown in the
example below.

```text
R1(config)#service timestamps log datetime localtime
```

## 1.11 CISC-ND-000290 The Cisco router must produce audit records containing information to establish where the events occurred. (Manual)

Level: CAT II

Configure the log-input parameter after any deny statements to provide the location as
to where packets have been dropped via an ACL.

```text
R1(config)#ip access-list extended BLOCK_INBOUND
R1(config-ext-nacl)#deny icmp any any log-input
```

## 1.12 CISC-ND-000330 The Cisco router must be configured to generate audit records containing the full-text recording of privileged commands. (Automated)

Level: CAT II

Configure the Cisco router to log all configuration changes as shown in the example
below.

```text
R4(config)#archive
R4(config-archive)#log config
R4(config-archive-log-cfg)#logging enable
R4(config-archive-log-cfg)#end
```

## 1.13 CISC-ND-000380 The Cisco router must be configured to protect audit information from unauthorized modification. (Automated)

Level: CAT II

If persistent logging is enabled, configure the router to only allow administrators with
privilege level "15" access to the file system as shown in the example below.

```text
R4(config)#file privilege 15
```

## 1.14 CISC-ND-000390 The Cisco router must be configured to protect audit information from unauthorized deletion. (Automated)

Level: CAT II

If persistent logging is enabled, configure the router to only allow administrators with
privilege level "15" access to the file system as shown in the example below.

```text
R4(config)#file privilege 15
```

## 1.15 CISC-ND-000460 The Cisco router must be configured to limit privileges to change the software resident within software libraries. (Automated)

Level: CAT II

Configure the router to only allow administrators with privilege level "15" access to the
file system as shown in the example below.

```text
R4(config)#file privilege 15
```

## 1.16 CISC-ND-000470 The Cisco router must be configured to prohibit the use of all unnecessary and nonsecure functions and services. (Automated)

Level: CAT I

Disable the following services if enabled as shown in the example below.

```text
R2(config)#no boot network
R2(config)#no ip boot server
R2(config)#no ip bootp server
R2(config)#no ip dns server
R2(config)#no ip identd
R2(config)#no ip finger
R2(config)#no ip http server
R2(config)#no ip rcmd rcp-enable
R2(config)#no ip rcmd rsh-enable
R2(config)#no service config
R2(config)#no service finger
R2(config)#no service tcp-small-servers
R2(config)#no service udp-small-servers
R2(config)#no service pad
R2(config)#no service call-home
R2(config)#end
```

## 1.17 CISC-ND-000490 The Cisco router must be configured with only one local account to be used as the account of last resort in the event the authentication server is unavailable. (Automated)

Level: CAT II

Step 1: Configure a local account as shown in the example below.

```text
R2(config)#username xxxxxxxxx privilege nn secret xxxxxxx
```

Step 2: Configure the authentication order to use the local account if the authentication
server is not reachable as shown in the following example:

```text
R2(config)#aaa authentication login default group tacacs+ local
```

## 1.18 CISC-ND-000550 The Cisco router must be configured to enforce a minimum 15-character password length. (Automated)

Level: CAT II

Configure the Cisco router to enforce a minimum 15-character password length as
shown in the example below.

```text
R1(config)#aaa common-criteria policy PASSWORD_POLICY
R1(config-cc-policy)#min-length 15
R1(config-cc-policy)#exit
```

## 1.19 CISC-ND-000570 The Cisco router must be configured to enforce password complexity by requiring that at least one upper-case character be used. (Automated)

Level: CAT II

Configure the Cisco router to enforce password complexity by requiring that at least one
upper-case character be used as shown in the example below.

```text
R1(config)#aaa common-criteria policy PASSWORD_POLICY
R1(config-cc-policy)#upper-case 1
R1(config-cc-policy)#exit
```

## 1.20 CISC-ND-000580 The Cisco router must be configured to enforce password complexity by requiring that at least one lower-case character be used. (Automated)

Level: CAT II

Configure the Cisco router to enforce password complexity by requiring that at least one
lower-case character be used as shown in the example below.

```text
R1(config)#aaa common-criteria policy PASSWORD_POLICY
R1(config-cc-policy)#lower-case 1
R1(config-cc-policy)#exit
```

## 1.21 CISC-ND-000590 The Cisco router must be configured to enforce password complexity by requiring that at least one numeric character be used. (Automated)

Level: CAT II

Configure the Cisco router to enforce password complexity by requiring that at least one
numeric character be used as shown in the example below.

```text
R1(config)#aaa common-criteria policy PASSWORD_POLICY
R1(config-cc-policy)#numeric-count 1
R1(config-cc-policy)#exit
```

## 1.22 CISC-ND-000600 The Cisco router must be configured to enforce password complexity by requiring that at least one special character be used. (Automated)

Level: CAT II

Configure the Cisco router to enforce password complexity by requiring that at least one
special character be used as shown in the example below.

```text
R1(config)#aaa common-criteria policy PASSWORD_POLICY
R1(config-cc-policy)#special-case 1
R1(config-cc-policy)#exit
```

## 1.23 CISC-ND-000610 The Cisco router must be configured to require that when a password is changed, the characters are changed in at least eight of the positions within the password. (Automated)

Level: CAT II

Configure the Cisco router to enforce password complexity by requiring that when a
password is changed, the characters are changed in at least eight of the positions within
the password as shown in the example below.

```text
R1(config)#aaa common-criteria policy PASSWORD_POLICY
R1(config-cc-policy)#char-changes 8
R1(config-cc-policy)#exit
```

## 1.24 CISC-ND-000620 The Cisco router must only store cryptographic representations of passwords. (Automated)

Level: CAT I

Configure the router to encrypt all passwords.

```text
R4(config)#service password-encryption
R4(config)#end
```

## 1.25 CISC-ND-000720 The Cisco router must be configured to terminate all network connections associated with device management after five minutes of inactivity. (Automated)

Level: CAT I

Set the idle timeout value to five minutes or less on all configured login classes as
shown in the example below:

```text
R1(config)#line vty 0 1
R1(config-line)#exec-timeout 5 0
R1(config-line)#exit
R1(config)#line con 0
R1(config-line)#exec-timeout 5 0
R1(config-line)#exit
R2(config)#ip http timeout-policy idle 300 life nnnn requests nn
```

## 1.26 CISC-ND-000880 The Cisco router must be configured to automatically audit account enabling actions. (Automated)

Level: CAT II

Configure the router to log account enabling using the following commands:

```text
R4(config)#archive
R4(config-archive)#log config
R4(config-archive-log-cfg)#logging enable
R4(config-archive-log-cfg)#end
```

## 1.27 CISC-ND-000980 The Cisco router must be configured to allocate audit record storage capacity in accordance with organization-defined audit record storage requirements. (Manual)

Level: CAT II

Configure the buffer size for logging as shown in the example below.

```text
R2(config)#logging buffered xxxxxxxx informational
```

## 1.28 CISC-ND-001000 The Cisco router must be configured to generate an alert for all audit failure events. (Automated)

Level: CAT II

Configure the Cisco router to send critical to emergency log messages to the syslog
server as shown in the example below.

```text
R4(config)#logging trap critical
```

Note: The parameter "critical" can replaced with a lesser severity level (i.e., error,
warning, notice, informational).

## 1.29 CISC-ND-001030 The Cisco router must be configured to synchronize its clock with the primary and secondary time sources using redundant authoritative time sources. (Automated)

Level: CAT II

Configure the Cisco router to synchronize its clock with redundant authoritative time
sources as shown in the example below.

```text
R2(config)#ntp server x.x.x.x
R2(config)#ntp server y.y.y.y
```

## 1.30 CISC-ND-001130 The Cisco router must be configured to authenticate SNMP messages using a FIPS-validated Keyed-Hash Message Authentication Code (HMAC). (Automated)

Level: CAT II

Configure the Cisco router to authenticate SNMP messages as shown in the example
below.

```text
R4(config)#snmp-server group V3GROUP v3 auth read V3READ write V3WRITE
R4(config)#snmp-server user V3USER V3GROUP v3 auth sha xxxxxxx
R4(config)#snmp-server view V3READ iso included
R4(config)#snmp-server view V3WRITE iso included
R4(config)#snmp-server host x.x.x.x version 3 auth V3USER
```

## 1.31 CISC-ND-001140 The Cisco router must be configured to encrypt SNMP messages using a FIPS 140-2 approved algorithm. (Automated)

Level: CAT II

Configure the Cisco router to encrypt SNMP messages using a FIPS 140-2 approved
algorithm as shown in the example below.

```text
R4(config)#snmp-server group V3GROUP v3 priv read V3READ write V3WRITE
R4(config)#snmp-server user V3USER V3GROUP v3 auth sha xxxxxx priv aes 256 xxxxxx
```

## 1.32 CISC-ND-001150 The Cisco router must be configured to authenticate Network Time Protocol (NTP) sources using authentication that is cryptographically based. (Automated)

Level: CAT II

Configure the Cisco router to authenticate NTP sources using authentication that is
cryptographically based as shown in the example below.

```text
R2(config)#ntp authenticate
R2(config)#ntp authentication-key 1 md5 xxxxxx
R2(config)#ntp trusted-key 1
R2(config)#ntp server x.x.x.x key 1
R2(config)#ntp server y.y.y.y key 1
```

## 1.33 CISC-ND-001200 The Cisco router must be configured to use FIPS-validated Keyed-Hash Message Authentication Code (HMAC) to protect the integrity of remote maintenance sessions. (Automated)

Level: CAT I

Configure SSH to use FIPS-validated HMAC for remote maintenance sessions as
shown in the following example:
SSH Example

```text
R1(config)#ip ssh version 2
R1(config)#ip ssh server algorithm mac hmac-sha2-256
```

## 1.34 CISC-ND-001210 The Cisco router must be configured to implement cryptographic mechanisms to protect the confidentiality of remote maintenance sessions. (Automated)

Level: CAT I

Configure the Cisco router to implement cryptographic mechanisms to protect the
confidentiality of remote maintenance sessions using a FIPS 140-2 approved algorithm
as shown in the examples below.
SSH Example

```text
R1(config)#ip ssh server algorithm encryption aes256-ctr aes192-ctr aes128-ctr
```

HTTPS Example

```text
R2(config)#ip http secure-ciphersuite aes-128-cbc-sha
```

## 1.35 CISC-ND-001220 The Cisco router must be configured to protect against known types of denial-of-service (DoS) attacks by employing organization-defined security safeguards. (Manual)

Level: CAT II

Configure the Cisco router to protect against known types of DoS attacks on the route
processor. Implementing a CoPP policy as shown in the example below is a best
practice method.
Step 1: Configure ACLs specific traffic types.

```text
R1(config)#ip access-list extended CoPP_CRITICAL
R1(config-ext-nacl)#remark our control plane adjacencies are critical
R1(config-ext-nacl)#permit ospf host x.x.x.x any
R1(config-ext-nacl)#permit ospf host x.x.x.x any
R1(config-ext-nacl)#permit pim host x.x.x.x any
R1(config-ext-nacl)#permit pim host x.x.x.x any
R1(config-ext-nacl)#permit igmp any 224.0.0.0 15.255.255.255
R1(config-ext-nacl)#permit tcp host x.x.x.x eq bgp host x.x.x.x
R1(config-ext-nacl)#deny ip any any
R1(config-ext-nacl)#exit
R1(config)#ip access-list extended CoPP_IMPORTANT
R1(config-ext-nacl)#permit tcp host x.x.x.x eq tacacs any
R1(config-ext-nacl)#permit tcp x.x.x.x 0.0.0.255 any eq 22
R1(config-ext-nacl)#permit udp host x.x.x.x any eq snmp
R1(config-ext-nacl)#permit udp host x.x.x.x eq ntp any
R1(config-ext-nacl)#deny ip any any
R1(config-ext-nacl)#exit
R1(config)#ip access-list extended CoPP_NORMAL
R1(config-ext-nacl)#remark we will want to rate limit ICMP traffic
R1(config-ext-nacl)#permit icmp any any echo
R1(config-ext-nacl)#permit icmp any any echo-reply
R1(config-ext-nacl)#permit icmp any any time-exceeded
R1(config-ext-nacl)#permit icmp any any unreachable
R1(config-ext-nacl)#deny ip any any
R1(config-ext-nacl)#exit
R1(config)#ip access-list extended CoPP_UNDESIRABLE
R1(config-ext-nacl)#remark management plane traffic that should not be received
R1(config-ext-nacl)#permit udp any any eq ntp
R1(config-ext-nacl)#permit udp any any eq snmp
R1(config-ext-nacl)#permit tcp any any eq 22
R1(config-ext-nacl)#permit tcp any any eq 23
R1(config-ext-nacl)#remark control plane traffic not configured on router
R1(config-ext-nacl)#permit eigrp any any
R1(config-ext-nacl)#permit udp any any eq rip
R1(config-ext-nacl)#deny ip any any
R1(config-ext-nacl)#exit
R1(config)#ip access-list extended CoPP_DEFAULT
R1(config-ext-nacl)#permit ip any any
R1(config-ext-nacl)#exit
```

Step 2: Configure class maps referencing each of the ACLs.

```text
R1(config)#class-map match-all CoPP_CRITICAL
R1(config-cmap)#match access-group name CoPP_CRITICAL
R1(config-cmap)#class-map match-any CoPP_IMPORTANT
R1(config-cmap)#match access-group name CoPP_IMPORTANT
R1(config-cmap)#match protocol arp
R1(config-cmap)#class-map match-all CoPP_NORMAL
R1(config-cmap)#match access-group name CoPP_NORMAL
R1(config-cmap)#class-map match-any CoPP_UNDESIRABLE
R1(config-cmap)#match access-group name CoPP_UNDESIRABLE
R1(config-cmap)#class-map match-all CoPP_DEFAULT
R1(config-cmap)#match access-group name CoPP_DEFAULT
R1(config-cmap)#exit
```

Step 3: Configure a policy map referencing the configured class maps and apply
appropriate bandwidth allowance and policing attributes.

```text
R1(config)#policy-map CONTROL_PLANE_POLICY
R1(config-pmap)#class CoPP_CRITICAL
R1(config-pmap-c)#police 512000 8000 conform-action transmit exceed-action transmit
R1(config-pmap-c-police)#class CoPP_IMPORTANT
R1(config-pmap-c)#police 256000 4000 conform-action transmit exceed-action drop
R1(config-pmap-c-police)#class CoPP_NORMAL
R1(config-pmap-c)#police 128000 2000 conform-action transmit exceed-action drop
R1(config-pmap-c-police)#class CoPP_UNDESIRABLE
R1(config-pmap-c)#police 8000 1000 conform-action drop exceed-action drop
R1(config-pmap-c-police)#class CoPP_DEFAULT
R1(config-pmap-c)#police 64000 1000 conform-action transmit exceed-action drop
R1(config-pmap-c-police)#exit
R1(config-pmap-c)#exit
R1(config-pmap)#exit
```

Step 4: Apply the policy map to the control plane.

```text
R1(config)#control-plane
R1(config-cp)#service-policy input CONTROL_PLANE_POLICY
R1(config-cp)#end
```

## 1.36 CISC-ND-001250 The Cisco router must be configured to generate log records when administrator privileges are deleted. (Automated)

Level: CAT II

Configure the Cisco router to generate log records when administrator privileges are
deleted as shown in the example below.

```text
R4(config)#archive
R4(config-archive)#log config
R4(config-archive-log-cfg)#logging enable
R4(config-archive-log-cfg)#end
```

## 1.37 CISC-ND-001260 The Cisco router must be configured to generate audit records when successful/unsuccessful logon attempts occur. (Automated)

Level: CAT II

Configure the Cisco router to generate audit records when successful/unsuccessful
logon attempts occur as shown in the example below.

```text
R5(config)#login on-failure log
R5(config)#login on-success log
```

## 1.38 CISC-ND-001270 The Cisco router must be configured to generate log records for privileged activities. (Automated)

Level: CAT II

Configure the Cisco router to generate log records for privileged activities as shown in
the example below.

```text
R4(config)#archive
R4(config-archive)#log config
R4(config-archive-log-cfg)#logging enable
R4(config-archive-log-cfg)#end
```

## 1.39 CISC-ND-001370 The Cisco router must be configured to use at least two authentication servers for the purpose of authenticating users prior to granting administrative access. (Manual)

Level: CAT I

Step 1: Configure the Cisco router to use at least two authentication servers as shown
in the following example:

```text
R4(config)#radius host 10.1.48.2 key xxxxxx
R4(config)#radius host 10.1.48.3 key xxxxxx
```

Step 2: Configure the authentication order to use the authentication servers as primary
source for authentication as shown in the following example:

```text
R4(config)#aaa authentication CONSOLE local
R4(config)#aaa authentication login
LOGIN_AUTHENTICATION group radius local
```

Step 3: Configure all network connections associated with a device management to use
the authentication servers for the purpose of login authentication.

```text
R4(config)#line vty 0 1
R4(config-line)#login authentication LOGIN_AUTHENTICATION
R4(config-line)#exit
R4(config)#line con 0
R4(config-line)#login authentication CONSOLE
R4(config-line)#exit
R4(config)#ip http authentication aaa login-authentication LOGIN_AUTHENTICATION
```

## 1.40 CISC-ND-001410 The Cisco router must be configured to back up the configuration when changes occur. (Manual)

Level: CAT II

Configure the Cisco router to send the configuration to an TFTP or FTP server when a
configuration change occurs as shown in the example below.

```text
R4(config)#event manager applet BACKUP_CONFIG
R4(config-applet)#event syslog pattern "%SYS-5-CONFIG_I"
R4(config-applet)#action 1 cli command "enable"
R4(config-applet)#action 2 info type routername
R4(config-applet)#action 3 cli command "copy run tftp" pattern "remote host"
R4(config-applet)#action 4 cli command "x.x.x.x" pattern "filename"
R4(config-applet)#action 5 cli command "$_info_routername-config"
R4(config-applet)#action 6 syslog priority informational msg "Configuration backup was executed"
R4(config-applet)#end
```

## 1.41 CISC-ND-001440 The Cisco router must be configured to obtain its public key certificates from an appropriate certificate policy through an approved service provider. (Manual)

Level: CAT II

Configure the router to obtain its public key certificates from an appropriate certificate
policy through an approved service provider as shown in the example below.

```text
R2(config)# crypto pki trustpoint CA_X
R2(ca-trustpoint)#enrollment url http://trustpoint1.example.com
```

## 1.42 CISC-ND-001450 The Cisco router must be configured to send log data to at least two syslog servers for the purpose of forwarding alerts to the administrators and the ISSO. (Manual)

Level: CAT I

Configure the router to send log messages to the syslog server as shown in the
example below.

```text
R4(config)#logging host x.x.x.x
R4(config)#logging host x.x.x.x
```

## 1.43 CISC-ND-001470 The Cisco router must be running an IOS release that is currently supported by Cisco Systems. (Manual)

Level: CAT I

Upgrade the router to a supported release.
