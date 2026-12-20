# Remediation steps - CIS Cisco IOS XR 7.x Benchmark v1.0.1

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1.1.1 TACACS+ (Automated)

Level: L2

For complete instructions how to configure AAA please refer to the configuration guide.
Below you can find some minimum config snippets to implement a radius or tacacs+
server group.

```text
IOSXR(config)#tacacs-server host {tacacs_ip_address} port 49
IOSXR(config-tacacs-host)#key {tacacs_key}
IOSXR(config)#aaa group server tacacs+ {tacacs_group_name}
IOSXR(config-sg-tacacs)#server {tacacs_ip_address}
```

## 1.1.1.2 RADIUS (Automated)

Level: L2

For complete instructions how to configure AAA please refer to the configuration guide.
Below you can find some minimum config snippets to implement a radius or tacacs+
server group.

```text
radius-server host {radius_ip_address}
 key {radius_key}
aaa group server radius {radius_group_name}
 server radius_ip_address}
```

## 1.1.2.1 console authentication (Automated)

Level: L1

Configure an authentication list that references the AAA group that was created in the
prerequisites. AAA lists are prioritized list of databases. If the system is unable to use a
database, it automatically rolls over to the next database on the list. If the
authentication, authorization, or accounting request is rejected by any database, the
rollover does not occur and the request is rejected.
It is common to include "local" as the last entry in the list, to allow access to manage the
device even if all servers from the AAA group are unavailable. Note that it also means
that if an attacker can DoS the AAA Servers, they can start to try authenticate locally as
well. Hence, always ensure to use strong passwords for local users.

```text
IOSXR(config)#aaa authentication login default group {tacacs_group|radius_group} local
```

Above configuration authenticates first against a central aaa group and uses local user
accounts as fallback.
Ensure the above list is referenced under the line templates:

```text
IOSXR(config)#line console login authentication default
```

Ensure the vty pool references the above line template:

```text
IOSXR(config)#vty-pool default 0 4 line-template default
```

## 1.1.2.2 vty line authentication (Automated)

Level: L1

Configure an authentication list that references the AAA group that was created in the
prerequisites. AAA lists are prioritized list of databases. If the system is unable to use a
database, it automatically rolls over to the next database on the list. If the
authentication, authorization, or accounting request is rejected by any database, the
rollover does not occur and the request is rejected.
It is common to include "local" as the last entry in the list, to allow access to manage the
device even if all servers from the AAA group are unavailable. Note that it also means
that if an attacker can DoS the AAA Servers, they can start to try authenticate locally as
well. Hence, always ensure to use strong passwords for local users.

```text
IOSXR(config)#aaa authentication login default group {tacacs_group|radius_group} local
```

Above configuration authenticates first against a central aaa group and uses local user
accounts as fallback.
Ensure the above list is referenced under the line templates:

```text
IOSXR(config)#line console login authentication default
IOSXR(config)#line default login authentication default
```

Ensure the vty pool references the above line template:

```text
IOSXR(config)#vty-pool default 0 4 line-template default
```

## 1.1.3.1 Configure Authorization (Automated)

Level: L2

Currently CIS makes no recommendations how to implement command authorization.
Roles and access-privileges should be defined in collaboration with your operations and
security teams.

## 1.1.4.1 exec accounting (Automated)

Level: L1

Configure an accounting list which for example includes the tacacs+ or radius server
group, which was defined in the prerequisites or local or both:

```text
IOSXR(config)#aaa accounting exec default start-stop group {tacacs_group|radius_group}
IOSXR(config)#line console accounting exec default
IOSXR(config)#line default accounting exec default
```

Note: exec accounting doesn't support the "local" / syslog target.

## 1.1.4.2 command accounting (Automated)

Level: L1

Configure an accounting list which for example includes the tacacs+ or radius server
group, which was defined in the prerequisites or local or both:

```text
IOSXR(config)#aaa accounting commands default start-stop group {tacacs_group|radius_group} local
IOSXR(config)#line console accounting commands default
IOSXR(config)#line default accounting commands default
```

## 1.1.4.3 network accounting (Automated)

Level: L1

Configure an accounting list which includes the tacacs+ or radius server group, that was
defined in the prerequisites or local or both:

```text
aaa accounting network default start-stop group {tacacs_group|radius_group}
```

## 1.1.4.4 system accounting (Automated)

Level: L1

Configure an accounting list which includes the tacacs+ or radius server group, that was
defined in the prerequisites or local or both:

