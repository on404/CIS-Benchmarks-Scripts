# Remediation steps - CIS Juniper SRX Services Gateway VPN STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 JUSX-VN-000001 The Juniper SRX Services Gateway VPN must limit the number of concurrent sessions for user accounts to one (1) and administrative accounts to three (3), or set to an organization-defined number. (Manual)

Level: CAT II

Configure the VPN IKE gateway to limit concurrent sessions. The following is an
example.
[edit]
set security ike gateway \<VPN-GATEWAY\> dynamic connections-limit 1
[edit]
set security ike gateway \<VPN-GATEWAY\> dynamic connections-limit 3

## 1.2 JUSX-VN-000002 The Juniper SRX Services Gateway VPN must renegotiate the IPsec security association after 8 hours or less. (Manual)

Level: CAT II

Set the lifetime (in seconds) of the IPsec proposal to 8 hours or less.
Example:
[edit]
set security ipsec proposal \<P2-PROPOSAL-NAME\> lifetime-seconds 28800

## 1.3 JUSX-VN-000003 The Juniper SRX Services Gateway VPN must renegotiate the IKE security association after 24 hours or less. (Manual)

Level: CAT II

Specify the lifetime (in seconds) of an IKE security association (SA). When the SA
expires, it is replaced by a new SA, the security parameter index (SPI), or terminated if
the peer cannot be contacted for renegotiation.
Example:
[edit]
set security ike proposal \<P1-PROPOSAL-NAME\> lifetime-seconds 86400

## 1.4 JUSX-VN-000004 The Juniper SRX Services Gateway VPN device also fulfills the role of IDPS in the architecture, the device must inspect the VPN traffic in compliance with DoD IDPS requirements. (Manual)

Level: CAT II

Perform a security review using the Juniper SRX Services Gateway IDPS STIG.

## 1.5 JUSX-VN-000005 The Juniper SRX Services Gateway VPN must use AES encryption for the IPsec proposal to protect the confidentiality of remote access sessions. (Manual)

Level: CAT I

The following example commands configure the IPsec (phase 2) proposals. The option
may also be configured to use the aes-128-cbc, aes-192-cbc, or aes-256-cbc
algorithms.
[edit]
set security ipsec proposal \<IPSEC-PROPOSAL-NAME\> encryption-algorithm aes-256-
cbc

## 1.6 JUSX-VN-000006 The Juniper SRX Services Gateway VPN must use AES encryption for the Internet Key Exchange (IKE) proposal to protect the confidentiality of remote access sessions. (Manual)

Level: CAT I

The following example commands configure the IKE (phase 1) proposals. The option
may also be configured to use the aes-128-cbc, aes-192-cbc, or aes-256-cbc
algorithms.
[edit]
set security ike proposal \<IKE-PROPOSAL-NAME\> encryption-algorithm aes-256-cbc

## 1.7 JUSX-VN-000007 The Juniper SRX Services Gateway VPN must implement a FIPS-140-2 validated Diffie-Hellman (DH) group. (Manual)

Level: CAT II

The following command is an example of how to configure the IKE (phase 1) proposals.
The following groups are allowed for use in DoD:
DH Groups 14 (2048-bit MODP)
• 19 (256-bit Random ECP), 20 (384-bit Random ECP), 5 (1536-bit MODP), 24
(2048-bit MODP with 256-bit POS).
Example:
[edit]
set security ike proposal \<P1-PROPOSAL-NAME\> dh-group group14

## 1.8 JUSX-VN-000008 The Juniper SRX Services Gateway VPN must be configured to use IPsec with SHA1 or greater to negotiate hashing to protect the integrity of remote access sessions. (Manual)

Level: CAT II

The following example commands configure the IPSec proposal.
set security ipsec proposal \<IPSEC-PROPOSAL-NAME\> authentication-algorithm
\<hmac-sha-256-128 | hmac-sha-256-96 | hmac-sha1-96\>

