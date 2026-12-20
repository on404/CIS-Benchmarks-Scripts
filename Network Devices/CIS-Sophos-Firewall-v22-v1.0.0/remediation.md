# Remediation steps - CIS Sophos Firewall v22 Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1.1 Ensure admin session 'logout' for inactivity and 'block' is configured for failed sign-in (Automated)

Level: L1

```text
Navigate to `System > Administration > Admin and user settings > Login security`.
Set `Logout admin session after _ Minutes of inactivity` is checked and configured with no more than 10 minutes of default value.
Set `Block login` is checked.
Set `After _ unsuccessful attempts from same IP in __ Seconds (1-120)` is configured with values of 5 and 60 respectively.
Set `Block login access for __ minutes [1-60]` to at least 5
```

## 1.1.2 Ensure login disclaimer is set (Automated)

Level: L1

```text
Navigate to `System > Administration > Admin and User Settings > Login Disclaimer Settings`.
`Enable login disclaimer` is checked and set the disclaimer message appropriately.
```

## 1.1.3 Ensure NTP servers are configured appropriately (Manual)

Level: L1

```text
Navigate to `System > Administration > Time`.
Set `Time Zone` correctly.
Set `Use pre-defined NTP Server` Or `Use custom NTP Server` is checked and synchronize the device's clock.
```

## 1.1.4 Ensure SSL server certificate for remote SSL VPN is configured correctly (Manual)

Level: L2

```text
Create a CSR and install a certificate from a public CA.
Navigate to `System > Administration > Admin and User settings > Admin console and end-user interaction > Certificate`.
Set a valid certificate to the User portal.
Navigate to `Configure > Remote Access VPN > SSL VPN > SSL VPN global settings > SSL server certificate`.
Set a valid certificate for the SSL VPN Gateway.
```

## 1.1.5 Ensure password complexity check is enabled (Automated)

Level: L1

```text
Navigate to `System > Administration > Admin and user settings > Administrator password complexity settings > Enable password complexity check`.
Set Enable password complexity check.
Set that the various password settings to values that are appropriate to your organization. It is suggested that there at least be some special characters enforced, and that a minimum length be set. Ensure that Minimum Uppercase, Lowercase and Special Characters.
Operationally, dictionary words should be avoided for all passwords -passphrases are a much better alternative.
```

## 1.1.6 Ensure management access to the device is restricted from selected IP addresses and disable from WAN Zone (Manual)

Level: L1

```text
Navigate to `System > Administration > Device Access > Local service ACL`. Uncheck `HTTPS,SSH,PING/PING6,DNS,SMTP RELAY, SNMP` on `WAN Zone`.
```

## 1.1.7 Ensure valid certificate is set for web browser used to access Webadmin interface (Manual)

Level: L2

```text
If a new administrative Certificate is needed, acquire a Certificate that meets the stated criteria and upload it to the Sophos Firewall. Optionally, download the appliance Certificate Authority to the web browser used for administration.
Navigate to `System > Certificates > Certificates > Add`
Import an appropriate Certificate for your administrative session, from a trusted Certificate Authority.
Navigate to `System > Administration > Admin settings > Admin console and end-user interaction > Certificate`
Choose the correct certificate to use for the web based administrative session.
```

## 1.1.8 Ensure MFA for Web console access and remote access VPN (Manual)

Level: L1

```text
Navigate to ' Configure ' > 'Authentication' > 'Multi-factor authentication' > 'Multi-factor authentication settings'
Select ' Specific Users and groups ' > ' Add the user or group '
Enable ' Generate OTP toles with next sign-in ' for automatic creation of OTP tokens.
To enable MFA for Web admin console access, Enable Require MFA for 'Web admin console'
To enable MFA for remote access VPN (IPsec and SSL VPN), Enable Require MFA for 'SSL VPN remote access' and 'IPSec remote access'
```

## 1.1.9 Ensure MFA for default admin (Manual)

Level: L1

```text
Navigate to ' System ' > 'Administration' > 'Device Access ' > 'Multi-factor Authentication for default admin'
Turn ' ON ' MFA for default admin
MFA doesn't apply to SSH sign-ins, allowing you to recover the account
```

