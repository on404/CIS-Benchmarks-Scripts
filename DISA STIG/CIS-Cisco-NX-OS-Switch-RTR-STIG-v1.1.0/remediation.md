# Remediation steps - CIS Cisco NX OS Switch RTR STIG Benchmark v1.1.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 CISC-RT-000010 The Cisco switch must be configured to enforce approved authorizations for controlling the flow of information within the network based on organization-defined information flow control policies. (Manual)

Level: CAT II

Configure ACLs to allow or deny traffic for specific source and destination addresses as
well as ports and protocols between various subnets as required. The commands used
below were used to create the configuration as shown in the check content.

```text
SW1(config)# ip access-list FILTER_SERVER_TRAFFIC
SW1(config-acl)# permit tcp any 10.1.12.0 0.0.0.255 eq lpd
SW1(config-acl)# permit tcp any 10.1.12.0 0.0.0.255 eq 631
SW1(config-acl)# permit tcp any 10.1.12.0 0.0.0.255 eq 9100
SW1(config-acl)# permit tcp any 10.1.13.0 0.0.0.255 eq 1433
SW1(config-acl)# permit tcp any 10.1.13.0 0.0.0.255 eq 1434
SW1(config-acl)# permit tcp any 10.1.13.0 0.0.0.255 eq 4022
SW1(config-acl)# permit icmp any any
SW1(config-acl)# permit ospf any any
SW1(config-acl)# deny ip any any
SW1(config-acl)# exit
SW1(config)# int e2/3
SW1(config-if)# ip access-group FILTER_SERVER_TRAFFIC in
SW1(config-if)# end
Alternate: Inter-VLAN routing
SW1(config)# ip access-list FILTER_PRINTER_VLAN
SW1(config-acl)# permit tcp any any eq lpd
SW1(config-acl)# permit tcp any any eq 631
SW1(config-acl)# permit tcp any any eq 9100
SW1(config-acl)# permit icmp any any
SW1(config-acl)# deny ip any any
SW1(config-acl)# exit
SW1(config)# ip access-list FILTER_SQL_VLAN
SW1(config-acl)# permit tcp any any eq 1433
SW1(config-acl)# permit tcp any any eq 1434
SW1(config-acl)# permit tcp any any eq 4033
SW1(config-acl)# permit icmp any any
SW1(config-acl)# deny ip any any
SW1(config-acl)# exit
SW1(config)# int vlan 12
SW1(config-if)# ip access-group FILTER_PRINTER_VLAN out
SW1(config-if)# exit
SW1(config)# int vlan 13
SW1(config-if)# ip access-group FILTER_SQL_VLAN out
SW1(config-if)# end
```

## 1.2 CISC-RT-000020 The Cisco switch must be configured to implement message authentication for all control plane protocols. (Manual)

Level: CAT II

Configure authentication to be enabled for every protocol that affects the routing or
forwarding tables.
The example configuration commands below enable OSPF, EIGRP, IS-IS, and BGP
authentication.
BGP Example

```text
SW1(config)# switch bgp nn
SW1(config-router)# neighbor 10.1.12.2
SW1(config-router-neighbor)# password xxxxxxxx
SW1(config-router-neighbor)# end
```

EIGRP Example

```text
Step 1: Configure the key chain.
SW1(config)# key chain EIGRP_KEY
SW1(config-keychain)# key 1
SW1(config-keychain-key)# key-string xxxxxx
SW1(config-keychain-key)# exit
SW1(config-keychain)# exit
Step 2: Apply the key chain to the EIGRP process or each neighbor. Authentication for the EIGRP process
SW1(config)# router eigrp 1
SW1(config-router)# authentication mode md5
SW1(config-router)# authentication key-chain XXXXXX
SW1(config-router)# end
or
Authentication for the EIGRP neighbor
SW1(config)# int e2/21
SW1(config-if)# ip authentication mode eigrp 1 md5
SW1(config-if)# ip authentication key-chain eigrp 1 xxxxx
SW1(config-if)# end
```

Note: Interface authentication overrides process authentication.
IS-IS Example

```text
Step 1: Configure the key chain.
SW1(config)# key chain ISIS_KEY
SW1(config-keychain)# key 1
SW1(config-keychain-key)# key-string xxxxxx
SW1(config-keychain-key)# exit
SW1(config-keychain)# exit
Step 2: Apply the key chain to each ISIS neighbor.
SW1(config)# int e2/20
SW1(config-if)# isis authentication-type md5 level-1
SW1(config-if)# isis authentication key-chain xxxxx level-1
```

OSPF Example

```text
Step 1: Configure the key chain.
SW1(config)# key chain OSPF_KEY
SW1(config-keychain)# key 1
SW1(config-keychain-key)# key-string xxxxxx
SW1(config-keychain-key)# exit
SW1(config-keychain)# exit
Step 2: Apply the key chain to each OSPF neighbor.
SW1(config)# int e2/2
SW1(config-if)# ip ospf authentication
SW1(config-if)# ip ospf authentication key-chain OSPF_KEY
```

RIP Example

```text
Step 1: Configure the key chain.
SW1(config)# key chain RIP_KEY
SW1(config-keychain)# key 1
SW1(config-keychain-key)# key-string xxxxxx
SW1(config-keychain-key)# exit
SW1(config-keychain)# exit
Step 2: Apply the key chain to each RIP neighbor.
SW1(config)# int e2/8
SW1(config-if)# ip rip authentication mode md5
SW1(config-if)# ip rip authentication key-chain RIP_KEY
```

## 1.3 CISC-RT-000030 The Cisco switch must be configured to use keys with a duration not exceeding 180 days for authenticating routing protocol messages. (Manual)

Level: CAT II

Configure each key used for routing protocol authentication to have a lifetime of no
more than 180 days as shown in the example below:

```text
SW1(config)# key chain OSPF_KEY
SW1(config-keychain)# key 1
SW1(config-keychain-key)# key-string xxxxxxxxxxxx
SW1(config-keychain-key)# send-lifetime 00:00:00 Oct 1 2019 23:59:59 Dec 31 2019
SW1(config-keychain-key)# accept-lifetime 00:00:00 Oct 1 2019 01:05:00 Jan 1 2020
SW1(config-keychain-key)# key 2
SW1(config-keychain-key)# key-string kxxxxxxxxxxxxx
SW1(config-keychain-key)# send-lifetime 00:00:00 Jan 1 2020 23:59:59 Mar 31 2020
SW1(config-keychain-key)# accept-lifetime 23:55:00 Dec 31 2019 01:05:00 Apr 1 2020
SW1(config-keychain-key)# end
```

## 1.4 CISC-RT-000040 The Cisco switch must be configured to use encryption for routing protocol authentication. (Manual)

Level: CAT II

Configure all routing protocol authentications to encrypt the authentication key.
BGP Example

```text
SW1(config)#switch bgp nn
SW1(config-switch)#neighbor x.x.x.x password xxxxxx
```

EIGRP Example

```text
SW1(config)# router eigrp 1
SW1(config-router)# authentication mode md5
SW1(config-router)# end
or
Authentication for the EIGRP neighbor
SW1(config)# int e2/21
SW1(config-if)# ip authentication mode eigrp 1 md5
SW1(config-if)# end
```

Note: Interface authentication overrides process authentication.
IS-IS Example

```text
SW1(config)# int e2/20
SW1(config-if)# isis authentication-type md5 level-1
```

OSPF Example

```text
SW1(config)# int e2/2
SW1(config-if)# ip ospf authentication message-digest
SW1(config-if)# ip ospf message-digest-key 1 md5 xxxxxxxxxxx
```

RIP Example

```text
SW1(config)# int e2/8
SW1(config-if)# ip rip authentication mode md5
```

## 1.5 CISC-RT-000050 The Cisco switch must be configured to authenticate all routing protocol messages using NIST-validated FIPS 198-1 message authentication code algorithm. (Manual)

Level: CAT II

Configure routing protocol authentication to use a NIST-validated FIPS 198-1 message
authentication code algorithm as shown in the example below:

```text
SW1(config)# key chain OSPF_KEY
SW1(config-keychain)# key 1
SW1(config-keychain-key)# key-string xxxxxxxxxxxx
SW1(config-keychain-key)# send-lifetime 00:00:00 Oct 1 2019 23:59:59 Dec 31 2019
SW1(config-keychain-key)# accept-lifetime 00:00:00 Oct 1 2019 01:05:00 Jan 1 2020
SW1(config-keychain-key)# cryptographic-algorithm hmac-sha-256
SW1(config-keychain-key)# key 2
SW1(config-keychain-key)# key-string kxxxxxxxxxxxxx
SW1(config-keychain-key)# send-lifetime 00:00:00 Jan 1 2020 23:59:59 Mar 31 2020
SW1(config-keychain-key)# accept-lifetime 23:55:00 Dec 31 2019 01:05:00 Apr 1 2020
SW1(config-keychain-key)# cryptographic-algorithm hmac-sha-256
SW1(config-keychain-key)# end
SW1(config)# int e2/2
SW2(config-if)# ip ospf authentication key-chain OSPF_KEY
```

