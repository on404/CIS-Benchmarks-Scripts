# Remediation steps - CIS Microsoft Exchange Server 2010 Benchmark v1.1.0 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Set 'Maximum send size - connector level' to '10240' (Automated)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
<strong>Set-SendConnector "Connection to Contoso.com" -MaxMessageSize 10240KB</strong>
```

## 1.2 Set 'Maximum receive size - organization level' to '10240' (Automated)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
<strong>Set-TransportConfig </strong><strong><span class="st">-<em>MaxReceiveSize</em></span> 10240KB</strong>
```

## 1.3 Set 'Enable Sender ID agent' to 'True' (Automated)

Level: L1

To remediate this settings, execute the following cmdlet :

```text
<span>Set-SenderIDConfig -Enabled $true</span>
```

## 1.4 Set 'External send connector authentication: DNS Routing' to 'True' (Manual)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-SendConnector "Connection to Contoso.com" -DNSRoutingEnabled $true
```

## 1.5 Set 'Configure Sender Filtering' to 'Reject' (Automated)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-SenderFilterConfig -Enabled $true
```

## 1.6 Set 'Enable Sender reputation' to 'True' (Automated)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-SenderReputationConfig -SenderBlockingEnabled $true -OpenProxyDetectionEnabled $true
```

## 1.7 Set 'Maximum number of recipients - organization level' to '5000' (Automated)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-TransportServer -Identity "Server01" -PickupDirectoryMaxRecipientsPerMessage 5000
```

## 1.8 Set 'External send connector authentication: Ignore Start TLS' to 'False' (Automated)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
<span>set-SendConnector </span><span><span>-identity <connector_name> </span>-IgnoreSTARTTLS: $false</span>
```

## 1.9 Set 'Configure login authentication for POP3' to 'SecureLogin' (Automated)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-PopSettings -LoginType SecureLogin
```

## 1.10 Set receive connector 'Configure Protocol logging' to 'Verbose' (Automated)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-ReceiveConnector "IDENTITY" -ProtocolLoggingLevel Verbose
```

## 1.11 Set send connector 'Configure Protocol logging' to 'Verbose' (Automated)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-SendConnector "IDENTITY" -ProtocolLoggingLevel Verbose
```

## 1.12 Set 'External send connector authentication: Domain Security' to 'True' (Automated)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
<em>set</em>-<em>sendconnector</em> -Identity <SendConnectorIdParameter> -<em>DomainSecureEnabled</em> $true
```

## 1.13 Set 'Message tracking logging - Transport' to 'True' (Automated)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-TransportServer Mailbox01 -MessageTrackingLogEnabled $true
```

## 1.14 Set 'Message tracking logging - Mailbox' to 'True' (Automated)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-TransportServer Mailbox01 -MessageTrackingLogEnabled $true
```

## 1.15 Set 'Configure login authentication for IMAP4' to 'SecureLogin' (Automated)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-ImapSettings<strong> -LoginType SecureLogin</strong>
```

## 1.16 Set 'Turn on Connectivity logging' to 'True' (Automated)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-TransportServer <Identity> -ConnectivityLogEnabled $true
```

## 1.17 Set 'Maximum send size - organization level' to '10240' (Automated)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
<strong>Set-TransportConfig -MaxSendSize 10240KB</strong>
```

## 1.18 Set 'Maximum receive size - connector level' to '10240' (Automated)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-ReceiveConnector "Connection from Contoso.com" -MaxMessageSize 10240KB
```

## 2.1 Set 'Mailbox quotas: Issue warning at' to '1991680' (Manual)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
<span>Set-MailboxDatabase <span>"EXCHANGE01\Mailbox Database"</span> -IssueWarningQuota 1991680KB</span>
```

## 2.2 Set 'Mailbox quotas: Prohibit send and receive at' to '2411520' (Manual)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-MailboxDatabase <span>"EXCHANGE01\Mailbox Database"</span>  -ProhibitSendReceiveQuota 2411520KB
```

## 2.3 Set 'Mailbox quotas: Prohibit send at' to '2097152' (Manual)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-MailboxDatabase <span>"EXCHANGE01\Mailbox Database"</span>  -ProhibitSendQuota 2097152KB
```

## 2.4 Set 'Keep deleted mailboxes for the specified number of days' to '30' (Automated)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-Mailboxdatabase "EXCHANGE01\Mailbox Database"  -MailboxRetention 30.00:00:00
```

## 2.5 Set 'Do not permanently delete items until the database has been backed up' to 'True' (Automated)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-MailboxDatabase <Mailbox Database Name> -RetainDeletedItemsUntilBackup $true
```

## 2.6 Set 'Allow simple passwords' to 'False' (Automated)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-ActiveSyncMailboxPolicy <Profile> -AllowSimpleDevicePassword $false
```

## 2.7 Set 'Enforce Password History' to '4' (Automated)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-ActiveSyncMailboxPolicy <Profile> -DevicePasswordHistory 4
```

