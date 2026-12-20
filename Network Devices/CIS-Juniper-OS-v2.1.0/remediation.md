# Remediation steps - CIS Juniper OS Benchmark v2.1.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Ensure Device is running Current Junos Software (Manual)

Level: L1

Software patching procedures may vary between different platforms or organizations and
can be accomplished using the CLI, the JWeb GUI, centrally through Junos Space or other
management platforms.
To update a standalone JUNOS Device through the CLI, first upload the desired software
image (downloaded from Juniper or your Support Partner) to the JUNOS Device in the
/var/tmp/ folder.
In most cases an upgrade is performed with the following command, issued from
Operational Mode:

```text
user@host> request system software add /var/tmp/<image name>
```

Where \<image name\> is the filename of the JUNOS image provided by Juniper.
NOTE - Updating JUNOS Software with this command will result in a reboot of the system
and loss of service.
In platforms deployed with redundant Routing Engines, as Virtual Chassis or as HA
Clusters, an In-Service Software Updates (or ISSU) may be supported. An ISSU update
updates and reboots each node or RE separately, failing services on to the other node/RE
prior to the reboot.
To perform an ISSU Update, on most platforms, issue the following command from
Operational Mode:

```text
user@host> request system software in-service-upgrade /var/tmp/<image name>
```

NOTE - The specific procedure and prerequisites for ISSU varies by platform and deployment
type. If some prerequisites (such as NSR or GRES) are not correctly configured a loss of
service may still occur.
Please refer to the documentation for your platform and network enviroment before
attempting to update software.

## 1.2 Ensure End of Life JUNOS Devices are not used (Manual)

Level: L1

Administrators should plan to retire all JUNOS Devices before they reach EOS/EOSE

## 1.3 Ensure device is physically secured (Manual)

Level: L1

While preventing all physical access is nearly impossible in some deployment scenarios,
such as for a Service Provider supplying Customer Premises Equipment (CPE), in most
cases the following minimum steps should be considered:
 The JUNOS Device should be deployed in a secure, locked room.
 Access logs should be maintained for the room, either electronically through use of
access cards or through a manual process for access to the key.
 Access to the room should be limited to only those personnel absolutely required.
 Use of CCTV to monitor sensitive areas and comms rooms.
 The room should ideally be equipped with Uninterruptible Power Supply (UPS) and
cooling facilities as well as be free from Electromagnetic Interference sources. Loss
of power (either malicious or accidental) or cooling can result in a loss of service.
These methods should be a bare minimum and other physical security options considered
when protecting a JUNOS Device which processes or transits sensitive data, such as
Encryption Keys, Credit Card or Personally Identifiable Information which may be in scope
for regulatory/industry compliance standards such as PCI DSS, GDPR or HIPAA.
In these situation Secure Hosting or Co-Location Facilities may be required and options
considered for Physical Security should include:
 24/7 Security Guards and Monitoring
 Biometric and/or Multi Factor access control
 Private Caged areas for secure equipment
 Additional alarm and monitoring systems to detect equipment being removed from
racks

## 1.4 Ensure configuration is backed up on a regular schedule (Manual)

Level: L1

A discussion of all possible backup methods is beyond the scope of this Benchmark.
Consider the Archival section of this Benchmark for one method of obtaining remote
backups whenever your configuration is changed.
CVS tools such as RANCID provide an alternative method to backup and manage
configuration files from a central location as well as keeping track of changes over time.
Also consider a method of maintaining offline copies of your backup data, such as tape
storage. This provides a vital tool in Disaster Recovery and is also extremely helpful when
recovering from a successful attack, as you can be certain that the attacker was unable to
alter the offline version.

## 1.5 Ensure backup data is stored and transferred securely (Manual)

Level: L1

A discussion of securing your backup services is beyond the scope of this Benchmark, but at
a minimum you should consider the following:
 Never transfer configuration files using plain text protocols such as Telnet or FTP.
Use SSH or SCP instead.
 Restrict access to backups to the least number of administrative users possible.
 Store offline backups in a physically secure, fire resistant, air tight safe.
 Log access and changes to backups.
 Secure any server that stores backups using the appropriate Center for Internet
Security Benchmark.
 Disable all unused services on the backup server.

## 1.6 Ensure maximum RAM is installed (Manual)

Level: L1

Installing the most RAM available for your system will both help to mitigate these attacks
and boost performance of your routers. In most cases RAM upgrades are extremely cost
effective way to increase router performance and survivability.

## 1.7 Ensure logging data is monitored (Manual)

Level: L1

## 1.8 Ensure Retired JUNOS Devices are Disposed of Securely (Manual)

Level: L1

To ensure that sensitive data is not lost when disposing of or redeploying retired JUNOS
Devices, it is essential that the system be fully zeroized. This process returns the system to
its original factory default state, with no root password set and all configuration, backups,
user specified options, encryption keys, etc deleted.
To zeroize a JUNOS Device, log in as a user with the maintenance permission or as root and
issue the following command from Operational Mode:

```text
root@host>request system zeroize media
```

The media option used above also undertakes a process to securely "scrub" onboard
memory and persistent media (such as flash, HDDs or SSDs) using a method equivalent to
"clearing" as specified in NIST SP800-88. Using the media option will take significantly
more time, as it repeatedly overwrites every area of storage with random data, but is
strongly recommended for all devices where the option is supported.
An increasing number of JUNOS Devices, such as the PTX5000 Series and some MX Series
routers, utilize a Disaggregated JUNOS Operating System which hosts JUNOS as a Virtual
Machine abstracting it from the physical Routing Engine hardware. In some instances the
request system zeroize command will zeroize the Guest JUNOS VM only, and not the
underlying Host OS. For these platforms the following command should be used from
Operational Mode:

```text
root@host>request vmhost zeroize
```

This command will clear both the JUNOS VM and the Host OS.
When some devices, such as EX or QFX Series, are deployed in Clusters, HA or Virtual
Chassis environments the request system zeroize media command may be ignored or
may operate on only the local node, so will need to be issued individually on each device
being disposed of.
Ensure you check the current documentation for the request system zeroize command
for your platform to ensure that all options are correctly specified and perform the
operation as intended.
Where possible, devices which are being "returned to base" from a deployment using third
parties for transport should be zeroized before shipping.

## 2.1 Ensure "Protect RE" Firewall Filter is set for inbound traffic to the Routing Engine (Manual)

Level: L1

A full discussion of Firewall Filters is beyond the scope of this Benchmark.
It is important to ensure that Firewall Filters include terms to match and accept all of your
required Routing Protocols, Management Services and any other services used on your
Junos Device. As noted elsewhere, it is strongly recommended that changes to Firewall
Filters applied to the Loopback interface always be applied using commit confirmed so that
the change will be automatically rolled back should the administrator lose connection after
committing the change.
To create a IPv4 firewall filter enter the following command from the [edit firewall]
hierarchy.

```text
[edit firewall]
user@host#edit family inet
[edit firewall family inet]
user@host#edit filter <filter name>
[edit firewall family inet filter <filter name>]
user@host#edit term <term name>
[edit firewall family inet filter <filter name> term <term name>] user@host#set from <match conditions>
user@host#set then <action>
```

An IPv6 firewall filter, if required, can be configured under the family inet6 from the same
hierarchy.
The following example filter allows SSH from the 192.168.1.0/24 network and OSPF from
10.0.0.0/8, while (implicitly) discarding all other traffic (without logging):

```text
firewall {
      family inet {
            filter ProtectRE {
                  term AllowOSPF {
                        from {
                             protocol ospf;
                             source-address 10.0.0.0/8;
                        }
                        then {
                             accept;
                        }
                  }
                  term AllowSSH {
                        from {
                             protocol tcp;
                             source-address 192.168.1.0/24;
                             destination-port ssh;
                        }
                        then {
                             accept;
                             log;
                             syslog;
                        }
                  }
            }
      }
}
```

Once a suitable filter has been configured, it must be applied to the Loopback interface,
using the following command from the [edit] hierarchy:

```text
[edit]
user@host#set interface lo0 unit 0 family inet filter input <filter name>
```

If additional Loopback Interface Units are configured (in other Routing Instances), the filter
should also be applied to these.
If IPv6 filters are also required, the same command is used but applying to family inet6.

## 2.2 Ensure "Protect RE" Firewall Filter includes explicit terms for all Management Services (Manual)

Level: L2

A full discussion of Firewall Filters is beyond the scope of this Benchmark.
It is important to ensure that Firewall Filters include terms to match and accept all of your
required Routing Protocols, Management Services and any other services used on your
Junos Device. As noted elsewhere, it is strongly recommended that changes to Firewall
Filters applied to the Loopback interface always be applied using commit confirmed so that
the change will be automatically rolled back should the administrator lose connection after
committing the change.
To create a IPv4 firewall filter enter the following command from the [edit firewall]
hierarchy.

```text
[edit firewall]
user@host#edit family inet
[edit firewall family inet]
user@host#edit filter <filter name>
[edit firewall family inet filter <filter name>]
user@host#edit term <term name>
[edit firewall family inet filter <filter name> term <term name>] user@host#set from <match conditions>
user@host#set then <action>
```

An IPv6 firewall filter, if required, can be configured under the family inet6 from the same
hierarchy.
Once a suitable filter has been configured, it must be applied to the Loopback interface,
using the following command from the [edit] hierarchy:

```text
[edit]
user@host#set interface lo0 unit 0 family inet filter input <filter name>
```

If additional Loopback Interface Units are configured (in other Routing Instances), the filter
should also be applied to these.
If IPv6 filters are also required, the same command is used but applying to family inet6.
To configure the CIS-Example-IPv4 shown previously in the Audit Procedure, we opted to
first configure a prefix-list each for our management-hosts and snmp-servers using the
following commands from the [edit policy-options] heirachy:

```text
[edit policy-options]
mwhite@SRX1# set prefix-list management-hosts 172.16.10.0/24
mwhite@SRX1# set prefix-list management-hosts 192.168.17.0/24
mwhite@SRX1# set prefix-list snmp-servers apply-path "snmp community <*> clients <*>"
```

The management-hosts prefix-list is a manual list of IP subnets which can be used in
multiple policies or terms. If we add or remote IPs on the list, it will cause all of the terms to
be updated, rather than having to manually update our management hosts in multiple
locations.
The snmp-servers prefix-list used an apply-path to return all configured SNMP Clients
(the Network Management Servers (NMS) which will be permitted to poll this Junos Device
using Simple Network Management Protocol) from elsewhere in the configuration. The
same technique can be used to create a list of all configured NTP Servers, BGP Peers and so
on. Lists created using an apply-path will automatically update when the source does, so if
we add a new SNMP Client, the prefix-list updated automatically.
We then created an IPv4 firewall filter from the [edit firewall] hierarchy:

```text
[edit firewall]
mwhite@SRX1# set family inet filter CIS-Example-IPv4 term AccpetSSH from source-prefix-list management-hosts
mwhite@SRX1# set family inet filter CIS-Example-IPv4 term AccpetSSH from destination-port ssh
mwhite@SRX1# set family inet filter CIS-Example-IPv4 term AccpetSSH then count SSH-Allowed
mwhite@SRX1# set family inet filter CIS-Example-IPv4 term AccpetSSH then log
mwhite@SRX1# set family inet filter CIS-Example-IPv4 term AccpetSSH then syslog
mwhite@SRX1# set family inet filter CIS-Example-IPv4 term AccpetSSH then accept
mwhite@SRX1# set family inet filter CIS-Example-IPv4 term AcceptHTTPS from source-prefix-list management-hosts
mwhite@SRX1# set family inet filter CIS-Example-IPv4 term AcceptHTTPS from destination-port https
mwhite@SRX1# set family inet filter CIS-Example-IPv4 term AcceptHTTPS then count HTTPS-Allowed
mwhite@SRX1# set family inet filter CIS-Example-IPv4 term AcceptHTTPS then log
mwhite@SRX1# set family inet filter CIS-Example-IPv4 term AcceptHTTPS then syslog
mwhite@SRX1# set family inet filter CIS-Example-IPv4 term AcceptHTTPS then accept
mwhite@SRX1# set family inet filter CIS-Example-IPv4 term AcceptSNMP from source-prefix-list snmp-servers
mwhite@SRX1# set family inet filter CIS-Example-IPv4 term AcceptSNMP from destination-port snmp
mwhite@SRX1# set family inet filter CIS-Example-IPv4 term AcceptSNMP then count SNMP-Poll-Allowed
mwhite@SRX1# set family inet filter CIS-Example-IPv4 term AcceptSNMP then accept
```

The first two terms AcceptSSH and AcceptHTTPS accept SSH and HTTPS traffic respectively
from any host listed in the the management-hosts prefix-list. Traffic matching these terms is
also logged and separate counters incremented each time the term is hit.
Term 3, AcceptSNMP accepts SNMP Polling from SNMP Clients (SNMP Servers) which were
automatically added to the snmp-servers prefix-list. As polling could be frequent, no
logging is used, but a counter is incremented.
The filter can now be applied to the Loopback interface, using the following command from
the [edit interfaces] hierarchy:

```text
[edit interfaces]
mwhite@SRX1# set unit 0 family inet filter input CIS-Example-IPv4
```

Note - The example filter above not complete and may not be suitable for all environments -
all other traffic to the Junos Device will be discarded.
Your filters should include terms for all of the Management, Monitoring and Automation
services, as well as any Routing Protocols or other services such as IPSEC or BFD in use in
your network.

## 2.3 Ensure "Protect RE" Firewall filter includes Rate-Limiting for Management Services terms (Manual)

Level: L2

A full discussion of Firewall Filters is beyond the scope of this Benchmark.
It is important to ensure that Firewall Filters include terms to match and accept all of your
required Routing Protocols, Management Services and any other services used on your
Junos Device. As noted elsewhere, it is strongly recommended that changes to Firewall
Filters applied to the Loopback interface always be applied using commit confirmed so that
the change will be automatically rolled back should the administrator lose connection after
committing the change.
In this example we will add Rate-Limiting to the Management Services terms configured in
Recommendation 2.2 Ensure "Protect RE" Firewall Filter includes explicit terms for all
Management Services Draft using the following commands from the [edit firewall]
hierarchy:
First we need to create the two 'policer' definitions, which can be re-used in multiple terms
of filters.

```text
[edit firewall]
mwhite@SRX1# set policer limit-10m if-exceeding bandwidth-limit 10m
mwhite@SRX1# set policer limit-10m if-exceeding burst-size-limit 625k
mwhite@SRX1# set policer limit-10m then discard
mwhite@SRX1# set policer limit-1m if-exceeding bandwidth-limit 1m
mwhite@SRX1# set policer limit-1m if-exceeding burst-size-limit 15k
mwhite@SRX1# set policer limit-1m then discard
```

