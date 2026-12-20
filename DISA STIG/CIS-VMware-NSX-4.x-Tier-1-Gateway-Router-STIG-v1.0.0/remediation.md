# Remediation steps - CIS VMware NSX 4.x Tier-1 Gateway Router STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 NT1R-4X-000016 The NSX Tier-1 Gateway router must be configured to have all inactive interfaces removed. (Manual)

Level: CAT I

To remove a stale linked segment from a Tier-1 Gateway, do the following:
From the NSX Manager web interface, go to Networking \>\> Connectivity \>\> Segments
and edit the target segment.
Under Connected Gateway, change to "None" and click "Save".
Note: The stale linked segment can also be deleted if there are no active workloads
attached to it.
To remove a stale service interface from a Tier-1 Gateway, do the following:
From the NSX Manager web interface, go to Networking \>\> Connectivity \>\> Tier-1
Gateways \>\> Edit the target Tier-1 gateway.
Expand "Interfaces and GRE Tunnels", then click on the number of interfaces present to
open the interfaces dialog.
On the stale service interface, select "Delete" and click "Delete" again to confirm.

## 1.2 NT1R-4X-000027 The NSX Tier-1 Gateway router must be configured to have the DHCP service disabled if not in use. (Manual)

Level: CAT III

From the NSX Manager web interface, go to Networking \>\> Connectivity \>\> Tier-1
Gateways and edit the target Tier-1 gateway.
Click "Set DHCP Configuration", select "No Dynamic IP Address Allocation", click
"Save", and then close "Editing".

## 1.3 NT1R-4X-000102 The NSX Tier-1 Gateway router must be configured to advertise a hop limit of at least 32 in Router Advertisement messages for IPv6 stateless auto-configuration deployments. (Manual)

Level: CAT III

To configure the Neighbor Discovery hop limit, do the following:
From the NSX Manager web interface, go to Networking \>\> Connectivity \>\> Tier-1
Gateways \>\> edit the target Tier-1 gateway.
Expand Additional Settings and select an "ND Profile" from the drop down with a hop
limit of 32 or more, then click "Close Editing".
Note: The default ND profile has a hop limit of 64 and cannot be edited. If required,
create a new or edit another existing ND profile to use.

## 1.4 NT1R-4X-000107 The NSX Tier-1 Gateway router must be configured to have multicast disabled if not in use. (Manual)

Level: CAT III

If not used, disable Multicast by doing the following:
From the NSX Manager web interface, go to Networking \>\> Connectivity \>\> Tier-1
Gateways and edit the target Tier-1 gateway.
Expand Multicast and change from "Enabled" to "Disabled" and then click "Save".
