# Remediation steps - CIS Microsoft Exchange 2019 Mailbox Server STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 EX19-MB-000006 Exchange must use encryption for RPC client access. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:

```text
Set-RpcClientAccess -Server <ServerName> -EncryptionRequired $true
```

## 1.2 EX19-MB-000007 Exchange must use encryption for Outlook Web App (OWA) access. (Manual)

Level: CAT II

Ensure a trusted public certificate is installed for the Exchange server with the correct
FQDNs that will service the domain. This will allow secure communications between
clients and the server. This should be done before the server is put into production.
Once installed, in an elevated Exchange Management Shell, run the following cmdlet to
associate the certificate with the IIS service:
Enable-ExchangeCertificate -Thumbprint -Services IIS
Set the OWA URL to use HTTPS instead of HTTP by updating the URLs to HTTPS.
If the website is "http://mail.contoso.com" for both internal and external (for example),
run the following cmdlet to set it to HTTPS:

```text
Set-OwaVirtualDirectory -Identity "<Server>\owa (Default Web Site) -InternalUrl "https://mail.contoso.com/owa" -ExternalUrl "https://mail.contoso.com/owa"
```

Note: If this change is made, it must be done for the ECP virtual directory as well. A
warning notifies users that this must be done.
Open IIS Manager and locate the Exchange Server. In the navigation pane on the left,
navigate to Sites \>\> Default Web Site \>\> owa. In the pane on the right, under /owa
Home, in the IIS section, double-click "SSL Settings".
Check the box for "Require SSL".

## 1.3 EX19-MB-000008 Exchange must have forms-based authentication enabled. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:

```text
Set-OwaVirtualDirectory -Identity <'IdentityName'> -FormsAuthentication $false
```

Note: \<IdentityName\> must be in quotes.
Example for the Identity Name: \<ServerName\>\owa (Default website)
Restart the IIS service.

## 1.4 EX19-MB-000016 Exchange must have administrator audit logging enabled. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:

```text
Set-AdminAuditLogConfig -AdminAuditLogEnabled $true
```

## 1.5 EX19-MB-000019 Exchange servers must use approved DOD certificates. (Manual)

Level: CAT II

Remove the non-DOD certificate and import the correct DOD certificates.

## 1.6 EX19-MB-000020 Exchange must have authenticated access set to integrated Windows authentication only. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:

```text
Set-OwaVirtualDirectory -Identity '<IdentityName>' -WindowsAuthentication $true
```

Note: The \<IdentityName\> value must be in quotes.
Example for the Identity Name: \<ServerName\>\owa (Default website)

## 1.7 EX19-MB-000021 Exchange auto-forwarding email to remote domains must be disabled or restricted. (Manual)

Level: CAT II

For Non-Enterprise Mail:
Open the Exchange Management Shell and enter the following command:

```text
Set-RemoteDomain -Identity <'IdentityName'> -AutoForwardEnabled $false
```

Note: The \<IdentityName\> value must be in quotes.
For Enterprise Mail:

```text
New-RemoteDomain -Name <NewRemoteDomainName> -DomainName <SMTP Address>
```

Note: \<NewRemoteDomainName\> must either be a .mil or .gov domain.

```text
Set-RemoteDomain -Identity <'RemoteDomainIdentity'> -AutoForwardEnabled $true
```

Note: The \<RemoteDomainIdentity\> value must be in quotes.

## 1.8 EX19-MB-000031 Exchange connectivity logging must be enabled. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:

```text
Set-TransportService -Identity <'IdentityName'> -ConnectivityLogEnabled $true
```

Note: The \<IdentityName\> value must be in quotes.

## 1.9 EX19-MB-000032 The Exchange email diagnostic log level must be set to the lowest level. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:

```text
Set-EventLogLevel -Identity <'IdentityName\EventlogName'> -Level Lowest
```

Note: The \<IdentityName\EventlogName\> value must be in quotes.

## 1.10 EX19-MB-000033 Exchange audit record parameters must be set. (Manual)

Level: CAT III

Open the Exchange Management Shell and enter the following command:

```text
Set-AdminAuditLogConfig -AdminAuditLogParameters *
```

## 1.11 EX19-MB-000034 The RBAC role for audit log management must be defined and restricted. (Manual)

Level: CAT II

Refer to the EDSP on who should have the RBAC role "Audit Log". If a custom RBAC
role is designated for the Audit Log role, ensure that the custom RBAC role group is
populated.
Follow the rule of least privilege.
Otherwise, in an Exchange management shell, run the following:

```text
"Add-RoleGroupMember -Identity "Records Management" -Member <user>"
```

Where is the personnel responsible for handling audit logs.

## 1.12 EX19-MB-000040 Exchange email subject line logging must be disabled. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:

```text
Set-Transportservice -MessageTrackingLogSubjectLoggingEnabled $False
```

## 1.13 EX19-MB-000041 Exchange message tracking logging must be enabled. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:

```text
Set-TransportService <IdentityName> -MessageTrackingLogEnabled $true
```

Note: The \<IdentityName\> value must be in quotes.

## 1.14 EX19-MB-000042 Exchange circular logging must be disabled. (Manual)

Level: CAT III

Open the Exchange Management Shell and enter the following command:

```text
Set-MailboxDatabase -Identity <'IdentityName'> -CircularLoggingEnabled $false
```

Note: The \<IdentityName\> value must be in quotes.

## 1.15 EX19-MB-000048 Exchange queue monitoring must be configured with threshold and action. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:

```text
perfmon
```

In the left pane, navigate to and select Performance \>\> Data Collector Sets \>\> User
Defined.
Right-click and navigate to User Defined \>\> New \>\> Data Collector Sets and configure
the system to use the data collection set for monitoring the queues.

## 1.16 EX19-MB-000052 Exchange must protect audit data against unauthorized read access. (Manual)

Level: CAT II

Update the EDSP to specify the authorized groups or users that should have "Read"
access to the audit data or verify that this information is documented by the
organization.
Restrict any unauthorized groups' or users' "Read" access to the audit logs.

## 1.17 EX19-MB-000053 Exchange must protect audit data against unauthorized access. (Manual)

Level: CAT II

Update the EDSP to specify the authorized groups or users that should have access to
the audit data or verify that this information is documented by the organization.
Restrict any unauthorized groups' or users' modify permissions for the audit logs.

## 1.18 EX19-MB-000054 Exchange must protect audit data against unauthorized deletion. (Manual)

Level: CAT II

Update the EDSP to specify the authorized groups or users that should have "Delete"
permissions for the audit data or verify that this information is documented by the
organization.
Restrict any unauthorized groups' or users' "Delete" permissions for the audit logs.

## 1.19 EX19-MB-000058 Exchange audit data must be on separate partitions. (Manual)

Level: CAT II

Update the EDSP to specify the audit logs' assigned partition or verify that this
information is documented by the organization.
Configure the audit log location to be on a partition drive separate from the application.

## 1.20 EX19-MB-000061 Exchange local machine policy must require signed scripts. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:

```text
Set-ExecutionPolicy RemoteSigned
```

## 1.21 EX19-MB-000063 Exchange Send Fatal Errors to Microsoft must be disabled. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:

```text
Set-ExchangeServer -Identity <'IdentityName'> -ErrorReportingEnabled $false
```

Note: The \<IdentityName\> value must be in quotes.
Repeat the process for each Exchange Server.

## 1.22 EX19-MB-000064 Exchange must not send customer experience reports to Microsoft. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:

```text
Set-OrganizationConfig -CustomerFeedbackEnabled $false
```

## 1.23 EX19-MB-000065 The Exchange Internet Message Access Protocol 4 (IMAP4) service must be disabled. (Manual)

Level: CAT II

Open the Windows PowerShell in an Elevated Prompt and enter the following
commands:

```text
Get-Service -Name MSExchangeIMAPBE,MSExchangeImap4 |ForEach-Object {Set-Service -Name $_.Name -StartupType Disabled}
```

## 1.24 EX19-MB-000066 The Exchange Post Office Protocol 3 (POP3) service must be disabled. (Manual)

Level: CAT II

