# Remediation steps - CIS Juniper Router NDM STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 JUNI-ND-000010 The Juniper router must be configured to limit the number of concurrent management sessions to an organization-defined number. (Manual)

Level: CAT II

Configure the router to limit the number of concurrent sessions as shown in the example
below:
[edit system services]
set ssh connection-limit 2
set ssh max-sessions-per-connection 1

## 1.2 JUNI-ND-000090 The Juniper router must be configured to automatically audit account creation. (Manual)

Level: CAT II

Configure the router to audit the creation of accounts. This requirement can be met by
ensuring that configuration changes are logged as shown in the following example:
[edit system]
set syslog file LOG_FILE change-log info
Note: The parameter “any” can be in place of “change-log” as this will log everything.
Also, a syslog server can be configured in addition to or in lieu of logging to a file as
shown in the example below.
set syslog host 10.1.58.2 any info

## 1.3 JUNI-ND-000100 The Juniper router must be configured to automatically audit account modification. (Manual)

Level: CAT II

Configure the router to audit the modification of accounts. This requirement can be met
by ensuring that configuration changes are logged as shown in the following example:
[edit system]
set syslog file LOG_FILE change-log info
Note: The parameter “any” can be in place of “change-log” as this will log everything.
Also, a syslog server can be configured in addition to or in lieu of logging to a file as
shown in the example below.
set syslog host 10.1.58.2 any info

## 1.4 JUNI-ND-000110 The Juniper router must be configured to automatically audit account disabling actions. (Manual)

Level: CAT II

Configure the router to audit the disabling of accounts. This requirement can be met by
ensuring that configuration changes are logged as shown in the following example:
[edit system]
set syslog file LOG_FILE change-log info
Note: The parameter “any” can be in place of “change-log” as this will log everything.
Also, a syslog server can be configured in addition to or in lieu of logging to a file as
shown in the example below.
set syslog host 10.1.58.2 any info

## 1.5 JUNI-ND-000120 The Juniper router must be configured to automatically audit account removal actions. (Manual)

Level: CAT II

Configure the router to audit the deletion of accounts. This requirement can be met by
ensuring that configuration changes are logged as shown in the following example:
[edit system]
set syslog file LOG_FILE change-log info
Note: The parameter “any” can be in place of “change-log” as this will log everything.
Also, a syslog server can be configured in addition to or in lieu of logging to a file as
shown in the example below.
set syslog host 10.1.58.2 any info

## 1.6 JUNI-ND-000140 The Juniper router must be configured to enforce approved authorizations for controlling the flow of management information within the device based on control policies. (Manual)

Level: CAT II

Step 1: Configure the router to restrict management access to specific IP addresses via
SSH as shown in the example below.
[edit firewall family inet]
set filter RESTRICT_MGMT_ACCESS term ALLOW_SSH from source-address
x.x.x.x/24
set filter RESTRICT_MGMT_ACCESS term ALLOW_SSH from protocol tcp
set filter RESTRICT_MGMT_ACCESS term ALLOW_SSH from port ssh
set filter RESTRICT_MGMT_ACCESS term ALLOW_SSH then accept
set filter RESTRICT_MGMT_ACCESS term DENY_SSH from protocol tcp
set filter RESTRICT_MGMT_ACCESS term DENY_SSH from port ssh
set filter RESTRICT_MGMT_ACCESS term DENY_SSH then log
set filter RESTRICT_MGMT_ACCESS term DENY_SSH then discard
Step 2: Apply the filter to the loopback interface.
[edit interfaces lo0 unit 0 family inet]
set filter input RESTRICT_MGMT_ACCESS
Note: Management and control plane traffic destined to the router is punted to the
routing engine. Hence, applying the filter to the loopback ensures that this traffic can be
monitored regardless of the ingress physical interface.
Step 1: Configure the router to restrict management access to specific IP addresses via
SSH as shown in the example below.
[edit firewall family inet]
set filter RESTRICT_MGMT_ACCESS term ALLOW_SSH from source-address
x.x.x.x/24
set filter RESTRICT_MGMT_ACCESS term ALLOW_SSH from protocol tcp
set filter RESTRICT_MGMT_ACCESS term ALLOW_SSH from port ssh
set filter RESTRICT_MGMT_ACCESS term ALLOW_SSH then accept
set filter RESTRICT_MGMT_ACCESS term DENY_SSH from protocol tcp
set filter RESTRICT_MGMT_ACCESS term DENY_SSH from port ssh
set filter RESTRICT_MGMT_ACCESS term DENY_SSH then log
set filter RESTRICT_MGMT_ACCESS term DENY_SSH then discard
Step 2: Apply the filter to the loopback interface.
[edit interfaces lo0 unit 0 family inet]
set filter input RESTRICT_MGMT_ACCESS
Note: Management and control plane traffic destined to the router is punted to the
routing engine. Hence, applying the filter to the loopback ensures that this traffic can be
monitored regardless of the ingress physical interface.

