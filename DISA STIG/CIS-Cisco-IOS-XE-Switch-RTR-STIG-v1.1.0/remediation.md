# Remediation steps - CIS Cisco IOS XE Switch RTR STIG Benchmark v1.1.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 CISC-RT-000010 The Cisco switch must be configured to enforce approved authorizations for controlling the flow of information within the network based on organization-defined information flow control policies. (Manual)

Level: CAT II

Configure ACLs to allow or deny traffic for specific source and destination addresses as
well as ports and protocols between various subnets as required. The commands used
below were used to create the configuration as shown in the check content.

```text
SW1(config)#ip access-list extended FILTER_SERVER_TRAFFIC
SW1(config-ext-nacl)#permit tcp any 10.1.12.0 0.0.0.255 eq 515 631 9100
SW1(config-ext-nacl)#permit tcp any 10.1.13.0 0.0.0.255 eq 1433 1434 4022
SW1(config-ext-nacl)#permit icmp any any
SW1(config-ext-nacl)#permit ospf any any
SW1(config-ext-nacl)#deny ip any any
SW1(config-ext-nacl)#exit
SW1(config)#interface g0/1
SW1(config-if)#ip access-group FILTER_SERVER_TRAFFIC in
SW1(config-if)#end
```

Alternate: Inter-VLAN routing

```text
SW1(config)#ip access-list extended FILTER_PRINTER_VLAN
SW1(config-ext-nacl)#permit tcp any any eq lpd 631 9100
SW1(config-ext-nacl)#permit icmp any any
SW1(config-ext-nacl)#deny ip any any
SW1(config-ext-nacl)#exit
SW1(config)#ip access-list extended FILTER_SQL_VLAN
SW1(config-ext-nacl)#permit tcp any any eq 1433 1434 4022
SW1(config-ext-nacl)#permit icmp any any
SW1(config-ext-nacl)#deny ip any any
SW1(config-ext-nacl)#exit
SW1(config)#interface vlan 12
SW1(config-if)#ip access-group FILTER_PRINTER_VLAN out
SW1(config-if)#exit
SW1(config)#interface vlan 13
SW1(config-if)#ip access-group FILTER_SQL_VLAN out
SW1(config-if)#end
```

## 1.2 CISC-RT-000050 The Cisco switch must be configured to enable routing protocol authentication using FIPS 198-1 algorithms with keys not exceeding 180 days of lifetime. (Manual)

Level: CAT II

Configure routing protocol authentication to use a NIST-validated FIPS 198-1 message
authentication code algorithm with keys not exceeding 180 days of lifetime as shown in
the examples.
BGP Example:
Step 1: Configure a keychain using a FIPS 198-1 algorithm with a key duration not
exceeding 180 days.

```text
key chain <KEY-CHAIN-NAME> tcp
key <KEY-ID>
send-id <ID>
recv-id <ID>
cryptographic-algorithm hmac-sha256
key-string <KEY>
accept-lifetime 00:00:00 Jan 1 2022 duration 180
send-lifetime 00:00:00 Jan 1 2022 duration 180
!
```

Step 2: Configure BGP autonomous system to use the keychain for authentication.

```text
router bgp <ASN>
no synchronization
bgp log-neighbor-changes
neighbor x.x.x.x remote-as <ASN>
neighbor x.x.x.x ao <KEY-CHAIN-NAME>
```

OSPF Example:
Step 1: Configure a keychain using a FIPS 198-1 algorithm with a key duration not
exceeding 180 days.

```text
key chain OSPF_KEY_CHAIN
key 1
key-string xxxxxxx
send-lifetime 00:00:00 Jan 1 2018 23:59:59 Mar 31 2018
accept-lifetime 00:00:00 Jan 1 2018 01:05:00 Apr 1 2018
cryptographic-algorithm hmac-sha-256
key 2
key-string yyyyyyy
send-lifetime 00:00:00 Apr 1 2018 23:59:59 Jun 30 2018
accept-lifetime 23:55:00 Mar 31 2018 01:05:00 Jul 1 2018
cryptographic-algorithm hmac-sha-256
```

Step 2: Configure OSPF to use the keychain for authentication.

```text
interface GigabitEthernet0/1
ip address x.x.x.x 255.255.255.0
ip ospf authentication key-chain OSPF_KEY_CHAIN
```

## 1.3 CISC-RT-000060 The Cisco switch must be configured to have all inactive layer 3 interfaces disabled. (Manual)

Level: CAT III

Disable all inactive interfaces as shown below:

```text
SW1(config)#interface GigabitEthernet3
SW1(config-if)#shutdown
SW1(config)#interface GigabitEthernet4
SW1(config-if)#shutdown
```

## 1.4 CISC-RT-000090 The Cisco switch must not be configured to have any zero-touch deployment feature enabled when connected to an operational network. (Manual)

Level: CAT II

Disable configuration auto-loading if enabled using the following commands:

```text
SW1(config)#no boot network
SW1(config)#no service config
```

Disable CNS zero-touch deployment if enabled as shown in the example below:

```text
SW2(config)#no cns config initial
SW2(config)#no cns exec
SW2(config)#no cns image
SW2(config)#no cns trusted-server config x.x.x.x
SW2(config)#no cns trusted-server image x.x.x.x
```

## 1.5 CISC-RT-000120 The Cisco switch must be configured to protect against or limit the effects of denial-of-service (DoS) attacks by employing control plane protection. (Manual)

Level: CAT I

Configure the Cisco switch to protect against known types of DoS attacks on the route
processor.
Step 1: Configure the default policer rates for all control plane CPU queues and save
the configuration.

```text
Device> enable
Device# configure terminal
Device(config)# cpp system-default
Defaulting CPP : Policer rate for all classes will be set to their defaults
Device(config)# end
Device# copy running-configuration startup-configuration
```

Step 2: View the policy map and verify the correct policer rates are set according to
organization-defined standards.

```text
show policy-map control-plane
```

Step 3: Change any policer rates to match the organization-defined standards.
Note: Starting from Cisco IOS XE Fuji 16.8.1a, the creation of user-defined class-maps
is not supported. A user can only enable/disable a CPU queue or change the policer
rate of a CPU queue.

## 1.6 CISC-RT-000150 The Cisco switch must be configured to have Gratuitous ARP disabled on all external interfaces. (Manual)

Level: CAT II

Disable gratuitous ARP as shown in the example below:

```text
SW1(config)#no ip gratuitous-arps
```

## 1.7 CISC-RT-000170 The Cisco switch must be configured to have Internet Control Message Protocol (ICMP) unreachable messages disabled on all external interfaces. (Manual)

Level: CAT II

Step 1: Disable ip unreachables on all external interfaces.

```text
SW1(config)#int g0/1
SW1(config-if)#no ip unreachables
```

Step 2: Disable ip unreachables on the Null0 interface if it is used to backhole packets.

```text
SW1(config-if)#int null 0
SW1(config-if)#no ip unreachables
```

Alternative – DODIN Backbone:
Configure the PE switch to rate limit ICMP unreachable messages as shown in the
example below:

```text
SW1(config)#ip icmp rate-limit unreachable df 100
SW1(config)#ip icmp rate-limit unreachable 100000
SW1(config)#end
```

Alternative – Non DODIN Backbone.
An alternative for non-backbone networks (i.e. enclave, base, camp, etc.) is to filter
messages generated by the switch and silently drop ICMP Administratively Prohibited
and Host Unreachable messages using the following configuration steps:
Step 1: Configure ACL to include ICMP Type 3 Code 1 (Host Unreachable) and Code
13 (Administratively Prohibited) as shown in the example below:

```text
SW1(config)#ip access-list ext ICMP_T3C1C13
SW1(config-ext-nacl)#permit icmp any any host-unreachable
SW1(config-ext-nacl)#permit icmp any any administratively-prohibited
SW1(config-ext-nacl)#exit
```

Step 2: Create a route map to forward these ICMP messages to the Null0 interface.

```text
SW1(config)#route-map LOCAL_POLICY
SW1(config-route-map)#match ip address ICMP_T3C1C13
SW1(config-route-map)#set interface Null0
SW1(config-route-map)#exit
```

Step 3: Configure no ip unreachables on the Null0 interface.

```text
SW1(config)#int null 0
SW1(config-if)#no ip unreachables
SW1(config-if)#exit
```

Step 4: Apply the policy to filter messages generated by the switch.

```text
SW1(config)#ip local policy route-map LOCAL_POLICY
SW1(config)#end
```

## 1.8 CISC-RT-000160 The Cisco switch must be configured to have IP directed broadcast disabled on all interfaces. (Manual)

Level: CAT III

Disable IP directed broadcast on all interfaces as shown in the example below:

```text
SW1(config)#int g0/1
SW1(config-if)#no ip directed-broadcast
SW1(config)#int vlan11
SW1(config-if)#no ip directed-broadcast
```

## 1.9 CISC-RT-000180 The Cisco switch must be configured to have Internet Control Message Protocol (ICMP) mask reply messages disabled on all external interfaces. (Manual)

Level: CAT II

Disable ip mask-reply on all external interfaces as shown below:

```text
SW1(config)#int g0/1
SW1(config-if)#no ip mask-reply
```

## 1.10 CISC-RT-000190 The Cisco switch must be configured to have Internet Control Message Protocol (ICMP) redirect messages disabled on all external interfaces. (Manual)

Level: CAT II

Disable ICMP redirects on all external interfaces as shown in the example below:

```text
SW1(config)#int g0/1
SW1(config-if)#no ip redirects
```

## 1.11 CISC-RT-000200 The Cisco switch must be configured to log all packets that have been dropped at interfaces via an ACL. (Manual)

Level: CAT III

Configure ACLs to log packets that are dropped as shown in the example below:

```text
SW1(config)#ip access-list extended INGRESS_FILTER
…
…
…
SW1(config-ext-nacl)#deny ip any any log
```

## 1.12 CISC-RT-000210 The Cisco switch must be configured to produce audit records containing information to establish where the events occurred. (Manual)

Level: CAT II

Configure the switch to log events containing information to establish where the events
occurred as shown in the example below:

```text
SW1(config)#ip access-list extended INGRESS_FILTER
…
…
…
SW1(config-ext-nacl)#deny ip any any log-input
```

## 1.13 CISC-RT-000220 The Cisco switch must be configured to produce audit records containing information to establish the source of the events. (Manual)

Level: CAT II

Configure the switch to log events containing information to establish where the events
occurred as shown in the example below:

```text
SW1(config)#ip access-list extended INGRESS_FILTER
…
…
…
SW1(config-ext-nacl)#deny ip any any log-input
```

## 1.14 CISC-RT-000230 The Cisco switch must be configured to disable the auxiliary port unless it is connected to a secured modem providing encryption and authentication. (Automated)

Level: CAT III

Disable the auxiliary port.

```text
SW2(config)#line aux 0
SW2(config-line)#no exec
SW2(config-line)#transport input none
```

## 1.15 CISC-RT-000235 The Cisco switch must be configured to have Cisco Express Forwarding enabled. (Manual)

Level: CAT II

Enable CEF

```text
IPv4 Example: ip cef
IPv6 Example: ipv6 cef
```

## 1.16 CISC-RT-000236 The Cisco switch must be configured to advertise a hop limit of at least 32 in Switch Advertisement messages for IPv6 stateless auto-configuration deployments. (Automated)

Level: CAT III

Configure the switch to advertise a hop limit of at least 32 in Router Advertisement
messages as shown in the example.

```text
SW1(config)#ipv6 hop-limit 128
```

## 1.17 CISC-RT-000237 The Cisco switch must not be configured to use IPv6 Site Local Unicast addresses. (Manual)

Level: CAT II

Configure the switch using only authorized IPv6 addresses.

## 1.18 CISC-RT-000240 The Cisco perimeter switch must be configured to deny network traffic by default and allow network traffic by exception. (Manual)

Level: CAT I

Step 1: Configure an inbound ACL to deny all other traffic by default as shown in the
example below:

```text
SW1(config)#ip access-list extended EXTERNAL_ACL
SW1(config-ext-nacl)#permit tcp any any established
SW1(config-ext-nacl)#permit tcp host x.11.1.1 eq bgp host x.11.1.2
SW1(config-ext-nacl)#permit tcp host x.11.1.1 host x.11.1.2 eq bgp
SW1(config-ext-nacl)#permit icmp host x.11.1.1 host x.11.1.2 echo
SW1(config-ext-nacl)#permit icmp host x.11.1.1 host x.11.1.2 echo-reply
…
…
…
SW1(config-ext-nacl)#deny ip any any log-input
```

Step 2: Apply the ingress filter to all external interfaces.

```text
SW1(config)#int g0/2
SW1(config-if)#ip access-group EXTERNAL_ACL in
```

## 1.19 CISC-RT-000250 The Cisco perimeter switch must be configured to enforce approved authorizations for controlling the flow of information between interconnected networks in accordance with applicable policy. (Manual)

Level: CAT II

Step 1: Configure an ACL to allow or deny traffic as shown in the example below:

```text
SW1(config)#ip access-list extended FILTER_PERIMETER
SW1(config-ext-nacl)#permit tcp any any established
SW1(config-ext-nacl)#permit tcp host x.12.1.9 host x.12.1.10 eq bgp
SW1(config-ext-nacl)#permit tcp host x.12.1.9 eq bgp host x.12.1.10
SW1(config-ext-nacl)#permit icmp host x.12.1.9 host x.12.1.10 echo
SW1(config-ext-nacl)#permit icmp host x.12.1.9 host x.12.1.10 echo-reply
SW1(config-ext-nacl)#permit tcp any host x.12.1.22 eq www
SW1(config-ext-nacl)#deny ip any any log-input
SW1(config-ext-nacl)#exit
```

Step 2: Apply the ACL inbound on all external interfaces.

```text
R2(config)#int g0/0
SW1(config-if)#ip access-group FILTER_PERIMETER in
```

## 1.20 CISC-RT-000260 The Cisco perimeter switch must be configured to only allow incoming communications from authorized sources to be routed to authorized destinations. (Manual)

Level: CAT II

Configure the switch to allow only incoming communications from authorized sources to
be routed to authorized destinations.

```text
SW1(config)#ip access-list extended FILTER_PERIMETER
SW1(config-ext-nacl)#permit tcp any any established
…
…
…
SW1(config-ext-nacl)#permit udp host x.12.1.9 host x.12.1.21 eq ntp
SW1(config-ext-nacl)#deny ip any any log-input
SW1(config-ext-nacl)#end
```

## 1.21 CISC-RT-000270 The Cisco perimeter switch must be configured to block inbound packets with source Bogon IP address prefixes. (Manual)

Level: CAT II

Configure the perimeter to block inbound packets with Bogon source addresses.
Step 1: Configure an ACL containing the current Bogon prefixes as shown below:

```text
SW1(config)#ip access-list extended FILTER_PERIMETER
SW1(config-ext-nacl)#deny ip 0.0.0.0 0.255.255.255 any log-input
SW1(config-ext-nacl)#deny ip 10.0.0.0 0.255.255.255 any log-input
SW1(config-ext-nacl)#deny ip 100.64.0.0 0.63.255.255 any log-input
SW1(config-ext-nacl)#deny ip 127.0.0.0 0.255.255.255 any log-input
SW1(config-ext-nacl)#deny ip 169.254.0.0 0.0.255.255 any log-input
SW1(config-ext-nacl)#deny ip 172.16.0.0 0.15.255.255 any log-input
SW1(config-ext-nacl)#deny ip 192.0.0.0 0.0.0.255 any log-input
SW1(config-ext-nacl)#deny ip 192.0.2.0 0.0.0.255 any log-input
SW1(config-ext-nacl)#deny ip 192.168.0.0 0.0.255.255 any log-input
SW1(config-ext-nacl)#deny ip 198.18.0.0 0.1.255.255 any log-input
SW1(config-ext-nacl)#deny ip 198.51.100.0 0.0.0.255 any log-input
SW1(config-ext-nacl)#deny ip 203.0.113.0 0.0.0.255 any log-input
SW1(config-ext-nacl)#deny ip 224.0.0.0 31.255.255.255 any log-input
SW1(config-ext-nacl)#deny ip 240.0.0.0 15.255.255.255 any log-input
SW1(config-ext-nacl)#permit tcp any any established
SW1(config-ext-nacl)#permit tcp host x.12.1.9 host x.12.1.10 eq bgp
SW1(config-ext-nacl)#permit tcp host x.12.1.9 eq bgp host x.12.1.10
SW1(config-ext-nacl)#permit icmp host x.12.1.9 host x.12.1.10 echo
SW1(config-ext-nacl)#permit icmp host x.12.1.9 host x.12.1.10 echo-reply
…
…
…
SW1(config-ext-nacl)#deny ip any any log-input
SW1(config-ext-nacl)#end
```

Step 2: Apply the ACL inbound on all external interfaces.

```text
SW1(config)#int g0/0
SW1(config-if)#ip access-group FILTER_PERIMETER in
SW1(config-if)#end
```

## 1.22 CISC-RT-000310 The Cisco perimeter switch must be configured to restrict it from accepting outbound IP packets that contain an illegitimate address in the source address field via egress filter or by enabling Unicast Reverse Path Forwarding (uRPF). (Manual)

Level: CAT I

