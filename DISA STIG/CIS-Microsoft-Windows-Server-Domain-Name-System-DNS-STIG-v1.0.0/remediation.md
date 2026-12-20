# Remediation steps - CIS Microsoft Windows Server Domain Name System (DNS) STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 WDNS-22-000001 The Windows DNS Server must restrict incoming dynamic update requests to known clients. (Manual)

Level: CAT II

Log on to the DNS server using the Domain Admin or Enterprise Admin account or
Local Administrator account.
Press the Windows key + R and execute "dnsmgmt.msc".
On the opened DNS Manager snap-in from the left pane, expand the server name and
then expand "Forward Lookup Zones".
From the expanded list, click to select the zone.
Once selected, right-click the name of the zone.
From the displayed context menu, click the "Properties" option.
On the opened domain's properties box, click the "General" tab.
If the "Type:" is not "Active Directory-Integrated", configure the zone for Active Directory
integration.
Select "Secure only" from the "Dynamic updates:" drop-down list.

## 1.2 WDNS-22-000002 The Windows DNS Server must be configured to record who added/modified/deleted DNS zone information. (Manual)

Level: CAT II

Log on to the DNS server using the Domain Admin or Enterprise Admin account or
Local Administrator account.
If not automatically started, initialize the "Server Manager" window by clicking its icon
from the bottom left corner of the screen.
On the opened "Server Manager" window, from the left pane, click to select "DNS".
From the right pane, under the "SERVERS" section, right-click the DNS server.
From the displayed context menu, click the "DNS Manager" option.
Click the "Event Logging" tab.
Select the "Errors and warnings" or "All events" option.
Click "Apply".
Click "OK".

## 1.3 WDNS-22-000003 The Windows DNS Server must notify the DNS administrator in the event of an error validating another DNS server's identity. (Manual)

Level: CAT II

To detect and notify the administrator, configure a third-party event monitoring system
or, at a minimum, document and implement a procedure to require the administrator to
check the DNS logs on a routine, daily basis.

## 1.4 WDNS-22-000004 The Windows DNS Server log must be enabled. (Manual)

Level: CAT II

Log on to the DNS server using the Domain Admin or Enterprise Admin account or
Local Administrator account.
Press the Windows key + R and execute "dnsmgmt.msc".
Right-click the DNS server and select "Properties".
Click the "Event Logging" tab. By default, all events are logged.
Select the "Errors and warnings" or "All events" option.
Click "Apply".
Click "OK".

## 1.5 WDNS-22-000006 The "Manage auditing and security log" user right must be assigned only to authorized personnel. (Manual)

Level: CAT II

Configure the permissions on the DNS logs.
Standard user accounts or groups must not have greater than READ access.
The default permissions listed below satisfy this requirement:
Eventlog - Full Control
SYSTEM - Full Control
Administrators - Full Control
The default locations are:
DNS Server %SystemRoot%\System32\Winevt\Logs\DNS Server.evtx

## 1.6 WDNS-22-000007 The validity period for the Resource Record Signatures (RRSIGs) covering the Delegation Signer (DS) Resource Record (RR) for a zone's delegated children must be no less than two days and no more than one week. (Manual)

Level: CAT II

Log on to the DNS server using the Domain Admin or Enterprise Admin account or
Local Administrator account.
Press the Windows key + R and execute "dnsmgmt.msc".
On the opened DNS Manager snap-in from the left pane, expand the server name for
the DNS server and then expand "Forward Lookup Zones".
From the expanded list, click to select the zone.
Right-click on the zone and choose DNSSEC \>\> Properties.
On the ZSK tab, for DS signature validity period (hours), choose more than 48 and less
than 168.

## 1.7 WDNS-22-000008 The Windows DNS name servers for a zone must be geographically dispersed. (Manual)

Level: CAT II

For non-AD integrated Windows DNS Servers, distribute secondary authoritative
servers to be in different buildings from the primary authoritative server.

## 1.8 WDNS-22-000009 The Windows DNS Server must prohibit recursion on authoritative name servers for which forwarders have not been configured for external queries. (Manual)

Level: CAT II

Log on to the DNS server using the Domain Admin or Enterprise Admin account or
Local Administrator account.
Press the Windows key + R and execute "dnsmgmt.msc".
On the opened DNS Manager snap-in from the left pane, right-click on the server name
for the DNS server and select "Properties".
Click the "Forwarders" tab.
If forwarders are not being used, click the "Advanced" tab.
Select the "Disable recursion (also disables forwarders)" check box.

## 1.9 WDNS-22-000010 Forwarders on an authoritative Windows DNS Server, if enabled for external resolution, must forward only to an internal, non-Active Directory (AD)-integrated DNS server or to the DOD Enterprise Recursive Services (ERS). (Manual)

Level: CAT II

Log on to the DNS server using the Domain Admin or Enterprise Admin account or
Local Administrator account.
Press the Windows key + R and execute "dnsmgmt.msc".
On the opened DNS Manager snap-in from the left pane, right-click on the server name
for the DNS server and select "Properties".
Click the "Forwarders" tab.
Replace the forwarders being used with another DOD-managed DNS server or the
DOD ERS.
Deselect "Use root hints if no forwarders are available".

## 1.10 WDNS-22-000011 The Windows DNS Server with a caching name server role must restrict recursive query responses to only the IP addresses and IP address ranges of known supported clients. (Manual)

Level: CAT I

Implement DNSSEC on all non-AD-integrated, standalone, caching Windows DNS
Servers to ensure the caching server validates signed zones when resolving and
caching.

## 1.11 WDNS-22-000013 The Windows DNS Server must implement cryptographic mechanisms to detect changes to information during transmission. (Manual)

Level: CAT II

Sign or re-sign the hosted zone(s) on the DNS server being validated.
Log on to the DNS server using the account designated as Administrator or DNS
Administrator.
Press the Windows key + R and execute "dnsmgmt.msc".
On the opened DNS Manager snap-in from the left pane, expand the server name for
the DNS server and then expand "Forward Lookup Zones".
From the expanded list, right-click to select the zone (repeat for each hosted zone),
point to DNSSEC, and then click "Sign the Zone" using either approved saved
parameters or approved custom parameters.

## 1.12 WDNS-22-000014 The validity period for the Resource Record Signatures (RRSIGs) covering a zone's DNSKEY RRSet must be no less than two days and no more than one week. (Manual)

