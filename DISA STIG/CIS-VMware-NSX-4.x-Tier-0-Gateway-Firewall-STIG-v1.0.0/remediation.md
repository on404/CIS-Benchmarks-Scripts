# Remediation steps - CIS VMware NSX 4.x Tier-0 Gateway Firewall STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 NT0F-4X-000004 The NSX Tier-0 Gateway Firewall must generate traffic log entries. (Manual)

Level: CAT II

From the NSX Manager web interface, go to Security \>\> Policy Management \>\>
Gateway Firewall \>\> Gateway Specific Rules.
For each Tier-0 Gateway and for each rule with logging disabled, click the gear icon,
enable logging, and then click "Apply".
After all changes are made, click "Publish".

## 1.2 NT0F-4X-000015 The NSX Tier-0 Gateway Firewall must manage excess bandwidth to limit the effects of packet flooding types of denial-of-service (DoS) attacks. (Manual)

Level: CAT I

To create a new Flood Protection profile, do the following:
From the NSX Manager web interface, go to Security \>\> Settings \>\> General Settings
\>\> Firewall \>\> Flood Protection \>\> Add Profile \>\> Add Edge Gateway Profile.
Enter a name and specify appropriate values for the following: TCP Half Open
Connection limit, UDP Active Flow Limit, ICMP Active Flow Limit, and Other Active
Connection Limit.
Configure the "Applied To" field to contain Tier-0 Gateways, and then click "Save".

## 1.3 NT0F-4X-000016 The NSX Tier-0 Gateway Firewall must deny network communications traffic by default and allow network communications traffic by exception. (Manual)

Level: CAT II

From the NSX Manager web interface, go to Security \>\> Policy Management \>\>
Gateway Firewall \>\> Gateway Specific Rules.
Choose each Tier-0 Gateway in drop-down, then select Policy_Default_Infra Section \>\>
Action.
Change the Action to "Drop" or "Reject", and then click "Publish".

## 1.4 NT0F-4X-000020 The NSX Tier-0 Gateway Firewall must be configured to send traffic log entries to a central log server. (Manual)

Level: CAT II

To configure a profile to apply syslog servers to all NSX Edge Nodes, do the following:
From the NSX Manager web interface, go to System \>\> Configuration \>\> Fabric \>\>
Profiles \>\> Node Profiles.
Click "All NSX Nodes" and then under "Syslog Servers", click "Add".
Enter the syslog server details, choose "Information" for the log level, and click "Add".
or
(Optional) From an NSX Edge Node shell, run the following command to clear any
existing incorrect logging servers:
clear logging-servers
From an NSX Edge Node shell, run the following command to configure a TCP syslog
server:
set logging-server proto tcp level info
From an NSX Edge Node shell, run the following command to configure a primary and
backup TLS syslog server:
set logging-server proto tls level info serverca ca.pem clientca ca.pem
certificate cert.pem key key.pem
From an NSX Edge Node shell, run the following command to configure an LI-TLS
syslog server:
set logging-server proto li-tls level info serverca root-ca.crt
Note: If using the protocols TLS or LI-TLS to configure a secure connection to a log
server, the server and client certificates must be stored in /var/vmware/nsx/file-store/ on
each NSX Edge Node appliance.
Note: Configure the syslog to send an alert if the events server is unable to receive
events from the NSX-T and also if denial-of-service (DoS) incidents are detected. This
is true if the events server is STIG compliant.
Appendix: Summary Table
CIS Benchmark Recommendation Set
Correctly
Yes No
1 STIG RULES
1.1 NT0F-4X-000004 (Manual)  
1.2 NT0F-4X-000015 (Manual)  
 1.3 NT0F-4X-000016 (Manual)
1.4 NT0F-4X-000020 (Manual)  
Appendix: Change History
Date Version Changes for this version
08-25-2025 1.0.0 Initial CIS Release
