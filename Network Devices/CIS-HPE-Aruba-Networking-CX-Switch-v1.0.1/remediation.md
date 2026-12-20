# Remediation steps - CIS HPE Aruba Networking CX Switch Benchmark v1.0.1

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1.1 Create security user group (Manual)

Level: L1

Perform the following to determine if the security role is available:

```text
switch# show user-group | include <group>
```

## 1.1.2 Securing Password Entry (Manual)

Level: L1

The password masking function is accesses by
example - creating a new user:

```text
switch(config)# user switchAdmin group administrators password
Enter password: ********
Confirm password: ********
switch(config)#
```

example - changing a user password:

```text
switch(config)# user switchAdmin password
Enter password: ********
Confirm password: ********
switch(config)#
```

example - configuring a radius host shared secret:

```text
switch(config)# radius-server host 10.10.10.10 key
Enter the RADIUS server key: ********
Re-Enter the RADIUS server key: ********
switch(config)#
```

## 1.1.3 Hardening Password Rules (Automated)

Level: L1

Set a password complexity policy with a minimum of \<X\> characters long, includes at
least \<Y\> lowercase/uppercase/special/numeric character, and doesn't allow users to
reuse the past \<Z\> passwords:

```text
switch(config)# password complexity
switch(config-pwd-cplx)# minimum-length <X>
switch(config-pwd-cplx)# lowercase-count <Y>
switch(config-pwd-cplx)# uppercase-count <Y>
switch(config-pwd-cplx)# special-char-count <Y>
switch(config-pwd-cplx)# numeric-count <Y>
switch(config-pwd-cplx)# history-count <Z>
switch(config-pwd-cplx)# enable
```

Sample recommended password complexity configuration based on
https://www.cisecurity.org/insights/white-papers/cis-password-policy-guide

```text
switch(config)# password complexity
switch(config-pwd-cplx)# minimum-length 8
switch(config-pwd-cplx)# lowercase-count 1
switch(config-pwd-cplx)# uppercase-count 1
switch(config-pwd-cplx)# special-char-count 1
switch(config-pwd-cplx)# numeric-count 1
switch(config-pwd-cplx)# history-count 1
switch(config-pwd-cplx)# enable
```

## 1.1.4 Set an Export Password (Automated)

Level: L1

Set a custom export password using the following command:

```text
switch(config)# service export-password
Enter password: ********
Confirm password: ********
```

## 1.1.5 Enable Enhanced Secure Mode (Manual)

Level: Optional Security Recommendations

```text
switch(config)# boot system serviceos
One time boot to ServiceOS initiated.
Checking if the configuration needs to be saved...
This will reboot the system to ServiceOS and render
 the entire switch unavailable.
Access to ServiceOS is only available through the serial console.
Continue (y/n)? y
Default boot image set to serviceos.
The system is going down for reboot.
...
ServiceOS login: admin
SVOS>
SVOS> secure-mode enhanced
############################WARNING############################
This will set the switch into enhanced secure mode.  Before
enhanced secure mode is enabled, the switch must securely erase
all customer data and reset the switch to factory defaults.
This will initiate a reboot and render the switch unavailable
until the zeroization is complete.
############################WARNING############################
Continue (y/n)? y
reboot: Restarting system
...
6300 login: admin
Password:
Please configure the 'admin' user account password.
Enter new password: *****
Confirm new password: *****
switch#
switch# show secure-mode
Enhanced secure mode is set
switch#
```

## 1.1.6 Default admin account password (Manual)

Level: L1

If a customer fails to set a strong password for the built-in 'admin' user account, he/she
can set the password using the following command:

```text
switch(config)# user admin password
Enter password: ************
Confirm password: ************
switch(config)#
```

## 1.1.7 RBAC - Customer defined local user groups (Manual)

Level: L1

Create local user groups as needed:

```text
switch(config)# user-group group
switch(config-usr-grp-group)# 10 permit cli command "<command>"
switch(config-usr-grp-group)# 20 permit cli command "<command>"
switch(config-usr-grp-group)# exit
```

## 1.1.8 Session Management (Automated)

Level: L1

Setting Max sessions per user:

```text
switch# config
switch(config)# cli-session
switch(config-cli-session)# max-per-user <max-sessions>
switch(config-cli-session)# exit
switch(config)# exit
switch#
```

Setting session timeout:

```text
switch# config
switch(config)# cli-session
switch(config-cli-session)# timeout <timeout in minutes>
switch(config-cli-session)# exit
switch(config)# exit
switch#
```

Setting session tracking records retention:

```text
switch# config
switch(config)# cli-session
switch(config-cli-session)# tracking-range <tracking days>
switch(config-cli-session)# exit
switch(config)# exit
switch#
```

Recommended values -

```text
switch(config)# cli-session
switch(config-cli-session)# max-per-user 1
switch(config-cli-session)# timeout 15
switch(config-cli-session)# tracking-range 25
switch(config-cli-session)# exit
```

## 1.1.9 Verifying Telnet Server is Disabled (Automated)

Level: L1

to disable Telnet server:

```text
switch(config)# no telnet server vrf <vrf>
All active TELNET sessions on the VRF will be terminated.
Do you want to continue (y/n)? y
switch(config)#
```

## 1.1.10 Using Local RBAC to Limit User Access to Shell (Manual)

Level: Optional Security Recommendations

Create local user groups as needed:

```text
switch(config)# user-group group
switch(config-usr-grp-group)# 10 permit cli command "<command>"
switch(config-usr-grp-group)# 20 permit cli command "<command>"
switch(config-usr-grp-group)# exit
switch(config)#
```

Create user group rules to restrict access to underlying shell, and ability to modify the
user-group rules:

```text
switch(config)# user-group custom-admin
switch(config-usr-grp-admin2)# 10 deny cli command "start-shell"
switch(config-usr-grp-admin2)# 20 deny cli command "user .*"
switch(config-usr-grp-admin2)# 30 deny cli command "user-group .*"
switch(config-usr-grp-admin2)# 500 permit cli command ".*"
switch(config-usr-grp-admin2)# exit
switch(config)#
```