Level: CAT II

Log on to the DNS server using the account designated as Administrator or DNS
Administrator.
Press the Windows key + R and execute "dnsmgmt.msc".
On the opened DNS Manager snap-in from the left pane, expand the server name for
the DNS server and then expand "Forward Lookup Zones".
From the expanded list, click to select the zone.
Right-click the zone and select DNSSEC \>\> Properties.
Select the "KSK" tab. For the "DNSKEY RRSET signature validity period (hours):"
setting, configure to a value between 48 and 168 hours.
Select the "ZSK" tab. For the "DNSKEY signature validity period (hours):" setting,
configure to a value between 48 and 168 hours.

## 1.13 WDNS-22-000015 NSEC3 must be used for all internal DNS zones. (Manual)

Level: CAT II

Log on to the DNS server using the Domain Admin or Enterprise Admin account or
Local Administrator account.
If not automatically started, initialize the Server Manager window by clicking its icon
from the bottom left corner of the screen.
Once the Server Manager window is initialized, from the left pane, click to select the
DNS category.
From the right pane, under the "SERVERS" section, right-click the DNS server.
From the context menu that appears, click "DNS Manager".
On the opened DNS Manager snap-in from the left pane, expand the server name and
then expand "Forward Lookup Zones".
From the expanded list, click to select the zone.
Right-click the zone and select DNSSEC \>\> Sign the Zone.
Re-sign the zone using an NSEC3 algorithm (RSA/SHA-1 (NSEC3), RSA/SHA-256,
RSA/SHA-512).

## 1.14 WDNS-22-000016 The Windows DNS Server's zone files must have NS records that point to active name servers authoritative for the domain specified in that record. (Manual)

Level: CAT I

If DNS servers are Active Directory (AD) integrated, troubleshoot and remedy the
replication problem where the nonresponsive name server is not being updated.
If DNS servers are not AD integrated, log on to the DNS server using the Domain Admin
or Enterprise Admin account or Local Administrator account.
Press the Windows key + R and execute "dnsmgmt.msc".
On the opened DNS Manager snap-in from the left pane, expand the server name for
the DNS server, and then expand "Forward Lookup Zones".
From the expanded list, click to select the zone.
Review the NS records for the zone.
Select the NS record for the nonresponsive name server and remove the record.

## 1.15 WDNS-22-000017 All authoritative name servers for a zone must be located on different network segments. (Manual)

Level: CAT II

For non-AD-integrated Windows DNS Servers, distribute secondary authoritative
servers on separate network segments from the primary authoritative server.

## 1.16 WDNS-22-000018 All authoritative name servers for a zone must have the same version of zone information. (Manual)

Level: CAT II

If all DNS servers are AD integrated, determine why the replication is not taking place to
the out-of-sync secondary name servers and mitigate the issue.
Log on to the DNS server using the Domain Admin or Enterprise Admin account or
Local Administrator account.
Press the Windows key + R and execute "dnsmgmt.msc".
On the opened DNS Manager snap-in from the left pane, expand the server name for
the DNS server and then expand "Forward Lookup Zones".
From the expanded list, click to select the zone.
Initiate a zone transfer to all secondary name servers for the zone.

## 1.17 WDNS-22-000019 The Windows DNS Server must be configured to enable DNSSEC Resource Records (RRs). (Manual)

Level: CAT I

Sign or re-sign the hosted zone(s) on the DNS server being validated.
Log on to the DNS server using the Domain Admin or Enterprise Admin account or
Local Administrator account.
Press the Windows key + R and execute "dnsmgmt.msc".
On the opened DNS Manager snap-in from the left pane, expand the server name for
the DNS server and then expand "Forward Lookup Zones".
From the expanded list, right-click to select the zone (repeat for each hosted zone),
point to DNSSEC, and then click "Sign the Zone", using either approved saved
parameters or approved custom parameters.

## 1.18 WDNS-22-000020 The digital signature algorithm used for DNSSEC-enabled zones must be FIPS-compatible. (Manual)

Level: CAT II

Sign or re-sign the hosted zone(s) on the DNS server being validated.
Log on to the DNS server using the Domain Admin or Enterprise Admin account or
Local Administrator account.
Press the Windows key + R and execute "dnsmgmt.msc".
On the opened DNS Manager snap-in from the left pane, expand the server name for
the DNS server and then expand "Forward Lookup Zones".
From the expanded list, right-click to select the zone (repeat for each hosted zone),
point to DNSSEC, and then click "Sign the Zone" using either approved saved
parameters or approved custom parameters.

## 1.19 WDNS-22-000021 For zones split between the external and internal sides of a network, the resource records (RRs) for the external hosts must be separate from the RRs for the internal hosts. (Manual)

Level: CAT II

Remove any RRs from the internal zones for which the resolution is for an external IP
address.
Remove any RRs from the external zones for which the resolution is for an internal IP
address.

## 1.20 WDNS-22-000022 In a split DNS configuration between the external and internal networks, the external name server must be configured to not be reachable from inside resolvers. (Manual)

Level: CAT II

Configure the external DNS server's firewall policy, or the network firewall, to block
queries from internal hosts.

## 1.21 WDNS-22-000024 Primary authoritative name servers must be configured to only receive zone transfer requests from specified secondary name servers. (Manual)

Level: CAT II

Log on to the DNS server using the Domain Admin or Enterprise Admin account or
Local Administrator account.
Press the Windows key + R and execute "dnsmgmt.msc".
On the opened DNS Manager snap-in from the left pane, expand the server name for
the DNS server and then expand "Forward Lookup Zones".
From the expanded list, click to select the zone.
Right-click the zone and select "Properties".
Select the "Zone Transfers" tab.
Select the "Only to servers listed on the Name Server tab" or "Only to the following
servers" check box or deselect the "Allow zone transfers" check box.
Click "OK".

## 1.22 WDNS-22-000025 The Windows DNS Servers zone database files must not be accessible for edit/write by users and/or processes other than the Windows DNS Server service account and/or the DNS database administrator. (Manual)

Level: CAT II

For a file-back Windows DNS implementation, log on to the DNS server using the
Domain Admin or Enterprise Admin account or Local Administrator account.
Press the Windows key + R and execute "dnsmgmt.msc".
On the opened DNS Manager snap-in from the left pane, expand the server name for
the DNS server and then expand "Forward Lookup Zones".
From the expanded list, click to select each zone.
Right-click each zone and select "Properties".
Select the "Security" tab.
Downgrade to READ privileges any group or user that has greater than READ privileges
other than the DNS administrators and the system service account under which the
DNS Server Service is running.

