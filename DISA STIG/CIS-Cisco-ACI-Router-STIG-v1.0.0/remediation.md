# Remediation steps - CIS Cisco ACI Router STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 CACI-RT-000001 The Cisco ACI must be configured to enforce approved authorizations for controlling the flow of information within the network based on organization-defined information flow control policies. (Manual)

Level: CAT II

Configure "contracts" to define security policies that control traffic between different
EPGs.
1. Navigate to the desired tenant and context to create filters.

```text
apic(config)# tenant <tenant_name> context <context_name>     filter <filter_name> filter ip permit source <source_IP_range> destination <dest_IP_range> protocol <protocol> port <port_number>
```

2. Create or update an existing contract. Link the previously created filter to a
named contract.

```text
apic(config)# contract <contract_name>  filter <filter_name>
```

3. Assign contract to EPGs. Associate the created contract with the specific EPGs.

```text
apic(config)# epg <epg_name> contract <contract_name>
```

## 1.2 CACI-RT-000002 The BGP Cisco ACI must be configured to reject inbound route advertisements for any prefixes belonging to the local autonomous system (AS). (Manual)

Level: CAT II

Configure the router to reject inbound route advertisements for any prefixes belonging
to the local AS.
1. From the relevant BGP peer configuration, create a route-map to filter local AS
prefixes.

```text
Route-map LOCAL_AS_FILTER permit 10
  match ip address prefix <local-AS-prefix>
  set community no-advertise
```

2. Apply the route-map to the inbound BGP policy. Within the inbound policy, add a
prefix filter rule that explicitly rejects any routes with a prefix matching the local
AS number.

```text
bgp neighbor <peer-IP>
  address-family ipv4 unicast
  inbound route-map MY_LOCAL_AS_FILTER
```

## 1.3 CACI-RT-000003 The BGP Cisco ACI must be configured to reject outbound route advertisements for any prefixes that do not belong to any customers or the local autonomous system (AS). (Manual)

Level: CAT II

Configure the router to reject outbound route advertisements for any prefixes belonging
to the local AS. Use a prefix list containing the local AS prefixes and apply it as an
outbound filter on the BGP neighbor configuration, as shown in the following examples.
1. Add to the prefix filter list those prefixes belonging to the local autonomous
system.

```text
apci1(config)# ip prefix-list LOCAL_AS_PREFIX_FILTER seq 70 deny <local_AS_prefixes>
```

2. Apply the prefix list filter outbound to each external BGP neighbor.

```text
apci1(config)# router bgp <AS_number> neighbor <peer_IP> prefix-list LOCAL_AS_PREFIX_FILTER out
```

## 1.4 CACI-RT-000004 The BGP Cisco ACI must be configured to reject route advertisements from BGP peers that do not list their autonomous system (AS) number as the first AS in the AS_PATH attribute. (Manual)

Level: CAT III

Configure the device to deny updates received from eBGP peers that do not list their AS
number as the first AS in the AS_PATH attribute.
Remove the configuration item "no enforce first-as".

## 1.5 CACI-RT-000005 The Multicast Source Discovery Protocol (MSDP) Cisco ACI must be configured to filter received source-active multicast advertisements for any undesirable multicast groups and sources. (Manual)

Level: CAT III

Use the ip route-map command with specific filter criteria under the relevant BGP
neighbor configuration to block any unwanted multicast prefixes from being advertised.
1. Navigate to BGP neighbor configuration.

```text
apci1(config)# router bgp <AS number>
apci1(config-router)# neighbor <peer-IP> remote-as <peer-AS>
```

2. Create a route map.

```text
apci1(config-router)# ip route-map <route-map-name> permit 10
apci1(config-router)# match ip address prefix <undesirable-multicast-prefix> exit
```

3. Apply route-map to BGP neighbor.

```text
apci1(config)# address-family ipv4 unicast
apci1(config)# route-map <route-map-name> permit
```

## 1.6 CACI-RT-000006 The Cisco ACI Multicast Source Discovery Protocol (MSDP) must be configured to filter source-active (SA) multicast advertisements to external MSDP peers to avoid global visibility of local-only multicast sources and groups. (Manual)

Level: CAT III

Configure the switch to filter source-active multicast advertisements to external MSDP
peers to avoid global visibility of local-only multicast sources and groups.
1. Filter all SA messages coming from peer 10.1.1.2 except those for group
224.0.0.1. in the CLI, where is the IP address of the external MSDP peer.

```text
apic1(config)# ip msdp sa-filter in 10.1.1.2 list OUTBOUND_MSDP_SA_FILTER
```

2. ACL definition.

```text
apic1(config)# ip access-list extended OUTBOUND_MSDP_SA_FILTER permit ip any 224.0.0.1 any
```

## 1.7 CACI-RT-000007 The Multicast Source Discovery Protocol (MSDP) Cisco ACI must be configured to limit the amount of source-active (SA) messages it accepts on per-peer basis. (Manual)

Level: CAT III

To limit the amount of SA messages a Cisco ACI switch accepts from each MSDP peer,
configure the "ip msdp sa-limit" command specifying the maximum number of SA
messages allowed per peer. The following is an example:

```text
api1(config)# ip msdp sa-limit 10.1.1.1 MSDP_SA_FILTER
```

## 1.8 CACI-RT-000008 The multicast Cisco ACI must be configured to disable Protocol Independent Multicast (PIM) on all interfaces that are not required to support multicast routing. (Manual)

Level: CAT II

From the CLI, use "no ip pim" within the interface configuration on the relevant
nonmulticast enabled interfaces.
Example:

```text
configure terminal
interface Ethernet1/1
no ip pim
```

## 1.9 CACI-RT-000009 The multicast Cisco ACI must be configured to bind a Protocol Independent Multicast (PIM) neighbor filter to interfaces that have PIM enabled. (Manual)

Level: CAT II

From the CLI, use "ip pim" within the interface configuration on the relevant multicast
enabled interfaces.
Example:

```text
configure terminal
interface Ethernet1/1
ip pim
```

## 1.10 CACI-RT-000010 The multicast edge Cisco ACI must be configured to establish boundaries for administratively scoped multicast traffic. (Manual)

Level: CAT III

Leverage the border leaf switches within the fabric, applying access control lists (ACLs)
on the appropriate interfaces to filter multicast packets with administratively scoped
addresses.
Log in to the CLI of a border leaf switch within the ACI fabric.

```text
configure terminal
ip multicast-routing
access-list extended MULTICAST_FILTER
         deny ip 239.0.0.0 239.255.255.255 any
         permit ip any any
```

Apply the created ACL to the outbound direction of the interface facing the external
network.

## 1.11 CACI-RT-000011 The out-of-band management (OOBM) gateway Cisco ACI must be configured to have separate OSPF instances for the managed network and management network. (Manual)

Level: CAT II

Configure separate routing instances for the managed and management networks, as
shown in the example below:

```text
interface GigabitEthernet 0/0
        ip address 10.0.0.1 255.255.255.0
        no shutdown
        ip route-map "mgmt-routes" permit
        router bgp 100   // Management network routing instance
interface GigabitEthernet 0/1
        ip address 192.168.1.1 255.255.255.0
        no shutdown
        ip route-map "managed-routes" permit
        router bgp 200  // Managed network routing instance
```

## 1.12 CACI-RT-000012 The Cisco ACI out-of-band management (OOBM) must be configured to not redistribute routes between the management network routing domain and the managed network routing domain. (Manual)

Level: CAT II

Disable redistribution on the OOB routing instance:

```text
router bgp 100   // Management network routing instance
       redistribute static route-map deny
       redistribute connected route-map deny
       redistribute connected route-map deny
```

## 1.13 CACI-RT-000013 The Cisco ACI multicast rendezvous point (RP) must be configured to filter Protocol Independent Multicast (PIM) Register messages received from the designated router (DR) for any undesirable multicast groups and sources. (Manual)

Level: CAT III

Configure an access list on the rendezvous point (RP) to explicitly deny PIM register
messages originating from specific source-group combinations, effectively blocking the
propagation of those multicast streams across the network; access this configuration
through the APIC's CLI using the "accept-register" command with the desired access list
applied to the RP. Specify group or group and source addresses with the match ip
multicast command.
Perform the following for each interface that uses IP multicast:
1. Create an extended access list with the desired filter criteria.

```text
# ip access-list extended <access-list-name>
        permit ip <source-ip> <multicast-group> <optional: protocol and port>
        ... (add other allowed source-group combinations)
        deny ip any <undesirable-multicast-group>
```

2. Access the PIM configuration mode on the RP.

```text
APIC1 (config-if)# ip pim sparse-mode
```

3. Apply the access list.

```text
# accept-register <access-list-name>
```

## 1.14 CACI-RT-000014 The multicast rendezvous point (RP) Cisco ACI must be configured to filter Protocol Independent Multicast (PIM) Join messages received from the designated router (DR) for any undesirable multicast groups. (Manual)

Level: CAT III

Configure ACLs on the border leaf switches that act as the PIM DRs, specifically
targeting the multicast group addresses to be blocked. This essentially prevents
unwanted multicast traffic from entering the fabric by filtering the Join messages at the
entry point.
1. Create an ACL to deny specific multicast groups.

```text
ip access-list extended PIM_JOIN_FILTER
  deny ip multicast group 224.0.0.1
  deny ip multicast group 224.0.0.2
  permit ip any any
```

2. Apply the ACL to the L3Out interface on the border leaf switch.

```text
interface L3Out_to_External
  ip access-group PIM_JOIN_FILTER in
```

## 1.15 CACI-RT-000015 The Cisco ACI must be configured to log all packets that have been dropped. (Manual)

Level: CAT III

Configure ACLs to log packets that are dropped. Use the APIC GUI to navigate to each
tenant:
1. Go to the contract section and either create a new contract or modify an existing
one where drop logging is to be implemented.
2. Within the contract, create the necessary filter rules based on the desired criteria
(e.g., source/destination IP, port, protocol) and set the "Action" to "Deny" with the
"Directive" set to "Log".
3. Assign the contract to the relevant endpoint groups (EPGs) to enforce the policy
on traffic between them.