These policers set a bandwidth-limit of 10Mb/s and 1Mb/s respectively, with an
appropriate burst-size set on each proportional to the configured limit to allow bursts to
briefly exceed the limit and smooth the impact of the policer on the service.
The limit-10m policer is then applied to both the AcceptSSH and AcceptHTTPS terms in the
CIS-Example-IPv4 configured previously. The policer applies separately for each term, so
SSH and HTTPS can receive 10Mb/s of traffic each, not a combined 10Mb/s between them.

```text
[edit firewall]
mwhite@SRX1# set family inet filter CIS-Example-IPv4 term AcceptSSH then policer limit-10m
mwhite@SRX1# set family inet filter CIS-Example-IPv4 term AcceptHTTPS then policer limit-10m
```

Finally, we apply the lower 'limit-1m' 1Mb/s policer to the existing AcceptSNMP term:

```text
[edit firewall]
mwhite@SRX1# set family inet filter CIS-Example-IPv4 term AcceptSNMP then policer limit-1m
```

If it is not already, the filter can now be applied to the Loopback interface, using the
following command from the [edit interfaces] hierarchy:

```text
[edit interfaces]
mwhite@SRX1# set unit 0 family inet filter input CIS-Example-IPv4
```

Note - The example filter above not complete and may not be suitable for all environments -
all other traffic to the Junos Device will be discarded.
Your filters should include terms for all of the Management, Monitoring and Automation
services, as well as any Routing Protocols or other services such as IPSEC or BFD in use in
your network.

## 2.4 Ensure "Protect RE" Firewall Filter includes explicit terms for all Protocols (Manual)

Level: L2

A full discussion of Firewall Filters is beyond the scope of this Benchmark.
It is important to ensure that Firewall Filters include terms to match and accept all of your
required Routing Protocols, Management Services and any other services used on your
Junos Device. As noted elsewhere, it is strongly recommended that changes to Firewall
Filters applied to the Loopback interface always be applied using commit confirmed so that
the change will be automatically rolled back should the administrator lose connection after
committing the change.
To create a IPv4 firewall filter enter the following command from the [edit firewall]
hierarchy.

```text
[edit firewall]
user@host#edit family inet
[edit firewall family inet]
user@host#edit filter <filter name>
[edit firewall family inet filter <filter name>]
user@host#edit term <term name>
[edit firewall family inet filter <filter name> term <term name>] user@host#set from <match conditions>
user@host#set then <action>
```

An IPv6 firewall filter, if required, can be configured under the family inet6 from the same
hierarchy.
Once a suitable filter has been configured, it must be applied to the Loopback interface,
using the following command from the [edit] hierarchy:

```text
[edit]
user@host#set interface lo0 unit 0 family inet filter input <filter name>
```

If additional Loopback Interface Units are configured (in other Routing Instances), the filter
should also be applied to these.
If IPv6 filters are also required, the same command is used but applying to family inet6.
In the example below, we add a new term AcceptBGP to the CIS-Example-IPv4 shown
previously in the Audit Procedure. We opted to first configure a prefix-list each for our
bgp-neighbors using the following command from the [edit policy-options] hierarchy:

```text
[edit policy-options]
mwhite@SRX1# set prefix-list bgp-neighbors apply-path "protocols bgp group <*> neighbor <*>"
```

The bgp-neighbors prefix-list used an apply-path to return all configured BGP Neighbors
configured for any group under the [edit protocols bgp] configuration. The same
technique can be used to create a list of all configured NTP Servers, SNMP Servers and so
on. Lists created using an apply-path will automatically update when the source
configuration does, so if we add a new BGP Neighbor, the prefix-list is updated
automatically.
NOTE - If you are running protocols in multiple Routing Instances, Logical Systems or similar
features, you may need to adjust your prefix-list and apply-path to reflect these additional
locations.
We can then add a new term to the existing CIS-Example-IPv4 firewall filter with the
following commands from the [edit firewall] hierarchy:

```text
[edit firewall]
mwhite@SRX1# set family inet filter CIS-Example-IPv4 term AccpetBGPfrom source-prefix-list bgp-neighbors
mwhite@SRX1# set family inet filter CIS-Example-IPv4 term AccpetBGP from protocol tcp
mwhite@SRX1# set family inet filter CIS-Example-IPv4 term AccpetBGP from destination-port bgp
mwhite@SRX1# set family inet filter CIS-Example-IPv4 term AccpetBGP then count BGP-Allowed
mwhite@SRX1# set family inet filter CIS-Example-IPv4 term AcceptBGP then accept
```

This filter matches traffic coming from any configured BGP Neighbor to TCP Port 179 and
accepts it, incrementing a named counter BGP-Allowed, which helps us with
troubleshooting and monitoring.
If it is not already, the filter can now be applied to the Loopback interface, using the
following command from the [edit interfaces] hierarchy:

```text
[edit interfaces]
mwhite@SRX1# set unit 0 family inet filter input CIS-Example-IPv4
```

Note - The example filter above not complete and may not be suitable for all environments -
all other traffic to the Junos Device will be discarded.
Your filters should include terms for all of the Management, Monitoring and Automation
services, as well as any Routing Protocols or other services such as IPSEC or BFD in use in
your network.

## 2.5 Ensure "Protect RE" Firewall Filter includes Flood Attack Protection terms (Manual)

Level: L2

A full discussion of Firewall Filters is beyond the scope of this Benchmark.
It is important to ensure that Firewall Filters include terms to match and accept all of your
required Routing Protocols, Management Services and any other services used on your
Junos Device. As noted elsewhere, it is strongly recommended that changes to Firewall
Filters applied to the Loopback interface always be applied using commit confirmed so that
the change will be automatically rolled back should the administrator lose connection after
committing the change.
In this example, we will add the new Flood Protection terms seen in the audit procedure to
our existing Firewall Filter from Recommendation 2.3 Ensure "Protect RE" Firewall filter
includes Rate-Limiting for Management Services terms using the following commands from
the [edit firewall] hierachy:
First we need to create an additional 'policer' definition, which can be re-used in multiple
terms of filters.

```text
[edit firewall]
mwhite@SRX1# set if-exceeding bandwidth-limit 100k
mwhite@SRX1# set if-exceeding burst-size-limit 15k
mwhite@SRX1# set then discard
```

This new policer enforces a bandwidth-limit of 100kb/s, with a burst-size proportional
to the configured limit to allow bursts to briefly exceed the limit and smooth the impact of
the policer on the service.
The new limit-100k policer is used in the new Limit-SYNFlood term, while the other new
terms re-use the limit-1m and limit-10m configured previously. A policer applies separately
for each term, so SSH, HTTPS and new terms re-using these policers can receive 10Mb/s of
traffic each, not a combined 10Mb/s between them.

```text
[edit firewall]
mwhite@SRX1# set term Limit-SYNFlood from source-prefix-list management-hosts
mwhite@SRX1# set term Limit-SYNFlood from protocol tcp
mwhite@SRX1# set term Limit-SYNFlood from tcp-flags "(syn & !ack) | fin | rst"
mwhite@SRX1# set term Limit-SYNFlood then policer limit-100k
mwhite@SRX1# set term AcceptICMP from icmp-type echo-request
mwhite@SRX1# set term AcceptICMP from icmp-type echo-reply
mwhite@SRX1# set term AcceptICMP from icmp-type unreachable
mwhite@SRX1# set term AcceptICMP from icmp-type time-exceeded
mwhite@SRX1# set term AcceptICMP then policer limit-1m
mwhite@SRX1# set term AcceptICMP then accept
mwhite@SRX1# set term AcceptTCP-Established from source-port ssh
mwhite@SRX1# set term AcceptTCP-Established from tcp-established
mwhite@SRX1# set term AcceptTCP-Established then policer limit-10m
mwhite@SRX1# set term AcceptTCP-Established then accept
mwhite@SRX1# set term AcceptTraceroute from protocol udp
mwhite@SRX1# set term AcceptTraceroute from destination-port 33434-33523
mwhite@SRX1# set term AcceptTraceroute then policer limit-1m
mwhite@SRX1# set term AcceptTraceroute then accept
```

Because the Limit-SYNFlood term needs to be executed before any TCP Services like SSH,
HTTPS or BGP, we will move the term ahead of the AcceptSSH term configured previously:

```text
[edit firewall]
mwhite@SRX1# insert family inet filter CIS-Example-IPv4 term Limit-SYNFlood before term AcceptSSH
```

If it is not already, the filter can now be applied to the Loopback interface, using the
following command from the [edit interfaces] hierarchy:

```text
[edit interfaces]
mwhite@SRX1# set unit 0 family inet filter input CIS-Example-IPv4
```

Note - The example filter above not complete and may not be suitable for all environments -
all other traffic to the Junos Device will be discarded.
Your filters should include terms for all of the Management, Monitoring and Automation
services, as well as any Routing Protocols or other services such as IPSEC or BFD in use in
your network.

## 2.6 Ensure firewall filters contain explicit deny and log term (Manual)

Level: L2

To create a firewall filter term enter the following command from the [edit firewall
family \<family\> filter \<filter name\>] hierarchy.

```text
[edit firewall family inet filter <filter name>]
user@host#set term <term name> then discard
user@host#set term <term name> then syslog
user@host#set term <term name> then log
```

## 2.7 Ensure internal sources are blocked on external networks (Manual)

Level: L2

To create a firewall filter term enter the following command from the [edit firewall
family \<family\> filter \<filter name\>] hierarchy.

```text
[edit firewall family inet filter <filter name>]
user@host#edit term <term name>
[edit firewall family inet filter <filter name> term <term name>] user@host#set from source-address 127.0.0.0/8
user@host#set from source-address 10.0.0.0/8
user@host#set from source-address 0.0.0.0/32
user@host#set from source-address 172.16.0.0/12
user@host#set from source-address 192.168.0.0/16
user@host#set from source-address 192.0.2.0/24
user@host#set from source-address 169.254.0.0/16
user@host#set from source-address 198.18.0.0/15
user@host#set from source-address 198.51.100.0/24
user@host#set from source-address 203.0.113.0/24
user@host#set from source-address 224.0.0.0/8
user@host#set from source-address 255.255.255.255/32
user@host#set from source-address
user@host#set then discard
user@host#set then syslog
user@host#set then log
```

NOTE - At least one further term must be included in this firewall filter to allow legitimate
traffic.

## 3.1.1 Ensure Caller ID is set (Automated)

Level: L1

If you have configured a dialer interface to accept incoming calls, you should restrict the
allowable Caller ID by entering the following command under the [edit interfaces dln unit 0
dialer-options] hierarchy (where n is the dialer interface number);

```text
[edit interfaces dln unit 0 dialer-options]
user@host#set incoming-map caller <Approved CallerID Number>
```

Up to 15 caller numbers may be configured on a dialer interface, repeat the command
above for each number you wish to add.

## 3.1.2 Ensure access profile is set to use CHAP (Automated)

Level: L1

If you have configured a dialer interface to accept incoming calls, you should configure
CHAPS authentication using the following commands from the indicated hierarchy (where
n is the interface number);

```text
[edit access]
user@host#set profile <profile name> client <username> chap-secret <password> user@host#top
user@host#edit interface dl <n> unit 0
[edit interfaces dl <n> unit 0]
user@host#set ppp-options chap access-profile <profile name>
```

Repeat the first command for each user that is required.

## 3.1.3 Forbid Dial in Access (Automated)

Level: L2

If you have configured a dialer interface to accept incoming calls, you should disable it
using the following commands from the [edit interfaces] hierarchy (where n indicates
the interface number);

```text
[edit interfaces]
user@host#delete interface dl <n>
```

## 3.2.1 Ensure VRRP authentication-key is set (Automated)

Level: L2

If you have configured VRRP on one or more interfaces you should configure authentication
using the following commands from the [edit interfaces \<interface name\> unit
\<unit number\> family inet address \<ip address\>] hierarchy;

```text
[edit interfaces `<interface name> unit <unit number> family inet address <ip
address>`]
user@host#set vrrp-group <group number> authentication-key <key>
```

## 3.2.2 Ensure authentication-type is set to MD5 (Automated)

Level: L2

If you have configured VRRP on one or more interfaces you can configure authentication
using MD5-HMAC with the following commands from the [edit interfaces \<interface
name\> unit \<unit number\> family inet address \<ip address\>] hierarchy;

```text
[edit interfaces <interface name> unit  <unit number> family inet address <ip
address>]
user@host#set vrrp-group <group number> authentication-type md5
```

## 3.3 Ensure unused interfaces are set to disable (Manual)

Level: L1

To disable an interface enter the following command from the [edit interfaces
\<interface name\>] hierarchy.

```text
[edit interfaces <interface name>]
user@host#set disable
```

## 3.4 Ensure interface description is set (Automated)

Level: L1

To configure an interface description enter the following command from the[edit interfaces
unit ] hierarchy.

```text
[edit interfaces <interface name> unit <unit number>]
user@host#set description <description>
```

## 3.5 Ensure proxy-arp is disabled (Automated)

Level: L2

To disable Proxy ARP enter the following command from the [edit interfaces
\<interface name\> unit \<unit number\>] hierarchy:

```text
[edit interfaces <interface name> unit <unit number>]
user@host#delete proxy-arp
```

## 3.6 Ensure ICMP Redirects are set to disabled (on all untrusted IPv4 networks) (Manual)

Level: L1

To disable ICMP Redirect message generation on an untrusted network interface, issue the
following command from the [edit interfaces] hierarchy;

```text
[edit interfaces]
user@host#set <interface name> unit <unit number> family <address family> no-redirects
```

## 3.7 Ensure ICMP Redirects are set to disabled (on all untrusted IPv6 networks) (Manual)

Level: L1

To disable ICMP Redirect message generation on an untrusted network interface, issue the
following command from the [edit interfaces] hierarchy;

```text
[edit interfaces]
user@host#set <interface name> unit <unit number> family <address family> no-redirects
```

## 3.8 Ensure Loopback interface address is set (Automated)

Level: L2

To create a loopback interface enter the following command from the [edit interfaces]
hierarchy:

```text
[edit interfaces]
user@host#set lo0 unit 0 family inet address <ip address>
```

## 3.9 Ensure only one loopback address is set (Automated)

Level: L1

To remove an additional loopback addresses enter the following command from the [edit
interfaces] hierarchy for each address to be removed:

```text
[edit interfaces]
user@host#delete lo0 unit <unit number> family <address family> address <address to be removed>
```

## 3.10 Ensure inbound firewall filter is set for Loopback interface (Automated)

Level: L2

To apply a firewall filter to the loopback interface enter the following command from the
[edit interfaces] hierarchy:

```text
[edit interfaces]
user@host#set lo0 unit 0 family inet filter input <filter name>
```