## 1.6 CISC-RT-000060 The Cisco switch must be configured to have all inactive layer 3 interfaces disabled. (Manual)

Level: CAT III

Disable all inactive interfaces as shown below:

```text
SW1(config)# int e4/1 - 11
SW1(config-if-range)# shutdown
SW1(config-if-range)# end
```

## 1.7 CISC-RT-000080 The Cisco switch must not be configured to have any feature enabled that calls home to the vendor. (Automated)

Level: CAT II

Disable the call home feature as shown below:

```text
SW1(config)# callhome
SW1(config-callhome)# no enable
SW1(config-callhome)# end
```

## 1.8 CISC-RT-000140 The Cisco switch must be configured to drop all fragmented Internet Control Message Protocol (ICMP) packets destined to itself. (Manual)

Level: CAT II

Configure the external and internal ACLs to drop all fragmented ICMP packets destined
to itself as shown in the example below:

```text
SW1(config)# ip access-list EXTERNAL_ACL
SW1(config-acl)# 35 deny icmp any host x.11.1.2 fragments log
SW1(config-acl)# exit
SW1(config)# ip access-list INTERNAL_ACL
SW1(config-acl)# 25 deny icmp any host 10.1.12.2 fragments log
SW1(config-acl)# end
```

Note: Ensure the above statement is before any permit statements for ICMP.

## 1.9 CISC-RT-000150 The Cisco switch must be configured to have Gratuitous ARP disabled on all external interfaces. (Manual)

Level: CAT II

Disable Gratuitous ARP as shown in the example below:

```text
SW1(config)# int e2/7
SW1(config-if)# no ip arp gratuitous request
SW1(config-if)# end
```

## 1.10 CISC-RT-000160 The Cisco switch must be configured to have IP directed broadcast disabled on all interfaces. (Manual)

Level: CAT III

Disable IP directed broadcast on all interfaces as shown in the example below:

```text
SW1(config)# int e2/2
SW1(config-if)# no ip directed-broadcast
SW1(config-if)# end
```

## 1.11 CISC-RT-000170 (Manual)

Level: CAT II

Disable ip unreachables on all external interfaces as shown below:

```text
SW1(config)# int e2/7
SW1(config-if)# no ip unreachables
SW1(config-if)# end
```

## 1.12 CISC-RT-000190 (Manual)

Level: CAT II

Disable ICMP redirects on all external interfaces as shown in the example below:

```text
SW1(config)# int e2/7
SW1(config-if)# no ip redirects
```

## 1.13 CISC-RT-000200 (Manual)

Level: CAT III

Configure ACLs to log packets that are dropped as shown in the example below:

```text
SW1(config)# ip access-list EXTERNAL_ACL
SW1(config-acl)# 90 deny ip any any log
SW1(config-acl)# end
```

## 1.14 CISC-RT-000240 (Manual)

Level: CAT I

Step 1: Configure an inbound ACL to deny all other traffic by default as shown in the
example below:

```text
SW1(config)# ip access-list EXTERNAL_ACL
SW1(config-acl)# permit tcp host x.11.1.1 eq bgp host x.11.1.2
SW1(config-acl)# permit tcp host x.11.1.1 host x.11.1.2 eq bgp
SW1(config-acl)# permit icmp host x.11.1.1 host x.11.1.2 echo
SW1(config-acl)# permit icmp host x.11.1.1 host x.11.1.2 echo-reply
SW1(config-acl)# permit tcp any x.11.2.3/32 eq www
SW1(config-acl)# permit …
…
…
…
SW1(config-acl)# deny ip any any log
```

Step 2: Apply the ingress filter to all external interfaces.

```text
SW1(config)#int e1/2
SW1(config-if)#ip access-group EXTERNAL_ACL in
```

## 1.15 CISC-RT-000250 (Manual)

Level: CAT II

Step 1: Configure an ACL to allow or deny traffic as shown in the example below:

```text
SW2(config)# ip access-list EXTERNAL_ACL
SW2(config-acl)# permit tcp any any established
SW2(config-acl)# permit tcp x.11.1.1/32 eq bgp x.11.1.2/32
SW2(config-acl)# permit tcp x.11.1.1/32 x.11.1.2/32 eq bgp
SW2(config-acl)# permit icmp x.11.1.1/32 x.11.1.2/32 echo
SW2(config-acl)# permit icmp x.11.1.1/32 x.11.1.2/32 echo-reply
SW2(config-acl)# permit tcp any x.11.2.3/32 eq www
SW2(config-acl)# deny ip any any log
SW2(config-acl)# exit
```

Step 2: Apply the ACL inbound on all applicable interfaces.

```text
SW1(config)#int e2/2
SW1(config-if)# ip access-group EXTERNAL_ACL in
```

## 1.16 CISC-RT-000260 (Manual)

Level: CAT II

Configure the switch to allow only incoming communications from authorized sources to
be routed to authorized destinations.

```text
SW2(config)# ip access-list EXTERNAL_ACL
SW2(config-acl)# permit tcp any any established
…
…
…
SW2(config-acl)# permit udp host x.12.1.9 host x.12.1.21 eq ntp
SW2(config-acl)# deny ip any any log
SW2(config-acl)# end
```

## 1.17 CISC-RT-000270 The Cisco perimeter switch must be configured to block inbound packets with source Bogon IP address prefixes. (Manual)

Level: CAT II

Configure the perimeter to block inbound packets with Bogon source addresses.
Step 1: Configure an ACL containing the current Bogon prefixes as shown below:

```text
SW1(config)# ip access-list EXTERNAL_ACL
SW1(config-acl)# deny ip 0.0.0.0 0.255.255.255 any log
SW1(config-acl)# deny ip 10.0.0.0 0.255.255.255 any log
SW1(config-acl)# deny ip 100.64.0.0 0.63.255.255 any log
SW1(config-acl)# deny ip 127.0.0.0 0.255.255.255 any log
SW1(config-acl)# deny ip 169.254.0.0 0.0.255.255 any log
SW1(config-acl)# deny ip 172.16.0.0 0.15.255.255 any log
SW1(config-acl)# deny ip 192.0.0.0 0.0.0.255 any log
SW1(config-acl)# deny ip 192.0.2.0 0.0.0.255 any log
SW1(config-acl)# deny ip 192.168.0.0 0.0.255.255 any log
SW1(config-acl)# deny ip 198.18.0.0 0.1.255.255 any log
SW1(config-acl)# deny ip 198.51.100.0 0.0.0.255 any log
SW1(config-acl)# deny ip 203.0.113.0 0.0.0.255 any log
SW1(config-acl)# deny ip 224.0.0.0 31.255.255.255 any log
SW1(config-acl)# deny ip 240.0.0.0 31.255.255.255 any log
SW1(config-acl)# permit tcp any any established
SW1(config-acl)# permit …
…
…
…
SW1(config-acl)# deny ip any any log
SW1(config-acl)# end
```

Step 2: Apply the ACL inbound on all external interfaces.

```text
SW1(config)#int e2/2
SW1(config-if)# ip access-group EXTERNAL_ACL in
SW1(config-if)# end
```

## 1.18 CISC-RT-000310 The Cisco perimeter switch must be configured to restrict it from accepting outbound IP packets that contain an illegitimate address in the source address field via egress filter or by enabling Unicast Reverse Path Forwarding (uRPF). (Manual)

Level: CAT I

Configure the switch to ensure that an egress ACL or uRPF is configured on internal
interfaces to restrict the switch from accepting any outbound IP packet that contains an
illegitimate address in the source field. The example below enables uRPF.

```text
SW1(config)# int e2/4
SW1(config-if)# ip verify unicast source reachable-via rx
SW1(config-if)# end
```

## 1.19 CISC-RT-000320 The Cisco perimeter switch must be configured to filter traffic destined to the enclave in accordance with the guidelines contained in DoD Instruction 8551.1. (Manual)

Level: CAT II

Configure the switch to use an inbound ACL on all external interfaces as shown in the
example below to restrict traffic in accordance with the guidelines contained in DOD
Instruction 8551.1.

```text
SW2(config)# ip access-list EXTERNAL_ACL
SW2(config-acl)# permit tcp any any established
SW2(config-acl)# permit tcp x.11.1.1/32 eq bgp x.11.1.2/32
SW2(config-acl)# permit tcp x.11.1.1/32 x.11.1.2/32 eq bgp
SW2(config-acl)# permit icmp x.11.1.1/32 x.11.1.2/32 echo
SW2(config-acl)# permit icmp x.11.1.1/32 x.11.1.2/32 echo-reply
SW2(config-acl)# permit tcp any x.11.2.3/32 eq www
…
… < must be in accordance with DoD Instruction 8551.1>
…
SW2(config-acl)# deny ip any any log
SW2(config-acl)# exit
SW1(config)#int e2/2
SW1(config-if)# ip access-group EXTERNAL_ACL in
SW1(config-if)# end
```

