# Remediation steps - CIS Cisco IOS XE Router RTR STIG Benchmark v1.1.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 CISC-RT-000050 The Cisco router must be configured to enable routing protocol authentication using FIPS 198-1 algorithms with keys not exceeding 180 days of lifetime. (Manual)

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

## 1.2 CISC-RT-000010 The Cisco router must be configured to enforce approved authorizations for controlling the flow of information within the network based on organization-defined information flow control policies. (Manual)

Level: CAT II

This requirement is not applicable for the DODIN Backbone.
Configure ACLs to allow or deny traffic for specific source and destination addresses as
well as ports and protocols between various subnets as required. The commands used
below were used to create the configuration as shown in the check content.

```text
R5(config)#ip access-list extended FILTER_SERVER_TRAFFIC
R5(config-ext-nacl)#permit tcp any x101.23.0 0.0.0.255 eq 515 631 9100
R5(config-ext-nacl)#permit tcp any 10.1.24.0 0.0.0.255 eq 1433 1434 4022
R5(config-ext-nacl)#permit icmp any any
R5(config-ext-nacl)#permit ospf any any
R5(config-ext-nacl)#deny ip any any
R5(config-ext-nacl)#exit
R5(config)#interface GigabitEthernet1/1
R5(config-if)#ip access-group FILTER_SERVER_TRAFFIC in
```

## 1.3 CISC-RT-000060 The Cisco router must be configured to have all inactive interfaces disabled. (Manual)

Level: CAT III

Disable all inactive interfaces as shown below:

```text
R4(config)#interface GigabitEthernet3
R4(config-if)#shutdown
R4(config)#interface GigabitEthernet4
R4(config-if)#shutdown
```

## 1.4 CISC-RT-000090 The Cisco router must not be configured to have any zero-touch deployment feature enabled when connected to an operational network. (Manual)

Level: CAT II

Disable configuration auto-loading if enabled using the following commands:

```text
R8(config)#no boot network
R8(config)#no service config
```

Disable CNS zero-touch deployment if enabled as shown in the example below:

```text
R2(config)#no cns config initial
R2(config)#no cns exec
R2(config)#no cns image
R2(config)#no cns trusted-server config x.x.x.x
R2(config)#no cns trusted-server image x.x.x.x
```

## 1.5 CISC-RT-000120 The Cisco router must be configured to protect against or limit the effects of denial-of-service (DoS) attacks by employing control plane protection. (Manual)

Level: CAT I

Configure the Cisco router to protect against known types of DoS attacks on the route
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

## 1.6 CISC-RT-000150 The Cisco router must be configured to have Gratuitous ARP disabled on all external interfaces. (Manual)

Level: CAT II

Disable gratuitous ARP as shown in the example below:

```text
R5(config)#no ip gratuitous-arps
```

## 1.7 CISC-RT-000160 The Cisco router must be configured to have IP directed broadcast disabled on all interfaces. (Manual)

Level: CAT III

Disable IP directed broadcast on all interfaces as shown in the example below:

```text
R4(config)#int g0/1
R4(config-if)#no ip directed-broadcast
```

## 1.8 CISC-RT-000170 The Cisco router must be configured to have Internet Control Message Protocol (ICMP) unreachable messages disabled on all external interfaces. (Manual)

Level: CAT II

Step 1: Disable ip unreachables on all external interfaces.

```text
R4(config)#int g0/1
R4(config-if)#no ip unreachables
```

Step 2: Disable ip unreachables on the Null0 interface if it is used to backhole packets.

```text
R4(config-if)#int null 0
R4(config-if)#no ip unreachables
```

Alternative – DODIN Backbone:
Configure the PE router to rate limit ICMP unreachable messages as shown in the
example below:

```text
R4(config)#ip icmp rate-limit unreachable df 100
R4(config)#ip icmp rate-limit unreachable 100000
R4(config)#end
```

Alternative – Non DODIN Backbone.
An alternative for non-backbone networks (i.e. enclave, base, camp, etc.) is to filter
messages generated by the router and silently drop ICMP Administratively Prohibited
and Host Unreachable messages using the following configuration steps:
Step 1: Configure ACL to include ICMP Type 3 Code 1 (Host Unreachable) and Code
13 (Administratively Prohibited) as shown in the example below:

```text
R2(config)#ip access-list ext ICMP_T3C1C13
R2(config-ext-nacl)#permit icmp any any host-unreachable
R2(config-ext-nacl)#permit icmp any any administratively-prohibited
R2(config-ext-nacl)#exit
```

Step 2: Create a route map to forward these ICMP messages to the Null0 interface.

```text
R2(config)#route-map LOCAL_POLICY
R2(config-route-map)#match ip address ICMP_T3C1C13
R2(config-route-map)#set interface Null0
R2(config-route-map)#exit
```

Step 3: Configure no ip unreachables on the Null0 interface.

```text
R2(config)#int null 0
R2(config-if)#no ip unreachables
R2(config-if)#exit
```

Step 4: Apply the policy to filter messages generated by the router.

```text
R2(config)#ip local policy route-map LOCAL_POLICY
R2(config)#end
```

## 1.9 CISC-RT-000180 The Cisco router must be configured to have Internet Control Message Protocol (ICMP) mask reply messages disabled on all external interfaces. (Manual)

Level: CAT II

Disable ip mask-reply on all external interfaces as shown below:

```text
R4(config)#int g0/1
R4(config-if)#no ip mask-reply
```

## 1.10 CISC-RT-000190 The Cisco router must be configured to have Internet Control Message Protocol (ICMP) redirect messages disabled on all external interfaces. (Manual)

Level: CAT II

Disable ICMP redirects on all external interfaces as shown in the example below:

```text
R4(config)#int g0/1
R4(config-if)#no ip redirects
```

## 1.11 CISC-RT-000200 The Cisco router must be configured to log all packets that have been dropped at interfaces via ACL. (Manual)

Level: CAT III

Configure ACLs to log packets that are dropped as shown in the example below:

```text
R5(config)#ip access-list extended INGRESS_FILTER
…
…
…
R5(config-ext-nacl)#deny ip any any log
```

## 1.12 CISC-RT-000210 The Cisco router must be configured to produce audit records containing information to establish where the events occurred. (Manual)

Level: CAT II

Configure the router to log events containing information to establish where the events
occurred as shown in the example below:

```text
R5(config)#ip access-list extended INGRESS_FILTER
…
…
…
R5(config-ext-nacl)#deny ip any any log-input
```

## 1.13 CISC-RT-000220 The Cisco router must be configured to produce audit records containing information to establish the source of the events. (Manual)

Level: CAT II

Configure the router to log events containing information to establish where the events
occurred as shown in the example below:

```text
R5(config)#ip access-list extended INGRESS_FILTER
…
…
…
R5(config-ext-nacl)#deny ip any any log-input
```

## 1.14 CISC-RT-000230 The Cisco router must be configured to disable the auxiliary port unless it is connected to a secured modem providing encryption and authentication. (Automated)

Level: CAT III

Disable the auxiliary port.

```text
R2(config)#line aux 0
R2(config-line)#no exec
R2(config-line)#transport input none
```

## 1.15 CISC-RT-000235 The Cisco router must be configured to have Cisco Express Forwarding enabled. (Manual)

Level: CAT II

Enable CEF

```text
IPv4 Example: ip cef
IPv6 Example: ipv6 cef
```

## 1.16 CISC-RT-000236 The Cisco router must be configured to advertise a hop limit of at least 32 in Router Advertisement messages for IPv6 stateless auto-configuration deployments. (Automated)

Level: CAT III

Configure the router to advertise a hop limit of at least 32 in Router Advertisement
messages.

```text
R1(config)#ipv6 hop-limit 128
```

## 1.17 CISC-RT-000237 The Cisco router must not be configured to use IPv6 Site Local Unicast addresses. (Manual)

Level: CAT II

Configure the router using only authorized IPv6 addresses.

## 1.18 CISC-RT-000240 The Cisco perimeter router must be configured to deny network traffic by default and allow network traffic by exception. (Manual)

Level: CAT I

This requirement is not applicable for the DODIN Backbone.
Step 1: Configure an inbound ACL to deny all other traffic by default as shown in the
example below:

```text
R1(config)#ip access-list extended EXTERNAL_ACL
R1(config-ext-nacl)#permit tcp any any established
R1(config-ext-nacl)#permit tcp host x.11.1.1 eq bgp host x.11.1.2
R1(config-ext-nacl)#permit tcp host x.11.1.1 host x.11.1.2 eq bgp
R1(config-ext-nacl)#permit icmp host x.11.1.1 host x.11.1.2 echo
R1(config-ext-nacl)#permit icmp host x.11.1.1 host x.11.1.2 echo-reply
…
…
…
R1(config-ext-nacl)#deny ip any any log-input
```

Step 2: Apply the ingress filter to all external interfaces.

```text
R1(config)#int g0/2
R1(config-if)#ip access-group EXTERNAL_ACL in
```

## 1.19 CISC-RT-000250 The Cisco perimeter router must be configured to enforce approved authorizations for controlling the flow of information between interconnected networks in accordance with applicable policy. (Manual)

Level: CAT II