## 1.23 WDNS-22-000026 The Windows DNS Server must implement internal/external role separation. (Manual)

Level: CAT II

Configure separate DNS servers for each of the external and internal networks.

## 1.24 WDNS-22-000027 The Windows DNS Server authoritative for local zones must only point root hints to the DNS servers that host the internal root domain. (Manual)

Level: CAT II

Log on to the authoritative DNS server using the Domain Admin or Enterprise Admin
account.
Press the Windows key + R and execute "dnsmgmt.msc".
Right-click the DNS server and select "Properties".
Select the "Root Hints" tab.
Remove the root hints from the DNS Manager, the CACHE.DNS file, and from Active
Directory for name servers outside the internal network.
Replace the existing root hints with new root hints of internal servers.
If the DNS server is forwarding, click to select the "Do not use recursion for this
domain"" check box on the "Forwarders" tab in DNS Manager to ensure the root hints
will not be used.

## 1.25 WDNS-22-000029 The Windows DNS Servers zone files must not include resource records that resolve to a fully qualified domain name residing in another zone. (Manual)

Level: CAT II

Remove any resource records in a zone file if the resource record resolves to a fully
qualified domain name residing in another zone.

## 1.26 WDNS-22-000030 The Windows DNS Server's zone files must not include CNAME records pointing to a zone with lesser security for more than six months. (Manual)

Level: CAT II

Remove any zone-spanning CNAME records that have been active for more than six
months, which are not supporting zone delegations, CNAME records supporting a
system migration, or CNAME records pointing to third-party CDNs or cloud computing
platforms.
In the case of third-party CDNs or cloud offerings, an approved mission need must be
demonstrated (AO approval of use of a commercial cloud offering would satisfy this
requirement).

## 1.27 WDNS-22-000031 Nonroutable IPv6 link-local scope addresses must not be configured in any zone. (Manual)

Level: CAT II

Remove any link-local addresses and replace with appropriate Site-Local or Global
scope addresses.

## 1.28 WDNS-22-000032 AAAA addresses must not be configured in a zone for hosts that are not dual stack. (Manual)

Level: CAT II

Remove any IPv6 records for hosts that are not in a dual stack configuration.

## 1.29 WDNS-22-000035 The Windows DNS Server must uniquely identify the other DNS server before responding to a server-to-server transaction. (Manual)

Level: CAT II

Complete the following procedures twice for each pair of name servers.
Create a rule for TCP connections.
Log on to the DNS server using the Domain Admin or Enterprise Admin account or
Local Administrator account.
Press the Windows key + R and execute "gpme.msc" to open the Group Policy
Management feature.
In the "Browse for Group Policy Object" dialog box, double-click "Domain
Controllers.domain.com".
Click "Default Domain Controllers Policy" and click "OK".
In the console tree, open Computer Configuration\Policies\Windows Settings\Security
Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced
Security - LDAP.
Right-click "Connection Security Rules" and select "New".
For "Rule Type", select the "Server-to-server" radio button and click "Next".
For Endpoint 1 and Endpoint 2, select "These IP addresses:" and add the IP addresses
of all DNS servers. Click "Next".
For "Requirements", select "Request authentication for inbound and outbound
connections" and click "Next".
For "Authentication Method", select Computer certificate and from the "Signing
Algorithm:" drop-down, select "RSA (default)".
From the "Certificate store type:" drop-down, select "Root CA (default)".
From the "CA name:", click "Browse", select the certificate for the CA, and click "Next".
On "Profile", accept default selections and click "Next".
On "Name", enter a name applicable to the rule's function.
Click "Finish".

## 1.30 WDNS-22-000036 The secondary Windows DNS name servers must cryptographically authenticate zone transfers from primary name servers. (Manual)

Level: CAT II

Sign or re-sign the hosted zone(s) on the DNS server being validated.
Log on to the DNS server using the account designated as Administrator or DNS
Administrator.
If not automatically started, initialize the Server Manager window by clicking its icon
from the bottom left corner of the screen.
Once the Server Manager window is initialized, from the left pane, click to select the
DNS category.
From the right pane, under the "SERVERS" section, right-click the DNS server.
From the context menu that appears, click "DNS Manager".
In the DNS Manager console tree on the DNS server being validated, navigate to
"Forward Lookup Zones".
Right-click the zone (repeat for each hosted zone), point to DNSSEC, and then click
"Sign the Zone" using either approved saved parameters or approved custom
parameters.

## 1.31 WDNS-22-000037 The Windows DNS primary server must only send zone transfers to a specific list of secondary name servers. (Manual)

Level: CAT II

Log on to the DNS server using the Domain Admin or Enterprise Admin account or
Local Administrator account.
Press the Windows key + R and execute "dnsmgmt.msc".
On the opened DNS Manager snap-in from the left pane, expand the server name and
then expand "Forward Lookup Zones".
From the expanded list, click to select the zone.
From the displayed context menu, click the "Properties" option.
On the opened zone's properties box, go to the "Zone Transfers" tab.
On the displayed interface, select the "Allow zone transfers" check box.
Select the "Only to servers listed on the Name Servers tab" radio button OR select the
"Only to the following servers" radio button.
Click "Apply".
Click "OK".

## 1.32 WDNS-22-000038 The Windows DNS Server must provide its identity with returned DNS information by enabling DNSSEC and TSIG/SIG(0). (Manual)

Level: CAT II

Sign or re-sign the hosted zone(s) on the DNS server being validated.
Log on to the DNS server using the account designated as Administrator or DNS
Administrator.
In the DNS Manager console tree on the DNS server being validated, navigate to
"Forward Lookup Zones".
Right-click the zone (repeat for each hosted zone), point to DNSSEC, and then click
"Sign the Zone" using either saved parameters or custom parameters.

## 1.33 WDNS-22-000039 The Windows DNS Server must be configured to enforce authorized access to the corresponding private key. (Manual)

Level: CAT II

Access Windows Explorer.
Navigate to the following location:
%ALLUSERSPROFILE%\Microsoft\Crypto
Modify permissions on the keys folder, subfolders, and files to be limited to SYSTEM
and Administrators FULL CONTROL to limit all other users/groups to READ. If
additional permissions are needed it must be documented and approved by the ISSO or
ISSM.

