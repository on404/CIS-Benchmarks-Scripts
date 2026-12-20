# Remediation steps - CIS Cisco NX OS Switch NDM STIG Benchmark v1.1.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 CISC-ND-000010 The Cisco switch must be configured to limit the number of concurrent management sessions to an organization-defined number. (Automated)

Level: CAT II

Configure the switch to limit the number of concurrent management sessions to an
organization-defined number as shown in the example below:

```text
SW4(config)# line vty
SW4(config)# session-limit 2
```

## 1.2 CISC-ND-000090 The Cisco switch must be configured to automatically audit account creation. (Automated)

Level: CAT II

Configure the switch to log account creation using the following steps:
Step 1: Configure the AAA servers as shown in the example below:

```text
SW1(config)# radius-server host 10.1.48.10
SW1(config)# radius-server host 10.1.48.12
```

Step 2: Configure an AAA server group as shown in the example below:

```text
SW1(config)# aaa group server radius RADIUS_SERVERS
SW1(config-radius)# server 10.1.48.10
SW1(config-radius)# server 10.1.48.12
SW1(config-radius)# exit
```

Step 3: Enable AAA accounting as shown in the example below:

```text
SW1(config)# aaa accounting default group RADIUS_SERVERS
SW1(config)# end
```

## 1.3 CISC-ND-000100 The Cisco switch must be configured to automatically audit account modification. (Automated)

Level: CAT II

Configure the switch to log account modification using the following steps:
Step 1: Configure the AAA servers as shown in the example below:

```text
SW1(config)# radius-server host 10.1.48.10
SW1(config)# radius-server host 10.1.48.12
```

Step 2: Configure an AAA server group as shown in the example below:

```text
SW1(config)# aaa group server radius RADIUS_SERVERS
SW1(config-radius)# server 10.1.48.10
SW1(config-radius)# server 10.1.48.12
SW1(config-radius)# exit
```

Step 3: Enable AAA accounting as shown in the example below:

```text
SW1(config)# aaa accounting default group RADIUS_SERVERS
SW1(config)# end
```

## 1.4 CISC-ND-000110 The Cisco switch must be configured to automatically audit account disabling actions. (Automated)

Level: CAT II

Configure the switch to log account disabling using the following steps:
Step 1: Configure the AAA servers as shown in the example below:

```text
SW1(config)# radius-server host 10.1.48.10
SW1(config)# radius-server host 10.1.48.12
```

Step 2: Configure an AAA server group as shown in the example below:

```text
SW1(config)# aaa group server radius RADIUS_SERVERS
SW1(config-radius)# server 10.1.48.10
SW1(config-radius)# server 10.1.48.12
SW1(config-radius)# exit
```

Step 3: Enable AAA accounting as shown in the example below:

```text
SW1(config)# aaa accounting default group RADIUS_SERVERS
SW1(config)# end
```

## 1.5 CISC-ND-000120 The Cisco switch must be configured to automatically audit account removal actions. (Automated)

Level: CAT II

Configure the switch to log account removal using the following steps:
Step 1: Configure the AAA servers as shown in the example below:

```text
SW1(config)# radius-server host 10.1.48.10
SW1(config)# radius-server host 10.1.48.12
```

Step 2: Configure an AAA server group as shown in the example below:

```text
SW1(config)# aaa group server radius RADIUS_SERVERS
SW1(config-radius)# server 10.1.48.10
SW1(config-radius)# server 10.1.48.12
SW1(config-radius)# exit
```

Step 3: Enable AAA accounting as shown in the example below:

```text
SW1(config)# aaa accounting default group RADIUS_SERVERS
SW1(config)# end
```

## 1.6 CISC-ND-000140 The Cisco switch must be configured to enforce approved authorizations for controlling the flow of management information within the device based on control policies. (Automated)

Level: CAT II

Configure the Cisco switch to restrict management access to specific IP addresses as
shown in the example below:

```text
SW1(config)# ip access-list MGMT_NET
SW1(config-acl)# permit ip 10.1.48.0/24 any
SW1(config-acl)# deny ip any any log
SW1(config-acl)# exit
SW1(config)# line vty
SW1(config-line)# access-class MGMT_NET in
SW1(config-acl)# end
```

