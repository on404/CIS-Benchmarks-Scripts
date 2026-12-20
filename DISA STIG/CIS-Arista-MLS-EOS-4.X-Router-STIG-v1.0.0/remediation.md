# Remediation steps - CIS Arista MLS EOS 4.X Router STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 ARST-RT-000010 The Arista router must be configured to enforce approved authorizations for controlling the flow of information within the network based on organization-defined information flow control policies. (Manual)

Level: CAT II

This requirement is not applicable for the DODIN backbone.
Configure the Arista routers to enforce ACLs and filters to allow or deny traffic for
specific source and destination addresses as well as ports and protocols for controlling
information flow.
To configure an IP access list to fulfill this function, enter the following commands,
substituting organizational values for the bracketed variables and values.
Step 1:

```text
Ip access-list [name]
[permit/deny] [protocol] [source address] [source port] [destination address] [destination port]
Exit
```

Step 2:
Apply the filters inbound or outbound on the appropriate external and internal interfaces.

```text
Interface [type] [number]
Ip access-group [name] [direction]
```

Note: Policy-based routing can also be implemented if needed.

## 1.2 ARST-RT-000020 The Arista BGP router must be configured to reject inbound route advertisements for any Bogon prefixes. (Manual)

Level: CAT II

Step 1: Configure the BGP Bogon Prefix List.

```text
LEAF-1A(config)#ip prefix-list BOGON_v4
LEAF-1A(config-ip-pfx)#seq 1 deny 0.0.0.0/8 le 32
LEAF-1A(config-ip-pfx)#seq 2 deny 10.0.0.0/8 le 32
LEAF-1A(config-ip-pfx)#seq 3 deny 100.64.0.0/10 le 32
LEAF-1A(config-ip-pfx)#seq 4 deny 127.0.0.0/8 le 32
LEAF-1A(config-ip-pfx)#seq 5 deny 169.254.0.0/16 le 32
LEAF-1A(config-ip-pfx)#seq 6 deny 172.16.0.0/12 le 32
LEAF-1A(config-ip-pfx)#seq 100 permit 0.0.0.0/0 ge 8
```

Step 2: Configure the prefix list inbound to the appropriate BGP neighbor.

```text
LEAF-1A(config)#router bgp 65001
LEAF-1A(config-router-bgp)#neighbor 100.2.1.1 prefix-list BOGON_v4 in
```

## 1.3 ARST-RT-000030 The Arista BGP router must be configured to reject inbound route advertisements for any prefixes belonging to the local autonomous system (AS). (Manual)

Level: CAT II

Configure Arista eBGP routers to reject inbound route advertisements for prefixes that
are not allocated to that specific customer.
Step 1: Configure the prefix-list to reject inbound route advertisements belonging to the
local AS.

```text
router(config)#ip prefix-list LOCAL_SCOPE_BOUNDARY
router(config-ip-pfx)#seq 10 deny 10.12.0.0/16
router(config-ip-pfx)#seq 100 permit 0.0.0.0/0 le32
```

Step 2: Configure a route-map to match the prefix-list.

```text
router(config)#route-map LOCAL_AS deny
router(config-route-map-LOCAL_AS)#match IP address prefix-list LOCAL_SCOPE_BOUNDARY
router(config-route-map-LOCAL_AS)#exit
```

Step 3: Configure the route-map to be applied inbound to the appropriate BGP
neighbor.

```text
router(config)#router bgp 65000
router(config-router-bgp)#neighbor 10.12.0.0 prefix-list LOCAL_SCOPE_BOUNDARY in
```

## 1.4 ARST-RT-000040 The Arista BGP router must be configured to reject inbound route advertisements from a customer edge (CE) router for prefixes that are not allocated to that customer. (Manual)

Level: CAT II

Step 1: Configure Arista eBGP routers to reject inbound route advertisements from a
CE router for prefixes that are not allocated to that specific customer.

```text
LEAF-1A(config)#ip access-list BGP_Enclave_Gateway_Filter_IN
LEAF-1A(config-acl-BGP_Enclave_Gateway_Filter_IN)# 10 permit ip 172.16.50.0/30 any
LEAF-1A(config-acl-BGP_Enclave_Gateway_Filter_IN)# 20 permit ip 10.1.1.0/24 any
LEAF-1A(config-acl-BGP_Enclave_Gateway_Filter_IN)# 30 permit  ip 12.15.4.9/32 any
LEAF-1A(config-acl-BGP_Enclave_Gateway_Filter_IN)# 40 deny ip any any log
```

Step 2: Configure a route-map to match the ACL.

```text
LEAF-1A(config-ip-pfx)#route-map FILTER_INBOUND permit 10
LEAF-1A(config-route-map-FILTER_INBOUND)#match ip address access-list BGP_Enclave_Gateway_Filter_IN
```

Step 3: Configure the route-map to be applied inbound to the appropriate CE customer
neighbor.

```text
LEAF-1A(config)#router bgp 65001
LEAF-1A(config-router-bgp)#neighbor 100.2.1.1 route-map FILTER_INBOUND in
```

## 1.5 ARST-RT-000050 The Arista BGP router must be configured to reject outbound route advertisements for any prefixes that do not belong to any customers or the local autonomous system (AS). (Manual)

Level: CAT II

This requirement is not applicable for the DODIN backbone.
Configure all Arista eBGP routers to filter outbound route advertisements for prefixes
that are not allocated to or belong to any customer or the local AS.
Configure the Arista router to deny outbound route advertisements for any prefix
belonging to the local AS Boundary.
Step 1: Configure the prefix lists.

```text
LEAF-1A(config)#ip prefix-list ADVERTISE_ROUTES
LEAF-1A(config-ip-pfx)#seq 10 permit 10.12.0.0/16
LEAF-1A(config-ip-pfx)#seq 20 deny 10.17.0.0/16
LEAF-1A(config-ip-pfx)#seq 30 deny 10.23.0.0/16
LEAF-1A(config-ip-pfx)#seq 40 deny 10.47.0.0/16
LEAF-1A(config-ip-pfx)#seq 50 deny 10.59.0.0/16
LEAF-1A(config-ip-pfx)#seq 100 deny 0.0.0.0/0 le 32
```

Step 2: Configure the prefix lists outbound to the appropriate BGP neighbor.

```text
LEAF-1A(config)#router bgp 65001
LEAF-1A(config-router-bgp)#neighbor 100.2.1.1 prefix-list ADVERTISE_ROUTES out
```

## 1.6 ARST-RT-000060 The Arista BGP router must be configured to reject route advertisements from BGP peers that do not list their autonomous system (AS) number as the first AS in the AS_PATH attribute. (Manual)

Level: CAT III

Configure all Arista ASBR routers to deny updates received from eBGP peers that do
not list their AS number as the first AS in the AS_PATH attribute.

```text
LEAF-1A(config)#router  bgp 65001
LEAF-1A(config-router-bgp)#bgp enforce-first-as
```

## 1.7 ARST-RT-000070 The Arista Multicast Source Discovery Protocol (MSDP) router must be configured to filter received source-active multicast advertisements for any undesirable multicast groups and sources. (Manual)

Level: CAT III

Step 1: Configure the Arista router to implement policy to filter multicast advertisements
for undesirable multicast groups and sources.

```text
router msdp
 peer 10.1.12.2
  sa-filter in PIM_NEIGHBOR_SA_FILTER
```

Step 2: Configure the source active access-list.

```text
ip access-list PIM_NEIGHBOR_SA_FILTER
   10 deny ip any 224.1.1.0/24
   20 deny ip any 224.1.2.0/24
   30 deny ip any 224.1.3.0/24
   40 deny ip any 224.1.4.0/24
   100 permit ip any any
```

## 1.8 ARST-RT-000080 The Arista Multicast Source Discovery Protocol (MSDP) router must be configured to filter source-active multicast advertisements to external MSDP peers to avoid global visibility of local-only multicast sources and groups. (Manual)

Level: CAT III

Step 1: Configure Arista router to ensure an export policy is implemented on all MSDP
routers to avoid global visibility of local multicast (S,G) states.

```text
router msdp
 peer 10.1.12.2
  sa-filter in PIM_NEIGHBOR_SA_FILTER
```

Step 2: Configure the source active access-list.

```text
ip access-list PIM_NEIGHBOR_SA_FILTER
   10 deny ip any 224.1.1.0/24
   20 deny ip any 224.1.2.0/24
   30 deny ip any 224.1.3.0/24
   40 deny ip any 224.1.4.0/24
   100 permit ip any any
```

## 1.9 ARST-RT-000090 The Arista MSDP router must be configured to limit the amount of source-active messages it accepts on per-peer basis. (Manual)

Level: CAT III

Configure the Arista MSDP router to limit the amount of source-active messages it
accepts from each peer.

```text
!
router (config) #router msdp
router (config-router-msdp) #peer 10.1.1.5
router (config-router-msdp-peer 10.1.1.5) # sa-limit 500
router (config-router-msdp) #peer 10.1.55.78
router (config-router-msdp-peer 10.1.55.78) # sa-limit 900
router (config-router-msdp-peer 10.1.55.78) # exit
```