## 1.16 CACI-RT-000016 The Cisco ACI must not be configured to have any feature enabled that calls home to the vendor. (Manual)

Level: CAT II

Disable the Call Home feature:
1. Navigate to the "Admin" section in the GUI, then expand All \>\> Communication
Management \>\> Call Home.
2. In the General tab, set the Admin State to "Off".
3. Click "Save".

## 1.17 CACI-RT-000017 The Cisco ACI must be configured to use encryption for routing protocol authentication. (Manual)

Level: CAT II

Configure one or more PSKs used to generate encryption keys for the routing protocol
authentication process:

```text
apic1(config)# template cloudsec default
apic1(config-cloudsec)# sakexpirytime__<duration>__
apic1(config-cloudsec)# pskindex__<psk-index>__
apic1(config-cloudsec)# pskstring__<psk-string>__
```

## 1.18 CACI-RT-000018 The Cisco ACI must be configured to authenticate all routing protocol messages using a NIST-validated FIPS 198-1 message authentication code algorithm. (Manual)

Level: CAT II

Configure authentication for every protocol that affects the routing or forwarding tables
to use key chain (TCP-AO) authentication. Use the following command on all supported
control plane protocols. This typically includes protocols such as BGP and OSPF. The
following are examples.
1. Create a TCP-AO key chain.

```text
apic1(config)# ip tcp ao key chain <KEY_CHAIN_NAME>
apic1(config)# key <KEY-ID>
apic1(config-tcpkey chain-tcpkey)# key-string <KEY>
apic1(config-tcpkey chain-tcpkey)# recv-id <ID>
apic1(config-tcpkey chain-tcpkey)# send-id <ID>
apic1(config-tcpkey chain-tcpkey)# send-lifetime <value in seconds> apic1(config-tcpkey chain-tcpkey)# recv-lifetime <value in seconds> apic1(config-tcpkey chain-tcpkey)# cryptographic-algorithm hmac-sha256
```

2. Configure BGP to use the key chain for authentication.

```text
apic1(config)# router bgp <AS_NUMBER>
apic1(config-router)# neighbor <peer-IP> remote-ao <KEY-CHAIN-NAME>
apic1(config-router)# ao <KEY_CHAIN_NAME>
```

3. Configure OSPF to use the key chain for authentication.

```text
apic1(config)# interface Ethernet1/1
apic1(config-if)# ip address <address or range>
apic1(config-if)# ip ospf authentication key-chain <OSPF_KEY_CHAIN>
```

## 1.19 CACI-RT-000019 The Cisco ACI must be configured to drop all fragmented Internet Control Message Protocol (ICMP) packets destined to itself. (Manual)

Level: CAT II

Ensure this deny rule is placed before any permit rules for ICMP traffic to ensure
fragmented ICMP packets are dropped first.
1. Navigate Tenant \>\> Contract \>\> Filter.
2. Create or edit a filter (e.g., "Drop Fragmented ICMP").
3. Set Match to include:
4. Protocol: ICMP
5. Fragmentation: "Fragmented"
6. Set Action to "Deny".

## 1.20 CACI-RT-000020 The BGP Cisco ACI must be configured to reject outbound route advertisements for any prefixes belonging to the IP core. (Manual)

Level: CAT II

Configure the router with FHS to suppress Router Advertisements on all external IPv6-
enabled interfaces as shown in the example below. View the FHS requirement in the
Layer 2 STIG.

```text
apic1(config-tenant-fhs-secpol)# router-advertisement-guard
```

## 1.21 CACI-RT-000021 The Cisco ACI must be configured to only permit management traffic that ingresses and egresses the OOBM interface. (Manual)

Level: CAT II

Create a dedicated "OOB" contract that explicitly permits necessary management
protocols on the OOB subnet, then apply this contract to the relevant node management
interface.
1. Navigate to the relevant tenant and create a new external network instance
profile for the OOB subnet.

```text
apic1(config)# tenant <tenant_name>
```

2. Create the OOB contract.

```text
apic1(config)# contract MGMT_OOB
apic1(config)# filter ingress
apic1(config)# protocol icmp
apic1(config)# protocol tcp port 22, 80, 443
apic1(config)# protocol udp port 68, 67
apic1(config)# filter egress
apic1(config)# protocol icmp
apic1(config)# protocol tcp port 22, 80, 443
apic1(config)# protocol udp port 68, 67
```

3. Apply the Contract to the OOB Interface.

```text
apic1(config)# interface <leaf_switch_name>/<oob_interface_number>
apic1(config-if)# contract mgmt_oob
```

## 1.22 CACI-RT-000022 The Cisco ACI must be configured to implement message authentication and secure communications for all control plane protocols. (Manual)

Level: CAT II