## 1.20 CISC-RT-000330 The Cisco perimeter switch must be configured to filter ingress traffic at the external interface on an inbound direction. (Manual)

Level: CAT II

Configure the switch to use an inbound ACL on all external interfaces as shown in the
example below:

```text
SW1(config)#int e2/2
SW1(config-if)# ip access-group EXTERNAL_ACL in
SW1(config-if)# end
```

## 1.21 CISC-RT-000340 The Cisco perimeter switch must be configured to filter egress traffic at the internal interface on an inbound direction. (Manual)

Level: CAT II

Configure the switch to use an inbound ACL on all internal interfaces as shown in the
example below:

```text
SW1(config)# int e2/4
SW1(config-if)# ip access-group EGRESS_FILTER in
SW1(config-if)# end
```

## 1.22 CISC-RT-000350 The Cisco perimeter switch must be configured to block all packets with any IP options. (Automated)

Level: CAT II

Configure the switch to drop all packets with IP option source routing.

```text
SW1(config)# no ip source-route
SW1(config)# end
```

## 1.23 CISC-RT-000360 The Cisco perimeter switch must be configured to have Link Layer Discovery Protocol (LLDP) disabled on all external interfaces. (Manual)

Level: CAT III

Disable LLDP transmit on all external interfaces as shown in the example below:

```text
SW2(config)# int e2/2
SW2(config-if)# no lldp transmit
SW2(config-if)# end
```

## 1.24 CISC-RT-000370 The Cisco perimeter switch must be configured to have Cisco Discovery Protocol (CDP) disabled on all external interfaces. (Manual)

Level: CAT III

Disable CDP on all external interfaces via no cdp enable interface command or disable
CDP globally via no cdp enable command.

## 1.25 CISC-RT-000380 The Cisco perimeter switch must be configured to have Proxy ARP disabled on all external interfaces. (Manual)

Level: CAT II

Disable Proxy ARP on all external interfaces as shown in the example below:

```text
SW1(config)#int e2/2
SW1(config-if)# no ip proxy-arp
SW1(config-if)# end
```

## 1.26 CISC-RT-000390 The Cisco perimeter switch must be configured to block all outbound management traffic. (Manual)

Level: CAT II

Configure the perimeter switch of the managed network with an outbound ACL on the
egress interface to block all management traffic.
Step 1: Configure an ACL to block egress management traffic.

```text
SW1(config)# ip access-list EXTERNAL_ACL_OUTBOUND
SW1(config-acl)# deny tcp any any eq tacacs log
SW1(config-acl)# deny tcp any any eq 22 log
SW1(config-acl)# deny udp any any eq snmp log
SW1(config-acl)# deny udp any any eq snmptrap log
SW1(config-acl)# deny udp any any eq syslog log
SW1(config-acl)# permit tcp any any eq www
SW1(config-acl)# deny ip any any log
SW1(config-acl)# exit
```

Note: Permit commands would be configured to allow applicable outbound traffic. The
example above is allowing web traffic.
Step 2: Configure the external interfaces with the outbound ACL.

```text
SW1(config)#int e2/2
SW1(config-if)# ip access-group EXTERNAL_ACL_OUTBOUND out
```

## 1.27 CISC-RT-000450 The Cisco switch must be configured to only permit management traffic that ingresses and egresses the out-of-band management (OOBM) interface. (Manual)

Level: CAT II

If the management interface is not a dedicated OOBM interface, it must be configured
with both an ingress and egress ACL.
Step 1: Configure an ingress ACL a shown in the example below:

```text
SW1(config)#ip access-list INGRESS_MANAGEMENT_ACL
SW1(config-acl)# permit tcp any host 10.11.1.22 eq tacacs
SW1(config-acl)# permit tcp any host 10.11.1.22 eq 22
SW1(config-acl)# permit udp any host 10.11.1.22 eq snmp
SW1(config-acl)# permit udp any host 10.11.1.22 eq snmptrap
SW1(config-acl)# permit udp any host 10.11.1.22 eq ntp
SW1(config-acl)# permit icmp any host 10.11.1.22
SW1(config-acl)# deny ip any any log
SW1(config-acl)# exit
```

Step 2: Configure an egress ACL a shown in the example below:

```text
SW1(config)# ip access-list EGRESS_MANAGEMENT_ACL
SW1(config-acl)# deny ip any any log
SW1(config-acl)# exit
```

Step 3: Apply the ACLs to the OOBM interfaces.

```text
SW1(config)#int e2/7
SW1(config-if) ip access-group INGRESS_MANAGEMENT_ACL in
SW1(config-if) ip access-group EGRESS_MANAGEMENT_ACL out
```

## 1.28 CISC-RT-000470 The Cisco BGP switch must be configured to check whether a single-hop eBGP peer is directly connected. (Manual)

Level: CAT III

Remove the command that disables checking whether a single-hop eBGP peer is
directly connected for all external BGP neighbors as shown in the example below:

```text
SW1(config)# router bgp xx
SW1(config-router)# neighbor x.1.12.2
SW1(config-router-neighbor)# no disable-connected-check
SW1(config-router-neighbor)# end
```

## 1.29 CISC-RT-000480 The Cisco BGP switch must be configured to use a unique key for each autonomous system (AS) that it peers with. (Manual)

Level: CAT II

Configure the switch to use unique keys for each AS that it peers with as shown in the
example below:

```text
SW1(config)# router bgp xx
SW1(config-router)# neighbor x.1.12.2
SW1(config-router-neighbor)# password yyyyyyyyy
SW1(config-router-neighbor)# exit
SW1(config-router)# neighbor x.2.44.4
SW1(config-router-neighbor)# password zzzzzzzzzz
SW1(config-router-neighbor)# end
```

## 1.30 CISC-RT-000490 The Cisco BGP switch must be configured to reject inbound route advertisements for any Bogon prefixes. (Manual)

Level: CAT II

Configure the switch to reject inbound route advertisements for any Bogon prefixes.
Step 1: Configure a prefix list containing the current Bogon prefixes as shown below:

```text
SW1(config)# ip prefix-list PREFIX_FILTER seq 5 deny 0.0.0.0/8 le 32
SW1(config)# ip prefix-list PREFIX_FILTER seq 10 deny 10.0.0.0/8 le 32
SW1(config)# ip prefix-list PREFIX_FILTER seq 15 deny 100.64.0.0/10 le 32
SW1(config)# ip prefix-list PREFIX_FILTER seq 20 deny 127.0.0.0/8 le 32
SW1(config)# ip prefix-list PREFIX_FILTER seq 25 deny 169.254.0.0/16 le 32
SW1(config)# ip prefix-list PREFIX_FILTER seq 30 deny 172.16.0.0/12 le 32
SW1(config)# ip prefix-list PREFIX_FILTER seq 35 deny 192.0.2.0/24 le 32
SW1(config)# ip prefix-list PREFIX_FILTER seq 40 deny 192.88.99.0/24 le 32
SW1(config)# ip prefix-list PREFIX_FILTER seq 45 deny 192.168.0.0/16 le 32
SW1(config)# ip prefix-list PREFIX_FILTER seq 50 deny 198.18.0.0/15 le 32
SW1(config)# ip prefix-list PREFIX_FILTER seq 55 deny 198.51.100.0/24 le 32
SW1(config)# ip prefix-list PREFIX_FILTER seq 60 deny 203.0.113.0/24 le 32
SW1(config)# ip prefix-list PREFIX_FILTER seq 65 deny 224.0.0.0/4 le 32
SW1(config)# ip prefix-list PREFIX_FILTER seq 70 deny 240.0.0.0/4 le 32
SW1(config)# ip prefix-list PREFIX_FILTER seq 75 permit 0.0.0.0/0 ge 8
```

Step 2: Apply the prefix list filter inbound to each external BGP neighbor as shown in
the example below:

```text
SW1(config)# router bgp xx
SW1(config-router)# neighbor x.1.12.2
SW1(config-router-neighbor)# address-family ipv4 unicast
SW1(config-router-neighbor-af)# prefix-list PREFIX_FILTER in
SW1(config-router-neighbor-af)# exit
SW1(config-router-neighbor)# exit
SW1(config-router)# neighbor x.2.44.4
SW1(config-router-neighbor)# address-family ipv4 unicast
SW1(config-router-neighbor-af)# prefix-list PREFIX_FILTER in
SW1(config-router-neighbor-af)# end
```

Route Map Alternative
Step 1: Configure the route map referencing the configured prefix list above.