## 1.34 WDNS-22-000041 The Windows DNS Server permissions must be set so the key file can only be read or modified by the account that runs the name server software. (Manual)

Level: CAT II

Access Windows Explorer.
Navigate to the following location:
%ALLUSERSPROFILE%\Microsoft\Crypto
Modify permissions on the folder, subfolders, and files to "FULL CONTROL" for
"SYSTEM" and Administrators and to "READ" for all other users/groups. If additional
permissions are needed, it must be documented and approved by the ISSO or ISSM.

## 1.35 WDNS-22-000040 The Windows DNS Server key file must be owned by the account under which the Windows DNS Server service is run. (Manual)

Level: CAT II

Access Windows Explorer.
Navigate to the following location:
%ALLUSERSPROFILE%\Microsoft\Crypto
Right-click on each subfolder, choose "Properties", click the "Security" tab, and click the
"Advanced" button.
Click "Change" next to the listed Owner and change to be the account under which the
DNS Server Service is running.

## 1.36 WDNS-22-000042 The private key corresponding to the zone signing key (ZSK) must only be stored on the name server that does support dynamic updates. (Manual)

Level: CAT II

Ensure the private key corresponding to the ZSK is only stored on the name server
accepting dynamic updates.

## 1.37 WDNS-22-000043 The Windows DNS Server must implement a local cache of revocation data for PKI authentication. (Manual)

Level: CAT II

Configure local revocation data to be used in the event access to Certificate Authorities
is hindered.

## 1.38 WDNS-22-000044 The salt value for zones signed using NSEC3 resource records (RRs) must be changed every time the zone is completely re-signed. (Manual)

Level: CAT II

Sign or re-sign the hosted zone(s) on the DNS server being validated.
Log on to the DNS server using the Domain Admin or Enterprise Admin account or
Local Administrator account.
Press the Windows key + R and execute "dnsmgmt.msc".
On the opened DNS Manager snap-in from the left pane, expand the server name for
the DNS server, and then expand "Forward Lookup Zones".
From the expanded list, right-click to select the zone (repeat for each hosted zone),
point to DNSSEC, and then click "Sign the Zone" using either approved saved
parameters or approved custom parameters.
Revalidate the NSEC3PARAM Inception date and time against the DNSKEY date and
time.

## 1.39 WDNS-22-000045 The Windows DNS Server must include data origin with authoritative data the system returns in response to external name/address resolution queries. (Manual)

Level: CAT II

Sign or re-sign the hosted zone(s) on the DNS server being validated.
Log on to the DNS server using the account designated as Administrator or DNS
Administrator.
If not automatically started, initialize the Server Manager window by clicking its icon
from the bottom left corner of the screen.
Once the Server Manager window is initialized, from the left pane, click to select the
DNS category.
From the right pane, under the "SERVERS" section, right-click the DNS server.
From the context menu that appears, click "DNS Manager".
In the DNS Manager console tree on the DNS server being validated, navigate to
"Forward Lookup Zones".
Right-click the zone (repeat for each hosted zone), point to DNSSEC, and then click
"Sign the Zone" using either approved saved parameters or approved custom
parameters.

## 1.40 WDNS-22-000046 The Windows DNS Server's IP address must be statically defined and configured locally on the server. (Manual)

Level: CAT II

Log on to the DNS server using the Domain Admin or Enterprise Admin account or
Local Administrator account.
Use "ipconfig /all" to identify all network adapters.
or
Locate the "Network Internet Access" icon, right-click on it, and select "Open Network &
Sharing Center".
Click "Change adapter settings".
Right-click on the Ethernet and click "Properties".
Select "Internet Protocol Version 4 (TCP/IPv4)" and click "Properties".
Select "Use the following IP address" and populate with an IP address, subnet mask,
and default gateway.

## 1.41 WDNS-22-000047 The Windows DNS Server must return data information in response to internal name/address resolution queries. (Manual)

Level: CAT II

Sign or re-sign the hosted zone(s) on the DNS server being validated.
Log on to the Windows DNS Server using the account designated as Administrator or
DNS Administrator.
Press the Windows key + R and execute "dnsmgmt.msc".
On the opened DNS Manager snap-in from the left pane, expand the server name for
the DNS server and then expand "Forward Lookup Zones".
From the expanded list, right-click to select the zone (repeat for each hosted zone),
point to DNSSEC, and then click "Sign the Zone" using either approved saved
parameters or approved custom parameters.

## 1.42 WDNS-22-000048 The Windows DNS Server must use DNSSEC data within queries to confirm data origin to DNS resolvers. (Manual)

Level: CAT II

Sign or re-sign the hosted zone(s) on the DNS server being validated.
Log on to the Windows DNS Server using the account designated as Administrator or
DNS Administrator.
Press the Windows key + R and execute "dnsmgmt.msc".
On the opened DNS Manager snap-in from the left pane, expand the server name for
the DNS server and then expand "Forward Lookup Zones".
From the expanded list, right-click to select the zone (repeat for each hosted zone),
point to DNSSEC, and then click "Sign the Zone" using either approved saved
parameters or approved custom parameters.

## 1.43 WDNS-22-000049 WINS lookups must be disabled on the Windows DNS Server. (Manual)

Level: CAT II

Log on to the DNS server using the Domain Admin or Enterprise Admin account or
Local Administrator account.
Press the Windows key + R and execute "dnsmgmt.msc".
On the opened DNS Manager snap-in from the left pane, expand the server name for
the DNS server and then expand "Forward Lookup Zones".
From the expanded list, right-click each zone and then click "Properties".
In the "Properties" dialog box for the zone, click the "WINS" tab.
Uncheck the "Use WINS forward" lookup check box.
Click "OK".

## 1.44 WDNS-22-000050 The Windows DNS Server must use DNSSEC data within queries to confirm data integrity to DNS resolvers. (Manual)

Level: CAT II

Sign or re-sign the hosted zone(s) on the DNS server being validated.
Log on to the Windows DNS Server using the account designated as Administrator or
DNS Administrator.
Press the Windows key + R and execute "dnsmgmt.msc".
On the opened DNS Manager snap-in from the left pane, expand the server name for
the DNS server and then expand "Forward Lookup Zones".
From the expanded list, right-click to select the zone (repeat for each hosted zone),
point to DNSSEC, and then click "Sign the Zone" using either approved saved
parameters or approved custom parameters.

