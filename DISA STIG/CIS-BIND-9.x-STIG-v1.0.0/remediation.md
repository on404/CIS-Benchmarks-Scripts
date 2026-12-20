# Remediation steps - CIS BIND 9.x STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 BIND-9X-001010 A BIND 9.x primary name server must limit the number of concurrent zone transfers between authorized secondary name servers. (Manual)

Level: CAT II

Edit the "named.conf" file.
Add the "transfers" substatement to each "server" statement block.
The value of the "transfers" option can be increased to a value no greater than three
based on organizational requirements needed to support DNS operations.
Restart the BIND 9.x process.

## 1.2 BIND-9X-001020 The BIND 9.x secondary name server must limit the number of zones requested from a single primary name server. (Manual)

Level: CAT II

Edit the "named.conf" file.
Add the "transfers-per-ns" sub statement to the "options" statement block.
The value of the "transfers-per-ns" option can be increased to a value no greater than
three based on organizational requirements needed to support DNS operations.
Restart the BIND 9.x process.

## 1.3 BIND-9X-001030 The BIND 9.x secondary name server must limit the total number of zones the name server can request at any one time. (Manual)

Level: CAT II

Edit the "named.conf" file.
Add the "transfers-in" substatement to the "options" statement block.
The value of the "transfers-in" will be based on organizational requirements needed to
support DNS operations.
Restart the BIND 9.x process.

## 1.4 BIND-9X-001040 The BIND 9.x server implementation must limit the number of concurrent session client connections to the number of allowed dynamic update clients. (Manual)

Level: CAT II

Edit the "named.conf" file.
Add the "transfers-out" substatement to the "options" statement block.
The value of the "transfers-out" will be based on organizational requirements needed to
support DNS operations.
Restart the BIND 9.x process.

## 1.5 BIND-9X-001050 The print-severity variable for the configuration of BIND 9.x server logs must be configured to produce audit records containing information to establish what type of events occurred. (Manual)

Level: CAT II

Edit the "named.conf" file.
Add the "print-severity" substatement to the "channel" statement.
Configure the "print-severity" sub statement to "yes".
Restart the BIND 9.x process.

## 1.6 BIND-9X-001060 The print-time variable for the configuration of BIND 9.x server logs must be configured to establish when (date and time) the events occurred. (Manual)

Level: CAT II

Edit the "named.conf" file.
Add the "print-time" substatement to the "channel" statement.
Configure the "print-time" sub statement to "yes".
Restart the BIND 9.x process.

## 1.7 BIND-9X-001070 The print-category variable for the configuration of BIND 9.x server logs must be configured to record information indicating which process generated the events. (Manual)

Level: CAT II

Edit the "named.conf" file.
Add the "print-category" sub statement to the "channel" statement.
Configure the "print-category" sub statement to "yes".
Restart the BIND 9.x process.

## 1.8 BIND-9X-001110 A BIND 9.x server implementation must be configured to allow DNS administrators to audit all DNS server components based on selectable event criteria; and produce audit records within all DNS server components that contain information for failed security verification tests, information to establish the outcome and source of the events, any information necessary to determine cause of failure, and any information necessary to return to operations with least disruption to mission processes. (Manual)

Level: CAT II

Configure the logging statement in the "named.conf" file:

```text
logging {
channel <channel_name> {
file "<file_name>";
severity info;
};
category default { <channel_name>; };
};
```

Replace \<channel_name\> and \<file_name\> with names that distinctively identify the
purpose of the channel and the log file.
Restart the BIND 9.x process.

## 1.9 BIND-9X-001140 The BIND 9.x server private key corresponding to the zone-signing key (ZSK) pair must be the only DNSSEC key kept on a name server that supports dynamic updates. (Manual)

Level: CAT II

Remove any ZSK private keys existing on the server other than the one corresponding
to the active ZSK pair.

## 1.10 BIND-9X-001150 The BIND 9.x server signature generation using the key signing key (KSK) must be done off-line, using the KSK-private key stored offline. (Manual)