## 1.2.1 SSH Public Key Authentication (Automated)

Level: L2

```text
switch(config)# user <username>  authorized-key <user public-key>
Added SSH client's authorized-key with key-identifier 1.
switch(config)#
```

## 1.2.2 SSH Allow List (Automated)

Level: L1

```text
switch(config)# ssh server allow-list
switch(config-ssh-al)# ip 1.1.1.1
switch(config-ssh-al)# ip 2.2.2.0/24
switch(config-ssh-al)# ipv6 10::10
switch(config-ssh-al)# ipv6 20:20::/64
switch(config-ssh-al)# enable
Active SSH sessions will be terminated.
Do you want to continue (y/n)? y
switch(config-ssh-al# exit
switch(config)#
```

## 1.2.3 SSH Server Port Customization (Automated)

Level: Optional Security Recommendations

```text
switch# conf
switch(config)# ssh server port 44444
Active SSH sessions will be terminated.
Do you want to continue (y/n)? y
switch(config)#
```

## 1.2.4 Recommended Ciphers, MACs, and Algorithms (Manual)

Level: L1

```text
switch(config)# ssh ciphers aes128-ctr aes256-ctr aes128-cbc aes256-cbc
switch(config)# ssh macs hmac-sha2-256 hmac-sha2-512 hmac-sha1
switch(config)# ssh key-exchange-algorithms ecdh-sha2-nistp256 ecdh-sha2-nistp384 diffie-hellman-group14-sha1
switch(config)# ssh host-key-algorithms ecdsa-sha2-nistp256 ecdsa-sha2-nistp384 ecdsa-sha2-nistp521
switch(config)# ssh public-key-algorithms ecdsa-sha2-nistp256 ecdsa-sha2-nistp384 ecdsa-sha2-nistp521
switch(config)#
```

## 1.2.5 Two-factor authentication with the SSH server (Automated)

Level: Optional Security Recommendations

```text
switch(config)# ssh certificate-as-authorized-key
switch(config)# ssh two-factor-authentication authorization local
```

## 1.2.6 SSH Server Key (Manual)

Level: L1

To set ssh server key:

```text
switch(config)# ssh host-key <key-type> <curve/bits>
```

To set a nistp256 ecdsa server-key:

```text
switch(config)# ssh host-key ecdsa ecdsa-sha2-nistp256
ecdsa host-key will be overwritten.
Do you want to continue (y/n)? y
switch(config)#
```

to set an ed25519 server-key:

```text
switch(config)# ssh host-key ed25519
ed25519 host-key will be overwritten.
Do you want to continue (y/n)? y
switch(config)#
```

To set a 256-bit RSA server-key:

```text
switch(config)# ssh host-key rsa bits 2048
rsa host-key will be overwritten.
Do you want to continue (y/n)? y
switch(config)#
```

## 1.3.1 NTP Authentication (Automated)

Level: L1

```text
switch(config)# ntp authentication
switch(config)# ntp authentication-key 1 md5 <ntpauthkey>
switch(config)# ntp server 10.10.10.10 prefer
switch(config)# ntp vrf mgmt
```

## 1.3.2 Configuring Time Services (Automated)

Level: L1

Note: In order for the NTP process to associate with a server, the switch time must be
set to within 15 minutes of the NTP server time.
To set switch time:

```text
switch(config)# clock datetime YYYY-MM-DD HH:MM:SS
switch(config)# clock timezone <timezone>
switch(config)#
```

NTP Client:
Configure an NTP time source:

```text
switch(config)# ntp server <DNS-name or IP-address> <optional parameters>
switch(config)#
```

Note: Optional parameters:

```text
burst          NTP Association use burst mode
iburst         NTP Association use iburst mode
key-id  <4-17> NTP Key ID
maxpoll <4-17> NTP maximum poll time to use configuration
minpoll <4-17> NTP minimum poll time to use configuration
prefer         NTP Association preference configuration
version <3-4>  NTP Association version configuration
```

To allow NTP server being set via DHCP option 42:

```text
switch(config)# ntp dhcp-enable
switch(config)#
```

To specify a VRF for NTP to listen on:

```text
switch(config)# ntp vrf <vrf_name>
```

To enable NTP:

```text
switch(config)# ntp enable
```

Example config of NTP client:

```text
switch(config)# clock datetime 2025-06-30 14:22:00
switch(config)# clock timezone americas/los_angeles
switch(config)# ntp server 10.10.10.10 iburst minpoll 10 maxpoll 14 prefer
switch(config)# ntp server 20.20.20.20
switch(config)# ntp vrf mgmt
switch(config)# ntp enable
```

NTP Conductor:
Note:
• NTP clients and conductor must be enabled together. Configure NTP client first.
• NTP conductor MUST be enabled on a vrf other than the vrf of NTP client.
Configure an NTP Conductor:

```text
switch(config)# ntp conductor stratum <1-15> vrf <vrf_name>
switch(config)#
```

Example config of and NTP conductor:

```text
switch(config)# clock datetime 2025-06-30 14:22:00
switch(config)# clock timezone americas/los_angeles
switch(config)# ntp server 10.10.10.10 iburst minpoll 10 maxpoll 14 prefer
switch(config)# ntp vrf mgmt
switch(config)# ntp conductor  stratum 4 vrf default
switch(config)# ntp enable
```

## 1.4.1.1 Non Default Community Names, Access Rights & ACL (Automated)

Level: L1

The default access level for SNMP communities is read-only; if read-write support is
required, set the access level for the community to rw from the community context. IPv4
and/or IPv6 ACLs may be used to limit access to allowed management stations or
subnets; only one ACL (IPv4 or IPv6) may be applied to a community at a time. Apply
an IPv4 or IPv6 ACL from the SNMP config-community context -

```text
switch(config)# snmp-server community <community-name>
switch(config-community)# access-level <ro | rw>
switch(config-community)# access-list <IPv4 and/or IPv6 ACL>
```

