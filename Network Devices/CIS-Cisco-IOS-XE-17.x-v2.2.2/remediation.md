# Remediation steps - CIS Cisco IOS XE 17.x Benchmark v2.2.2

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1.1 Enable 'aaa new-model' (Automated)

Level: L1

FINAL UPDATE
Globally enable authentication, authorization and accounting (AAA) using the new-
model command.

```text
hostname(config)#aaa new-model
```

## 1.1.2 Enable 'aaa authentication login' (Automated)

Level: L1

Configure AAA authentication method(s) for login authentication.FINAL UPDATE

```text
hostname(config)#aaa authentication login {default | aaa_list_name} [passwd-expiry]
[method1] [method2]
```

## 1.1.3 Enable 'aaa authentication enable default' (Automated)

Level: L1

Configure AAA authentication method(s) for enable authentication.FINAL UPDATE

```text
hostname(config)#aaa authentication enable default {method1} enable
```

## 1.1.4 Set 'login authentication for 'line vty' (Automated)

Level: L1

FINAL UPDATEConfigure management lines to require login using the default or a named AAA
authentication list. This configuration must be set individually for all line types.

```text
hostname(config)#line vty {line-number} [<em>ending-line-number]
hostname(config-line)#login authentication {default | aaa_list_name}
```

## 1.1.5 Set 'login authentication for 'ip http' (Automated)

Level: L1

FINAL UPDATE
Configure management lines to require login using the default or a named AAA
authentication list. This configuration must be set individually for all line types.

```text
hostname#(config)ip http secure-server
hostname#(config)ip http authentication {default | _aaa\_list\_name_}
```

## 1.1.6 Set 'aaa accounting' to log all privileged use commands using 'commands 15' (Automated)

Level: L1

FINAL UPDATE
Configure AAA accounting for commands.

```text
hostname(config)#aaa accounting commands 15 {default | list-name | guarantee-first}
{start-stop | stop-only | none} {radius | group group-name}
```

## 1.1.7 Set 'aaa accounting connection' (Automated)

Level: L1

Configure AAA accounting for connections.

```text
hostname(config)#aaa accounting connection {default | list-name | guarantee-first} {start-stop | stop-only | none} {radius | group group-name}
```

## 1.1.8 Set 'aaa accounting exec' (Automated)

Level: L1

Configure AAA accounting for EXEC shell session.

```text
hostname(config)#aaa accounting exec {default | list-name | guarantee-first} {start-stop | stop-only | none} {radius | group group-name}
```

## 1.1.9 Set 'aaa accounting network' (Automated)

Level: L1

FINAL UPDATE
Configure AAA accounting for connections.

```text
hostname(config)#aaa accounting network {default | list-name | guarantee-first} {start-stop | stop-only | none} {radius | group group-name}
```

## 1.1.10 Set 'aaa accounting system' (Automated)

Level: L1

Configure AAA accounting system.

```text
hostname(config)#aaa accounting system {default | list-name | guarantee-first} {start-stop | stop-only | none} {radius | group group-name}
```

## 1.2.1 Set 'privilege 1' for local users (Manual)

Level: L1

Set the local user to privilege level 1.
FINAL UPDATE

```text
hostname(config)#username <LOCAL_USERNAME> privilege 1
```

## 1.2.2 Set 'transport input ssh' for 'line vty' connections (Automated)

Level: L1

Apply SSH to transport input on all VTY management lines

```text
hostname(config)#line vty <line-number> <ending-line-number>
hostname(config-line)#transport input ssh
```

FINAL UPDATE

## 1.2.3 Set 'no exec' for 'line aux 0' (Automated)

Level: L1

## 1.2.4 Create 'access-list' for use with 'line vty' (Manual)

Level: L1

Configure the VTY ACL that will be used to restrict management access to the device.

```text
hostname(config)#access-list <vty_acl_number> permit tcp <vty_acl_block_with_mask> any
hostname(config)#access-list <vty_acl_number> permit tcp host <vty_acl_host> any
hostname(config)#deny ip any any log
```