Level: CAT II

Remove all private KSKs from the name server and ensure that they are stored offline
in a secure location.

## 1.11 BIND-9X-001170 The key file used by a BIND 9.x server must be owned by the account under which the name server software is run. (Manual)

Level: CAT II

Change the permissions of the TSIG key files:

```text
# chmod 600 <TSIG_key_file>
```

## 1.12 BIND-9X-001180 The read and write access to a TSIG key file used by a BIND 9.x server must be restricted to only the account that runs the name server software. (Manual)

Level: CAT II

Change the permissions of the TSIG key files:

```text
# chmod 600 <TSIG_key_file>
```

## 1.13 BIND-9X-001190 A unique TSIG key used by a BIND 9.x server must be generated for each pair of communicating hosts. (Manual)

Level: CAT II

Create a separate TSIG key-pair for each key statement listed in the named.conf file.
Configure the name server to use separate TSIG key-pairs for each key statement listed
in the named.conf file.
Restart the BIND 9.x process.

## 1.14 BIND-9X-001200 The TSIG keys used with the BIND 9.x implementation must be owned by a privileged account. (Manual)

Level: CAT II

Change the ownership of the TSIG keys to the named process it is running as.

```text
# chown <named_proccess_owner> <TSIG_key_file>.
```

## 1.15 BIND-9X-001210 The TSIG keys used with the BIND 9.x implementation must be group owned by a privileged account. (Manual)

Level: CAT II

Change the group ownership of the TSIG keys to the named process group.

```text
# chgrp <named_proccess_group> <TSIG_key_file>
```

## 1.16 BIND-9X-001220 On a BIND 9.x server for zones split between the external and internal sides of a network, the RRs for the external hosts must be separate from the RRs for the internal hosts. (Manual)

Level: CAT II

Edit the "named.conf" file.
Configure the internal and external view statements to use separate zone files.
Edit the internal and external zone files.
Configure the zone file to use RRs designated for internal or external use. The zone
files should not share any RR.

## 1.17 BIND-9X-001230 On a BIND 9.x server in a split DNS configuration, where separate name servers are used between the external and internal networks, the internal name server must be configured to not be reachable from outside resolvers. (Manual)

Level: CAT II

Edit the "named.conf" file.
Configure the internal view statement to limit use authorized internal hosts:

```text
view "internal" {
match-clients { <ip_address> | <address_match_list>; };
};
```

Remove any IP address that is assigned to an external host from the internal view
statement.
Restart the BIND 9.x process.

## 1.18 BIND-9X-001240 On a BIND 9.x server in a split DNS configuration, where separate name servers are used between the external and internal networks, the external name server must be configured to not be reachable from inside resolvers. (Manual)

Level: CAT II

Edit the "named.conf" file.
Configure the external view statement to server external hosts only:

```text
view "external" {
match-clients { <ip_address> | <address_match_list>; };
};
```

Restart the BIND 9.x process.

## 1.19 BIND-9X-001250 A BIND 9.x implementation operating in a split DNS configuration must be approved by the organization's authorizing official (AO). (Manual)

Level: CAT II

Obtain approval for the split DNS implementation from the AO.

## 1.20 BIND-9X-001260 On the BIND 9.x server the IP address for hidden primary authoritative name servers must not appear in the name servers set in the zone database. (Manual)

Level: CAT II

Edit the zone file(s).
Remove all references to the hidden primary name server.
Restart the BIND 9.x process.

## 1.21 BIND-9X-001270 A BIND 9.x server NSEC3 must be used for all internal DNS zones. (Manual)

Level: CAT II

Re-sign each zone that is missing NSEC records.
Restart the BIND 9.x process.

## 1.22 BIND-9X-001280 On the BIND 9.x server the private keys corresponding to both the zone signing key (ZSK) and the key signing key (KSK) must not be kept on the BIND 9.x DNSSEC-aware primary authoritative name server when the name server does not support dynamic updates. (Manual)

