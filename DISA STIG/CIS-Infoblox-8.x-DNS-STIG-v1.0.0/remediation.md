# Remediation steps - CIS Infoblox 8.x DNS STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 IDNS-8X-100001 Infoblox systems that perform zone transfers to non-Grid DNS service members must limit the number of concurrent sessions for zone transfers. (Manual)

Level: CAT II

1. Navigate to Data Management \>\> DNS \>\> Members tab.
2. Click "Edit" to review each member with the DNS service status of "Running".
3. Toggle Advanced Mode and select General \>\> Advanced tab.
4. Configure both inbound and outbound zone transfer to appropriate values.
5. When complete, click "Save & Close" to save the changes and exit the
"Properties" screen.
6. Perform a service restart if necessary.

## 1.2 IDNS-8X-100002 The Infoblox system must limit the number of concurrent client connections to the number of allowed dynamic update clients. (Manual)

Level: CAT II

Infoblox can be configured in two ways to limit DDNS client updates. Refer to the
Administrator Guide for detailed instructions if necessary.
1. For clients that support GSS-TSIG, navigate to Data Management \>\> DNS \>\>
Members tab.
2. a. Review each server with the DNS service enabled. Select each server, click
"Edit", toggle Advanced Mode, and select GSS-TSIG.
3. b. Configure the option "Enable GSS-TSIG authentication of clients".
4. c. Upload the required keys.
5. For clients that do not support GSS-TSIG, navigate to Data Management \>\>
DNS \>\> Members tab.
6. a. Review each server with the DNS service enabled.
7. b. Select each server and click "Edit".
8. c. Select the "Updates" tab. Enable an existing Named ACL or configure a new
set of ACEs to limit client DDNS.
9. When complete, click "Save & Close" to save the changes and exit the
"Properties" screen.
10. Perform a service restart if necessary.

## 1.3 IDNS-8X-200001 The Infoblox DNS service member must not reveal sensitive information to an attacker. This includes Host Information (HINFO), Responsible Person (RP), Location (LOC) resource, and sensitive text string resource (TXT) record data. (Manual)

Level: CAT II

Fix external DNS zone data and verify there are no HINFO, LOC, RP, or TXT RRs that
disclose any information that can be used for malicious purposes.
1. Navigate to Data Management \>\> DNS \>\> Zones.
2. Select and edit the zone identified during the Check.
3. Select the RR, and click "Delete" to remove the record.
Changing the value of MNAME in the SOA record.
1. Navigate to Data Management \>\> DNS \>\> Zones.
2. Select and the external zone identified during the Check.
3. Select the SOA record and edit.
4. Change the value of primary name server (MNAME) to an arbitrary value.

## 1.4 IDNS-8X-300002 The Infoblox system audit records must be backed up at least every seven days onto a different system or system component than the system or component being audited. (Manual)

Level: CAT II

1. Navigate to Grid \>\> Grid Manager \>\> Grid Properties, or System \>\> System
Manager \>\> System Properties if using a stand-alone configuration.
2. Select the "Monitoring" tab. Enable "Log to External Syslog Servers" and
configure an "External Syslog Server".
3. Enable the checkbox "Copy Audit Log Message to Syslog".
4. When complete, click "Save & Close" to save the changes and exit the
"Properties" screen.
5. Perform a service restart if necessary.
6. Review Infoblox audit records on the remote SYSLOG server to validate
operation.

## 1.5 IDNS-8X-400001 All authoritative DNS service members for a zone must be geographically dispersed. (Manual)

Level: CAT II

Configure the authoritative DNS service members to be geographically dispersed.
Most optimal to least optimal (to provide context):
• DNS service members are located on different continents.
• DNS service members are located on the same continent, with greatest possible
geographic dispersity.
• DNS service members are located in different states/provinces.
• DNS service members are located in different cities.
• DNS service members are located in different buildings.
• DNS service members are located in different data centers.
• DNS service members are located at opposite ends of the same data center.
• If moving DNS service members is not feasible, reconfigure one of the co-located
service members to be a hidden primary.

## 1.6 IDNS-8X-400002 Recursion must be disabled on Infoblox DNS service members that are configured as External Authoritative DNS service members. (Manual)

Level: CAT II

In a split DNS configuration with separate External and Internal DNS servers, verify on
the External DNS member:
1. Navigate to Data Management \>\> DNS \>\> Members tab.
2. Select each grid member configured in an authoritative role and click "Edit".
3. Review the "Queries" tab.
4. Verify that "Allow Recursion" is not enabled.
5. When complete, click "Cancel" to exit the "Properties" screen.

## 1.7 IDNS-8X-400003 The validity period for the Resource Record Signatures (RRSIGs) covering a zone's DNSKEY RRSet must be no less than two days and no more than one week. (Manual)

Level: CAT II

1. Navigate to Data Management \>\> DNS \>\> Grid DNS properties.
2. Toggle Advanced Mode, click on the "DNSSEC" tab, and edit the "Signature
Validity" setting to a period between two days and one week.
3. When complete, click "Save & Close" to save the changes and exit the
"Properties" screen.
4. Any zones that used an incorrect value should perform a ZSK rollover to update
the inception and expiration dates with the new value.
5. Navigate to Data Management \>\> DNS and select the "Zones" tab.
6. Using the zone selection check boxes and the DNSSEC drop-down menu, select
"Rollover Zone-Signing Key".
7. When prompted, select "Roll Over".
8. Perform a service restart if necessary.

## 1.8 IDNS-8X-400004 NSEC3 must be used for all DNSSEC signed zones. (Manual)

Level: CAT II

1. Navigate to Data Management \>\> DNS \>\> Grid DNS Properties.
2. Toggle Advanced Mode and edit the "DNSSEC" tab.
3. Ensure "Resource Record Type for Nonexistent Proof" is set to NSEC3.
4. Re-sign all DNSSEC zones that previously used NSEC.

## 1.9 IDNS-8X-400005 The Infoblox DNS service member must be configured so that each DNS service member record in a zone file points to an active DNS service member authoritative for the domain specified in that record. (Manual)

Level: CAT II

