# Remediation steps - CIS Cisco NX OS Switch L2S STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 CISC-L2-000020 The Cisco switch must uniquely identify all network-connected endpoint devices before establishing any connection. (Manual)

Level: CAT I

Configure 802.1 x authentications on all host-facing access switch ports. To
authenticate those devices that do not support 802.1x, MAC Authentication Bypass
must be configured.
Step 1: Configure the radius servers as shown in the example below:

```text
SW1(config)# radius-server host 10.1.1.1 key xxxx
SW1(config)# radius-server host 10.2.1.1 key xxxx
```

Step 2: Enable 802.1x authentication on the switch.

```text
SW1(config)# aaa group server radius RADIUS_GROUP
SW1(config-radius)# server 10.1.1.1
SW1(config-radius)# server 10.2.1.1
SW1(config-radius)# exit
SW1(config)# aaa authentication dot1x default group RADIUS_GROUP
SW1(config)# exit
```

Step 3: Enable 802.1x on all host-facing interfaces as shown in the example below:

```text
SW1(config)# int e1/1 - 80
SW1(config-if-range)# dot1x port-control auto
SW1(config-if-range)# dot1x host-mode single-host
SW1(config-if-range)# end
```

Note: Host-mode must be set to single-host, multi-domain (for VoIP phone + PC), or
multi-auth (multiple PCs connected to a hub). Host-mode multi-host is not compliant
with this requirement.

## 1.2 CISC-L2-000030 The Cisco switch must authenticate all VLAN Trunk Protocol (VTP) messages with a hash function using the most secured cryptographic algorithm available. (Manual)

Level: CAT II

Configure the switch to authenticate all VLAN Trunk Protocol (VTP) messages with a
hash function using a configured password as shown in the example below:

```text
SW1(config)# vtp password xxxxxxxxx
```

## 1.3 CISC-L2-000060 The Cisco switch must be configured for authorized users to select a user session to capture. (Manual)

Level: CAT II

Enable the feature or configure the switch so that it is capable of capturing ingress and
egress packets from any designated switch port for the purpose of monitoring a specific
user session. The example configuration below will capture packets from interface
Ethernet1/66 and replicate the packets to Ethernet1/68.

```text
SW1(config)# monitor session 1
SW1(config-monitor)# source interface ethernet 1/66
SW1(config-monitor)# destination interface ethernet 1/68
SW1(config-monitor)# end
```

## 1.4 CISC-L2-000070 The Cisco switch must be configured for authorized users to remotely view, in real time, all content related to an established user session from a component separate from The Cisco switch. (Manual)

Level: CAT II

Enable the feature or configure the switch so that it is capable of capturing ingress and
egress packets from any designated switch port for the purpose of monitoring a specific
user session. The example configuration below will capture packets from interface
Ethernet1/66 and replicate the packets to Ethernet1/68.

```text
SW1(config)# monitor session 1
SW1(config-monitor)# source interface ethernet 1/66
SW1(config-monitor)# destination interface ethernet 1/68
SW1(config-monitor)# end
```

## 1.5 CISC-L2-000080 The Cisco switch must authenticate all endpoint devices before establishing any connection. (Manual)

Level: CAT II

Configure 802.1 x authentications on all host-facing access switch ports. To
authenticate those devices that do not support 802.1x, MAC Authentication Bypass
must be configured.
Step 1: Configure the radius servers as shown in the example below:

```text
SW1(config)# radius-server host 10.1.1.1 key xxxx
SW1(config)# radius-server host 10.2.1.1 key xxxx
```

Step 2: Enable 802.1x authentication on the switch.

```text
SW1(config)# aaa group server radius RADIUS_GROUP
SW1(config-radius)# server 10.1.1.1
SW1(config-radius)# server 10.2.1.1
SW1(config-radius)# exit
SW1(config)# aaa authentication dot1x default group RADIUS_GROUP
SW1(config)# exit
```

Step 3: Enable 802.1x on all host-facing interfaces as shown in the example below:

```text
SW1(config)# int e1/1 - 80
SW1(config-if-range)# dot1x port-control auto
SW1(config-if-range)# dot1x host-mode single-host
SW1(config-if-range)# end
```

Note: Host-mode must be set to single-host, multi-domain (for VoIP phone + PC), or
multi-auth (multiple PCs connected to a hub). Host-mode multi-host is not compliant
with this requirement.

## 1.6 CISC-L2-000090 The Cisco switch must have Root Guard enabled on all switch ports connecting to access layer switches and hosts. (Manual)

Level: CAT III

Configure the switch to have Root Guard enabled on all ports connecting to access
layer switches.

```text
SW1(config)# int e1/1 – 44
SW1(config-if-range)# spanning-tree guard root
SW1(config-if-range)# end
```

## 1.7 CISC-L2-000100 The Cisco switch must have BPDU Guard enabled on all user-facing or untrusted access switch ports. (Manual)

Level: CAT II

Configure the switch to have BPDU Guard enabled on all user-facing or untrusted
access switch ports as shown in the configuration example below:

```text
SW1(config)# int e1/1 -44
SW1(config-if-range)# spanning-tree bpduguard enable
```

Note: BPDU guard can also be enabled globally on all edge ports via the following
command:

```text
spanning-tree port type edge bpduguard default
```

## 1.8 CISC-L2-000110 The Cisco switch must have STP Loop Guard enabled. (Manual)

Level: CAT II

Configure the switch to have STP Loop Guard enabled via the spanning-tree loopguard
default global command.

## 1.9 CISC-L2-000120 The Cisco switch must have Unknown Unicast Flood Blocking (UUFB) enabled. (Manual)

Level: CAT II