Level: CAT II

Remove any ZSK or KSK private key from any BIND 9.x server that does not support
dynamic updates.
Note: Any ZSK or KSK that is not needed to support dynamic updates should be stored
offline in a secure location.

## 1.23 BIND-9X-001290 The two files generated by the BIND 9.x server dnssec-keygen program must be owned by the root account or deleted once they have been copied to the key file in the name server. (Manual)

Level: CAT II

Change the ownership of the keys to the root account.

```text
# chown root <key_file>.
```

## 1.24 BIND-9X-001300 The two files generated by the BIND 9.x server dnssec-keygen program must be group owned by the server administrator account or deleted once they have been copied to the key file in the name server. (Manual)

Level: CAT II

Change the group ownership of the keys to the root group.

```text
# chgrp root <key_file>.
```

## 1.25 BIND-9X-001310 Permissions assigned to the dnssec-keygen keys used with the BIND 9.x implementation must enforce read-only access to the key owner and deny access to all other users. (Manual)

Level: CAT II

Change the permissions of the dnssec-keygen key files:

```text
# chmod 400 <key_file>
```

## 1.26 BIND-9X-001320 A BIND 9.x server validity period for the RRSIGs covering a zones DNSKEY RRSet must be no less than two days and no more than one week. (Manual)

Level: CAT II

Re-sign each zone that is outside of the validity period.
Restart the BIND 9.x process.

## 1.27 BIND-9X-001340 On the BIND 9.x server the private key corresponding to the zone signing key (ZSK), stored on name servers accepting dynamic updates, must be owned by root. (Manual)

Level: CAT II

Change the ownership of the ZSK private key to the root account.

```text
# chown root <key_file>
```

## 1.28 BIND-9X-001350 On the BIND 9.x server the private key corresponding to the zone signing key (ZSK), stored on name servers accepting dynamic updates, must be group owned by root. (Manual)

Level: CAT II

Change the group ownership of the ZSK private key to the root group account.

```text
# chgrp root <key_file>
```

## 1.29 BIND-9X-001360 The BIND 9.x server implementation must prohibit the forwarding of queries to servers controlled by organizations outside of the U.S. government. (Manual)

Level: CAT II

Configure the BIND 9.x caching name server to use the DISA ERS anycast IP
addresses.
Edit the "named.conf" file and add the following to the global options statement:

```text
forward only;
forwarders { <IP_ADDRESS_LIST>; };
```

Note: "\<IP_ADDRESS_LIST\>" should be replaced with the current ERS IP addresses.
Restart the BIND 9.x process.

## 1.30 BIND-9X-001370 The secondary name servers in a BIND 9.x implementation must be configured to initiate zone update notifications to other authoritative zone name servers. (Manual)

Level: CAT II

Edit the "named.conf" file.
Configure the "notify" sub statement in the "options" statement block to "no":

```text
options {
notify no;
};
```

Configure the "notify explicit" and "also-notify" substatements in the zone statement
block to limit zone transfer notifications to authorized secondary name servers:

```text
zone example.com {
notify explicit;
also-notify { <ip_address>; | <address_match_list>; };
```

Restart the BIND 9.x process.

## 1.31 BIND-9X-001380 A BIND 9.x server implementation must prohibit recursion on authoritative name servers. (Manual)

Level: CAT II

Configure the authoritative name server to prohibit recursion.
Edit the "named.conf" file and add the following sub statements to the options
statement:

```text
recursion no;
allow-recursion {none;};
allow-query { none };
```

Configure each zone to limit queries to authorized hosts:
Edit the "named.conf" file and add the following sub statement to each zone definition:

```text
allow-query { address_match_list; };
```

Restart the BIND 9.x process.

## 1.32 BIND-9X-001390 The primary servers in a BIND 9.x implementation must notify authorized secondary name servers when zone files are updated. (Manual)

Level: CAT II