Configure the switch to ensure that an egress ACL or uRPF is configured on internal
interfaces to restrict the switch from accepting any outbound IP packet that contains an
illegitimate address in the source field. The example below enables uRPF.

```text
SW1(config)#int g0/1
SW1(config-if)#ip verify unicast source reachable-via rx
```

## 1.23 CISC-RT-000320 The Cisco perimeter switch must be configured to filter traffic destined to the enclave in accordance with the guidelines contained in DoD Instruction 8551.1. (Manual)

Level: CAT II

Configure the switch to use an inbound ACL on all external interfaces as shown in the
example below to restrict traffic in accordance with the guidelines contained in DOD
Instruction 8551.1.

```text
SW1(config)#ip access-list extended EXTERNAL_ACL_INBOUND
SW1(config-ext-nacl)#permit tcp any any established
SW1(config-ext-nacl)#permit tcp host x.11.1.1 eq bgp host x.11.1.2
SW1(config-ext-nacl)#permit tcp host x.11.1.1 host x.11.1.2 eq bgp
SW1(config-ext-nacl)#permit icmp host x.11.1.1 host x.11.1.2 echo
SW1(config-ext-nacl)#permit icmp host x.11.1.1 host x.11.1.2 echo-reply
…
… < must be in accordance with DoD Instruction 8551.1>
…
SW1(config-ext-nacl)#deny ip any any log-input
SW1(config-ext-nacl)#exit
SW1(config)#int g0/2
SW1(config-if)#ip access-group EXTERNAL_ACL_INBOUND in
```

## 1.24 CISC-RT-000330 The Cisco perimeter switch must be configured to filter ingress traffic at the external interface on an inbound direction. (Manual)

Level: CAT II

Configure the switch to use an inbound ACL on all external interfaces as shown in the
example below:

```text
SW1(config)#int g0/2
SW1(config-if)#ip access-group EXTERNAL_ACL_INBOUND in
```

## 1.25 CISC-RT-000340 The Cisco perimeter switch must be configured to filter egress traffic at the internal interface on an inbound direction. (Manual)

Level: CAT II

Configure the switch to use an inbound ACL on all internal interfaces as shown in the
example below:

```text
SW1(config)#int g0/2
SW1(config-if)#ip access-group EGRESS_FILTER in
```

## 1.26 CISC-RT-000350 The Cisco perimeter switch must be configured to block all packets with any IP options. (Manual)

Level: CAT II

Configure the switch to drop all packets with IP options.

```text
SW1(config)#ip access-list extended EXTERNAL_ACL
SW1(config-ext-nacl)#15 deny ip any any option any-options
```

## 1.27 CISC-RT-000360 The Cisco perimeter switch must be configured to have Link Layer Discovery Protocol (LLDP) disabled on all external interfaces. (Manual)

Level: CAT III

Disable LLDP transmit on all external interfaces as shown in the example below:

```text
SW1(config)#int g0/1
SW1(config-if)#no lldp transmit
```

## 1.28 CISC-RT-000370 The Cisco perimeter switch must be configured to have Cisco Discovery Protocol (CDP) disabled on all external interfaces. (Manual)

Level: CAT III

Disable CDP on all external interfaces via no cdp enable command or disable CDP
globally via no cdp run command.

## 1.29 CISC-RT-000380 The Cisco perimeter switch must be configured to have Proxy ARP disabled on all external interfaces. (Manual)

Level: CAT II

Disable Proxy ARP on all external interfaces as shown in the example below:

```text
SW1(config)#int g0/1
SW1(config-if)#no ip proxy-arp
```

## 1.30 CISC-RT-000390 The Cisco perimeter switch must be configured to block all outbound management traffic. (Manual)

Level: CAT II

Configure the perimeter switch of the managed network with an outbound ACL on the
egress interface to block all management traffic.
Step 1: Configure an ACL to block egress management traffic.

```text
SW1(config)#ip access-list extended EXTERNAL_ACL_OUTBOUND
SW1(config-ext-nacl)#deny tcp any any eq tacacs log-input
SW1(config-ext-nacl)#deny tcp any any eq 22 log-input
SW1(config-ext-nacl)#deny udp any any eq snmp log-input
SW1(config-ext-nacl)#deny udp any any eq snmptrap log-input
SW1(config-ext-nacl)#deny udp any any eq syslog log-input
SW1(config-ext-nacl)#permit tcp any any eq www
SW1(config-ext-nacl)#deny ip any any log-input
SW1(config-ext-nacl)#exit
```

Note: Permit commands would be configured to allow applicable outbound traffic. The
example above is allowing web traffic.
Step 2: Configure the external interfaces with the outbound ACL.
SW1(config)#int g0/2 SW1(config-if)#ip access-group EXTERNAL_ACL_OUTBOUND
out

## 1.31 CISC-RT-000391 The Cisco perimeter switch must be configured to suppress Router Advertisements on all external IPv6-enabled interfaces. (Manual)

Level: CAT II

Configure the switch to suppress Router Advertisements on all external IPv6-enabled
interfaces as shown in the example below.

```text
SW1(config)#int g1/0
SW1(config-if)#ipv6 nd ra suppress
SW1(config-if)#end
```

## 1.32 CISC-RT-000392 The Cisco perimeter switch must be configured to drop IPv6 undetermined transport packets. (Manual)

Level: CAT II

Configure the switch to drop IPv6 undetermined transport packets as shown in the
example below.

```text
SW1(config)#ipv6 access-list FILTER_IPV6
SW1(config-ipv6-acl)#deny ipv6 any any undetermined-transport log
SW1(config-ipv6-acl)#permit ipv6 …
…
…
…
SW1(config-ipv6-acl)#deny ipv6 any any log
SW1(config-ipv6-acl)#exit
SW1(config)#int g1/0
SW1(config-if)#ipv6 traffic-filter FILTER_IPV6 in
```

## 1.33 CISC-RT-000393 The Cisco perimeter switch must be configured drop IPv6 packets with a Routing Header type 0, 1, or 3-255. (Manual)

Level: CAT II

Configure the switch to drop IPv6 packets with Routing Header of type 0, 1, or 3-255 as
shown in the example below.

```text
SW1(config)#ipv6 access-list FILTER_IPV6
SW1(config-ipv6-acl)#permit ipv6 any host 2001:DB8::0:1:1:1234 routing-type 2
SW1(config-ipv6-acl)#deny ipv6 any any routing log
SW1(config-ipv6-acl)#permit …
…
…
…
SW1(config-ipv6-acl)#deny ipv6 any any log
SW1(config-ipv6-acl)#exit
SW1(config)#int g1/0
SW1(config-if)#ipv6 traffic-filter FILTER_IPV6
```

## 1.34 CISC-RT-000394 The Cisco perimeter switch must be configured to drop IPv6 packets containing a Hop-by-Hop header with invalid option type values. (Manual)

Level: CAT II

Configure the switch to drop IPv6 packets containing a Hop-by-Hop header with invalid
option type values as shown in the example below.

```text
SW1(config)#ipv6 access-list FILTER_IPV6
SW1(config-ipv6-acl)#deny hbh any any dest-option-type 4 log
SW1(config-ipv6-acl)#deny hbh any any dest-option-type 195 log
SW1(config-ipv6-acl)#deny hbh any any dest-option-type home-address log
SW1(config-ipv6-acl)# permit ipv6 …
…
…
…
SW1(config-ipv6-acl)#deny ipv6 any any log
SW1(config-ipv6-acl)#exit
SW1(config)#int g1/0
SW1(config-if)#ipv6 traffic-filter FILTER_IPV6
SW1(config-if)#end
```

## 1.35 CISC-RT-000395 The Cisco perimeter switch must be configured to drop IPv6 packets containing a Destination Option header with invalid option type values. (Manual)

Level: CAT II

Configure the switch to drop IPv6 packets containing a Destination Option header with
option type values of 0x05 (Switch Alert) or 0xC2 (Jumbo Payload) as shown in the
example below.

```text
SW1(config)#ipv6 access-list FILTER_IPV6
SW1(config-ipv6-acl)#deny 60 any any dest-option-type 5 log
SW1(config-ipv6-acl)#deny 60 any any dest-option-type 194 log
SW1(config-ipv6-acl)#permit …
…
…
…
SW1(config-ipv6-acl)#deny ipv6 any any log
SW1(config-ipv6-acl)#exit
SW1(config)#int g1/0
SW1(config-if)#ipv6 traffic-filter FILTER_IPV6
SW1(config-if)#end
```

## 1.36 CISC-RT-000396 The Cisco perimeter switch must be configured to drop IPv6 packets containing an extension header with the Endpoint Identification option. (Manual)

Level: CAT II

