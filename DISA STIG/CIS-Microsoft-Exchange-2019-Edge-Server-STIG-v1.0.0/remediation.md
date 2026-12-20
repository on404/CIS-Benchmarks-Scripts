# Remediation steps - CIS Microsoft Exchange 2019 Edge Server STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 EX19-ED-000006 SchUseStrongCrypto must be enabled. (Manual)

Level: CAT II

In a PowerShell window with elevated privileges, run the following commands:

```text
reg add HKLM\SOFTWARE\Microsoft\.NetFramework\v4.0.30319 /v "SchUseStrongCrypto" /t REG_DWORD /d 1
reg add HKLM\SOFTWARE\WoW6432Node\Microsoft\.NetFramework\v4.0.30319 /v "SchUseStrongCrypto" /t REG_DWORD /d 1
```

This will create the value within the necessary key and set the data to 1.

## 1.2 EX19-ED-000016 Exchange servers must use approved DOD certificates. (Manual)

Level: CAT II

Remove the non-DOD certificate and import the correct DOD certificates.

## 1.3 EX19-ED-000017 Exchange must have accepted domains configured. (Manual)

Level: CAT II

Update the EDSP.
Open the Exchange Management Shell and enter the following command:

```text
Set-AcceptedDomain -Identity <'IdentityName'> -MakeDefault $true
```

Note: The \<IdentityName\> value must be in quotes.

## 1.4 EX19-ED-000019 Exchange external Receive connectors must be domain secure-enabled. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:

```text
Set-ReceiveConnector -Identity <'IdentityName'> -DomainSecureEnabled $true
```

Note: The \<IdentityName\> value must be in quotes.
Repeat the procedures for each receive connector.

## 1.5 EX19-ED-000026 The Exchange email diagnostic log level must be set to the lowest level. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:

```text
Set-EventLogLevel -Identity <'IdentityName\EventlogName'> -Level Lowest
```

Note: The \<IdentityName\EventlogName\> value must be in quotes.

## 1.6 EX19-ED-000027 Exchange connectivity logging must be enabled. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:

```text
Set-TransportService -Identity <'IdentityName'> -ConnectivityLogEnabled $true
```

Note: The \<IdentityName\> value must be in quotes.

## 1.7 EX19-ED-000040 Exchange queue monitoring must be configured with threshold and action. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:
perfmon
In the left pane, navigate to Performance \>\> Data Collector Sets \>\> User Defined.
In left pane, right-click User Defined \>\> New \>\> Data Collector Set and configure the
system to use the data collection set for monitoring the queues.

## 1.8 EX19-ED-000034 Exchange message tracking logging must be enabled. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:

```text
Set-Transportservice <IdentityName> -MessageTrackingLogEnabled $true
```

Note: The \<IdentityName\> value must be in quotes.

## 1.9 EX19-ED-000044 Exchange audit data must be protected against unauthorized access (read access). (Manual)

Level: CAT II

Update the EDSP to reflect the authorized groups or users that should have read
access to the audit data.
Restrict any unauthorized groups' or users' read access to the audit logs.

## 1.10 EX19-ED-000045 Exchange audit data must be protected against unauthorized access for modification. (Manual)

Level: CAT II

Update the EDSP to reflect the authorized groups or users that should have modify
permissions to the audit data.
Restrict any unauthorized groups' or users' modify permissions for the audit logs.

## 1.11 EX19-ED-000046 Exchange audit data must be protected against unauthorized access for deletion. (Manual)

Level: CAT II

Update the EDSP to reflect the authorized groups or users that should have delete
permissions for the audit data.
Restrict any unauthorized groups' or users' delete permissions for the audit logs.

## 1.12 EX19-ED-000050 Exchange audit data must be on separate partitions. (Manual)

Level: CAT II

Update the EDSP.
Configure the audit log location to be on a partition drive separate from the application.

## 1.13 EX19-ED-000053 Exchange local machine policy must require signed scripts. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:

```text
Set-ExecutionPolicy RemoteSigned
```

## 1.14 EX19-ED-000055 Exchange must not send customer experience reports to Microsoft. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:

```text
Set-OrganizationConfig -CustomerFeedbackEnabled $false
```