## 1.2.5 Set 'access-class' for 'line vty' (Automated)

Level: L1

Configure remote management access control restrictions for all VTY lines.
FINAL UPDATE

```text
hostname(config)#line vty <line-number> <ending-line-number>
hostname(config-line)# access-class <vty_acl_number> in
```

## 1.2.6 Set 'exec-timeout' to less than or equal to 10 minutes for 'line aux 0' (Automated)

Level: L1

Configure device timeout (10 minutes or less) to disconnect sessions after a fixed idle
time.

```text
hostname(config)#line aux 0
hostname(config-line)#exec-timeout <timeout_in_minutes> <timeout_in_seconds>
```

## 1.2.7 Set 'exec-timeout' to less than or equal to 10 minutes 'line console 0' (Automated)

Level: L1

Configure device timeout (10 minutes or less) to disconnect sessions after a fixed idle
time.

```text
hostname(config)#line con 0
hostname(config-line)#exec-timeout <timeout_in_minutes> <timeout_in_seconds>
```

## 1.2.8 Set 'exec-timeout' to less than or equal to 10 minutes 'line vty' (Automated)

Level: L1

Configure device timeout (10 minutes or less) to disconnect sessions after a fixed idle
time.

```text
hostname(config)#line vty {line_number} [ending_line_number]
hostname(config-line)#exec-timeout <<span>timeout_in_minutes> <timeout_in_seconds</span>>
```

## 1.2.9 Set 'http Secure-server' limit (Automated)

Level: L1

```text
hostname(config)#ip http max-connections 2
```

## 1.2.10 Set 'exec-timeout' to less than or equal to 10 min on 'ip http' (Automated)

Level: L1

Configure device timeout (10 minutes or less) to disconnect sessions after a fixed idle
time.

```text
ip http timeout-policy idle 600 life {nnnn} requests {nn}
```

## 1.3.1 Set the 'banner-text' for 'banner exec' (Automated)

Level: L1

Configure the EXEC banner presented to a user when accessing the devices enable
prompt.

```text
hostname(config)#banner exec c
Enter TEXT message. End with the character 'c'.
<banner-text>
c
```

## 1.3.2 Set the 'banner-text' for 'banner login' (Automated)

Level: L1

Configure the device so a login banner presented to a user attempting to access the
device.

```text
hostname(config)#banner login c
Enter TEXT message. End with the character 'c'.
<banner-text>
c
```

## 1.3.3 Set the 'banner-text' for 'banner motd' (Automated)

Level: L1

Configure the message of the day (MOTD) banner presented when a user first connects
to the device.

```text
hostname(config)#banner motd c
Enter TEXT message. End with the character 'c'.
<banner-text>
c
```

## 1.3.4 Set the 'banner-text' for 'webauth banner' (Automated)

Level: L1

Configure the webauth banner presented when a user connects to the device.

```text
hostname(config)#ip admission auth-proxy-banner http {banner-text | filepath}
```

## 1.4.1 Set 'password' for 'enable secret' (Automated)

Level: L1

Configure a strong, enable secret password.

```text
hostname(config)#enable secret 9 {ENABLE_SECRET_PASSWORD}
```

## 1.4.2 Enable 'service password-encryption' (Automated)

Level: L1

FINAL UPDATE
Enable password encryption service to protect sensitive access passwords in the device
configuration.

```text
hostname(config)#service password-encryption
```

## 1.4.3 Set 'username secret' for all local users (Automated)

Level: L1

Create a local user with an encrypted, complex (not easily guessed) password.

```text
hostname(config)#username {{em}LOCAL_USERNAME{/em}} secret {{em}LOCAL_PASSWORD{/em}}
```

## 1.5.1 Set 'no snmp-server' to disable SNMP when unused (Manual)

Level: L1

Disable SNMP read and write access if not in used to monitor and/or manage device.

```text
hostname(config)#no snmp-server
```

## 1.5.2 Unset 'private' for 'snmp-server community' (Automated)

Level: L1

Disable the default SNMP community string private

```text
hostname(config)#no snmp-server community {private}
```

