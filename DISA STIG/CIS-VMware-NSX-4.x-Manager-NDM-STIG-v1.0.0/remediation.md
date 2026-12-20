# Remediation steps - CIS VMware NSX 4.x Manager NDM STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 NMGR-4X-000007 The NSX Manager must configure logging levels for services to ensure audit records are generated. (Manual)

Level: CAT II

From an NSX Manager shell, run the following commands:
set service async_replicator logging-level info
set service auth logging-level info
set service http logging-level info
set service manager logging-level info
set service telemetry logging-level info

## 1.2 NMGR-4X-000010 The NSX Manager must assign users/accounts to organization-defined roles configured with approved authorizations. (Manual)

Level: CAT I

To create a new role with reduced permissions, do the following:
From the NSX Manager web interface, go to System \>\> Settings \>\> User Management
\>\> Roles.
Click "Add Role", provide a name and the required permissions, and then click "Save".
To update user or group permissions to an existing role with reduced permissions, do
the following:
From the NSX Manager web interface, go to System \>\> User Management \>\> User
Role Assignment.
Click the menu dropdown next to the target user or group and select "Edit".
Remove the existing role, select the new one, and then click "Save".

## 1.3 NMGR-4X-000012 The NSX Manager must be configured to enforce the limit of three consecutive invalid logon attempts, after which time it must block any login attempt for 15 minutes. (Manual)

Level: CAT II

From an NSX Manager shell, run the following commands:
set auth-policy api lockout-reset-period 900
set auth-policy api lockout-period 900
set auth-policy api max-auth-failures 3
set auth-policy cli lockout-period 900
set auth-policy cli max-auth-failures 3

## 1.4 NMGR-4X-000013 The NSX Manager must display the Standard Mandatory DOD Notice and Consent Banner before granting access. (Manual)

Level: CAT II

From the NSX Manager web interface, go to System \>\> Settings \>\> General Settings
\>\> User Interface.
Under Login Consent Settings click "Edit".
Enter the banner language in the "Consent Message Description" text box, formatted in
accordance with DTM-08-060, and click "Save".
"You are accessing a U.S. Government (USG) Information System (IS) that is provided
for USG-authorized use only.
By using this IS (which includes any device attached to this IS), you consent to the
following conditions:
-The USG routinely intercepts and monitors communications on this IS for purposes
including, but not limited to, penetration testing, COMSEC monitoring, network
operations and defense, personnel misconduct (PM), law enforcement (LE), and
counterintelligence (CI) investigations.
-At any time, the USG may inspect and seize data stored on this IS.
-Communications using, or data stored on, this IS are not private, are subject to routine
monitoring, interception, and search, and may be disclosed or used for any USG-
authorized purpose.
-This IS includes security measures (e.g., authentication and access controls) to protect
USG interests--not for your personal benefit or privacy.
-Notwithstanding the above, using this IS does not constitute consent to PM, LE or CI
investigative searching or monitoring of the content of privileged communications, or
work product, related to personal representation or services by attorneys,
psychotherapists, or clergy, and their assistants. Such communications and work
product are private and confidential. See User Agreement for details."

## 1.5 NMGR-4X-000014 The NSX Manager must retain the Standard Mandatory DOD Notice and Consent Banner on the screen until the administrator acknowledges the usage conditions and takes explicit actions to log on for further access. (Manual)

Level: CAT II

From the NSX Manager web interface, go to System \>\> Settings \>\> General Settings
\>\> User Interface.
Under Login Consent Settings, click "Edit".
Toggle "Login Consent" to On.
Toggle "Require Explicit User Consent" to Yes.
Note: The banner text is also entered; however, that is covered by NMGR-4X-000013.

## 1.6 NMGR-4X-000035 The NSX Manager must be configured with only one local account to be used as the account of last resort in the event the authentication server is unavailable. (Manual)

Level: CAT II

From the NSX Manager web interface, go to the System \>\> Settings \>\> User
Management \>\> Local Users.
Select the menu drop down next to any local user on the list except for the "admin"
account. Click modify and click "Deactivate User".

## 1.7 NMGR-4X-000038 The NSX Manager must only enable TLS 1.2 or greater. (Manual)

Level: CAT I