```text
SW1(config)# route-map FILTER_PREFIX_MAP permit 10
SW1(config-route-map)# match ip address prefix-list PREFIX_FILTER
SW1(config-route-map)# exit
```

Step 2: Apply the route-map inbound to each external BGP neighbor as shown in the
example below:

```text
SW1(config)# router bgp xx
SW1(config-router)# neighbor x.1.12.2
SW1(config-router-neighbor)# address-family ipv4 unicast
SW1(config-router-neighbor-af)# route-map FILTER_PREFIX_MAP in
SW1(config-router-neighbor-af)# exit
SW1(config-router-neighbor)# exit
SW1(config-router)# neighbor x.2.44.4
SW1(config-router-neighbor)# address-family ipv4 unicast
SW1(config-router-neighbor-af)# route-map FILTER_PREFIX_MAP in
SW1(config-router-neighbor-af)# end
```

## 1.31 CISC-RT-000500 The Cisco BGP switch must be configured to reject inbound route advertisements for any prefixes belonging to the local autonomous system (AS). (Manual)

Level: CAT II

Configure the switch to reject inbound route advertisements for any prefixes belonging
to the local AS.
Step 1: Add to the prefix filter list those prefixes belonging to the local autonomous
system.

```text
SW1(config)# ip prefix-list PREFIX_FILTER seq 74 deny x.13.1.0/24 le 32
```

Step 2: If not already completed to be compliant with previous requirement, apply the
prefix list filter inbound to each external BGP neighbor as shown in the example below:

```text
SW1(config)# router bgp xx
SW1(config-router)# neighbor x.1.12.2
SW1(config-router-neighbor)# address-family ipv4 unicast
SW1(config-router-neighbor-af)# prefix-list PREFIX_FILTER in
SW1(config-router-neighbor-af)# exit
SW1(config-router-neighbor)# exit
SW1(config-router)# neighbor x.2.44.4
SW1(config-router-neighbor)# address-family ipv4 unicast
SW1(config-router-neighbor-af)# prefix-list PREFIX_FILTER in
SW1(config-router-neighbor-af)# end
```

## 1.32 CISC-RT-000510 The Cisco BGP switch must be configured to reject inbound route advertisements from a customer edge (CE) switch for prefixes that are not allocated to that customer. (Manual)

Level: CAT II

Configure the switch to reject inbound route advertisements from each CE switch for
prefixes that are not allocated to that customer.
Step 1: Configure a prefix list for each customer containing prefixes belonging to each.

```text
SW1(config)# ip prefix-list PREFIX_FILTER_CUST1 permit x.13.1.0/24 le 32
SW1(config)# ip prefix-list PREFIX_FILTER_CUST1 deny 0.0.0.0/0 ge 8
SW1(config)# ip prefix-list PREFIX_FILTER_CUST2 permit x.13.2.0/24 le 32
SW1(config)# ip prefix-list PREFIX_FILTER_CUST2 deny 0.0.0.0/0 ge 8
```

Step 2: Apply the prefix list filter inbound to each CE neighbor as shown in the example
below:

```text
SW1(config)# router bgp xx
SW1(config-router)# neighbor x.55.14.2
SW1(config-router-neighbor)# address-family ipv4 unicast
SW1(config-router-neighbor-af)# prefix-list PREFIX_FILTER_CUST1 in
SW1(config-router-neighbor-af)# exit
SW1(config-router-neighbor)# exit
SW1(config-router)# neighbor x.55.14.4
SW1(config-router-neighbor)# address-family ipv4 unicast
SW1(config-router-neighbor-af)# prefix-list PREFIX_FILTER_CUST2 in
SW1(config-router-neighbor-af)# end
```

## 1.33 CISC-RT-000520 The Cisco BGP switch must be configured to reject outbound route advertisements for any prefixes that do not belong to any customers or the local autonomous system (AS). (Manual)

Level: CAT II

Step 1: Configure a prefix list for containing all customer and local AS prefixes as
shown in the example below:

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
example below:

```text
SW1(config)#switch bgp 64512
SW1(config-switch)# neighbor x.12.4.14 prefix-list CE_PREFIX_ADVERTISEMENTS out
SW1(config-switch)# neighbor x.12.4.16 prefix-list CE_PREFIX_ADVERTISEMENTS out
```

## 1.34 CISC-RT-000530 The Cisco BGP switch must be configured to reject outbound route advertisements for any prefixes belonging to the IP core. (Manual)

Level: CAT II

Step 1: Configure a prefix list for containing all customer and local AS prefixes as
shown in the example below:

```text
SW1(config)# ip prefix-list FILTER_CORE_PREFIXES deny x.1.1.0/24 le 32
SW1(config)# ip prefix-list FILTER _CORE_PREFIXES deny x.1.2.0/24 le 32
SW1(config)# ip prefix-list FILTER _CORE_PREFIXES permit 0.0.0.0/0 ge 8
```

Step 2: Apply the prefix list filter outbound to each CE neighbor as shown in the
example below:

```text
SW1(config)# router bgp xx
SW1(config-router)# neighbor x.1.12.2
SW1(config-router-neighbor)# address-family ipv4 unicast
SW1(config-router-neighbor-af)# prefix-list FILTER _CORE_PREFIXES out
SW1(config-router-neighbor-af)# exit
SW1(config-router-neighbor)# exit
SW1(config-router)# neighbor x.2.44.4
SW1(config-router-neighbor)# address-family ipv4 unicast
SW1(config-router-neighbor-af)# prefix-list FILTER _CORE_PREFIXES out
SW1(config-router-neighbor-af)# end
```

## 1.35 CISC-RT-000540 The Cisco BGP switch must be configured to reject route advertisements from BGP peers that do not list their autonomous system (AS) number as the first AS in the AS_PATH attribute. (Automated)

Level: CAT III

Configure the switch to deny updates received from eBGP peers that do not list their AS
number as the first AS in the AS_PATH attribute.

```text
SW1(config)# router bgp xx
SW1(config-router)# enforce-first-as
SW1(config-router)# end
```

## 1.36 CISC-RT-000550 The Cisco BGP switch must be configured to reject route advertisements from CE switches with an originating AS in the AS_PATH attribute that does not belong to that customer. (Manual)

Level: CAT III

Configure the switch to deny updates received from eBGP peers that do not list their AS
number as the first AS in the AS_PATH attribute.
Step 1: Configure the as-path ACL as shown in the example below:

```text
SW1(config)# ip as-path access-list AS_PATH permit ^22$
SW1(config)# ip as-path access-list AS_PATH deny .*
```

Step 2: Apply the as-path filter inbound as shown in the example below:

```text
SW1(config)# router bgp xx
SW1(config-router)# neighbor x.1.12.2
SW1(config-router-neighbor)# address-family ipv4 unicast
SW1(config-router-neighbor-af)# filter-list AS_PATH in
SW1(config-router-neighbor-af)# end
```

## 1.37 CISC-RT-000560 The Cisco BGP switch must be configured to use the maximum prefixes feature to protect against route table flooding and prefix de-aggregation attacks. (Manual)

Level: CAT II

onfigure the switch to use the maximum prefixes feature to protect against route table
flooding and prefix de-aggregation attacks as shown in the example below:

```text
SW1(config)# router bgp xx
SW1(config-router)# neighbor x.1.12.2
SW1(config-router-neighbor)# address-family ipv4 unicast
SW1(config-router-neighbor-af)# maximum-prefix nnnnnnn
SW1(config-router-neighbor-af)# exit
SW1(config-router-neighbor)# exit
SW1(config-router)# neighbor x.2.44.4
SW1(config-router-neighbor)# address-family ipv4 unicast
SW1(config-router-neighbor-af)# maximum-prefix nnnnnnn
SW1(config-router-neighbor-af)# end
```

## 1.38 CISC-RT-000570 The Cisco BGP switch must be configured to limit the prefix size on any inbound route advertisement to /24, or the least significant prefixes issued to the customer. (Manual)

Level: CAT III

Configure the switch to limit the prefix size on any route advertisement to /24 or the
least significant prefixes issued to the customer.
Step 1: Configure a prefix list to reject any prefix that is longer than /24.

```text
SW1(config)# ip prefix-list FILTER_PREFIX_LENGTH permit 0.0.0.0/0 ge 8 le 24
SW1(config)# ip prefix-list FILTER_PREFIX_LENGTH deny 0.0.0.0/0 le 32
```

Step 2: Apply the prefix list to all eBGP peers as shown in the example below:

```text
SW1(config)# router bgp xx
SW1(config-router)# neighbor x.1.12.2
SW1(config-router-neighbor)# address-family ipv4 unicast
SW1(config-router-neighbor-af)# prefix-list FILTER_PREFIX_LENGTH in
SW1(config-router-neighbor-af)# exit
SW1(config-router-neighbor)# exit
SW1(config-router)# neighbor x.2.44.4
SW1(config-router-neighbor)# address-family ipv4 unicast
SW1(config-router-neighbor-af)# prefix-list FILTER_PREFIX_LENGTH in
SW1(config-router-neighbor-af)# end
```

