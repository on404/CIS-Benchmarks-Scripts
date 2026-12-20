# Remediation steps - CIS Juniper SRX Services Gateway ALG STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 JUSX-AG-000019 For User Role Firewalls, the Juniper SRX Services Gateway Firewall must employ user attribute-based security policies to enforce approved authorizations for logical access to information and system resources. (Manual)

Level: CAT II

Configure attribute-based security policies to enforce approved authorizations for logical
access to information and system resources using the following commands.
To configure redirection from the SRX Series device to the Access Control Service,
from configuration mode, configure the UAC profile for the captive portal .
[edit]
set services unified-access-control captive-portal redirect-traffic unauthenticated
Configure the redirection URL for the Access Control Service or a default URL for the
captive portal.
[edit]
set services unified-access-control captive-portal acs-device redirect-url https://%ic-
url%/?target=%dest-url%&enforcer=%enforcer-id%
This policy specifies the default target and enforcer variables to be used by the Access
Control Service to direct the user back after authentication. This ensures that changes
to system specifications will not affect configuration results.
Configure a user role firewall policy that redirects HTTP traffic from zone trust to zone
untrust if the source-identity is unauthenticated-user. The captive portal profile name is
specified as the action to be taken for traffic matching this policy. The following is an
example only since there the actual policy is dependent on the architecture of the
organization's network.
[edit]
set security policies from-zone trust to-zone untrust policy user-role-fw1 match source-
address any
set security policies from-zone trust to-zone untrust policy user-role-fw1 match
destination-address any
set security policies from-zone trust to-zone untrust policy user-role-fw1 match
application http
set security policies from-zone trust to-zone untrust policy user-role-fw1 match source-
identity unauthenticated-user
set security policies from-zone trust to-zone untrust policy user-role-fw1 then permit app

## 1.2 JUSX-AG-000036 The Juniper SRX Services Gateway must generate log records when firewall filters, security screens and security policies are invoked and the traffic is denied or restricted. (Manual)

Level: CAT II

Include the log and/or syslog action in all term to log packets matching each firewall
term to ensure the term results are recorded in the firewall log and Syslog. To get traffic
logs from permitted sessions, add "then log session-close" to each policy. To get traffic
logs from denied sessions, add "then log session-init" to the policy.
Firewall filter:
[edit]
set firewall family filter \<filter_name\> term \<term_name\> then log
Examples:
set firewall family inet filter protect_re term tcp-connection then syslog
set firewall family inet filter protect_re term tcp-connection then log
set firewall family inet filter ingress-filter-v4 term deny-dscp then log
set firewall family inet filter ingress-filter-v4 term deny-dscp then syslog
Security policy and security screens:
set security policies from-zone \<zone_name\> to-zone \<zone_name\> policy
\<policy_name\> then log
Example:
set security policies from-zone untrust to-zone trust policy default-deny then log

## 1.3 JUSX-AG-000037 The Juniper SRX Services Gateway Firewall must generate audit records when unsuccessful attempts to access security zones occur. (Manual)

Level: CAT II

Include the log and/or syslog action in all zone configurations to log attempts to access
zones. To get traffic logs from permitted sessions, add "then log session-close" to the
policy. To get traffic logs from denied sessions, add "then log session-init" to the policy.
set security policies from-zone \<zone_name\> to-zone \<zone_name\> policy
\<policy_name\> then log
Example:
set security policies from-zone untrust to-zone trust policy default-deny then log

## 1.4 JUSX-AG-000057 The Juniper SRX Services Gateway Firewall must be configured to support centralized management and configuration of the audit log. (Manual)

Level: CAT II

Logging for security-related sources such as screens and security policies must be
configured separately.
The following example specifies that security log messages in structured-data format
(syslog format) are sent from the source \<MGT IP address\> (e.g., the SRX's loopback
or other interface IP address) to an external syslog server.
[edit]
set security log cache
set security log format syslog
set security log source-address \<MGT IP Address\>
set security log stream host \<syslog server IP Address\>
To get traffic logs from permitted sessions, add "then log session-close" to the policy.
To get traffic logs from denied sessions, add "then log session-init" to the policy. Enable
Logging on Security Policies:
[edit]
set security policies from-zone to-zone policy then log
Example to log session init and session close events:
set security policies from-zone trust to-zone untrust policy default-permit then log
session-init
set security policies from-zone trust to-zone untrust policy default-permit then log
session-close