Edit the "named.conf" file.
Configure the "notify" sub statement in the "options" statement block to "no":

```text
options {
notify no;
};
```

Configure the "notify explicit" and "also-notify" sub statements in the zone statement
block to limit zone transfer notifications to authorized secondary name servers:

```text
zone example.com {
notify explicit;
also-notify { <ip_address>; | <address_match_list>; };
```

Restart the BIND 9.x process.

## 1.33 BIND-9X-001400 On a BIND 9.x server all root name servers listed in the local root zone file hosted on a BIND 9.x authoritative name server must be valid for that zone. (Manual)

Level: CAT II

Edit the local root zone file.
Remove any reference to a domain that is outside of the name server's primary domain.
Restart the BIND 9.x process.

## 1.34 BIND-9X-001410 On a BIND 9.x server all root name servers listed in the local root zone file hosted on a BIND 9.x authoritative name server must be empty or removed. (Manual)

Level: CAT II

Remove the local root zone file from the name server.

## 1.35 BIND-9X-001420 The BIND 9.x authoritative name servers must be configured to only receive zone transfer requests from specified secondary name servers. (Manual)

Level: CAT II

Remove unauthorized servers from the allow-transfer IP list in the "named.conf" file.

## 1.36 BIND-9X-001430 The BIND 9.x server implementation must implement internal/external role separation. (Manual)

Level: CAT II

Edit the "named.conf" file.
Configure the internal and external view statements to use separate network segments.
Configure all internal view statements to be listed before any external view statement.
Restart the BIND 9.x process.

## 1.37 BIND-9X-001470 Every NS record in a zone file on a BIND 9.x server must point to an active name server and that name server must be authoritative for the domain specified in that record. (Manual)

Level: CAT II

Edit the zone file(s).
Remove any name server for which the BIND 9.x server is not authoritative.
Restart the BIND 9.x process.

## 1.38 BIND-9X-001480 On a BIND 9.x server all authoritative name servers for a zone must be located on different network segments. (Manual)

Level: CAT II

Edit the zone file and configure each name server on a separate network segment.

## 1.39 BIND-9X-001490 On the BIND 9.x server the platform on which the name server software is hosted must be configured to send outgoing DNS messages from a random port. (Manual)

Level: CAT II

Edit the "named.conf" file.
Configure the BIND 9.x server to only use the "port" flag with the "listen-on" and "listen-
on-v6" statements:

```text
options {
listen-on port 53 { <ip_address>; };
listen-on-v6 port 53 { <ip_v6_address>; };
};
```

Restart the BIND 9.x process.

## 1.40 BIND-9X-001500 A BIND 9.x server implementation must be operating on a Current-Stable version as defined by ISC. (Manual)

Level: CAT II

Update the BIND 9.x server to a version that is listed as "Current-Stable" by ISC or the
latest supported version of BIND when BIND is installed as part of a specific vendor
implementation where the vendor maintains the BIND patches.

## 1.41 BIND-9X-001510 The host running a BIND 9.x implementation must use a dedicated management interface to separate management traffic from DNS specific traffic. (Manual)

Level: CAT II

On the host machine, configure an interface that is dedicated to management traffic.
Restart the host machine.

## 1.42 BIND-9X-001520 The host running a BIND 9.x implementation must use an interface that is configured to process only DNS traffic. (Manual)

Level: CAT II

On the host machine, configure an interface to only process DNS traffic.
Restart the host machine.

## 1.43 BIND-9X-001530 The platform on which the name server software is hosted must only run processes and services needed to support the BIND 9.x implementation. (Manual)

Level: CAT II

Disable or uninstall all non-DNS related applications from the BIND 9.x server.

## 1.44 BIND-9X-001540 The core BIND 9.x server files must be group owned by a group designated for DNS administration only. (Manual)

Level: CAT II

Change the ownership of the core BIND 9.x server files to the process account group.

```text
# chgrp (BIND 9.x process account) <file>
```

