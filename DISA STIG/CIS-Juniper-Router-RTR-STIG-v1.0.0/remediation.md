# Remediation steps - CIS Juniper Router RTR STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 JUNI-RT-000010 The Juniper router must be configured to enforce approved authorizations for controlling the flow of information within the network based on organization-defined information flow control policies. (Manual)

Level: CAT II

This requirement is not applicable for the DoDIN Backbone.
Configure firewall filters to allow or deny traffic for specific source and destination
addresses as well as ports and protocols between various subnets as required. The
commands used below were used to create the configuration as shown in the check
content.

```text
[edit firewall family inet]
set filter FILTER_SERVER_TRAFFIC term PRINT_FILTER from destination-address 11.1.23.0/24
set filter FILTER_SERVER_TRAFFIC term PRINT_FILTER from protocol tcp destination-port [515 631 9100]
set filter FILTER_SERVER_TRAFFIC term PRINT_FILTER then accept
set filter FILTER_SERVER_TRAFFIC term SQL_FILTER from destination-address 11.1.24.0/24
set filter FILTER_SERVER_TRAFFIC term SQL_FILTER from protocol tcp destination-port [1433 1434 4022]
set filter FILTER_SERVER_TRAFFIC term SQL_FILTER then accept
set filter FILTER_SERVER_TRAFFIC term ALLOW_OSPF from protocol ospf
set filter FILTER_SERVER_TRAFFIC term ALLOW_OSPF then accept
set filter FILTER_SERVER_TRAFFIC term ALLOW_ICMP from protocol icmp
set filter FILTER_SERVER_TRAFFIC term ALLOW_ICMP then accept
set filter FILTER_SERVER_TRAFFIC term DENY_ALL_OTHER then log reject
[edit interfaces ge-0/0/0 unit 0 family inet]
set filter input FILTER_SERVER_TRAFFIC
```

## 1.2 JUNI-RT-000020 The Juniper router must be configured to implement message authentication for all control plane protocols. (Manual)

Level: CAT II

Configure authentication to be enabled for all control plane protocols as shown in the
example below.

```text
[edit protocols ospf area 0.0.0.0]
set interface ge-0/0/0 authentication simple-password xxxxxxxxxxxx
set interface ge-0/1/0 authentication simple-password xxxxxxxxxxxx
set interface ge-0/2/0 authentication simple-password xxxxxxxxxxxx
[edit protocols isis]
set level 1 authentication-type md5
set level 1 authentication-key xxxxxxxx
set level 2 authentication-type md5
set level 2 authentication-key xxxxxxxx
[edit protocols rip]
set authentication-type md5
set authentication-key xxxxxxxx
[edit protocols bgp group AS_2 neighbor x.x.x.x]
set authentication-key xxxxxxxxxxxxxxx
[edit protocols ldp]
set session 10.1.2.2 authentication-key xxxxxxxxxx
```

## 1.3 JUNI-RT-000030 The Juniper router must be configured to use keys with a duration not exceeding 180 days for authenticating routing protocol messages. (Manual)

Level: CAT II

This requirement is not applicable for the DoDIN Backbone.
Configure each key used for routing protocol authentication to have a lifetime of no
more than 180 days as shown in the example below.

```text
[edit security authentication-key-chains]
set key-chain BGP_KEY key 1 start-time 2018-05-01.12:00 secret xxxxxxxxxxxxx set key-chain BGP_KEY key 2 start-time 2018-09-01.12:00 secret xxxxxxxxxxxxx set key-chain BGP_KEY key 3 start-time 2019-01-01.12:00 secret xxxxxxxxxxxxx
    }
[edit protocols ospf area 0.0.0.0 interface ge-0/0/0.0]
set authentication md5 1 key xxxxxxxx start-time 2018-01-01.01:01
set authentication md5 2 key xxxxxxxx start-time 2018-04-01.01:01
set authentication md5 3 key xxxxxxxx start-time 2018-08-01.01:01
Note: Currently Junos does not support key chains for RIP.
```

## 1.4 JUNI-RT-000050 The Juniper router must be configured to authenticate all routing protocol messages using NIST-validated FIPS 140-2 message authentication code algorithm. (Manual)

Level: CAT II

Configure routing protocol authentication to use a NIST-validated FIPS 140-2 message
authentication code algorithm.
IS-IS Example:

```text
[edit security authentication-key-chains]
set key-chain ISIS_KEY key 1 options isis-enhanced
set key-chain ISIS_KEY key 2 options isis-enhanced
set key-chain ISIS_KEY key 3 options isis-enhanced
set key-chain ISIS_KEY key 1 start-time 2018-05-01.12:00 algorithm hmac-sha-1 secret xxxxxxxxxxxxx
set key-chain ISIS_KEY key 2 start-time 2018-09-01.12:00 algorithm hmac-sha-1 secret xxxxxxxxxxxxx
set key-chain ISIS_KEY key 3 start-time 2019-01-01.12:00 algorithm hmac-sha-1 secret xxxxxxxxxxxxx
[edit protocols]
set isis level 1 authentication-key-chain ISIS_KEY
set isis interface ge-0/0/0 level 1 hello-authentication-key-chain ISIS_KEY set isis interface ge-0/0/0 level 2 hello-authentication-key-chain ISIS_KEY
```

BGP Example:

```text
[edit security authentication-key-chains]
set key-chain BGP_KEY key 1 start-time 2018-05-01.12:00 secret xxxxxxxxxxxxx set key-chain BGP_KEY key 2 start-time 2018-09-01.12:00 secret xxxxxxxxxxxxx set key-chain BGP_KEY key 3 start-time 2019-01-01.12:00 secret xxxxxxxxxxxxx [edit protocols bgp group AS_5]
set neighbor 11.1.25.5 authentication-algorithm hmac-sha-1-96
set neighbor 11.1.25.5 authentication-key-chain BGP_KEY
set neighbor 11.1.1.1 authentication-algorithm hmac-sha-1-96
set neighbor 11.1.1.1 authentication-key-chain BGP_KEY
```

OSPF Example:

```text
Configure IPsec Security Association
[edit security ipsec]
set security-association IPSEC-SA1
set security-association IPSEC-SA1 mode transport
set security-association IPSEC-SA1 manual direction bidirectional
set security-association IPSEC-SA1 manual direction bidirectional protocol ah set security-association IPSEC-SA1 manual direction bidirectional spi 256 set security-association IPSEC-SA1 manual direction bidirectional authentication algorithm hmac-sha1-96 key ascii-text 1234567890abcdefghij [edit protocols ospf area 0.0.0.0]
set interface ge-0/0/0 ipsec-sa IPSEC-SA1
set interface ge-0/1/0 ipsec-sa IPSEC-SA1
set interface ge-0/2/0 ipsec-sa IPSEC-SA1
[edit protocols ospf area 0.0.0.0]
set interface ge-1/2/0 ipsec-sa IPSEC-SA1
```

## 1.5 JUNI-RT-000060 The Juniper router must be configured to have all inactive interfaces disabled. (Manual)

Level: CAT III

Disable all inactive interfaces as shown below.

```text
[edit interfaces]
set ge-1/1/0 disable
```

## 1.6 JUNI-RT-000040 The Juniper router must be configured to use encryption for routing protocol authentication. (Manual)

Level: CAT II

Configure all routing protocol authentications to encrypt the authentication key.
OSPF Example:

```text
[edit protocols ospf area 0.0.0.0]
set interface ge-0/0/0 authentication md5 1 key xxxxxxxxxxxx
set interface ge-0/1/0 authentication md5 1 key xxxxxxxxxxxx
set interface ge-0/2/0 authentication md5 1 key xxxxxxxxxxxx
```

IS-IS Example:

```text
[edit security authentication-key-chains]
set key-chain ISIS_KEY key 1 options isis-enhanced
set key-chain ISIS_KEY key 2 options isis-enhanced
set key-chain ISIS_KEY key 3 options isis-enhanced
set key-chain ISIS_KEY key 1 start-time 2018-05-01.12:00 algorithm hmac-sha-1 secret xxxxxxxxxxxxx
set key-chain ISIS_KEY key 2 start-time 2018-09-01.12:00 algorithm hmac-sha-1 secret xxxxxxxxxxxxx
set key-chain ISIS_KEY key 3 start-time 2019-01-01.12:00 algorithm hmac-sha-1 secret xxxxxxxxxxxxx
[edit protocols]
set isis level 1 authentication-key-chain ISIS_KEY
set isis interface ge-0/0/0 level 1 hello-authentication-key-chain ISIS_KEY set isis interface ge-0/0/0 level 2 hello-authentication-key-chain ISIS_KEY
```

BGP Example:

```text
[edit security authentication-key-chains]
set key-chain BGP_KEY key 1 start-time 2018-05-01.12:00 secret xxxxxxxxxxxxx set key-chain BGP_KEY key 2 start-time 2018-09-01.12:00 secret xxxxxxxxxxxxx set key-chain BGP_KEY key 3 start-time 2019-01-01.12:00 secret xxxxxxxxxxxxx [edit protocols bgp group AS_5]
set neighbor 11.1.25.5 authentication-algorithm hmac-sha-1-96
set neighbor 11.1.25.5 authentication-key-chain BGP_KEY
set neighbor 11.1.1.1 authentication-algorithm hmac-sha-1-96
set neighbor 11.1.1.1 authentication-key-chain BGP_KEY
```

## 1.7 JUNI-RT-000070 The Juniper router must be configured to have all non-essential capabilities disabled. (Manual)

Level: CAT III

Remove unneeded services and functions from the router as shown below.

```text
[edit system services]
delete telnet
[edit system services]
delete finger
[edit system services]
delete ftp
```

## 1.8 JUNI-RT-000120 The Juniper router must be configured to protect against or limit the effects of denial-of-service (DoS) attacks by employing control plane protection. (Manual)

Level: CAT II

Implement control plane protection by classifying traffic types based on importance and
rate limit the traffic accordingly as shown in the example below.
Create filters for critical, important, normal, and undesirable traffic.