## 1.5 JUSX-AG-000063 In the event that communications with the Syslog server is lost, the Juniper SRX Services Gateway must continue to queue traffic log records locally. (Manual)

Level: CAT II

The following example commands configure local backup files to capture DoD-defined
auditable events.
[edit]
set system syslog file \<LOG-NAME\> any info
set system syslog file \<LOG-NAME\> match "RT_FLOW_SESSION "
Example:
set system syslog file\<LOG-NAME\> match "RT_FLOW_SESSION "

## 1.6 JUSX-AG-000083 The Juniper SRX Services Gateway Firewall must disable or remove unnecessary network services and functions that are not used as part of its role in the architecture. (Manual)

Level: CAT II

Remove unnecessary services and functions. From operational mode, display the
licenses available to be deleted; enter the following commands.
request system license delete license-identifier-list ?
request system license delete
Note: Only remove unauthorized services. This control is not intended to restrict the use
of Juniper SRX devices with multiple authorized roles.

## 1.7 JUSX-AG-000084 The Juniper SRX Services Gateway Firewall must not be configured as an NTP server since providing this network service is unrelated to the role as a firewall. (Manual)

Level: CAT II

Delete NTP options from zones and interface commands. Re-enter the set security
zone command without the "ntp" attribute. The exact command entered depends how
the zone is configured with the authorized attributes, services, and options.
Examples:
[edit]
set security zones security-zone interfaces host-inbound-traffic

## 1.8 JUSX-AG-000085 The Juniper SRX Services Gateway Firewall must not be configured as a DNS proxy since providing this network service is unrelated to the role as a Firewall. (Manual)

Level: CAT II

First, remove the DNS stanza. Then re-enter the set security zones and interfaces
command without the "dns" attribute. The exact command entered depends how the
zone is configured with the authorized attributes, services, and options.
Examples:
[edit]
delete system services dns
set security zones security-zone interfaces host-inbound-traffic

## 1.9 JUSX-AG-000086 The Juniper SRX Services Gateway Firewall must not be configured as a DHCP server since providing this network service is unrelated to the role as a Firewall. (Manual)

Level: CAT II

First, remove the DHCP stanza. Then re-enter the set security zones and interfaces
command without the "dhcp" attribute. The exact command entered depends how the
zone is configured with the authorized attributes, services, and options.
Examples:
[edit]
delete system services dhcp
set security zones security-zone interfaces host-inbound-traffic

## 1.10 JUSX-AG-000087 The Juniper SRX Services Gateway Firewall must be configured to prohibit or restrict the use of unauthorized functions, ports, protocols, and/or services, as defined in the PPSM CAL, vulnerability assessments. (Manual)

Level: CAT II

Ensure functions, ports, protocols, and services identified on the PPSM CAL are not
used for system services configuration.
[edit]
show security services
Compare the services which are enabled, including the port, services, protocols and
functions.
Consult the Juniper knowledge base and configuration guides to determine the
commands for disabling each port, protocol, service or function that is not in compliance
with the PPSM CAL and vulnerability assessments.

## 1.11 JUSX-AG-000120 The Juniper SRX Services Gateway Firewall providing content filtering must protect against known and unknown types of Denial of Service (DoS) attacks by implementing statistics-based screens. (Manual)

Level: CAT I

The following example commands configure security screens under a profile named
untrust-screen. Screen options, with configurable thresholds may be customized to
minimize/prevent operational impact on traffic performance.
[edit]
set security screen ids-option
Based on 800-53 requirements and vendor recommendations, the following DoS
screens are required, at a minimum, for use in DoD configurations.
set security screen ids-option untrust-screen icmp ip-sweep threshold 1000
set security screen ids-option untrust-screen tcp port-scan threshold 1000
set security screen ids-option untrust-screen tcp syn-flood alarm-threshold 1000
set security screen ids-option untrust-screen tcp syn-flood attack-threshold 1100
set security screen ids-option untrust-screen tcp syn-flood source-threshold 100
set security screen ids-option untrust-screen tcp syn-flood destination-threshold 2048
set security screen ids-option untrust-screen tcp syn-flood timeout 20
set security screen ids-option untrust-screen udp flood threshold 5000
set security screen ids-option untrust-screen udp udp-sweep threshold 1000
To enable screen protection, the screen profile must be associated with individual
security zones using the following command. Recommend assigning "untrust-screen"
profile name to the default zone named "untrust".
[edit]
set security zone security-zone screen
Example: set security zones security-zone untrust screen untrust-screen

