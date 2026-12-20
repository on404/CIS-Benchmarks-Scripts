# Remediation steps - CIS Microsoft Exchange Server 2019 Benchmark v1.0.1

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Ensure 'Enable sender ID agent' is configured (Automated)

Level: L1

To implement the recommended state, execute the below cmdlet:

```text
Set-SenderIDConfig -Enabled $true -SpoofedDomainAction Reject
```

## 1.2 Ensure 'Configure sender filtering' is set to 'Enabled' (Automated)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-SenderFilterConfig -Enabled $true
```

## 1.3 Ensure 'Sender reputation' is configured (Automated)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-SenderReputationConfig -Enabled $true -SenderBlockingEnabled $true -OpenProxyDetectionEnabled $true -SrlBlockThreshold 6
```

## 1.4 Ensure ‘Blank sender field’ is configured (Automated)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-SenderFilterConfig -Action Reject -BlankSenderBlockingEnabled $true
```

## 1.5 Ensure ‘Spam quarantine mailbox exists’ is set to ‘<SmtpAddress>’ (Manual)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-ContentFilterConfig -QuarantineMailbox <'QuarantineMailbox SmtpAddress'>
```

## 1.6 Ensure 'SCL Quarantine' is 'Enabled' (Automated)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-ContentFilterConfig -SCLQuarantineEnabled $true -SCLRejectThreshold 8 -SCLQuarantineThreshold 6
```

NOTE: The SCLRejectThreshold must be greater than the
SCLQuarantineThreshold when enabling the Quarantine and is why it is changed in
this instance.

## 1.7 Ensure ‘Nonexistent recipients’ is set to ‘True’ (Manual)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-RecipientFilterConfig -RecipientValidationEnabled $true
```

## 1.8 Ensure 'Attachment Filtering Agent' is configured (Automated)

Level: L1

Execute the following cmdlet to enable the Filtering Agent:

```text
Enable-TransportAgent "Attachment Filtering Agent"
```

Execute the bellow script to create the desired attachment filtering state:

```text
$attachmentExtensions = @(
    "*.ace", "*.ade", "*.adp", "*.ani", "*.app", "*.appx", "*.arj", "*.asx", "*.bas", "*.bat", "*.cab", "*.chm",
    "*.cmd", "*.com", "*.cpl", "*.crt", "*.csh", "*.dbf", "*.dcr", "*.deb", "*.dex", "*.dif", "*.dir", "*.dll",
    "*.doc", "*.dot", "*.docm", "*.elf", "*.exe", "*.fxp", "*.hlp", "*.hta", "*.htc", "*.htm", "*.html", "*.img",
    "*.inf", "*.ins", "*.iso", "*.isp", "*.jar", "*.jnlp", "*.js", "*.jse", "*.kext", "*.ksh", "*.lha", "*.lib",
    "*.lnk", "*.lzh", "*.macho", "*.mda", "*.mdb", "*.mde", "*.mdt", "*.mdw", "*.mdz", "*.mht", "*.mhtml", "*.msc",
    "*.msi", "*.msix", "*.msp", "*.mst", "*.ops", "*.pcd", "*.pif", "*.plg", "*.ppa", "*.ppt", "*.ppam", "*.prf",
    "*.prg", "*.ps1", "*.ps11", "*.ps11xml", "*.ps1xml", "*.ps2", "*.ps2xml", "*.psc1", "*.psc2", "*.reg", "*.rev",
    "*.scf", "*.scr", "*.sct", "*.shb", "*.shs", "*.shtm", "*.shtml", "*.slk", "*.spl", "*.stm", "*.swf", "*.sys",
    "*.uif", "*.url", "*.vb", "*.vbe", "*.vbs", "*.vxd", "*.wsc", "*.wsf", "*.wsh", "*.xlam", "*.xla", "*.xlc",
    "*.xll", "*.xls", "*.xlsm", "*.xlt", "*.xlw", "*.xml", "*.xnk", "*.xz", "*.z"
)
foreach ($extension in $attachmentExtensions) {
    $result = Add-AttachmentFilterEntry -Name $extension -Type FileName -ErrorAction SilentlyContinue
    if ($result) {
        Write-Host "Successfully added attachment $extension" -ForegroundColor Green
    } else {
        Write-Host "Attachment $extension already exists in the list." -ForegroundColor Red
    }
}
```

