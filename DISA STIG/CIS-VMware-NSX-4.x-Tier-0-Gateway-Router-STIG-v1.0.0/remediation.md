# Remediation steps - CIS VMware NSX 4.x Tier-0 Gateway Router STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 NT0R-4X-000013 The NSX Tier-0 Gateway router must be configured to disable Protocol Independent Multicast (PIM) on all interfaces that are not required to support multicast routing. (Manual)

Level: CAT I

Disable multicast PIM routing on interfaces that are not required to support multicast by
doing the following:
From the NSX Manager web interface, go to Networking \>\> Connectivity \>\> Tier-0
Gateways and expand the target Tier-0 gateway.
Expand "Interfaces and GRE Tunnels", click on the number of interfaces present to
open the interfaces dialog, and then select "Edit" on the target interface.
Expand "Multicast", change PIM to "disabled", and then click "Save".

## 1.2 NT0R-4X-000016 The NSX Tier-0 Gateway router must be configured to have all inactive interfaces removed. (Manual)

Level: CAT I

Remove unused interfaces by doing the following:
From the NSX Manager web interface, go to Networking \>\> Connectivity \>\> Tier-0
Gateways and expand the target Tier-0 gateway.
Expand "Interfaces and GRE Tunnels", then click on the number of interfaces present to
open the interfaces dialog.
Select "Delete" on the unneeded interface, and then click "Delete" again to confirm.

## 1.3 NT0R-4X-000027 The NSX Tier-0 Gateway router must be configured to have the Dynamic Host Configuration Protocol (DHCP) service disabled if not in use. (Manual)

Level: CAT III

From the NSX Manager web interface, go to Networking \>\> Connectivity \>\> Tier-0
Gateways and edit the target Tier-0 gateway.
Click "Set DHCP Configuration", select "No Dynamic IP Address Allocation", and then
click "Save". Close "Editing".

## 1.4 NT0R-4X-000029 The NSX Tier-0 Gateway router must be configured to use encryption for Open Shortest Path First (OSPF) routing protocol authentication. (Manual)

Level: CAT I

To set authentication for OSPF area definitions, do the following:
From the NSX Manager web interface, go to Networking \>\> Connectivity \>\> Tier-0
Gateways, and expand the target Tier-0 gateway.
Expand "OSPF", click the number next to "Area Definition". Select "Edit" on the target
OSPF Area Definition.
Change the Authentication drop-down to MD5, enter a Key ID and Password, and then
click "Save".
Note: The MD5 password can have a maximum of 16 characters.

## 1.5 NT0R-4X-000051 The NSX Tier-0 Gateway router must be configured to restrict it from accepting outbound IP packets that contain an illegitimate address in the source address field by enabling Unicast Reverse Path Forwarding (uRPF). (Manual)

Level: CAT I

Enable strict URPF mode on interfaces by doing the following:
From the NSX Manager web interface, go to Networking \>\> Connectivity \>\> Tier-0
Gateways and expand the target Tier-0 gateway.
Expand "Interfaces and GRE Tunnels", click on the number of interfaces present to
open the interfaces dialog, and then select "Edit" on the target interface.
From the drop-down, set the URPF mode to "Strict" and then click "Save".

## 1.6 NT0R-4X-000055 The NSX Tier-0 Gateway must be configured to use a unique password for each autonomous system (AS) with which it peers. (Manual)

Level: CAT II

To set authentication for BGP neighbors, do the following:
From the NSX Manager web interface, go to Networking \>\> Connectivity \>\> Tier-0
Gateways, and expand the target Tier-0 gateway.
Expand BGP. Next to "BGP Neighbors", click on the number present to open the dialog,
then select "Edit" on the target BGP Neighbor.
Expand "BGP", click the number next to "BGP Neighbors". Select "Edit" on the target
BGP neighbor.
Under Timers & Password, enter a password up to 20 characters that is different from
other autonomous systems, and then click "Save".

## 1.7 NT0R-4X-000054 The NSX Tier-0 Gateway router must be configured to implement message authentication for all control plane protocols. (Manual)

Level: CAT I