Capture the output from the check GET command and update the TLS 1.1 protocol to
false.
Run the following API call using curl or another REST API client:
PUT https:///api/v1/cluster/api-service
Example request body:
{
"session_timeout": 1800,
"connection_timeout": 30,
"protocol_versions": [
{
"name": "TLSv1.1",
"enabled": false
},
{
"name": "TLSv1.2",
"enabled": true
},
{
"name": "TLSv1.3",
"enabled": true
}
],
"cipher_suites": [
{
"name": "TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA",
"enabled": true
},
{
"name": "TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA256",
"enabled": true
},
{
"name": "TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256",
"enabled": true
},
{
"name": "TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA",
"enabled": true
},
{
"name": "TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384",
"enabled": true
},
{
"name": "TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384",
"enabled": true
},
{
"name": "TLS_RSA_WITH_AES_128_CBC_SHA",
"enabled": true
},
{
"name": "TLS_RSA_WITH_AES_128_CBC_SHA256",
"enabled": true
},
{
"name": "TLS_RSA_WITH_AES_128_GCM_SHA256",
"enabled": true
},
{
"name": "TLS_RSA_WITH_AES_256_CBC_SHA",
"enabled": true
},
{
"name": "TLS_RSA_WITH_AES_256_CBC_SHA256",
"enabled": true
},
{
"name": "TLS_RSA_WITH_AES_256_GCM_SHA384",
"enabled": true
},
{
"name": "TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384",
"enabled": true
},
{
"name": "TLS_AES_128_GCM_SHA256",
"enabled": true
},
{
"name": "TLS_AES_256_GCM_SHA384",
"enabled": true
},
{
"name": "TLS_CHACHA20_POLY1305_SHA256",
"enabled": true
}
],
"redirect_host": "",
"client_api_rate_limit": 100,
"global_api_concurrency_limit": 199,
"client_api_concurrency_limit": 40,
"basic_authentication_enabled": true,
"cookie_based_authentication_enabled": true,
"resource_type": "ApiServiceConfig",
"id": "reverse_proxy_config",
"display_name": "reverse_proxy_config",
"_create_time": 1703175890703,
"_create_user": "system",
"_last_modified_time": 1703175890703,
"_last_modified_user": "system",
"_system_owned": false,
"_protection": "NOT_PROTECTED",
"_revision": 0
}
Note: Changes are applied to all nodes in the cluster. The API service on each node will
restart after it is updated using this API. There may be a delay of up to a minute or so
between the time this API call completes and when the new configuration goes into
effect.

## 1.8 NMGR-4X-000015 The NSX Manager must be configured to integrate with an identity provider that supports multifactor authentication (MFA). (Manual)

Level: CAT I

To configure NSX to integrate with VMware Identity Manager or Workspace ONE
Access, as the authentication source, do the following:
From the NSX Manager web interface, go to System \>\> Users and Roles \>\> VMware
Identity Manager and click "Edit".
If using an external load balancer for the NSX Management cluster, enable "External
Load Balancer Integration". If using a cluster VIP, leave this disabled.
Click the toggle button to enable "VMware Identity Manager Integration".
Enter the VMware Identity Manager or Workspace ONE Access appliance name, OAuth
Client ID, OAuth Client Secret, and certificate thumbprint as provided by the
administrators.
Enter the NSX Appliance FQDN. For a cluster, enter the load balancer FQDN or cluster
VIP FQDN.
Click "Save", import users and groups, and then assign them roles. (The users are not
actually local and remain in the authentication/AAA server.)
Note: As of NSX 4.1 and vCenter 8.0 Update 2, NSX Manager administrator access can
also be configured by connecting VMware NSX to the Workspace ONE Access Broker
in VMware vCenter for federated identity. Refer to the NSX product documentation to
configure this access option.
Ensure the identity provider administrators have configured the provider to support
multi-factor authentication.

## 1.9 NMGR-4X-000039 The NSX Manager must enforce a minimum 15-character password length for local accounts. (Manual)

Level: CAT II

From an NSX Manager shell, run the following command:
set password-complexity minimum-password-length 15

## 1.10 NMGR-4X-000040 The NSX Manager must enforce password complexity by requiring that at least one uppercase character be used for local accounts. (Manual)

Level: CAT II

From an NSX Manager shell, run the following command:
set password-complexity upper-chars -1
Note: Negative numbers indicate a minimum number of characters.