## 1.9 Ensure 'Maximum receive size: Connector level' is set to '25' (Automated)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-ReceiveConnector "Connection from Contoso.com" -MaxMessageSize 25MB
```

OR
Perform the following actions:
1. Launch the EAC (Exchange Administrative Center).
2. Go to "Mail Flow" on the left and click on the "Receive Connectors" tab.
3. Double-click on the receive connector to be modified.
4. Change the Maximum receive message size (MB): to25and click Save.

## 1.10 Ensure 'Transport Pickup Directory Path' is not set (Automated)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet to
disable the Pickup Directory on the Edge Transport server:

```text
Get-TransportService | Set-TransportService -PickupDirectoryPath $null
```

## 1.11 Ensure ‘Exchange recipient filter’ is set to ‘True’ (Automated)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-RecipientFilterConfig -Enabled $true
```

## 1.12 Ensure ‘Internet-facing receive connectors’ is set to ‘Tls, BasicAuth, BasicAuthRequireTLS’ (Automated)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-ReceiveConnector -Identity <'IdentityName'> -AuthMechanism 'Tls, BasicAuth, BasicAuthRequireTLS'
```

Note: If more than one receive connector exists on the Edge Transport server, run this
command to update all receive connectors.

```text
Get-ReceiveConnector | Set-ReceiveConnector -AuthMechanism 'Tls, BasicAuth, BasicAuthRequireTLS'
```

## 2.1.1 Ensure 'Mailbox quotas: Issue warning at' is set to '<value>' (Automated)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-MailboxDatabase "Mailbox Database" -IssueWarningQuota <value>KB
```

OR
Perform the following actions:
1. Launch the EAC (Exchange Administrative Center).
2. Go to "Servers" on the left and click on the "Databases" tab.
3. Double-click the database and go to the "Limits" settings.
4. Change Issue a warning at (GB): to \<value\> and click Save.

## 2.1.2 Ensure 'Retain deleted items for the specified number of days' is set to '14' (Automated)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-MailboxDatabase "Mailbox Database" -DeletedItemRetention 14
```

OR
Perform the following actions:
1. Launch the EAC (Exchange Administrative Center).
2. Go to "Servers" on the left and click on the "Databases" tab.
3. Double-click the database and go to the "Limits" settings.
4. Change Keep deleted items for (days): to 14 and click Save.

## 2.1.3 Ensure 'Mailbox quotas: Prohibit send and receive at' is set to '<value>' (Automated)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-MailboxDatabase "Mailbox Database" -ProhibitSendReceiveQuota <value>GB
```

OR
Perform the following actions:
1. Launch the EAC (Exchange Administrative Center).
2. Go to "Servers" on the left and click on the "Databases" tab.
3. Double-click the database and go to the "Limits" settings.
4. Change Prohibit send and receive at (GB): to \<value\>and click
Save.

## 2.1.4 Ensure 'Mailbox quotas: Prohibit send at' is set to '<value>' (Automated)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-MailboxDatabase "Mailbox Database"  -ProhibitSendQuota <value>
```

OR
Perform the following actions:
1. Launch the EAC (Exchange Administrative Center).
2. Go to "Servers" on the left and click on the "Databases" tab.
3. Double-click the database and go to the "Limits" settings.
4. Change Prohibit send at (GB): to \<value\> and click Save.

## 2.1.5 Ensure 'Keep deleted mailboxes for the specified number of days' is set to '30' (Automated)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-Mailboxdatabase "Mailbox Database" -MailboxRetention 30.00:00:00
```

OR
Perform the following actions:
1. Launch the EAC (Exchange Administrative Center).
2. Go to "Servers" on the left and click on the "Databases" tab.
3. Double-click the database and go to the "Limits" settings.
4. Change Keep deleted mailboxes for (days): to 30 and click Save.

## 2.1.6 Ensure 'Do not permanently delete items until the database has been backed up' is set to 'True' (Automated)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-MailboxDatabase "Mailbox Database" -RetainDeletedItemsUntilBackup $true
```

OR
Perform the following actions:
1. Launch the EAC (Exchange Administrative Center).
2. Go to "Servers" on the left and click on the "Databases" tab.
3. Double-click the database and go to the "Limits" settings.
4. Ensure the Don't permanently delete items until the database
is backed up box is checked and click Save.

## 2.2.1 Ensure 'Transport Pickup Directory Path' is not set (Automated)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet to
disable the Pickup Directory on all servers with the Mailbox role

```text
Get-TransportService | Set-TransportService -PickupDirectoryPath $null
```

NOTE: Edge Transport Servers must be configured directly.

## 2.2.2 Ensure 'Maximum send size: Organization level' is set to '25' (Automated)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-TransportConfig -MaxSendSize 25MB
```