This requirement is not applicable for the DODIN Backbone.
Step 1: Configure an ACL to allow or deny traffic as shown in the example below.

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
R1(config-if)#ip access-group  FILTER_PERIMETER in
```

## 1.20 CISC-RT-000260 The Cisco perimeter router must be configured to only allow incoming communications from authorized sources to be routed to authorized destinations. (Manual)

Level: CAT II

This requirement is not applicable for the DODIN Backbone.
Configure the router to allow only incoming communications from authorized sources to
be routed to authorized destinations.

```text
R1(config)#ip access-list extended FILTER_PERIMETER
R1(config-ext-nacl)#nn permit udp host x.12.1.9 host x.12.1.21 eq ntp
R1(config-ext-nacl)#end
```

## 1.21 CISC-RT-000270 The Cisco perimeter router must be configured to block inbound packets with source Bogon IP address prefixes. (Manual)

Level: CAT II

This requirement is not applicable for the DODIN Backbone.
Configure the perimeter to block inbound packets with Bogon source addresses.
Step 1: Configure an ACL containing the current Bogon prefixes as shown below:

```text
R5(config)#ip access-list extended FILTER_PERIMETER
R5(config-ext-nacl)#deny ip 0.0.0.0 0.255.255.255 any log-input
R5(config-ext-nacl)#deny ip 10.0.0.0 0.255.255.255 any log-input
R5(config-ext-nacl)#deny ip 100.64.0.0 0.63.255.255 any log-input
R5(config-ext-nacl)#deny ip 127.0.0.0 0.255.255.255 any log-input
R5(config-ext-nacl)#deny ip 169.254.0.0 0.0.255.255 any log-input
R5(config-ext-nacl)#deny ip 172.16.0.0 0.15.255.255 any log-input
R5(config-ext-nacl)#deny ip 192.0.0.0 0.0.0.255 any log-input
R5(config-ext-nacl)#deny ip 192.0.2.0 0.0.0.255 any log-input
R5(config-ext-nacl)#deny ip 192.168.0.0 0.0.255.255 any log-input
R5(config-ext-nacl)#deny ip 198.18.0.0 0.1.255.255 any log-input
R5(config-ext-nacl)#deny ip 198.51.100.0 0.0.0.255 any log-input
R5(config-ext-nacl)#deny ip 203.0.113.0 0.0.0.255 any log-input
R5(config-ext-nacl)#deny ip 224.0.0.0 31.255.255.255 any log-input
R5(config-ext-nacl)#deny ip 240.0.0.0 15.255.255.255 any log-input
R5(config-ext-nacl)#permit tcp any any established
R5(config-ext-nacl)#permit tcp host x.12.1.9 host x.12.1.10 eq bgp
R5(config-ext-nacl)#permit tcp host x.12.1.9 eq bgp host x.12.1.10
R5(config-ext-nacl)#permit icmp host x.12.1.9 host x.12.1.10 echo
R5(config-ext-nacl)#permit icmp host x.12.1.9 host x.12.1.10 echo-reply
…
…
…
R5(config-ext-nacl)#deny ip any any log-input
R5(config-ext-nacl)#end
```

Step 2: Apply the ACL inbound on all external interfaces.

```text
R2(config)#int g0/0
R1(config-if)#ip access-group  FILTER_PERIMETER in
R1(config-if)#end
```

## 1.22 CISC-RT-000280 The Cisco perimeter router must be configured to protect an enclave connected to an alternate gateway by using an inbound filter that only permits packets with destination addresses within the sites address space. (Manual)

Level: CAT I

This requirement is not applicable for the DODIN Backbone.
Configure the ingress ACL of the perimeter router connected to an alternate gateway to
only permit packets with destination addresses of the site's NIPRNet address space or a
destination address belonging to the address block assigned by the alternate gateway
network service provider as shown in the example below:

```text
R5(config)#ip access-list extended FILTER_ISP
R5(config-ext-nacl)#permit tcp any any established
R5(config-ext-nacl)#permit icmp host x.12.1.16 host x.12.1.17 echo
R5(config-ext-nacl)#permit icmp host x.12.1.16 host x.12.1.17 echo-reply
R5(config-ext-nacl)#permit tcp any host x.12.1.22 eq www
R5(config-ext-nacl)#permit tcp any host x.12.1.23 eq www
R5(config-ext-nacl)#permit 50 any host x.12.1.24
R5(config-ext-nacl)#permit 51 any host x.12.1.24
R5(config-ext-nacl)#deny ip any any log-input
R5(config-ext-nacl)#end
```

## 1.23 CISC-RT-000290 The Cisco perimeter router must be configured to not be a Border Gateway Protocol (BGP) peer to an alternate gateway service provider. (Manual)

Level: CAT I

This requirement is not applicable for the DODIN Backbone.
Remove any BGP neighbors belonging to the alternate gateway service provider and
configure a static route to forward Internet bound traffic to the alternate gateway as
shown in the example below:

```text
R5(config)#ip route 0.0.0.0 0.0.0.0 x.22.1.14
```

## 1.24 CISC-RT-000300 The Cisco perimeter router must be configured to not redistribute static routes to an alternate gateway service provider into BGP or an Interior Gateway Protocol (IGP) peering with the NIPRNet or to other autonomous systems. (Manual)

Level: CAT III

This requirement is not applicable for the DODIN Backbone.
Configure the router so that static routes are not redistributed to an alternate gateway
into either a BGP or any IGP peering with the NIPRNet or to any other autonomous
systems. This can be done by excluding that route in the route-map as shown in the
example below:
Step 1: Configure a prefix list for any static routes with the alternate gateway as the
next-hop address.

```text
R5(config)#ip prefix-list ISP_PREFIX permit x.x.x.0/24
```

Step 2: Configure a route map that will deny the state routes to the ISP.

```text
R5(config)#route-map FILTER_ISP_STATIC deny 10
R5(config-route-map)#match ip address prefix-list ISP_PREFIX
R5(config-route-map)#exit
R5(config)#route-map FILTER_ISP_STATIC permit 20
R5(config-route-map)#exit
```

Step 3: Apply the route-map to the IGP and BGP redistribute static commands as
shown in the EIGRP example.

```text
R5(config)#router eigrp 1
R5(config-router)#redistribute static route-map FILTER_ISP_STATIC
```

## 1.25 CISC-RT-000310 The Cisco perimeter router must be configured to restrict it from accepting outbound IP packets that contain an illegitimate address in the source address field via egress filter or by enabling Unicast Reverse Path Forwarding (uRPF). (Manual)

Level: CAT I

This requirement is not applicable for the DODIN Backbone.
Configure the router to ensure that an egress ACL or uRPF is configured on internal
interfaces to restrict the router from accepting any outbound IP packet that contains an
illegitimate address in the source field. The example below enables uRPF.

```text
R5(config)#int g0/1
R5(config-if)#ip verify unicast source reachable-via rx
```

## 1.26 CISC-RT-000320 The Cisco perimeter router must be configured to filter traffic destined to the enclave in accordance with the guidelines contained in DoD Instruction 8551.1. (Manual)

Level: CAT II

This requirement is not applicable for the DODIN Backbone.
Configure the router to use an inbound ACL on all external interfaces as shown in the
example below to restrict traffic in accordance with the guidelines contained in DOD
Instruction 8551.1.

```text
R1(config)#ip access-list extended EXTERNAL_ACL_INBOUND
R1(config-ext-nacl)#permit tcp any any established
R1(config-ext-nacl)#permit tcp host x.11.1.1 eq bgp host x.11.1.2
R1(config-ext-nacl)#permit tcp host x.11.1.1 host x.11.1.2 eq bgp
R1(config-ext-nacl)#permit icmp host x.11.1.1 host x.11.1.2 echo
R1(config-ext-nacl)#permit icmp host x.11.1.1 host x.11.1.2 echo-reply
…
…    < must be in accordance with DoD Instruction 8551.1>
…
R1(config-ext-nacl)#deny ip any any log-input
R1(config-ext-nacl)#exit
R1(config)#int g0/2
R1(config-if)#ip access-group EXTERNAL_ACL_INBOUND in
```

## 1.27 CISC-RT-000330 The Cisco perimeter router must be configured to filter ingress traffic at the external interface on an inbound direction. (Manual)

Level: CAT II

This requirement is not applicable for the DODIN Backbone.
Configure the router to use an inbound ACL on all external interfaces as shown in the
example below:

```text
R1(config)#int g0/2
R1(config-if)#ip access-group EXTERNAL_ACL_INBOUND in
```

## 1.28 CISC-RT-000340 The Cisco perimeter router must be configured to filter egress traffic at the internal interface on an inbound direction. (Manual)

Level: CAT II

This requirement is not applicable for the DODIN Backbone.
Configure the router to use an inbound ACL on all internal interfaces as shown in the
example below:

```text
R5(config)#int g0/2
R5(config-if)#ip access-group EGRESS_FILTER in
```

## 1.29 CISC-RT-000350 The Cisco perimeter router must be configured to block all packets with any IP options. (Manual)

Level: CAT II

This requirement is not applicable for the DODIN Backbone.
Configure the router to drop all packets with IP options.

```text
R1(config)#ip access-list extended EXTERNAL_ACL
R1(config-ext-nacl)#15 deny ip any any option any-options
```

## 1.30 CISC-RT-000360 The Cisco perimeter router must be configured to have Link Layer Discovery Protocol (LLDP) disabled on all external interfaces. (Manual)

Level: CAT III

Disable LLDP transmit on all external interfaces as shown in the example below:

```text
R5(config)#int g0/1
R5(config-if)#no lldp transmit
```

## 1.31 CISC-RT-000370 The Cisco perimeter router must be configured to have Cisco Discovery Protocol (CDP) disabled on all external interfaces. (Manual)

Level: CAT III

This requirement is not applicable for the DODIN Backbone.
Disable CDP on all external interfaces via no cdp enable command or disable CDP
globally via no cdp run command.

## 1.32 CISC-RT-000390 The Cisco perimeter router must be configured to block all outbound management traffic. (Manual)

Level: CAT II

This requirement is not applicable for the DODIN Backbone.
Configure the perimeter router of the managed network with an outbound ACL on the
egress interface to block all management traffic.
Step 1: Configure an ACL to block egress management traffic.

```text
R5(config)#ip access-list extended EXTERNAL_ACL_OUTBOUND
R5(config-ext-nacl)#deny tcp any any eq tacacs log-input
R5(config-ext-nacl)#deny tcp any any eq 22 log-input
R5(config-ext-nacl)#deny udp any any eq snmp log-input
R5(config-ext-nacl)#deny udp any any eq snmptrap log-input
R5(config-ext-nacl)#deny udp any any eq syslog log-input
R5(config-ext-nacl)#permit tcp any any eq www
R5(config-ext-nacl)#deny ip any any log-input
R5(config-ext-nacl)#exit
```

Note: Permit commands would be configured to allow applicable outbound traffic. The
example above is allowing web traffic.
Step 2: Configure the external interfaces with the outbound ACL.

```text
R1(config)#int g0/2
R1(config-if)#ip access-group EXTERNAL_ACL_OUTBOUND out
```

## 1.33 CISC-RT-000380 The Cisco perimeter router must be configured to have Proxy ARP disabled on all external interfaces. (Manual)

Level: CAT II

This requirement is not applicable for the DODIN Backbone.
Disable Proxy ARP on all external interfaces as shown in the example below:

```text
R2(config)#int g0/1
R2(config-if)#no ip proxy-arp
```

## 1.34 CISC-RT-000391 The Cisco perimeter router must be configured to suppress Router Advertisements on all external IPv6-enabled interfaces. (Manual)

Level: CAT II

Configure the router to suppress Router Advertisements on all external IPv6-enabled
interfaces as shown in the example below.

```text
R1(config)#int g1/0
R1(config-if)#ipv6 nd ra suppress
R1(config-if)#end
```

## 1.35 CISC-RT-000392 The Cisco perimeter router must be configured to drop IPv6 undetermined transport packets. (Manual)

Level: CAT II

Configure the router to drop IPv6 undetermined transport packets as shown in the
example below.

```text
R1(config)#ipv6 access-list FILTER_IPV6
R1(config-ipv6-acl)#deny ipv6 any any undetermined-transport log
R1(config-ipv6-acl)#permit ipv6 …
…
…
…
R1(config-ipv6-acl)#deny ipv6 any any log
R1(config-ipv6-acl)#exit
R1(config)#int g1/0
R1(config-if)#ipv6 traffic-filter FILTER_IPV6 in
```

## 1.36 CISC-RT-000393 The Cisco perimeter router must be configured drop IPv6 packets with a Routing Header type 0, 1, or 3–255. (Manual)

Level: CAT II

Configure the router to drop IPv6 packets with Routing Header of type 0, 1, or 3-255 as
shown in the example below.

```text
R1(config)#ipv6 access-list FILTER_IPV6
R1(config-ipv6-acl)#permit ipv6 any host 2001:DB8::0:1:1:1234 routing-type 2
R1(config-ipv6-acl)#deny ipv6 any any routing log
R1(config-ipv6-acl)#permit …
…
…
…
R1(config-ipv6-acl)#deny ipv6 any any log
R1(config-ipv6-acl)#exit
R1(config)#int g1/0
R1(config-if)#ipv6 traffic-filter FILTER_IPV6
```

## 1.37 CISC-RT-000394 The Cisco perimeter router must be configured to drop IPv6 packets containing a Hop-by-Hop header with invalid option type values. (Manual)

Level: CAT II

Drop IPv6 packets containing a Hop-by-Hop header as shown in the example below.

```text
R1(config)#ipv6 access-list FILTER_IPV6
R1(config-ipv6-acl)#deny hbh any any dest-option-type 4 log
R1(config-ipv6-acl)#deny hbh any any dest-option-type 195 log
R1(config-ipv6-acl)#deny hbh any any dest-option-type home-address log
R1(config-ipv6-acl)# permit ipv6 …
…
…
…
R1(config-ipv6-acl)#deny ipv6 any any log
R1(config-ipv6-acl)#exit
R1(config)#int g1/0
R1(config-if)#ipv6 traffic-filter FILTER_IPV6
R1(config-if)#end
```

## 1.38 CISC-RT-000395 The Cisco perimeter router must be configured to drop IPv6 packets containing a Destination Option header with invalid option type values. (Manual)

Level: CAT II

Configure the router to drop IPv6 packets containing a Destination Option header with
option type values of 0x05 (Router Alert) or 0xC2 (Jumbo Payload) as shown in the
example below.

```text
R1(config)#ipv6 access-list FILTER_IPV6
R1(config-ipv6-acl)#deny 60 any any dest-option-type 5 log
R1(config-ipv6-acl)#deny 60 any any dest-option-type 194 log
R1(config-ipv6-acl)#permit …
…
…
…
R1(config-ipv6-acl)#deny ipv6 any any log
R1(config-ipv6-acl)#exit
R1(config)#int g1/0
R1(config-if)#ipv6 traffic-filter FILTER_IPV6
R1(config-if)#end
```

## 1.39 CISC-RT-000396 The Cisco perimeter router must be configured to drop IPv6 packets containing an extension header with the Endpoint Identification option. (Manual)

Level: CAT II

Configure the router to drop IPv6 packets containing an option type values of 0x8A
(Endpoint Identification) regardless of whether it appears in a Hop-by-Hop or
Destination Option header as shown in the example below.

```text
R1(config)#ipv6 access-list FILTER_IPV6
R1(config-ipv6-acl)#deny any any dest-option-type 138 log
R1(config-ipv6-acl)#permit ipv6 …
…
…
…
R1(config-ipv6-acl)# deny ipv6 any any log
R1(config-ipv6-acl)#exit
R1(config)#int g1/0
R1(config-if)#ipv6 traffic-filter FILTER_IPV6
R1(config-if)#end
```

## 1.40 CISC-RT-000397 The Cisco perimeter router must be configured to drop IPv6 packets containing the NSAP address option within Destination Option header. (Manual)

Level: CAT II

Configure the router to to drop IPv6 packets containing the NSAP address option within
Destination Option header as shown in the example below.

```text
R1(config)#ipv6 access-list FILTER_IPV6
R1(config-ipv6-acl)#deny 60 any any dest-option-type 195 log
R1(config-ipv6-acl)#permit …
…
…
…
R1(config-ipv6-acl)# deny ipv6 any any log
R1(config-ipv6-acl)#exit
R1(config)#int g1/0
R1(config-if)#ipv6 traffic-filter FILTER_IPV6
R1(config-if)#end
```

## 1.41 CISC-RT-000398 The Cisco perimeter router must be configured to drop IPv6 packets containing a Hop-by-Hop or Destination Option extension header with an undefined option type. (Manual)

Level: CAT II

Configure the router to drop all inbound IPv6 packets containing an undefined option
type value regardless of whether they appear in a Hop-by-Hop or Destination Option
header as shown in the example below.

```text
R1(config)#ipv6 access-list FILTER_IPV6
R1(config-ipv6-acl)#deny any any dest-option-type 2
R1(config-ipv6-acl)#deny any any dest-option-type 3
R1(config-ipv6-acl)#deny any any dest-option-type 6
R1(config-ipv6-acl)#deny any any dest-option-type 9
R1(config-ipv6-acl)#deny any any dest-option-type 10
R1(config-ipv6-acl)#deny any any dest-option-type 11
R1(config-ipv6-acl)#deny any any dest-option-type 12
R1(config-ipv6-acl)#deny any any dest-option-type 13
R1(config-ipv6-acl)#deny any any dest-option-type 14
R1(config-ipv6-acl)#deny any any dest-option-type 16
 …