## 1.10 ARST-RT-000100 The Arista BGP router must be configured to reject route advertisements from CE routers with an originating AS in the AS_PATH attribute that does not belong to that customer. (Manual)

Level: CAT III

Configure the Arista router to reject updates from CE routers with an originating AS in
the AS_PATH attribute that does not belong to that customer.
Step 1: Configure the as-path access-list to filter the updates from the CE routers with
an originating AS in the AS_PATH attribute that does not belong to that customer.

```text
router (config) # ip as-path regex-mode asn
router (config) # ip as-path access-list NEIGHBOR_PATH permit ^35121$ any router (config) # ip as-path access-list NEIGHBOR_PATH deny .* any
```

Step 2: Configure the route-map and match the as-path access-list.

```text
route-map TrafficOtherAS_Path permit 10
 match as-path NEIGHBOR_PATH
```

Step 3: Apply the route-map to the appropriate neighbor.

```text
router (config) # router bgp 65000
router (config-router-bgp) #neighbor 10.1.12.2 route-map TrafficOtherAS_Path in
```

## 1.11 ARST-RT-000110 The Arista perimeter router must be configured to enforce approved authorizations for controlling the flow of information between interconnected networks in accordance with applicable policy. (Manual)

Level: CAT II

Configure the router to enforce approved authorizations for controlling the flow of
information between interconnected networks in accordance with applicable policy.
To use an IP access list to fulfill this function, enter the following commands,
substituting organizational values for the bracketed variables.

```text
ip access-list [name]
[permit/deny] [protocol] [source address] [source port] [destination address] [destination port]
exit
interface [type] [number]
ip access-group [name] [direction]
```

## 1.12 ARST-RT-000120 The Arista multicast router must be configured to disable Protocol Independent Multicast (PIM) on all interfaces that are not required to support multicast routing. (Manual)

Level: CAT II

Document all enabled interfaces for PIM in the network's multicast topology diagram.
Disable support for PIM on interfaces that are not required to support it.
Step 1: Configure the router in global configuration mode to support multicast routing.

```text
router(config)#router multicast
router(config-router-multicast)#ipv4
router(config-router-multicast-ipv4)#routing
router(config-router-multicast-ipv4)#exit
router(config-router-multicast)#exit
```

Step 2: Enable PIM on interfaces required to support multicast.
Interfaces have PIM disabled by default. To enable PIM from an interface active in a
multicast network, enter "pim sparse-mode" in the interface configuration mode.

```text
router(config)#interface Ethernet1
router(config-if-Et1)#pim ipv4 sparse-mode
router(config-if-Et1)#pim ipv6 sparse-mode
```

Step 3: Disable support for PIM on interfaces that are not required to support it.

```text
router(config)#interface Ethernet2
router(config-if-Et2)#no pim ipv4 sparse-mode
router(config-if-Et2)#no pim ipv6 sparse-mode
```

## 1.13 ARST-RT-000130 The Arista multicast router must be configured to bind a Protocol Independent Multicast (PIM) neighbor filter to interfaces that have PIM enabled. (Manual)

Level: CAT II

This requirement is not applicable for the DODIN backbone.
Configure neighbor filters to only accept PIM control plane traffic from documented PIM
neighbors. Bind neighbor filters to all PIM-enabled interfaces.
Step 1: Configure an ACL that will specify the authorized PIM neighbors.

```text
router(config)#ip access-list standard filter_1
router(config-std-acl-filter_1)#permit 10.13.24.9/24
router(config-std-acl-filter_1)#exit
```

Step 2: Configure a PIM neighbor-filter command and apply it on all PIM-enabled
interfaces that are referencing the PIM neighbor ACL.

```text
router(config)#interface vlan 4
router(config-if-Vl4)#pim ipv4 neighbor-filter filter_1
router(config-if-Vl4)#exit
```

## 1.14 ARST-RT-000140 The Arista multicast edge router must be configured to establish boundaries for administratively scoped multicast traffic. (Manual)

Level: CAT III

Step 1: Configure the Arista router ACL to deny packets with multicast administratively
scoped destination addresses.

```text
router(config)#ip access-list standard mbac1
router(config-std-acl-mbac1)#10 deny 239.120.10.0/24
router(config-std-acl-mbac1)#20 permit 224.0.0.0/4
router(config-std-acl-mbac1)#exit
```

Step 2: Apply the multicast boundary at the appropriate interfaces.

```text
router(config)#interface vlan 200
router(config-if-Vl200)#multicast ipv4 boundary mbac1 out
router(config-if-Vl200)#exit
```

## 1.15 ARST-RT-000150 The Arista router must be configured to have all inactive interfaces disabled. (Manual)

Level: CAT III

Delete inactive sub-interfaces and disable and delete the configuration of any inactive
ports on the router.
Deleting the sub-interface:

```text
router(config)#no interface Ethernet8.100
```

Disabling the interface:

```text
router(config)#interface Ethernet 8-10
router(config-if-Et8-10)#shutdown
```

Resetting the interface to the default-configuration:

```text
router(config)#default interface Ethernet 8
```

## 1.16 ARST-RT-000160 The Arista perimeter router must be configured to protect an enclave connected to an alternate gateway by using an inbound filter that only permits packets with destination addresses within the sites address space. (Manual)

Level: CAT I

This requirement is not applicable for the DODIN backbone.
Configure the router for ingress filter of the perimeter router connected to an alternate
gateway to only permit packets with destination addresses of the site's NIPRNet
address space or a destination address belonging to the address block assigned by the
alternate gateway network service provider.
Step 1: Configure an ACL inbound to the interface-facing service provider.

```text
LEAF-1A(config)#ip access-list NIPRNet_ACL
LEAF-1A(config-acl-NIPRNet_ACL)#permit tcp any host 10.51.12.34 eq www
LEAF-1A(config-acl-NIPRNet_ACL)#permit icmp host 10.51.12.25 host 10.51.12.65 echo
LEAF-1A(config-acl-NIPRNet_ACL)#permit icmp host 10.51.12.25 host 10.51.12.65 echo-reply
LEAF-1A(config-acl-NIPRNet_ACL)#permit 50 any host 10.51.12.28
LEAF-1A(config-acl-NIPRNet_ACL)#permit gre any host 10.51.12.28
LEAF-1A(config-acl-NIPRNet_ACL)#deny ip any any log
```

Step 2: Apply the ACL to the internet service provider-facing interface.

```text
LEAF-1A(config)#interface ethernet 3
LEAF-1A(config-if-Et3)#ip access-group NIPRNet_ACL in
```

## 1.17 ARST-RT-000170 The Arista perimeter router must be configured to not be a Border Gateway Protocol (BGP) peer to an alternate gateway service provider. (Manual)

Level: CAT I

This requirement is not applicable for the DODIN backbone.
Configure a static route on the perimeter router to reach the AS of a router connecting
to an alternate gateway.
router(config)#ip route 192.168.67.0/24 12.15.4.9

## 1.18 ARST-RT-000180 The Arista perimeter router must be configured to not redistribute static routes to an alternate gateway service provider into BGP or an IGP peering with the NIPRNet or to other autonomous systems. (Manual)

Level: CAT III

This requirement is not applicable for the DODIN backbone.
Configure the router so static routes are not redistributed to an alternate gateway into
either an Exterior Gateway Protocol or Interior Gateway Protocol to the NIPRNet or to
other autonomous systems.
Review the BGP and IGP configurations and remove the redistribute static statement if
it is configured.
BGP Example:
router bgp 1500
no redistribute static
OSPF Example:
router ospf 1500
no redistribute static
RIP Example:
router rip
no redistribute static

## 1.19 ARST-RT-000190 The out-of-band management (OOBM) Arista gateway router must be configured to have separate IGP instances for the managed network and management network. (Manual)

Level: CAT II

This requirement is not applicable for the DODIN backbone.
Configure the Arista router to enforce that Interior Gateway Protocol instances
configured on the OOBM gateway router peer only with their own routing domain.
Configuring OSPF:
Step 1: Configure the interface and OOBM vrf instance.

```text
vrf instance OOBM
ip routing vrf OOBM
LEAF-1A(config)#interface Vlan 2
LEAF-1A(config-if-Vl2)#description Connection to OOBM-LAN-Ethernet4
LEAF-1A(config-if-Vl2)#vrf OOBM
LEAF-1A(config-if-Vl2)#mtu 9214
LEAF-1A(config-if-Vl2)#no routerport
LEAF-1A(config-if-Vl2)#ip address 10.1.12.7/31
```

Step 2: Advertise the subnet in OSPF process 100.

```text
LEAF-1A(config-router-rip)#router ospf 100 vrf OOBM
LEAF-1A(config-router-ospf)#network 10.1.12.0/24 area 0.0.0.0
```

Step 3: Configure the interface and LAN vrf instance.

```text
vrf instance LAN
ip routing vrf LAN
LEAF-1A(config)#interface Ethernet8
LEAF-1A(config-if-Et8)#description Connection to Private-LAN-Ethernet4
LEAF-1A(config-if-Et8)#vrf LAN
LEAF-1A(config-if-Et8)#mtu 9214
LEAF-1A(config-if-Et8)#no routerport
LEAF-1A(config-if-Et8)#ip address 172.16.35.135/31
```