To set authentication for BGP neighbors, do the following:
From the NSX Manager web interface, go to Networking \>\> Connectivity \>\> Tier-0
Gateways, and expand the target Tier-0 gateway.
Expand BGP. Next to BGP Neighbors, click on the number present to open the dialog,
then select "Edit" on the target BGP Neighbor.
Under Timers & Password, enter a password up to 20 characters, and then click "Save".
To set authentication for OSPF Area definitions, do the following:
From the NSX Manager web interface, go to Networking \>\> Connectivity \>\> Tier-0
Gateways, and expand the target Tier-0 gateway.
Expand OSPF. Next to "Area Definition", click on the number present to open the
dialog, and then select "Edit" on the target OSPF Area.
Change the Authentication drop-down to Password or MD5, enter a Key ID and/or
Password, and then click "Save".

## 1.8 NT0R-4X-000064 The NSX Tier-0 Gateway router must be configured to have Internet Control Message Protocol (ICMP) unreachable notifications disabled on all external interfaces. (Manual)

Level: CAT II

To configure a shared rule to drop ICMP unreachable messages, do the following:
From the NSX Manager web interface, go to Security \>\> Policy Management \>\>
Gateway Firewall \>\> All Shared Rules.
Click "Add Rule" (add a policy first, if needed) and under "Services", select "ICMP
Destination Unreachable" and "Apply".
Enable logging and under the "Applied To" field select the target Tier-0 gateways and
click "Publish" to enforce the new rule.
Note: A rule can also be created under Gateway Specific Rules to meet this
requirement.

## 1.9 NT0R-4X-000065 The NSX Tier-0 Gateway router must be configured to have Internet Control Message Protocol (ICMP) mask replies disabled on all external interfaces. (Manual)

Level: CAT II

To configure a shared rule to drop ICMP unreachable messages, do the following:
From the NSX Manager web interface, go to Security \>\> Policy Management \>\>
Gateway Firewall \>\> All Shared Rules.
Click "Add Rule" (add a policy first if needed). Under "Services", select the custom
service that identifies ICMP mask replies, and then click "Apply".
Enable logging, under the "Applied To" field select the target Tier-0 gateways' external
interfaces, and then select "Publish" to enforce the new rule.
Note: A rule can also be created under Gateway Specific Rules to meet this
requirement.
Note: A pre-created service for ICMP mask replies does not exist by default and may
need created.

## 1.10 NT0R-4X-000066 The NSX Tier-0 Gateway router must be configured to have Internet Control Message Protocol (ICMP) redirects disabled on all external interfaces. (Manual)

Level: CAT II

To configure a shared rule to drop ICMP unreachable messages, do the following:
From the NSX Manager web interface, go to Security \>\> Policy Management \>\>
Gateway Firewall \>\> All Shared Rules.
Click "Add Rule" (add a policy first if needed). Under "Services", select "ICMP Redirect",
and then click "Apply".
To enable logging, under the "Applied To" field, select the target Tier-0 gateways'
external interfaces, and then click "Publish" to enforce the new rule.
Note: A rule can also be created under Gateway Specific Rules to meet this
requirement.

## 1.11 NT0R-4X-000067 The NSX Tier-0 Gateway router must be configured to use the Border Gateway Protocol (BGP) maximum prefixes feature to protect against route table flooding and prefix de-aggregation attacks. (Manual)

Level: CAT II

To set maximum prefixes for BGP neighbors, do the following:
From the NSX Manager web interface, go to Networking \>\> Connectivity \>\> Tier-0
Gateways and expand the target Tier-0 gateway.
Expand BGP. Next to "BGP Neighbors", click on the number present to open the dialog,
and then select "Edit" on the target BGP Neighbor.
Click "Router Filter", add or edit an existing router filter, enter a number for "Maximum
Routes", and then click "Add".
Click "Apply", then click "Save" to finish the configuration.

## 1.12 NT0R-4X-000102 The NSX Tier-0 Gateway router must be configured to advertise a hop limit of at least 32 in Router Advertisement messages for IPv6 stateless auto-configuration deployments. (Manual)

Level: CAT III

