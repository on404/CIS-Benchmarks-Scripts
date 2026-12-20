# Remediation steps - CIS Juniper SRX SG NDM STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 JUSX-DM-000001 The Juniper SRX Services Gateway must limit the number of concurrent sessions to a maximum of 10 or less for remote access using SSH. (Manual)

Level: CAT III

Configure the SSH protocol to limit connection and sessions per connection.
[edit]
set system services ssh connection-limit 10
set system services ssh max-sessions-per-connection 1

## 1.2 JUSX-DM-000015 For local accounts created on the device, the Juniper SRX Services Gateway must automatically generate log records for account creation events. (Manual)

Level: CAT II

Configure at least one external syslog host is configured to log facility change-log or
any, and severity info or any.
[edit system syslog]
set host any \<info | any\>
-OR-
[edit]
set host change-log \<info | any\>

## 1.3 JUSX-DM-000007 The Juniper SRX Services Gateway must automatically terminate a network administrator session after organization-defined conditions or trigger events requiring session disconnect. (Manual)

Level: CAT II

To configure user access on specific days of the week for a specified duration, include
the allowed-days, access-start, and access-end statements. The following is an
example of a configuration for a class which would automatically log out users. Consult
the Juniper SRX documentation for other options.
[edit system login]
class class-name allowed-days [ days-of-the-week ];
class class-name access-start HH:MM;
class class-name access-end HH:MM;

## 1.4 JUSX-DM-000016 For local accounts created on the device, the Juniper SRX Services Gateway must automatically generate log records for account modification events. (Manual)

Level: CAT II

Configure at least one external syslog host is configured to log facility change-log or
any, and severity info or any.
[edit system syslog]
set host any \<info | any\>
-OR-
[edit]
set host change-log \<info | any\>

## 1.5 JUSX-DM-000017 For local accounts created on the device, the Juniper SRX Services Gateway must automatically generate log records for account disabling events. (Manual)

Level: CAT II

Configure at least one external syslog host is configured to log facility change-log or
any, and severity info or any.
[edit system syslog]
set host any \<info | any\>
-OR-
[edit]
set host change-log \<info | any\>

## 1.6 JUSX-DM-000018 For local accounts created on the device, the Juniper SRX Services Gateway must automatically generate log records for account removal events. (Manual)

Level: CAT II

Configure at least one external syslog host is configured to log facility change-log or
any, and severity info or any.
[edit system syslog]
set host any \<info | any\>
-OR-
[edit]
set host change-log \<info | any\>

## 1.7 JUSX-DM-000019 For local accounts, the Juniper SRX Services Gateway must generate an alert message to the management console and generate a log event record that can be forwarded to the ISSO and designated system administrators when local accounts are created. (Manual)

Level: CAT II

Configure the Juniper SRX to generate and send a notification or log message
immediately that can be forwarded via an event monitoring system (e.g., via Syslog
configuration, SNMP trap, manned console message, or other events monitoring
system). The NSM, Syslog, or SNMP server must then be configured to send the
message.
The following commands configure the device to immediately display a message to any
currently logged on administrator's console when changes are made to the
configuration. This is an example method. Alerts must be sent immediately to the
designated individuals (e.g., via Syslog configuration, SNMP trap, manned console
message, or other events monitoring system).
[edit]
set system syslog users * change-log \<info | any\>
set system syslog host \<IP-syslog-server\> any any
set system syslog file account-actions change-log any any

## 1.8 JUSX-DM-000020 The Juniper SRX Services Gateway must generate an alert message to the management console and generate a log event record that can be forwarded to the ISSO and designated system administrators when the local accounts (i.e., the account of last resort or root account) are modified. (Manual)

Level: CAT II

Configure the Juniper SRX to generate and send a notification or log message
immediately that can be forwarded via an event monitoring system (e.g., via Syslog
configuration, SNMP trap, manned console message, or other events monitoring
system). The NSM, Syslog, or SNMP server must then be configured to send the
message.
The following commands configure the device to immediately display a message to any
currently logged on administrator's console when changes are made to the
configuration. This is an example method. Alerts must be sent immediately to the
designated individuals (e.g., via Syslog configuration, SNMP trap, manned console
message, or other events monitoring system).
[edit]
set system syslog users * change-log \<info | any\>
set system syslog host \<IP-syslog-server\> any any
set system syslog file account-actions change-log any any

## 1.9 JUSX-DM-000021 The Juniper SRX Services Gateway must generate an alert message to the management console and generate a log event record that can be forwarded to the ISSO and designated system administrators when accounts are disabled. (Manual)

Level: CAT II

Configure the Juniper SRX to generate and send a notification or log message
immediately that can be forwarded via an event monitoring system (e.g., via Syslog
configuration, SNMP trap, manned console message, or other events monitoring
system). The NSM, Syslog, or SNMP server must then be configured to send the
message.
The following commands configure the device to immediately display a message to any
currently logged on administrator's console when changes are made to the
configuration. This is an example method. Alerts must be sent immediately to the
designated individuals (e.g., via Syslog configuration, SNMP trap, manned console
message, or other events monitoring system).
[edit]
set system syslog users * change-log \<info | any\>
set system syslog host \<IP-syslog-server\> any any
set system syslog file account-actions change-log any any

## 1.10 JUSX-DM-000022 The Juniper SRX Services Gateway must generate alerts to the management console and generate a log record that can be forwarded to the ISSO and designated system administrators when the local accounts (i.e., the account of last resort or root account) are deleted. (Manual)

