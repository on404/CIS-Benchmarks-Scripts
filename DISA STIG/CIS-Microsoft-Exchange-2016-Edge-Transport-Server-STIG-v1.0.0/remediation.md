# Remediation steps - CIS Microsoft Exchange 2016 Edge Transport Server STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 EX16-ED-000010 Exchange must limit the Receive connector timeout. (Manual)

Level: CAT II

Update the EDSP, or the applicable documentation.
Open the Exchange Management Shell and enter the following command:
Set-ReceiveConnector -Identity \<'IdentityName'\> -ConnectionTimeout 00:05:00
Note: The \<IdentityName\> value must be in single quotes.
or
The value as identified by the EDSP that has obtained a signoff with risk acceptance.
Repeat the procedures for each Receive connector.

## 1.2 EX16-ED-000020 Exchange servers must use approved DoD certificates. (Manual)

Level: CAT II

Remove the non-DoD certificate and import the correct DoD certificates.

## 1.3 EX16-ED-000030 Exchange must have accepted domains configured. (Manual)

Level: CAT II

Update the EDSP.
Open the Exchange Management Shell and enter the following command:
Set-AcceptedDomain -Identity \<'IdentityName'\> -MakeDefault $true
Note: The \<IdentityName\> value must be in single quotes.

## 1.4 EX16-ED-000050 Exchange external Receive connectors must be domain secure-enabled. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:
Set-ReceiveConnector -Identity \<'IdentityName'\> -DomainSecureEnabled $true
Note: The \<IdentityName\> value must be in single quotes.
Repeat the procedures for each receive connector.

## 1.5 EX16-ED-000060 The Exchange email Diagnostic log level must be set to the lowest level. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:
Set-EventLogLevel -Identity \<'IdentityName\EventlogName'\> -Level Lowest
Note: The \<IdentityName\EventlogName\> value must be in single quotes.

## 1.6 EX16-ED-000070 Exchange Connectivity logging must be enabled. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:
Set-TransportService -Identity \<'IdentityName'\> -ConnectivityLogEnabled $true
Note: The \<IdentityName\> value must be in single quotes.

## 1.7 EX16-ED-000080 Exchange Queue monitoring must be configured with threshold and action. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:
perfmon
In the left pane, navigate to Performance \>\> Data Collector Sets \>\> User Defined.
In left pane, right-click on User Defined \>\> New \>\> Data Collector Set and configure the
system to use the data collection set for monitoring the queues.

## 1.8 EX16-ED-000090 Exchange must not send Customer Experience reports to Microsoft. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:
Set-OrganizationConfig -CustomerFeedbackEnabled $false

## 1.9 EX16-ED-000100 Exchange Audit data must be protected against unauthorized access (read access). (Manual)

Level: CAT II

Update the EDSP to reflect the authorized groups or users that should have read
access to the audit data.
Restrict any unauthorized groups' or users' read access to the audit logs.

## 1.10 EX16-ED-000110 Exchange Send Fatal Errors to Microsoft must be disabled. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:
Set-ExchangeServer -Identity \<'IdentityName'\> -ErrorReportingEnabled $false
Note: The \<IdentityName\> value must be in single quotes.
Repeat the procedure for each Identity.

## 1.11 EX16-ED-000120 Exchange audit data must be protected against unauthorized access for modification. (Manual)

Level: CAT II

Update the EDSP to reflect the authorized groups or users that should have modify
permissions to the audit data.
Restrict any unauthorized groups' or users' modify permissions for the audit logs.

## 1.12 EX16-ED-000130 Exchange audit data must be protected against unauthorized access for deletion. (Manual)

Level: CAT II

Update the EDSP to reflect the authorized groups or users that should have delete
permissions for the audit data.
Restrict any unauthorized groups' or users' delete permissions for the audit logs.

## 1.13 EX16-ED-000140 Exchange audit data must be on separate partitions. (Manual)

Level: CAT II

Update the EDSP.
Configure the audit log location to be on a partition drive separate from the application.

## 1.14 EX16-ED-000150 The Exchange local machine policy must require signed scripts. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:
Set-ExecutionPolicy RemoteSigned

## 1.15 EX16-ED-000170 Exchange internal Send connectors must use domain security (mutual authentication Transport Layer Security). (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:
Set-SendConnector \<'IdentityName'\> -DomainSecureEnabled $true
Note: The \<IdentityName\> value must be in single quotes.
Repeat the procedures for each send connector.
The following commands can be executed if smarthosts are used:
Set-SendConnector \<'IdentityName'\> -RequireTLS $true -DNSRoutingEnabled $False -
TlsAuthLevel $DomainValidation