## 1.1.10 Set Hostname (Automated)

Level: L1

GUI

```text
Log in to the Sophos Firewall Web Admin portal.
In the left navigation menu, go to:
Administration → Device Access → Hostname
(In older SFOS versions, it appears under: System → Administration → Hostname ).
You will see fields for:
Hostname
Domain name
Device description (optional)
Enter the new Hostname (e.g., FW-HQ-EDGE01).
Click Apply or Save at the top or bottom of the page.
The system may prompt you to re-login for the change to appear everywhere.
```

CLI

```text
Connect to the firewall via SSH or the serial console.
Log in with your admin credentials.
Enter the advanced shell:
(or directly type)
set hostname <your-hostname>
Example:
set hostname SFOS-DEN-EDGE01
Press Enter, then exit the shell.
```

1.2 SNMP & Device Notification Settings
Device Notification Settings section contains setting up SNMP server and email settings
on how the device sends notification for critical events that need administrator’s
attention.

## 1.2.1 Ensure SNMPv3 is selected for queries and traps (Automated)

Level: L1

```text
Navigate to `System > Administration > SNMP`.
Remove insecure SNMPv1 and v2 configurations.
Set `SNMPv3 users and traps > Encryption algorithm` is configured with either AES or DES. Set appropriate password strength for both authentication and encryption.
```

## 1.2.2 Ensure notification is configured to send system and security events (Manual)

Level: L1

```text
Navigate to `System > Administration > Notification settings`.
When `built-in email server` is used.
Set the `from email address` of the sender.
Set the `Send notifications to email address` of the administrators’ email address.
Set `Management interface IP address` to send notification from.
When `External mail server` is used.
Set the `Mail server IPv4 address/FQDN – Port` is set to the outgoing mail server.
Set `username` and `password` to authenticate to the outgoing mail server. Set `connection security` to `STARTTLS` or `SSL/TLS`.
Navigate to `Configure > System services > Notification list`.
Set the appropriate admin, system and security events to send email notification and/or SNMP traps.
```

## 2.1 Ensure Firewall rules are configured to identify users before authorizing access (Manual)

Level: L2

```text
To enable user based firewall rule:
Navigate to `Protect > Rules and policies > Firewall rules` edit existing policies or when creating a new firewall policy `match known users` is checked.
`Log firewall traffic` is checked to log for allowed traffic.
Configure authentication server to use for firewall connections.
Navigate to `Configure > Authentication > Services > Firewall authentication methods` move the primary authentication server at the top.
Configure Clientless users for devices such as printers and IoT devices that unable to authenticate with standard authentication options.
To add the devices to clientless users, navigate to `Configure > Authentication > Clientless users > Add or Add range`
In Active directory environment AD SSO can be configured to allow unauthenticated web access. Sophos Firewall also supports Authentication using Microsoft Entra ID SSO
Navigate to `Configure > Authentication > Web Authentication > Authorize unauthenticated users for web access > Kerberos & NTLM` and `show captive portal link` is checked.
In Window only environment clientless SSO can be configured to authenticate with Sophos Firewall based on security logon events at the Domain Controllers.
Navigate to `Configure > Authentication > STAS > Enable Sophos Transparent Authentication Suite > Add new collector` and `Restrict client traffic during identity probe > Yes`.
Refer to the reference section for more information with the configuration.
```

## 2.2 Ensure Encrypted connection is used in connecting external Active Directory and LDAP (Manual)

Level: L1

```text
Navigate to `Configure > Authentication > Servers > Edit or Add` and set `Connection security` with either `SSL/TLS` or `STARTTLS` and `Validate server certificate` is checked.
```

## 3.1 Ensure "Fully Synchronized" High Availability peer is configured (Manual)

Level: L2

```text
HA can be configured in two modes: QuickHA mode and Interactive mode.
In QuickHA mode, Initial device role, Node name and Dedicated HA link is specified on each device.
In Interactive mode, all the settings are specified such as monitored port, keep alive values and the preferred primary device.
Navigate to `Configure > System Services > High Availability > High Availability Status`.
When `Local` and `Peer` devices are shown as `Standalone` or `Faulty`, connection to the auxiliary device could be lost or becomes a faulty node, re-configure HA and sync auxiliary device to a working state.
Navigate to `High Availability Configuration > Select ports to be monitored`. Set the correct interfaces to be monitored.
Configure default value of `Keepalive request interval` to `250` milliseconds and `Keepalive attempts` to `16` attempts or set to optimal setting respectively.
```

