# Remediation steps - CIS Microsoft Windows 8 Benchmark v1.0.0 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1.1.1 Set 'Account lockout threshold' to '5 invalid logon attempt(s)' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to 5
invalid logon attempt(s).

```text
Computer Configuration\Windows Settings\Security Settings\Account Policies\Account Lockout Policy\Account lockout threshold
```

## 1.1.1.2 Set 'Account lockout duration' to '15 or more minute(s)' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to 15 or
more minute(s).

```text
Computer Configuration\Windows Settings\Security Settings\Account Policies\Account Lockout Policy\Account lockout duration
```

## 1.1.1.3 Set 'Reset account lockout counter after' to '15 minute(s)' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to 15
minute(s).

```text
Computer Configuration\Windows Settings\Security Settings\Account Policies\Account Lockout Policy\Reset account lockout counter after
```

## 1.1.1.4 Set 'Minimum password length' to '14 or more character(s)' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to 14 or
more character(s).

```text
Computer Configuration\Windows Settings\Security Settings\Account Policies\Password Policy\Minimum password length
```

## 1.1.1.5 Set 'Enforce password history' to '24 or more password(s)' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to 24 or
more password(s).

```text
Computer Configuration\Windows Settings\Security Settings\Account Policies\Password Policy\Enforce password history
```

## 1.1.1.6 Set 'Password must meet complexity requirements' to 'Enabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Windows Settings\Security Settings\Account Policies\Password Policy\Password must meet complexity requirements
```

## 1.1.1.7 Set 'Store passwords using reversible encryption' to 'Disabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Disabled.

```text
Computer Configuration\Windows Settings\Security Settings\Account Policies\Password Policy\Store passwords using reversible encryption
```

## 1.1.1.8 Set 'Minimum password age' to '1 or more day(s)' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to 1 or
more day(s).

```text
Computer Configuration\Windows Settings\Security Settings\Account Policies\Password Policy\Minimum password age
```

## 1.1.1.9 Set 'Maximum password age' to '60 or fewer days' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to 60 or
fewer days.

```text
Computer Configuration\Windows Settings\Security Settings\Account Policies\Password Policy\Maximum password age
```

## 1.1.2.1 Set 'Audit Policy: Privilege Use: Sensitive Privilege Use' to 'Success and Failure' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Success and Failure.

```text
Computer Configuration\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Privilege Use\Audit Policy: Privilege
Use: Sensitive Privilege Use
```

## 1.1.2.2 Set 'Audit Policy: Account Management: Other Account Management Events' to 'Success and Failure' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Success and Failure.

```text
Computer Configuration\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Account Management\Audit Policy: Account
Management: Other Account Management Events
```

## 1.1.2.3 Set 'Audit Policy: Logon-Logoff: IPsec Quick Mode' to 'No Auditing' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to No
Auditing.

```text
Computer Configuration\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Logon/Logoff\Audit Policy: Logon-Logoff: IPsec Quick Mode
```

## 1.1.2.4 Set 'Audit Policy: Detailed Tracking: RPC Events' to 'No Auditing' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to No
Auditing.

```text
Computer Configuration\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Detailed Tracking\Audit Policy: Detailed
Tracking: RPC Events
```

## 1.1.2.5 Set 'Audit Policy: DS Access: Directory Service Access' to 'No Auditing' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to No
Auditing.

```text
Computer Configuration\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\DS Access\Audit Policy: DS Access: Directory Service Access
```

## 1.1.2.6 Set 'Audit Policy: Policy Change: MPSSVC Rule-Level Policy Change' to 'No Auditing' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to No
Auditing.

```text
Computer Configuration\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Policy Change\Audit Policy: Policy
Change: MPSSVC Rule-Level Policy Change
```

## 1.1.2.7 Set 'Audit Policy: Account Management: Distribution Group Management' to 'No Auditing' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to No
Auditing.

```text
Computer Configuration\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Account Management\Audit Policy: Account
Management: Distribution Group Management
```

## 1.1.2.8 Set 'Audit Policy: Detailed Tracking: Process Termination' to 'No Auditing' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to No
Auditing.

```text
Computer Configuration\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Detailed Tracking\Audit Policy: Detailed
Tracking: Process Termination
```

## 1.1.2.9 Set 'Audit Policy: Object Access: Detailed File Share' to 'No Auditing' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to No
Auditing.

```text
Computer Configuration\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Object Access\Audit Policy: Object
Access: Detailed File Share
```

## 1.1.2.10 Set 'Audit Policy: Account Management: User Account Management' to 'Success and Failure' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Success and Failure.

```text
Computer Configuration\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Account Management\Audit Policy: Account
Management: User Account Management
```

## 1.1.2.11 Set 'Audit Policy: Account Management: Computer Account Management' to 'No Auditing' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to No
Auditing.

```text
Computer Configuration\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Account Management\Audit Policy: Account
Management: Computer Account Management
```

## 1.1.2.12 Set 'Audit Policy: System: Security System Extension' to 'Success and Failure' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Success and Failure.

```text
Computer Configuration\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\System\Audit Policy: System: Security System Extension
```

## 1.1.2.13 Set 'Audit Policy: System: Security State Change' to 'Success and Failure' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Success and Failure.

```text
Computer Configuration\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\System\Audit Policy: System: Security State Change
```

## 1.1.2.14 Set 'Audit Policy: Logon-Logoff: Network Policy Server' to 'No Auditing' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to No
Auditing.

```text
Computer Configuration\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Logon/Logoff\Audit Policy: Logon-Logoff: Network Policy Server
```

## 1.1.2.15 Set 'Audit Policy: Detailed Tracking: DPAPI Activity' to 'No Auditing' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to No
Auditing.

```text
Computer Configuration\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Detailed Tracking\Audit Policy: Detailed
Tracking: DPAPI Activity
```

## 1.1.2.16 Set 'Audit Policy: System: IPsec Driver' to 'Success and Failure' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Success and Failure.

```text
Computer Configuration\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\System\Audit Policy: System: IPsec Driver
```

## 1.1.2.17 Set 'Audit Policy: Account Management: Security Group Management' to 'Success and Failure' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Success and Failure.

```text
Computer Configuration\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Account Management\Audit Policy: Account
Management: Security Group Management
```

## 1.1.2.18 Set 'Audit Policy: Account Logon: Other Account Logon Events' to 'No Auditing' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to No
Auditing.

```text
Computer Configuration\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Account Logon\Audit Policy: Account
Logon: Other Account Logon Events
```

## 1.1.2.19 Set 'Audit Policy: Object Access: Registry' to 'No Auditing' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to No
Auditing.

```text
Computer Configuration\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Object Access\Audit Policy: Object
Access: Registry
```

## 1.1.2.20 Set 'Audit Policy: Privilege Use: Other Privilege Use Events' to 'No Auditing' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to No
Auditing.

```text
Computer Configuration\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Privilege Use\Audit Policy: Privilege
Use: Other Privilege Use Events
```

## 1.1.2.21 Set 'Audit Policy: Policy Change: Filtering Platform Policy Change' to 'No Auditing' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to No
Auditing.

```text
Computer Configuration\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Policy Change\Audit Policy: Policy
Change: Filtering Platform Policy Change
```

## 1.1.2.22 Set 'Audit Policy: Object Access: Central Access Policy Staging' to 'No Auditing' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to No
Auditing.

```text
Computer Configuration\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Object Access\Audit Policy: Object
Access: Central Access Policy Staging
```

## 1.1.2.23 Set 'Audit Policy: Policy Change: Authorization Policy Change' to 'No Auditing' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to No
Auditing.

```text
Computer Configuration\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Policy Change\Audit Policy: Policy
Change: Authorization Policy Change
```

## 1.1.2.24 Set 'Audit Policy: Account Logon: Kerberos Authentication Service' to 'No Auditing' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to No
Auditing.

```text
Computer Configuration\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Account Logon\Audit Policy: Account
Logon: Kerberos Authentication Service
```

## 1.1.2.25 Set 'Audit Policy: Logon-Logoff: Logoff' to 'Success' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Success.

```text
Computer Configuration\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Logon/Logoff\Audit Policy: Logon-Logoff: Logoff
```

## 1.1.2.26 Set 'Audit Policy: Account Management: Application Group Management' to 'No Auditing' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to No
Auditing.

```text
Computer Configuration\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Account Management\Audit Policy: Account
Management: Application Group Management
```

## 1.1.2.27 Set 'Audit Policy: DS Access: Directory Service Changes' to 'No Auditing' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to No
Auditing.

```text
Computer Configuration\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\DS Access\Audit Policy: DS Access: Directory Service Changes
```

## 1.1.2.28 Set 'Audit Policy: Object Access: Kernel Object' to 'No Auditing' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to No
Auditing.

```text
Computer Configuration\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Object Access\Audit Policy: Object
Access: Kernel Object
```

## 1.1.2.29 Set 'Audit Policy: Policy Change: Other Policy Change Events' to 'No Auditing' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to No
Auditing.

```text
Computer Configuration\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Policy Change\Audit Policy: Policy
Change: Other Policy Change Events
```

## 1.1.2.30 Set 'Audit Policy: Object Access: Application Generated' to 'No Auditing' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to No
Auditing.

```text
Computer Configuration\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Object Access\Audit Policy: Object
Access: Application Generated
```

## 1.1.2.31 Set 'Audit Policy: Logon-Logoff: Account Lockout' to 'No Auditing' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to No
Auditing.

```text
Computer Configuration\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Logon/Logoff\Audit Policy: Logon-Logoff: Account Lockout
```

## 1.1.2.32 Set 'Audit Policy: Policy Change: Audit Policy Change' to 'Success and Failure' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Success and Failure.

```text
Computer Configuration\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Policy Change\Audit Policy: Policy
Change: Audit Policy Change
```

## 1.1.2.33 Set 'Audit Policy: Object Access: File Share' to 'No Auditing' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to No
Auditing.

```text
Computer Configuration\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Object Access\Audit Policy: Object
Access: File Share
```

## 1.1.2.34 Set 'Audit Policy: System: System Integrity' to 'Success and Failure' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Success and Failure.

```text
Computer Configuration\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\System\Audit Policy: System: System Integrity
```

## 1.1.2.35 Set 'Audit Policy: System: Other System Events' to 'No Auditing' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to No
Auditing.

```text
Computer Configuration\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\System\Audit Policy: System: Other System Events
```

## 1.1.2.36 Set 'Audit Policy: Logon-Logoff: Other Logon/Logoff Events' to 'No Auditing' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to No
Auditing.

```text
Computer Configuration\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Logon/Logoff\Audit Policy: Logon-Logoff: Other Logon/Logoff Events
```

## 1.1.2.37 Set 'Audit Policy: DS Access: Directory Service Replication' to 'No Auditing' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to No
Auditing.

```text
Computer Configuration\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\DS Access\Audit Policy: DS Access: Directory Service Replication
```

## 1.1.2.38 Set 'Audit Policy: Object Access: Filtering Platform Packet Drop' to 'No Auditing' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to No
Auditing.

```text
Computer Configuration\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Object Access\Audit Policy: Object
Access: Filtering Platform Packet Drop
```

## 1.1.2.39 Set 'Audit Policy: DS Access: Detailed Directory Service Replication' to 'No Auditing' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to No
Auditing.

```text
Computer Configuration\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\DS Access\Audit Policy: DS Access: Detailed Directory Service Replication
```

## 1.1.2.40 Set 'Audit Policy: Object Access: Other Object Access Events' to 'No Auditing' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to No
Auditing.

```text
Computer Configuration\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Object Access\Audit Policy: Object
Access: Other Object Access Events
```

## 1.1.2.41 Set 'Audit Policy: Object Access: Filtering Platform Connection' to 'No Auditing' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to No
Auditing.

```text
Computer Configuration\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Object Access\Audit Policy: Object
Access: Filtering Platform Connection
```

## 1.1.2.42 Set 'Audit Policy: Privilege Use: Non Sensitive Privilege Use' to 'No Auditing' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to No
Auditing.

```text
Computer Configuration\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Privilege Use\Audit Policy: Privilege
Use: Non Sensitive Privilege Use
```

## 1.1.2.43 Set 'Audit Policy: Object Access: Certification Services' to 'No Auditing' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to No
Auditing.

```text
Computer Configuration\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Object Access\Audit Policy: Object
Access: Certification Services
```

## 1.1.2.44 Set 'Audit Policy: Logon-Logoff: Special Logon' to 'Success' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Success.

```text
Computer Configuration\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Logon/Logoff\Audit Policy: Logon-Logoff: Special Logon
```

## 1.1.2.45 Set 'Audit Policy: Object Access: Handle Manipulation' to 'No Auditing' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to No
Auditing.

```text
Computer Configuration\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Object Access\Audit Policy: Object
Access: Handle Manipulation
```

## 1.1.2.46 Set 'Audit Policy: Object Access: Removable Storage' to 'No Auditing' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to No
Auditing.

```text
Computer Configuration\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Object Access\Audit Policy: Object
Access: Removable Storage
```

## 1.1.2.47 Set 'Audit Policy: Logon-Logoff: IPsec Main Mode' to 'No Auditing' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to No
Auditing.

```text
Computer Configuration\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Logon/Logoff\Audit Policy: Logon-Logoff: IPsec Main Mode
```

## 1.1.2.48 Set 'Audit Policy: Account Logon: Credential Validation' to 'Success and Failure' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Success and Failure.

```text
Computer Configuration\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Account Logon\Audit Policy: Account
Logon: Credential Validation
```

## 1.1.2.49 Set 'Audit Policy: Account Logon: Kerberos Service Ticket Operations' to 'No Auditing' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to No
Auditing.

```text
Computer Configuration\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Account Logon\Audit Policy: Account
Logon: Kerberos Service Ticket Operations
```

## 1.1.2.50 Set 'Audit Policy: Logon-Logoff: Logon' to 'Success and Failure' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Success and Failure.

```text
Computer Configuration\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Logon/Logoff\Audit Policy: Logon-Logoff: Logon
```

## 1.1.2.51 Set 'Audit Policy: Detailed Tracking: Process Creation' to 'Success' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Success.

```text
Computer Configuration\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Detailed Tracking\Audit Policy: Detailed
Tracking: Process Creation
```

## 1.1.2.52 Set 'Audit Policy: Logon-Logoff: IPsec Extended Mode' to 'No Auditing' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to No
Auditing.

```text
Computer Configuration\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Logon/Logoff\Audit Policy: Logon-Logoff: IPsec Extended Mode
```

## 1.1.2.53 Set 'Audit Policy: Object Access: SAM' to 'No Auditing' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to No
Auditing.

```text
Computer Configuration\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Object Access\Audit Policy: Object
Access: SAM
```

## 1.1.2.54 Set 'Audit Policy: Object Access: File System' to 'No Auditing' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to No
Auditing.

```text
Computer Configuration\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Object Access\Audit Policy: Object
Access: File System
```

## 1.1.2.55 Set 'Audit Policy: Policy Change: Authentication Policy Change' to 'Success' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Success.

```text
Computer Configuration\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Policy Change\Audit Policy: Policy
Change: Authentication Policy Change
```

## 1.1.3.1.1 Set 'Accounts: Block Microsoft accounts' to 'Users can't add or log on with Microsoft accounts' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Users
can't add or log on with Microsoft accounts.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Accounts: Block Microsoft accounts
```