1. Navigate to Data Management \>\> DNS \>\> Zones.
2. Select and edit the zones containing incorrect NS record configurations.
3. Select the "Name Servers" tab.
4. If the option "Use this DNS Name Server Group" is active, note the group name
used. Click "Cancel" and select the "DNS Name Server Groups" tab to edit the
DNS Name Server group.
5. Remove or update any incorrect NS records or DNS service member
configuration.
6. If the option "Use this set of name servers" is active, remove or update any
incorrect NS records or DNS service member configuration.
7. When complete, click "Save & Close" to save the changes and exit the
"Properties" screen.
8. Perform a service restart if necessary.

## 1.10 IDNS-8X-400006 All authoritative DNS service members for a zone must be located on different network segments. (Manual)

Level: CAT II

1. Navigate to Data Management \>\> DNS \>\> Zones.
2. Review zone settings by selecting each zone and reviewing the "DNS Name
Server" tab to ensure all DNS service members are located on different network
segments.

## 1.11 IDNS-8X-400007 All authoritative DNS service members for a zone must have the same version of zone information. (Manual)

Level: CAT II

Serial numbers are updated automatically when changes are made to a zone through
the Infoblox Grid, as well as through the notify process for external DNS service
members. If a serial number mismatch is discovered, troubleshooting of both server
configurations and network will be required. Protocol configuration issues will be logged
in the Infoblox Grid Members SYSLOG.
1. Navigate to Administration \>\> Logs \>\> Syslog.
2. Infoblox Grid Members can be selected using the drop-down menu.
3. Stand-alone systems will not display a drop-down menu; the log data will be
displayed automatically.
4. Review the SYSLOG data and resolve the issue that is preventing updates.

## 1.12 IDNS-8X-400008 An External authoritative DNS service member must be configured to enable DNSSEC resource records. (Manual)

Level: CAT II

DNSSEC must be enabled prior to zone signing.
1. Enable by navigating to Data Management \>\> DNS \>\> Grid DNS properties.
2. Toggle Advanced Mode and click on the "DNSSEC" tab.
3. Enable the "Enable DNSSEC" option.
4. When complete, click "Save & Close" to save the changes and exit the
"Properties" screen.
5. Perform a service restart if necessary.

## 1.13 IDNS-8X-400009 The digital signature algorithm used for DNSSEC-enabled zones must be FIPS-compatible. (Manual)

Level: CAT I

1. Navigate to Data Management \>\> DNS \>\> Grid DNS properties.
2. Toggle Advanced Mode and click the "DNSSEC" tab.
3. Follow manual key rollover procedures and update all noncompliant KSKs and
ZSKs to use FIPS-approved algorithms.
Current FIPS-approved algorithms for KSK and ZSK in order of least approved to most:
RSA/SHA-1 (to be deprecated by 31 December 2030) Customers should use a stronger
variant and move to that variant as soon as possible.
RSA/SHA-256
ECDSAP/SHA256

## 1.14 IDNS-8X-400010 For zones split between the external and internal sides of a network, the resource records (RRs) for the external hosts must be separate from the RRs for the internal hosts. (Manual)

Level: CAT II

1. Navigate to Data Management \>\> DNS \>\> Zones and review each zone.
2. Remove any RRs listed in the internal DNS service member configuration (DNS
view) that resolve for external hosts.
3. Remove any RRs listed in the external DNS service member configuration (DNS
view) that resolve to internal hosts.
4. For hosts intended to be accessed by both internal and external clients, configure
unique IP addresses in each of the internal and external DNS service members,
respective to their location.
5. The perimeter firewall, or other routing device, must be configured to perform
Network Address Translation to the true IP address of the destination.

## 1.15 IDNS-8X-400011 In a split DNS configuration, where separate DNS service members are used between the external and internal networks, the external DNS service member must be configured to not be reachable from inside resolvers. (Manual)

Level: CAT II

Navigate to Data Management \>\> DNS \>\> Members tab.
For External DNS resolvers in a Split DNS configuration:
1. Select the Grid member(s) identified as running the External DNS service and
click "Edit".
2. Under the Queries tab, enable and configure either an Access Control List (ACL)
or set of Access Control Entries (ACE) allowing external clients and denying
internal clients.
3. When complete, click "Save & Close" to save the changes and exit the
"Properties" screen.
4. Perform a service restart if necessary.
ACLs for External members should end with "Any" allow at the end after denying
internal networks.

## 1.16 IDNS-8X-400012 In a split DNS configuration, where separate DNS service members are used between the external and internal networks, the internal DNS service member must be configured to not be reachable from outside resolvers. (Manual)

Level: CAT II

Navigate to Data Management \>\> DNS \>\> Members tab.
For Internal DNS resolvers in a Split DNS configuration:
1. Select the Grid member(s) identified as running the DNS service and click "Edit".
2. Under the Queries tab, enable and configure either an Access Control List (ACL)
or set of Access Control Entries (ACE) allowing internal clients and denying
external clients .
3. When complete, click "Save & Close" to save the changes and exit the
"Properties" screen.
4. Perform a service restart if necessary.
ACLs for Internal members should end with "Any" deny at the end after allowing internal
networks.

## 1.17 IDNS-8X-400013 Primary authoritative DNS service members must be configured to only receive zone transfer requests from specified secondary DNS service members. (Manual)

Level: CAT II

1. Navigate to the Data Management \>\> DNS \>\> Zones tab.
2. Select the zone and click "Edit". Select the "Zone Transfers" tab and configure
access control (ACL or Access Control Entries [ACE]) on each grid member that
communicates with an external secondary.
3. When complete, click "Save & Close" to save the changes and exit the
"Properties" screen.
4. Perform a service restart if necessary.

## 1.18 IDNS-8X-400014 The Infoblox system must use a security policy that limits the propagation of access rights. (Manual)

Level: CAT II

1. Review the Infoblox Administrator Guide for comprehensive instructions if
necessary.
2. Navigate to Administration \>\> Administrators tab.
3. Edit the "Admins", "Groups", "Roles", "Permissions", and "Authentication Policy"
tabs and set to the desired permissions.