## 4.1.1 Ensure peer authentication is set to MD5 (Automated)

Level: L1

If you have deployed BGP in your network you should authenticate all neighbors.
Authentication can be configured at the Global, Group or Neighbor level, with more specific
settings overriding less specific. For eBGP a different MD5 password should be configured
for each neighbor or peer. For iBGP neighbors the same key may be used globally or
different keys may be used by group or neighbor as appropriate to your infrastructure. To
configure BGP Authentication at the globally enter the following command at the [edit
protocols bgp] hierarchy:

```text
[edit protocols bgp]
user@host#set authentication-key <md5 key>
```

To configure BGP Authentication at the group level enter the following command at the
[edit protocols bgp] hierarchy:

```text
[edit protocols bgp]
user@host#set group <group name> authentication-key <md5 key>
```

Finally, to configure BGP Authentication at the neighbor level enter the following command
at the [edit protocols bgp group \<group name\>] hierarchy:

```text
[edit protocols bgp group <group name>]
user@host#set neighbor <neighbor IP> authentication-key <md5 key>
```

Remember that more specific settings override less specific settings, so a key set at the
neighbor level will be used even if keys are also set at the group and global levels.

## 4.1.2 Ensure peer authentication is set to IPSEC SA (Manual)

Level: L2

To setup IPSEC SA based authentication, first configure a Security Association at the [edit
security ipsec] hierarchy;

```text
[edit security ipsec]
edit security-association <SA name>
set description <description>
set mode transport
set manual direction bidirectional protocol ah
set manual direction bidirectional authentication algorithm <authentication
method>
set manual direction bidirectional authentication key <key>
```

The SA must be bi-directional and must be configured with the same parameters on all
neighbors reachable on the intended interface. Note that only Authenticated Header is
configured in this example which provides mutual authentication but does not encrypt BGP
protocol messages in transit.
To configure IPSEC SA based authentication globally for BGP, issue the following command
from the [edit protocols bgp] hierarchy;

```text
[edit protocols bgp]
user@host#set ipsec-sa
```

To configure IPSEC SA based authentication for a group, issue the following command from
the [edit protocols bgp group \<group name\>] hierarchy;

```text
[edit protocols bgp group <group name>]
user@host#set ipsec-sa <SA name>
```

To configure IPSEC SA based authentication for a neighbor, issue the following command
from the [edit protocols bgp group \<group name\> neighbor \<neighbor ip address\>]
hierarchy;

```text
[edit protocols bgp group <group name> neighbor <neighbor ip address>] user@host#set ipsec-sa <SA name>
```

## 4.1.3 Ensure EBGP peers are set to use GTSM (Automated)

Level: L1

If you have deployed multihop in your network but do not have any peers more then 1 hop
away, disable multihop with the following command from the [edit protocols bgp],
[edit protocols bgp group \<group name\>] or [edit protocols bgp group \<group
name\> neighbor \<neighbor address\>] depending at which level you have configured
multihop;

```text
[edit protocols bgp]
user@host#delete multihop
```

To change the number of hops distance from which a route update can originate, enter the
following command from the [edit protocols bgp group \<group name\>] to apply
multihop to a group or [edit protocols bgp group \<group name\> neighbor \<neighbor
address\>] to apply multihop to a single neighbor;

```text
[edit protocols bgp group <group name>]
user@host#set multihop ttl <number of hops>
```

Remember that, in both cases, more specific settings override less specific ones. So if
multihop is set to 5 at the neighbor level, but the default of 1 at the global level, the
neighbor level setting will apply for communications with that peer.

## 4.1.4 Ensure Bogon Filtering is set (where EBGP is used) (Manual)

Level: L2

JUNOS offers a variety of options for filtering Bogons and Martians, which is why this item
is not scored. Some of the more common options are discussed below.
1 - The Martian Table Most Martian space (but not all, else you would not be able to use
your router on private networks) is blocked using the Martian Routing Table, which is
discussed elsewhere in this Benchmark and configured under the [edit routing-options
martians] hierarchy. Route updates for prefixes in this special table are ignored, so adding
Bogons here will prevent them being learned through any routing protocol.
2 - Ingress Prefix Filtering Ingress Filtering should be used on eBGP sessions to prevent
your own prefixes being advertised back to your network or, in the case of ISP networks,
customer networks advertising prefixes other than those allocated to them.
The other filtering types are covered previously. Prefix lists are configured under the [edit
policy-options] hierarchy, but are discussed here as they are applied under the [edit
protocols bgp \<group name\>] hierarchy. First configure a policy:

```text
[edit policy-options]
user@host#edit policy-statement <policy name> term <term name>
[edit policy-options policy-statement <policy name> <term name>] user@host#set from route-filter <network>/<mask> <exact | orlonger | prefix-length-range <start>-<end>> reject
```

The last stage should be repeated for each prefix required, but as several options are
shown, a couple of examples are given below:

```text
[edit policy-options <policy name> <term name>]
user@host#set from route-filter 0.0.0.0/0 exact reject
user@host#set from route-filter 10.0.0.0/8 orlonger reject
user@host#set from route-filter 0.0.0.0/0 prefix-length-range /29-/32 reject
```

The first line in the example rejects a default route advertised to the router and only that
route. The second line will filter any route from the 10.0.0.0/8 range, for instance
10.1.1.0/24 or 10.2.0.0/16. The final line is a little more complex, this will reject any route
with a mask length of /29, /30, /31 or /32 (generally eBGP routes should be summarized
into larger prefixes than this). Having defined a policy, we need to apply it.
As with most other BGP configuration options, you can apply the policy at Global, Group or
Neighbor levels as suites your needs. In this example we will apply the policy to a group
containing all our eBGP peers:

```text
[edit protocols bgp group <group name>]
user@host#set import <policy name/s>
```

3 - Peering with a Bogon Route Server As far as I am aware, the idea of using a BGP
Peering session to a Route Server for updates on Bogon networks was hatched by Team
Cymru and they offer a free, public Bogon Route Server, which you can peer with to keep
you Bogon list up to date. The theory works equally well by peering to a route server of
your own, allowing a greater degree of control over your Bogon list updates for your
organization if desired. First a static route is created and configured to discard traffic. An
address that is reserved for Test or Example networks is used, you may need to allow this
/32 prefix in the Martian Table:

```text
[edit routing-options]
user@host#set static route 192.0.2.1/32 discard no-readvertise retain
```

An import policy should be set to match prefixes from the route servers AS and the
Community (if used) for Bogon updates, setting the next hop to 192.0.2.1 and accepting the
route.

```text
[edit policy-options]
user@host#edit policy-statement <policy name> term <term name>
[edit policy-options policy-statement <policy name> term <term name>] user@host#set from protocol bgp as-path <peer AS> community <community> user@host#set then next-hop 192.0.2.1
```

Finally the BGP Peering and Group is configured with the import policy above and not to
export. In addition security options covered in other recommendations should be used:

```text
[edit protocols bgp <group name>]
user@host#set type external description "bogon route servers"
user@host#set import <policy name>
user@host#set peer-as <AS of Route Server>
user@host#set neighbor <neighbors IP>
user@host#set local-address <local IP to use for peering>
```

## 4.1.5 Ensure Ingress Filtering is set for EBGP peers (Manual)

Level: L1

From the [edit policy-options] hierarchy, define a new policy by issuing the following
commands:

```text
[edit policy-options]
user@host#edit policy-statement <policy name> term <term name>
[edit policy-options policy-statement <policy name> term <term name>]
user@host# set from route-filter <network>/<mask> <exact | orlonger | prefix-length-range <start>-<end>> reject
```

Now apply the policy, either globally, to a group or to an individual peer as required by
your environment.

```text
[edit protocols bgp <group name>]
user@host#set import <policy name>
```

## 4.1.6 Ensure RPKI is set for Origin Validation of EBGP peers (Manual)

Level: L2

Configuration and deployment of an RPKI Validator and a full discussion of all
configuration options is beyond the scope of this Benchmark.
To configure an RPKI Validator Server, issue following commands from the [edit
routing-options] configuration hierarchy:

```text
[edit routing-options]
user@host# set validation group <group-name> session <RPKI Server IP> port <RPKI Server Port> local-address <Local IP>
```

Where:

\<group-name\> is a descriptive name chosen for the RPKI Server

\<RPKI Server IP\> is the IP address used on the RPKI Validator for the RPKI-RTR
protocol

\<RPKI Server Port\> is the port configured on RPKI Validator for the RPKI-RTR
protocol

\<Local IP\> is a Local Interface address that the Router should use as the source for
RPKI-RTR sessions
**Note ** - If multiple Logical Systems are configured, RPKI Validation will need to be
configured separately for all LSYS being used for Public BGP Peering.
Next create a Routing Policy to accept or reject routes based on the RPKI Validation
Database, using the following commands for each term from the [edit policy-options]
heirachy:

```text
[edit policy-options]
user@host# set policy-statement <policy-name> term <term-name> from protocol bgp
user@host# set policy-statement <policy-name> term <term-name> from validation-database <RPKI Database Result>
user@host# set policy-statement <policy-name> term <term-name> then validation-state <RPKI State>
user@host# set policy-statement <policy-name> term <term-name> then <action>
```

Where:

\<policy-name\> is a descriptive name for the Routing Policy

\<term-name\> is a descriptive name for the Term

\<RPKI Database Result\> is the result returned by the RPKI Validator

\<RPKI State\> is the RPKI State to be recorded locally for the route (normally the
same as the RPKI Validator result)

\<action\> is a Routing Policy action such as to accept or reject the route
These steps can be repeated until all of your required terms and actions are configured.
Here we create the rpki-validation Routing Policy given in the Audit Procedure example:

```text
[edit policy-options]
user@host# set policy-statement rpki-validation term valid from protocol bgp
user@host# set policy-statement rpki-validation term valid from validation-database valid
user@host# set policy-statement rpki-validation term valid then validation-state valid
user@host# set policy-statement rpki-validation term valid then accept
user@host# set policy-statement rpki-validation term invalid from protocol bgp
user@host# set policy-statement rpki-validation term invalid from validation-database invalid
user@host# set policy-statement rpki-validation term invalid then validation-state invalid
user@host# set policy-statement rpki-validation term invalid then reject
user@host# set policy-statement rpki-validation term unknown from protocol bgp
user@host# set policy-statement rpki-validation term unknown then validation-state unknown
user@host# set policy-statement rpki-validation term unknown then accept
```

The final term matches on all BGP Routes which do not return either valid or invalid
from the RPKI Server, so does not require the additional match condition on the
validation-database result.
The RPKI Routing Policy should now be applied to all BGP Neighbours or Groups used for
Public BGP peering using the following commands from the [edit protocols bgp]
configuration heirachy:

```text
[edit protocols bgp]
user@host# set group <group-name> import <policy-name>
```

OR

```text
[edit protocols bgp]
user@host# set neighbor <Neighbor IP> import <policy-name>
```

Where:
 is the name of the BGP Group
 is the Routing Policy configured in the previous step
 is the IP Address of the individual neighbor to which policy will be applied
Note - Other BGP Import policies may already be applied, it is important to ensure all policy is
applied correctly and in the correct order to prevent disruption to the network.

## 4.2.1 Ensure IS-IS neighbor authentication is set to MD5 (Automated)

Level: L1

If you have deployed IS-IS in your network you should use MD5 authentication for all
neighbors at each IS-IS Level configured.
To configure MD5 authentication and the secret key to be used, issue the following
commands from the [edit protocols isis] hierarchy:

```text
[edit protocols isis]
user@host#set level <level> authentication-type md5
user@host#set level <level> authentication-key <key>
```

## 4.2.2 Ensure IS-IS neighbor authentication is set to SHA1 (Automated)

Level: L2

If you have deployed IS-IS in your network you should consider configuring Hitless Key
Rollover with SHA1 authentication for all neighbors at each IS-IS Level configured.
First a key-chain must be configured. The same key-chain may be used for multiple levels
or separate key-chains used for each level (or even for individual interfaces where
required). From the [edit security authentication-key-chains] hierarchy issue the
following commands:

```text
[edit security authentication-key-chains]
user@host#set key-chain <name> key <key number> secret "<secret key>" user@host#set key-chain <name> key <key number> start-time "<yyyy-mm-dd.hh:mm:ss>"
user@host#set key-chain <name> key <key number> algorithm hmac-sha-1 user@host#set key-chain <name> key <key number> options isis-enhanced
```

The start-time must be provided for all keys and provides the mechanism for controlled
key rollover. Keys with a start time in the future can be configured across all of the devices
in advance, when the time is reached all of the devices will hitlessly rollover to the new
keys without disruption to IS-IS Adjacencies.
Next the key should be set for all Levels at which SHA1 HMAC authentication will be used.
From the [edit protocols isis] hierarchy, issue the following command:

```text
[edit protocols isis]
user@host#set level <level> authentication-key-chain <name>
```