## 1.1.3.1.2 Configure 'Accounts: Rename guest account' (Automated)

Level: L1 , L1+BL

Set the following UI path:

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Accounts: Rename guest account
```

## 1.1.3.1.3 Set 'Accounts: Administrator account status' to 'Disabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Disabled.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Accounts: Administrator account status
```

## 1.1.3.1.4 Configure 'Accounts: Rename administrator account' (Automated)

Level: L1 , L1+BL

Set the following UI path:

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Accounts: Rename administrator account
```

## 1.1.3.1.5 Set 'Accounts: Guest account status' to 'Disabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Disabled.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Accounts: Guest account status
```

## 1.1.3.1.6 Set 'Accounts: Limit local account use of blank passwords to console logon only' to 'Enabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Accounts: Limit local account use of blank passwords to console logon only
```

## 1.1.3.2.1 Set 'Audit: Shut down system immediately if unable to log security audits' to 'Disabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Disabled.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Audit: Shut down system immediately if unable to log security audits
```

## 1.1.3.2.2 Set 'Audit: Force audit policy subcategory settings (Windows Vista or later) to override audit policy category settings' to 'Enabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Audit: Force audit policy subcategory settings (Windows Vista or later) to override audit policy category settings
```

## 1.1.3.2.3 Configure 'Audit: Audit the use of Backup and Restore privilege' (Manual)

Level: L1 , L1+BL

Set the following group policy to a value that is consistent with the security and
operational requirements of your organization.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Audit: Audit the use of Backup and Restore privilege
```

## 1.1.3.2.4 Configure 'Audit: Audit the access of global system objects' (Manual)

Level: L1 , L1+BL

Set the following group policy to a value that is consistent with the security and
operational requirements of your organization.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Audit: Audit the access of global system objects
```

## 1.1.3.3.1 Configure 'DCOM: Machine Launch Restrictions in Security Descriptor Definition Language (SDDL) syntax' (Manual)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Not
Defined.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\DCOM: Machine Launch Restrictions in Security Descriptor Definition Language (SDDL) syntax
```

## 1.1.3.3.2 Configure 'DCOM: Machine Access Restrictions in Security Descriptor Definition Language (SDDL) syntax' (Manual)

Level: L1 , L1+BL

Set the following group policy to a value that is consistent with the security and
operational requirements of your organization.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\DCOM: Machine Access Restrictions in Security Descriptor Definition Language (SDDL) syntax
```

## 1.1.3.4.1 Configure 'Devices: Allow undock without having to log on' (Manual)

Level: L1 , L1+BL

Set the following group policy to a value that is consistent with the security and
operational requirements of your organization.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Devices: Allow undock without having to log on
```

## 1.1.3.4.2 Configure 'Devices: Restrict floppy access to locally logged-on user only' (Manual)

Level: L1 , L1+BL

Set the following group policy to a value that is consistent with the security and
operational requirements of your organization.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Devices: Restrict floppy access to locally logged-on user only
```

## 1.1.3.4.3 Set 'Devices: Allowed to format and eject removable media' to 'Administrators and Interactive Users' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Administrators and Interactive Users.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Devices: Allowed to format and eject removable media
```

## 1.1.3.4.4 Configure 'Devices: Restrict CD-ROM access to locally logged-on user only' (Manual)

Level: L1 , L1+BL

Set the following group policy to a value that is consistent with the security and
operational requirements of your organization.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Devices: Restrict CD-ROM access to locally logged-on user only
```

## 1.1.3.4.5 Configure 'Devices: Prevent users from installing printer drivers' (Manual)

Level: L1 , L1+BL

Set the following group policy to a value that is consistent with the security and
operational requirements of your organization.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Devices: Prevent users from installing printer drivers
```

## 1.1.3.5.1 Set 'Domain member: Require strong (Windows 2000 or later) session key' to 'Enabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Domain member: Require strong (Windows 2000 or later) session key
```

## 1.1.3.5.2 Set 'Domain member: Digitally sign secure channel data (when possible)' to 'Enabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Domain member: Digitally sign secure channel data (when possible)
```

## 1.1.3.5.3 Set 'Domain member: Digitally encrypt secure channel data (when possible)' to 'Enabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Domain member: Digitally encrypt secure channel data (when possible)
```

## 1.1.3.5.4 Set 'Domain member: Maximum machine account password age' to '30 or fewer day(s)' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to 30 or
fewer day(s).

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Domain member: Maximum machine account password age
```

## 1.1.3.5.5 Set 'Domain member: Digitally encrypt or sign secure channel data (always)' to 'Enabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Domain member: Digitally encrypt or sign secure channel data (always)
```

## 1.1.3.5.6 Set 'Domain member: Disable machine account password changes' to 'Disabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Disabled.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Domain member: Disable machine account password changes
```

## 1.1.3.6.1 Set 'Interactive logon: Machine account lockout threshold' to 10 or fewer invalid logon attempts (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to 10 or
fewer invalid logon attempts.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Interactive logon: Machine account lockout threshold
```

## 1.1.3.6.2 Set 'Interactive logon: Smart card removal behavior' to 'Lock Workstation' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Lock
Workstation.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Interactive logon: Smart card removal behavior
```

## 1.1.3.6.3 Configure 'Interactive logon: Require smart card' (Manual)

Level: L1 , L1+BL

Set the following group policy to a value that is consistent with the security and
operational requirements of your organization.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Interactive logon: Require smart card
```

## 1.1.3.6.4 Set 'startup (minutes)' to '10 or more minute(s)' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to '10 or
more minute(s)'.

```text
Computer Configuration\Administrative Templates\Windows Components\Windows Update\Reschedule Automatic Updates scheduled installations: startup (minutes)
```

## 1.1.3.6.5 Set 'Interactive logon: Do not display last user name' to 'Enabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Interactive logon: Do not display last user name
```

## 1.1.3.6.6 Set 'Interactive logon: Number of previous logons to cache (in case domain controller is not available)' to '4 or fewer logon(s)' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to 4 or
fewer logon(s).

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Interactive logon: Number of previous logons to cache (in case domain controller is not available)
```

## 1.1.3.6.7 Set 'Interactive logon: Require Domain Controller authentication to unlock workstation' to 'Disabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Disabled.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Interactive logon: Require Domain Controller authentication to unlock workstation
```

## 1.1.3.6.8 Set 'Interactive logon: Prompt user to change password before expiration' to '14 or more day(s)' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to 14 or
more day(s).

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Interactive logon: Prompt user to change password before expiration
```

## 1.1.3.6.9 Set 'Interactive logon: Do not require CTRL+ALT+DEL' to 'Disabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Disabled.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Interactive logon: Do not require CTRL+ALT+DEL
```

## 1.1.3.6.10 Configure 'Interactive logon: Message text for users attempting to log on' (Automated)

Level: L1 , L1+BL

Set the following group policy to a value that is consistent with the security and
operational requirements of your organization.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Interactive logon: Message text for users attempting to log on
```

## 1.1.3.6.11 Set 'Interactive logon: Machine inactivity limit' to '900 or fewer seconds' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to 900 or
fewer seconds.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Interactive logon: Machine inactivity limit
```

## 1.1.3.6.12 Configure 'Interactive logon: Message title for users attempting to log on' (Automated)

Level: L1 , L1+BL

Set the following group policy to a value that is consistent with the security and
operational requirements of your organization.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Interactive logon: Message title for users attempting to log on
```

## 1.1.3.6.13 Configure 'Interactive logon: Display user information when the session is locked' (Manual)

Level: L1 , L1+BL

Set the following group policy to a value that is consistent with the security and
operational requirements of your organization.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Interactive logon: Display user information when the session is locked
```

## 1.1.3.7.1 Set 'Microsoft network client: Send unencrypted password to third-party SMB servers' to 'Disabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Disabled.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Microsoft network client: Send unencrypted password to third-party SMB servers
```

## 1.1.3.7.2 Set 'Microsoft network client: Digitally sign communications (always)' to 'Enabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Microsoft network client: Digitally sign communications (always)
```