## 1.4.2.1 SNMP V3 (Automated)

Level: L2

To create an SNMPv3 user using SHA for authentication and DES for privacy

```text
switch(config)# snmpv3 user <myUser> auth sha auth-pass plaintext <myAuthPswrd> priv
des priv-pass plaintext <myPrivPswrd
```

Disable support for SNMPv1 and SNMPv2c and only accept SNMPv3 messages using
the following command -

```text
switch(config)# snmp-server snmpv3-only
```

To enable SNMP on the required VRF -

```text
switch(config)# snmp-server vrf <vrf-name>
```

## 1.4.3 SNMP Traps (Automated)

Level: L2

Configure SNMPv2c trap
This command is used to configure the trap receivers to which the SNMP agent can
send trap notifications -

```text
snmp-server host <A.B.C.D | X:X::X:X>  trap version <v1 | v2c> [community WORD] [port <UDP port>] [vrf <VRF_NAME>]
```

Configure SNMPv3 trap
This command is used to configure the trap receivers to which the SNMP agent can
send SNMPv3 trap notifications.

```text
snmp-server host <A.B.C.D | X:X::X:X>  <trap | inform> version v3 user <WORD> [port <UDP port>] [vrf <VRF_NAME>]
```

To enable specific snmp trap -

```text
switch(config)# snmp-server trap
  aaa-server-reachability-status  Enable SNMP trap for AAA server reachability
                                  status
  configuration-changes           Enable configuration changes traps
  cpu-utilization                 Enable high CPU utilization traps
  link-status                     Enable link status traps for all physical
                                  interfaces
  mac-notify                      Enable MAC table change notification traps
  memory-utilization              Enable high memory utilization traps
  module                          Enable module event traps
  port-security                   Enable port-security violation traps.
                                  (Default: enable)
  rmon-events                     Enable RMON event traps
  snmp                            Enable snmp traps
```

## 1.5.1.1 Radius Server Configuration (Automated)

Level: L2

To Configure RADIUS Server -

```text
switch(config)# radius-server host {<FQDN> | <IPV4> | <IPV6>} [key [plaintext <PASSKEY> | ciphertext <PASSKEY>]] [vrf <VRF-NAME>]
```

To Associate RADIUS Server to the group -

```text
switch(config)# aaa group server radius <group-name>
switch(config-sg) # server <FQDN | IPv4 | IPv6> vrf <vrf>
switch(config-sg) # exit
```

## 1.5.1.2 TACACS Server Configuration (Automated)

Level: L2

To Configure TACACS+ Server -

```text
switch(config)# tacacs-server host {<FQDN> | <IPV4> | <IPV6>} [key [plaintext <PASSKEY> | ciphertext <PASSKEY>]] [vrf <VRF-NAME>]
```

To Associate TACACS+ Server to the group -

```text
switch(config)# aaa group server tacacs <group-name>
switch(config-sg) # server <FQDN | IPv4 | IPv6> vrf <vrf>
switch(config-sg) # exit
```

## 1.5.1.3 RadSec Server Configuration (Manual)

Level: Optional Security Recommendations

Prerequisite for TLS - The RadSec connection between the switch and RadSec server
requires TLS with mutual authentication. The switch and RadSec servers exchange
digital certificates as a part of TLS mutual authentication. Also, RadSec mandates
validating server certificates SAN/CN while establishing connections.
To associate the Leaf Certificate for RadSec -

```text
switch(config)# crypto pki application radsec-client certificate <certificate-name>
```

To Configure RadSec Server -

```text
switch(config)# radius-server host {<FQDN> | <IPV4> | <IPV6>} tls [vrf <VRF-
NAME>]
```

To Associate RadSec Server to the group -

```text
switch(config)# aaa group server radius <group-name>
switch(config-sg) # server <FQDN | IPv4 | IPv6> tls vrf <vrf>
switch(config-sg) # exit
```

## 1.5.2.1 Default & Fallback Local Authentication (Manual)

Level: L2

To configure a local administrator-level user named localadmin with interactive
password entry:

```text
switch(config)# user localadmin group administrators password
Enter password: **********
Confirm password: **********
```

## 1.5.2.2 Limit Login Attempts (Automated)

Level: L2

For the console interface (channel) only, enables console login attempt limiting. If the
number of failed console login attempts equals the configured threshold, the user is
locked out for the configured duration -

```text
switch(config)# aaa authentication console-login-attempts <ATTEMPTS> console-lockout-time <LOCKOUT-TIME>
```

For SSH/Telnet/https-server -

```text
switch(config)# aaa authentication limit-login-attempts <ATTEMPTS> lockout-time <LOCKOUT-TIME>
```

Sample recommendation -
Enabling login attempt failure limiting with a 60 second lockout being triggered upon the
third consecutive login attempt failure -

```text
switch(config)# aaa authentication console-login-attempts 3 console-lockout-time 60
switch(config)# aaa authentication limit-login-attempts 3 lockout-time 60
```

## 1.5.2.3 Remote Authentication - RADIUS/RadSec/TACACS+ (Automated)

Level: L2

Enable remote authentication for desired management interface. Default – Includes all
the management interfaces -

```text
switch(config)# aaa authentication login <console/default/ssh/telnet/https-
server> <RADIUS/TACACS+ group-list>
```

## 1.5.3.1 Local Authorization (Automated)

Level: L1

To enable local as primary authorization method -

```text
switch(config)# aaa authorization commands {default | console | ssh | telnet} local
```

## 1.5.3.2 Remote Authorization (Automated)

Level: L2

To enable remote authorization by assigning the TACACS+ group list as primary
method and local as recommended fallback method -

```text
aaa authorization commands {default | console | ssh | telnet} group <tacacs-
server-group-list> local
```

## 1.5.4.1 Local Accounting (Automated)

Level: L1

```text
switch(config)# aaa accounting commands {exec|command|system} local
```

## 1.5.4.2 Remote Accounting (Automated)

Level: L2

To enable the remote accounting configuration:

```text
Switch(config)# aaa accounting all-mgmt <console|default|https-server|ssh|telnet> start-stop <group>
```

## 1.5.5 Per User Management Interface Enablement (Manual)

Level: L2

Local per-user management interface enablement is performed with CLI command .
Example of disabling the SSH management interface for local user admin1 -

```text
switch(config)# no user admin1 management-interface ssh
```

For remote TACACS+ and RADIUS/RadSec servers, per-user management interface
enablement is performed by configuring the AOS-CX VSA Aruba-User-Mgmt-Interface
(ID = 69 , type = string). On the TACACS+ or RADIUS/RadSec server, the AOS-CX
VSA Aruba-User-Mgmt-Interface must be set to a comma-separated list of management
interface names for which login is permitted by the associated user. Management
interfaces omitted from the list are disabled for the associated user. A maximum of four
management interface names are allowed, with each management interface name
given once. Permitted management interface names (always lowercase) are as follows:
1. ssh
2. telnet
3. https-server
4. console
The VSA has a maximum length of 32 characters. The VSA is ignored by the
switch if longer than 32 characters. When a user login fails because of an
attempt to use a management interface that is not allowed, an event log is
available indicating the enabled management interfaces as received in the
TACACS+ or RADIUS/RadSec VSA.
Example Remote server VSA value that enables the two named management interfaces
(ssh, telnet) while disabling the two unnamed management interfaces (https-server,
console):

```text
Aruba-User-Mgmt-Interface = "ssh,telnet"
```

Example Remote server VSA value that enables all four management interfaces:

```text
Aruba-User-Mgmt-Interface = "ssh,telnet,https-server,console"
```

## 1.5.6 Login Privilege Elevation for Administrators (Automated)

Level: L2

To enable login privilege-elevation for group administrators -

```text
Switch(config)# aaa authentication login privilege-elevation group administrators
```

## 1.6.1 TLS Check Key Usage (Manual)

Level: L2

```text
switch# conf
switch(config)# tls check-key-usage
```

## 1.6.2 TLS Minimum Version (Automated)

Level: L2

## 1.7.1 Firmware Validation (Manual)

Level: L1

Firmware without a valid signature will not boot. A new firmware image with a valid
signature should be copied onto the device.

## 1.8.1.1 SFTP and SCP (Manual)

Level: L1

Select secure copy protocols when copying files to or from the switch. To copy a file to
the device:

```text
switch# copy scp://root@10.0.1.1/config  running-config
```

or

```text
switch# copy sftp://root@10.0.1.1/config running-config
```

To copy a file from the device:

```text
switch# copy running-config scp://root@10.0.1.1/config cli
```

or

```text
switch# copy running-config sftp://root@10.0.1.1/config cli vrf mgmt
```

## 1.9.1 https-server default enablement (Automated)

Level: L1

Customers that do not wish to have the https-server enabled can disable it using the
following:

```text
switch(config)# no https-server vrf <VRF-NAME>
```

## 1.9.2 https-server idle session management (Automated)

Level: L1

The session-timeout option can be used to set the idle session timeout:

```text
switch(config)# https-server session-timeout <minutes>
```

## 1.9.3 Two-factor authentication with the https-server server (Automated)

Level: Optional Security Recommendations

```text
switch(config)# https-server authentication certificate authorization radius username common_name
```

## 1.9.4 Assign a custom certificate to the https-server (Manual)

Level: Optional Security Recommendations

The 'crypto pki application' command can be used to assign a certificate to the https-
server:

```text
switch(config)# crypto pki application https-server certificate <CERT-NAME>
```

## 1.10.1 ServiceOS Password (Automated)

Level: L1

Enable ServiceOS password authentication:

```text
switch(config)# system serviceos password-prompt
```

## 1.11.1 Assign a custom certificate to syslog-client (Manual)

Level: Optional Security Recommendations

The 'crypto pki application' command can be used to assign a certificate to the syslog-
client:

```text
switch(config)# crypto pki application syslog-client certificate <CERT-NAME>
```

## 1.11.2 Configure syslog-client to log using TLS (Automated)

Level: Optional Security Recommendations

Configure the switch to send logs to a syslog-server using tls on the mgmt VRF and
include auditable events.

```text
logging <SYSLOG-SERVER> tls <PORT> auth-mode subject-name vrf mgmt include-auditable-events
```

## 1.12 Login Banner (Automated)

Level: L1

To configure Message of the Day (Pre-Login) Banner -

```text
switch(config)# banner motd <delimiter>
switch(config)# <Banner Text> <delimiter>
```

To configure Post-Login Banner -

```text
switch(config)# banner exec <delimiter>
switch(config)# <Banner Text> <delimiter>
```

Sample Configuration of pre-login banner (motd) -

```text
switch(config)# banner motd ^
Enter a new banner. Terminate the banner with the delimiter you have chosen.
switch(config-banner-motd)# This system is for authorized use only. Unauthorized or improper
switch(config-banner-motd)# use of this system may result in civil or criminal penalties. By
switch(config-banner-motd)# continuing to use this system you acknowledge your consent to
switch(config-banner-motd)# these conditions of use.
switch(config-banner-motd)# ^
```

Sample Configuration of post-login banner -

```text
switch(config)# banner exec ^
switch(config-banner-exec)# This banner is displayed after login
switch(config-banner-exec)# ^
```

## 1.13 Schedule Configuration Backup Job (Automated)

Level: L1

Create a job to backup the configuration to a remote server

```text
switch(config)# job backup_config
switch(config-job-config_backup)# 1 cli copy running-config tftp://192.168.0.100/switch.cfg cli vrf mgmt
```

Schedule the job to run periodically:

```text
switch(config)# schedule backup_config
switch(config-scheduler-backup_config)# 1 job backup_config
switch(config-scheduler-backup_config)# trigger every days 1 start 12:04 2024-03-18
switch(config-scheduler-backup_config)# enable
switch(config-scheduler-backup_config)# exit
```

## 1.14 Create Hostname (Automated)

Level: L1