## 1.19 IDNS-8X-400015 The DNS implementation must implement internal/external role separation. (Manual)

Level: CAT II

DNS Views:
1. Navigate to Data Management \>\> DNS \>\> Members \>\> Edit Member \>\> Toggle
Advanced Mode \>\> DNS Views.
2. Modify the "Recursive Views Assigned to This Member."
3. When complete, click "Save & Close" to save the changes and exit the
"Properties" screen.
DNS Zones:
1. Navigate to Data Management \>\> DNS \>\> Zones. Select the appropriate view.
2. Verify zone data.

## 1.20 IDNS-8X-400016 The Infoblox DNS service member must use current and valid root DNS service members. (Manual)

Level: CAT II

1. Navigate to Data Management \>\> DNS \>\> Grid DNS Properties.
2. Toggle Advanced mode and select the "Root DNS service members" tab.
3. Use the radio button to select "Use custom root DNS service members" and
configure the desired root DNS service members.
4. When complete, click "Save & Close" to save the changes and exit the
"Properties" screen.
5. Perform a service restart if necessary.

## 1.21 IDNS-8X-400017 The Infoblox NIOS version must be at the appropriate version. (Manual)

Level: CAT II

Refer to the Infoblox NIOS Administrator Guide if necessary.
1. Log on to the Infoblox support portal and download the current approved Long
Term Support version of NIOS for Federal Systems.
2. Perform a Grid upgrade.

## 1.22 IDNS-8X-400018 The IP address for hidden master authoritative DNS service members must not appear in the DNS service members set in the zone database. (Manual)

Level: CAT II

For each zone that is not in compliance:
1. Navigate to Data Management \>\> DNS \>\> Zones.
2. Reconfigure the "Name Servers" tab and modify the Grid Master by selecting
"Stealth".
3. When complete, click "Save & Close" to save the changes and exit the
"Properties" screen.
4. Perform a service restart if necessary.

## 1.23 IDNS-8X-400019 The Infoblox system must be configured to respond to DNS traffic only. (Manual)

Level: CAT II

1. Navigate to Grid \>\> Grid Manager \>\> Services tab.
2. Click on each service that is running and review the Service Status of each
member.
3. Click on the member and select "Stop" to disable the unnecessary service.

## 1.24 IDNS-8X-400020 The Infoblox DNS service member must send outgoing DNS messages from a random port. (Manual)

Level: CAT II

1. Navigate to Data Management \>\> DNS \>\> Grid DNS Properties or System DNS
properties on a stand-alone system.
2. Toggle Advanced Mode and select General \>\> Advanced tab. Disable "Set static
source UDP port for queries (not recommended)" and "Set static source UDP
port for notify messages".
3. Navigate to Data Management \>\> DNS \>\> Members tab.
4. Review each Infoblox member with the DNS service enabled.
5. Select each server, click "Edit", toggle Advanced Mode, and select General \>\>
Advanced tab.
6. Locate the section labeled "Source port settings" and click "Override" to use the
Grid default values that disable static source ports.
7. When complete, click "Save & Close" to save the changes and exit the
"Properties" screen.
8. Perform a service restart if necessary.

## 1.25 IDNS-8X-400021 The private keys corresponding to both the Zone Signing Key (ZSK) and the Key Signing Key (KSK) must not be kept on the DNSSEC-aware primary authoritative DNS service member when the DNS service member does not support dynamic updates. (Manual)

Level: CAT I

For each zone that is not in compliance:
1. Navigate to Data Management \>\> DNS \>\> Zones.
2. Select and edit the zone.
3. Select the "DNS service members" tab and modify the Grid Master by selecting
"Stealth".
4. When complete, click "Save & Close" to save the changes and exit the
"Properties" screen.
5. Perform a service restart if necessary.

## 1.26 IDNS-8X-400022 CNAME records must not point to a zone with lesser security for more than six months. (Manual)

Level: CAT II

1. Navigate to Data Management \>\> DNS \>\> Zones.
2. Edit the zone containing CNAME records discovered during review of the Audit
Log.
3. Remove any zone-spanning CNAME records that have been active for more than
six months that resolve to anything other than fully qualified domain names for
glue records supporting zone delegations, CNAME records supporting a system
migration, or CNAME records that point to third-party Content Delivery Networks
(CDN) or cloud computing platforms with an AO-approved and documented
mission need.

## 1.27 IDNS-8X-400024 A secure out-of-band (OOB) network must be used for management of Infoblox Grid Members. (Manual)

Level: CAT I

1. Navigate to Grid \>\> Grid Manager \>\> Members tab.
2. Edit each member and configure the MGMT port on the "Network" tab and
enable VPN over MGMT on the "Advanced" portion of the "Network" tab.
3. Grid Masters and Grid Master candidates use the LAN1 port for communication
and should not allow any direct client access.

## 1.28 IDNS-8X-400023 The Infoblox system must use the security configuration settings based on DoD security configuration or implementation guidance, including STIGs, NSA configuration guides, CTOs, and DTMs. (Manual)

Level: CAT II

Review network architecture and system configuration to ensure use of a defense-in-
depth architecture that uses secure out-of-band management. Review system
configuration to ensure that all administrators are properly authorized for the functions
allowed through system rights.
1. Validate that both SRG and STIG DNS guidance is properly applied.
2. Navigate to Grid \>\> Grid Manager \>\> Services tab.
3. Click on each service that is running and review the "Service Status" of each
member.
4. Click on the member and select "Stop" to disable the unnecessary service.

## 1.29 IDNS-8X-400025 Infoblox systems must enforce current DoD password restrictions. (Manual)

Level: CAT I

1. Navigate to Grid \>\> Grid Manager \>\> Grid Properties, or System \>\> System
Manager \>\> System Properties if using a stand-alone configuration.
2. Select the "Password" tab.
3. Configure the system with appropriate values for password length, complexity,
and expiration requirements.

## 1.30 IDNS-8X-400026 Infoblox Grid configuration must be backed up on a regular basis. (Manual)

Level: CAT II