Open the Windows PowerShell in an Elevated Prompt and enter the following
commands:

```text
Get-Service -Name MSExchangePop3,MSExchangePOP3BE |ForEach-Object {Set-Service -Name $_.Name -StartupType Disabled}
```

## 1.25 EX19-MB-000105 Exchange Mailbox databases must reside on a dedicated partition. (Manual)

Level: CAT II

Update the EDSP to specify the location where the Exchange Mailbox databases reside
or verify that this information is documented by the organization.
Configure the mailbox databases on a dedicated partition.
Ensure the drive that its being moved to has enough space for the database and logs (if
not moving the logs to their own partition). Consult the EDSP and ensure that this is
done within a maintenance window as this will incur downtime for any users connected
to this mailbox database. Ensure backups are not running at the time this needs to be
done. If this server is in a Database Availability Group, this cannot be done until all
replicated copies of that database are removed first. Then the move operation can be
performed. Once completed, replicated copies can be recreated appropriately.
In an Exchange Management Shell, run the following (assuming copies of the database
is removed if replicated or if it is a single copy database):

```text
Move-DatabasePath -Identity "<name of database>" -EdbFilePath "<drive>:\PathToDatabase\<MailboxDatabase.edb>" -LogFolderPath "<drive>:\LogFolderPath\"
```

Example:

```text
Move-DatabasePath -Identity "Database1" -EdbFilePath "D:\MailboxDBs\Database1.edb" -LogFolderPath "D:\MailboxDBLogs\"
```

## 1.26 EX19-MB-000106 Exchange internet-facing send connectors must specify a smart host. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:

```text
Set-SendConnector -Identity <'IdentityName'> -SmartHosts <'IP Address of Smart Host'> -DNSRoutingEnabled $false
```

Note: The \<IdentityName\> and \<IP Address of Smart Host\> values must be in quotes.
Repeat the procedure for each Send connector.

## 1.27 EX19-MB-000115 Exchange mailboxes must be retained until backups are complete. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:

```text
Set-MailboxDatabase -Identity <'IdentityName'> -RetainDeletedItemsUntilBackup $true
```

Note: The \<IdentityName\> value must be in quotes.

## 1.28 EX19-MB-000116 Exchange email forwarding must be restricted. (Manual)

Level: CAT II

Update the EDSP.
Open the Exchange Management Shell and enter the following command:

```text
Set-Mailbox -Identity <'IdentityName'> -ForwardingSMTPAdddress $null
```

Note: The \<IdentityName\> value must be in quotes.

## 1.29 EX19-MB-000117 Exchange email-forwarding SMTP domains must be restricted. (Manual)

Level: CAT II

Update the EDSP to specify any accounts that have been authorized to have email
auto-forwarded or verify that this information is documented by the organization.
For domains that are listed in the EDSP to allow AutoForwarding, open the Exchange
Management Shell and enter the following command:

```text
Set-RemoteDomain -Identity <RemoteDomainIdParameter>  -AutoForwardEnabled $true
```

If the Remote Domain is NOT listed in the EDSP to allow for AutoForwarding, open the
Exchange Management Shell and enter the following command:

```text
Set-RemoteDomain -Identity [RemoteDomainIdentity] -AutoForwardingEnabled $false
```

## 1.30 EX19-MB-000121 Exchange mailbox stores must mount at startup. (Manual)

Level: CAT III

Open the Exchange Management Shell and enter the following command:

```text
Set-MailboxDatabase -Identity <'IdentityName'> -MountAtStartup $true
```

Note: The \<IdentityName\> value must be in quotes.

## 1.31 EX19-MB-000122 Exchange mail quota settings must not restrict receiving mail. (Manual)

Level: CAT III

Open the Exchange Management Shell and enter the following command:

```text
Set-MailboxDatabase -Identity <'IdentityName'> -ProhibitSendReceiveQuota Unlimited
```

Note: The \<IdentityName\> value must be in quotes.
or
Enter the value as identified by the EDSP that has obtained a signoff with risk
acceptance.

## 1.32 EX19-MB-000123 Exchange mail quota settings must not restrict sending mail. (Manual)