```text
set firewall filter CoPP_Policy term CRITICAL from protocol ospf
set firewall filter CoPP_Policy term CRITICAL from protocol pim
set firewall filter CoPP_Policy term CRITICAL from protocol tcp destination-port bgp
set firewall filter CoPP_Policy term CRITICAL from protocol tcp source-port bgp
set firewall filter CoPP_Policy term CRITICAL then policer CRITICAL_POLICER set firewall filter CoPP_Policy term IMPORTANT from protocol tcp destination-port ssh
set firewall filter CoPP_Policy term IMPORTANT from protocol tcp destination-port tacacs
set firewall filter CoPP_Policy term IMPORTANT from protocol tcp destination-port snmp
set firewall filter CoPP_Policy term IMPORTANT from protocol tcp destination-port ntp
set firewall filter CoPP_Policy term IMPORTANT then policer IMPORTANT_POLICER set firewall filter CoPP_Policy term NORMAL from protocol icmp icmp-code ttl-eq-zero-during-transit
set firewall filter CoPP_Policy term NORMAL from protocol icmp icmp-code port-unreachable
set firewall filter CoPP_Policy term NORMAL from protocol icmp icmp-type echo-reply
set firewall filter CoPP_Policy term NORMAL from protocol icmp icmp-type echo-request
set firewall filter CoPP_Policy term NORMAL then policer NORMAL_POLICER
set firewall filter CoPP_Policy term UNDESIRABLE from protocol udp
set firewall filter CoPP_Policy term UNDESIRABLE then policer UNDESIRABLE_POLICER
set firewall filter CoPP_Policy term ALL-OTHER from address 0.0.0.0/0
set firewall filter CoPP_Policy term ALL-OTHER then policer ALL-OTHER_POLICER
```

Create policers for each traffic type to limit bandwidth.

```text
set firewall policer CRITICAL_POLICER filter-specific
set firewall policer CRITICAL_POLICER if-exceeding bandwidth-limit 3000000 burst-size-limit 4000
set firewall policer CRITICAL_POLICER then discard
set firewall policer IMPORTANT_POLICER filter-specific
set firewall policer IMPORTANT_POLICER if-exceeding bandwidth-limit 400000 burst-size-limit 1500
set firewall policer IMPORTANT_POLICER then discard
set firewall policer NORMAL_POLICER filter-specific
set firewall policer NORMAL_POLICER if-exceeding bandwidth-limit 55000 burst-size-limit 150000
set firewall policer NORMAL_POLICER then discard
set firewall policer UNDESIRABLE_POLICER filter-specific
set firewall policer UNDESIRABLE_POLICER if-exceeding bandwidth-limit 32000 burst-size-limit 1500
set firewall policer UNDESIRABLE_POLICER then discard
set firewall policer ALL-OTHER_POLICER filter-specific
set firewall policer ALL-OTHER_POLICER if-exceeding bandwidth-limit 40000 burst-size-limit 1500
set firewall policer ALL-OTHER_POLICER then discard
```

Apply the CoPP policy to the loopback interface.
set interface lo0 unit 0 family inet filter input CoPP_Policy
Note: Several Juniper router platforms provide a DDoS Protection feature that is
configured at the system hierarchy via set ddos-protection commands.

## 1.9 JUNI-RT-000130 The Juniper router must be configured to restrict traffic destined to itself. (Manual)

Level: CAT I

Configure the router’s receive path filters to restrict traffic destined to the router.
Configure a filter to define what traffic should be received by the Routing Engine.

```text
[edit firewall family inet]
set filter DESTINED_TO_RP term FILTER_TCP from destination-address 11.1.12.0/24
set filter DESTINED_TO_RP term FILTER_TCP from protocol tcp destination-port ssh
set filter DESTINED_TO_RP term FILTER_TCP from protocol tcp destination-port tacacs
set filter DESTINED_TO_RP term FILTER_TCP then accept
set filter DESTINED_TO_RP term FILTER_UDP from destination-address 11.1.12.0/24
set filter DESTINED_TO_RP term FILTER_UDP from protocol udp destination-port ntp
set filter DESTINED_TO_RP term FILTER_UDP from protocol udp destination-port snmp
set filter DESTINED_TO_RP term FILTER_UDP then accept
set filter DESTINED_TO_RP term ICMP_ANY from protocol icmp
set filter DESTINED_TO_RP term ICMP_ANY from protocol icmp then accept
set filter DESTINED_TO_RP term DENY_BY_DEFAULT then log discard
```

Apply the filter to the loopback interface.
[edit interfaces lo0 unit 0 family inet]
set filter input-list DESTINED_TO_RP.

## 1.10 JUNI-RT-000140 The Juniper router must be configured to drop all fragmented Internet Control Message Protocol (ICMP) packets destined to itself. (Manual)

Level: CAT II

Configure the filter that is applied inbound to the loopback interface to drop all
fragmented ICMP packets as shown in the example below.

```text
[edit firewall family inet filter DESTINED_TO_RP]
set term BLOCK_ICMP_FRAG from protocol icmp is-fragment
set term BLOCK_ICMP_FRAG then discard
insert term BLOCK_ICMP_FRAG before term DENY_BY_DEFAULT
```

## 1.11 JUNI-RT-000150 The Juniper router must be configured to have Gratuitous ARP disabled on all external interfaces. (Manual)

Level: CAT II

Disable gratuitous ARP on all external interfaces using the following command.

```text
[edit interfaces  ge-1/1/0 ]
delete gratuitous-arp-reply
```

## 1.12 JUNI-RT-000170 The Juniper router must be configured to have Internet Control Message Protocol (ICMP) unreachable messages disabled on all external interfaces. (Manual)

Level: CAT II

```text
[edit firewall family inet]
set filter FILTER_INBOUND term DENY_BY_DEFAULT then log discard
```

## 1.13 JUNI-RT-000180 The Juniper router must be configured to have Internet Control Message Protocol (ICMP) mask reply messages disabled on all external interfaces. (Manual)

Level: CAT II

Configure the filter protecting the routing engine to silently drop all ICMP Mask Request
messages destined to the router.

```text
[edit firewall family inet filter DESTINED_TO_RP]
set term DENY_MASK_REQUEST from protocol icmp icmp-type mask-request
insert term DENY_MASK_REQUEST before term ALLOW_ICMP
```

## 1.14 JUNI-RT-000190 The Juniper router must be configured to have Internet Control Message Protocol (ICMP) redirect messages disabled on all external interfaces. (Manual)

Level: CAT II

Disable ICMP redirects on all external interfaces as shown in the example below.

```text
[edit interfaces]
set ge-1/0/0 unit 0 family inet no-redirects
set ge-1/1/0 unit 0 family inet no-redirects
```

## 1.15 JUNI-RT-000200 The Juniper router must be configured to log all packets that have been dropped. (Manual)

Level: CAT III

Configure the firewall terms that discards or rejects packets to log the action as shown
in the example below.

```text
[edit firewall family inet]
set filter FILTER_INBOUND term DENY_BY_DEFAULT then syslog discard
```

Configure logging to record packets being dropped by firewall filters as shown in the
example below.

```text
[edit system syslog]
set file LOG_FILE firewall any
```

Note: The “any” parameter can be configured in lieu of the “firewall” parameter.

## 1.16 JUNI-RT-000210 The Juniper router must be configured to produce audit records containing information to establish where the events occurred. (Manual)

Level: CAT II

Configure the router to log events containing information to establish where the events
occurred as shown in the example below.

```text
[edit system syslog]
set file LOG_FILE any any
```

## 1.17 JUNI-RT-000220 The Juniper router must be configured to produce audit records containing information to establish the source of the events. (Manual)

Level: CAT II

Configure the router to log events containing information to establish where the events
occurred as shown in the example below.

```text
[edit system syslog]
set file LOG_FILE any any
```

## 1.18 JUNI-RT-000230 The Juniper router must be configured to disable the auxiliary port unless it is connected to a secured modem providing encryption and authentication. (Manual)

Level: CAT III

Disable the auxiliary port.

```text
[edit system ports]
set auxiliary disable
```

Note: If used for out-of-band administrative access, the port must be connected to a
secured modem providing encryption and authentication.

## 1.19 JUNI-RT-000235 The Juniper router must not be configured to use IPv6 Site Local Unicast addresses. (Manual)

Level: CAT II

Configure the device using authorized IPv6 addresses.

## 1.20 JUNI-RT-000240 The Juniper perimeter router must be configured to deny network traffic by default and allow network traffic by exception. (Manual)

Level: CAT I

This requirement is not applicable for the DoDIN Backbone.
Configure a term at the end of the inbound filter to deny all other traffic by default as
shown in the example below.

```text
[edit firewall family inet]
set filter FILTER_INBOUND_TRAFFIC term DENY_ALL_OTHER then syslog discard
```

## 1.21 JUNI-RT-000250 The Juniper perimeter router must be configured to enforce approved authorizations for controlling the flow of information between interconnected networks in accordance with applicable policy. (Manual)

Level: CAT II

This requirement is not applicable for the DODIN Backbone.

```text
[edit firewall family inet]
set filter FILTER_INBOUND_TRAFFIC term TCP_ESTABLISHED from tcp-established set filter FILTER_INBOUND_TRAFFIC term TCP_ESTABLISHED then accept
set filter FILTER_INBOUND_TRAFFIC term ALLOW_BGP from source-address x.1.12.1/32
set filter FILTER_INBOUND_TRAFFIC term ALLOW_BGP from protocol tcp
set filter FILTER_INBOUND_TRAFFIC term ALLOW_BGP from destination-port bgp set filter FILTER_INBOUND_TRAFFIC term ALLOW_BGP then accept
set filter FILTER_INBOUND_TRAFFIC term ALLOW_PING from protocol icmp
set filter FILTER_INBOUND_TRAFFIC term ALLOW_PING from icmp-type echo-reply set filter FILTER_INBOUND_TRAFFIC term ALLOW_PING from icmp-type echo-request set filter FILTER_INBOUND_TRAFFIC term ALLOW_PING then accept
set filter FILTER_INBOUND_TRAFFIC term ALLOW_WWW from destination-address x.12.1.22/32
set filter FILTER_INBOUND_TRAFFIC term ALLOW_WWW from protocol tcp
set filter FILTER_INBOUND_TRAFFIC term ALLOW_WWW from destination-port http set filter FILTER_INBOUND_TRAFFIC term ALLOW_WWW then accept
set filter FILTER_INBOUND_TRAFFIC term DENY_ALL_OTHER then syslog
set filter FILTER_INBOUND_TRAFFIC term DENY_ALL_OTHER then reject
```

Step 2: Apply the filter inbound on all applicable interfaces.

```text
[edit interfaces ge-0/0/0 unit 0 family inet]
set filter input FILTER_INBOUND_TRAFFIC
```

## 1.22 JUNI-RT-000260 The Juniper perimeter router must be configured to only allow incoming communications from authorized sources to be routed to authorized destinations. (Manual)