Step 4: Advertise the subnet in OSPF process 200.

```text
LEAF-1A(config-router-ospf)#router ospf 200 vrf LAN
LEAF-1A(config-router-rip)#network 172.16.35.0/24 area 0.0.0.0
```

## 1.20 ARST-RT-000200 The out-of-band management (OOBM) Arista gateway router must be configured to not redistribute routes between the management network routing domain and the managed network routing domain. (Manual)

Level: CAT II

This requirement is not applicable for the DODIN backbone.
Configure the Interior Gateway Protocol instance used for the managed network to
prohibit redistribution of routes into the Interior Gateway Protocol instance used for the
management network and vice versa.
PROD IGP Routing Domain:
Step 1: Configure the interface.

```text
interface Et3/17/1
 description To_PROD
 ip address 10.1.12.1/24
```

Step 2: Configure the OSPF process to remove the IGP redistribution.

```text
router ospf 100
   network 10.1.0.0/24 area 0.0.0.0
   no redistribute rip
```

OOBM IGP Routing Domain, running on the management network
Step 3: Configure the interface.

```text
interface Et3/17/1
 description To_OOBM
 ip address 172.16.10.1/24
```

Step 4: Configure the RIP process to remove the IGP redistribution.

```text
router rip
   network 172.16.10.0/24
   no redistribute ospf
   no shutdown
```

## 1.21 ARST-RT-000210 The multicast Rendezvous Point (RP) Arista router must be configured to filter Protocol Independent Multicast (PIM) Register and Join messages received from the Designated Router (DR) for any undesirable multicast groups and sources. (Manual)

Level: CAT III

Configure the RP router to filter PIM register and join messages received from a
multicast DR for any undesirable multicast groups or sources.
Step 1: Configure an ACL to filter the multicast groups.

```text
LEAF-1A(config)#ip access-list standard ALLOWED_MULTICAST_GROUP
LEAF-1A(config-std-acl-ALLOWED_MULTICAST_GROUP)#10 permit 224.0.0.0/8
LEAF-1A(config-std-acl-ALLOWED_MULTICAST_GROUP)#20 deny any
```

Step 2: Apply the ACL in the PIM process globally.

```text
LEAF-1A(config)#router pim sparse-mode
LEAF-1A(config-router-pim-sparse)#ipv4
LEAF-1A(config-router-pim-sparse-ipv4)#rp address 100.2.1.6 access-list ALLOWED_MULTICAST_GROUP
```

## 1.22 ARST-RT-000230 The Arista router must be configured to produce audit records containing information to establish where the events occurred. (Manual)

Level: CAT II

Configure the router to record the interface in the log record for packets being dropped.
Step 1: Configure the ACL.

```text
router(config)#ip access-list test1
router(config-acl-test1)#15 permit ip 10.30.30.0/24 host 10.20.10.1
router(config-acl-test1)#15 deny ip 10.30.10.0/24 host 10.20.10.1 log
```

Step 2: Apply the ACL ingress on the appropriate interface.

```text
router(config)#interface ethernet 3
router(config-if-Et3)#ip access-group test1 in
```

## 1.23 ARST-RT-000260 The Arista router must be configured to have all non-essential capabilities disabled. (Manual)

Level: CAT III

Remove unneeded services and functions from the router. Removal is recommended
because the service or function may be inadvertently enabled otherwise. However, if
removal is not possible, disable the service or function.
Step 1: Configure the Arista device to disable the features that are not required.

```text
no logging console
no ip domain lookup source-interface lo0
no ntp
no mlag configuration
no dhcp server
```

Step 2: Configure the Arista device to disable the use of VLAN 1.

```text
vlan 1 state suspend
interface e1
!
```

Step 3: Configure all unused ports to designated VLAN and suspend the VLAN to
disable all unused ports.

```text
routerport trunk native vlan 1000
  routerport trunk allowed vlan except 1
```

## 1.24 ARST-RT-000280 The Arista router must be configured to authenticate all routing protocol messages using NIST-validated FIPS 198-1 message authentication code algorithm. (Manual)

Level: CAT II

Configure routing protocol authentication to use a NIST-validated FIPS 198-1 message
authentication code algorithm.
OSPFv2:

```text
router(config)#interface Eth12
router(config-int-Eth12)#ip ospf authentication message-digest
router(config-int-Eth12)#ip ospf message-digest-key 23 sha256 0 arista123
```

BGP:
Step 1: The Arista router must configure the system clock, which will affect the valid key
for a given profile and should be used with caution.

```text
router(config)#clock set hh:mm:ss  Current time
```

Step 2: The Arista router must be configured for management security profile
\<profile_name\> and keys for BGP neighbor sessions.

```text
router(config)#management security
router(config-man-sec)#session shared-secret profile BGP-SHA
router(config-man-sec-sh-sec-profile-BGP-SHA)#secret 5 password1 2022-10-05 14:34:01 2022–12-05 14:34:01
router(config-man-sec-sh-sec-profile-BGP-SHA)#secret 10 password2 2022-12-05 14:34:01 2023-03-05 14:34:01
router(config-man-sec-sh-sec-profile-BGP-SHA)#secret 15 password3 2023-10-05 14:34:01 <not to exceed 180 days>
```

Step 3: The Arista router must configure the BGP Neighbor to select the profile for use
in TCP AO.

```text
router(config)#router bgp 65000
router(config-router-bgp)#neighbor 2.2.2.2 password shared-secret profile BGP-SHA1 algorithm aes-128-cmac-96
router(config-router-bgp)#exit
router(config)#write memory
```

## 1.25 ARST-RT-000290 The MPLS router with RSVP-TE enabled must be configured with message pacing or refresh reduction to adjust maximum number of RSVP messages to an output queue based on the link speed and input queue size of adjacent core routers. (Manual)

Level: CAT III

Configure the router for Refresh Overhead Reduction if using RSVP.
Refresh Overhead Reduction (RFC 2961) can be enabled to support sending message
IDs and refreshing state with refresh messages by setting the refresh method to
"bundled".

```text
(config-mpls-rsvp)# no shutdown
(config-mpls-rsvp)# refresh method bundled
```

This is also the default setting. The above command will reset back to default.

## 1.26 ARST-RT-000300 The PE router must be configured to enforce a Quality-of-Service (QoS) policy to limit the effects of packet flooding denial-of-service (DoS) attacks. (Manual)

Level: CAT II

Implement a mechanism for traffic prioritization and bandwidth reservation. This
mechanism must enforce the traffic priorities specified by the Combatant
Commands/Services/Agencies.
Step 1: Configure the Arista router for traffic queuing based on traffic prioritization and
bandwidth reservation.

```text
router(config)#vlan 4033
   trunk group 4033
!
interface Port-Channel33
   description L3-PO33->Distro1-QFX5200-32C-100G
   routerport trunk allowed vlan 2100-2102,4033
   routerport mode trunk
   routerport trunk group 4033
   qos trust dscp
   !
   tx-queue 0
      bandwidth percent 20
   !
   tx-queue 1
      bandwidth percent 40
      shape rate 40088888
   !
   tx-queue 2
      bandwidth percent 15
      shape rate 15022222
  !
   tx-queue 3
      bandwidth percent 25
      shape rate 25250000
```

Step 2: Configure the Arista router differentiated services code point (DSCP) with a 6-bit
field in the IP header, which marks all traffic for protocol-specific traffic with the
configured DSCP value.

```text
router(config)#qos map dscp 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 40 41 42 43 44 46 47 48 50 51 52 53 54 55 56 57 58 59 60 61 62 63 to traffic-class 0
qos map dscp 11 to traffic-class 1
qos map dscp 39 to traffic-class 2
qos map dscp 15 49 to traffic-class 3
!
```

Step 3: Configure the Arista router trusted routed links with the quality of service port
trust mode on the Ethernet interface.

```text
router(config)#interface Ethernet 2
description OSPF LINK TO DODIN ENCLAVE
   no routerport
   ip address 172.16.50.1/30
   ipv6 nd ra hop-limit 32
   ip access-group STIG in
   ip ospf authentication message-digest
   ip ospf message-digest-key 1 md5 7 OQ62NhxhqcbWEps4eZjZOg==
   ipv6 ospf encryption ipsec spi 1 esp null sha1 passphrase 7 ZauLr6BwU+Q1MGMLbbys9A==
   qos trust dscp
```

## 1.27 ARST-RT-000320 The PE router must be configured to enforce a Quality-of-Service (QoS) policy in accordance with the QoS GIG Technical Profile. (Manual)

Level: CAT III

Configure a QoS policy on each router in accordance with the QoS GIG Technical
Profile.
Step 1: Configure the Arista router class-maps to match on DSCP Quality of Service
Differentiated Service Code Points (DSCP) values to identify four traffic-class into Class
0 (0-7, 16-38, 40-44, 46-48, 50-63) Class 1 (11) Class 2 (39) Class 3 (15, 49).