Configure the switch to drop IPv6 packets containing an option type values of 0x8A
(Endpoint Identification) regardless of whether it appears in a Hop-by-Hop or
Destination Option header as shown in the example below.

```text
SW1(config)#ipv6 access-list FILTER_IPV6
SW1(config-ipv6-acl)#deny any any dest-option-type 138 log
SW1(config-ipv6-acl)#permit ipv6 …
…
…
…
SW1(config-ipv6-acl)# deny ipv6 any any log
SW1(config-ipv6-acl)#exit
SW1(config)#int g1/0
SW1(config-if)#ipv6 traffic-filter FILTER_IPV6
SW1(config-if)#end
```

## 1.37 CISC-RT-000397 The Cisco perimeter switch must be configured to drop IPv6 packets containing the NSAP address option within Destination Option header. (Manual)

Level: CAT II

Configure the switch to to drop IPv6 packets containing the NSAP address option within
Destination Option header as shown in the example below.

```text
SW1(config)#ipv6 access-list FILTER_IPV6
SW1(config-ipv6-acl)#deny 60 any any dest-option-type 195 log
SW1(config-ipv6-acl)#permit …
…
…
…
SW1(config-ipv6-acl)# deny ipv6 any any log
SW1(config-ipv6-acl)#exit
SW1(config)#int g1/0
SW1(config-if)#ipv6 traffic-filter FILTER_IPV6
SW1(config-if)#end
```

## 1.38 CISC-RT-000398 The Cisco perimeter switch must be configured to drop IPv6 packets containing a Hop-by-Hop or Destination Option extension header with an undefined option type. (Manual)

Level: CAT II

Configure the switch to drop all inbound IPv6 packets containing an undefined option
type value regardless of whether they appear in a Hop-by-Hop or Destination Option
header as shown in the example below.

```text
SW1(config)#ipv6 access-list FILTER_IPV6
SW1(config-ipv6-acl)#deny any any dest-option-type 2
SW1(config-ipv6-acl)#deny any any dest-option-type 3
SW1(config-ipv6-acl)#deny any any dest-option-type 6
SW1(config-ipv6-acl)#deny any any dest-option-type 9
SW1(config-ipv6-acl)#deny any any dest-option-type 10
SW1(config-ipv6-acl)#deny any any dest-option-type 11
SW1(config-ipv6-acl)#deny any any dest-option-type 12
SW1(config-ipv6-acl)#deny any any dest-option-type 13
SW1(config-ipv6-acl)#deny any any dest-option-type 14
SW1(config-ipv6-acl)#deny any any dest-option-type 16
 …
SW1(config-ipv6-acl)#deny any any dest-option-type 34
SW1(config-ipv6-acl)#deny any any dest-option-type 36
SW1(config-ipv6-acl)#deny any any dest-option-type 37
SW1(config-ipv6-acl)#deny any any dest-option-type 39
…
SW1(config-ipv6-acl)#deny any any dest-option-type 47
SW1(config-ipv6-acl)#deny any any dest-option-type 49
…
SW1(config-ipv6-acl)#deny any any dest-option-type 255
SW1(config-ipv6-acl)#permit …
…
…
…
SW1(config-ipv6-acl)#deny ipv6 any any log
SW1(config-ipv6-acl)#exit
SW1(config)#int g1/0
SW1(config-if)#ipv6 traffic-filter FILTER_IPV6
```

## 1.39 CISC-RT-000450 The Cisco switch must be configured to only permit management traffic that ingresses and egresses the out-of-band management (OOBM) interface. (Manual)

Level: CAT II

If the management interface is not a dedicated OOBM interface, it must be configured
with both an ingress and egress ACL.
Step 1: Configure an ingress ACL a shown in the example below:

```text
SW1(config)#ip access-list extended INGRESS_MANAGEMENT_ACL
SW1(config-ext-nacl)#permit tcp any host 10.11.1.22 eq tacacs
SW1(config-ext-nacl)#permit tcp any host 10.11.1.22 eq 22
SW1(config-ext-nacl)#permit udp any host 10.11.1.22 eq snmp
SW1(config-ext-nacl)#permit udp any host 10.11.1.22 eq snmptrap
SW1(config-ext-nacl)#permit udp any host 10.11.1.22 eq ntp
SW1(config-ext-nacl)#permit icmp any host 10.11.1.22
SW1(config-ext-nacl)#deny ip any any log-input
SW1(config-ext-nacl)#exit
```

Step 2: Configure an egress ACL a shown in the example below:

```text
SW1(config)#ip access-list extended EGRESS_MANAGEMENT_ACL
SW1(config-ext-nacl)#deny ip any any log-input
SW1(config-ext-nacl)#exit
```

Step 3: Apply the ACLs to the OOBM interfaces.

```text
SW1(config)#int g0/7
SW1(config-if)#ip access-group INGRESS_MANAGEMENT_ACL in
SW1(config-if)#ip access-group EGRESS_MANAGEMENT_ACL out
```

## 1.40 CISC-RT-000470 The Cisco BGP switch must be configured to enable the Generalized TTL Security Mechanism (GTSM). (Manual)

Level: CAT III

Configure TTL security on all external BGP neighbors as shown in the example below:

```text
SW1(config)#router bgp xx
SW1(config-switch)#neighbor x.1.1.9 ttl-security hops 1
SW1(config-switch)#neighbor x.2.1.7 ttl-security hops 1
```

## 1.41 CISC-RT-000480 The Cisco BGP switch must be configured to use a unique key for each autonomous system (AS) that it peers with. (Manual)

Level: CAT II

Configure the switch to use unique keys for each AS that it peers with as shown in the
example below:

```text
SW1(config)#router bgp xx
SW1(config-switch)#neighbor x.1.1.9 password yyyyyyyy
SW1(config-switch)#neighbor x.2.1.7 password zzzzzzzzz
```

## 1.42 CISC-RT-000490 The Cisco BGP switch must be configured to reject inbound route advertisements for any Bogon prefixes. (Manual)

Level: CAT II

Configure the switch to reject inbound route advertisements for any Bogon prefixes.
Step 1: Configure a prefix list containing the current Bogon prefixes as shown below:

```text
SW1(config)#ip prefix-list PREFIX_FILTER deny 0.0.0.0/8 le 32
SW1(config)#ip prefix-list PREFIX_FILTER deny 10.0.0.0/8 le 32
SW1(config)#ip prefix-list PREFIX_FILTER deny 100.64.0.0/10 le 32
SW1(config)#ip prefix-list PREFIX_FILTER deny 127.0.0.0/8 le 32
SW1(config)#ip prefix-list PREFIX_FILTER deny 169.254.0.0/16 le 32
SW1(config)#ip prefix-list PREFIX_FILTER deny 172.16.0.0/12 le 32
SW1(config)#ip prefix-list PREFIX_FILTER deny 192.0.2.0/24 le 32
SW1(config)#ip prefix-list PREFIX_FILTER deny 192.88.99.0/24 le 32
SW1(config)#ip prefix-list PREFIX_FILTER deny 192.168.0.0/16 le 32
SW1(config)#ip prefix-list PREFIX_FILTER deny 198.18.0.0/15 le 32
SW1(config)#ip prefix-list PREFIX_FILTER deny 198.51.100.0/24 le 32
SW1(config)#ip prefix-list PREFIX_FILTER deny 203.0.113.0/24 le 32
SW1(config)#ip prefix-list PREFIX_FILTER deny 224.0.0.0/4 le 32
SW1(config)#ip prefix-list PREFIX_FILTER deny 240.0.0.0/4 le 32
SW1(config)#ip prefix-list PREFIX_FILTER deny 240.0.0.0/4 le 32
SW1(config)#ip prefix-list PREFIX_FILTER permit 0.0.0.0/0 ge 8
```

Step 2: Apply the prefix list filter inbound to each external BGP neighbor as shown in
the example:

```text
SW1(config)#router bgp xx
SW1(config-switch)#neighbor x.1.1.9 prefix-list PREFIX_FILTER in
SW1(config-switch)#neighbor x.2.1.7 prefix-list PREFIX_FILTER in
```

Route Map Alternative:
Step 1: Configure the route map referencing the configured prefix list above.

```text
SW1(config)#route-map FILTER_PREFIX_MAP 10
SW1(config-route-map)#match ip address prefix-list PREFIX_FILTER
SW1(config-route-map)#exit
```

Step 2: Apply the route-map inbound to each external BGP neighbor as shown in the
example:

```text
SW1(config)#router bgp xx
SW1(config-switch)#neighbor x.1.1.9 route-map FILTER_PREFIX_MAP in
SW1(config-switch)#neighbor x.2.1.7 route-map FILTER_PREFIX_MAP in
SW1(config-switch)#end
```

