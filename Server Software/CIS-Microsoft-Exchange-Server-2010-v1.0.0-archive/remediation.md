# Remediation steps - CIS Microsoft Exchange Server 2010 Benchmark v1.0.0 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Set 'Maximum send size - connector level' to '10240' (Scored)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-SendConnector "Connection to Contoso.com" -MaxMessageSize 10240KB
```

## 1.2 Set 'Maximum receive size - organization level' to '10240' (Scored)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-TransportConfig -MaxReceiveSize 10240KB
```

## 1.3 Set 'Enable Sender ID agent' to 'True' (Scored)

Level: L1

To remediate this settings, enable the anti-spam agents by running the script provided with
the exchange installation.

```text
cd C:\Program Files\Microsoft\Exchange Server\v14\Scripts\
./install-AntispamAgents.ps1
Restart-Service MSExchangeTransport
```

Specify the internal SMTP servers in your organization

```text
Set-TransportConfig -InternalSMTPServers @{Add="<ip address1>","<ip address2>"...}
```

Verify that SMTP servers are present

```text
Get-TransportConfig | Format-List InternalSMTPServers
```

Reference : https://social.technet.microsoft.com/wiki/contents/articles/13918.how-to-
install-antispam-agents-in-exchange-2010.aspx

## 1.4 Set 'External send connector authentication: DNS Routing' to 'True' (Not Scored)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-SendConnector "Connection to Contoso.com" -DNSRoutingEnabled $true
```

## 1.5 Set 'Configure Sender Filtering' to 'Reject' (Scored)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-SenderFilterConfig -Enabled $true
```

## 1.6 Set 'Enable Sender reputation' to 'True' (Scored)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-SenderReputationConfig -SenderBlockingEnabled $true -
OpenProxyDetectionEnabled $true
```

## 1.7 Set 'Maximum number of recipients - organization level' to '5000' (Scored)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-TransportServer -Identity "Server01" -
PickupDirectoryMaxRecipientsPerMessage 5000
```

## 1.8 Set 'External send connector authentication: Ignore Start TLS' to 'False' (Scored)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
set-SendConnector -identity <connector_name> -IgnoreSTARTTLS: $false
```

## 1.9 Set 'Configure login authentication for POP3' to 'SecureLogin' (Scored)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-PopSettings -LoginType SecureLogin
```

## 1.10 Set receive connector 'Configure Protocol logging' to 'Verbose' (Scored)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-ReceiveConnector "IDENTITY" -ProtocolLoggingLevel Verbose
```

## 1.11 Set send connector 'Configure Protocol logging' to 'Verbose' (Scored)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-SendConnector "IDENTITY" -ProtocolLoggingLevel Verbose
```

## 1.12 Set 'External send connector authentication: Domain Security' to 'True' (Scored)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
set-sendconnector -Identity <SendConnectorIdParameter> -DomainSecureEnabled $true
```

## 1.13 Set 'Message tracking logging - Transport' to 'True' (Scored)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-TransportServer Mailbox01 -MessageTrackingLogEnabled $true
```

## 1.14 Set 'Message tracking logging - Mailbox' to 'True' (Scored)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-TransportServer Mailbox01 -MessageTrackingLogEnabled $true
```

## 1.15 Set 'Configure login authentication for IMAP4' to 'SecureLogin' (Scored)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-ImapSettings -LoginType SecureLogin
```

## 1.16 Set 'Turn on Connectivity logging' to 'True' (Scored)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-TransportServer <Identity> -ConnectivityLogEnabled $true
```

## 1.17 Set 'Maximum send size - organization level' to '10240' (Scored)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-TransportConfig -MaxSendSize 10240KB
```

## 1.18 Set 'Maximum receive size - connector level' to '10240' (Scored)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-ReceiveConnector "Connection from Contoso.com" -MaxMessageSize 10240KB
```

## 2.1 Set 'Mailbox quotas: Issue warning at' to '1991680' (Scored)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-MailboxDatabase "EXCHANGE01\Mailbox Database" -IssueWarningQuota 1991680KB
```

## 2.2 Set 'Mailbox quotas: Prohibit send and receive at' to '2411520' (Scored)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-MailboxDatabase "EXCHANGE01\Mailbox Database"  -ProhibitSendReceiveQuota 2411520KB
```

## 2.3 Set 'Mailbox quotas: Prohibit send at' to '2097152' (Scored)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-MailboxDatabase "EXCHANGE01\Mailbox Database"  -ProhibitSendQuota 2097152KB
```

## 2.4 Set 'Keep deleted mailboxes for the specified number of days' to '30' (Scored)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-Mailboxdatabase "EXCHANGE01\Mailbox Database"  -MailboxRetention 30.00:00:00
```

## 2.5 Set 'Do not permanently delete items until the database has been backed up' to 'True' (Scored)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-MailboxDatabase <Mailbox Database Name> -RetainDeletedItemsUntilBackup $true
```