R1(config-ipv6-acl)#deny any any dest-option-type 34
R1(config-ipv6-acl)#deny any any dest-option-type 36
R1(config-ipv6-acl)#deny any any dest-option-type 37
R1(config-ipv6-acl)#deny any any dest-option-type 39
…
R1(config-ipv6-acl)#deny any any dest-option-type 47
R1(config-ipv6-acl)#deny any any dest-option-type 49
…
R1(config-ipv6-acl)#deny any any dest-option-type 255
R1(config-ipv6-acl)#permit …
…
…
…
R1(config-ipv6-acl)#deny ipv6 any any log
R1(config-ipv6-acl)#exit
R1(config)#int g1/0
R1(config-if)#ipv6 traffic-filter FILTER_IPV6
```

## 1.42 CISC-RT-000400 The Cisco out-of-band management (OOBM) gateway router must be configured to transport management traffic to the Network Operations Center (NOC) via dedicated circuit, MPLS/VPN service, or IPsec tunnel. (Manual)

Level: CAT II

This requirement is not applicable for the DODIN Backbone.
Ensure that a dedicated circuit, MPLS/VPN service, or IPsec tunnel is deployed to
transport management traffic between the managed network and the NOC. If an IPsec
tunnel is to be used, the steps below can be used as a guideline.
Step 1: Configure the ACL for the management network as the destination. This ACL
will be defined in the crypto as the interesting traffic to be forwarded into the IPsec
tunnel.

```text
R4(config)#ip access-list extended MGMT_TRAFFIC_ACL
R4(config-ext-nacl)#permit ip 10.1.34.0 0.0.0.255 10.22.2.0 0.0.0.255
R4(config-ext-nacl)#exit
```

Step 2: Create an ISAKMP policy for Phase 1 negotiations.

```text
R4(config)#crypto isakmp policy 10
R4(config-isakmp)#hash sha256
R4(config-isakmp)#authentication pre-share
R4(config-isakmp)#exit
```

Step 3: Specify the pre-shared key and the remote peer address.

```text
R4(config)#crypto isakmp key 0 xxxxxx address x.1.12.1
```

Note: Digital certificates can be utilized as an alternative.
Step 4: Create the IPSec transform set for the data encryption.

```text
R4(config)#crypto ipsec transform-set TRANS_SET ah-sha256-hmac esp-aes
R4(cfg-crypto-trans)#mode tunnel
R4(cfg-crypto-trans)#exit
```

Step 5: Create the crypto map.

```text
R4(config)#crypto map IPSEC_MGMT_MAP 10 ipsec-isakmp
R4(config-crypto-map)#set peer x.1.12.1
R4(config-crypto-map)#match address MGMT_TRAFFIC_ACL
R4(config-crypto-map)#set transform-set TRANS_SET
R4(config-crypto-map)#end
```

Step 6: Apply the crypto map to the external interface.

```text
R4(config)#int g0/2
R4(config-if)#crypto map IPSEC_MGMT_MAP
```

## 1.43 CISC-RT-000410 The Cisco out-of-band management (OOBM) gateway router must be configured to forward only authorized management traffic to the Network Operations Center (NOC). (Manual)

Level: CAT II

This requirement is not applicable for the DODIN Backbone.
Configure ACLs to permit only authorized management traffic into IPsec tunnels or the
OOBM interface used for forwarding management data as shown in the examples
below:
OOBM Link:

```text
R4(config)#ip access-list extended MGMT_TRAFFIC_ACL
R4(config-ext-nacl)#permit tcp 10.1.34.0 0.0.0.255 10.22.2.0 0.0.0.255 eq tacacs
R4(config-ext-nacl)#permit tcp 10.1.34.0 0.0.0.255 10.22.2.0 0.0.0.255 eq 22
R4(config-ext-nacl)#permit udp 10.1.34.0 0.0.0.255 10.22.2.0 0.0.0.255 eq snmp
R4(config-ext-nacl)#permit udp 10.1.34.0 0.0.0.255 10.22.2.0 0.0.0.255 eq snmp-trap
R4(config-ext-nacl)#permit udp 10.1.34.0 0.0.0.255 10.22.2.0 0.0.0.255 eq syslog
R4(config-ext-nacl)#permit icmp 10.1.34.0 0.0.0.255 10.22.22.0 0.0.0.255 echo
R4(config-ext-nacl)#permit icmp 10.1.34.0 0.0.0.255 10.22.22.0 0.0.0.255 echo-reply
R4(config-ext-nacl)#deny   ip any any log-input
R4(config-ext-nacl)#exit
```

IPsec Tunnel:

```text
R4(config)#ip access-list extended MGMT_TRAFFIC_ACL
R4(config-ext-nacl)#permit tcp 10.1.34.0 0.0.0.255 10.22.2.0 0.0.0.255 eq tacacs
R4(config-ext-nacl)#permit tcp 10.1.34.0 0.0.0.255 10.22.2.0 0.0.0.255 eq 22
R4(config-ext-nacl)#permit udp 10.1.34.0 0.0.0.255 10.22.2.0 0.0.0.255 eq snmp
R4(config-ext-nacl)#permit udp 10.1.34.0 0.0.0.255 10.22.2.0 0.0.0.255 eq snmp-trap
R4(config-ext-nacl)#permit udp 10.1.34.0 0.0.0.255 10.22.2.0 0.0.0.255 eq syslog
R4(config-ext-nacl)#permit icmp 10.1.34.0 0.0.0.255 22.22.22.0 0.0.0.255
R4(config-ext-nacl)#exit
```

## 1.44 CISC-RT-000420 The Cisco out-of-band management (OOBM) gateway router must be configured to have separate Interior Gateway Protocol (IGP) instances for the managed network and management network. (Manual)

Level: CAT II

This requirement is not applicable for the DODIN Backbone.
Configure the router to have a separate IGP instance for the management network as
shown in the example below:

```text
R3(config)#router ospf 1 vrf MGMT
R3(config-router)#network 0.0.0.0 0.0.0.0 area 0
R3(config-router)#exit
R3(config)#router ospf 2 vrf PROD
R3(config-router)#network 0.0.0.0 0.0.0.0 area 0
R3(config-router)#end
```

## 1.45 CISC-RT-000430 The Cisco out-of-band management (OOBM) gateway router must be configured to not redistribute routes between the management network routing domain and the managed network routing domain. (Manual)

Level: CAT II

This requirement is not applicable for the DODIN Backbone.
Remove the configuration that imports routes from the managed network into the
management network or vice versa as shown in the example below:

```text
R1(config)#ip vrf MGMT
R1(config-vrf)#no route-target import 8:8
```

## 1.46 CISC-RT-000440 The Cisco out-of-band management (OOBM) gateway router must be configured to block any traffic destined to itself that is not sourced from the OOBM network or the Network Operations Center (NOC). (Manual)

Level: CAT II

This requirement is not applicable for the DODIN Backbone. It is only applicable if the
OOBM gateway router is not a dedicated device to the OOBM backbone.
Step 1: Configure the ACL to only allow traffic to the route processor from the OOBM
backbone and the NOC.

```text
R4(config)#ip access-list extended TRAFFIC_FROM_NOC
R4(config-ext-nacl)#permit ip 10.11.1.0 0.255.255.255 host 10.11.1.8
R4(config-ext-nacl)#permit ip 10.12.1.0 0.255.255.255 host 10.11.1.8
R4(config-ext-nacl)#permit ip 10.11.1.0 0.255.255.255 host 10.13.1.1
R4(config-ext-nacl)#permit ip 10.12.1.0 0.255.255.255 host 10.13.1.1
R4(config-ext-nacl)#deny ip any host 10.11.1.8 log-input
R4(config-ext-nacl)#deny ip any host 10.13.1.1 log-input
R4(config-ext-nacl)#permit ip 10.11.1.0 0.0.0.255 10.13.1.0 0.0.0.255
R4(config-ext-nacl)#permit ip 10.12.1.0 0.0.0.255 10.13.1.0 0.0.0.255
R4(config-ext-nacl)#deny ip any any log-input
```

Step 2: Configure the ACL to only allow traffic to the route processor from the OOBM
LAN.

```text
R4(config)#ip access-list extended TRAFFIC_TO_NOC
R4(config-ext-nacl)#permit ip 10.13.1.0 0.255.255.255 host 10.13.1.1
R4(config-ext-nacl)#permit ip 10.13.1.0 0.255.255.255 host 10.11.1.8
R4(config-ext-nacl)#deny ip any host 10.13.1.1 log-input
R4(config-ext-nacl)#deny ip any host 10.11.1.8 log-input
R4(config-ext-nacl)#permit ip 10.13.1.0 0.255.255.255 10.11.1.0 0.0.0.255
R4(config-ext-nacl)#permit ip 10.13.1.0 0.255.255.255 10.12.1.0 0.0.0.255
R4(config-ext-nacl)#deny ip any any log-input
R4(config-ext-nacl)#exit
```

Step 3: Apply the ACLs configured above to the appropriate OOBM interfaces as shown
in the example below:

```text
R4(config)#int g0/2
R4(config-if)#ip access-group TRAFFIC_FROM_NOC in
R4(config)#int g0/3
R4(config-if)#ip access-group TRAFFIC_TO_NOC in
R4(config-if)#end
```

## 1.47 CISC-RT-000450 The Cisco router must be configured to only permit management traffic that ingresses and egresses the out-of-band management (OOBM) interface. (Manual)

Level: CAT II

If the management interface is not a dedicated OOBM interface, it must be configured
with both an ingress and egress ACL.
Step 1: Configure an ingress ACL a shown in the example below:

```text
R5(config)#ip access-list extended INGRESS_MANAGEMENT_ACL
R5(config-ext-nacl)#permit tcp any host 10.11.1.22 eq tacacs
R5(config-ext-nacl)#permit tcp any host 10.11.1.22 eq 22
R5(config-ext-nacl)#permit udp any host 10.11.1.22 eq snmp
R5(config-ext-nacl)#permit udp any host 10.11.1.22 eq snmptrap
R5(config-ext-nacl)#permit udp any host 10.11.1.22 eq ntp
R5(config-ext-nacl)#permit icmp any host 10.11.1.22
R5(config-ext-nacl)#deny ip any any log-input
R5(config-ext-nacl)#exit
```

Step 2: Configure an egress ACL a shown in the example below:

```text
R5(config)#ip access-list extended EGRESS_MANAGEMENT_ACL
R5(config-ext-nacl)#deny ip any any log-input
R5(config-ext-nacl)#exit
```

Step 3: Apply the ACLs to the OOBM interfaces.

```text
R4(config)#int g0/7
R4(config-if)#ip access-group INGRESS_MANAGEMENT_ACL in
R4(config-if)#ip access-group EGRESS_MANAGEMENT_ACL out
```

## 1.48 CISC-RT-000460 The Cisco router providing connectivity to the Network Operations Center (NOC) must be configured to forward all in-band management traffic via an IPsec tunnel. (Manual)

Level: CAT II

This requirement is not applicable for the DODIN Backbone.
Ensure that all traffic from the managed network to the management network is secured
via IPsec tunnel as shown in the configuration examples below.
Step 1: Configure the ACL for the management network as the destination. This ACL
will be defined in the crypto as the interesting traffic to be forwarded into the IPsec
tunnel.

```text
R4(config)#ip access-list extended MGMT_TRAFFIC_ACL
R4(config-ext-nacl)#permit ip 10.1.34.0 0.0.0.255 10.22.2.0 0.0.0.255
R4(config-ext-nacl)#exit
```

Step 2: Create an ISAKMP policy for Phase 1 negotiations.

```text
R4(config)#crypto isakmp policy 10
R4(config-isakmp)#hash sha256
R4(config-isakmp)#authentication pre-share
R4(config-isakmp)#exit
```

Step 3: Specify the pre-shared key and the remote peer address.

```text
R4(config)#crypto isakmp key 0 xxxxxx address 10.1.12.1
```

Note: Digital certificates can be utilized as an alternative.
Step 4: Create the Phase 2 policy for the data encryption.

```text
R4(config)#crypto ipsec transform-set TRANS_SET ah-sha256-hmac esp-aes
R4(cfg-crypto-trans)#mode tunnel
R4(cfg-crypto-trans)#exit
```

Step 5: Create the crypto map.

```text
R4(config)#crypto map IPSEC_MGMT_MAP 10 ipsec-isakmp
R4(config-crypto-map)#set peer 10.1.12.1
R4(config-crypto-map)#match address MGMT_TRAFFIC_ACL
R4(config-crypto-map)#set transform-set TRANS_SET
R4(config-crypto-map)#end
```

Step 6: Apply the crypto map to the external interface.

```text
R4(config)#int g0/2
R4(config-if)#crypto map IPSEC_MGMT_MAP
```

## 1.49 CISC-RT-000470 The Cisco BGP router must be configured to enable the Generalized TTL Security Mechanism (GTSM). (Manual)

Level: CAT III

Configure TTL security on all external BGP neighbors as shown in the example below:

```text
R1(config)#router bgp xx
R1(config-router)#neighbor x.1.1.9 ttl-security hops 1
R1(config-router)#neighbor x.2.1.7 ttl-security hops 1
```

## 1.50 CISC-RT-000480 The Cisco BGP router must be configured to use a unique key for each autonomous system (AS) that it peers with. (Manual)

Level: CAT II

Configure the router to use unique keys for each AS that it peers with as shown in the
example below:

```text
R1(config)#router bgp xx
R1(config-router)#neighbor x.1.1.9 password yyyyyyyy
R1(config-router)#neighbor x.2.1.7 password zzzzzzzzz
```

## 1.51 CISC-RT-000490 The Cisco BGP router must be configured to reject inbound route advertisements for any Bogon prefixes. (Manual)

Level: CAT II

Configure the router to reject inbound route advertisements for any Bogon prefixes.
Step 1: Configure a prefix list containing the current Bogon prefixes as shown below:

```text
R1(config)#ip prefix-list PREFIX_FILTER deny 0.0.0.0/8 le 32
R1(config)#ip prefix-list PREFIX_FILTER deny 10.0.0.0/8 le 32
R1(config)#ip prefix-list PREFIX_FILTER deny 100.64.0.0/10 le 32
R1(config)#ip prefix-list PREFIX_FILTER deny 127.0.0.0/8 le 32
R1(config)#ip prefix-list PREFIX_FILTER deny 169.254.0.0/16 le 32
R1(config)#ip prefix-list PREFIX_FILTER deny 172.16.0.0/12 le 32
R1(config)#ip prefix-list PREFIX_FILTER deny 192.0.2.0/24 le 32
R1(config)#ip prefix-list PREFIX_FILTER deny 192.88.99.0/24 le 32
R1(config)#ip prefix-list PREFIX_FILTER deny 192.168.0.0/16 le 32
R1(config)#ip prefix-list PREFIX_FILTER deny 198.18.0.0/15 le 32
R1(config)#ip prefix-list PREFIX_FILTER deny 198.51.100.0/24 le 32
R1(config)#ip prefix-list PREFIX_FILTER deny 203.0.113.0/24 le 32
R1(config)#ip prefix-list PREFIX_FILTER deny 224.0.0.0/4 le 32
R1(config)#ip prefix-list PREFIX_FILTER deny 240.0.0.0/4 le 32
R1(config)#ip prefix-list PREFIX_FILTER deny 240.0.0.0/4 le 32
R1(config)#ip prefix-list PREFIX_FILTER permit 0.0.0.0/0 ge 8
```

Step 2: Apply the prefix list filter inbound to each external BGP neighbor as shown in
the example:

```text
R1(config)#router bgp xx
R1(config-router)#neighbor x.1.1.9 prefix-list PREFIX_FILTER in
R1(config-router)#neighbor x.2.1.7 prefix-list PREFIX_FILTER in
```

Route Map Alternative:
Step 1: Configure the route map referencing the configured prefix list above.

```text
R1(config)#route-map FILTER_PREFIX_MAP 10
R1(config-route-map)#match ip address prefix-list PREFIX_FILTER
R1(config-route-map)#exit
```

Step 2: Apply the route-map inbound to each external BGP neighbor as shown in the
example:

```text
R1(config)#router bgp xx
R1(config-router)#neighbor x.1.1.9 route-map FILTER_PREFIX_MAP in
R1(config-router)#neighbor x.2.1.7 route-map FILTER_PREFIX_MAP in
R1(config-router)#end
```

## 1.52 CISC-RT-000500 The Cisco BGP router must be configured to reject inbound route advertisements for any prefixes belonging to the local autonomous system (AS). (Manual)

Level: CAT II

Configure the router to reject inbound route advertisements for any prefixes belonging
to the local AS.
Step 1: Add to the prefix filter list those prefixes belonging to the local autonomous
system.

```text
R1(config)#ip prefix-list PREFIX_FILTER seq 74 deny x.13.1.0/24 le 32
```

Step 2: If not already completed to be compliant with previous requirement, apply the
prefix list filter inbound to each external BGP neighbor as shown in the example.

```text
R1(config)#router bgp xx
R1(config-router)#neighbor x.1.1.9 prefix-list PREFIX_FILTER in
R1(config-router)#neighbor x.2.1.7 prefix-list PREFIX_FILTER in
```

## 1.53 CISC-RT-000510 The Cisco BGP router must be configured to reject inbound route advertisements from a customer edge (CE) router for prefixes that are not allocated to that customer. (Manual)

Level: CAT II

Configure the router to reject inbound route advertisements from each CE router for
prefixes that are not allocated to that customer.
Step 1: Configure a prefix list for each customer containing prefixes belonging to each.

```text
R1(config)#ip prefix-list PREFIX_FILTER_CUST1 permit x.13.1.0/24 le 32
R1(config)#ip prefix-list PREFIX_FILTER_CUST1 deny 0.0.0.0/0 ge 8
R1(config)#ip prefix-list PREFIX_FILTER_CUST2 permit x.13.2.0/24 le 32
R1(config)#ip prefix-list PREFIX_FILTER_CUST2 deny 0.0.0.0/0 ge 8
```

Step 2: Apply the prefix list filter inbound to each CE neighbor as shown in the example.

```text
R1(config)#router bgp xx
R1(config-router)#neighbor x.12.4.14 prefix-list FILTER_PREFIXES_CUST1 in
R1(config-router)#neighbor x.12.4.16 prefix-list FILTER_PREFIXES_CUST2 in
```

## 1.54 CISC-RT-000520 The Cisco BGP router must be configured to reject outbound route advertisements for any prefixes that do not belong to any customers or the local autonomous system (AS). (Manual)

Level: CAT II

Step 1: Configure a prefix list for containing all customer and local AS prefixes as shown
in the example below:

```text
R1(config)#ip prefix-list CE_PREFIX_ADVERTISEMENTS permit x.13.1.0/24 le 32
R1(config)#ip prefix-list CE_PREFIX_ADVERTISEMENTS permit x.13.2.0/24 le 32
R1(config)#ip prefix-list CE_PREFIX_ADVERTISEMENTS permit x.13.3.0/24 le 32
R1(config)#ip prefix-list CE_PREFIX_ADVERTISEMENTS permit x.13.4.0/24 le 32 …
…
…
R1(config)#ip prefix-list CE_PREFIX_ADVERTISEMENTS deny 0.0.0.0/0 ge 8
```

Step 2: Apply the prefix list filter outbound to each CE neighbor as shown in the
example.

```text
R1(config)#router bgp 64512
R1(config-router)#neighbor x.12.4.14 prefix-list CE_PREFIX_ADVERTISEMENTS out
R1(config-router)#neighbor x.12.4.16 prefix-list CE_PREFIX_ADVERTISEMENTS out
```

## 1.55 CISC-RT-000530 The Cisco BGP router must be configured to reject outbound route advertisements for any prefixes belonging to the IP core. (Manual)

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

## 1.56 CISC-RT-000540 The Cisco BGP router must be configured to reject route advertisements from BGP peers that do not list their autonomous system (AS) number as the first AS in the AS_PATH attribute. (Manual)

Level: CAT III

Configure the router to deny updates received from eBGP peers that do not list their AS
number as the first AS in the AS_PATH attribute.

```text
R1(config)#router bgp xx
R1(config-router)#bgp enforce-first-as
```

## 1.57 CISC-RT-000550 The Cisco BGP router must be configured to reject route advertisements from CE routers with an originating AS in the AS_PATH attribute that does not belong to that customer. (Manual)

Level: CAT III

This requirement is not applicable for the DODIN Backbone.
Configure the router to reject updates from CE routers with an originating AS in the
AS_PATH attribute that do not belong to that customer.
Step 1: Configure the as-path ACL as shown in the example below:

```text
R1(config)#ip as-path access-list 10 permit ^yy$
R1(config)#ip as-path access-list 10 deny .*
```

Step 2: Apply the as-path filter inbound as shown in the example below:

```text
R1(config)#router bgp xx
R1(config-router)#neighbor x.1.4.12 filter-list 10 in
```

## 1.58 CISC-RT-000560 The Cisco BGP router must be configured to use the maximum prefixes feature to protect against route table flooding and prefix de-aggregation attacks. (Manual)

Level: CAT II

Configure the router to use the maximum prefixes feature to protect against route table
flooding and prefix de-aggregation attacks as shown in the example below:

```text
R1(config)#router bgp xx
R1(config-router)#neighbor x.1.1.9 maximum-prefix nnnnnnn
R1(config-router)#neighbor x.2.1.7 maximum-prefix nnnnnnn
```

## 1.59 CISC-RT-000570 The Cisco BGP router must be configured to limit the prefix size on any inbound route advertisement to /24, or the least significant prefixes issued to the customer. (Manual)

Level: CAT III

This requirement is not applicable for the DODIN Backbone.
Configure the router to limit the prefix size on any route advertisement to /24 or the least
significant prefixes issued to the customer.
Step 1: Configure a prefix list to reject any prefix that is longer than /24.

```text
R1(config)#ip prefix-list FILTER_PREFIX_LENGTH permit 0.0.0.0/0 ge 8 le 24
R1(config)#ip prefix-list FILTER_PREFIX_LENGTH deny  0.0.0.0/0 le 32
```

Step 2: Apply the prefix list to all eBGP peers as shown in the example below.

```text
R1(config)#router bgp xx
R1(config-router)#neighbor x.1.1.9 prefix-list FILTER_PREFIX_LENGTH in
R1(config-router)#neighbor x.2.1.7 prefix-list FILTER_PREFIX_LENGTH in
```

## 1.60 CISC-RT-000580 The Cisco BGP router must be configured to use its loopback address as the source address for iBGP peering sessions. (Manual)

Level: CAT III

Configure the router to use its loopback address as the source address for all iBGP
peering.

```text
R1(config)#router bgp xx
R1(config-router)#neighbor 10.1.1.1 update-source Loopback0
```

## 1.61 CISC-RT-000590 The Cisco MPLS router must be configured to use its loopback address as the source address for LDP peering sessions. (Manual)

Level: CAT III

Configure the router to use their loopback address as the source address for LDP
peering sessions. As noted in the check content, the default behavior is to use its
loopback address.

```text
R4(config)#mpls ldp router-id lo0
```

## 1.62 CISC-RT-000600 The Cisco MPLS router must be configured to synchronize Interior Gateway Protocol (IGP) and LDP to minimize packet loss when an IGP adjacency is established prior to LDP peers completing label exchange. (Manual)

Level: CAT III

Configure the MPLS router to synchronize IGP and LDP, minimizing packet loss when
an IGP adjacency is established prior to LDP peers completing label exchange.
OSPF Example:

```text
R2(config)#router ospf 1
R2(config-router)#mpls ldp sync
```

IS-IS Example:

```text
R5(config)#router isis
R5(config-router)#mpls ldp sync
```

## 1.63 CISC-RT-000610 The MPLS router with RSVP-TE enabled must be configured with message pacing to adjust maximum burst and maximum number of RSVP messages to an output queue based on the link speed and input queue size of adjacent core routers. (Manual)

Level: CAT III

Configure the router to rate limit RSVP messages per interface as shown in the
example.

```text
R2(config)#ip rsvp signalling rate-limit burst 9  maxsize 2100 period 30 limit 50
```

## 1.64 CISC-RT-000620 The Cisco MPLS router must be configured to have TTL Propagation disabled. (Automated)

Level: CAT II

Configure the MPLS router to disable TTL propagation as shown in the example below:

```text
R5(config)#no mpls ip propagate-ttl
```

## 1.65 CISC-RT-000630 The Cisco PE router must be configured to have each Virtual Routing and Forwarding (VRF) instance bound to the appropriate physical or logical interfaces to maintain traffic separation between all MPLS L3VPNs. (Manual)

Level: CAT I

Configure the PE router to have each VRF bound to the appropriate physical or logical
interfaces to maintain traffic separation between all MPLS L3VPNs.

## 1.66 CISC-RT-000640 The Cisco PE router must be configured to have each Virtual Routing and Forwarding (VRF) instance with the appropriate Route Target (RT). (Manual)

Level: CAT I

Configure the router to have each VRF instance defined with the correct RT.

```text
R5(config)#ip vrf CUST1
R5(config-vrf)#route-target import 13:13
R5(config-vrf)#route-target export 13:13
R5(config-vrf)#end
```

## 1.67 CISC-RT-000650 The Cisco PE router must be configured to have each VRF with the appropriate Route Distinguisher (RD). (Manual)

Level: CAT II

Configure the correct RD for each VRF.

```text
R5(config)#ip vrf CUST1
R5(config-vrf)#rd 13:13
R5(config-vrf)#end
```

## 1.68 CISC-RT-000660 The Cisco PE router providing MPLS Layer 2 Virtual Private Network (L2VPN) services must be configured to authenticate targeted Label Distribution Protocol (LDP) sessions used to exchange virtual circuit (VC) information using a FIPS-approved message authentication code algorithm. (Manual)

Level: CAT II

The severity level can be downgraded to a category 3 if the router is configured to
authenticate targeted LDP sessions using MD5 as shown in the example below.

```text
R5(config)#mpls ldp neighbor 10.1.1.2 password xxxxxxxx
```

## 1.69 CISC-RT-000670 The Cisco PE router providing MPLS Virtual Private Wire Service (VPWS) must be configured to have the appropriate virtual circuit identification (VC ID) for each attachment circuit. (Manual)

Level: CAT I

Assign globally unique VC IDs for each virtual circuit and configure the attachment
circuits with the appropriate VC ID.

```text
R5(config)#int g0/1
R5(config-if)#xconnect x.2.2.12 55 encapsulation mpls
```

## 1.70 CISC-RT-000680 The Cisco PE router providing Virtual Private LAN Services (VPLS) must be configured to have all attachment circuits defined to the virtual forwarding instance (VFI) with the globally unique VPN ID assigned for each customer VLAN. (Manual)

Level: CAT I

Assign globally unique VPN IDs for each customer bridge domain using VPLS for
carrier Ethernet services between multiple sites, and configure the attachment circuits to
the appropriate VFI.

```text
R1(config)#l2 vfi VPLS_A manual
R1(config-vfi)#vpn id 110
R1(config-vfi)#neighbor 10.3.3.3 encapsulation mpls
R1(config-vfi)#bridge-domain 100
R1(config-vfi)#exit
R1(config-if)#service instance 10 ethernet
R1(config-if-srv)#encapsulation untagged
R1(config-if-srv)#bridge-domain 100
R1(config-if-srv)#end
```

## 1.71 CISC-RT-000690 The Cisco PE router must be configured to enforce the split-horizon rule for all pseudowires within a Virtual Private LAN Services (VPLS) bridge domain. (Manual)

Level: CAT III

Enable split horizon on all PE routers deploying VPLS in a full-mesh configuration.

```text
R1(config)#l2 vfi VPLS_A manual
R1(config-vfi)#neighbor 10.3.3.3 encapsulation mpls
```

## 1.72 CISC-RT-000700 The Cisco PE router providing Virtual Private LAN Services (VPLS) must be configured to have traffic storm control thresholds on CE-facing interfaces. (Manual)

Level: CAT II

Configure storm control for each CE-facing interface as shown in the example below:

```text
R1(config)#int g3
R1(config-if)#service instance 10 ethernet
R1(config-if-srv)#storm-control broadcast cir 12000000
R1(config-if-srv)#end
```

Note: The acceptable range is 10000000 -1000000000 for a gigabit ethernet interface,
and 100000000-10000000000 for a ten gigabit interface. Storm control is not supported
on most FastEthernet interfaces.

## 1.73 CISC-RT-000720 The Cisco PE router must be configured to limit the number of MAC addresses it can learn for each Virtual Private LAN Services (VPLS) bridge domain. (Manual)

Level: CAT II

Configure a MAC address learning limit for each VPLS bridge domain.

```text
R1(config-bdomain)#mac limit maximum addresses nnnn
```

## 1.74 CISC-RT-000710 The Cisco PE router must be configured to implement Internet Group Management Protocol (IGMP) or Multicast Listener Discovery (MLD) snooping for each Virtual Private LAN Services (VPLS) bridge domain. (Manual)

Level: CAT III

Configure IGMP or MLD snooping for IPv4 and IPv6 multicast traffic respectively for
each VPLS bridge domain.

```text
R1(config)#bridge-domain 100
R1(config-bdomain)#ip igmp snooping
R1(config-bdomain)#end
```

## 1.75 CISC-RT-000730 The Cisco PE router must be configured to block any traffic that is destined to IP core infrastructure. (Manual)

Level: CAT I

Configure protection for the IP core to be implemented at the edges by blocking any
traffic with a destination address assigned to the IP core infrastructure.
Step 1: Configure an ingress ACL to discard and log packets destined to the IP core
address space.

```text
R2(config)#ip access-list extended BLOCK_TO_CORE
R2(config-ext-nacl)#deny ip any 10.1.x.0 0.0.255.255 log-input
R2(config-ext-nacl)#exit
```

Step 2: Apply the ACL inbound to all external or CE-facing interfaces.

```text
R2(config)#int R4(config)#int g0/2
R2(config-if)#ip access-group BLOCK_TO_CORE in
R2(config-if)#end
```

## 1.76 CISC-RT-000740 The Cisco PE router must be configured with Unicast Reverse Path Forwarding (uRPF) loose mode enabled on all CE-facing interfaces. (Manual)

Level: CAT II

Configure uRPF loose mode on all CE-facing interfaces as shown in the example
below.

```text
R2(config)#int R4(config)#int g0/2
R2(config-if)#ip verify unicast source reachable-via any
R2(config-if)#end
```

## 1.77 CISC-RT-000750 The Cisco PE router must be configured to ignore or drop all packets with any IP options. (Automated)

Level: CAT II

Configure the router to ignore or drop all packets with IP options as shown in the
examples below:

```text
R4(config)#ip options ignore
```

or

```text
R4(config)#ip options drop
```

## 1.78 CISC-RT-000760 The Cisco PE router must be configured to enforce a Quality-of-Service (QoS) policy to provide preferred treatment for mission-critical applications. (Manual)

Level: CAT III

Configure to enforce a QoS policy to provide preferred treatment for mission-critical
applications.
Step 1: Configure class-maps to match on DSCP values as shown in the configuration
example below:

```text
R5(config-cmap)#class-map match-all C2_VOICE
R5(config-cmap)#match ip dscp 47
R5(config-cmap)#class-map match-all VOICE
R5(config-cmap)#match ip dscp ef
R5(config-cmap)#class-map match-all VIDEO
R5(config-cmap)#match ip dscp af41
R5(config-cmap)#class-map match-all CONTROL_PLANE
R5(config-cmap)#match ip dscp cs6
R5(config)#class-map match-all PREFERRED_DATA
R5(config-cmap)#match ip dscp af33
R5(config-cmap)#exit
```

Step 2: Configure a policy map to be applied to the core-layer-facing interface that
reserves the bandwidth for each traffic type as shown in the example below:

```text
R5(config)#policy-map QOS_POLICY
R5(config-pmap-c)#class C2_VOICE
R5(config-pmap-c)#priority percent 10
R5(config-pmap-c)#class VOICE
R5(config-pmap-c)#priority percent 15
R5(config-pmap-c)#class VIDEO
R5(config-pmap-c)#bandwidth percent 25
R5(config-pmap)#class CONTROL_PLANE
R5(config-pmap-c)#priority percent 10
R5(config-pmap-c)#class PREFERRED_DATA
R5(config-pmap-c)#bandwidth percent 25
R5(config-pmap-c)#class class-default
R5(config-pmap-c)#bandwidth percent 15
R5(config-pmap-c)#exit
R5(config-pmap)#exit
```

Step 3: Apply the output service policy to the core-layer-facing interface as shown in the
configuration example below:

```text
R5(config)#int g1/1
R5(config-if)#service-policy output QOS_POLICY
R5(config-if)#exit
R5(config)#int g1/2
R5(config-if)#service-policy output QOS_POLICY
R5(config-if)#end
```

## 1.79 CISC-RT-000770 The Cisco P router must be configured to enforce a Quality-of-Service (QoS) policy to provide preferred treatment for mission-critical applications. (Manual)

Level: CAT III

Configure to enforce a QoS policy to provide preferred treatment for mission-critical
applications.
Step 1: Configure class-maps to match on DSCP values as shown in the configuration
example below:

```text
R5(config)#class-map match-all PREFERRED_DATA
R5(config-cmap)#match ip dscp af33
R5(config-cmap)#class-map match-all CONTROL_PLANE
R5(config-cmap)#match ip dscp cs6
R5(config-cmap)#class-map match-all VIDEO
R5(config-cmap)#match ip dscp af41
R5(config-cmap)#class-map match-all VOICE
R5(config-cmap)#match ip dscp ef
R5(config-cmap)#class-map match-all C2_VOICE
R5(config-cmap)#match ip dscp 47
R5(config-cmap)#exit
```

Step 2: Configure a policy map to be applied to the core-layer-facing interface that
reserves the bandwidth for each traffic type as shown in the example below:

```text
R5(config)#policy-map QOS_POLICY
R5(config-pmap)#class CONTROL_PLANE
R5(config-pmap-c)#priority percent 10
R5(config-pmap-c)#class C2_VOICE
R5(config-pmap-c)#priority percent 10
R5(config-pmap-c)#class VOICE
R5(config-pmap-c)#priority percent 15
R5(config-pmap-c)#class VIDEO
R5(config-pmap-c)#bandwidth percent 25
R5(config-pmap-c)#class PREFERRED_DATA
R5(config-pmap-c)#bandwidth percent 25
R5(config-pmap-c)#class class-default
R5(config-pmap-c)#bandwidth percent 15
R5(config-pmap-c)#exit
R5(config-pmap)#exit
```

Step 3: Apply the output service policy to all interfaces as shown in the configuration
example below:

```text
R5(config)#int g1/1
R5(config-if)#service-policy output QOS_POLICY
R5(config-if)#exit
R5(config)#int g1/2
R5(config-if)#service-policy output QOS_POLICY
R5(config-if)#end
```

## 1.80 CISC-RT-000780 The Cisco PE router must be configured to enforce a Quality-of-Service (QoS) policy to limit the effects of packet flooding denial of service (DoS) attacks. (Manual)

Level: CAT II

Step 1: Configure a class map for the SCAVENGER class.

```text
R5(config)#class-map match-all SCAVENGER
R5(config-cmap)#match ip dscp cs1
```

Step 2: Add the SCAVENGER class to the policy map as shown in the example below:

```text
R5(config)#policy-map QOS_POLICY
R5(config-pmap-c)#no class class-default
R5(config-pmap)#class SCAVENGER
R5(config-pmap-c)#bandwidth percent 5
R5(config-pmap-c)#class class-default
R5(config-pmap-c)#bandwidth percent 10
R5(config-pmap-c)#end
```

## 1.81 CISC-RT-000790 The Cisco multicast router must be configured to disable Protocol Independent Multicast (PIM) on all interfaces that are not required to support multicast routing. (Manual)

Level: CAT II

Document all enabled interfaces for PIM in the network's multicast topology diagram.
Disable support for PIM on interfaces that are not required to support it.

````text
R5(config)#int g1/1
R5(config-if)#no ip pim sparse-mod
```e
````

