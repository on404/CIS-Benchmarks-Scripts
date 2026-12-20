# Remediation steps - CIS Arista MLS EOS 4.X L2S STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 ARST-L2-000020 The Arista MLS layer 2 switch must uniquely identify all network-connected endpoint devices before establishing any connection. (Manual)

Level: CAT I

Configure Arista MLS switch for 802.1X globally with the following mandatory
parameters, and then configure non-data center access ports and all applicable
interfaces.
Step 1: Configure the Arista MLS switch for 802.1X globally using the following
commands:

```text
!
logging level DOT1X informational
aaa authentication dot1x default group radius
dot1x system-auth-control
!
```

Step 2: Configure the Arista switch for all non-data center access ports with 802.1X
VLAN to an access/trunk port and set the 802.1X port access entity (PAE) to
authenticator with the following commands:

```text
interface Ethernet4
description 802.1X Host-Mode Access Port
   switchport access vlan 100
   dot1x pae authenticator
   dot1x reauthentication
   dot1x port-control auto
   dot1x host-mode single-host
   dot1x timeout quiet-period 10
!
```

Step 3: The Arista switch can be also configured for MAC-based authentication.
Configuring MAB requires that every supplicant trying to gain access to the switch
authenticator port is individually authenticated by MAC address as opposed to
authenticating just one supplicant on a given VLAN or port with 802.1X, and then using
the MAC address of these devices as username and password in the RADIUS request
packets.

```text
!
interface Ethernet7
 description MAC-Based Authentication
   speed 100full
   dot1x pae authenticator
   dot1x port-control auto
   dot1x mac based authentication
!
```

## 1.2 ARST-L2-000030 The Arista MLS layer 2 switch must be configured for Storm Control to limit the effects of packet flooding types of denial-of-service (DoS) attacks. (Manual)

Level: CAT II

The Arista MLS switch must be configured to implement a storm-control policy for traffic
prioritization and bandwidth reservation.
Storm-control on switch Ethernet interfaces can be configured to limit the packets based
on broadcast, multicast, and unknown-unicast traffic:

```text
switch#configure
switch(config)#internet et[X]
interface Ethernet[X]
switchport
   storm-control broadcast level pps 5000
   storm-control multicast level pps 5000
   storm-control unknown-unicast level pps 5000
```

## 1.3 ARST-L2-000050 The Arista MLS switch must have Root Guard enabled on all switch ports connecting to access layer switches and hosts. (Manual)

Level: CAT III

The Arista MLS switch must be configured for spanning-tree guard root mode on all
ports connecting to the access layer interface.
Configure Arista MLS switch Ethernet interface with the following commands:

```text
switch#config
switch(config)interface Ethernet[X]
switch(config-if-Et[X])#spanning-tree guard root
switch(config-if-Et[X])#exit
!
```

## 1.4 ARST-L2-000060 The Arista MLS layer 2 switch must have BPDU Guard enabled on all switch ports connecting to access layer switches and hosts. (Manual)

Level: CAT II

The Arista MLS switch provides the capability to configure "spanning-tree bpduguard".
Configure the Ethernet interface commands:

```text
config
interface Ethernet[X]
switch(config)#interface ethernet [X]
switch(config-if-Et[X])#spanning-tree bpduguard enabled
switch(config-if-Et[X])
```

## 1.5 ARST-L2-000070 The Arista MLS switch must have STP Loop Guard enabled on all nondesignated STP switch ports. (Manual)

Level: CAT II

Configure the Arista MLS switch for STP Loop Guard globally with the following
command:

```text
switch(config)#spanning-tree guard loop default
switch(config)#
```

Alternatively, configure Loop Guard on each interface:

```text
switch(config-if-Eth6)# spanning-tree guard loop
```

## 1.6 ARST-L2-000090 The Arista MLS layer 2 switch must have DHCP snooping for all user VLANs to validate DHCP messages from untrusted sources. (Manual)

Level: CAT II

Configure the Arista MLS switch to have DHCP snooping enabled globally and for all
user VLANs to validate DHCP messages from untrusted sources.
Step 1: Configure DHCP Snooping globally by using the following command:

```text
switch(config)# ip dhcp snooping
```

Step 2: Configure DHCP Snooping to enable the insertion of option-82 in DHCP request
packets. By default, option-82 is not enabled and without this, DHCP Snooping is not
operational.

```text
switch(config)#ip dhcp snooping information option
```

Step 3: Configure the Arista MLS switch to enable IP DHCP Snooping on the
corresponding VLANs. By default, DHCP Snooping will not be enabled on any VLAN.

```text
switch(config)#ip dhcp snooping vlan <vlan-id>
```

Step 4: Configure the following command to set the circuit-id information that will be
sent in option-82. By default, Interface name and VLAN ID are sent. Remote circuit-id
will always be the MAC address of the relay agent.

```text
switch# ip dhcp snooping information option circuit-id type 2 format
  Hostname and interface name
  Interface name and VLAN ID
```