## 2.6 Set 'Allow simple passwords' to 'False' (Scored)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-ActiveSyncMailboxPolicy <Profile> -AllowSimpleDevicePassword $false
```

## 2.7 Set 'Enforce Password History' to '4' (Scored)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-ActiveSyncMailboxPolicy <Profile> -DevicePasswordHistory 4
```

## 2.8 Set 'Password Expiration' to '90' (Scored)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-ActiveSyncMailboxPolicy <Profile> -DevicePasswordExpiration 90
```

## 2.9 Set 'Minimum password length' to '4' (Scored)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-ActiveSyncMailboxPolicy <Profile> -MinDevicePasswordLength 4
```

## 2.10 Set 'Configure startup mode' to 'TLS' (Scored)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-UMServer -Identity MyUMServer1 -UMStartUpMode TLS
```

## 2.11 Set 'Configure dial plan security' to 'Secured' (Scored)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-UMDialPlan -identity MySecureDialPlan -VoIPSecurity Secured
```

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-ActiveSyncMailboxPolicy -Identity MyPolicy -DevicePolicyRefreshInterval  00:60:00
```

## 2.12 Set 'Allow access to voicemail without requiring a PIN' to 'False' (Scored)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-UMMailboxPolicy -id MyUMMailboxPolicy -AllowPinlessVoiceMailAccess $false
```

## 2.14 Set 'Retain deleted items for the specified number of days' to '14' (Scored)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-MailboxDatabase -Identity MDB2 -DeletedItemRetention 14
```

## 2.15 Set 'Allow unmanaged devices' to 'False' (Scored)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-ActiveSyncMailboxPolicy -Identity MyPolicy -AllowNonProvisionableDevices
$false
```

## 2.16 Set 'Require encryption on device' to 'True' (Scored)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-ActiveSyncMailboxPolicy -Identity:SalesPolicy -RequireDeviceEncryption
$true
```

## 2.17 Set 'Time without user input before password must be re-entered' to '15' (Scored)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-ActiveSyncMailboxPolicy -Identity MyPolicy -MaxInactivityTimeDeviceLock
00:15:00
```

## 2.18 Set 'Require alphanumeric password' to 'True' (Scored)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-ActiveSyncMailboxPolicy -Identity MyPolicy -
AlphanumericDevicePasswordRequired $true
```

## 2.19 Set 'Require client MAPI encryption' to 'True' (Scored)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-CASMailbox <Profile> -MAPIEnabled $true
```

## 2.20 Set 'Number of attempts allowed' to '10' (Scored)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-ActiveSyncMailboxPolicy -Identity MyPolicy -
MaxDevicePasswordFailedAttempts 10
```

## 2.21 Set 'Require password' to 'True' (Scored)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-ActiveSyncMailboxPolicy -Identity MyPolicy -DevicePasswordEnabled $true
```

## 3.1 Set cmdlets 'Turn on Administrator Audit Logging' to 'True' (Scored)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-AdminAuditLogConfig -AdminAuditLogCmdlets *
```

## 3.2 Set 'Require Client Certificates' to 'Required' (Not Scored)

Level: L1

To remediate this setting, use the following steps to configure IIS Server:

```text
http://technet.microsoft.com/en-us/library/bb266938%28v=exchg.141%29.aspx
```

## 3.3 Set 'Turn on script execution' to 'RemoteSigned' (Scored)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-ExecutionPolicy RemoteSigned
```

## 3.4 Set 'Turn on Administrator Audit Logging' to 'True' (Scored)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-AdminAuditLogConfig -AdminAuditLogEnabled $True
```

## 3.5 Set 'Enable automatic replies to remote domains' to 'False' (Scored)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-RemoteDomain -Identity Contoso -AutoReplyEnabled $false
```

## 3.6 Set 'Allow basic authentication' to 'False' (Scored)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-OwaVirtualDirectory -Identity "owa (Default Web Site)" -
BasicAuthentication $false
```

## 3.7 Set 'Enable non-delivery reports to remote domains' to 'False' (Scored)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-RemoteDomain -Identity Contoso -NDREnabled $false
```

## 3.8 Set 'Enable OOF messages to remote domains' to 'None' (Scored)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-RemoteDomain "RemoteDomain" -AllowedOOFType None
```

## 3.9 Set 'Enable automatic forwards to remote domains' to 'False' (Scored)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-RemoteDomain -Identity Contoso -AutoForwardEnabled $false
```

## 3.10 Set 'Enable S/MIME for OWA 2010' to 'True' (Scored)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-OWAVirtualDirectory -identity "owa (Default Web Site)" -SMimeEnabled
$true
```

## 3.11 Set mailbox 'Turn on Administrator Audit Logging' to 'True' (Scored)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-AdminAuditLogConfig -AdminAuditLogEnabled true
```