To configure the Neighbor Discovery hop limit, do the following:
From the NSX Manager web interface, go to Networking \>\> Connectivity \>\> Tier-0
Gateways \>\> edit the target Tier-0 gateway.
Expand Additional Settings and select an "ND Profile" from the drop down with a hop
limit of 32 or more, then click "Close Editing".
Note: The default ND profile has a hop limit of 64 and cannot be edited. If required,
create a new or edit another existing ND profile to use.

## 1.13 NT0R-4X-000091 The NSX Tier-0 Gateway router must be configured to use its loopback address as the source address for Internal Border Gateway Protocol (IBGP) peering sessions. (Manual)

Level: CAT III

To configure a loopback interface, do the following:
From the NSX Manager web interface, go to Networking \>\> Connectivity \>\> Tier-0
Gateways and expand the target Tier-0 gateway.
Expand interfaces and click "Add Interface".
Enter a name, select "Loopback" as the Type, enter an IP address, select an Edge
Node for the interface, then click "Save".
Note: More than one loopback may need to be configured depending on the routing
architecture.
To set the source address for BGP neighbors, do the following:
From the NSX Manager web interface, go to Networking \>\> Connectivity \>\> Tier-0
Gateways \>\> expand the target Tier-0 gateway.
Expand BGP \>\> next to BGP Neighbors, click on the number present to open the dialog
\>\> select "Edit" on the target BGP Neighbor.
Under Source Addresses, configure the source address with the loopback address and
click "Save".

## 1.14 NT0R-4X-000106 The NSX Tier-0 Gateway router must be configured to have routing protocols disabled if not in use. (Manual)

Level: CAT III

If not used in the implementation, then disable BGP, do the following:
From the NSX Manager web interface, go to Networking \>\> Connectivity \>\> Tier-0
Gateways and edit the target Tier-0 gateway.
Expand BGP, change from "On" to "Off", and then click "Save".
If not used in the implementation, then disable OSPF, do the following:
From the NSX Manager web interface, go to Networking \>\> Connectivity \>\> Tier-0
Gateways and edit the target Tier-0 gateway.
Expand OSPF, change from "Enabled" to "Disabled", and then click "Save".

## 1.15 NT0R-4X-000107 The NSX Tier-0 Gateway router must be configured to have multicast disabled if not in use. (Manual)

Level: CAT III

If not used, disable Multicast by doing the following:
From the NSX Manager web interface, go to Networking \>\> Connectivity \>\> Tier-0
Gateways and edit the target Tier-0 gateway.
Expand Multicast, change from "Enabled" to "Disabled", and then click "Save".

## 1.16 NT0R-4X-000108 The NSX Tier-0 Gateway router must be configured to use encryption for border gateway protocol (BGP) routing protocol authentication. (Manual)

Level: CAT I

To set authentication for BGP neighbors, do the following:
From the NSX Manager web interface, go to Networking \>\> Connectivity \>\> Tier-0
Gateways, and expand the target Tier-0 gateway.
Expand BGP. Next to "BGP Neighbors", click on the number present to open the dialog,
then select "Edit" on the target BGP Neighbor.
Expand "BGP", click the number next to "BGP Neighbors". Select "Edit" on the target
BGP neighbor.
Under Timers & Password, enter a password up to 20 characters, and then click "Save".
Appendix: Summary Table
CIS Benchmark Recommendation Set
Correctly
Yes No
1 STIG RULES
1.1 NT0R-4X-000013 (Manual)  
1.2 NT0R-4X-000016 (Manual)  
 1.3 NT0R-4X-000027 (Manual)
1.4 NT0R-4X-000029 (Manual)  
1.5 NT0R-4X-000051 (Manual)  
1.6 NT0R-4X-000055 (Manual)  
 1.7 NT0R-4X-000054 (Manual)
1.8 NT0R-4X-000064 (Manual)  
1.9 NT0R-4X-000065 (Manual)  
1.10 NT0R-4X-000066 (Manual)  
1.11 NT0R-4X-000067 (Manual)  
 1.12 NT0R-4X-000102 (Manual)
1.13 NT0R-4X-000091 (Manual)  
1.14 NT0R-4X-000106 (Manual)  
1.15 NT0R-4X-000107 (Manual)  
 1.16 NT0R-4X-000108 (Manual)
Appendix: Change History
Date Version Changes for this version
08-19-2025 1.0.0 Initial CIS Release