## 1.1.3.7.3 Set 'Microsoft network client: Digitally sign communications (if server agrees)' to 'Enabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Microsoft network client: Digitally sign communications (if server agrees)
```

## 1.1.3.8.1 Set 'Microsoft network server: Disconnect clients when logon hours expire' to 'Enabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Microsoft network server: Disconnect clients when logon hours expire
```

## 1.1.3.8.2 Set 'Microsoft network server: Amount of idle time required before suspending session' to '15 or fewer minute(s)' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to 15 or
fewer minute(s).

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Microsoft network server: Amount of idle time required before suspending session
```

## 1.1.3.8.3 Set 'Microsoft network server: Digitally sign communications (if client agrees)' to 'Enabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Microsoft network server: Digitally sign communications (if client agrees)
```

## 1.1.3.8.4 Set 'Microsoft network server: Server SPN target name validation level' to 'Accept if provided by client' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Accept
if provided by client.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Microsoft network server: Server SPN target name validation level
```

## 1.1.3.8.5 Set 'Microsoft network server: Digitally sign communications (always)' to 'Enabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Microsoft network server: Digitally sign communications (always)
```

## 1.1.3.9.1 Configure 'MSS: (AutoShareWks) Enable Administrative Shares (recommended except for highly secure environments)' (Manual)

Level: L1 , L1+BL

Set the following group policy to a value that is consistent with the security and
operational requirements of your organization.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\MSS: (AutoShareWks) Enable Administrative Shares (recommended except for highly secure environments)
```

## 1.1.3.9.2 Set 'MSS: (SafeDllSearchMode) Enable Safe DLL search mode (recommended)' to 'Enabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\MSS: (SafeDllSearchMode) Enable Safe DLL search mode (recommended)
```

## 1.1.3.9.3 Configure 'MSS: (NtfsDisable8dot3NameCreation) Enable the computer to stop generating 8.3 style filenames' (Manual)

Level: L1 , L1+BL

Configure this setting in a manner that is consistent with the security and operational
requirements of your or

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\MSS: (NtfsDisable8dot3NameCreation) Enable the computer to stop generating 8.3 style filenames
```

## 1.1.3.9.4 Set 'MSS: (AutoAdminLogon) Enable Automatic Logon (not recommended)' to 'Disabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Disabled.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\MSS: (AutoAdminLogon) Enable Automatic Logon (not recommended)
```

## 1.1.3.9.5 Set 'MSS: (WarningLevel) Percentage threshold for the security event log at which the system will generate a warning' to '0.9 or less' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to 0.9 or
less.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\MSS: (WarningLevel) Percentage threshold for the security event log at which the system will generate a warning
```

## 1.1.3.9.6 Set 'MSS: (DisableIPSourceRouting) IP source routing protection level (protects against packet spoofing)' to 'Highest protection, source routing is completely disabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Highest protection, source routing is completely disabled.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\MSS: (DisableIPSourceRouting) IP source routing protection level (protects against packet spoofing)
```

## 1.1.3.9.7 Set 'MSS: (AutoReboot) Allow Windows to automatically restart after a system crash (recommended except for highly secure environments)' to 'Not Defined' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Not
Defined.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\MSS: (AutoReboot) Allow Windows to automatically restart after a system crash (recommended except for highly secure environments)
```

## 1.1.3.9.8 Configure 'MSS: (TcpMaxDataRetransmissions) How many times unacknowledged data is retransmitted (3 recommended, 5 is default)' (Manual)

Level: L1 , L1+BL

Configure this setting in a manner that is consistent with the security and operational
requirements of your organization.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\MSS: (TcpMaxDataRetransmissions) How many times unacknowledged data is retransmitted (3 recommended, 5 is default)
```

## 1.1.3.9.9 Configure 'MSS: (EnableICMPRedirect) Allow ICMP redirects to override OSPF generated routes' (Manual)

Level: L1 , L1+BL

Set the following group policy to a value that is consistent with the security and
operational requirements of your organization.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\MSS: (EnableICMPRedirect) Allow ICMP redirects to override OSPF generated routes
```

## 1.1.3.9.10 Configure 'MSS: (NoDefaultExempt) Configure IPSec exemptions for various types of network traffic.' (Manual)

Level: L1 , L1+BL

Set the following group policy to a value that is consistent with the security and
operational requirements of your organization.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\MSS: (NoDefaultExempt) Configure IPSec exemptions for various types of network traffic.
```

## 1.1.3.9.11 Configure 'MSS: (KeepAliveTime) How often keep- alive packets are sent in milliseconds' (Manual)

Level: L1 , L1+BL

Set the following group policy to a value that is consistent with the security and
operational requirements of your organization.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\MSS: (KeepAliveTime) How often keep-alive packets are sent in milliseconds
```

## 1.1.3.9.12 Configure 'MSS: (TcpMaxDataRetransmissions IPv6) How many times unacknowledged data is retransmitted (3 recommended, 5 is default)' (Manual)

Level: L1 , L1+BL

Set the following group policy to a value that is consistent with the security and
operational requirements of your organization.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\MSS: (TcpMaxDataRetransmissions IPv6) How many times unacknowledged data is retransmitted (3 recommended, 5 is default)
```

## 1.1.3.9.13 Configure 'MSS: (NoNameReleaseOnDemand) Allow the computer to ignore NetBIOS name release requests except from WINS servers' (Manual)

Level: L1 , L1+BL

Set the following group policy to a value that is consistent with the security and
operational requirements of your organization.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\MSS: (NoNameReleaseOnDemand) Allow the computer to ignore NetBIOS name release requests except from WINS servers
```

## 1.1.3.9.14 Configure 'MSS: (Hidden) Hide Computer From the Browse List (not recommended except for highly secure environments)' (Manual)

Level: L1 , L1+BL

Configure this setting in a manner that is consistent with the security and operational
requirements of your organization.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\MSS: (Hidden) Hide Computer From the Browse List (not recommended except for highly secure environments)
```

## 1.1.3.9.15 Set 'MSS: (ScreenSaverGracePeriod) The time in seconds before the screen saver grace period expires (0 recommended)' to '0' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to 0.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\MSS: (ScreenSaverGracePeriod) The time in seconds before the screen saver grace period expires (0 recommended)
```

## 1.1.3.9.16 Set 'MSS: (DisableIPSourceRouting IPv6) IP source routing protection level (protects against packet spoofing)' to 'Highest protection, source routing is completely disabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Highest protection, source routing is completely disabled.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\MSS: (DisableIPSourceRouting IPv6) IP source routing protection level (protects against packet spoofing)
```

## 1.1.3.9.17 Configure 'MSS: (PerformRouterDiscovery) Allow IRDP to detect and configure Default Gateway addresses (could lead to DoS)' (Manual)

Level: L1 , L1+BL

Set the following group policy to a value that is consistent with the security and
operational requirements of your organization.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\MSS: (PerformRouterDiscovery) Allow IRDP to detect and configure Default Gateway addresses (could lead to DoS)
```

## 1.1.3.10.1 Set 'Network access: Let Everyone permissions apply to anonymous users' to 'Disabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Disabled.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Let Everyone permissions apply to anonymous users
```

## 1.1.3.10.2 Set 'Network access: Allow anonymous SID/Name translation' to 'Disabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Disabled.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Allow anonymous SID/Name translation
```

## 1.1.3.10.3 Set 'Network access: Do not allow anonymous enumeration of SAM accounts and shares' to 'Enabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Do not allow anonymous enumeration of SAM accounts and shares
```

## 1.1.3.10.4 Configure 'Network access: Named Pipes that can be accessed anonymously' (Manual)

Level: L1 , L1+BL

Set the following group policy to a value that is consistent with the security and
operational requirements of your organization.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Named Pipes that can be accessed anonymously
```

## 1.1.3.10.5 Set 'Network access: Restrict anonymous access to Named Pipes and Shares' to 'Enabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Restrict anonymous access to Named Pipes and Shares
```

## 1.1.3.10.6 Set 'Network access: Sharing and security model for local accounts' to 'Classic - local users authenticate as themselves' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Classic - local users authenticate as themselves.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Sharing and security model for local accounts
```

## 1.1.3.10.7 Set 'Network access: Remotely accessible registry paths and sub-paths' to the following list (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to

```text
System\\CurrentControlSet\\Control\\Print\\Printers System\\CurrentControlSet\\Services\\Eventlog Software\\Microsoft\\OLAP Server Software\\Microsoft\\Windows NT\\CurrentVersion\\Print Software\\Microsoft\\Windows NT\\CurrentVersion\\Windows System\\CurrentControlSet\\Control\\ContentIndex System\\CurrentControlSet\\Control\\Terminal Server System\\CurrentControlSet\\Control\\Terminal Server\\UserConfig System\\CurrentControlSet\\Control\\Terminal Server\\DefaultUserConfiguration Software\\Microsoft\\Windows NT\\CurrentVersion\\Perflib
```

System\\CurrentControlSet\\Services\\SysmonLog.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Remotely accessible registry paths and sub-paths
```

## 1.1.3.10.8 Set 'Network access: Shares that can be accessed anonymously' to 'Not Defined' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Not
Defined.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Shares that can be accessed anonymously
```

## 1.1.3.10.9 Set 'Network access: Do not allow anonymous enumeration of SAM accounts' to 'Enabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Do not allow anonymous enumeration of SAM accounts
```

## 1.1.3.10.10 Set 'Network access: Remotely accessible registry paths' to the following list (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to

```text
System\\CurrentControlSet\\Control\\ProductOptions System\\CurrentControlSet\\Control\\Server Applications
```

Software\\Microsoft\\Windows NT\\CurrentVersion.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Remotely accessible registry paths
```

## 1.1.3.10.11 Configure 'Network access: Do not allow storage of passwords and credentials for network authentication' (Manual)

Level: L1 , L1+BL

Set the following group policy to a value that is consistent with the security and
operational requirements of your organization.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Do not allow storage of passwords and credentials for network authentication
```

## 1.1.3.11.1 Set 'Network security: Do not store LAN Manager hash value on next password change' to 'Enabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Network security: Do not store LAN Manager hash value on next password change
```

## 1.1.3.11.2 Set 'Network security: Minimum session security for NTLM SSP based (including secure RPC) servers' to 'Require NTLMv2 session security,Require 128-bit encryption' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Require NTLMv2 session security,Require 128-bit encryption.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Network security: Minimum session security for NTLM SSP based (including secure RPC) servers
```

## 1.1.3.11.3 Set 'Network security: Allow Local System to use computer identity for NTLM' to 'Enabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Network security: Allow Local System to use computer identity for NTLM
```

## 1.1.3.11.4 Set 'Network security: Allow LocalSystem NULL session fallback' to 'Disabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Disabled.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Network security: Allow LocalSystem NULL session fallback
```

## 1.1.3.11.5 'Network Security: Restrict NTLM: NTLM authentication in this domain' (Manual)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Not
Defined.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Network Security: Restrict NTLM: NTLM authentication in this domain
```

## 1.1.3.11.6 Configure 'Network Security: Restrict NTLM: Add server exceptions in this domain' (Manual)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Not
Defined.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Network Security: Restrict NTLM: Add server exceptions in this domain
```

## 1.1.3.11.7 Set 'Network security: Minimum session security for NTLM SSP based (including secure RPC) clients' to 'Require NTLMv2 session security,Require 128-bit encryption' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Require NTLMv2 session security,Require 128-bit encryption.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Network security: Minimum session security for NTLM SSP based (including secure RPC) clients
```

## 1.1.3.11.8 Configure 'Network Security: Restrict NTLM: Outgoing NTLM traffic to remote servers' (Manual)

Level: L1 , L1+BL

Set the following group policy to a value that is consistent with the security and
operational requirements of your organization.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Network Security: Restrict NTLM: Outgoing NTLM traffic to remote servers
```