Configure the switch to have Unknown Unicast Flood Blocking (UUFB) enabled as
shown in the configuration example below:

```text
SW1(config)# int e1/1-32
SW1(config-if-range)# switchport block unicast
SW1(config-if-range)# end
```

## 1.10 CISC-L2-000130 The Cisco switch must have DHCP snooping for all user VLANs to validate DHCP messages from untrusted sources. (Manual)

Level: CAT II

Step 1: Enable the DHCP feature.

```text
SW1(config)# feature dhcp
```

Step 2: Configure the switch to have DHCP snooping for all user VLANs to validate
DHCP messages from untrusted sources as shown in the example below:

```text
SW1(config)# ip dhcp snooping
SW1(config)# ip dhcp snooping vlan 4,6-10
```

## 1.11 CISC-L2-000140 The Cisco switch must have IP Source Guard enabled on all user-facing or untrusted access switch ports. (Manual)

Level: CAT II

Configure the switch to have IP Source Guard enabled on all user-facing or untrusted
access switch ports.

```text
SW1(config)# int e1/1-32
SW1(config-if-range)# ip verify source dhcp-snooping-vlan
```

## 1.12 CISC-L2-000150 The Cisco switch must have Dynamic Address Resolution Protocol (ARP) Inspection (DAI) enabled on all user VLANs. (Manual)

Level: CAT II

Configure the switch to have Dynamic Address Resolution Protocol (ARP) Inspection
(DAI) enabled on all user VLANs as shown in the example below:

```text
SW1(config)# ip arp inspection vlan 2,4-8,11
```

## 1.13 CISC-L2-000160 The Cisco switch must have Storm Control configured on all host-facing switchports. (Manual)

Level: CAT III

Configure storm control for each host-facing interface as shown in the example below:

```text
SW1(config)#int range e0/2 – 8
SW1(config-if-range)# storm-control unicast level 50
SW1(config-if-range)# storm-control broadcast level 40
```

## 1.14 CISC-L2-000170 The Cisco switch must have IGMP or MLD Snooping configured on all VLANs. (Manual)

Level: CAT III

Configure IGMP or MLD snooping for IPv4 and IPv6 multicast traffic respectively
globally.

```text
SW1(config)# ip igmp snooping
```

## 1.15 CISC-L2-000190 The Cisco switch must enable Unidirectional Link Detection (UDLD) to protect against one-way connections. (Manual)

Level: CAT II

Configure the switch to enable Unidirectional Link Detection (UDLD) to protect against
one-way connections.

```text
SW1(config)# feature udld
```

## 1.16 CISC-L2-000210 The Cisco switch must have all disabled switch ports assigned to an unused VLAN. (Manual)

Level: CAT II

Assign all switch ports not in use to an inactive VLAN.
Step 1: Assign the disabled interfaces to an inactive VLAN.

```text
SW1(config)# int e1/81-128
SW1(config-if-range)# switchport access vlan 999
SW1(config-if-range)# end
```

Step 2: Configure trunk links to not allow traffic from the inactive VLAN.

```text
SW1(config-if)# switchport trunk allowed vlan except 999
SW1(config-if)# end
```

## 1.17 CISC-L2-000240 The Cisco switch must not use the default VLAN for management traffic. (Manual)

Level: CAT II

Configure the switch for management access to use a VLAN other than the default
VLAN.

```text
SW1(config)# interface vlan 44
SW1(config-if)# ip add 10.1.12.1/24
SW1(config-if)# end
```

## 1.18 CISC-L2-000220 The Cisco switch must not have the default VLAN assigned to any host-facing switch ports. (Manual)

Level: CAT II

Remove the assignment of the default VLAN from all access switch ports.

## 1.19 CISC-L2-000230 The Cisco switch must have the default VLAN pruned from all trunk ports that do not require it. (Manual)

Level: CAT II

Step 1: Prune VLAN 1 from any trunk links as necessary.

```text
SW1(config)# int e1/2
SW1(config-if)# switchport trunk allowed vlan except 1, 999
SW1(config-if)# end
```

Step 2: Verify VLAN 1 is not allowed on the trunk link.

```text
SW1# show interface trunk --------------------------------------------------------------------------------
Port Native Status Port
 Vlan Channel --------------------------------------------------------------------------------
Eth1/1 1 trunking --
Eth1/2 1 trunking ----------------------------------------------------------------------------------
Port Vlans Allowed on Trunk --------------------------------------------------------------------------------
Eth1/1 1-998,1000-4094
Eth1/2 2-998,1000-4094
```

## 1.20 CISC-L2-000250 The Cisco switch must have all user-facing or untrusted ports configured as access switch ports. (Manual)

Level: CAT II

Disable trunking on all user-facing or untrusted switch ports.

```text
SW1(config)# int e1/3-128
SW1(config-if)# switchport mode access
SW1(config-if)# end
```

## 1.21 CISC-L2-000260 The Cisco switch must have the native VLAN assigned to an ID other than the default VLAN for all 802.1q trunk links. (Manual)

Level: CAT II

To ensure the integrity of the trunk link and prevent unauthorized access, the ID of the
native VLAN of the trunk port must be changed from the default VLAN (i.e., VLAN 1) to
its own unique VLAN ID.

```text
SW1(config)#int e0/1
SW1(config-if)#switchport trunk native vlan 44
```

Note: The native VLAN ID must be the same on both ends of the trunk link; otherwise,
traffic could accidentally leak between broadcast domains.

## 1.22 CISC-L2-000270 The Cisco switch must not have any switchports assigned to the native VLAN. (Manual)

Level: CAT III

Configure all access switch ports to a VLAN other than the native VLAN.
