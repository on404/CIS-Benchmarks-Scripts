# Remediation steps - CIS Microsoft Exchange Server 2016 Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Set 'Maximum send size - connector level' to '10240' (Not Scored)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-SendConnector "Connection to Contoso.com" -MaxMessageSize 10240KB
```

## 1.2 Set 'Maximum receive size - organization level' to '10240' (Not Scored)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-TransportConfig -MaxReceiveSize 10240KB
```

## 1.3 Set 'Enable Sender ID agent' to 'True' (Scored)

Level: L1

To remediate this settings, execute the following cmdlet:

```text
Set-SenderIDConfig -Enabled $true
```

## 1.4 Set 'External send connector authentication: DNS Routing' to 'True' (Not Scored)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-SendConnector "Connection to Contoso.com" -DNSRoutingEnabled $true
```

## 1.5 Set 'Configure Sender Filtering' to 'Enabled' (Scored)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-SenderFilterConfig -Enabled $true
```

## 1.6 Set 'Enable Sender reputation' to 'True' (Scored)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-SenderReputationConfig -SenderBlockingEnabled $true -OpenProxyDetectionEnabled $true
```

## 1.7 Set 'Maximum number of recipients - organization level' to '5000' (Scored)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
 Set-TransportService -Identity "Server01" -PickupDirectoryMaxRecipientsPerMessage 5000
```

## 1.8 Set 'External send connector authentication: Ignore Start TLS' to 'False' (Scored)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
set-SendConnector -identity <connector_name> -IgnoreSTARTTLS: $false
```

## 1.9 Set 'Configure login authentication for POP3' to 'SecureLogin' (Scored)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-PopSettings -LoginType SecureLogin
```

## 1.10 Set receive connector 'Configure Protocol logging' to 'Verbose' (Scored)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-ReceiveConnector "<IDENTITY>" -ProtocolLoggingLevel Verbose
```

## 1.11 Set send connector 'Configure Protocol logging' to 'Verbose' (Scored)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-SendConnector "IDENTITY" -ProtocolLoggingLevel Verbose
```

## 1.12 Set 'External send connector authentication: Domain Security' to 'True' (Scored)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
set-sendconnector -Identity <SendConnectorIdParameter> -DomainSecureEnabled $true
```

## 1.13 Set 'Message tracking logging - Transport' to 'True' (Scored)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-TransportService EXCHANGE1 -MessageTrackingLogEnabled $true
```

## 1.14 Set 'Message tracking logging - Mailbox' to 'True' (Scored)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-TransportService  EXCHANGE1 -MessageTrackingLogEnabled $true
```

## 1.15 Set 'Configure login authentication for IMAP4' to 'SecureLogin' (Scored)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-ImapSettings -LoginType SecureLogin
```

## 1.16 Set 'Turn on Connectivity logging' to 'True' (Scored)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-TransportService EXCHANGE1 -ConnectivityLogEnabled $true
```

## 1.17 Set 'Maximum send size - organization level' to '10240' (Scored)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-TransportConfig -MaxSendSize 10240KB
```

## 1.18 Set 'Maximum receive size - connector level' to '10240' (Scored)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-ReceiveConnector "Connection from Contoso.com" -MaxMessageSize 10240KB
```

## 2.1 Set 'Mailbox quotas: Issue warning at' to '1991680' (Not Scored)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-MailboxDatabase "EXCHANGE01\Mailbox Database" -IssueWarningQuota 1991680KB
```

## 2.2 Set 'Mailbox quotas: Prohibit send and receive at' to '2411520' (Not Scored)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-MailboxDatabase "EXCHANGE01\Mailbox Database" -ProhibitSendReceiveQuota 2411520KB
```

## 2.3 Set 'Mailbox quotas: Prohibit send at' to '2097152' (Not Scored)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-MailboxDatabase "EXCHANGE01\Mailbox Database"  -ProhibitSendQuota 2097152KB
```

## 2.4 Set 'Keep deleted mailboxes for the specified number of days' to '30' (Scored)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-Mailboxdatabase "EXCHANGE01\Mailbox Database" -MailboxRetention 30.00:00:00
```

## 2.5 Set 'Do not permanently delete items until the database has been backed up' to 'True' (Scored)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-MailboxDatabase <Mailbox Database Name> -RetainDeletedItemsUntilBackup $true
```