Level: CAT II

The following commands configure the device to immediately display a message to any
currently logged on administrator's console when changes are made to the
configuration. This is an example method. Alerts must be sent immediately to the
designated individuals (e.g., via Syslog configuration, SNMP trap, manned console
message, or other events monitoring system).
[edit]
set system syslog users * change-log \<info | any\>
set system syslog host \<IP-syslog-server\> any any
set system syslog file account-actions change-log any any

## 1.11 JUSX-DM-000023 The Juniper SRX Services Gateway must automatically generate a log event when accounts are enabled. (Manual)

Level: CAT II

The following commands configure the device to immediately display a message to any
currently logged on administrator's console when changes are made to the
configuration.
[edit]
set system syslog host \<IP-syslog-server\> any any
set system syslog file account-actions change-log any any

## 1.12 JUSX-DM-000024 The Juniper SRX Services Gateway must generate an immediate alert message to the management console for account enabling actions. (Manual)

Level: CAT II

The following commands configure the device to immediately display a message to any
currently logged on administrator's console when changes are made to the
configuration. This is an example method. Alerts must be sent immediately to the
designated individuals (e.g., via Syslog configuration, SNMP trap, manned console
message, or other events monitoring system).
[edit]
set system syslog users * change-log \<info | any\>

## 1.13 JUSX-DM-000025 The Juniper SRX Services Gateway must enforce the assigned privilege level for each administrator and authorizations for access to all commands by assigning a login class to all AAA-authenticated users. (Manual)

Level: CAT II

User accounts, including the account of last resort must be assigned to a login class.
Configure the class parameters and privileges.
[edit]
Set system login class idle-timeout 10
set system login class permissions
Commit for the changes to take effect.
Create and configure template user (s).
[edit]
set system login user login-class
Note: Junos does not permit account creation without login-class assignment.
Note: There are 4 pre-defined classes which should not be uses used for : Super-user,
Operator, Read-only, and unauthorized. However, the Unauthorized class may be used
for the remote user account to prevent logins from externally-authenticated users when
a VSA is not returned from the AAA server.

## 1.14 JUSX-DM-000029 The Juniper SRX Services Gateway must generate a log event when privileged commands are executed. (Manual)

Level: CAT III

Along with the other commands that constitute a complete DoD syslog configuration,
the following command must be ensure privileged commands are sent to the Syslog
Server.
[edit]
set system syslog host \<IP-syslog-server\> any any

## 1.15 JUSX-DM-000030 For local accounts created on the device, the Juniper SRX Services Gateway must enforce the limit of three consecutive invalid logon attempts by a user during a 15-minute time period. (Manual)

Level: CAT III

Configure the number of unsuccessful logon attempts for all login account, globally.
[edit]
set system login retry-options tries-before-disconnect 3

## 1.16 JUSX-DM-000032 The Juniper SRX Services Gateway must display the Standard Mandatory DoD Notice and Consent Banner before granting access. (Manual)

Level: CAT III

To configure a system login message, include the message statement at the [edit]
hierarchy level.
This is the approved verbiage for applications that can accommodate banners of 1300
characters:
[edit]
set system login message "You are accessing a U.S. Government (USG) Information
System (IS) that is provided for USG-authorized use only.\by using this IS (which
includes any device attached to this IS), you consent to the following conditions:\n-The
USG routinely intercepts and monitors communications on this IS for purposes
including, but not limited to, penetration testing, COMSEC monitoring, network
operations and defense, personnel misconduct (PM), law enforcement (LE), and
counterintelligence (CI) investigations.\n-At any time, the USG may inspect and seize
data stored on this IS.\n-Communications using, or data stored on, this IS are not
private, are subject to routine monitoring, interception, and search, and may be
disclosed or used for any USG-authorized purpose.\n-This IS includes security
measures (e.g., authentication and access controls) to protect USG interests--not for
your personal benefit or privacy.\n-Notwithstanding the above, using this IS does not
constitute consent to PM, LE or CI investigative searching or monitoring of the content
of privileged communications, or work product, related to personal representation or
services by attorneys, psychotherapists, or clergy, and their assistants. Such
communications and work product are private and confidential. See User Agreement for
details.\n\n"
OR
[edit]
Use the following verbiage for operating systems that have severe limitations on the
number of characters that can be displayed in the banner:
set system login message "I've read & consent to terms in IS user agreem't\>\n\n"
Note: Use \n to insert a line between paragraphs where needed.

## 1.17 JUSX-DM-000039 The Juniper SRX Services Gateway must allow only the ISSM (or administrators/roles appointed by the ISSM) to select which auditable events are to be generated and forwarded to the syslog and/or local logs. (Manual)

Level: CAT III