## 1.45 WDNS-22-000051 The Windows DNS Server must be configured with the Delegation Signer (DS) Resource Records (RR) carrying the signature for the RR that contains the public key of the child zone. (Manual)

Level: CAT II

Sign or re-sign the hosted zone(s) on the DNS server being validated.
Log on to the Windows DNS Server using the account designated as Administrator or
DNS Administrator.
Press the Windows key + R and execute "dnsmgmt.msc".
On the opened DNS Manager snap-in from the left pane, expand the server name for
the DNS server and then expand "Forward Lookup Zones".
From the expanded list, right-click to select the zone (repeat for each hosted zone),
point to DNSSEC, and then click "Sign the Zone" using either approved saved
parameters or approved custom parameters.

## 1.46 WDNS-22-000052 The Windows DNS Server must enforce approved authorizations between DNS servers using digital signatures in the Resource Record Set (RRSet). (Manual)

Level: CAT II

Sign or re-sign the hosted zone(s) on the DNS server being validated.
Log on to the DNS server using the Domain Admin or Enterprise Admin account or
Local Administrator account.
Press the Windows key + R and execute "dnsmgmt.msc".
On the opened DNS Manager snap-in from the left pane, expand the server name for
the DNS server and then expand "Forward Lookup Zones".
From the expanded list, click to select the zone.
Right-click the zone (repeat for each hosted zone), point to DNSSEC, and then click
"Sign the Zone" using either approved saved parameters or approved custom
parameters.

## 1.47 WDNS-22-000053 The Name Resolution Policy Table (NRPT) must be configured in Group Policy to enforce clients to request DNSSEC validation for a domain. (Manual)

Level: CAT II

Implement this fix for configuring name resolvers, including DNS servers configured for
the caching role only.
On Domain Controller, on the Server Manager menu bar, click "Tools" and then click
"Group Policy Management".
In the Group Policy Management console tree, under Domains \>\> domainname \>\>
Group Policy Objects, right-click "Default Domain Policy" and then click "Edit".
In the Group Policy Management Editor console tree, navigate to

```text
Computer Configuration >> Policies >> Windows Settings >> Name Resolution Policy.
```

In the details pane, under "Create Rules" and "to which part of the namespace does this
rule apply", choose "Suffix" from the drop-down list and type "domain.mil" next to
"Suffix".
On the "DNSSEC" tab, select "Enable DNSSEC" in this rule check box and then under
"Validation", select the check box for "Require DNS clients to check that name and
address data has been validated by the DNS server".
In the bottom right corner, click "Create" and then verify that a rule for domain.mil was
added under the NRPT.
Click "Apply" and then close the Group Policy Management Editor.
Open a Windows PowerShell prompt and enter the following commands:
gpupdate /force
get-dnsclientnrptpolicy
In the results, select "True" for the "DnsSecValidationRequired" setting for the
domain.mil namespace.

## 1.48 WDNS-22-000054 The Windows DNS Server must be configured to validate an authentication chain of parent and child domains via response data. (Manual)

Level: CAT II

A DS record must be added manually or imported.
The DSSET is automatically added as a file to the Key primary when a zone is signed.
This file can be used with the "Import-DnsServerResourceRecordDS" cmdlet to import
DS records to the parent zone.
Example:
PS C:\> Import-DnsServerResourceRecordDS -ZoneName adatum.com -DSSetFile
"c:\windows\system32\dns\dsset-corp.adatum.com"

## 1.49 WDNS-22-000055 Trust anchors must be exported from authoritative Windows DNS Servers and distributed to validating Windows DNS Servers. (Manual)

Level: CAT II

Log onto the primary DNS server and click Windows Explorer on the taskbar.
Navigate to C:\Windows\System32, right-click the DNS folder, point to "Share with", and
then click "Advanced sharing".
In the "DNS Properties" dialog box, click "Advanced Sharing", select the "Share this
folder" check box, verify the Share name is "DNS", and then click "OK".
Click "Close" and then close Windows Explorer.
Log on to each of the validating Windows DNS Servers.
In the DNS Manager console tree, navigate to the "Trust Points" folder.
Right-click "Trust Points", point to "Import", and then click "DNSKEY".
In the "Import DNSKEY" dialog box, type \primaryhost\dns\keyset-domain.mil (where
primaryhost represent the FQDN of the Primary DNS Server and domain.mil represents
the zone or zones).
Click "OK".

## 1.50 WDNS-22-000056 Automatic Update of Trust Anchors must be enabled on key rollover. (Manual)

Level: CAT II

Log on to the DNS server using the Domain Admin or Enterprise Admin account or
Local Administrator account.
If not automatically started, initialize the Server Manager window by clicking its icon
from the bottom left corner of the screen.
Once the Server Manager window is initialized, from the left pane, click to select the
DNS category.
From the right pane, under the "SERVERS" section, right-click the DNS server.
From the context menu that appears, click "DNS Manager".
On the opened DNS Manager snap-in from the left pane, expand the server name and
then expand "Forward Lookup Zones".
From the expanded list, click to select and then right-click the zone name.
From the displayed context menu, click DNSSEC \>\> Properties.
Click the "KSK" tab.
For each KSK that is listed under key signing keys (KSKs), click the KSK, click "Edit",
and in the "Key Rollover" section, select the "Enable automatic rollover" check box.

## 1.51 WDNS-22-000057 The Windows DNS secondary servers must request data origin authentication verification from the primary server when requesting name/address resolution. (Manual)

Level: CAT II

Sign or re-sign the hosted zone(s) on the DNS server being validated.
Log on to the DNS server using the Domain Admin or Enterprise Admin account or
Local Administrator account.
Press the Windows key + R and execute "dnsmgmt.msc".
On the opened DNS Manager snap-in from the left pane, expand the server name for
the DNS server and then expand "Forward Lookup Zones".
From the expanded list, right-click to select the zone (repeat for each hosted zone),
point to DNSSEC, and then click "Sign the Zone" using either approved saved
parameters or approved custom parameters.

## 1.52 WDNS-22-000058 The Windows DNS secondary server must request data integrity verification from the primary server when requesting name/address resolution. (Manual)

Level: CAT II

