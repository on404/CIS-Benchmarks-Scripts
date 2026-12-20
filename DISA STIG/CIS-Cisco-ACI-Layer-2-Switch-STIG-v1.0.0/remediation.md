# Remediation steps - CIS Cisco ACI Layer 2 Switch STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 CACI-L2-000001 The Cisco ACI layer 2 switch must uniquely identify all network-connected endpoint devices before establishing any connection. (Manual)

Level: CAT I

Enable 802.1X authentication on host-facing access ports in Cisco APIC and
accommodate devices lacking 802.1X support, configure MAB (MAC Authentication
Bypass). The following is an example.
Enable 802.1x on Port Profiles:
1. Navigate to Fabric \>\> Port Profiles.
2. Select the port profile that is used for host-facing access ports.
3. Within the port profile configuration, locate the 802.1x settings and enable it.
4. Specify the 802.1x authentication parameters are set.
5. Enable MAB and specify the MAC address range and relevant settings.
6. For Host Mode, select Single Host.
7. The MAC Auth should be EAP_FALLBACK_MAB.
8. In the Failed-auth VLAN field, select the VLAN to deploy to if authentication
failed.
9. In the Failed-auth EPG field, choose the tenant, application profile, or EPG to
deploy to if authentication failed.
10. Go to the Endpoints section.
11. Choose the leaf nodes that host the host-facing ports.
12. Apply the configured port profile to the host-facing ports.

## 1.2 CACI-L2-000002 The Cisco ACI layer 2 switches should authenticate all VLAN Trunk Protocol (VTP) messages with a hash function using the most secured cryptographic algorithm available. (Manual)

Level: CAT II

Configure VLANs for VTP authentication by configuring the VLAN pool within the APIC
and then associate it with the appropriate Endpoint Groups (EPGs). All switches in the
VTP domain must have the same VTP domain name. All switches in the domain must
have the same VTP password.
1. Navigate to Fabric \>\> Fabric Policies \>\> Policies \>\> Pod \>\> VLAN.
2. Specify the VTP domain name.
3. Set the VTP password.
4. Click "Apply" to save the changes.

## 1.3 CACI-L2-000004 The Cisco ACI layer 2 switch must authenticate all network-connected endpoint devices before establishing any connection. (Manual)

Level: CAT II

Configure 802.1 x authentications on all host-facing access switch ports. To
authenticate those devices that do not support 802.1x, MAB must be configured. When
configuring the interface for a leaf switch, the port security policy can be chosen from
the list of available port security policies.
Create an 802.1X Port Authentication Policy:
1. On the menu bar, click Fabric \>\> External Access Policies \>\> Policies \>\>
Interface \>\> 802.1X Port Authentication.
2. Right-click "802.1X Port Authentication" to open Create 802.1X Port
Authentication Policy and fill out the form.
o In the Host Mode field, select "Single Host—For allowing only one host per
port".
o In the MAC Auth field, select "EAP_FALLBACK_MAB".
o Click "Submit".
Configure 802.1X Node Authentication.
Associate the 802.1X Port Authentication Policy to a Fabric Access Group:
1. On the menu bar, click Fabric \>\> External Access Policies \>\> Policies \>\> Switch
\>\> 802.1X Node Authentication.
o Right-click "802.1X Node Authentication" to open Create 802.1X Node
Authentication Policy.
o In the Failed-auth EPG field, select the tenant, application profile, and
EPG to deploy to in the case of failed authentication.
o In the Failed-auth VLAN, select the VLAN to deploy to in the case of failed
authentication.
2. To associate the 802.1X Node Authentication Policy to a Leaf Switch Policy
Group, navigate to Fabric \>\> External Access Policies \>\> Switches \>\> Leaf
Switches \>\> Policy Groups.
o Right-click "Policy Groups" to open Create Access Switch Policy Group.
o In the 802.1X Node Authentication Policy field, select the previously
created policy.
o Click "Submit".
3. To associate the 802.1X Node Authentication Policy to a Leaf Interface Profile,
navigate to Fabric \>\> External Access Policies \>\> Interfaces \>\> Leaf Interfaces
\>\> Profiles.
o Right-click "Profiles" to open Create Leaf Interface Profile.
o Expand the Interface Selectors table to open the Create Access Port
Selector dialog box and fill out the form.
o In the Interface Policy Group field, select the previously created policy and
click "OK".
o Click "Submit".