## 1.9 JUSX-VN-000009 The Juniper SRX Services Gateway VPN must ensure inbound and outbound traffic is configured with a security policy in compliance with information flow control policies. (Manual)

Level: CAT II

The following example command is an example of an IPsec policy.
[edit]
set security ipsec policy \<IPSEC-POLICY\> perfect-forward-secrecy keys group14
set security ipsec policy \<IPSEC-POLICY\> proposals \<IPSEC-PROPOSAL\>
The following command is an example of how to define an IPsec VPN using the IPsec
policy and a secure tunnel interface. Alternatively, administrators can configure on-
traffic tunnel establishment.
[edit]
set security ipsec vpn \<VPN\> bind-interface st0.0
set security ipsec vpn \<VPN\> ike gateway \<IKE-PEER\>
set security ipsec vpn \<VPN\> ike ipsec-policy \<IPSEC-POLICY\>
set security ipsec vpn \<VPN\> establish-tunnels immediately
For site-to-site VPN implementation, the SRX device is configured to route traffic over
the IPsec VPN’s secure tunnel interface by establishing a route with the next-hop
specified as the secure tunnel interface. The following commands configure an IPv4 and
IPv6 static route for their respective secure tunnels.
set routing-options static route \<IPv4 network/netmask\> next-hop st0.0
set routing-options rib inet6.0 static route \<IPv6 network/netmask\> next-hop st0.1

## 1.10 JUSX-VN-000011 If IDPS inspection is performed separately from the Juniper SRX Services Gateway VPN device, the VPN must route sessions to an IDPS for inspection. (Manual)

Level: CAT II

Configure the Juniper SRX to route traffic to the port attached to intrusion detection
system or configure to route all inbound traffic to the sites intrusion detection system
using the IP address of the IPS/IDS.

## 1.11 JUSX-VN-000010 The Juniper SRX Services Gateway VPN must use Internet Key Exchange (IKE) for IPsec VPN Security Associations (SAs). (Manual)

Level: CAT I

The following example commands configure an IPsec VPN to use the IKE gateway
information.
[edit]
set security ipsec vpn \<VPN-GWY-NAME\> ike gateway \<IKE-PEER-NAME\>

## 1.12 JUSX-VN-000012 The Juniper SRX Services Gateway VPN must not accept certificates that have been revoked when using PKI for authentication. (Manual)

Level: CAT I

Configure the CA trust point to enable certificate revocation check by referencing a CRL
or via OCSP.

## 1.13 JUSX-VN-000013 The Juniper SRX Services Gateway VPN must specify Perfect Forward Secrecy (PFS). (Manual)

Level: CAT II

Configure the VPN gateway to ensure PFS is enabled. The following commands
configure an IPsec policy, enabling PFS using Diffie-Hellman group 14 and associates
the IPsec proposal configured in the previous example.
[edit]
set security ipsec policy \<IPSEC-POLICY\> perfect-forward-secrecy keys group14
set security ipsec policy \<IPSEC-POLICY\> proposals \<IPSEC-PROPOSAL\>

## 1.14 JUSX-VN-000014 The Juniper SRX Services Gateway VPN must use Encapsulating Security Payload (ESP) in tunnel mode. (Manual)

Level: CAT II