```text
aaa accounting system default start-stop group {tacacs_group|radius_group}
```

## 1.1.5 Local users, groups and tasks (Manual)

Level: L2

The commands below will enable authorizarion for a user.

```text
IOSXR(config)#taskgroup {task_group} task read {task}
IOSXR(config)#usergroup {user_group} taskgroup {task_group}
IOSXR(config)#username {username}
IOSXR(config-un)#secret {password}
IOSXR(config-un)#group {user_group}
```

## 1.2.1 Set the 'hostname' (Automated)

Level: L1

Configure an appropriate host name for the router.

```text
IOSXR(config)#hostname {hostname}
```

## 1.2.2 Set 'modulus' to greater than or equal to 2048 for 'crypto key generate rsa' (Manual)

Level: L1

Generate an RSA key pair for the router.

```text
IOSXR#crypto key generate rsa general-keys
Wed Jul 19 18:10:51.633 UTC
The name for the keys will be: the_default
% You already have keys defined for the_default
Do you really want to replace them? [yes/no]: yes
Choose the size of the key modulus in the range of 512 to 4096 for your General Purpose Keypair. Choosing a key modulus greater than 512 may take a few minutes.
How many bits in the modulus [2048]:
Generating RSA keys ...
Done w/ crypto generate keypair
[OK]
```

## 1.2.3 Set 'seconds' for 'ssh timeout' for 60 seconds or less (Automated)

Level: L1

Configure the SSH timeout

```text
IOSXR(config)#ssh timeout {ssh_timeout}
```

## 1.3.1 Disable CDP (Manual)

Level: L1

Disable Cisco Discovery Protocol (CDP) service globally.

```text
IOSXR(config)#no cdp
```

## 1.3.2 Disable TCP and UDP small servers (Manual)

Level: L1

Disable TCp and UDP small services

```text
IOSXR(config)#no service ipv4 tcp-small-servers max-servers 10
IOSXR(config)#no service ipv4 udp-small-servers max-servers 10
IOSXR(config)#commit
```

## 1.4.1 Enable logging (Automated)

Level: L1

Enable system logging.

```text
IOSXR(config)#logging trap {severity_level}
```

## 1.4.2 Set 'buffer size' (Automated)

Level: L1

Configure buffered logging (with minimum size). Recommended size is 64000.

```text
IOSXR(config)#logging buffered {logging_buffer_size}
```

## 1.4.3 Set 'logging console critical' (Manual)

Level: L1

Configure console logging level.

```text
IOSXR(config)#logging console critical
```

## 1.4.4 Set IP address for 'logging host' (Automated)

Level: L1

Designate one or more syslog servers by IP address.

```text
hostname(config)#logging host {syslog_server}
```

## 1.4.5 Set 'logging trap informational' (Automated)

Level: L1

Configure SNMP trap and syslog logging level.

```text
IOSXR(config)#logging trap informational
```

## 1.4.6 Set logging timestamps (Automated)

Level: L1

Configure debug messages to include timestamps.

```text
IOSXR(config)#service timestamps log datetime msec
```

## 1.4.7 Set 'logging source interface' (Automated)

Level: L1

Bind logging to the loopback interface.

```text
IOSXR(config)#logging source-interface {logging_source_interface}
```

## 1.5.1 Unset 'private' for 'snmp-server community' (Automated)

Level: L1

Disable the default SNMP community string private

```text
IOSXR(config)#no snmp-server community {community_string}
```

## 1.5.2 Unset 'public' for 'snmp-server community' (Automated)

Level: L1

Disable the default SNMP community string "public"

```text
IOSXR(config)#no snmp-server community {community_string}
```

## 1.5.3 Do not set 'RW' for any 'snmp-server community' (Manual)

Level: L1

Disable SNMP write access.

```text
IOSXR(config)#no snmp-server community {community_string}
```

## 1.5.4 Set the ACL for each 'snmp-server community' (Manual)

Level: L1

Configure authorized SNMP community string and restrict access to authorized
management systems.

```text
IOSXR(config)#snmp-server community {community_string} RO IPv4 {snmp_access-list}
```

## 1.5.5 Set 'snmp-server host' when using SNMP (Manual)

Level: L1

Configure authorized SNMP trap community string and restrict sending messages to
authorized management systems.

```text
IOSXR(config)#snmp-server host {ip_address} version {snmp_version} {encryption-type} {trap_community_string}
```