## 1.5.3 Unset 'public' for 'snmp-server community' (Automated)

Level: L1

Disable the default SNMP community string "public"

```text
hostname(config)#no snmp-server community {public}
```

FINAL UPDATE

## 1.5.4 Do not set 'RW' for any 'snmp-server community' (Manual)

Level: L1

Disable SNMP write access.
FINAL UPDATEhostname(config)#no snmp-server community {\<em\>write_community_string\</em\>}

## 1.5.5 Set the ACL for each 'snmp-server community' (Manual)

Level: L1

Configure authorized SNMP community string and restrict access to authorized
management systems.

```text
hostname(config)#snmp-server community <<em>community_string</em>> ro {<em>snmp_access-list_number |
<span>snmp_access-list_name</span></em><span>}</span>
```

## 1.5.6 Create an 'access-list' for use with SNMP (Manual)

Level: L1

Configure SNMP ACL for restricting access to the device from authorized management
stations segmented in a trusted management zone.
FINAL UPDATE

```text
hostname(config)#access-list <<em>snmp_acl_number</em>> permit <<em>snmp_access-list</em>>
hostname(config)#access-list deny any log
```

## 1.5.7 Set 'snmp-server host' when using SNMP (Automated)

Level: L1

Configure authorized SNMP trap community string and restrict sending messages to
authorized management systems.

```text
hostname(config)#snmp-server host {ip_address} {trap_community_string}
```

FINAL UPDATE{notification-type}

## 1.5.8 Set 'snmp-server enable traps snmp' (Automated)

Level: L1

Enable SNMP traps.

```text
hostname(config)#snmp-server enable traps snmp authentication linkup linkdown coldstart
```

FINAL UPDATEDefault Value:
SNMP notifications are disabled.

## 1.5.9 Set 'priv' for each 'snmp-server group' using SNMPv3 (Automated)

Level: L1

For each SNMPv3 group created on your router add privacy options by issuing the
following command...
FINAL UPDATE

```text
hostname(config)#snmp-server group {<em>group_name</em>} v3 priv
```

## 1.5.10 Require 'aes 128' as minimum for 'snmp-server user' when using SNMPv3 (Manual)

Level: L1

For each SNMPv3 user created on your router add privacy options by issuing theFINAL UPDATE
following command.

```text
hostname(config)#snmp-server user {user_name} {group_name} v3 auth sha {auth_password} priv aes 128 {priv_password} {acl_name_or_number}
```

## 2.1.1.1.1 Set the 'hostname' (Automated)

Level: L1

Configure an appropriate host name for the router.

```text
hostname(config)#hostname {<em>router_name</em>}
```

## 2.1.1.1.2 Set the 'ip domain-name' (Automated)

Level: L1

Configure an appropriate domain name for the router.

```text
hostname (config)#ip domain-name {<em>domain-name</em>}
```

FINAL UPDATEDefault Value:
No domain is set.

## 2.1.1.1.3 Set 'modulus' to greater than or equal to 2048 for 'crypto key generate rsa' (Manual)

Level: L1

Generate an RSA key pair for the router.
FINAL UPDATE

```text
hostname(config)#crypto key generate rsa general-keys modulus <em>2048</em>
```

## 2.1.1.1.4 Set 'seconds' for 'ip ssh timeout' for 60 seconds or less (Automated)

Level: L1

Configure the SSH timeout
FINAL UPDATE

```text
hostname(config)#ip ssh time-out [<em>60</em>]
```

## 2.1.1.1.5 Set maximum value for 'ip ssh authentication-retries' (Automated)

Level: L1

Configure the SSH timeout: 3 or less
FINAL UPDATE

```text
hostname(config)#ip ssh authentication-retries [<em>3</em>]
```

## 2.1.1.2 Set version 2 for 'ip ssh version' (Manual)

Level: L1

Configure the router to use SSH version 2
FINAL UPDATE

```text
hostname(config)#ip ssh version 2
```

## 2.1.2 Set 'no cdp run' (Manual)

Level: L1

