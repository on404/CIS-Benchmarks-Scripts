# Remediation steps - CIS Microsoft Exchange 2016 Mailbox Server STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 EX16-MB-000010 Exchange must have Administrator audit logging enabled. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:
Set-AdminAuditLogConfig -AdminAuditLogEnabled $true

## 1.2 EX16-MB-000020 Exchange servers must use approved DoD certificates. (Manual)

Level: CAT II

Remove the non-DoD certificate and import the correct DoD certificates.

## 1.3 EX16-MB-000030 Exchange auto-forwarding email to remote domains must be disabled or restricted. (Manual)

Level: CAT II

Non-Enterprise Mail Fix Text:
Open the Exchange Management Shell and enter the following command:
Set-RemoteDomain -Identity \<'IdentityName'\> -AutoForwardEnabled $false
Note: The \<IdentityName\> value must be in single quotes.
Enterprise Mail Fix Text:
New-RemoteDomain -Name \<NewRemoteDomainName\> -DomainName \<SMTP
Address\>
Note: \<NewRemoteDomainName\> must either be a .mil or .gov domain.
Set-RemoteDomain -Identity \<'RemoteDomainIdentity'\> -AutoForwardEnabled $true
Note: The \<RemoteDomainIdentity\> value must be in single quotes.

## 1.4 EX16-MB-000040 Exchange Connectivity logging must be enabled. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:
Set-TransportService -Identity \<'IdentityName'\> -ConnectivityLogEnabled $true
Note: The \<IdentityName\> value must be in single quotes.

## 1.5 EX16-MB-000050 The Exchange Email Diagnostic log level must be set to the lowest level. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:
Set-EventLogLevel -Identity \<'IdentityName\EventlogName'\> -Level Lowest
Note: The \<IdentityName\EventlogName\> value must be in single quotes.

## 1.6 EX16-MB-000060 Exchange Audit record parameters must be set. (Manual)

Level: CAT III

Open the Exchange Management Shell and enter the following command:
Set-AdminAuditLogConfig -AdminAuditLogParameters *

## 1.7 EX16-MB-000070 Exchange Circular Logging must be disabled. (Manual)

Level: CAT III

Open the Exchange Management Shell and enter the following command:
Set-MailboxDatabase -Identity \<'IdentityName'\> -CircularLoggingEnabled $false
Note: The \<IdentityName\> value must be in single quotes.

## 1.8 EX16-MB-000080 Exchange Email Subject Line logging must be disabled. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:
Set-Transportservice -MessageTrackingLogSubjectLoggingEnabled $False

## 1.9 EX16-MB-000090 Exchange Message Tracking Logging must be enabled. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:
Set-Transportservice \<IdentityName\> -MessageTrackingLogEnabled $true
Note: The \<IdentityName\> value must be in quotes.

## 1.10 EX16-MB-000100 Exchange Queue monitoring must be configured with threshold and action. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:
perfmon
In the left pane, navigate to and select Performance \>\> Data Collector Sets \>\> User
Defined.
Right-click on, navigate to, and configure User Defined \>\> New \>\> Data Collector Sets
and configure the system to use the data collection set for monitoring the queues.

## 1.11 EX16-MB-000110 Exchange Send Fatal Errors to Microsoft must be disabled. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:
Set-ExchangeServer -Identity \<'IdentityName'\> -ErrorReportingEnabled $false
Note: The \<IdentityName\> value must be in single quotes.
Repeat the process for each Exchange Server.

## 1.12 EX16-MB-000120 Exchange must protect audit data against unauthorized read access. (Manual)

Level: CAT II

Update the EDSP to specify the authorized groups or users that should have "Read"
access to the audit data or verify that this information is documented by the
organization.
Restrict any unauthorized groups' or users' "Read" access to the audit logs.

## 1.13 EX16-MB-000130 Exchange must not send Customer Experience reports to Microsoft. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:
Set-OrganizationConfig -CustomerFeedbackEnabled $false

## 1.14 EX16-MB-000140 Exchange must protect audit data against unauthorized access. (Manual)

Level: CAT II

Update the EDSP to specify the authorized groups or users that should have access to
the audit data or verify that this information is documented by the organization.
Restrict any unauthorized groups' or users' modify permissions for the audit logs.

## 1.15 EX16-MB-000150 Exchange must protect audit data against unauthorized deletion. (Manual)

Level: CAT II

Update the EDSP to specify the authorized groups or users that should have "Delete"
permissions for the audit data or verify that this information is documented by the
organization.
Restrict any unauthorized groups' or users' "Delete" permissions for the audit logs.