Note: This can be done during initial installation of Exchange.

## 1.15 EX19-ED-000056 Exchange Send Fatal Errors to Microsoft must be disabled. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:

```text
Set-ExchangeServer -Identity <'IdentityName'> -ErrorReportingEnabled $false
```

Note: The \<IdentityName\> value must be in quotes.
Repeat the procedure for each identity.

## 1.16 EX19-ED-000094 Exchange queue database must reside on a dedicated partition. (Manual)

Level: CAT II

It is recommended to follow the instructions found in the following documentation:
https://learn.microsoft.com/en-us/exchange/mail-flow/queues/relocate-queue-
database?view=exchserver-2019
Set aside time for maintenance before correcting the issue, as this will affect mail flow
through the Edge role on that server.
Open an Exchange Management Shell and use the automated script (shipped with
Exchange) to move the queue database and its existing files to the new destination.
The following parameters must be answered to successfully complete the move:
-queueDatabasePath #New destination for the Queue Database. If destination does not
exist, the script will create it with the appropriate permissions.
-queueDatabaseLoggingPath #New destination for the Queue Database Logs. If
destination does not exist, the script will create it with the appropriate permissions.
-ipFilterDatabasePath #New destination for the IP filtering Database. If the destination
does not exist, the script will create it with the appropriate permissions.
-ipFilterDatabaseLoggingPath #New destination for the IP filtering Database Logs. If the
destination does not exist, the script will create it with the appropriate permissions.
-temporaryStorage #This will be the path that the script moves the old version of the
EdgeTransport.exe.config. The new version will have the updated path.
Note: Always back up the configuration file as CUs will overwrite any added custom
configuration.

## 1.17 EX19-ED-000095 Exchange internet-facing send connectors must specify a Smart Host. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:

```text
Set-SendConnector <'IdentityName'> -SmartHosts <'IP Address of Smart Host'> -DNSRoutingEnabled $false
```

Note: The \<IdentityName\> value must be in quotes.
Repeat the procedure for each send connector.

## 1.18 EX19-ED-000098 Exchange internal send connectors must use domain security (mutual authentication Transport Layer Security). (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:

```text
Set-SendConnector <'IdentityName'> -DomainSecureEnabled $true
```

Note: The \<IdentityName\> value must be in quotes.
Repeat the procedure for each send connector.

## 1.19 EX19-ED-000099 Exchange internet-facing receive connectors must offer Transport Layer Security (TLS) before using basic authentication. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:

```text
Set-ReceiveConnector -Identity <'IdentityName'> -AuthMechanism 'Tls, BasicAuth, BasicAuthRequireTLS'
```

Note: The \<IdentityName\> value must be in quotes.
Example only for the Identity: \<ServerName\>\Frontend \<ServerName\>
Repeat the procedure for each receive connector.

## 1.20 EX19-ED-000109 More than one Edge server must be deployed. (Manual)

Level: CAT II

At a minimum, a second server must be deployed and subscribed to.

## 1.21 EX19-ED-000110 Exchange Outbound Connection Timeout must be 10 minutes or less. (Manual)

Level: CAT II

Update the EDSP to reflect the Connection Timeout value.
Open the Exchange Management Shell and enter the following command:

```text
Set-SendConnector -Identity <'IdentityName'> -ConnectionInactivityTimeOut 00:10:00
```

Note: The \<IdentityName\> value must be in quotes.
or
The value as identified by the EDSP that has obtained a signoff with risk acceptance.
Repeat the procedure for each send connector.

## 1.22 EX19-ED-000111 Exchange Outbound Connection limit per Domain Count must be controlled. (Manual)

Level: CAT II

Update the EDSP to reflect the value for Maximum Domain Connections.
Open the Exchange Management Shell and enter the following command:

```text
Set-TransportService -Identity <'IdentityName'> -MaxPerDomainOutboundConnections 20
```

Note: The \<IdentityName\> value must be in quotes.
or
The value as identified by the EDSP that has obtained a signoff with risk acceptance.

## 1.23 EX19-ED-000112 Exchange receive connector maximum hop count must be 60. (Manual)

Level: CAT II

Update the EDSP to reflect the value for receive connectors.
Open the Exchange Management Shell and enter the following command:

```text
Set-ReceiveConnector -Identity <'IdentityName'> -MaxHopCount 60
```

Note: The \<IdentityName\> value must be in quotes.
or
The value as identified by the EDSP that has obtained a signoff with risk acceptance.
Repeat the procedure for each receive connector.

## 1.24 EX19-ED-000113 Exchange receive connectors must control the number of recipients per message. (Manual)

Level: CAT II

Update the EDSP to reflect the Maximum Recipients per Message value.
Open the Exchange Management Shell and enter the following command:

```text
Set-ReceiveConnector -Identity <'IdentityName'> -MaxRecipientsPerMessage 5000
```

Note: The \<IdentityName\> value must be in quotes.
or
The value as identified by the EDSP that has obtained a signoff with risk acceptance.
Repeat the procedure for each receive connector.

## 1.25 EX19-ED-000114 Exchange send connector connections count must be limited. (Manual)

Level: CAT II

Update the EDSP to reflect the value for SMTP Server Maximum Outbound
Connections.
Open the Exchange Management Shell and enter the following command:

```text
Set-TransportService -Identity <'IdentityName'> -MaxOutboundConnections 1000
```

Note: The \<IdentityName\> value must be in quotes.
or
The value as identified by the EDSP that has obtained a signoff with risk acceptance.

## 1.26 EX19-ED-000115 Exchange message size restrictions must be controlled on Send connectors. (Manual)

Level: CAT II

Update the EDSP to reflect the maximum message send size.
Open the Exchange Management Shell and enter the following command:

```text
Set-SendConnector -Identity <'IdentityName'> -MaxMessageSize <MaxSendSize>
```

Note: The \<IdentityName\> value must be in quotes.
or
The value as identified by the EDSP that has obtained a signoff with risk acceptance.
Repeat the procedure for each send connector.

## 1.27 EX19-ED-000116 Exchange send connectors delivery retries must be controlled. (Manual)

Level: CAT II

Update the EDSP to reflect the value for Transient Failure Retry Count.
Open the Exchange Management Shell and enter the following command:

```text
Set-TransportService -Identity <'IdentityName'> -TransientFailureRetryCount 10
```

Note: The \<IdentityName\> value must be in quotes.
or
The value as identified by the EDSP that has obtained a signoff with risk acceptance.

## 1.28 EX19-ED-000117 Exchange receive connectors must be clearly named. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:

```text
Set-ReceiveConnector -Name <'NewName'> -Identity <'IdentityName'>
```

Note: Both the \<NewName\> and \<IdentityName\> value must be in quotes.
Repeat the procedure for each receive connector.

## 1.29 EX19-ED-000118 Exchange receive connectors must control the number of recipients chunked on a single message. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:

```text
Set-ReceiveConnector -Identity <'IdentityName'> -ChunkingEnabled $true
```

Note: The \<IdentityName\> value must be in quotes.
Repeat the procedure for each receive connector.

## 1.30 EX19-ED-000119 The Exchange internet receive connector connections count must be set to default. (Manual)

Level: CAT II

Update the EDSP to reflect the Maximum Inbound connections value.
Open the Exchange Management Shell and enter the following command:

```text
Set-ReceiveConnector -Identity <'IdentityName'> -MaxInboundConnection 5000
```

Note: The \<IdentityName\> value must be in quotes.
or
The value as identified by the EDSP that has obtained a signoff with risk acceptance.
Repeat the procedure for each receive connector.

## 1.31 EX19-ED-000120 Exchange Message size restrictions must be controlled on receive connectors. (Manual)

Level: CAT II

Update the EDSP to reflect the global maximum message receive size.
Open the Exchange Management Shell and enter the following command:

```text
Set-ReceiveConnector -Identity <'IdentityName'> -MaxMessageSize <'MaxReceiveSize'>
```

Note: The \<IdentityName\> and \<MaxReceiveSize\> values must be in quotes.
or
The value as identified by the EDSP that has obtained a signoff with risk acceptance.

## 1.32 EX19-ED-000122 Active hyperlinks in messages from non .mil domains must be rendered unclickable. (Manual)

Level: CAT II

