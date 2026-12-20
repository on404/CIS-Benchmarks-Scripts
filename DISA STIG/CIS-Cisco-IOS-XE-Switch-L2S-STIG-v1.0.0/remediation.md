# Remediation steps - CIS Cisco IOS XE Switch L2S STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 CISC-L2-000020 The Cisco switch must uniquely identify and authenticate all network-connected endpoint devices before establishing any connection. (Manual)

Level: CAT I

Configure 802.1 x authentications on all host-facing access switch ports. To
authenticate those devices that do not support 802.1x, MAC Authentication Bypass
must be configured.
Step 1: Configure the radius servers as shown in the example below:

```text
SW1(config)#radius server RADIUS_1
SW1(config-radius-server)#address ipv4 10.1.22.3
SW1(config-radius-server)#key xxxxxx
SW1(config-radius-server)#exit
SW1(config)#radius server RADIUS_2
SW1(config-radius-server)#address ipv4 10.1.14.5
SW1(config-radius-server)#key xxxxxx
SW1(config-radius-server)#exit
```

Step 2: Enable 802.1x authentication on the switch.

```text
SW1(config)#aaa new-model
SW1(config)#aaa group server radius RADIUS_SERVERS
SW1(config-sg-radius)#server name RADIUS_1
SW1(config-sg-radius)#server name RADIUS_2
SW1(config-sg-radius)#exit
SW1(config)#aaa authentication dot1x default group RADIUS_SERVERS
SW1(config)#dot1x system-auth-control
```

Step 3: Enable 802.1x on all host-facing interfaces as shown in the example below:

```text
SW1(config)#int range g1/0 - 8
SW1(config-if-range)#switchport mode access
SW1(config-if-range)#authentication host-mode single-host
SW1(config-if-range)#dot1x pae authenticator
SW1(config-if-range)#authentication port-control auto
SW1(config-if-range)#end
```

Note: Single-host is the default. Host-mode multi-domain (for VoIP phone + PC) or
multi-auth (multiple PCs connected to a hub) can be configured as alternatives.

## 1.2 CISC-L2-000030 The Cisco switch must authenticate all VLAN Trunk Protocol (VTP) messages with a hash function using the most secured cryptographic algorithm available. (Manual)

Level: CAT II

Configure the switch to authenticate all VLAN Trunk Protocol (VTP) messages with a
hash function using a configured password as shown in the example below:

```text
SW1(config)#vtp password xxxxxxxxx
```

## 1.3 CISC-L2-000040 The Cisco switch must manage excess bandwidth to limit the effects of packet flooding types of denial-of-service (DoS) attacks. (Manual)

Level: CAT II

Step 1: Configure class-maps to match on DSCP values as shown in the configuration
example below:

```text
SW1(config-cmap)#class-map match-all C2_VOICE
SW1(config-cmap)# match ip dscp 47
SW1(config-cmap)#class-map match-all VOICE
SW1(config-cmap)# match ip dscp ef
SW1(config-cmap)#class-map match-all VIDEO
SW1(config-cmap)# match ip dscp af41
SW1(config)#class-map match-all PREFERRED_DATA
SW1(config-cmap)# match ip dscp af33
SW1(config-cmap)#exit
```

Step 2: Configure a policy map to be applied to the core-layer-facing interface that
reserves the bandwidth for each traffic type as shown in the example below:

```text
SW1(config)#policy-map QOS_POLICY_SWITCHPORT
SW1(config-pmap-c)#class C2_VOICE
SW1(config-pmap-c)# priority level 1 10
SW1(config-pmap-c)#class VOICE
SW1(config-pmap-c)# priority level 2 15
SW1(config-pmap-c)#class VIDEO
SW1(config-pmap-c)#bandwidth percent 25
SW1(config-pmap-c)#class PREFERRED_DATA
SW1(config-pmap-c)#bandwidth percent 25
SW1(config-pmap-c)#class class-default
SW1(config-pmap-c)#bandwidth percent 25
SW1(config-pmap-c)#exit
SW1(config-pmap)#exit
```