## 1.43 CISC-RT-000500 The Cisco BGP switch must be configured to reject inbound route advertisements for any prefixes belonging to the local autonomous system (AS). (Manual)

Level: CAT II

Review the switch configuration to verify that it will reject routes belonging to the local
AS.
Configure the router to reject inbound route advertisements for any prefixes belonging
to the local AS.
Step 1: Add to the prefix filter list those prefixes belonging to the local autonomous
system.

```text
SW1(config)#ip prefix-list PREFIX_FILTER seq 74 deny x.13.1.0/24 le 32
```

Step 2: If not already completed to be compliant with previous requirement, apply the
prefix list filter inbound to each external BGP neighbor as shown in the example.

```text
SW1(config)#switch bgp xx
SW1(config-switch)#neighbor x.1.1.9 prefix-list PREFIX_FILTER in
SW1(config-switch)#neighbor x.2.1.7 prefix-list PREFIX_FILTER in
SW1(config-switch)#end
```

## 1.44 CISC-RT-000510 The Cisco BGP switch must be configured to reject inbound route advertisements from a customer edge (CE) switch for prefixes that are not allocated to that customer. (Manual)

Level: CAT II

Configure the switch to reject inbound route advertisements from each CE switch for
prefixes that are not allocated to that customer.
Step 1: Configure a prefix list for each customer containing prefixes belonging to each.

```text
SW1(config)#ip prefix-list PREFIX_FILTER_CUST1 permit x.13.1.0/24 le 32
SW1(config)#ip prefix-list PREFIX_FILTER_CUST1 deny 0.0.0.0/0 ge 8
SW1(config)#ip prefix-list PREFIX_FILTER_CUST2 permit x.13.2.0/24 le 32
SW1(config)#ip prefix-list PREFIX_FILTER_CUST2 deny 0.0.0.0/0 ge 8
```

Step 2: Apply the prefix list filter inbound to each CE neighbor as shown in the example.

```text
SW1(config)#router bgp xx
SW1(config-switch)#neighbor x.12.4.14 prefix-list FILTER_PREFIXES_CUST1 in
SW1(config-switch)#neighbor x.12.4.16 prefix-list FILTER_PREFIXES_CUST2 in
```

## 1.45 CISC-RT-000520 The Cisco BGP switch must be configured to reject outbound route advertisements for any prefixes that do not belong to any customers or the local autonomous system (AS). (Manual)

Level: CAT II

Step 1: Configure a prefix list for containing all customer and local AS prefixes as shown
in the example below:

```text
SW1(config)#ip prefix-list CE_PREFIX_ADVERTISEMENTS permit x.13.1.0/24 le 32
SW1(config)#ip prefix-list CE_PREFIX_ADVERTISEMENTS permit x.13.2.0/24 le 32
SW1(config)#ip prefix-list CE_PREFIX_ADVERTISEMENTS permit x.13.3.0/24 le 32
SW1(config)#ip prefix-list CE_PREFIX_ADVERTISEMENTS permit x.13.4.0/24 le 32 …
…
…
SW1(config)#ip prefix-list CE_PREFIX_ADVERTISEMENTS deny 0.0.0.0/0 ge 8
```

Step 2: Apply the prefix list filter outbound to each CE neighbor as shown in the
example.

```text
SW1(config)#router bgp 64512
SW1(config-switch)#neighbor x.12.4.14 prefix-list CE_PREFIX_ADVERTISEMENTS out
SW1(config-switch)#neighbor x.12.4.16 prefix-list CE_PREFIX_ADVERTISEMENTS out
```

## 1.46 CISC-RT-000570 The Cisco BGP switch must be configured to limit the prefix size on any inbound route advertisement to /24, or the least significant prefixes issued to the customer. (Manual)

Level: CAT III

Configure the switch to limit the prefix size on any route advertisement to /24, or the
least significant prefixes issued to the customer.
Step 1: Configure a prefix list to reject any prefix that is longer than /24.

```text
SW1(config)#ip prefix-list FILTER_PREFIX_LENGTH permit 0.0.0.0/0 ge 8 le 24
SW1(config)#ip prefix-list FILTER_PREFIX_LENGTH deny 0.0.0.0/0 le 32
```

Step 2: Apply the prefix list to all eBGP peers as shown in the example below:

```text
SW1(config)#router bgp xx
SW1(config-switch)#neighbor x.1.1.9 prefix-list FILTER_PREFIX_LENGTH in
SW1(config-switch)#neighbor x.2.1.7 prefix-list FILTER_PREFIX_LENGTH in
```

## 1.47 CISC-RT-000530 The Cisco BGP switch must be configured to reject outbound route advertisements for any prefixes belonging to the IP core. (Manual)

Level: CAT II

Step 1: Configure a prefix list for containing all customer and local AS prefixes as shown
in the example below:

```text
R1(config)#ip prefix-list FILTER_CORE_PREFIXES deny x.1.1.0/24 le 32
R1(config)#ip prefix-list FILTER _CORE_PREFIXES deny x.1.2.0/24 le 32
R1(config)#ip prefix-list FILTER _CORE_PREFIXES permit 0.0.0.0/0 ge 8
```

Step 2: Apply the prefix list filter outbound to each CE neighbor as shown in the
example.

```text
router bgp xx
 address-family ipv4
  neighbor x.1.4.12 prefix-list FILTER _CORE_PREFIXES out
```

## 1.48 CISC-RT-000550 The Cisco BGP switch must be configured to reject route advertisements from CE switches with an originating AS in the AS_PATH attribute that does not belong to that customer. (Manual)

Level: CAT III

Configure the switch to reject updates from CE switches with an originating AS in the
AS_PATH attribute that does not belong to that customer.
Step 1: Configure the as-path ACL as shown in the example below:

```text
SW1(config)#ip as-path access-list 10 permit ^yy$
SW1(config)#ip as-path access-list 10 deny .*
```

Step 2: Apply the as-path filter inbound as shown in the example below:

```text
SW1(config)#router bgp xx
SW1(config-switch)#neighbor x.1.4.12 filter-list 10 in
```

## 1.49 CISC-RT-000540 The Cisco BGP switch must be configured to reject route advertisements from BGP peers that do not list their autonomous system (AS) number as the first AS in the AS_PATH attribute. (Manual)

Level: CAT III

Configure the switch to deny updates received from eBGP peers that do not list their AS
number as the first AS in the AS_PATH attribute.

```text
SW1(config)#router bgp xx
SW1(config-switch)#bgp enforce-first-as
```

## 1.50 CISC-RT-000580 The Cisco BGP switch must be configured to use its loopback address as the source address for iBGP peering sessions. (Manual)

Level: CAT III

Configure the switch to use its loopback address as the source address for all iBGP
peering.

```text
SW1(config)#router bgp xx
SW1(config-switch)#neighbor 10.1.1.1 update-source Loopback0
```

## 1.51 CISC-RT-000560 The Cisco BGP switch must be configured to use the maximum prefixes feature to protect against route table flooding and prefix de-aggregation attacks. (Manual)

Level: CAT II

Configure the switch to use the maximum prefixes feature to protect against route table
flooding and prefix de-aggregation attacks as shown in the example below:

```text
SW1(config)#router bgp xx
SW1(config-switch)#neighbor x.1.1.9 maximum-prefix nnnnnnn
SW1(config-switch)#neighbor x.2.1.7 maximum-prefix nnnnnnn
```

## 1.52 CISC-RT-000590 The Cisco MPLS switch must be configured to use its loopback address as the source address for LDP peering sessions. (Manual)

Level: CAT III

Configure the switch to use their loopback address as the source address for LDP
peering sessions. As noted in the check content, the default behavior is to use its
loopback address.

```text
SW1(config)#mpls ldp router-id lo0
```

## 1.53 CISC-RT-000610 The MPLS switch with RSVP-TE enabled must be configured with message pacing to adjust maximum burst and maximum number of RSVP messages to an output queue based on the link speed and input queue size of adjacent core switches. (Manual)

Level: CAT III

Configure the switch to rate limit RSVP messages per interface as shown in the
example.

```text
SW2(config)#ip rsvp signalling rate-limit burst 9 maxsize 2100 period 30 limit 50
```

## 1.54 CISC-RT-000600 The Cisco MPLS switch must be configured to synchronize Interior Gateway Protocol (IGP) and LDP to minimize packet loss when an IGP adjacency is established prior to LDP peers completing label exchange. (Manual)

Level: CAT III

Configure the MPLS switch to synchronize IGP and LDP, minimizing packet loss when
an IGP adjacency is established prior to LDP peers completing label exchange.
OSPF Example:

```text
SW2(config)#router ospf 1
SW2(config-switch)#mpls ldp sync
```

IS-IS Example:

```text
SW1(config)#router isis
SW1(config-switch)#mpls ldp sync
```