## 2.6 Set 'Allow simple passwords' to 'False' (Scored)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-MobileDeviceMailboxPolicy <Profile> -AllowSimplePassword $false
```

## 2.7 Set 'Enforce Password History' to '4' or greater (Scored)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-MobileDeviceMailboxPolicy <Profile> -PasswordHistory 4
```

## 2.8 Set 'Password Expiration' to '90' or less (Scored)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-MobileDeviceMailboxPolicy default -PasswordExpiration 90
```

## 2.9 Set 'Minimum password length' to '4' or greater (Scored)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-MobileDeviceMailboxPolicy default -MinPasswordLength 4
```

## 2.10 Set 'Configure startup mode' to 'TLS' (Scored)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-UMService -Identity Exchange1 -UMStartUpMode TLS
```

## 2.11 Set 'Refresh interval' to '1' (Scored)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-MobileDeviceMailboxPolicy -Identity default -DevicePolicyRefreshInterval '1:00:00'
```

## 2.12 Set 'Configure dial plan security' to 'Secured' (Scored)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-UMDialPlan -identity MySecureDialPlan -VoIPSecurity Secured
```

## 2.13 Set 'Allow access to voicemail without requiring a PIN' to 'False' (Scored)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-UMMailboxPolicy -id MyUMMailboxPolicy -AllowPinlessVoiceMailAccess $false
```

## 2.14 Set 'Retain deleted items for the specified number of days' to '14' (Scored)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-MailboxDatabase -Identity MDB2 -DeletedItemRetention 14
```

## 2.15 Set 'Allow unmanaged devices' to 'False' (Scored)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-MobileDeviceMailboxPolicy -Identity default -AllowNonProvisionableDevices $false
```

## 2.16 Set 'Require encryption on device' to 'True' (Scored)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-MobileDeviceMailboxPolicy -Identity default -RequireDeviceEncryption $true
```

## 2.17 Set 'Time without user input before password must be re-entered' to '15' (Scored)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-MobileDeviceMailboxPolicy -Identity Default  -MaxInactivityTimeLock 00:15:00
```

## 2.18 Set 'Require alphanumeric password' to 'True' (Scored)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-MobileDeviceMailboxPolicy -Identity Default -AlphanumericPasswordRequired $true
```

## 2.19 Set 'Require client MAPI encryption' to 'True' (Scored)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-RpcClientAccess -Server CAS01 -EncryptionRequired $true
```

## 2.20 Set 'Number of attempts allowed' to '10' (Scored)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-MobileDeviceMailboxPolicy -Identity Default -MaxPasswordFailedAttempts 10
```

## 2.21 Set 'Require password' to 'True' (Scored)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-MobileDeviceMailboxPolicy -Identity Default -PasswordEnabled $true
```

## 3.1 Set cmdlets 'Turn on Administrator Audit Logging' to 'True' (Scored)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-AdminAuditLogConfig -AdminAuditLogCmdlets *
```

## 3.2 Set 'Require Client Certificates' to 'Required' (Not Scored)

Level: L1

Please refer to the URL in the "References" section below.

## 3.3 Set 'Turn on script execution' to 'RemoteSigned' (Scored)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-ExecutionPolicy RemoteSigned
```

## 3.4 Set 'Turn on Administrator Audit Logging' to 'True' (Scored)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-AdminAuditLogConfig -AdminAuditLogEnabled $True
```

## 3.5 Set 'Enable automatic replies to remote domains' to 'False' (Scored)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-RemoteDomain -Identity Default -AutoReplyEnabled $false
```

## 3.6 Set 'Allow basic authentication' to 'False' (Scored)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-OwaVirtualDirectory -Identity "owa (Default Web Site)" -BasicAuthentication $false
```

## 3.7 Set 'Enable non-delivery reports to remote domains' to 'False' (Scored)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-RemoteDomain -Identity Contoso -NDREnabled $false
```

## 3.8 Set 'Enable OOF messages to remote domains' to 'None' (Scored)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-RemoteDomain "RemoteDomain" -AllowedOOFType None
```

## 3.9 Set 'Enable automatic forwards to remote domains' to 'False' (Scored)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-RemoteDomain -Identity Contoso -AutoForwardEnabled $false
```

## 3.10 Set 'Enable S/MIME for OWA 2010' to 'True' (Scored)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-OWAVirtualDirectory -identity "owa (Default Web Site)" -SMimeEnabled $true
```

## 3.11 Set mailbox 'Turn on Administrator Audit Logging' to 'True' (Scored)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-AdminAuditLogConfig -AdminAuditLogEnabled $true
```