Sign or re-sign the hosted zone(s) on the DNS server being validated.
Log on to the Windows DNS Server using the account designated as Administrator or
DNS Administrator.
Press the Windows key + R and execute "dnsmgmt.msc".
On the opened DNS Manager snap-in from the left pane, expand the server name for
the DNS server and then expand "Forward Lookup Zones".
From the expanded list, right-click to select the zone (repeat for each hosted zone),
point to DNSSEC, and then click "Sign the Zone" using either approved saved
parameters or approved custom parameters.

## 1.53 WDNS-22-000059 The Windows DNS secondary server must validate data integrity verification on the name/address resolution responses received from primary name servers. (Manual)

Level: CAT II

Sign or re-sign the hosted zone(s) on the DNS server being validated.
Log on to the Windows DNS Server using the account designated as Administrator or
DNS Administrator.
Press the Windows key + R and execute "dnsmgmt.msc".
On the opened DNS Manager snap-in from the left pane, expand the server name for
the DNS server and then expand "Forward Lookup Zones".
From the expanded list, right-click to select the zone (repeat for each hosted zone),
point to DNSSEC, and then click "Sign the Zone" using either approved saved
parameters or approved custom parameters.

## 1.54 WDNS-22-000060 The Windows DNS secondary server must validate data origin verification authentication on the name/address resolution responses received from primary name servers. (Manual)

Level: CAT II

Sign or re-sign the hosted zone(s) on the DNS server being validated.
Log on to the Windows DNS Server using the account designated as Administrator or
DNS Administrator.
Press the Windows key + R and execute "dnsmgmt.msc".
On the opened DNS Manager snap-in from the left pane, expand the server name for
the DNS server and then expand "Forward Lookup Zones".
From the expanded list, right-click to select the zone (repeat for each hosted zone),
point to DNSSEC, and then click "Sign the Zone" using either approved saved
parameters or approved custom parameters.

## 1.55 WDNS-22-000061 The Windows DNS Server must protect the authenticity of zone transfers via transaction signing. (Manual)

Level: CAT II

Complete the following procedures twice for each pair of name servers.
Create a rule for UDP connections and then create a rule for TCP connections.
Refer to the Microsoft Windows Server DNS Overview.pdf for Microsoft links for this
procedure.
Log on to the DNS server using the Domain Admin or Enterprise Admin account or
Local Administrator account.
Press the Windows key + R and execute "gpme.msc" to open the Group Policy
Management feature.
In the "Browse for Group Policy Object" dialog box, double-click "Domain
Controllers.domain.com".
Click "Default Domain Controllers Policy" and click "OK".
In the console tree, open Computer Configuration\Policies\Windows Settings\Security
Settings\Windows Defender Firewall with Advanced Security\Windows Defender
Firewall with Advanced Security - Local Group Policy Object.
Right-click "Connection Security Rules" and select "New".
For "Rule Type", select the "Server-to-server" radio button and click "Next".
For Endpoint 1 and Endpoint 2, select "These IP addresses:" and add the IP addresses
of all DNS servers. Click "Next".
For "Requirements", select "Request authentication for inbound and outbound
connections" and click "Next".
For "Authentication Method", select Computer certificate and from the "Signing
Algorithm:" drop-down, select "RSA (default)".
From the "Certificate store type:" drop-down, select "Root CA (default).
From "CA name:", click "Browse" and select the certificate generated by the internally
managed server performing the AD CS role. Click "Next".
On "Profile", accept the default selections and click "Next".
On "Name", enter a name applicable to the rule's function (i.e., DNSSEC UDP).
Click "Finish".

## 1.56 WDNS-22-000062 The Windows DNS Server must protect the authenticity of dynamic updates via transaction signing. (Manual)

Level: CAT I

Sign or re-sign the hosted zone(s) on the DNS server being validated.
Log on to the Windows DNS Server using the account designated as Administrator or
DNS Administrator.
If not automatically started, initialize the Server Manager window by clicking its icon
from the bottom left corner of the screen.
Once the Server Manager window is initialized, from the left pane, click to select the
DNS category.
From the right pane, under the "SERVERS" section, right-click the DNS server.
From the context menu that appears, click "DNS Manager".
In the DNS Manager console tree on the DNS server being validated, navigate to
"Forward Lookup Zones".
Right-click the zone (repeat for each hosted zone), point to DNSSEC, and then click
"Sign the Zone" using either approved saved parameters or approved custom
parameters.

## 1.57 WDNS-22-000063 The Windows DNS Server must protect the authenticity of query responses via DNSSEC. (Manual)

Level: CAT II

Sign or re-sign the hosted zone(s) on the DNS server being validated.
In the DNS Manager console tree on the DNS server being validated, navigate to
"Forward Lookup Zones".
Right-click the zone (repeat for each hosted zone), point to DNSSEC, and then click
"Sign the Zone" using either saved parameters or custom parameters.

## 1.58 WDNS-22-000064 The Windows DNS Server must use an approved DOD PKI certificate authority. (Manual)

Level: CAT II

Complete the following procedures twice for each pair of name servers.
Create a rule for UDP connections and then create a rule for TCP connections.
Refer to the Microsoft Windows Server DNS Overview.pdf for Microsoft links for this
procedure.
Log on to the DNS server using the Domain Admin or Enterprise Admin account or
Local Administrator account.
Press the Windows key + R and execute "gpme.msc" to open the Group Policy
Management feature.
In the "Browse for Group Policy Object" dialog box, double-click "Domain
Controllers.domain.com".
Click "Default Domain Controllers Policy" and click "OK".
In the console tree, open Computer Configuration\Policies\Windows Settings\Security
Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced
Security - LDAP.
Right-click "Connection Security Rules" and select "New".
For "Rule Type", select the "Server-to-server" radio button and click "Next".
For Endpoint 1 and Endpoint 2, select "These IP addresses:" and add the IP addresses
of all DNS servers. Click "Next".
For "Requirements", select "Request authentication for inbound and outbound
connections" and click "Next".
For "Authentication Method", select Computer certificate and from the "Signing
Algorithm:" drop-down, select "RSA (default)".
From the "Certificate store type:" drop-down, select "Root CA (default)".
From the "CA name:", click "Browse" and select the certificate generated by the
internally managed server performing the AD CS role. Click "Next".
On "Profile", accept the default selections and click "Next".
On "Name", enter a name applicable to the rule's function (i.e., DNSSEC UDP).
Click "Finish".