Configure the Juniper SRX to allow only the ISSM user account (or administrators/roles
appointed by the ISSM) to select which auditable events are to be audited. To ensure
this is the case, each ISSM-appointed role on the AAA must be configured for least
privilege using the following stanzas for each role.
For audit-admin role:
[edit]
set system login class audit-admin permissions [ security trace maintenance ]
set system login class audit-admin allow-commands "^clear (log|security log)"
set system login class audit-admin deny-commands "^clear (security alarms|system
login lockout)|^file (copy|delete|rename)|^request (security|system set-encryption-
key)|^rollback|^set date|^show security (alarms|dynamic-policies|match-
policies|policies)|^start shell"
set system login class audit-admin security-role audit-administrator
set system login user audit-officer class audit-admin
For the crypto admin role:
[edit]
set system login class crypto-admin permissions [ admin-control configure maintenance
security-control system-control trace ]
set system login class crypto-admin allow-commands "^request system set-encryption-
key"
set system login class crypto-admin deny-commands "^clear (log|security
alarms|security log|system login lockout)|^file (copy|delete|rename)|^rollback|^set
date|^show security (alarms|dynamic-policies|match-policies|policies)|^start shell"
set system login class crypto-admin allow-configuration-regexps "security (ike|ipsec)
(policy|proposal)" "security ipsec ^vpn$ .* manual
(authentication|encryption|protocol|spi)" "system fips self-test after-key-generation"
set system login class crypto-admin security-role crypto-administrator
For the security-admin role:
[edit]
set system login class security-admin permissions all
set system login class security-admin deny-commands "^clear (log|security
log)|^(clear|show) security alarms alarm-type idp|^request (security|system set-
encryption-key)|^rollback|^start shell"
set system login class security-admin deny-configuration-regexps "security alarms
potential-violation idp" "security (ike|ipsec) (policy|proposal)" "security ipsec ^vpn$ .*
manual (authentication| encryption|protocol|spi)" "security log cache" "security log
exclude .* event-id IDP_.*" "system fips self-test after-key- generation"
set system login class security-admin security-role security-administrator
For the ids-admin role:
[edit]
set system login class ids-admin permissions [ configure maintenance security-control
trace ]
set system login class ids-admin allow-configuration-regexps "security alarms potential-
violation idp" "security log exclude .* event-id IDP_.*"
set system login class ids-admin deny-commands "^clear log|^(clear|show) security
alarms (alarm-id|all|newer-than|older- than|process|severity)|^(clear|show) security
alarms alarm-type (authentication|cryptographic-self-test|decryption-failures|encryption-
failures| ike-phase1-failures|ike-phase2-failures|key-generation-self-test| non-
cryptographic-self-test|policy|replay-attacks)|^file (copy|delete|rename)|^request
(security|system set-encryption-key)|^rollback|^set date|^show security (dynamic-
policies|match-policies|policies)|^start shell"
set system login class ids-admin deny-configuration-regexps "security alarms potential-
violation (authentication|cryptographic-self-test|decryption-failures|encryption-
failures|ike-phase1-failures|ike-phase2-failures|key-generation-self-test|non-
cryptographic-self-test|policy|replay-attacks)"
set system login class ids-admin security-role ids-admin
For the crypto-officer class:
[edit]
set system login user crypto-officer class crypto-admin
set system login user security-officer class security-admin
set system login user ids-officer class ids-admin

## 1.18 JUSX-DM-000040 The Juniper SRX Services Gateway must generate log records when successful attempts to configure the device and use commands occur. (Manual)

Level: CAT III

The following example commands configure Syslog and local backup files to capture
DoD-defined auditable events.
[edit]
set system syslog user * any emergency
set system syslog host \<IP-syslog-server\> any any
set system syslog host \<IP-syslog-server\> source-address \<MGT-IP-Address\>
set system syslog host \<IP-syslog-server\> log-prefix
set system syslog file messages any info
set system syslog file messages authorization none
set system syslog file messages interactive-commands none
set system syslog file messages daemon none
set system syslog file User-Auth authorization any
set system syslog file interactive-commands interactive-commands any
set system syslog file processes daemon any
set system syslog file account-actions change-log any any
set file account-actions match “system login user”
set system syslog console any any

## 1.19 JUSX-DM-000041 The Juniper SRX Services Gateway must generate log records when changes are made to administrator privileges. (Manual)

Level: CAT III

Configure at least one external syslog host is configured to log facility change-log or
any, and severity info or any.
[edit system syslog]
set host any \<info | any\>
-OR-
[edit]
set host change-log \<info | any\>

## 1.20 JUSX-DM-000042 The Juniper SRX Services Gateway must generate log records when administrator privileges are deleted. (Manual)

Level: CAT III

Configure at least one external syslog host is configured to log facility change-log or
any, and severity info or any.
[edit system syslog]
set host any \<info | any\>
-OR-
[edit]
set host change-log \<info | any\>

## 1.21 JUSX-DM-000043 The Juniper SRX Services Gateway must generate log records when logon events occur. (Manual)

Level: CAT III

Configure at least one external syslog host to log facility any and severity info or any.
[edit system syslog]
set host any \<info | any\>

## 1.22 JUSX-DM-000044 The Juniper SRX Services Gateway must generate log records when privileged commands are executed. (Manual)

Level: CAT III

Configure at least one external syslog host to log facility any and severity info or any.
There are multiple ways to accomplish this, the following is an example.
[edit system syslog]
set host any any

## 1.23 JUSX-DM-000046 The Juniper SRX Services Gateway must generate log records when concurrent logons from different workstations occur. (Manual)

Level: CAT III

Configure at least one external syslog host to log facility any and severity info or any.
There are multiple ways to accomplish this, the following is an example.
[edit system syslog]
set host any any

## 1.24 JUSX-DM-000055 The Juniper SRX Services Gateway must generate log records containing the full-text recording of privileged commands. (Manual)

Level: CAT III