Level: CAT II

This requirement is not applicable for the DoDIN Backbone.
Configure the router to allow only incoming communications from authorized sources to
be routed to authorized destinations.

## 1.23 JUNI-RT-000270 The Juniper perimeter router must be configured to block inbound packets with source Bogon IP address prefixes. (Manual)

Level: CAT II

This requirement is not applicable for the DoDIN Backbone.
Configure the perimeter to block inbound packets with Bogon source addresses.
Configure a prefix list containing the current Bogon prefixes as shown below.

```text
[edit policy-options]
set prefix-list BOGON_PREFIXES 0.0.0.0/8
set prefix-list BOGON_PREFIXES 10.0.0.0/8
set prefix-list BOGON_PREFIXES 100.64.0.0/10
set prefix-list BOGON_PREFIXES 127.0.0.0/8
set prefix-list BOGON_PREFIXES 169.254.0.0/16
set prefix-list BOGON_PREFIXES 172.16.0.0/12
set prefix-list BOGON_PREFIXES 192.0.0.0/24
set prefix-list BOGON_PREFIXES 192.0.2.0/24
set prefix-list BOGON_PREFIXES 192.168.0.0/16
set prefix-list BOGON_PREFIXES 198.18.0.0/15
set prefix-list BOGON_PREFIXES 198.51.100.0/24
set prefix-list BOGON_PREFIXES 203.0.113.0/24
set prefix-list BOGON_PREFIXES 224.0.0.0/4
set prefix-list BOGON_PREFIXES 240.0.0.0/4
```

Add a term to the inbound filter to block the Bogon prefixes.

```text
[edit firewall family inet filter INBOUND_FILTER]
set term BLOCK_BOGONS from source-prefix-list BOGON_PREFIXES
set term BLOCK_BOGONS then syslog discard
insert term BLOCK_BOGONS before term ALLOW_BGP
```

## 1.24 JUNI-RT-000280 The Juniper perimeter router must be configured to protect an enclave connected to an alternate gateway by using an inbound filter that only permits packets with destination addresses within the sites address space. (Manual)

Level: CAT I

This requirement is not applicable for the DoDIN Backbone.
Configure the ingress filter of the perimeter router connected to an alternate gateway to
only permit packets with destination addresses of the site's NIPRNet address space or a
destination address belonging to the address block assigned by the alternate gateway
network service provider as shown in the example below.

```text
[edit firewall family inet filter ISP_FILTER]
set term RESTRICT_DESTINATION from destination-address 0.0.0.0/0
set term RESTRICT_DESTINATION from destination-address 11.1.0.0/16 except set term RESTRICT_DESTINATION then syslog discard
insert term RESTRICT_DESTINATION before term ALLOW_XYZ
```

## 1.25 JUNI-RT-000290 The Juniper perimeter router must be configured to not be a Border Gateway Protocol (BGP) peer to an alternate gateway service provider. (Manual)

Level: CAT I

This requirement is not applicable for the DoDIN Backbone.
Configure a static route on the perimeter router to reach the AS of a router connecting
to an alternate gateway as shown in the example below.

```text
[edit routing-options]
set static route 0.0.0.0/0 next-hop x.x.x.x
```

## 1.26 JUNI-RT-000300 The Juniper perimeter router must be configured to not redistribute static routes to an alternate gateway service provider into BGP or an IGP peering with the NIPRNet or to other autonomous systems. (Manual)

Level: CAT III

This requirement is not applicable for the DoDIN Backbone.
Configure the router so that static routes are not redistributed to an alternate gateway
into either a BGP or any IGP peering with the NIPRNet or to any other autonomous
systems. This can be done by excluding that route in the export policy as shown in the
example below.

```text
[edit policy-options policy-statement REDISTRIBUTE]
set term NOT_ISP_DEFAULT from protocol static route-filter 0.0.0.0/0 exact set term NOT_ISP_DEFAULT then reject
insert term set term NOT_ISP_DEFAULT before term EXPORT_STATIC
```

## 1.27 JUNI-RT-000310 The Juniper perimeter router must be configured to restrict it from accepting outbound IP packets that contain an illegitimate address in the source address field via egress filter or by enabling Unicast Reverse Path Forwarding (uRPF). (Manual)

Level: CAT I

This requirement is not applicable for the DoDIN Backbone.
Configure the router to ensure that an egress filter or uRPF is configured on internal
interfaces to restrict the router from accepting any outbound IP packet that contains an
illegitimate address in the source field. The example below enables uRPF.
[edit interfaces ge-0/1/0 unit 0 family inet]
set rpf-check

## 1.28 JUNI-RT-000320 The Juniper perimeter router must be configured to filter traffic destined to the enclave in accordance with the guidelines contained in DoD Instruction 8551.1. (Manual)

Level: CAT II

This requirement is not applicable for the DoDIN Backbone.
Configure the router to use an inbound filter on all external interfaces as shown in the
example below to restrict traffic in accordance with the guidelines contained in DOD
Instruction 8551.1.

```text
set filter INBOUND_FILTER term ALLOW_ABC from protocol tcp destination-port abc
set filter INBOUND_FILTER term ALLOW_ABC then accept
set filter INBOUND_FILTER term ALLOW_XYZ from protocol tcp destination-port xyz
set filter INBOUND_FILTER term ALLOW_XYZ then accept
set filter INBOUND_FILTER term DENY_ALL_OTHER then syslog reject
[edit interfaces ge-0/0/0 unit 0 family inet]
set filter input INBOUND_FILTER
```

## 1.29 JUNI-RT-000330 The Juniper perimeter router must be configured to filter ingress traffic at the external interface on an inbound direction. (Manual)

Level: CAT II

This requirement is not applicable for the DoDIN Backbone.
Configure the router to use an inbound filter on all external interfaces as shown in the
example below.

```text
[edit interfaces ge-0/0/0 unit 0 family inet]
set filter input INBOUND_FILTER
```

## 1.30 JUNI-RT-000340 The Juniper perimeter router must be configured to filter egress traffic at the internal interface on an inbound direction. (Manual)

Level: CAT II

This requirement is not applicable for the DoDIN Backbone.
Configure the router to use an inbound filter on all internal interfaces as shown in the
example below.

```text
[edit interfaces ge-0/1/0 unit 0 family inet]
set filter input OUTBOUND_FILTER
```

## 1.31 JUNI-RT-000350 The Juniper perimeter router must be configured to block all packets with any IP options. (Manual)

Level: CAT II

This requirement is not applicable for the DoDIN Backbone.
Configure the router to drop all packets with IP options.

```text
[edit firewall family inet filter INBOUND_FILTER]
set term DROP_IPOPTIONS from ip-options any
set term DROP_IPOPTIONS then discard
insert term DROP_IPOPTIONS before  term BLOCK_BOGONS
```

## 1.32 JUNI-RT-000360 The Juniper perimeter router must be configured to have Link Layer Discovery Protocol (LLDP) disabled on all external interfaces. (Manual)

Level: CAT III

This requirement is not applicable for the DoDIN Backbone.
Disable LLDP on all external interfaces. If necessary, remove the interface all parameter
and define all internal interfaces as shown in the example below.

```text
[edit protocols lldp]
delete interface all
set interface ge-0/1/0
set interface ge-0/1/1
```

## 1.33 JUNI-RT-000370 The Juniper perimeter router must be configured to have Proxy ARP disabled on all external interfaces. (Manual)

Level: CAT II

This requirement is not applicable for the DoDIN Backbone.
Disable Proxy ARP on all external interfaces as shown in the example below.

```text
[edit interfaces em0 unit 0]
delete proxy-arp restricted
```

## 1.34 JUNI-RT-000380 The Juniper perimeter router must be configured to block all outbound management traffic. (Manual)

Level: CAT II

This requirement is not applicable for the DoDIN Backbone.
Configure the perimeter router of the managed network with an outbound filter on the
egress interface to block all management traffic.
Configure a filter to block egress management traffic.

```text
[edit firewall family inet]
Set filter OUTBOUND_FILTER term BLOCK_TACACS from protocol tcp port tacacs Set filter OUTBOUND_FILTER term BLOCK_TACACS then syslog discard
Set filter OUTBOUND_FILTER term BLOCK_SNMP from protocol udp port [snmp snmptrap]
Set filter OUTBOUND_FILTER term BLOCK_SNMP then syslog discard
set filter OUTBOUND_FILTER term BLOCK_NETFLOW from protocol udp port [2055 9995 9996]
set filter OUTBOUND_FILTER term BLOCK_NETFLOW then syslog discard
```

Configure the external interfaces with the outbound filter.

```text
[edit interfaces ge-0/0/0  unit 0 family inet]
set filter output OUTBOUND_FILTER
```

## 1.35 JUNI-RT-000381 The Juniper perimeter router must be configured to suppress Router Advertisements on all external IPv6-enabled interfaces. (Manual)

Level: CAT II

Remove any external IPv6-enabled interfaces from the protocols router-advertisement
hierarchy.

## 1.36 JUNI-RT-000382 The Juniper perimeter router must be configured drop IPv6 packets with a Routing Header type 0, 1, or 3255. (Manual)

Level: CAT II

Step 1: Configure a filter to block packets with a routing header as shown in the
example.

```text
user@R1# edit firewall family inet6
user@R1# edit filter IPV6-INGRESS-FILTER
user@R1# set term ROUTING_HEADER from next-header routing
user@R1# set term ROUTING_HEADER then discard syslog
user@R1# top
```

Step 2: Apply the filter inbound on all external IPv6-enabled interfaces.

```text
user@R1# edit interfaces ge-0/0/0 unit 0 family inet6
user@R1# set filter input IPV6-INGRESS-FILTER
user@R1# commit
```

## 1.37 JUNI-RT-000383 The Juniper perimeter router must be configured to drop IPv6 packets containing a Hop-by-Hop header with invalid option type values. (Manual)

Level: CAT II

Configure the router to drop IPv6 packets containing a Hop-by-Hop header as shown in
the example below.
Step 1: Configure a filter to block packets with a Hop-by-Hop header as shown in the
example.

```text
user@R1# edit firewall family inet6
user@R1# edit filter IPV6-INGRESS-FILTER
user@R1# set term HOP_BY_HOP_HEADER from next-header hop-by-hop
user@R1# set term HOP_BY_HOP_HEADER then discard syslog
user@R1# top
```

Step 2: Apply the filter inbound on all external IPv6-enabled interfaces.

```text
user@R1# edit interfaces ge-0/0/0 unit 0 family inet6
user@R1# set filter input IPV6-INGRESS-FILTER
user@R1# commit
```