## 1.16 EX16-ED-000160 Exchange Internet-facing Send connectors must specify a Smart Host. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:
Set-SendConnector \<'IdentityName'\> -SmartHosts \<'IP Address of Smart Host'\> -
DNSRoutingEnabled $false
Note: The \<IdentityName\> value must be in single quotes.
Repeat the procedures for each send connector.

## 1.17 EX16-ED-000180 Exchange Internet-facing Receive connectors must offer Transport Layer Security (TLS) before using basic authentication. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:
Set-ReceiveConnector -Identity \<'IdentityName'\> -AuthMechanism 'Tls, BasicAuth,
BasicAuthRequireTLS'
Note: The \<IdentityName\> value must be in single quotes.
Example only for the Identity: \<ServerName\>\Frontend \<ServerName\>
Repeat the procedure for each receive connector.

## 1.18 EX16-ED-000190 Exchange Outbound Connection Timeout must be 10 minutes or less. (Manual)

Level: CAT II

Update the EDSP to reflect the Connection Timeout value.
Open the Exchange Management Shell and enter the following command:
Set-SendConnector -Identity \<'IdentityName'\> -ConnectionInactivityTimeOut 00:10:00
Note: The \<IdentityName\> value must be in single quotes.
or
The value as identified by the EDSP that has obtained a signoff with risk acceptance.
Repeat the procedure for each send connector.

## 1.19 EX16-ED-000200 Exchange Outbound Connection Limit per Domain Count must be controlled. (Manual)

Level: CAT II

Update the EDSP to reflect the value for Maximum Domain Connections.
Open the Exchange Management Shell and enter the following command:
Set-TransportService -Identity \<'IdentityName'\> -MaxPerDomainOutboundConnections
20
Note: The \<IdentityName\> value must be in single quotes.
or
The value as identified by the EDSP that has obtained a signoff with risk acceptance.

## 1.20 EX16-ED-000230 Exchange Send connector connections count must be limited. (Manual)

Level: CAT III

Update the EDSP to reflect the value for SMTP Server Maximum Outbound
Connections.
Open the Exchange Management Shell and enter the following command:
Set-TransportService -Identity \<'IdentityName'\> -MaxOutboundConnections 1000
Note: The \<IdentityName\> value must be in single quotes.
or
The value as identified by the EDSP that has obtained a signoff with risk acceptance.

## 1.21 EX16-ED-000240 Exchange message size restrictions must be controlled on Send connectors. (Manual)

Level: CAT III

Update the EDSP to reflect the maximum message send size.
Open the Exchange Management Shell and enter the following command:
Set-SendConnector -Identity \<'IdentityName'\> -MaxMessageSize \<MaxSendSize\>
Note: The \<IdentityName\> value must be in single quotes.
or
The value as identified by the EDSP that has obtained a signoff with risk acceptance.
Repeat the procedure for each send connector.

## 1.22 EX16-ED-000250 Exchange Send connectors delivery retries must be controlled. (Manual)

Level: CAT III

Update the EDSP to reflect the value for Transient Failure Retry Count.
Open the Exchange Management Shell and enter the following command:
Set-TransportService -Identity \<'IdentityName'\> -TransientFailureRetryCount 10
Note: The \<IdentityName\> value must be in single quotes.
or
The value as identified by the EDSP that has obtained a signoff with risk acceptance.

## 1.23 EX16-ED-000260 Exchange Send connectors must be clearly named. (Manual)

Level: CAT III

Open the Exchange Management Shell and enter the following command:
Set-SendConnector -Name \<'NewName'\> -Identity \<'IdentityName'\>
Note: Both the \<NewName\> and \<IdentityName\> values must be in single quotes.
Repeat the procedure for each send connector.

## 1.24 EX16-ED-000270 Exchange Receive connector Maximum Hop Count must be 60. (Manual)

Level: CAT II

Update the EDSP to reflect the value for Receive connectors.
Open the Exchange Management Shell and enter the following command:
Set-ReceiveConnector -Identity \<'IdentityName'\> -MaxHopCount 60
Note: The \<IdentityName\> value must be in single quotes.
or
The value as identified by the EDSP that has obtained a signoff with risk acceptance.
Repeat the procedure for each receive connector.