## 1.82 CISC-RT-000800 The Cisco multicast router must be configured to bind a Protocol Independent Multicast (PIM) neighbor filter to interfaces that have PIM enabled. (Manual)

Level: CAT II

This requirement is not applicable for the DODIN Backbone.
Configure neighbor ACLs to only accept PIM control plane traffic from documented PIM
neighbors. Bind neighbor ACLs to all PIM enabled interfaces.
Step 1: Configure ACL for PIM neighbors.

```text
R2(config)#ip access-list standard PIM_NEIGHBORS
R2(config-std-nacl)#permit 10.1.2.6
R2(config-std-nacl)#exit
```

Step 2: Apply the ACL to all interfaces enabled for PIM.

```text
R2(config)#int g1/1
R2(config-if)#ip pim neighbor-filter PIM_NEIGHBORS
```

## 1.83 CISC-RT-000810 The Cisco multicast edge router must be configured to establish boundaries for administratively scoped multicast traffic. (Manual)

Level: CAT III

Step 1: Configure the ACL to deny packets with multicast administratively scoped
destination addresses as shown in the example below:

```text
R2(config)#ip access-list standard MULTICAST_SCOPE
R2(config-std-nacl)#deny 239.0.0.0 0.255.255.255
R2(config-std-nacl)#permit any
R2(config-std-nacl)#exit
```