## 1.38 JUNI-RT-000384 The Juniper perimeter router must be configured to drop IPv6 packets containing a Destination Option header with invalid option type values. (Manual)

Level: CAT II

Step 1: Configure a filter to block packets with a Destination Option header as shown in
the example.

```text
user@R1# edit firewall family inet6
user@R1# edit filter IPV6-INGRESS-FILTER
user@R1# set term DEST_ OPT_HEADER from next-header dstops
user@R1# set term DEST_ OPT_HEADER then discard syslog
user@R1# top
```

Step 2: Apply the filter inbound on all external IPv6-enabled interfaces.

```text
user@R1# edit interfaces ge-0/0/0 unit 0 family inet6
user@R1# set filter input IPV6-INGRESS-FILTER
user@R1# commit
```

## 1.39 JUNI-RT-000385 The Juniper perimeter router must be configured to drop IPv6 packets containing an extension header with the Endpoint Identification option. (Manual)

Level: CAT II

Step 1: Configure a filter to block packets with either a Hop-by-Hop or Destination
Option header as shown in the example.

```text
user@R1# edit firewall family inet6
user@R1# edit filter IPV6-INGRESS-FILTER
user@R1# set term HOP_BY_HOP_HEADER from next-header hop-by-hop
user@R1# set term HOP_BY_HOP_HEADER then discard syslog
user@R1# set term DEST_ OPT_HEADER from next-header dstops
user@R1# set term DEST_ OPT_HEADER then discard syslog
user@R1# top
```

Step 2: Apply the filter inbound on all external IPv6-enabled interfaces.

```text
user@R1# edit interfaces ge-0/0/0 unit 0 family inet6
user@R1# set filter input IPV6-INGRESS-FILTER
user@R1# commit
```

## 1.40 JUNI-RT-000386 The Juniper perimeter router must be configured to drop IPv6 packets containing the NSAP address option within Destination Option header. (Manual)

Level: CAT II

Step 1: Configure a filter to block packets with a Destination Option header as shown in
the example.

```text
user@R1# edit firewall family inet6
user@R1# edit filter IPV6-INGRESS-FILTER
user@R1# set term DEST_ OPT_HEADER from next-header dstops
user@R1# set term DEST_ OPT_HEADER then discard syslog
user@R1# top
```

Step 2: Apply the filter inbound on all external IPv6-enabled interfaces.

```text
user@R1# edit interfaces ge-0/0/0 unit 0 family inet6
user@R1# set filter input IPV6-INGRESS-FILTER
user@R1# commit
```

## 1.41 JUNI-RT-000387 The Juniper perimeter router must be configured to drop IPv6 packets containing a Hop-by-Hop or Destination Option extension header with an undefined option type. (Manual)

Level: CAT II

Step 1: Configure a filter to block packets with either a Hop-by-Hop or Destination
Option header as shown in the example.

```text
user@R1# edit firewall family inet6
user@R1# edit filter IPV6-INGRESS-FILTER
user@R1# set term HOP_BY_HOP_HEADER from next-header hop-by-hop
user@R1# set term HOP_BY_HOP_HEADER then discard syslog
user@R1# set term DEST_ OPT_HEADER from next-header dstops
user@R1# set term DEST_ OPT_HEADER then discard syslog
user@R1# top
```

Step 2: Apply the filter inbound on all external IPv6-enabled interfaces.

```text
user@R1# edit interfaces ge-0/0/0 unit 0 family inet6
user@R1# set filter input IPV6-INGRESS-FILTER
user@R1# commit
```

## 1.42 JUNI-RT-000390 The Juniper out-of-band management (OOBM) gateway router must be configured to transport management traffic to the Network Operations Center (NOC) via dedicated circuit, MPLS/VPN service, or IPsec tunnel. (Manual)

Level: CAT II

This requirement is not applicable for the DoDIN Backbone.
Ensure that a dedicated circuit, MPLS/VPN service, or IPsec tunnel is deployed to
transport management traffic between the managed network and the NOC. If an IPsec
tunnel is to be used, the steps below can be used as a guideline.
Configure an IPsec tunnel using commands similar to the example below.

```text
[edit security]
set ike proposal IKE_PHASE1_PROPOSAL authentication-method pre-shared-keys set ike proposal IKE_PHASE1_PROPOSAL authentication-algorithm sha-256
set ike proposal IKE_PHASE1_PROPOSAL dh-group group14
set ike proposal IKE_PHASE1_PROPOSAL encryption-algorithm aes-128-cbc
set ike policy 10.1.25.2 proposals IKE_PHASE1_PROPOSAL
set ike policy 10.1.25.2 mode main
set ike policy 10.1.25.2 pre-shared-key ascii-text xxxxxxxxx
set ipsec proposal IPSEC_PHASE2_PROPOSAL protocol esp
set ipsec proposal IPSEC_PHASE2_PROPOSAL authentication-algorithm hmac-sha1-96
set ipsec proposal IPSEC_PHASE2_PROPOSAL encryption-algorithm aes-128-cbc set ipsec security-association IPSEC_SA_MGMT mode tunnel
set ipsec security-association IPSEC_SA_MGMT dynamic ipsec-policy IPSEC_POLICY
```

Configure a filter to define the management traffic to be forwarded into the IPsec tunnel.

```text
[edit firewall family inet]
set filter MGMT_TRAFFIC term ALLOW_SNMP from protocol udp port [snmp snmptrap]
set filter MGMT_TRAFFIC term ALLOW_SNMP then ipsec-sa IPSEC_SA_MGMT
set filter MGMT_TRAFFIC term ALLOW_TACACS from protocol tcp port tacacs
set filter MGMT_TRAFFIC term ALLOW_TACACS then ipsec-sa IPSEC_SA_MGMT
set filter MGMT_TRAFFIC term ALLOW_NETFLOW from protocol udp port [2055 9995 9996]
set filter MGMT_TRAFFIC term ALLOW_NETFLOW then ipsec-sa IPSEC_SA_MGMT
set filter MGMT_TRAFFIC term OTHER then accept
```

## 1.43 JUNI-RT-000400 The Juniper out-of-band management (OOBM) gateway router must be configured to forward only authorized management traffic to the Network Operations Center (NOC). (Manual)

Level: CAT II

This requirement is not applicable for the DoDIN Backbone.
Configure filters to permit only authorized management traffic into IPsec tunnels or the
OOBM interface used for forwarding management data as shown in the examples
below.

```text
OOBM Link
[edit firewall family inet]
set filter MGMT_TRAFFIC term ALLOW_SNMP from protocol udp port [snmp snmptrap]
set filter MGMT_TRAFFIC term ALLOW_SNMP then accept
set filter MGMT_TRAFFIC term ALLOW_TACACS from protocol tcp port tacacs
set filter MGMT_TRAFFIC term ALLOW_TACACS then accept
set filter MGMT_TRAFFIC term ALLOW_NETFLOW from protocol udp port [2055 9995 9996]
set filter MGMT_TRAFFIC term ALLOW_NETFLOW then accept
set filter MGMT_TRAFFIC term DENY_OTHER then syslog discard
[edit interfaces ge-1/1/0  unit 0 family inet]
set filter output MGMT_TRAFFIC
IPsec Tunnel
[edit firewall family inet]
set filter MGMT_TRAFFIC term ALLOW_SNMP from protocol udp port [snmp snmptrap]
set filter MGMT_TRAFFIC term ALLOW_SNMP then ipsec-sa IPSEC_SA_MGMT
set filter MGMT_TRAFFIC term ALLOW_TACACS from protocol tcp port tacacs
set filter MGMT_TRAFFIC term ALLOW_TACACS then ipsec-sa IPSEC_SA_MGMT
set filter MGMT_TRAFFIC term ALLOW_NETFLOW from protocol udp port [2055 9995 9996]
set filter MGMT_TRAFFIC term ALLOW_NETFLOW then ipsec-sa IPSEC_SA_MGMT
set filter MGMT_TRAFFIC term OTHER then accept
```

## 1.44 JUNI-RT-000410 The Juniper out-of-band management (OOBM) gateway router must be configured to have separate IGP instances for the managed network and management network. (Manual)

Level: CAT II

This requirement is not applicable for the DoDIN Backbone.
Configure the router to have a separate IGP instance for the management network as
shown in the example below.

```text
[edit routing-instances]
set VRF_MGMT instance-type vrf
set VRF_MGMT route-distinguisher 10.1.12.0:12
set VRF_MGMT vrf-target import target:1234:4567
set VRF_MGMT vrf-target export target:1234:4567
set VRF_MGMT interface ge-1/0/0
set VRF_MGMT interface ge-1/1/0
set VRF_MGMT protocols ospf area 0.0.0.0 interface ge-1/0/0
set VRF_MGMT protocols ospf area 0.0.0.0 interface ge-1/1/0
set VRF_MGMT routing-options router-id 11.11.11.11
```

## 1.45 JUNI-RT-000420 The Juniper out-of-band management (OOBM) gateway router must be configured to not redistribute routes between the management network routing domain and the managed network routing domain. (Manual)

Level: CAT II

This requirement is not applicable for the DoDIN Backbone.
Remove the configuration that imports routes from the management network into the
managed network or vice versa as shown in the example below.

```text
[edit routing-options]
delete rib-groups INET0_GROUP
delete interface-routes rib-group inet INET0_GROUP
```

## 1.46 JUNI-RT-000430 The Juniper out-of-band management (OOBM) gateway router must be configured to block any traffic destined to itself that is not sourced from the OOBM network or the NOC. (Manual)

Level: CAT II

This requirement is not applicable for the DoDIN Backbone.
Configure the router to only allow traffic to the Routing Engine from the OOBM network.

```text
[edit firewall family inet]
set filter PROTECT_RP term RESTRICT_ADDRESS from source-address 0.0.0.0/0 set filter PROTECT_RP term RESTRICT_ADDRESS from source-address 10.2.14.0/24 except
set filter PROTECT_RP term RESTRICT_ADDRESS then syslog discard
set filter PROTECT_RP term ALLOW_OTHER then accept
[edit interfaces lo0 unit 0 family inet]
set filter input PROTECT_RP
```

## 1.47 JUNI-RT-000440 The Juniper router must be configured to only permit management traffic that ingresses and egresses the OOBM interface. (Manual)

Level: CAT II

If the management interface is not a dedicated OOBM interface, it must be configured
with both an ingress and egress filter.
Configure an inbound filter a shown in the example below.