## 1.25 EX16-ED-000280 Exchange Receive connectors must be clearly named. (Manual)

Level: CAT III

Open the Exchange Management Shell and enter the following command:
Set-ReceiveConnector -Name \<'NewName'\> -Identity \<'IdentityName'\>
Note: Both the \<NewName\> and \<IdentityName\> value must be in single quotes.
Repeat the procedure for each receive connector.

## 1.26 EX16-ED-000290 Exchange Receive connectors must control the number of recipients chunked on a single message. (Manual)

Level: CAT III

Open the Exchange Management Shell and enter the following command:
Set-ReceiveConnector -Identity \<'IdentityName'\> -ChunkingEnabled $true
Note: The \<IdentityName\> value must be in single quotes.
Repeat the procedure for each receive connector.

## 1.27 EX16-ED-000300 Exchange Receive connectors must control the number of recipients per message. (Manual)

Level: CAT II

Update the EDSP to reflect the Maximum Recipients per Message value.
Open the Exchange Management Shell and enter the following command:
Set-ReceiveConnector -Identity \<'IdentityName'\> -MaxRecipientsPerMessage 5000
Note: The \<IdentityName\> value must be in single quotes.
or
The value as identified by the EDSP that has obtained a signoff with risk acceptance.
Repeat the procedure for each receive connector.

## 1.28 EX16-ED-000310 The Exchange Internet Receive connector connections count must be set to default. (Manual)

Level: CAT III

Update the EDSP to reflect the Maximum Inbound connections value.
Open the Exchange Management Shell and enter the following command:
Set-ReceiveConnector -Identity \<'IdentityName'\> -MaxInboundConnection 5000
Note: The \<IdentityName\> value must be in single quotes.
or
The value as identified by the EDSP that has obtained a signoff with risk acceptance.
Repeat the procedure for each receive connector.

## 1.29 EX16-ED-000320 Exchange Message size restrictions must be controlled on Receive connectors. (Manual)

Level: CAT III

Update the EDSP to reflect the global maximum message receive size.
Open the Exchange Management Shell and enter the following command:
Set-ReceiveConnector -Identity \<'IdentityName'\> -MaxMessageSize
\<'MaxReceiveSize'\>
Note: The \<IdentityName\> and \<MaxReceiveSize\> values must be in single quotes.
or
The value as identified by the EDSP that has obtained a signoff with risk acceptance.

## 1.30 EX16-ED-000330 Exchange messages with a blank sender field must be rejected. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:
Set-SenderFilterConfig -Action Reject

## 1.31 EX16-ED-000340 Exchange messages with a blank sender field must be filtered. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:
Set-SenderFilterConfig -BlankSenderBlockingEnabled $true

## 1.32 EX16-ED-000350 Exchange filtered messages must be archived. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:
Set-ContentFilterConfig -QuarantineMailbox \<'QuarantineMailbox SmtpAddress'\>
Note: The \<QuarantineMailbox SmtpAddress\> value must be in single quotes.

## 1.33 EX16-ED-000360 The Exchange Sender filter must block unaccepted domains. (Manual)

Level: CAT II

Update the EDSP to reflect the unaccepted domains that are to be blocked.
Open the Exchange Management Shell and enter the following command:
For BlockedDomains:
Set-SenderFilterConfig -BlockedDomains \<BlockedDomain\>
Repeat the procedure for each domain that is to be blocked.
or
For BlockedDomainsAndSubdomains:
Set-SenderFilterConfig -BlockedDomainsAndSubdomains
\<BlockedDomainAndSubdomain\>
Repeat the procedure for each domain and all of its subdomains that are to be blocked.

## 1.34 EX16-ED-000370 Exchange nonexistent recipients must not be blocked. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:
Set-RecipientFilterConfig -RecipientValidationEnabled $false

## 1.35 EX16-ED-000380 The Exchange Sender Reputation filter must be enabled. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:
Set-SenderReputationConfig -Enabled $true

## 1.36 EX16-ED-000390 The Exchange Sender Reputation filter must identify the spam block level. (Manual)

Level: CAT II

Update the EDSP to reflect the SrlBlockThreshold size.
Open the Exchange Management Shell and enter the following command:
Set-SenderReputationConfig -SrlBlockThreshold 6
or
The value as identified by the EDSP that has obtained a signoff with risk acceptance.