Level: CAT III

Update the EDSP to specify the value for the Prohibit Send Quota limit or verify that this
information is documented by the organization.
Open the Exchange Management Shell and enter the following command:

```text
Set-MailboxDatabase -Identity <'IdentityName'> -ProhibitSendQuota <'QuotaLimit'>
```

Note: The \<IdentityName\> and \<QuotaLimit\> values must be in quotes.

## 1.33 EX19-MB-000124 Exchange Message size restrictions must be controlled on Receive connectors. (Manual)

Level: CAT III

Update the EDSP to specify the global maximum message receive size and, if
operationally necessary, to document signoff with risk acceptance for the receive
connector to have a different value, or verify that this information is documented by the
organization.
Open the Exchange Management Shell and enter the following command:

```text
Set-ReceiveConnector -Identity <'IdentityName'> -MaxMessageSize <'MaxReceiveSize'>
```

Note: The \<IdentityName\> and \<MaxReceiveSize\> values must be in quotes.
or
Enter the value as identified by the EDSP that has obtained a signoff with risk
acceptance.
Repeat the procedure for each Receive connector.

## 1.34 EX19-MB-000125 The Exchange Receive Connector Maximum Hop Count must be 60. (Manual)

Level: CAT III

Update the EDSP to specify the "MaxHopCount" value or verify that this information is
documented by the organization.
Open the Exchange Management Shell and enter the following command:

```text
Set-ReceiveConnector -MaxHopCount 60
```

or
Enter the value as identified by the EDSP that has obtained a signoff with risk
acceptance.
Repeat the procedure for each Receive connector.

## 1.35 EX19-MB-000126 The Exchange send connector connections count must be limited. (Manual)

Level: CAT III

Update the EDSP to specify the "MaxOutboundConnections" value.
Open the Exchange Management Shell and enter the following command:

```text
Set-TransportService -Identity <'IdentityName'> -MaxOutboundConnections 1000
```

Note: The \<IdentityName\> value must be in quotes.
or
Enter the value as identified by the EDSP that has obtained a signoff with risk
acceptance.

## 1.36 EX19-MB-000127 Exchange receive connectors must control the number of recipients per message. (Manual)

Level: CAT III

Update the EDSP to specify the "MaxRecipientsPerMessage" value or verify that this
information is documented by the organization.
Open the Exchange Management Shell and enter the following command:

```text
Set-ReceiveConnector -Identity <'IdentityName'> -MaxRecipientsPerMessage 5000
```

Note: The \<IdentityName\> value must be in quotes.
or
Enter the value as identified by the EDSP that has obtained a signoff with risk
acceptance.
Repeat the procedure for each Receive connector.

## 1.37 EX19-MB-000128 Exchange message size restrictions must be controlled on send connectors. (Manual)

Level: CAT III

Update the EDSP to specify the "MaxMessageSize" value or verify that this information
is documented by the organization.
Open the Exchange Management Shell and enter the following command:

```text
Set-SendConnector -Identity <'IdentityName'> -MaxMessageSize <MaxSendSize>
```

Note: The \<IdentityName\> value must be in quotes.
or
Enter the value as identified by the EDSP that has obtained a signoff with risk
acceptance.
Repeat the procedures for each Send connector.

## 1.38 EX19-MB-000129 The Exchange global inbound message size must be controlled. (Manual)

Level: CAT III

Update the EDSP to specify the "MaxReceiveSize" value or verify that this information
is documented by the organization.
Open the Exchange Management Shell and enter the following command:

```text
Set-TransportConfig -MaxReceiveSize 10MB
```

or
Enter the value as identified by the EDSP that has obtained a signoff with risk
acceptance.

## 1.39 EX19-MB-000130 The Exchange global outbound message size must be controlled. (Manual)

Level: CAT III

Update the EDSP to specify the "MaxSendSize" value or verify that this information is
documented by the organization.
Open the Exchange Management Shell and enter the following command:

```text
Set-TransportConfig -MaxSendSize 10MB
```

or
Enter the value as identified by the EDSP that has obtained a signoff with risk
acceptance.