The following commands configure syslog to record any use of any command, including
privileged commands. Configure Syslog and local backup files to capture DoD-defined
auditable events.
[edit]
set system syslog user * any emergency
set system syslog host \<IP-syslog-server\> any any
set system syslog host \<IP-syslog-server\> source-address \<MGT-IP-Address\>
set system syslog host \<IP-syslog-server\> log-prefix
set system syslog file messages any info
set system syslog file messages authorization none
set system syslog file messages interactive-commands none
set system syslog file messages daemon none
set system syslog file User-Auth authorization any
set system syslog file interactive-commands interactive-commands any
set system syslog file processes daemon any
set system syslog file account-actions change-log any any
set file account-actions match “system login user”
set system syslog console any any

## 1.25 JUSX-DM-000056 For local log files, the Juniper SRX Services Gateway must allocate log storage capacity in accordance with organization-defined log record storage requirements so that the log files do not grow to a size that causes operational issues. (Manual)

Level: CAT II

Enter the following commands in the [edit system syslog] hierarchy.
[edit system syslog]
set file any any archive size file

## 1.26 JUSX-DM-000059 The Juniper SRX Services Gateway must generate an immediate system alert message to the management console when a log processing failure is detected. (Manual)

Level: CAT II

The following commands configure syslog to immediately display any emergency level
or daemon alert events to the management console. The message will display on any
currently logged on administrator's console. This is an example method. Alerts must be
sent immediately to the designated individuals (e.g., via Syslog configuration, SNMP
trap, manned console message, or other events monitoring system).
[edit]
set system syslog user * any emergency
set system syslog user * daemon alert
set system syslog user * daemon critical

## 1.27 JUSX-DM-000060 For local logging, the Juniper SRX Services Gateway must generate a message to the system management console when a log processing failure occurs. (Manual)

Level: CAT III

The following commands configure syslog to immediately display any emergency level
or daemon alert events to the management console. The message will display on any
currently logged on administrator's console.
[edit]
set system syslog user * any emergency
set system syslog user * daemon alert
set system syslog user * daemon critical

## 1.28 JUSX-DM-000061 In the event that communications with the events server is lost, the Juniper SRX Services Gateway must continue to queue log records locally. (Manual)

Level: CAT II

The following example commands configure local backup files to capture DoD-defined
auditable events.
[edit]
set system syslog file messages any info
set system syslog file messages authorization none
set system syslog file messages interactive-commands none
set system syslog file messages daemon none
set system syslog file User-Auth authorization any
set system syslog file interactive-commands interactive-commands any
set system syslog file processes daemon any
set system syslog file account-actions change-log any any
set file account-actions match â€œsystem login userâ€?
set system syslog console any any

## 1.29 JUSX-DM-000065 The Juniper SRX Services Gateway must record time stamps for log records using Coordinated Universal Time (UTC). (Manual)

Level: CAT II

The following command sets the time zone to UTC.
[edit]
set system time-zone UTC

## 1.30 JUSX-DM-000077 The Juniper SRX Services Gateway must implement logon roles to ensure only authorized roles are allowed to install software and updates. (Manual)

Level: CAT II

Configure the Juniper SRX to allow only the ISSM user account (or administrators/roles
appointed by the ISSM) to select which auditable events are to be audited. To ensure
this is the case, each ISSM-appointed role on the AAA must be configured for least
privilege using the following stanzas for each role.
[edit]
show system login
Use the delete command or retype the command to remove the permission
"Maintenance" or "request system software add" from any class that is not authorized to
upgrade software on the device. An explicitly Deny for the command "request system
software add" can also be used if some Maintenance commands are permitted.

## 1.31 JUSX-DM-000084 If the loopback interface is used, the Juniper SRX Services Gateway must protect the loopback interface with firewall filters for known attacks that may exploit this interface. (Manual)

Level: CAT II

If the loopback interface is used, configure firewall filters. The following is an example of
configuring a loopback address with filters on the device. It shows the format of both
IPv4 and IPv6 addresses being applied to the interface. The first two commands show
firewall filters being applied to the interface.
[edit]
set interfaces lo0 unit 0 family inet filter input protect_re
set interfaces lo0 unit 0 family inet6 filter input protect_re-v6
set interfaces lo0 unit 0 family inet address 1.1.1.250/32
set interfaces lo0 unit 0 family inet6 address 2100::250/128

## 1.32 JUSX-DM-000087 The Juniper SRX Services Gateway must have the number of rollbacks set to 5 or more. (Manual)

Level: CAT III

To configure number of backup configurations to be stored in the configuration partition
enter the following command at the configuration hierarchy.
[edit]
set system max-configuration-rollbacks

## 1.33 JUSX-DM-000094 The Juniper SRX Services Gateway must be configured to synchronize internal information system clocks with the primary and secondary NTP servers for the network. (Manual)

Level: CAT II

The following commands allow the device to keep time synchronized with the network.
To designate a primary NTP server, add the “prefer” keyword to the server statement.
[edit]
set system ntp server \<NTP-server1-IP\> prefer
set system ntp source-address \<MGT-IP-Address\>
set system ntp server \<NTP-server2-IP\>
set system ntp source-address \<MGT-IP-Address\>

## 1.34 JUSX-DM-000095 The Juniper SRX Services Gateway must be configured to use an authentication server to centrally manage authentication and logon settings for remote and nonlocal access. (Manual)

Level: CAT II

Configure the Juniper SRX to support the use of AAA services to centrally manage user
authentication and logon settings. To completely set up AAA authentication, use a user
template account (the default name is remote) and specify a system authentication
server and an authentication order.
[edit]
set system tacplus-server address port 1812 secret
or
[edit]
set system radius-server address port 1812 secret
Note: DoD policy is that redundant AAA servers are required to mitigate the risk of a
failure of the primary AAA device. Also see CCI-000213 for further details.