Where a different key is required for a specific area or interface, the key-chain used at the
Level can be overridden on a per interface per level basis using the following command
from the `[edit protocols isis]' hierarchy:

```text
[edit protocols isis]
user@host#set interface <interface name> level <level> hello-authentication-key-chain <name>
```

Note - Only the setting of the authentication-key-chain on a per level basis is included in the
audit procedure for scoring this recommendation, the per interface override is included as
additional information only.

## 4.2.3 Ensure authentication check is not suppressed (Automated)

Level: L1

If you have deployed IS-IS in your network and have disabled authentication checking, re-
enable it by issuing the following command from the [edit protocols isis] hierarchy for
each level at which it had been set:

```text
[edit protocols isis]
user@host#delete level <level> no-authentication-check
```

## 4.2.4 Ensure loose authentication check is not configured (Automated)

Level: L1

If you have deployed IS-IS in your network and have enabled loose authentication checking,
re-enable it by issuing the following command from the [edit protocols isis] hierarchy:

```text
[edit protocols isis]
user@host#delete loose-authentication-check
```

## 4.2.5 Ensure IS-IS Hello authentication check is not suppressed (Automated)

Level: L1

If you have deployed IS-IS in your network and have disabled hello authentication
checking, re-enable it by issuing the following command from the [edit protocols isis]
hierarchy for each level at which it was configured:

```text
[edit protocols isis]
user@host#delete level <level> no-hello-authentication
```

## 4.2.6 Ensure PSNP authentication check is not set to suppressed (Automated)

Level: L1

If you have deployed IS-IS in your network and have disabled PSNP authentication
checking, re-enable it by issuing the following command from the [edit protocols isis]
hierarchy for each level at which it was set:

```text
[edit protocols isis]
user@host#delete level <level> no-psnp-authentication
```

## 4.2.7 Ensure CSNP authentication check is not set to suppressed (Automated)

Level: L1

If you have deployed IS-IS in your network and have disabled CSNP authentication
checking, re-enable it by issuing the following command from the [edit protocols isis]
hierarchy for each level at which it was set:

```text
[edit protocols isis]
user@host#delete level <level> no-csnp-authentication
```

## 4.3.1 Ensure OSPF authentication is set to MD5 (Automated)

Level: L1

To configure MD5 based authentication, first configure the authentication type at the [edit
protocols ospf area \<area number\>] hierarchy (this step is not required on all versions
of JUNOS):

```text
[edit protocols ospf area <area number>]
user@host#set authentication-type md5
```

The key must then be configured for any interfaces in the area

```text
[edit protocols ospf area <area number>]
user@host#set interface <interface number> authentication md5 <key number> <key>
```

The parameter needs to be the same across all routers in the area and is there to provide a
method for transitioning from old to new keys.

## 4.3.2 Ensure OSPF authentication is set to IPSEC SA with SHA (Automated)

Level: L2

To setup IPSEC SA based authentication, first configure a Security Association at the [edit
security ipsec] hierarchy;

```text
[edit security ipsec]
edit security-association <SA name>
set description <description>
set mode transport
set manual direction bidirectional protocol ah
set manual direction bidirectional algorithm hmac-sha1-96
set manual direction bidirectional authentication key <key>
```

The SA must be bi-directional and must be configured with the same parameters on all
neighbors reachable on the intended interface.
Note that only Authenticated Header is configured in this example which provides mutual
authentication but does not encrypt OSPF protocol messages in transit.
Next configure IPSEC SA based authentication for one or more interfaces which OSPF will
be run over from the [edit protocols ospf] hierarchy;

```text
[edit protocols ospf]
user@host#set area <area number> interface <interface number> ipsec-sa <SA
name>
```

## 4.4.1 Ensure OSPFv3 authentication is set to IPSEC SA (Automated)

Level: L1

To setup IPSEC SA based authentication, first configure a Security Association at the [edit
security ipsec] hierarchy;

```text
[edit security ipsec]
edit security-association <SA name>
set description <description>
set mode transport
set manual direction bidirectional protocol ah
set manual direction bidirectional algorithm hmac-sha1-96
set manual direction bidirectional authentication key <key>
```

The SA must be bi-directional and must be configured with the same parameters on all
neighbors reachable on the intended interface.
Note that only Authenticated Header is configured in this example which provides mutual
authentication but does not encrypt OSPFv3 protocol messages in transit.
Next configure IPSEC SA based authentication for one or more interfaces which OSPF will
be run over from the [edit protocols ospfv3] hierarchy;

```text
[edit protocols ospfv3]
user@host#set area <area number> interface <interface number> ipsec-sa <SA
name>
```

## 4.5.1 Ensure RIP authentication is set to MD5 (Automated)

Level: L1

If you have deployed RIP in your network you should use MD5 authentication for all
neighbors. To configure authentication enter the following command from the [edit
protocols rip] hierarchy:

```text
[edit protocols rip]
user@host#set authentication-type md5
user@host#set authentication-key <key>
```

## 4.5.2 Ensure RIP is set to check for zero values in reserved fields (Automated)

Level: L1

If you have deployed RIP in your network and disabled zero value checking of reserved
fields, you should re-enable it by issuing the following command from the [edit protocols
rip] hierarchy:

```text
[edit protocols rip]
user@host#set check-zero
```

## 4.6.1 Ensure BFD Authentication is Set (Automated)

Level: L2

If you have deployed BFD, authentication can be configured by issuing the following
commands.
First set the authentication algorithm and keychain from the appropriate [.* bfd-
liveness-detection] hierarchy, in this example we are configuring BFD Authentication
for OSPF Neighbors on Interface Ge-0/0/0.0:

```text
[edit protocols ospf interface ge-0/0/0.0 bfd-liveness-detection] user@host#set authentication algorithm <algorithm>
user@host#set authentication key-chain <key-chain>
```

Where:
 \<algorithm\> is either keyed-md5, keyed-sha-1, meticulous-keyed-md5 or
meticulous-keyed-sha-1, which is preferred but is not compatible with NSR and
other failover options.
 \<key-chain\> is the name of a configured key-chain (see below).
If a Key Chain is not already defined, you should create one by issuing the following
command at the [edit security authentication-key-chains] hierarchy:

```text
[edit security authentication-key-chains]
user@host#set key-chain <key-chain> key <key number> secret <key>
```

Where:
 \<key-chain\> is the name of the key-chain already configured for the BFD session
 \<key number\> is the number to identify this key, used for key rollover
 \<key\> is the Shared Secret Key
The \<algorithm\> and \<key\> must be the same on all devices which will use the BFD session
being configured.
If the BFD Session is already in use, setting Authentication on one side before the other will
cause the BFD Session (and the associated routes or adjacencies) to be declared down
resulting in loss of traffic. To aide in rollout of BFD Authentication, JUNOS Devices can
operate in a "Loos Authentication Check" mode, whereby they will send Authentication
information, but will not reject unauthenticated messages.
This should be used in transition only and can be configured with the following command
from the same [.* bfd-liveness-detection] hierarchy:

```text
[edit protocols ospf interface ge-0/0/0.0 bfd-liveness-detection] user@host#set authentication loose-check
```

BFD may be configured at a wide variety of configuration hierarchies, for different
Protocols, Routing Instances or even for Static Routes. The bfd-liveness-detection
hierarchy is the same at each level it is used, so the Remediation Process is the same and
should be applied at each hierarchy indicated in the Audit Procedure.

## 4.6.2 Ensure BFD Authentication is Not Set to Loose-Check (Automated)

Level: L2

If you have deployed BFD with Loose Authentication Checking, it can be disabled by issuing
the appropriate [.* bfd-liveness-detection] hierarchy, in this example we are
configuring BFD Authentication for BGP:

```text
[edit protocols bgp bfd-liveness-detection]
user@host# delete authentication loose-check
```

BFD may be configured at a wide variety of configuration hierarchies, for different
Protocols, Routing Instances or even for Static Routes. The bfd-liveness-detection
hierarchy is the same at each level it is used, so the Remediation Process is the same and
should be applied at each hierarchy indicated in the Audit Procedure.

## 4.7.1 Ensure authentication is set to MD5 (Automated)

Level: L1

If you have deployed LDP in your network you should use MD5 authentication for all
neighbors.
To configure authentication for a session-group enter the following command from the
[edit protocols ldp] hierarchy:

```text
[edit protocols ldp]
user@host#set session-group <Destination IP Address or IP/Mask> authentication-key <key>
```

## 4.7.2 Ensure authentication is set to AES-CMAC (Automated)

Level: L2

If you have deployed LDP in your network you should use strong authentication for all
neighbors.
Both AES-CMAC and SHA1-HMAC authentication require a keychain to be configured on the
device under the [edit security authentication-key-chains] hierarchy with at least
one key which has a start time in the past.

```text
[edit security authentication-key-chains]
user@host#set key-chain <name> key <key number> start-time <YYYY-MM-DD.HH:MM> user@host#set key-chain <name> key <key number> secret <secret key>
```

The chosen algorithm and keychain should then be configured for all session groups from
the [edit protocols ldp] hierarchy:

```text
[edit protocols ldp]
user@host#set session-group <Destination IP Address or IP/Mask> authentication-algorithm aes-128-cmac-96
user@host#set session-group <Destination IP Address or IP/Mask> authentication-key-chain <name>
```

or for SHA1 :

```text
[edit protocols ldp]
user@host#set session-group <Destination IP Address or IP/Mask> authentication-algorithm hmac-sha-1-96
user@host#set session-group <Destination IP Address or IP/Mask> authentication-key-chain <name>
```

## 4.8.1 Ensure authentication is set to MD5 (Automated)

Level: L1

If you have deployed MSDP, authentication can be configured on a peer by peer basis, by
issuing the following command from the [edit protocols msdp] hierarchy:

```text
[edit protocols msdp]
user@host#set peer <peer address> authentication-key <key>
```

## 4.9.1 Ensure Secure Neighbor Discovery is configured (Automated)

Level: L2

If you have deployed IPv6 you can configure SEND by issuing the following commands from
the [edit protocols neighbor-discovery] hierarchy: If you have not already done so,
you will need to generate or install an RSA key pair, to generate a new pair enter the
following command:

```text
user@host>request pki generate-key-pair <name> <ca-profile>
```

Next, set the security level to define how unsecure NDP messages should be handled. If only
a subset of devices will be configured to use SEND, then use the default option. If all nodes
on the segment require protection, which is recommended, use the secure-messages-only
option:

```text
[edit protocols neighbor-discovery]
user@host#set secure security-level secure-messages-only
```

Finally, specify the key pair and details you generated/installed earlier:

```text
[edit protocols neighbor-discovery]
user@host#set secure cryptographic-address key-pair <name>
user@host#set secure cryptographic-address key-length <length>
```

For more details on configuring Public/Private Key Pairs in JUNOS please refer to:
Generating a Public-Private Key Pair, JUNOS Software Security Configuration Guide, Juniper
Networks

## 4.10.1 Ensure ICMP Router Discovery is disabled (Automated)

Level: L1

If you have configured ICMP Router Discovery and do not require it, you can disable it by
issuing the following command from the [edit protocols router-discovery] hierarchy:

```text
[edit protocols router-discovery]
user@host#set disable
```

## 4.11.1 Ensure authentication is set to MD5 (Automated)

Level: L1

If you have configured RSVP you can add authentication by issuing the following command
from the [edit protocols rsvp] hierarchy:

```text
[edit protocols rsvp]
user@host#set interface <interface name> authentication-key <key>
```

## 4.12.1 Ensure LLDP is Disabled if not Required (Manual)

Level: L2

To turn off LLDP globally for all interfaces, issue the following command from the [edit
protocols] configuration hierarchy:

```text
[edit protocols]
user@host# set lldp disable
```

Sending of LLDPDUs will be disabled, while any LLDP related configuration will be retained
(but ignored).
Alternatively, you may wish to disable LLDP on a per-interface basis by issuing the
following command from the [edit protocols] configuration hierarchy:
To disable LLDP for a specific interface, leaving LLDP enabled for all others:

```text
[edit protocols]
user@host# set lldp interface <interface name> disable
```

Or to disable LLDP for all interfaces and allow only for specific ports:

```text
[edit protocols]
user@host# delete lldp interface all
user@host# set lldp interface <interface name>
```

This procedure should be repeated for all Routing Instances/Logical Systems where LLDP
is configured but not required.

## 4.12.2 Ensure LLDP-MED is Disabled if not Required (Manual)

Level: L2

To turn off LLDP-MED globally for all interfaces, issue the following command from the
[edit protocols] configuration hierarchy:

```text
[edit protocols]
user@host# set lldp-med interface all disable
```

Sending of LLDPDUs will be disabled, while any other LLDP-MED related configuration will
be retained (but ignored).
Alternatively, you may wish to disable LLDP on a per-interface basis by issuing the
following command from the [edit protocols] configuration hierarchy:
To disable LLDP-MED for a specific interface, leaving LLDP-MED enabled for all others:

```text
[edit protocols]
user@host# set lldp-med interface <interface name> disable
```

Or to disable LLDP-MED for all interfaces and allow only for specific ports:

```text
[edit protocols]
user@host# set lldp-med interface all disable
user@host# set lldp-med interface <interface name>
```

This procedure should be repeated for all Routing Instances/Logical Systems where LLDP-
MED is configured but not required.

## 5.1 Ensure Common SNMP Community Strings are NOT used (Automated)

Level: L1

If you have deployed SNMPv1 or SNMPv2c on your router using one of these strings,
rename the community using the following command under the [edit snmp] hierarchy;

```text
[edit snmp]
user@host#rename community <old community> to community <new community>
```

## 5.2 Ensure SNMPv1/2 are set to Read Only (Automated)

Level: L1

If you have deployed SNMP below Version 3 on your router with Read-Write access, delete
the associated community using the following command under the [edit snmp] hierarchy;

```text
[edit snmp]
user@host#delete community <community>
```

Alternatively you can set the communities authorization level to Read Only with the
following command from the [edit snmp \<community\>] hierarchy;

```text
[edit snmp]
user@host#set community <community> authorization read-only
```

## 5.3 Ensure a client list is set for SNMPv1/v2 communities (Automated)

Level: L1

To configure a client list issue the following command under the [edit snmp] hierarchy;

```text
[edit snmp]
user@host#edit client-list <client list name>
[edit snmp client-list <client list name>]
user@host#set default restrict
user@host#set <ip address/range>
user@host#set <ip address> restrict #optionally add exceptions
user@host#up 1
[edit snmp]
user@host#edit community <community name>
[edit snmp community <community name>]
user@host#set client-list-name <community name>
```

The set default restrict is covered in detail in the next recommendation.
Additional IP Addresses may be permitted by repeating the set \<ip address/range\>
command as needed.
Optionally, addresses that you wish to deny from within a permitted range previously set
can be configured with the set \<ip address\> restrict command.
Note - Client-lists may also be defined directly under the [edit snmp community \<community
name\> clients] hierarchy for use within the specified community with the same effect, but
for ease of management and audit, the first method is preferred.

## 5.4 Ensure “Default Restrict” is set in all client lists (Automated)

Level: L1

To configure a client list issue the following command under the [edit snmp client-list
\<client list name\>] hierarchy;

```text
[edit snmp client-list <client list name>]
user@host#set default restrict
```

Note - Client-lists may also be defined directly under the [edit snmp community \<community
name\> clients] hierarchy for use within the specified community with the same effect, but
for ease of management and audit, the first method is preferred.

## 5.5 Ensure SNMP Write Access is not set (Automated)

Level: L2

If you have deployed SNMP below Version 3 on your router with Read-Write access, delete
the associated community using the following command under the [edit snmp] hierarchy;

```text
[edit snmp]
user@host#delete community <community>
```

Alternatively you can set the communities authorization level to Read Only with the
following command from the [edit snmp \<community\>] hierarchy;

```text
[edit snmp]
user@host#set community <community> authorization read-only
```

If you have deployed SNMP Version 3 on your router with Write access, delete the write
view using the following command under the [edit snmp v3 vacm access] hierarchy;

```text
[edit snmp v3 vacm access]
user@host#delete group <group name> default-context-prefix security-model <security model> security-level <security level> write-view
```

Complete the sections in \<\> with the details configured for your group/s. This command
will leave any read or notify views for the group in place. If only a write-view is configured,
the group can be deleted instead.

## 5.6 Ensure AES128 is set for all SNMPv3 users (Automated)

Level: L2

For each SNMPv3 user created on your router add privacy options by issuing the following
command from the [edit snmp v3 usm local-engine] hierarchy;

```text
[edit snmp v3 usm local-engine]
user@host#set user <username> privacy-aes128 privacy-password <password>
```

## 5.7 Ensure SHA1 is set for SNMPv3 authentication (Automated)

Level: L2

For each SNMPv3 user created on your router add privacy options by issuing the following
command from the [edit snmp v3 usm local-engine] hierarchy;

```text
[edit snmp v3 usm local-engine]
user@host#set user <username> authentication-sha authentication-password <password>
```

## 5.8 Ensure interface restrictions are set for SNMP (Automated)

Level: L1

To restrict SNMP to required interfaces issue the following command from the [edit
snmp] hierarchy;

```text
[edit snmp]
user@host#set interface <interface or interface list>
```

## 5.9 Ensure SNMP is set to OOB management only (Automated)

Level: L2

To restrict SNMP to required interfaces issue the following command from the [edit
snmp] hierarchy;

```text
[edit snmp]
user@host#set interface <interface or interface list>
```

To delete an existing interface from the list issue the following command from the [edit
snmp] hierachy;

```text
[edit snmp]
user@host#delete interface <interface>
```

## 6.1.1 Ensure Accounting Destination is configured (Automated)

Level: L1

Configure one or more RADIUS or TACACS+ servers as Accounting Destinations use the
following commands under the [edit system accounting destination] hierarchy; For
RADIUS

```text
[edit system accounting destination]
user@host#set radius server <server ip> secret <shared secret>
```

For TACACS+

```text
[edit system accounting destination]
user@host#set tacplus server <server ip> secret <shared secret>
```

## 6.1.2 Ensure Accounting of Logins (Automated)

Level: L1

Configure Accounting of Logins and Configuration Changes by entering the following
commands under the [edit system accounting] hierarchy;

```text
[edit system accounting]
user@host#set events login
```

## 6.1.3 Ensure Accounting of Configuration Changes (Automated)

Level: L1

Configure Accounting of Logins and Configuration Changes by entering the following
commands under the [edit system accounting] hierarchy;

```text
[edit system accounting]
user@host#set events change-log
```

## 6.1.4 Recommend Accounting of Interactive Commands (where External AAA is used) (Automated)

Level: L2

Configure Accounting of Logins and Configuration Changes by entering the following
commands under the [edit system accounting] hierarchy;

```text
[edit system accounting]
user@host#set events [change-log interactive-commands login]
```

The interactive-commands should be selected at a minimum, although in many cases you
may also wish to add change-log and login accounting.

## 6.2.1 Ensure Archive on Commit (Automated)

Level: L2

To enable Archival on commit issue the following commands from the [edit system]
hierarchy;

```text
[edit system]
user@host#set archival configuration transfer-on-commit
```

## 6.2.2 Ensure at least one SCP Archive Site is configured (Automated)

Level: L2

To enable a Secure Copy Archival Site on commit issue the following commands from the
[edit system] hierarchy;

```text
[edit system]
user@host#set archival configuration archive-site <SCP URL> password <password>
```

## 6.2.3 Ensure NO Plain Text Archive Sites are configured (Automated)

Level: L1

Archival is not configured by default. If plain text Archive Sites have been configured, they
can be removed by issuing the following command from the [edit system] hierarchy;

```text
[edit system]
user@host#delete archival configuration archive-site <URL>
```

Archive sites should be reconfigured using SCP.

## 6.3.1 Ensure external AAA is used (Automated)

Level: L1

Configure at least one external Authentication method using the following commands
under the [edit system] hierarchy; For RADIUS

```text
[edit system]
user@host#set authentication-order radius
```

For TACACS+

```text
[edit system]
user@host#set authentication-order tacplus
```

For RADIUS then TACACS+

```text
[edit system]
user@host#set authentication-order [radius, tacplus]
```

For TACACS+ then RADIUS

```text
[edit system]
user@host#set authentication-order [tacplus, radius]
```

## 6.3.2 Ensure Local Accounts can ONLY be used during loss of external AAA (Automated)

Level: L1

Remove local user authentication from the authentication order by issuing the following
command from the [edit system] hierarchy; [edit system]

```text
user@host#delete authentication-order password
```

This command will leave other authentication methods (RADIUS or TACACS+) that are
already configured under the authentication-order statement.

## 6.4.1 Ensure Authentication is configured for Diagnostic Ports (Automated)

Level: L1

Configure a password for the diagnostic ports using one of the following commands under
the [edit system] hierarchy; To enter a new password in plain text:

```text
[edit system]
user@host#set diag-port-authentication plain-text-password
```

You will be prompted to enter the new password, which JUNOS will then hash with MD5
before placing the command in the candidate configuration. To enter an existing password
hash which you have taken from an existing configuration file, type the following :

```text
[edit system]
user@host#set diag-port-authentication encrypted-password "<MD5 Hash>"
```

## 6.4.2 Ensure Diagnostic Port Authentication uses a complex password (Manual)

Level: L1

Configure a password for the diagnostic ports using one of the following commands under
the [edit system] hierarchy; To enter a new password in plain text :

```text
[edit system]
user@host#set diag-port-authentication plain-text-password
```

You will be prompted to enter the new password, which JUNOS will then hash with MD5
before placing the command in the candidate configuration. To enter an existing password
hash which you have taken from an existing configuration file, type the following :

```text
[edit system]
user@host#set diag-port-authentication encrypted-password "<MD5 Hash>"
```

## 6.5.1 Ensure ICMPv4 rate-limit is Set (Automated)

Level: L2

ICMPv4 Rate Limiting can be configured by issuing the following commands from the [edit
system internet-options] hierarchy.

```text
[edit system internet-options]
user@host#set icmpv4-rate-limit bucket-size <bucket> packet-limit <limit>
```

Where:
 \<bucket\> is the size of the Rate Limit Bucket, in seconds (if not specified, defaults to
5 seconds)
 \<limit\> is the rate at which packets are added to the bucket, in packets per second
(if not specified, defaults to 1000pps)

## 6.5.2 Ensure ICMPv6 rate-limit is Set (Automated)

Level: L2

ICMPv6 Rate Limiting can be configured by issuing the following commands from the [edit
system internet-options] hierarchy.

```text
[edit system internet-options]
user@host#set icmpv6-rate-limit bucket <bucket> limit <limit>
```

Where:
 is the size of the Rate Limit Bucket, in seconds (if not specified, defaults to 5
seconds)
 is the rate at which packets are added to the bucket, in packets per second (if not
specified, defaults to 1000pps)

## 6.5.3 Ensure ICMP Source-Quench is Set to Disabled (Automated)

Level: L1

Configure the JUNOS Device to ignore ICMP source-quench messages by issuing the
following command from the [edit system internet-options] hierarchy.

```text
[edit system internet-options]
user@host#set no-source-quench
```

## 6.5.4 Ensure TCP SYN/FIN is Set to Drop (Automated)

Level: L1

Configure the router to drop TCP Segments containing both SYN and FIN flags by issuing
the following command from the [edit system internet-options] hierarchy.

```text
[edit system internet-options]
user@host#set tcp-drop-synfin-set
```

## 6.5.5 Ensure TCP RST is Set to Disabled (Automated)

Level: L1

To disable sending TCP RSTs to any connections to closed ports issue the following
command from the [edit system internet-options] hierarchy.

```text
[edit system internet-options]
user@host#set no-tcp-reset drop-all-tcp
```

## 6.6.1.1 Ensure Max 3 Failed Login Attempts (Automated)

Level: L1

Configure the number of tried before disconnect using the following command under the
[edit system] hierarchy:

```text
[edit system]
user@host#set login retry-options tries-before-disconnect
```

## 6.6.1.2 Ensure Max Login Backoff Threshold of 2 (Automated)

Level: L1

Configure the backoff threshold using the following command under the [edit system]
hierarchy:

```text
[edit system]
user@host#set login retry-options backoff-threshold <threshold>
```

## 6.6.1.3 Ensure Minimum Backoff Factor of 5 (Automated)

Level: L1

Configure the backoff threshold using the following command under the [edit system]
hierarchy:

```text
[edit system]
user@host#set login retry-options backoff-factor
```

## 6.6.1.4 Ensure Minimum Session Time of at least 20 seconds (Automated)

Level: L1

Configure the Minimum Session Time using the following command under the [edit
system] hierarchy:

```text
[edit system]
user@host#set login retry-options minimum-time
```

## 6.6.1.5 Ensure Lockout-period is set to at least 30 minutes (Automated)

Level: L1

Configure the time users should be locked out using the following command under the
[edit system] hierarchy:

```text
[edit system]
user@host#set login retry-options lockout-period 30
```

## 6.6.2 Ensure Login Class is set for all Users Accounts (Automated)

Level: L1

Configure a class for a user account using the following command under the [edit system
login] hierarchy:

```text
[edit system login]
user@host#set user <username> class <class name>
```

## 6.6.3 Ensure Idle Timeout is set for all Login Classes (Automated)

Level: L1

Configure the Idle Timeout for a class using the following command under the [edit
system login] hierarchy:

```text
[edit system login]
user@host#set class <class name> idle-timeout <timeout in minutes>
```

## 6.6.4 Ensure Custom Login Classes have Permissions Defined (Automated)

Level: L1

Configure the Permissions for a class using the following command under the [edit
system login] hierarchy:

```text
[edit system login]
user@host#set class <class name> permissions <permission or list of
permissions>
```

## 6.6.5 Ensure all Custom Login Classes Forbid Shell Access (Automated)

Level: L1

Deny Shell access for a class using the following command under the [edit system login]
hierarchy:

```text
[edit system login]
user@host#set class <class name> deny-commands "start shell"
```

You may also wish to deny other commands or groups of commands by using a list or
Regular Expression as the deny-commands value, ensure that start shell is still included.

## 6.6.6 Ensure Predefined Login Classes are not used (Automated)

Level: L1

To create a new class you can issue the following commands from the [edit system
login] hierarchy. In this example, we create a new class named 'noc' and allow them
permissions to run show commands like show bgp summary, view the configuration and
access the network with ping, SSH, traceroute and Telnet.

```text
[edit system login]
user@host#set class noc permissions [ view view-configuration network ]
```

(this class should also have Idle timeouts and other options set in line with other
recommendations in this section).
To change the class for a user account, use the following command under the [edit system
login] hierarchy:

```text
[edit system login]
user@host#set user <username> class <class name>
```

## 6.6.7 Ensure Remote Login Class for Authorization through External AAA (Automated)

Level: L2

To create a new class you can issue the following commands from the [edit system
login] hierarchy. In this example, we create a new class named 'remote', granting only
view permissions, and assign the remote user to the new class. More detailed permissions
will be added to these permissions

```text
[edit system login]
user@host#set class remote permissions [ view ]
```

(this class should also have Idle timeouts and other options set in line with other
recommendations in this section).
To change the class for a user account, use the following command under the [edit system
login] hierarchy:

```text
[edit system login]
user@host#set user remote class remote
```

A full discussion of RADIUS or TACACS+ configuration and options is beyond the scope of
this guide, but a simple example of using a TACACS.net server running on Windows with
AD integration for a remote user is shown below.
This example is taken from an anonymized real world deployment, so also includes
sections to allow access to different groups of TACACS+ Clients and permissions for Cisco
IOS and Netscreen devices. The most relevant section is the \<Service\> for service=junos-
exec, where the VSAs for TACACS+ Clients running JUNOS are defined, but the entire
Authorization for this Class is given for context.

```text
<Authorization>
<!--CIS Example remote user Authorization from TACACS.net Authorization.xml-->
        <UserGroups>
        <!-- The UserGroup is defined elsewhere - in this case it maps to an Active Directory Group call GRP-NETOPS -->
               <UserGroup>GRP-NETOPS</UserGroup>
        </UserGroups>
        <ClientGroups>
        <!--Defines the Groups of devices this usergroup can login to -->
               <ClientGroup>CORE-NET</ClientGroup>
               <ClientGroup>ACCESS-NET</ClientGroup>
               <ClientGroup>FIREWALLS</ClientGroup>
        </ClientGroups>
        <Shell>
        <!--note that the login and exit commands are always permitted.  (used for Cisco and Netscreen devices) -->
               <Permit>show.*</Permit>
               <Permit>terminal.*</Permit>
               <Permit>get.*</Permit>
               <Deny>.*</Deny>
        </Shell>
        <Services>
               <Service>
               <!-- JUNOS VSAs to set additional user permissions -->
                       <Set>service=junos-exec</Set>
                       <Set>local-user-name=remote</Set> <!--This will be mapped to a template user on JUNOS devices with "remote" class permissions -->
                       <Set>allow-commands=show.*</Set> <!-- Additional permission (above remote class set above) to allow all "show" operational commands -->
                       <Set>user-permissions=view-configuration</Set> <!--Grants additional permission to view the full config (no secrets)-->
                       <Set>user-permissions=network</Set> <!-- Grants access to the network for SSH, Ping, etc -->
               </Service>
        </Services>
        <AutoExec>
        <!--Set the Priv lvl to 15 for Cisco devices, ignored by JUNOS devices -->
               <Set>priv-lvl=15</Set>
        </AutoExec>