Configure secure communications and message authentication on all control plane
protocols.
1. Enable Secure Communication:
2. Navigate to Fabric \>\> Fabric Policies \>\> Pod Policies \>\> Policies \>\>
Management.
3. Enable SSH and SSL protocols for APIC management.
4. Configure the ports used for SSH and SSL connections as needed.
5. Configure Message Authentication:
6. Navigate to Fabric \>\> Fabric Policies \>\> Pod Policies \>\> Policies \>\>
Interconnect.
7. Enable IPsec for FI communication to ensure secure communication between the
APIC and the switches.
8. Configure the IPsec parameters, such as the encryption algorithm and
authentication method.
9. Configure OpFlex for Southbound Communication to use TLS:
10. Note: OpFlex is a southbound protocol designed to facilitate communications
between the SDN Controller and the switches and routers.
11. Enable Trust Domain:
12. Navigate to Fabric \>\> Fabric Policies \>\> Pod Policies \>\> Policies \>\> Trust
Domain.
13. Enable the Trust Domain to ensure that only trusted devices can communicate
with the APIC.
14. Configure the Trust Domain parameters, such as the certificate authority and the
trusted devices.
To configure BGP neighbor authentication keys on Cisco ACI border leaf switches,
using a different authentication key for each AS peer, you need to configure the BGP
Peer Connectivity Profile within the L3Out configuration.
1. In the APIC GUI, go to Tenants \>\> All Tenants \>\> your_tenant \>\> Networking \>\>
L3Outs \>\> your_l3out.
2. Expand Logical Node Profiles \>\> node_profile.
3. Select Logical Interface Profiles \>\> interface_profile (where the BGP peering is
configured).
4. Within the Logical Interface Profile, locate or create the BGP Peer Connectivity
Profile associated with the peer you want to authenticate. Edit or create a profile.
5. In the BGP Peer Connectivity Profile settings:
6. Remote Autonomous System Number: Specify the AS number of the peer.
7. Password: Enter the authentication key/password for this specific peer.
8. Confirm Password: Re-enter the same password.
9. Other settings, such as peer controls, address type controls, and route control
profiles, can be adjusted as needed for your BGP peering configuration.
10. Repeat the steps for each peer you need to configure. Create separate BGP
Peer Connectivity profiles for each individual BGP peer, with different passwords
for each. Ensure the peer devices have the matching authentication
key/password configured for successful BGP peering.

## 1.23 CACI-RT-000023 The BGP Cisco ACI must be configured to use a unique key for each autonomous system (AS) it peers with. (Manual)

Level: CAT II

Configure unique keys for each AS peered by a Cisco ACI device using TCP-AO by
creating separate key chains for each AS, ensuring each key chain contains unique
"send-id" and "recv-id" values for the keys within it, and then associating the appropriate
key chain with the BGP neighbor configuration for that specific AS. The following is an
example:
1. Create key chain for AS100.

```text
apic1(config)# ip tcp authentication key chain AS100
apic1(config)#  key 1 send-id 10 recv-id 10
apic1(config)# key 2 send-id 20 recv-id 20
```

2. Create key chain for AS 200.

```text
apic1(config)#ip tcp authentication key chain AS200
apic1(config)# key 1 send-id 30 recv-id 30
apic1(config)# key 2 send-id 40 recv-id 40
```

3. Configure BGP neighbor with AS100 using key chain AS100.

```text
apic1(config)# router bgp 100
apic1(config-router)# neighbor 10.0.0.1 ao AS100
```

4. Configure BGP neighbor with AS 200 using key chain AS200.

```text
apic1(config)# router bgp 200
apic1(config-router)# neighbor 10.0.1.1 ao AS200
```

## 1.24 CACI-RT-000024 The Cisco ACI must be configured to use keys with a duration of 180 days or less for authenticating routing protocol messages. (Manual)

Level: CAT II

For each authenticated routing protocol session, configure each key to have a lifetime of
no more than 180 days. The following is an example.
Add the lifetime duration value to every TCP-AO Key ID configured.

```text
apic1(config)# ip tcp ao key chain <KEY_CHAIN_NAME>
apic1(config)# key <KEY-ID>
apic1(config-tcpkey chain-tcpkey)# send-lifetime <value in seconds> apic1(config-tcpkey chain-tcpkey)# recv-lifetime <value in seconds>
```

## 1.25 CACI-RT-000025 The Multicast Source Discovery Protocol (MSDP) Cisco ACI must be configured to authenticate all received MSDP packets. (Manual)

Level: CAT II

Enable the "Strict Security on APIC OOB Subnet" option within the Management
Access settings on the APIC:
1. On the APIC GUI, navigate to Fabric \>\> Fabric Policies \>\> Policies \>\> Pod \>\>
Management Access to find the relevant settings.
2. Select "Strict Security on APIC OOB Subnet".

## 1.26 CACI-RT-000026 The Cisco ACI must be configured to have gratuitous ARP (GARP) disabled on all external interfaces. (Manual)

Level: CAT II

Disable GARP for each L3OUT Bridge Domain:
1. In the APIC GUI navigation pane, select "Tenant" and complete the following for
each tenant listed.
2. Expand "Networking", right-click, "Create Bridge Domain" to open the dialog box,
and fill out the form.
o In the Layer 3 Configurations tab, GARP based detection must not be
enabled.
3. Click "NEXT".
4. Complete the Bridge Domain configuration.
5. Click "Finish".