## 1.7 JUNI-ND-000150 The Juniper router must be configured to enforce the limit of three consecutive invalid logon attempts after which time lock out the user account from accessing the device for 15 minutes. (Manual)

Level: CAT II

Configure the router to enforce the limit of three consecutive invalid logon attempts and
lock out the user account from accessing the device for 15 minutes as shown in the
example below.
[edit system login]
set retry-options tries-before-disconnect 3
set retry-options lockout-period 15

## 1.8 JUNI-ND-000160 The Juniper router must be configured to display the Standard Mandatory DoD Notice and Consent Banner before granting access to the device. (Manual)

Level: CAT II

Configure the router to display the Standard Mandatory DoD Notice and Consent
Banner before granting access as shown in the following example:
[edit system login]
set message "You are accessing a U.S. Government (USG) Information System (IS)
that is provided\nfor USG-authorized use only.\n\nBy using this IS (which includes any
device attached to this IS), you consent to the\nfollowing conditions:\n\n-The USG
routinely intercepts and monitors communications on this IS for purposes\nincluding, but
not limited to, penetration testing, COMSEC monitoring, network\noperations and
defense, personnel misconduct (PM), law enforcement (LE), and\ncounterintelligence
(CI) investigations.\n\n-At any time, the USG may inspect and seize data stored on this
IS.\n\n-Communications using, or data stored on, this IS are not private, are subject to
routine\nmonitoring, interception, and search, and may be disclosed or used for any
USG-\nauthorized purpose.\n\n-This IS includes security measures (e.g., authentication
and access controls) to protect\nUSG interests--not for your personal benefit or
privacy.\n\n-Notwithstanding the above, using this IS does not constitute consent to PM,
LE or CI\ninvestigative searching or monitoring of the content of privileged
communications, or\nwork product, related to personal representation or services by
attorneys,\npsychotherapists, or clergy, and their assistants. Such communications and
work product\nare private and confidential. See User Agreement for details."

## 1.9 JUNI-ND-000210 The Juniper router must be configured to protect against an individual falsely denying having performed organization-defined actions to be covered by non-repudiation. (Manual)

Level: CAT II

Configure the router to log configuration changes as shown in the following example:
set syslog file LOG_FILE change-log info
Note: The parameter “any” can be in place of “change-log” as this will log everything.
Also, a syslog server can be configured in addition to or in lieu of logging to a file as
shown in the example below.
set syslog host 10.1.58.2 any info

## 1.10 JUNI-ND-000250 The Juniper router must be configured to generate audit records when successful/unsuccessful attempts to logon with access privileges occur. (Manual)

Level: CAT II

Configure the router to log all logon attempts as shown in the example below.
[edit system]
set syslog file LOG_FILE authorization info
Note: The parameter "any" can be in place of "authorization" as this will log everything.
Also, a syslog server can be configured in addition to or in lieu of logging to a file as
shown in the example below.
set syslog host 10.1.58.2 any info

## 1.11 JUNI-ND-000380 The Juniper router must be configured to protect audit information from unauthorized modification. (Manual)

Level: CAT II

Create a login class that provides the permission to configure logging parameters as
well as a classes that do not allow configuration of logging parameters as shown in the
example below.
[edit system]
set login class AUDITOR permissions [configure view-configuration]
set login class AUDITOR allow-configuration "(system syslog)"
set login class SR_ENGINEER permissions all
set login class SR_ENGINEER deny-configuration "(system syslog)"

## 1.12 JUNI-ND-000330 The Juniper router must be configured to generate audit records containing the full-text recording of privileged commands. (Manual)

