# Remediation steps - CIS Cisco NX-OS Benchmark v1.2.1

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1.1.1 Configure AAA Authentication - TACACS if applicable (Automated)

Level: L1

First, enable TACACS+ in NX-OS

```text
switch(config)#feature tacacs+
```

Next, define two or more TACACS+ servers:

```text
switch(config)#tacacs-server host 3.4.5.6 key somekey
switch(config)#tacacs-server host 4.5.6.7 key someotherkey
```

define the aaa group for TACACS+:

```text
switch(config)#aaa group server tacacs+ TACACSGROUP
    server 3.4.5.6
    server 4.5.6.7
```

Finally, create the aaa authentication list for both console and default access:

```text
switch(config)#aaa authentication login default group TACACSGROUP local
switch(config)#aaa authentication login console group TACACSGROUP local
```

It is common to include "local" as the last entry in the list, to allow access to administer
the device even if the RADIUS server is offline. Note that while this ensures access in
the case of the device or the RADIUS server being offline, it also means that if an
attacker can DOS the RADIUS Servers, they can authenticate locally as well.

## 1.1.1.2 Configure AAA Authentication - Local SSH keys (Automated)

Level: L1

Create the client's SSH public and private keys. The keys must be in OpenSSH
format for the NX-OS switch to interpret them correctly. Use either RSA or DSA
algorithms, and be sure to specify enough bits for entropy (2048 minimum, more
is of course better)
Upload the client's SSH public key, and store it on the bootflash of the switch.
Be sure that the file has a meaningful name, often the users's initials and the key
algorithm (RSA or DSA) is in the filename. This makes it easier to remove or
replace that file as keys are expired out, workstations migrate or administrators
leave the organization.
To enable key-based authentication for one local user (for instance, Davey
Jones), enter the command:

```text
switch(config)# username djadmin sshkey file bootflash:dj_rsa.pub
```

Alternatively, the ssh key can be defined in the username configuration line:

```text
switch(config)# username djadmin sshkey ssh-rsa AAAAB3NzaC1yc2EAAAABIwAAAIEAy19oF6QaZl9G+3f1XswK3OiW4H7YyUyuA50rv7gsEPjhOBYmsi6PAVKui1nIf/DQhum+lJNqJP/eLowb7ubO+lVKRXFY/G+lJNIQW3g9igG30c6k6+XVn+NjnI1B7ihvpVh7dLddMOXwOnXHYshXmSiH3UD/vKyziEh5S4Tplx8=
```

The file based method is usually preferred, as they keys can be changed without
modifying the configuration of the switch. Also, the keys are not stored in any archived
copy of the configuration.
Note that the username and file name will vary depending on your organization's
policies, procedures and standards

## 1.1.1.3 Configure AAA Authentication - RADIUS if applicable (Automated)

Level: L1

First define two or more RADIUS Servers

```text
switch(config)#radius-server host 3.4.5.6 key somekey authentication accounting
switch(config)#radius-server host 4.5.6.7 key someotherkey authentication accounting
```

Then create an AAA group for RADIUS

```text
switch(config)# aaa group server radius RADIUSGROUP
    server 3.4.5.6
    server 4.5.6.7
```

Finally, create the authentication lists in the correct order - to be effective the RADIUS
group needs to appear first in the list. Both the default and console access should be
secured in the same way:

```text
switch(config)# aaa authentication login default group RADIUSGROUP local
switch(config)# aaa authentication login console group RADIUSGROUP local
```

It is common to include "local" as the last entry in the list, to allow access to administer
the device even if the RADIUS server is offline. Note that while this ensures access in
the case of the device or the RADIUS server being offline, it also means that if an
attacker can DOS the RADIUS Servers, they can authenticate locally as well.

## 1.1.2.1 vty line authentication (Automated)

Level: L1

Configure central authentication for vty lines as follows:

```text
aaa authentication login default group <servergroup>
```

## 1.2.1 Restrict Access to VTY Sessions (Manual)

Level: L1

Create an access-list that defines the various trusted subnets and/or stations:

```text
switch(config)# ip access-list ACL-MGT
switch(config-acl)# remark access-class ACL
switch(config-acl)# permit ip 192.168.12.0/24 any
switch(config-acl)# deny ip any any log
```

It is suggested that all ACLs are commented to help self-document the configuration.
The last line in the ACL should read deny ip any any log to record all attempts to
reach the management interface from unauthorized stations.
Apply the Access-Class to the VTY interface:

```text
switch(config)# line vty
switch(config-line)# access-class ACL-MGT in
```

## 1.2.2 Configure IP Blocking on Failed Logins (Manual)

Level: L1

This configuration consists of:
A "watch" time window (in seconds)
the number of failed attempts to trigger on
the amount of time (in seconds) to block further login attempts from that IP
address