## 1.7 ARST-L2-000130 The Arista MLS layer 2 switch must have IGMP or MLD Snooping configured on all VLANs. (Manual)

Level: CAT III

Configure the Arista MLS switch for IGMP snooping for IPv4 and IPv6 multicast traffic
for each VLAN.
Configure the Arista MLS switch for IP PIM, which also enables IGMP on an Arista MLS
switch VLAN or interface, by using the following command:

```text
switch(config)#int vlan8
   ip igmp
   pim ipv4 sparse-mode
   pim ipv6 sparse-mode
switch(config)#exit
!
```

Arista MLS switch alternative configuration for MLD snooping on an interface for version
1 and 2. Version 2 is the default MLD version.

```text
switch(config)# mld snooping
switch(config-mld-snooping)# vlan 200
!
```

## 1.8 ARST-L2-000110 The Arista MLS layer 2 switch must have Dynamic Address Resolution Protocol (ARP) Inspection (DAI) enabled on all user VLANs. (Manual)

Level: CAT II

Configure the Arista MLS switch to have static Address Resolution Protocol (ARP)
Inspection to be enabled on all user VLANs.
By default, Arista MLS switch static ARP Inspection is disabled on all VLANs. Static
ARP inspection can be enabled on all specific user VLANs by using the following
command:

```text
switch(config)#ip arp inspection vlan <vlan-list>
```

## 1.9 ARST-L2-000100 The Arista MLS layer 2 switch must have IP Source Guard enabled on all user-facing or untrusted access switch ports. (Manual)

Level: CAT II

Configure the Arista MLS switch to have IPSG enabled on all user-facing or untrusted
access switch ports.
Step 1: The Arista MLS IPSG feature must be configured by applying filters to inbound
IP packets based on their source MAC and IP addresses. The following example
commands exclude VLAN IDs 1 through 3 from IPSG filtering. When enabled on a trunk
port, IPSG filters the inbound IP packets on all allowed VLANs. IP packets received on
VLANs 4 through 10 on Ethernet 36 will be filtered by IPSG, while those received on
VLANs 1 through 3 are permitted.

```text
switch(config)#no ip verify source vlan 1-3
switch(config)#interface ethernet 36
switch(config-if-Et36)#switchport mode trunk
switch(config-if-Et36)#switchport trunk allowed vlan 1-10
switch(config-if-Et36)#ip verify source
switch(config-if-Et36)#
```

Step 2: By using the Arista MLS switch command, the switch binds the source IP-MAC
binding entries to IP address 10.1.1.1, MAC address 0000.aaaa.1111, VLAN ID 4094,
and Ethernet interface 36.

```text
switch(config)#ip source binding 10.1.1.1 0000.aaaa.1111 vlan 4094 interface ethernet 36
```

switch(config)#

## 1.10 ARST-L2-000140 The Arista MLS layer 2 Arista MLS switch must implement Rapid STP where VLANs span multiple switches with redundant links. (Manual)

Level: CAT II

Configure the Arista MLS switch for Multiple Spanning-tree (MST) or Rapid STP to be
implemented at the access and distribution layers where VLANs span multiple switches.

```text
switch(config)#spanning-tree mode mstp
```

The Arista MLS switch can alternatively be configured for spanning-tree mode RSTP to
support a spanning-tree instance for each VLAN:

```text
switch(config)#
spanning-tree mode rstp
!
```

## 1.11 ARST-L2-000160 The Arista MLS layer 2 switch must have all trunk links enabled statically. (Manual)

Level: CAT II

Configure static Ethernet interfaces for switchport trunk mode. Ensure required VLAN
member tagged traffic is allowed and all other VLAN traffic will be dropped unless an
associated untagged native VLAN for the Ethernet interface is allowed.

```text
switch#configure
switch(config)#interface Ethernet6
   description STIG Static Trunk
   speed forced 10000full
   switchport trunk native vlan 2102
   switchport trunk allowed vlan 2100-2102
   switchport mode trunk
!
switch(config)#interface Ethernet7
   description STIG Static Trunk
   speed forced 10000full
   switchport trunk native vlan 3102
   switchport trunk allowed vlan 3100-3102
   switchport mode trunk
!
```

## 1.12 ARST-L2-000170 The Arista MLS layer 2 switch must have all disabled switch ports assigned to an unused VLAN. (Manual)

Level: CAT II

Configure all Arista MLS switch ports not in use to be shut down and assigned to an
unused VLAN.
Step 1: Configure all unused ports to be shut down and assigned to an unused VLAN.

```text
switch(config)#interface ethernet 9
switch(config-eth9)#shutdown
switch(config-eth9)# description this port is intentionally shutdown
switch(config-eth9)# switchport access vlan 999
```

Step 2: Configure any trunk links to exclude the unused VLAN.

```text
switch(config)# interface ethernet 10
switch(config-eth10)# switchport trunk native vlan 1000
switch(config-eth9)# switchport trunk allowed vlan 2-998, 1001-4094
switch(config-eth9)# switchport mode trunk
```