## 1.59 WDNS-22-000065 The Windows DNS Server must protect secret/private cryptographic keys while at rest. (Manual)

Level: CAT II

To ensure the cryptographic keys are protected after being backed up to tape or other
medium, develop a backup policy that includes the protection of backup date at or
above the level as the DNS server.

## 1.60 WDNS-22-000066 The Windows DNS Server must only contain zone records that have been validated annually. (Manual)

Level: CAT II

Create a separate database to maintain record documentation for non-AD-integrated
zones.
Develop a procedure to validate annually all zone information on the DNS server
against the separately maintained database.
Log on to the DNS server using the Domain Admin or Enterprise Admin account or
Local Administrator account.
Press the Windows key + R and execute "dnsmgmt.msc".
On the opened DNS Manager snap-in from the left pane, expand the server name for
the DNS server and then expand "Forward Lookup Zones".
From the expanded list, click to select the zone.
Select the zone records that have not been validated in more than a year and
revalidate.

## 1.61 WDNS-22-000067 The Windows DNS Server must restrict individuals from using it for launching denial-of-service (DoS) attacks against other information systems. (Manual)

Level: CAT II

Configure the policy value for

```text
Computer Configuration >> Windows Settings >> Security Settings >> Local Policies >> User Rights Assignment >> Allow log on through Remote Desktop Services to include only the following accounts or groups:
```

Administrators
Configure the policy value for

```text
Computer Configuration >> Windows Settings >> Security Settings >> Local Policies >> User Rights Assignment >> Deny access to this computer from the network to include the following:
```

Guests Group
Configure the policy value for

```text
Computer Configuration >> Windows Settings >> Security Settings >> Local Policies >> User Rights Assignment >> Deny log on locally to include the following:
```

Guests Group

## 1.62 WDNS-22-000068 The Windows DNS Server must use DNS Notify to prevent denial of service (DoS) through increase in workload. (Manual)

Level: CAT II

Log on to the DNS server using the Domain Admin or Enterprise Admin account or
Local Administrator account.
Press the Windows key + R and execute "dnsmgmt.msc".
On the opened DNS Manager snap-in from the left pane, expand the server name for
the DNS server and then expand "Forward Lookup Zones".
From the expanded list, click to select the zone.
In the list of hosts, review the NS records. Determine if any of the hosts listed as NS
records are non-AD-integrated servers.
If the DNS server hosts only AD-integrated zones and no non-AD-integrated DNS
servers are acting as secondary DNS servers for the zones, this is not applicable.
For a non-AD-integrated DNS server, log on to the DNS server using the Domain Admin
or Enterprise Admin account or Local Administrator account.
On the opened DNS Manager snap-in from the left pane, expand the server name and
then expand "Forward Lookup Zones".
From the expanded list, click to select and then right-click the zone name.
From the displayed context menu, click the "Properties" option.
On the opened zone's properties box, go to the "Zone Transfers" tab.
On the displayed interface, determine if the "Allow zone transfers" check box is
selected.
If the "Allow zone transfers" check box is selected, click the "Notify" button and enable
Notify to the non-AD-integrated DNS servers.

## 1.63 WDNS-22-000069 The Windows DNS Server must protect the integrity of transmitted information. (Manual)

Level: CAT I

Sign or re-sign the hosted zone(s) on the DNS server being validated.
Log on to the Windows DNS Server using the account designated as Administrator or
DNS Administrator.
Press the Windows key + R and execute "dnsmgmt.msc".
On the opened DNS Manager snap-in from the left pane, expand the server name for
the DNS server and then expand "Forward Lookup Zones".
From the expanded list, right-click to select the zone (repeat for each hosted zone),
point to DNSSEC, and then click "Sign the Zone" using either approved saved
parameters or approved custom parameters.

## 1.64 WDNS-22-000070 The Windows DNS Server must maintain the integrity of information during preparation for transmission. (Manual)

Level: CAT II

Sign or re-sign the hosted zone(s) on the DNS server being validated.
Log on to the Windows DNS Server using the account designated as Administrator or
DNS Administrator.
Press the Windows key + R and execute "dnsmgmt.msc".
On the opened DNS Manager snap-in from the left pane, expand the server name for
the DNS server, and then expand "Forward Lookup Zones".
From the expanded list, right-click to select the zone (repeat for each hosted zone),
point to DNSSEC, and then click "Sign the Zone" using either approved saved
parameters or approved custom parameters.

## 1.65 WDNS-22-000071 The Windows DNS Server must maintain the integrity of information during reception. (Manual)

Level: CAT II

Sign or re-sign the hosted zone(s) on the DNS server being validated.
Log on to the Windows DNS Server using the Domain Admin or Enterprise Admin
account.
Press the Windows key + R and execute "dnsmgmt.msc".
On the opened DNS Manager snap-in from the left pane, expand the server name for
the DNS server, and then expand "Forward Lookup Zones".
From the expanded list, right-click to select the zone (repeat for each hosted zone),
point to DNSSEC, and then click "Sign the Zone" using either approved saved
parameters or approved custom parameters.

## 1.66 WDNS-22-000072 The Windows DNS Server must implement NIST FIPS-validated cryptography for provisioning digital signatures, generating cryptographic hashes, and protecting unclassified information requiring confidentiality. (Manual)

Level: CAT II

Sign or re-sign, the hosted zone(s) on the DNS server being validated.
Log on to the DNS server using the Domain Admin or Enterprise Admin account or
Local Administrator account.
Press the Windows key + R and execute "dnsmgmt.msc".
On the opened DNS Manager snap-in from the left pane, expand the server name for
the DNS server and then expand "Forward Lookup Zones".
From the expanded list, right-click to select the zone (repeat for each hosted zone),
point to DNSSEC, and then click "Sign the Zone", using either approved saved
parameters or approved custom parameters.

## 1.67 WDNS-22-000073 The Windows DNS Server must be configured to only allow zone information that reflects the environment for which it is authoritative, including IP ranges and IP versions. (Manual)

Level: CAT II