## 1.16 EX16-MB-000160 Exchange Audit data must be on separate partitions. (Manual)

Level: CAT II

Update the EDSP to specify the audit logs' assigned partition or verify that this
information is documented by the organization.
Configure the audit log location to be on a partition drive separate from the application.

## 1.17 EX16-MB-000170 Exchange Local machine policy must require signed scripts. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:
Set-ExecutionPolicy RemoteSigned

## 1.18 EX16-MB-000180 The Exchange Internet Message Access Protocol 4 (IMAP4) service must be disabled. (Manual)

Level: CAT II

Open the Windows Power Shell and enter the following command:
services.msc
Navigate to and double-click on "Microsoft Exchange IMAP4".
Click on the "General" tab.
In the "Startup Type" dropdown, select "Disabled".
Click the "OK" button.

## 1.19 EX16-MB-000200 Exchange Mailbox databases must reside on a dedicated partition. (Manual)

Level: CAT II

Update the EDSP to specify the location where the Exchange Mailbox databases reside
or verify that this information is documented by the organization.
Configure the mailbox databases on a dedicated partition.

## 1.20 EX16-MB-000190 The Exchange Post Office Protocol 3 (POP3) service must be disabled. (Manual)

Level: CAT II

Open the Windows Power Shell and enter the following command:
services.msc
Navigate to and double-click on "Microsoft Exchange POP3 Backend".
Click on the "General" tab.
In the "Startup Type" dropdown, select "Disabled".
Click the "OK" button.

## 1.21 EX16-MB-000210 Exchange Internet-facing Send connectors must specify a Smart Host. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:
Set-SendConnector -Identity \<'IdentityName'\> -SmartHosts \<'IP Address of Smart
Host'\> -DNSRoutingEnabled $false
Note: The \<IdentityName\> and \<IP Address of Smart Host\> values must be in single
quotes.
Repeat the procedure for each Send connector.

## 1.22 EX16-MB-000220 Exchange internal Receive connectors must require encryption. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:
Set-ReceiveConnector -Identity \<'IdentityName'\> -AuthMechanism 'Tls'
Note: The \<IdentityName\> value must be in single quotes.
Repeat the procedures for each Receive connector.

## 1.23 EX16-MB-000270 Exchange Mailboxes must be retained until backups are complete. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:
Set-MailboxDatabase -Identity \<'IdentityName'\> -RetainDeletedItemsUntilBackup $true
Note: The \<IdentityName\> value must be in single quotes.

## 1.24 EX16-MB-000290 Exchange email forwarding must be restricted. (Manual)

Level: CAT II

Update the EDSP.
Open the Exchange Management Shell and enter the following command:
Set-Mailbox -Identity \<'IdentityName'\> -ForwardingSMTPAdddress $null
Note: The \<IdentityName\> value must be in quotes.

## 1.25 EX16-MB-000300 Exchange email-forwarding SMTP domains must be restricted. (Manual)

Level: CAT II

Update the EDSP to specify any accounts that have been authorized to have email
auto-forwarded or verify that this information is documented by the organization.
Open the Exchange Management Shell and enter the following command:
Set- RemoteDomain -Identity \<RemoteDomainIdParameter\>

## 1.26 EX16-MB-000310 Exchange Mail quota settings must not restrict receiving mail. (Manual)

Level: CAT III

Open the Exchange Management Shell and enter the following command:
Set-MailboxDatabase -Identity \<'IdentityName'\> -ProhibitSendReceiveQuota Unlimited
Note: The \<IdentityName\> value must be in single quotes.
or
Enter the value as identified by the EDSP that has obtained a signoff with risk
acceptance.

## 1.27 EX16-MB-000320 Exchange Mail Quota settings must not restrict receiving mail. (Manual)

Level: CAT III

Update the EDSP to specify the value for the Prohibit Send Quota limit or verify that this
information is documented by the organization.
Open the Exchange Management Shell and enter the following command:
Set-MailboxDatabase -Identity \<'IdentityName'\> -ProhibitSendQuota \<'QuotaLimit'\>
Note: The \<IdentityName\> and \<QuotaLimit\> values must be in single quotes.

## 1.28 EX16-MB-000340 Exchange Mailbox Stores must mount at startup. (Manual)

Level: CAT III

Open the Exchange Management Shell and enter the following command:
Set-MailboxDatabase -Identity \<'IdentityName'\> -MountAtStartup $true
Note: The \<IdentityName\> value must be in single quotes.

