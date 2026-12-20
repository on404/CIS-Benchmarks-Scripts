# Remediation steps - CIS Everpure FlashBlade Purity 4.5.x Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Ensure administrative network access policies restrict management interfaces to a minimal set of trusted IPs (Manual)

Level: L1

Add rules that allow only trusted client IPs/subnets to each required administrative
interface, and remove any rule that allows "*".
From the GUI:
1. Navigate to Policies \> Network Access Policies.
2. Click the network access policy (for example, default-network-access-policy) in
the Network Access Policies panel. In the Network Access Rules panel header,
click Add (+), enter the Client as an IP address or CIDR subnet, select Allow, add
the required Interfaces, and click Add.
3. Remove or edit any existing rule that grants an interface to all clients ("*").
From the CLI:
1. Add an allow rule for a trusted client:
Command Syntax: purepolicy network access rule add [--
client \<CLIENT\>] [--index \<INDEX\>] [--allow|--deny] [-
-interface \<INTERFACE\>] \<POLICY\>
Example: purepolicy network access rule add --client
10.0.0.0/24 --allow --interface management-ssh
default-network-access-policy
2. Remove an overly permissive rule:
Command Syntax: purepolicy network access rule remove
\<RULE\>

## 1.2 Ensure a management SAML SSO configuration is created and enabled (Manual)

Level: L1

Create the management SAML2 SSO configuration, test it end-to-end, then enable it.
From the GUI:
1. Navigate to Settings \> Single Sign-On (under Security), and in the SAML Identity
Providers panel click Add (+) to open Create SAML Identity Provider.
2. Set Service to management, enter the Array URL (HTTPS), and either the IdP
Metadata URL or the IdP Entity ID, IdP URL, and IdP Verification Certificate; click
Create.
3. Edit the configuration and set Enabled, then Save.
From the CLI:
1. Create the provider:
Command Syntax: puresso saml2 create --array-url
\<ARRAY_URL\> --idp-metadata-url \<IDP_METADATA_URL\>
\<IDP_NAME\>
Example: puresso saml2 create --array-url
https://flashblade01.example.com --idp-metadata-url
https://idp.example.com/app/sso/saml/metadata mgmt-sso
2. Enable the provider:
Command Syntax: puresso saml2 enable \<IDP_NAME\>

## 1.3 Ensure a management LDAP directory service is configured and enabled with at least one group mapped (Manual)

Level: L1

Configure the management directory service and map at least one group to a role, then
enable it.
From the GUI:
1. Navigate to Settings \> Directory Service (under Security), select Array
Management, and Edit the Configuration to enter the URIs, Base DN, Bind User,
Bind Password, and optional CA certificate.
2. In the Role Mappings panel, click Add (+) and define a mapping name, Role,
Group, and Group Base.
3. Test the configuration, set Enabled, and Save.
From the CLI:
1. Configure the service:
Command Syntax: pureds setattr [--uri \<URI\>] [--base-dn
\<BASE-DN\>] [--bind-user \<BIND-USER\>] [--bind-password]
[--ca-certificate \<CA-CERTIFICATE\>] \<SERVICE-NAME\>
Example: pureds setattr --uri
ldaps://ad1.mycompany.com,ldaps://ad2.mycompany.com --
base-dn DC=mycompany,DC=com --bind-user
CN=John,OU=Users,DC=mycompany,DC=com management
2. Map a group to a role:
Command Syntax: pureds role create \<NAME\> --role \<ROLE\>
--group \<GROUP\> [--group-base \<GROUP-BASE\>]
Example: pureds role create storagemap1 --role
storage_admin --group group1
3. Enable the service:
Command Syntax: pureds enable \<SERVICE-NAME\>

## 1.4 Ensure only authorized local administrative accounts exist (Manual)

Level: L1

Create required local accounts with least-privilege roles, and delete any unauthorized
accounts.
From the GUI:
1. Navigate to Settings \> Users (under Security), open More Options, and select
Create User.
2. Enter the User, select the Role, set and confirm the Password, and click Create.
From the CLI:
1. Create a local account:
Command Syntax: pureadmin create --role \<ROLE\> \<USER\>
Example: pureadmin create --role storage_admin user1
2. Delete an unauthorized account:
Command Syntax: pureadmin delete \<USER\>

## 1.5 Ensure administrators and directory groups are granted least- privilege roles (Manual)

Level: L1

Assign each administrator and group the least-privilege role required.
From the GUI:
1. For local users: Settings \> Users (under Security) \> create or edit the user and
select the appropriate Role.
2. For groups: Settings \> Directory Service (under Security) \> Role Mappings \> Add
(+) to assign a role to a group.
From the CLI:
1. Set a local user's role:
Command Syntax: pureadmin setattr --role \<ROLE\> \<USER\>
Example: pureadmin setattr --role readonly user1
2. Map a group to a role:
Command Syntax: pureds role create \<NAME\> --role \<ROLE\>
--group \<GROUP\>
Example: pureds role create storagemap1 --role
storage_admin --group group1