## 1.11 NMGR-4X-000041 The NSX Manager must enforce password complexity by requiring that at least one lowercase character be used for local accounts. (Manual)

Level: CAT II

From an NSX Manager shell, run the following command:
set password-complexity lower-chars -1
Note: Negative numbers indicate a minimum number of characters.

## 1.12 NMGR-4X-000042 The NSX Manager must enforce password complexity by requiring that at least one numeric character be used for local accounts. (Manual)

Level: CAT II

From an NSX Manager shell, run the following command:
set password-complexity digits -1
Note: Negative numbers indicate a minimum number of characters.

## 1.13 NMGR-4X-000043 The NSX Manager must enforce password complexity by requiring that at least one special character be used for local accounts. (Manual)

Level: CAT II

From an NSX Manager shell, run the following command:
set password-complexity special-chars -1
Note: Negative numbers indicate a minimum number of characters.

## 1.14 NMGR-4X-000044 The NSX Manager must require that when a password is changed, the characters are changed in at least eight of the positions within the password. (Manual)

Level: CAT II

From an NSX Manager shell, run the following command:
set password-complexity max-repeats 8

## 1.15 NMGR-4X-000052 The NSX Manager must terminate all network connections associated with a session after five minutes of inactivity. (Manual)

Level: CAT I

From an NSX Manager shell, run the following commands:
set service http session-timeout 300
set cli-timeout 300

## 1.16 NMGR-4X-000067 The NSX Manager must be configured to synchronize internal information system clocks using redundant authoritative time sources. (Manual)

Level: CAT II

To configure a profile to apply NTP servers to all NSX Manager nodes, do the following:
From the NSX Manager web interface, go to System \>\> Configuration \>\> Fabric \>\>
Profiles \>\> Node Profiles.
Click "All NSX Nodes" and then click "Edit".
Under NTP servers, remove any unknown or nonauthoritative NTP servers, enter at
least two authoritative servers, and then click "Save".
or
From an NSX Manager shell, run the following commands:
del ntp-server
set ntp-server

## 1.17 NMGR-4X-000068 The NSX Manager must record time stamps for audit records that can be mapped to Coordinated Universal Time (UTC). (Manual)

Level: CAT II

To configure a profile to apply a time zone to all NSX Manager nodes, do the following:
From the NSX Manager web interface, go to System \>\> Configuration \>\> Fabric \>\>
Profiles \>\> Node Profiles.
Click "All NSX Nodes", and then click "Edit".
In the time zone drop-down list, select "UTC", and then click "Save".
or
From an NSX Manager shell, run the following command:
set timezone UTC
Note: This fix must be run from each NSX Manager as they are configured individually if
done from the command line.

## 1.18 NMGR-4X-000079 The NSX Manager must be configured to protect against denial-of-service (DoS) attacks by limit the number of concurrent sessions to an organization-defined number. (Manual)

Level: CAT II

From an NSX Manager shell, run the following commands:
set service http client-api-concurrency-limit 40
set service http global-api-concurrency-limit 199
Note: The limit numbers in this example, while not mandatory, are the vendor
recommend options. Setting the limits to lower numbers in a large environment that is
very busy may cause operational issues. Setting the limits higher may cause resource
contention so should be tested and monitored.

## 1.19 NMGR-4X-000087 The NSX Manager must be configured to send logs to a central log server. (Manual)

Level: CAT I

To configure a profile to apply syslog servers to all NSX Manager nodes, do the
following:
From the NSX Manager web interface, go to System \>\> Fabric \>\> Profiles \>\> Node
Profiles.
Click "All NSX Nodes" and then under "Syslog Servers" click "Add".
Enter the syslog server details and choose "Information" for the log level and click
"Add".
or
(Optional) From an NSX Manager shell, run the following command to clear any existing
incorrect logging-servers:
clear logging-servers
From an NSX Manager shell, run the following command to configure a udp/tcp syslog
server:
set logging-server proto level info
From an NSX Manager shell, run the following command to configure a TLS syslog
server:
set logging-server proto tls level info serverca ca.pem clientca ca.pem
certificate cert.pem key key.pem
From an NSX Manager shell, run the following command to configure an LI-TLS syslog
server:
set logging-server proto li-tls level info serverca root-ca.crt
Note: If using the protocols TLS or LI-TLS to configure a secure connection to a log
server, the server and client certificates must be stored in /image/vmware/nsx/file-store
on each NSX-T Manager appliance.