```text
[edit firewall family inet]
set filter OOBM_INBOUND term ALLOW_SNMP from protocol udp port snmp
set filter OOBM_INBOUND term ALLOW_SNMP then accept
set filter OOBM_INBOUND term ALLOW_TACACS from protocol tcp port tacacs
set filter OOBM_INBOUND term ALLOW_TACACS then accept
set filter OOBM_INBOUND term ALLOW_SSH from protocol tcp port ssh
set filter OOBM_INBOUND term ALLOW_SSH then accept
set filter OOBM_INBOUND term ALLOW_NTP from protocol udp port ntp
set filter OOBM_INBOUND term ALLOW_NTP then accept
set filter OOBM_INBOUND term ALLOW_ICMP from protocol icmp
set filter OOBM_INBOUND term ALLOW_ICMP then accept
set filter OOBM_INBOUND term DENY_OTHER then syslog discard
```

Configure an outbound filter a shown in the example below.

```text
set filter OOBM_OUTBOUND term ALLOW_SNMP from protocol udp port [snmp snmptrap]
set filter OOBM_OUTBOUND term ALLOW_SNMP then accept
set filter OOBM_OUTBOUND term ALLOW_TACACS from protocol tcp port tacacs
set filter OOBM_OUTBOUND term ALLOW_TACACS then accept
set filter OOBM_OUTBOUND term ALLOW_SSH from protocol tcp port ssh
set filter OOBM_OUTBOUND term ALLOW_SSH then accept
set filter OOBM_OUTBOUND term ALLOW_NTP from protocol udp port ntp
set filter OOBM_OUTBOUND term ALLOW_NTP then accept
set filter OOBM_OUTBOUND term ALLOW_SYSLOG from protocol udp port
set filter OOBM_OUTBOUND term ALLOW_SYSLOG then accept
set filter OOBM_OUTBOUND term ALLOW_NETFLOW from protocol udp port [2055 9995 9996]
set filter OOBM_OUTBOUND term ALLOW_NETFLOW then accept
set filter OOBM_OUTBOUND term DENY_OTHER then syslog discard
```

Apply the filters to the OOBM interfaces.

```text
[edit interfaces ge-0/0/0  unit 0 family inet]
set filter input OOBM_INBOUND
set filter output OOBM_OUTBOUND
```

## 1.48 JUNI-RT-000450 The Juniper router providing connectivity to the NOC must be configured to forward all in-band management traffic via an IPsec tunnel. (Manual)

Level: CAT II

This requirement is not applicable for the DoDIN Backbone.
Ensure that all traffic from the managed network to the management network is secured
via IPsec tunnel as shown in the configuration examples below.
Configure an IPsec tunnel to be used to transport the management traffic.

```text
[edit security]
set ike proposal IKE_PHASE1_PROPOSAL authentication-method pre-shared-keys set ike proposal IKE_PHASE1_PROPOSAL authentication-algorithm sha-256
set ike proposal IKE_PHASE1_PROPOSAL dh-group group14
set ike proposal IKE_PHASE1_PROPOSAL encryption-algorithm aes-128-cbc
set ike policy 10.1.25.2 proposals IKE_PHASE1_PROPOSAL
set ike policy 10.1.25.2 mode main
set ike policy 10.1.25.2 pre-shared-key ascii-text xxxxxxxxx
set ipsec proposal IPSEC_PHASE2_PROPOSAL protocol esp
set ipsec proposal IPSEC_PHASE2_PROPOSAL authentication-algorithm hmac-sha1-96
set ipsec proposal IPSEC_PHASE2_PROPOSAL encryption-algorithm aes-128-cbc set policy IPSEC_POLICY perfect-forward-secrecy keys group14
set policy IPSEC_POLICY proposals xxxxx
set ipsec security-association IPSEC_SA_MGMT mode tunnel
set ipsec security-association IPSEC_SA_MGMT dynamic ipsec-policy IPSEC_POLICY
```

Configure a filter that will select which traffic to be forwarded via the IPsec tunnel by
specifying the security association bound to the tunnel.

```text
[edit firewall family inet]
set filter MGMT_TRAFFIC term ALLOW_SNMP from protocol udp port [snmp snmptrap]
set filter MGMT_TRAFFIC term ALLOW_SNMP then ipsec-sa IPSEC_SA_MGMT
set filter MGMT_TRAFFIC term ALLOW_TACACS from protocol tcp port tacacs
set filter MGMT_TRAFFIC term ALLOW_TACACS then ipsec-sa IPSEC_SA_MGMT
set filter MGMT_TRAFFIC term ALLOW_NETFLOW from protocol udp port [2055 9995 9996]
set filter MGMT_TRAFFIC term ALLOW_NETFLOW then ipsec-sa IPSEC_SA_MGMT
set filter MGMT_TRAFFIC term OTHER then accept
```

## 1.49 JUNI-RT-000460 The Juniper BGP router must be configured to enable the Generalized TTL Security Mechanism (GTSM). (Manual)

Level: CAT III

Configure a filter to only accept bgp packets with a TTL of 255 as shown in the example
below.

```text
[edit firewall]
set filter GTSM_FILTER term TTL_SECURITY from protocol tcp port bgp ttl-except 255
set filter GTSM_FILTER term TTL_SECURITY then syslog discard
set filter GTSM_FILTER term ELSE_ACCEPT then accept
```

Apply the firewall filter to the inbound interface for all eBGP single-hop peer as shown in
the example below.

```text
[edit interfaces   ge-0/0/0  unit 0 family inet]
set filter input-list INBOUND_FILTER
set filter input-list GTSM_FILTER
```

## 1.50 JUNI-RT-000470 The Juniper BGP router must be configured to use a unique key for each autonomous system (AS) that it peers with. (Manual)

Level: CAT II

Configure the router to use unique keys for each AS that it peers with as shown in the
example below.

```text
[edit protocols bgp]
set group GROUP_AS66 authentication-key abc123
set group GROUP_AS44 authentication-key xyz123
```

## 1.51 JUNI-RT-000480 The Juniper BGP router must be configured to reject inbound route advertisements for any Bogon prefixes. (Manual)

Level: CAT II

Configure the router to reject inbound route advertisements for any Bogon prefixes.
Configure a prefix list containing the current Bogon prefixes as shown below.

```text
[edit policy-options]
set prefix-list BOGON_PREFIXES 0.0.0.0/8
set prefix-list BOGON_PREFIXES 10.0.0.0/8
set prefix-list BOGON_PREFIXES 100.64.0.0/10
set prefix-list BOGON_PREFIXES 127.0.0.0/8
set prefix-list BOGON_PREFIXES 169.254.0.0/16
set prefix-list BOGON_PREFIXES 172.16.0.0/12
set prefix-list BOGON_PREFIXES 192.0.0.0/24
set prefix-list BOGON_PREFIXES 192.0.2.0/24
set prefix-list BOGON_PREFIXES 192.168.0.0/16
set prefix-list BOGON_PREFIXES 198.18.0.0/15
set prefix-list BOGON_PREFIXES 198.51.100.0/24
set prefix-list BOGON_PREFIXES 203.0.113.0/24
set prefix-list BOGON_PREFIXES 224.0.0.0/4
set prefix-list BOGON_PREFIXES 240.0.0.0/4
```

Configure a policy-statement to reject Bogon prefixes.

```text
set policy-statement FILTER_ROUTES term REJECT_BOGONS from prefix-list BOGON_PREFIXES
set policy-statement FILTER_ROUTES term REJECT_BOGONS then reject
set policy-statement FILTER_ROUTES term ACCEPT_OTHER then accept
```

Configure an import statement referencing the policy to reject Bogons on all external
BGP peers.

```text
[edit protocols bgp group GROUP_AS4]
set import FILTER_ROUTES
```

## 1.52 JUNI-RT-000490 The Juniper BGP router must be configured to reject inbound route advertisements for any prefixes belonging to the local autonomous system (AS). (Manual)

Level: CAT II

Configure the router to reject inbound route advertisements for any prefixes belonging
to the local AS.
Configure a prefix list containing prefixes belonging to the local autonomous system.

```text
[edit policy-options]
set prefix-list OUR_PREFIXES x.x.x.x/16
```

Configure a policy-statement to reject prefixes belonging to the local autonomous
system. This can be done by adding a term to the existing policy to filter Bogons as
shown in the example below.

```text
[edit policy-options policy-statement FILTER_ROUTES]
set term REJECT_OUR_PREFIXES from prefix-list OUR_PREFIXES
set term REJECT_OUR_PREFIXES then reject
insert term REJECT_OUR_PREFIXES before term ACCEPT_OTHER
```

Note: There is no need change the BGP configuration assuming the import statement is
already configured for all external neighbors.

## 1.53 JUNI-RT-000500 The Juniper BGP router must be configured to reject inbound route advertisements from a customer edge (CE) Juniper router for prefixes that are not allocated to that customer. (Manual)

Level: CAT II

Configure the router to reject inbound route advertisements from a CE router for
prefixes that are not allocated to that customer.
Configure a prefix list containing prefixes belonging to the customers.

```text
[edit policy-options]
set prefix-list CUST1_PREFIXES x.x.x.x/24
set prefix-list CUST1_PREFIXES x.x.x.x/24
set prefix-list CUST2_PREFIXES x.x.x.x/24
set prefix-list CUST2_PREFIXES x.x.x.x/24
```

Configure a policy-statement to filter customer routes.

```text
set policy-statement FILTER_CUST1_ROUTES term ACCEPT_ROUTES from prefix-list CUST1_PREFIXES
set policy-statement FILTER_CUST1_ROUTES term then accept
set policy-statement FILTER_CUST1_ROUTES term REJECT_OTHER then reject
set policy-statement FILTER_CUST2_ROUTES term ACCEPT_ROUTES from prefix-list CUST2_PREFIXES
set policy-statement FILTER_CUST2_ROUTES term then accept
set policy-statement FILTER_CUST2_ROUTES term REJECT_OTHER then reject
```

Apply the import policy to filter received routes for each customer group.

```text
[edit protocols bgp group CUST1]
set import FILTER_CUST1_ROUTES
[edit protocols bgp group CUST2]
set import FILTER_CUST2_ROUTES
```

## 1.54 JUNI-RT-000510 The Juniper BGP router must be configured to reject outbound route advertisements for any prefixes that do not belong to any customers or the local autonomous system (AS). (Manual)

Level: CAT II