FINAL UPDATEDisable Cisco Discovery Protocol (CDP) service globally.

```text
hostname(config)#no cdp run
```

## 2.1.3 Set 'no ip bootp server' (Manual)

Level: L1

Disable the bootp server.

```text
hostname(config)#ip dhcp bootp ignore
```

FINAL UPDATE

## 2.1.4 Set 'no service dhcp' (Automated)

Level: L1

Disable the DHCP server.
FINAL UPDATE

```text
hostname(config)#<strong>no service dhcp</strong>
```

## 2.1.5 Set 'service tcp-keepalives-in' (Automated)

Level: L1

FINAL UPDATEEnable TCP keepalives-in service:

```text
hostname(config)#service tcp-keepalives-in
```

## 2.1.6 Set 'service tcp-keepalives-out' (Automated)

Level: L1

FINAL UPDATEEnable TCP keepalives-out service:

```text
hostname(config)#service tcp-keepalives-out
```

## 2.1.7 Set 'no service pad' (Manual)

Level: L1

Disable the PAD service.

```text
hostname(config)#no service pad
```

FINAL UPDATEDefault Value:
Enabled by default.

## 2.2.1 Set 'logging enable' (Automated)

Level: L1

Enable system logging.

```text
hostname(config)#archive
hostname(config-archive)#log config
```

FINAL UPDATEhostname(config-archive-log-cfg)#logging enable

```text
hostname(config-archive-log-cfg)#end
```

## 2.2.2 Set 'buffer size' for 'logging buffered' (Automated)

Level: L1

Configure buffered logging (with minimum size). Recommended size is 64000.

```text
hostname(config)#logging buffered [<em>log_buffer_size</em>]
```

FINAL UPDATE

## 2.2.3 Set 'logging console critical' (Automated)

Level: L1

FINAL UPDATEConfigure console logging level.

```text
hostname(config)#logging console critical
```

## 2.2.4 Set IP address for 'logging host' (Automated)

Level: L1

FINAL UPDATE
Designate one or more syslog servers by IP address.

```text
hostname(config)#logging host {syslog_server}
```

## 2.2.5 Set 'logging trap informational' (Automated)

Level: L1

Configure SNMP trap and syslog logging level.
FINAL UPDATEhostname(config)#logging trap informational

## 2.2.6 Set 'service timestamps debug datetime' (Automated)

Level: L1

Configure debug messages to include timestamps.
FINAL UPDATE

```text
hostname(config)#service timestamps debug datetime {<em>msec</em>} show-timezone
```

## 2.2.7 Set 'logging source interface' (Automated)

Level: L1

Bind logging to the loopback interface.
FINAL UPDATEhostname(config)#logging source-interface loopback

```text
{<em>loopback_interface_number</em>}
```

## 2.2.8 Set 'login success/failure logging' (Automated)

Level: L1

```text
hostname(config)#login on-failure log
hostname(config)#login on-success log
hostname(config)#end
```

## 2.3.1.1 Set 'ntp authenticate' (Automated)

Level: L1

Configure NTP authentication:

```text
hostname(config)#ntp authenticate
```

## 2.3.1.2 Set 'ntp authentication-key' (Automated)

Level: L1

Configure at the NTP key ring and encryption key using the following command

```text
hostname(config)#ntp authentication-key {ntp_key_id} md5 {ntp_key_hash}
```

## 2.3.1.3 Set the 'ntp trusted-key' (Automated)

Level: L1

Configure the NTP trusted key using the following command
FINAL UPDATE

```text
hostname(config)#ntp trusted-key {ntp_key_id}
```

## 2.3.1.4 Set 'key' for each 'ntp server' (Manual)

Level: L2

Configure each NTP Server to use a key ring using the following command.

```text
hostname(config)#ntp server {<em>ntp-server_ip_address</em>}{key <em>ntp_key_id</em>}
```

FINAL UPDATE

## 2.3.2 Set 'ip address' for 'ntp server' (Automated)

Level: L1

Configure at least one external NTP Server using the following commands
FINAL UPDATE