```text
router(config)#qos map
qos map dscp 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 40 41 42 43 44 46 47 48 50 51 52 53 54 55 56 57 58 59 60 61 62 63 to traffic-class 0
qos map dscp 11 to traffic-class 1
qos map dscp 39 to traffic-class 2
qos map dscp 15 49 to traffic-class 3
!
```

Step 2: Configure the Arista router bandwidth and shape rates based on four queues
defined by DSCP and the defined class-maps in accordance with the QoS GIG
Technical Profile.

```text
router(config)#interface Port-Channel33
router(config-if-po33)#description PO33->Distro1-QFX5200-32C-100G
   routerport trunk allowed vlan 2100-2102,4033
   routerport mode trunk
   routerport trunk group 4033
   qos trust dscp
   !
   tx-queue 0
      bandwidth percent 20
   !
   tx-queue 1
      bandwidth percent 40
      shape rate 40088888
   !
   tx-queue 2
      bandwidth percent 15
      shape rate 15022222
   !
   tx-queue 3
      bandwidth percent 25
      shape rate 25250000
!
```

Step 3: Configure the Arista router for queues 0 through 3 for Interface (Port-
Channel33) as round robin, with voice strict-priority, and then allocate bandwidth for four
queues. queue (0) 19.6%, queue (1) 39.6%, queue (2) 14.9%, and queue (3) 24.9%.
allowing for control-plane and protocol management traffic. These configurations allow
burst traffic levels and shape rates for maximum outbound traffic bandwidth per queue.

```text
router#sh qos int po33
Port-Channel33:
   Trust Mode: DSCP
   Default COS: 0
   Default DSCP: 0
   Port shaping rate: enabled
  Tx    Bandwidth     Bandwidth                   Shape Rate         Priority ECN/WRED
 Queue  (percent)     Guaranteed (units)           (units)
 ----------------------------------------------------------------------------------------
   7        -             - ( - )              -            ( - )      SP
D
   6        -             - ( - )              -            ( - )      SP
D
   5        -             - ( - )              -            ( - )      SP
D
   4        -             - ( - )              -            ( - )      SP
D
   3        25          - ( - )           24.9      (Gbps)   SP        D
   2        15          - ( - )           14.9      (Gbps)   RR       D
   1        40          - ( - )           39.6      (Gbps)   RR       D
   0        20          - ( - )              -            ( - )       RR
D
Legend:
RR -> Round Robin
SP -> Strict Priority
 - -> Not Applicable / Not Configured
 % -> Percentage of reference
ECN/WRED: L -> Queue Length ECN Enabled     W -> WRED Enabled     D -> Disabled
```

## 1.28 ARST-RT-000310 The PE router must be configured to enforce a Quality-of-Service (QoS) policy in accordance with the QoS DODIN Technical Profile. (Manual)

Level: CAT III

Step 1: Configure the Arista router class-maps to match on DSCP Quality of Service
values to identify four traffic-class into Class 0 (0-7, 16-38, 40-44, 46-48, 50-63) Class 1
(11) Class 2 (39) Class 3 (15, 49).

```text
router(config)#qos map
qos map dscp 0 1 2 3 4 5 6 7 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 32 33 34 35 36 37 38 40 41 42 43 44 46 47 48 50 51 52 53 54 55 56 57 58 59 60 61 62 63 to traffic-class 0
qos map dscp 11 to traffic-class 1
qos map dscp 39 to traffic-class 2
qos map dscp 15 49 to traffic-class 3
!
```

Step 2: Configure the Arista router bandwidth and shape rates based on four queues
defined by DSCP and the defined class-maps in accordance with the QoS GIG
Technical Profile.

```text
router(config)#interface Port-Channel33
router(config-if-po33)#description PO33->Distro1-QFX5200-32C-100G
   routerport trunk allowed vlan 2100-2102,4033
   routerport mode trunk
   routerport trunk group 4033
   qos trust dscp
   !
   tx-queue 0
      bandwidth percent 20
   !
   tx-queue 1
      bandwidth percent 40
      shape rate 40088888
   !
   tx-queue 2
      bandwidth percent 15
      shape rate 15022222
   !
   tx-queue 3
      bandwidth percent 25
      shape rate 25250000
!
```

Step 3: Configure the Arista router for queues 0 through 3 for Interface (Port-
Channel33) as round robin, with voice strict-priority, and then allocate bandwidth for four
queues: queue (0) 19.6%, queue (1) 39.6%, queue (2) 14.9%, and queue (3) 24.9%,
allowing for control-plane and protocol management traffic. These configurations allow
burst traffic levels and shape rates for maximum outbound traffic bandwidth per queue.

```text
router#sh qos int po33
Port-Channel33:
   Trust Mode: DSCP
   Default COS: 0
   Default DSCP: 0
   Port shaping rate: enabled
  Tx    Bandwidth     Bandwidth                   Shape Rate         Priority ECN/WRED
 Queue  (percent)     Guaranteed (units)           (units)
 ----------------------------------------------------------------------------------------
   7        -             - ( - )              -            ( - )      SP
D
   6        -             - ( - )              -            ( - )      SP
D
   5        -             - ( - )              -            ( - )      SP
D
   4        -             - ( - )              -            ( - )      SP
D
   3        25          - ( - )           24.9      (Gbps)   SP        D
   2        15          - ( - )           14.9      (Gbps)   RR       D
   1        40          - ( - )           39.6      (Gbps)   RR       D
   0        20          - ( - )              -            ( - )       RR
D
Legend:
RR -> Round Robin
SP -> Strict Priority
 - -> Not Applicable / Not Configured
 % -> Percentage of reference
ECN/WRED: L -> Queue Length ECN Enabled     W -> WRED Enabled     D -> Disabled
```

## 1.29 ARST-RT-000330 The Arista perimeter router must be configured to deny network traffic by default and allow network traffic by exception. (Manual)

Level: CAT I

This requirement is not applicable for the DODIN backbone.
Configure the Arista perimeter router to deny network traffic by default and allow
network traffic by exception.
Step 1: Configure an ACL inbound to allow traffic per the requirement and deny all by
default.

```text
ip access-list INBOUND
   10 permit tcp 10.10.10.0/24 host 10.20.10.1 eq ssh telnet
   20 permit tcp 10.10.10.0/24 any eq www https
   30 permit udp 10.20.20.0/24 any eq bootps snmp
```

Step 2: Apply the ACL inbound on all external interfaces.

```text
router(config)#interface ethernet 13
router(config-if-Et13)#ip access-group INBOUND in
```

## 1.30 ARST-RT-000340 The Arista router must be configured to restrict traffic destined to itself. (Manual)

Level: CAT I

Configure all Arista routers with receive path filters to restrict traffic destined to the
router.
Step 1: Configure the Control plane policy to restrict the LLDP traffic to CPU.

```text
router(config)#policy-map type copp copp-system-policy
router(config-pmap-copp-system-policy)#class copp-system-lldp
router(config-pmap-c-copp-system-policy-copp-system-lldp)#bandwidth kbps 500
```

Step 2: Configure an ACL inbound to allow traffic per the requirement and deny all by
default.

```text
ip access-list INBOUND
   10 permit tcp 10.10.10.0/24 host 10.20.10.1 eq ssh telnet
   20 permit tcp 10.10.10.0/24 any eq www https
   30 permit udp 10.20.20.0/24 any eq bootps snmp
```

Step 3: Apply the ACL inbound on all external interfaces.

```text
router(config)#interface ethernet 13
router(config-if-Et13)#ip access-group INBOUND in
```

## 1.31 ARST-RT-000350 The Arista router must be configured to drop all fragmented Internet Control Message Protocol (ICMP) packets destined to itself. (Manual)

Level: CAT II

Ensure all Arista routers have their receive path filter configured to drop all fragmented
ICMP packets.
Step 1: Configure the ACL to filter the fragmented ICMP packets destined to itself.

```text
LEAF-1A(config)#ip access-list ICMP_FRAGMENTS
LEAF-1A(config-acl-ICMP_FRAGMENTS)# 10 deny ip any any fragments
LEAF-1A(config-acl-ICMP_FRAGMENTS)# 20 permit ip any any
LEAF-1A(config-acl-ICMP_FRAGMENTS)# exit
```

Step 2: Apply the ACL to the external interfaces.

```text
LEAF-1A(config)#interface ethernet 5
LEAF-1A(config-if-Et5)# ip access-group ICMP_FRAGMENTS in
```

## 1.32 ARST-RT-000380 The Arista perimeter router must be configured to filter egress traffic at the internal interface on an inbound direction. (Manual)

Level: CAT II

This requirement is not applicable for the DODIN backbone.
Step 1: Configure an egress ACL bound to the internal interface in an inbound direction
to filter traffic leaving the network.

```text
Leaf2(config)#ip access-list WAN_OUT
Leaf2(config-acl-WAN_OUT)#10 permit tcp any host 180.20.10.1 eq ssh telnet
Leaf2(config-acl-WAN_OUT)#20 permit ip any 190.16.10.0/24
Leaf2(config-acl-WAN_OUT)#30 permit udp any host 67.56.10.2 eq bootps snmp
Leaf2(config-acl-WAN_OUT)#40 deny tcp any 208.73.210.0 0.0.1.255
Leaf2(config-acl-WAN_OUT)#50 deny udp any 208.73.210.0 0.0.1.255
Leaf2(config-acl-WAN_OUT)#60 deny icmp any any
Leaf2(config-acl-WAN_OUT)#70 permit ip any any
```