Configure the router to filter outbound route advertisements for prefixes that are not
allocated to or belong to any customer or the local autonomous system.
Configure a policy-statement to filter BGP route advertisements that will only include the
local and customer prefixes.

```text
[edit policy-options]
set policy-statement BGP_ADVERTISE_POLICY term INCLUDE_LOCAL from prefix-list OUR_PREFIXES
set policy-statement BGP_ADVERTISE_POLICY term INCLUDE_LOCAL then accept
set policy-statement BGP_ADVERTISE_POLICY term INCLUDE_CUST1 from prefix-list CUST1_PREFIXES
set policy-statement BGP_ADVERTISE_POLICY term INCLUDE_CUST1 then accept
set policy-statement BGP_ADVERTISE_POLICY term INCLUDE_CUST2 from prefix-list CUST2_PREFIXES
set policy-statement BGP_ADVERTISE_POLICY term INCLUDE_CUST2 then accept
set policy-statement BGP_ADVERTISE_POLICY term REJECT_OTHER then reject
```

Note: The prefix lists should have already been configured per the previous
requirements.
Configure an export statement referencing the advertise policy on all external BGP peer
groups as shown in the example below.

```text
[edit protocols bgp group GROUP_AS4]
set export BGP_ADVERTISE_POLICY
[edit protocols bgp group CUST1]
set export BGP_ADVERTISE_POLICY
[edit protocols bgp group CUST2]
set export BGP_ADVERTISE_POLICY
```

## 1.55 JUNI-RT-000520 The Juniper BGP router must be configured to reject outbound route advertisements for any prefixes belonging to the IP core. (Manual)

Level: CAT II

Configure the router to filter outbound route advertisements belonging to the IP core.
Configure a prefix list containing prefixes belonging to the IP core.

```text
[edit policy-options]
set prefix-list CORE_PREFIX x.x.x.x/16
```

Configure a policy-statement to filter BGP route advertisements that will exclude core
prefixes.

```text
[edit policy-options]
set policy-statement BGP_ADVERTISE_POLICY term EXCLUDE_CORE from prefix-list CORE_PREFIX
set policy-statement BGP_ADVERTISE_POLICY term EXCLUDE_CORE then reject
set policy-statement BGP_ADVERTISE_POLICY term INCLUDE_OTHER then accept
```

Configure an export statement referencing the advertise policy on all external BGP peer
groups as shown in the example below.

```text
[edit protocols bgp group GROUP_AS4]
set export BGP_ADVERTISE_POLICY
```

## 1.56 JUNI-RT-000530 The Juniper BGP router must be configured to reject route advertisements from BGP peers that do not list their autonomous system (AS) number as the first AS in the AS_PATH attribute. (Manual)

Level: CAT III

Configure the router to deny updates received from eBGP peers that do not list their AS
number as the first AS in the AS_PATH attribute using the enforce-first-as command as
shown in the example below:

```text
[edit protocols bgp group]
set enforce-first-as
```

## 1.57 JUNI-RT-000535 The Juniper BGP router must be configured to reject route advertisements from CE routers with an originating AS in the AS_PATH attribute that does not belong to that customer. (Manual)

Level: CAT III

Step 1: Configure a policy to filter the AS_PATH as shown in the example below:

```text
[edit policy-options]
set as-path PEER_ASx "^x$"
set policy-statement FILTER_ASx term ALLOW_ASx from as-path PEER_ASx
set policy-statement FILTER_ASx term ALLOW_ASx then accept
set policy-statement FILTER_ASx term ELSE_REJECT then reject
```

Step 2: Apply the import policy as shown in the example below:

```text
[edit protocols bgp group GROUP_ASx]
set import [FILTER_AS4 FILTER_ROUTES]
```

## 1.58 JUNI-RT-000540 The Juniper BGP router must be configured to use the maximum prefixes feature to protect against route table flooding and prefix de-aggregation attacks. (Manual)

Level: CAT II

Configure the router to use the maximum prefixes feature to protect against route table
flooding and prefix de-aggregation attacks as shown in the example below.

```text
[edit protocols bgp group GROUP_AS4]
set family inet unicast prefix-limit maximum nnnnn teardown
```

## 1.59 JUNI-RT-000550 The Juniper BGP router must be configured to limit the prefix size on any inbound route advertisement to /24 or the least significant prefixes issued to the customer. (Manual)

Level: CAT III

Configure the router to limit the prefix size on any route advertisement to /24 or the least
significant prefixes issued to the customer.
Configure a route filter to reject any prefix that is longer than /24.

```text
[edit policy-options]
set policy-statement NO_LONG_PREFIXES from route-filter 0.0.0.0/0 prefix-length-range /25-/32 reject
```

Apply the policy statement to the BGP customer groups.

```text
[edit protocols bgp group CUST1]
set import NO_LONG_PREFIXES
[edit protocols bgp group CUST2]
set import NO_LONG_PREFIXES
```

## 1.60 JUNI-RT-000560 The Juniper BGP router must be configured to use its loopback address as the source address for iBGP peering sessions. (Manual)

Level: CAT III

Configure the router to use its loopback address as the source address for all iBGP
peering.

```text
[edit protocols bgp group IBGP_PEERS]
set local-address 2.2.2.2
```

## 1.61 JUNI-RT-000570 The Juniper MPLS router must be configured to use its loopback address as the source address for LDP peering sessions. (Manual)

Level: CAT III

Configure the router to use their loopback address as the source address for LDP
peering sessions. As noted in the check content, the default behavior is to use its
loopback address. However, if a router ID is configured, ensure it matches the address
of the loopback address as shown in the example below.

```text
[edit routing-options]
set router-id 2.2.2.2
```

## 1.62 JUNI-RT-000580 The Juniper MPLS router must be configured to synchronize IGP and LDP to minimize packet loss when an IGP adjacency is established prior to LDP peers completing label exchange. (Manual)

Level: CAT III

Configure the MPLS router to synchronize IGP and LDP, minimizing packet loss when
an IGP adjacency is established prior to LDP peers completing label exchange.

```text
[edit protocols ospf area 0.0.0.0]
set interface ge-0/0/0.0 ldp-synchronization hold-time 10
[edit protocols isis]
set interface ge-0/0/0.0 ldp-synchronization hold-time 10
```

Note: The hold-time is the amount of time (in seconds) the routing device advertises the
maximum cost metric for a link that is not fully operational. Default is infinity.

## 1.63 JUNI-RT-000590 The Juniper MPLS router with RSVP-TE enabled must be configured to enable refresh reduction features. (Manual)

Level: CAT III

Configure the router to enable all refresh reduction features as shown in the example.

```text
[edit protocols rsvp]
set interface ge-0/0/0.0 aggregate reliable
```

Note: The aggregate reliable commands will enable the following RSVP refresh
reduction features: message bundling, reliable message delivery, and summary refresh.

## 1.64 JUNI-RT-000600 The Juniper MPLS router must be configured to have TTL Propagation disabled. (Manual)

Level: CAT II

Configure the MPLS router to disable TTL propagation.

```text
[edit protocols mpls]
set no-propagate-ttl
```

## 1.65 JUNI-RT-000610 The Juniper PE router must be configured to have each Virtual Routing and Forwarding (VRF) instance bound to the appropriate physical or logical interfaces to maintain traffic separation between all MPLS L3VPNs. (Manual)

Level: CAT I

Configure the PE router to have each VRF bound to the appropriate physical or logical
interfaces to maintain traffic separation between all MPLS L3VPNs as shown in the
example below.

```text
[edit]
set routing-instances L3VPN_CUST1 instance-type vrf
set routing-instances L3VPN_CUST1 description "Between PE1 & PE2"
set routing-instances L3VPN_CUST1 interface ge-0/1/0.0
set routing-instances L3VPN_CUST1 protocols ospf interface area 1 ge-0/1/0.0 set routing-instances L3VPN_CUST1 route-distinguisher 33:33
set routing-instances L3VPN_CUST1 vrf-target target:33:33
set routing-instances L3VPN_CUST1 vrf-table-label
```

## 1.66 JUNI-RT-000620 The Juniper PE router must be configured to have each Virtual Routing and Forwarding (VRF) instance with the appropriate Route Target (RT). (Manual)

Level: CAT I

Configure the router to have each VRF instance defined with the correct RT.

```text
[edit]
set routing-instances L3VPN_CUST1 vrf-target target:33:33
```

## 1.67 JUNI-RT-000630 The Juniper PE router must be configured to have each VRF with the appropriate Route Distinguisher (RD). (Manual)

Level: CAT II

Configure the correct RD for each VRF.

```text
[edit]
set routing-instances L3VPN_CUST1 route-distinguisher 33:33
```

## 1.68 JUNI-RT-000640 The Juniper PE router providing MPLS Layer 2 Virtual Private Network (L2VPN) services must be configured to authenticate targeted Label Distribution Protocol (LDP) sessions used to exchange virtual circuit (VC) information using a FIPS-approved message authentication code algorithm. (Manual)

Level: CAT II

Implement authentication for all targeted LDP sessions using a FIPS-approved
message authentication code algorithm.

```text
[edit security authentication-key-chains]
set key-chain LDP_KEY key 1 start-time 2018-05-01.12:00 secret xxxxxxxxxxxxx set key-chain LDP_KEY key 2 start-time 2018-09-01.12:00 secret xxxxxxxxxxxxx set key-chain LDP_KEY key 3 start-time 2019-01-01.12:00 secret xxxxxxxxxxxxx [edit protocols ldp]
set session 8.8.8.8 authentication-algorithm hmac-sha-1-96 authentication-key-chain LDP_KEY
```

## 1.69 JUNI-RT-000650 The Juniper PE router providing MPLS Virtual Private Wire Service (VPWS) must be configured to have the appropriate virtual circuit identification (VC ID) for each attachment circuit. (Manual)

Level: CAT I

Assign globally unique VC IDs for each virtual circuit and configure the attachment
circuits with the appropriate VC ID. Configure the same VC ID on both ends of the VC.
[edit protocols l2circuit]
set neighbor 8.8.8.8 interface em0 virtual-circuit-id 13

## 1.70 JUNI-RT-000660 The Juniper PE router providing Virtual Private LAN Services (VPLS) must be configured to have all attachment circuits defined to the routing instance with the globally unique VPLS ID assigned for each customer VLAN. (Manual)

Level: CAT I

Assign globally unique VPLS ID to each VPLS routing instance as shown in the
example.

```text
[edit routing-instances VPLS_CUST2 protocols vpls]
set vpls-id 102 neighbor 8.8.8.8
```