## 1.37 EX16-ED-000400 Exchange Attachment filtering must remove undesirable attachments by file type. (Manual)

Level: CAT II

Update the EDSP to reflect the list of undesirable attachment types that should be
stripped.
Open the Exchange Management Shell and enter the following command:
Add-AttachmentFilterEntry -Name \<'*.FileExtension'\> -Type FileName
Repeat the procedure for each undesirable attachment type.

## 1.38 EX16-ED-000410 The Exchange Spam Evaluation filter must be enabled. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:
Set-ContentFilterConfig -Enabled $true

## 1.39 EX16-ED-000420 The Exchange Block List service provider must be identified. (Manual)

Level: CAT II

Update the EDSP to reflect the name and information for the Block List provider.
Open the Exchange Management Shell and enter the following command:
Set-IPBlockListProvider -Name \<Provider Name\> [Additional optional parameters as
required by the service provider]

## 1.40 EX16-ED-000430 Exchange messages with a malformed From address must be rejected. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:
Set-SenderIdConfig -SpoofedDomainAction Reject

## 1.41 EX16-ED-000470 The Exchange Recipient filter must be enabled. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:
Set-RecipientFilterConfig -Enabled $true

## 1.42 EX16-ED-000480 The Exchange tarpitting interval must be set. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:
Set-ReceiveConnector -Identity \<'IdentityName'\> -TarpitInterval '00:00:05'
Note: The \<IdentityName\> value and the Interval must be in single quotes.
Repeat the procedures for each Receive connector.

## 1.43 EX16-ED-000490 Exchange internal Receive connectors must not allow anonymous connections. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:
Set-ReceiveConnector -Identity \<'IdentityName'\> -PermissionGroups 'valid user
group(s)'
Note: The \<IdentityName\> value and user group(s) must be in single quotes.
Example for user groups only: 'ExchangeServers, ExchangeUsers'
Repeat the procedures for each Receive connector.
This is an Example only: Set-ReceiveConnector -Identity \<'IdentityName'\> -
PermissionGroups 'ExchangeUsers'

## 1.44 EX16-ED-000500 Exchange Simple Mail Transfer Protocol (SMTP) IP Allow List entries must be empty. (Manual)

Level: CAT II

Update the EDSP to reflect the SMTP allow list settings.
Open the Exchange Management Shell and enter the following command:
Note: Remove any value(s) that are not identified by the EDSP or have not obtained a
signoff with risk acceptance.
Remove-IPAllowListEntry -Identity \<IP Allow List entry ID\>

## 1.45 EX16-ED-000510 The Exchange Simple Mail Transfer Protocol (SMTP) IP Allow List Connection filter must be enabled. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:
Set-IPAllowListConfig -Enabled $true

## 1.46 EX16-ED-000520 The Exchange Simple Mail Transfer Protocol (SMTP) Sender filter must be enabled. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:
Set-SenderFilterConfig -Enabled $true

## 1.47 EX16-ED-000530 Exchange must have antispam filtering installed. (Manual)

Level: CAT II

Install the AntiSpam module.
Open the Exchange Management Shell and enter the following command:
& $env:ExchangeInstallPath\Scripts\Install-AntiSpamAgents.ps1

## 1.48 EX16-ED-000540 Exchange must have antispam filtering enabled. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command for any values
that were not set to True:
Set-ContentFilterConfig -Enabled $true
Set-SenderFilterConfig -Enabled $true
Set-SenderIDConfig -Enabled $true
Set-SenderReputationConfig -Enabled $true

## 1.49 EX16-ED-000550 Exchange must have antispam filtering configured. (Manual)

Level: CAT II

Following vendor best practice guidance, install and configure a DoD approved scanner.

## 1.50 EX16-ED-000560 Exchange Sender Identification Framework must be enabled. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:
Set-SenderIdConfig -Enable $true

## 1.51 EX16-ED-000570 Exchange must render hyperlinks from email sources from non-.mil domains as unclickable. (Manual)

Level: CAT I

Update the EDSP to reflect the name of the Transport Agent.
Contact the DISA Enterprise Email Service Desk at disa.tinker.eis.mbx.dod-enterprise-
services-service-desk@mail.mil and request the Agent and installation procedures.
or
Contact DEE Engineering PMO and request the Agent and installation procedures.

## 1.52 EX16-ED-000580 The Exchange application directory must be protected from unauthorized access. (Manual)

Level: CAT II