## 1.13 ARST-L2-000180 The Arista MLS layer 2 switch must not have the default VLAN assigned to any host-facing switch ports. (Manual)

Level: CAT II

Configure the Arista MLS switch to remove the assignment of the default VLAN from all
access switch ports.
Step 1: Configure the Default VLAN 1 to shut down by using the following command:

```text
switch:(config#)interface vlan 1
switch(config-int-vlan1)#shutdown
```

Step 2: Configure all access switch ports to be placed in a VLAN other than the default
(1):

```text
switch(config)#interface ethernet 8
switch(config-eth8)#switchport access vlan 1000
switch(config-eth8)#exit
```

## 1.14 ARST-L2-000190 The Arista MLS layer 2 switch must have the default VLAN pruned from all trunk ports that do not require it. (Manual)

Level: CAT II

Best practice for VLAN-based networks is to configure Arista MLS switch to prune
unnecessary trunk links from gaining access to the default VLAN and ensure frames
belonging to the default VLAN do not traverse trunks not requiring frames from the
VLAN.
Step 1: Configure the Arista MLS switch to ensure VLAN1 is pruned from all trunk and
access ports that do not require it by using the following commands:

```text
switch(config)#vlan 1
switch(config-vlan-1)#show active
switch(config-vlan-1)#sh act
vlan
   !! STIG suspend vlan 1 #state suspend vlan 1
switch(config-vlan-1)#exit
```

Step 2: Configure the Arista MLS switch to allow VLAN trunking except default VLAN 1
and configure Ethernet port 1 to change the native VLAN to 1000.

```text
switch(config)#interface e10
switch(config-eth1o)#switchport trunk native vlan 1000
switch(config-eth1)#switchport trunk allowed vlan except 1
```

Step 3: Alternatively, the Arista MLS switch can use trunk groups to determine which
trunks service which VLANs:

```text
switch(config)#vlan 1
switch(config-vlan-1)#trunk group DO_NOT_USE
switch(config-vlan-1)#sh act
vlan
   !! STIG suspend vlan 1 #state suspend vlan 1
   trunk group DO_NOT_USE
hss474.10:51:12(config-vlan-1)#
```

Step 4: On Arista MLS switch, ensure any unnecessary trunk links have not gained
access to default VLAN 1; this can be verified with the command "show vlan brief":

```text
switch(config)#sh vlan brief
VLAN Name                             Status    Ports
----- -------------------------------- --------- -------------------------------
1     default
8     VLAN0008                         active    Cpu
25    VLAN0025                        active    Cpu
100   VLAN0100                       active    Cpu
1000  VLAN1000                      active    Eth1, Eth15, Eth16, Eth17
4090  VLAN4090                      active    Eth2, Eth20, Eth32
```

## 1.15 ARST-L2-000200 The Arista MLS layer 2 switch must not use the default VLAN for management traffic. (Manual)

Level: CAT II

Step 1: Configure the Arista MLS switch for a VRF instance for Management Network
access by using the following commands:

```text
switch(config)#vrf instance Management_Network
switch(config-vrf-Management_Network)#exit
```

Step 2: Configure the Ethernet port for VRF Management_Network and IP address for
the management network traffic:

```text
switch(config-if-Et12)#vrf Management_Network
switch(config-if-Et12)#ip address 10.10.40.254/30
switch(config-if-Et12)#exit
```

## 1.16 ARST-L2-000210 The Arista MLS layer 2 switch must have all user-facing or untrusted ports configured as access switch ports. (Manual)

Level: CAT II

Configure the Arista MLS switch to disable trunking on all user-facing or untrusted
switch ports.

```text
switch{config)#interface ethernet 13 - 15
switch(config-if-Et13-15)#description disable trunking untrusted ports
switch(config-if-Et13-15)#switchport mode access
switch(config-if-Et13-15)#exit
```

## 1.17 ARST-L2-000220 The Arista MLS layer 2 switch must have the native VLAN assigned to an ID other than the default VLAN for all 802.1q trunk links. (Manual)

Level: CAT II

Configure the interface trunk ports for the unique Native VLAN ID and configure the
VLAN allowed by using the following commands:

```text
switch(config)#interface Ethernet10
switch(config-eth10)#description #STIG VLAN 1 Pruning
switch(config-eth10)# switchport trunk native vlan 1000
switch(config-eth10)#switchport trunk allowed vlan 2-4094
```

## 1.18 ARST-L2-000230 The Arista MLS layer 2 switch must not have any switch ports assigned to the native VLAN. (Manual)

Level: CAT III

Configure the Arista MLS switch to ensure all access switch ports use a VLAN other
than the native VLAN.
Configure all access switch ports to a VLAN other than the designated native VLAN by
using the following example:

```text
switch(config)#interface Ethernet 21
switch(config-Eth21)# switchport access vlan xxxx
```