## 1.20 NMGR-4X-000088 The NSX Manager must not provide environment information to third parties. (Manual)

Level: CAT III

From the NSX Manager web interface, go to System \>\> Settings \>\> General Settings
\>\> Customer Program \>\> Customer Experience Improvement Program, and then click
"Edit".
Uncheck "Join the VMware Customer Experience Improvement Program" and click
"Save".

## 1.21 NMGR-4X-000093 The NSX Manager must be configured to conduct backups on an organizationally defined schedule. (Manual)

Level: CAT II

To configure a backup destination, do the following:
From the NSX Manager web interface, go to System \>\> Lifecycle Management \>\>
Backup and Restore, and then click "Edit" next to SFTP Server.
Enter the target SFTP server, Directory Path, Username, Password, SSH Fingerprint,
and Passphrase, and then click "Save".
To configure a backup schedule, do the following:
From the NSX Manager web interface, go to System \>\> Lifecycle Management \>\>
Backup and Restore, and then click "Edit" next to Schedule.
Click the "Recurring Backup" toggle and configure an interval between backups.
Enable "Detect NSX configuration change" to trigger backups on detection of
configuration changes and specify an interval for detecting changes. Click "Save".

## 1.22 NMGR-4X-000094 The NSX Manager must obtain its public key certificates from an appropriate certificate policy through an approved service provider. (Manual)

Level: CAT II

Obtain a certificate or certificates signed by an approved certification authority.
This can be done individually by generating CSRs through the NSX Manager web
interface \>\> System \>\> Settings \>\> Certificates \>\> CSRs \>\> Generate CSR or outside
of NSX if a common manager and cluster certificate is desired.
Import the certificate(s) into NSX by doing the following:
From the NSX Manager web interface, go to System \>\> Settings \>\> Certificates \>\>
Certificates \>\> Import \>\> Import Certificate. Provide a name for the certificate and paste
the certificates contents and key.
Uncheck "Service Certificate" and click "Import".
After import, note the ID of the certificate(s).
Using curl or another REST API client, perform the following API calls and replace the
certificate IDs noted in the previous steps.
To replace a managers certificate: POST
https:///api/v1/node/services/http?action=apply_certificate&certificate_id=e61c7537-
3090-4149-b2b6-19915c20504f
To replace the cluster certificate: POST https:///api/v1/cluster/api-
certificate?action=set_cluster_certificate&certificate_id=d60c6a07-6e59-4873-8edb-
339bf75711ac
Note: If an NSX Intelligence appliance is deployed with the NSX Manager cluster,
update the NSX Manager node IP, certificate, and thumbprint information that is on the
NSX Intelligence appliance. Refer to the VMware Knowledge Base article
https://kb.vmware.com/s/article/78505 for more information.

## 1.23 NMGR-4X-000096 The NSX Manager must be running a release that is currently supported by the vendor. (Manual)

Level: CAT I

To upgrade NSX, reference the upgrade guide in the documentation for the relevant
version being upgraded. Refer to the NSX documentation and release notes for
information on the latest releases.
https://docs.vmware.com/en/VMware-NSX/index.html
If NSX is part of a VMware Cloud Foundation deployment, refer to that documentation
for latest supported versions and upgrade guidance.

## 1.24 NMGR-4X-000097 The NSX Manager must disable SSH. (Manual)

Level: CAT II

From an NSX Manager shell, run the following command(s):
stop service ssh
clear service ssh start-on-boot

## 1.25 NMGR-4X-000098 The NSX Manager must disable SNMP v2. (Manual)

Level: CAT II

From the NSX Manager web interface, go to the System \>\> Configuration \>\> Fabric \>\>
Profiles \>\> Node Profiles.
Click on "All NSX Nodes" and delete and v2c Polling or Trap configurations.

## 1.26 NMGR-4X-000099 The NSX Manager must enable the global FIPS compliance mode for load balancers. (Manual)

Level: CAT II