```text
hostname(config)#ntp server {ntp-server_ip_address}
or
hostname(config)#ntp server {ntp server vrf [vrf name] ip address}
```

## 2.4.1 Create a single 'interface loopback' (Automated)

Level: L1

Define and configure one loopback interface. Below is an example
FINAL UPDATE

```text
hostname(config)#interface loopback 0
hostname(config-if)#ip address 10.10.10.10 255.255.255.0
```

## 2.4.2 Set AAA 'source-interface' (Manual)

Level: L1

Bind AAA services to the loopback interface.

```text
Hostname(config)#ip radius source-interface loopback {loopback_interface_number}
```

FINAL UPDATEor

```text
Hostname(config)#aaa group server tacacs+ {group_name} hostname(config-sg-tacacs+)#ip tacacs source-interface {loopback_interface_number}
```

## 2.4.3 Set 'ntp source' to Loopback Interface (Automated)

Level: L1

Bind the NTP service to the loopback interface.

```text
hostname(config)#ntp source loopback {<em>loopback_interface_number}</em>
```

FINAL UPDATE

## 2.4.4 Set 'ip tftp source-interface' to the Loopback Interface (Manual)

Level: L1

Bind the TFTP client to the loopback interface.
FINAL UPDATE

```text
hostname(config)#ip tftp source-interface loopback {<em>loobpback_interface_number</em>}
```

## 3.1.1 Set 'no ip source-route' (Manual)

Level: L1

Disable source routing.

```text
hostname(config)#no ip source-route
```

FINAL UPDATE

## 3.1.2 Set 'no ip proxy-arp' (Manual)

Level: L2

Disable proxy ARP on all interfaces.

```text
hostname(config)#interface {interface}
hostname(config-if)#no ip proxy-arp
```

## 3.1.3 Set 'no interface tunnel' (Manual)

Level: L1

Remove any tunnel interfaces.

```text
hostname(config)#no interface tunnel {<em>instance</em>}
```

FINAL UPDATE

## 3.1.4 Set 'ip verify unicast source reachable-via' (Manual)

Level: L1

Configure uRPF.
FINAL UPDATE

```text
hostname(config)#interface {<em>interface_name</em>}
hostname(config-if)#ip verify unicast source reachable-via rx allow-default
```

## 3.2.1 Set 'ip access-list extended' to Forbid Private Source Addresses from External Networks (Manual)

Level: L2

Configure ACL for private source address restrictions from external networks.

```text
hostname(config)#ip access-list extended {<span><em>name | number</em>} </span><span>hostname(config-nacl)#deny ip {</span><em>internal_networks</em>} any log
hostname(config<span>-nacl</span>)#deny ip 127.0.0.0 0.255.255.255 any log hostname(config<span>-nacl</span>)#deny ip 10.0.0.0 0.255.255.255 any log hostname(config<span>-nacl</span>)#deny ip 0.0.0.0 0.255.255.255 any log hostname(config<span>-nacl</span>)#deny ip 172.16.0.0 0.15.255.255 any log hostname(config<span>-nacl</span>)#deny ip 192.168.0.0 0.0.255.255 any log hostname(config<span>-nacl</span>)#deny ip 192.0.2.0 0.0.0.255 any log hostname(config<span>-nacl</span>)#deny ip 169.254.0.0 0.0.255.255 any log hostname(config<span>-nacl</span>)#deny ip 224.0.0.0 31.255.255.255 any log hostname(config<span>-nacl</span>)#deny ip host 255.255.255.255 any log hostname(config<span>-nacl</span>)#permit {protocol} {source_ip} {source_mask} {destination} {destination_mask} log
hostname(config<span>-nacl</span>)#deny any any log
hostname(config)#interface <external_<em>interface</em>>
hostname(config-if)#access-group <<em>access-list</em>> in
```

## 3.2.2 Set inbound 'ip access-group' on the External Interface (Manual)

Level: L2

Apply the access-group for the external (untrusted) interface

```text
hostname(config)#interface {external_interface}
hostname(config-if)#ip access-group {name | number} in
```