</Authorization>
```

## 6.6.8 Ensure login message is set (Automated)

Level: L1

Configure a login message using the following command under the [edit system]
hierarchy:

```text
[edit system]
user@host#set login message "<LEGAL NOTICE>"
```

## 6.6.9 Ensure local passwords require multiple character sets (Automated)

Level: L1

Configure a password character set changes using the following command under the [edit
system] hierarchy:

```text
[edit system]
user@host#set login password change-type character-set
```

## 6.6.10 Ensure at least 4 set changes in local passwords (Automated)

Level: L1

Configure the minimum character set changes using the following command under the
[edit system] hierarchy:

```text
[edit system]
user@host#set login passwords minimum-changes 4
```

## 6.6.11 Ensure local passwords are at least 10 characters (Automated)

Level: L1

Configure the minimum characters for passwords using the following command under the
[edit system] hierarchy:

```text
[edit system]
user@host#set login passwords minimum-length 8
```

## 6.6.12 Ensure SHA512 is used to hash local passwords (Automated)

Level: L1

Confirm that your device supports SHA-2 with 512bit hashes by issuing the following
command from the [edit system login] hierarchy:

```text
[edit system login]
user@host#set password format ?
```

The system should provide a range of options, such as in the example below which is for a
system which does support SHA512:

```text
[edit system login]
user@host# set password format ?
Possible completions:
  md5                  Message Digest 5
  sha1                 Secure Hash Algorithm 1
  sha256               Secure Hash Algorithm 256 ($5$)
  sha512               Secure Hash Algorithm 512 ($6$)