Step 3: Apply the output service policy to the core-layer-facing interface as shown in the
configuration example below:

```text
SW1(config)#int g1/1
SW1(config-if)#service-policy output QOS_POLICY_SWITCHPORT
SW1(config-if)#exit
SW1(config)#int g1/2
SW1(config-if)#service-policy output QOS_POLICY_SWITCHPORT
SW1(config-if)#exit
SW1(config)#int g1/3
SW1(config-if)#service-policy output QOS_POLICY_SWITCHPORT
SW1(config-if)#end.
```

## 1.4 CISC-L2-000090 The Cisco switch must have Root Guard enabled on all switch ports connecting to access layer switches. (Manual)

Level: CAT III

Configure the switch to have Root Guard enabled on all ports connecting to access
layer switches.

```text
SW1(config)#int range g0/0 - 9
SW1(config-if-range)#spanning-tree guard root
```

## 1.5 CISC-L2-000100 The Cisco switch must have BPDU Guard enabled on all user-facing or untrusted access switch ports. (Manual)

Level: CAT II

Ensure that BPDU Guard is enabled on all user-facing or untrusted access switch ports
as shown in the configuration example below:

```text
SW1(config)#int range g0/0 - 9
SW1(config-if-range)#spanning-tree bpduguard enable
```

Note: BPDU guard can also be enabled globally on all Port Fast-enabled ports by using
the spanning-tree portfast bpduguard default command.

## 1.6 CISC-L2-000110 The Cisco switch must have STP Loop Guard enabled. (Manual)

Level: CAT II

Configure the switch to have STP Loop Guard enabled via the spanning-tree loopguard
default global command.

## 1.7 CISC-L2-000120 The Cisco switch must have Unknown Unicast Flood Blocking (UUFB) enabled. (Manual)

Level: CAT II

Configure the switch to have Unknown Unicast Flood Blocking (UUFB) enabled as
shown in the configuration example below:

```text
SW1(config)#int range g0/0 - 9
SW1(config-if-range)#switchport block unicast
```

## 1.8 CISC-L2-000130 The Cisco switch must have DHCP snooping for all user VLANs to validate DHCP messages from untrusted sources. (Manual)

Level: CAT II

Configure the switch to have DHCP snooping for all user VLANs to validate DHCP
messages from untrusted sources as shown in the example below:

```text
SW2(config)#ip dhcp snooping
SW2(config)#ip dhcp snooping vlan 2,4-8,11
```

## 1.9 CISC-L2-000140 The Cisco switch must have IP Source Guard enabled on all user-facing or untrusted access switch ports. (Manual)

Level: CAT II

Configure the switch to have IP Source Guard enabled on all user-facing or untrusted
access switch ports.

```text
SW2(config)#int range g0/0 - 9
SW2(config-if-range)#ip verify source
```

## 1.10 CISC-L2-000150 The Cisco switch must have Dynamic Address Resolution Protocol (ARP) Inspection (DAI) enabled on all user VLANs. (Manual)

Level: CAT II

Configure the switch to have Dynamic Address Resolution Protocol (ARP) Inspection
(DAI) enabled on all user VLANs as shown in the example below:

```text
SW2(config)#ip arp inspection vlan 2,4-8,11
```

## 1.11 CISC-L2-000160 The Cisco switch must have Storm Control configured on all host-facing switchports. (Manual)

Level: CAT III

Configure storm control for each host-facing interface as shown in the example below:

```text
SW1(config)#int range g0/2 - 8
SW1(config-if-range)#storm-control unicast bps 62000000
SW1(config-if-range)#storm-control broadcast level bps 20000000
```

Note: The acceptable range is 10000000 -1000000000 for a gigabit Ethernet interface,
and 100000000-10000000000 for a ten gigabit interface. Storm control is not supported
on most FastEthernet interfaces.

## 1.12 CISC-L2-000170 The Cisco switch must have IGMP or MLD Snooping configured on all VLANs. (Manual)

Level: CAT III

Configure IGMP or MLD snooping for IPv4 and IPv6 multicast traffic respectively
globally.

```text
SW1(config)#ip igmp snooping
```