Step 2: Apply the ACL inbound on all external interfaces.

```text
Leaf2(config)#interface ethernet 8
Leaf2(config-if-Et8)#  ip access-group WAN_OUT in
```

## 1.33 ARST-RT-000390 The Arista BGP router must be configured to reject outbound route advertisements for any prefixes belonging to the IP core. (Manual)

Level: CAT II

Configure all eBGP Arista routers to filter outbound route advertisements belonging to
the IP core.
Step 1: Configure an outbound route advertise filter and configure CE Arista MLS to
advertise the filter to IP Core PE (100.1.0.128). Also configure an IP prefix list named
FILTER_OUT to specify the 172.16.1.0/24 subnet for outbound route advertisements
filtering.

```text
LEAF-1A(config)#ip prefix-list FILTER_OUT seq 10 permit 172.16.1.0/24
```

Step 2: Apply the prefix-list outbound with the BGP neighbor in BGP process.

```text
LEAF-1A(config)#router bgp 65001
LEAF-1A(config-router-bgp)#neighbor 100.1.0.128 remote-as 65200
LEAF-1A(config-router-bgp)#neighbor 100.1.0.128 prefix-list FILTER_OUT out
LEAF-1A(config-router-bgp)# exit
```

## 1.34 ARST-RT-000370 The Arista perimeter router must be configured to filter ingress traffic at the external interface on an inbound direction. (Manual)

Level: CAT II

This requirement is not applicable for the DODIN backbone.
Bind the ingress ACL to the external interface (inbound).
Step 1: Configure the ACL.

```text
LEAF-1A(config)#ip access-list INBOUND
LEAF-1A(config-acl-INBOUND)#10 permit tcp 10.10.10.0/24 host 10.20.10.1 eq ssh telnet
LEAF-1A(config-acl-INBOUND)#20 permit ip 10.10.10.0/24 192.168.10.0/24
LEAF-1A(config-acl-INBOUND)#30 permit udp 10.20.20.0/24 any eq bootps snmp
LEAF-1A(config-acl-INBOUND)#40 deny ip any any log
```

Step 2: Apply the ACL inbound on all external interfaces.

```text
LEAF-1A(config)#interface ethernet 13
LEAF-1A(config-if-Et13)#ip access-group INBOUND in
```

## 1.35 ARST-RT-000400 The Arista router must be configured to block any traffic that is destined to IP core infrastructure. (Manual)

Level: CAT I

Configure protection for the IP core to be implemented at the edges by blocking any
traffic with a destination address assigned to the IP core infrastructure.
Step 1: Configure an ingress ACL to drop any traffic with destination address assigned
to the IP core infrastructure.

```text
router(config)#ip access-list DROP_INBOUND
router(config-acl-DROP_INBOUND)#deny ip any 172.16.0.0/16 log
router(config-acl-DROP_INBOUND)#permit icmp any any
router(config-acl-DROP_INBOUND)#permit ip any any
router(config-acl-DROP_INBOUND)#exit
```

Step 2: Apply the ACL to all CE-facing interfaces inbound to drop all the traffic coming
toward the CE.

```text
router(config)#interface Ethernet 2
router(config-if-Et2)#ip access-group DROP_INBOUND in
router(config-if-Et2)#end
```

## 1.36 ARST-RT-000410 The Arista router must be configured with Unicast Reverse Path Forwarding (uRPF) loose mode enabled on all CE-facing interfaces. (Manual)

Level: CAT II

Enable uRPF loose mode on all CE-facing interfaces.
Configure uRPF loose mode on all CE-facing interfaces.

```text
router(config)#interface Ethernet 3/17/1
router(config-if-Et3/17/1)#ip verify unicast source reachable-via any router(config-if-Et3/17/1)#end
```

## 1.37 ARST-RT-000420 The out-of-band management (OOBM) Arista gateway router must be configured to forward only authorized management traffic to the Network Operations Center (NOC). (Manual)

Level: CAT II

This requirement is not applicable for the DODIN backbone.
Configure filters based on port, source IP address, and destination IP address to permit
only authorized management traffic into IPsec tunnels or the OOBM interface used for
forwarding management data.
Step 1: To configure an ACL to allow only management traffic to be forwarded through
the OOBM interface or IPsec tunnel, execute the command "sh ip access-list".

```text
ip access-list OOBM_to_MGMT
   10 permit tcp 10.10.10.0/24 host 10.20.10.1 eq ssh
   20 permit ip 10.10.10.0/24 192.168.10.0/24
   30 permit udp 10.20.20.0/24 any eq bootps snmp
```

Step 2: To apply the ACL outbound on the OOBM interface, execute the command "sh
run int Eth YY".

```text
interface ethernet 1
  description OOBM to MGMT link
  ip access-group OOBM_to_MGMT out
```

## 1.38 ARST-RT-000430 The out-of-band management (OOBM) Arista gateway router must be configured to block any traffic destined to itself that is not sourced from the OOBM network or the NOC. (Manual)

Level: CAT II

This requirement is not applicable for the DODIN backbone.
Ensure traffic from the managed network is not able to access the OOBM gateway
router using either receive path or interface ingress ACLs.
Step 1: Configure the ACL to restrict all management plane traffic.

```text
ip access-list OOBM_ACL
   permit tcp 192.168.10.0/24 any eq ssh
   permit udp host 172.16.12.42 any eq snmp
   permit udp host 172.16.12.41 any eq ntp
   permit icmp 172.16.12.0/24 any
   deny ip any any log
```

Step 2: Apply the ACL ingress. Execute the command "sh run int Eth YY".

```text
interface ethernet 1
  description LAN link
  ip access-group OOBM_ACL in
```

## 1.39 ARST-RT-000440 The Arista router must be configured to only permit management traffic that ingresses and egresses the out-of-band management (OOBM) interface. (Manual)

Level: CAT II

If the Arista management interface is a routed interface, it must be configured with both
an ingress and egress ACL.
Step 1: Configure the ingress filter to only allow management, IGP, and ICMP traffic.

```text
LEAF-1A(config)#ip access-list FILTER_INBOUND
LEAF-1A(config-acl-FILTER_INBOUND)#permit ospf any any
LEAF-1A(config-acl-FILTER_INBOUND)#permit icmp any any echo
LEAF-1A(config-acl-FILTER_INBOUND)#permit icmp any any echo-reply
LEAF-1A(config-acl-FILTER_INBOUND)#permit ip 10.10.10.0/24 any
LEAF-1A(config-acl-FILTER_INBOUND)#deny ip any any log
```

Step 2: Configure the outbound filter to only allow management, IGP, and ICMP traffic.

```text
LEAF-1A(config)#ip access-list FILTER_OUTBOUND
LEAF-1A(config-acl-FILTER_OUTBOUND)#permit ospf any any
LEAF-1A(config-acl-FILTER_OUTBOUND)#permit icmp any any echo
LEAF-1A(config-acl-FILTER_OUTBOUND)#permit icmp any any echo-reply
LEAF-1A(config-acl-FILTER_OUTBOUND)#permit ip any 10.10.10.0/24
LEAF-1A(config-acl-FILTER_OUTBOUND)#deny ip any any log
```

Step 3: Set the managed interface to have an inbound and outbound ACL configured.

```text
LEAF-1A(config)#interface ethernet 3
LEAF-1A(config-if-Et3)# ip access-group FILTER_INBOUND in
LEAF-1A(config-if-Et3)# ip access-group FILTER_OUTBOUND out
```

## 1.40 ARST-RT-000450 The Arista perimeter router must be configured to restrict it from accepting outbound IP packets that contain an illegitimate address in the source address field via egress filter or by enabling Unicast Reverse Path Forwarding (uRPF). (Manual)

Level: CAT I

This requirement is not applicable for the DODIN backbone.
Configure the Arista router to ensure an egress filter or uRPF is configured to restrict
the router from accepting any outbound IP packet that contains an external IP address
in the source field.

```text
LEAF-1A(config)#interface Ethernet3/17/1
LEAF-1A(config)#ip address 172.16.43.3/24
LEAF-1A(config)#ip verify unicast source reachable-via rx
```

## 1.41 ARST-RT-000470 The Arista BGP router must be configured to use a unique key for each autonomous system (AS) that it peers with. (Manual)

Level: CAT II

Configure all eBGP Arista routers with unique keys for each eBGP neighbor that it peers
with.
To configure BGP authentication, in the BGP configuration mode interface, when adding
neighbors, include the following statement:

```text
router bgp NN
neighbor 100.1.0.0  password 0 [password-string]
```

## 1.42 ARST-RT-000480 The PE router providing MPLS Layer 2 Virtual Private Network (L2VPN) services must be configured to authenticate targeted Label Distribution Protocol (LDP) sessions used to exchange virtual circuit (VC) information using a FIPS-approved message authentication code algorithm. (Manual)

Level: CAT II

Implement authentication for all targeted LDP sessions using a FIPS-approved
message authentication code algorithm.
Step 1: Configure the mpls LDP on the Arista MLS.