OR
Perform the following actions:
1. Launch the EAC (Exchange Administrative Center).
2. Go to "Mail Flow" on the left and click on the "Send Connectors" tab.
3. Click on "..." and select "Organization Transport Settings".
4. Change the Maximum send message size (MB): to 25 and click Save.

## 2.2.3 Ensure 'Maximum receive size: Organization level' is set to '25' (Automated)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-TransportConfig -MaxReceiveSize 25MB
```

OR
Perform the following actions:
1. Launch the EAC (Exchange Administrative Center).
2. Go to "Mail Flow" on the left and click on the "Receive Connectors" tab.
3. Click on "..." and select "Organization Transport Settings"
4. Change the Maximum receive message size (MB): to 25 and click Save.

## 2.2.4 Ensure 'Maximum send size: Connector level' is set to '25' (Automated)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-SendConnector "Connection to Contoso.com" -MaxMessageSize 25MB
```

OR
Perform the following actions via the GUI:
1. Launch the EAC (Exchange Administrative Center).
2. Go to "Mail Flow" on the left and click on the "Send Connectors" tab.
3. Double-click on the send connector to be modified.
4. Change the Maximum send message size (MB): to 25 and click Save.

## 2.2.5 Ensure 'Maximum receive size: Connector level' is set to '25' (Automated)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-ReceiveConnector "Connection from Contoso.com" -MaxMessageSize 25MB
```

To set MaxMessageSize on all receive connectors this command can be executed:

```text
Get-ReceiveConnector | Set-ReceiveConnector -MaxMessageSize 25MB
```

OR
Perform the following actions:
1. Launch the EAC (Exchange Administrative Center).
2. Go to "Mail Flow" on the left and click on the "Receive Connectors" tab.
3. Double-click on the receive connector to be modified.
4. Change the Maximum receive message size (MB): to25and click Save.

## 2.2.6 Ensure ‘Send connector timeout’ is set to '10' (Automated)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-SendConnector -Identity <'IdentityName'> -ConnectionInactivityTimeOut 00:10:00
```

## 2.2.7 Ensure ‘Receive connector timeout’ is set to '5' (Automated)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-ReceiveConnector -Identity <IdentityName> -ConnectionTimeout 00:05:00
```

Repeat the procedures for each Receive connector.

## 2.2.8 Ensure 'External send connector authentication: DNS routing' is set to 'True' (Automated)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-SendConnector "Connection to Contoso.com" -DNSRoutingEnabled $true
```

## 2.2.9 Ensure 'External send connector authentication: IgnoreStartTLS' is set to 'False' (Automated)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-SendConnector "Connector Name" -IgnoreSTARTTLS $false
```

## 2.2.10 Ensure 'External send connector authentication: Domain security' is set to 'True' (Automated)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-SendConnector "Connector name" -DomainSecureEnabled $true
```

## 2.3.1 Ensure 'Enable non-delivery reports to remote domains' is set to 'False' (Automated)

Level: L2

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-RemoteDomain "RemoteDomain" -NDREnabled $false
```

## 2.3.2 Ensure 'Enable OOF messages to remote domains' is set to 'None' (Automated)

Level: L2

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-RemoteDomain "RemoteDomain" -AllowedOOFType None
```

## 2.3.3 Ensure 'Enable automatic replies to remote domains' is set to 'False' (Automated)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-RemoteDomain "RemoteDomain" -AutoReplyEnabled $false
```

## 2.3.4 Ensure 'Enable automatic forwards to remote domains' is set to 'False' (Automated)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-RemoteDomain "RemoteDomain" -AutoForwardEnabled $false
```

## 2.3.5 Ensure 'Enable S/MIME for OWA' is set to 'True' (Automated)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-OWAVirtualDirectory "owa (Default Web Site)" -SMimeEnabled $true
```

## 2.3.6 Ensure 'Require client MAPI encryption' is set to 'True' (Automated)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-RpcClientAccess -Server "Server" -EncryptionRequired $true
```