Configure Phase 2 for ESP and allow IKE as a host-inbound service within the security
zone associated with the IKE gateway’s external interface configuration. Any traffic that
you wish to encrypt is routed to this tunnel interface.
Example:
[edit
set security ipsec proposal IPSEC-PROPOSAL protocol esp
Assumes the external interface is associated with the “untrust” zone.
[edit]
set security ike gateway \<IKE-PEER\> external-interface \<EXTERNAL-INTERFACE-
NAME\>
set security zones security-zone untrust host-inbound-traffic system-services ike

## 1.15 JUSX-VN-000015 The Juniper SRX Services Gateway must disable or remove unnecessary network services and functions that are not used as part of its role in the architecture. (Manual)

Level: CAT II

Remove unnecessary services and functions. From operational mode, display the
licenses available to be deleted and enter the following commands.
request system license delete license-identifier-list ?
request system license delete
Note: Only remove unauthorized services. This control is not intended to restrict the use
of Juniper SRX devices with multiple authorized roles.

## 1.16 JUSX-VN-000016 The Juniper SRX Services Gateway VPN must use IKEv2 for IPsec VPN security associations. (Manual)

Level: CAT II

For site-to-site VPNs, configure the Juniper SRX to use IKEv2 only.
[edit]
set security ike gateway \<VPN-GATEWAY\> address \<GW-IP-ADDRESS\>
set security ike gateway \<VPN-GATEWAY\> version v2-only

## 1.17 JUSX-VN-000017 The Juniper SRX Services Gateway VPN must be configured to prohibit or restrict the use of functions, ports, protocols, and/or services, as defined in the PPSM CAL and vulnerability assessments. (Manual)

Level: CAT II

Ensure functions, ports, protocols, and services identified on the PPSM CAL are not
used for system services configuration.
[edit]
show security services
Compare the services that are enabled, including the port, services, protocols, and
functions.
Consult the Juniper knowledge base and configuration guides to determine the
commands for disabling each port, protocols, services, or functions that is not in
compliance with the PPSM CAL and vulnerability assessments.

## 1.18 JUSX-VN-000018 The Juniper SRX Services Gateway VPN must uniquely identify and authenticate organizational users (or processes acting on behalf of organizational users). (Manual)

Level: CAT II

Configure the LDAP access profile. The LDAP server must use DoD PKI for
authentication of users.
[edit]
set access profile \<VPN-LDAP-PROFILE-NAME\> authentication-order ldap
set access profile \<VPN-LDAP-PROFILE-NAME\> address-assignment pool dyn-vpn-
pool
set access profile \<VPN-LDAP-PROFILE-NAME\> ldap-options base-distinguished-
name CN=Users, DC=firewall, DC=com (Location from where LDAP will start searching
for users)
set access profile \<VPN-LDAP-PROFILE-NAME\> ldap-options search search-filter
sAMAccountName=
set access profile \<VPN-LDAP-PROFILE-NAME\> ldap-options search admin-search
distinguished-name CN=Administrator, CN=Users, DC=firewall, DC=com (User who is
authorized to search the ldap tree)
set access profile \<VPN-LDAP-PROFILE-NAME\> ldap-options search admin-search
password \<Administrator Password\>
set access profile \<VPN-LDAP-PROFILE-NAME\> ldap-server \<AD Server IP address\>
port 389/636
set access firewall-authentication pass-through default-profile \<VPN-LDAP-PROFILE-
NAME\>
set access firewall-authentication web-authentication default-profile \<VPN-LDAP-
PROFILE-NAME\>
Note: To find the user or administrator base DN, use any LDAP browser. On an Internet
search engine, search for ldp.exe, which is a very basic LDAP browser.
When using LDAP groups to authenticate a user, or a user belonging to a group in the
active directory, include the following statement:
set access profile \<VPN-LDAP-PROFILE-NAME\> session-options client-group
Note: Without the above statement, users are not searched based on the group name
or group string.
The IP address pool configuration is as follows (the user will be assigned the IP from
this pool):
set access address-assignment pool dyn-vpn-pool family inet network \<IP Network for
Dynamic-VPN User\> (e.g.. 192.168.100.0/24)
set access address-assignment pool dyn-vpn-pool family inet range dyn-vpn-pool-range
low \<Starting IP address for Dynamic-VPN User\> (e.g.. 192.168.100.1)
set access address-assignment pool dyn-vpn-pool family inet range dyn-vpn-pool-range
high \<ending IP address for Dynamic-VPN User\> (e.g.. 192.168.100.100)
Note: The IP network used for dynamic VPN users should be different from the IP
network of the external interface used in the IKE configuration.
The access profile is linked to the xauth of the gateway for dynamic VPN.
set security ike gateway \<VPN-GATEWAY\> xauth access-profile \<VPN-LDAP-
PROFILE-NAME\>
Under security \>\> dynamic-vpn, add all the users that are going to use the dynamic
VPN. The command is as follows:
set security dynamic-vpn clients all user
Note: For users who are going to use dynamic VPN, this will be the AD user logon
name for each user.

## 1.19 JUSX-VN-000019 The Juniper SRX Services Gateway VPN must use multifactor authentication (e.g., DoD PKI) for network access to non-privileged accounts. (Manual)

Level: CAT I

Configure multifactor authentication by configuring an access profile for an
authentication server or services to authenticate VPN users upon logon using DoD PKI.
Example:
[edit]
set access profile dyn-vpn-ldap-xauth authentication-order ldap
set access profile dyn-vpn-ldap-xauth address-assignment pool dyn-vpn-pool
set access profile dyn-vpn-ldap-xauth ldap-options base-distinguished-name CN=Users,
DC=firewall, DC=com (Location from where LDAP will start searching for users)
set access profile dyn-vpn-ldap-xauth ldap-options search search-filter
sAMAccountName=
set access profile dyn-vpn-ldap-xauth ldap-options search admin-search distinguished-
name CN=Administrator, CN=Users, DC=firewall, DC=com (User who is authorized to
search the ldap tree)
set access profile dyn-vpn-ldap-xauth ldap-options search admin-search password
\<Administrator Password\>
set access profile dyn-vpn-ldap-xauth ldap-server \<AD Server IP address\> port 389/636
set access firewall-authentication pass-through default-profile dyn-vpn-ldap-xauth
set access firewall-authentication web-authentication default-profile dyn-vpn-ldap-xauth
The access profile is linked to the xauth of the gateway for dynamic VPN.
set security ike gateway dyn-vpn-local-gw xauth access-profile dyn-vpn-ldap-xauth
Note: Under security \>\> dynamic-vpn, add all the users that are going to use the
dynamic VPN. The command is as follows:
set security dynamic-vpn clients all user
Note: For users who are going to use dynamic VPN, this will be the AD user logon
name for each user.

## 1.20 JUSX-VN-000020 The Juniper SRX Services Gateway VPN must use FIPS 140-2 compliant mechanisms for authentication to a cryptographic module. (Manual)

Level: CAT II

After configuring the Internet Key Exchange (IKE) gateway and IPsec policy, the
following commands configure an IPsec policy, enabling Perfect Forward Secrecy (PFS)
using Diffie-Hellman group
14 and associating the IPsec proposal configured in the previous example.
set security ipsec policy IPSEC-POLICY perfect-forward-secrecy keys group14
set security ipsec policy IPSEC-POLICY proposals IPSEC-PROPOSAL
The following commands define an IPsec VPN using a secure tunnel interface,
specifying the IKE gateway information, IPsec policy, and tunnel establishment policy.
Alternatively, administrators can configure on-traffic tunnel establishment.
[edit]
set security ipsec vpn VPN bind-interface st0.0
set security ipsec vpn VPN ike gateway IKE-PEER
set security ipsec vpn VPN ike ipsec-policy IPSEC-POLICY
set security ipsec vpn VPN establish-tunnels immediately

## 1.21 JUSX-VN-000021 The Juniper SRX Services Gateway VPN must uniquely identify and authenticate non-organizational users (or processes acting on behalf of non-organizational users). (Manual)

Level: CAT II

Configure the LDAP access profile. The LDAP server must use DoD PKI for
authentication of users.
[edit]
set access profile \<VPN-LDAP-PROFILE-NAME\> authentication-order ldap
set access profile \<VPN-LDAP-PROFILE-NAME\> address-assignment pool dyn-vpn-
pool
set access profile \<VPN-LDAP-PROFILE-NAME\> ldap-options base-distinguished-
name CN=Users, DC=firewall, DC=com (Location from where LDAP will start searching
for users)
set access profile \<VPN-LDAP-PROFILE-NAME\> ldap-options search search-filter
sAMAccountName=
set access profile \<VPN-LDAP-PROFILE-NAME\> ldap-options search admin-search
distinguished-name CN=Administrator, CN=Users, DC=firewall, DC=com (User who is
authorized to search the ldap tree)
set access profile \<VPN-LDAP-PROFILE-NAME\> ldap-options search admin-search
password \<Administrator Password\>
set access profile \<VPN-LDAP-PROFILE-NAME\> ldap-server \<AD Server IP address\>
port 389/636
set access firewall-authentication pass-through default-profile \<VPN-LDAP-PROFILE-
NAME\>
set access firewall-authentication web-authentication default-profile \<VPN-LDAP-
PROFILE-NAME\>
Note: To find the user or administrator base DN, use any LDAP browser. On an Internet
search engine, search for ldp.exe, which is a very basic LDAP browser.
When using LDAP groups to authenticate a user, or a user belonging to a group in the
active directory, include the following statement:
set access profile \<VPN-LDAP-PROFILE-NAME\> session-options client-group
Note: Without the above statement, users are not searched based on the group name
or group string.
The IP address pool configuration is as follows (the user will be assigned the IP from
this pool):
set access address-assignment pool dyn-vpn-pool family inet network \<IP Network for
Dynamic-VPN User\> (e.g.. 192.168.100.0/24)
set access address-assignment pool dyn-vpn-pool family inet range dyn-vpn-pool-range
low \<Starting IP address for Dynamic-VPN User\> (e.g.. 192.168.100.1)
set access address-assignment pool dyn-vpn-pool family inet range dyn-vpn-pool-range
high \<ending IP address for Dynamic-VPN User\> (e.g.. 192.168.100.100)
Note: The IP network used for dynamic VPN users should be different from the IP
network of the external interface used in the IKE configuration.
The access profile is linked to the xauth of the gateway for dynamic VPN.
set security ike gateway \<VPN-GATEWAY\> xauth access-profile \<VPN-LDAP-
PROFILE-NAME\>
Under security \>\> dynamic-vpn, add all the users that are going to use the dynamic
VPN. The command is as follows:
set security dynamic-vpn clients all user
Note: Users who are going to use dynamic VPN. This will be the AD user logon name
for each user.

## 1.22 JUSX-VN-000022 The Juniper SRX Services Gateway VPN must terminate all network connections associated with a communications session at the end of the session. (Manual)

Level: CAT III

For site-to-site VPN, configure an Internet Key Exchange (IKE) gateway that includes
dead-peer-detection parameters such as in the following example.
set security ike gateway IKE-PEER ike-policy IKE-POLICY
set security ike gateway IKE-PEER address \<Peer IP Address\>
set security ike gateway IKE-PEER dead-peer-detection always-send
set security ike gateway IKE-PEER dead-peer-detection interval 10
set security ike gateway IKE-PEER dead-peer-detection threshold 2
set security ike gateway IKE-PEER local-identity inet \<IPv4 Address in Certificate\>
set security ike gateway IKE-PEER remote-identity inet \<IPv4 Address in Remote
Certificate\>
set security ike gateway IKE-PEER external-interface
set security ike gateway IKE-PEER version v2-only
For dynamic (remote access) VPN, the TCP keep-alive for remote access is
implemented in the Juniper SRX Firewall STIG.

## 1.23 JUSX-VN-000023 The Juniper SRX Services Gateway VPN Internet Key Exchange (IKE) must use cryptography that is compliant with Suite B parameters when transporting classified traffic across an unclassified network. (Manual)

Level: CAT I

The following example commands configure the IKE (phase 1) Suite B proposal. Note
that SRX must have Junos 12.1X46 or later to support SuiteB.
[edit]
set security ike proposal suiteb-proposal
set ike proposal suiteb-proposal authentication-method ecdsa-signatures-384
set ike proposal suiteb-proposal dh-group group20
set ike proposal suiteb-proposal authentication-algorithm sha-384
set ike proposal suiteb-proposal encryption-algorithm aes-256-cbc

## 1.24 JUSX-VN-000024 The Juniper SRX Services Gateway VPN IKE must use NIST FIPS-validated cryptography to implement encryption services for unclassified VPN traffic. (Manual)

Level: CAT II

The following example commands configure the IKE (phase 1) proposal.
[edit]
set security ike proposal \<P1-PROPOSAL\> authentication-method rsa-signatures
set security ike proposal p1-proposal dh-group group14
set security ike proposal p1-proposal authentication-algorithm sha-256
set security ike proposal p1-proposal encryption-algorithm aes-256-cbc
set security ike proposal p1-proposal lifetime-seconds 86400

## 1.25 JUSX-VN-000025 The Juniper SRX Services Gateway VPN must configure Internet Key Exchange (IKE) with SHA1 or greater to protect the authenticity of communications sessions. (Manual)

Level: CAT I

Include the SHA1 or higher authentication algorithm in the IKE proposal. The following
is an example command.
[edit]
set security ike proposal \<P1-PROPOSAL-NAME\> authentication-algorithm sha-256

## 1.26 JUSX-VN-000026 The Juniper SRX Services Gateway VPN must only allow the use of DoD PKI established certificate authorities for verification of the establishment of protected sessions. (Manual)

Level: CAT II

The following example commands configure the IKE (phase 1) proposals. Use
certificates instead of pre-shared keys to establish the IKE phase 1 tunnel.
This proposal requires AES 256-bit encryption
set security ike proposal p1-proposal authentication-method rsa-signatures

## 1.27 JUSX-VN-000027 The Juniper SRX Services Gateway VPN must only allow incoming VPN communications from organization-defined authorized sources routed to organization-defined authorized destinations. (Manual)

Level: CAT II

The SRX device will route traffic over the IPsec VPN’s secure tunnel interface if there is
a route with the next-hop specified as the secure tunnel interface. The following
example commands configure an IPv4 and IPv6 static route for their respective secure
tunnels.
set routing-options static route \<IPv4 network/netmask\> next-hop st0.0
set routing-options rib inet6.0 static route \<IPv6 network/mask\> next-hop st0.1
set security policies from-zone untrust to-zone trust policy group-sec-policy then permit
tunnel ipsec-vpn groupvpn
Note: For the SRX device to transmit traffic over the IPsec tunnel, you must configure
the secure tunnel interface (st0 in this case), associate it with a security zone, and
create a static route entry for the remote network’s address space.

## 1.28 JUSX-VN-000028 The Juniper SRX Services Gateway VPN must disable split-tunneling for remote clients VPNs. (Manual)

Level: CAT II

Configure the VPN tunnel to control what is sent out in clear text. The “remote-
protected-resources” command defines what is routed through the tunnel. The “remote-
exceptions” command defines what traffic is sent out in clear text. The following is an
example.
[edit]
set security dynamic-vpn access-profile
set security dynamic-vpn clients all ipsec-vpn
set security dynamic-vpn clients all remote-protected-resources \<IP-address/mask\>
set security dynamic-vpn clients all remote-exceptions 0.0.0.0/0

## 1.29 JUSX-VN-000031 The Juniper SRX Services Gateway VPN must use anti-replay mechanisms for security associations. (Manual)

Level: CAT II

Remove the no-anti-replay Internet Key Exchange (IKE) option from the VPN
configuration. By default the SRX has a replay window of 64 or 32, depending on the
platform.
Example:
[edit]
delete security vpn name ike no-anti-replay