## 1.5.6 Set 'snmp-server enable traps snmp' (Automated)

Level: L1

Enable SNMP traps.

```text
IOSXR(config)#snmp-server traps snmp authentication
```

## 1.5.7 Set 'priv' for each 'snmp-server group' using SNMPv3 (Automated)

Level: L2

For each SNMPv3 group created on your router add privacy options by issuing the
following command...

```text
IOSXR(config)#snmp-server group {snmp_group_name} v3 priv IPv4 {snmp_access-list}
```

## 1.5.8 Require 'aes 128' as minimum for 'snmp-server user' when using SNMPv3 (Automated)

Level: L2

For each SNMPv3 user created on your router add privacy options by issuing the
following command.

```text
hostname(config)#snmp-server user {snmp_user_name} {snmp_group_name} v3 auth sha {snmp_auth_password} priv aes 128 {snmp_priv_password} ipv4 {snmp_access-list}
```

## 1.6.1 Disable Telnet Access (Automated)

Level: L1

It's recommended to restrict VTYs to SSH for management access and not allow this
device to SSH to other devices:

```text
vty-pool default 0 4 line-template default
line default
 transport input ssh
 transport output none
```

## 1.6.2 Restrict VTY Access (Manual)

Level: L1

Define ACLs which match the allowed sources. To restrict access of incoming or
outgoing connections over IPv4 and IPv6, the IPv4 access list and IPv6 access list must
share the same name:

```text
ipv4 access-list ACL-VTY-IN
 10 permit ipv4 192.168.1.0/24 any
 1000 deny ipv4 any any log icmp-off
ipv6 access-list ACL-VTY-IN
 10 permit ipv6 2001:db8::/64 any
 1000 deny any any log icmp-off
```

Apply the ACL on the line template:

```text
vty-pool default 0 4 line-template default
line default
 access-class ingress ACL-VTY-IN
```

Alternatively you can implement restrictions on the SSH Server which allows both IPv4
and IPv6. Note that SSH could be also used for Netconf, so the ACL might need to
include additional sources which do not apply for VTY access only.

```text
ssh server ipv4 access-list ACL-VTY-IN ipv6 access-list ACL-VTY-IN
```

## 1.6.3 Ensure Exec Timeout for Console Sessions is set (Automated)

Level: L1

```text
vty-pool default 0 4 line-template default
line default
 exec-timeout 10 0
```

## 1.7.1 Pre-authentication Banner (Automated)

Level: L1

Configure a login banner as shown below. The delimiter character shown is a "^", but
any character can serve as a delimiter.

```text
IOSXR(config)# banner login ^ {login_banner} ^
```

## 1.7.2 Post-authentication Banner (Automated)

Level: L1

Configure an exec banner as shown below. The delimiter character shown is a "^", but
any character can serve as a delimiter.

```text
IOSXR(config)# banner exec ^ {exec_banner} ^
```

## 1.8.1 Enable AES Password Encryption (Manual)

Level: L2

Define a password encryption key

```text
IOSXR#key config-key password-encryption
New password Requirements: Min-length 6, Max-length 64
Characters restricted to [A-Z][a-z][0-9]
Enter new key :
Enter confirm key :
Master key operation is started in background
```

Enable aes config password encryption

```text
/* Enable Type 6 password encryption */
IOSXR# configure
IOSXR(config)#password6 encryption aes
IOSXR(config)#commit
```

## 1.8.2 Set username secret for all local users (Manual)

Level: L1

```text
IOSXR# configure
IOSXR(config)#username {local_username}
IOSXR(config)#secret {local_password}
commit
```

## 1.8.3 Configure a Password Policy (Manual)

Level: L2

Use the following configuration to enable a password policy. Choose values according
to established guidelines of your organization.

```text
IOSXR# configure
IOSXR(config)#aaa password-policy {password_policy}
IOSXR(config-aaa)#min-length 8
IOSXR(config-aaa)#max-length 25
IOSXR(config-aaa)#lifetime months 3
IOSXR(config-aaa)#min-char-change 5
IOSXR(config-aaa)#authen-max-attempts 3
IOSXR(config-aaa)#lockout-time days 1
IOSXR(config)#username {local_username} password-policy {password_policy} password 0 {local_password}
IOSXR(config)#commit
```

## 1.9 Management plane protection (Automated)

Level: L2

Configure the management plane so that only certain protocols connectced to certain
interfaces can access this IOS-XR device.