## 3.2 Ensure 'Pattern updates' is set to download and install updates every 15 minutes (Automated)

Level: L1

```text
Navigate to `System > Backup & Firmware > Pattern Updates`.
Set `Pattern download/installation > Auto update` to `ON`.
Set the download `Interval` to `Every 15 minutes`.
When the `Pattern` `Last successful update` is not showing `Success`, click `Update pattern now` to download the updates manually.
```

## 3.3 Ensure ‘Hotfix’ is set to ‘Allow Automatic Installation of hotfixes’ (Manual)

Level: L1

```text
Access Sophos CLI `Select Option 4> system hotfix show`.
Verify that `system hotfix show output is Hotfix is enabled`.
```

## 3.4 Ensure Sophos Firewall takes encrypted backup of the configuration and send to designated email address with scheduled frequency (Manual)

Level: L1

```text
Navigate to `System > Backup & Firmware > Backup & Restore > Backup`.
Backup mode is set to either `FTP` or `Email`.
When `Backup mode` is set to `FTP`, configure `FTP server IP`, `Username` or `FTP password`.
When `Backup mode` is set to `Email`, configure `Email Address` to the administrators' email address.
`Frequency` is set to `Daily, Weekly or Monthly`.
Set strong `Encryption password` and ensure that encrypted backup can be sent successfully. Store the `Encryption password` in secure location for future recovery.
```

## 3.5 Ensure No Expired Subscription Licenses (Manual)

Level: L1

```text
Navigate to `System > Administration > Licensing`.
Under `Module subscription details` and click `Synchronize` to connect to the licensing server to get latest subscription details. Or contact Sophos immediately to renew the expired licenses.
```

## 3.6 Ensure Site-to-Site IPSec VPN is not configured with "Aggressive Mode" (Manual)

Level: L2

```text
Navigate to `System > Profiles > IPsec profiles`.
Remove any active `IPsec Profiles` configured with `Key exchange` `IKEv1` and `Authentication mode` `Aggressive mode` and replace with `IKEv2` or `Main mode`.
```

## 3.7 Ensure Logging is enabled on firewall rules and configured to send logs to the external syslog server (Manual)

Level: L2

```text
Navigate to `Protect > Rules and policies`.
Set `Log firewall traffic` is checked for configured firewall rules. Navigate to `Configure > System services > Log settings`.
Configure external syslog server and set to send system, security events to external syslog server.
Navigate to 'Monitor & Analyze > Diagnostics > Tools > Troubleshooting logs and Consolidated troubleshooting report'
You can download individual log files or download a consolidated log file. Sophos Firewall helps you record the changes administrators make on the web admin console or CLI, via the configuration-audit.logs
Navigate to 'Monitor & Analyze > Diagnostics > Tools > Troubleshooting logs > configuration-audit.log'
```

## 4.1 Ensure 'Sophos X-Ops threat feeds (Advanced threat protection)' is set to ‘Enabled’ and Policy is set to ‘Log and drop’ (Manual)

Level: L2

```text
Navigate to `Advanced threat response > Sophos X-Ops threat feeds (Advanced threat protection) > Sophos X-Ops threat feeds`.
Enable Sophos X-Ops threat feeds
Set the action to `Log and drop`.
Remove unnecessary exemption from network and threat exceptions.
```

## 4.2 Ensure Zero-day protection is enabled at the firewall rule for web protection and does not exclude any file type from zero-day protection analysis (Manual)

Level: L2

```text
Navigate to `Protect > Rules and policies > Firewall rules` existing firewall rule with allowed outbound traffic and configure `Security features > Web filtering > Malware and content scanning > Scan HTTP and decrypted HTTPS`, `Use Zero-day protection` and `Scan FTP for malware` is checked.
Navigate to `Monitor & Analyze > Zero-day protection > Protection Settings` and remove file type exceptions from `Exclude file types`.
```

