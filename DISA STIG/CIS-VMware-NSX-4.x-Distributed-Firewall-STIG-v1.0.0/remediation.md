# Remediation steps - CIS VMware NSX 4.x Distributed Firewall STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 NDFW-4X-000004 The NSX Distributed Firewall must generate traffic log entries that can be sent by the ESXi hosts to the central syslog. (Manual)

Level: CAT III

From the NSX Manager web interface, navigate to Security \>\> Policy Management \>\>
Distributed Firewall \>\> Category Specific Rules.
For each rule that has logging disabled, click the gear icon, toggle the logging option to
"Enable", and click "Apply".
or
For each Policy or Section, click the menu icon on the left and select "Enable Logging
for All Rules".
After all changes are made, click "Publish".
NOTE: Syslog and alert monitoring procedure: Syslog configuration is in the vSphere
ESXi STIG where there is a control to require syslog configuration. This is because the
NSX Distributed Firewall data plane is not directly configured to communicate with the
central log server/syslog. The firewall runs in a distributed manner across ESXi hosts,
and the traffic logs for the DFW are located on each host for the traffic it processes and
are forwarded from each host to a centralized syslog server. Thus, ESXi hosts must be
configured to send the syslogs to the log server. In turn, the syslog must be configured
to send all required alerts, including when unknown or out-of-order extension headers
are detected in inbound and outbound IPv6 traffic.

## 1.2 NDFW-4X-000015 The NSX Distributed Firewall must limit the effects of packet flooding types of denial-of-service (DoS) attacks. (Manual)

Level: CAT II

To create a new Flood Protection profile:
From the NSX Manager web interface, navigate to Security \>\> Settings \>\> General
Settings \>\> Firewall \>\> Flood Protection \>\> Add Profile \>\> Add Firewall Profile.
Enter a name and specify appropriate values for the following: TCP Half Open
Connection limit, UDP Active Flow Limit, ICMP Active Flow Limit, and Other Active
Connection Limit.
Enable SYN Cache and RST Spoofing, configure the "Applied To" field with the
appropriate security groups, and click "Save".

## 1.3 NDFW-4X-000016 The NSX Distributed Firewall must deny network communications traffic by default and allow network communications traffic by exception. (Manual)

Level: CAT II

From the NSX Manager web interface, navigate to Security \>\> Policy Management \>\>
Distributed Firewall \>\> Category Specific Rules \>\> APPLICATION \>\> Default Layer3
Section \>\> Default Layer3 Rule and change action to "Drop" or "Reject".
After all changes are made, click "Publish".
Note: Before enabling, ensure the necessary rules to whitelist approved traffic are
created and published, or this change may result in loss of communication for
workloads.

## 1.4 NDFW-4X-000027 The NSX Distributed Firewall must be configured to inspect traffic at the application layer. (Manual)

Level: CAT II

From the NSX Manager web interface, navigate to Security \>\> Policy Management \>\>
Distributed Firewall \>\> Category Specific Rules.
For each rule that should have a Context Profile enabled, click the pencil icon in the
Context Profile column.
Select an existing Context Profile or create a custom one then click "Apply".
After all changes are made, click "Publish".
Note: This control does not apply to Ethernet rules.
Not all App IDs will be suitable for use in all cases and should be evaluated in each
environment before use.
A list of App IDs for application layer rules is available here:
https://docs.vmware.com/en/NSX-Application-IDs/index.html.

## 1.5 NDFW-4X-000029 The NSX Distributed Firewall must configure SpoofGuard to restrict it from accepting outbound packets that contain an illegitimate address in the source address. (Manual)

Level: CAT II

To create a segment profile with SpoofGuard enabled, do the following:
From the NSX Manager web interface, navigate to Networking \>\> Connectivity \>\>
Segments \>\> Profiles \>\> Segment Profiles \>\> Add Segment Profile \>\> SpoofGuard.
Enter a profile name and enable port bindings, then click "Save".
To update a segments SpoofGuard profile, do the following:
From the NSX Manager web interface, navigate to the Networking \>\> Connectivity \>\>
Segments \>\> NSX, and click "Edit" from the drop-down menu next to the target
segment.
Expand "Segment Profiles" then choose the new SpoofGuard profile from the drop-
down list, and then click "Save".

## 1.6 NDFW-4X-000034 The NSX Distributed Firewall must configure an IP Discovery profile to disable trust on every use method. (Manual)

Level: CAT I

To create a segment profile for IP Discovery, do the following:
From the NSX Manager web interface, navigate to Networking \>\> Connectivity \>\>
Segments \>\> NSX \>\> Profiles \>\> Segment Profiles \>\> Add Segment Profile \>\> IP
Discovery.
Enter a profile name then configure the below settings:
Duplicate IP Detection: Enabled
ARP Snooping: Enabled
ARP Binding Limit: 1
DHCP Snooping: Disabled
DHCP Snooping - IPv6: Disabled
VMware Tools: Disabled
VMware Tools - IPv6: Disabled
Trust on First Use: Enabled
Click "Save".
Note: ND Snooping may be enabled if IPv6 is in use.
To update a segments IP Discovery profile, do the following:
From the NSX Manager web interface, navigate to the Networking \>\> Connectivity \>\>
Segments \>\> NSX, and click "Edit" from the drop-down menu next to the target
segment.
Expand "Segment Profiles" then choose the new IP Discovery profile from the drop-
down list, and then click "Save".