```text
For NX-OS 7.x:
login block-for <block time window> attempts <fail count> within <detect time
window>
for instance:
login block-for 120 attempts 5 within 120
For NX-OS 9.x:
system login block-for <block time window> attempts <fail count> within <detect time window>
for instance:
system login block-for 120 attempts 5 within 120
Any values at all will thwart most brute force or dictionary attacks.
```

## 1.2.3 Limit SSH Login Attempts to 3 or less (Automated)

Level: L1

```text
switch(config)# ssh login attempts 3
```

## 1.2.4 Ensure Exec Timeout for Console Sessions is set for less than 10 (Automated)

Level: L1

```text
switch(config)# line console
switch(config)# exec-timeout 10
```

## 1.2.5 Ensure Exec Timeout for Remote Administrative Sessions (VTY) is set to less than 10 (Automated)

Level: L1

```text
switch(config)# line vty
switch(config)# exec-timeout 10
```

## 1.2.6 Set the Maximum Number of VTY Sessions (Automated)

Level: L1

```text
switch(config)# line vty
switch(config)# session-limit 16
```

## 1.2.7 Disable the Telnet Feature (Automated)

Level: L1

```text
switch(config)# no feature telnet
```

## 1.3.1 Pre-authentication Banner (Automated)

Level: L1

Configure an MOTD banner as shown below. The delimiter character shown is a "^", but
any character can serve as a delimiter.

```text
switch(config)# banner motd ^
> Enter MOTD Banner here.
> End this message with the same delimiter as above
> ^
switch(config)#
```

## 1.3.2 Post-authentication Banner (Automated)

Level: L1

Configure an exec banner as shown below. The delimiter character shown is a "^", but
any character can serve as a delimiter.

```text
switch(config)# banner exec ^
> Enter your standard EXEC Banner text here.  End with the same delimiter as used above
> ^
switch(config)#
```

## 1.4.1 Enable Password Complexity Requirements for Local Credentials (Automated)

Level: L1

A single command enables this:

```text
switch(config)# password strength-check
```

## 1.4.2 Configure Password Encryption (Manual)

Level: L2

Configure a master key to be used with the AES password encryption feature. The key
can contain between 16 and 32 alphanumeric characters

```text
switch# key config-key ascii
New Master Key:
Retype Master Key:
switch(config)# feature password encryption aes
```

## 1.4.3 Set password lifetime, warning time and grace time for local credentials (Automated)

Level: L1

To set passphrase timers globally:

```text
switch(config)# userpassphrase default-warntime <days>
switch(config)# userpassphrase default-gracetime <days>
switch(config)# userpassphrase default-lifetime <days>
```

example:

```text
switch(config)# userpassphrase default-warntime 10
switch(config)# userpassphrase default-gracetime 10
switch(config)# userpassphrase default-lifetime 365
```

To set passphrase time values per-user:

```text
switch(config)# username <userid> passphrase lifetime <days> warntime <time in
days> gradetime <time in days>
```

example

```text
switch(config)# username test passphrase lifetime 365 warntime 10 gracetime 10
```

## 1.4.4 Set password length for local credentials (Automated)

Level: L1

Passphrase length values can only be set globally, not per-local user

```text
switch(config)# userpassphrase min-length <minimum passphrase length>
switch(config)# userpassphrase max-length <maximum passphrase length>
```

or in a single command: userpassphrase min-length \<minimum passphrase length\>
max-length \<maximum passphrase length\>
example:

```text
switch(config)# userpassphrase min-length 20
switch(config)# userpassphrase max-length 127
```

Or in a single command:

```text
switch(config)# userpassphrase min-length 20 max-length 127
```

## 1.5.1 Ensure Syslog Logging is configured (Automated)

Level: L2

Configure a logging level and a syslog host:

```text
switch(config)#logging server <server ip address or name>
switch(config)#logging level <service name> <logging level>
```

or

```text
switch(config)#logging level all <logging level>
switch(config)#logging source-interface <interface name>
switch(config)#logging server <server ip address or name>
```

optionally:

```text
switch(config)#logging server <server ip address or name>  vrf [management vrf name]
switch(config)#logging source-interface <mgmt 0 or other dedicated management
interface>
```

## 1.5.2 Log all Successful and Failed Administrative Logins (Automated)

Level: L2

```text
switch(config)# login level authpriv 5
```

## 1.5.3 Configure Netflow on Strategic Ports (Manual)

Level: L2

If needed, either Layer 3 or Layer 2 netflow can be configured.
Layer 3 IP and IPv6 flow monitors can be applied to VLANs, SVIs, Layer 3 routed
interfaces or subinterfaces.
Layer 2 flow monitors can be applied to a physical interface or trunks
L3 netflow - typical application to a VLAN is shown
First, enable the netflow feature:

```text
switch(config)#feature netflow
```

The flow record defines what data to record and export. Typical settings are shown, the
important thing is that a valid flow record setting exists:

```text
switch(config)# flow-record FLOW-RECORD
switch(config-flow-record)#  match ipv4 protocol
switch(config-flow-record)#  match ipv4 source address
switch(config-flow-record)#  match ipv4 destination address
switch(config-flow-record)#  match transport source-port
switch(config-flow-record)#  match transport destination-port
switch(config-flow-record)#  collect routing source as
switch(config-flow-record)#  collect routing destination as
switch(config-flow-record)#  collect transport tcp flags
switch(config-flow-record)#  collect counter bytes
switch(config-flow-record)#  collect counter packets
```

The flow exporter defines the destination and options around sent data. Again, the
specific values are not important. The VRF can be specified in the "destination" line if
needed.:

```text
switch(config)# flow exporter FLOW-EXPORT
switch(config-flow-exporter)# transport udp 9996
switch(config-flow-exporter)# destination 10.10.10.10
switch(config-flow-exporter)# source mgmt 0
switch(config-flow-exporter)# version 9
switch(config-flow-exporter-version-9)# option exporter-stats timeout 120
switch(config-flow-exporter-version-9)# option interface-table timeout 120
```

The flow monitor "ties" the exporter and record together:

```text
switch(config)# flow monitor FLOW-MONITOR
switch(config-flow-monitor)# exporter FLOW-EXPORT
switch(config-flow-monitor)#  record FLOW-RECORD
```

The sampling rate, "x packets out of y" can also be defined. Both should be a power of
2 (for instance, 8 out-of 64 is a valid combination)

```text
switch(config)#sampler FLOWSAMPLER01
switch(config-flow-sampler)# mode 8 out-of 64
```

Finally, apply the monitor and optionally the sampler to a layer 3 interface:

```text
switch(config-flow-monitor)# int vlan <interface number>
10GCORE01(config-if)# ip flow monitor FLOW-MONITOR input sampler FLOWSAMPLER01
```

=======================================
**L2 netflow - typical application to physical interface shown **
Because if it's reliance on MAC Addresses, L2 netflow implementations are much less
often used

```text
switch(config)#feature netflow
```

The exporter configuration remains the same as L3:

```text
switch(config)# flow exporter L2_FLOWEXPORTER01
switch(config-flow-exporter)# destination <netflow server ip> [use-vrf management]
switch(config-flow-exporter)# transport udp <netflow port>
switch(config-flow-exporter)# source mgmt0
switch(config-flow-exporter)# version 9
```

The flow record reflects different (layer 2) tuple inputs:

```text
switch(config)# flow record L2_FLOWRECORD01
switch(config-flow-record)#  match datalink ethertype
switch(config-flow-record)#  match datalink mac source-address
switch(config-flow-record)#  match datalink mac destination-address
switch(config-flow-record)#  match datalink vlan
```

The flow monitor remains similar:

```text
switch(config)# flow monitor L2_FLOWMONITOR01
switch(config-flow-monitor)# record L2_FLOWRECORD01
switch(config-flow-monitor)# exporter L2_FLOWEXPORTER01
```

The flow sampler commands remain the same

```text
switch(config)#sampler FLOWSAMPLER01
switch(config-flow-sampler)# mode <x> out-of <y>
```

Finally, apply the L2 definition to an L2 interface:

```text
switch(config)# int Ethernet x/yy
switch(config-if)# layer2-switched flow monitor L2_FLOWMONITOR01 input sampler FLOWSAMPLER01
```

## 1.5.4 Configure Logging Timestamps (Manual)

Level: L1

Use the "logging timestampe" command to configure this setting. Note that if set to
"seconds" (the default), this command will not appear in the configuration.

```text
switch(config)# logging timestamp {microseconds | milliseconds | seconds}
```

## 1.6.1 Configure at least 2 external NTP Servers (Manual)

Level: L1

If the default VRF is used (note that the IP addresses are for demonstrations purposes
only, production configurations will likely vary):

```text
switch(config)#ntp server 13.86.101.172 use-vrf default
switch(config)#ntp server 132.163.97.6 use-vrf default
switch(config)#ntp server 132.246.11.231 use-vrf default
switch(config)#ntp source-interface loopback1
```

If a management VRF is used:

```text
switch(config)#ntp server 13.86.101.172 use-vrf management
switch(config)#ntp server 132.163.97.6 use-vrf management
switch(config)#ntp server 132.246.11.231 use-vrf management
switch(config)#ntp source-interface loopback1
```

## 1.6.2 Configure a Time Zone (Automated)

Level: L1

To set the timezone, define the timezone name, the offset in hours, then the offset in
seconds. The example below shows EST (Offset of -5 hours, zero seconds).

```text
switch(config)# clock timezone EST -5 0
```

## 1.6.3 If a Local Time Zone is used, Configure Daylight Savings (Manual)

Level: L1

In most cases, just the name of the DST timezone name is sufficient. NX-OS assumes 1
hour offset, using the United States dates for DST.