## 1.40 EX19-MB-000131 The Exchange Outbound Connection Limit per Domain Count must be controlled. (Manual)

Level: CAT III

Update the EDSP to specify the "MaxPerDomainOutboundConnection" value or verify
that this information is documented by the organization.
Open the Exchange Management Shell and enter the following command:

```text
Set-TransportService -Identity <'IdentityName'> -MaxPerDomainOutboundConnections 20
```

Note: The \<IdentityName\> value must be in quotes.
or
Enter the value as identified by the EDSP that has obtained a signoff with risk
acceptance.

## 1.41 EX19-MB-000132 The Exchange Outbound Connection Timeout must be 10 minutes or less. (Manual)

Level: CAT III

Update the EDSP to specify the "ConnectionInactivityTimeOut" value.
Open the Exchange Management Shell and enter the following command:

```text
Set-SendConnector -Identity <'IdentityName'> -ConnectionInactivityTimeOut 00:10:00
```

Note: The \<IdentityName\> value must be in quotes.
or
Enter the value as identified by the EDSP that has obtained a signoff with risk
acceptance.

## 1.42 EX19-MB-000134 Exchange servers must have an approved DOD email-aware virus protection software installed. (Manual)

Level: CAT I

Update the EDSP to specify the organization's antivirus strategy.
Install and configure a DOD-approved compatible Exchange 2019 email-aware antivirus
scanner product.

## 1.43 EX19-MB-000135 Exchange internal receive connectors must not allow anonymous connections. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:

```text
Set-ReceiveConnector -Identity ['IdentityName'] -PermissionGroups and enter a valid value user group.
```

Note: The \<IdentityName\> value must be in quotes.
Example:

```text
Set-ReceiveConnector -Identity <'IdentityName'> -PermissionGroups ExchangeUsers
```

Repeat the procedures for each Receive connector. This will remove the
AnonymousUsers value simultaneously.

## 1.44 EX19-MB-000137 Exchange must have anti-spam filtering installed. (Manual)

Level: CAT II

Update the EDSP with the anti-spam mechanism used.
Install the AntiSpam module.
Open the Exchange Management Shell and enter the following command:

```text
& $env:ExchangeInstallPath\Scripts\Install-AntiSpamAgents.ps1
```

## 1.45 EX19-MB-000136 Exchange external/internet-bound automated response messages must be disabled. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:

```text
Set-RemoteDomain -Identity <'IdentityName'> -AllowedOOFType 'InternalLegacy'
```

Note: The \<IdentityName\> and InternalLegacy values must be in quotes.

## 1.46 EX19-MB-000138 Exchange must have anti-spam filtering enabled. (Manual)

Level: CAT II

Update the EDSP with the anti-spam mechanism used.
Open the Exchange Management Shell and enter the following command for any values
that were not set to "True":

```text
Set-ContentFilterConfig -Enabled $true
Set-SenderFilterConfig -Enabled $true
Set-SenderIDConfig -Enabled $true
Set-SenderReputationConfig -Enabled $true
```

## 1.47 EX19-MB-000139 Exchange must have anti-spam filtering configured. (Manual)

Level: CAT II

Note: Configure the IP addresses of every internal SMTP server. If the Mailbox server is
the only SMTP server running the anti-spam agents, configure the IP address of the
Mailbox server.
Update the EDSP with the anti-spam mechanism used.
Open the Exchange Management Shell and enter the following command:
Single SMTP server address:

```text
Set-TransportConfig -InternalSMTPServers @{Add='<ip address1>'}
```

Multiple SMTP server addresses:

```text
Set-TransportConfig -InternalSMTPServers @{Add='<ip address1>','<ip
address2>'}
```

## 1.48 EX19-MB-000140 Exchange must not send automated replies to remote domains. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:

```text
Set-RemoteDomain -Identity <'IdentityName'> -AutoReplyEnabled $false
```

Note: The \<IdentityName\> value must be in quotes.

## 1.49 EX19-MB-000142 The Exchange Global Recipient Count Limit must be set. (Manual)

Level: CAT III

Update the EDSP to specify the global maximum message recipient count.