NX-OS v8 and later example:

```text
SW1(config)# ip access-list MGMT_NET
SW1(config-acl)# permit ip 10.1.48.0/24 any
SW1(config-acl)# deny ip any any log
SW1(config-acl)# exit
SW1(config)# interface mgmt0
SW1(config-if)#  ip access-group MGMT_NET in
SW1(config-acl)# end
```

## 1.7 CISC-ND-000150 The Cisco switch must be configured to enforce the limit of three consecutive invalid logon attempts, after which time it must disconnect the session. (Automated)

Level: CAT II

Configure the Cisco switch to enforce the limit of three consecutive invalid logon
attempts as shown in the example below:

```text
SW2(config)# ssh login-attempts 3
```

## 1.8 CISC-ND-000160 The Cisco switch must be configured to display the Standard Mandatory DoD Notice and Consent Banner before granting access to the device. (Manual)

Level: CAT II

Configure the Cisco switch to display the Standard Mandatory DoD Notice and Consent
Banner before granting access as shown in the following example:

```text
SW1(config)# banner motd #
Enter TEXT message. End with the character '#'.
> You are accessing a U.S. Government (USG) Information System (IS) that is provided for USG-authorized use only.
>
> By using this IS (which includes any device attached to this IS), you consent to the following conditions:
>
> -The USG routinely intercepts and monitors communications on this IS for purposes including, but not limited to,
> penetration testing, COMSEC monitoring, network operations and defense, personnel misconduct (PM), law
> enforcement (LE), and counterintelligence (CI) investigations.
>
> -At any time, the USG may inspect and seize data stored on this IS.
>
> -Communications using, or data stored on, this IS are not private, are subject to routine monitoring, interception, and
> search, and may be disclosed or used for any USG-authorized purpose.
>
> -This IS includes security measures (e.g., authentication and access controls) to protect USG interests--not for your
> personal benefit or privacy.
>
> -Notwithstanding the above, using this IS does not constitute consent to PM, LE or CI investigative searching or
> monitoring of the content of privileged communications, or work product, related to personal representation or services
> by attorneys, psychotherapists, or clergy, and their assistants. Such communications and work product are private and
> confidential. See User Agreement for details.
> #
SW1(config)# end
```

## 1.9 CISC-ND-000210 The Cisco switch must be configured to protect against an individual falsely denying having performed organization-defined actions to be covered by non-repudiation. (Automated)

Level: CAT II

Configure the switch to log administrator activity as shown in the steps below:
Step 1: Configure the AAA servers as shown in the example below:

```text
SW1(config)# radius-server host 10.1.48.10
SW1(config)# radius-server host 10.1.48.12
```

Step 2: Configure an AAA server group as shown in the example below:

```text
SW1(config)# aaa group server radius RADIUS_SERVERS
SW1(config-radius)# server 10.1.48.10
SW1(config-radius)# server 10.1.48.12
SW1(config-radius)# exit
```

Step 3: Enable AAA accounting as shown in the example below:

```text
SW1(config)# aaa accounting default group RADIUS_SERVERS
SW1(config)# end
```

## 1.10 CISC-ND-000290 The Cisco switch must produce audit records containing information to establish where the events occurred. (Automated)

Level: CAT II

Enable OAL as shown in the example below:

```text
SW1(config)# logging ip access-list cache entries nnnn
```

Set the 'log' parameter after any 'deny' entries in the ACL as referenced in the check
text above.

## 1.11 CISC-ND-000330 The Cisco switch must be configured to generate audit records containing the full-text recording of privileged commands. (Automated)

Level: CAT II

Configure the Cisco switch to log all configuration changes as shown in the example
below:
Step 1: Configure the AAA servers as shown in the example below:

```text
SW1(config)# radius-server host 10.1.48.10
SW1(config)# radius-server host 10.1.48.12
```

Step 2: Configure an AAA server group as shown in the example below:

```text
SW1(config)# aaa group server radius RADIUS_SERVERS
SW1(config-radius)# server 10.1.48.10
SW1(config-radius)# server 10.1.48.12
SW1(config-radius)# exit
```

Step 3: Enable AAA accounting as shown in the example below:

```text
SW1(config)# aaa accounting default group RADIUS_SERVERS
SW1(config)# end
```

## 1.12 CISC-ND-000470 The Cisco switch must be configured to prohibit the use of all unnecessary and nonsecure functions and services. (Manual)

Level: CAT I

Disable features that should not be enabled unless required for operations.

```text
SW2(config)# no feature telnet
SW2(config)# no feature dhcp
SW2(config)# no feature wccp
SW2(config)# no feature nxapi
SW2(config)# no feature imp
```

Note: Telnet must always be disabled.

## 1.13 CISC-ND-000490 The Cisco switch must be configured with only one local account to be used as the account of last resort in the event the authentication server is unavailable. (Manual)

Level: CAT II

Step 1: Configure a local account with the necessary privilege level to troubleshoot
network outage and restore operations as shown in the following example:

```text
SW2(config)# switch(config)# username xxxxxxx password xxxxxx role priv-9
```

Step 2: Configure the authentication to use an AAA server with the fallback to use the
local account if the authentication server is not reachable as shown in the following
example:

```text
SW2(config)# aaa authentication login default group RADIUS_SERVERS
SW2(config)# aaa authentication login default fallback error local
SW2(config)# end
```

## 1.14 CISC-ND-000530 The Cisco switch must be configured to implement replay-resistant authentication mechanisms for network access to privileged accounts. (Manual)

Level: CAT II

Configure SSH to use FIPS-validated HMAC for remote maintenance sessions as
shown in the following example:
SSH Example

```text
R1(config)#ssh macs hmac-sha2-256 hmac-sha2-512
```

## 1.15 CISC-ND-000570 The Cisco switch must be configured to enforce password complexity by requiring that at least one uppercase character be used. (Automated)

Level: CAT II

Configure the Cisco switch to enforce password complexity by requiring that at least
one uppercase character be used as shown in the example below:

```text
SW1(config)# password strength-check
```

## 1.16 CISC-ND-000580 The Cisco switch must be configured to enforce password complexity by requiring that at least one lower-case character be used. (Automated)

Level: CAT II

Configure the Cisco switch to enforce password complexity by requiring that at least
one lowercase character be used as shown in the example below:

```text
SW1(config)# password strength-check
```

## 1.17 CISC-ND-000590 The Cisco switch must be configured to enforce password complexity by requiring that at least one numeric character be used. (Automated)

Level: CAT II

Configure the Cisco switch to enforce password complexity by requiring that at least
one numeric character be used as shown in the example below:

```text
SW1(config)# password strength-check
```

## 1.18 CISC-ND-000600 The Cisco switch must be configured to enforce password complexity by requiring that at least one special character be used. (Automated)

Level: CAT II

Configure the Cisco switch to enforce password complexity by requiring that at least
one special character be used as shown in the example below:

```text
SW1(config)# password strength-check
```

## 1.19 CISC-ND-000720 The Cisco switch must be configured to terminate all network connections associated with device management after five minutes of inactivity. (Automated)

Level: CAT I

Set the idle timeout value to five minutes or less on all configured login classes as
shown in the example below:

```text
SW1(config)# line console
SW1(config-console)# exec-timeout 5
SW1(config-console)# exit
SW1(config)# line vty
SW1(config-line)# exec-timeout 5
```

## 1.20 CISC-ND-000880 The Cisco switch must be configured to automatically audit account enabling actions. (Automated)

Level: CAT II

Configure the switch to log account enabling using the following steps:
Step 1: Configure the AAA servers as shown in the example below:

```text
SW1(config)# radius-server host 10.1.48.10
SW1(config)# radius-server host 10.1.48.12
```

Step 2: Configure an AAA server group as shown in the example below:

```text
SW1(config)# aaa group server radius RADIUS_SERVERS
SW1(config-radius)# server 10.1.48.10
SW1(config-radius)# server 10.1.48.12
SW1(config-radius)# exit
```

