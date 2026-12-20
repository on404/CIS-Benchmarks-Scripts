# Remediation steps - CIS Arista EOS Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1.1.1 Ensure the Management VRF Exists (Manual)

Level: L1

Creat a vrf, assign it to the management interface and create a static route to the rest of
the network. The vrf instance should have a meaningful name and description indicating
its purpose.

```text
vrf instance mgmt
   description Management VRF
!
interface Management1
   vrf mgmt
ip route vrf mgmt 0/0 {Gateway Address}
no ip routing vrf mgmt
```

## 1.1.2 Control Plane ACL (Manual)

Level: L1

Apply a control plane ACL to the default vrf and all non default vrfs

```text
switch(config)#system control-plane
switch(config-system-cp)# ip access-group custom-control-plane-acl in
switch(config-system-cp)# ip access-group custom-control-plane-acl vrf MGMT in
```

## 1.1.3 Control Plane Policy Map (Manual)

Level: L1

If no policy is configured, enable the default policy

```text
system control-plane
   service-policy input copp-system-policy
```

## 1.1.4 Network Time Protocol (Manual)

Level: L1

Configure one or more NTP servers. NTP should be provided via the management
network.

```text
switch(config)# ntp server vrf {management vrf} {Hostname|IPaddr} prefer
switch(config)# ntp server vrf {management vrf} {Hostname|IPaddr}
```

## 1.1.5 NTP authentication (Manual)

Level: L2

```text
switch(config)#ntp authentication-key 1 sha1 timesync
switch(config)#ntp trusted-key 1
```

## 1.1.6 DNS Configuration (Manual)

Level: L1

Configure at least one name server and a domain name. DNS services should be
provided over the management network.

```text
switch(config)# ip name-server {vrf [Management VRF]} {ip address}
```

## 1.1.7 Logging (Manual)

Level: L1

Configure a destination for syslog messages. Logging should be sent over the
management vrf.

```text
switch(config)# logging trap 6
switch(config)# logging {vrf [management vrf]} host {ip address}
```

## 1.1.8 VLAN Management (Manual)

Level: L1

```text
switch(config)# vlan 1
switch(config-vlan-1)# state suspend
switch(config)# interface Ethernet[X]
switch(config-if-EtX)# switchport trunk allowed vlan except 1
```

## 1.1.9 Syslog with TLS support (Manual)

Level: L2

1. Create an SSL profile

```text
switch(config-mgmt-security)#ssl profile syslog-profile
switch(config-mgmt-sec-ssl-profile-syslog-profile)#certificate clientCert key ClientKey
switch(config-mgmt-sec-ssl-profile-syslog-profile)#      trust certificate serverCA
switch(config-mgmt-sec-ssl-profile-syslog-profile)#
```

2. Define syslog server

```text
switch(config)#logging vrf MGMT host 10.1.1.1 protocol tls ssl-profile syslog-profile
```

## 1.2 Enable AES-GCM Encryption of EOS Secrets (Manual)

Level: L1

```text
switch#conf
switch(config)#management security
switch(config-mgmt-security)#password encryption reversible aes-256-gcm
```

## 2.1.1 Do not allow remote login without a password (Manual)

Level: L1

Reset the feature to the default value

```text
#default aaa authentication policy local allow-nopassword-remote-login
```

## 2.1.2 Configure an enable password (Manual)

Level: L1

Configure and enable password

```text
(config)#enable password {password string}
```

## 2.1.3 Create a password complexity policy (Manual)

Level: L1

```text
switch(config)#management security
switch(config-mgmt-security)#password policy PasswordPolicy
switch(config-pwd-policy-PasswordPolicy)#minimum length 8
switch(config-pwd-policy-PasswordPolicy)#minimum special 1
switch(config-pwd-policy-PasswordPolicy)#minimum upper 1
switch(config-pwd-policy-PasswordPolicy)#minimum lower 1
switch(config-pwd-policy-PasswordPolicy)#minimum digits 1
switch(config-pwd-policy-PasswordPolicy)#exit
switch(config-mgmt-security)#management accounts
switch(config-mgmt-accounts)#password policy PasswordPolicy
```

## 2.1.4 Verify root login is disabled (Manual)

Level: L1

Reset to default value

```text
switch(config)#default aaa root
```

## 2.3.1 Roles (Manual)

Level: L1

Assign roles to local users with the username command

```text
username name [PRIVILEGE_LEVEL] SECURITY [ROLE_USER]
```

SECURITY specifies the password assignment.

## 2.4.1 Idle Timeout (Manual)

Level: L1

Configure idle timeout

```text
switch#configure
switch(config)#management console
switch(config-mgmt-console)#idle-timeout ?
  <0-86400>  Idle session timeout in minutes
switch(config-mgmt-console)#idle-timeout 10
```

## 2.4.2 Emergency Console Access (Manual)

Level: L1

```text
switch(config-mgmt-defaults)#username admin privilege 15 role network-admin secret ?
  0       Specify an UNENCRYPTED password will follow
  5       Specify an ENCRYPTED MD5 password will follow
  LINE    The UNENCRYPTED (cleartext) password
  sha512  Specifies an ENCRYPTED SHA512 password will follow
  *       Specify a password that cannot be used to login
switch(config-mgmt-defaults)#username admin privilege 15 role network-admin secret <password>
switch(config)#
```