## 1.6 Ensure SSH Certificate Authorities are configured, or SSH public keys where CAs are not viable (Manual)

Level: L1

Create an SSH Certificate Authority policy and attach it to the array or specific users;
otherwise configure per-user public keys.
From the GUI:
1. Navigate to Policies \> SSH Certificate Authority Policies, click Add (+) to create a
policy (Name, CA Certificate or CA Public Key, Static Authorized Principals), then
click Create.
2. Open the policy and use the Members panel to Add User or Add Array.
3. For public keys: Settings \> Users (under Security) \> More Options \> Update
Public Key.
From the CLI:
1. Create a CA policy:
Command Syntax: purepolicy ssh certificate-authority
create [--signing-certificate \<CERTIFICATE-NAME\> | --
signing-public-key \<KEY-NAME\>] [--static-authorized-
principals \<PRINCIPALS\>] \<POLICY\>
Example: purepolicy ssh certificate-authority create
policy01 --signing-public-key publickey1 --static-
authorized-principals some-group@company.corp
2. Attach a policy to a user:
Command Syntax: pureadmin add \<USER\> --ssh-certificate-
authority-policy \<POLICY\>
3. Set a user's SSH public key (where CAs are not used):
Command Syntax: pureadmin setattr --publickey \<USER\>

## 1.7 Ensure brute-force lockout is set to 3 attempts with a lockout duration of at least 1 hour (Automated)

Level: L1

Set the lockout threshold and duration on the management password policy.
From the GUI:
1. Navigate to Policies \> Password Policies \> Details panel \> More Options \> Edit
Policy.
2. Set Maximum Login Attempts to 3 and Lockout Duration to at least 1 hour, then
Save.
From the CLI:
1. Set the lockout parameters:
Command Syntax: purepolicy password setattr [--max-
login-attempts \<ATTEMPT\>] [--lockout-duration
\<DURATION\>] \<POLICY\>
Example: purepolicy password setattr --max-login-
attempts 3 --lockout-duration 1h management

## 1.8 Ensure the password policy enforces 8+ characters, 3+ character groups, and username and dictionary checks (Automated)

Level: L1

Set the complexity attributes and enable the checks on the management password
policy.
From the GUI:
1. Navigate to Policies \> Password Policies \> Details panel \> More Options \> Edit
Policy.
2. Set Minimum Password length to 8, Minimum Character Groups to 3, and check
Enforce Username Check and Enforce Dictionary Check; Save.
From the CLI:
1. Set complexity attributes:
Command Syntax: purepolicy password setattr [--min-
password-length \<LENGTH\>] [--min-character-groups
\<COUNT\>] \<POLICY\>
Example: purepolicy password setattr --min-password-
length 8 --min-character-groups 3 management
2. Enable the username and dictionary checks:
Command Syntax: purepolicy password enable [--username-
check] [--dictionary-check] \<POLICY\>
Example: purepolicy password enable --username-check --
dictionary-check management

## 1.9 Ensure OAuth API clients use least-privilege max roles and access-token TTLs of 60 minutes or less (Manual)

Level: L1

Create/adjust API clients with an appropriate max role and a short access-token TTL,
then enable.
From the GUI:
1. Navigate to Settings \> API Clients (under Security), click Add (+), enter the
Name, select the Max Role, set Time To Live to 60m or less, and paste the Public
Key; Create.
2. Enable the client via More Options \> Enable API Client.
From the CLI:
1. Create the client:
Command Syntax: pureapiclient create --max-role \<MAX-
ROLE\> [--access-token-ttl \<ACCESS-TOKEN-TTL\>] \<API-
CLIENT\>
Example: pureapiclient create --max-role storage_admin
apiclient2 --access-token-ttl 60m
2. Enable the client:
Command Syntax: pureapiclient enable \<API-CLIENT\>

## 1.10 Ensure static REST API tokens are used only when necessary and configured to expire periodically (Manual)

Level: L1

Recreate any non-expiring token with an expiration, and remove tokens that are no
longer required.
From the GUI:
1. Navigate to Settings \> Users (under Security) \> More Options \> Create API
Token, enter the user and an expiration, and Create.
From the CLI:
1. Create a token with an expiration:
Command Syntax: pureadmin create --api-token [--timeout
\<PERIOD\>] \<USER\>
Example: pureadmin create --api-token pureuser --timeout
2d
2. Delete a token:
Command Syntax: pureadmin delete --api-token \<USER\>

## 1.11 Ensure administrative audit logs are forwarded to remote syslog or monitored via the REST API (Manual)

Level: L1

Configure a remote syslog server to receive management audit records and/or establish
a process for reviewing them via the REST API.
From the GUI:
1. Navigate to Settings \> Monitoring (under System) \> Syslog Server Connections
and create a connection (see 1.15).
From the CLI:
1. Create a syslog target for management records:
Command Syntax: purelog create --uri \<URI\> \<NAME\> [--
services \<SERVICES\>]
Example: purelog create --uri
TLS://syslog.example.com:6514 LOGSERVER1