1. Navigate to Grid \>\> Grid Manager \>\> Members tab.
2. In the toolbar, click the drop-down menu for "Backup", "Schedule Backup".
Configure remote backup to TFTP, FTP, or SCP.
3. When complete, click "Save & Close" to save the changes and exit the
"Properties" screen.
4. Perform a service restart if necessary.
5. Review the existence of backup files on the remote system.

## 1.31 IDNS-8X-400027 The Infoblox system must display the approved DoD notice and consent banner. (Manual)

Level: CAT II

1. Navigate to Grid \>\> Grid Manager \>\> Grid Properties, or System \>\> System
Manager \>\> System Properties on a stand-alone system.
2. Toggle Advanced mode. Select "Security", "Advanced" tab.
3. Click "Enable Notice and Consent Banner".
4. Use the text box to enter the appropriate banner.
5. When complete, click "Save & Close" to save the changes and exit the
"Properties" screen.
6. Administrators should log out and close the web browser.
7. It may be necessary to clear the web browser cache for the banner to display or
update on a session opened shortly after reconfiguration.

## 1.32 IDNS-8X-400028 The Infoblox system must display the appropriate security classification information. (Manual)

Level: CAT II

1. Navigate to Grid \>\> Grid Manager \>\> Grid Properties, or System \>\> System
Manager \>\> System Properties if using a stand-alone configuration.
2. Select the "Security", "Advanced" tab. Click "Enable Security Banner".
3. Use the drop-down menus to select the Security Level and Security Level Color
appropriate for each level.
4. Additional text can be entered if required by DoD or local policy.
5. When complete, click "Save & Close" to save the changes and exit the
"Properties" screen.
6. Administrators should log out and close the web browser.
7. It may be necessary to clear the web browser cache for the banner to display or
update on a session opened shortly after reconfiguration.

## 1.33 IDNS-8X-400029 The Infoblox system must be configured in accordance with the security configuration settings based on DoD security configuration or implementation guidance, including STIGs, NSA configuration guides, CTOs, and DTMs. (Manual)

Level: CAT II

Review network architecture and system configuration to ensure use of a defense-in-
depth architecture that uses secure out-of-band management. Review system
configuration to ensure all administrators are properly authorized for the functions
allowed through system rights. Validate that both SRG and STIG DNS guidance is
properly applied.
1. Navigate to Grid \>\> Grid Manager \>\> Grid Properties, or System \>\> System
Manager \>\> System Properties if using a stand-alone configuration.
2. Select the "Services" tab.
3. Click on each service that is running and review the "Service Status" of each
member.
4. Click on the member and select "Stop" to disable the unnecessary service.

## 1.34 IDNS-8X-400030 The Infoblox system must present only approved TLS and SSL cipher suites. (Manual)

Level: CAT II

1. Close all existing HTTPS management sessions and log on to the Grid Master,
or the stand-alone system using the CLI.
2. Use the following command to display the status: "show ssl_tls_settings".
3. If the output shows "default", the system administrator must first override the
default settings to enable editing using the following command: "set
ssl_tls_settings override".
4. For each cipher suite to be disabled, use the following procedure. Identify the
numerical designation of the cipher suite using: "show ssl_tls_ciphers".
5. Use the following command to disable, replacing NNN with the appropriate
number: "set ssl_tls_ciphers disable NNN".
6. Repeat this procedure to disable unapproved cipher suites. The numerical list will
be reordered each time it is modified and requires careful validation.
7. In addition to specific cipher suites, a set of SSL/TLS protocols can also be
enabled or disabled as desired.
8. Review the output from "show ssl_tls_protocols" from the Check procedure.
9. Use the CLI command: "set ssl_tls_protocols disable TLSv1.0", to disable TLS
v1.0.
10. Use the CLI command: "set ssl_tls_protocols disable TLSv1.1", to disable TLS
v1.1.
11. Use the "show ssl_tls_settings" and show "ssl_tls_protocols" commands to
ensure compliance.
12. Using an approved web browser, verify functionality if protocol or TLS settings
were modified.
Refer to the Infoblox CLI Guide for additional information if necessary.

## 1.35 IDNS-8X-400031 An Infoblox DNS service member must strongly bind the identity of the DNS service member with the DNS information using DNSSEC. (Manual)

Level: CAT II

1. Navigate to Data Management \>\> DNS \>\> Grid DNS properties.
2. Toggle Advanced Mode and click on the "DNSSEC" tab.
3. Enable both "Enable DNSSEC" and "Enable DNSSEC validation".
4. When complete, click "Save & Close" to save the changes and exit the
"Properties" screen.
5. Perform a service restart if necessary.

## 1.36 IDNS-8X-400032 The Infoblox system must provide the means for authorized individuals to determine the identity of the source of the DNS service member-provided information. (Manual)

Level: CAT II

1. Navigate to Data Management \>\> DNS \>\> Grid DNS properties.
2. Toggle Advanced Mode and click on the "DNSSEC" tab.
3. Enable both "Enable DNSSEC" and "Enable DNSSEC validation".
4. When complete, click "Save & Close" to save the changes and exit the
"Properties" screen.
5. Perform a service restart if necessary.

## 1.37 IDNS-8X-400033 The Infoblox system must validate the binding of the other DNS service members' identity to the DNS information for a server-to-server transaction (e.g., zone transfer). (Manual)

Level: CAT II

It is important to verify that both the Infoblox and other DNS service member have the
identical TSIG configuration and time synchronization before starting this procedure.
1. Navigate to Data Management \>\> DNS \>\> Zones tab.
2. Select a zone and click "Edit". Click on "Zone Transfers" tab and click "Override"
for the "Allow Zone Transfers to" section.
3. Use the radio button to select "Set of ACEs" and the "Add" drop-down to
configure a TSIG key.
4. When complete, click "Save & Close" to save the changes and exit the
"Properties" screen.
5. Perform a service restart if necessary.
6. Verify zone transfers are operational after configuration of TSIG.

## 1.38 IDNS-8X-400034 The Infoblox system must send a notification in the event of an error when validating the binding of another DNS service member's identity to the DNS information. (Manual)

Level: CAT II