Level: CAT II

Configure the router to log all configuration changes as shown in the example below.
[edit system]
set syslog file LOG_FILE change-log info
Note: The parameter "any" can be in place of "change-log" as this will log everything.
Also, a syslog server can be configured in addition to or in lieu of logging to a file as
shown in the example below.
set syslog host 10.1.58.2 any info

## 1.13 JUNI-ND-000390 The Juniper router must be configured to protect audit information from unauthorized deletion. (Manual)

Level: CAT II

Configure one or more classes as shown in the example below whose users will not be
permitted to delete files or make changes to logging parameters.
[edit system]
set login class JR_ENGINEER permissions all
set login class JR_ENGINEER deny-configuration "(system syslog)"
set login class JR_ENGINEER deny-commands “(file delete)”

## 1.14 JUNI-ND-000460 The Juniper router must be configured to limit privileges to change the software resident within software libraries. (Manual)

Level: CAT II

Configure one or more classes as shown in the example below whose users will not be
permitted to add, change, or delete software installed on the router.
[edit system]
set login class JR_ENGINEER permissions all
set login class JR_ENGINEER deny-commands “(request system software)”
Note: The predefined classes "operator" and "Read-only" do not have permissions to
install or delete software.

## 1.15 JUNI-ND-000470 The Juniper router must be configured to be configured to prohibit the use of all unnecessary and nonsecure functions and services. (Manual)

Level: CAT I

Disable the following services if enabled as shown in the example below.
[edit system services]
delete telnet
delete finger
delete xnm-clear-text

## 1.16 JUNI-ND-000490 The Juniper router must be configured with only one local account to be used as the account of last resort in the event the authentication server is unavailable. (Manual)

Level: CAT II

Step 1: Configure a class with the necessary privileges to troubleshoot network outage
and restore operations as shown in the following example:
[edit system]
set login class ENGINEER permissions all
set login class ENGINEER deny-configuration "(system syslog)"
set login class ENGINEER deny-commands “(file delete)”
Step 2: Assign the account of last resort to the ENGINEER class.
set user LAST_RESORT class ENGINEER authentication plain-text-password
New password: xxxxxxxxxxxxx
Step 3: Configure the authentication order to use the local account if the authentication
server is not reachable as shown in the example below.
[edit system]
set authentication-order radius
Note: If there is no response from the authentication server, JUNOS will authenticate
using a local account as last resort. It is recommended to not configure password at the
end of the authentication order, as JUNOS will attempt to authenticate using a local
account upon a rejection from the authentication server if password is in the
authentication order. The last resort account is used when the authentication server is
down.

## 1.17 JUNI-ND-000530 The Juniper router must be configured to implement replay-resistant authentication mechanisms for network access to privileged accounts. (Manual)

Level: CAT II

Configure SSH to use FIPS-140-2 compliant HMACs as shown in the example below.
[edit system services]
set ssh protocol-version v2
set ssh macs [hmac-sha2-256 hmac-sha2-512]
Note: An SSH configuration enables a server and client to authorize the negotiation of
only those algorithms that are configured from the allowed list. If a user tries to
negotiate using an algorithm that is not part of the allowed list, the request is rejected
and the session is not established.

## 1.18 JUNI-ND-000550 The Juniper router must be configured to enforce a minimum 15-character password length. (Manual)

Level: CAT II

Configure the router to enforce a minimum 15-character password length as shown in
the example below.
[edit system login]
set password minimum-length 15

## 1.19 JUNI-ND-000570 The Juniper router must be configured to enforce password complexity by requiring that at least one upper-case character be used. (Manual)

Level: CAT II

Configure the router to enforce password complexity by requiring that at least one
upper-case character be used as shown in the example below.
[edit system login]
set password minimum-upper-cases 1

## 1.20 JUNI-ND-000580 The Juniper router must be configured to enforce password complexity by requiring that at least one lower-case character be used. (Manual)

Level: CAT II

Configure the router to enforce password complexity by requiring that at least one
lower-case character be used as shown in the example below.
[edit system login]
set password minimum-lower-cases 1

## 1.21 JUNI-ND-000590 The Juniper router must be configured to enforce password complexity by requiring that at least one numeric character be used. (Manual)

Level: CAT II