Execute the following API call using curl or another REST API client:
PUT https:///policy/api/v1/infra/global-config
Example request body:
{
"fips": {
"lb_fips_enabled": true
},
"resource_type": "GlobalConfig",
"_revision": 2
}
The global setting is used when the new load balancer instances are created. Changing
the setting does not affect existing load balancer instances.
To update existing load balancers to use this setting, do the following:
From the NSX Manager web interface, go to the Networking \>\> Load Balancing and
then click "Edit" on the target load balancer.
In the attachment field, click the "X" to detach the load balancer from its current
Gateway and click "Save".
Edit the target load balancer again, reattach it to its Gateway, and then click "Save".
Caution: Detaching a load balancer from the Tier-1 gateway results in a traffic
interruption for the load balancer instance.

## 1.27 NMGR-4X-000102 The NSX Manager must be configured as a cluster. (Manual)

Level: CAT II

To add additional NSX Manager appliances do the following:
From the NSX Manager web interface, go to System \>\> Configuration \>\> Appliances,
and then click "Add NSX Appliance".
Supply the required information to add additional nodes as needed, up to three total.
To configure NSX with a cluster VIP or external load balancer, do the following:
From the NSX Manager web interface, go to System \>\> Configuration \>\> Appliances,
and then click "Set Virtual IP", enter a VIP that is part of the same subnet as the other
management nodes, and then click "Save".
To configure NSX with an external load balancer, setup an external load balancer with
the following requirements:
• Configure the external load balancer to control traffic to the NSX Manager nodes.
• Configure the external load balancer to use the round robin method and
configure source persistence for the load balancer's virtual IP.
• Create or import a signed certificate and apply the same certificate to all the NSX
Manager nodes. The certificate must have the FQDN of the virtual IP and each of
the nodes in the SAN.
Note: An external load balancer will not work with the NSX Manager VIP. Do not
configure an NSX Manager VIP if using an external load balancer.
If the cluster status is not in a healthy state, identify the degraded component on the
appliance and troubleshoot the issue with the error information provided.

## 1.28 NMGR-4X-000103 The NSX Managers must be deployed on separate physical hosts. (Manual)

Level: CAT II

This fix must be performed in vCenter.
From the vSphere Client, go to Administration \>\> Hosts and Clusters \>\> Select the
cluster where the NSX Managers are deployed \>\> Configure \>\> Configuration \>\>
VM/Host Rules.
Click "Add" to create a new rule.
Provide a name and select "Separate Virtual Machines" under Type.
Add the three NSX Manager virtual machines to the list and click "OK".
Appendix: Summary Table
CIS Benchmark Recommendation Set
Correctly
Yes No
1 STIG RULES
1.1 NMGR-4X-000007 (Manual)  
1.2 NMGR-4X-000010 (Manual)  
 1.3 NMGR-4X-000012 (Manual)
1.4 NMGR-4X-000013 (Manual)  
1.5 NMGR-4X-000014 (Manual)  
1.6 NMGR-4X-000035 (Manual)  
 1.7 NMGR-4X-000038 (Manual)
1.8 NMGR-4X-000015 (Manual)  
1.9 NMGR-4X-000039 (Manual)  
1.10 NMGR-4X-000040 (Manual)  
1.11 NMGR-4X-000041 (Manual)  
 1.12 NMGR-4X-000042 (Manual)
1.13 NMGR-4X-000043 (Manual)  
1.14 NMGR-4X-000044 (Manual)  
1.15 NMGR-4X-000052 (Manual)  
 1.16 NMGR-4X-000067 (Manual)
1.17 NMGR-4X-000068 (Manual)  
1.18 NMGR-4X-000079 (Manual)  
1.19 NMGR-4X-000087 (Manual)  
CIS Benchmark Recommendation Set
Correctly
Yes No
1.20 NMGR-4X-000088 (Manual)  
1.21 NMGR-4X-000093 (Manual)  
1.22 NMGR-4X-000094 (Manual)  
 1.23 NMGR-4X-000096 (Manual)
1.24 NMGR-4X-000097 (Manual)  
1.25 NMGR-4X-000098 (Manual)  
1.26 NMGR-4X-000099 (Manual)  
 1.27 NMGR-4X-000102 (Manual)
1.28 NMGR-4X-000103 (Manual)  
Appendix: Change History
Date Version Changes for this version
08-26-2025 1.0.0 Initial CIS Release