## 1.39 CISC-RT-000580 The Cisco BGP switch must be configured to use its loopback address as the source address for iBGP peering sessions. (Automated)

Level: CAT III

Configure the switch to use its loopback address as the source address for all iBGP
peering.

```text
SW1(config)# router bgp xx
SW1(config-router)# neighbor 10.1.12.2
SW1(config-router-neighbor)# update-source lo0
SW1(config-router-neighbor)# end
```

## 1.40 CISC-RT-000590 The Cisco MPLS switch must be configured to use its loopback address as the source address for LDP peering sessions. (Automated)

Level: CAT III

Configure the switch to use their loopback address as the source address for LDP
peering sessions. As noted in the check content, the default behavior is to use its
loopback address.

```text
SW1(config)# mpls ldp configuration
SW1(config-ldp)# router-id lo0
```

## 1.41 CISC-RT-000600 The Cisco MPLS switch must be configured to synchronize Interior Gateway Protocol (IGP) and LDP to minimize packet loss when an IGP adjacency is established prior to LDP peers completing label exchange. (Automated)

Level: CAT III

Configure the MPLS switch to synchronize IGP and LDP, minimizing packet loss when
an IGP adjacency is established prior to LDP peers completing label exchange.
OSPF Example

```text
SW1(config)# router ospf 1
SW1(config-switch)# mpls ldp sync
```

IS-IS Example

```text
SW1(config)# router isis
SW1(config-switch)# mpls ldp sync
```

## 1.42 CISC-RT-000610 The MPLS switch with RSVP-TE enabled must be configured with message pacing to adjust maximum burst and maximum number of RSVP messages to an output queue based on the link speed and input queue size of adjacent core switches. (Manual)

Level: CAT III

Configure the switch to rate limit RSVP messages per interface as shown in the
example below. Configure the MPLS switch to synchronize IGP and LDP, minimizing
packet loss when an IGP adjacency is established prior to LDP peers completing label
exchange.
OSPF Example

```text
SW1(config)# router ospf 1
SW1(config-switch)# mpls ldp sync
```

IS-IS Example

```text
SW1(config)# router isis
SW1(config-switch)# mpls ldp sync.
SW1(config)# ip rsvp
SW1(config-ip-rsvp)# signaling refresh reduction
SW1(config-ip-rsvp)# end
```

## 1.43 CISC-RT-000620 The Cisco MPLS switch must be configured to have TTL Propagation disabled. (Manual)

Level: CAT II

Configure the MPLS switch to disable TTL propagation as shown in the example below:

```text
SW1(config)# no mpls ip propagate-ttl
```

## 1.44 CISC-RT-000630 The Cisco PE switch must be configured to have each Virtual Routing and Forwarding (VRF) instance bound to the appropriate physical or logical interfaces to maintain traffic separation between all MPLS L3VPNs. (Manual)

Level: CAT I

Configure the PE switch to have each VRF bound to the appropriate physical or logical
interfaces to maintain traffic separation between all MPLS L3VPNs.

## 1.45 CISC-RT-000640 The Cisco PE switch must be configured to have each Virtual Routing and Forwarding (VRF) instance with the appropriate Route Target (RT). (Manual)

Level: CAT I

Configure the switch to have each VRF instance defined with the correct RT.

```text
SW1(config)# vrf context CUST1
SW1(config-vrf)# address-family ipv4 unicast
SW1(config-vrf-af-ipv4)# route-target import 13:13
SW1(config-vrf-af-ipv4)# route-target export 13:13
SW1(config-vrf-af-ipv4)# end
```

## 1.46 CISC-RT-000650 The Cisco PE switch must be configured to have each VRF with the appropriate Route Distinguisher (RD). (Manual)

Level: CAT II

Configure the correct RD for each VRF.

```text
SW1(config)# vrf context CUST1
SW1(config-vrf)# rd 13:13
SW1(config-vrf)# end
```

## 1.47 CISC-RT-000660 The Cisco PE switch providing MPLS Layer 2 Virtual Private Network (L2VPN) services must be configured to authenticate targeted Label Distribution Protocol (LDP) sessions used to exchange virtual circuit (VC) information using a FIPS-approved message authentication code algorithm. (Manual)

Level: CAT II

The severity level can be downgraded to a category 3 if the switch is configured to
authenticate targeted LDP sessions using MD5 as shown in the example below:
Step 1: Configure a key chain for LDP sessions.

```text
SW1(config)# key chain LDP_KEY
SW1(config-keychain)# key 1
SW1(config-keychain-key)# key-string xxxxxxxxxxxx
SW1(config-keychain-key)# send-lifetime 00:00:00 Oct 1 2019 23:59:59 Dec 31 2019
SW1(config-keychain-key)# accept-lifetime 00:00:00 Oct 1 2019 01:05:00 Jan 1 2020
SW1(config-keychain-key)# exit
SW1(config-keychain)# exit
```

Step 2: Configure a prefix lists to identify LDP neighbors.

```text
SW1(config)# ip prefix-list LDP_NBR1 permit 10.1.22.2/32
SW1(config)# ip prefix-list LDP_NBR2 permit 10.1.12.4/32
```

Step 3: Apply the key chain to the LDP neighbors.

```text
SW1 (config)# mpls ldp configurations
SW1 (config-ldp)# password required for LDP_NBR1
SW1 (config-ldp)# password option 1 for LDP_NBR1 key-chain LDP_KEY
SW1 (config-ldp)# password required for LDP_NBR2
SW1 (config-ldp)# password option 1 for LDP_NBR2 key-chain LDP_KEY
SW1 (config-ldp)# end
```

## 1.48 CISC-RT-000670 The Cisco PE switch providing MPLS Virtual Private Wire Service (VPWS) must be configured to have the appropriate virtual circuit identification (VC ID) for each attachment circuit. (Manual)

Level: CAT I

Assign globally unique VC IDs for each virtual circuit and configure the attachment
circuits with the appropriate VC ID.

## 1.49 CISC-RT-000680 The Cisco PE switch providing Virtual Private LAN Services (VPLS) must be configured to have all attachment circuits defined to the virtual forwarding instance (VFI) with the globally unique VPN ID assigned for each customer VLAN. (Manual)

Level: CAT I

Assign globally unique VPN IDs for each customer bridge domain using VPLS for
carrier Ethernet services between multiple sites, and configure the attachment circuits to
the appropriate VFI.
Step 1: Configure the pseudowire interfaces with the assigned VC-ID.

```text
SW1(config)# interface Pseudowire12
SW1(config-if-pseudowire)# neighbor 10.2.2.2 100
SW1(config-if-pseudowire)# encapsulation mpls
SW1(config-pseudowire-mpls)# exit
SW1(config-if-pseudowire)# exit
SW1(config)# interface Pseudowire13
SW1(config-if-pseudowire)# neighbor 10.3.3.3 100
SW1(config-if-pseudowire)# encapsulation mpls
SW1(config-pseudowire-mpls)# exit
SW1(config-if-pseudowire)# exit
```

Step 2: Configure the virtual forwarding instance for the pseudowires as shown in the
example with the assigned VPN ID.

```text
SW1(config)# l2vpn vfi context CUST1_VPLS
SW1(config-l2vpn-vfi)# vpn 100
SW1(config-l2vpn-vfi)# member Pseudowire12
SW1(config-l2vpn-vfi)# member Pseudowire13
SW1(config-l2vpn-vfi)# exit
```

Step 3: Configure the service instance on the attachment circuit as shown in the
example below:

```text
SW1(config)# interface ethernet 2/2
SW1(config-if)# service instance 1 ethernet
SW1(config-if-srv)# encapsulation dot1q 100
SW1(config-if-srv)# exit
SW1(config-if)# exit
```

Step 4: Configure the bridge domain.

```text
SW1(config)# bridge-domain 100
SW1(config-bdomain)# member ethernet 2/2 service-instance 1
SW1(config-bdomain)# member vfi CUST1_VPLS
SW1(config-bdomain)# end
```

Note: The service instance configured on the attachment circuit must map to the service
instance configured on the bridge domain in order to be bound to the correct bridge
domain with the VFI that defines the appropriate VPN ID.

## 1.50 CISC-RT-000700 The Cisco PE switch providing Virtual Private LAN Services (VPLS) must be configured to have traffic storm control thresholds on CE-facing interfaces. (Manual)

Level: CAT II

Configure storm control for each CE-facing interface as shown in the example below:

```text
SW1(config)# int e2/4
SW1(config-if)# storm-control broadcast level 40
SW1(config-if)# end
```