```text
switch(config)# clock summer-time <DST Timezone Name>
```

for example:

```text
switch(config)# clock summer-time EDT
```

If a full definition of the change is needed, it can certainly be set:

```text
switch(config)# clock summer-time <DST Timezone Name> <day1> <month1> <time1> <day2> <month2> <time2> <offset in minutes>
```

where:
day1, month1, time1 define the start of the DST period
day2, month2, time2 define the end of the DST period

## 1.6.4 Configure NTP Authentication (Manual)

Level: L2

```text
switch(config)# ntp authenticate
switch(config)# ntp authentication-key 42 md5 my-ntp-key
switch(config)# ntp trusted-key 42
switch(config)# ntp server 132.246.11.231 use-vrf management key 42
```

## 1.7.1 Disable Power on Auto Provisioning (POAP) (Automated)

Level: L2

To disable POAP, use the command:

```text
switch(config)# no boot poap enable
```

## 1.7.2 Disable iPXE (Pre-boot eXecution Environment) (Automated)

Level: L2

Setting the boot order explicity to "bootflash" will remediate a PXE configured device.

```text
switch(config)# boot order bootflash
```

You can also "no" the current boot order line to revert to the default setting. For
instance, to remove the configuration line "boot order pxe bootflash" command, use

```text
switch(config)# no boot order pxe bootflash
```

## 1.7.3 Set SSH Key Modulus Length (Manual)

Level: L2

Again, this must be implemented using an out-of-band (ie - not ssh) method.

```text
switch(config)# no feature ssh
switch(config)# ssh key rsa 2048 force
switch(config)# feature ssh
```

## 1.8.1 Enable FIPS Mode (Manual)

Level: L2

```text
switch(config)#fips mode enable
```

## 1.9.1 Configure SNMPv3 (Automated)

Level: L1

Create SNMPv3 Users (and groups if needed). Ensure that SHA hashes are used rather
than MD5. Also ensure that appropriate authorization levels are set ("network-admin" is
shown below):

```text
switch(config)#snmp-server user SNMPv3_UserName network-admin auth sha 0x12624c4dcb90cffeb43a1177324f547d priv 0x12624c4dcb90cffeb43a1177324f547d localizedkey
```

To set SNMP to version 3, add the "version" parameter to the snmp-server command
(note that SNMPv3 users and groups need to be configured first):

```text
switch(config)# snmp-server host 1.2.3.4 traps version 3 priv <SNMPv3_UserName>
```

To enforce encryption for all SNMPv3 Users. This can be done by individual user, but it's
recommended to enforce it globally:

```text
switch(config)# snmp-server globalEnforcePriv
```

## 1.9.2 Configure SNMP Traps (Automated)

Level: L1

Examples of traps All notifications

```text
switch(config)##switch(config)#snmp-server enable traps
```

CISCO-AAA-SERVER-MIB

```text
switch(config)#switch(config)#snmp-server enable traps aaa
```

ENITY-MIB, CISCO-ENTITY-FRU-CONTROL-MIB, CISCO-ENTITY-SENSOR-MIB

```text
switch(config)#switch(config)#snmp-server enable traps entity
switch(config)#switch(config)#snmp-server enable traps entity fru
```

CISCO-LICENSE-MGR-MIB

```text
switch(config)#switch(config)#snmp-server enable traps license
```

IF-MIB

```text
switch(config)#switch(config)#snmp-server enable traps link
switch(config)#CISCO-PSM-MIB
switch(config)#switch(config)#snmp-server enable traps port-security
switch(config)#snmpv2-MIB
switch(config)#switch(config)#snmp-server enable traps switch(config)#snmp
switch(config)#switch(config)#snmp-server enable traps switch(config)#snmp authentication
```

CISCO-FCC-MIB

```text
switch(config)##switch(config)#snmp-server enable traps fcc
```

CISCO-DM-MIB

```text
switch(config)#snmp-server enable traps fcdomain
```

CISCO-NS-MIB

```text
switch(config)#snmp-server enable traps fcns
```

CISCO-FCS-MIB

```text
switch(config)#snmp-server enable traps fcs discovery-complete
switch(config)#snmp-server enable traps fcs request-reject
```

CISCO-FDMI-MIB

```text
switch(config)#snmp-server enable traps fdmi
```

CISCO-FSPF-MIB

```text
switch(config)#snmp-server enable traps fspf
```

CISCO-PSM-MIB

```text
switch(config)#snmp-server enable traps port-security
```

CISCO-RSCN-MIB

```text
switch(config)#snmp-server enable traps rscn
switch(config)#snmp-server enable traps rscn els
switch(config)#snmp-server enable traps rscn ils
```

CISCO-ZS-MIB

