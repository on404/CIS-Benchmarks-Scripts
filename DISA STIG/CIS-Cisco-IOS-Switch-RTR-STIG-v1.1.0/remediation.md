# Remediation steps - CIS Cisco IOS Switch RTR STIG Benchmark v1.1.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 CISC-RT-000010 The Cisco switch must be configured to enforce approved authorizations for controlling the flow of information within the network based on organization-defined information flow control policies. (Manual)

Level: CAT II

Configure ACLs to allow or deny traffic for specific source and destination addresses as
well as ports and protocols between various subnets as required. The commands below
were used to create the configuration as shown in the check content:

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

## 1.3 CISC-RT-000060 The Cisco switch must be configured to have all inactive Layer 3 interfaces disabled. (Manual)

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
processor. Implementing a CoPP policy as shown in the example below is a best
practice method:
Step 1: Configure ACL specific traffic types.

```text
SW1(config)#ip access-list extended CoPP_CRITICAL
SW1(config-ext-nacl)#remark our control plane adjacencies are critical
SW1(config-ext-nacl)#permit ospf host x.x.x.x any
SW1(config-ext-nacl)#permit ospf host x.x.x.x any
SW1(config-ext-nacl)#permit pim host x.x.x.x any
SW1(config-ext-nacl)#permit pim host x.x.x.x any
SW1(config-ext-nacl)#permit igmp any 224.0.0.0 15.255.255.255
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
SW1(config-ext-nacl)#deny icmp any host x.x.x.x fragments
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

Step 2: Configure class-maps referencing each of the ACLs.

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
appropriate bandwidth allowance and policing attributes.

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

Step 4: Apply the policy-map to the control plane.

```text
SW1(config)#control-plane
SW1(config-cp)#service-policy input CONTROL_PLANE_POLICY
SW1(config-cp)#end
```

## 1.6 CISC-RT-000150 The Cisco switch must be configured to have gratuitous ARP disabled on all external interfaces. (Manual)

Level: CAT II

Disable gratuitous ARP as shown in the example below:

```text
SW1(config)#no ip gratuitous-arps
```

## 1.7 CISC-RT-000160 The Cisco switch must be configured to have IP directed broadcast disabled on all interfaces. (Manual)

Level: CAT III

Disable IP directed broadcast on all interfaces as shown in the example below:

```text
SW1(config)#int g0/1
SW1(config-if)#no ip directed-broadcast
SW1(config)#int vlan11
SW1(config-if)#no ip directed-broadcast
```

## 1.8 CISC-RT-000170 The Cisco switch must be configured to have Internet Control Message Protocol (ICMP) unreachable messages disabled on all external interfaces. (Manual)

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

Alternative - DODIN Backbone:
Configure the PE switch to rate limit ICMP unreachable messages as shown in the
example below:
SW1(config)#ip icmp rate-limit unreachable df 100 SW1(config)#ip icmp rate-limit
unreachable 100000 SW1(config)#end
Alternative - Non-DODIN Backbone:
An alternative for non-backbone networks (e.g., enclave, base, camp, etc.) is to filter
messages generated by the switch and silently drop ICMP Administratively Prohibited
and Host Unreachable messages using the following configuration steps:
Step 1: Configure ACL to include ICMP Type 3 Code 1 (Host Unreachable) and Code
13 (Administratively Prohibited) as shown in the example below:
SW1(config)#ip access-list ext ICMP_T3C1C13 SW1(config-ext-nacl)#permit icmp any
any host-unreachable SW1(config-ext-nacl)#permit icmp any any administratively-
prohibited SW1(config-ext-nacl)#exit
Step 2: Create a route-map to forward these ICMP messages to the Null0 interface.
SW1(config)#route-map LOCAL_POLICY SW1(config-route-map)#match ip address
ICMP_T3C1C13 SW1(config-route-map)#set interface Null0 SW1(config-route-
map)#exit
Step 3: Configure no ip unreachables on the Null0 interface.
SW1(config)#int null 0 SW1(config-if)#no ip unreachables SW1(config-if)#exit
Step 4: Apply the policy to filter messages generated by the switch.
SW1(config)#ip local policy route-map LOCAL_POLICY SW1(config)#end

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

## 1.11 CISC-RT-000200 The Cisco switch must be configured to log all packets that have been dropped at interfaces via an access control list (ACL). (Manual)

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
R1(config)#ip access-list extended FILTER_PERIMETER
R1(config-ext-nacl)#permit tcp any any established
R1(config-ext-nacl)#permit tcp host x.12.1.9 host x.12.1.10 eq bgp
R1(config-ext-nacl)#permit tcp host x.12.1.9 eq bgp host x.12.1.10
R1(config-ext-nacl)#permit icmp host x.12.1.9 host x.12.1.10 echo
R1(config-ext-nacl)#permit icmp host x.12.1.9 host x.12.1.10 echo-reply
R1(config-ext-nacl)#permit tcp any host x.12.1.22 eq www
R1(config-ext-nacl)#deny ip any any log-input
R1(config-ext-nacl)#exit
```