## 2.4.1 Ensure 'POP3' Windows services are 'Disabled' (Automated)

Level: L1

To implement the recommended state, execute the following PowerShell commands:

```text
Stop-Service MSExchangePop3,MSExchangePop3BE
Get-Service MSExchangePOP3,MSExchangePOP3BE | Set-Service -StartupType Disabled
```

## 2.4.2 Ensure 'IMAP4' Windows services are 'Disabled' (Automated)

Level: L1

To implement the recommended state, execute the following PowerShell commands:

```text
Stop-Service MSExchangeImap4,MSExchangeIMAP4BE
Get-Service MSExchangeImap4,MSExchangeIMAP4BE | Set-Service -StartupType Disabled
```

## 2.4.3 Ensure 'Receive connector’ is set to ‘TLS’ (Manual)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-ReceiveConnector -Identity <'IdentityName'> -AuthMechanism 'Tls'
```

Note: If more than one receive connector exists on the mailbox server, run this
command to update all receive connectors.

```text
Get-ReceiveConnector | Set-ReceiveConnector -AuthMechanism 'Tls'
```

## 2.4.4 Ensure ‘Send Exchange Customer Experience reports’ is set to ‘False’ (Automated)

Level: L2

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-OrganizationConfig -CustomerFeedbackEnabled $false
```

## 2.4.5 Ensure 'SMTP automated banner response’ is set to ‘220 SMTP Server Ready’ (Automated)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-ReceiveConnector -Identity <'IdentityName'> -Banner '220 SMTP Server Ready'
```

## 3.1 Ensure 'Allow simple passwords' is set to 'False' (Automated)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-MobileDeviceMailboxPolicy "Profile" -AllowSimplePassword $false
```

OR
Perform the following actions:
1. Launch the EAC (Exchange Administrative Center).
2. Go to "Mobile" on the left and click on the "Mobile device mailbox policies" tab.
3. Double-click the policy you wish to modify and go to the "Security" settings.
4. Ensure the Allow simple passwords box is not checked and click Save.

## 3.2 Ensure 'Allow unmanaged devices' is set to 'False' (Automated)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-MobileDeviceMailboxPolicy "Profile" -AllowNonProvisionableDevices $false
```

OR
Perform the following actions:
1. Launch the EAC (Exchange Administrative Center).
2. Go to "Mobile" on the left and click on the "Mobile device mailbox policies" tab.
3. Double-click the policy you wish to modify and go to the "General" settings.
4. Ensure the Allow mobile devices that don't fully support these
policies to synchronize box is not checked and click Save.

## 3.3 Ensure 'Enforce password history' is set to '4' or greater (Automated)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-MobileDeviceMailboxPolicy "Profile" -PasswordHistory 4
```

OR
Perform the following actions:
1. Launch the EAC (Exchange Administrative Center).
2. Go to "Mobile" on the left and click on the "Mobile device mailbox policies" tab.
3. Double-click the policy you wish to modify and go to the "Security" settings.
4. Change the Password recycle count to 4 and click Save.

## 3.4 Ensure 'Minimum password length' is set to '4' or more (Automated)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-MobileDeviceMailboxPolicy "Profile" -MinPasswordLength 4
```

OR
Perform the following actions:
1. Launch the EAC (Exchange Administrative Center).
2. Go to "Mobile" on the left and click on the "Mobile device mailbox policies" tab.
3. Double-click the policy you wish to modify and go to the "Security" settings.
4. Ensure the Minimum password length box is checked and change the
value to 4 and click Save

## 3.5 Ensure 'Number of attempts allowed' is set to '10' (Automated)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-MobileDeviceMailboxPolicy "Profile" -MaxPasswordFailedAttempts 10
```

## 3.6 Ensure 'Password expiration' is set to '365' or less (Automated)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-MobileDeviceMailboxPolicy "Profile" -PasswordExpiration 90
```

OR
Perform the following actions:
1. Launch the EAC (Exchange Administrative Center).
2. Go to "Mobile" on the left and click on the "Mobile device mailbox policies" tab.
3. Double-click the policy you wish to modify and go to the "Security" settings.
4. Ensure the Enforce password lifetime (days) box is checked change
the value to 365 and click Save

## 3.7 Ensure 'Refresh interval' is set to '1' (Automated)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-MobileDeviceMailboxPolicy "Profile" -DevicePolicyRefreshInterval '1:00:00'
```