Step 2: Apply the multicast boundary at the appropriate interfaces as shown in the
example below:

```text
R2(config)#int g1/2
R2(config-if)#ip multicast boundary MULTICAST_SCOPE
R2(config-if)#end
```

## 1.84 CISC-RT-000820 The Cisco multicast Rendezvous Point (RP) router must be configured to limit the multicast forwarding cache so that its resources are not saturated by managing an overwhelming number of Protocol Independent Multicast (PIM) and Multicast Source Discovery Protocol (MSDP) source-active entries. (Manual)

Level: CAT III

The risk associated with this requirement can be fully mitigated by configuring the router
to filter PIM register messages, rate limiting the number of PIM register messages, and
accept MSDP packets only from known MSDP peers.
Step 1: Configure the router to filter PIM register messages received from a multicast
DR for any undesirable multicast groups and sources. The example below will deny any
multicast streams for groups 239.5.0.0/16 and allow from only sources 10.1.2.6 and
10.1.2.7.

```text
R2(config)#ip access-list extended PIM_REGISTER_FILTER
R2(config-ext-nacl)#deny ip any 239.5.0.0 0.0.255.255
R2(config-ext-nacl)#permit ip host 10.1.2.6 any
R2(config-ext-nacl)#permit ip host 10.1.2.7 any
R2(config-ext-nacl)#deny ip any any
R2(config-ext-nacl)#exit
R2(config)#ip pim accept-register list PIM_REGISTER_FILTER
R2(config)#end
```