```text
IOSXR(config)#control-plane
IOSXR(config-ctrl)#management-plane
IOSXR(config-mpp)#inband
IOSXR(config-mpp-inband)#interface {interface} allow {protocol} peer address ipv4 {IP_address}
IOSXR(config-mpp)#out-of-band
IOSXR(config-mpp-outband)#interface {interface} allow {protocol} peer address ipv4 {IP_address}
```

## 2.1.1.1 Authentication (Automated)

Level: L2

Configure the EIGRP address family.

```text
IOSXR(config)#router eigrp {AS_number}
IOSXR(config-eigrp)# address-family ipv4
IOSXR(config-eigrp-af)#  interface {interface}
IOSXR(config-eigrp-af-if)#authentication keychain {key_chain_name}
```

## 2.1.2.1 Authentication (Automated)

Level: L2

Configure the appropriate interface(s) for Message Digest authentication

```text
IOSXR(config)#router ospf {process_id}
IOSXR(config-ospf)# address-family ipv4
IOSXR(config-ospf)#area 0 authentication keychain {key_chain_name}
```

## 2.1.3.1 Authentication (Manual)

Level: L2

Configure BGP neighbor authentication where feasible.

```text
IOSXR(config)#router bgp {local_AS_number}
IOSXR(config-bgp)#neighbor {neighbor_IP_address} remote-as {remote_AS_number}
IOSXR(config-bgp)#neighbor {neighbor_IP_address} password clear {BGP_password}
```

## 2.1.4.1 Authentication (Automated)

Level: L2

Configure the Interface with the RIPv2 key chain.

```text
IOSXR(config)#router isis {process_id}
IOSXR(config-isis)#lsp-password keychain {key_chain_name}
IOSXR(config-isis)#interface {interface}
IOSXR(config-isis-if)#hello-password keychain {key_chain_name}
```

## 2.1.5.1 Authentication (Automated)

Level: L2

Configure the Interface with the RIPv2 key chain.

```text
IOSXR(config)#router rip
IOSXR(config-rip)#interface {interface}
IOSXR(config-rip-if)#authentication keychain {key_chain_name} mode md5
```

## 2.1.6 Key chains (Automated)

Level: L2

```text
IOSXR(config)#key chain {key_chain_name}
IOSXR(config-CHAIN)#key {key_id}
IOSXR(config-CHAIN-1)#key-string {key_string}
```

## 2.2.1.1 Set 'ntp authenticate' (Manual)

Level: L2

Configure NTP authentication:

```text
IOSXR(config)#ntp authenticate
```

## 2.2.1.2 Set 'ntp authentication-key' (Manual)

Level: L2

Configure at the NTP key ring and encryption key using the following command

```text
IOSXR(config)#ntp authentication-key {ntp_key_id} md5 {ntp_key}
```

## 2.2.1.3 Set the 'ntp trusted-key' (Manual)

Level: L2

Configure the NTP trusted key using the following command

```text
IOSXR(config)#ntp trusted-key {ntp_key_id}
```

## 2.2.1.4 Set 'key' for each 'ntp server' (Manual)

Level: L2

Configure each NTP Server to use a key ring using the following command.

```text
IOSXR(config)#ntp server {ntp-server_ip_address} key {ntp_key_id}
```

## 2.2.2 Set 'ip address' for 'ntp server' (Manual)

Level: L1

Configure theexternal NTP Server using the following commands

```text
IOSXR(config)#ntp server {ntp-server_ip_address} key {ntp_key_id}
```

## 2.3.1 Authentication (Automated)

Level: L2

Configure VRRP with the appropriate password.

```text
IOSXR(config)#router vrrp
IOSXR(config-vrrp)#interface {interface}
IOSXR(config-vrrp-if)#address-family ipv4
IOSXR(config-vrrp-address-family)#vrrp {virtual_router_id}
IOSXR(config-vrrp-virtual-router)#text-authentication {password}
```

## 2.4.1 Authentication (Automated)

Level: L2

Configure HSRP with the appropriate password.

```text
IOSXR(config)#router hsrp
IOSXR(config-hsrp)#interface {interface}
IOSXR(config-hsrp-if)#address-family ipv4 hsrp {hsrp_group_number} authentication {hsrp_password}
```

## 3.1 URPF (Manual)

Level: L2

Configure the Interface with the RIPv2 key chain.

```text
IOSXR(config)#int {interface}
IOSXR(config-if)#ipv4 verify unicast source reachable-via rx
```