```text
PE11(config)#mpls ldp
PE11(config-mpls-ldp)#router-id interface Loopback0
PE11(config-mpls-ldp)#no shutdown
```

Step 2: Enable the authentication for LDP neighbors.

```text
PE11(config-mpls-ldp)#password 0 xxxxx
```

## 1.43 ARST-RT-000490 The Arista router must not be configured to have any zero-touch deployment feature enabled when connected to an operational network. (Manual)

Level: CAT II

Disable all configuration auto-loading or zero-touch deployment features.

```text
LEAF-1A(config)#zerotouch disable
```

## 1.44 ARST-RT-000510 The Arista router must be configured to have gratuitous ARP disabled on all external interfaces. (Manual)

Level: CAT II

Disable gratuitous ARP on all external interfaces.
Disable

```text
interface Ethernet 2
  no arp gratuitous accept
```

## 1.45 ARST-RT-000520 The Arista router must be configured to have IP directed broadcast disabled on all interfaces. (Manual)

Level: CAT III

Disable IP directed broadcasts on all layer 3 interfaces.

```text
LEAF-1A(config)#interface Ethernet 2
LEAF-1A(config-if-Et2)# ip address 10.1.12.1/24
LEAF-1A(config-if-Et2)# no ip directed-broadcast
```

## 1.46 ARST-RT-000530 The Arista router must be configured to have Internet Control Message Protocol (ICMP) unreachable notifications disabled on all external interfaces. (Manual)

Level: CAT II

Disable ICMP unreachable notifications on all external interfaces.
Step 1: The Arista router can be configured to filter out the ICMP Unreachable for (Type
3) code 0 (Network unreachable) IPv4 and IPv6 packets with the following command:

```text
router(config)#ip icmp rate-limit-unreachable 0
router(config)#ipv6 icmp rate-limit-unreachable 0
```

Step 2: The Arista router can be configured to filter out the ICMP Unreachable for (Type
3) code 1 (Network unreachable) IPv4 and IPv6 packets with the following command:

```text
router(config)#ip access-list BLK-ICMP-Unreachables
10 deny icmp any any host-unreachable
20 permit ip any any
!
```

Step 3: This would need to be applied on the egress interface (for example as in et1
below):

```text
router(config)#interface ethernet1
no routerport
ip address 32.1.1.12/24
ip access-group BLK-ICMP-Unreachables out
!
```

## 1.47 ARST-RT-000540 The Arista router must be configured to have Internet Control Message Protocol (ICMP) mask replies disabled on all external interfaces. (Manual)

Level: CAT II

Step 1: Disable ICMP mask replies on all external interfaces.

```text
ip access-group DENY_ICMP_MASK_REPLY
 deny icmp any any mask-reply
 permit ip any any
```

Step 2: Apply the ACL outbound on interfaces.

```text
interface Ethernet 2
 ip access-group DENY_ICMP_MASK_REPLY out
```

## 1.48 ARST-RT-000550 The Arista router must be configured to have Internet Control Message Protocol (ICMP) redirects disabled on all external interfaces. (Manual)

Level: CAT II

Step 1: Disable ICMP redirects on all external interfaces.

```text
ip access-group DENY_REDIRECT
 deny icmp any any redirect
 permit ip any any
```

Step 2: Apply the ACL outbound on interfaces.

```text
interface Ethernet 2
description EXTERNAL INTERFACE
 ip access-group DENY_REDIRECT in
```

## 1.49 ARST-RT-000570 The Arista BGP router must be configured to limit the prefix size on any inbound route advertisement to /24 or the least significant prefixes issued to the customer. (Manual)

Level: CAT III

This requirement is not applicable for the DODIN backbone.
Ensure all eBGP Arista routers are configured to limit the prefix size on any route
advertisement to /24 or the least significant prefixes issued to the customer.
Step 1: Configure the prefix-list.

```text
ip prefix-list ADVERTISE_ROUTES deny 0.0.0.0/0 ge 25
ip prefix-list ADVERTISE_ROUTES permit 0.0.0.0/0 le 32
```

Step 2: Apply the prefix-list in the BGP process inbound.

```text
LEAF-1A(config)#router bgp 65000
LEAF-1A(config)# neighbor 10.1.12.2 prefix-list ADVERTISE_ROUTES in
```

## 1.50 ARST-RT-000560 The Arista BGP router must be configured to use the maximum prefixes feature to protect against route table flooding and prefix de-aggregation attacks. (Manual)

Level: CAT II

Configure all eBGP Arista routers to use the maximum prefixes feature to protect
against route table flooding and prefix deaggregation attacks.
Configure each BGP neighbor to control the number of prefixes.

```text
router bgp NNN
 neighbor x.1.12.1 remote-as YYY
 neighbor x.1.12.1 maximum-routes 12000
 neighbor x.1.12.1 maximum-accepted-routes 10000
```

## 1.51 ARST-RT-000580 The multicast Rendezvous Point (RP) Arista router must be configured to limit the multicast forwarding cache so that its resources are not saturated by managing an overwhelming number of Protocol Independent Multicast (PIM) and Multicast Source Discovery Protocol (MSDP) source-active entries. (Manual)

Level: CAT III

Configure the Arista MSDP-enabled RP routers to limit the multicast forwarding cache
for source-active entries.
Step 1: Configure the ACL.

```text
ip access-list PIM_NEIGHBOR_SA_FILTER
   10 deny ip any 224.1.1.0/24
   20 deny ip any 224.1.2.0/24
   30 deny ip any 224.1.3.0/24
   40 deny ip any 224.1.4.0/24
   100 permit ip any any
```

Step 2: Apply the ACL in MSDP peer and define the multicast forwarding cache for
source-active entries.

```text
router msdp
 peer 10.1.12.2
  sa-filter in PIM_NEIGHBOR_SA_FILTER
  sa-limit 500
```

## 1.52 ARST-RT-000590 The Arista multicast Designated Router (DR) must be configured to increase the shortest-path tree (SPT) threshold or set it to infinity to minimalize source-group (S, G) state within the multicast topology where Any Source Multicast (ASM) is deployed. (Manual)

Level: CAT II

Configure the Arista multicast router to increase the SPT threshold or set it to infinity to
minimalize (S, G) state within the multicast topology where ASM is deployed.

```text
LEAF-1A(config)#router pim sparse-mode
LEAF-1A(config-router-pim-sparse)#ipv4
LEAF-1A(config-router-pim-sparse-ipv4)#spt threshold infinity
```

## 1.53 ARST-RT-000600 The Arista BGP router must be configured to enable the Generalized TTL Security Mechanism (GTSM). (Manual)

Level: CAT III

Configure all Exterior Border Gateway Protocol peering sessions to use GTSM.

```text
router bgp 65000
 neighbor 10.1.12.2 ttl maximum-hops 2
```

## 1.54 ARST-RT-000610 The Arista perimeter router must be configured to only allow incoming communications from authorized sources to be routed to authorized destinations. (Manual)

Level: CAT II

This requirement is not applicable for the DODIN backbone.
Configure the Arista router to allow only incoming communications from authorized
sources to be routed to authorized destinations, such as the example shown below.

```text
LEAF-1A(config-acl-AUTHORIZED_SOURCES)# permit ip 10.1.12.0/24 any
LEAF-1A(config-acl-AUTHORIZED_SOURCES)# deny ip 1.2.3.0/24 any log
LEAF-1A(config-acl-AUTHORIZED_SOURCES)#exit
LEAF-1A(config)#interface ethernet 3
LEAF-1A(config-if-Et3)# ip access-group AUTHORIZED_SOURCES in
```

## 1.55 ARST-RT-000620 The Arista perimeter router must be configured to block inbound packets with source Bogon IP address prefixes. (Manual)

Level: CAT II

This requirement is not applicable for the DODIN backbone.
Configure the Arista router to block inbound packets with Bogon source addresses.
Step 1: Configure the ACL to block the IPv4 Bogon prefixes.

```text
LEAF-1A(config)#ip access-list BOGON_PREFIXES
LEAF-1A(config-acl-BOGON_PREFIXES)#deny ip 0.0.0.0/8 any
LEAF-1A(config-acl-BOGON_PREFIXES)#deny ip 10.0.0.0/8 any
LEAF-1A(config-acl-BOGON_PREFIXES)#deny ip 100.64.0.0/10 any
LEAF-1A(config-acl-BOGON_PREFIXES)#deny ip 127.0.0.0/8 any
LEAF-1A(config-acl-BOGON_PREFIXES)#deny ip 169.254.0.0/16 any
LEAF-1A(config-acl-BOGON_PREFIXES)#deny ip 172.16.0.0/12 any
LEAF-1A(config-acl-BOGON_PREFIXES)#deny ip 192.0.0.0/24 any
LEAF-1A(config-acl-BOGON_PREFIXES)#deny ip 192.0.2.0/24 any
LEAF-1A(config-acl-BOGON_PREFIXES)#deny ip 192.88.99.0/24 any
LEAF-1A(config-acl-BOGON_PREFIXES)#deny ip 192.168.0.0/16 any
LEAF-1A(config-acl-BOGON_PREFIXES)#deny ip 198.18.0.0/15 any
LEAF-1A(config-acl-BOGON_PREFIXES)#deny ip 198.51.100.0/24 any
LEAF-1A(config-acl-BOGON_PREFIXES)#deny ip 203.0.113.0/24 any
LEAF-1A(config-acl-BOGON_PREFIXES)#deny ip 224.0.0.0/4 any
LEAF-1A(config-acl-BOGON_PREFIXES)#deny ip 240.0.0.0/4 any
LEAF-1A(config-acl-BOGON_PREFIXES)#exit
```