## 1.45 BIND-9X-001550 The core BIND 9.x server files must be owned by the root or BIND 9.x process account. (Manual)

Level: CAT II

Change the ownership of the files to the root or BIND 9.x process account.

```text
# chown <account_name> <file>
```

## 1.46 BIND-9X-001560 The BIND 9.x server digital signature algorithm used for DNSSEC-enabled zones must be FIPS-compatible. (Manual)

Level: CAT II

Create new DNSSEC and TSIG keys using a FIPS 180-3 approved cryptographic
algorithm that meets or exceeds the strength of SHA256.

## 1.47 BIND-9X-001570 On a BIND 9.x server all authoritative name servers for a zone must have the same version of zone information. (Manual)

Level: CAT II

Edit the zone file.
Update the SOA record serial number.

## 1.48 BIND-9X-001580 On the BIND 9.x server CNAME records must not point to a zone with lesser security for more than six months. (Manual)

Level: CAT II

In the case of third-party CDNs or cloud offerings, document the mission need with the
AO.
Edit the zone file.
Remove CNAME records that are older than six months that do not meet the CDN or
cloud offering criteria.
Restart the BIND 9.x process.

## 1.49 BIND-9X-001590 On the BIND 9.x server a zone file must not include resource records that resolve to a fully qualified domain name residing in another zone. (Manual)

Level: CAT II

In the case of third-party CDNs or cloud offerings, document the mission need with the
AO.
Edit the zone file.
Remove any record that points to a different zone, with the exception of approved CDNs
or cloud offerings.
Restart the BIND 9.x process.

## 1.50 BIND-9X-001600 The BIND 9.x name server software must run with restricted privileges. (Manual)

Level: CAT II

Configure the BIND 9.x process to run as a nonprivileged user.
Restart the BIND 9.x process.

## 1.51 BIND-9X-001610 The BIND 9.x implementation must not use a TSIG or DNSSEC key for more than one year. (Manual)

Level: CAT II

Generate new DNSSEC and TSIG keys.
For DNSSEC keys:
Use the newly generated keys to resign all of the zone files on the name server.
For TSIG keys:
Update the named.conf file with the new keys.
Restart the BIND 9.x process.

## 1.52 BIND-9X-001620 The permissions assigned to the core BIND 9.x server files must be set to use the least privilege possible. (Manual)

Level: CAT II

Configure the permissions of each file to the following:

```text
named.conf : rw-r-----
root hints : rw-r-----
Primary zone file(s): rw-r-----
Secondary zone file(s): rw-rw----
```

## 1.53 BIND-9X-001630 The host running a BIND 9.x implementation must implement a set of firewall rules that restrict traffic on the DNS interface. (Manual)

Level: CAT II

Configure the OS firewall to only allow incoming DNS traffic on ports 53/tcp and 53/udp.
Add the following rules to the host firewall rule set:

```text
# iptables -A INPUT -i [DNS Interface] -p tcp --dport 53 -j ACCEPT
# iptables -A INPUT -i [DNS Interface] -p udp --dport 53 -j ACCEPT
# iptables -A INPUT -i [DNS Interface] -j DROP
```

Note: If the system is not using an IPTables firewall, the appropriate firewall rules that
limit traffic to ports 53/tcp and 53/udp should be configured on the active firewall.

## 1.54 BIND-9X-001650 A BIND 9.x server implementation must maintain the integrity and confidentiality of DNS information while it is being prepared for transmission, in transmission, and in use and must perform integrity verification and data origin verification for all DNS information. (Manual)

Level: CAT I

Set the "dnssec-enable" option to "yes".
Sign each zone file for which the name server is responsible.
Configure each zone the name server is responsible for to use a DNSSEC signed zone.

## 1.55 BIND-9X-001660 In the event of an error when validating the binding of other DNS servers' identity to the BIND 9.x information, when anomalies in the operation of the signed zone transfers are discovered, for the success and failure of start and stop of the name server service or daemon, and for the success and failure of all name server events, a BIND 9.x server implementation must generate a log entry. (Manual)