## 1.51 CISC-RT-000710 The Cisco PE switch must be configured to implement Internet Group Management Protocol (IGMP) or Multicast Listener Discovery (MLD) snooping for each Virtual Private LAN Services (VPLS) bridge domain. (Manual)

Level: CAT III

Configure IGMP or MLD snooping for IPv4 and IPv6 multicast traffic respectively for
each VPLS bridge domain.

```text
SW1(config)# bridge-domain 100
SW1(config-bdomain)# ip igmp snooping
SW1(config-bdomain)# end
```

## 1.52 CISC-RT-000720 The Cisco PE switch must be configured to limit the number of MAC addresses it can learn for each Virtual Private LAN Services (VPLS) bridge domain. (Manual)

Level: CAT II

Configure a MAC address learning limit for each VPLS bridge domain.

```text
SW1(config)# bridge-domain 100
SW1(config-bdomain)# mac limit maximum addresses nnnn
SW1(config-bdomain)# end
```

## 1.53 CISC-RT-000730 The Cisco PE switch must be configured to block any traffic that is destined to the IP core infrastructure. (Manual)

Level: CAT I

Configure protection for the IP core to be implemented at the edges by blocking any
traffic with a destination address assigned to the IP core infrastructure.
Step 1: Configure an ingress ACL to discard and log packets destined to the IP core
address space.

```text
SW1(config)# ip access-list BLOCK_TO_CORE
SW1(config-acl)# deny ip any 10.1.x.0 0.0.255.255 log
SW1(config-acl)# exit
```

Step 2: Apply the ACL inbound to all external or CE-facing interfaces.

```text
SW1(config)#int e1/2
SW1(config-if)# ip access-group BLOCK_TO_CORE in
SW1(config-if)# end
```

## 1.54 CISC-RT-000740 The Cisco PE switch must be configured with Unicast Reverse Path Forwarding (uRPF) loose mode enabled on all CE-facing interfaces. (Manual)

Level: CAT II

Configure uRPF loose mode on all CE-facing interfaces as shown in the example
below:

```text
SW1(config)# int e1/2
SW1(config-if)# ip verify unicast source reachable-via any
SW1(config-if)# end
```

## 1.55 CISC-RT-000750 The Cisco PE switch must be configured to ignore or drop all packets with any IP options. (Automated)

Level: CAT II

Configure the switch to drop all packets with IP option source routing.

```text
SW1(config)# no ip source-route
SW1(config)# end
```

## 1.56 CISC-RT-000760 The Cisco PE switch must be configured to enforce a Quality-of-Service (QoS) policy to provide preferred treatment for mission-critical applications. (Manual)

Level: CAT III

Configure to enforce a QoS policy to provide preferred treatment for mission-critical
applications.
Step 1: Configure class-maps to match on DSCP values as shown in the configuration
example below:

```text
SW1(config-cmap)# class-map match-all C2_VOICE
SW1(config-cmap)# match ip dscp 47
SW1(config-cmap)# class-map match-all VOICE
SW1(config-cmap)# match ip dscp ef
SW1(config-cmap)# class-map match-all VIDEO
SW1(config-cmap)# match ip dscp af41
SW1(config-cmap)# class-map match-all CONTROL_PLANE
SW1(config-cmap)# match ip dscp cs6
SW1(config-cmap)# class-map match-all PREFERRED_DATA
SW1(config-cmap)# match ip dscp af33
SW1(config-cmap)# exit
```

Step 2: Configure a policy map to be applied to the interfaces that reserves the
bandwidth for each traffic type as shown in the example below:

```text
SW1(config)# policy-map QOS_POLICY
SW1(config-pmap-c)# class C2_VOICE
SW1(config-pmap-c)# priority percent 10
SW1(config-pmap-c)# class VOICE
SW1(config-pmap-c)# priority percent 15
SW1(config-pmap-c)# class VIDEO
SW1(config-pmap-c)# bandwidth percent 25
SW1(config-pmap)# class CONTROL_PLANE
SW1(config-pmap-c)# priority percent 10
SW1(config-pmap-c)# class PREFERRED_DATA
SW1(config-pmap-c)# bandwidth percent 25
SW1(config-pmap-c)# class class-default
SW1(config-pmap-c)# bandwidth percent 15
SW1(config-pmap-c)# exit
SW1(config-pmap)# exit
```

Step 3: Apply the output service policy to all interfaces as shown in the configuration
example below:

```text
SW1(config)# int e1/1
SW1(config-if)# service-policy output QOS_POLICY
SW1(config-if)# exit
SW1(config)# int e1/2
SW1(config-if)# service-policy output QOS_POLICY
SW1(config-if)# end
```

## 1.57 CISC-RT-000770 The Cisco P switch must be configured to enforce a Quality-of-Service (QoS) policy to provide preferred treatment for mission-critical applications. (Manual)

Level: CAT III

Configure to enforce a QoS policy to provide preferred treatment for mission-critical
applications.
Step 1: Configure class-maps to match on DSCP values as shown in the configuration
example below:

```text
SW1(config-cmap)# class-map match-all C2_VOICE
SW1(config-cmap)# match ip dscp 47
SW1(config-cmap)# class-map match-all VOICE
SW1(config-cmap)# match ip dscp ef
SW1(config-cmap)# class-map match-all VIDEO
SW1(config-cmap)# match ip dscp af41
SW1(config-cmap)# class-map match-all CONTROL_PLANE
SW1(config-cmap)# match ip dscp cs6
SW1(config-cmap)# class-map match-all PREFERRED_DATA
SW1(config-cmap)# match ip dscp af33
SW1(config-cmap)# exit
```

Step 2: Configure a policy map to be applied to the interfaces that reserves the
bandwidth for each traffic type as shown in the example below:

```text
SW1(config)# policy-map QOS_POLICY
SW1(config-pmap-c)# class C2_VOICE
SW1(config-pmap-c)# priority percent 10
SW1(config-pmap-c)# class VOICE
SW1(config-pmap-c)# priority percent 15
SW1(config-pmap-c)# class VIDEO
SW1(config-pmap-c)# bandwidth percent 25
SW1(config-pmap)# class CONTROL_PLANE
SW1(config-pmap-c)# priority percent 10
SW1(config-pmap-c)# class PREFERRED_DATA
SW1(config-pmap-c)# bandwidth percent 25
SW1(config-pmap-c)# class class-default
SW1(config-pmap-c)# bandwidth percent 15
SW1(config-pmap-c)# exit
SW1(config-pmap)# exit
```

Step 3: Apply the output service policy to all interfaces as shown in the configuration
example below:

```text
SW1(config)# int e1/1
SW1(config-if)# service-policy output QOS_POLICY
SW1(config-if)# exit
SW1(config)# int e1/2
SW1(config-if)# service-policy output QOS_POLICY
SW1(config-if)# end
```

## 1.58 CISC-RT-000780 The Cisco switch must be configured to enforce a Quality-of-Service (QoS) policy to limit the effects of packet flooding denial-of-service (DoS) attacks. (Manual)

Level: CAT II

Step 1: Configure a class map for the SCAVENGER class.

```text
SW1(config)# class-map match-all SCAVENGER
SW1(config-cmap)# match ip dscp cs1
```

Step 2: Add the SCAVENGER class to the policy map as shown in the example below:

```text
SW1(config)# policy-map QOS_POLICY
SW1(config-pmap-c)# no class class-default
SW1(config-pmap)# class SCAVENGER
SW1(config-pmap-c)# bandwidth percent 5
SW1(config-pmap-c)# class class-default
SW1(config-pmap-c)# bandwidth percent 10
SW1(config-pmap-c)# end
```

## 1.59 CISC-RT-000790 The Cisco multicast switch must be configured to disable Protocol Independent Multicast (PIM) on all interfaces that are not required to support multicast routing. (Manual)

Level: CAT II

Document all enabled interfaces for PIM in the network's multicast topology diagram.
Disable support for PIM on interfaces that are not required to support it.

```text
SW1(config)# int e2/1
SW1(config-if)# no ip pim sparse-mode
SW1(config-if)# end
```

## 1.60 CISC-RT-000800 The Cisco multicast switch must be configured to bind a Protocol Independent Multicast (PIM) neighbor filter to interfaces that have PIM enabled. (Manual)

Level: CAT II

Configure neighbor prefix lists to only accept PIM control plane traffic from documented
PIM neighbors.
Step 1: Configure prefix list for each PIM neighbor.

```text
SW1(config)# ip prefix-list PIM_NEIGHBOR seq 5 permit 10.1.12.2/32
SW1(config)# ip prefix-list PIM_NEIGHBOR deny 0.0.0.0/0 le 32
```

Step 2: Apply a prefix to all interfaces enabled for PIM.

```text
SW1(config)# int e2/1
SW1(config-if)# ip pim neighbor-policy prefix-list PIM_NEIGHBOR
SW1(config-if)# end
```