1. Navigate to Data Management \>\> DNS. Select "Grid DNS Properties".
2. Toggle Advanced Mode and review the "Logging" tab.
3. Enable the following categories using the check boxes:
4. client
5. config
6. database
7. dnssec
8. lame servers
9. network
10. notify
11. rate-limit
12. resolver
13. security
14. transfer-in
15. transfer-out
16. update
17. update-security
18. When complete, click "Save & Close" to save the changes and exit the
"Properties" screen.
19. Perform a service restart if necessary.

## 1.39 IDNS-8X-400035 The Infoblox DNS service member must provide data origin artifacts for internal name/address resolution queries. (Manual)

Level: CAT II

1. Navigate to Data Management \>\> DNS \>\> Grid DNS properties.
2. Toggle Advanced Mode and click on the "DNSSEC" tab.
3. Enable both "Enable DNSSEC" and "Enable DNSSEC validation".
4. When complete, click "Save & Close" to save the changes and exit the
"Properties" screen.
5. Perform a service restart if necessary.

## 1.40 IDNS-8X-400036 The Infoblox DNS service member must provide data integrity protection artifacts for internal name/address resolution queries. (Manual)

Level: CAT II

1. Navigate to Data Management \>\> DNS \>\> Grid DNS properties.
2. Toggle Advanced Mode and click on the "DNSSEC" tab.
3. Enable both "Enable DNSSEC" and "Enable DNSSEC validation".
4. When complete, click "Save & Close" to save the changes and exit the
"Properties" screen.
5. Perform a service restart if necessary.

## 1.41 IDNS-8X-400037 The Infoblox system must notify the system administrator when a component failure is detected. (Manual)

Level: CAT II

1. Navigate to Grid \>\> Grid Manager \>\> Grid Properties, or System \>\> System
Manager \>\> System Properties if using a stand-alone configuration.
2. Select the Monitoring tab.
3. Enable "Log to External Syslog Servers" using the check box.
4. Configure an "External Syslog Server".
5. When complete, click "Save & Close" to save the changes and exit the
"Properties" screen.
6. Perform a service restart if necessary.
7. Review the SYSLOG data on the remote SYSLOG server to validate operation.

## 1.42 IDNS-8X-400038 The Infoblox DNS service member implementation must follow procedures to promote a secondary DNS service member to the role of primary DNS service member in the event the current primary DNS service member permanently loses functionality. (Manual)

Level: CAT II

1. Refer to the Infoblox NIOS Administrator Guide, Chapters "Deploying a Grid",
and "Configuring DNS Zones", section "Assigning Zone Authority to DNS service
members", if necessary.
2. Configure a Grid Manager Candidate or define a local policy to promote a
secondary DNS service member.

## 1.43 IDNS-8X-400039 The Infoblox system must prohibit or restrict unapproved services, ports, and protocols. (Manual)

Level: CAT II

1. Navigate to Grid \>\> Grid Manager \>\> Grid Properties, or System \>\> System
Manager \>\> System Properties if using a stand-alone configuration.
2. Select the "Services" tab.
3. Select each available service at the top of the panel and review the service
status.
4. Click on the member and disable unnecessary services.

## 1.44 IDNS-8X-500001 The Infoblox system must require devices to reauthenticate for each zone transfer and dynamic update request connection attempt. (Manual)

Level: CAT II

Note that TSIG relies on both key and time synchronization. TSIG will fail if the local
clocks on both DNS service members are not synchronized.
1. Navigate to Data Management \>\> DNS \>\> Zones tab.
2. Select a zone and click "Edit". Click on the "Zone Transfers" tab and click
"Override" for the "Allow Zone Transfers to" section.
3. Use the radio button to select "Set of ACEs" and the "Add" drop-down to
configure a TSIG key.
4. It is important to verify that both the Infoblox and other DNS service member
have the identical TSIG configuration.
5. When complete, click "Save & Close" to save the changes and exit the
"Properties" screen.
6. Perform a service restart if necessary.
7. Verify zone transfers are operational after configuration of TSIG.

## 1.45 IDNS-8X-500002 When using third-party DNS servers for zone transfers, each DNS server must use TSIG to uniquely identify the other server. (Manual)

Level: CAT II

1. Navigate to Data Management \>\> DNS \>\> Zones tab.
2. Select a zone and click "Edit".
3. Click on the "Zone Transfers" tab and click "Override" for the "Allow Zone
Transfers to" section.
4. Use the radio button to select "Set of ACEs" and the "Add" drop-down to
configure a TSIG key.
5. Verify that both the Infoblox and other DNS service member have the identical
TSIG configuration.
6. Verify that both the Infoblox DNS service member and other non-Infoblox DNS
service member have time synchronized properly. Note that TSIG relies on both
key and time synchronization. TSIG will fail if the local clocks on both DNS
service appliances are not synchronized.
7. When complete, click "Save & Close" to save the changes and exit the
"Properties" screen.
8. Perform a service restart if necessary.
9. Verify zone transfers are operational after configuration of TSIG.

## 1.46 IDNS-8X-500003 The Infoblox DNS service member must authenticate to any external (non-Grid) DNS service members before responding to a server-to-server transaction. (Manual)

Level: CAT II

Note that TSIG relies on both key and time synchronization. TSIG will fail if the local
clocks on both DNS service appliances are not synchronized.
1. Navigate to the Data Management \>\> DNS \>\> Zones tab.
2. Select a zone and click "Edit". Click on the "Zone Transfers" tab and click
"Override" for the "Allow Zone Transfers to" section.
3. Use the radio button to select "Set of ACEs" and the "Add" drop-down to
configure a TSIG key.
4. It is important to verify that both the Infoblox and other DNS service member
have the identical TSIG configuration.
5. When complete, click "Save & Close" to save the changes and exit the
"Properties" screen.
6. Perform a service restart if necessary.
7. Verify zone transfers are operational after configuration of TSIG.

## 1.47 IDNS-8X-500004 The Infoblox DNS service member must authenticate another DNS service member before establishing a remote and/or network connection using bidirectional authentication that is cryptographically based. (Manual)

Level: CAT II