## 1.55 CISC-RT-000620 The Cisco MPLS switch must be configured to have TTL Propagation disabled. (Automated)

Level: CAT II

Configure the MPLS switch to disable TTL propagation as shown in the example below:

```text
SW1(config)#no mpls ip propagate-ttl
```

## 1.56 CISC-RT-000630 The Cisco PE switch must be configured to have each Virtual Routing and Forwarding (VRF) instance bound to the appropriate physical or logical interfaces to maintain traffic separation between all MPLS L3VPNs. (Manual)

Level: CAT I

Configure the PE switch to have each VRF bound to the appropriate physical or logical
interfaces to maintain traffic separation between all MPLS L3VPNs.

## 1.57 CISC-RT-000640 The Cisco PE switch must be configured to have each Virtual Routing and Forwarding (VRF) instance with the appropriate Route Target (RT). (Manual)

Level: CAT I

Configure the switch to have each VRF instance defined with the correct RT.

```text
SW1(config)#ip vrf CUST1
SW1(config-vrf)#route-target import 13:13
SW1(config-vrf)#route-target export 13:13
SW1(config-vrf)#end
```

## 1.58 CISC-RT-000650 The Cisco PE switch must be configured to have each VRF with the appropriate Route Distinguisher (RD). (Manual)

Level: CAT II

Configure the correct RD for each VRF.

```text
SW1(config)#ip vrf CUST1
SW1(config-vrf)#rd 13:13
SW1(config-vrf)#end
```

## 1.59 CISC-RT-000660 The Cisco PE switch providing MPLS Layer 2 Virtual Private Network (L2VPN) services must be configured to authenticate targeted Label Distribution Protocol (LDP) sessions used to exchange virtual circuit (VC) information using a FIPS-approved message authentication code algorithm. (Manual)

Level: CAT II

The severity level can be downgraded to a category 3 if the switch is configured to
authenticate targeted LDP sessions using MD5 as shown in the example below:

```text
SW1(config)#mpls ldp neighbor 10.1.1.2 password xxxxxxxx
```

## 1.60 CISC-RT-000670 The Cisco PE switch providing MPLS Virtual Private Wire Service (VPWS) must be configured to have the appropriate virtual circuit identification (VC ID) for each attachment circuit. (Manual)

Level: CAT I

Assign globally unique VC IDs for each virtual circuit and configure the attachment
circuits with the appropriate VC ID.

## 1.61 CISC-RT-000680 The Cisco PE switch providing Virtual Private LAN Services (VPLS) must be configured to have all attachment circuits defined to the virtual forwarding instance (VFI) with the globally unique VPN ID assigned for each customer VLAN. (Manual)

Level: CAT I

Assign globally unique VPN IDs for each customer bridge domain using VPLS for
carrier Ethernet services between multiple sites, and configure the attachment circuits to
the appropriate VFI.

```text
SW1(config)#l2 vfi VPLS_A manual
SW1(config-vfi)#vpn id 110
SW1(config-vfi)#neighbor 10.3.3.3 encapsulation mpls
SW1(config-vfi)#bridge-domain 100
SW1(config-vfi)#exit
SW1(config)#int g0/1
SW1(config-if)#service instance 10 ethernet
SW1(config-if-srv)#encapsulation untagged
SW1(config-if-srv)#bridge-domain 100
SW1(config-if-srv)#end
```

## 1.62 CISC-RT-000690 The Cisco PE switch must be configured to enforce the split-horizon rule for all pseudowires within a Virtual Private LAN Services (VPLS) bridge domain. (Manual)

Level: CAT III

Enable split horizon on all PE switches deploying VPLS in a full-mesh configuration.

```text
SW1(config)#l2 vfi VPLS_A manual
SW1(config-vfi)#neighbor 10.3.3.3 encapsulation mpls
```

## 1.63 CISC-RT-000700 The Cisco PE switch providing Virtual Private LAN Services (VPLS) must be configured to have traffic storm control thresholds on CE-facing interfaces. (Manual)

Level: CAT II

Configure storm control for each CE-facing interface as shown in the example below:

```text
SW1(config)#int g3
SW1(config-if)#service instance 10 ethernet
SW1(config-if-srv)#storm-control broadcast cir 12000000
SW1(config-if-srv)#end
```

Note: The acceptable range is 10000000 -1000000000 for a gigabit ethernet interface,
and 100000000-10000000000 for a ten gigabit interface. Storm control is not supported
on most FastEthernet interfaces.

## 1.64 CISC-RT-000710 The Cisco PE switch must be configured to implement Internet Group Management Protocol (IGMP) or Multicast Listener Discovery (MLD) snooping for each Virtual Private LAN Services (VPLS) bridge domain. (Manual)

Level: CAT III

Configure IGMP or MLD snooping for IPv4 and IPv6 multicast traffic respectively for
each VPLS bridge domain.

```text
SW1(config)#bridge-domain 100
SW1(config-bdomain)#ip igmp snooping
SW1(config-bdomain)#end
```

## 1.65 CISC-RT-000720 The Cisco PE switch must be configured to limit the number of MAC addresses it can learn for each Virtual Private LAN Services (VPLS) bridge domain. (Manual)

Level: CAT II

Configure a MAC address learning limit for each VPLS bridge domain.

```text
SW1(config-bdomain)#mac limit maximum addresses nnnn
```

## 1.66 CISC-RT-000730 The Cisco PE switch must be configured to block any traffic that is destined to the IP core infrastructure. (Manual)

Level: CAT I

Configure protection for the IP core to be implemented at the edges by blocking any
traffic with a destination address assigned to the IP core infrastructure.
Step 1: Configure an ingress ACL to discard and log packets destined to the IP core
address space.

```text
SW2(config)#ip access-list extended BLOCK_TO_CORE
SW2(config-ext-nacl)#deny ip any 10.1.x.0 0.0.255.255 log-input
SW2(config-ext-nacl)#exit
```

Step 2: Apply the ACL inbound to all external or CE-facing interfaces.

```text
SW2(config)#int SW1(config)#int g0/2
SW2(config-if)#ip access-group BLOCK_TO_CORE in
SW2(config-if)#end
```

## 1.67 CISC-RT-000740 The Cisco PE switch must be configured with Unicast Reverse Path Forwarding (uRPF) loose mode enabled on all CE-facing interfaces. (Manual)

Level: CAT II

Configure uRPF loose mode on all CE-facing interfaces as shown in the example
below:

```text
SW2(config)#int SW1(config)#int g0/2
SW2(config-if)#ip verify unicast source reachable-via any
SW2(config-if)#end
```

## 1.68 CISC-RT-000750 The Cisco PE switch must be configured to ignore or drop all packets with any IP options. (Automated)

Level: CAT II

Configure the switch to ignore or drop all packets with IP options as shown in the
examples below:

```text
SW1(config)#ip options ignore
```

or

```text
SW1(config)#ip options drop
```

## 1.69 CISC-RT-000760 The Cisco PE switch must be configured to enforce a Quality-of-Service (QoS) policy to provide preferred treatment for mission-critical applications. (Manual)

Level: CAT III

Configure to enforce a QoS policy to provide preferred treatment for mission-critical
applications.
Step 1: Configure class-maps to match on DSCP values as shown in the configuration
example below:

```text
SW1(config)#class-map match-all PREFERRED_DATA
SW1(config-cmap)#match ip dscp af33
SW1(config-cmap)#class-map match-all CONTROL_PLANE
SW1(config-cmap)#match ip dscp cs6
SW1(config-cmap)#class-map match-all VIDEO
SW1(config-cmap)#match ip dscp af41
SW1(config-cmap)#class-map match-all VOICE
SW1(config-cmap)#match ip dscp ef
SW1(config-cmap)#class-map match-all C2_VOICE
SW1(config-cmap)#match ip dscp 47
SW1(config-cmap)#exit
```

Step 2: Configure a policy map to be applied to the core-layer-facing interface that
reserves the bandwidth for each traffic type as shown in the example below:

```text
SW1(config)#policy-map QOS_POLICY
SW1(config-pmap)#class CONTROL_PLANE
SW1(config-pmap-c)#priority percent 10
SW1(config-pmap-c)#class C2_VOICE
SW1(config-pmap-c)#priority percent 10
SW1(config-pmap-c)#class VOICE
SW1(config-pmap-c)#priority percent 15
SW1(config-pmap-c)#class VIDEO
SW1(config-pmap-c)#bandwidth percent 25
SW1(config-pmap-c)#class PREFERRED_DATA
SW1(config-pmap-c)#bandwidth percent 25
SW1(config-pmap-c)#class class-default
SW1(config-pmap-c)#bandwidth percent 15
SW1(config-pmap-c)#exit
SW1(config-pmap)#exit
```