Update the EDSP to reflect the authorized groups and users that have access to the
Exchange application directories.
Navigate to the Exchange application directory and remove or modify the group or user
access permissions.
Note: The default installation directory is \Program Files\Microsoft\Exchange
Server\V15.

## 1.53 EX16-ED-000590 The Exchange software baseline copy must exist. (Manual)

Level: CAT II

Implement an email software baseline process and update the EDSP.

## 1.54 EX16-ED-000610 Exchange services must be documented and unnecessary services must be removed or disabled. (Manual)

Level: CAT II

Update the EDSP with the services required for the system to function.
Navigate to Administrator Tools \>\> Services and disable or remove any services that
are not required.

## 1.55 EX16-ED-000620 Exchange software must be installed on a separate partition from the OS. (Manual)

Level: CAT II

Update the EDSP to reflect the directory where Exchange is installed.
Install Exchange on a dedicated application directory or partition separate than that of
the OS.

## 1.56 EX16-ED-000630 The Exchange SMTP automated banner response must not reveal server details. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:
Set-ReceiveConnector -Identity \<'IdentityName'\> -Banner '220 SMTP Server Ready'
Note: The \<IdentityName\> and 220 SMTP Server Ready values must be in single
quotes.

## 1.57 EX16-ED-000660 Exchange must provide redundancy. (Manual)

Level: CAT I

Update the EDSP to reflect the Exchange servers used for redundancy.
Configure two or more Edge servers for load balancing.

## 1.58 EX16-ED-000670 Exchange internal Send connectors must use an authentication level. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:
Set-SendConnector -Identity \<'IdentityName'\> -TlsAuthLevel DomainValidation

## 1.59 EX16-ED-000680 Exchange internal Receive connectors must require encryption. (Manual)

Level: CAT I

Open the Exchange Management Shell and enter the following command:
Set-ReceiveConnector -Identity \<'IdentityName'\> -AuthMechanism 'Tls'
Note: The \<IdentityName\> value must be in single quotes.
Repeat the process for each Receive connector.

## 1.60 EX16-ED-000690 Exchange internal Send connectors must require encryption. (Manual)

Level: CAT I

Open the Exchange Management Shell and enter the following command:
Set-SendConnector -Identity \<'IdentityName'\> -TlsDomain \<'SMTP Domain'\>
Set-SendConnector -Identity \<'ReceiveConnector'\> -DomainSecureEnabled 'True'
Note: The SMTP Domain is the internal SMTP domain within the organization.
The following commands can be executed if smarthosts are used:
Set-SendConnector \<'IdentityName'\> -RequireTLS $true -TlsAuthLevel
$DomainValidation

## 1.61 EX16-ED-000700 Exchange must have the most current, approved service pack installed. (Manual)

Level: CAT II

Install the most current, approved service pack.

## 1.62 EX16-ED-000720 The application must configure malicious code protection mechanisms to perform periodic scans of the information system every seven days. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:
& env:ExchangeInstallPath\Scripts\Disable-Antimalwarescanning.ps1

## 1.63 EX16-ED-000730 The application must configure malicious code protection mechanisms to perform periodic scans of the information system every seven days. (Manual)

Level: CAT II

Following vendor best practice guidance, install and configure a third-party malicious
code protection application.

## 1.64 EX16-ED-000750 The application must be configured to block and quarantine malicious code upon detection, then send an immediate alert to appropriate individuals. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:
& env:ExchangeInstallPath\Scripts\Disable-Antimalwarescanning.ps1

## 1.65 EX16-ED-000760 The application must be configured to block and quarantine malicious code upon detection, then send an immediate alert to appropriate individuals. (Manual)

Level: CAT II

Following vendor best practice guidance, install and configure a third-party malicious
code protection application.

## 1.66 EX16-ED-002400 The application must update malicious code protection mechanisms whenever new releases are available in accordance with organizational configuration management policy and procedures. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:
& env:ExchangeInstallPath\Scripts\Disable-Antimalwarescanning.ps1

## 1.67 EX16-ED-002410 The application must update malicious code protection mechanisms whenever new releases are available in accordance with organizational configuration management policy and procedures. (Manual)

Level: CAT II

Following vendor best practice guidance, install and configure a third-party malicious
code protection application.

## 1.68 EX16-ED-003010 The applications built-in Malware Agent must be disabled. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:
& env:ExchangeInstallPath\Scripts\Disable-Antimalwarescanning.ps1