## 1.35 JUSX-DM-000096 The Juniper SRX Services Gateway must be configured to use an authentication server to centrally apply authentication and logon settings for remote and nonlocal access for device management. (Manual)

Level: CAT II

Configure the Juniper SRX to support the use of AAA services to centrally apply user
authentication and logon settings.
[edit]
set system tacplus-server address port 1812 secret
or
[edit]
set system radius-server address port 1812 secret

## 1.36 JUSX-DM-000097 The Juniper SRX Services Gateway must be configured to use a centralized authentication server to authenticate privileged users for remote and nonlocal access for device management. (Manual)

Level: CAT I

Configure the Juniper SRX to forward logon requests to a RADIUS or TACACS+.
Remove local users configured on the device (CCI-000213) so the AAA server cannot
default to using a local account.
[edit]
set system tacplus-server address port 1812 secret
or
[edit]
set system radius-server address port 1812 secret
Note: DoD policy is that redundant AAA servers are required to mitigate the risk of a
failure of the primary AAA device.

## 1.37 JUSX-DM-000098 The Juniper SRX Services Gateway must specify the order in which authentication servers are used. (Manual)

Level: CAT III

Add an external RADIUS or TACACS+ server, and specify the port number and shared
secret of the server. Remote logon using password results in a CAT 1 finding (CCI-
000765) for failure to use two-factor authentication. Thus, if the account of last resort
uses only password authentication, this configuration prevents remote access. DoD
policy is that redundant AAA servers are required to mitigate the risk of a failure of the
primary AAA device.
[edit]
set system authentication-order tacplus
or
[edit]
set system authentication-order radius
From operational mode enter the command:
show system authentication-order
If password is set as an option, remove this command from the configuration.
[edit]
delete system authentication-order password

## 1.38 JUSX-DM-000099 The Juniper SRX Services Gateway must detect the addition of components and issue a priority 1 alert to the ISSM and SA, at a minimum. (Manual)

Level: CAT III

Update the SNMP configuration with the following device trap settings. This is an
example method. Alerts must be sent immediately to the designated individuals (e.g.,
via Syslog configuration, SNMP trap, manned console message, or other events
monitoring system).
set snmp v3 notify-filter device-traps oid jnxChassisTraps include
set snmp v3 notify-filter device-traps oid jnxChassisOKTraps include
set snmp v3 notify-filter device-traps oid system include
set snmp v3 notify-filter device-traps oid .1 include
set snmp v3 notify-filter device-traps oid

## 1.39 JUSX-DM-000105 The Juniper SRX Services Gateway must use DoD-approved PKI rather than proprietary or self-signed device certificates. (Manual)

Level: CAT II

Generate a new key-pair from a DoD-approved certificate issuer. Sites must consult the
PKI/PKI pages on the http://iase.disa.mil/ website for procedures for NIPRNet and
SIPRNet.
RSA:
request security pki generate-key-pair certificate-id type rsa size \<512 | 1024 | 2048 |
4096\>
ECDSA:
request security pki generate-key-pair certificate-id \<cert_name\> type ecdsa size \<256 |
384\>
Generate a CSR from RSA key-pair using the following command and options.
request security generate-certificate-request certificate-id \<cert_name_from_key_file\>
digest \<sha1 | sha256\> domain \<FQDN\> email \<admin_email\> ip-address
\<ip_address\> subject
“CN=,DC=\<domain_part\>,DC=\<TLD_domain\>,O=,OU=\<organization_dept\>,
L=,ST=,C=” filename \<path/filename\>
Generate a CSR from ECDSA key-pair use the following command and options.
request security generate-certificate-request certificate-id \<cert_name_from_key_file\>
digest \<sha256 | sha384\> domain \<FQDN\> email \<admin_email\> ip-address
\<ip_address\> subject
“CN=,DC=\<domain_part\>,DC=\<TLD_domain\>,O=,OU=\<organization_dept\>,
L=,ST=,C=” filename \<path/filename\>
If no filename is specified, the CSR is displayed on the standard out (terminal)
After receiving the approved certificate from the CA, enter the following command and
options to upload the certificate.
request security pki local-certificate certificate-id \<cert_name_from_key_file\> filename
\<path/filename_of_uploaded_certificate\>
From the operational mode of the hierarchy:
set security certificates local new load-key-file /var/tmp/new.pem
Type the following command to load the X.509 certificate into the certificate store in
operations mode.
request security pki local-certificate load certificate-id \<ID\> filename
\<PATH TO CERTIFICATE FILE\>
For this example, assume the transferred the X.509 certificate called "device-cert.crt" to
the /var/tmp directory on the SRXD. The following command will load the device-cert.crt
certificate file and associate it with the public/private keypair named “device-keypair”
generated in a previous step.
request security pki local-certificate load certificate-id device-keypair
filename /var/tmp/device-cert.crt

## 1.40 JUSX-DM-000106 The Juniper SRX Services Gateway must generate an alarm or send an alert message to the management console when a component failure is detected. (Manual)

Level: CAT II

The following commands configure syslog to immediately display any emergency level
or daemon alert events to the management console. The message will display on any
currently logged on administrator's console.
[edit]
set system syslog user * any emergency
set system syslog user * daemon critical
set system syslog user * daemon alert

## 1.41 JUSX-DM-000108 The Juniper SRX Services Gateway must be configured to prohibit the use of unnecessary and/or nonsecure functions, ports, protocols, and/or services, as defined in the PPSM CAL and vulnerability assessments. (Manual)