## 1.27 CACI-RT-000028 The BGP Cisco ACI must be configured to use the maximum prefixes feature to protect against route table flooding and prefix de-aggregation attacks. (Manual)

Level: CAT II

Configure the router to use the maximum prefixes feature to protect against route table
flooding and prefix de-aggregation attacks as shown in the example below:
For each BGP peer, use the command neighbor \<peer-ip\> maximum-prefix
\<number of prefixes\> within the BGP configuration section, where \<peer-ip\> is the
IP address of the BGP peer and \<number of prefixes\> is the desired maximum
prefix limit to be set; the default maximum prefix limit is typically 20,000 prefixes.

## 1.28 CACI-RT-000029 The BGP Cisco ACI must be configured to limit the prefix size on any inbound route advertisement to /24 or the least significant prefixes issued to the customer. (Manual)

Level: CAT III

Configure the router to limit the prefix size on any route advertisement to /24 or the least
significant prefixes issued to the customer.
Create a "match rule" within a "route profile" by specifying a prefix list, which is then
applied to the desired L3Out (external routed network) to filter BGP routes based on the
prefixes defined in the list.
The route profile is applied to a specific L3Out (external routed network) to control which
prefixes are advertised or accepted from external networks.
1. Configure a prefix list to reject any prefix that is longer than /24.

```text
tenant <tenant_name> prefix-list ALLOW_SUBNET
     ip prefix 10.0.0.0/24 permit
```

2. Create a route profile named "filter_profile".

```text
tenant <tenant_name> route-profile FILTER_PROFILE
  match-rule filter_rule
       match prefix allow_subnet
```

3. Apply the route profile to an L3Out.

```text
tenant <tenant_name> l3extInstP <l3extInstP_name> route-profile FILTER_PROFILE
```

## 1.29 CACI-RT-000027 The Cisco ACI must be configured to have Internet Control Message Protocol (ICMP) mask replies disabled on all external interfaces. (Manual)

Level: CAT II

Disable ip mask-reply on all external interfaces as shown below:

```text
apic1(config)# interface Ethernet0/1
apic(config-if)# no ip icmp mask-reply
```

## 1.30 CACI-RT-000030 The Cisco ACI multicast rendezvous point (RP) must be configured to limit the multicast forwarding cache so that its resources are not saturated by managing an overwhelming number of Protocol Independent Multicast (PIM) and Multicast Source Discovery Protocol (MSDP) source-active entries. (Manual)

Level: CAT III

Configure the switch to filter PIM register messages, rate limiting the number of PIM
register messages, and accept MSDP packets only from known MSDP peers. Use the
command "ip pim register-rate-limit ", where specifies the desired maximum number of
register messages per second allowed to be sent.
Navigate to the global configuration mode.

```text
[switch#] configure terminal
[switch(config)#] ip pim register-rate-limit 10
```

## 1.31 CACI-RT-000031 The multicast rendezvous point (RP) must be configured to rate limit the number of Protocol Independent Multicast (PIM) Register messages. (Manual)

Level: CAT II

Configure the RP to rate limit the number of multicast register messages:

```text
apic(config)# tenant <tenant-name>
apic(config)#  vrf <vrf-name>
 apic(config)# ip pim register rate limit 10
```

## 1.32 CACI-RT-000032 The Cisco ACI must be configured to limit the mroute states created by Internet Group Management Protocol (IGMP) and Multicast Listener Discovery (MLD) reports on a Cisco APIC Bridge Domain (BD) or interface. (Manual)

Level: CAT II

Configure a global or interface basis to limit the number of mroute states resulting from
IGMP or MLD membership reports.
Navigate to the specific BD or interface settings within the APIC configuration. Use the
CLI command "ip igmp limit " in global configuration mode, which sets a global limit on
the number of mroute states allowed across the entire fabric. This limit cannot be
configured on a per interface basis in ACI. To limit the number of mroute states created
on a BD or interface by MLD reports on a Cisco APIC, configure the "Maximum
Multicast Entries" parameter within the BD or interface settings.

```text
apic# configure terminal
apic(config)# ip igmp limit 100
```

or

```text
apic(config)#int g0/0
apic(config-if)#ip igmp limit 2
```

On the relevant BD or interface, limit the number of multicast routes (mroute states)
generated by IGMP or MLD reports. Navigate to the specific BD and interface where the
mroute limit is to be set.

```text
apic(config)# tenant <tenant_name>
apic(config-tenant)#  bridge-domain <BD_name>
apic(config-bd)# interface <interface_name>
apic(config-if)# ip mroute limit <maximum_mroute_count>
```

Note: Monitor multicast traffic on the network and adjust the "ip mroute limit" value as
needed to balance performance and resource usage.

## 1.33 CACI-RT-000033 The Cisco ACI multicast shortest-path tree (SPT) threshold must be set to the default. (Manual)

Level: CAT II

Remove the "ip pim spt-threshold" from the configuration.

```text
apic(config)# no ip pim spt-threshold <value>
```

## 1.34 CACI-RT-000034 Cisco ACI must be configured to enable the Generalized TTL Security Mechanism (GTSM) for BGP sessions. (Manual)