## 1.1.3.11.9 Configure 'Network Security: Restrict NTLM: Add remote server exceptions for NTLM authentication' (Manual)

Level: L1 , L1+BL

Set the following group policy to a value that is consistent with the security and
operational requirements of your organization.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Network Security: Restrict NTLM: Add remote server exceptions for NTLM authentication
```

## 1.1.3.11.10 Set 'Network Security: Restrict NTLM: Audit Incoming NTLM Traffic' to 'Not Defined' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Not
Defined.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Network Security: Restrict NTLM: Audit Incoming NTLM Traffic
```

## 1.1.3.11.11 Set 'Network security: LAN Manager authentication level' to 'Send NTLMv2 response only. Refuse LM & NTLM' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Send
NTLMv2 response only. Refuse LM & NTLM.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Network security: LAN Manager authentication level
```

## 1.1.3.11.12 Set 'Network Security: Allow PKU2U authentication requests to this computer to use online identities' to 'Disabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Disabled.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Network Security: Allow PKU2U authentication requests to this computer to use online identities
```

## 1.1.3.11.13 Configure 'Network Security: Restrict NTLM: Audit NTLM authentication in this domain' (Manual)

Level: L1 , L1+BL

Set the following group policy to a value that is consistent with the security and
operational requirements of your organization.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Network Security: Restrict NTLM: Audit NTLM authentication in this domain
```

## 1.1.3.11.14 Configure 'Network Security: Restrict NTLM: Incoming NTLM traffic' (Manual)

Level: L1 , L1+BL

Set the following group policy to a value that is consistent with the security and
operational requirements of your organization.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Network Security: Restrict NTLM: Incoming NTLM traffic
```

## 1.1.3.11.15 Set 'Network Security: Configure encryption types allowed for Kerberos' to 'RC4\AES128\AES256\Future types' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
RC4\\AES128\\AES256\\Future types.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Network Security: Configure encryption types allowed for Kerberos
```

## 1.1.3.11.16 Set 'Network security: LDAP client signing requirements' to 'Negotiate signing' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Negotiate signing.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Network security: LDAP client signing requirements
```

## 1.1.3.11.17 Configure 'Network security: Force logoff when logon hours expire' (Manual)

Level: L1 , L1+BL

Set the following group policy to a value that is consistent with the security and
operational requirements of your organization.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Network security: Force logoff when logon hours expire
```

## 1.1.3.12.1 Set 'Recovery console: Allow automatic administrative logon' to 'Disabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Disabled.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Recovery console: Allow automatic administrative logon
```

## 1.1.3.12.2 Set 'Recovery console: Allow floppy copy and access to all drives and all folders' to 'Disabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Disabled.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Recovery console: Allow floppy copy and access to all drives and all folders
```

## 1.1.3.13.1 Set 'Shutdown: Clear virtual memory pagefile' to 'Disabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Disabled.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Shutdown: Clear virtual memory pagefile
```

## 1.1.3.13.2 Set 'Shutdown: Allow system to be shut down without having to log on' to 'Enabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Shutdown: Allow system to be shut down without having to log on
```

## 1.1.3.14.1 Configure 'System cryptography: Force strong key protection for user keys stored on the computer' (Manual)

Level: L1 , L1+BL

Set the following group policy to a value that is consistent with the security and
operational requirements of your organization.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\System cryptography: Force strong key protection for user keys stored on the computer
```

## 1.1.3.14.2 Set 'System cryptography: Use FIPS compliant algorithms for encryption, hashing, and signing' to 'Enabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\System cryptography: Use FIPS compliant algorithms for encryption, hashing, and signing
```

## 1.1.3.15.1 Set 'System objects: Strengthen default permissions of internal system objects (e'g' Symbolic Links)' to 'Enabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\System objects: Strengthen default permissions of internal system objects (e.g. Symbolic Links)
```

## 1.1.3.15.2 Set 'System objects: Require case insensitivity for non- Windows subsystems' to 'Enabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\System objects: Require case insensitivity for non-Windows subsystems
```

## 1.1.3.16.1 Configure 'System settings: Optional subsystems' (Manual)

Level: L1 , L1+BL

Set the following group policy to a value that is consistent with the security and
operational requirements of your organization.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\System settings: Optional subsystems
```

## 1.1.3.16.2 Configure 'System settings: Use Certificate Rules on Windows Executables for Software Restriction Policies' (Manual)

Level: L1 , L1+BL

Set the following group policy to a value that is consistent with the security and
operational requirements of your organization.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\System settings: Use Certificate Rules on Windows Executables for Software Restriction Policies
```

## 1.1.3.17.1 Set 'User Account Control: Admin Approval Mode for the Built-in Administrator account' to 'Enabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\User Account Control: Admin Approval Mode for the Built-in Administrator account
```

## 1.1.3.17.2 Set 'User Account Control: Detect application installations and prompt for elevation' to 'Enabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\User Account Control: Detect application installations and prompt for elevation
```

## 1.1.3.17.3 Set 'User Account Control: Behavior of the elevation prompt for standard users' to 'Automatically deny elevation requests' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Automatically deny elevation requests.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\User Account Control: Behavior of the elevation prompt for standard users
```

## 1.1.3.17.4 Set 'User Account Control: Behavior of the elevation prompt for administrators in Admin Approval Mode' to 'Prompt for consent on the secure desktop' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Prompt
for consent on the secure desktop.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\User Account Control: Behavior of the elevation prompt for administrators in Admin Approval Mode
```

## 1.1.3.17.5 Set 'User Account Control: Only elevate UIAccess applications that are installed in secure locations' to 'Enabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\User Account Control: Only elevate UIAccess applications that are installed in secure locations
```

## 1.1.3.17.6 Set 'User Account Control: Virtualize file and registry write failures to per-user locations' to 'Enabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\User Account Control: Virtualize file and registry write failures to per-user locations
```

## 1.1.3.17.7 Set 'User Account Control: Switch to the secure desktop when prompting for elevation' to 'Enabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\User Account Control: Switch to the secure desktop when prompting for elevation
```

## 1.1.3.17.8 Set 'User Account Control: Allow UIAccess applications to prompt for elevation without using the secure desktop' to 'Disabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Disabled.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\User Account Control: Allow UIAccess applications to prompt for elevation without using the secure desktop
```

## 1.1.3.17.9 Set 'User Account Control: Only elevate executables that are signed and validated' to 'Disabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Disabled.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\User Account Control: Only elevate executables that are signed and validated
```

## 1.1.3.17.10 Set 'User Account Control: Run all administrators in Admin Approval Mode' to 'Enabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\User Account Control: Run all administrators in Admin Approval Mode
```

## 1.1.4.1 Configure 'Allow log on through Remote Desktop Services' (Manual)

Level: L1 , L1+BL

Set the following group policy to a value that is consistent with the security and
operational requirements of your organization.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Allow log on through Remote Desktop Services
```

## 1.1.4.2 Set 'Deny log on through Remote Desktop Services' to 'Guests' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Guests.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Deny log on through Remote Desktop Services
```

## 1.1.4.3 Set 'Deny access to this computer from the network' to 'Guests' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Guests.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Deny access to this computer from the network
```

## 1.1.4.4 Set 'Create a pagefile' to 'Administrators' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Administrators.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Create a pagefile
```

## 1.1.4.5 Set 'Create permanent shared objects' to 'No One' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to No One.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Create permanent shared objects
```

## 1.1.4.6 Set 'Increase scheduling priority' to 'Administrators' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Administrators.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Increase scheduling priority
```

## 1.1.4.7 Set 'Access this computer from the network' to 'Users, Administrators' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Users,
Administrators.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Access this computer from the network
```

## 1.1.4.8 Set 'Force shutdown from a remote system' to 'Administrators' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Administrators.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Force shutdown from a remote system
```

## 1.1.4.9 Set 'Change the time zone' to 'LOCAL SERVICE, Administrators, Users' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to LOCAL
SERVICE, Administrators, Users.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Change the time zone
```

## 1.1.4.10 Set 'Create global objects' to 'Administrators, SERVICE, LOCAL SERVICE, NETWORK SERVICE' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Administrators, SERVICE, LOCAL SERVICE, NETWORK SERVICE.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Create global objects
```

## 1.1.4.11 Set 'Enable computer and user accounts to be trusted for delegation' to 'No One' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to No One.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Enable computer and user accounts to be trusted for delegation
```

## 1.1.4.12 Set 'Profile single process' to 'Administrators' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Administrators.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Profile single process
```

## 1.1.4.13 Set 'Shut down the system' to 'Administrators, Users' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Administrators, Users.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Shut down the system
```

## 1.1.4.14 Set 'Take ownership of files or other objects' to 'Administrators' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Administrators.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Take ownership of files or other objects
```

## 1.1.4.15 Set 'Create symbolic links' to 'Administrators' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Administrators.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Create symbolic links
```

## 1.1.4.16 Set 'Act as part of the operating system' to 'No One' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to No One.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Act as part of the operating system
```

## 1.1.4.17 Set 'Modify firmware environment values' to 'Administrators' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Administrators.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Modify firmware environment values
```

## 1.1.4.18 Set 'Back up files and directories' to 'Administrators' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Administrators.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Back up files and directories
```

## 1.1.4.19 Set 'Debug programs' to 'Administrators' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Administrators.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Debug programs
```

## 1.1.4.20 Set 'Access Credential Manager as a trusted caller' to 'No One' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to No One.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Access Credential Manager as a trusted caller
```

## 1.1.4.21 Set 'Deny log on locally' to 'Guests' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Guests.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Deny log on locally
```

## 1.1.4.22 Set 'Profile system performance' to 'NT SERVICE\WdiServiceHost,Administrators' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to NT
SERVICE\\WdiServiceHost,Administrators.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Profile system performance
```

## 1.1.4.23 Set 'Restore files and directories' to 'Administrators' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Administrators.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Restore files and directories
```

## 1.1.4.24 Set 'Perform volume maintenance tasks' to 'Administrators' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Administrators.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Perform volume maintenance tasks
```

## 1.1.4.25 Set 'Impersonate a client after authentication' to 'Administrators, SERVICE, Local Service, Network Service' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Administrators, SERVICE, Local Service, Network Service.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Impersonate a client after authentication
```

## 1.1.4.26 Configure 'Log on as a batch job' (Manual)

Level: L1 , L1+BL

Set the following group policy to a value that is consistent with the security and
operational requirements of your organization.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Log on as a batch job
```

## 1.1.4.27 Set 'Adjust memory quotas for a process' to 'Administrators, Local Service, Network Service' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Administrators, Local Service, Network Service.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Adjust memory quotas for a process
```

## 1.1.4.28 Set 'Manage auditing and security log' to 'Administrators' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Administrators.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Manage auditing and security log
```

## 1.1.4.29 Set 'Deny log on as a batch job' to 'Guests' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Guests.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Deny log on as a batch job
```

## 1.1.4.30 Set 'Bypass traverse checking' to 'Users, NETWORK SERVICE, LOCAL SERVICE, Administrators' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Users,
NETWORK SERVICE, LOCAL SERVICE, Administrators.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Bypass traverse checking
```

## 1.1.4.31 Set 'Increase a process working set' to 'Administrators, Local Service' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Administrators, Local Service.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Increase a process working set
```