Level: CAT II

Ensure functions, ports, protocols, and services identified on the PPSM CAL are not
used for system services configuration.
[edit]
show system services
Compare the services that are enabled, including the port, services, protocols, and
functions.
Consult the Juniper knowledge base and configuration guides to determine the
commands for disabling each port, protocol, service, or function that is not in
compliance with the PPSM CAL and vulnerability assessments.

## 1.42 JUSX-DM-000109 For nonlocal maintenance sessions, the Juniper SRX Services Gateway must remove or explicitly deny the use of nonsecure protocols. (Manual)

Level: CAT II

Remove or deny nonsecure protocols to prevent their usage for nonlocal management
and diagnostic communications.
Use the delete command to disable services that should not be enabled.
Example deletion commands:
[edit]
delete system services telnet
delete system services ftp
delete snmp v1
delete snmp v2c
delete set system services ssh protocol-version v1

## 1.43 JUSX-DM-000110 The Juniper SRX Services Gateway must authenticate NTP servers before establishing a network connection using bidirectional authentication that is cryptographically based. (Manual)

Level: CAT II

The Juniper SRX can only be configured to use MD5 authentication keys. This
algorithm is not FIPS 140-2 validated; therefore, it violates CCI-000803, which is a CAT
1. However, MD5 is preferred to no authentication at all. The following commands
configure the Juniper SRX to use MD5 authentication keys.
set system ntp authentication-key 1 type md5
set system ntp authentication-key 1 value "$9$EgfcrvX7VY4ZEcwgoHjkP5REyv87"
set system ntp authentication-key 2 type md5
set system ntp authentication-key 2 value "kP5$EgvVfcrwgoY4X7ZEcH$9j RExz50"
set system ntp server \<NTP_server_IP\> key 1
set system ntp server \<NTP_server_IP\> prefer
set system ntp server \<NTP_server_IP\> key 2
set system ntp trusted-key 1
set system ntp trusted-key 2

## 1.44 JUSX-DM-000111 If SNMP is enabled, the Juniper SRX Services Gateway must use and securely configure SNMPv3. (Manual)

Level: CAT I

Enable and configure SNMPv3 and configure a trap and community string.
[edit]
set snmp location \<LOCATION-NAME\>
set snmp v3 usm local-engine user \<USER-NAME\> privacy-AES128
set snmp v3 vacm security-to-group security-model usm security-name \<SECURITY-
NAME\> group \<GROUP-NAME\>
set snmp v3 vacm access group \<GROUP-NAME\> default-context-prefix security-
model usm
security-level privacy read-view all
set snmp v3 vacm access group \<GROUP-NAME\> default-context-prefix security-
model usm
security-level privacy notify-view all
set snmp v3 target-address tag-list \<SNMP-trap-receiver\>
set snmp v3 target-address \<TARGER-ADDRESS-NAME\> target-parameters
\<PARMS-NAME\>
set snmp v3 target-parameters \<PARMS-NAME\> parameters message-processing-
model v3
set snmp v3 target-parameters \<PARMS-NAME\> parameters security-model usm
set snmp v3 target-parameters \<PARMS-NAME\> parameters security-level privacy
set snmp v3 target-parameters \<PARMS-NAME\> parameters security-name
\<SECURITY-NAME\>
set snmp v3 target-parameters \<PARMS-NAME\> notify-filter device-traps
set snmp v3 notify \<SNMP-TRAPS\> type trap
set snmp v3 notify \<SNMP-TRAPS\> tag \<SNMP-TRAP-RECEIVER\>
set snmp v3 notify-filter device-traps oid jnxChassisTraps include
set snmp v3 notify-filter device-traps oid jnxChassisOKTraps include
set snmp v3 notify-filter device-traps oid system include
set snmp v3 notify-filter device-traps oid .1 include
set snmp v3 notify-filter device-traps oid snmpMIBObjects include
set snmp engine-id use-mac-address
set snmp view all oid .1 include
set snmp view all oid system include
set snmp view all oid jnxBoxAnatomy include
set snmp view all oid snmpMIBObjects include

## 1.45 JUSX-DM-000112 The Juniper SRX Services Gateway must ensure SSH is disabled for root user logon to prevent remote access using the root account. (Manual)

Level: CAT II

From the configuration mode, enter the following commands to disable root-login using
SSH.
[edit]
set system services ssh root-login deny

## 1.46 JUSX-DM-000113 The Juniper SRX Services Gateway must ensure access to start a UNIX-level shell is restricted to only the root account. (Manual)

Level: CAT II

For each login class, add the following command to the stanza.
[edit]
set system login class deny-commands "(start shell)"

## 1.48 JUSX-DM-000115 The Juniper SRX Services Gateway must be configured with only one local user account to be used as the account of last resort. (Manual)

Level: CAT II

If more than one account has an authentication stanza, and it is not documented, delete
the authentication stanza (if the account is a template account) or the entire account (if
the account is unauthorized or no longer needed).
To delete a template account:
[edit]
delete system login user authentication
commit
To delete an unneeded or unauthorized account:
[edit]
delete system login user
From the configuration mode, enter the following commands to disable TCP forwarding
for the SSH protocol.
[edit]
set system services ssh no-tcp-forwarding

## 1.49 JUSX-DM-000124 The Juniper SRX Services Gateway must implement replay-resistant authentication mechanisms for network access to privileged accounts. (Manual)

Level: CAT II