Level: CAT III

Configure TTL security on all external BGP neighbors as shown in the example below:
1. Access the BGP Peer Connectivity Profile.

```text
policy BGP_Peer_Profile
```

2. Disable Multihop for external neighbor.

```text
no neighbor 10.1.1.1 ebgp-multihop
```

3. Enable TTL security on the neighbor.

```text
neighbor 10.1.1.1 ttl-security
```

## 1.35 CACI-RT-000035 The Cisco ACI multicast must be configured to filter the Internet Group Management Protocol (IGMP) and Multicast Listener Discovery (MLD) Report messages to allow hosts to join only multicast groups that have been approved by the organization. (Manual)

Level: CAT III

Configure "IGMP Snooping" and create access groups that define which multicast
groups are permitted on specific ports. For filtering IPv6 multicast traffic (MLD), use
similar commands with the "mld" keyword instead of "igmp".
1. Navigate to the relevant bridge domain, interface or VLAN and enable IGMP
snooping using the command.

```text
apic(config)# interface <interface_name>
apic (config-if)# ip igmp snooping
```

or

```text
apic(config)#   bd  BD-1
apic(config-bd-1)# ip igmp snooping
```

2. Define a new access group with a name and specify the permitted multicast
groups.

```text
apic(config)# ip igmp snooping vlan <vlan_id> access-group <access_group_name>
apic(config)# access-group <access_group_name>
apic(config)# permit ip multicast <multicast_group_address>
```

3. Navigate to the specific port configuration where the filter is to be applied.

```text
apic(config)# ip igmp snooping access-group <group-name> to associate the created access group with the port.
apic(config)# interface Ethernet1/1
apic(config-if)# ip igmp snooping access-group allowed-groups
```

## 1.36 CACI-RT-000036 The Cisco ACI multicast must be configured to filter the Internet Group Management Protocol (IGMP) and Multicast Listener Discovery (MLD) Report messages to allow hosts to join a multicast group only from sources that have been approved by the organization. (Manual)

Level: CAT II

Configure an IGMP snooping policy with source-based filtering, defining which IP
addresses are permitted to send multicast traffic to a specific group within a VLAN.
1. Navigate to the relevant interface or bridge domain.

```text
[apic#] switch <bridge-name>
[apic(switch-BD-1)#] ip igmp snooping
```

2. Within the IGMP Snooping Policy, specify allowed source IP addresses.

```text
[apic(switch-BD-1)#] ip igmp snooping policy<policy-name>
[apic(switch-<bridge-domain-name>)#]  ip igmp snooping policy <policy-name> source-filter  <source-ip-address1>  <source-ip-address2>
```

3. Assign the created policy to the relevant interface or VLAN.

```text
[apic(switch-BD-1)#] interface <interface-name>
[apic(switch-BD-1)#] ip igmp snooping policy <policy-name>
```

## 1.37 CACI-RT-000037 Cisco ACI Multicast Source Discovery Protocol (MSDP) must be configured to only accept MSDP packets from known MSDP peers. (Manual)

Level: CAT II

Configure the receive path or interface ACLs to only accept MSDP packets from known
MSDP peers. Ensure the IP addresses of all intended MSDP peers have been properly
identified and configured before creating the ACL. Regularly review and update ACLs to
reflect changes in the network topology and security requirements.
1. Create an ACL allowing only permitted IP addresses.

```text
apic(config)# ip access-list extended <ACL_filter_name>
apic(config)# permit ip <allowed IP address or range>  any
apic(config)# permit ip <allowed IP address or range> any
```

2. Apply the ACL as the receive path filter on interface.

```text
interface <interface name>
ip msdp incoming filter <ACL filter name>
```

## 1.38 CACI-RT-000038 The Cisco ACI must be configured to use its loopback address as the source address for internal Border Gateway Protocol (iBGP) peering sessions. (Manual)

Level: CAT III

Configure the BGP configuration for the relevant L3Out to use the switch's loopback
address as the source address for all iBGP peering. This configures the switch to use
the loopback interface as the source IP for all BGP updates sent to the specified peer.

```text
tenant <tenant-name>
  networking
    l3out <l3out-name>
      protocol BGP
        neighbor <peer-ip> update-source Loopback0
```

## 1.39 CACI-RT-000039 The Multicast Source Discovery Protocol (MSDP) Cisco ACI must be configured to use its loopback address as the source address when originating MSDP traffic. (Manual)

Level: CAT III

Configure the router to use its loopback address is used as the source address when
sending MSDP packets.
1. Navigate to Fabric \>\> Fabric Policies \>\> Policies \>\> Pod \>\> Management
Access to find the relevant settings.
2. Specify the loopback interface IP address as the source address.

## 1.40 CACI-RT-000040 The Cisco ACI must be configured to advertise a hop limit of at least 32 in Cisco ACI Advertisement messages for IPv6 stateless auto-configuration deployments. (Manual)

Level: CAT III