## 3.8 Ensure 'Require alphanumeric password' is set to 'True' (Automated)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-MobileDeviceMailboxPolicy "Profile" -AlphanumericPasswordRequired $true
```

OR
Perform the following actions:
1. Launch the EAC (Exchange Administrative Center).
2. Go to "Mobile" on the left and click on the "Mobile device mailbox policies" tab.
3. Double-click the policy you wish to modify and go to the "Security" settings.
4. Ensure the Require an alphanumeric password box is checked and click
Save.

## 3.9 Ensure 'Require encryption on device' is set to 'True' (Automated)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-MobileDeviceMailboxPolicy "Profile" -RequireDeviceEncryption $true
```

OR
Perform the following actions:
1. Launch the EAC (Exchange Administrative Center).
2. Go to "Mobile" on the left and click on the "Mobile device mailbox policies" tab.
3. Double-click the policy you wish to modify and go to the "Security" settings.
4. Ensure the Require encryption on device box is checked and click Save

## 3.10 Ensure 'Require password' is set to 'True' (Automated)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-MobileDeviceMailboxPolicy "Profile" -PasswordEnabled $true
```

OR
Perform the following actions:
1. Launch the EAC (Exchange Administrative Center).
2. Go to "Mobile" on the left and click on the "Mobile device mailbox policies" tab.
3. Double-click the policy you wish to modify and go to the "Security" settings.
4. Ensure the Require a password box is checked and click Save.

## 3.11 Ensure 'Time without user input before password must be re-entered' is set to '15' (Automated)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-MobileDeviceMailboxPolicy "Profile" -MaxInactivityTimeLock 00:15:00
```

OR
Perform the following actions:
1. Launch the EAC (Exchange Administrative Center).
2. Go to "Mobile" on the left and click on the "Mobile device mailbox policies" tab.
3. Double-click the policy you wish to modify and go to the "Security" settings.
4. Ensure the Require sign-in after the device has been inactive
for (minutes) box is checked and change the value to 15 and click Save.

## 4.1 Ensure 'Receive connector: Configure protocol logging' is set to 'Verbose' (Automated)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-ReceiveConnector "IDENTITY" -ProtocolLoggingLevel Verbose
```

OR
Perform the following actions:
1. Launch the EAC (Exchange Administrative Center).
2. Go to "Mail Flow" on the left and click on the "Receive Connectors" tab.
3. Double-click on the receive connector to be modified.
4. Change the Protocol logging level to Verbose and click Save.

## 4.2 Ensure 'Turn on administrator audit logging' is set to '<values>' (Automated)

Level: L1

To implement the recommended state, execute the following PowerShell script:

```text
$params = @{
    AdminAuditLogEnabled = $True
    AdminAuditLogCmdlets = '*'
    AdminAuditLogParameters = '*'
    AdminAuditLogExcludedCmdlets = $null
    AdminAuditLogAgeLimit = '90.00:00:00'
    LogLevel = 'Verbose'
}
Set-AdminAuditLogConfig @params
```

## 4.3 Ensure 'Turn on connectivity logging' is set to 'True' (Automated)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-TransportService "EXCHANGE1" -ConnectivityLogEnabled $true
```

OR
Perform the following actions:
1. Launch the EAC (Exchange Administrative Center).
2. Go to "Servers" on the left and click on the "Servers" tab.
3. Double-click the server and go to the "Transport logs" settings.
4. Ensure the Enable connectivity log box is checked and click Save.

## 4.4 Ensure 'Send connector: Configure protocol logging' is set to 'Verbose' (Automated)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-SendConnector "IDENTITY" -ProtocolLoggingLevel Verbose
```

OR
Perform the following actions:
1. Launch the EAC (Exchange Administrative Center).
2. Go to "Mail Flow" on the left and click on the "Send Connectors" tab.
3. Double-click on the send connector to be modified.
4. Change the Protocol logging level to Verbose and click Save.

## 4.5 Ensure 'Message tracking logging' is set to 'True' (Automated)

Level: L1

To implement the recommended state, execute the following PowerShell cmdlet:

```text
Set-TransportService "EXCHANGE1" -MessageTrackingLogEnabled $true
```