Configure SSH to use a replay-resistant authentication mechanism. The following is an
example stanza.
[edit]
set system services ssh macs hmac-sha2-512
set system services ssh macs hmac-sha2-256
set system services ssh macs hmac-sha1
set system services ssh macs hmac-sha1-96

## 1.50 JUSX-DM-000128 For local accounts using password authentication (i.e., the root account and the account of last resort), the Juniper SRX Services Gateway must enforce a minimum 15-character password length. (Manual)

Level: CAT II

Set the global password option for all accounts created on the Juniper SRX.
[edit]
set system login password minimum-length 15
Note: This setting only enforces the minimum character password length for newly
created passwords. The password of the existing account must be changed if it is not
already complaint.
To set or change the root user password, in configuration mode enter the following
command.
[edit]
set system root-authentication plain-text-password
When prompted, enter the password for the root user.
Retype new password to confirm
To set or change the account of last resort, in configuration mode enter the following
command.
[edit]
set system login user plain-text-password
When prompted, enter the password for the root user.
Retype new password to confirm

## 1.51 JUSX-DM-000129 For local accounts using password authentication (i.e., the root account and the account of last resort), the Juniper SRX Services Gateway must enforce password complexity by setting the password change type to character sets. (Manual)

Level: CAT II

Configure the default local password to enforce password complexity by setting the
password change type to character sets
[edit]
set system login password change-type character-sets

## 1.52 JUSX-DM-000130 For local accounts using password authentication (i.e., the root account and the account of last resort), the Juniper SRX Services Gateway must enforce password complexity by requiring at least one upper-case character be used. (Manual)

Level: CAT II

Configure the default local password to enforce password complexity by requiring at
least one upper-case character be used.
[edit]
set system login password minimum-upper-cases 1

## 1.53 JUSX-DM-000131 For local accounts using password authentication (i.e., the root account and the account of last resort), the Juniper SRX Services Gateway must enforce password complexity by requiring at least one lower-case character be used. (Manual)

Level: CAT II

Configure the default local password to enforce password complexity by requiring at
least one lower-case character be used.
[edit]
set system login password minimum-lower-cases 1

## 1.54 JUSX-DM-000132 For local accounts using password authentication (i.e., the root account and the account of last resort), the Juniper SRX Services Gateway must enforce password complexity by requiring at least one numeric character be used. (Manual)

Level: CAT II

Configure the default local password to enforce password complexity by requiring at
least one numeric character be used.
[edit]
set system login password minimum -numerics to 1

## 1.55 JUSX-DM-000133 For local accounts using password authentication (i.e., the root account and the account of last resort), the Juniper SRX Services Gateway must enforce password complexity by requiring at least one special character be used. (Manual)

Level: CAT II

Configure the default local password to enforce password complexity by requiring at
least one special character be used.
[edit]
set system login password minimum-punctuations 1

## 1.56 JUSX-DM-000136 For local accounts using password authentication (i.e., the root account and the account of last resort) the Juniper SRX Services Gateway must use the SHA1 or later protocol for password authentication. (Manual)

Level: CAT II

Enter the configuration mode on the Juniper SRX, set the password option for the local
user account of last resort using the following command.
[edit]
set system login password format sha1

## 1.57 JUSX-DM-000146 For nonlocal maintenance sessions using SNMP, the Juniper SRX Services Gateway must use and securely configure SNMPv3 with SHA to protect the integrity of maintenance and diagnostic communications. (Manual)

Level: CAT I

Configure snmp to use version 3 with SHA authentication.
[edit]
set snmp v3 usm local-engine user \<NAME\> authentication-sha

## 1.58 JUSX-DM-000147 For nonlocal maintenance sessions using SSH, the Juniper SRX Services Gateway must securely configure SSHv2 Message Authentication Code (MAC) algorithms to protect the integrity of maintenance and diagnostic communications. (Manual)

Level: CAT II

Configure SSH integrity options to comply with DoD requirements.
[edit]
set system services ssh protocol-version v2
set system services ssh macs hmac-sha2-512
set system services ssh macs hmac-sha2-256
set system services ssh macs hmac-sha1
set system services ssh macs hmac-sha1-96

## 1.59 JUSX-DM-000149 For nonlocal maintenance sessions using SNMP, the Juniper SRX Services Gateway must securely configure SNMPv3 with privacy options to protect the confidentiality of maintenance and diagnostic communications for nonlocal maintenance sessions. (Manual)

Level: CAT I

Configure SNMP to use version 3 with privacy options. The following is an example.
[edit]
set snmp location \<NAME\>
set snmp v3 usm local-engine user \<NAME\> privacy-AES128
set snmp v3 vacm security-to-group security-model usm security-name \<NAME\> group
\<NAMEGROUP\>
set snmp v3 vacm access group \<NAME-GROUP\> default-context-prefix security-
model usm
security-level privacy read-view all
set snmp v3 vacm access group \<NAME-GROUP\> default-context-prefix security-
model usm
security-level privacy notify-view all

## 1.60 JUSX-DM-000150 For nonlocal maintenance sessions using SSH, the Juniper SRX Services Gateway must securely configured SSHv2 with privacy options to protect the confidentiality of maintenance and diagnostic communications for nonlocal maintenance sessions. (Manual)

Level: CAT II

