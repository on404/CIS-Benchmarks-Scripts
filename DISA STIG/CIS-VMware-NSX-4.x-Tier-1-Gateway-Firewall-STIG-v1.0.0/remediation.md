# Remediation steps - CIS VMware NSX 4.x Tier-1 Gateway Firewall STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 NT1F-4X-000004 The NSX Tier-1 Gateway firewall must generate traffic log entries. (Manual)

Level: CAT II

From the NSX Manager web interface, go to Security \>\> Policy Management \>\>
Gateway Firewall \>\> Gateway Specific Rules.
For each Tier-1 Gateway and for each rule with logging disabled, click the gear icon and
enable logging, and then click "Apply".
After all changes are made, click "Publish".

## 1.2 NT1F-4X-000015 The NSX Tier-1 Gateway firewall must manage excess bandwidth to limit the effects of packet flooding types of denial-of-service (DoS) attacks. (Manual)

Level: CAT I

To create a new Flood Protection profile, do the following:
From the NSX Manager web interface, go to Security \>\> Settings \>\> General Settings
\>\> Firewall \>\> Flood Protection \>\> Add Profile \>\> Add Firewall Profile.
Enter a name and specify appropriate values for the following: TCP Half Open
Connection limit, UDP Active Flow Limit, ICMP Active Flow Limit, and Other Active
Connection Limit.
Configure the "Applied To" field to contain Tier-1 Gateways and then click "Save".

## 1.3 NT1F-4X-000016 The NSX Tier-1 Gateway firewall must deny network communications traffic by default and allow network communications traffic by exception. (Manual)

Level: CAT II

From the NSX Manager web interface, go to Security \>\> Policy Management \>\>
Gateway Firewall \>\> Gateway Specific Rules \>\> Choose each Tier-1 Gateway in drop-
down \>\> Policy_Default_Infra Section \>\> Action \>\> change the Action to Drop or Reject
and click "Publish".

## 1.4 NT1F-4X-000020 The NSX Tier-1 Gateway firewall must be configured to send traffic log entries to a central audit server. (Manual)

Level: CAT II

To configure a profile to apply syslog servers to all NSX Edge Nodes, do the following:
From the NSX Manager web interface, go to System \>\> Configuration \>\> Fabric \>\>
Profiles \>\> Node Profiles.
Click "All NSX Nodes" and then under "Syslog Servers" click "Add".
Enter the syslog server details and choose "Information" for the log level and click
"Add".
or
(Optional) From an NSX Edge Node shell, run the following command to clear any
existing incorrect logging-servers:
clear logging-servers
From an NSX Edge Node shell, run the following command to configure a tcp syslog
server:
set logging-server proto tcp level info
From an NSX Edge Node shell, run the following command to configure a primary and
backup TLS syslog server:
set logging-server proto tls level info serverca ca.pem clientca ca.pem
certificate cert.pem key key.pem
From an NSX Edge Node shell, run the following command to configure a LI-TLS syslog
server:
set logging-server proto li-tls level info serverca root-ca.crt
Note: If using the protocols TLS or LI-TLS to configure a secure connection to a log
server, the server and client certificates must be stored in /var/vmware/nsx/file-store/ on
each NSX Edge Node appliance.
Note: Configure the syslog or Simple Network Management Protocol (SNMP) server to
send an alert if the events server is unable to receive events from the NSX-T and also if
denial-of-service (DoS) incidents are detected. This is true if the events server is STIG
compliant.

## 1.5 NT1F-4X-000027 The NSX Tier-1 Gateway firewall must be configured to inspect traffic at the application layer. (Manual)

Level: CAT II

From the NSX Manager web interface, go to Security \>\> Policy Management \>\>
Gateway Firewall \>\> Gateway Specific Rules.
For each Tier-1 Gateway and each rule that should have a Context Profile enabled,
click the pencil icon in the Context Profile column.
Select an existing Context Profile or create a custom one then click "Apply".
After all changes are made, click "Publish".
Not all App IDs will be suitable for use in all cases and should be evaluated in each
environment before use.
A list of App IDs for application layer rules is available here:
https://docs.vmware.com/en/NSX-Application-IDs/index.html.