## 1.71 JUNI-RT-000680 The Juniper PE router providing Virtual Private LAN Services (VPLS) must be configured to have traffic storm control thresholds on CE-facing interfaces. (Manual)

Level: CAT II

Configure storm control for each VPLS bridge domain. Base the rate limiting on
expected traffic rates plus some additional capacity.
Configure a policer to rate limit traffic to provide storm control for all VPLS
implementations as shown in the example.

```text
[edit firewall]
set policer STORM_POLICER if-exceeding bandwidth-limit 10m burst-size-limit 5m
set policer STORM_POLICER then discard
```

Configure the filter to specify traffic types to rate limit broadcast, multicast, and unknown
unicast storms as shown in the example.

```text
[edit firewall family vpls filter VPLS_FLOOD_FILTER]
set term BROADCAST_TRAFFIC from traffic-type broadcast
set term BROADCAST_TRAFFIC then policer STORM_POLICER accept
set term MULTICAST_TRAFFIC from traffic-type multicast
set term MULTICAST_TRAFFIC then policer STORM_POLICER accept
set term UNKNOWN_UNICAST_TRAFFIC from traffic-type unknown-unicast
set term UNKNOWN_UNICAST_TRAFFIC then policer STORM_POLICER accept
```

Apply the storm control filter to all VPLS routing instances as shown in the example.

```text
[edit routing-instances VPLS_CUST2]
set forwarding-options family vpls flood input VPLS_FLOOD_FILTER
```

## 1.72 JUNI-RT-000690 The Juniper PE router must be configured to implement Protocol Independent Multicast (PIM) snooping for each Virtual Private LAN Services (VPLS) bridge domain. (Manual)

Level: CAT III

Configure PIM snooping for each VPLS bridge domain as shown in the example below.

```text
[edit routing-instances VPLS_CUST2]
set routing-instances VPLS_CUST2 protocols pim-snooping
```

## 1.73 JUNI-RT-000700 The Juniper PE router must be configured to limit the number of MAC addresses it can learn for each Virtual Private LAN Services (VPLS) bridge domain. (Manual)

Level: CAT II

Configure a MAC address learning limit for each VPLS bridge domain.

```text
[edit routing-instances VPLS_CUST2 protocols vpls]
set mac-table-size nnnn
```

## 1.74 JUNI-RT-000710 The Juniper PE router must be configured to block any traffic that is destined to IP core infrastructure. (Manual)

Level: CAT I

Configure protection for the IP core to be implemented at the edges by blocking any
traffic with a destination address assigned to the IP core infrastructure.
Configure an ingress filter to discard and log packets destined to the IP core address
space.

```text
[edit firewall family inet]
set filter INGRESS_FILTER term BLOCK_TO_CORE from destination-address x.x.x.x/8
set filter INGRESS_FILTER term BLOCK_TO_CORE then log discard
set filter INGRESS_FILTER term ALLOW_TRANSIT_TRAFFIC then accept
```

Apply the filter inbound to all CE-facing interfaces.

```text
[edit interfaces ge-0/1/0 unit 0]
set family inet filter input INGRESS_FILTER
```

## 1.75 JUNI-RT-000720 The Juniper PE router must be configured with Unicast Reverse Path Forwarding (uRPF) loose mode enabled on all CE-facing interfaces. (Manual)

Level: CAT II

Configure uRPF loose mode on all CE-facing interfaces as shown in the example.

```text
[edit interfaces ge-0/1/0 unit 0 family inet]
set rpf-check mode loose
```

## 1.76 JUNI-RT-000730 The Juniper PE router must be configured to ignore or block all packets with any IP options. (Manual)

Level: CAT II

Configure the router to drop all packets with IP options.

```text
[edit firewall family inet filter INGRESS_FILTER]
set term BLOCK_IP_OPTIONS from ip-options any
set term BLOCK_IP_OPTIONS then discard
insert term BLOCK_IP_OPTIONS before term ALLOW_TRANSIT_TRAFFIC
```

## 1.77 JUNI-RT-000740 The Juniper PE router must be configured to enforce a Quality-of-Service (QoS) policy in accordance with the QoS GIG Technical Profile. (Manual)

Level: CAT III

Configure all interfaces to use a configured or the default BA classifier as shown in the
example below:

```text
[edit class-of-service interfaces]
set ge-0/0/1 unit 0 classifiers dscp default
set ge-0/1/0 unit 0 classifiers dscp default
set ge-1/0/1 unit 0 classifiers dscp default
set ge-1/1/0 unit 0 classifiers dscp default
```

Note: The GTP QOS document (GTP-0009) can be downloaded via the following link:
https://intellipedia.intelink.gov/wiki/Portal:GIG_Technical_Guidance/GTG_GTPs/GTP_D
evelopment_List

## 1.78 JUNI-RT-000750 The Juniper P router must be configured to enforce a Quality-of-Service (QoS) policy in accordance with the QoS GIG Technical Profile. (Manual)

Level: CAT III

Configure all P router interfaces and PE core-facing interfaces to use a configured or
the default BA classifier as shown in the example below.

```text
[edit class-of-service interfaces]
set ge-0/0/1 unit 0 classifiers dscp default
set ge-0/1/0 unit 0 classifiers dscp default
set ge-1/0/1 unit 0 classifiers dscp default
set ge-1/1/0 unit 0 classifiers dscp default
```

Note: The GTP QOS document (GTP-0009) can be downloaded via the following link:
https://intellipedia.intelink.gov/wiki/Portal:GIG_Technical_Guidance/GTG_GTPs/GTP_D
evelopment_List

## 1.79 JUNI-RT-000770 The Juniper PE router must be configured to enforce a Quality-of-Service (QoS) policy to limit the effects of packet flooding denial-of-service (DoS) attacks. (Manual)

Level: CAT II

Configure a forwarding class has been configured for the Scavenger class as shown in
the example below.

```text
[edit class-of-service forwarding-classes]
set class CS1 queue-num 7 priority low
```

The Scavenger class is marked at the access layer with DSCP CS1. Hence, the router
must maintain the marking and assign the packet to the configured forwarding class
CS1.
PE Router only – Configure a Multifield (MF) classifier to provision for the Scavenger
class as shown in the example below.

```text
[edit firewall family inet filter CLASSIFY_TRAFFIC]
set term SCAVENGER from dscp cs1
set term SCAVENGER then forwarding-class CS1 accept
insert term SCAVENGER before term ACCEPT_OTHER
```

PE and P Router – Configure a Behavior aggregate (BA) classifier to match on the
packets marked with DSCP CS1.

```text
[edit class-of-service classifiers]
set dscp CLASSIFIER import default forwarding-class CS1 loss-priority high code-points 001000
```

P router only – Apply the BA classifier to all interfaces.

```text
[edit class-of-service interfaces]
set ge-0/0/1 unit 0 classifiers dscp CLASSIFIER
set ge-0/1/1 unit 0 classifiers dscp CLASSIFIER
```

Remaining steps are only applicable to the PE router.
Configure a scheduler for the Scavenger class.

```text
[edit class-of-service schedulers]
set SCAVENGER_SCHED transmit-rate percent 5
set SCAVENGER_SCHED buffer-size percent 5
set SCAVENGER_SCHED priority low
set BEST_EFFORT_SCHED transmit-rate percent 55
```

Add the Scavenger scheduler to the scheduler map.

```text
[edit class-of-service scheduler-maps QOS_SCHED_MAP]
set forwarding-class CS1 scheduler SCAVENGER_SCHED
```

Apply the scheduler map to all core-facing interfaces.

```text
[edit class-of-service interfaces]
set ge-2/1/1 scheduler-map QOS_SCHED_MAP
set ge-1/0/1 scheduler-map QOS_SCHED_MAP
```

Note: The above step should already have been completed.
Configure rewrite rules to ensure egress Scavenger packets will continue to be marked
with DSCP CS1.

```text
[edit class-of-service rewrite-rules]
set dscp REWRITE_DSCP import default forwarding-class CS1 loss-priority high code-point 001000
```

Apply the configured rewrite rules to all core-facing interfaces.

```text
[edit class-of-service interfaces]
set ge-2/1/1 unit 0 rewrite-rules dscp REWRITE_DSCP
set ge-1/0/1 unit 0 rewrite-rules dscp REWRITE_DSCP
```

## 1.80 JUNI-RT-000780 The Juniper multicast router must be configured to disable Protocol Independent Multicast (PIM) on all interfaces that are not required to support multicast routing. (Manual)

Level: CAT II

Document all enabled interfaces for PIM in the network's multicast topology diagram.
Disable support for PIM on interfaces that are not required to support it.

```text
[edit protocols pim]
delete interface ge-2/1/1.0
```

## 1.81 JUNI-RT-000790 The Juniper multicast router must be configured to bind a Protocol Independent Multicast (PIM) neighbor filter to interfaces that have PIM enabled. (Manual)

Level: CAT II

This requirement is not applicable for the DoDIN Backbone.
Configure neighbor filters to only accept PIM control plane traffic from documented PIM
neighbors. Bind neighbor filters to all PIM enabled interfaces.
Configure prefix list for each neighbor.

```text
[edit policy-options]
set prefix-list PIM_NBR1 x.x.x.x/32
set prefix-list PIM_NBR2 x.x.x.x/32
set prefix-list PIM_NBR3 x.x.x.x/32
```

Configure policy statements for each PIM neighbor.

```text
[edit policy-options]
set policy-statement PIM_NBR1_POLICY from prefix-list PIM_NBR1
set policy-statement PIM_NBR1_POLICY then accept
set policy-statement PIM_NBR2_POLICY from prefix-list PIM_NBR1
set policy-statement PIM_NBR2_POLICY then accept
set policy-statement PIM_NBR3_POLICY from prefix-list PIM_NBR1
set policy-statement PIM_NBR3_POLICY then accept
```

Apply the neighbor policy to all interfaces enabled for PIM.

```text
[edit protocols pim]
set interface ge-1/0/1.0 neighbor-policy PIM_NBR1_POLICY
set interface ge-1/1/1.0 neighbor-policy PIM_NBR1_POLICY
set interface ge-2/1/0.0 neighbor-policy PIM_NBR1_POLICY
```

## 1.82 JUNI-RT-000800 The Juniper multicast edge router must be configured to establish boundaries for administratively scoped multicast traffic. (Manual)

Level: CAT III

Configure the router to block admin-scoped multicast traffic at the multicast domain
edge as shown in the example below:

```text
[edit routing-options]
set multicast scope ADMINL_SCOPE interface ge-1/0/1.0 prefix 239.0.0.0/8
set multicast scope ADMINL_SCOPE interface ge-1/1/1.0 prefix 239.0.0.0/8
```

## 1.83 JUNI-RT-000810 The Juniper multicast Rendezvous Point (RP) router must be configured to limit the multicast forwarding cache so that its resources are not saturated by managing an overwhelming number of Protocol Independent Multicast (PIM) and Multicast Source Discovery Protocol (MSDP) source-active entries. (Manual)

Level: CAT III

Configure the router to limit the multicast forwarding cache for source-active entries.

```text
[edit routing-options multicast]
set forwarding-cache threshold suppress 5000 reuse 4000
```

## 1.84 JUNI-RT-000820 The Juniper multicast Rendezvous Point (RP) router must be configured to filter Protocol Independent Multicast (PIM) Register messages received from the Designated Router (DR) for any undesirable multicast groups and sources. (Manual)

Level: CAT III

Configure the router to filter PIM register messages received from a multicast DR for
any undesirable multicast groups and sources.

```text
[edit policy-options policy-statement MULTICAST_REGISTER_POLICY]
set term BAD_SOURCES from source-address-filter x.x.x.x/32 exact
set term BAD_SOURCES from source-address-filter x.x.x.x/24 orlonger
set term BAD_GROUPS from route-filter 224.1.1.0/24 orlonger
set term BAD_GROUPS from route-filter 225.1.2.3/32 exact
set term BAD_GROUPS from route-filter 239.0.0.0/8 orlonger
set term BAD_GROUPS then reject
set term ALLOW_OTHER then accept
[edit protocols pim rp]
set rp-register-policy MULTICAST_REGISTER_POLICY
```

## 1.85 JUNI-RT-000830 The Juniper multicast Rendezvous Point (RP) router must be configured to filter Protocol Independent Multicast (PIM) Join messages received from the Designated Juniper router (DR) for any undesirable multicast groups. (Manual)

Level: CAT III

RP routers that are peering with customer PIM-SM routers must implement a PIM
import policy to block join messages for any undesirable multicast groups.
Step 1: Configure a multicast join policy to filter bad groups and sources as shown in
the example below:

```text
[edit policy-options policy-statement MULTICAST_JOIN_POLICY]
set term BAD_GROUPS from route-filter 224.1.1.0/24 orlonger
set term BAD_GROUPS from route-filter 225.1.2.3/32 exact
…
…
…
set term BAD_GROUPS then reject
set term ALLOW_OTHER then accept
```

Step 2: Configure PIM to enable the join policy as shown in the example below:

```text
[edit protocols pim]
set import MULTICAST_JOIN_POLICY
```

## 1.86 JUNI-RT-000840 The Juniper multicast Rendezvous Point (RP) must be configured to rate limit the number of Protocol Independent Multicast (PIM) Register messages. (Manual)

Level: CAT II

Configure the RP to rate limit the number of multicast register messages it will allow for
each (S, G) entry.

```text
[edit protocols pim rp]
set register-limit maximum nnnnn
```

## 1.87 JUNI-RT-000850 The Juniper multicast Designated Router (DR) must be configured to filter the Internet Group Management Protocol (IGMP) and Multicast Listener Discovery (MLD) Report messages to allow hosts to join only multicast groups that have been approved by the organization. (Manual)

Level: CAT III

Configure the DR to filter the IGMP and MLD report messages to allow hosts to join only
those multicast groups that have been approved.
Configure a multicast join policy to filter groups that have not been approved as shown
in the example below.

```text
[edit policy-options policy-statement MULTICAST_JOIN_POLICY]
set term BAD_GROUPS from route-filter 224.1.1.0/24 orlonger
set term BAD_GROUPS from route-filter 225.1.2.3/32 exact
set term BAD_GROUPS from route-filter 239.0.0.0/8 orlonger
set term BAD_GROUPS then reject
set term ALLOW_APPROVED then accept
```

Apply the policy to all interfaces enabled for IGMP.

```text
[edit protocols igmp]
set interface ge-1/0/1.0 group-policy MULTICAST_JOIN_POLICY
```

## 1.88 JUNI-RT-000860 The Juniper multicast Designated Router (DR) must be configured to filter the Internet Group Management Protocol (IGMP) and Multicast Listener Discovery (MLD) Report messages to allow hosts to join a multicast group only from sources that have been approved by the organization. (Manual)

Level: CAT II

Configure the DR to filter the IGMP and MLD report messages to allow hosts to join only
those multicast groups from sources that have been approved.
Configure a multicast join policy to filter unauthorized multicast sources.

```text
[edit policy-options policy-statement MULTICAST_JOIN_POLICY]
set term BAD_SOURCES from source-address-filter x.x.x.x/32 exact
set term BAD_SOURCES from source-address-filter x.x.x.x/24 orlonger
set term BAD_SOURCES then reject
set term ALLOW_APPROVED then accept
```

Apply the policy to all interfaces enabled for IGMP.

```text
[edit protocols igmp]
set interface ge-1/0/1.0 group-policy MULTICAST_JOIN_POLICY
```

## 1.89 JUNI-RT-000870 The Juniper multicast Designated Router (DR) must be configured to limit the number of mroute states resulting from Internet Group Management Protocol (IGMP) and Multicast Listener Discovery (MLD) Host Membership Reports. (Manual)

Level: CAT II

Configure the DR on a global or interface basis to limit the number of mroute states
resulting from IGMP or MLD membership reports.

```text
[edit protocols igmp]
set interface ge-1/0/1.0  group-limit nnn
```

## 1.90 JUNI-RT-000880 The Juniper multicast Designated Router (DR) must be configured to set the shortest-path tree (SPT) threshold to infinity to minimalize source-group (S, G) state within the multicast topology where Any Source Multicast (ASM) is deployed. (Manual)

Level: CAT II

Configure the multicast router to increase the SPT threshold or set it to infinity to
minimalize (S, G) state within the multicast topology where ASM is deployed.
Configure a policy statement to set SPT threshold to infinity for all multicast groups or
only specific groups and sources.

```text
[edit policy-options]
set policy-statement SPT_INFINITY term ALL_GROUPS from route-filter 234.0.0.0/8 orlonger
set policy-statement SPT_INFINITY term ALL_GROUPS then accept
```

Apply the SPT infinity policy.

```text
[edit protocols pim]
set spt-threshold infinity SPT_INFINITY
```

## 1.91 JUNI-RT-000890 The Juniper Multicast Source Discovery Protocol (MSDP) router must be configured to only accept MSDP packets from known MSDP peers. (Manual)

Level: CAT II

Configure the receive path filter to only accept MSDP packets from known MSDP peers
as shown in the following example:

```text
[edit firewall family inet filter PROTECT_RE]
set term MSDP_PEERS from protocol tcp port msdp
set term MSDP_PEERS from source-address 0.0.0.0/0
set term MSDP_PEERS from source-address 1.1.1.1/32 except
set term MSDP_PEERS from source-address 5.5.5.5/32 except
set term MSDP_PEERS then discard
set term ALLOW_OTHER then accept
```

Apply the filter to the loopback interface.

```text
[edit interfaces lo0 unit 0 family inet]
set filter input PROTECT_RE
```

## 1.92 JUNI-RT-000900 The Juniper Multicast Source Discovery Protocol (MSDP) router must be configured to authenticate all received MSDP packets. (Manual)

Level: CAT II

Configure the router to authenticate MSDP messages as shown in the following
example:

```text
[edit protocols msdp group AS25 peer 5.5.5.5]
set authentication-key xxxxxxxx
```

## 1.93 JUNI-RT-000910 The Juniper Multicast Source Discovery Protocol (MSDP) router must be configured to filter received source-active multicast advertisements for any undesirable multicast groups and sources. (Manual)

Level: CAT III

Configure the MSDP to implement an import policy to block multicast advertisements for
undesirable multicast groups and sources.
Configure the source-active filter to reject undesirable multicast groups and sources as
shown in the example below.

```text
[edit policy-options]
set policy-statement SA_IMPORT term BAD_GROUPS from route-filter 224.0.1.2/32 exact
set policy-statement SA_IMPORT term BAD_GROUPS from route-filter 224.77.0.0/16 orlonger
set policy-statement SA_IMPORT term BAD_GROUPS then reject
set policy-statement SA_IMPORT term BAD_SOURCES from source-address-filter x.x.x.x/8 orlonger
set policy-statement SA_IMPORT term BAD_SOURCES from source-address-filter x.x.x.x/16 orlonger
set policy-statement SA_IMPORT term BAD_SOURCES then reject
set policy-statement SA_IMPORT term ACCEPT_OTHERS then accept
```

Configure the source-active filter to be an import filter.

```text
[edit protocols msdp]
set import SA_IMPORT
```

## 1.94 JUNI-RT-000920 The Juniper Multicast Source Discovery Protocol (MSDP) router must be configured to filter source-active multicast advertisements to external MSDP peers to avoid global visibility of local-only multicast sources and groups. (Manual)

Level: CAT III

Configure the router with an export policy avoid global visibility of local multicast (S, G)
states. The example below will avoid exporting multicast active sources belonging to the
private network.

```text
[edit policy-options]
set policy-statement SA_EXPORT term INTERNAL_GROUP from route-filter 239.0.0.0/8 orlonger
set policy-statement SA_EXPORT term INTERNAL_GROUP then reject
set policy-statement SA_EXPORT term INTERNAL_ADDR from source-address-filter 10.0.0.0/8 orlonger
set policy-statement SA_EXPORT term INTERNAL_ADDR then reject
set policy-statement SA_EXPORT term ACCEPT_OTHERS then accept
[edit protocols msdp]
set export SA_EXPORT
```

## 1.95 JUNI-RT-000930 The Juniper Multicast Source Discovery Protocol (MSDP) router must be configured to limit the amount of source-active messages it accepts on per-peer basis. (Manual)

Level: CAT III

Configure the router to limit the amount of source-active messages it accepts from each
peer.

```text
[edit protocols msdp group AS25 peer x.x.x.x]
set active-source-limit maximum nnn
```

## 1.96 JUNI-RT-000940 The Juniper Multicast Source Discovery Protocol (MSDP) router must be configured to use its loopback address as the source address when originating MSDP traffic. (Manual)

Level: CAT III

Configure the router to use its loopback address is used as the source address when
sending MSDP packets.

```text
[edit protocols msdp]
set group AS_5 peer 5.5.5.5 local-address 2.2.2.2
```