Step 2: Configure the RP to rate limit the number of multicast register messages.

```text
R2(config)#ip pim register-rate-limit nn
```

Step 3: Configure the receive path or interface ACLs to only accept MSDP packets from
known MSDP peers.

```text
R8(config)#ip access-list extended EXTERNAL_ACL_INBOUND
R8(config-ext-nacl)#permit tcp any any established
R8(config-ext-nacl)#permit tcp host x.1.28.2 host x.1.28.8 eq 639
R8(config-ext-nacl)#deny tcp any host x.1.28.8 eq 639
R8(config-ext-nacl)#permit tcp host x.1.28.2 host x.1.28.8 eq bgp
R8(config-ext-nacl)#permit tcp host x.1.28.2 eq bgp host x.1.28.8
R8(config-ext-nacl)#permit pim host x.1.28.2 host x.1.28.8
…
…
…
R8(config-ext-nacl)#deny ip any any
```

## 1.85 CISC-RT-000830 The Cisco multicast Rendezvous Point (RP) router must be configured to filter Protocol Independent Multicast (PIM) Register messages received from the Designated Router (DR) for any undesirable multicast groups and sources. (Manual)

Level: CAT III

Configure the router to filter PIM register messages received from a multicast DR for
any undesirable multicast groups and sources. The example below will deny any
multicast streams for groups 239.5.0.0/16 and allow from only sources 10.1.2.6 and
10.1.2.7.