```text
Set-TransportConfig -MaxRecipientEnvelopeLimit 5000
```

or
Enter the value as identified by the EDSP that has obtained a signoff with risk
acceptance.
Restart the Microsoft Exchange Information Store service.

## 1.50 EX19-MB-000146 Exchange antimalware agent must be enabled and configured. (Manual)

Level: CAT II

Open the Exchange Management Shell and run the following command:

```text
& $env:ExchangeInstallPath\Scripts\Enable-AntimalwareScanning.ps1
```

This will automatically enable the anti-malware agent. After the script completes, run the
following cmdlet to complete the process:

```text
Restart-Service MSExchangeTransport
```

This may take up to 10 minutes to take effect.

## 1.51 EX19-MB-000147 The Exchange malware scanning agent must be configured for automatic updates. (Manual)

Level: CAT II

In an elevated Exchange management shell, run the following cmdlet:

```text
Set-MalwareFilteringServer -Identity <Identity> -UpdateFrequency <integer>
```

Where \<Identity\> is the name of the Exchange Server and is the update frequency (in
minutes).
Refer to the Enterprise Domain Security Plan (EDSP) for the update cadence that best
aligns with the user's organization.

## 1.52 EX19-MB-000158 The Exchange receive connector timeout must be limited. (Manual)

Level: CAT III

Update the EDSP to specify the Connection Timeout value.
Open the Exchange Management Shell and enter the following command:

```text
Set-ReceiveConnector -Identity <'IdentityName'> -ConnectionTimeout 00:10:00
```

Note: The \<IdentityName\> value must be in quotes.
or
Enter the value as identified by the EDSP that has obtained a signoff with risk
acceptance.

## 1.53 EX19-MB-000194 The Exchange application directory must be protected from unauthorized access. (Manual)

Level: CAT II

Update the EDSP to specify the authorized groups and users that have access to the
Exchange application directories or verify that this information is documented by the
organization.
Navigate to the Exchange application directory and remove or modify the group or user
access permissions.
Note: The default installation directory is \Program Files\Microsoft\Exchange
Server\V15.

## 1.54 EX19-MB-000173 Role-Based Access Control must be defined for privileged and nonprivileged users. (Manual)

Level: CAT II

Update the EDSP and define which users should and should not have elevated
privileges within the organization.
Follow the rule of least privilege and ensure that administrators are given just enough
access to complete their job.
Referenced Document: https://docs.microsoft.com/en-us/exchange/understanding-
management-role-groups-exchange-2013-help?view=exchserver-2019

## 1.55 EX19-MB-000196 An Exchange software baseline copy must exist. (Manual)

Level: CAT II

Update the EDSP to specify the software baseline, procedures, and implementation
artifacts or verify that this information is documented by the organization.

## 1.56 EX19-MB-000197 Exchange software must be monitored for unauthorized changes. (Manual)

Level: CAT II

Update the EDSP to specify that the organization monitors system files on servers for
unauthorized changes against a baseline on a weekly basis or verify that this
information is documented by the organization.
Monitor the software files (e.g., *.exe, *.bat, *.com, *.cmd, and *.dll) on Exchange
servers for unauthorized changes against a baseline on a weekly basis.
Note: This can be done with the use of various monitoring tools.

## 1.57 EX19-MB-000198 Exchange services must be documented, and unnecessary services must be removed or disabled. (Manual)

Level: CAT II

Update the EDSP to specify the services required for the system to function.
Remove or disable any services that are not required.

## 1.58 EX19-MB-000203 Exchange Outlook Anywhere clients must use NTLM authentication to access email. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:
For InternalClientAuthenticationMethod:

```text
Set-OutlookAnywhere -Identity '<IdentityName'> -InternalClientAuthenticationMethod NTLM
```

For ExternalClientAuthenticationMethod:

```text
Set-OutlookAnywhere -Identity '<IdentityName'> -ExternalClientAuthenticationMethod NTLM
```

## 1.59 EX19-MB-000229 The Exchange email application must not share a partition with another application. (Manual)

Level: CAT II

Update the EDSP with the location of where Exchange is installed.
Install Exchange on a dedicated application directory or partition separate than that of
the operating system.