## 1.12 JUSX-AG-000105 The Juniper SRX Services Gateway Firewall must terminate all communications sessions associated with user traffic after 15 minutes or less of inactivity. (Manual)

Level: CAT II

Add or update the session inactivity timeout for communications sessions to 900
seconds or less.
Examples:
[edit]
set applications application term 1 protocol udp inactivity-timeout 900
set applications application junos-http inactivity-timeout 900
Or
Create a service that matches any TCP/UDP:
[edit]
set applications application TCP-ALL source-port 1-65535 destination-port 1-65535
protocol tcp inactivity-timeout 900
Note: When pre-defined applications are used in firewall policies, the timeout value
must be set in the policy stanza.

## 1.13 JUSX-AG-000121 The Juniper SRX Services Gateway Firewall must implement load balancing on the perimeter firewall, at a minimum, to limit the effects of known and unknown types of Denial of Service (DoS) attacks on the network. (Manual)

Level: CAT II

Consult vendor configuration guides and knowledge base. Implement one or more
methods of load balance (e.g., filter based forwarding, per flow load balancing, per-
packet load balancing, or High Availability [HA]).

## 1.14 JUSX-AG-000122 The Juniper SRX Services Gateway Firewall must protect against known types of Denial of Service (DoS) attacks by implementing signature-based screens. (Manual)

Level: CAT I

The following example commands configure security screens under a profile named
untrust-screen. Screen options with configurable thresholds may be customized to
minimize/prevent operational impact on traffic performance.
[edit]
set security screen ids-option
Based on 800-53 requirements and vendor recommendations, the following signature-
based screens are required, at a minimum, for use in DoD configurations.
set security screen ids-option untrust-screen icmp ping-death
set security screen ids-option untrust-screen ip bad-option
set security screen ids-option untrust-screen ip record-route-option
set security screen ids-option untrust-screen ip timestamp-option
set security screen ids-option untrust-screen ip security-option
set security screen ids-option untrust-screen ip stream-option
set security screen ids-option untrust-screen ip spoofing
set security screen ids-option untrust-screen ip source-route-option
set security screen ids-option untrust-screen ip unknown-protocol
set security screen ids-option untrust-screen ip tear-drop
set security screen ids-option untrust-screen ip ipv6-extension-header hop-by-hop-
header
jumbo-payload-option
set security screen ids-option untrust-screen ip ipv6-extension-header hop-by-hop-
header
router-alert-option
set security screen ids-option untrust-screen ip ipv6-extension-header hop-by-hop-
header
quick-start-option
set security screen ids-option untrust-screen ip ipv6-extension-header routing-header
set security screen ids-option untrust-screen ip ipv6-extension-header fragment-header
set security screen ids-option untrust-screen ip ipv6-extension-header no-next-header
set security screen ids-option untrust-screen ip ipv6-extension-header shim6-header
set security screen ids-option untrust-screen ip ipv6-extension-header mobility-header
set security screen ids-option untrust-screen ip ipv6-malformed-header
set security screen ids-option untrust-screen tcp syn-fin
set security screen ids-option untrust-screen tcp fin-no-ack
set security screen ids-option untrust-screen tcp tcp-no-flag
set security screen ids-option untrust-screen tcp syn-frag
set security screen ids-option untrust-screen tcp land
To enable screen protection, the screen profile must be associated with individual
security zones using the following command. Recommend assigning "untrust-screen"
profile name to the default zone named "untrust".
[edit]
set security zone security-zone \<ZONE NAME\> screen \<SCREEN PROFILE NAME\>
Example: set security zones security-zone untrust screen untrust-screen

## 1.15 JUSX-AG-000124 The Juniper SRX Services Gateway Firewall must block outbound traffic containing known and unknown DoS attacks to protect against the use of internal information systems to launch any Denial of Service (DoS) attacks against other networks or endpoints. (Manual)

Level: CAT II

To enable screen protection, the screen profile must be associated with individual
security zones using the following command. Recommend assigning "untrust-screen"
profile name.
Apply screen to each outbound interface example:
set security zones security-zone untrust interfaces \<OUTBOUND-INTERFACE\>
set security zones security-zone trust screen untrust-screen