```text
R2(config)#ip access-list extended PIM_REGISTER_FILTER
R2(config-ext-nacl)#deny ip any 239.5.0.0 0.0.255.255
R2(config-ext-nacl)#permit ip host 10.1.2.6 any
R2(config-ext-nacl)#permit ip host 10.1.2.7 any
R2(config-ext-nacl)#deny ip any any
R2(config-ext-nacl)#exit
R2(config)#ip pim accept-register list PIM_REGISTER_FILTER
R2(config)#end
```

## 1.86 CISC-RT-000840 The Cisco multicast Rendezvous Point (RP) router must be configured to filter Protocol Independent Multicast (PIM) Join messages received from the Designated Router (DR) for any undesirable multicast groups. (Manual)

Level: CAT III

Configure the RP to filter PIM join messages for any undesirable multicast groups as
shown in the example below:

```text
R2(config)#ip access-list standard PIM_JOIN_FILTER
R2(config-std-nacl)#deny 239.8.0.0 0.0.255.255
R2(config-std-nacl)#permit any
R2(config-std-nacl)#exit
R2(config)#ip pim accept-rp 10.2.2.2 PIM_JOIN_FILTER
R2(config)#end
```

## 1.87 CISC-RT-000850 The Cisco multicast Rendezvous Point (RP) must be configured to rate limit the number of Protocol Independent Multicast (PIM) Register messages. (Manual)