## 1.60 EX19-MB-000230 Exchange must not send delivery reports to remote domains. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:

```text
Set-RemoteDomain -Identity <'IdentityName'> -DeliveryReportEnabled $false
```

Note: The \<IdentityName\> value must be in quotes.

## 1.61 EX19-MB-000231 Exchange must not send nondelivery reports to remote domains. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:

```text
Set-RemoteDomain -Identity <'IdentityName'> -NDREnabled $false
```

Note: The \<IdentityName\> value must be in quotes.

## 1.62 EX19-MB-000232 The Exchange SMTP automated banner response must not reveal server details. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:

```text
Set-ReceiveConnector -Identity <'IdentityName'> -Banner '220 SMTP Server Ready'
```

Note: The \<IdentityName\> and 220 SMTP Server Ready values must be in quotes.
Repeat the procedures for each Receive connector.

## 1.63 EX19-MB-000233 Exchange internal send connectors must use an authentication level. (Manual)

Level: CAT II

Open the Exchange Management Shell and enter the following command:

```text
Set-SendConnector -Identity <'IdentityName'> -TlsAuthLevel DomainValidation
```

Note: The \<IdentityName\> value must be in quotes.
Repeat the procedure for each Send connector.

## 1.64 EX19-MB-000234 Exchange must provide mailbox databases in a highly available and redundant configuration. (Manual)

Level: CAT II

Update the EDSP to specify how Exchange Mailbox databases use redundancy.
Add two or more Mailbox servers to the database availability group.
Add a database copy to one or more member servers within the database availability
group.

## 1.65 EX19-MB-000236 The application must protect the confidentiality and integrity of transmitted information. (Manual)

Level: CAT I

Open the Exchange Management Shell and enter the following command:

```text
Set-ReceiveConnector -Identity <'IdentityName'> -AuthMechanism 'Tls'
```

Note: The \<IdentityName\> value must be in quotes.
Repeat the procedures for each Receive connector.

## 1.66 EX19-MB-000244 Exchange must have the most current, approved Cumulative Update installed. (Manual)

Level: CAT II

Consult the EDSP for the accepted update process within the organization.
Install the most current, approved CU. Microsoft recommends as a best practice to
always install the latest CU when creating a new server. Existing servers keep as up-to-
date as possible and backup any customizations. Follow any additional
recommendations by going to the following website:
https://learn.microsoft.com/en-us/Exchange/plan-and-deploy/install-cumulative-
updates?view=exchserver-2019
All Exchange 2019 updates can be found on the Microsoft Exchange update site:
https://learn.microsoft.com/en-us/Exchange/new-features/updates?view=exchserver-
2019
Exchange CUs must be manually downloaded. Since CUs are full installations of
Exchange, there is no need to install the "Release to Manufacturer" version first.
However, once installed, it cannot be uninstalled. Installation must be done on a test
server first before placing in production to ensure that it does not disrupt services or
conflict with existing configurations.
Note: Some CUs will require an Active Directory Schema extension, which adds new
Exchange attributes. Consult the EDSP and ensure appropriate permissions before
beginning an update.
Note: Security updates (SUs) can be downloaded and triggered through Windows
Updates by going to Windows Update \>\>Advanced Options \>\> "Choose how updates
are installed" and select the box "Give me updates for other Microsoft products when I
update Windows" if the Exchange server is connected to the web or internal Windows
Update Services.

## 1.67 EX19-MB-000283 Exchange must be configured in accordance with the security configuration settings based on DOD security configuration or implementation guidance, including STIGs, NSA configuration guides, CTOs, and DTMs. (Manual)

Level: CAT II

Configure web ports to be ports 80 and 443, as specified by PPSM standards.
In an Exchange Management Shell, run the following cmdlet on the "Default Web Site":

```text
Set-WebBinding -Name 'Default Web Site' -BindingInformation "127.0.0.1:443:" -PropertyName Port -Value 443
Set-WebBinding -Name 'Default Web Site' -BindingInformation ":443:" -PropertyName Port -Value 443
```

Note: This does not apply to the Exchange Back End website.