Step 3: Apply the output service policy to all interfaces as shown in the configuration
example below:

```text
SW1(config)#int g1/1
SW1(config-if)#service-policy output QOS_POLICY
SW1(config-if)#exit
SW1(config)#int g1/2
SW1(config-if)#service-policy output QOS_POLICY
SW1(config-if)#end
```

## 1.70 CISC-RT-000770 The Cisco P switch must be configured to enforce a Quality-of-Service (QoS) policy to provide preferred treatment for mission-critical applications. (Manual)

Level: CAT III

Configure to enforce a QoS policy to provide preferred treatment for mission-critical
applications.
Step 1: Configure class-maps to match on DSCP values as shown in the configuration
example below:

```text
SW1(config)#class-map match-all PREFERRED_DATA
SW1(config-cmap)#match ip dscp af33
SW1(config-cmap)#class-map match-all CONTROL_PLANE
SW1(config-cmap)#match ip dscp cs6
SW1(config-cmap)#class-map match-all VIDEO
SW1(config-cmap)#match ip dscp af41
SW1(config-cmap)#class-map match-all VOICE
SW1(config-cmap)#match ip dscp ef
SW1(config-cmap)#class-map match-all C2_VOICE
SW1(config-cmap)#match ip dscp 47
SW1(config-cmap)#exit
```

Step 2: Configure a policy map to be applied to the core-layer-facing interface that
reserves the bandwidth for each traffic type as shown in the example below:

```text
SW1(config)#policy-map QOS_POLICY
SW1(config-pmap)#class CONTROL_PLANE
SW1(config-pmap-c)#priority percent 10
SW1(config-pmap-c)#class C2_VOICE
SW1(config-pmap-c)#priority percent 10
SW1(config-pmap-c)#class VOICE
SW1(config-pmap-c)#priority percent 15
SW1(config-pmap-c)#class VIDEO
SW1(config-pmap-c)#bandwidth percent 25
SW1(config-pmap-c)#class PREFERRED_DATA
SW1(config-pmap-c)#bandwidth percent 25
SW1(config-pmap-c)#class class-default
SW1(config-pmap-c)#bandwidth percent 15
SW1(config-pmap-c)#exit
SW1(config-pmap)#exit
```

Step 3: Apply the output service policy to all interfaces as shown in the configuration
example below:

```text
SW1(config)#int g1/1
SW1(config-if)#service-policy output QOS_POLICY
SW1(config-if)#exit
SW1(config)#int g1/2
SW1(config-if)#service-policy output QOS_POLICY
SW1(config-if)#end
```

## 1.71 CISC-RT-000780 The Cisco switch must be configured to enforce a Quality-of-Service (QoS) policy to limit the effects of packet flooding denial-of-service (DoS) attacks. (Manual)

Level: CAT II

Step 1: Configure a class map for the SCAVENGER class.

```text
SW1(config)#class-map match-all SCAVENGER
SW1(config-cmap)#match ip dscp cs1
```

Step 2: Add the SCAVENGER class to the policy map as shown in the example below:

```text
SW1(config)#policy-map QOS_POLICY
SW1(config-pmap-c)#no class class-default
SW1(config-pmap)#class SCAVENGER
SW1(config-pmap-c)#bandwidth percent 5
SW1(config-pmap-c)#class class-default
SW1(config-pmap-c)#bandwidth percent 10
SW1(config-pmap-c)#end
```

## 1.72 CISC-RT-000790 The Cisco multicast switch must be configured to disable Protocol Independent Multicast (PIM) on all interfaces that are not required to support multicast routing. (Manual)

Level: CAT II

Document all enabled interfaces for PIM in the network's multicast topology diagram.
Disable support for PIM on interfaces that are not required to support it.

```text
SW1(config)#int g1/1
SW1(config-if)#no ip pim sparse-mode
```

## 1.73 CISC-RT-000800 The Cisco multicast switch must be configured to bind a Protocol Independent Multicast (PIM) neighbor filter to interfaces that have PIM enabled. (Manual)

Level: CAT II

Configure neighbor ACLs to only accept PIM control plane traffic from documented PIM
neighbors. Bind neighbor ACLs to all PIM enabled interfaces.
Step 1: Configure ACL for PIM neighbors.

```text
SW2(config)#ip access-list standard PIM_NEIGHBORS
SW2(config-std-nacl)#permit 10.1.2.6
SW2(config-std-nacl)#exit
```

Step 2: Apply the ACL to all interfaces enabled for PIM.

```text
SW2(config)#int g1/1
SW2(config-if)#ip pim neighbor-filter PIM_NEIGHBORS
```

## 1.74 CISC-RT-000810 The Cisco multicast edge switch must be configured to establish boundaries for administratively scoped multicast traffic. (Manual)

Level: CAT III

Step 1: Configure the ACL to deny packets with multicast administratively scoped
destination addresses as shown in the example below:

```text
SW2(config)#ip access-list standard MULTICAST_SCOPE
SW2(config-std-nacl)#deny 239.0.0.0 0.255.255.255
SW2(config-std-nacl)#permit any
SW2(config-std-nacl)#exit
```

Step 2: Apply the multicast boundary at the appropriate interfaces as shown in the
example below:

```text
SW2(config)#int g1/2
SW2(config-if)#ip multicast boundary MULTICAST_SCOPE
SW2(config-if)#end
```

## 1.75 CISC-RT-000820 The Cisco multicast Rendezvous Point (RP) switch must be configured to limit the multicast forwarding cache so that its resources are not saturated by managing an overwhelming number of Protocol Independent Multicast (PIM) and Multicast Source Discovery Protocol (MSDP) source-active entries. (Manual)

Level: CAT III

The risk associated with this requirement can be fully mitigated by configuring the
switch to filter PIM register messages, rate limiting the number of PIM register
messages, and accept MSDP packets only from known MSDP peers.
Step 1: Configure the switch to filter PIM register messages received from a multicast
DR for any undesirable multicast groups and sources. The example below will deny any
multicast streams for groups 239.5.0.0/16 and allow from only sources x.1.2.6 and
x.1.2.7.

```text
SW1(config)#ip access-list extended PIM_REGISTER_FILTER
SW1(config-ext-nacl)#deny ip any 239.5.0.0 0.0.255.255
SW1(config-ext-nacl)#permit ip host x.1.2.6 any
SW1(config-ext-nacl)#permit ip host x.1.2.7 any
SW1(config-ext-nacl)#deny ip any any
SW1(config-ext-nacl)#exit
SW1(config)#ip pim accept-register list PIM_REGISTER_FILTER
SW1(config)#end
```

Step 2: Configure the RP to rate limit the number of multicast register messages.

```text
SW1(config)#ip pim register-rate-limit nn
```

Step 3: Configure the receive path or interface ACLs to only accept MSDP packets from
known MSDP peers.

```text
SW1(config)#ip access-list extended EXTERNAL_ACL_INBOUND
SW1(config-ext-nacl)#permit tcp any any established
SW1(config-ext-nacl)#permit tcp host x.1.28.2 host x.1.28.8 eq 639
SW1(config-ext-nacl)#deny tcp any host x.1.28.8 eq 639
SW1(config-ext-nacl)#permit tcp host x.1.28.2 host x.1.28.8 eq bgp
SW1(config-ext-nacl)#permit tcp host x.1.28.2 eq bgp host x.1.28.8
SW1(config-ext-nacl)#permit pim host x.1.28.2 host x.1.28.8
…
…
…
SW1(config-ext-nacl)#deny ip any any
```

## 1.76 CISC-RT-000830 The Cisco multicast Rendezvous Point (RP) switch must be configured to filter Protocol Independent Multicast (PIM) Register messages received from the Designated switch (DR) for any undesirable multicast groups and sources. (Manual)

Level: CAT III

Configure the switch to filter PIM register messages received from a multicast DR for
any undesirable multicast groups and sources. The example below will deny any
multicast streams for groups 239.5.0.0/16 and allow from only sources x.1.2.6 and
x.1.2.7.

```text
SW2(config)#ip access-list extended PIM_REGISTER_FILTER
SW2(config-ext-nacl)#deny ip any 239.5.0.0 0.0.255.255
SW2(config-ext-nacl)#permit ip host x.1.2.6 any
SW2(config-ext-nacl)#permit ip host x.1.2.7 any
SW2(config-ext-nacl)#deny ip any any
SW2(config-ext-nacl)#exit
SW2(config)#ip pim accept-register list PIM_REGISTER_FILTER
SW2(config)#end
```

## 1.77 CISC-RT-000840 The Cisco multicast Rendezvous Point (RP) switch must be configured to filter Protocol Independent Multicast (PIM) Join messages received from the Designated Cisco switch (DR) for any undesirable multicast groups. (Manual)