Configure the router to enforce password complexity by requiring that at least one
numeric character be used as shown in the example below.
[edit system login]
set password minimum-numerics 1

## 1.22 JUNI-ND-000600 The Juniper router must be configured to enforce password complexity by requiring that at least one special character be used. (Manual)

Level: CAT II

Configure the router to enforce password complexity by requiring that at least one
special character be used as shown in the example below.
[edit system login]
set password minimum-punctuations 1

## 1.23 JUNI-ND-000710 The Juniper router must be configured to terminate all network connections associated with device management after five minutes of inactivity. (Manual)

Level: CAT I

Set the idle timeout value to five minutes or less on all configured login classes as
shown in the example below.
[edit system login]
set class ADMIN idle-timeout 5

## 1.24 JUNI-ND-000870 The Juniper router must be configured to automatically audit account enabling actions. (Manual)

Level: CAT II

Configure the router to audit the enabling of accounts. This requirement can be met by
ensuring that configuration changes are logged as shown in the following example:
set syslog file LOG_FILE change-log info
Note: The parameter “any” can be in place of “change-log” as this will log everything.
Also, a syslog server can be configured in addition to or in lieu of logging to a file as
shown in the example below.
set syslog host 10.1.58.2 any info
Note: Accounts can be disabled by changing the assigned class to unauthorized (no
permissions). Hence, accounts can be enabled by changing the assigned class for the
user to a class other than unauthorized.

## 1.25 JUNI-ND-000930 The Juniper router must be configured to audit the execution of privileged functions. (Manual)

Level: CAT II

Configure the router to log all commands entered from the command line interface as
well as log all configuration changes as shown in the following example:
[edit system]
set syslog file LOG_FILE interactive-commands
set syslog file LOG_FILE change-log info
Note: The parameter "any" can be in place of configuring specific events as this will log
everything. Also, a syslog server can be configured in addition to or in lieu of logging to
a file as shown in the example below.
set syslog host 10.1.58.2 any info

## 1.26 JUNI-ND-000970 The Juniper router must be configured to allocate audit record storage capacity in accordance with organization-defined audit record storage requirements. (Manual)

Level: CAT II

Configure the number or archive files and the maximum size of the active log file to be
reached prior to archiving as shown in the example below.
[edit system]
set syslog file LOG_FILE any info
set syslog file LOG_FILE archive files 12 size 1000000

## 1.27 JUNI-ND-000990 The Juniper router must be configured to generate an alert for all audit failure events. (Manual)

Level: CAT II

Configure the router to send critical to emergency log messages to the syslog server as
shown in the example below.
set syslog host x.x.x.x any critical
Note: The parameter "critical" can replaced with a lesser severity level (i.e., error,
warning, notice, info).

## 1.28 JUNI-ND-001020 The Juniper router must be configured to synchronize its clock with the primary and secondary time sources using redundant authoritative time sources. (Manual)

Level: CAT II

Configure the router to synchronize its clock with redundant authoritative time sources
as shown in the example below.
[edit system ntp]
set server x.x.x.x
set server x.x.x.x prefer

## 1.29 JUNI-ND-001030 The Juniper router must be configured to record time stamps for log records that can be mapped to Coordinated Universal Time (UTC) or Greenwich Mean Time (GMT). (Manual)

Level: CAT II

[edit system]
set time-zone UTC

## 1.30 JUNI-ND-001060 The Juniper router must be configured to prohibit installation of software without explicit privileged status. (Manual)

Level: CAT II

Configure one or more classes as shown in the example below whose users will not be
permitted to add or change software installed on the router.
[edit system]
set login class JR_ENGINEER permissions all
set login class JR_ENGINEER deny-commands “(request system software)”
Note: The predefined classes operator and Read-only do not have permissions to install
software.

## 1.31 JUNI-ND-001120 The Juniper router must be configured to authenticate SNMP messages using a FIPS-validated Keyed-Hash Message Authentication Code (HMAC). (Manual)

Level: CAT II