## 1.29 EX16-MB-000350 Exchange Message size restrictions must be controlled on Receive connectors. (Manual)

Level: CAT III

Update the EDSP to specify the global maximum message receive size and, if
operationally necessary, to document signoff with risk acceptance for the Receive
connector to have a different value, or verify that this information is documented by the
organization.
Open the Exchange Management Shell and enter the following command:
Set-ReceiveConnector -Identity \<'IdentityName'\> -MaxMessageSize
\<'MaxReceiveSize'\>
Note: The \<IdentityName\> and \<MaxReceiveSize\> values must be in single quotes.
or
Enter the value as identified by the EDSP that has obtained a signoff with risk
acceptance.
Repeat the procedure for each Receive connector.

## 1.30 EX16-MB-000360 Exchange Receive connectors must control the number of recipients per message. (Manual)

Level: CAT III

Update the EDSP to specify the "MaxRecipientsPerMessage" value or verify that this
information is documented by the organization.
Open the Exchange Management Shell and enter the following command:
Set-ReceiveConnector -Identity \<'IdentityName'\> -MaxRecipientsPerMessage 5000
Note: The \<IdentityName\> value must be in single quotes.
or
Enter the value as identified by the EDSP that has obtained a signoff with risk
acceptance.
Repeat the procedure for each Receive connector.

## 1.31 EX16-MB-000380 The Exchange Receive Connector Maximum Hop Count must be 60. (Manual)

Level: CAT III

Update the EDSP to specify the "MaxHopCount" value or verify that this information is
documented by the organization.
Open the Exchange Management Shell and enter the following command:
Set-ReceiveConnector -MaxHopCount 60
or
Enter the value as identified by the EDSP that has obtained a signoff with risk
acceptance.
Repeat the procedure for each Receive connector.

## 1.32 EX16-MB-000410 Exchange Message size restrictions must be controlled on Send connectors. (Manual)

Level: CAT III

Update the EDSP to specify the "MaxMessageSize" value or verify that this information
is documented by the organization.
Open the Exchange Management Shell and enter the following command:
Set-SendConnector -Identity \<'IdentityName'\> -MaxMessageSize \<MaxSendSize\>
Note: The \<IdentityName\> value must be in single quotes.
or
Enter the value as identified by the EDSP that has obtained a signoff with risk
acceptance.
Repeat the procedures for each Send connector.

## 1.33 EX16-MB-000420 The Exchange Send connector connections count must be limited. (Manual)

Level: CAT III

Update the EDSP to specify the "MaxOutboundConnections" value.
Open the Exchange Management Shell and enter the following command:
Set-TransportServer -Identity \<'IdentityName'\> -MaxOutboundConnections 1000
Note: The \<IdentityName\> value must be in single quotes.
or
Enter the value as identified by the EDSP that has obtained a signoff with risk
acceptance.

## 1.34 EX16-MB-000430 The Exchange global inbound message size must be controlled. (Manual)

Level: CAT III

Update the EDSP to specify the "MaxReceiveSize" value or verify that this information
is documented by the organization.
Open the Exchange Management Shell and enter the following command:
Set-TransportConfig -MaxReceiveSize 10MB
or
Enter the value as identified by the EDSP that has obtained a signoff with risk
acceptance.

## 1.35 EX16-MB-000440 The Exchange global outbound message size must be controlled. (Manual)

Level: CAT III

Update the EDSP to specify the "MaxSendSize" value or verify that this information is
documented by the organization.
Open the Exchange Management Shell and enter the following command:
Set-TransportConfig -MaxSendSize 10MB
or
Enter the value as identified by the EDSP that has obtained a signoff with risk
acceptance.

## 1.36 EX16-MB-000450 The Exchange Outbound Connection Limit per Domain Count must be controlled. (Manual)

Level: CAT III

Update the EDSP to specify the "MaxPerDomainOutboundConnection" value or verify
that this information is documented by the organization.
Open the Exchange Management Shell and enter the following command:
Set-TransportService -Identity \<'IdentityName'\> -MaxPerDomainOutboundConnections
20
Note: The \<IdentityName\> value must be in single quotes.
or
Enter the value as identified by the EDSP that has obtained a signoff with risk
acceptance.

## 1.37 EX16-MB-000460 The Exchange Outbound Connection Timeout must be 10 minutes or less. (Manual)

Level: CAT III