Step 2: Apply the ACL inbound on all external interfaces.

```text
R2(config)#int g0/0
R1(config-if)#ip access-group FILTER_PERIMETER in
R1(config-if)#end
```

## 1.20 CISC-RT-000260 The Cisco perimeter switch must be configured to only allow incoming communications from authorized sources to be routed to authorized destinations. (Manual)

Level: CAT II

Configure the switch to allow only incoming communications from authorized sources to
be routed to authorized destinations.

```text
SW1(config)#ip access-list extended FILTER_PERIMETER
SW1(config-ext-nacl)#permit udp host x.12.1.9 host x.12.1.21 eq ntp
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
example below to restrict traffic in accordance with the guidelines contained in DoD
Instruction 8551.1.

```text
SW1(config)#ip access-list extended EXTERNAL_ACL_INBOUND
SW1(config-ext-nacl)#permit tcp any any established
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

```text
SW1(config)#int g0/2
SW1(config-if)#ip access-group EXTERNAL_ACL_OUTBOUND out
```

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
shown in the example below. SW1(config)#ipv6 access-list FILTER_IPV6 SW1(config-
ipv6-acl)#permit ipv6 any host 2001:DB8::0:1:1:1234 routing-type 2 SW1(config-ipv6-
acl)#deny ipv6 any any routing log SW1(config-ipv6-acl)#permit … … … … SW1(config-
ipv6-acl)#deny ipv6 any any log SW1(config-ipv6-acl)#exit SW1(config)#int g1/0
SW1(config-if)#ipv6 traffic-filter FILTER_IPV6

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
Step 1: Configure an ingress ACL as shown in the example below:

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

Step 2: Configure an egress ACL as shown in the example below:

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

## 1.40 CISC-RT-000660 The Cisco PE switch providing MPLS Layer 2 Virtual Private Network (L2VPN) services must be configured to authenticate targeted Label Distribution Protocol (LDP) sessions used to exchange virtual circuit (VC) information using a FIPS-approved message authentication code algorithm. (Manual)

Level: CAT II

The severity level can be downgraded to a CAT III if the switch is configured to
authenticate targeted LDP sessions using MD5 as shown in the example below:

```text
SW1(config)#mpls ldp neighbor 10.1.1.2 password xxxxxxxx
```

## 1.41 CISC-RT-000730 The Cisco PE switch must be configured to block any traffic that is destined to the IP core infrastructure. (Manual)

Level: CAT I

Configure protection for the IP core to be implemented at the edges by blocking any
traffic with a destination address assigned to the IP core infrastructure.
Step 1: Configure an ingress ACL to discard and log packets destined to the IP core
address space.
SW2(config)#ip access-list extended BLOCK_TO_CORE SW2(config-ext-nacl)#deny ip
any 10.1.x.0 0.0.255.255 log-input SW2(config-ext-nacl)#exit
Step 2: Apply the ACL inbound to all external or CE-facing interfaces.
SW2(config)#int SW1(config)#int g0/2 SW2(config-if)#ip access-group
BLOCK_TO_CORE in SW2(config-if)#end

## 1.42 CISC-RT-000740 The Cisco PE switch must be configured with Unicast Reverse Path Forwarding (uRPF) loose mode enabled on all CE-facing interfaces. (Manual)

Level: CAT II

Configure uRPF loose mode on all CE-facing interfaces as shown in the example
below:

```text
SW2(config)#int SW1(config)#int g0/2
SW2(config-if)#ip verify unicast source reachable-via any
SW2(config-if)#end
```

## 1.43 CISC-RT-000750 The Cisco PE switch must be configured to ignore or drop all packets with any IP options. (Automated)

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

## 1.44 CISC-RT-000760 The Cisco PE switch must be configured to enforce a Quality-of-Service (QoS) policy to provide preferred treatment for mission-critical applications. (Manual)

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

## 1.45 CISC-RT-000770 The Cisco P switch must be configured to enforce a Quality-of-Service (QoS) policy to provide preferred treatment for mission-critical applications. (Manual)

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

## 1.46 CISC-RT-000780 The Cisco switch must be configured to enforce a Quality-of-Service (QoS) policy to limit the effects of packet flooding denial-of-service (DoS) attacks. (Manual)