Level: CAT II

Edit the "named.conf" file.
Add the "severity" sub statement to the "channel" statement.
Configure the "severity" sub statement to "info".
Restart the BIND 9.x process.

## 1.56 BIND-9X-001680 The BIND 9.x server implementation must be configured to use only approved ports and protocols. (Manual)

Level: CAT II

Edit the "named.conf" file.
Add the following line to the "options" statement:

```text
listen-on port 53 { <ip_address>; };
```

Replace "\<ip_address\>" with the IP of the name server.
Restart the BIND 9.x process.

## 1.57 BIND-9X-001690 The BIND 9.x server implementation must uniquely identify and authenticate the other DNS server before responding to a server-to-server transaction, zone transfer and/or dynamic update request using cryptographically based bidirectional authentication to protect the integrity of the information in transit. (Manual)

Level: CAT II

Configure the BIND 9.x server to use TSIG keys.
Add a key statement to the "named.conf" file for TSIG that is being used:

```text
key tsig_example. {
algorithm hmac-SHA1;
include "tsig-example.key";
};
```

Add key statements to the allow-transfer statements on a primary name server:

```text
allow-transfer { key tsig_example.; };
```

Add key statements to the server statements on a secondary name server:

```text
server <ip_address> {
keys { tsig_example };
};
```

Restart the BIND 9.x process.

## 1.58 BIND-9X-001700 The BIND 9.x server implementation must use separate TSIG key-pairs when securing server-to-server transactions. (Manual)

Level: CAT II

Create a separate TSIG key-pair for each key statement listed in the named.conf file.
Configure the name server to use separate TSIG key-pairs for each key statement listed
in the named.conf file.
Restart the BIND 9.x process.

## 1.59 BIND-9X-001720 A BIND 9.x server implementation must be running in a chroot(ed) directory structure. (Manual)

Level: CAT II

Configure the BIND 9.x server to operate in a chroot(ed) directory structure.

## 1.60 BIND-9X-001740 A BIND 9.x implementation configured as a caching name server must restrict recursive queries to only the IP addresses and IP address ranges of known supported clients. (Manual)

Level: CAT II

Configure the caching name server to accept recursive queries only from the IP
addresses and address ranges of known supported clients.
Edit the "named.conf" file and add the following to the options statement:

```text
allow-query {trustworthy_hosts;};
allow-recursion {trustworthy_hosts;};
```

Restart the BIND 9.x process.

## 1.61 BIND-9X-001750 A BIND 9.x server implementation must manage excess capacity, bandwidth, or other redundancy to limit the effects of information flooding types of denial-of-service (DoS) attacks. (Manual)

Level: CAT II

Configure the authoritative name server to prohibit recursion.
Edit the "named.conf" file and add the following sub statements to the options
statement:

```text
recursion no;
allow-query { none };
```

Configure each zone to limit queries to authorized hosts:
Edit the "named.conf" file and add the following sub statement to each zone definition:

```text
allow-query { address_match_list; };
```

Restart the BIND 9.x process.

## 1.62 BIND-9X-001770 A BIND 9.x server implementation must provide the means to indicate the security status of child zones. (Manual)

Level: CAT II

Sign each child zone. During the zone signing process, ensure that a DS record is
created and is stored on the parent zone name server.

## 1.63 BIND-9X-001780 The BIND 9.x server validity period for the RRSIGs covering the DS RR for zones delegated children must be no less than two days and no more than one week. (Manual)

Level: CAT II

Resign the child zone files and have the zone administrator provide updated DS
resource records for the child zone.

## 1.64 BIND-9X-001830 Permissions assigned to the DNSSEC keys used with the BIND 9.x implementation must enforce read-only access to the key owner and deny access to all other users. (Manual)

Level: CAT II

Change the permissions of the DNSSEC key files:

```text
# chmod 400 <DNSSEC_key_file>
```

## 1.65 BIND-9X-001840 The DNSSEC keys used with the BIND 9.x implementation must be owned by a privileged account. (Manual)

Level: CAT II

Change the ownership of the DNSSEC keys to the named process it is running as.

```text
# chown <named_proccess_owner> <DNSSEC_key_file>.
```

## 1.66 BIND-9X-001850 The DNSSEC keys used with the BIND 9.x implementation must be group owned by a privileged account. (Manual)

Level: CAT II

Change the group ownership of the DNSSEC keys to the named process it is running
as.

```text
# chgrp <named_proccess_group> <DNSSEC_key_file>.
```

## 1.67 BIND-9X-001890 The BIND 9.x server implementation must maintain at least three file versions of the local log file. (Manual)

Level: CAT II

Edit the "named.conf" file.
Add the "versions" variable to the end of the "file" sub statement in the channel
statement.
Configure the "versions" sub statement to a number that is greater or equal to "3".
Restart the BIND 9.x process.

## 1.68 BIND-9X-001900 The BIND 9.x server implementation must be configured with a channel to send audit records to a local file. (Manual)

Level: CAT II

Edit the "named.conf" file and add the following:

```text
logging {
channel local_file_channel {
file "path_name" versions 3;
print-time yes;
print-severity yes;
print-category yes;
};
category category_name { local_file_channel; };
};
```

Restart the BIND 9.x process.

## 1.69 BIND-9X-001910 The BIND 9.x server implementation must be configured with a channel to send audit records to a remote syslog. (Manual)

Level: CAT I

Configure the "logging" statement to send audit logs to the syslog daemon.

```text
logging {
channel <syslog_channel> {
syslog <syslog_facility>;
};
category <category_name> { <syslog_channel>; };
};
```

Note: It is recommended to use a local syslog facility (i.e., local0 -7) when configuring
the syslog channel.
Restart the BIND 9.x process.
Configure the (r)syslog daemon to send audit logs to a remote server.

## 1.70 BIND-9X-001920 The BIND 9.x server implementation must not be configured with a channel to send audit records to null. (Manual)

Level: CAT II

Edit the "named.conf" file.
Remove any instance of the following:

```text
category null { null; };
```

Restart the BIND 9.x process.

## 1.71 BIND-9X-001950 A BIND 9.x server implementation must enforce approved authorizations for controlling the flow of information between authoritative name servers and specified secondary name servers based on DNSSEC policies. (Manual)

Level: CAT II

For an authoritative name server, configure each zone statement to allow transfers from
authorized hosts:

```text
allow-transfer { <ip_address_list>; };
```

Restart the BIND 9.x process.
For a secondary server, configure each zone to deny zone transfer requests:

```text
allow-transfer { none; };
```

Restart the BIND 9.x process.

## 1.72 BIND-9X-002010 The BIND 9.x server implementation must uniquely identify and authenticate the other DNS server before responding to a server-to-server transaction, zone transfer, and/or dynamic update request using cryptographically based bidirectional authentication to protect the integrity of the information in transit. (Manual)

Level: CAT I

Configure the BIND 9.x server to use TSIG keys.
Add a key statement to the "named.conf" file for TSIG that is being used:

```text
key tsig_example. {
algorithm hmac-SHA1;
include "tsig-example.key";
};
```

Add key statements to the allow-transfer statements on a primary name server:

```text
allow-transfer { key tsig_example.; };
Add key statements to the server statements on a secondary name server: server <ip_address> {
keys { tsig_example };
};
```

Restart the BIND 9.x process.

## 1.73 BIND-9X-002050 A BIND 9.x server must implement NIST FIPS-validated cryptography for provisioning digital signatures and generating cryptographic hashes. (Manual)

Level: CAT II

Create new DNSSEC and TSIG keys using a FIPS 180-3 approved cryptographic
algorithm that meets or exceeds the strength of SHA-256.