## 3.3.1.1 Set 'key chain' (Manual)

Level: L2

Establish the key chain.
FINAL UPDATEhostname(config)#key chain {\<em\>key-chain_name\</em\>}

## 3.3.1.2 Set 'key' (Manual)

Level: L2

Configure the key number.

```text
hostname(config-keychain)#key {<em>key-number</em>}
```

## 3.3.1.3 Set 'key-string' (Manual)

Level: L2

Configure the key string.

```text
hostname(config-keychain-key)#key-string <<em>key-string</em>>
```

## 3.3.1.4 Set 'address-family ipv4 autonomous-system' (Manual)

Level: L2

Configure the EIGRP address family.

```text
hostname(config)#router eigrp <<em>virtual-instance-name</em>>
hostname(config-router)#address-family ipv4 autonomous-system {<em>eigrp_as-
```

FINAL UPDATE

```text
number</em>}
```

## 3.3.1.5 Set 'af-interface default' (Manual)

Level: L2

Configure the EIGRP address family.

```text
hostname(config)#router eigrp <<em>virtual-instance-name</em>>
hostname(config-router)#address-family ipv4 autonomous-system {<em>eigrp_as-number</em>}
```

FINAL UPDATE

```text
hostname(config-router-af)#af-interface default
```

## 3.3.1.6 Set 'authentication key-chain' (Manual)

Level: L1

Configure the EIGRP address family key chain.

```text
hostname(config)#router eigrp <virtual-instance-name>
hostname(config-router)#address-family ipv4 autonomous-system {eigrp_as-number}
hostname(config-router-af)#af-interface {interface-name}
```

FINAL UPDATE

```text
hostname(config-router-af-interface)#authentication key-chain {eigrp_key-chain_name}
```

## 3.3.1.7 Set 'authentication mode md5' (Manual)

Level: L1

Configure the EIGRP address family authentication mode.

```text
hostname(config)#router eigrp <virtual-instance-name>
hostname(config-router)#address-family ipv4 autonomous-system {eigrp_as-number}
```

FINAL UPDATE

```text
hostname(config-router-af)#af-interface {interface-name}
hostname(config-router-af-interface)#authentication mode md5
```

## 3.3.1.8 Set 'ip authentication key-chain eigrp' (Manual)

Level: L1

Configure the interface with the EIGRP key chain.

```text
hostname(config)#interface {<em>interface_name</em>}
```

FINAL UPDATE

```text
hostname(config-if)#ip authentication key-chain eigrp {<em>eigrp_as-number</em>} {<em>eigrp_key-chain_name</em>}
```

## 3.3.1.9 Set 'ip authentication mode eigrp' (Manual)

Level: L1

Configure the interface with the EIGRP authentication mode.

```text
hostname(config)#interface {<em>interface_name</em>}
hostname(config-if)#ip authentication mode eigrp {<em><span>eigrp_as-number</span>
```

FINAL UPDATE

```text
</em><span>}</span> md5
```

## 3.3.2.1 Set 'authentication message-digest' for OSPF area (Manual)

Level: L1

Configure the Message Digest option for OSPF.

```text
hostname(config)#router ospf <<em>ospf_process-id</em>>
hostname(config-router)#area <<em>ospf_area-id</em>> authentication message-digest
```

FINAL UPDATE

## 3.3.2.2 Set 'ip ospf message-digest-key md5' (Manual)

Level: L1

Configure the appropriate interface(s) for Message Digest authentication

```text
hostname(config)#interface {<em>interface_name</em>}
hostname(config-if)#ip ospf message-digest-key {<em>ospf_md5_key-id</em>} md5 {<em>ospf_md5_key</em>}
```

FINAL UPDATE

## 3.3.3.1 Set 'neighbor password' (Manual)

Level: L1

Configure BGP neighbor authentication where feasible.

```text
hostname(config)#router bgp <<em>bgp_as-number</em>>
```

FINAL UPDATE

```text
hostname(config-router)#neighbor <<em>bgp_neighbor-ip</em> | <em>peer-group-name</em>> password <<em>password</em>>
```