```text
switch(config)# hostname _[name]_
```

2 Interface
Interface level security in HPE ANW CX switches ensures secure access and protects
against threats by safeguarding both physical and virtual interfaces. This section will
cover features that handles security in the interface level
2.1 Physical Security

## 2.1.1 Disable USB and Bluetooth on Device (Automated)

Level: L2

```text
switch(config)# no usb
switch(config)# bluetooth disable
```

## 2.1.2 Front Panel Security (Manual)

Level: L1

n/a

## 2.1.3 Disable Unused Physical Interfaces (Manual)

Level: L1

Disable unused physical interfaces

```text
switch# conf
switch(config)# interface 1/1/1
switch(config-if)# shutdown
switch(config-if)#
```

## 2.2 Traffic Control - Rate limiting (Manual)

Level: Optional Security Recommendations

To configure rate-limit in interfaces -

```text
switch(config)# interface <ID>
switch(config)# rate-limit {broadcast|multicast|unknown-unicast|icmp {ip-all|ip|ipv6}} <RATE> {kbps|percent|pps}
```

Sample configurations -
Limiting broadcast traffic to 2000pps on interface 1/1/3:

```text
switch(config)# interface 1/1/3
switch(config-if)# rate-limit broadcast 500 kbps
```

Limiting all ICMP IPv4 traffic to 10000kbps on interface 1/1/3:

```text
switch(config)# interface 1/1/3
switch(config-if)# rate-limit icmp ip 10000 kbps
```

## 2.3 Proxy ARP (Manual)

Level: Optional Security Recommendations

Proxy ARP is disabled on all interfaces by default. Proxy ARP appears in the
configuration only if it is enabled (which is usually undesirable). Disable this on an
interface if it is enabled using below Configuration -

```text
switch(config)# interface <ID>
switch(config)# no ip proxy-arp
switch(config)# no ip local-proxy-arp
switch(config)# no ipv6 local-proxy-nd
```

## 2.4 IP Directed Broadcast (Manual)

Level: Optional Security Recommendations

IP Directed broadcast is disabled by default on all interface , to disable it incase if its
enabled by mistake -

```text
switch(config)# interface <ID>
switch(config)# no ip directed-broadcast
```

## 3.1.1.1 OSPF Passive Interfaces (Manual)

Level: Optional Security Recommendations

Configure all OSPF enabled interfaces to be passive in OSPF router context
OSPF -

```text
switch(config)# router ospf <OSPF Process ID>
switch(config-ospf-<Process ID>)# passive-interface default
```

OSPFv3 -

```text
switch(config)# router ospfv3 <OSPF Process ID>
switch(config-ospfv3-<Process ID>)# passive-interface default
```

The passive interface is then removed from each interface where OSPF neighbor
relationships are allowed. Since this is an interface-level configuration change, it can be
done from the interface context:
To disable passive interface from selective interfaces -
OSPF -

```text
switch(config)# interface <interface ID>
switch(config-if)# no ip ospf passive
```

OSPFv3 -

```text
switch(config)# interface <interface ID>
switch(config-if)# no ipv6 ospfv3 passive
```

## 3.1.1.2 OSPF Neighbor Authentication (Manual)

Level: Optional Security Recommendations

AOS-CX keychain feature can be used to specify a system-level cryptographic
authentication key which can be used by multiple OSPF interfaces -
To configure the keychain with HMAC-SHA-512 cryptographic algorithm and keystring
(Keystring can be entered as plaintext or as a hashed ciphertext string)-

```text
switch(config)# keychain <keychain-name>
switch(config-keychain)# key <ID>
switch(config-keychain-key)# cryptographic-algorithm hmac-sha-512
switch(config-keychain-key)# key-string plaintext <plaintext-key-string>
```

To associate the keychain in the OSPF enabled interface -

```text
switch(config-keychain-key)# interface <interface-ID>
switch(config-if)# ip ospf authentication keychain
switch(config-if)# ip ospf keychain <keychain-name>
```

## 3.1.1.3 OSPFv3 Area Authentication and Encryption with IPsec (Manual)

Level: Optional Security Recommendations

IPsec authentication and encryption are configured from the OSPFv3 router process
context. Both authentication and encryption require a specified Security Policy Index
(SPI), which is an integer value between 256 and 4,294,967,295; this value is used on
each OSPFv3 router in the secured area to match a configured IPsec authentication
and/or encryption policy. Each OSPFv3 IPsec policy on a switch must use a different
SPI value, and the SPI value (as well as authentication, or encryption keys, or both)
must match across all OSPFv3 neighbor interfaces using that policy within the secured
area. To configure AH authentication for OSPFv3 area 1, specify the SPI, authentication
method (md5 or sha1), key type (plaintext, hex-string, or ciphertext) and the key string
itself. If a key type and string are not specified, the user is prompted to enter a plaintext
key interactively:

```text
switch(config)router ospfv3 <process-ID>
switch(config-ospfv3-<process>)# area 1 authentication ipsec spi 1024 sha1 Enter the IPsec authentication key: *******
Re-Enter the IPsec authentication key: ********
```

To configure ESP encryption for area 1, specify the SPI, authentication method,
authentication key type and string, encryption type (3des, aes, des, or null), key type,
and encryption key string. If the encryption type and key string are not specified, you are
prompted to enter a plaintext key interactively. If the authentication key type and string
are not specified, you are prompted to enter both a plaintext authentication key as well
as the desired encryption type and plaintext key.

```text
switch(config)router ospfv3 <process-ID>
switch(config-ospfv3-<process>)# area 1 encryption ipsec spi 1024 sha1
Enter the IPsec authentication key: *******
Re-Enter the IPsec authentication key: *******
Enter the IPsec encryption type (3des/aes/des/null)? aes
Enter the IPsec encryption key: ****************
Re-Enter the IPsec encryption key: ****************
```