Step 2: Configure the ACL to block the ipv6 Bogon prefixes.

```text
LEAF-1A(config)#ipv6 access-list BOGON_PREFIXES
LEAF-1A(config-ipv6-acl-BOGON_PREFIXES)#deny ipv6 ::/128 any
LEAF-1A(config-ipv6-acl-BOGON_PREFIXES)#deny ipv6 ::1/128 any
LEAF-1A(config-ipv6-acl-BOGON_PREFIXES)#deny ipv6 0::/96 any
LEAF-1A(config-ipv6-acl-BOGON_PREFIXES)#deny ipv6 ::ffff:0:0/96 any
LEAF-1A(config-ipv6-acl-BOGON_PREFIXES)#deny ipv6 3ffe::/16 any
LEAF-1A(config-ipv6-acl-BOGON_PREFIXES)#deny ipv6 64:ff9b::/96 any
LEAF-1A(config-ipv6-acl-BOGON_PREFIXES)#deny ipv6 100::/64 any
LEAF-1A(config-ipv6-acl-BOGON_PREFIXES)#deny ipv6 2001:10::/28 any
LEAF-1A(config-ipv6-acl-BOGON_PREFIXES)#deny ipv6 2001:db8::/32 any
LEAF-1A(config-ipv6-acl-BOGON_PREFIXES)#deny ipv6 2001:2::/48 any
LEAF-1A(config-ipv6-acl-BOGON_PREFIXES)#deny ipv6 2001::/32 any
LEAF-1A(config-ipv6-acl-BOGON_PREFIXES)#deny ipv6 2001::/23 any
LEAF-1A(config-ipv6-acl-BOGON_PREFIXES)#deny ipv6 2002::/16 any
LEAF-1A(config-ipv6-acl-BOGON_PREFIXES)#deny ipv6 fc00::/7 any
LEAF-1A(config-ipv6-acl-BOGON_PREFIXES)#deny ipv6 fe80::/10 any
LEAF-1A(config-ipv6-acl-BOGON_PREFIXES)#deny ipv6 fec0::/10 any
LEAF-1A(config-ipv6-acl-BOGON_PREFIXES)#deny ipv6 ff00::/8 any
```

Step 3: Apply the IPv4 and IPv6 Bogon access lists to the external interface.

```text
LEAF-1A(config)#interface ethernet 3
LEAF-1A(config-if-Et3)#ip access-group BOGON_PREFIXES in
LEAF-1A(config-if-Et3)#ipv6 access-group BOGON_PREFIXES in
```

## 1.56 ARST-RT-000630 The Arista perimeter router must be configured to have Link Layer Discovery Protocols (LLDPs) disabled on all external interfaces. (Manual)

Level: CAT III

This requirement is not applicable for the DODIN backbone.
Disable LLDPs on all external interfaces.

```text
LEAF-1A(config)#int ethernet 3
LEAF-1A(config-if-Et3)#no lldp transmit
LEAF-1A(config-if-Et3)#no lldp receive
```

Disable LLDP globally.

```text
LEAF-1A(config)#no lldp run
```

## 1.57 ARST-RT-000640 The Arista perimeter router must be configured to have Proxy ARP disabled on all external interfaces. (Manual)

Level: CAT II

This requirement is not applicable for the DODIN backbone.
Disable IP Proxy ARP on all external interfaces.

```text
LEAF-1A(config)#int ethernet 3
LEAF-1A(config-if-Et3)#no ip proxy-arp
```

## 1.58 ARST-RT-000650 The Arista perimeter router must be configured to block all outbound management traffic. (Manual)

Level: CAT II

This requirement is not applicable for the DODIN backbone.
Configure the Arista perimeter router of the managed network with an ACL or filter on
the egress interface to block all outbound management traffic.
Step 1: Configure the filter to block all outbound traffic destined to the management
network.

```text
LEAF-1A(config-if-Et3)#ip access-list FILTER_MANAGEMENT_SUBNET
LEAF-1A(config-acl-FILTER_MANAGEMENT_SUBNET)#  deny ip any 172.20.1.0 0.0.0.255 log
LEAF-1A(config-acl-FILTER_MANAGEMENT_SUBNET)#  permit ip any any
```

Step 2: Apply the filter egress on the interface.

```text
LEAF-1A(config-acl-FILTER_MANAGEMENT_SUBNET)#interface ethernet 3
LEAF-1A(config-if-Et3)#ip access-group FILTER_MANAGEMENT_SUBNET out
```

## 1.59 ARST-RT-000660 The Arista multicast Designated Router (DR) must be configured to filter the Internet Group Management Protocol (IGMP) and Multicast Listener Discovery (MLD) Report messages to allow hosts to join only multicast groups that have been approved by the organization. (Manual)

Level: CAT III

Configure the Arista DR to filter the IGMP and MLD report messages to allow hosts to
join only multicast groups that have been approved.
Step 1: Configure the ACL to filter the unauthorized IGMP groups.

```text
LEAF-1A(config-if-Et3)#ip access-list FILTER_IGMP
LEAF-1A(config-acl-FILTER_IGMP)#  10 deny igmp 232.0.0.0/8 any
LEAF-1A(config-acl-FILTER_IGMP)#  20 permit ip any any
```

Step 2: Configure the IGMP filter in IGMP process.

```text
LEAF-1A(config-acl-FILTER_IGMP)#router igmp
LEAF-1A(config-router-igmp)#  ip igmp access-group FILTER_IGMP
```

or
Configure the IGMP filter on internal host-facing interfaces (IGMP process) to filter
IGMP.

```text
LEAF-1A(config-router-igmp)#interface ethernet 3
LEAF-1A(config-if-Et3)# ip access-group FILTER_IGMP in
```

## 1.60 ARST-RT-000680 The Arista Multicast Source Discovery Protocol (MSDP) router must be configured to only accept MSDP packets from known MSDP peers. (Manual)

Level: CAT II

Ensure the receive path or interface filter for all Arista MSDP routers only accepts
MSDP packets from known MSDP peers.
Step 1: Configure the MSDP peers.

```text
LEAF-1A(config)#router msdp
LEAF-1A(config-router-msdp)#  peer 10.11.12.2
LEAF-1A(config-router-msdp)#  peer 10.22.12.2
```

Step 2: Configure the access-list inbound on MSDP peering interfaces. MSDP uses
TCP port 639.

```text
LEAF-1A(config-router-msdp-peer-10.22.12.2)#ip access-list MSDP_FILTER
LEAF-1A(config-acl-MSDP_FILTER)#  10 permit tcp host 10.1.12.2 host 10.11.17.9 eq 639
LEAF-1A(config-acl-MSDP_FILTER)#  20 permit udp host 10.1.12.2 host 10.11.17.9 eq 500
LEAF-1A(config-acl-MSDP_FILTER)#  30 permit udp 10.11.17.9 eq 500 host 10.1.12.2
LEAF-1A(config-acl-MSDP_FILTER)#  40 deny ip any any log
```

Step 3: Apply the ACL on the interface.

```text
LEAF-1A(config-acl-MSDP_FILTER)#interface ethernet 3
LEAF-1A(config-if-Et3)# ip access-group MSDP_FILTER in
```

## 1.61 ARST-RT-000670 The Arista multicast Designated Router (DR) must be configured to filter the Internet Group Management Protocol (IGMP) and Multicast Listener Discovery (MLD) Report messages to allow hosts to join a multicast group only from sources that have been approved by the organization. (Manual)

Level: CAT II

Configure the Arista DR to filter the IGMP and MLD report messages to allow hosts to
join only multicast groups from sources that have been approved.
Step 1: Configure the ACL to filter the unauthorized IGMP groups.

```text
LEAF-1A(config-if-Et3)#ip access-list standard ALLOWED_SOURCES
LEAF-1A(config-std-acl-ALLOWED_SOURCES)#  10 permit 232.0.0.0/8
LEAF-1A(config-std-acl-ALLOWED_SOURCES)#  20 deny any log
```

Step 2: Configure the IGMP filter in IGMP process.

```text
LEAF-1A(config)#router pim sparse-mode
LEAF-1A(config-router-pim-sparse)#  ipv4
LEAF-1A(config-router-pim-sparse-ipv4)#    ssm range ALLOWED_SOURCES
```

## 1.62 ARST-RT-000690 The Arista BGP router must be configured to use its loopback address as the source address for iBGP peering sessions. (Manual)

Level: CAT III

Ensure the Arista router's loopback address is used as the source address when
originating traffic.
Step 1: Configure the Loopback interface.