```text
switch(config)#snmp-server enable traps zone
switch(config)#snmp-server enable traps zone default-zone-behavior-change
switch(config)#snmp-server enable traps zone merge-failure
switch(config)#snmp-server enable traps zone merge-success
switch(config)#snmp-server enable traps zone request-reject
switch(config)#snmp-server enable traps zone unsupp-mem
```

## 1.9.3 Configure source interface for SNMP Traps (Manual)

Level: L1

```text
switch(config)# snmp-server host 1.2.3.4 source-interface mgmt 0
```

or

```text
switch(config)# snmp-server host 1.2.3.4 source-interface loopback 0
```

SNMP Server traps or informs:

```text
switch(config)# snmp-server source-interface traps loopback 0
switch(config)# snmp-server source-interface informs loopback 0
```

or

```text
switch(config)# snmp-server source-interface traps mgmt 0
switch(config)# snmp-server source-interface informs mgmt 0
```

## 1.9.4 Ensure Read Write privileges are not configured for SNMP (Manual)

Level: L1

Only use RO groups for SNMPv2. The most common implementation is "network-
operator", because if you use the legacy syntax:

```text
switch(config)# snmp-server community <some complex string> ro
```

the switch will translate this to the new syntax, using "network-operator" group

```text
switch(config)# snmp-server community <some complex string> group network-operator
```

## 1.10 Use Dedicated "mgmt" Interface and VRF for Administrative Functions (Manual)

Level: L2

First configure the mgmt0 interface:

```text
switch(config)# interface mgmt0
switch(config-if)#   ip address 1.2.3.1/24
```

If needed, add the various routes needed for connectivity for the mgmt interface. Note
that this can also be accomplished with a routing protocol implemented for the vrf
"management"

```text
ip route 5.6.7.8 255.255.255.0 1.2.3.254 vrf management
```

Then, configure the source-interface commands for each target protocol that is
implemented:

```text
switch(config)# snmp-server source-interface traps mgmt0
switch(config)# snmp-server source-interface informs mgmt0
switch(config)# snmp-server host 1.2.3.4 source-interface loopback0
switch(config)# ntp source-interface mgmt0
switch(config)# logging source-interface mgmt0
```

## 2.1.1 Configure Control Plane Policing (Manual)

Level: L1

Normally the "strict" Control Plane Policing Policy is recommended. If additional
protections are required for a specific situation, then this policy can be copied - the copy
can then be modified and applied.
As noted in the command's response, applying a COPP Policy may disrupt other control
traffic.

```text
switch(config)# copp profile strict
This operation can cause disruption of control traffic. Proceed (y/n)?  [no] y
switch(config)#
```

## 3.1.1.1 Configure EIGRP Authentication on all EIGRP Routing Devices (Manual)

Level: L2

Ensure that you have enabled the EIGRP feature.
Ensure that all neighbors for an EIGRP process share the same authentication
configuration, including the shared authentication key.
Create the key-chain for this authentication configuration. See the Cisco NX-OS
Security Configuration Guide.
Ensure that you are in the correct VDC (or use the switchto vdc command)
Configure authentication:

```text
switch(config)# router eigrp [instance-tag]
switch(config-router)# address-family {ipv4 | ipv6} unicast
switch(config-router)# authentication key-chain [key-chain]
switch(config-router)# authentication mode md5
```

Next assign the interface:

```text
switch(config)# interface [interface-type slot/port]
switch(config-if)# router eigrp [instance-tag]
switch(config-if)# authentication key-chain eigrp [instance-tag key-chain]
switch(config-if)# authentication mode eigrp [instance-tag] md5
```

Every EIGRP routeable interface should be set to either passive-interface, or be
configured with authentication keys.

## 3.1.1.2 Configure EIGRP Passive interfaces for interfaces that do not have peers (Manual)

Level: L1

If some IP interfaces have peers and some do not, set the ones with no peers to
"passive"

```text
switch(config-if)# int vlan 1
switch(config-if)# ip passive-interface eigrp <EIGRP process number>
```

## 3.1.1.3 Configure EIGRP log-adjacency-changes (Manual)

Level: L1

By default EIGRP adjacency changes are logged, and this does not show in the
configuration. If however it is disabled, it can be re-enabled as shown below.

```text
switch(config)# router eigrp <eigrp process tag>
switch(config-router)# log-adjacency-changes
```

## 3.1.2.1 Configure BGP to Log Neighbor Changes (Manual)

Level: L1

In each "neigbor" stanza of the BGP configuration, add the command "log-neighbor-
changes"

```text
switch(config)# router bgp <asn>
switch(config-router)#   router-id <local ip, preferably a loopback>
switch(config-router)#   neighbor <neighbor ip address>
switch(config-router-neighbor)#     remote-as <neighbor asn>
switch(config-router-neighbor)#     log-neighbor-changes
```

In addition, the events below should be configured in any log or SIEM solution to
generate an alert for investigation. A good keyword to alert on is "ADJCHANGE"