Level: CAT II

Configure the RP to rate limit the number of multicast register messages.

```text
R2(config)#ip pim register-rate-limit nn
```

## 1.88 CISC-RT-000860 The Cisco multicast Designated Router (DR) must be configured to filter the Internet Group Management Protocol (IGMP) and Multicast Listener Discovery (MLD) Report messages to allow hosts to join only multicast groups that have been approved by the organization. (Manual)

Level: CAT III

Configure the DR to filter the IGMP or MLD Membership Report messages to allow
hosts to join only those multicast groups that have been approved.
Step 1: Configure the ACL to filter IGMP Membership Report messages as shown in the
example.

```text
R3(config)#ip access-list standard IGMP_JOIN_FILTER
R3(config-std-nacl)#deny 239.8.0.0 0.0.255.255
R3(config-std-nacl)#permit any
R3(config-std-nacl)#exit
```

Step 2: Apply the filter to all host facing interfaces.

```text
R3(config)#int g0/0
R3(config-if)#ip igmp access-group IGMP_JOIN_FILTER
```

## 1.89 CISC-RT-000870 The Cisco multicast Designated Router (DR) must be configured to filter the Internet Group Management Protocol (IGMP) and Multicast Listener Discovery (MLD) Report messages to allow hosts to join a multicast group only from sources that have been approved by the organization. (Manual)

Level: CAT II

Configure the DR to filter the IGMP and MLD report messages to allow hosts to join only
those multicast groups from sources that have been approved as shown in the example.

```text
R3(config)#ip access-list extended IGMP_JOIN_FILTER
R3(config-ext-nacl)#deny ip any 232.8.0.0 0.0.255.255
R3(config-ext-nacl)#permit ip x.0.0.0 0.255.255.255 any
R3(config-ext-nacl)#deny ip any any
R3(config-ext-nacl)#exit
```

Step 2: Apply the filter to all host facing interfaces.

```text
R3(config)#int g0/0
R3(config-if)#ip igmp access-group IGMP_JOIN_FILTER
```

## 1.90 CISC-RT-000880 The Cisco multicast Designated Router (DR) must be configured to limit the number of mroute states resulting from Internet Group Management Protocol (IGMP) and Multicast Listener Discovery (MLD) Host Membership Reports. (Manual)

Level: CAT II

Configure the DR on a global or interface basis to limit the number of mroute states
resulting from IGMP or MLD membership reports.

```text
R3(config)#int g0/0
R3(config-if)#ip igmp limit 2
```

## 1.91 CISC-RT-000890 The Cisco multicast Designated Router (DR) must be configured to set the shortest-path tree (SPT) threshold to infinity to minimalize source-group (S, G) state within the multicast topology where Any Source Multicast (ASM) is deployed. (Automated)

Level: CAT II

Configure the DR to increase the SPT threshold or set it to infinity to minimalize (S, G)
state within the multicast topology where ASM is deployed.

```text
R3(config)#ip pim spt-threshold infinity
```

## 1.92 CISC-RT-000900 The Cisco Multicast Source Discovery Protocol (MSDP) router must be configured to only accept MSDP packets from known MSDP peers. (Manual)

Level: CAT II

Configure the receive path or interface ACLs to only accept MSDP packets from known
MSDP peers.

```text
R8(config)#ip access-list extended EXTERNAL_ACL_INBOUND
R8(config-ext-nacl)#permit tcp any any established
R8(config-ext-nacl)#permit tcp host x.1.28.2 host x.1.28.8 eq 639
R8(config-ext-nacl)#deny tcp any host x1.28.8 eq 639
R8(config-ext-nacl)#permit tcp host x.1.28.2 host x.1.28.8 eq bgp
R8(config-ext-nacl)#permit tcp host x.1.28.2 eq bgp host x.1.28.8
R8(config-ext-nacl)#permit pim host x.1.28.2 host x.1.28.8
…
…
…
R8(config-ext-nacl)#deny ip any any
```

## 1.93 CISC-RT-000910 The Cisco Multicast Source Discovery Protocol (MSDP) router must be configured to authenticate all received MSDP packets. (Manual)

Level: CAT II

Configure the router to authenticate MSDP messages as shown in the following
example:

```text
R2(config)#ip msdp password peer x.1.28.8 xxxxxxxxxxxx
```

## 1.94 CISC-RT-000920 The Cisco Multicast Source Discovery Protocol (MSDP) router must be configured to filter received source-active multicast advertisements for any undesirable multicast groups and sources. (Manual)

Level: CAT III

Configure the MSDP router to filter received source-active multicast advertisements for
any undesirable multicast groups and sources as shown in the example below:

```text
R8(config)#ip access-list extended INBOUND_MSDP_SA_FILTER
R8(config-ext-nacl)#deny ip any host 224.0.1.3                       ! Rwhod
R8(config-ext-nacl)#deny ip any host 224.0.1.24                     ! Microsoft-ds
R8(config-ext-nacl)#deny ip any host 224.0.1.22                     ! SVRLOC
R8(config-ext-nacl)#deny ip any host 224.0.1.2                       ! SGI-Dogfight
R8(config-ext-nacl)#deny ip any host 224.0.1.35                    ! SVRLOC-DA
R8(config-ext-nacl)#deny ip any host 224.0.1.60                    ! hp-device-disc
R8(config-ext-nacl)#deny ip any host 224.0.1.39                     ! Auto-RP
R8(config-ext-nacl)#deny ip any host 224.0.1.40                     ! Auto-RP
R8(config-ext-nacl)#deny ip any 232.0.0.0 0.255.255.255     ! SSM range
R8(config-ext-nacl)#deny ip any 239.0.0.0 0.255.255.255     ! Admin scoped range
R8(config-ext-nacl)#deny ip 10.0.0.0 0.255.255.255 any       ! RFC 1918 address range
R8(config-ext-nacl)#deny ip 127.0.0.0 0.255.255.255 any     ! RFC 1918 address range
R8(config-ext-nacl)#deny ip 172.16.0.0 0.15.255.255 any     ! RFC 1918 address range
R8(config-ext-nacl)#deny ip 192.168.0.0 0.0.255.255 any   ! RFC 1918 address range
R8(config-ext-nacl)#permit ip any any
R8(config-ext-nacl)#exit
R8(config)#ip msdp sa-filter in x.1.28.2 list INBOUND_MSDP_SA_FILTER
```

## 1.95 CISC-RT-000930 The Cisco Multicast Source Discovery Protocol (MSDP) router must be configured to filter source-active multicast advertisements to external MSDP peers to avoid global visibility of local-only multicast sources and groups. (Manual)

Level: CAT III

Configure the router with an export policy avoid global visibility of local multicast (S, G)
states. The example below will prevent exporting multicast active sources belonging to
the private network.

```text
R8(config)#ip access-list extended OUTBOUND_MSDP_SA_FILTER
R8(config-ext-nacl)#deny ip 10.0.0.0 0.255.255.255 any
R8(config-ext-nacl)#permit ip any any
R8(config-ext-nacl)#exit
R8(config)#ip msdp sa-filter in x.1.28.2 list OUTBOUND_MSDP_SA_FILTER
```

## 1.96 CISC-RT-000940 The Cisco Multicast Source Discovery Protocol (MSDP) router must be configured to limit the amount of source-active messages it accepts on a per-peer basis. (Manual)

Level: CAT III

Configure the router to limit the amount of source-active messages it accepts from each
peer.

```text
R8(config)#ip msdp sa-limit x.1.28.2 nnn
```

## 1.97 CISC-RT-000950 The Cisco Multicast Source Discovery Protocol (MSDP) router must be configured to use a loopback address as the source address when originating MSDP traffic. (Manual)

Level: CAT III

Configure the router to use its loopback address is used as the source address when
sending MSDP packets.

```text
R2(config)#ip msdp peer x.44.2.34 connect-source lo12 remote-as nn
```