Level: CAT III

Configure the RP to filter PIM join messages for any undesirable multicast groups as
shown in the example below:

```text
SW2(config)#ip access-list standard PIM_JOIN_FILTER
SW2(config-std-nacl)#deny 239.8.0.0 0.0.255.255
SW2(config-std-nacl)#permit any
SW2(config-std-nacl)#exit
SW2(config)#ip pim accept-rp 10.2.2.2 PIM_JOIN_FILTER
SW2(config)#end
```

## 1.78 CISC-RT-000850 The Cisco multicast Rendezvous Point (RP) must be configured to rate limit the number of Protocol Independent Multicast (PIM) Register messages. (Manual)

Level: CAT II

Configure the RP to rate limit the number of multicast register messages.

```text
SW2(config)#ip pim register-rate-limit nn
```

## 1.79 CISC-RT-000860 The Cisco multicast Designated switch (DR) must be configured to filter the Internet Group Management Protocol (IGMP) and Multicast Listener Discovery (MLD) Report messages to allow hosts to join only multicast groups that have been approved by the organization. (Manual)

Level: CAT III

Configure the DR to filter the IGMP or MLD Membership Report messages to allow
hosts to join only those multicast groups that have been approved.
Step 1: Configure the ACL to filter IGMP Membership Report messages as shown in the
example below:

```text
SW2(config)#ip access-list standard IGMP_JOIN_FILTER
SW2(config-std-nacl)#deny 239.8.0.0 0.0.255.255
SW2(config-std-nacl)#permit any
SW2(config-std-nacl)#exit
```

Step 2: Apply the filter to all host-facing layer 3 and VLAN interfaces.

```text
SW2(config)#int vlan3
SW2(config-if)#ip igmp access-group IGMP_JOIN_FILTER
```

## 1.80 CISC-RT-000870 The Cisco multicast Designated switch (DR) must be configured to filter the Internet Group Management Protocol (IGMP) and Multicast Listener Discovery (MLD) Report messages to allow hosts to join a multicast group only from sources that have been approved by the organization. (Manual)

Level: CAT II

Configure the DR to filter the IGMP and MLD report messages to allow hosts to join only
those multicast groups from sources that have been approved as shown in the example
below:

```text
SW2(config)#ip access-list extended IGMP_JOIN_FILTER
SW2(config-ext-nacl)#deny ip any 232.8.0.0 0.0.255.255
SW2(config-ext-nacl)#permit ip x.0.0.0 0.255.255.255 any
SW2(config-ext-nacl)#deny ip any any
SW2(config-ext-nacl)#exit
```

Step 2: Apply the filter to all host-facing layer 3 and VLAN interfaces.

```text
SW2(config)#int vlan3
SW2(config-if)#ip igmp access-group IGMP_JOIN_FILTER
```

## 1.81 CISC-RT-000880 The Cisco multicast Designated switch (DR) must be configured to limit the number of mroute states resulting from Internet Group Management Protocol (IGMP) and Multicast Listener Discovery (MLD) Host Membership Reports. (Manual)

Level: CAT II

Configure the DR on a global or interface basis to limit the number of mroute states
resulting from IGMP or MLD membership reports.

```text
SW2(config)#int vlan3
SW2(config-if)#ip igmp limit 2
```

## 1.82 CISC-RT-000890 The Cisco multicast Designated switch (DR) must be configured to set the shortest-path tree (SPT) threshold to infinity to minimalize source-group (S, G) state within the multicast topology where Any Source Multicast (ASM) is deployed. (Automated)

Level: CAT II

Configure the DR to increase the SPT threshold or set it to infinity to minimalize (S, G)
state within the multicast topology where ASM is deployed.

```text
SW2(config)#ip pim spt-threshold infinity
```

## 1.83 CISC-RT-000900 The Cisco Multicast Source Discovery Protocol (MSDP) switch must be configured to only accept MSDP packets from known MSDP peers. (Manual)

Level: CAT II

Configure the receive path or interface ACLs to only accept MSDP packets from known
MSDP peers.

```text
SW1(config)#ip access-list extended EXTERNAL_ACL_INBOUND
SW1(config-ext-nacl)#permit tcp any any established
SW1(config-ext-nacl)#permit tcp host x.1.28.2 host x.1.28.8 eq 639
SW1(config-ext-nacl)#deny tcp any host x1.28.8 eq 639
SW1(config-ext-nacl)#permit tcp host x.1.28.2 host x.1.28.8 eq bgp
SW1(config-ext-nacl)#permit tcp host x.1.28.2 eq bgp host x.1.28.8
SW1(config-ext-nacl)#permit pim host x.1.28.2 host x.1.28.8
…
…
…
SW1(config-ext-nacl)#deny ip any any
```

## 1.84 CISC-RT-000910 The Cisco Multicast Source Discovery Protocol (MSDP) switch must be configured to authenticate all received MSDP packets. (Manual)

Level: CAT II

Configure the switch to authenticate MSDP messages as shown in the following
example:

```text
SW2(config)#ip msdp password peer x.1.28.8 xxxxxxxxxxxx
```

## 1.85 CISC-RT-000920 The Cisco Multicast Source Discovery Protocol (MSDP) switch must be configured to filter received source-active multicast advertisements for any undesirable multicast groups and sources. (Manual)

Level: CAT III

Configure the MSDP switch to filter received source-active multicast advertisements for
any undesirable multicast groups and sources as shown in the example below:

```text
SW1(config)#ip access-list extended INBOUND_MSDP_SA_FILTER
SW1(config-ext-nacl)#deny ip any host 224.0.1.3 ! Rwhod
SW1(config-ext-nacl)#deny ip any host 224.0.1.24 ! Microsoft-ds
SW1(config-ext-nacl)#deny ip any host 224.0.1.22 ! SVRLOC
SW1(config-ext-nacl)#deny ip any host 224.0.1.2 ! SGI-Dogfight
SW1(config-ext-nacl)#deny ip any host 224.0.1.35 ! SVRLOC-DA
SW1(config-ext-nacl)#deny ip any host 224.0.1.60 ! hp-device-disc
SW1(config-ext-nacl)#deny ip any host 224.0.1.39 ! Auto-RP
SW1(config-ext-nacl)#deny ip any host 224.0.1.40 ! Auto-RP
SW1(config-ext-nacl)#deny ip any 232.0.0.0 0.255.255.255 ! SSM range
SW1(config-ext-nacl)#deny ip any 239.0.0.0 0.255.255.255 ! Admin scoped range
SW1(config-ext-nacl)#deny ip 10.0.0.0 0.255.255.255 any ! RFC 1918 address range
SW1(config-ext-nacl)#deny ip 127.0.0.0 0.255.255.255 any ! RFC 1918 address range
SW1(config-ext-nacl)#deny ip 172.16.0.0 0.15.255.255 any ! RFC 1918 address range
SW1(config-ext-nacl)#deny ip 192.168.0.0 0.0.255.255 any ! RFC 1918 address range
SW1(config-ext-nacl)#permit ip any any
SW1(config-ext-nacl)#exit
SW1(config)#ip msdp sa-filter in x.1.28.2 list INBOUND_MSDP_SA_FILTER
```

## 1.86 CISC-RT-000930 The Cisco Multicast Source Discovery Protocol (MSDP) switch must be configured to filter source-active multicast advertisements to external MSDP peers to avoid global visibility of local-only multicast sources and groups. (Manual)

Level: CAT III

Configure the switch with an export policy avoid global visibility of local multicast (S, G)
states. The example below will prevent exporting multicast active sources belonging to
the private network.

```text
SW1(config)#ip access-list extended OUTBOUND_MSDP_SA_FILTER
SW1(config-ext-nacl)#deny ip 10.0.0.0 0.255.255.255 any
SW1(config-ext-nacl)#permit ip any any
SW1(config-ext-nacl)#exit
SW1(config)#ip msdp sa-filter in x.1.28.2 list OUTBOUND_MSDP_SA_FILTER
```

## 1.87 CISC-RT-000940 The Cisco Multicast Source Discovery Protocol (MSDP) switch must be configured to limit the amount of source-active messages it accepts on a per-peer basis. (Manual)

Level: CAT III

Configure the switch to limit the amount of source-active messages it accepts from each
peer.

```text
SW1(config)#ip msdp sa-limit x.1.28.2 nnn
```

## 1.88 CISC-RT-000950 The Cisco Multicast Source Discovery Protocol (MSDP) switch must be configured to use a loopback address as the source address when originating MSDP traffic. (Manual)

Level: CAT III

Configure the switch to use its loopback address is used as the source address when
sending MSDP packets.

```text
SW2(config)#ip msdp peer x.44.2.34 connect-source lo12 remote-as nn
```