```text
2020 May 20 11:54:18 CISNXOS9 %BGP-5-ADJCHANGE:  bgp- [7984] (default) neighbor 10.10.10.11 Up
2020 May 20 13:08:15 CISNXOS9 %BGP-5-ADJCHANGE:  bgp- [7984] (default) neighbor 10.10.10.11 Down - sent:  holdtimer expired error
```

## 3.1.2.2 If Possible, Limit the BGP Routes Accepted from Peers (Manual)

Level: L2

First, define the subnets that will be permitted from the peer PEERNAME (use
descriptive, self documenting names in NX-OS constructions where possible). Note that
any subnets not listed as permitted are by default denied (there is an implicit "deny all"
at the bottom of the list)

```text
switch(config)# ip prefix-list PL_PEERNAME_PERMIT_SUBNETS description Permitted Subnets from Peer PEERNAME
switch(config)# ip prefix-list PL_PEERNAME_PERMIT_SUBNETS permit 10.11.11.0/24
switch(config)# ip prefix-list PL_PEERNAME_PERMIT_SUBNETS permit 10.11.12.0/24
```

In this example above, only "permits" are defined. Deny lines are also allowed - refusing
routes that are not accepted (for instance "bogon" or "martian" subnets), and may be
more important in some situations, for example if this switch is accepting routes from
the public internet. (note that this is not typical deployment scenario for an NX-OS
switch)
Next, create the route-map, will will apply that list:

```text
switch(config)# route-map RM_BGP_PEERNAME_IN permit 10
switch(config-route-map)#   match ip address prefix-list PL_PEERNAME_PERMIT_SUBNETS
```

Finally, within the BGP configuration, apply that route-map to the BGP peer definition.
Note that the "in" keyword denotes inbound (accepted) information.:

```text
switch(config)# router bgp 65520
switch(config-router)#   router-id 10.10.10.10
switch(config-router)#   address-family ipv4 unicast
switch(config-router-af)#     network 10.10.10.0/24
switch(config-router-af)#   neighbor 10.10.10.11
switch(config-router-neighbor)#     remote-as 65521
switch(config-router-neighbor)#     address-family ipv4 unicast
switch(config-router-neighbor-af)#      route-map RM_BGP_PEERNAME_IN in
```

## 3.1.2.3 Configure BGP Authentication (Manual)

Level: L2

For each BGP neighbor, add the "password" command to the matching stanza, with a
long and complex string. Note that the same password must be used on the matching
peer. Different passwords should be used for each peer.

```text
switch(config)# router bgp 65520
switch(config-router)# neigh 10.10.10.11
switch(config-router-neighbor)# password ?
  0     Specifies an UNENCRYPTED neighbor password will follow
  3     Specifies an 3DES ENCRYPTED neighbor password will follow
  7     Specifies a Cisco type 7  ENCRYPTED neighbor password will follow
  LINE  The UNENCRYPTED (cleartext) neighbor password
switch(config-router-neighbor)# password somelongcomplexstring
```

## 3.1.3.1 Set Interfaces with no Peers to Passive-Interface (Manual)

Level: L1

For each routeable interface, if there is no facing peer on that interface set that interface
to passive with the "ip ospf passive-interface" configuration command. Every routeable
interface should be set to either passive-interface, or be configured with authentication
keys.

```text
switch(config)# int vlan 1
switch(config-if)# ip router ospf 10 area 0
switch(config-if)# ip ospf passive-interface
```

## 3.1.3.2 Authenticate OSPF peers with MD5 authentication keys (Manual)

Level: L2

For each OSPF routeable interface, set the message-digest authentication method, and
assign the appropriate keychain. Each OSPF routeable interface should either have
authentication configured or be configured as an OSPF passive interface.

```text
switch(config)# interface Vlan1
switch(config-int)# ip ospf authentication message-digest
switch(config-int)#  ip ospf authentication key-chain <OSPF Key Chain>
```

## 3.1.3.3 Log OSPF Adjacency Changes (Manual)

Level: L1

Enabling the logging of adjacencies is a single line in the OSPF process section. It is
globally applied to all OSPF neighbors.

```text
switch(config)# router ospf <Process tag>
switch(config-router)# log-adjacency-changes
```

## 3.1.4.1 If VLAN interfaces have IP addreses, configure anti spoofing / ingress filtering protections (Manual)

Level: L1

Apply the command "ip verify unicast source reachable-via rx" to all VLAN interfaces
that have IP addresses. This forces the check to verify that the packet is arriving on the
correct interface. The command variant "ip verify unicast source reachable-via any" is
not recommended, as it only filters for valid IP addresses. If the device has a default
route, then this command variant has no affect.

```text
switch(config)# interface Vlan X
switch(config-if)# ip verify unicast source reachable-via rx
```

## 3.1.4.2 Create and use a single Loopback Address for Routing Protocol Peering (Manual)

Level: L2