Step 3: Enable AAA accounting as shown in the example below:

```text
SW1(config)# aaa accounting default group RADIUS_SERVERS
SW1(config)# end
```

## 1.21 CISC-ND-000940 The Cisco switch must be configured to audit the execution of privileged functions. (Automated)

Level: CAT II

Configure the Cisco switch to log all configuration changes as shown in the following
example:
Step 1: Configure the AAA servers as shown in the example below:

```text
SW1(config)# radius-server host 10.1.48.10
SW1(config)# radius-server host 10.1.48.12
```

Step 2: Configure an AAA server group as shown in the example below:

```text
SW1(config)# aaa group server radius RADIUS_SERVERS
SW1(config-radius)# server 10.1.48.10
SW1(config-radius)# server 10.1.48.12
SW1(config-radius)# exit
```

Step 3: Enable AAA accounting as shown in the example below:

```text
SW1(config)# aaa accounting default group RADIUS_SERVERS
SW1(config)# end
```

## 1.22 CISC-ND-000980 The Cisco switch must be configured to allocate audit record storage capacity in accordance with organization-defined audit record storage requirements. (Manual)

Level: CAT II

Configure the buffer size for logging as shown in the example below:

```text
SW2(config)# logging logfile LOGFILE1 6 size nnnnn
```

## 1.23 CISC-ND-001000 The Cisco switch must be configured to generate an alert for all audit failure events. (Automated)

Level: CAT II

Configure the Cisco switch to send critical to emergency log messages to the syslog
server as shown in the example below:

```text
SW4(config)# logging server 10.1.48.10 2
```

Note: The parameter 2 (critical) can replaced with a lesser severity level 3 through 6
(i.e. error, warning, notice, informational).

## 1.24 CISC-ND-001030 The Cisco switch must be configured to synchronize its clock with the primary and secondary time sources using redundant authoritative time sources. (Manual)

Level: CAT II

Configure the Cisco switch to synchronize its clock with redundant authoritative time
sources as shown in the example below:

```text
SW1(config)# feature ntp
SW1(config)# ntp server 10.1.12.10
SW1(config)# ntp server 10.1.22.13
SW1(config)# end
```

## 1.25 CISC-ND-001050 The Cisco switch must be configured to record time stamps for log records that can be mapped to Coordinated Universal Time (UTC) or Greenwich Mean Time (GMT). (Manual)

Level: CAT II

Configure the Cisco switch to record time stamps for audit records that can be mapped
to UTC or GMT as shown in the example below:

```text
SW1(config)# clock timezone EST -5 0
```

## 1.26 CISC-ND-001130 The Cisco switch must be configured to authenticate SNMP messages using a FIPS-validated Keyed-Hash Message Authentication Code (HMAC). (Manual)

Level: CAT II

Configure the Cisco switch to authenticate SNMP messages as shown in the example
below:

```text
SW1(config)# snmp-server user NETOPS auth sha xxxxxxxxxxxxx priv aes-128 xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
SW1(config)# snmp-server host 10.1.48.10 traps version 3 priv NETOPS
```

## 1.27 CISC-ND-001140 The Cisco switch must be configured to encrypt SNMP messages using a FIPS 140-2 approved algorithm. (Manual)

Level: CAT II

Configure the Cisco switch to encrypt SNMP messages using a FIPS 140-2 approved
algorithm as shown in the example below:

```text
SW1(config)# snmp-server user NETOPS auth sha xxxxxxxxxxxxx priv aes-128 xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
SW1(config)# snmp-server host 10.1.48.10 traps version 3 priv NETOPS
```

## 1.28 CISC-ND-001150 The Cisco switch must be configured to authenticate Network Time Protocol (NTP) sources using authentication that is cryptographically based. (Manual)

Level: CAT II

Configure the Cisco switch to authenticate NTP sources using authentication that is
cryptographically based as shown in the example below:

```text
SW1(config)# ntp authenticate
SW1(config)# ntp authentication-key 1 hmac-sha2-256 xxxxxx
SW1(config)# ntp trusted-key 1
SW1(config)# ntp server 10.1.12.10 key 1
SW1(config)# ntp server 10.1.22.13 key 1
SW1(config)# ntp commit
SW1(config)# end
```

## 1.29 CISC-ND-001200 The Cisco switch must be configured to use FIPS-validated Keyed-Hash Message Authentication Code (HMAC) to protect the integrity of remote maintenance sessions. (Manual)

Level: CAT I

Configure SSH to use FIPS-validated HMAC for remote maintenance sessions as
shown in the following example:
SSH Example

```text
R1(config)#ssh macs hmac-sha2-256 hmac-sha2-512
```

## 1.30 CISC-ND-001210 The Cisco switch must be configured to implement cryptographic mechanisms to protect the confidentiality of remote maintenance sessions. (Manual)

Level: CAT I

Configure the Cisco router to implement cryptographic mechanisms to protect the
confidentiality of remote maintenance sessions using a FIPS 140-2 approved algorithm
as shown in the examples below.
SSH Example

```text
R1(config)#ssh ciphers aes128-ctr aes256-ctr
```

## 1.31 CISC-ND-001220 The Cisco switch must be configured to protect against known types of denial-of-service (DoS) attacks by employing organization-defined security safeguards. (Manual)

Level: CAT II

Configure the Cisco switch to protect against known types of DoS attacks on the route
processor. Implementing a CoPP policy as shown in the example below is a best
practice method.
Step 1: Configure ACLs' specific traffic types.

```text
SW1(config)# ip access-list CoPP_CRITICAL
SW1(config-acl)# remark our control plane adjacencies are critical
SW1(config-acl)# permit ospf host 10.1.12.1 any
SW1(config-acl)# permit ospf host 10.1.22.1 any
SW1(config-acl)# permit pim host 10.1.12.1 any
SW1(config-acl)# permit pim host 10.1.22.1 any
SW1(config-acl)# permit pim host 10.1.33.4 any
SW1(config-acl)# permit igmp any 224.0.0.0 15.255.255.255
SW1(config-acl)# permit tcp host 10.2.33.3 eq bgp host 10.2.33.4
SW1(config-acl)# permit tcp host 10.2.33.3 host 10.2.33.4 eq bgp
SW1(config-acl)# deny ip any any
SW1(config-acl)# exit
SW1(config)# ip access-list CoPP_IMPORTANT
SW1(config-acl)# permit tcp host 10.1.33.5 eq tacacs any
SW1(config-acl)# permit tcp 10.1.33.0 0.0.0.255 any eq 22
SW1(config-acl)# permit udp host 10.1.33.7 any eq snmp
SW1(config-acl)# permit udp host 10.1.33.9 eq ntp any
SW1(config-acl)# deny ip any any
SW1(config-acl)# exit
SW1(config)# ip access-list CoPP_NORMAL
SW1(config-acl)# remark we will want to rate limit ICMP traffic
SW1(config-acl)# permit icmp any any echo
SW1(config-acl)# permit icmp any any echo-reply
SW1(config-acl)# permit icmp any any time-exceeded
SW1(config-acl)# permit icmp any any unreachable
SW1(config-acl)# deny ip any any
SW1(config-acl)# exit
SW1(config)# ip access-list CoPP_UNDESIRABLE
SW1(config-acl)# remark other management plane traffic that should not be received
SW1(config-acl)# permit udp any any eq ntp
SW1(config-acl)# permit udp any any eq snmp
SW1(config-acl)# permit tcp any any eq 22
SW1(config-acl)# permit tcp any any eq 23
SW1(config-acl)# remark other control plane traffic not configured on switch
SW1(config-acl)# permit eigrp any any
SW1(config-acl)# permit udp any any eq rip
SW1(config-acl)# deny ip any any
SW1(config-acl)# exit
SW1(config)# ip access-list CoPP_DEFAULT
SW1(config-acl)# permit ip any any
SW1(config-acl)# exit
```

Step 2: Configure class maps referencing each of the ACLs.