## 2.5.1 Configure TACACS+/RADIUS server (Manual)

Level: L1

This command configures the switch to communicate with the TACACS+ server
assigned the host name TAC_1 using the encryption key rp31E2v.

```text
switch(config)# tacacs-server host TAC-1 key rp31E2v
```

## 2.5.2 Server Groups (Manual)

Level: L1

Configure a server group if required

```text
aaa group server tacacs+ TACPLUS
   server {ip address}
   server {ip address}
```

## 2.5.3 Authentication, Authorization, and Accounting (Manual)

Level: L1

Configure AAA. Servers should be reachable via the management vrf.

```text
switch(config)# aaa group server tacacs+ TACPLUS
switch(config-sg-tacacs+-TACPLUS)# server {ip address} vrf {management vrf} switch(config-sg-tacacs+-TACPLUS)# server {ip address2} vrf {management vrf} switch(config-sg-tacacs+-TACPLUS)# exit
switch(config)# aaa authentication default enable group TACACS+ local
switch(config)# aaa authentication login default group TACPLUS local
switch(config)# aaa authentication enable default group TACPLUS local
switch(config)# aaa authorization exec default group TACPLUS local
switch(config)# aaa authorization commands all default group TACPLUS local
```

## 2.6.1 Limit SSH Access Only To The Network Management Segment (Manual)

Level: L1

```text
switch(config)#management ssh
switch(config-mgmt-ssh)#sho active
switch(config-mgmt-ssh)#vrf MGMT
switch(config-mgmt-ssh-vrf-MGMT)#no shutdown
switch(config-mgmt-ssh-vrf-MGMT)#exit
switch(config-mgmt-ssh)#shutdown
switch(config-mgmt-ssh)#end
```

## 2.6.2 Set Idle Timeout for SSH to 10 Minutes or Less (Manual)

Level: L1

```text
management ssh
  idle-timeout 10
```

## 2.6.3 Remove cryptographically weak algorithms (Manual)

Level: L2

```text
management ssh
        cipher aes128-ctr aes256-ctr
        key-exchange diffie-hellman-group14-sha256
        mac hmac-sha2-256
```

## 2.7.1 Limit SNMP Access To Management VRF (Manual)

Level: L1

```text
snmp-server vrf {management VRF}
no snmp-server vrf default
```

## 2.7.2 Ensure SNMP Community (Manual)

Level: L1

```text
no snmp-server community public
no snmp-server community private
snmp-server community {community string} ro {snmp security acl}
```

## 2.7.3 Use SNMPv3 Instead of Earlier Versions (Manual)

Level: L1

```text
snmp-server group group1 v3 priv
snmp-server user user1 group1 v3 auth sha256 12345 priv aes256 {password} snmp-server host server1 version 3 priv user1
```

## 2.9.1 Login Banner (Manual)

Level: L1

Configure a banner. An example banner is provided as a reference.

```text
switch(config)#banner login
Enter TEXT message. Type 'EOF' on its own line to end.
  *** WARNING ***
This system is private and may be accessed only by authorized users for official purposes.
The system owner reserves the right to monitor any and all activity taking place on this system and any attempts to connect to it.
Individuals using this computer system are subject to having all of their activities monitored and recorded by system personnel.
Use of this system evidences an express consent to such monitoring and agreement that if such monitoring reveals evidence of possible abuse or criminal activity, system personnel may provide the results of such monitoring to appropriate officials.
Unauthorized users or users who exceed (or attempt to exceed), their authorized level of access are subject to prosecution under any local or international laws that apply as well as Company initiated proceedings.
EOF
switch(config)#
```

## 2.8 Telnet access (Manual)

Level: L1

Disable telnet

```text
switch#conf
switch(config)#management telnet
switch(config-mgmt-telnet)#shutdown
switch(config-mgmt-telnet)#end
switch#
```

## 2.9 API access using https (Manual)

Level: L2

```text
switch(config)#management api http-commands
switch(config-mgmt-api-http-cmds)#no shutdown
switch(config-mgmt-api-http-cmds)#default protocol http
switch(config-mgmt-api-http-cmds)#vrf MGMT
switch(config-mgmt-api-http-cmds-vrf-MGMT)#no shutdown
switch(config-mgmt-api-http-cmds-vrf-MGMT)#
```

## 3.1.1 OSPF Interface Authentication (Manual)

Level: L2

Configure OSPF authentication on interfaces connected to OSPF neighbors

```text
interface {interface-name}
   ip ospf authentication message-digest
   ip ospf authentication message-digest-key {number} sha256 {key text}
```

## 3.1.2 ISIS Interface and Instance Authentication (Manual)

Level: L2

```text
interface Ethernet {X}
  isis authentication mode md5
  isis authentication key {key}
router isis {protocol instance}
  authentication mode md5
  authentication key {key}
```

## 3.2.1 BGP Authentication (Manual)

Level: L2

Configure passwords for each neighbor as appropriate

```text
router bgp
   neighbor {IP address} password
```

## 3.2.2 BGP TCP Authentication Option (TCP-AO) (Manual)

Level: L2

Enable TCP-AO using the secret keys in Shared Secret Profile NAME with a specified
algorithm:

```text
router bgp {ASN}
 neighbor NEIGHBOR_ID password shared-secret profile NAME algorithm ALGORITHM
```