Creating the loopback interface is a simple process. Addressing the loopback, in
particular computing the subnet mask will vary by the organization and application.
Often smaller subnets can be used for loopbacks, depending on how many potential
peers are possible.

```text
switch(config)# int loopback 0
switch(config-if)# ip address 10.11.11.1 255.255.255.252
```

In order to use the loopback interface (rather than the closest interface to the routing
peer), it must be explicitly configured in the routing protocol. This is described in the
recommendations for each respective routing protocol.

## 3.1.4.3 Use Unicast Routing Protocols Only (Manual)

Level: L2

Configure unicast routing only, for instance BGP.

## 3.1.4.4 Configure HSRP protections (Manual)

Level: L1

First, enable HSRP

```text
switch(config)# feature hsrp
```

set the HSRP version to "2" to allow for MD5 encryption (per interface)

```text
switch(config)# int vlan 1
switch(config-if)# hsrp version 2
```

Finally, configure the remainder of that interfaces HSRP setup. The key command is of
course the "authentication md5" clause

```text
switch(config-if)#   hsrp 1
switch(config-if-hsrp)#     authentication md5 key-chain <HSRP-KEYCHAIN>
switch(config-if-hsrp)#     name HSRPVLAN1
switch(config-if-hsrp)#     preempt
switch(config-if-hsrp)#     priority 110
switch(config-if-hsrp)#     ip 10.10.10.1
```

## 3.2.1.1 Configure RA Guard (Manual)

Level: L1

In the example below, the RA Guard policy is created, then applied to a VLAN.
Example

```text
switch(config)# ipv6 nd raguard policy RAGuardPol01
switch(config-ra-guard)# device-role router
switch(config-ra-guard)# hop-limit minimum 3
switch(config-ra-guard)# managed-config-flag on
switch(config-ra-guard)# other-config-flag on
switch(config-ra-guard)# router-preference maximum high
switch(config-ra-guard)# trusted-port
```

Configuring RA Guard on an interface Example switch(config)#vlan configuration 10
switch(config-if) ipv6 nd raguard attach-policy RAGuardPol01

## 3.2.2 Disable ICMP Redirects on all Layer 3 Interfaces (Automated)

Level: L1

It is recommended that you perform this task on all Layer 3 Interfaces which have both
a primary and a backup routed path to any destination. In particular, the next hop will
need to be in the same subnet as the potential victim hosts.
The corollary to this is that if the network is architected such that all layer 3 egress paths
are on dedicated or "point to point" segments (with no other hosts on those segments),
then the ip redirect issue will never arise.

```text
switch(config-if) no ip redirects
```

switch(config)#

## 3.2.3 Disable Proxy ARP on all Layer 3 Interfaces (Automated)

Level: L1

Proxy ARP is disabled on all interfaces by default, and that configuration does not
appear in the running or saved configuration. Proxy ARP only appears in the
configuration if it is enabled (which is not desired in most cases).
To disable this on an interface if it is enabled:

```text
switch(config-if)# no ip proxy-arp
```

for instance:

```text
switch(config)# int vlan 9
switch(config-if)# no ip proxy-arp
```

## 3.2.4 Disable IP Directed Broadcasts on all Layer 3 Interfaces (Manual)

Level: L1

```text
switch(config-if)# no ip directed-broadcast
```

## 3.2.5 Disable IP Source-Routing (Automated)

Level: L1

```text
switch(config)# no ip source-route
```

## 3.3.1 Configure DHCP Trust (Manual)

Level: L1

First, enable DHCP Snooping

```text
switch(config)#ip dhcp snooping
```

Next, enable DHCP Snooping on target VLANs

```text
switch(config)# ip dhcp snooping vlan 100,200,250-252
```

Configure Interface as Trusted

```text
switch(config)# interface port-channel 5
switch(config)# ip dhcp snooping trust
```

On a distribution or access switch (for instance in a wiring closet or branch office),
typically only the uplink ports are configured as trusted - the ports leading towards the
DHCP server On a datacenter switch, especially with virtualization, usually multiple
ports are candidates for where the DHCP servers may appear on, all possible ports that
may have a DHCP server on them should be trusted.

## 3.3.2 Configure Storm Control (Manual)

Level: L2

To set the broadcast limit in percent (multicast limit shown):

```text
switch(config)# interface ethernet 1/1
switch(config)# storm-control multicast level 10
```

or to set in packets per second (broadcast limit shown)

```text
switch(config)# storm-control broadcast level pps 8000
```

Configure to send SNMP trap if a broadcast limit is exceeded

```text
switch(config-if)# storm-control action trap
```

or to place an interface into an ERR-DISABLE state if a broadcast limit is exceeded:

```text
switch(config-if)# storm-control action disable
```

## 3.4.1 Configure LLDP (Manual)

Level: L1

To enable the LLDP feature, then enable LLDP:

```text
switch(config)# feature lldp
```