## 4.3 Ensure Zero-day protection is enabled for Email Protection and set to MTA mode (Manual)

Level: L2

```text
This configuration option is only applicable when the device is configured with `MTA mode` and set `Sophos` as primary malware scanning engine. Navigate to `Protect > Email`. Verify the existing SMTP policy and set `Malware protection > Scanning > Single anti-virus( this set the scan engine to Sophos) is set and Selected antivirus action` to `Drop`. Email attachment successfully verified by antivirus engine as malicious should be set to `Drop`.
`Quarantine unscannable content` is checked to prevent files with multiple layers of compression and password protected archives files that cannot be scanned by antivirus engine should be `quarantined`.
Set `Use zero-day protection` is checked
```

## 4.4 Ensure Synchronized Security Heartbeat is enforced on Firewall Rules (Manual)

Level: L2

```text
Navigate to `System > Sophos Central > Register   .
Register Sophos Firewall to Sophos Central, set `Security Heartbeat` to `ON`. Navigate to `Protect > Rules and Policies`.
Filter `Rule type > Network` and `User`, filter `source zone > LAN` and `DMZ`.
Navigate to configured firewall rule with `Configure Synchronized Security Heartbeat`.
Set `Minimum source HB permitted` to `Green` or `Yellow`.
If the rule is configured to allow Egress traffic with Sophos Endpoints are connecting resources on `WAN` zone, set `Minimum source HB permitted` to either `Green` or `Yellow` for tighter security control.
If the rule is configured to allow traffic between `LAN` to `DMZ` zones with communication between Sophos protected Endpoints and Server, configure additional control with setting both `Minimum source HB permitted` and `Minimum destination HB permitted` to either `Green` or `Yellow`.
```

## 4.5 Ensure MDR Threat Feeds is enabled (Manual)

Level: L2

```text
Navigate to Protect > Active threat response > MDR threat feeds
Enable 'MDR threat feeds'
Select the Action 'Log Only' or 'Log and drop'
Log only: Only logs the threats.
Log and drop: Logs and blocks threats.
```

## 4.6 Ensure Third-party Threat Feeds is enabled (Manual)

Level: L2

```text
Navigate to Protect > Active threat response > Third-party feeds > Add Select the Action either 'Block' or 'Monitor'
Indicator type from 'IPv4 address' , 'Domain'  or 'URL'
Enter the 'External URL' where the threat feed file is hosted.
Under ' Authorization' select the authentication type to authorize the threat feed update.
Select 'Validate server certificate' if you want to validate the server certificate
Select the polling interval to synchronize the threat feed.
Click on 'Test Connection' to test the connection and then Save the configuration.
```

## 4.7 Ensure NDR Essentials is enabled and configured (Manual)

Level: L2

Navigate to Protect \> Active threat response \> NDR Essentials.
Turn 'ON' NDR Essentials.
Interfaces \> Select an 'Interface' so that NDR Essentials can identify new IoCs from the
traffic flowing through them.
Select the 'Data center location' to which the traffic is sent for analysis. The default
option is 'Let's Sophos Decide'.
Select the traffic's 'Minimum threat score' at which the firewall detects and logs threats.
The default setting is High risk (Score 9 and 10) - Recommended
Under Actions, the option is set to Log threats, because NDR Essentials currently only
detects and logs threats.
Click on Apply

## 5.1 Ensure Web Policy is configured to block inappropriate URLs, Malware and content scanning is configured correctly. (Manual)

Level: L2

```text
Navigate to `Protect > Web`
Set the web policy to block categories with `objectionable classification` and change the status to `ON`.
Within the web policy set the `Enable logging and reporting`.
Navigate to `Protect > Web > General settings > Protection > Malware and content scanning`
Action on `malware scan failure` is set to `Block(best protection)`.
Enable `Block potentially unwanted applications`.
Navigate to `Protect > Web > Exceptions`
Remove/edit `exceptions` with `URL patterns, website categories and destination IP address (website address)` that could reduce security effectiveness to the `source IP address (end-users' address)`.
```

## 5.2 Ensure SSL/TLS inspection rules is enabled to all relevant firewall policies (Manual)

Level: L2

```text
Navigate to `Rules and policies > SSL/TLS inspection rules > SSL/TLS inspection settings`.
Set `Non-decryptable traffic > SSL 2.0 and SSL 3.0` to `Reject` or `Drop`. Set `SSL compression` to `Reject` or `Drop`.
Set `When SSL/TLS connections exceed limit` to `Drop` or `Reject`.
Set `TLS 1.3 decryption` to `Decrypt as 1.3`.
Set `Advanced settings > SSL/TLS engine` to `Enabled`.
Navigate to configured `SSL/TLS inspection rule` and set the `Action` to `Decrypt` and `Log connections` is checked. Set the rule position to above rules configured with `Action` set to `Don't decrypt`.
Navigate to the configured Firewall rules. Set `Scan HTTP and decrypted HTTPS` and `Use zero-day protection` is checked.
```

## 5.3 Ensure Application filter is set to block high risk (Risk Level 4 and 5) applications (Manual)

Level: L2

```text
Navigate to `Rules and policies > Firewall rules`.
Set the configured outgoing firewall rules with `Identify and control applications (App control)` to `Block high risk (Risk Level 4 and 5) apps`.
```

## 5.4 Ensure Intrusion Prevention(IPS) policy is configured on active firewall rules (Manual)

Level: L2

```text
Navigate to 'Protect > Intrusion prevention > IPS policies > Enable IPS protection'
Navigate to `Rules and policies > Firewall rules`.
Navigate to configured firewall rules. Set `Detect and prevent exploits (IPS)` with appropriate IPS rule based on the direction of the traffic. Configure IPS policy with generalpolicy, lantowan_strict, lantowan_general, dmzpolicy, LAN TO WAN, LAN TO DMZ, WAN TO DMZ, WAN TO LAN, DMZ TO WAN, DMZ TO LAN or “custom IPS rule”.
Set IPS rule with client-side exploitation protection policy for user network with outgoing allowed. And similar policy with server side protection for any incoming firewall rules from WAN zone.
```

## 5.5 Ensure Web Application Firewall (WAF) is configured with appropriate protection policies in all the WAF rules in use (Manual)

Level: L2

```text
Navigate to `Protect > Web server > General settings > SlowHTTP protection settings`.
Set `Time-out for request headers` to `ON`.
Set the minimum amount of time to receive a request `Soft limit` to optimal configuration. Default setting is `10`.
Set the maximum amount of time to receive the request header `Hard limit` to optimal configuration. Default setting is `30`.
Set the amount of data, in bytes, to extend the time-out set by the soft limit. Every time the rate is exceeded, the soft limit is increased by one second. The default extension rate is `5000`.
Set `TLS version settings > TLS version` to TLS 1.2. Select the minimum TLS version that is allowed to connect to the WAF. Note that if TLS version 1.2 is selected, clients like Microsoft Internet Explorer 8 or earlier and those running on Window XP won’t be able to connect to the WAF.
Navigate to the configure WAF rules `Rules and policies > Firewall rules`, filter `Rule type > WAF`. Under `Advanced > Protection > edit protection policy` set  `Mode` to `Reject`.
Set `Cookie signing` to `ON`.
Set `Static URL hardening` to `ON` with specify the URLs you want to serve. Note that this feature isn’t effective for dynamic URLs created by the client, for example, using JavaScript.
Set `Form hardening` to `ON`.
Set `Antivirus` to `ON` with scanning `Mode` to either `Sophos` or `Dual scan`. And Direction of the scanning is set to `Uploads and Downloads`.
Set `Block unscannable content` to `ON`.
Set `Block clients with bad reputation` to `ON`.
Set `Common threat filter` to `ON`. Remove these rule IDs (901100,901110,949100,949190,949110,959100,980100,980110,980120,980130,980140) added to the Skip filter rules.
Set `Application attacks` to enable.
Set `SQL injection attacks` to enable.
Set `XSS attacks` to enable.
Set `Protocol enforcement` to enable.
Set `Scanner detection` to enable.
Set `Data leakage` to enable.
Verify that 'HTTP Strict Transport Security' is checked to make sure your site is accessed using only HTTPS.
Enable 'MIME-type sniffing protection' to instruct the browser to use the MIME type indicated in the web server's response
Within the configured firewall rule with WAF verify that Intrusion prevention is set to either `WAN TO LAN` or `WAN TO DMZ` or custom IPS rule with target server platform.
To Enforce MFA for WAF-protected web servers
Navigate to ' Configure ' > ' Authentication '> 'Multi-factor Authentication ' > 'MFA Settings' > Select 'All users ' or 'Specific users and groups'
Turn 'ON' Generate OTP token with next sign-in if Users must use an authentication application for generating passcodes OR Keep if 'OFF' if users must use hardware token.
Enable Require MFA for 'Web application firewall'
In the authentication policy where MFA needs to be enforced. Navigate to 'Protect' > 'Web Server' > ' Authentication Policies ' > Edit the policy to set the client Mode to 'Form' and select an 'Authentication template' and 'Users or groups'.
In the WAF rule to enforce MFA, select the Web Server and Authentication policy
```

## 5.6 Ensure Email protection is configured with appropriate protection policies (Manual)

Level: L2

```text
Navigate to `Protect > Email > General settings`. Set the appropriate `SMTP deployment mode` to `MTA mode` when possible. `legacy mode` is not compatible with Zero-day protection for Email and reduce the security effectiveness. Navigate to `SMTP settings`.
Set `Reject based on IP reputation` to Enable. Sophos Firewall checks the sender's IP reputation before the spam checks specified in the SMTP policy. Set `SMTP DoS settings` to Enable. Sophos Firewall protects the network from SMTP denial-of-service attacks.
Navigate to `SMTP TLS configuration`. Set `Disable legacy TLS protocols` to Enable. To overcome TLS vulnerabilities, it is recommended to turn off legacy TLS protocols.
Navigate to `POP and IMAP TLS configuration`. Set `Disable legacy TLS protocols` to Enable.
Navigate to `Malware protection`. Set `Primary antivirus engine` to `Sophos`. If `Avira` is selected Sophos Firewall will turn off Zero-day protection in SMTP policies with single antivirus scan.
Navigate to `DKIM verification`. Set `DKIM verification` to `ON` and `DKIM verification failed`, `Invalid DKIM signature`, `No DKIM signature found` are set to `Quarantine` or `Reject`. With DKIM the firewall validates the source domain name and message integrity through cryptographic authentication, preventing email spoofing. DKIM verification is applied to inbound emails. Note that Sophos Firewall quarantines DKIM-signed emails that use RSA SHA-1 or have key length less than 1024 or more than 2048 bits.
Navigate to `Protect > Email > Relay settings > Host based relay`. Remove `ANY` from the `allow relay from hosts/networks`. Adding `ANY` will result in an open relay, allowing anyone on the internet to send emails through Sophos Firewall. Set only the specified host or enable authenticated relay. Navigate to `Protect > Email > Policy & exceptions`. Set the configured SMTP policy `Malware protection > Selected antivirus action` to `Drop` and `Quarantine unscannable content` is checked and `Use zero-day protection' is enabled.
```