Configure the switch to advertise a hop limit of at least 32 in router advertisement
messages as shown in the example.
Depending on the ACI configuration, it may be necessary to specify the appropriate
context (like a specific VLAN or L3Out) before issuing the command.

```text
apic1(config)#  interface  Ethernet 1/1
apic1(config-if)#  ipv6 router advertisement hop-limit 32
```

Note: When configuring using a VPC interface, the ND RA prefix must be enabled for
both side A and side B as both are members in the VPC configuration. Enable the ND
RA prefix:
1. In the Work Pane, in the Logical Interface Profile screen, click the SVI tab.
2. Under Properties, click the check boxes to enable the ND RA Prefix for both Side
A and Side B. Choose the identical ND RA Prefix Policy for Side A and Side B.

## 1.41 CACI-RT-000041 The Cisco ACI must not be configured to use IPv6 site local unicast addresses. (Manual)

Level: CAT II

Delete unauthorized addresses. Configure the IPv6 addresses on the ACI fabric's leaf
switches and virtual network segments (bridge domains) within the desired tenant to
use site local unicast addresses.

```text
ipv6 unicast-routing
interface gigabitethernet 0/0/0
  ipv6 address 2001:DB8:c18:1::/64 eui-64
```

## 1.42 CACI-RT-000042 The Cisco ACI must implement physically or logically separate subnetworks to isolate organization-defined critical system components and functions. (Manual)

Level: CAT II

Configure logical separation using EPGs, bridge domains, and/or tenants. The following
is an example of an EPG.
1. Configure a VLAN domain.
Example:

```text
apic1(config)# vlan-domain dom1
apic1(config-vlan)# vlan 10-100
```

2. Create a tenant.
Example:

```text
apic1# configure
apic1(config)# tenant t1
```

3. Create a private network/VRF.
Example:

```text
apic1(config-tenant)# vrf context ctx1
apic1(config-tenant-vrf)# exit
```

4. Create a bridge domain.
Example:

```text
apic1(config-tenant)# bridge-domain bd1
apic1(config-tenant-bd)# vrf member ctx1
apic1(config-tenant-bd)# exit
```

5. Create an application profile and an application EPG.
Example:

```text
apic1(config-tenant)# application AP1
apic1(config-tenant-app)# epg EPG1
apic1(config-tenant-app-epg)# bridge-domain member bd1
apic1(config-tenant-app-epg)# exit
apic1(config-tenant-app)# exit
apic1(config-tenant)# exit
```

6. Associate the EPG with a specific port.
Example:

```text
apic1(config)# leaf 1017
apic1(config-leaf)# interface ethernet 1/13
apic1(config-leaf-if)# vlan-domain member dom1
apic1(config-leaf-if)# switchport trunk allowed vlan 20 tenant t1 application AP1 epg EPG1
```

## 1.43 CACI-RT-000043 The Cisco ACI must establish organization-defined alternate communication paths for system operations organizational command and control. (Manual)

Level: CAT II

Configure logical separation using EPGs, bridge domains, and/or tenants in accordance
with the SSP. The following is an example of an EPG:
1. Configure a VLAN domain.
Example:

```text
apic1(config)# vlan-domain dom1
apic1(config-vlan)# vlan 10-100
```

2. Create a tenant.
Example:

```text
apic1# configure
apic1(config)# tenant t1
```

3. Create a private network/VRF.
Example:

```text
apic1(config-tenant)# vrf context ctx1
apic1(config-tenant-vrf)# exit
```

4. Create a bridge domain.
Example:

```text
apic1(config-tenant)# bridge-domain bd1
apic1(config-tenant-bd)# vrf member ctx1
apic1(config-tenant-bd)# exit
```

5. Create an application profile and an application EPG.
Example:

```text
apic1(config-tenant)# application AP1
apic1(config-tenant-app)# epg EPG1
apic1(config-tenant-app-epg)# bridge-domain member bd1
apic1(config-tenant-app-epg)# exit
apic1(config-tenant-app)# exit
apic1(config-tenant)# exit
```

6. Associate the EPG with a specific port.
Example:

```text
apic1(config)# leaf 1017
apic1(config-leaf)# interface ethernet 1/13
apic1(config-leaf-if)# vlan-domain member dom1
apic1(config-leaf-if)# switchport trunk allowed vlan 20 tenant t1 application AP1 epg EPG1
```

## 1.44 CACI-RT-000044 The Cisco ACI must be configured to protect against or limit the effects of denial-of-service (DoS) attacks by employing control plane protection. (Manual)

Level: CAT II

Protect against known types of DoS attacks on the route processor. Implementing a
CoPP policy, as shown in the example below, is a best practice method:
1. Configure the ACL's specific traffic types.