Update the EDSP to specify the "ConnectionInactivityTimeOut" value.
Open the Exchange Management Shell and enter the following command:
Set-SendConnector -Identity \<'IdentityName'\> -ConnectionInactivityTimeOut 00:10:00
Note: The \<IdentityName\> value must be in single quotes.
or
Enter the value as identified by the EDSP that has obtained a signoff with risk
acceptance.

## 1.39 EX16-MB-000480 Exchange external/Internet-bound automated response messages must be disabled. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:
Set-RemoteDomain -Identity \<'IdentityName'\> -AllowedOOFType 'InternalLegacy'
Note: The \<IdentityName\> and InternalLegacy values must be in single quotes.
Open the Exchange Management Shell and enter the following command:
Set-ReceiveConnector -Identity \<'IdentityName'\> -PermissionGroups and enter a valid
value user group.
Note: The \<IdentityName\> value must be in single quotes.
Example: Set-ReceiveConnector -Identity \<'IdentityName'\> -PermissionGroups
ExchangeUsers
Repeat the procedures for each Receive connector.

## 1.40 EX16-MB-000490 Exchange must have anti-spam filtering installed. (Manual)

Level: CAT II

Update the EDSP with the anti-spam mechanism used.
Install the AntiSpam module.
Open the Exchange Management Shell and enter the following command:
& $env:ExchangeInstallPath\Scripts\Install-AntiSpamAgents.ps1

## 1.41 EX16-MB-000500 Exchange must have anti-spam filtering enabled. (Manual)

Level: CAT II

Update the EDSP with the anti-spam mechanism used.
Open the Exchange Management Shell and enter the following command for any values
that were not set to "True":
Set-ContentFilterConfig -Enabled $true
Set-SenderFilterConfig -Enabled $true
Set-SenderIDConfig -Enabled $true
Set-SenderReputationConfig -Enabled $true

## 1.42 EX16-MB-000510 Exchange must have anti-spam filtering configured. (Manual)

Level: CAT II

Note: Configure the IP addresses of every internal SMTP server. If the Mailbox server is
the only SMTP server running the antispam agents, configure the IP address of the
Mailbox server.
Update the EDSP with the anti-spam mechanism used.
Open the Exchange Management Shell and enter the following command:
Single SMTP server address:
Set-TransportConfig -InternalSMTPServers @{Add=''}
Multiple SMTP server addresses:
Set-TransportConfig -InternalSMTPServers @{Add='',''}

## 1.43 EX16-MB-000520 Exchange must not send automated replies to remote domains. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:
Set-RemoteDomain -Identity \<'IdentityName'\> -AutoReplyEnabled $false
Note: The \<IdentityName\> value must be in single quotes.

## 1.44 EX16-MB-000530 Exchange servers must have an approved DoD email-aware virus protection software installed. (Manual)

Level: CAT I

Update the EDSP to specify the organization's anti-virus strategy.
Install and configure a DoD-approved compatible Exchange 2016 email-aware anti-virus
scanner product.

## 1.45 EX16-MB-000540 The Exchange Global Recipient Count Limit must be set. (Manual)

Level: CAT III

Update the EDSP to specify the global maximum message recipient count.
Set-TransportConfig -MaxRecipientEnvelopeLimit 5000
or
Enter the value as identified by the EDSP that has obtained a signoff with risk
acceptance.
Restart the Microsoft Exchange Information Store service.

## 1.46 EX16-MB-000550 The Exchange Receive connector timeout must be limited. (Manual)

Level: CAT III

Update the EDSP to specify the Connection Timeout value.
Open the Exchange Management Shell and enter the following command:
Set-ReceiveConnector -Identity \<'IdentityName'\> -ConnectionTimeout 00:10:00
Note: The \<IdentityName\> value must be in single quotes.
or
Enter the value as identified by the EDSP that has obtained a signoff with risk
acceptance.

## 1.47 EX16-MB-000570 The Exchange application directory must be protected from unauthorized access. (Manual)

Level: CAT II

Update the EDSP to specify the authorized groups and users that have access to the
Exchange application directories or verify that this information is documented by the
organization.
Navigate to the Exchange application directory and remove or modify the group or user
access permissions.
Note: The default installation directory is \Program Files\Microsoft\Exchange
Server\V15.

## 1.48 EX16-MB-000580 An Exchange software baseline copy must exist. (Manual)

Level: CAT II

Update the EDSP to specify the software baseline, procedures, and implementation
artifacts or verify that this information is documented by the organization.

## 1.49 EX16-MB-000590 Exchange software must be monitored for unauthorized changes. (Manual)

Level: CAT II