Configure the router to authenticate SNMP messages as shown in the example below.
[edit snmp]
set v3 usm local-engine user R5_NMS authentication-sha authentication-password
xxxxxxxxxx
set v3 target-address NMS_HOST address x.x.x.x
edit v3 target-address NMS_HOST
[edit snmp v3 target-address NMS_HOST]
set address-mask 255.255.255.0
set tag-list NMS
set target-parameters TP1
exit
[edit snmp]
set v3 target-parameters TP1 parameters message-processing-model v3
set v3 target-parameters TP1 parameters security-model usm
set v3 target-parameters TP1 parameters security-name R5_NMS
set v3 target-parameters TP1 parameters security-level authentication
set v3 snmp-community index1 security-name R5_NMS tag NMS
set v3 notify SEND_TRAPS type trap tag NMS

## 1.32 JUNI-ND-001130 The Juniper router must be configured to encrypt SNMP messages using a FIPS 140-2 approved algorithm. (Manual)

Level: CAT II

Configure the router to encrypt SNMP messages using a FIPS 140-2 approved
algorithm as shown in the example below.
[edit snmp]
set v3 usm local-engine user R5_NMS authentication-sha authentication-password
xxxxxxxxxx
set v3 usm local-engine user R5_NMS privacy-aes128 privacy-password xxxxxxxxxx
set v3 target-address NMS_HOST address 10.1.58.2
edit v3 target-address NMS_HOST
[edit snmp v3 target-address NMS_HOST]
set address-mask 255.255.255.0
set tag-list NMS
set target-parameters TP1
exit
[edit snmp]
set v3 target-parameters TP1 parameters message-processing-model v3
set v3 target-parameters TP1 parameters security-model usm
set v3 target-parameters TP1 parameters security-name R5_NMS
set v3 target-parameters TP1 parameters security-level privacy
set v3 snmp-community index1 security-name R5_NMS tag NMS
set v3 notify SEND_TRAPS type trap tag NMS
Note: SNMPv3 security level privacy also authenticates the messages using the
configured HMAC; hence, the authentication key must also be configured as shown in
the example above.

## 1.33 JUNI-ND-001140 The Juniper router must be configured to authenticate NTP sources using authentication that is cryptographically based. (Manual)

Level: CAT II

Configure the router to authenticate NTP sources using authentication that is
cryptographically based as shown in the example below.
[edit system ntp]
set authentication-key 1 type md5 value xxxxxxxxx
set authentication-key 2 type md5 value xxxxxxxxx
set server x.x.x.x key 1 prefer
set server x.x.x.x key 2
set trusted-key [1 2]
Note: SHA1 and SHA2-256 are supported with release 18.2.

## 1.34 JUNI-ND-001190 The Juniper router must be configured to use FIPS-validated Keyed-Hash Message Authentication Code (HMAC) to protect the integrity of remote maintenance sessions. (Manual)

Level: CAT I

Configure SSH to use FIPS-validated HMAC for remote maintenance sessions as
shown in the following example:
[edit system services]
set ssh protocol-version v2
set ssh macs hmac-sha2-256

## 1.35 JUNI-ND-001200 The Juniper router must be configured to implement cryptographic mechanisms to protect the confidentiality of remote maintenance sessions. (Manual)

Level: CAT I

Configure the router to implement cryptographic mechanisms to protect the
confidentiality of remote maintenance sessions using a FIPS 140-2 approved algorithm
as shown in the example below.
[edit system services]
set ssh ciphers aes128-cbc

## 1.36 JUNI-ND-001210 The Juniper router must be configured to protect against known types of Denial of Service (DoS) attacks by employing organization-defined security safeguards. (Manual)

Level: CAT II