[edit system login]
```

Configure password hashing using the following command under the [edit system
login] hierarchy:

```text
[edit system login]
user@host#set login password format sha512
```

For systems which do not support SHA-2 with 512bit hashes, configure SHA-1 using the
following command under the [edit system login] hierarchy:

```text
[edit system login]
user@host#set login password format sha1
```

NOTE - SHA1 hashing should only be configured on systems which do not support SHA512.

## 6.6.13 Ensure SSH Key Authentication is not set for User Logins (Automated)

Level: L1

For each User Login configured with SSH Key based Authentication, you can delete the SSH
Key with the following command from the [edit system login] hierarchy:

```text
[edit system login]
user@host# delete user <User ID> authentication
```

The user can then be configured with a password locally or, inline with Recommendation
6.8.1 Ensure External AAA Server is set , leave the authentication method blank and allow
the External AAA to control Authentication.
Alternatively, you may wish to delete the local user account entirely using the following
command:

```text
[edit system login]
user@host# delete user <User ID>
```

## 6.6.14 Ensure Multi-Factor is used with External AAA (Manual)

Level: L2

## 6.7.1 Ensure External NTP Servers are set (Automated)

Level: L1

Configure at least one External NTP Server using the following commands under the [edit
system] hierarchy;

```text
[edit system]
user@host#set ntp server <Servers IP>
```

## 6.7.2 Ensure Multiple External NTP Servers are set (Automated)

Level: L2

Configure at least 3 External NTP Servers using the following commands under the [edit
system] hierarchy;

```text
[edit system]
user@host#set ntp server <Servers IP>
```

## 6.7.3 Ensure NTP Boot-Server is set (Automated)

Level: L2

To configure an NTP Boot Server, enter the following command from the [edit system
ntp] hierarchy;

```text
[edit system ntp]
user@host#set ntp boot-server <Server IP or Hostname>
```

## 6.7.4 Ensure NTP uses version 4 (Automated)

Level: L1

Configure each External NTP Server to use NTP Version 4 using the following commands
under the [edit system ntp] hierarchy:

```text
[edit system ntp]
user@host#set server <Servers IP>  version 4
```

## 6.7.5 Ensure Authentication Keys are used for all NTP Servers (Automated)

Level: L2

Keys are configured on a key ring and identified by an ID number. To add a key enter the
following command from the [edit system ntp] hierarchy;

```text
[edit system ntp]
user@host#set authentication-key <Key ID> type <algorithm> value <Key>
```

The \<Key ID\> is an arbitrary 32-bit non-zero integer used to identify this key locally on the
device. The may be set to MD5 (the default), SHA1 or SHA2-256 (with SHA1 and SHA2 only
being supported on some devices).
Next, for each server, configure the key to be used:

```text
[edit system ntp]
user@host#set server key <Key ID>
```

Finally configure the key as trusted so that the router will accept NTP traffic encrypted
using it. This mechanism provides an easy method to retire keys in the event of
compromise. Enter following command from the [edit system ntp] hierarchy;

```text
[edit system ntp]
user@host#set trusted-key <Key ID>
```

The \<Key ID\> which is trusted can be one key or several keys by enclosing the list in square
brackets or repeating the command.

## 6.7.6 Ensure Different Authentication Keys for each NTP Server (Automated)

Level: L2

Keys are configured on a key ring and identified by an ID number. To add a key enter the
following commands from the [edit system ntp] hierarchy:

```text
[edit system ntp]
user@host#set authentication-key <Key ID> type <algorithm> value <Key> user@host#set trusted-key <Key ID>
```

Set the keys for all configured NTP servers using the following commands under the [edit
system ntp] hierarchy:

```text
[edit system ntp]
user@host#set server <Servers IP> key <key ID>
```

If this device is operating as an NTP Server and has clients which use different keys or
algorithms, these can be set with the peer option:

```text
[edit system ntp]
user@host#set peer <Peers IP> key <key ID>
```

NOTE - The Key ID must also be listed in the trusted-key list to be accepted.

## 6.7.7 Ensure Strong Authentication Methods are used for NTP Authentication (Automated)

Level: L2

Keys are configured on a key ring and identified by an ID number. To add a key enter the
following command from the [edit system ntp] hierarchy;

```text
[edit system ntp]
user@host#set authentication-key <Key ID> type <algorithm> value <Key>
```

\<Key ID\> is an arbitrary 32-bit non-zero integer used to identify this key locally on the
device. The \<algorithm\> can be set to MD5 (the default), SHA1 or SHA256 (with SHA1 and
SHA256 only being supported on some devices) - for Strong Authentication Methods you
should use sha256 only.
Configure the key as trusted so that the router will accept NTP traffic encrypted using it.
This mechanism provides an easy method to retire keys in the event of compromise. Enter
following command from the [edit system ntp] hierarchy;

```text
[edit system ntp]
user@host#set trusted-key <Key ID>
```

The \<Key ID\> which is trusted can be one key or several keys by enclosing the list in square
brackets or repeating the command.
Finally, update the keys for each NTP servers using the following command under the
[edit system ntp] hierarchy:

```text
[edit system ntp]
user@host#set server <Servers IP> key <key ID>
```

## 6.8.1 Ensure External AAA Server is set (Automated)

Level: L1

Configure at least one External Authentication Server using the following commands under
the [edit system] hierarchy; For RADIUS

```text
[edit system]
user@host#set radius-server <server ip> secret <shared secret> source-address <loopback IP>
```

For TACACS+

```text
[edit system]
user@host#set tacplus-server <server ip> secret <shared secret> source-address <loopback IP>
```

NOTE - the source-address is generally set as the Loopback, but for some environments the
Fxp0.0/out of band interface may be used, or another interface preferred.

## 6.8.2 Ensure Share-Secret is set for External AAA Servers (Automated)

Level: L1

Configure a Shared Secret for all External Authentication Server using the following
commands under the [edit system] hierarchy; For RADIUS Servers:

```text
[edit system]
user@host#set radius-server <server ip> secret <shared secret>
```

For TACACS+ Servers:

```text
[edit system]
user@host#set tacplus-server <server ip> secret <shared secret>
```

## 6.8.3 Ensure a Different Shared Secret is Set for each External AAA Server (Manual)

Level: L1

Configure a Shared Secret for all External Authentication Server using the following
commands under the [edit system] hierarchy; For RADIUS

```text
[edit system]
user@host#set radius-server <server ip> secret <shared secret> source-address <loopback IP>
```

For TACACS+

```text
[edit system]
user@host#set tacplus-server <server ip> secret <shared secret> source-address <Loopback IP>
```

## 6.8.4 Ensure MS-CHAPv2 RADIUS Authentication (Automated)

Level: L1

Configure RADIUS to use MS-CHAPv2 Authentication using the following commands under
the [edit system] hierarchy;

```text
[edit system]
user@host#set radius-options password-protocol mschap-v2
```

## 6.8.5 Ensure Source-Address is set for External AAA Servers (Automated)

Level: L1

Configure at least one External Authentication Server using the following commands under
the [edit system] hierarchy; For RADIUS

```text
[edit system]
user@host#set radius-server <server ip> secret <shared secret> source-address <loopback IP>
```

Or for TACACS+

```text
[edit system]
user@host#set tacplus-server <server ip> secret <shared secret> source-address <loopback IP>
```

## 6.9.1 Ensure a complex Root Password is Set (Automated)

Level: L1

Root Authentication must be configured prior to the first commit on a new system. A Root
password may be set from the CLI using either of the two methods below, from the [edit
system] hierarchy.
To enter a new Root Password in plain text type:

```text
[edit system]
user@host#set root-authentication plain-text-password
```

You will be prompted to enter the new Password twice and, if the Passwords match, JUNOS
will add a SHA1 hash of the Password to the configuration.
Alternatively, if you are copying the configuration from an existing JUNOS system (using
the same hashing algorithm) or template, you may apply an existing hash of the Root
password:

```text
[edit system]
user@host#set root-authentication encrypted-password "<hash>"
```

## 6.9.2 Ensure Root Password is Unique (Manual)

Level: L1

Users will generally be prompted to set the Root password during initial setup of the
router, however, a password may be set from the CLI using either of the two methods
below from the [edit system] hierarchy; To enter a new Root Password in plain text type:

```text
[edit system]
user@host#set root-authentication plain-text-password
```

You will be prompted to enter the new Password twice and, if the Passwords match, JUNOS
will add a SHA1 hash of the Password to the configuration. If you already have a SHA1 hash
of your Root Password (from an existing router configuration, for example), enter the
following command:

```text
[edit system]
user@host#set root-authentication encrypted-password "<SHA1 hash>"
```

If JWEB is installed on your router, the Root Password may also be changed through the
Configuration \> Quick Configuration \> Setup page.

## 6.9.3 Ensure SSH Key Authentication is not set for Root Login (Automated)

Level: L1

If SSH Key based Authentication is configured for the Root Authentication, remove it using
the following command from the [edit system] hierarchy:

```text
[edit system]
user@host# delete root-authentication
```

To set a new Root Password in plain text type:

```text
[edit system]
user@host#set root-authentication plain-text-password
```

You will be prompted to enter the new Password twice and, if the Passwords match, JUNOS
will add a hash of the Password to the configuration.
If you already have a hash of your Root Password (from an existing router configuration,
for example), enter the following command:

```text
[edit system]
user@host#set root-authentication encrypted-password "<hash>"
```

Note - Hashes use SHA1 by default, but may use other hashing mechanisms depending on the
device configuration - ensure the device you are copying from is configured to use the same
hashing method.
If JWEB is installed on your router, the Root Password may also be changed through the
Configuration \> Quick Configuration \> Setup page.

## 6.10.1.1 Ensure SSH Service is Configured if Remote CLI is Required (Manual)

Level: L1

To enable SSH access issue the following command from the [edit system] hierarchy:

```text
[edit system]
user@host#set services ssh
```

Where SSH is used, all other Recommendations in this section should be considered.
If SSH is currently configured but is not required it should be disabled using the following
command from the [edit system] hierarchy:

```text
[edit system]
user@host#delete services ssh
```

## 6.10.1.2 Ensure SSH is Restricted to Version 2 (Automated)

Level: L1

To restrict SSH to Version 2 only, issue the following command from the [edit system
service ssh] hierarchy:

```text
[edit system services ssh]
user@host#set protocol-version v2
```

## 6.10.1.3 Ensure SSH Connection Limit is Set (Automated)

Level: L1

To restrict concurrent SSH connections, issue the following command from the [edit
system services ssh] hierarchy:

```text
[edit system services ssh]
user@host#set connection-limit <limit>
```

NOTE - On some platforms the maximum configuration connection limit may be significantly
lower than 10, for example, on an SRX110 the connection limit can be set to a value between 1
and 3.

## 6.10.1.4 Ensure SSH Rate Limit is Configured (Automated)

Level: L1

To restrict concurrent SSH connections, issue the following command from the [edit
system] hierarchy;

```text
[edit system]
user@host#set services ssh rate-limit <limit>
```

## 6.10.1.5 Ensure Remote Root-Login is denied via SSH (Automated)

Level: L1

To disable remote access to the Root account issue the following command from the [edit
system services ssh] hierarchy:

```text
[edit system services ssh]
user@host#set root-login deny
```

## 6.10.1.6 Ensure Strong Ciphers are set for SSH (Automated)

Level: L1

To remove a single insecure cipher, issue the following command from the [edit system
services ssh] hierarchy;

```text
[edit system services ssh]
user@host#delete ciphers <cipher suite name>
```

If multiple insecure Ciphers were set, it will generally be easier to delete all the Cipher
restrictions with the following command:

```text
[edit system services ssh]
user@host#delete ciphers
```

Once all insecure Ciphers have been removed, add one or more stronger Ciphers (in this
example all stronger Ciphers available on most JUNOS devices are set in a single command)

```text
[edit system services ssh]
user@host#set ciphers [ 3des-cbc aes128-cbc aes128-ctr aes128-gcm@openssh.com aes192-cbc aes192-ctr aes256-cbc aes256-ctr aes256-gcm@openssh.com ]
```

Note - note all of the Ciphers in the example above are supported on all JUNOS devices.
In many cases the GCM mode AES ciphers may be unavailable, a shorter list of Ciphers may
be set with the following command for these systems:

```text
[edit system services ssh]
user@host#set ciphers [ 3des-cbc aes128-cbc aes128-ctr aes192-cbc aes192-ctr aes256-cbc aes256-ctr  ]
```

Finally, single Ciphers or a smaller selection of these more secure Ciphers may be selected
on the user's discretion.

```text
[edit system services ssh]
user@host#set ciphers <cipher suite name>
```

## 6.10.1.7 Ensure Only Suite B Ciphers are set for SSH (Automated)

Level: L2

To remove a single insecure cipher, issue the following command from the [edit system
services ssh] hierarchy;

```text
[edit system services ssh]
user@host#delete ciphers <cipher suite name>
```

If multiple insecure Ciphers were set, it will generally be easier to delete all the Cipher
restrictions with the following command:

```text
[edit system services ssh]
user@host#delete ciphers
```

Once all insecure Ciphers have been removed, add one or more of the AES-GCM ciphers.

```text
[edit system services ssh]
user@host#set ciphers [ aes128-gcm@openssh.com aes256-gcm@openssh.com ]
```

## 6.10.1.8 Ensure Strong MACs are set for SSH (Automated)

Level: L1

To remove a single insecure MAC method, issue the following command from the [edit
system services ssh] hierarchy;

```text
[edit system services ssh]
user@host#delete macs <mac name>
```

If multiple insecure MAC methods were set, it will generally be easier to delete all the MAC
method restrictions with the following command:

```text
[edit system services ssh]
user@host#delete macs
```

Once all insecure MAC methods have been removed, add one or more stronger MACS (in
this example all stronger MACS available on most JUNOS devices are set in a single
command)

```text
[edit system services ssh]
user@host#set macs [ hmac-sha2-256 hmac-sha2-256-etm@openssh.com hmac-sha2-512 hmac-sha2-512-etm@openssh.com ]
```

Finally, single MAC methods or a smaller selection of these more secure MACs may be
selected on the users discretion.

```text
[edit system services ssh]
user@host#set macs <mac name>
```

## 6.10.1.9 Ensure Strong Key Exchange Methods are set for SSH (Automated)

Level: L1

To remove a single insecure Key Exchange method, issue the following command from the
[edit system services ssh] hierarchy;

```text
[edit system services ssh]
user@host# delete key-exchange <mac name>
```

If multiple insecure Key Exchange methods were set, it will generally be easier to delete all
the Key Exchange method restrictions with the following command:

```text
[edit system services ssh]
user@host# delete key-exchange
```

Once all insecure methods have been removed, add one or more stronger Key Exchange
methods (in this example all stronger methods available on most JUNOS devices are set in a
single command)

```text
[edit system services ssh]
user@host# set key-exchange [ curve25519-sha256 ecdh-sha2-nistp256 ecdh-sha2-nistp384 ecdh-sha2-nistp521 group-exchange-sha2 ]
```

Finally, single Key Exchange methods or a smaller selection of these more secure methods
may be selected on the user's discretion.

```text
[edit system services ssh]
user@host# set key-exchange <method>
```

## 6.10.1.10 Ensure Only Suite B Key Exchange Methods are set for SSH (Automated)

Level: L2

To remove a single non-Suite B Key Exchange method, issue the following command from
the [edit system services ssh] hierarchy;

```text
[edit system services ssh]
user@host# delete key-exchange <mac name>
```

If multiple insecure Key Exchange methods were set, it will generally be easier to delete all
the Key Exchange method restrictions with the following command:

```text
[edit system services ssh]
user@host# delete key-exchange
```

Once all insecure methods have been removed, add one or more stronger Key Exchange
methods (in this example all Suite B methods available on most JUNOS devices are set in a
single command)

```text
[edit system services ssh]
user@host# set key-exchange [ ecdh-sha2-nistp256 ecdh-sha2-nistp384  ecdh-sha2-nistp512 ]
```

NOTE - The ecdh-sha2-nistp512 Key Exchange method is not cited specifically in RFC6239,
but is acceptable in addition/in place of the other NIST Elliptic Curve Diffie Hellman exchange
methods for the purposes of this recommendation.
Finally, single Key Exchange methods or a smaller selection of these more secure methods
may be selected on the user's discretion.

```text
[edit system services ssh]
user@host# set key-exchange <method>
```

## 6.10.1.11 Ensure Strong Key Signing Algorithms are set for SSH (Automated)

Level: L1

To explicitly disable DSA signatures, type the following command at the [edit system
services ssh] hierarchy:

```text
[edit system services ssh]
user@host#set hostkey-algorithm no-ssh-dss
```

Enable one or more stronger ciphers using the following commands:

```text
[edit system services ssh]
user@host#set hostkey-algorithm ssh-ecdsa
user@host#set hostkey-algorithm ssh-ed25519
user@host#set hostkey-algorithm ssh-rsa
```

## 6.10.1.12 Ensure Only Suite B Based Key Signing Algorithms are set for SSH (Automated)

Level: L2

To explicitly disable DSA, RSA and ED25519 signatures, type the following commands at
the [edit system services ssh] hierarchy:

```text
[edit system services ssh]
user@host#set hostkey-algorithm no-ssh-dss
user@host#set hostkey-algorithm no-ssh-rsa
user@host#set hostkey-algorithm no-ssh-ed25519
```

Enable ECDSA for SSH Public Keys using the following commands:

```text
[edit system services ssh]
user@host#set hostkey-algorithm ssh-ecdsa
```

## 6.10.1.13 Ensure SSH Key Authentication is Disabled (Manual)

Level: L2

To disable the use of SSH Key based Authentication, issue the following command from the
[edit system service ssh] hierarchy:

```text
[edit system services ssh]
user@host# set no-public-keys
```

## 6.10.2.1 Ensure Web-Management is not Set to HTTP (Automated)

Level: L1

To disable HTTP access issue the following command from the [edit system services
web-management] hierarchy:

```text
[edit system services web-management]
user@host#delete http
```

## 6.10.2.2 Ensure Web-Management is Set to use HTTPS (Automated)

Level: L1

To enable HTTPS access using the System Generated "Self Signed" Certificate, issue the
following command from the [edit system service web-management] hierarchy;

```text
[edit system services web-management]
user@host#set https system-generated-certificate
```

Alternatively, you may which to use a Local Certificate which is stored in the device's
Configuration File:

```text
[edit system services web-management]
user@host#set https local-certificate <Certificate Name>
```

\<Certificate Name\> should match an X.509 Certificate loaded under the [edit security
certificates] hierarchy as shown below:

```text
[edit security certificates]
user@host# set <Certificate Name> load-key-file <File Name/URL>
```

Where \<File Name/URL\> is either the name and path of a local Certificate and Key Pair file,
or the URL from which the file can be fetched.
Note - This method leaves the Certificate and Private Key as part of the devices
Configuration file, potentially exposing them. This is not the preferred method to configure
a certificate in most instances.
Finally, you can configure JUNOS to use a PKI-Certificate:

```text
[edit system services web-management]
user@host#set https pki-local-certificate <Certificate Name>
```

Where \<Certificate Name\> is an X.509 Certificate which has already been loaded to the
JUNOS device's local PKI store.

## 6.10.2.3 Ensure Web-Management is Set to use PKI Certificate for HTTPS (Automated)

Level: L2

To configure Web-Management with a PKI Certificate issue the following command from
the [edit system service web-management] hierarchy:

```text
[edit system services web-management]
user@host# set https pki-local-certificate <Certificate ID>
```

Where \<Certificate ID\> is the name of a Certificate which has already been loaded to the
devices PKI Store.
To create a new Public/Private Key Pair in the devices PKI Store and generate Certificate
Signing Request issue the following commands from Operational Mode:

```text
user@host> request security pki generate-key-pair certificate-id <Certificate
ID> type <Algorithm> size <Size>
user@host> request security pki generate-certificate-request certificate-id <Certificate ID> domain-name <Device DNS Name> subject <Device Subject DN>
```

Where:
 \<Certificate ID\> is the Name that will be used for this Certificate throughout
configuration
 \<Algorithm\> is the Encryption Algorithm to be used (this should be either RSA or
ECC)
 \<Size\> is the number of Bits used for the keys (use at least 2048bits for RSA or
256bits for ECC)
 \<Device DNS Name\> is the FQDN which will be used to manage the device and
-\<Device Subject DN\> is the Distinguished Name used to identify this device and
certificate.
Optionally, fields for email address, the device's IP Address and and output Filename for
the PKCS#10 CSR which will be generated can be included.
The CSR should then be submitted to the Certificate Authority for review and signing.
Once the CA returns the Certificate it can be uploaded to the JUNOS device and imported
with the following command from Operational Mode:

```text
user@host> request security pki local-certificate load certificate-id <Certificate ID> filename <File Upload Location>
```

## 6.10.2.4 Ensure Idle Timeout is Set for Web-Management (Automated)

Level: L1

To enable Idle Timeouts for JWeb issue the following command from the [edit system
services web-management] hierarchy:

```text
[edit system services web-management]
user@host#set session idle-timeout <Time in Minutes>
```

## 6.10.2.5 Ensure Session Limited is Set for Web-Management (Automated)

Level: L1

To enable Session limits for JWeb issue the following command from the [edit system
services web-management] hierarchy;

```text
[edit system services web-management]
user@host#set session-limit 5
```

## 6.10.2.6 Ensure Web-Management Interface Restriction is Set (Automated)

Level: L1

To apply JWEB Interface restrictions issue the following commands from the [edit system
services web-management https] hierarchy:
To set a single Interface:

```text
[edit system services web-management https]
user@host#set interface <interface>
```

Or to set multiple Interfaces:

```text
[edit system services web-management https]
user@host#set interface [ <interface 1> <interface 2> <interface n> ]
```

## 6.10.2.7 Ensure Web-Management Interface Restriction is set to OOB Management (Automated)

Level: L2

To apply JWEB Interface restrictions issue the following commands from the [edit system
services web-management https] hierarchy:
To set a single Interface:

```text
[edit system services web-management https]
user@host#set interface <interface>
```

Or to set multiple Interfaces:

```text
[edit system services web-management https]
user@host#set interface [ <interface 1> <interface 2> <interface n> ]
```

Interfaces should only be fxp0.0, em0.0, me0.0 or jmgmt0.0 (dependent on platform)
dedicated Out Of Band Management ports.

## 6.10.3.1 Ensure XNM-Clear-Text Service is Not Set (Automated)

Level: L1

The XNM-Clear-Text service is not enabled by default, however if it has been configured on
your router it can by disabled by issuing the following command from the [edit system]
hierarchy;

```text
[edit system]
user@host#delete services xnm-clear-text
```

## 6.10.3.2 Ensure XNM-SSL Connection Limit is Set (Automated)

Level: L2

The XNM-SSL Connection Limit can be configured by issuing the following command from
the [edit system services xnm-ssl] hierarchy;

```text
[edit system services xnm-ssl]
user@host#set connection-limit <limit>
```

Where \<limit\> is the permitted number of concurrent connections required.

## 6.10.3.3 Ensure XNM-SSL Rate Limit is Set (Automated)

Level: L2

The XNM-SSL Rate Limit can be configured by issuing the following command from the
[edit system services xnm-ssl] hierarchy;

```text
[edit system services xnm-ssl]
user@host#set rate-limit <limit>
```

Where \<limit\> is the desired Rate Limit measured in Connection Attempts per Minute.

## 6.10.3.4 Ensure XNM-SSL SSLv3 Support is Not Set (Automated)

Level: L1

XNM-SSL SSLv3 Support can be disabled by issuing the following command from the [edit
system services xnm-ssl] hierarchy;

```text
[edit system services xnm-ssl]
user@host#delete sslv3-support
```

## 6.10.4.1 Ensure NETCONF Rate Limit is Set (Automated)

Level: L1

The NETCONF-over-SSH Rate Limit can be configured by issuing the following command
from the [edit system services netconf] hierarchy;

```text
[edit system services netconf]
user@host#set ssh rate-limit <limit>
```

Where is the desired Rate Limit measured in New Connection Attempts per Minute.

## 6.10.4.2 Ensure NETCONF Connection Limit is Set (Automated)

Level: L1

The NETCONF-over-SSH Connection Limit can be configured by issuing the following
command from the [edit system services netconf] hierarchy;

```text
[edit system services netconf]
user@host#set ssh connection-limit <limit>
```

Where \<limit\> is the desired Connection Limit.

## 6.10.5.1 Ensure REST is Not Set to HTTP (Automated)

Level: L1

To disable REST HTTP, enter the following command from the [edit system services
rest] hierarchy:

```text
[edit system services rest]
user@host# delete http
```

## 6.10.5.2 Ensure REST is Set to HTTPS (Automated)

Level: L1

To configure REST over HTTPS, enter the following command from the [edit system
services rest] hierarchy:

```text
[edit system services rest]
user@host# set https server-certificate <Certificate ID>
```

Where \<Certificate ID\> is the name of a Certificate which has already been loaded to the
devices PKI Store.
To create a new Public/Private Key Pair in the devices PKI Store and generate Certificate
Signing Request issue the following commands from Operational Mode:

```text
user@host> request security pki generate-key-pair certificate-id <Certificate
ID> type <Algorithm> size <Size>
user@host> request security pki generate-certificate-request certificate-id <Certificate ID> domain-name <Device DNS Name> subject <Device Subject DN>
```

Where:
\<Certificate ID\> is the Name that will be used for this Certificate throughout configuration
\<Algorithm\> is the Encryption Algorithm to be used (this should be either RSA or ECC)
\<Size\> is the number of Bits used for the keys (use at least 2048bits for RSA or 256bits for
ECC)
\<Device DNS Name\> is the FQDN which will be used to manage the device and \<Device
Subject DN\> is the Distinguished Name used to identify this device and certificate.
Optionally, fields for email address, the device's IP Address and output Filename for the
PKCS#10 CSR which will be generated can be included.
The CSR should then be submitted to the Certificate Authority for review and signing.
Once the CA returns the Certificate it can be uploaded to the JUNOS device and imported
with the following command from Operational Mode:

```text
user@host> request security pki local-certificate load certificate-id <Certificate ID> filename <File Upload Location>
```

Alternatively, a "Self Signed" Certificate can be generated using the Public/Private Key Pair
previously generated with the following command:

```text
user@host> request security pki local-certificate generate-self-signed certificate-id <Certificate ID>
```

Use of Self Signed Certificates is not recommended in secure environments.

## 6.10.5.3 Ensure REST is Set to use PKI Certificate for HTTPS (Automated)

Level: L2

To configure REST over HTTPS, enter the following command from the [edit system
services rest] hierarchy:

```text
[edit system services rest]
user@host# set https server-certificate <Certificate ID>
```

Where \<Certificate ID\> is the name of a Certificate which has already been loaded to the
devices PKI Store.
To create a new Public/Private Key Pair in the devices PKI Store and generate Certificate
Signing Request issue the following commands from Operational Mode:

```text
user@host> request security pki generate-key-pair certificate-id <Certificate
ID> type <Algorithm> size <Size>
user@host> request security pki generate-certificate-request certificate-id <Certificate ID> domain-name <Device DNS Name> subject <Device Subject DN>
```

Where:
\<Certificate ID\> is the Name that will be used for this Certificate throughout configuration
\<Algorithm\> is the Encryption Algorithm to be used (this should be either RSA or ECDSA)
\<Size\> is the number of Bits used for the keys (use at least 2048bits for RSA or 256bits for
ECDSA)
\<Device DNS Name\> is the FQDN which will be used to manage the device and \<Device
Subject DN\> is the Distinguished Name used to identify this device and certificate.
Optionally, fields for email address, the device's IP Address and output Filename for the
PKCS#10 CSR which will be generated can be included.
The CSR should then be submitted to the Certificate Authority for review and signing.
Once the CA returns the Certificate it can be uploaded to the JUNOS device and imported
with the following command from Operational Mode:

```text
user@host> request security pki local-certificate load certificate-id <Certificate ID> filename <File Upload Location>
```

## 6.10.5.4 Ensure REST HTTPS is Set to use Mutual Authentication (Automated)

Level: L2

To configure REST HTTPS Mutual Authentication, enter the following command from the
[edit system services rest] hierarchy:

```text
[edit system services rest]
user@host# set https mutual-authentication <CA Profile>
```

Where \<CA Profile\> is the name of an existing Certificate Authority Profile configured on
the JUNOS Device for a Trusted CA.
To configure a new CA Profile, use the following commands from the [edit security pki]
hierarchy:

```text
[edit security pki]
user@host# set ca-profile <CA Profile> ca-identity <CA ID>
```

It is recommended that a Certificate Revocation List be set for the CA Profile, by including
the \<CRL URL\> using the following command:

```text
[edit security pki]
user@host# set ca-profile <CA Profile> revocation-check crl <CRL URL>
```

Finally, the CAs' Public Certificate should be obtained an uploaded to the JUNOS Device and
linked to the CA Profile:

```text
[edit security pki]
user@host# run request security pki ca-certificate load ca-profile <CA
Profile> filename <path and filename>
```

## 6.10.5.5 Ensure REST HTTPS Cipher List is Set (Automated)

Level: L1

To restrict the Cipher Suites used REST over HTTPS, enter the following command from the
[edit system services rest] hierarchy:

```text
[edit system services rest]
user@host# set https cipher-list [ rsa-with-aes-128-cbc-SHA256 rsa-with-aes-256-cbc-SHA256 dhe-rsa-with-aes-128-cbc-SHA256 dhe-rsa-with-aes-256-cbc-SHA256 rsa-with-aes-128-gcm-SHA256 rsa-with-aes-256-gcm-SHA384 dhe-rsa-with-aes-128-gcm-SHA256 dhe-rsa-with-aes-256-gcm-SHA384 ecdhe-rsa-with-aes-128-cbc-SHA256 ecdhe-rsa-with-aes-256-cbc-SHA384 ecdhe-rsa-with-aes-128-gcm-SHA256 ecdhe-rsa-with-aes-256-gcm-SHA384 ]
```

No all Cipher Suites are required to meet this recommendation. A shorter list, or individual
Cipher Suites, may be configured using the same command.
Some JUNOS Devices do not support all of the above Cipher Suite (most notably, AES in
Galois Counter Mode support is not universal), unsupported Cipher Suites can be skipped.

## 6.10.5.6 Ensure REST HTTPS Cipher List is Set to Suite B Only (Automated)

Level: L2

To restrict the Cipher Suites used REST over HTTPS, enter the following command from the
[edit system services rest] hierarchy:

```text
[edit system services rest]
user@host# set https cipher-list [ ecdhe-rsa-with-aes-128-gcm-SHA256 ecdhe-rsa-with-aes-256-gcm-SHA384 ]
```

Either Cipher Suite may be omitted, but at least one of these Cipher Suites must be set. No
other Cipher Suites may be used.

## 6.10.5.7 Ensure REST API Explorer is Not Set (Automated)

Level: L1

To disable the REST API Explorer, issue the following command from the [edit system
services rest] hierarchy:

```text
[edit system services rest]
user@host# delete enable-explorer
```

This will disable the API Explorer for both HTTP and HTTPS access.

## 6.10.5.8 Ensure REST Allowed Sources is Set (Automated)

Level: L1

To add an IP Address to the REST API Allowed Sources whitelist, enter the following
command from the [edit system services rest] hierarchy:

```text
[edit system services rest]
user@host# set control allowed-sources <Source IP>
```

Where \<Source IP\> is a single host IP Address.
To add multiple addresses to the Allowed Sources whitelist, enter the following command:

```text
[edit system services rest]
user@host# set control allowed-sources [<Source IP 1> <Source IP 2> <Source IP ...> ]
```

To remove a single address from the current list (for example, if the host is no longer used
for Network Management) enter the following command:

```text
[edit system services rest]
user@host# delete control allowed-sources <Source IP>
```

## 6.10.5.9 Ensure REST Connection Limit is Set (Automated)

Level: L1

To enable a REST API Connection Limit, enter the following command at the [edit system
services rest] hierarchy:

```text
[edit system services rest]
user@host# set control connection-limit <limit>
```

Where \<limit\> is the desired Connection Limit.

## 6.10.5.10 Ensure REST Service Address is Set (Automated)

Level: L1

To restrict the IP Address/es on which the REST API will listen, enter the following
command from the [edit system services rest] hierarchy:

```text
[edit system services rest]
user@host# set https addresses <Service IP>
```

Where \<Service IP\> is a single IP Address configured on one of the JUNOS Device's
interfaces.
To add multiple addresses, enter the following command:

```text
[edit system services rest]
user@host# set https addresses [<Service IP 1> <Service IP 2> <Service IP
...> ]
```

To remove a single address from the current list enter the following command:

```text
[edit system services rest]
user@host# delete https addresses <Service IP>
```

## 6.10.5.11 Ensure REST Service Address is Set to OOB Management Only (Automated)

Level: L2

To restrict the IP Address/es on which the REST API will listen, enter the following
command from the [edit system services rest] hierarchy:

```text
[edit system services rest]
user@host# set https addresses <Service IP>
```

Where \<Service IP\> is a single IP Address configured on the Device's Out of Band
Management Interface.
To add multiple addresses, enter the following command:

```text
[edit system services rest]
user@host# set https addresses [<Service IP 1> <Service IP 2> <Service IP
...> ]
```

To remove a single address from the current list enter the following command:

```text
[edit system services rest]
user@host# delete https addresses <Service IP>
```

## 6.10.6 Ensure Telnet is Not Set (Automated)

Level: L1

To disable Telnet access issue the following command from the [edit system telnet]
hierarchy;

```text
[edit system services]
user@host# delete telnet
```

## 6.10.7 Ensure Reverse Telnet is Not Set (Automated)

Level: L1

To disable Reverse Telnet access issue the following command from the [edit system
service] hierarchy;

```text
[edit system services]
user@host#delete reverse telnet
```

## 6.10.8 Ensure FTP Service is Not Set (Automated)

Level: L1

To disable the FTP service, issue the following command from the [edit system]
hierarchy;

```text
[edit system]
user@host#delete services ftp
```

## 6.10.9 Ensure Finger Service is Not Set (Automated)

Level: L1

The Finger service is not enabled by default, however if it has been configured on your
router it can by disabled by issuing the following command from the [edit system
services] hierarchy;

```text
[edit system services]
user@host#delete finger
```

## 6.10.10 Ensure Unused DHCP Service is Not Set (Automated)

Level: L1

To disable DHCP services which are not required, issue the one of the following command
from the [edit system services] configuration hierarchy:
For DHCP configured with the Legacy DHCPD process:

```text
[edit system services]
user@host#delete dhcp
```

Or, for DHCP configured with the Enhanced JDHCPD process:

```text
[edit system services]
user@host#delete dhcp-local-server
```

## 6.11.1 Ensure Auxiliary Port is Set to Disabled (Automated)

Level: L1

To disable the Auxiliary Port, issue the following command from the [edit system ports]
hierarchy;

```text
[edit system ports]
user@host#set auxiliary disable
```

## 6.11.2 Ensure Auxiliary Port is Set as Insecure If Used (Automated)

Level: L2

To set the Auxiliary Port as Insecure, issue the following command from the [edit system
ports] hierarchy;

```text
[edit system ports]
user@host#set auxiliary insecure
```

## 6.11.3 Ensure Console Port is Set to Disabled (Automated)

Level: L2

To disable the Console Port, issue the following command from the [edit system ports]
hierarchy;

```text
[edit system ports]
user@host#set console disabled
```

## 6.11.4 Ensure Console Port is Set as Insecure (Automated)

Level: L2

To set the Console Port as Insecure, issue the following command from the [edit system
ports] hierarchy;

```text
[edit system ports]
user@host#set console insecure
```

## 6.11.5 Ensure Log-out-on-disconnect is Set for Console (Automated)

Level: L1

To log console sessions out when the console cable is unplugged, issue the following
command from the [edit system ports console] hierarchy;

```text
[edit system ports console]
user@host#set log-out-on-disconnect
```

## 6.12.1 Ensure External SYSLOG Host is Set with Any Facility and Informational Severity (Automated)

Level: L1

SYSLOG data is recorded locally by default, you can configure external SYSLOG servers by
issuing the following command from the [edit system syslog] hierarchy;

```text
[edit system syslog]
user@host#set host <Server> any <Severity>
```

Where:
 \<Server\> is the IP Address or Fully Qualified Domain Name of the Remote Syslog
Server
 \<Severity\> should be either any or info
Some SYSLOG or SIEM Servers may require additional configuration items such as
explicit-priority or structured-data options to be configured.
It is possible to filter SYSLOG messages to be forwarded to the host using a match or match-
string condition. This should not be set for the device's the Remote SYSLOG Host/s
configured in meeting this Recommendation.

## 6.12.2 Ensure At Least 2 External SYSLOG Hosts are Set with Any/Info (Automated)

Level: L2

SYSLOG data is recorded locally by default, you can configure external SYSLOG servers by
issuing the following commands from the [edit system syslog] hierarchy;

```text
[edit system syslog]
user@host# set host <Server 1> any <Severity>
[edit system syslog]
user@host# set host <Server 2> any <Severity>
```

Where:
 \<Server 1\> is the IP Address or Fully Qualified Domain Name of the first Remote
SYSLOG or SIEM Server
 \<Server 2\> is the IP Address or FQDN of a separate second Remote SYSLOG or SIEM
Server. For added resilience, you may wish to place the second server on a different
network to the first and this is recommended where possible.
 \<Severity\> should be either any or info
Some SYSLOG or SIEM Servers may require additional configuration items such as
explicit-priority or structured-data options to be configured.
It is possible to filter SYSLOG messages to be forwarded to the host using a match or match-
string condition. This should not be set for the device's the Remote SYSLOG Hosts
configured in meeting this Recommendation.

## 6.12.3 Ensure Local Logging is Set for Firewall Events (Automated)

Level: L1

To configure a local SYSLOG file for Firewall events, issue the following command from the
[edit system syslog] hierarchy;

```text
[edit system syslog]
user@host#set file <filename> firewall any
```

Where \<filename\> is the file, in the default /var/log/ folder, that should be used to log
these messages. You may, for example, choose to call the file firewall, in which case it can
be read with the show log firewall command.

## 6.12.4 Ensure Local Logging is Set for Authentication and Authorization Events (Automated)

Level: L1

To configure a local SYSLOG file for Auth events, issue the following command from the
[edit system syslog] hierarchy;

```text
[edit system syslog]
user@host#set file <filename> authorization any
```

## 6.12.5 Ensure Local Logging is Set for Interactive-Commands (Automated)

Level: L1

To configure a local SYSLOG file for Interactive Commands, issue the following command
from the [edit system syslog] hierarchy;

```text
[edit system syslog]
user@host#set file <filename> interactive-commands any
```

Where \<filename\> is the file, in the default /var/log/ folder, that should be used to log
these messages. You may, for example, choose to call the file interactive-commands, in
which case it can be read with the show log interactive-commands command.

## 6.12.6 Ensure Local Logging is Set to Messages File (Automated)

Level: L1

To configure a local SYSLOG messages file, issue the following commands from the [edit
system syslog] hierarchy;

```text
[edit system syslog]
user@host#set file messages any critical
[edit system syslog]
user@host#set file messages authorization info
```

On some JUNOS platforms, the factory-default configuration may include additional
elements to be logged to the /var/log/messages file.
You can confirm what the factory-default settings for SYSLOG are on your JUNOS Device
by issuing the following commands from a new configuration mode session - which does not
have any outstanding changes.
First, confirm that there are no pending changes:

```text
[edit]
user@host# show | compare
```

If any difference were highlighted do not proceed with the next set of commands until you
have either rolled back or committed the outstanding changes.
Next load the factory-default configuration (do not commit this configuration):

```text
[edit]
user@host# load factory-default
```

Now we can compare the factory-default configuration to your current Active
Configuration (rollback 0):

```text
[edit]
user@host# edit system syslog file messages
[edit system syslog file messages]
user@host# show | compare
```

Finally, roll the Candidate Configuration back to the current Active Configuration and quit
from Configuration Mode:

```text
[edit system syslog file messages]
user@host# top
[edit]
user@host# rollback 0
load complete
[edit]
user@host# quit
```

Any logging which was missing from the current Active Configuration should be added to
restore the original configuration.

## 6.13 Ensure Autoinstallation is Set to Disabled (Automated)

Level: L1

To disable Autoinstallation issue the following command from the [edit system]
hierarchy;

```text
[edit system]
user@host#delete autoinstallation
```

## 6.14 Ensure Configuration File Encryption is Set (Automated)

Level: L2

To enable Configuration File Encryption, you must first set an encryption key by issuing the
following command from Operational Mode:

```text
user@host>request system set-encryption-key
```

You will be prompted to enter and then verify the key.
The preferred encryption algorithm may be specified by adding the algorithm option, or
left as default. If the device is running the US/Domestic version of JUNOS the default
algorithm will be AES. Devices running the Export version of JUNOS will default to the
weaker DES standard and cannot be configured to support AES.
Optionally, the unique option may be specified. This will cause JUNOS to combine the
device's Serial Number as part of the Encryption Key, making the configuration unloadable
on any other JUNOS device, even with the key set at the prompt.
Once a key has been set the following command should be issued from the [edit system]
hierarchy:

```text
[edit system]
user@host# set encrypt-configuration-files
```

The encryption will not be carried out until the configuration is committed.

## 6.15 Ensure Multicast Echo is Set to Disabled (Automated)

Level: L2

To ignore multicast Echo Requests, issue the following command from the [edit system]
hierarchy;

```text
[edit system]
user@host#set no-multicast-echo
```

## 6.16 Ensure Ping Record Route is Set to Disabled (Automated)

Level: L1

To disable reporting of Interface details in responses to Echo Requests with the Record
Route option set, issue the following command from the [edit system] hierarchy;

```text
[edit system]
user@host#set no-ping-record-route
```

## 6.17 Ensure Ping Timestamps are Set to Disabled (Automated)

Level: L1

To ignore Echo Requests with the Timestamp Request option set, issue the following
command from the [edit system] hierarchy;

```text
[edit system]
user@host#set no-ping-time-stamp
```

## 6.18 Ensure Time-Zone is Set to UTC (Automated)

Level: L2

To configure the Time Zone, issue the following command from the [edit system]
hierarchy;

```text
[edit system]
user@host#set time-zone UTC
```

## 6.19 Ensure Hostname is Not Set to Device Make or Model (Automated)

Level: L1

To configure the hostname, issue the following command from the [edit system]
hierarchy;

```text
[edit system]
user@host#set host-name <hostname>
```

The hostname should not include any indication of the make or model of the device.

## 6.20 Ensure Default Address Selection is Set (Automated)

Level: L2

To set the default source address to the loopback interface enter the following command
from the [edit system] hierarchy:

```text
[edit system]
user@host#set default-address-selection
```

Ensure that a loopback address has been configured for the device from the [edit
interfaces lo0] hierarchy.

## 6.21 Ensure ICMP Redirects are Disabled for IPv4 (Automated)

Level: L1

To disable ICMP redirects globally for IPv4, issue the following command from the [edit
system] heirachy:

```text
[edit system]
user@host# set no-redirects
```

## 6.22 Ensure ICMP Redirects are Disabled for IPv6 (Automated)

Level: L1

To disable ICMP redirects globally for IPv6, issue the following command from the [edit
system] hierarchy:

```text
[edit system]
user@host# set no-redirects-ipv6
```

## 6.23 Ensure Password is Set for PIC-Console-Authentication (Automated)

Level: L1

To set a password for access to the PIC Console, issue the following command from the
[edit system] hierarchy:

```text
[edit system]
user@host# set pic-console-authentication plain-text-password
```

The JUNOS Device will prompt you to enter a new password, which must meet the
complexity requirements configured under [edit system login], as shown below:

```text
[edit system]
user@host# set pic-console-authentication plain-text-password
New password:
Retype new password:
```