## 1.13 CISC-L2-000180 The Cisco switch must implement Rapid STP where VLANs span multiple switches with redundant links. (Manual)

Level: CAT II

Configure Rapid STP or MSTP to be implemented at the access and distribution layers
where VLANs span multiple switches as shown in the examples below:

```text
SW2(config)#spanning-tree mode rapid-pvst
```

or

```text
SW1(config)#spanning-tree mode mst
```

## 1.14 CISC-L2-000190 The Cisco switch must enable Unidirectional Link Detection (UDLD) to protect against one-way connections. (Manual)

Level: CAT II

Configure the switch to enable Unidirectional Link Detection (UDLD) to protect against
one-way connections.

```text
SW2(config)#udld enable
```

or

```text
SW2(config)#int g0/1
SW2(config-if)#udld port
```

## 1.15 CISC-L2-000200 The Cisco switch must have all trunk links enabled statically. (Manual)

Level: CAT II

Configure the switch to enable trunk links statically as shown in the configuration below:

```text
SW2(config-if)#switchport trunk encapsulation dot1q
SW2(config-if)#switchport mode trunk
SW2(config-if)#switchport nonegotiate
```

## 1.16 CISC-L2-000210 The Cisco switch must have all disabled switch ports assigned to an unused VLAN. (Manual)

Level: CAT II

Assign all switch ports not in use to an inactive VLAN.
Step 1: Assign the disabled interfaces to an inactive VLAN.

```text
SW3(config)#int range g0/0 – 9
SW3(config-if-range)# switchport access vlan 999
```

Step 2: Configure trunk links to not allow traffic from the inactive VLAN.

```text
SW3(config)#int g1/1
SW3(config-if)#switchport trunk allowed vlan except 999
```

## 1.17 CISC-L2-000220 The Cisco switch must not have the default VLAN assigned to any host-facing switch ports. (Manual)

Level: CAT II

Remove the assignment of the default VLAN from all access switch ports.

## 1.18 CISC-L2-000230 The Cisco switch must have the default VLAN pruned from all trunk ports that do not require it. (Manual)

Level: CAT II

Prune VLAN 1 from any trunk links as necessary.

```text
SW1(config)#int g0/2
SW1(config-if)#switchport trunk allowed vlan except 1
```

Verify VLAN 1 is not allowed on the trunk link.

```text
SW1#show interfaces trunk
Port Mode Encapsulation Status Native vlan
Gi0/1 on 802.1q trunking 1
Gi0/2 on 802.1q trunking 1
Port Vlans allowed on trunk
Gi0/1 1-998,1000-4094
Gi0/2 2-4094
```

## 1.19 CISC-L2-000240 The Cisco switch must not use the default VLAN for management traffic. (Manual)

Level: CAT II

Configure the switch for management access to use a VLAN other than the default
VLAN.

```text
SW1(config)#int vlan 22
SW1(config-if)#ip add 10.1.22.3 255.255.255.0
SW1(config-if)#no shut
```

## 1.20 CISC-L2-000260 The Cisco switch must have the native VLAN assigned to an ID other than the default VLAN for all 802.1q trunk links. (Manual)

Level: CAT II

To ensure the integrity of the trunk link and prevent unauthorized access, the ID of the
native VLAN of the trunk port must be changed from the default VLAN (i.e., VLAN 1) to
its own unique VLAN ID.

```text
SW1(config)#int g0/1
SW1(config-if)#switchport trunk native vlan 44
```

Note: The native VLAN ID must be the same on both ends of the trunk link; otherwise,
traffic could accidentally leak between broadcast domains.

## 1.21 CISC-L2-000250 The Cisco switch must have all user-facing or untrusted ports configured as access switch ports. (Manual)

Level: CAT II

Disable trunking on all user-facing or untrusted switch ports.

```text
SW1(config)#int g0/6
SW1(config-if)#switchport mode access
SW1(config-if)#end
```

## 1.22 CISC-L2-000270 The Cisco switch must not have any switchports assigned to the native VLAN. (Manual)

Level: CAT III

Configure all access switch ports to a VLAN other than the native VLAN.