It is important to verify that both the Infoblox and other DNS service member have the
identical TSIG configuration and time synchronization before starting this procedure.
1. Navigate to the Data Management \>\> DNS \>\> Zones tab.
2. Select a zone and click "Edit". Click on the "Zone Transfers" tab and click
"Override" for the "Allow Zone Transfers to" section.
3. Use the radio button to select "Set of ACEs" and the "Add" drop-down to
configure a TSIG key.
4. When complete, click "Save & Close" to save the changes and exit the
"Properties" screen.
5. Perform a service restart if necessary.
6. Verify zone transfers are operational after configuration of TSIG.

## 1.48 IDNS-8X-500005 Infoblox systems that communicate with non-Grid DNS service members must use a unique Transaction Signature (TSIG). (Manual)

Level: CAT II

1. Navigate to Data Management \>\> DNS \>\> Zones tab.
2. Select a zone identified in the Check and click "Edit".
3. Click on the "Name Servers" tab and configure a unique TSIG key for each non-
Grid DNS service member, designated as type Ext.
4. Verify that the same TSIG key (Algorithm and Key Data) are configured on both
DNS service members.
5. Click on the "Zone Transfers" tab.
6. If the DNS service member configured above is not present, click "Override" for
the "Allow Zone Transfers to" section. Use the radio button to select "Set of
ACEs" and the "Add" drop-down to configure the DNS service member
configured above.
7. When complete, click "Save & Close" to save the changes and exit the
"Properties" screen.
8. Repeat for any other zones identified in the Check as noncompliant.
9. Perform a service restart if necessary.
10. Verify zone transfers are operational after configuration of TSIG.
Note: HMAC-SHA256 is the preferred algorithm to generate TSIG keys and should be
used unless the External DNS service member only supports HMAC-MD5.

## 1.49 IDNS-8X-500006 The Infoblox Grid Master must be configured as a stealth (hidden) domain DNS service member to protect the Key Signing Key (KSK) residing on it. (Manual)

Level: CAT I

1. Navigate to Data Management \>\> DNS \>\> Zones.
2. Select the zone, click "Edit", and select the "DNS service members" tab.
3. Mark the Grid Master as "Stealth".
4. If no other DNS service members are listed, one must be added before the
configuration can be valid.
5. When complete, click "Save & Close" to save the changes and exit the
"Properties" screen.
6. Perform a service restart if necessary.

## 1.50 IDNS-8X-500007 The Infoblox Grid Master must be configured as a stealth (hidden) domain DNS service member in order to protect the Zone Signing Key (ZSK) residing on it. (Manual)

Level: CAT I

1. Navigate to Data Management \>\> DNS \>\> Zones.
2. Select the zone, click "Edit", and select the "DNS service members" tab.
3. Mark the Grid Master as "Stealth".
4. If no other DNS service members are listed, one must be added before the
configuration can be valid.
5. When complete, click "Save & Close" to save the changes and exit the
"Properties" screen.
6. Perform a service restart if necessary.

## 1.51 IDNS-8X-600001 The Infoblox system must employ strong authenticators in the establishment of non-local maintenance and diagnostic sessions. (Manual)

Level: CAT II

Note: Refer to the Infoblox Administrator Guide for details on each type of
authentication server.
1. Navigate to Administration \>\> Authentication Server Groups.
2. Configure at least one remote authentication group (OCSP, TACACS+, RADIUS,
LDAP, or Active Directory).
3. Navigate to Administration \>\> Administrators \>\> Authentication Policy.
4. Configure the remote authentication source as primary by placing it at the top of
the list.
5. If necessary, move the Local User Database entry to the bottom of the list so it is
used last.
6. When complete, click "Save & Close" to save the changes and exit the
"Properties" screen.
7. Perform a service restart if necessary.

## 1.52 IDNS-8X-700001 The Infoblox DNS service member must implement NIST FIPS-validated cryptography for provisioning digital signatures, generating cryptographic hashes, and protecting unclassified information requiring confidentiality. (Manual)

Level: CAT I

Note: Ensure DNSSEC is configured to meet all other STIG requirements prior to
signing a zone to avoid signing with an unapproved configuration.
1. Navigate to Data Management \>\> DNS \>\> Grid DNS properties.
2. Toggle Advanced Mode and click on the "DNSSEC" tab.
3. Configure FIPS-compliant algorithms.
4. Follow manual key rollover procedures and update all noncompliant KSKs and
ZSKs to use FIPS-approved algorithms.

## 1.53 IDNS-8X-700002 The Infoblox system must provide additional data origin artifacts along with the authoritative data the system returns in response to external name/address resolution queries. (Manual)

Level: CAT II

Note: Ensure DNSSEC is configured to meet all other STIG requirements prior to
signing a zone to avoid signing with an unapproved configuration.
1. Navigate to Data Management \>\> DNS \>\> Zones tab.
2. Place a check mark in the box next to the desired external authoritative zone.
Using the "DNSSEC" drop-down menu in the toolbar, select "Sign zones".
3. Acknowledge the informational banner and the service restart banner if
prompted.

## 1.54 IDNS-8X-700003 The Infoblox DNS service member must provide additional integrity artifacts along with the authoritative name resolution data the system returns in response to external name/address resolution queries. (Manual)

Level: CAT II

1. Navigate to Data Management \>\> DNS \>\> Grid DNS properties.
2. Toggle Advanced Mode and click on the "DNSSEC" tab.
3. Enable both "Enable DNSSEC" and "Enable DNSSEC validation".
4. When complete, click "Save & Close" to save the changes and exit the
"Properties" screen.
5. Perform a service restart if necessary.

## 1.55 IDNS-8X-700004 The Infoblox DNS service member implementation must provide the means to indicate the security status of child zones. (Manual)

Level: CAT II

1. Navigate to Data Management \>\> DNS \>\> Zones tab.
2. Select the External parent zone and use the DNSSEC drop-down menu to select
"Import Keyset".
3. Add the child zone DS resource records (RRs) and select "Import".
4. Click "Save" and "Close".

## 1.56 IDNS-8X-700005 The validity period for the Resource Record Signatures (RRSIGs) covering the Delegation Signer (DS) RR for a zone's delegated children must be no less than two days and no more than one week. (Manual)