## 5.7 Ensure DoS & Spoof Protection is enabled with the appropriate settings (Manual)

Level: L1

```text
Navigate to `Protect > Intrusion Prevention > DoS & Spoof Protection`
Set `Enable spoof prevention` is checked on LAN and DMZ zones.
Under DoS settings > Set `Apply Flag` is checked on `SYN flood`, `UDP flood`, `TCP flood`, `ICMP/ICMPv6` flood on both Source and Destination.
Under DoS settings > Set `Apply Flag` is checked on `Dropped source routed packets`, `Disable ICMP/ICMPv6 redirect packet`, `ARP hardening` on Destination.
Validate `DoS bypass rule` is not added with wide range of source or destination networks that will reduce integrity of overall DoS protection.
```

## 5.8 Ensure Firewall Rules with SMB, Netbios, RDP and other unencrypted protocols should not be directly accessible from WAN Zone (Manual)

Level: L1

```text
Navigate to `Rules and policies > Firewall rules`.
Disable or only allow with specific source IP address in `Firewall rules` with `Source zone` `WAN` with service ports `TCP/UDP 445,137-139,3389,21,79,23,113,135,513,389,1433,5800,5900`. When absolute necessary to allow access from Internet, consider the use of VPN.
```

## 5.9 Ensure Wireless Protection is configured with secure configuration (Manual)