## 1.1.4.32 Set 'Change the system time' to 'LOCAL SERVICE, Administrators' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to LOCAL
SERVICE, Administrators.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Change the system time
```

## 1.1.4.33 Configure 'Deny log on as a service' (Manual)

Level: L1 , L1+BL

Set the following group policy to a value that is consistent with the security and
operational requirements of your organization.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Deny log on as a service
```

## 1.1.4.34 Configure 'Log on as a service' (Manual)

Level: L1 , L1+BL

Set the following group policy to a value that is consistent with the security and
operational requirements of your organization.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Log on as a service
```

## 1.1.4.35 Set 'Generate security audits' to 'Local Service, Network Service' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Local
Service, Network Service.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Generate security audits
```

## 1.1.4.36 Set 'Allow log on locally' to 'Administrators, Users' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Administrators, Users.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Allow log on locally
```

## 1.1.4.37 Set 'Lock pages in memory' to 'No One' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to No One.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Lock pages in memory
```

## 1.1.4.38 Set 'Load and unload device drivers' to 'Administrators' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Administrators.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Load and unload device drivers
```

## 1.1.4.39 Configure 'Remove computer from docking station' (Manual)

Level: L1 , L1+BL

Set the following group policy to a value that is consistent with the security and
operational requirements of your organization.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Remove computer from docking station
```

## 1.1.4.40 Set 'Replace a process level token' to 'Local Service, Network Service' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Local
Service, Network Service.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Replace a process level token
```

## 1.1.4.41 Set 'Create a token object' to 'No One' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to No One.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Create a token object
```

## 1.1.4.42 Set 'Modify an object label' to 'No one' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to No one.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Modify an object label
```

## 1.1.5.1.1 Set 'Windows Firewall: Domain: Display a notification' to 'Yes (default)' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Yes
(default).

```text
Computer Configuration\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Domain Profile\Windows Firewall: Domain: Display a notification
```

## 1.1.5.1.2 Set 'Windows Firewall: Domain: Logging: Size limit (KB)' to '16384 KB or greater ' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to 16384
KB or greater.

```text
Computer Configuration\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Domain Profile\Logging\Windows Firewall: Domain: Logging: Size limit (KB)
```

## 1.1.5.1.3 Set 'Windows Firewall: Domain: Logging: Name' to '%SYSTEMROOT%\System32\logfiles\firewall\domainfw.log' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
%SYSTEMROOT%\\System32\\logfiles\\firewall\\domainfw.log.

```text
Computer Configuration\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Domain Profile\Logging\Windows Firewall: Domain: Logging: Name
```

## 1.1.5.1.4 Set 'Windows Firewall: Domain: Apply local firewall rules' to 'Yes (default)' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Yes
(default).

```text
Computer Configuration\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Domain Profile\Windows Firewall: Domain: Apply local firewall rules
```

## 1.1.5.1.5 Set 'Windows Firewall: Domain: Apply local connection security rules' to 'Yes (default)' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Yes
(default).

```text
Computer Configuration\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Domain Profile\Windows Firewall: Domain: Apply local connection security rules
```

## 1.1.5.1.6 Set 'Windows Firewall: Domain: Allow unicast response' to 'No' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to No.

```text
Computer Configuration\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Domain Profile\Windows Firewall: Domain: Allow unicast response
```

## 1.1.5.1.7 Set 'Windows Firewall: Domain: Outbound connections' to 'Allow (default)' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Allow
(default).

```text
Computer Configuration\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Domain Profile\Windows Firewall: Domain: Outbound connections
```

## 1.1.5.1.8 Set 'Windows Firewall: Domain: Logging: Log dropped packets' to 'Yes' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Yes.

```text
Computer Configuration\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Domain Profile\Logging\Windows Firewall: Domain: Logging: Log dropped packets
```

## 1.1.5.1.9 Set 'Windows Firewall: Domain: Logging: Log successful connections' to 'Yes' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Yes.

```text
Computer Configuration\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Domain Profile\Logging\Windows Firewall: Domain: Logging: Log successful connections
```

## 1.1.5.1.10 Set 'Inbound Connections' to 'Enabled:Block (default)' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Domain Profile\Windows Firewall: Domain: Inbound connections
```

Then set the Inbound Connections option to Block (default).

## 1.1.5.1.11 Set 'Windows Firewall: Domain: Firewall state' to 'On (recommended)' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to On
(recommended).

```text
Computer Configuration\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Domain Profile\Windows Firewall: Domain: Firewall state
```

## 1.1.5.2.1 Set 'Windows Firewall: Private: Firewall state' to 'On (recommended)' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to On
(recommended).

```text
Computer Configuration\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Private Profile\Windows Firewall: Private: Firewall state
```

## 1.1.5.2.2 Set 'Windows Firewall: Private: Outbound connections' to 'Allow (default)' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Allow
(default).

```text
Computer Configuration\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Private Profile\Windows Firewall: Private: Outbound connections
```

## 1.1.5.2.3 Set 'Windows Firewall: Private: Apply local firewall rules' to 'Yes (default)' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Yes
(default).

```text
Computer Configuration\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Private Profile\Windows Firewall: Private: Apply local firewall rules
```

## 1.1.5.2.4 Set 'Windows Firewall: Private: Logging: Size limit (KB)' to '16384 KB or greater' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to 16384
KB or greater.

```text
Computer Configuration\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Private Profile\Logging\Windows Firewall: Private:
Logging: Size limit (KB)
```

## 1.1.5.2.5 Set 'Windows Firewall: Private: Apply local connection security rules' to 'Yes (default)' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Yes
(default).

```text
Computer Configuration\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Private Profile\Windows Firewall: Private: Apply local connection security rules
```

## 1.1.5.2.6 Set 'Windows Firewall: Private: Display a notification' to 'Yes (default)' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Yes
(default).

```text
Computer Configuration\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Private Profile\Windows Firewall: Private: Display a notification
```

## 1.1.5.2.7 Set 'Inbound Connections' to 'Enabled:Block (default)' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Private Profile\Windows Firewall: Private: Inbound connections
```

Then set the Inbound Connections option to Block (default).

## 1.1.5.2.8 Set 'Windows Firewall: Private: Logging: Name' to '%SYSTEMROOT%\System32\logfiles\firewall\privatefw.log' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
%SYSTEMROOT%\\System32\\logfiles\\firewall\\privatefw.log.

```text
Computer Configuration\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Private Profile\Logging\Windows Firewall: Private:
Logging: Name
```

## 1.1.5.2.9 Set 'Windows Firewall: Private: Allow unicast response' to 'No' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to No.

```text
Computer Configuration\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Private Profile\Windows Firewall: Private: Allow unicast response
```

## 1.1.5.2.10 Set 'Windows Firewall: Private: Logging: Log successful connections' to 'Yes' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Yes.

```text
Computer Configuration\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Private Profile\Logging\Windows Firewall: Private:
Logging: Log successful connections
```

## 1.1.5.2.11 Set 'Windows Firewall: Private: Logging: Log dropped packets' to 'Yes' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Yes.

```text
Computer Configuration\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Private Profile\Logging\Windows Firewall: Private:
Logging: Log dropped packets
```

## 1.1.5.3.1 Set 'Windows Firewall: Public: Outbound connections' to 'Allow (default)' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Allow
(default).

```text
Computer Configuration\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Public Profile\Windows Firewall: Public: Outbound connections
```

## 1.1.5.3.2 Set 'Windows Firewall: Public: Apply local firewall rules' to 'Yes (default)' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Yes
(default).

```text
Computer Configuration\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Public Profile\Windows Firewall: Public: Apply local firewall rules
```

## 1.1.5.3.3 Set 'Windows Firewall: Public: Apply local connection security rules' to 'No' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to No.

```text
Computer Configuration\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Public Profile\Windows Firewall: Public: Apply local connection security rules
```

## 1.1.5.3.4 Set 'Windows Firewall: Public: Logging: Log dropped packets' to 'Yes' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Yes.

```text
Computer Configuration\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Public Profile\Logging\Windows Firewall: Public: Logging: Log dropped packets
```

## 1.1.5.3.5 Set 'Windows Firewall: Public: Display a notification' to 'No' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to No.

```text
Computer Configuration\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Public Profile\Windows Firewall: Public: Display a notification
```

## 1.1.5.3.6 Set 'Windows Firewall: Public: Allow unicast response' to 'No' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to No.

```text
Computer Configuration\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Public Profile\Windows Firewall: Public: Allow unicast response
```

## 1.1.5.3.7 Set 'Windows Firewall: Public: Logging: Name' to '%SYSTEMROOT%\System32\logfiles\firewall\publicfw.log' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
%SYSTEMROOT%\\System32\\logfiles\\firewall\\publicfw.log.

```text
Computer Configuration\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Public Profile\Logging\Windows Firewall: Public: Logging: Name
```

## 1.1.5.3.8 Set 'Windows Firewall: Public: Logging: Log successful connections' to 'Yes' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Yes.

```text
Computer Configuration\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Public Profile\Logging\Windows Firewall: Public: Logging: Log successful connections
```

## 1.1.5.3.9 Set 'Windows Firewall: Public: Logging: Size limit (KB)' to '16384 KB or greater' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to 16384
KB or greater.

```text
Computer Configuration\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Public Profile\Logging\Windows Firewall: Public: Logging: Size limit (KB)
```

## 1.1.5.3.10 Set 'Windows Firewall: Public: Firewall state' to 'On (recommended)' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to On
(recommended).

```text
Computer Configuration\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Public Profile\Windows Firewall: Public: Firewall state
```

## 1.1.5.3.11 Set 'Inbound Connections' to 'Enabled:Block (default)' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Public Profile\Windows Firewall: Public: Inbound connections
```

Then set the Inbound Connections option to Block (default).

## 1.2.1.1 Configure 'Set IP Stateless Autoconfiguration Limits State' (Manual)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Not
Configured.

```text
Computer Configuration\Administrative Templates\Network\TCPIP Settings\Parameters\Set IP Stateless Autoconfiguration Limits State
```

## 1.2.1.2 Configure 'Minimize the number of simultaneous connections to the Internet or a Windows Domain' (Manual)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Not
Configured.

```text
Computer Configuration\Administrative Templates\Network\Windows Connection Manager\Minimize the number of simultaneous connections to the Internet or a Windows Domain
```

## 1.2.1.3 Configure 'Prohibit connection to non-domain networks when connected to domain authenticated network' (Manual)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Not
Configured.

```text
Computer Configuration\Administrative Templates\Network\Windows Connection Manager\Prohibit connection to non-domain networks when connected to domain authenticated network
```

## 1.2.2.1 Configure 'Point and Print Restrictions' (Manual)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Not
Configured.

```text
Computer Configuration\Administrative Templates\Printers\Point and Print Restrictions
```

## 1.2.3.1.1 Configure 'Turn off access to the Store' (Manual)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Not
Configured.

```text
Computer Configuration\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off access to the Store
```

## 1.2.3.1.2 Set 'Turn off downloading of print drivers over HTTP' to 'Enabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off downloading of print drivers over HTTP
```

## 1.2.3.1.3 Set 'Turn off Windows Update device driver searching' to 'Enabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off Windows Update device driver searching
```

## 1.2.3.1.4 Set 'Turn off the "Publish to Web" task for files and folders' to 'Enabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off the "Publish to Web" task for files and folders
```

## 1.2.3.1.5 Set 'Turn off the Windows Messenger Customer Experience Improvement Program' to 'Enabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off the Windows Messenger Customer Experience Improvement Program
```

## 1.2.3.1.6 Set 'Turn off Search Companion content file updates' to 'Enabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off Search Companion content file updates
```

## 1.2.3.1.7 Configure 'Turn off Event Viewer "Events.asp" links' (Manual)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Not
Configured.

```text
Computer Configuration\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off Event Viewer "Events.asp" links
```

## 1.2.3.1.8 Set 'Turn off Internet download for Web publishing and online ordering wizards' to 'Enabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off Internet download for Web publishing and online ordering wizards
```