## 1.61 CISC-RT-000810 The Cisco multicast edge switch must be configured to establish boundaries for administratively scoped multicast traffic. (Manual)

Level: CAT III

Step 1: Configure an ingress and egress ACL to block administratively scoped multicast
traffic.

```text
SW1(config)# ip access-list FILTER_TRAFFIC_IN
SW1(config-acl)# deny 239.0.0.0/8
SW1(config-acl)# permit tcp any any established
SW1(config-acl)# …
SW1(config-acl)# deny ip any any log
SW1(config-acl)# exit
SW1(config)# ip access-list FILTER_TRAFFIC_OUT
SW1(config-acl)# deny 239.0.0.0/8
SW1(config-acl)# …
SW1(config-acl)# permit ip any any
SW1(config-acl)# exit
```

Step 2: Apply the ingress and egress ACL to the applicable interfaces.

```text
SW1(config)# int e2/1
SW1(config-if)# ip access-group FILTER_TRAFFIC_IN in
SW1(config-if)# ip access-group FILTER_TRAFFIC_OUT out
SW1(config-if)# end
```

## 1.62 CISC-RT-000820 The Cisco multicast Rendezvous Point (RP) switch must be configured to limit the multicast forwarding cache so that its resources are not saturated by managing an overwhelming number of Protocol Independent Multicast (PIM) and Multicast Source Discovery Protocol (MSDP) source-active entries (Manual)

Level: CAT III

The risk associated with this requirement can be fully mitigated by configuring the
switch to filter PIM register messages, rate limiting the number of PIM register
messages, and accept MSDP packets only from known MSDP peers.
Step 1: Configure the switch to filter PIM register messages received from a multicast
DR for any undesirable multicast groups and sources. The example below will deny any
multicast streams for groups 239.5.0.0/16 and allow from only sources x.1.2.6 and
x.1.2.7.
Step 1a: Configure a route map to filter multicast groups and sources as shown in the
example below:

```text
SW1(config)# route-map PIM_REGISTER_FILTER deny 10
SW1(config-route-map)# match ip multicast group 239.5.0.0/16
SW1(config-route-map)# route-map PIM_REGISTER_FILTER permit 20
SW1(config-route-map)# match ip multicast source x.1.2.6/32
SW1(config-route-map)# route-map PIM_REGISTER_FILTER permit 30
SW1(config-route-map)# match ip multicast source x.1.2.7/32
SW1(config-route-map)# route-map PIM_REGISTER_FILTER permit 40
SW1(config-route-map)# match ip multicast group-range 232.0.0.0 to 233.255.255.255
SW1(config-route-map)# route-map PIM_REGISTER_FILTER deny 50
SW1(config-route-map)# match ip multicast source 0.0.0.0/0
SW1(config-route-map)# exit
```

Step 1b: Configure a multicast register policy referencing the configured route map.

```text
SW1(config)# ip pim register-policy PIM_REGISTER_FILTER
SW1(config)# end
```

Step 2: Configure the receive path or interface ACLs to only accept MSDP packets from
known MSDP peers.

```text
SW1(config)# ip access-list EXTERNAL_ACL_INBOUND
SW1(config-acl) # permit tcp any any established
SW1(config-acl) # permit tcp host x.1.28.2 host x.1.28.8 eq 639
SW1(config-acl) # deny tcp any host x1.28.8 eq 639
SW1(config-acl) # permit tcp host x.1.28.2 host x.1.28.8 eq bgp
SW1(config-acl) # permit tcp host x.1.28.2 eq bgp host x.1.28.8
SW1(config-acl) # permit pim host x.1.28.2 host x.1.28.8
…
…
…
SW1(config-acl)# deny ip any any
```

## 1.63 CISC-RT-000830 The Cisco multicast Rendezvous Point (RP) switch must be configured to filter Protocol Independent Multicast (PIM) Register messages received from the Designated switch (DR) for any undesirable multicast groups and sources. (Manual)

Level: CAT III

Configure the switch to filter PIM register messages received from a multicast DR for
any undesirable multicast groups and sources. The example below will deny any
multicast streams for groups 239.5.0.0/16 and allow from only sources x.1.2.6 and
x.1.2.7.
Step 1: Configure a route map to filter multicast groups and sources as shown in the
example below:

```text
SW1(config)# route-map PIM_REGISTER_FILTER deny 10
SW1(config-route-map)# match ip multicast group 239.5.0.0/16
SW1(config-route-map)# route-map PIM_REGISTER_FILTER permit 20
SW1(config-route-map)# match ip multicast source x.1.2.6/32
SW1(config-route-map)# route-map PIM_REGISTER_FILTER permit 30
SW1(config-route-map)# match ip multicast source x.1.2.7/32
SW1(config-route-map)# route-map PIM_REGISTER_FILTER permit 40
SW1(config-route-map)# match ip multicast group-range 232.0.0.0 to 233.255.255.255
SW1(config-route-map)# route-map PIM_REGISTER_FILTER deny 50
SW1(config-route-map)# match ip multicast source 0.0.0.0/0
SW1(config-route-map)# exit
```

Step 2: Configure a multicast register policy referencing the configured route map.

```text
SW1(config)# ip pim register-policy PIM_REGISTER_FILTER
SW1(config)# end
```

## 1.64 CISC-RT-000840 The Cisco multicast Rendezvous Point (RP) switch must be configured to filter Protocol Independent Multicast (PIM) Join messages received from the Designated Cisco switch (DR) for any undesirable multicast groups. (Manual)

Level: CAT III

Configure the RP to filter PIM join messages for any undesirable multicast groups as
shown in the example below:
Step 1: Configure a PIM Join filter as shown in the example below:

```text
SW1(config)# route-map PIM_JOIN_FILTER deny
SW1(config-route-map)# match ip multicast group 239.8.0.0/8
SW1(config-route-map)# route-map PIM_JOIN_FILTER permit 20
SW1(config-route-map)# match ip multicast group 224.0.0.0/4
SW1(config-route-map)# exit
```

Step 2: Apply the PIM Join filter to the appropriate interfaces.

```text
SW1(config)# int e2/1
SW1(config-if)# ip pim jp-policy PIM_JOIN_FILTER in
SW1(config-if)# end
```

## 1.65 CISC-RT-000860 The Cisco multicast Designated switch (DR) must be configured to filter the Internet Group Management Protocol (IGMP) and Multicast Listener Discovery (MLD) Report messages to allow hosts to join only multicast groups that have been approved by the organization. (Manual)

Level: CAT III

Configure the DR to filter the IGMP or MLD Membership Report messages to allow
hosts to join only those multicast groups that have been approved.
Step 1: Configure the report policy to filter IGMP Membership Report messages as
shown in the example below:

```text
SW1(config)# route-map ALLOWED_GROUPS permit
SW1(config-route-map)# match ip multicast group 233.1.1.0/24
SW1(config-route-map)# route-map ALLOWED_GROUPS permit 20
SW1(config-route-map)# match ip multicast group 233.1.1.0/32
SW1(config-route-map)# route-map ALLOWED_GROUPS permit 30
SW1(config-route-map)# match ip multicast group 233.1.1.1/32
SW1(config-route-map)# route-map ALLOWED_GROUPS deny 40
SW1(config-route-map)# match ip multicast group 224.0.0.0/4
SW1(config-route-map)# exit
```

Step 2: Apply the report policy to all applicable interfaces.

```text
SW1(config)# int e2/4
SW1(config-if)# ip igmp report-policy ALLOWED_GROUPS
SW1(config-if)# end
```

## 1.66 CISC-RT-000870 The Cisco multicast Designated switch (DR) must be configured to filter the Internet Group Management Protocol (IGMP) and Multicast Listener Discovery (MLD) Report messages to allow hosts to join a multicast group only from sources that have been approved by the organization. (Manual)

Level: CAT II

Step 1: Configure the report policy to filter IGMP Membership Report messages as
shown in the example below:

```text
SW1(config-route-map)# route-map ALLOWED_SOURCES permit 10
SW1(config-route-map)# match ip multicast source x.1.2.6/32
SW1(config-route-map)# route-map ALLOWED_SOURCES permit 20
SW1(config-route-map)# match ip multicast source x.1.2.7/32
SW1(config-route-map)# route-map ALLOWED_SOURCES deny 30
SW1(config-route-map)# match ip multicast source 0.0.0.0/0
SW1(config-route-map)# exit
```

Step 2: Apply the report policy to all applicable interfaces.

```text
SW1(config)# int e2/4
SW1(config-if)# ip igmp report-policy ALLOWED_SOURCES
SW1(config-if)# end
```

## 1.67 CISC-RT-000880 The Cisco multicast Designated switch (DR) must be configured to limit the number of mroute states resulting from Internet Group Management Protocol (IGMP) and Multicast Listener Discovery (MLD) Host Membership Reports. (Manual)