Level: L1

```text
Navigate to `Protect > Wireless > Wireless networks`
Set the existing `Wireless` settings with `Security mode`, either `WPA2 Personal` or `WPA2 Enterprise`.
Under `Advanced settings`
Set `Encryption` to `AES[secure]`
Set `Time-based access` to `Enable` with `Select active time` and configure appropriate schedule to limit the availability.
Set `Client isolation` to `Enabled`.
```

## 5.10 Ensure No Firewall Rules with source `ANY`, service `ANY` and destination `ANY` from `WAN` Zone (Manual)

Level: L1

```text
Navigate to `Protect > Rules and policies > Firewall rules`.
Filter `Destination zone` to `LAN` or `DMZ`.
Remove allowed firewall rules from `WAN` zone with service definition `ANY` to `LAN` or `DMZ` zone with destination network set to `ANY`. Or change the rule to specific source/destination with target service definition.
```

## 5.11 Ensure a Optimal Firewall health check score (Manual)

Level: L2

Navigate to ' Monitor & Analyze' \> 'Firewall Health check'
Policy compliance shows you the Compliant and Non-compliant status.
It shows Compliant or Non-Compliant Status for Individual Policies.
Under 'Action ' for Non-Compliant policy, select ' Fix '. This navigates you to
configuration page for that control.