Depending on the selected encryption type, a plaintext or hexadecimal encryption key
must be set to a specific length as mentioned below:
• 3DES:
o Hexadecimal: 48 digits
o Plaintext: 24 characters
• DES:
o Hexadecimal: 16 digits
o Plaintext: 8 characters
• AES:
o Hexadecimal: 32, 48, or 64 digits
o Plaintext: 16, 24, or 32 characters
For AES encryption, the specified key lengths correspond to AES128, AES192, or
AES256, respectively; the type of the key that will be used is automatically determined
by the length of the entered encryption key. AOS-CX recommends using AES over DES
or 3DES as it is stronger.

## 3.1.2.1 Control Plane ACL for BGP Peering Sessions (Manual)

Level: Optional Security Recommendations

Devices running BGP listen for connections on TCP port 179. When establishing a BGP
peer session, one device actively establishes a relationship with the other peer by
sending the first TCP SYN packet. This device is at the outgoing side of the connection.
The other peer, hearing the TCP SYN, responds with a SYN or ACK at the incoming
connection. As each peer can assume either role, ACL entries need to be configured for
BGP in both directions. Sample Control Plane ACL example is shown below, the these
entries permit traffic from 10.20.0.10 so that it can establish a BGP peering session with
the device. Either side could play the outgoing or incoming role in the BGP connection,
so the ACL requires two entries per peer After allowing traffic from all configured peers,
block all other devices from establishing a BGP peering session by denying all other
traffic to or from TCP port 179.

```text
switch(config)# access-list ip <CONTROLPLANE-ACL-NAME>
switch(config-acl-ip)# 800 comment LOCKDOWN BGP SESSIONS
switch(config-acl-ip)# 805 permit tcp <10.20.0.10> gt 1023 any eq 179
switch(config-acl-ip)# 810 permit tcp <10.20.0.10> eq 179 any gt 1023
switch(config-acl-ip)# 815 deny tcp any gt 1023 any eq 179
switch(config-acl-ip)# 820 deny tcp any eq 179 any gt 1023
switch(config-acl-ip)# 990 comment ALLOW ANYTHING ELSE
switch(config-acl-ip)# 1000 permit any any any
switch(config-acl-ip)# exit
switch(config) apply access-list {ip|ipv6} <CONTROLPLANE-ACL-NAME> control-plane vrf <VRF-NAME>
```

## 3.1.2.2 Authenticate BGP Peers Using MD5 (Manual)

Level: Optional Security Recommendations

The TCP sessions between the two peers can be secured by adding MD5 protection to
the TCP session header. The MD5 digest acts like a password between peers. This
configuration is done within the BGP configuration context, and both peers need to
configure the same password either plaintext or ciphertext.

```text
switch(config)# router bgp <ASN>
switch(config-bgp)# neighbor {<IP-ADDR>|<PEER-GROUP-NAME>} password [{ciphertext | plaintext} <PASSWORD>]
```

## 3.1.2.3 BGP TTL Security (Manual)

Level: Optional Security Recommendations

Configuration to enable BGP neighbor ttl-security-hops -

```text
switch(config)# router bgp <ASN>
switch(config-bgp)# neighbor {<IP-ADDR>|<PEER-GROUP-NAME>} ttl-security-hops <hop-count>
```

## 3.2.1.1 DHCPv4 & DHCPv6 Snooping Enablement (Manual)

Level: Optional Security Recommendations

The following is a DHCPv4-snooping sample configuration -

```text
switch(config)# dhcpv4-snooping
switch(config)# vlan <vlan-id>
switch(config-vlan-id)# dhcpv4-snooping
switch(config-vlan-id)# exit
switch(config)#
switch(config)# interface <trusted interface id>
switch(config-if)# dhcpv4-snooping trust
switch(config-if)# exit
switch(config)# dhcpv4-snooping authorized-server <ipv4-server-address> vrf <vrf-name>
```

The following is a DHCPv6-snooping sample configuration:

```text
switch(config)# dhcpv6-snooping
switch(config)# vlan <vlan-id>
switch(config-vlan-id)# dhcpv6-snooping
switch(config-vlan-id)# exit
switch(config)#
switch(config)# interface <trusted interface id>
switch(config-if)# dhcpv6-snooping trust
switch(config-if)# exit
switch(config)# dhcpv6-snooping authorized-server <ipv6-server-address> vrf <vrf-name>
```

## 3.2.1.2 DHCPv6 Guard (Manual)

Level: Optional Security Recommendations

The following are sample configurations of DHCPv6 guard -

```text
switch(config)# dhcpv6-snooping guard-policy <policy-name>
switch(config-dhcpv6-guard-policy)# match server access-list <acl-name>
switch(config-dhcpv6-guard-policy)# preference min <6>
switch(config-dhcpv6-guard-policy)# preference max <250>
switch(config-dhcpv6-guard-policy)# match client prefix-list <prefix-list>
switch(config-dhcpv6-guard-policy)# exit
switch(config)# vlan <vlan-id>
switch(config-vlan-id)# dhcpv6-snooping guard-policy <policy-name>
```

## 3.3.1.1 PIM Accept-Register (Manual)

Level: Optional Security Recommendations

Sample PIM Accept-Register configuration -

```text
switch(config)# access-list ip <pim_reg_acl>
switch(config-acl-ip)# 10 permit any <20.1.1.1> <225.1.1.2>
switch(config-acl-ip)# 20 deny any <30.1.1.1> <225.1.1.3>
switch(config-acl-ip)# exit
switch(config)# router pim
switch(config-pim)# accept-register access-list <pim_reg_acl>
switch(config-pim)# exit
switch(config)# access-list ipv6 <pim_regv6_acl>
switch(config-acl-ipv6)# 10 permit any <20.::1> <ff1e::1>
switch(config-acl-ipv6)# 20 deny any <30::1> <ff1e::3>
witch(config-acl-ipv6)# exit
switch(config)# router pim6
switch(config-pim6)# accept-register access-list <pim_regv6_acl>
switch(config-pim6)# exit
```

## 3.3.1.2 PIM Accept-RP (Manual)

Level: Optional Security Recommendations

Configuration to enable PIM Accept RP ACL -