Level: CAT II

Step 1: Configure a class-map for the SCAVENGER class.

```text
SW1(config)#class-map match-all SCAVENGER
SW1(config-cmap)#match ip dscp cs1
```

Step 2: Add the SCAVENGER class to the policy-map as shown in the example below:

```text
SW1(config)#policy-map QOS_POLICY
SW1(config-pmap-c)#no class class-default
SW1(config-pmap)#class SCAVENGER
SW1(config-pmap-c)#bandwidth percent 5
SW1(config-pmap-c)#class class-default
SW1(config-pmap-c)#bandwidth percent 10
SW1(config-pmap-c)#end
```

## 1.47 CISC-RT-000790 The Cisco multicast switch must be configured to disable Protocol Independent Multicast (PIM) on all interfaces that are not required to support multicast routing. (Manual)

Level: CAT II

Document all enabled interfaces for PIM in the network's multicast topology diagram.
Disable support for PIM on interfaces that are not required to support it.

```text
SW1(config)#int g1/1
SW1(config-if)#no ip pim sparse-mode
```

## 1.48 CISC-RT-000800 The Cisco multicast switch must be configured to bind a Protocol Independent Multicast (PIM) neighbor filter to interfaces that have PIM enabled. (Manual)

Level: CAT II

Configure neighbor ACLs to only accept PIM control plane traffic from documented PIM
neighbors. Bind neighbor ACLs to all PIM-enabled interfaces.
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

## 1.49 CISC-RT-000810 The Cisco multicast edge switch must be configured to establish boundaries for administratively scoped multicast traffic. (Manual)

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

## 1.50 CISC-RT-000860 The Cisco multicast Designated switch (DR) must be configured to filter the Internet Group Management Protocol (IGMP) and Multicast Listener Discovery (MLD) Report messages to allow hosts to join only multicast groups that have been approved by the organization. (Manual)

Level: CAT III

Configure the DR to filter the IGMP or MLD Membership Report messages to allow
hosts to join only multicast groups that have been approved.
Step 1: Configure the ACL to filter IGMP Membership Report messages as shown in the
example below:

```text
SW2(config)#ip access-list standard IGMP_JOIN_FILTER
SW2(config-std-nacl)#deny 239.8.0.0 0.0.255.255
SW2(config-std-nacl)#permit any
SW2(config-std-nacl)#exit
```

Step 2: Apply the filter to all host-facing Layer 3 and VLAN interfaces.

```text
SW2(config)#int vlan3
SW2(config-if)#ip igmp access-group IGMP_JOIN_FILTER
```

## 1.51 CISC-RT-000870 The Cisco multicast Designated switch (DR) must be configured to filter the Internet Group Management Protocol (IGMP) and Multicast Listener Discovery (MLD) Report messages to allow hosts to join a multicast group only from sources that have been approved by the organization. (Manual)

Level: CAT II

Configure the DR to filter the IGMP and MLD report messages to allow hosts to join only
multicast groups from sources that have been approved as shown in the example
below:

```text
SW2(config)#ip access-list extended IGMP_JOIN_FILTER
SW2(config-ext-nacl)#deny ip any 232.8.0.0 0.0.255.255
SW2(config-ext-nacl)#permit ip x.0.0.0 0.255.255.255 any
SW2(config-ext-nacl)#deny ip any any
SW2(config-ext-nacl)#exit
```

Step 2: Apply the filter to all host-facing Layer 3 and VLAN interfaces.

```text
SW2(config)#int vlan3
SW2(config-if)#ip igmp access-group IGMP_JOIN_FILTER
```

## 1.52 CISC-RT-000880 The Cisco multicast Designated switch (DR) must be configured to limit the number of mroute states resulting from Internet Group Management Protocol (IGMP) and Multicast Listener Discovery (MLD) Host Membership Reports. (Manual)

Level: CAT II

Configure the DR on a global or interface basis to limit the number of mroute states
resulting from IGMP or MLD membership reports.

```text
SW2(config)#int vlan3
SW2(config-if)#ip igmp limit 2
```

## 1.53 CISC-RT-000890 The Cisco multicast Designated switch (DR) must be configured to set the shortest-path tree (SPT) threshold to infinity to minimalize source-group (S, G) state within the multicast topology where Any Source Multicast (ASM) is deployed. (Automated)

Level: CAT II

Configure the DR to increase the SPT threshold or set it to infinity to minimalize (S, G)
state within the multicast topology where ASM is deployed.

```text
SW2(config)#ip pim spt-threshold infinity
```