## 1.12 Ensure administrative session logs are forwarded to remote syslog or monitored via the REST API (Manual)

Level: L1

Establish a process for reviewing session records via the CLI/REST API and/or forward
them via a management syslog server.
From the GUI:
1. Review Settings \> Session Log (under Security) regularly, and configure a
management syslog server under Settings \> Monitoring (under System) — see
1.15.
From the CLI:
1. Review session records:
Command Syntax: puresession list
2. Configure a management syslog server as in 1.15 to forward login/session
events.

## 1.13 Ensure system alerts are actively monitored via syslog, email, or SNMP (Manual)

Level: L1

Configure at least one alert delivery channel and establish a review process.
From the GUI:
1. Configure an alert watcher (see 1.14), a management syslog server (see 1.15),
or an SNMP manager (see 2.8).
From the CLI:
1. Review alerts:
Command Syntax: purealert list
2. Configure a delivery channel using purealert watcher create, purelog
create, or puresnmp create.

## 1.14 Ensure at least one alert watcher is configured to receive alerts of all severities (Automated)

Level: L1

Create an alert watcher set to receive all severities.
From the GUI:
1. Navigate to Settings \> Alerts and Notifications (under System) \> Alert Watchers \>
Add (+), enter the Email, set Notification Severity to Info (all), and Add.
From the CLI:
1. Create the watcher:
Command Syntax: purealert watcher create \<ADDRESS\>
Example: purealert watcher create alexalert@example.com
2. Set it to all severities (if needed):
Command Syntax: purealert watcher setattr --minimum-
notification-severity info \<ADDRESS\>

## 1.15 Ensure at least one management syslog server is configured (Automated)

Level: L1