## 1.4 CACI-L2-000005 The Cisco ACI layer 2 switch must have Unknown Unicast Flood Blocking (UUFB) set to "Hardware Proxy". (Manual)

Level: CAT II

Configure each Bridge Domain to handle unknown unicast flood blocking.
1. Navigate to Tenant \>\> Networking \>\> Bridge Domains \>\> Policy \>\> General.
2. Expand Networking and right-click "Create Bridge Domain" to open the dialog
box and fill out the form.
o In the L2 Unknown Unicast box, select "Hardware Proxy".
3. Click "NEXT".
4. Complete the Bridge Domain configuration and click "Finish".

## 1.5 CACI-L2-000009 The Cisco ACI layer 2 switch must enable port security. (Manual)

Level: CAT II

Create a port security policy. The port security policy can be created new or chosen
from the list of available port security policies.
1. In the GUI menu bar, click Fabric \>\> Access Policies.
2. In the Navigation pane, expand Policies \>\> Interface \>\> Port Security.
3. Right-click "Port Security" and click "Create Port Security Policy".
4. In the Create Port Security Policy dialog box:
o In the Port Security Timeout field, enter "600" before reenabling MAC
learning on an interface.
o In the Maximum Endpoints field, enter "1" for the maximum number of
endpoints that can be learned on an interface.
o In the Violation Action field, select "Protect".
5. Click "Submit".
Configure each host-facing interface for the leaf switches:
1. In the Navigation pane, click Fabric \>\> Inventory \>\> Topology, and navigate to
the desired leaf switch.
2. Choose the appropriate port to configure the interface.
3. From the port security policy drop-down list, choose the desired port security
policy to associate.

## 1.6 CACI-L2-000010 The Cisco ACI layer 2 switch must have Storm Control configured on all host-facing switch ports. (Manual)

Level: CAT III

Configure one or more storm control policies for all host-facing interfaces and external
interfaces and apply the policy to an ESG.
1. Navigate to Fabric \>\> Access Policies \>\> Policies \>\> Interface \>\> Storm Control.
2. Click "Add" to create a new policy and define the following parameters:
o Give the policy a descriptive name.
o Choose "Broadcast" as the type of traffic to control and other types as
needed (e.g., Multicast, Unknown Unicast).
o Set the threshold for the traffic type. (Refer to note below.)
o Specify "log" as the action to take when the threshold is exceeded (e.g.,
drop, log).
o Enable monitoring to track storm control events.
Apply the Storm Control Policy to an EPG:
1. Navigate to the Application Profile containing the EPGs to be protected.
2. Select the EPG and navigate to the "Policies" tab.
3. Under "Interface", select the newly created "Storm Control" policy.
4. Click "Apply".
Note: The acceptable range is 10000000-1000000000 for a gigabit Ethernet interface,
and 100000000-10000000000 for a ten gigabit interface. Storm control is not supported
on most FastEthernet interfaces.

## 1.7 CACI-L2-000011 The Cisco ACI layer 2 switch must have Internet Group Management Protocol (IGMP) or Multicast Listener Discovery (MLD) snooping configured on all VLANs. (Manual)

Level: CAT III

Configure IGMP or MLD snooping for IPv4 and IPv6 multicast traffic respectively
globally.
Example:

```text
apic1(config-tenant)# template ip igmp snooping policy <policy name>
```

## 1.8 CACI-L2-000014 The Cisco ACI layer 2 switch must have all disabled switch ports assigned to an unused VLAN. (Manual)