```text
Apic1(config)#ip access-list extended CoPP_CRITICAL
Apic1(config-ext-nacl)#remark our control plane adjacencies are critical
Apic1(config-ext-nacl)#permit ospf host x.x.x.x any
Apic1(config-ext-nacl)#permit ospf host x.x.x.x any
Apic1(config-ext-nacl)#permit pim host x.x.x.x any
Apic1(config-ext-nacl)#permit pim host x.x.x.x any
Apic1(config-ext-nacl)#permit igmp any 224.0.0.0 15.255.255.255
Apic1(config-ext-nacl)#permit tcp host x.x.x.x eq bgp host x.x.x.x
Apic1(config-ext-nacl)#deny ip any any
Apic1(config-ext-nacl)#exit
Apic1(config)#ip access-list extended CoPP_IMPORTANT
Apic1(config-ext-nacl)#permit tcp host x.x.x.x eq tacacs any
Apic1(config-ext-nacl)#permit tcp x.x.x.x 0.0.0.255 any eq 22
Apic1(config-ext-nacl)#permit udp host x.x.x.x any eq snmp
Apic1(config-ext-nacl)#permit udp host x.x.x.x eq ntp any
Apic1(config-ext-nacl)#deny ip any any
Apic1(config-ext-nacl)#exit
Apic1(config)#ip access-list extended CoPP_NORMAL
Apic1(config-ext-nacl)#remark we will want to rate limit ICMP traffic
Apic1(config-ext-nacl)#deny icmp any host x.x.x.x fragments
Apic1(config-ext-nacl)#permit icmp any any echo
Apic1(config-ext-nacl)#permit icmp any any echo-reply
Apic1(config-ext-nacl)#permit icmp any any time-exceeded
Apic1(config-ext-nacl)#permit icmp any any unreachable
Apic1(config-ext-nacl)#deny ip any any
Apic1(config-ext-nacl)#exit
Apic1(config)#ip access-list extended CoPP_UNDESIRABLE
Apic1(config-ext-nacl)#remark management plane traffic that should not be received
Apic1(config-ext-nacl)#permit udp any any eq ntp
Apic1(config-ext-nacl)#permit udp any any eq snmp
Apic1(config-ext-nacl)#permit tcp any any eq 22
Apic1(config-ext-nacl)#permit tcp any any eq 23
Apic1(config-ext-nacl)#remark control plane traffic not configured on router
Apic1(config-ext-nacl)#permit eigrp any any
Apic1(config-ext-nacl)#permit udp any any eq rip
Apic1(config-ext-nacl)#deny ip any any
Apic1(config-ext-nacl)#exit
Apic1(config)#ip access-list extended CoPP_DEFAULT
Apic1(config-ext-nacl)#permit ip any any
Apic1(config-ext-nacl)#exit
```

2. Configure class maps referencing each of the ACLs.

```text
Apic1(config)#class-map match-all CoPP_CRITICAL
Apic1(config-cmap)#match access-group name CoPP_CRITICAL
Apic1(config-cmap)#class-map match-any CoPP_IMPORTANT
Apic1(config-cmap)#match access-group name CoPP_IMPORTANT
Apic1(config-cmap)#match protocol arp
Apic1(config-cmap)#class-map match-all CoPP_NORMAL
Apic1(config-cmap)#match access-group name CoPP_NORMAL
Apic1(config-cmap)#class-map match-any CoPP_UNDESIRABLE
Apic1(config-cmap)#match access-group name CoPP_UNDESIRABLE
Apic1(config-cmap)#class-map match-all CoPP_DEFAULT
Apic1(config-cmap)#match access-group name CoPP_DEFAULT
Apic1(config-cmap)#exit
```

3. Configure a policy map referencing the configured class maps and apply
appropriate bandwidth allowance and policing attributes.

```text
Apic1(config)#policy-map CONTROL_PLANE_POLICY
Apic1(config-pmap)#class CoPP_CRITICAL
Apic1(config-pmap-c)#police 512000 8000 conform-action transmit exceed-action transmit
Apic1(config-pmap-c-police)#class CoPP_IMPORTANT
Apic1(config-pmap-c)#police 256000 4000 conform-action transmit exceed-action drop
Apic1(config-pmap-c-police)#class CoPP_NORMAL
Apic1(config-pmap-c)#police 128000 2000 conform-action transmit exceed-action drop
Apic1(config-pmap-c-police)#class CoPP_UNDESIRABLE
Apic1(config-pmap-c)#police 8000 1000 conform-action drop exceed-action drop
Apic1(config-pmap-c-police)#class CoPP_DEFAULT
Apic1(config-pmap-c)#police 64000 1000 conform-action transmit exceed-action drop
Apic1(config-pmap-c-police)#exit
apic(config-pmap-c)#exit
apic(config-pmap)#exit
```

4. Apply the policy map applying the configuration to an interface on the leaf.

```text
apic(config)# leaf 101
        (config-leaf)# int eth 1/10
        (config-leaf-if)# service-policy type CONTROL-PLANE-POLICY
```

## 1.45 CACI-RT-000045 The MPLS Cisco ACI with Resource Reservation Protocol Traffic Engineering (RSVP-TE) enabled must be configured with message pacing or refresh reduction to adjust the maximum number of RSVP messages to an output queue based on the link speed and input queue size of adjacent core Cisco ACIs. (Manual)

Level: CAT III

Configure rate limit RSVP messages per interface, as shown in the example below:
Syntax: ip rsvp bandwidth \<bandwidth_value in kbps\>

```text
apic(config)# ip rsvp bandwidth 1000000
```