Level: CAT II

Configure the DR on a global or interface basis to limit the number of mroute states
resulting from IGMP or MLD membership reports.

```text
SW1(config)# int e2/4
SW1(config-if)# ip igmp state-limit 44
SW1(config-if)# end
```

## 1.68 CISC-RT-000890 The Cisco multicast Designated switch (DR) must be configured to set the shortest-path tree (SPT) threshold to infinity to minimalize source-group (S, G) state within the multicast topology where Any Source Multicast (ASM) is deployed. (Manual)

Level: CAT II

Configure the DR to increase the SPT threshold or set it to infinity to minimalize (S, G)
state within the multicast topology where ASM is deployed.
Step 1: Configure a prefix list or route map to specify the ASM groups. The example
below includes all global ASM groups.

```text
SW1(config)# ip prefix-list SPT_GROUPS permit 233.0.0.0/8
```

Step 2: Configure the SPT threshold to infinity.

```text
SW1(config)# ip pim spt-threshold infinity group prefix-list SPT_GROUPS
SW1(config)# end
```

## 1.69 CISC-RT-000900 The Cisco Multicast Source Discovery Protocol (MSDP) switch must be configured to only accept MSDP packets from known MSDP peers. (Manual)

Level: CAT II

Configure the receive path or interface ACLs to only accept MSDP packets from known
MSDP peers.

```text
SW1(config)# ip access-list EXTERNAL_ACL_INBOUND
SW1(config-acl) # permit tcp any any established
SW1(config-acl) # permit tcp host x.1.28.2 host x.1.28.8 eq 639
SW1(config-acl) # deny tcp any host x1.28.8 eq 639
SW1(config-acl) # permit tcp host x.1.28.2 host x.1.28.8 eq bgp
SW1(config-acl) # permit tcp host x.1.28.2 eq bgp host x.1.28.8
SW1(config-acl) # permit pim host x.1.28.2 host x.1.28.8
…
…
…
SW1(config-acl)# deny ip any any
```

## 1.70 CISC-RT-000910 The Cisco Multicast Source Discovery Protocol (MSDP) switch must be configured to authenticate all received MSDP packets. (Manual)

Level: CAT II

Configure the switch to authenticate MSDP messages as shown in the following
example:

```text
SW1(config)# ip msdp password x.1.28.2 xxxxxxxxxxxx
```

## 1.71 CISC-RT-000920 The Cisco Multicast Source Discovery Protocol (MSDP) switch must be configured to filter received source-active multicast advertisements for any undesirable multicast groups and sources. (Manual)

Level: CAT III

Configure the MSDP switch to filter received source-active multicast advertisements for
any undesirable multicast groups and sources as shown in the example below:

```text
SW1(config)# ip prefix-list INBOUND_MSDP_SA_FILTER seq 10 deny 224.0.1.3/32
SW1(config)# ip prefix-list INBOUND_MSDP_SA_FILTER seq 15 deny 224.0.1.24/32
SW1(config)# ip prefix-list INBOUND_MSDP_SA_FILTER seq 20 deny 224.0.1.22/32
SW1(config)# ip prefix-list INBOUND_MSDP_SA_FILTER seq 25 deny 224.0.1.2/32
SW1(config)# ip prefix-list INBOUND_MSDP_SA_FILTER seq 30 deny 224.0.1.35/32
SW1(config)# ip prefix-list INBOUND_MSDP_SA_FILTER seq 35 deny 224.0.1.60/32
SW1(config)# ip prefix-list INBOUND_MSDP_SA_FILTER seq 40 deny 224.0.1.39/32
SW1(config)# ip prefix-list INBOUND_MSDP_SA_FILTER seq 45 deny 224.0.1.40/32
SW1(config)# ip prefix-list INBOUND_MSDP_SA_FILTER seq 50 deny 232.0.0.0/8 le 32
SW1(config)# ip prefix-list INBOUND_MSDP_SA_FILTER seq 55 deny 239.0.0.0/8 le 32
SW1(config)# ip prefix-list INBOUND_MSDP_SA_FILTER seq 60 deny 10.0.0.0/8 le 32
SW1(config)# ip prefix-list INBOUND_MSDP_SA_FILTER seq 165 deny 127.0.0.0/8 le 32
SW1(config)# ip prefix-list INBOUND_MSDP_SA_FILTER seq 70 deny 172.16.0.0/12 le 32
SW1(config)# ip prefix-list INBOUND_MSDP_SA_FILTER seq 75 permit 0.0.0.0/0 ge 8
SW1(config)# exit
SW1(config)# ip msdp sa-policy x.1.28.2 prefix-list INBOUND_MSDP_SA_FILTER in
SW1(config)# end
```

## 1.72 CISC-RT-000930 The Cisco Multicast Source Discovery Protocol (MSDP) switch must be configured to filter source-active multicast advertisements to external MSDP peers to avoid global visibility of local-only multicast sources and groups. (Manual)

Level: CAT III

Configure the switch with an export policy to avoid global visibility of local multicast (S,
G) states. The example below will prevent exporting multicast active sources belonging
to the private network.

```text
SW1(config)# ip prefix-list OUTBOUND_MSDP_SA_FILTER seq 10 deny 10.0.0.0/8 le 32
SW1(config)# ip prefix-list OUTBOUND_MSDP_SA_FILTER seq 20 permit 0.0.0.0/0 ge 8
SW1(config)# exit
SW1(config)# ip msdp sa-policy x.1.28.2 prefix-list OUTBOUND_MSDP_SA_FILTER out
SW1(config)# end
```

## 1.73 CISC-RT-000940 The Cisco Multicast Source Discovery Protocol (MSDP) switch must be configured to limit the amount of source-active messages it accepts on a per-peer basis. (Manual)

Level: CAT III

Configure the switch to limit the amount of source-active messages it accepts from each
peer.

```text
SW1(config)# ip msdp sa-limit x.1.28.2 nnn
SW1(config)# end
```

## 1.74 CISC-RT-000950 The Cisco Multicast Source Discovery Protocol (MSDP) switch must be configured to use a loopback address as the source address when originating MSDP traffic. (Manual)

Level: CAT III

Configure the switch to use its loopback address is used as the source address when
sending MSDP packets.

```text
SW1(config)# ip msdp peer x.44.2.34 connect-source lo12 remote-as nn
```

## 1.75 CISC-RT-000236 The Cisco switch must be configured to advertise a hop limit of at least 32 in Switch Advertisement messages for IPv6 stateless auto-configuration deployments. (Manual)

Level: CAT III

Configure the switch to advertise a hop limit of at least 32 in Router Advertisement
messages as shown in the example.

```text
SW1(config)#  interface e2/1 – 2
SW1(config-if-range)#  ipv6 nd hop-limit 32
SW1(config-if-range)#  end
```

## 1.76 CISC-RT-000237 The Cisco switch must not be configured to use IPv6 Site Local Unicast addresses. (Manual)

Level: CAT II

Configure the switch using only authorized IPv6 addresses.

## 1.77 CISC-RT-000391 The Cisco perimeter switch must be configured to suppress Router Advertisements on all external IPv6-enabled interfaces. (Manual)

Level: CAT II

Configure the switch to suppress Router Advertisements on all external IPv6-enabled
interfaces as shown in the example below.

```text
SW1(config)#  interface e1/1
SW1(config-if-range)#  ipv6 nd suppress-ra
SW1(config-if-range)#  end
```

## 1.78 CISC-RT-000120 The Cisco switch must be configured to protect against or limit the effects of denial-of-service (DoS) attacks by employing control plane protection. (Manual)

Level: CAT II

Configure the Cisco switch protect against known types of DoS attacks on the route
processor. Implementing a CoPP policy as shown in the example below is a best
practice method.
Step 1: Configure ACLs specific traffic types.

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
SW1(config)# class-map match-all CoPP_CRITICAL
SW1(config-cmap)# match access-group name CoPP_CRITICAL
SW1(config-cmap)# class-map match-any CoPP_IMPORTANT
SW1(config-cmap)# match access-group name CoPP_IMPORTANT
SW1(config-cmap)# match protocol arp
SW1(config-cmap)# class-map match-all CoPP_NORMAL
SW1(config-cmap)# match access-group name CoPP_NORMAL
SW1(config-cmap)# class-map match-any CoPP_UNDESIRABLE
SW1(config-cmap)# match access-group name CoPP_UNDESIRABLE
SW1(config-cmap)# class-map match-all CoPP_DEFAULT
SW1(config-cmap)# match access-group name CoPP_DEFAULT
SW1(config-cmap)# exit
```

Step 3: Configure a policy map referencing the configured class maps and apply
appropriate bandwidth allowance and policing attributes.

```text
SW1(config)# policy-map CONTROL_PLANE_POLICY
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