Level: CAT II

Identify ports that are unused. Assign all switch ports not in use to an inactive VLAN.
Create an Unused VLAN.
1. In the ACI GUI, Navigate to Fabric \>\> Inventory \>\> Pod number.
2. Click on the "Topology" tab to view the fabric topology.
3. Double-click the leaf switch or spine switch to view port-level connectivity.
4. Navigate to the VLAN section and create a new VLAN profile but do not assign
any applications or endpoints.
Assign Ports to the Unused VLAN.
1. Navigate to Fabric \>\> Inventory \>\> Pod number, then navigate to the desired
switch.
2. Select the specific port you want to disable (or not use) and assign to the unused
VLAN.
3. Navigate to the port profile and select the unused VLAN.
4. Disable the port as needed.

## 1.9 CACI-L2-000015 The Cisco ACI layer 2 switch must have all user-facing or untrusted ports configured as access switch ports. (Manual)

Level: CAT II

Disable trunking on all user-facing or untrusted switch ports. To disable trunking on all
user-facing or untrusted switch ports on a Cisco APIC, use the command "switchport
mode access" on each relevant interface within the APIC configuration, effectively
setting each port to "access mode", which only allows traffic for a single VLAN,
preventing trunking functionality. Identify which physical ports on the APIC are
considered "user-facing" or "untrusted" as those will need to be configured as access
ports.

```text
[apic1] configure terminal
[apic1(config)#] interface <interface name>
[apic1(config-if)#] switchport mode access
[apic1(config-if)#] switchport access vlan <vlan-id>
```

or
To prevent any accidental trunking negotiation, use the "switchport nonegotiate"
command on the interface.

## 1.10 CACI-L2-000016 The Cisco ACI layer 2 switch, for all 802.1q trunk links, must have the native VLAN assigned to an ID other than the default VLAN. (Manual)

Level: CAT II

To ensure the integrity of the trunk link and prevent unauthorized access, the ID of the
native VLAN of the trunk port must be changed from the default VLAN (i.e., VLAN 1) to
its own unique VLAN ID.

```text
[apic1] configure terminal
[apic1(config)#] interface <interface name>
[apic1(config-if)#] vlan dot1q tag native
```

or

```text
[apic1] configure terminal
[apic1(config)#] interface {interface name}
[apic1(config-if)#] switchport trunk native vlan <vlan-id>
```

Note: An alternative to configuring a dedicated native VLAN is to ensure all native
VLAN traffic is tagged. This will mitigate the risk of VLAN hopping because there will
always be an outer tag for native traffic as it traverses an 802.1q trunk link.
Note: The native VLAN ID must be the same on both ends of the trunk link; otherwise,
traffic could accidentally leak between broadcast domains.

## 1.11 CACI-L2-000017 The Cisco ACI layer 2 switch must employ a first-hop-security (FHS) policy to protect against denial-of-service (DoS) attacks. (Manual)

Level: CAT II

Configure the FHS policy.
Note: This is an example. The exact configuration may vary with the site's architecture.
Example:

```text
apic1(config)# tenant <tenant name>
apic1(config-tenant)# first-hop-security
apic1(config-tenant-fhs)# security-policy secpol1
apic1(config-tenant-fhs-secpol)#
apic1(config-tenant-fhs-secpol)# ip-inspection-admin-status enabled-both
apic1(config-tenant-fhs-secpol)# source-guard-admin-status enabled-both
apic1(config-tenant-fhs-secpol)# router-advertisement-guard-admin-status enabled
apic1(config-tenant-fhs-secpol)# router-advertisement-guard
apic1(config-tenant-fhs-raguard)#
apic1(config-tenant-fhs-raguard)# managed-config-check
apic1(config-tenant-fhs-raguard)# managed-config-flag
apic1(config-tenant-fhs-raguard)# other-config-check
apic1(config-tenant-fhs-raguard)# other-config-flag
apic1(config-tenant-fhs-raguard)# maximum-router-preference low
apic1(config-tenant-fhs-raguard)# minimum-hop-limit 10
apic1(config-tenant-fhs-raguard)# maximum-hop-limit 100
apic1(config-tenant-fhs-raguard)# exit
apic1(config-tenant-fhs-secpol1)# exit
apic1(config-tenant-fhs)# trust-control tcpol1
apic1(config-tenant-fhs-trustctrl)# arp
apic1(config-tenant-fhs-trustctrl)# dhcpv4-server
apic1(config-tenant-fhs-trustctrl)# dhcpv6-server
apic1(config-tenant-fhs-trustctrl)# ipv6-router
apic1(config-tenant-fhs-trustctrl)#  router-advertisement
apic1(config-tenant-fhs-trustctrl)# neighbor-discovery
apic1(config-tenant-fhs-trustctrl)# exit
apic1(config-tenant-fhs)# exit
apic1(config-tenant)# bridge-domain bd1
apic1(config-tenant-bd)# first-hop-security security-policy pol1
apic1(config-tenant-bd)# exit
apic1(config-tenant)# application ap1
apic1(config-tenant-app)# epg epg1
apic1(config-tenant-app-epg)# first-hop-security trust-control tcpol1
```

## 1.12 CACI-L2-000018 The Cisco ACI layer 2 switch must implement physically or logically separate subnetworks to isolate organization-defined critical system components and functions. (Manual)

Level: CAT II

Configure one or more Cisco ACI contracts and/or segmentation capabilities to provide
segmentation within the data center for east-west traffic and north-south traffic flows,
combined in this former case with other security devices or solutions to implement a
defense-in-depth strategy. The following is an example of deploying an EPG through an
interface policy group to multiple interfaces in order to provide separation and isolation
of traffic.
Before beginning, ensure the following:
• The target application EPG is created.
• The VLAN pools have been created containing the range of VLANs to use for
EPG deployment on the AEP.
• The physical domain has been created and linked to the VLAN Pool and AEP.
• The target attached entity profile is created and associated with the ports on
which the application EPG will be deployed.
1. Associate the target EPG with the interface policy group. The sample command
sequence specifies an interface policy group pg3 associated with VLAN domain,
domain1, and with VLAN 1261. The application EPG, epg47 is deployed to all
interfaces associated with this policy group.

```text
apic1# configure terminal
apic1(config)# template policy-group pg3
```

Deploying an EPG through an Interface Policy Group to Multiple Interfaces

```text
apic1(config-pol-grp-if)# vlan-domain member domain1
apic1(config-pol-grp-if)# switchport trunk allowed vlan 1261 tenant tn10 application pod1-AP
      epg epg47
```

2. Check the target ports to ensure deployment of the policies of the interface policy
group associated with application EPG. The output of the sample "show
command" sequence indicates that policy group pg3 is deployed on Ethernet port
1/20 on leaf switch 1017.

```text
apic1# show run leaf 1017 int eth 1/20
# Command: show running-config leaf 1017 int eth 1/20
# Time: Mon Jun 27 22:12:10 2016
  leaf 1017
    interface ethernet 1/20
      policy-group pg3
      exit
    exit
ifav28-ifc1#
```

## 1.13 CACI-L2-000019 The Cisco ACI layer 2 switch must establish organization-defined alternate communication paths for system operations organizational command and control. (Manual)

Level: CAT II

Configure a multi-pod ACI architecture with separate APIC clusters with redundancy
across pods using external IP-routed networks (Interpod Network) to connect them,
allowing management access even if one pod experiences a failure.
Deploy at least two separate APIC clusters (pods).

```text
apic1# conf t
apic1(config)# pod <pod_name>
apic1(config)# ip address <management_ip> <subnet_mask>
apic1(config)# ip route <destination_network> <next_hop_ip>
```