```text
LEAF-1A(config)#interface Loopback0
LEAF-1A(config-if-Lo0)#ip address 10.1.1.1/32
```

Step 2: Configure the loopback interface as source for all iBGP sessions.

```text
router bgp 65001
LEAF-1A(config-router-bgp)#
LEAF-1A(config-router-bgp)#neighbor Peer_Leaf peer group
LEAF-1A(config-router-bgp)#Peer_Leaf remote-as 65001
LEAF-1A(config-router-bgp)#Peer_Leaf update-source Loopback0
LEAF-1A(config-router-bgp)#10.2.2.2 peer group Peer_Leaf
```

## 1.63 ARST-RT-000700 The MPLS router must be configured to use its loopback address as the source address for LDP peering sessions. (Manual)

Level: CAT III

Configure the Arista MPLS routers to use their loopback address as the source address
for LDP peering sessions.
Step 1: Configure the loopback interface.
LEAF-1A(config)#interface Loopback0
LEAF-1A(config-if-Lo0)#ip address 10.1.1.1/32
Step 2: Configure the loopback interface as LDP router-id.
LEAF-1A(config)#mpls ldp
LEAF-1A(config-mpls-ldp)#router-id interface Loopback0
LEAF-1A(config-mpls-ldp)#no shutdown

## 1.64 ARST-RT-000710 The MPLS router must be configured to synchronize IGP and LDP to minimize packet loss when an IGP adjacency is established prior to LDP peers completing label exchange. (Manual)

Level: CAT III

Configure the Arista MPLS router to synchronize IGP and LDP, minimizing packet loss
when an IGP adjacency is established prior to LDP peers completing label exchange.
ISIS configuration example:

```text
P-Router-EOS(config)#router isis 1
P-Router-EOS(config-router-isis)#mpls ldp sync default
```

OSPF configuration example:

```text
LEAF-1A(config-mpls-ldp)#router ospf 1
LEAF-1A(config-router-ospf)#mpls ldp sync default
```

Configure LDP to synchronize with the link-state routing protocol.

```text
LEAF-1A(config)#interface Loopback1
LEAF-1A(config-if-Lo0)#erface Loopback1
LEAF-1A(config-if-Lo0)#description MPLS-LDP-Router-ID
LEAF-1A(config-if-Lo0)#ip address 10.1.129.94/32
LEAF-1A(config-if-Lo0)#mpls ldp igp sync
LEAF-1A(config-if-Lo0)#ip ospf area 0.0.0.5
```

## 1.65 ARST-RT-000720 The MPLS router must be configured to have TTL propagation disabled. (Manual)

Level: CAT II

Configure Arista LERs to disable TTL propagation.
Configure the router to disable the TTL propagation in MPLS core network.

```text
router(config)#no mpls icmp ttl-exceeded tunneling
```

## 1.66 ARST-RT-000730 The PE router must be configured to have each Virtual Routing and Forwarding (VRF) instance bound to the appropriate physical or logical interfaces to maintain traffic separation between all MPLS L3VPNs. (Manual)

Level: CAT I

Configure the Arista PE router to have each VRF bound to the appropriate physical or
logical interfaces to maintain traffic separation between all MPLS L3VPNs.
Configure the VRF on the CE facing interfaces.

```text
PE11(config)#vrf instance PROD
PE11(config)#vrf instance DEVP
!
PE11(config)#ip routing vrf PROD
PE11(config)#ip routing vrf DEVP
!
PE11(config)#interface Ethernet3
PE11(config-if-Et3)#no routerport
PE11(config-if-Et3)#vrf PROD
PE11(config-if-Et3)#ip address 10.1.99.11/24
!
PE11(config)#interface Ethernet4
PE11(config-if-Et3)#no routerport
PE11(config-if-Et3)#vrf DEVP
PE11(config-if-Et3)#ip address 10.11.5.11/24
```

## 1.67 ARST-RT-000740 The PE router must be configured to have each Virtual Routing and Forwarding (VRF) instance with the appropriate Route Target (RT). (Manual)

Level: CAT I

Configure all J-PE Arista routers to have the correct VRF defined with the appropriate
RT.
Configure the route-target's for import and export.

```text
PE11(config)#router bgp 65000
PE11(config-router-bgp)#vrf PROD
PE11(config-router-bgp-vrf-PROD)#rd 200:200
PE11(config-router-bgp-vrf-PROD)#route-target import vpn-ipv4 200:200
PE11(config-router-bgp-vrf-PROD)#route-target export vpn-ipv4 200:200
```

## 1.68 ARST-RT-000750 The PE router must be configured to have each VRF with the appropriate Route Distinguisher (RD). (Manual)

Level: CAT II

Configure the correct RD for each VRF.
Configure the correct Route Distinguisher.

```text
PE11(config)#router bgp 65000
PE11(config-router-bgp)#vrf PROD
PE11(config-router-bgp-vrf-PROD)#rd 200:200
```

## 1.69 ARST-RT-000760 The PE router providing MPLS Virtual Private Wire Service (VPWS) must be configured to have the appropriate virtual circuit identification (VC ID) for each attachment circuit. (Manual)

Level: CAT I

Assign globally unique VC IDs for each virtual circuit and configure the attachment
circuits with the appropriate VC ID.
Configure the same VC ID on both ends of the VC.

```text
patch panel
   patch port
      connector 1 interface Ethernet2
      connector 2 pseudowire bgp vpws evi-1 pseudowire pw1
   patch subintf
      connector 1 interface Ethernet3.1
      connector 2 pseudowire bgp vpws evi-1 pseudowire pw2
router bgp 65000
   neighbor 10.0.0.1 remote-as 1
   neighbor 10.0.0.1 send-community extended
   neighbor 10.0.0.1 maximum-routes 12000
   !
   vpws evi-1
      rd 10.2.2.2:2
      route-target import export evpn 0.0.0.0:1
      mpls control-word
      !
      pseudowire pw1
         evpn vpws id local 2001 remote 1001
      !
      pseudowire pw2
         evpn vpws id local 2002 remote 1002
   !
   address-family evpn
      neighbor default encapsulation mpls next-hop-self source-interface Loopback0
      neighbor 10.0.0.1 activate
```

VLAN mode example:

```text
interface Ethernet3
   no routerport
!
interface Ethernet3.1
   encapsulation dot1q vlan 1
Flexible Encapsulation example:
interface Ethernet3
   no routerport
!
interface Ethernet3.1
   encapsulation vlan
      client dot1q 11 network client
```

## 1.70 ARST-RT-000770 The Arista Multicast Source Discovery Protocol (MSDP) router must be configured to use its loopback address as the source address when originating MSDP traffic. (Manual)

Level: CAT III

Ensure the Arista router originator-id is the source address loopback0 for originating
traffic.

```text
router(config)#router msdp
router (config-router-msdp)#originator-id local-interface loopback0
router (config-router-msdp)#exit
```

## 1.71 ARST-RT-000780 The Arista router must be configured to advertise a hop limit of at least 32 in Router Advertisement messages for IPv6 stateless auto-configuration deployments. (Manual)

Level: CAT III

This requirement is not applicable for the DODIN backbone.
Configure the Arista router to advertise a hop limit of at least 32 in Router
Advertisement messages.

```text
LEAF-1A(config-if-Et3)#interface ethernet 3
LEAF-1A(config-if-Et3)#ipv6 nd ra hop-limit 32
```

## 1.72 ARST-RT-000790 The Arista router must not be configured to use IPv6 Site Local Unicast addresses. (Manual)

Level: CAT II

Configure the Arista router using authorized IPv6 addresses.
Step 1: Configure the interface with IPv6 address.

```text
LEAF-1A(config-if-Et3)#interface ethernet 3
LEAF-1A(config-if-Et3)#no routerport
LEAF-1A(config-if-Et3)#ipv6 address FD6D:8D64:AF0C:2::/64
```

## 1.73 ARST-RT-000800 The Arista perimeter router must be configured to suppress Router Advertisements on all external IPv6-enabled interfaces. (Manual)

Level: CAT II

This requirement is not applicable for the DODIN backbone.
Configure the Arista router to suppress Router Advertisements on all external IPv6-
enabled interfaces.
Configure the Arista router to suppress RAs on all IPv6 enabled interface as in the
following example for VLAN 200:

```text
router(config)#interface vlan 200
router(config-vl200)#ipv6 nd ra disabled all
router(config-vl200)#
```

## 1.74 ARST-RT-000830 The perimeter router must be configured to block all packets with any IP options. (Manual)

Level: CAT II

Configure the perimeter router to block packets with IP options with the following
commands:

```text
router#config
router(config)# ip access-list IP_Option_ACL
   10 deny ip any any ip-length gt 5
!
router(config)#interface Ethernet25
 ip access-group IP_Option_ACL in
!
```

## 1.75 ARST-RT-000840 The PE router must be configured to ignore or block all packets with any IP options. (Manual)

Level: CAT II

Configure the PE router to block packets with IP options with the following commands:

```text
router#config
router(config)# ip access-list IP_Option_ACL
   10 deny ip any any ip-length gt 5
!
router(config)#interface Ethernet25
 ip access-group IP_Option_ACL in
!
```