Create a management syslog server connection.
From the GUI:
1. Navigate to Settings \> Monitoring (under System) \> Syslog Server Connections \>
More Options \> Create Connection, enter the Name and URI
(PROTOCOL://HOSTNAME:PORT), and Create.
From the CLI:
1. Create the syslog server:
Command Syntax: purelog create --uri \<URI\> \<NAME\> [--
services \<SERVICES\>]
Example: purelog create --uri
TLS://syslog.example.com:6514 LOGSERVER1

## 2.1 Ensure system certificates use strong keys, are CA-signed, and are rotated regularly (Manual)

Level: L1

Import a CA-signed array certificate with an adequately sized key and a lifetime of at
most 90 days, and manage external roots of trust as external-type certificates.
From the GUI:
1. Navigate to Settings \> Certificates (under Security).
2. In the Array Certificates panel, click Add (+) and use Import Array Certificate to
import the CA-signed certificate and key.
3. In the External Certificates panel, click Add (+) and use Import CA Certificate to
manage roots of trust.
From the CLI:
1. Import/replace an array certificate:
Command Syntax: purecert setattr --certificate [--
intermediate-certificate] [--key] [--passphrase]
\<CERTIFICATE\>
Example: purecert setattr --certificate --key PURE
2. Create an external (CA) certificate as a root of trust:
Command Syntax: purecert create --ca-certificate --type
external \<CERTIFICATE\>

## 2.2 Ensure TLS policies enforce TLS 1.3 (or modern PFS ciphers for TLS 1.2) (Manual)

Level: L2

Create or modify a TLS policy to set the minimum version and cipher set, and attach it to
the appropriate network interfaces.
From the GUI:
1. Navigate to Policies \> Network Security \> TLS, click Add (+) in the TLS Policies
panel, specify the appliance certificate, minimum TLS version, and enabled
ciphers, and click Create. Open the policy and, in the Members panel, select
More Options \> Add Network Interfaces to attach it.
2. To apply the policy to all network interfaces that do not have a TLS policy
attached, navigate to Settings \> System \> Attached Policies, select More Options
\> Set Default TLS Policy, select the policy, and click Save.
From the CLI:
1. Create the TLS policy:
Command Syntax: purepolicy tls create --appliance-
certificate \<CERTIFICATE\> [--minimum-tls-version \<TLS-
VERSION\>] [--enabled-tls-ciphers \<CIPHER-SUITES\>] [--
disabled-tls-ciphers \<CIPHER-SUITES\>] \<POLICY\>
Example: purepolicy tls create --appliance-certificate
PURE --minimum-tls-version 1.3 tls_strict
2. Attach it to a network interface:
Command Syntax: purepolicy tls add --network-interface
\<NETWORK-INTERFACE\> \<POLICY\>
Note: --minimum-tls-version accepts 1.1, 1.2, or 1.3.

## 2.3 Ensure SAML SSO uses HTTPS with encrypted assertions and signed requests (Manual)

Level: L1

Configure encrypted assertions with a decryption credential and, for http-redirect
bindings, signed requests with a signing credential.
From the GUI:
1. Navigate to Settings \> Single Sign-On (under Security), open More Options \>
Edit, and configure the decryption credential (encrypted assertions) and signing
credential (signed requests) in the Edit SAML SSO Configuration dialog.
From the CLI:
1. Set encryption and signing on the SAML configuration:
Command Syntax: puresso saml2 setattr --array-url
\<ARRAY-URL\> [--decryption-credential \<DECRYPTION-
CREDENTIAL\>] [--encrypt-assertion] [--signing-
credential \<SIGNING-CREDENTIAL\>] [--sign-request] \<IDP-
NAME\>
The --encrypt-assertion and --sign-request options enable IdP assertion
encryption and SP request signing respectively; a decryption/signing credential (or array
certificate) must be configured.

## 2.4 Ensure Active Directory accounts enable only AES256 Kerberos encryption (Manual)

Level: L1

Set each AD account's encryption type to AES256 only.
From the GUI:
1. Navigate to Settings \> Directory Service (under Security) \> Active Directory
Accounts and edit the account to select only the AES256 encryption type.
From the CLI:
1. Set the encryption type:
Command Syntax: puread account setattr \<ACCOUNT-NAME\> --
encryption-type \<ENCRYPTION-TYPES\>
Example: puread account setattr myadacct --encryption-
type aes256-cts-hmac-sha1-96

## 2.5 Ensure LDAP directory services use LDAPS with a configured CA root of trust (Automated)

Level: L1

Set the directory service URIs to use the ldaps:// scheme and configure a CA
certificate or certificate group as the root of trust, then enable the service.
From the GUI:
1. Verify that the directory server is accessible through a management interface,
and that DNS can resolve the directory server domain and server.
2. From the Settings page navigation sidebar, click Directory Service under
Security.
3. In the Directory Service panel, select the service to configure (for example, Array
Management).
4. Click the Edit icon to the right of Configuration. The Edit Directory Service
Configuration pop-up window appears.
5. In the URIs field, enter a comma-separated list of up to 30 directory server URIs,
each using the ldaps:// scheme (for LDAP over SSL), a hostname, and a
domain name or IP address. Optionally append a port; the default port for LDAPS
is 636.
6. In the Base DN field, enter the base distinguished name. If the base DN is not
configured and a URI is provided, the base DN defaults to the domain
components of the URIs.
7. In the Bind User and Bind Password fields, enter the account used to bind to
and query the directory. (Anonymous binding is supported for the array
management directory service; if used, specify neither the bind user nor the bind
password.)
8. Select a CA certificate or certificate group to verify the authenticity of the
configured LDAP servers and establish TLS communication for directory
services.
9. Test the configuration, set Enabled, and Save.
From the CLI:
1. Set the LDAPS URIs and the CA root of trust:
Command Syntax: pureds setattr [--uri \<URI\>] [--base-dn
\<BASE-DN\>] [--bind-user \<BIND-USER\>] [--bind-password]
[--ca-certificate \<CA-CERTIFICATE\>] [--ca-certificate-
group \<CA-CERTIFICATE-GROUP\>] \<SERVICE-NAME\>
Example: pureds setattr --uri
ldaps://ad1.mycompany.com,ldaps://ad2.mycompany.com
management
Example: pureds setattr nfs --ca-certificate MyCert
Note: Use --ca-certificate-group instead of --ca-certificate
to validate against multiple CA certificates.
2. Validate and enable the service:
Command Syntax: pureds test \<SERVICE-NAME\>
Command Syntax: pureds enable \<SERVICE-NAME\>

## 2.6 Ensure syslog servers use TLS with a configured CA root of trust (Automated)

Level: L1

Create syslog connections using the TLS protocol and set the global CA root of trust.
From the GUI:
1. Navigate to Settings \> Monitoring (under System) \> Syslog Server Connections
and create/edit connections to use a TLS URI and a configured CA
certificate/group.
From the CLI:
1. Create a TLS syslog connection:
Command Syntax: purelog create --uri \<URI\> \<NAME\> [--
services \<SERVICES\>]
Example: purelog create --uri
TLS://syslog.example.com:6514 LOGSERVER2
2. Set the global CA root of trust:
Command Syntax: purelog global setattr [--ca-certificate
\<CERTIFICATE\>] [--ca-certificate-group \<CERTIFICATE-
GROUP\>]
Example: purelog global setattr --ca-certificate
MySysLogCert

## 2.7 Ensure the SMTP relay host is configured with STARTTLS encryption (Automated)

Level: L1

Set the SMTP relay host and STARTTLS encryption mode.
From the GUI:
1. Navigate to Settings \> Alerts and Notifications (under System) \> Alert Routing,
edit the routing, set the relay host and sender domain, and select STARTTLS
encryption; Save.
From the CLI:
1. Set the relay host and encryption mode:
Command Syntax: puresmtp setattr [--relay-host \<RELAY-
HOST\>] [--sender-domain \<SENDER-DOMAIN\>] [--encryption-
mode \<ENCRYPTION-MODE\>]
Example: puresmtp setattr --relay-host relay.example.com
--sender-domain mydomain.com
Example: puresmtp setattr --encryption-mode starttls

## 2.8 Ensure SNMP, if enabled, uses SNMPv3 with SHA authentication and AES privacy (Automated)

Level: L2

Configure the SNMP agent/managers for v3 with SHA authentication and AES privacy,
and restrict SNMP by network access policy.
From the GUI:
1. Navigate to Settings \> Monitoring (under System) \> SNMP and configure v3 with
SHA authentication and AES privacy passphrases.
From the CLI:
1. Configure the SNMP agent for v3:
Command Syntax: puresnmp agent setattr --version v3 --
user \<USER\> [--auth-protocol SHA] [--auth-passphrase]
[--privacy-protocol AES] [--privacy-passphrase]
localhost
Example: puresnmp agent setattr --version v3 --user
User1 localhost
2. Configure an SNMP manager for v3:
Command Syntax: puresnmp setattr --auth-protocol SHA --
auth-passphrase --privacy-protocol AES --privacy-
passphrase \<MANAGER\>
3. Restrict SNMP source IPs using a network access policy (see 1.1) on the snmp
interface.
--version accepts v2c or v3; --auth-protocol (v3 only) accepts MD5, SHA, or
null; --privacy-protocol (v3 only) accepts AES, DES, or null.

## 2.9 Ensure at least 3 NTP servers are configured (Automated)

Level: L1

Configure at least 3 NTP servers.
From the GUI:
1. Navigate to Settings \> NTP Servers (under System) and add at least 3 NTP
servers.
From the CLI:
1. Set the NTP servers (replaces all existing assignments):
Command Syntax: purearray setattr --ntpserver \<NTP-
SERVER\>
Example: purearray setattr --ntpserver
MyNTPServer1.com,MyNTPServer2.com,MyNTPServer3.com

## 2.10 Ensure product diagnostic tests for environmental integrations are run periodically (Manual)

Level: L1

Establish a recurring schedule to run the diagnostic tests, and remediate any integration
that fails.
From the GUI:
1. Periodically run the Test action in each integration's settings panel and correct
any failing configuration.
From the CLI:
1. Run the diagnostic tests on a schedule:
Example: puresso saml2 test
Example: pureds test management
Example: puread account test myadacct
Example: purelog test
Example: purealert watcher test alexalert@example.com
Example: puresnmp test \<MANAGER\>

## 3.1 Ensure NFS export policies restrict client access and enforce secure authentication (Automated)

Level: L1

Configure NFS export policy rules with constrained clients, Kerberos security, root
squash, and secure ports.
From the GUI:
1. Navigate to Policies \> NFS Export Policies, create/edit a policy, and add rules
setting the Client (IP/subnet), Read-Only/Read-Write, security protocol
(krb5/krb5i/krb5p), squash (root-squash), and "restrict client ports to secure ports
only".
From the CLI:
1. Add a secure export rule:
Command Syntax: purepolicy nfs rule add [--client
\<CLIENT\>] [--root-squash] [--ro|--rw] [--secure] [--
security {krb5|krb5i|krb5p}] \<POLICY\>
Example: purepolicy nfs rule add --client 10.0.0.0/24 --
root-squash --rw --secure --security krb5p NFS_Policy
2. Adjust an existing rule (note: --secure is set via rule add/enable/disable,
not setattr):
Command Syntax: purepolicy nfs rule setattr [--client
\<CLIENT\>] [--root-squash] [--ro|--rw] [--security
{krb5|krb5i|krb5p|sys}] \<RULE\>

## 3.2 Ensure SMB client policies require encryption and restrict client access (Automated)

Level: L1

Create SMB client policy rules that require encryption and restrict clients, and attach
them to the appropriate file systems.
From the GUI:
1. Navigate to Policies \> SMB Client and Share Policies, create/edit an SMB Client
Policy, and add rules setting the Client (IP/subnet/FQDN), Read-Only/Read-
Write, and encryption = required.
From the CLI:
1. Add a rule requiring encryption:
Command Syntax: purepolicy smb client rule add [--client
\<CLIENT\>] [--ro|--rw] [--encryption
{disabled|optional|required}] \<POLICY\>
Example: purepolicy smb client rule add --client
10.0.0.0/24 --rw --encryption required SMB_Policy

## 3.3 Ensure SMB share ACLs grant least privilege and avoid broad "everyone" access (Manual)

Level: L1

Adjust share ACL rules to grant least privilege, remove any full-control grant to
"everyone", and qualify principals with their domain.
From the GUI:
1. Navigate to Policies \> SMB Client and Share Policies, edit the SMB Share Policy,
and set each rule's Principal (user/group, with domain) and Read/Change/Full
Control to Allow or Deny as appropriate.
From the CLI:
1. Add a least-privilege share rule:
Command Syntax: purepolicy smb share rule add --
principal \<PRINCIPAL\> [--allow-read|--deny-read] [--
allow-change|--deny-change] [--allow-full-control|--
deny-full-control] \<POLICY\>
Example: purepolicy smb share rule add --allow-read --
principal "storage-team@example.com" SMB_Policy

## 3.4 Ensure native Active Directory integration is used for NFS and SMB identity and authentication (Manual)

Level: L1

Join the Active Directory domain with a native AD account.
From the GUI:
1. Navigate to Settings \> Directory Service (under Security) and join the Active
Directory domain, selecting the encryption type during creation.
From the CLI:
1. Create the AD account:
Command Syntax: puread account create --domain \<DOMAIN\>
[--computer-name \<COMPUTER-NAME\>] [--encryption-type
\<ENCRYPTION-TYPES\>] \<ACCOUNT-NAME\>
Example: puread account create myadacct --domain
mycorp.com --computer-name FB01 --encryption-type
aes256-cts-hmac-sha1-96

## 3.5 Ensure Kerberos keys use modern encryption types (Manual)

Level: L1

Upload Kerberos keytabs with modern encryption types (and rotate weak ones).
From the GUI:
1. Generate the keytab on your KDC with only AES256 encryption types.
2. Navigate to Settings \> Kerberos Keytabs (under Security), select More Options \>
Import, enter a Name Prefix, choose the keytab file, and click Import.
3. Delete any keytab whose Encryption Type is weak.
From the CLI:
1. Import a keytab generated by your KDC with only AES256 encryption types:
Command Syntax: purekeytab create --prefix \<PREFIX\> --
keytab-file
Example: purekeytab create --prefix nfs01 --keytab-file
2. Delete keytab entries that use weak encryption types:
Command Syntax: purekeytab delete \<KEYTAB-NAME\>
Example: purekeytab delete nfs01.3
Note: aes256-cts-hmac-sha1-96 is the modern AES256 encryption type available
on this release. Confirm the availability of Camellia256 for your release before
configuring it.

## 3.6 Ensure S3 object store access policies enforce least privilege (Manual)

Level: L1

Replace full-access grants with least-privilege custom policies scoped by resource,
prefix, and source IP.
From the GUI:
1. Navigate to Policies \> Object Store Access Policies, create a policy, and add a
rule specifying Effect (Allow), Actions, Resources (bucket/object), and
optional conditions (Source IPs in CIDR, S3 Prefixes).
From the CLI:
1. Add a scoped access rule:
Command Syntax: purepolicy obj access rule add --rule-
name \<RULE\> --action \<ACTION\> [--allow|--deny] --
resource \<RESOURCE\> [--source-ip \<SOURCE-IP\>] [--s3-
prefix \<PREFIX\>] \<POLICY\>
2. Remove the full-access policy from a user:
Command Syntax: pureobj secure-user remove --policy
pure:policy/full-access \<ACCOUNT\>/\<USER\>
Example: pureobj secure-user remove --policy
pure:policy/full-access pureaccount/user1

## 3.7 Ensure S3 buckets are not public and public access is blocked at the account level (Automated)

Level: L1

Enable Block Public Access and Block New Public Policies at the account level.
From the GUI:
1. Navigate to Storage \> Object Store \> Accounts, edit the account, and select
Block Public Access and Block New Public Policies; Save.
From the CLI:
1. Block public access at the account level:
Command Syntax: pureobj account public-access enable [--
block-public-access] [--block-new-public-policies]
\<ACCOUNT\>
2. Block public access at the bucket level:
Command Syntax: purebucket public-access enable [--
block-public-access] [--block-new-public-policies]
\<BUCKET\>

## 3.8 Ensure S3 delegated authentication with SAML uses constrained, short-lived roles (Automated)

Level: L1

Create the role with a bounded session duration and a conditioned trust policy
referencing the SAML provider.
From the GUI:
1. Navigate to Storage \> Object Store, create a Role (set Maximum Session
Duration to 6 hours or less), then create a Trust Policy Rule specifying the SAML
principal, effect, actions, and at least one condition.
From the CLI:
1. Create the role with a bounded session:
Command Syntax: pureobj role create [--max-session-
duration \<MAX-SESSION-DURATION\>] \<ROLE\>
Example: pureobj role create --max-session-duration 5h
account1/admin1
2. Add a conditioned trust-policy rule:
Command Syntax: pureobj role trust-policy rule add --
rule-name \<RULE-NAME\> --effect \<EFFECT\> --action
\<ACTIONS\> [--principal-saml-provider \<PRINCIPALS\>] [--
condition \<KEY\> \<OPERATOR\> \<VALUES\>] \<ROLE\>

## 3.9 Ensure S3 delegated authentication with OIDC uses constrained, short-lived roles (Manual)

Level: L1

Create the role with a bounded session duration and a conditioned trust policy
referencing the OIDC provider.
From the GUI:
1. Navigate to Storage \> Object Store, create a Role (set Maximum Session
Duration to 6 hours or less), then create a Trust Policy Rule specifying the OIDC
principal, effect, actions, and at least one condition.
From the CLI:
1. Create the role with a bounded session:
Command Syntax: pureobj role create [--max-session-
duration \<MAX-SESSION-DURATION\>] \<ROLE\>
Example: pureobj role create --max-session-duration 5h
account1/admin1
2. Add a conditioned trust-policy rule:
Command Syntax: pureobj role trust-policy rule add --
rule-name \<RULE-NAME\> --effect \<EFFECT\> --action
\<ACTIONS\> [--principal-oidc-provider \<PRINCIPALS\>] [--
condition \<KEY\> \<OPERATOR\> \<VALUES\>] \<ROLE\>

## 3.10 Ensure servers are used to logically isolate file export access (Manual)

Level: L1

Create servers with appropriate per-server DNS/directory configuration and export file
systems over them with dedicated policies.
From the GUI:
1. Navigate to Storage \> Servers, click Add (+) to create a server, and configure its
exports via File Systems Exports (per-protocol NFS Export / SMB Client / SMB
Share policy per server).
From the CLI:
1. Create a server with its own DNS and directory service:
Command Syntax: pureserver create [--dns \<DNS\>] --
create-ds \<SERVICE-NAME\> \<SERVER\>
Example: pureserver create --dns data --create-ds
ds1_nfs server1

## 3.11 Ensure hard-limit space quotas are enforced on file systems, buckets, and object store accounts (Automated)

Level: L1

Enable hard limits on file systems, object store accounts, buckets, and account bucket
defaults.
From the GUI:
1. For file systems: Storage \> File Systems \> edit and set the provisioned size with
Hard Limit.
2. For accounts/buckets: Storage \> Object Store \> edit the account and set Quota
Limit + Hard Limit and Bucket Default Quota Limit + Hard Limit.
From the CLI:
1. Enforce a hard limit on a file system:
Command Syntax: purefs enable --hard-limit [--ignore-
usage] \<FILE-SYSTEM\>
Example: purefs enable --hard-limit fs1
2. Set an account quota and bucket defaults:
Command Syntax: pureobj account bucket-defaults setattr
--quota-limit \<QUOTA-LIMIT\> and pureobj account bucket-
defaults enable --hard-limit
3. Enforce a hard limit on a bucket:
Command Syntax: purebucket enable --hard-limit \<BUCKET\>
Quota values are an integer followed by a capacity suffix (K, M, G, T, P, or E).

## 3.12 Ensure space consumption and performance are monitored for anomalies (Manual)

Level: L1

Establish baselines and a recurring review of space and performance metrics (or
forward metrics to an external monitoring/SIEM system) and investigate anomalies.
From the GUI:
1. Use the Dashboard and Analysis pages to review capacity, data reduction, and
performance trends on a defined cadence.
From the CLI:
1. Review performance and space trends:
Example: purearray monitor --interval 30 --repeat 10
Example: purearray list --space --historical 7d
Example: purebucket monitor --historical 1d

## 3.13 Ensure SMB audit policies with a syslog log target are attached to production file systems (Manual)

Level: L1

Create a syslog log target and an audit policy, and attach the policy to production SMB
file systems; instruct SACL configuration.
From the GUI:
1. Navigate to Policies \> Audit Policies, create an Audit Policy Log Target (Syslog)
with the data-audit service, create an Audit Policy referencing it, and attach it to
the production SMB file systems.
From the CLI:
1. Create a data-audit syslog target:
Command Syntax: purelog create --uri \<URI\> \<NAME\> --
services data-audit
Example: purelog create --services data-audit --uri
TLS://syslog.example.com:6514 AUDITLOG1
2. Create the audit policy and attach it to a file system:
Command Syntax: purepolicy audit file create [--log-
targets \<LOG-TARGETS\>] \<POLICY\> then purepolicy audit
file add [--fs \<FILE-SYSTEM\>] \<POLICY\>
Example: purepolicy audit file add --fs FS1
AUDIT_POLICY1

## 4.1 Ensure File SafeMode is enabled with an eradication delay of at least 8 days and a protective snapshot policy (Automated)

Level: L2

Engage Everpure Support to enable File SafeMode and configure the eradication delay
and SafeMode snapshot policy.
From the GUI:
1. This configuration is performed by Everpure Support; there is no self-service GUI
action.
From the CLI:
1. Enabling File SafeMode, setting the file eradication delay, and configuring the
SafeMode snapshot policy require Everpure Technical Services; there is no self-
service CLI command.

## 4.2 Ensure an enabled snapshot policy taking at least one daily snapshot is attached to every file system and file replica link (Automated)

Level: L1

Create an enabled snapshot policy with a daily rule and \>=7-day retention, and attach it
to each file system and file replica link.
From the GUI:
1. Navigate to Policies \> File System Snapshot Policies, create a policy, add a rule
(Every 1 day, Keep For at least 1 week), enable it, and add the file systems and
replica links.
From the CLI:
1. Create the policy and rule:
Command Syntax: purepolicy snapshot create \<POLICY\> then
purepolicy snapshot rule add --every \<EVERY\> [--at
\<AT\>] --keep-for \<KEEP-FOR\> \<POLICY\>
Example: purepolicy snapshot rule add --every 1d --at
6am --keep-for 1w pol1
2. Enable and attach the policy:
Command Syntax: purepolicy snapshot enable \<POLICY\> then
purepolicy snapshot add --fs \<FILE-SYSTEM\> \<POLICY\>
Example: purepolicy snapshot add --fs fs1 pol1
Example (replica link): purepolicy snapshot add --fs fs1 --
remote array2 pol1

## 4.3 Ensure object versioning is enabled on all buckets (Automated)

Level: L1

Enable versioning on each bucket.
From the GUI:
1. Navigate to Storage \> Object Store, open the account, and in the Buckets panel
use More Options \> Enable versioning for each bucket.
From the CLI:
1. Enable versioning:
Command Syntax: purebucket enable --versioning \<BUCKET\>

## 4.4 Ensure Object Lock and WORM protections are configured on buckets containing production data (Manual)

Level: L2

Enable object lock with the recommended defaults, set retention-based eradication, and
ratchet the retention lock on production buckets.
From the GUI:
1. When creating or editing a bucket, enable Object Lock, set the Default Retention
(\>= 7 days) and Default Retention Mode (compliance), and enable Retention
Lock (ratcheted).
From the CLI:
1. Enable object lock with defaults:
Command Syntax: purebucket object-lock enable [--
default-retention \<RETENTION\>] [--default-retention-
mode \<MODE\>] \<BUCKET\>
Example: purebucket object-lock enable --default-
retention 7d --default-retention-mode compliance
mybucket
2. Set retention-based eradication and ratchet the retention lock (production):
Command Syntax: purebucket eradication-config setattr --
eradication-mode retention-based \<BUCKET\> then
purebucket retention-lock ratchet \<BUCKET\>
--default-retention accepts 1 to 36,500 days; --default-retention-mode
accepts governance, compliance, or safemode.

## 4.5 Ensure Object SafeMode is enabled for buckets not protected by Object Lock (Manual)

Level: L2

Engage Everpure Support to enable array-wide Object SafeMode and set the object
eradication delay; ratchet production buckets.
From the GUI:
1. Array-wide Object SafeMode and the object eradication delay are configured by
Everpure Support. Per-bucket Retention Lock is configurable when editing a
bucket.
From the CLI:
1. Array-wide Object SafeMode and the object eradication delay require Everpure
Technical Services (no self-service command). Per-bucket protections that are
self-service:
Command Syntax: purebucket retention-lock ratchet
\<BUCKET\>
Command Syntax: purebucket eradication-config setattr --
eradication-mode retention-based \<BUCKET\>

## 4.6 Ensure at least one encrypted array connection with replica links is configured (Manual)

Level: L1

Create an encrypted array connection and configure replica links for file systems and
buckets.
From the GUI:
1. Navigate to Storage \> Array, add a FlashBlade Array Connection using the
Management Address and a Connection Key (created on the target), select the
replication interface, and enable the Encrypted toggle (requires CA certificates
imported in both directions).
From the CLI:
1. Create a connection key on the target, then connect:
Command Syntax: purearray create --connection-key (on
target) then purearray connect --management-address
\<MANAGEMENT-ADDRESS\> [--replication-address
\<REPLICATION-ADDRESS\>]
2. Create replica links:
Command Syntax: purefs replica-link create --remote
\<REMOTE\> [--policy \<POLICY\>] [--remote-fs \<REMOTE-
FILE-SYSTEM\>]
Command Syntax: purebucket replica-link create --remote-
bucket \<REMOTE-BUCKET\> --remote-credentials \<REMOTE-
CREDENTIALS\> \<BUCKET\>

## 4.7 Ensure an S3 replication target is configured when no array connection is available (Manual)

Level: L1

Connect an S3 replication target and create the object replica link.
From the GUI:
1. Navigate to Storage \> Array, add an S3 Target Connection using the Connect S3
Target dialog, then create the object replica link.
From the CLI:
1. Create the S3 target:
Command Syntax: puretarget s3 create --address \<ADDRESS\>
\<TARGET\>
Example: puretarget s3 create --address s3.amazonaws.com
s3target
2. Create the bucket replica link to the target:
Command Syntax: purebucket replica-link create --remote-
bucket \<REMOTE-BUCKET\> --remote-credentials \<REMOTE-
CREDENTIALS\> \<BUCKET\>

## 4.8 Ensure the health of array connections and S3 targets is continuously monitored (Manual)

Level: L1

Establish continuous monitoring of connection and replica-link health and investigate
any unhealthy status.
From the GUI:
1. Review the FlashBlade Array Connections, S3 Target Connections, and
Protection pages on a defined cadence and remediate unhealthy links.
From the CLI:
1. Review connection and replica-link health:
Example: purearray list --connect
Example: puretarget monitor
Example: purefs replica-link list --status-detail