## 1.2.3.1.9 Set 'Turn off printing over HTTP' to 'Enabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off printing over HTTP
```

## 1.2.3.2.1 Set 'Turn on PIN sign-in' to 'Disabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Disabled.

```text
Computer Configuration\Administrative Templates\System\Logon\Turn on PIN sign-in
```

## 1.2.3.2.2 Configure 'Do not process the run once list' (Manual)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Not
Configured.

```text
Computer Configuration\Administrative Templates\System\Logon\Do not process the run once list
```

## 1.2.3.2.3 Configure 'Do not process the legacy run list' (Manual)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Not
Configured.

```text
Computer Configuration\Administrative Templates\System\Logon\Do not process the legacy run list
```

## 1.2.3.2.4 Set 'Do not enumerate connected users on domain- joined computers' to 'Enabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\System\Logon\Do not enumerate connected users on domain-joined computers
```

## 1.2.3.2.5 Configure 'Turn off app notifications on the lock screen' (Manual)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Not
Configured.

```text
Computer Configuration\Administrative Templates\System\Logon\Turn off app notifications on the lock screen
```

## 1.2.3.2.6 Set 'Enumerate local users on domain-joined computers' to 'Disabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Disabled.

```text
Computer Configuration\Administrative Templates\System\Logon\Enumerate local users on domain-joined computers
```

## 1.2.3.3.1 Configure 'Turn Off the Display (seconds):' (Manual)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Not
Configured.

```text
Computer Configuration\Administrative Templates\System\Power Management\Video and Display Settings\Turn Off the Display (Plugged In): Turn Off the Display (seconds):
```

## 1.2.3.3.2 Configure 'Turn Off the Display (seconds):' (Manual)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Not
Configured.

```text
Computer Configuration\Administrative Templates\System\Power Management\Video and Display Settings\Turn Off the Display (On Battery): Turn Off the Display (seconds):
```

## 1.2.3.3.3 Set 'Require a Password When a Computer Wakes (Plugged In)' to 'Enabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\System\Power Management\Sleep Settings\Require a Password When a Computer Wakes (Plugged In)
```

## 1.2.3.3.4 Set 'Require a Password When a Computer Wakes (On Battery)' to 'Enabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\System\Power Management\Sleep Settings\Require a Password When a Computer Wakes (On Battery)
```

## 1.2.3.4.1 Set 'Configure Solicited Remote Assistance' to 'Disabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Disabled.

```text
Computer Configuration\Administrative Templates\System\Remote Assistance\Configure Solicited Remote Assistance
```

## 1.2.3.4.2 Set 'Configure Offer Remote Assistance' to 'Disabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Disabled.

```text
Computer Configuration\Administrative Templates\System\Remote Assistance\Configure Offer Remote Assistance
```

## 1.2.3.4.3 Configure 'Customize Warning Messages' (Manual)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Not
Configured.

```text
Computer Configuration\Administrative Templates\System\Remote Assistance\Customize Warning Messages
```

## 1.2.3.5 Set 'RPC Runtime Unauthenticated Client Restriction to Apply:' to 'Enabled:Authenticated' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\System\Remote Procedure Call\Restrict Unauthenticated RPC clients
```

Then set the RPC Runtime Unauthenticated Client Restriction to Apply: option to
Authenticated.

## 1.2.3.6 Set 'Enable RPC Endpoint Mapper Client Authentication' to 'Disabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Disabled.

```text
Computer Configuration\Administrative Templates\System\Remote Procedure Call\Enable RPC Endpoint Mapper Client Authentication
```

## 1.2.3.7 Set 'Do not apply during periodic background processing' to 'Enabled:FALSE' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\System\Group Policy\Configure registry policy processing
```

Then set the Do not apply during periodic background processing option to FALSE.

## 1.2.3.8 Set 'Process even if the Group Policy objects have not changed' to 'Enabled:TRUE' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\System\Group Policy\Configure registry policy processing
```

Then set the Process even if the Group Policy objects have not changed option to
TRUE.

## 1.2.3.9 Set 'Choose the boot-start drivers that can be initialized:' to 'Enabled:Good, unknown and bad but critical' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\System\Early Launch Antimalware\Boot-Start Driver Initialization Policy
```

Then set the Choose the boot-start drivers that can be initialized: option to
Good, unknown and bad but critical.

## 1.2.3.10 Configure 'Detect compatibility issues for applications and drivers' (Manual)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Not
Configured.

```text
Computer Configuration\Administrative Templates\System\Troubleshooting and Diagnostics\Application Compatibility Diagnostics\Detect compatibility issues for applications and drivers
```

## 1.2.3.11 Set 'Select update server:' to 'Enabled:Search Managed Server' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\System\Device Installation\Specify the search server for device driver updates
```

Then set the Select update server: option to Search Managed Server.

## 1.2.3.12 Configure 'Specify settings for optional component installation and component repair' (Manual)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Not
Configured.

```text
Computer Configuration\Administrative Templates\System\Specify settings for optional component installation and component repair
```

## 1.2.3.13 Set 'Prevent installation of devices using drivers that match these device setup classes' to 'Enabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\System\Device Installation\Device Installation Restrictions\Prevent installation of devices using drivers that match these device setup classes
```

## 1.2.3.14 Set 'Also apply to matching devices that are already installed' to 'True' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to True.

```text
Computer Configuration\Administrative Templates\System\Device Installation\Device Installation Restrictions\Prevent installation of devices using drivers that match these device setup classes: Also apply to matching devices that are already installed.
```

## 1.2.3.15 Configure 'Prevent installation of devices using drivers for these device setup classes:' (Manual)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Not
Configured.

```text
Computer Configuration\Administrative Templates\System\Device Installation\Device Installation Restrictions\Prevent installation of devices using drivers that match these device setup classes: Prevent installation of devices using drivers for these device setup classes:
```

1.2.4 Windows Components
1.2.4.1 AutoPlay Policies

## 1.2.4.1.1 Set 'Turn off Autoplay on' to 'Enabled:All drives' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\AutoPlay Policies\Turn off Autoplay
```

Then set the Turn off Autoplay on option to All drives.

## 1.2.4.2.1.1 Set 'Configure use of hardware-based encryption for fixed data drives' to 'Enabled' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Fixed Data Drives\Configure use of hardware-based encryption for fixed data drives
```

## 1.2.4.2.1.2 Configure 'Enforce drive encryption type on fixed data drives' (Manual)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to Not
Configured.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Fixed Data Drives\Enforce drive encryption type on fixed data drives
```

## 1.2.4.2.1.3 Set 'Configure use of passwords for fixed data drives' to 'Disabled' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to
Disabled.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Fixed Data Drives\Configure use of passwords for fixed data drives
```

## 1.2.4.2.1.4 Set 'Recovery Key' to 'Allow 256-bit recovery key' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to Allow
256-bit recovery key.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Fixed Data Drives\Choose how BitLocker-protected fixed drives can be recovered: Recovery Key
```

## 1.2.4.2.1.5 Set 'Recovery Password' to 'Allow 48-digit recovery password' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to Allow
48-digit recovery password.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Fixed Data Drives\Choose how BitLocker-protected fixed drives can be recovered: Recovery Password
```

## 1.2.4.2.1.6 Set 'Use BitLocker software-based encryption when hardware encryption is not available' to 'True' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to True.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Fixed Data Drives\Configure use of hardware-based encryption for fixed data drives: Use BitLocker software-based encryption when hardware encryption is not available
```

## 1.2.4.2.1.7 Set 'Restrict crypto algorithms or cipher suites to the following:' to '2.16.840.1.101.3.4.1.2;2.16.840.1.101.3.4.1.42' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to
2.16.840.1.101.3.4.1.2;2.16.840.1.101.3.4.1.42.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Fixed Data Drives\Configure use of hardware-based encryption for fixed data drives: Restrict crypto algorithms or cipher suites to the following:
```

## 1.2.4.2.1.8 Set 'Restrict encryption algorithms and cipher suites allowed for hardware-based encryption' to 'False' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to False.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Fixed Data Drives\Configure use of hardware-based encryption for fixed data drives: Restrict encryption algorithms and cipher suites allowed for hardware-based encryption
```

## 1.2.4.2.1.9 Set 'Allow data recovery agent' to 'True' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to True.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Fixed Data Drives\Choose how BitLocker-protected fixed drives can be recovered: Allow data recovery agent
```

## 1.2.4.2.1.10 Set 'Choose how BitLocker-protected fixed drives can be recovered' to 'Enabled' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Fixed Data Drives\Choose how BitLocker-protected fixed drives can be recovered
```

## 1.2.4.2.1.11 Set 'Do not enable BitLocker until recovery information is stored to AD DS for fixed data drives' to 'False' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to False.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Fixed Data Drives\Choose how BitLocker-protected fixed drives can be recovered: Do not enable BitLocker until recovery information is stored to AD DS for fixed data drives
```

## 1.2.4.2.1.12 Set 'Configure storage of BitLocker recovery information to AD DS:' to 'Backup recovery passwords and key packages' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to Backup
recovery passwords and key packages.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Fixed Data Drives\Choose how BitLocker-protected fixed drives can be recovered: Configure storage of BitLocker recovery information to AD DS:
```

## 1.2.4.2.1.13 Set 'Save BitLocker recovery information to AD DS for fixed data drives' to 'False' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to False.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Fixed Data Drives\Choose how BitLocker-protected fixed drives can be recovered: Save BitLocker recovery information to AD DS for fixed data drives
```

## 1.2.4.2.1.14 Set 'Omit recovery options from the BitLocker setup wizard' to 'True' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to True.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Fixed Data Drives\Choose how BitLocker-protected fixed drives can be recovered: Omit recovery options from the BitLocker setup wizard
```

## 1.2.4.2.1.15 Set 'Configure use of smart cards on fixed data drives' to 'Enabled' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Fixed Data Drives\Configure use of smart cards on fixed data drives
```

## 1.2.4.2.1.16 Set 'Require use of smart cards on fixed data drives' to 'True' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to True.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Fixed Data Drives\Configure use of smart cards on fixed data
drives: Require use of smart cards on fixed data drives
```

## 1.2.4.2.1.17 Configure 'Deny write access to fixed drives not protected by BitLocker' (Manual)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to Not
Configured.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Fixed Data Drives\Deny write access to fixed drives not protected by BitLocker
```

## 1.2.4.2.1.18 Set 'Allow access to BitLocker-protected fixed data drives from earlier versions of Windows' to 'Disabled' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to
Disabled.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Fixed Data Drives\Allow access to BitLocker-protected fixed data drives from earlier versions of Windows
```

## 1.2.4.2.2.1 Set 'Configure use of hardware-based encryption for operating system drives' to 'Enabled' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating System Drives\Configure use of hardware-based encryption for operating system drives
```

## 1.2.4.2.2.2 Configure 'Enforce drive encryption type on operating system drives' (Manual)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to Not
Configured.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating System Drives\Enforce drive encryption type on operating system drives
```

## 1.2.4.2.2.3 Set 'Configure use of passwords for operating system drives' to 'Disabled' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to
Disabled.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating System Drives\Configure use of passwords for operating system drives
```

## 1.2.4.2.2.4 Set 'Recovery Key' to 'Do not allow 256-bit recovery key' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to Do not
allow 256-bit recovery key.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating System Drives\Choose how BitLocker-protected operating system drives can be recovered: Recovery Key
```

## 1.2.4.2.2.5 Set 'Recovery Password' to 'Require 48-digit recovery password' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to
Require 48-digit recovery password.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating System Drives\Choose how BitLocker-protected operating system drives can be recovered: Recovery Password
```