Level: CAT II

1. Navigate to Data Management \>\> DNS \>\> Grid DNS properties.
2. Toggle Advanced Mode, click on "DNSSEC" tab, and edit the "Signature Validity"
setting to a period between two days and one week.
3. When complete, click "Save & Close" to save the changes and exit the
"Properties" screen.
4. Any zones that used an incorrect value should perform a ZSK rollover to update
the inception and expiration dates with the new value.
5. Navigate to Data Management \>\> DNS and select the "Zones" tab.
6. Using the zone selection check boxes and the DNSSEC drop-down menu, select
"Rollover Zone-Signing Key".
7. When prompted, select "Roll Over".
8. Perform a service restart if necessary.

## 1.57 IDNS-8X-700006 The Infoblox DNS service member implementation must enforce approved authorizations for controlling the flow of information between DNS service members and between DNS service members and DNS clients based on TSIG policies. (Manual)

Level: CAT II

Zone transfers can be restricted at the Grid, Member, and Zone level. Configuration is
inherited and can be overridden if necessary to construct the appropriate access
control. Refer to the Infoblox Administrator Guide if necessary.
Grid-level configuration:
1. Navigate to Data Management \>\> DNS \>\> Zones tab.
2. Click "Grid DNS Properties" and toggle Advanced Mode.
Member-level configuration:
1. Navigate to Data Management \>\> DNS \>\> Members tab.
2. Click "Edit" to review each member with the DNS service status of "Running".
3. Zone-level configuration: Navigate to Data Management \>\> DNS \>\> Zones tab.
4. Select the "Zone Transfers" tab.
5. Click "Override" to set permissions for "Allow zone transfers to".
6. Configure IPv4 and IPv6 networks, addresses, and TSIG keys to restrict zone
transfers.

## 1.58 IDNS-8X-700007 The Infoblox DNS service member must enable verification of a chain of trust among parent and child domains (if the child supports secure resolution services). (Manual)

Level: CAT II

Note: Ensure DNSSEC is configured to meet all other STIG requirements prior to
signing a zone to avoid signing with an unapproved configuration.
The Authoritative Fix applies to external-facing authoritative zones:
Authoritative Fix:
1. Navigate to Data Management \>\> DNS \>\> Zones.
2. Select the appropriate zone using the check box. From the "DNSSEC" drop-
down menu, select "Sign Zones".
3. Follow prompts to acknowledge zone signing.
4. Perform a service restart if necessary.
Recursive Fix:
1. Navigate to Data Management \>\> DNS \>\> Zones.
2. Edit "Grid DNS Properties", toggle Advanced Mode, and select the "DNSSEC"
tab.
3. Enable both "Enable DNSSEC" and "Enable DNSSEC Validation" options.
4. When complete, click "Save & Close" to save the changes and exit the
"Properties" screen.
5. Perform a service restart if necessary.

## 1.59 IDNS-8X-700008 The Infoblox DNS service member must request data origin authentication and data integrity verification on the name/address resolution responses the system receives from authoritative sources. (Manual)

Level: CAT II

For Internal Recursive DNS service members resolving internal queries to external DNS
sources:
1. Navigate to Data Management \>\> DNS \>\> Grid DNS properties.
2. Toggle Advanced Mode and click on the "DNSSEC" tab.
3. Enable both "Enable DNSSEC" and "Enable DNSSEC validation".
4. When complete, click "Save & Close" to save the changes and exit the
"Properties" screen.
5. Perform a service restart if necessary.

## 1.60 IDNS-8X-700012 Infoblox DNS service members must protect the authenticity of communications sessions for zone transfers when communicating with external DNS service members (i.e., DNS systems outside the Infoblox grid). (Manual)

Level: CAT II

1. Navigate to Data Management \>\> DNS \>\> Zones tab. Select a zone and click
"Edit".
2. Click on the "Zone Transfers" tab and click "Override" for the "Allow Zone
Transfers to" section.
3. Use the radio button to select "Set of ACEs" and the "Add" drop-down to
configure a TSIG key.
4. Verify that both the Infoblox and non-Grid DNS service member have the
identical TSIG configuration and time synchronization.
5. When complete, click "Save & Close" to save the changes and exit the
"Properties" screen.
6. Perform a service restart if necessary.
7. Verify zone transfers are operational after configuration of TSIG.

## 1.61 IDNS-8X-700013 Infoblox DNS service members must protect the authenticity of communications sessions for dynamic updates. (Manual)

Level: CAT II

Infoblox Systems can be configured in two ways to limit DDNS client updates. Refer to
the Administrator Guide for detailed instructions.
For clients that support GSS-TSIG:
1. Navigate to Data Management \>\> DNS \>\> Members tab.
2. Review each server with the DNS service enabled.
3. Select each server, click "Edit", toggle Advanced Mode, and select GSS-TSIG.
4. Configure the option "Enable GSS-TSIG authentication of clients".
5. Upload the required keys.
6. When complete, click "Save & Close" to save the changes and exit the
"Properties" screen.
7. Perform a service restart if necessary.
For clients that do not support GSS-TSIG:
1. Navigate to Data Management \>\> DNS \>\> Members tab.
2. Review each server with the DNS service enabled.
3. Select each server and click "Edit".
4. Select the "Updates" tab.
5. Select an existing Named ACL or configure a new set of ACEs to limit client
DDNS.
6. When complete, click "Save & Close" to save the changes and exit the
"Properties" screen.
7. Perform a service restart if necessary.

## 1.62 IDNS-8X-700014 Infoblox DNS service members must protect the authenticity of communications sessions for queries. (Manual)

Level: CAT II

1. Navigate to Data Management \>\> DNS \>\> Grid DNS properties.
2. Toggle Advanced Mode and click on the "DNSSEC" tab.
3. Enable both "Enable DNSSEC" and "Enable DNSSEC validation".
4. When complete, click "Save & Close" to save the changes and exit the
"Properties" screen.
5. Perform a service restart if necessary.