Log on to the DNS server using the Domain Admin or Enterprise Admin account or
Local Administrator account.
If not automatically started, initialize the "Server Manager" window by clicking its icon
from the bottom left corner of the screen.
Once the "Server Manager" window is initialized, from the left pane, click to select the
DNS category.
From the right pane, under the "SERVERS" section, right-click the DNS server.
From the context menu that appears, click "DNS Manager".
On the opened DNS Manager snap-in from the left pane, expand the server name and
then expand "Forward Lookup Zones".
Remove any zone information that is not part of the environment.

## 1.68 WDNS-22-000074 The Windows DNS Server must follow procedures to re-role a secondary name server as the primary name server if the primary name server permanently loses functionality. (Manual)

Level: CAT II

AD-integrated DNS servers will handle the promotion of a secondary DNS server when
a primary DNS server loses functionality.
Develop, test, and implement documented procedures to re-role a non-AD-integrated
secondary name server to a master name server role if a master name server loses
functionality.

## 1.69 WDNS-22-000075 The DNS Name Server software must be configured to refuse queries for its version information. (Manual)

Level: CAT II

To disable the version being returned in queries, execute the following command:
dnscmd /config /EnableVersionQuery 0

## 1.70 WDNS-22-000076 The HINFO, RP, TXT, and LOC RR types must not be used in the zone SOA. (Manual)

Level: CAT II

Log on to the DNS server using the Domain Admin or Enterprise Admin account or
Local Administrator account.
Press the Windows key + R and execute "dnsmgmt.msc".
On the opened DNS Manager snap-in from the left pane, expand the server name for
the DNS server and then expand "Forward Lookup Zones".
From the expanded list, click to select the zone.
Remove all HINFO, RP, TXT, and LOC RRs from all zones hosted by the DNS server.

## 1.71 WDNS-22-000077 The Windows DNS Server must, when a component failure is detected, activate a notification to the system administrator. (Manual)

Level: CAT II

Implement a third-party monitoring system to detect and notify the system administrator
upon component failure or, at a minimum, document and implement a procedure to
review the diagnostic logs on a routine basis every day.

## 1.72 WDNS-22-000078 The Windows DNS Server must verify the correct operation of security functions upon startup and/or restart, upon command by a user with privileged access, and/or every 30 days. (Manual)

Level: CAT II

Sign or re-sign the hosted zone(s) on the DNS server being validated.
Log on to the DNS server using the Domain Admin or Enterprise Admin account or
Local Administrator account.
Press the Windows key + R and execute "dnsmgmt.msc".
On the opened DNS Manager snap-in from the left pane, expand the server name for
the DNS server and then expand "Forward Lookup Zones".
From the expanded list, right-click to select the zone (repeat for each hosted zone),
point to DNSSEC, and then click "Sign the Zone" using either approved saved
parameters or approved custom parameters.

## 1.73 WDNS-22-000079 The Windows DNS Server must verify the correct operation of security functions upon system startup and/or restart, upon command by a user with privileged access, and/or every 30 days. (Manual)

Level: CAT II

Install an approved DOD system monitoring solution.

## 1.74 WDNS-22-000080 The Windows DNS Server must log the event and notify the system administrator when anomalies in the operation of the signed zone transfers are discovered. (Manual)

Level: CAT II

Implement a third-party monitoring system to detect and notify the ISSO/ISSM/DNS
administrator if functionality of DNSSEC/TSIG has been removed or broken or, at a
minimum, document and implement a procedure to review the diagnostic logs on a
routine basis every day.

## 1.75 WDNS-22-000081 The Windows DNS Server must be configured to notify the information system security officer (ISSO), information system security manager (ISSM), or DNS administrator when functionality of DNSSEC/TSIG has been removed or broken. (Manual)

Level: CAT II

Implement a third-party monitoring system to detect and notify the ISSO/ISSM/DNS
administrator if functionality of Secure Updates has been removed or broken or, at a
minimum, document and implement a procedure to review the diagnostic logs on a
routine basis every day.

## 1.76 WDNS-22-000090 A unique Transaction Signature (TSIG) key must be generated for each pair of communicating hosts. (Manual)

Level: CAT II

Regenerate a unique TSIG key for each pair of communicating hosts within the DNS
architecture.

## 1.77 WDNS-22-000092 The DNS server implementation must employ strong authenticators in the establishment of nonlocal maintenance and diagnostic sessions. (Manual)

Level: CAT II

Configure the DNS system to use multifactor authentication for nonlocal access for
maintenance and diagnostics.

## 1.78 WDNS-22-000094 In the event of a system failure, the Windows DNS Server must preserve any information necessary to determine cause of failure and any information necessary to return to operations with least disruption to mission processes. (Manual)

Level: CAT II

Configure the policy value for

```text
Computer Configuration >> Windows Settings >> Security Settings >> Advanced Audit Policy Configuration >> System Audit Policies >> Object Access >> Audit File System with "Failure"
```

selected.

## 1.79 WDNS-22-000102 The DNS Name Server software must run with restricted privileges. (Manual)

Level: CAT II

Configure the permissions of the account being used to run the DNS software to have
the least privileges required to run the DNS software.

## 1.80 WDNS-22-000107 The private keys corresponding to both the zone signing key (ZSK) and the key signing key (KSK) must not be kept on the DNSSEC-aware primary authoritative name server when the name server does not support dynamic updates. (Manual)

Level: CAT II

Store the private keys of the ZSK and KSK offline in an encrypted file system.

## 1.81 WDNS-22-000115 The Windows DNS Server audit records must be backed up at least every seven days onto a different system or system component than the system or component being audited. (Manual)

Level: CAT II

Document and implement a backup policy to back up the DNS server's audit records at
least every seven days.

## 1.82 WDNS-22-000119 In a split DNS configuration, where separate name servers are used between the external and internal networks, the internal name server must be configured to not be reachable from outside resolvers. (Manual)

Level: CAT II

Configure the internal DNS server's firewall policy, or the network firewall, to block
queries from external hosts.

## 1.83 WDNS-22-000120 Windows DNS response rate limiting (RRL) must be enabled. (Manual)

Level: CAT II

As an administrator, run PowerShell and enter the command "Set-
DnsServerResponseRateLimiting" to apply default values or "Set-
DnsServerResponseRateLimiting -WindowInSec 7 -LeakRate 4 -TruncateRate 3 -
ErrorsPerSec 8 -ResponsesPerSec 8".
These settings are just an example. For more information, go to:
https://learn.microsoft.com/en-us/powershell/module/dnsserver/set-
dnsserverresponseratelimiting?view=windowsserver2022-ps