## 1.16 JUSX-AG-000126 The Juniper SRX Services Gateway Firewall must only allow inbound communications from organization-defined authorized sources routed to organization-defined authorized destinations. (Manual)

Level: CAT II

Configure a security policy or screen to each outbound zone to implement continuous
monitoring. The following commands configure a security zone called “untrust” that can
be used to apply security policy for inbound interfaces that are connected to untrusted
networks. This example assumes that interfaces ge-0/0/1 and ge-0/0/2 are connected to
untrusted and trusted network segments.
Apply security policy a zone example:
set security zones security-zone untrust interfaces ge-0/0/1.0
set security zones security-zone trust interfaces ge-0/0/2.0
set security policies from-zone trust to-zone untrust policy default-deny match
destination-address any
set security policies from-zone trust to-zone untrust policy default-deny then deny

## 1.17 JUSX-AG-000127 The Juniper SRX Services Gateway Firewall must be configured to fail securely in the event of an operational failure of the firewall filtering or boundary protection function. (Manual)

Level: CAT II

Implement and configure the Juniper SRX to fail closed, thus preventing traffic from
flowing through without filtering and inspection. In case of failure, document a process
for the Juniper SRX to be configured to fail closed. Redundancy should be implemented
if failing closed has a mission impact.

## 1.18 JUSX-AG-000128 The Juniper SRX Services Gateway Firewall must deny network communications traffic by default and allow network communications traffic by exception (i.e., deny all, permit by exception). (Manual)

Level: CAT II

By default, the SRX device will not forward traffic unless it is explicitly permitted via
security policy. If the default-policy has been changed, then this must be corrected
using the set security policies default-policy command.

## 1.19 JUSX-AG-000132 The Juniper SRX Services Gateway Firewall must configure ICMP to meet DoD requirements. (Manual)

Level: CAT II

Configure ICMP to meet DoD requirements. The following is an example which uses the
filter name "protect_re" as the filter name with pre-configured address books (source-
prefix-lists).
[edit]
set firewall family inet filter protect_re term permit-icmp from source-prefix-list ssh-
addresses
set firewall family inet filter protect_re term permit-icmp from source-prefix-list bgp-
addresses
set firewall family inet filter protect_re term permit-icmp from source-prefix-list loopback-
addresses
set firewall family inet filter protect_re term permit-icmp from source-prefix-list local-
addresses
set firewall family inet filter protect_re term permit-icmp from source-prefix-list ixiav4
set firewall family inet filter protect_re term permit-icmp from icmp-type echo-request
set firewall family inet filter protect_re term permit-icmp from icmp-type echo-reply
set firewall family inet filter protect_re term permit-icmp then log
set firewall family inet filter protect_re term permit-icmp then syslog
set firewall family inet filter protect_re term permit-icmp then accept
set firewall family inet6 filter protect_re-v6 term permit-ar from icmp-type
neighboradvertisement
set firewall family inet6 filter protect_re-v6 term permit-ar from icmp-type neighborsolicit
set firewall family inet6 filter ingress-v6 term permit-ar from icmp-type
neighboradvertisement
set firewall family inet6 filter ingress-v6 term permit-ar from icmp-type neighborsolicit
set firewall family inet6 filter ingress-v6 term permit-ar from icmp-type 134
set firewall family inet6 filter ingress-v6 term permit-ar then accept
set firewall family inet6 filter egress-v6 term permit-lr from icmp-type
neighboradvertisement
set firewall family inet6 filter egress-v6 term permit-lr from icmp-type neighbor-solicit
set firewall family inet6 filter egress-v6 term permit-lr from icmp-type 134
set firewall family inet6 filter egress-v6 term permit-lr then accept

## 1.20 JUSX-AG-000144 The Juniper SRX Services Gateway Firewall must continuously monitor all inbound communications traffic for unusual/unauthorized activities or conditions. (Manual)

Level: CAT I

Configure a security policy or screen to each inbound zone to implement continuous
monitoring. The following commands configure a security zone called “untrust” that can
be used to apply security policy for inbound interfaces that are connected to untrusted
networks. This example assumes that interfaces ge-0/0/1 and ge-0/0/2 are connected to
untrusted and trusted network segments.
Apply policy or screen to a zone example:
set security zones security-zone untrust interfaces ge-0/0/1.0
set security zones security-zone trust interfaces ge-0/0/2.0
set security zones security-zone untrust screen untrust-screen
set security policies from-zone untrust to-zone trust policy default-deny match
destination-address any
set security policies from-zone untrust to-zone trust policy default-deny then deny