## 1.2.4.2.2.6 Set 'Use BitLocker software-based encryption when hardware encryption is not available' to 'True' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to True.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating System Drives\Configure use of hardware-based encryption for operating system drives: Use BitLocker software-based encryption when hardware encryption is not available
```

## 1.2.4.2.2.7 Set 'Restrict crypto algorithms or cipher suites to the following:' to '2.16.840.1.101.3.4.1.2;2.16.840.1.101.3.4.1.42' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to
2.16.840.1.101.3.4.1.2;2.16.840.1.101.3.4.1.42.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating System Drives\Configure use of hardware-based encryption for operating system drives: Restrict crypto algorithms or cipher suites to the following:
```

## 1.2.4.2.2.8 Set 'Restrict encryption algorithms and cipher suites allowed for hardware-based encryption' to 'False' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to False.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating System Drives\Configure use of hardware-based encryption for operating system drives: Restrict encryption algorithms and cipher suites allowed for hardware-based encryption
```

## 1.2.4.2.2.9 Set 'Allow data recovery agent' to 'False' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to False.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating System Drives\Choose how BitLocker-protected operating system drives can be recovered: Allow data recovery agent
```

## 1.2.4.2.2.10 Set 'Choose how BitLocker-protected operating system drives can be recovered' to 'Enabled' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating System Drives\Choose how BitLocker-protected operating system drives can be recovered
```

## 1.2.4.2.2.11 Set 'Do not enable BitLocker until recovery information is stored to AD DS for operating system drives' to 'True' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to True.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating System Drives\Choose how BitLocker-protected operating system drives can be recovered: Do not enable BitLocker until recovery information is stored to AD DS for operating system drives
```

## 1.2.4.2.2.12 Set 'Configure storage of BitLocker recovery information to AD DS:' to 'Store recovery passwords and key packages' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to Store
recovery passwords and key packages.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating System Drives\Choose how BitLocker-protected operating system drives can be recovered: Configure storage of BitLocker recovery information to AD DS:
```

## 1.2.4.2.2.13 Set 'Save BitLocker recovery information to AD DS for operating system drives' to 'True' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to True.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating System Drives\Choose how BitLocker-protected operating system drives can be recovered: Save BitLocker recovery information to AD DS for operating system drives
```

## 1.2.4.2.2.14 Set 'Omit recovery options from the BitLocker setup wizard' to 'True' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to True.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating System Drives\Choose how BitLocker-protected operating system drives can be recovered: Omit recovery options from the BitLocker setup wizard
```

## 1.2.4.2.2.15 Set 'Require additional authentication at startup' to 'Enabled' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating System Drives\Require additional authentication at startup
```

## 1.2.4.2.2.16 Set 'Allow BitLocker without a compatible TPM' to 'False' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to False.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating System Drives\Require additional authentication at
startup: Allow BitLocker without a compatible TPM
```

## 1.2.4.2.2.17 Set 'Configure TPM startup key and PIN:' to 'Do not allow startup key and PIN with TPM' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to Do not
allow startup key and PIN with TPM.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating System Drives\Require additional authentication at
startup: Configure TPM startup key and PIN:
```

## 1.2.4.2.2.18 Set 'Configure TPM startup PIN:' to 'Require startup PIN with TPM' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to
Require startup PIN with TPM.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating System Drives\Require additional authentication at
startup: Configure TPM startup PIN:
```

## 1.2.4.2.2.19 Set 'Configure TPM startup:' to 'Do not allow TPM' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to Do not
allow TPM.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating System Drives\Require additional authentication at
startup: Configure TPM startup:
```

## 1.2.4.2.2.20 Set 'Configure TPM startup key:' to 'Do not allow startup key with TPM' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to Do not
allow startup key with TPM.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating System Drives\Require additional authentication at
startup: Configure TPM startup key:
```

## 1.2.4.2.2.21 Configure 'Use enhanced Boot Configuration Data validation profile' (Manual)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to Not
Configured.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating System Drives\Use enhanced Boot Configuration Data validation profile
```

## 1.2.4.2.2.22 Configure 'Enable use of BitLocker authentication requiring preboot keyboard input on slates' (Manual)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to Not
Configured.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating System Drives\Enable use of BitLocker authentication requiring preboot keyboard input on slates
```

## 1.2.4.2.2.23 Configure 'Configure TPM platform validation profile for BIOS-based firmware configurations' (Manual)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to Not
Configured.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating System Drives\Configure TPM platform validation profile for BIOS-based firmware configurations
```

## 1.2.4.2.2.24 Configure 'Configure TPM platform validation profile for native UEFI firmware configurations' (Manual)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to Not
Configured.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating System Drives\Configure TPM platform validation profile for native UEFI firmware configurations
```

## 1.2.4.2.2.25 Set 'Allow enhanced PINs for startup' to 'Enabled' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating System Drives\Allow enhanced PINs for startup
```

## 1.2.4.2.2.26 Configure 'Disallow standard users from changing the PIN or password' (Manual)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to Not
Configured.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating System Drives\Disallow standard users from changing the PIN or password
```

## 1.2.4.2.2.27 Set 'Allow Secure Boot for integrity validation' to 'Enabled' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating System Drives\Allow Secure Boot for integrity validation
```

## 1.2.4.2.2.28 Set 'Minimum characters:' to 'Enabled:7 or more characters' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating System Drives\Configure minimum PIN length for startup
```

Then set the Minimum characters: option to 7 or more characters.

## 1.2.4.2.2.29 Configure 'Allow network unlock at startup' (Manual)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to Not
Configured.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating System Drives\Allow network unlock at startup
```

## 1.2.4.2.2.30 Configure 'Reset platform validation data after BitLocker recovery' (Manual)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to Not
Configured.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating System Drives\Reset platform validation data after BitLocker recovery
```

## 1.2.4.2.3.1 Set 'Configure use of hardware-based encryption for removable data drives' to 'Enabled' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Removable Data Drives\Configure use of hardware-based encryption for removable data drives
```

## 1.2.4.2.3.2 Configure 'Enforce drive encryption type on removable data drives' (Manual)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to Not
Configured.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Removable Data Drives\Enforce drive encryption type on removable data drives
```

## 1.2.4.2.3.3 Set 'Configure use of passwords for removable data drives' to 'Disabled' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to
Disabled.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Removable Data Drives\Configure use of passwords for removable data drives
```

## 1.2.4.2.3.4 Set 'Recovery Key' to 'Do not allow 256-bit recovery key' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to Do not
allow 256-bit recovery key.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Removable Data Drives\Choose how BitLocker-protected removable drives can be recovered: Recovery Key
```

## 1.2.4.2.3.5 Set 'Recovery Password' to 'Do not allow 48-digit recovery password' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to Do not
allow 48-digit recovery password.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Removable Data Drives\Choose how BitLocker-protected removable drives can be recovered: Recovery Password
```

## 1.2.4.2.3.6 Set 'Use BitLocker software-based encryption when hardware encryption is not available' to 'True' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to True.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Removable Data Drives\Configure use of hardware-based encryption for removable data drives: Use BitLocker software-based encryption when hardware encryption is not available
```

## 1.2.4.2.3.7 Set 'Restrict crypto algorithms or cipher suites to the following:' to '2.16.840.1.101.3.4.1.2;2.16.840.1.101.3.4.1.42' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to
2.16.840.1.101.3.4.1.2;2.16.840.1.101.3.4.1.42.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Removable Data Drives\Configure use of hardware-based encryption for removable data drives: Restrict crypto algorithms or cipher suites to the following:
```

## 1.2.4.2.3.8 Set 'Restrict encryption algorithms and cipher suites allowed for hardware-based encryption' to 'False' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to False.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Removable Data Drives\Configure use of hardware-based encryption for removable data drives: Restrict encryption algorithms and cipher suites allowed for hardware-based encryption
```

## 1.2.4.2.3.9 Set 'Allow data recovery agent' to 'True' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to True.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Removable Data Drives\Choose how BitLocker-protected removable drives can be recovered: Allow data recovery agent
```

## 1.2.4.2.3.10 Set 'Choose how BitLocker-protected removable drives can be recovered' to 'Enabled' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Removable Data Drives\Choose how BitLocker-protected removable drives can be recovered
```

## 1.2.4.2.3.11 Set 'Do not enable BitLocker until recovery information is stored to AD DS for removable data drives' to 'False' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to False.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Removable Data Drives\Choose how BitLocker-protected removable drives can be recovered: Do not enable BitLocker until recovery information is stored to AD DS for removable data drives
```

## 1.2.4.2.3.12 Set 'Configure storage of BitLocker recovery information to AD DS:' to 'Backup recovery passwords and key packages' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to Backup
recovery passwords and key packages.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Removable Data Drives\Choose how BitLocker-protected removaable drives can be recovered: Configure storage of BitLocker recovery information to AD DS:
```

## 1.2.4.2.3.13 Set 'Save BitLocker recovery information to AD DS for removable data drives' to 'False' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to False.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Removable Data Drives\Choose how BitLocker-protected removable drives can be recovered: Save BitLocker recovery information to AD DS for removable data drives
```

## 1.2.4.2.3.14 Set 'Omit recovery options from the BitLocker setup wizard' to 'True' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to True.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Removable Data Drives\Choose how BitLocker-protected removable drives can be recovered: Omit recovery options from the BitLocker setup wizard
```

## 1.2.4.2.3.15 Set 'Configure use of smart cards on removable data drives' to 'Enabled' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Removable Data Drives\Configure use of smart cards on removable data drives
```

## 1.2.4.2.3.16 Set 'Require use of smart cards on removable data drives' to 'True' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to True.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Removable Data Drives\Configure use of smart cards on removable data drives: Require use of smart cards on removable data drives
```

## 1.2.4.2.3.17 Set 'Deny write access to removable drives not protected by BitLocker' to 'Enabled' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Removable Data Drives\Deny write access to removable drives not protected by BitLocker
```

## 1.2.4.2.3.18 Set 'Allow access to BitLocker-protected removable data drives from earlier versions of Windows' to 'Disabled' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to
Disabled.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Removable Data Drives\Allow access to BitLocker-protected removable data drives from earlier versions of Windows
```

## 1.2.4.2.3.19 Configure 'Control use of BitLocker on removable drives' (Manual)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to Not
Configured.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Removable Data Drives\Control use of BitLocker on removable drives
```

## 1.2.4.2.3.20 Set 'Do not allow write access to devices configured in another organization' to 'True' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to True.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Removable Data Drives\Deny write access to removable drives not protected by BitLocker: Do not allow write access to devices configured in another organization
```

## 1.2.4.2.4 Configure 'Validate smart card certificate usage rule compliance' (Manual)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to Not
Configured.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Validate smart card certificate usage rule compliance
```

## 1.2.4.2.5 Set 'Select the encryption method:' to 'Enabled:AES 256-bit' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Choose drive encryption method and cipher strength
```

Then set the Select the encryption method: option to AES 256-bit.

## 1.2.4.2.6 Configure 'Prevent memory overwrite on restart' (Manual)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to Not
Configured.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Prevent memory overwrite on restart
```