Configure the router protect against known types of DoS attacks on the route processor.
Implementing a CoPP policy as shown in the example below is a best practice method.
Step 1: Configure policers for specific traffic types.
set firewall policer CRITICAL filter-specific
set firewall policer CRITICAL if-exceeding bandwidth-limit 4000000 burst-size-limit 1500
set firewall policer CRITICAL then discard
set firewall policer IMPORTANT filter-specific
set firewall policer IMPORTANT if-exceeding bandwidth-limit 512000 burst-size-limit
16000
set firewall policer IMPORTANT then discard
set firewall policer NORMAL filter-specific
set firewall policer NORMAL if-exceeding bandwidth-limit 64000 burst-size-limit 2000
set firewall policer NORMAL then discard
set firewall policer UNDESIRABLE filter-specific
set firewall policer UNDESIRABLE if-exceeding bandwidth-limit 32000 burst-size-limit
1500
set firewall policer UNDESIRABLE then discard
set firewall policer ALL-OTHER filter-specific
set firewall policer ALL-OTHER if-exceeding bandwidth-limit 32000 burst-size-limit 1500
set firewall policer ALL-OTHER then discard
Step 2: Configure the CoPP filter by applying policers to the appropriate traffic types.
set firewall filter CoPP_Policy term CRITICAL from protocol ospf
set firewall filter CoPP_Policy term CRITICAL from protocol pim
set firewall filter CoPP_Policy term CRITICAL from protocol tcp destination-port bgp
set firewall filter CoPP_Policy term CRITICAL from protocol tcp source-port bgp
set firewall filter CoPP_Policy term CRITICAL then policer CRITICAL
set firewall filter CoPP_Policy term IMPORTANT from source-address 10.1.1.0/24
set firewall filter CoPP_Policy term IMPORTANT from protocol tcp destination-port ssh
set firewall filter CoPP_Policy term IMPORTANT from protocol tcp destination-port
snmp
set firewall filter CoPP_Policy term IMPORTANT from protocol tcp destination-port ntp
set firewall filter CoPP_Policy term IMPORTANT then policer IMPORTANT
set firewall filter CoPP_Policy term IMPORTANT from protocol tcp destination-port ssh
set firewall filter CoPP_Policy term IMPORTANT from protocol tcp destination-port
snmp
set firewall filter CoPP_Policy term IMPORTANT from protocol tcp destination-port ntp
set firewall filter CoPP_Policy term IMPORTANT then discard
set firewall filter CoPP_Policy term NORMAL from protocol icmp icmp-code ttl-eq-zero-
during-transit
set firewall filter CoPP_Policy term NORMAL from protocol icmp icmp-code port-
unreachable
set firewall filter CoPP_Policy term NORMAL from protocol icmp icmp-type echo-reply
set firewall filter CoPP_Policy term NORMAL from protocol icmp icmp-type echo-
request
set firewall filter CoPP_Policy term NORMAL then policer NORMAL
set firewall filter CoPP_Policy term UNDESIRABLE from protocol udp destination-port
1434
set firewall filter CoPP_Policy term UNDESIRABLE then policer UNDESIRABLE
set firewall filter CoPP_Policy term ALL-OTHER from address 0.0.0.0/0
set firewall filter CoPP_Policy term ALL-OTHER then policer ALL-OTHER
Step 3: Apply the CoPP filter to the loopback interface.
set interface lo0 unit 0 family inet filter input CoPP_Policy

## 1.37 JUNI-ND-001230 The Juniper router must be configured to generate log records when administrator privileges are modified. (Manual)

Level: CAT II

Configure the router to generate log records when account privileges are modified as
shown in the example below.
[edit system]
set syslog file LOG_FILE change-log info
Note: The parameter "any" can be in place of "change-log" as this will log everything.
Also, a syslog server can be configured in addition to or in lieu of logging to a file as
shown in the example below.
set syslog host x.x.x.x any info

## 1.38 JUNI-ND-001240 The Juniper router must be configured to generate log records when administrator privileges are deleted. (Manual)

Level: CAT II

Configure the router to generate log records when administrator privileges are deleted
as shown in the example below.
[edit system]
set syslog file LOG_FILE change-log info
Note: The parameter "any" can be in place of "change-log" as this will log everything.
Also, a syslog server can be configured in addition to or in lieu of logging to a file as
shown in the example below.
set syslog host x.x.x.x any info

## 1.39 JUNI-ND-001250 The Juniper router must be configured to generate audit records when successful/unsuccessful logon attempts occur. (Manual)

Level: CAT II

Configure the router to generate audit records when successful/unsuccessful logon
attempts occur as shown in the example below.
[edit system]
set syslog file LOG_FILE authorization info
Note: The parameter "any" can be in place of authorization" as this will log everything.
Also, a syslog server can be configured in addition to or in lieu of logging to a file as
shown in the example below.
set syslog host x.x.x.x any info

## 1.40 JUNI-ND-001260 The Juniper router must be configured to generate log records for privileged activities. (Manual)

Level: CAT II