## 1.21 JUSX-AG-000145 The Juniper SRX Services Gateway Firewall must continuously monitor outbound communications traffic for unusual/unauthorized activities or conditions. (Manual)

Level: CAT I

Configure a security policy or screen to each outbound zone to implement continuous
monitoring. The following commands configure a security zone called “untrust” that can
be used to apply security policy for inbound interfaces that are connected to untrusted
networks. This example assumes that interfaces ge-0/0/1 and ge-0/0/2 are connected to
untrusted and trusted network segments.
Apply policy or screen to a zone example:
set security zones security-zone untrust interfaces ge-0/0/1.0
set security zones security-zone trust interfaces ge-0/0/2.0
set security zones security-zone untrust screen untrust-screen
set security policies from-zone trust to-zone untrust policy default-deny match
destination-address any
set security policies from-zone trust to-zone untrust policy default-deny then deny

## 1.22 JUSX-AG-000146 The Juniper SRX Services Gateway Firewall must generate an alert to, at a minimum, the ISSO and ISSM when unusual/unauthorized activities or conditions are detected during continuous monitoring of communications traffic as it traverses inbound or outbound across internal security boundaries. (Manual)

Level: CAT II

Configure the Juniper SRX to generate and send a notification or log message
immediately that can be forwarded via an event monitoring system (e.g., via Syslog
configuration, SNMP trap, manned console message, or other events monitoring
system). The NSM, Syslog, or SNMP server must then be configured to send the
message.
The following example configures the zone security policy to include the log and/or
syslog action in all terms to log packets matching each firewall term to ensure the term
results are recorded in the firewall log and Syslog. To get traffic logs from permitted
sessions, add "then log session-close" to each policy. To get traffic logs from denied
sessions, add "then log session-init" to the policy.
Security policy and security screens:
set security policies from-zone \<zone_name\> to-zone \<zone_name\> policy
\<policy_name\> then log
Example:
set security policies from-zone untrust to-zone trust policy default-deny then log
session-init

## 1.23 JUSX-AG-000147 The Juniper SRX Services Gateway Firewall must generate an alert that can be forwarded to, at a minimum, the ISSO and ISSM when threats identified by authoritative sources are detected. (Manual)

Level: CAT II

Configure the Juniper SRX to generate and send a notification or log message that can
be forwarded via an event monitoring system (e.g., via Syslog configuration, SNMP
trap, manned console message, or other events monitoring system). The NSM, Syslog,
or SNMP server must then be configured to send the message.
The following example configures the zone security policy to include the log and/or
syslog action in all terms to log packets matching each firewall term to ensure the term
results are recorded in the firewall log and Syslog. To get traffic logs from permitted
sessions, add "then log session-close" to each policy. To get traffic logs from denied
sessions, add "then log session-init" to the policy.
Security policy and security screens:
set security policies from-zone \<zone_name\> to-zone \<zone_name\> policy
\<policy_name\> then log
Example:
set security policies from-zone untrust to-zone trust policy default-deny then log
session-init

## 1.24 JUSX-AG-000150 The Juniper SRX Services Gateway Firewall must generate an alert that can be forwarded to, at a minimum, the ISSO and ISSM when DoS incidents are detected. (Manual)

Level: CAT II

Configure the Juniper SRX to generate for DoS attacks detected in CCI-002385. DoS
attacks are detected using screens. The alert sends a notification or log message that
can be forwarded via an event monitoring system (e.g., via Syslog configuration, SNMP
trap, manned console message, or other events monitoring system). The NSM, Syslog,
or SNMP server must then be configured to send the message.
The following example configures the zone security policy to include the log and/or
syslog action in all terms to log packets matching each firewall term to ensure the term
results are recorded in the firewall log and Syslog. To get traffic logs from permitted
sessions, add "then log session-close" to each policy. To get traffic logs from denied
sessions, add "then log session-init" to the policy.
Apply policy or screen to a zone example:
set security zones security-zone trust interfaces ge-0/0/2.0
set security zones security-zone untrust screen untrust-screen
set security policies from-zone untrust to-zone trust policy default-deny then log
session-init