## 2.8 Set 'Password Expiration' to '90' (Automated)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-ActiveSyncMailboxPolicy <Profile> -DevicePasswordExpiration 90
```

## 2.9 Set 'Minimum password length' to '4' (Automated)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-ActiveSyncMailboxPolicy <Profile> -MinDevicePasswordLength 4
```

## 2.10 Set 'Configure startup mode' to 'TLS' (Automated)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-UMServer -Identity MyUMServer1 -UMStartUpMode TLS
```

## 2.11 Set 'Refresh interval' to '1' (Automated)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-ActiveSyncMailboxPolicy -Identity MyPolicy -DevicePolicyRefreshInterval 00:60:00
```

## 2.12 Set 'Configure dial plan security' to 'Secured' (Automated)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-UMDialPlan -identity MySecureDialPlan -VoIPSecurity Secured
```

## 2.13 Set 'Allow access to voicemail without requiring a PIN' to 'False' (Automated)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-UMMailboxPolicy -id MyUMMailboxPolicy -AllowPinlessVoiceMailAccess $false
```

## 2.14 Set 'Retain deleted items for the specified number of days' to '14' (Automated)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-MailboxDatabase -Identity MDB2 -DeletedItemRetention 14
```

## 2.15 Set 'Allow unmanaged devices' to 'False' (Automated)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-ActiveSyncMailboxPolicy -Identity MyPolicy -AllowNonProvisionableDevices $false
```

## 2.16 Set 'Require encryption on device' to 'True' (Automated)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-ActiveSyncMailboxPolicy -Identity:<em>SalesPolicy</em> -<em>RequireDeviceEncryption $true</em>
```

## 2.17 Set 'Time without user input before password must be re- entered' to '15' (Automated)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-ActiveSyncMailboxPolicy -Identity MyPolicy -MaxInactivityTimeDeviceLock 00:15:00
```

## 2.18 Set 'Require alphanumeric password' to 'True' (Automated)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-ActiveSyncMailboxPolicy -Identity MyPolicy -AlphanumericDevicePasswordRequired $true
```

## 2.19 Set 'Require client MAPI encryption' to 'True' (Automated)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-CASMailbox <Profile> -MAPIEnabled $true
```

## 2.20 Set 'Number of attempts allowed' to '10' (Automated)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-ActiveSyncMailboxPolicy -Identity MyPolicy -MaxDevicePasswordFailedAttempts 10
```

## 2.21 Set 'Require password' to 'True' (Automated)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-ActiveSyncMailboxPolicy -Identity MyPolicy -DevicePasswordEnabled $true
```

## 3.1 Set cmdlets 'Turn on Administrator Audit Logging' to 'True' (Automated)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-AdminAuditLogConfig -AdminAuditLogCmdlets *
```

## 3.2 Set 'Require Client Certificates' to 'Required' (Manual)

Level: L1

To remediate this setting, use the following steps to configure IIS Server:

```text
http://technet.microsoft.com/en-us/library/bb266938%28v=exchg.141%29.aspx
```

## 3.3 Set 'Turn on script execution' to 'RemoteSigned' (Automated)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-ExecutionPolicy RemoteSigned
```

## 3.4 Set 'Turn on Administrator Audit Logging' to 'True' (Automated)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-AdminAuditLogConfig -AdminAuditLogEnabled $True
```

## 3.5 Set 'Enable automatic replies to remote domains' to 'False' (Automated)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-RemoteDomain -Identity Contoso -AutoReplyEnabled $false
```

## 3.6 Set 'Allow basic authentication' to 'False' (Automated)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-OwaVirtualDirectory -Identity "owa (Default Web Site)" -BasicAuthentication $false
```

## 3.7 Set 'Enable non-delivery reports to remote domains' to 'False' (Automated)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-RemoteDomain -Identity Contoso -NDREnabled $false
```

## 3.8 Set 'Enable OOF messages to remote domains' to 'None' (Automated)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-RemoteDomain "RemoteDomain" -AllowedOOFType None
```

## 3.9 Set 'Enable automatic forwards to remote domains' to 'False' (Automated)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-RemoteDomain -Identity Contoso -AutoForwardEnabled $false
```

## 3.10 Set 'Enable S/MIME for OWA 2010' to 'True' (Automated)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-OWAVirtualDirectory -identity "owa (Default Web Site)" -SMimeEnabled $true
```

## 3.11 Set mailbox 'Turn on Administrator Audit Logging' to 'True' (Automated)

Level: L1

To remediate this setting, execute the following PowerShell cmdlet:

```text
Set-AdminAuditLogConfig -AdminAuditLogEnabled true
```