To disable LLDP globally:

```text
switch(config)# no feature lldp
```

To disable LLDP on a specific interface - note that transmit and receive capabilities are
controlled independently. While in many cases LLDP is not required at all, often only
LLDP receive is needed for correct operation.:

```text
switch(config)# int Ethernet x/y
switch(config-if)# no lldp transmit
switch(config-if)# no lldp receive
```

## 3.4.2 Configure CDP (Manual)

Level: L2

Enabling CDP Globally

```text
switch(config)# cdp enable
```

Enabling on one interface

```text
switch(config)# int Ethernet x/y
switch(config-if)# cdp enable
```

To disable CDP globally:

```text
switch(config-if)# no cdp enable
```

To disable CDP on one interface only:

```text
switch(config)# int Ethernet x/y
switch(config-if)# no cdp enable
```

## 3.5.1 Basic Fiber Channel Configuration (Manual)

Level: L2

Enable the FCoE feature globally on the switch:

```text
switch(config)# feature fcoe
FC license checked out successfully
fc_plugin extracted successfully
FC plugin loaded successfully
FCoE manager enabled successfully
FC enabled on all modules successfully
Warning: Ensure class-fcoe is included in qos policy-maps of all types
```

Enable FCoE on a specific port (not required on all models):

```text
switch(config)# interface ethernet x/y
switch(config-if)# fcoe mode on
```

set the priority flow mode on a specific port:

```text
switch(config-if)# priority-flow-control mode auto
```

FCoE also requires the DCBX (Data Center Bridging Exchange) protocol, which is used
to negotiate capabilities between the FCOE endpoints. DCBX is an extension of LLDP,
and LLDP is enabled globally and on all interfaces by default. If LLDP is disabled on any
particular interface, it can be re-enabled as:

```text
switch(config-if)# int Ethernet x/y
switch(config-if)# lldp transmit
switch(config-if)# lldp receive
```

## 3.5.2 Configure FCoE Zoning (Manual)

Level: L2

Create a VSAN. Give it a meaningful name

```text
switch(config-if)# vsan database
switch(config-vsan-db)# vsan 101
switch(config-vsan-db)# vsan 101 name HOST_X_SAN_Y
```

Create Virtual Fiber Channel Interfaces.

```text
switch(config)# interface vfc 1001
switch(config-if)# bind mac-address 00:01:0b:00:00:02
switch(config-if)# int vfc 1002
switch(config-if)# bind mac-address 00:01:0b:00:00:08
switch(config)# int vfc 1003
switch(config-if)# bind interface e 1/4
```

Add VFC interfaces to the VSAN

```text
switch(config-if)# vsan database
switch(config-vsan-db)# vsan 101 interface vfc 1001
switch(config-vsan-db)# vsan 101 interface vfc 1002
switch(config-vsan-db)# vsan 101 interface vfc 1003
```

## 4.1 Configure Local Configuration Backup Schedule (Manual)

Level: L1

```text
switch(config)# scheduler job name [local backup]
switch(config-job)#copy running-config startup-config
```

Set up timetable for this backup.

```text
switch(config)# scheduler schedule name [backups]
switch(config-schedule)# schedule name [backups]
switch(config-schedule)# time weekly [day 00:00]
```

## 4.2 Configure a Remote Backup Schedule (Manual)

Level: L1

Note that this first example job uses tftp for backups. The risk here is that the backup is
sent in clear-text, so can be intercepted and/or modified in transit.

```text
switch(config)# Scheduler job name [backup-cfg]
switch(config-job)copy running-config tftp://1.2.3.4/$(SWITCHNAME)-cfg.$(TIMESTAMP) vrf management
```

This example job uses SCP. The risk here is that the credentials need to be embedded
in the configuration, so can be recovered if the backup repository is compromised. As
this is true for all local passwords, the risk may be deemed low in some organizations.

```text
switch(config)# scheduler aaa-authentication username <username> password <some complex password>
switch(config)# Scheduler job name <backup-cfg>
switch(config-job)copy running-config scp://1.2.3.4/$(SWITCHNAME)-cfg.$(TIMESTAMP) vrf management
```

Whatever the protocol, set timetable for this backup

```text
switch(config)# scheduler schedule name [backups]
switch(config-schedule)# schedule name [backups]
switch(config-schedule)# job name <backup-cfg>
switch(config-schedule)# time weekly [day 00:00]
```

While this can certainly work, if the backup server IP should ever change, the effort to fix
this across multiple switches can be both error-prone and time-intensive. It is normally
recommended to backup configurations from the backup server to the NX-OS switch
over SSH or SCP, rather than from the switch to the host. As this config (host to switch)
resides on the remote host, it cannot be audited from the switch.

## 4.3 Configure Alerts on all Configuration Changes (Manual)

Level: L2

This is not a process that typically runs on the switch, there is no on-switch remediation.