```text
SW1(config)# class-map type control-plane match-all CoPP_CRITICAL
SW1(config-cmap)# match access-group name CoPP_CRITICAL
SW1(config-cmap)# class-map type control-plane match-any CoPP_IMPORTANT
SW1(config-cmap)# match access-group name CoPP_IMPORTANT
SW1(config-cmap)# match protocol arp
SW1(config-cmap)# class-map type control-plane match-all CoPP_NORMAL
SW1(config-cmap)# match access-group name CoPP_NORMAL
SW1(config-cmap)# class-map type control-plane match-any CoPP_UNDESIRABLE
SW1(config-cmap)# match access-group name CoPP_UNDESIRABLE
SW1(config-cmap)# class-map type control-plane match-all CoPP_DEFAULT
SW1(config-cmap)# match access-group name CoPP_DEFAULT
SW1(config-cmap)# exit
```

Step 3: Configure a policy map referencing the configured class maps and apply
appropriate bandwidth allowance and policing attributes.

```text
SW1(config)# policy-map type control-plane CONTROL_PLANE_POLICY
SW1(config-pmap)# class CoPP_CRITICAL
SW1(config-pmap-c)# police 512000 8000 conform-action transmit exceed-action transmit
SW1(config-pmap-c-police)# class CoPP_IMPORTANT
SW1(config-pmap-c)# police 256000 4000 conform-action transmit exceed-action drop
SW1(config-pmap-c-police)# class CoPP_NORMAL
SW1(config-pmap-c)# police 128000 2000 conform-action transmit exceed-action drop
SW1(config-pmap-c-police)# class CoPP_UNDESIRABLE
SW1(config-pmap-c)# police 8000 1000 conform-action drop exceed-action drop
SW1(config-pmap-c-police)# class CoPP_DEFAULT
SW1(config-pmap-c)# police 64000 1000 conform-action transmit exceed-action drop
SW1(config-pmap-c-police)# exit
SW1(config-pmap-c)# exit
SW1(config-pmap)# exit
```

Step 4: Apply the policy map to the control plane.

```text
SW1(config)# control-plane
SW1(config-cp)# service-policy input CONTROL_PLANE_POLICY
SW1(config-cp)# end
```

## 1.32 CISC-ND-001240 The Cisco switch must be configured to generate log records when administrator privileges are modified. (Automated)

Level: CAT II

Configure the Cisco switch to generate log records when account privileges are
modified as shown in the example below:
Step 1: Configure the AAA servers as shown in the example below:

```text
SW1(config)# radius-server host 10.1.48.10
SW1(config)# radius-server host 10.1.48.12
```

Step 2: Configure an AAA server group as shown in the example below:

```text
SW1(config)# aaa group server radius RADIUS_SERVERS
SW1(config-radius)# server 10.1.48.10
SW1(config-radius)# server 10.1.48.12
SW1(config-radius)# exit
```

Step 3: Enable AAA accounting as shown in the example below:

```text
SW1(config)# aaa accounting default group RADIUS_SERVERS
SW1(config)# end
```

## 1.33 CISC-ND-001250 The Cisco switch must be configured to generate log records when administrator privileges are deleted. (Automated)

Level: CAT II

Configure the Cisco switch to generate log records when administrator privileges are
deleted as shown in the example below:
Step 1: Configure the AAA servers as shown in the example below:

```text
SW1(config)# radius-server host 10.1.48.10
SW1(config)# radius-server host 10.1.48.12
```

Step 2: Configure an AAA server group as shown in the example below:

```text
SW1(config)# aaa group server radius RADIUS_SERVERS
SW1(config-radius)# server 10.1.48.10
SW1(config-radius)# server 10.1.48.12
SW1(config-radius)# exit
```

Step 3: Enable AAA accounting as shown in the example below:

```text
SW1(config)# aaa accounting default group RADIUS_SERVERS
SW1(config)# end
```

## 1.34 CISC-ND-001260 The Cisco switch must be configured to generate audit records when successful/unsuccessful logon attempts occur. (Manual)

Level: CAT II