Update the EDSP to specify that the organization monitors system files on servers for
unauthorized changes against a baseline on a weekly basis or verify that this
information is documented by the organization.
Monitor the software files (e.g., *.exe, *.bat, *.com, *.cmd, and *.dll) on Exchange
servers for unauthorized changes against a baseline on a weekly basis.
Note: This can be done with the use of various monitoring tools.

## 1.50 EX16-MB-000600 Exchange services must be documented and unnecessary services must be removed or disabled. (Manual)

Level: CAT II

Update the EDSP to specify the services required for the system to function.
Remove or disable any services that are not required.

## 1.51 EX16-MB-000610 Exchange Outlook Anywhere clients must use NTLM authentication to access email. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:
For InternalClientAuthenticationMethod:
Set-OutlookAnywhere -Identity '\<IdentityName'\> -InternalClientAuthenticationMethod
NTLM
For ExternalClientAuthenticationMethod:
Set-OutlookAnywhere -Identity '\<IdentityName'\> -ExternalClientAuthenticationMethod
NTLM

## 1.52 EX16-MB-000620 The Exchange Email application must not share a partition with another application. (Manual)

Level: CAT II

Update the EDSP with the location of where Exchange is installed.
Install Exchange on a dedicated application directory or partition separate than that of
the operating system.

## 1.53 EX16-MB-000630 Exchange must not send delivery reports to remote domains. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:
Set-RemoteDomain -Identity \<'IdentityName'\> -DeliveryReportEnabled $false
Note: The \<IdentityName\> value must be in single quotes.

## 1.54 EX16-MB-000640 Exchange must not send nondelivery reports to remote domains. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:
Set-RemoteDomain -Identity \<'IdentityName'\> -NDREnabled $false
Note: The \<IdentityName\> value must be in single quotes.

## 1.55 EX16-MB-000660 Exchange Internal Send connectors must use an authentication level. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:
Set-SendConnector -Identity \<'IdentityName'\> -TlsAuthLevel DomainValidation
Note: The \<IdentityName\> value must be in single quotes.
Repeat the procedure for each Send connector.
Open the Exchange Management Shell and enter the following command:
Set-ReceiveConnector -Identity \<'IdentityName'\> -Banner '220 SMTP Server Ready'
Note: The \<IdentityName\> and 220 SMTP Server Ready values must be in single
quotes.
Repeat the procedures for each Receive connector.

## 1.57 EX16-MB-000670 Exchange must provide Mailbox databases in a highly available and redundant configuration. (Manual)

Level: CAT II

Update the EDSP to specify how Exchange Mailbox databases use redundancy.
Access the Exchange Management Shell and add new Database Availability Groups
based upon the EDSP using the following command:
New-DatabaseAvailabilityGroup
See the following documentation for options when creating a DAG:
https://docs.microsoft.com/en-us/exchange/high-availability/manage-ha/create-
dags?view=exchserver-2019.

## 1.58 EX16-MB-000680 Exchange must have the most current, approved service pack installed. (Manual)

Level: CAT II

Install the most current, approved service pack.

## 1.59 EX16-MB-002870 The application must be configured in accordance with the security configuration settings based on DoD security configuration or implementation guidance, including STIGs, NSA configuration guides, CTOs, and DTMs. (Manual)

Level: CAT II

Configure web ports to be ports 80 and 443, as specified by PPSM standards.

## 1.60 EX16-MB-002880 The applications built-in Malware Agent must be disabled. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:
& env:ExchangeInstallPath\Scripts\Disable-Antimalwarescanning.ps1

## 1.61 EX16-MB-002900 Exchange must use encryption for RPC client access. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:
Set-RpcClientAccess -Server \<ServerName\> -EncryptionRequired $true

## 1.62 EX16-MB-002910 Exchange must use encryption for Outlook Web App (OWA) access. (Manual)

Level: CAT II

Configure the OWA site to require SSL port 443.

## 1.63 EX16-MB-002920 Exchange must have forms-based authentication disabled. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:
Set-OwaVirtualDirectory -Identity \<'IdentityName'\> -FormsAuthentication $false
Note: \<IdentityName\> must be in single quotes.
Example for the Identity Name: \<ServerName\>\owa (Default website)
Restart the ISS service.

## 1.64 EX16-MB-002930 Exchange must have authenticated access set to Integrated Windows Authentication only. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:
Set-OwaVirtualDirectory -Identity '\<IdentityName\>' -WindowsAuthentication $true
Note: The \<IdentityName\> value must be in single quotes.
Example for the Identity Name: \<ServerName\>\owa (Default website)