Configure SSH confidentiality options to comply with DoD requirements.
[edit]
set system services ssh protocol-version v2
set system services ssh ciphers aes256-ctr
set system services ssh ciphers aes256-cbc
set system services ssh ciphers aes192-ctr
set system services ssh ciphers aes192-cbc
set system services ssh ciphers aes128-ctr
set system services ssh ciphers aes128-cbc
set system services ssh key-exchange dh-group14-sha1
set system services ssh key-exchange group-exchange-sha2
set system services ssh key-exchange ecdh-sha2-nistp256
set system services ssh key-exchange ecdh-sha2-nistp384
set system services ssh key-exchange ecdh-sha2-nistp521

## 1.61 JUSX-DM-000152 For nonlocal maintenance sessions, the Juniper SRX Services Gateway must ensure only zones where management functionality is desired have host-inbound-traffic system-services configured. (Manual)

Level: CAT II

Remove host-inbound-traffic systems-services option from zones not authorized for
management traffic.
Remove unauthorized protocols (e.g., HTTP, HTTPS) from management zones that are
configured to allow host-inbound-traffic system-services.

## 1.62 JUSX-DM-000153 The Juniper SRX Services Gateway must immediately terminate SSH network connections when the user logs off, the session abnormally terminates, or an upstream link from the managed device goes down. (Manual)

Level: CAT II

Configure the SSH keep-alive value.
[edit]
set system services ssh client-alive-count-max
set system services ssh client-alive-interval
Note: The keep-alive value and the interval between keep-alive messages must be set
based on mission requirements and network performance for each local network.

## 1.63 JUSX-DM-000154 The Juniper SRX Services Gateway must terminate the console session when the serial cable connected to the console port is unplugged. (Manual)

Level: CAT III

Configure this setting by entering the following commands in configuration mode.
[edit]
system ports console set log-out-on-disconnect

## 1.64 JUSX-DM-000156 The Juniper SRX Services Gateway must terminate a device management session after 10 minutes of inactivity, except to fulfill documented and validated mission requirements. (Manual)

Level: CAT II

Configure all login classes with an idle timeout value.
[edit]
set system login-class idle-timeout 10
All users must be set to a login-class; however, to ensure that the CLI is set to a default
timeout value, enter the following in operational mode:
set cli idle-timeout 10

## 1.65 JUSX-DM-000157 The Juniper SRX Services Gateway must terminate a device management session if the keep-alive count is exceeded. (Manual)

Level: CAT II

Configure this setting by entering the following commands in configuration mode.
[edit]
set system services ssh client-alive-count-max
set system services ssh client-alive-interval

## 1.66 JUSX-DM-000162 The Juniper SRX Services Gateway must configure the control plane to protect against or limit the effects of common types of Denial of Service (DoS) attacks on the device itself by configuring applicable system options and internet-options. (Manual)

Level: CAT II

Configure the system and system-options to protect against DoS attacks.
[edit]
set system no-redirects
set system no-ping-record-route
set system no-ping-time-stamp
set system internet-options icmpv4-rate-limit packet-rate 50
set system internet-options icmpv6-rate-limit packet-rate 50
set system internet-options no-ipip-path-mtu-discovery
set system internet-options no-source-quench
set system internet-options tcp-drop-synfin-set
set system internet-options no-ipv6-path-mtu-discovery
set system internet-options no-tcp-reset drop-all-tcp

## 1.67 JUSX-DM-000164 The Juniper SRX Services Gateway must implement service redundancy to protect against or limit the effects of common types of Denial of Service (DoS) attacks on the device itself. (Manual)

Level: CAT III CAT II

Interfaces can be monitored by a redundancy group for automatic failover to another
node. Assign a weight to the interface to be monitored.
This configuration is an extremely complex configuration. Consult the vendor
documentation.
Set the chassis cluster node ID and cluster ID.
Configure the chassis cluster management interface.
Configure the chassis cluster fabric.
Configure the chassis cluster redundancy group
Specify the interface to be monitored by a redundancy group.
Specify the interface to be monitored by a redundancy group. Example:
[edit]
set chassis cluster redundancy-group 1 interface-monitor ge-6/0/2 weight 255
Configure the SSH protocol with a rate limit.
[edit]
set system services ssh rate-limit 4
Note: Juniper Networks recommends a best practice of 4 for the rate limit; however, the
limit should be as restrictive as operationally practical.

## 1.69 JUSX-DM-000165 The Juniper SRX Services Gateway must reveal log messages or management console alerts only to the ISSO, ISSM, and SA roles). (Manual)

Level: CAT II

Configure login classes and permissions and assign only authorized users to each
class.
[edit]
show system login
If any classes are mapped to the audit-admin, security-admin, or system-admin login
templates, delete the command from the class by typing delete in front of the command
or retyping the command with the permission removed from the list.
Example configuration:
set system login class audit-admin allow-commands "(show log *)|(clear log *)|(monitor
log *)"
set system login class audit-admin allow-configuration "(system syslog)"
set system login class emergency permissions all
set system login class emergency login-alarms
set system login class security-admin login-alarms
set system login class system-admin login-alarms

## 1.70 JUSX-DM-000166 The Juniper SRX Services Gateway must be configured to use Junos 12.1 X46 or later to meet the minimum required version for DoD. (Manual)

Level: CAT II

Follow the manufacturer's instructions for upgrading the Junos version. Software
updates must be from an approved site and follow approved DoD procedures and
verification processes in accordance with site testing procedures.

## 1.71 JUSX-DM-000167 For nonlocal maintenance sessions, the Juniper SRX Services Gateway must explicitly deny the use of J-Web. (Manual)

Level: CAT I

Remove the web-management service.
[edit]
delete system services web-management