## 1.63 IDNS-8X-700015 In the event of a system failure, the Infoblox system must preserve any information necessary to determine cause of failure and any information necessary to return to operations with least disruption to mission processes. (Manual)

Level: CAT II

1. Navigate to Grid \>\> Grid Manager \>\> Grid Properties, or System \>\> System
Manager \>\> System Properties if using a stand-alone configuration.
2. Select the "Monitoring" tab.
3. Enable "Log to External Syslog Server" and configure at least one External
Syslog Server.
4. Enable the option "Copy Audit Log Message to Syslog".
5. Click "Save & Close" to save the changes and exit the "Properties" screen.
6. Perform a service restart if necessary.

## 1.64 IDNS-8X-700016 The Infoblox system must restrict the ability of individuals to use the DNS service member to launch denial-of-Service (DoS) attacks against other information systems. (Manual)

Level: CAT II

1. Navigate to Data Management \>\> DNS \>\> Grid DNS Properties.
2. Select the "Queries" tab.
3. For external authoritative DNS service members, disable "Allow Recursion" by
clearing the check box.
4. For internal DNS service members, on the "Updates" tab, configure either an
ACL or ACE for "Allow updates from".
5. On the "Queries" tab, configure either an ACL or ACE for "Allow queries from".
6. When complete, click "Save & Close" to save the changes and exit the
"Properties" screen.
7. Perform a service restart if necessary.

## 1.65 IDNS-8X-700017 The Infoblox system must manage excess capacity, bandwidth, or other redundancy to limit the effects of information-flooding types of denial-of-service (DoS) attacks. (Manual)

Level: CAT II

Prior to implementation, review the Infoblox CLI Guide and verify all configuration
options.
1. Log on to the Infoblox system using the CLI.
2. Use "set ip_rate_limit [OPTIONS}" to reduce risk of cache poisoning attacks by
rate limiting udp/53 traffic.
3. Use "set dns_rrl [OPTIONS]" to enable DNS response rate limiting.
4. Upon completion, log out of the CLI.
Note: Gathering baseline statistics must be done before deciding on appropriate
parameters. This helps ensure that the chosen settings are optimal for your specific
environment and requirements.
This helps reduce the risk of DoS attacks by reducing the rate at which authoritative
DNS service members respond to queries, such as a flood.

## 1.66 IDNS-8X-700018 The Infoblox DNS service member must protect the integrity of transmitted information. (Manual)

Level: CAT II

1. Navigate to Data Management \>\> DNS \>\> Grid DNS properties tab.
2. Toggle Advanced Mode and select the "DNSSEC" tab.
3. Enable DNSSEC by selecting the check box.
4. When complete, click "Save & Close" to save the changes and exit the
"Properties" screen.
5. Perform a service restart if necessary.

## 1.67 IDNS-8X-700019 The Infoblox DNS service member must implement cryptographic mechanisms to detect changes to information during transmission unless otherwise protected by alternative physical safeguards, such as, at a minimum, a Protected Distribution System (PDS). (Manual)

Level: CAT II

1. Navigate to Data Management \>\> DNS \>\> Grid DNS properties tab.
2. Toggle Advanced Mode and select the "DNSSEC" tab.
3. Enable DNSSEC by selecting the check box.
4. When complete, click "Save & Close" to save the changes and exit the
"Properties" screen.
5. Perform a service restart if necessary.

## 1.68 IDNS-8X-700020 The Infoblox DNS service member implementation must maintain the integrity of information during preparation for transmission. (Manual)

Level: CAT II

Note: Ensure DNSSEC is configured on all External-facing zones to meet all other STIG
requirements prior to signing a zone to avoid signing with an unapproved configuration.
1. Navigate to Data Management \>\> DNS \>\> Zones.
2. Select the appropriate zone using the check box. Using the "DNSSEC" drop-
down menu, select "Sign Zones".
3. Follow prompts to acknowledge zone signing.
4. Perform a service restart if necessary.

## 1.69 IDNS-8X-700021 The Infoblox DNS service member implementation must maintain the integrity of information during reception. (Manual)

Level: CAT II

Note: Ensure DNSSEC is configured on all External-facing zones to meet all other STIG
requirements prior to signing a zone to avoid signing with an unapproved configuration.
1. Navigate to Data Management \>\> DNS \>\> Grid DNS Properties.
2. Toggle Advanced Mode and select the "DNSSEC" tab.
3. Enable DNSSEC validation by selecting the check box.
4. Configure the Trust Anchors.
5. When complete, click "Save & Close" to save the changes and exit the
"Properties" screen.
6. Perform a service restart if necessary.

## 1.70 IDNS-8X-800001 The Infoblox system must notify the ISSO and ISSM in the event of failed security verification tests. (Manual)

Level: CAT II

1. Navigate to Grid \>\> Grid Manager \>\> Grid Properties, or System \>\> System
Manager \>\> System Properties if using a stand-alone configuration.
2. Select the Monitoring tab.
3. Enable "Log to External Syslog Servers" using the check box.
4. Configure an "External Syslog Server".
5. When complete, click "Save & Close" to save the changes and exit the
"Properties" screen.
6. Perform a service restart if necessary.
7. Review the SYSLOG data on the remote SYSLOG server to validate operation.

## 1.71 IDNS-8X-800002 The Infoblox DNS service member implementation must log the event and notify the system administrator when anomalies in the operation of the signed zone transfers are discovered. (Manual)

Level: CAT II

1. Navigate to Grid \>\> Grid Manager \>\> Grid Properties, or System \>\> System
Manager \>\> System Properties if using a stand-alone configuration.
2. Select the "Monitoring" tab.
3. Enable "Log to External Syslog Servers" using the check box.
4. Configure an "External Syslog Server".
5. Click "Save & Close" to save the changes and exit the "Properties" screen.
6. Navigate to DNS \>\> DNS Management and select Grid or System DNS
Properties if using a stand-alone configuration.
7. Toggle Advanced Mode and select the "Logging" tab.
8. Enable the "dnssec" SYSLOG category.
9. When complete, click "Save & Close" to save the changes and exit the
"Properties" screen.
10. Perform a service restart if necessary.