## 1.2.4.2.7 Configure 'Choose default folder for recovery password' (Manual)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to Not
Configured.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Choose default folder for recovery password
```

## 1.2.4.2.8 Configure 'Provide the unique identifiers for your organization' (Manual)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to Not
Configured.

```text
Computer Configuration\Administrative Templates\Windows Components\BitLocker Drive Encryption\Provide the unique identifiers for your organization
```

## 1.2.4.2.9 Set 'Allow Standby States (S1-S3) When Sleeping (On Battery)' to 'Disabled' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to
Disabled.

```text
Computer Configuration\Administrative Templates\System\Power Management\Sleep Settings\Allow Standby States (S1-S3) When Sleeping (On Battery)
```

## 1.2.4.2.10 Set 'Allow Standby States (S1-S3) When Sleeping (Plugged In)' to 'Disabled' (Automated)

Level: L1+BL

To establish the recommended configuration via GP, set the following UI path to
Disabled.

```text
Computer Configuration\Administrative Templates\System\Power Management\Sleep Settings\Allow Standby States (S1-S3) When Sleeping (Plugged In)
```

## 1.2.4.3.1 Configure 'Require trusted path for credential entry' (Manual)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Not
Configured.

```text
Computer Configuration\Administrative Templates\Windows Components\Credential User Interface\Require trusted path for credential entry
```

## 1.2.4.3.2 Configure 'Do not display the password reveal button' (Manual)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Not
Configured.

```text
Computer Configuration\Administrative Templates\Windows Components\Credential User Interface\Do not display the password reveal button
```

## 1.2.4.3.3 Set 'Enumerate administrator accounts on elevation' to 'Disabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Disabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Credential User Interface\Enumerate administrator accounts on elevation
```

## 1.2.4.4.1 Set 'Security: Maximum Log Size (KB)' to 'Enabled:20480 or greater' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Event Log Service\Security\Specify the maximum log file size (KB)
```

Then set the Maximum Log Size (KB) option to 20480 or greater.

## 1.2.4.4.2 Set 'System: Control Event Log behavior when the log file reaches its maximum size' to 'Disabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Disabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Event Log Service\System\Control Event Log behavior when the log file reaches its maximum size
```

## 1.2.4.4.3 Set 'Security: Control Event Log behavior when the log file reaches its maximum size' to 'Disabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Disabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Event Log Service\Security\Control Event Log behavior when the log file reaches its maximum size
```

## 1.2.4.4.4 Set 'Application: Maximum Log Size (KB)' to 'Enabled:20480 or greater' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Event Log Service\Application\Specify the maximum log file size (KB)
```

Then set the Maximum Log Size (KB) option to 20480 or greater.

## 1.2.4.4.5 Set 'System: Maximum Log Size (KB)' to 'Enabled:20480 or greater' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Event Log Service\System\Specify the maximum log file size (KB)
```

Then set the Maximum Log Size (KB) option to 20480 or greater.

## 1.2.4.4.6 Set 'Application: Control Event Log behavior when the log file reaches its maximum size' to 'Disabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Disabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Event Log Service\Application\Control Event Log behavior when the log file reaches its maximum size
```

## 1.2.4.5.1 Set 'Do not allow drive redirection' to 'Enabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop Session Host\Device and Resource Redirection\Do not allow drive redirection
```

## 1.2.4.5.2 Configure 'Allow users to connect remotely by using Remote Desktop Services' (Manual)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Not
Configured.

```text
Computer Configuration\Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop Session Host\Connections\Allow users to connect remotely by using Remote Desktop Services
```

## 1.2.4.5.3 Set 'Encryption Level' to 'Enabled:High Level' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop Session Host\Security\Set client connection encryption level
```

Then set the Encryption Level option to High Level.

## 1.2.4.5.4 Set 'Always prompt for password upon connection' to 'Enabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop Session Host\Security\Always prompt for password upon connection
```

## 1.2.4.5.5 Set 'Do not allow passwords to be saved' to 'Enabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop Connection Client\Do not allow passwords to be saved
```

## 1.2.4.6.1 Set 'Disallow Digest authentication' to 'Enabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Windows Remote Management (WinRM)\WinRM Client\Disallow Digest authentication
```

## 1.2.4.6.2 Set 'Allow Basic authentication' to 'Disabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Disabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Windows Remote Management (WinRM)\WinRM Client\Allow Basic authentication
```

## 1.2.4.6.3 Set 'Allow Basic authentication' to 'Disabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Disabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Windows Remote Management (WinRM)\WinRM Service\Allow Basic authentication
```

## 1.2.4.6.4 Set 'Disallow WinRM from storing RunAs credentials' to 'Enabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Windows Remote Management (WinRM)\WinRM Service\Disallow WinRM from storing RunAs credentials
```

## 1.2.4.6.5 Set 'Allow unencrypted traffic' to 'Disabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Disabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Windows Remote Management (WinRM)\WinRM Service\Allow unencrypted traffic
```

## 1.2.4.6.6 Set 'Allow unencrypted traffic' to 'Disabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Disabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Windows Remote Management (WinRM)\WinRM Client\Allow unencrypted traffic
```

## 1.2.4.7.1 Configure 'Specify intranet Microsoft update service location' (Manual)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Not
Configured.

```text
Computer Configuration\Administrative Templates\Windows Components\Windows Update\Specify intranet Microsoft update service location
```

## 1.2.4.7.2 Set 'Reschedule Automatic Updates scheduled installations' to 'Enabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Windows Update\Reschedule Automatic Updates scheduled installations
```

## 1.2.4.7.3 Set 'Do not adjust default option to 'Install Updates and Shut Down' in Shut Down Windows dialog box' to 'Disabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Disabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Windows Update\Do not adjust default option to 'Install Updates and Shut Down' in Shut Down Windows dialog box
```

## 1.2.4.7.4 Set 'Configure Automatic Updates' to 'Enabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Windows Update\Configure Automatic Updates
```

## 1.2.4.7.5 Set 'Configure automatic updating' to '3 - Auto download and notify for install' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to 3 -
Auto download and notify for install.

```text
Computer Configuration\Administrative Templates\Windows Components\Windows Update\Configure Automatic Updates: Configure automatic updating
```

## 1.2.4.7.6 Set 'Scheduled install day' to '0 - Every day' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to 0 -
Every day.

```text
Computer Configuration\Administrative Templates\Windows Components\Windows Update\Configure Automatic Updates: Scheduled install day
```

## 1.2.4.7.7 Set 'No auto-restart with logged on users for scheduled automatic updates installations' to 'Disabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Disabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Windows Update\No auto-restart with logged on users for scheduled automatic updates installations
```

## 1.2.4.7.8 Set 'Do not display 'Install Updates and Shut Down' option in Shut Down Windows dialog box' to 'Disabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Disabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Windows Update\Do not display 'Install Updates and Shut Down' option in Shut Down Windows dialog box
```

## 1.2.4.8 Configure 'Allow the use of biometrics' (Manual)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Not
Configured.

```text
Computer Configuration\Administrative Templates\Windows Components\Biometrics\Allow the use of biometrics
```

## 1.2.4.9 Set 'Turn off Data Execution Prevention for Explorer' to 'Disabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Disabled.

```text
Computer Configuration\Administrative Templates\Windows Components\File Explorer\Turn off Data Execution Prevention for Explorer
```

## 1.2.4.10 Configure 'Turn off the Store application' (Manual)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Not
Configured.

```text
Computer Configuration\Administrative Templates\Windows Components\Store\Turn off the Store application
```

## 1.2.4.11 Set 'Always install with elevated privileges' to 'Disabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Disabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Windows Installer\Always install with elevated privileges
```

## 1.2.4.12 Configure 'Allow deployment operations in special profiles' (Manual)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Not
Configured.

```text
Computer Configuration\Administrative Templates\Windows Components\App Package Deployment\Allow deployment operations in special profiles
```

## 1.2.4.13 Configure 'Allow all trusted apps to install' (Manual)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Not
Configured.

```text
Computer Configuration\Administrative Templates\Windows Components\App Package Deployment\Allow all trusted apps to install
```

## 1.2.4.14 Set 'Pick one of the following settings' to 'Enabled:Require approval from an administrator before running downloaded unknown software' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\File Explorer\Configure Windows SmartScreen
```

Then set the Pick one of the following settings option to Require approval from
an administrator before running downloaded unknown software.

## 1.2.4.15 Configure 'Turn off Automatic Download of updates' (Manual)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Not
Configured.

```text
Computer Configuration\Administrative Templates\Windows Components\Store\Turn off Automatic Download of updates
```

## 1.2.4.16 Set 'Allow Remote Shell Access' to 'Enabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Windows Remote Shell\Allow Remote Shell Access
```

## 1.2.4.17 Configure 'Turn off location' (Manual)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Not
Configured.

```text
Computer Configuration\Administrative Templates\Windows Components\Location and Sensors\Turn off location
```

## 1.2.4.18 Configure 'Prevent the computer from joining a homegroup' (Manual)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Not
Configured.

```text
Computer Configuration\Administrative Templates\Windows Components\HomeGroup\Prevent the computer from joining a homegroup
```

## 1.2.4.19 Configure 'Turn off Windows Location Provider' (Manual)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Not
Configured.

```text
Computer Configuration\Administrative Templates\Windows Components\Location and Sensors\Windows Location Provider\Turn off Windows Location Provider
```

## 2.1 Configure 'Disable regedit from running silently?' (Manual)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Not
Configured.

```text
User Configuration\Administrative Templates\System\Prevent access to registry editing tools: Disable regedit from running silently?
```

## 2.2 Configure 'Prevent Codec Download' (Manual)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Not
Configured.

```text
User Configuration\Administrative Templates\Windows Components\Windows Media Player\Playback\Prevent Codec Download
```

## 2.3 Set 'Notify antivirus programs when opening attachments' to 'Enabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
User Configuration\Administrative Templates\Windows Components\Attachment Manager\Notify antivirus programs when opening attachments
```

## 2.4 Set 'Do not preserve zone information in file attachments' to 'Disabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Disabled.

```text
User Configuration\Administrative Templates\Windows Components\Attachment Manager\Do not preserve zone information in file attachments
```

## 2.5 Configure 'Hide mechanisms to remove zone information' (Manual)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Not
Configured.

```text
User Configuration\Administrative Templates\Windows Components\Attachment Manager\Hide mechanisms to remove zone information
```

## 2.6 Configure 'Remove CD Burning features' (Manual)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Not
Configured.

```text
User Configuration\Administrative Templates\Windows Components\File Explorer\Remove CD Burning features
```

## 2.7 Configure 'Remove Security tab' (Manual)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Not
Configured.

```text
User Configuration\Administrative Templates\Windows Components\File Explorer\Remove Security tab
```

## 2.8 Set 'Password protect the screen saver' to 'Enabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
User Configuration\Administrative Templates\Control Panel\Personalization\Password protect the screen saver
```

## 2.9 Set 'Enable screen saver' to 'Enabled' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
User Configuration\Administrative Templates\Control Panel\Personalization\Enable screen saver
```

## 2.10 Set 'Seconds' to 'Enabled:900 or fewer seconds' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
User Configuration\Administrative Templates\Control Panel\Personalization\Screen saver timeout
```

Then set the Seconds option to Enabled:900 or fewer seconds.

## 2.11 Set 'Screen saver executable name' to 'Enabled:scrnsave.scr' (Automated)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
User Configuration\Administrative Templates\Control Panel\Personalization\Force specific screen saver
```

Then set the Screen saver executable name option to scrnsave.scr.

## 2.12 Configure 'Prevent changing screen saver' (Manual)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Not
Configured.

```text
User Configuration\Administrative Templates\Control Panel\Personalization\Prevent changing screen saver
```

## 2.13 Configure 'Turn off toast notifications on the lock screen' (Manual)

Level: L1 , L1+BL

To establish the recommended configuration via GP, set the following UI path to Not
Configured.

```text
User Configuration\Administrative Templates\Start Menu and Taskbar\Notifications\Turn off toast notifications on the lock screen
```