```text
switch(config)# access-list ip <pim_rp_grp_acl>
switch(config-acl-ip)# 10 permit any any <225.1.1.2/255.255.255.0>
switch(config-acl-ip)# 20 permit any any <239.1.1.2/255.255.255.0> switch(config)-acl-ip# exit
switch(config)# router pim
switch(config-pim)# accept-rp <30.1.1.1> access-list <pim_rp_grp_acl>
switch(config-pim)# exit
switch(config)# access-list ip <pim_rpv6_grp_acl>
switch(config-acl-ipv6)# 10 permit any any <ff2e::2/64>
switch(config-acl-ipv6)# 20 permit any any <ff1e::1/64>
switch(config-acl-ipv6)# exit
switch(config)# router pim6
switch(config-pim6)# accept-rp <30::1> access-list <pim_rpv6_grp_acl>
switch(config-pim6)# exit
```

## 3.3.1.3 PIM SSM (Manual)

Level: Optional Security Recommendations

Configuration to enable PIM-SSM Range ACL -

```text
switch(config)# access-list ip <pim_ssm_grp_range_acl>
switch(config-acl-ip)# 10 permit any any <225.1.1.2/255.255.255.0>
switch(config-acl-ip)# 20 permit any any <239.1.1.2/255.255.255.0>
switch(config-acl-ip)# exit
switch(config)# router pim
switch(config-pim)# pim-ssm range-access-list <pim_ssm_grp_range_acl>
switch(config-pim)# exit
switch(config)# access-list ipv6 <pim_ssm_v6grp_range_acl>
switch(config-acl-ipv6)# 10 permit any any <ff2e::2/64>
switch(config-acl-ipv6)# 20 permit any any <ff1e::1/64>
switch(config-acl-ipv6)# exit
switch(config)# router pim6
switch(config-pim6)# pim-ssm range-access-list <pim_ssm_v6grp_range_acl>
switch(config-pim6)# exit
```

## 3.3.2 SSDP (Manual)

Level: Optional Security Recommendations

The following example shows a typical static multicast route: [Incoming interface,
Source, Group] \> [Set of downstream interfaces] -

```text
ip multicast-static-route <incoming-interface-name> {<source-address | any>} <group-address> [<outgoing-interface-name>] vrf <vrf-name>
```

If the SSDP service is not enabled in the network, best practices is to disable SSDP
either through VLAN ACLs or through a policy, as shown in the following examples:
ACL -

```text
switch(config)# access-list ip <drop_ssdp_acl>
switch(config-acl-ip)#10 deny udp any 239.255.255.250 eq 1900
switch(config)# vlan <id>
switch(config-vlan-id)# apply access-list ip <drop_ssdp_acl> in
switch(config)# interface <interface-id>
switch(config-if)# no shutdown
switch(config-if)# no routing
switch(config-if)# vlan access <id>
switch(config)# interface vlan <id>
switch(config-if-vlan)# ip address <ip-address>
switch(config-if-vlan)# ip igmp enable
switch(config-if-vlan)# ip pim-sparse enable
switch(config)# router pim
switch(config-pim)# enable
```

Policy -

```text
switch(config)# class ip <drop_class>
switch(config-class-ip)# 10 match any any 239.255.255.250
switch(config)# policy <drop_ssdp_policy>
switch(config-policy)# 10 class ip <drop_class> action drop
switch(config)# vlan <id>
switch(config-vlan-id)# apply policy <drop_ssdp_policy> in
switch(config)# interface <interface-id>
switch(config-if)# no shutdown
switch(config-if)# no routing
switch(config-if)# vlan access <id>
switch(config)# interface vlan <id>
switch(config-if-vlan)# ip address <ip-address>
switch(config-if-vlan)# ip igmp enable
switch(config-if-vlan)# ip pim-sparse enable
switch(config)# router pim
switch(config-pim)# enable
```

## 3.3.3 IGMP Snooping ACL (Manual)

Level: Optional Security Recommendations

To apply ACL to IGMP Snooping -

```text
switch(config)# ip igmp snooping apply access list <ACL-NAME>
```

## 3.3.4 MLD Snooping ACL (Manual)

Level: Optional Security Recommendations

To configure the MLD snooping ACL -

```text
switch(config)# ipv6 mld snooping apply access list <ACL-NAME>
```

## 3.3.5 MSDP Authentication & SA Filtering (Manual)

Level: Optional Security Recommendations

Configuration to enable Authentication -

```text
switch(config)# router msdp
switch(config-msdp)# ip msdp peer <ip-address>
switch(config-msdp-peer)# password plaintext <password>
```

User can prevent the incoming and outgoing SA messages on MSDP router by creating
incoming and outgoing filter lists using an ACL.
Configuration to associate ACL -

```text
switch(config-msdp-peer)# sa-filter in access-list <acl-name>
switch(config-msdp-peer)# sa-filter out access-list <acl-name>
```

## 3.3.6 MSDP SA Cache limit (Manual)

Level: Optional Security Recommendations

Configuration to enable MSDP SA cached limit -

```text
switch(config)#router msdp
switch(config-msdp)#ip msdp peer <peer-address>
switch(config-msdp)#sa-limit <value>
```

## 3.3.7 Multicast Boundary ACL (Manual)

Level: Optional Security Recommendations

The boundary ACL example shown below creates a boundary where group address in
239.0.0.0/8 is denied and all other group addresses in 224.0.0.0/4 are permitted. Since
the source address is any, it matches (*,G) traffic. The boundary will be applied in both
in and outbound directions.

```text
access-list ip bound
    10 deny any any 239.0.0.0/255.0.0.0
    20 permit any any 224.0.0.0/240.0.0.0
interface lag 1
    ip address 40.1.1.1/24
    ip pim-sparse enable
    ip multicast boundary access-list bound
```

## 3.3.8 Multicast BSR Boundary (Manual)

Level: Optional Security Recommendations

Configuration to enable Multicast BSR Boundary -

```text
switch(config)# interface <ID>
switch(config-int)# ip pim-sparse bsr-boundary
```