Update the EDSP to reflect the name of the Transport Agent.
Contact the DISA Enterprise Email Service Desk at disa.tinker.eis.mbx.dod-enterprise-
services-service-desk@mail.mil and request the Agent and installation procedures.
or
Contact DEE Engineering PMO and request the Agent and installation procedures.

## 1.33 EX19-ED-000123 Exchange messages with a blank sender field must be rejected. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:

```text
Set-SenderFilterConfig -Action Reject
```

## 1.34 EX19-ED-000124 Exchange messages with a blank sender field must be filtered. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:

```text
Set-SenderFilterConfig -BlankSenderBlockingEnabled $true
```

## 1.35 EX19-ED-000125 Exchange filtered messages must be archived. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:

```text
Set-ContentFilterConfig -quarantineMailbox <'quarantineMailbox SmtpAddress'>
```

Note: The \<quarantineMailbox SmtpAddress\> value must be in quotes.

## 1.36 EX19-ED-000126 The Exchange sender filter must block unaccepted domains. (Manual)

Level: CAT II

Update the EDSP to reflect the unaccepted domains that are to be blocked.
Open the Exchange Management Shell and enter the following command:
For BlockedDomains:

```text
Set-SenderFilterConfig -BlockedDomains <BlockedDomain>
```

To add additional domains to the list (array):

```text
Set-SenderFilterConfig -BlockedDomains @{add="<blockeddomain2>","<blockeddomain3>","<blockeddomain4>"}
```

Each domain added must be quotes and separated by a comma.
Repeat the procedure for each domain that is to be blocked.
or
For BlockedDomainsAndSubdomains:

```text
Set-SenderFilterConfig -BlockedDomainsAndSubdomains <BlockedDomainAndSubdomain>
```

Same procedure applies for adding multiple domains applies to this filter.
Repeat the procedure for each domain and all of its subdomains that are to be blocked.

## 1.37 EX19-ED-000127 Exchange nonexistent recipients must not be blocked. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:

```text
Set-RecipientFilterConfig -RecipientValidationEnabled $false
```

## 1.38 EX19-ED-000128 The Exchange Sender Reputation filter must be enabled. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:

```text
Set-SenderReputationConfig -Enabled $true
```

## 1.39 EX19-ED-000129 The Exchange Sender Reputation filter must identify the spam block level. (Manual)

Level: CAT II

Update the EDSP to reflect the SrlBlockThreshold size.
Open the Exchange Management Shell and enter the following command:

```text
Set-SenderReputationConfig -SrlBlockThreshold 6
```

or
The value as identified by the EDSP that has obtained a signoff with risk acceptance.

## 1.40 EX19-ED-000131 The Exchange Spam Evaluation filter must be enabled. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:

```text
Set-ContentFilterConfig -Enabled $true
```

## 1.41 EX19-ED-000130 Exchange Attachment filtering must remove undesirable attachments by file type. (Manual)

Level: CAT II

Update the EDSP to reflect the list of undesirable attachment types that should be
stripped.
Open the Exchange Management Shell and enter the following command:

```text
Add-AttachmentFilterEntry -Name <'*.FileExtension'> -Type FileName
```

Repeat the procedure for each undesirable attachment type.

## 1.42 EX19-ED-000132 The Exchange Block List service provider must be identified. (Manual)

Level: CAT II

Update the EDSP to reflect the name and information for the Block List provider.
Open the Exchange Management Shell and enter the following command:

```text
Set-IPBlockListProvider -Name <Provider Name> [Additional optional parameters as required by the service provider]
```

## 1.43 EX19-ED-000133 Exchange messages with a malformed From address must be rejected. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:

```text
Set-SenderIdConfig -SpoofedDomainAction Reject
```

## 1.44 EX19-ED-000134 The Exchange Recipient filter must be enabled. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:

```text
Set-RecipientFilterConfig -Enabled $true
```

## 1.45 EX19-ED-000135 The Exchange tarpitting interval must be set. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:

```text
Set-ReceiveConnector -Identity <'IdentityName'> -TarpitInterval '00:00:05'
```

Note: The \<IdentityName\> value and the Interval must be in quotes.
Repeat the procedures for each Receive connector.

## 1.46 EX19-ED-000136 Exchange internal Receive connectors must not allow anonymous connections. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:

```text
Set-ReceiveConnector -Identity <'IdentityName'> -PermissionGroups 'valid user group(s)'
```

Note: The \<IdentityName\> value and user group(s) must be in quotes.
Example for user groups only: 'ExchangeServers, ExchangeUsers'
Repeat the procedures for each Receive connector.
This is an example only: Set-ReceiveConnector -Identity \<'IdentityName'\> -
PermissionGroups 'ExchangeUsers'

## 1.47 EX19-ED-000137 Exchange Simple Mail Transfer Protocol (SMTP) IP Allow List entries must be empty. (Manual)

Level: CAT II

Update the EDSP to reflect the SMTP Allow List settings.
Open the Exchange Management Shell and enter the following command:
Note: Remove any value(s) that are not identified by the EDSP or have not obtained a
signoff with risk acceptance.

```text
Remove-IPAllowListEntry -Identity <IP Allow List entry ID>
```

## 1.48 EX19-ED-000138 The Exchange Simple Mail Transfer Protocol (SMTP) IP Allow List Connection filter must be enabled. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:

```text
Set-IPAllowListConfig -Enabled $true
```

## 1.49 EX19-ED-000139 The Exchange Simple Mail Transfer Protocol (SMTP) Sender filter must be enabled. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:

```text
Set-SenderFilterConfig -Enabled $true
```

## 1.50 EX19-ED-000140 Exchange must have anti-spam filtering installed. (Manual)

Level: CAT II

Install the anti-Spam module.
Open the Exchange Management Shell and enter the following command:

```text
& $env:ExchangeInstallPath\Scripts\Install-anti-SpamAgents.ps1
```

## 1.51 EX19-ED-000141 Exchange must have anti-spam filtering enabled. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command for any values
that were not set to True:

```text
Set-ContentFilterConfig -Enabled $true
Set-SenderFilterConfig -Enabled $true
Set-SenderIDConfig -Enabled $true
Set-SenderReputationConfig -Enabled $true
```

## 1.52 EX19-ED-000142 Exchange must have anti-spam filtering configured. (Manual)

Level: CAT II

Following vendor best practice guidance, install and configure a DOD approved
scanner.

## 1.53 EX19-ED-000143 Exchange Sender Identification Framework must be enabled. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:

```text
Set-SenderIdConfig -Enable $true
```

## 1.54 EX19-ED-000159 Exchange must limit the Receive connector timeout. (Manual)

Level: CAT II

Update the EDSP, or the applicable documentation.
Open the Exchange Management Shell and enter the following command:

```text
Set-ReceiveConnector -Identity <'IdentityName'> -ConnectionTimeout 00:05:00
```

Note: The \<IdentityName\> value must be in quotes.
or
The value as identified by the EDSP that has obtained a signoff with risk acceptance.
Repeat the procedures for each Receive connector.

## 1.55 EX19-ED-000174 Role-Based Access Control must be defined for privileged and nonprivileged users. (Manual)

Level: CAT II

Update the EDSP and define who should and should not have elevated privileges within
the organization.
Follow the rule of least privilege and ensure that administrators are given just enough
access to complete their job.
Reference document: https://docs.microsoft.com/en-us/exchange/understanding-
management-role-groups-exchange-2013-help?view=exchserver-2019

## 1.56 EX19-ED-000195 The Exchange application directory must be protected from unauthorized access. (Manual)

Level: CAT II

Update the EDSP to reflect the authorized groups and users that have access to the
Exchange application directories.
Navigate to the Exchange application directory and remove or modify the group or user
access permissions.
Note: The default installation directory is \Program Files\Microsoft\Exchange
Server\V15.

## 1.57 EX19-ED-000197 The Exchange software baseline copy must exist. (Manual)

Level: CAT II

Implement an email software baseline process and update the EDSP.

## 1.58 EX19-ED-000198 The Exchange local machine policy must require signed scripts. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:

```text
Set-ExecutionPolicy RemoteSigned
```

## 1.59 EX19-ED-000199 Exchange services must be documented, and unnecessary services must be removed or disabled. (Manual)

Level: CAT II