## 5.12 Ensure Sophos DNS protection is configured (Manual)

Level: L2

To use DNS protection in Sophos Firewall, the firewall should be connected to and
managed by Sophos Central.
There are two parts to configure the DNS protection
1. Sophos Central Configuration.
2. Sophos Firewall configuration.
1.Sophos Central configuration,
Login to Sophos Central Dashboard to which the firewall is registered and managed
from. Navigate to 'My Products' \> 'DNS Protection' \> 'Locations' \> Click on 'Add' \> Enter
the name and description for the location \> In 'IPv4 addresses or FQDNs' \> Add the
firewall WAN Interface IP or the firewall hostname registered with DDNS providers \>
Click on 'Save.'
In Sophos Central, copy the DNS Protection IP addresses; these IP addresses need to
be configured in Sophos Firewall to be use DNS Protection. To copy the DNS
Protection IP address, navigate to 'My Products ' \> ' DNS Protection ' \> ' Installers' \>
Next to IP addresses, click 'Copy.'
2. Sophos Firewall Configuration
Navigate to 'Configure' \> 'Network' \> 'DNS' \> 'DNS Configuration' \> 'IPv4' \> 'Static DNS'
\> In 'DNS 1' enter one of the IP addresses copied from Sophos Central to be used as a
primary DNS Protection Server. \> In 'DNS 2' enter the other IP addresses copied from
Sophos Central to be used as a secondary DNS Protection Server. We recommend you
don't add any other DNS server in DNS 3. If the firewall switches to the third DNS
server, you will lose the protection offered by DNS protection.
Navigate to 'Configure' \> 'Network' \> 'DNS' \> 'DNS Configuration' \> 'IPv6' \> 'Static DNS'
\> Leave DNS 1 , DNS 2, DNS 3 blank
Navigate to 'Configure' \> 'Network' \> 'DNS' \> 'DNS Configuration' \> 'DNS query
configuration' \> Select 'Choose IPv4 DNS Server over IPv6'
Click 'Apply'
Setup network devices to use Sophos Firewall as the DNS resolver. Update the firewall
DHCP Server so that the network devices use the firewall as the DNS resolver.
Navigate to ' Configure ' \> 'Network' \> 'DHCP' \> Under 'Server' select the configured
DHCP server and Click on 'Edit' \> In 'Interface', make note of the selected DHCP
Interface's IP address \> 'DNS Server' \> Unselect 'Use device's DNS settings' \> 'Primary
DNS' , enter the IP address of the DHCP interface noted in the above \> 'Secondary
DNS', enter the Public IP address of the DNS protection obtained from Sophos Central
in the above step \> Click 'Save' Repeat these stpes for all the configured DHCP servers
in the firewall