## 3.4 IP Source Lockdown (Manual)

Level: Optional Security Recommendations

To enable IP source lockdown resource extended on the device (supports dynamically
sharing hardware resources of IP source lockdown with other features) -

```text
switch(config)# ip source-lockdown resource-extended
```

To enable IPv4/IPv6 source lockdown for all VLANs on the selected interface (port) -

```text
switch(config)# interface <interface-id>
switch(config-if)# ipv4 source-lockdown
switch(config-if)# ipv6 source-lockdown
```

To add static IPv4/IPv6 client source binding information to the switch IPv4/IPv6 binding
database -

```text
Ipv4 source-binding <VLAN-ID> <IPV4-ADDR> <MAC-ADDR> <IFNAME>
ipv6 source-binding <VLAN-ID> <IPV6-ADDR> <MAC-ADDR> <IFNAME>
```

## 3.5 Dynamic ARP Inspection (Manual)

Level: Optional Security Recommendations

Following command enables Dynamic ARP inspection on the current VLAN, which
means that ARP packets received from untrusted interfaces are discarded if they have
an Invalid IP-to-MAC address binding -

```text
switch(config)# vlan <vlan-id>
switch(config-vlan)# arp inspection
```

Configures the interface as a trusted. All interfaces are untrusted by default -

```text
switch(config)# interface <interface-id>
switch(config-if)# arp inspection trust
```

Dynamic ARP Inspection is enforced using DHCP Snooping binding and Static IP
Binding. Refer to the DHCP Snooping section for the DHCP snooping configuration. To
enable the Static IP Binding use the below configuration -

```text
switch(config)# vlan <vlan-id>
switch(config-vlan)# arp ipv4 <IPV4_ADDR> mac <MAC_ADDR>
```

## 3.6 ND Snooping (Manual)

Level: Optional Security Recommendations

The following are sample VLAN configurations of globally enabled ND snooping -

```text
switch(config)# nd-snooping
switch(config)# vlan <vlan-id>
switch(config-vlan-id)# nd-snooping
switch(config-vlan-id)# exit
switch(config)#
```

## 3.7 RA Guard (Manual)

Level: Optional Security Recommendations

This command enables Routing Advertisement (RA) guard on the selected VLAN.
When enabled, ingress Routing Advertisement (RA) packets on the selected VLAN are
blocked on untrusted ports. The packets are forwarded when received on trusted ports -

```text
switch(config)# nd-snooping enable
switch(config)# vlan <id>
switch(config-vlan-id)# nd-snooping ra-guard
switch(config-vlan-id)# exit
switch(config)#
```

Following commands enables RA guard policy, hence RA packets received on trusted
ports are validated against a set of parameters configured on the policy and assigned to
a port or VLAN -

```text
switch(config)# ipv6 nd-snooping ra-guard policy <POLICY-NAME>
switch(config-raguard-policy)# hop-limit <enable | minimum | maximum>
switch(config-raguard-policy)# match <access-list | prefix-list>
switch(config-raguard-policy)# managed-config-flag <on | off>
switch(config-raguard-policy)# other-config-flag <on | off>
switch(config-raguard-policy)# router-preference <high | medium | low>
switch(config-raguard-policy)# exit
switch(config)# vlan <id>
switch(config-vlan-id)# nd-snooping ra-guard attach-policy POLICY_NAME
```

## 3.8 IPv6 Destination Guard (Manual)

Level: Optional Security Recommendations

Configuring IPV6 Destination Guard on a VLAN -

```text
switch(config)# vlan <id>
switch(config-vlan-<id>)# ipv6 destination-guard
```

## 4.1.1 Control Plane Policing (Manual)

Level: L2

Syntax:

```text
switch# config
switch(config)# copp-policy test_1
switch(config-copp)# class <class> ?
  drop             Drop packets matching this class
  factory-default  Set this class to factory default configuration
  priority         Specify the priority for this class
switch(config-copp)# class <class> drop ?
switch(config-copp)# class <class> factory-default ?
switch(config-copp)# class <class> priority ?
  <0-6>  The priority for this class
switch(config-copp)# class <class> priority <0-6> ?
  rate  Specify the rate for this class
switch(config-copp)# class <class> priority <priority> rate ?
  <25-99999>  The rate for this class in units of packets per second
switch(config-copp)# class <class> priority <priority> rate <rate> ?
  burst  Specify the burst for this class
  <cr>
switch(config-copp)# class <class> priority <priority> rate <rate> burst ?
  <1-9999>  The burst for this class in units of packets
switch(config-copp)# class <class> priority <0-6> rate <25-99999> burst <1-
9999> ?
<cr>
switch(config-copp)# exit
switch(config)#
```

Example:

```text
6300# config
6300(config-copp)# copp-policy test_1
6300(config-copp)# class acl-logging priority 1 rate 50 burst 100
6300(config-copp)# default-class priority 2 rate 4225 burst 528
6300(config-copp)# exit
6300(config)# exit
6300#
```

## 4.2.1 Spaning Tree BPDU Protect (Manual)

Level: L1

```text
switch(config)# interface 1/1/20
switch(config-if)# no shutdown
switch(config-if)# no routing
switch(config-if)# vlan access 10
switch(config-if)# spanning-tree bpdu-guard
switch(config-if)# exit
```

## 4.2.2 Spanning Tree Root Protect (Manual)

Level: L1

```text
switch(config)# interface 1/1/21
switch(config-if)# no shutdown
switch(config-if)# no routing
switch(config-if)# vlan trunk allow all
switch(config-if)# vlan trunk native 1
switch(config-if)# spanning-tree root-guard
switch(config-if)# exit
```

## 4.3.1 Control Plane ACL Management (Manual)

Level: L2

```text
switch# conf
switch(config)# access-list ip <acl-name>
switch(config-acl-ip)# permit ip <ip address or network> any
switch(config-acl-ip)# deny ip any any log
switch(config)# apply access-list ip <acl-name> control-plane vrf mgmt
```