Configure the Cisco switch to generate audit records when successful/unsuccessful
logon attempts occur as shown in the example below:
Step 1: Lower the authpriv level to 6.

```text
SW1(config)# logging level authpriv 6
```

Step 2: Configure a logfile to record log messages at level 6.

```text
SW1(config)# logging logfile LOG_FILE 6
```

## 1.35 CISC-ND-001270 The Cisco switch must be configured to generate log records for privileged activities. (Automated)

Level: CAT II

Configure the Cisco switch to generate log records for privileged activities as shown in
the example below:
Step 1: Configure the AAA servers as shown in the example below:

```text
SW1(config)# radius-server host 10.1.48.10
SW1(config)# radius-server host 10.1.48.12
```

Step 2: Configure an AAA server group as shown in the example below:

```text
SW1(config)# aaa group server radius RADIUS_SERVERS
SW1(config-radius)# server 10.1.48.10
SW1(config-radius)# server 10.1.48.12
SW1(config-radius)# exit
```

Step 3: Enable AAA accounting as shown in the example below:

```text
SW1(config)# aaa accounting default group RADIUS_SERVERS
SW1(config)# end
```

## 1.36 CISC-ND-001280 The Cisco switch must generate audit records showing starting and ending time for administrator access to the system. (Manual)

Level: CAT II

Configure the switch to log session start and ending per admin session as shown in the
example below:

```text
SW1(config)# logging level authpriv 6
```

## 1.37 CISC-ND-001310 The Cisco switch must be configured to off-load log records onto a different system than the system being audited. (Automated)

Level: CAT II

Configure the Cisco switch to send log records to a syslog server as shown in the
example below:

```text
SW4(config)# logging server 10.1.48.10 6
```

## 1.38 CISC-ND-001370 The Cisco switch must be configured to use at least two authentication servers for the purpose of authenticating users prior to granting administrative access. (Manual)

Level: CAT I

Configure the Cisco switch to use at least two authentication servers as shown in the
following example:
Step 1: Define the authentication servers.

```text
SW1(config)# radius-server host 10.1.48.10 key xxxxxx
SW1(config)# radius-server host 10.1.48.11 key xxxxxx
```

Step 2: Configure the AAA group.

```text
SW1(config)# aaa group server radius RADIUS_SERVERS
SW1(config-radius)# server 10.1.48.10
SW1(config-radius)# server 10.1.48.11
```

Step 3: Use the AAA servers for login authentication for both in-band and console
access methods.

```text
SW1(config)# aaa authentication login default group RADIUS_SERVERS
SW1(config)# aaa authentication login console group RADIUS_SERVERS
```

## 1.39 CISC-ND-001410 The Cisco switch must be configured to support organizational requirements to conduct backups of the configuration when changes occur. (Manual)

Level: CAT II

Configure the Cisco switch to send the configuration to an SCP server when a
configuration change occurs as shown in the example below:

```text
SW4(config)# event manager applet BACKUP_CONFIG
SW4(config-applet)# event syslog pattern "SYSLOG_CONFIG_I"
SW4(config-applet)# action 1 cli command "copy startup-config scp://user@10.1.48.10/nx-config.bak”
SW4(config-applet)# action 2 syslog priority informational msg "Configuration backup was executed"
SW4(config-applet)# end
```

## 1.40 CISC-ND-001440 The Cisco switch must be configured to obtain its public key certificates from an appropriate certificate policy through an approved service provider. (Manual)

Level: CAT II

Ensure that certificate requests are only sent to DOD or DOD-approved service
providers.

## 1.41 CISC-ND-001450 The Cisco switch must be configured to send log data to at least two central log servers for the purpose of forwarding alerts to the administrators and the information system security officer (ISSO). (Automated)

Level: CAT I

Configure the switch to send log messages to the syslog servers as shown in the
example below:

```text
SW4(config)# logging server 10.1.48.10 6
SW4(config)# logging server 10.1.48.11 6
```

## 1.42 CISC-ND-001470 The Cisco switch must be running an IOS release that is currently supported by Cisco Systems. (Manual)

Level: CAT I

Upgrade the switch to a supported release.