Update the EDSP with the services required for the system to function.
Navigate to Administrator Tools \>\> Services and disable or remove any services that
are not required.
or
in PowerShell:
Stop-Service -Name ;
Set-Service -Name -StartupType Disabled
Stop and disable services that are not required.

## 1.60 EX19-ED-000224 The Exchange Edge server must point to a trusted list of DNS servers for external and internal resolution. (Manual)

Level: CAT II

Verify in the EDSP or consult with the appropriate personnel who manage which DNS
servers to use for Internal and External DNS resolution.
If a GUID for the External and Internal network adapters are applicable, then gather the
values to populate the appropriate properties with the following commands:

```text
netsh lan show interfaces
```

This will provide the adapters and the GUIDs for each. Identify the external and internal
adapters for the Edge server.
Once gathered, run the following:

```text
Set-TransportService -Identity <name of server> -ExternalDNSAdapterEnabled $true -ExternalDNSAdapterGuid <externalAdapterGUID> -InternalDNSAdapterEnabled $true -InternalDNSAdapterGuid <InternalAdapterGuid>
```

If the "ExternalDNSAdapterEnabled" or InternalDNSAdapterEnabled are set to false,
use the following to set the DNS configuration:

```text
Set-TransportService -Identity  <name of server> -InternalDNSServers @{add="Trusted DNS IP1","Trusted DNS IP2"}
Set-TransportService -Identity  <name of server> -ExternalDNSServers @{add="Trusted DNS IP1","Trusted DNS IP2"}
```

## 1.61 EX19-ED-000231 The Exchange SMTP automated banner response must not reveal server details. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:

```text
Set-ReceiveConnector -Identity <'IdentityName'> -Banner '220 SMTP Server Ready'
```

Note: The \<IdentityName\> and 220 SMTP Server Ready values must be in quotes.

## 1.62 EX19-ED-000230 Exchange software must be installed on a separate partition from the OS. (Manual)

Level: CAT II

Update the EDSP to reflect the directory where Exchange is installed.
Install Exchange on a dedicated application directory or partition separate than that of
the OS.

## 1.63 EX19-ED-000232 Exchange internal Send connectors must use an authentication level. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:

```text
Set-SendConnector -Identity <'IdentityName'> -TlsAuthLevel DomainValidation
```

## 1.64 EX19-ED-000234 Exchange must provide redundancy. (Manual)

Level: CAT I

Update the EDSP to reflect the Exchange servers used for redundancy.
Configure and subscribe to two or more Edge servers for load balancing.

## 1.65 EX19-ED-000235 Exchange internal Receive connectors must require encryption. (Manual)

Level: CAT I

Open the Exchange Management Shell and enter the following command:

```text
Set-ReceiveConnector -Identity <'IdentityName'> -AuthMechanism 'Tls'
```

Note: The \<IdentityName\> value must be in quotes.
Repeat the process for each Receive connector.

## 1.66 EX19-ED-000236 Exchange internal Send connectors must require encryption. (Manual)

Level: CAT I

If using "DomainValidation", open the Exchange Management Shell and enter the
following command:

```text
Set-SendConnector -Identity <'Identity'> -TlsDomain <InternalSMTPDomain> -TlsAuthLevel DomainValidation -RequireTLS $true
```

If using "DomainSecureEnabled", open the Exchange Management Shell and enter the
following command:

```text
Set-SendConnector -Identity <'ReceiveConnector'> -DomainSecureEnabled $true
```

Note:
• To use DomainSecureEnabled, DNSRouting must be set to $true.
• The same domain must also be defined on the corresponding Receive connector
and in the TLSReceiveDomainSecureList attribute of the transport configuration.

## 1.67 EX19-ED-000238 Exchange must render hyperlinks from email sources from non-.mil domains as unclickable. (Manual)

Level: CAT II

Update the EDSP to reflect the name of the Transport Agent.
Contact the DISA Enterprise Email Service Desk at disa.tinker.eis.mbx.dod-enterprise-
services-service-desk@mail.mil and request the Agent and installation procedures.
or
Contact DEE Engineering PMO and request the Agent and installation procedures.

## 1.68 EX19-ED-000244 Exchange must have the most current, approved Cumulative Update (CU) installed. (Manual)

Level: CAT II

Install the most current, approved CU.