Configure the router to generate log records for privileged activities as shown in the
example below.
[edit system]
set syslog file LOG_FILE change-log info
set syslog file LOG_FILE interactive-commands info
Note: The parameter "any" can be in place of "change-log" and “interactive-commands”
as this will log everything. Also, a syslog server can be configured in addition to or in
lieu of logging to a file as shown in the example below.
set syslog host x.x.x.x any info

## 1.41 JUNI-ND-001280 The Juniper router must be configured to generate log records when concurrent logons from different workstations occur. (Manual)

Level: CAT II

Configure the router to generate log records when concurrent logons from different
workstations occur as shown in the example below.
[edit system]
set syslog file LOG_FILE authorization info
Note: The parameter "any" can be in place of authorization" as this will log everything.
Also, a syslog server can be configured in addition to or in lieu of logging to a file as
shown in the example below.
set syslog host x.x.x.x any info

## 1.42 JUNI-ND-001300 The Juniper router must be configured to off-load log records onto a different system than the system being audited. (Manual)

Level: CAT II

Configure the router to send log records to a syslog server as shown in the example
below.
[edit system]
set syslog host x.x.x.x any info

## 1.43 JUNI-ND-001340 The Juniper router must be configured to generate log records for a locally developed list of auditable events. (Manual)

Level: CAT II

Configure the router to generate log records for a locally developed list of auditable
events as shown in the example below.
[edit system]
set syslog file LOG_FILE authorization info
set syslog file LOG_FILE security info
set syslog file LOG_FILE firewall info
set syslog file LOG_FILE change-log info
Note: A syslog server can be configured in lieu of logging to a file as shown in the
example below.
set syslog host x.x.x.x authorization info
set syslog host x.x.x.x security info
set syslog host x.x.x.x firewall info
set syslog host x.x.x.x change-log info

## 1.44 JUNI-ND-001360 The Juniper router must be configured to use at least two authentication servers for the purpose of authenticating users prior to granting administrative access. (Manual)

Level: CAT I

Step 1: Configure the authentication servers as shown in the following example:
[edit system]
set radius-server x.x.x.x secret xxxxxxxxx
set radius-server x.x.x.x secret xxxxxxxxx
Step 2: Configure the authentication order to use the authentication servers as primary
source for authentication as shown in the following example:
set authentication-order radius
Note: If there is no response from the authentication server, JUNOS will authenticate
using a local account as last resort. It is recommended to not configure the password at
the end of the authentication order, as JUNOS will attempt to authenticate using a local
account upon a rejection from the authentication server.

## 1.45 JUNI-ND-001400 The Juniper router must be configured to support organizational requirements to conduct backups of the configuration when changes occur. (Manual)

Level: CAT II

Configure the router to send the configuration to an SCP server up a commit command
as shown in the example below.
set archival configuration transfer-on-commit archive-sites
scp://scpuser@1.2.3.4:/configs" password "xxxxxxxx"

## 1.46 JUNI-ND-001440 The Juniper router must be configured to send log data to at least two syslog servers for the purpose of forwarding alerts to the administrators and the Information System Security Officers (ISSO). (Manual)

Level: CAT I CAT II

Configure the router to send log data to the syslog servers as shown in the example
below.
set syslog host x.x.x.x any info
set syslog host x.x.x.x any info
Step 1. Create a trusted profile and email address to send certificate request to.
[edit security]
set pki ca-profile DODXX_CA ca-identity xxxxx.mil
set pki ca-profile DODXX_CA administrator email-address certadmin@xxxxx.mil
Step 2. Create a revocation check to specify a method for checking certificate
revocation.
set pki ca-profile DODXX_CA revocation-check crl url
http://server1.example.mil/CertEnroll/example.crl
set pki ca-profile DODXX_CA revocation-check crl refresh-interval 24

## 1.47 JUNI-ND-001460 The Juniper router must be configured with a master password that is used to generate encrypted keys for shared secrets. (Manual)

Level: CAT II

Configure the master password to be used to generate encrypted keys for shared
secrets as shown in the example below.
[edit]
set system master-password plain-text-password
Master password: xxxxxxxxxx
Repeat master password: xxxxxxxxxx

## 1.49 JUNI-ND-001470 The Juniper router must be running a Junos release that is currently supported by Juniper Networks. (Manual)

Level: CAT I

Upgrade the Juniper router to a supported release.
