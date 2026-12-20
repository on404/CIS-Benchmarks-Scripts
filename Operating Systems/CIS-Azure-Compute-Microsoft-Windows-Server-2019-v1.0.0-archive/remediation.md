# Remediation steps - CIS Azure Compute Microsoft Windows Server 2019 Benchmark v1.0.0 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1.1 Ensure 'Enforce password history' is set to '24 or more password(s)' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to 24 or
more password(s):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Account Policies\Password Policy\Enforce password history
```

## 1.1.2 Ensure 'Maximum password age' is set to '365 or fewer days, but not 0' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to 365 or
fewer days, but not 0:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Account Policies\Password Policy\Maximum password age
```

## 1.1.3 Ensure 'Minimum password age' is set to '1 or more day(s)' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to 1 or
more day(s):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Account Policies\Password Policy\Minimum password age
```

## 1.1.4 Ensure 'Minimum password length' is set to '14 or more character(s)' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to 14 or
more character(s):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Account Policies\Password Policy\Minimum password length
```

## 1.1.5 Ensure 'Password must meet complexity requirements' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Account Policies\Password Policy\Password must meet complexity requirements
```

## 1.1.6 Ensure 'Store passwords using reversible encryption' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Account Policies\Password Policy\Store passwords using reversible encryption
```

## 2.2.1 Ensure 'Access Credential Manager as a trusted caller' is set to 'No One' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to No One:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Access Credential Manager as a trusted caller
```

## 2.2.2 Ensure 'Access this computer from the network' is set to 'Administrators, Authenticated Users, ENTERPRISE DOMAIN CONTROLLERS' (DC only) (Automated)

Level: L1

To establish the recommended configuration via GP, configure the following UI path:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Access this computer from the network
```

## 2.2.3 Ensure 'Access this computer from the network' is set to 'Administrators, Authenticated Users' (MS only) (Automated)

Level: L1

To establish the recommended configuration via GP, configure the following UI path:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Access this computer from the network
```

## 2.2.4 Ensure 'Act as part of the operating system' is set to 'No One' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to No One:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Act as part of the operating system
```

## 2.2.5 Ensure 'Add workstations to domain' is set to 'Administrators' (DC only) (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Add workstations to domain
```

## 2.2.6 Ensure 'Adjust memory quotas for a process' is set to 'Administrators, LOCAL SERVICE, NETWORK SERVICE' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators, LOCAL SERVICE, NETWORK SERVICE:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Adjust memory quotas for a process
```

## 2.2.7 Ensure 'Allow log on locally' is set to 'Administrators' (Automated)

Level: L1

To establish the recommended configuration via GP, configure the following UI path:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Allow log on locally
```

## 2.2.8 Ensure 'Allow log on through Remote Desktop Services' is set to 'Administrators' (DC only) (Automated)

Level: L1

To establish the recommended configuration via GP, configure the following UI path:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Allow log on through Remote Desktop Services
```

## 2.2.9 Ensure 'Allow log on through Remote Desktop Services' is set to 'Administrators, Remote Desktop Users' (MS only) (Automated)

Level: L1

To establish the recommended configuration via GP, configure the following UI path:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Allow log on through Remote Desktop Services
```

## 2.2.10 Ensure 'Back up files and directories' is set to 'Administrators, Backup Operators, Server Operators' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators, Backup Operators, Server Operators.

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Back up files and directories
```

## 2.2.11 Ensure 'Change the system time' is set to 'Administrators, LOCAL SERVICE' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators, LOCAL SERVICE:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Change the system time
```

## 2.2.12 Ensure 'Change the time zone' is set to 'Administrators, LOCAL SERVICE' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators, LOCAL SERVICE:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Change the time zone
```

## 2.2.13 Ensure 'Create a pagefile' is set to 'Administrators' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Create a pagefile
```

## 2.2.14 Ensure 'Create a token object' is set to 'No One' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to No One:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Create a token object
```

## 2.2.15 Ensure 'Create global objects' is set to 'Administrators, LOCAL SERVICE, NETWORK SERVICE, SERVICE' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators, LOCAL SERVICE, NETWORK SERVICE, SERVICE:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Create global objects
```

## 2.2.16 Ensure 'Create permanent shared objects' is set to 'No One' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to No One:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Create permanent shared objects
```

## 2.2.17 Ensure 'Create symbolic links' is set to 'Administrators' (DC only) (Automated)

Level: L1

To implement the recommended configuration state, configure the following UI path:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Create symbolic links
```

## 2.2.18 Ensure 'Create symbolic links' is set to 'Administrators, NT VIRTUAL MACHINE\Virtual Machines' (MS only) (Automated)

Level: L1

To implement the recommended configuration state, configure the following UI path:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Create symbolic links
```

## 2.2.19 Ensure 'Debug programs' is set to 'Administrators' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Debug programs
```

## 2.2.20 Ensure 'Deny access to this computer from the network' to include 'Guests' (Automated)

Level: L1

To establish the recommended configuration via GP, configure the following UI path:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Deny access to this computer from the network
```

## 2.2.21 Ensure 'Deny log on as a batch job' to include 'Guests' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to include
Guests:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Deny log on as a batch job
```

## 2.2.22 Ensure 'Deny log on as a service' to include 'Guests' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to include
Guests:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Deny log on as a service
```

## 2.2.23 Ensure 'Deny log on locally' to include 'Guests' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to include
Guests:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Deny log on locally
```

## 2.2.24 Ensure 'Deny log on through Remote Desktop Services' to include 'Guests' (Automated)

Level: L1

To establish the recommended configuration via GP, configure the following UI path:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Deny log on through Remote Desktop Services
```

## 2.2.25 Ensure 'Enable computer and user accounts to be trusted for delegation' is set to 'Administrators' (DC only) (Automated)

Level: L1

To establish the recommended configuration via GP, configure the following UI path:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Enable computer and user accounts to be trusted for delegation
```

## 2.2.26 Ensure 'Enable computer and user accounts to be trusted for delegation' is set to 'No One' (MS only) (Automated)

Level: L1

To establish the recommended configuration via GP, configure the following UI path:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Enable computer and user accounts to be trusted for delegation
```

## 2.2.27 Ensure 'Force shutdown from a remote system' is set to 'Administrators' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Force shutdown from a remote system
```

## 2.2.28 Ensure 'Generate security audits' is set to 'LOCAL SERVICE, NETWORK SERVICE' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to LOCAL
SERVICE, NETWORK SERVICE:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Generate security audits
```

## 2.2.29 Ensure 'Impersonate a client after authentication' is set to 'Administrators, LOCAL SERVICE, NETWORK SERVICE, SERVICE' (DC only) (Automated)

Level: L1

To establish the recommended configuration via GP, configure the following UI path:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Impersonate a client after authentication
```

## 2.2.30 Ensure 'Impersonate a client after authentication' is set to 'Administrators, LOCAL SERVICE, NETWORK SERVICE, SERVICE' and (when the Web Server (IIS) Role with Web Services Role Service is installed) 'IIS_IUSRS' (MS only) (Automated)

Level: L1

To establish the recommended configuration via GP, configure the following UI path:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Impersonate a client after authentication
```

## 2.2.31 Ensure 'Increase scheduling priority' is set to 'Administrators' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Increase scheduling priority
```

## 2.2.32 Ensure 'Load and unload device drivers' is set to 'Administrators' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Load and unload device drivers
```

## 2.2.33 Ensure 'Lock pages in memory' is set to 'No One' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to No One:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Lock pages in memory
```

## 2.2.34 Ensure 'Manage auditing and security log' is set to 'Administrators' and (when Exchange is running in the environment) 'Exchange Servers' (DC only) (Automated)

Level: L1

To establish the recommended configuration via GP, configure the following UI path:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Manage auditing and security log
```

## 2.2.35 Ensure 'Manage auditing and security log' is set to 'Administrators' (MS only) (Automated)

Level: L1

To establish the recommended configuration via GP, configure the following UI path:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Manage auditing and security log
```

## 2.2.36 Ensure 'Modify an object label' is set to 'No One' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to No One:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Modify an object label
```

## 2.2.37 Ensure 'Modify firmware environment values' is set to 'Administrators' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Modify firmware environment values
```

## 2.2.38 Ensure 'Perform volume maintenance tasks' is set to 'Administrators' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Perform volume maintenance tasks
```

## 2.2.39 Ensure 'Profile single process' is set to 'Administrators' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Profile single process
```

## 2.2.40 Ensure 'Profile system performance' is set to 'Administrators, NT SERVICE\WdiServiceHost' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators, NT SERVICE\WdiServiceHost:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Profile system performance
```

## 2.2.41 Ensure 'Replace a process level token' is set to 'LOCAL SERVICE, NETWORK SERVICE' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to LOCAL
SERVICE, NETWORK SERVICE:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Replace a process level token
```

## 2.2.42 Ensure 'Restore files and directories' is set to 'Administrators, Backup Operators' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators, Backup Operators:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Restore files and directories
```

## 2.2.43 Ensure 'Shut down the system' is set to 'Administrators, Backup Operators' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators, Backup Operators:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Shut down the system
```

## 2.2.44 Ensure 'Synchronize directory service data' is set to 'No One' (DC only) (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to No One:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Synchronize directory service data
```

## 2.2.45 Ensure 'Take ownership of files or other objects' is set to 'Administrators' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Take ownership of files or other objects
```

## 2.3.1.1 Ensure 'Accounts: Block Microsoft accounts' is set to 'Users can't add or log on with Microsoft accounts' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Users
can't add or log on with Microsoft accounts:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Accounts: Block Microsoft accounts
```

## 2.3.1.2 Ensure 'Accounts: Guest account status' is set to 'Disabled' (MS only) (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Accounts: Guest account status
```

## 2.3.1.3 Ensure 'Accounts: Limit local account use of blank passwords to console logon only' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Accounts: Limit local account use of blank passwords to console logon only
```

## 2.3.1.4 Configure 'Accounts: Rename administrator account' (Automated)

Level: L1

To establish the recommended configuration via GP, configure the following UI path:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Accounts: Rename administrator account
```

## 2.3.1.5 Configure 'Accounts: Rename guest account' (Automated)

Level: L1

To establish the recommended configuration via GP, configure the following UI path:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Accounts: Rename guest account
```

## 2.3.2.1 Ensure 'Audit: Force audit policy subcategory settings (Windows Vista or later) to override audit policy category settings' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Audit: Force audit policy subcategory settings (Windows Vista or later) to override audit policy category settings
```

## 2.3.2.2 Ensure 'Audit: Shut down system immediately if unable to log security audits' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Audit: Shut down system immediately if unable to log security audits
```

## 2.3.5.1 Ensure 'Domain controller: Allow server operators to schedule tasks' is set to 'Disabled' (DC only) (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Domain controller: Allow server operators to schedule tasks
```

## 2.3.5.2 Ensure 'Domain controller: Allow vulnerable Netlogon secure channel connections' is set to 'Not Configured' (DC Only) (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Not
Configured:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Domain controller: Allow vulnerable Netlogon secure channel connections
```

## 2.3.5.3 Ensure 'Domain controller: LDAP server channel binding token requirements' is set to 'Always' (DC Only) (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Always:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Domain controller: LDAP server channel binding token requirements
```

Note: This Group Policy path requires the installation of the March 2020 (or later)
Windows security update. With that update, Microsoft added this setting to the built-in
OS security template.

## 2.3.5.4 Ensure 'Domain controller: LDAP server signing requirements' is set to 'Require signing' (DC only) (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Require signing:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Domain controller: LDAP server signing requirements
```

## 2.3.5.5 Ensure 'Domain controller: Refuse machine account password changes' is set to 'Disabled' (DC only) (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Domain controller: Refuse machine account password changes
```

## 2.3.6.1 Ensure 'Domain member: Digitally encrypt or sign secure channel data (always)' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Domain member: Digitally encrypt or sign secure channel data (always)
```

## 2.3.6.2 Ensure 'Domain member: Digitally encrypt secure channel data (when possible)' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Domain member: Digitally encrypt secure channel data (when possible)
```

## 2.3.6.3 Ensure 'Domain member: Digitally sign secure channel data (when possible)' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Domain member: Digitally sign secure channel data (when possible)
```

## 2.3.6.4 Ensure 'Domain member: Disable machine account password changes' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Domain member: Disable machine account password changes
```

## 2.3.6.5 Ensure 'Domain member: Maximum machine account password age' is set to '30 or fewer days, but not 0' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to 30 or
fewer days, but not 0:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Domain member: Maximum machine account password age
```

## 2.3.7.1 Ensure 'Interactive logon: Machine inactivity limit' is set to '900 or fewer second(s), but not 0' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to 900 or
fewer seconds, but not 0:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Interactive logon: Machine inactivity limit
```

## 2.3.7.2 Configure 'Interactive logon: Message text for users attempting to log on' (Automated)

Level: L1

To establish the recommended configuration via GP, configure the following UI path to a
value that is consistent with the security and operational requirements of your
organization:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Interactive logon: Message text for users attempting to log on
```

## 2.3.7.3 Configure 'Interactive logon: Message title for users attempting to log on' (Automated)

Level: L1

To establish the recommended configuration via GP, configure the following UI path to a
value that is consistent with the security and operational requirements of your
organization:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Interactive logon: Message title for users attempting to log on
```

## 2.3.7.4 Ensure 'Interactive logon: Prompt user to change password before expiration' is set to 'between 5 and 14 days' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to a value
between 5 and 14 days:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Interactive logon: Prompt user to change password before expiration
```

## 2.3.8.1 Ensure 'Microsoft network client: Digitally sign communications (always)' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Microsoft network client: Digitally sign communications (always)
```

## 2.3.8.2 Ensure 'Microsoft network client: Digitally sign communications (if server agrees)' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Microsoft network client: Digitally sign communications (if server agrees)
```

## 2.3.8.3 Ensure 'Microsoft network client: Send unencrypted password to third-party SMB servers' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Microsoft network client: Send unencrypted password to third-party SMB servers
```

## 2.3.9.1 Ensure 'Microsoft network server: Amount of idle time required before suspending session' is set to '15 or fewer minute(s)' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to 15 or
fewer minute(s):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Microsoft network server: Amount of idle time required before suspending session
```

## 2.3.9.2 Ensure 'Microsoft network server: Digitally sign communications (always)' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Microsoft network server: Digitally sign communications (always)
```

## 2.3.9.3 Ensure 'Microsoft network server: Digitally sign communications (if client agrees)' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Microsoft network server: Digitally sign communications (if client agrees)
```

## 2.3.9.4 Ensure 'Microsoft network server: Disconnect clients when logon hours expire' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Microsoft network server: Disconnect clients when logon hours expire
```

## 2.3.9.5 Ensure 'Microsoft network server: Server SPN target name validation level' is set to 'Accept if provided by client' or higher (MS only) (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Accept
if provided by client (configuring to Required from client also conforms to the
benchmark):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Microsoft network server: Server SPN target name validation level
```

## 2.3.10.1 Ensure 'Network access: Allow anonymous SID/Name translation' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Allow anonymous SID/Name translation
```

## 2.3.10.2 Ensure 'Network access: Do not allow anonymous enumeration of SAM accounts' is set to 'Enabled' (MS only) (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Do not allow anonymous enumeration of SAM accounts
```

## 2.3.10.3 Ensure 'Network access: Do not allow anonymous enumeration of SAM accounts and shares' is set to 'Enabled' (MS only) (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Do not allow anonymous enumeration of SAM accounts and shares
```

## 2.3.10.4 Ensure 'Network access: Let Everyone permissions apply to anonymous users' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Let Everyone permissions apply to anonymous users
```

## 2.3.10.5 Configure 'Network access: Named Pipes that can be accessed anonymously' (DC only) (Automated)

Level: L1

To establish the recommended configuration via GP, configure the following UI path:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Named Pipes that can be accessed anonymously
```

## 2.3.10.6 Configure 'Network access: Named Pipes that can be accessed anonymously' (MS only) (Automated)

Level: L1

To establish the recommended configuration via GP, configure the following UI path:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Named Pipes that can be accessed anonymously
```

## 2.3.10.7 Configure 'Network access: Remotely accessible registry paths' is configured (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to:

```text
System\CurrentControlSet\Control\ProductOptions System\CurrentControlSet\Control\Server Applications Software\Microsoft\Windows NT\CurrentVersion
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Remotely accessible registry paths
```

## 2.3.10.8 Configure 'Network access: Remotely accessible registry paths and sub-paths' is configured (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to:

```text
System\CurrentControlSet\Control\Print\Printers System\CurrentControlSet\Services\Eventlog
Software\Microsoft\OLAP Server
Software\Microsoft\Windows NT\CurrentVersion\Print Software\Microsoft\Windows NT\CurrentVersion\Windows System\CurrentControlSet\Control\ContentIndex System\CurrentControlSet\Control\Terminal Server System\CurrentControlSet\Control\Terminal Server\UserConfig System\CurrentControlSet\Control\Terminal Server\DefaultUserConfiguration Software\Microsoft\Windows NT\CurrentVersion\Perflib System\CurrentControlSet\Services\SysmonLog
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Remotely accessible registry paths and sub-paths
```

When a server holds the Active Directory Certificate Services Role with Certification
Authority Role Service, the above list should also include:
System\CurrentControlSet\Services\CertSvc.
When a server has the WINS Server Feature installed, the above list should also
include:

```text
System\CurrentControlSet\Services\WINS
```

## 2.3.10.9 Ensure 'Network access: Restrict anonymous access to Named Pipes and Shares' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Restrict anonymous access to Named Pipes and Shares
```

## 2.3.10.10 Ensure 'Network access: Restrict clients allowed to make remote calls to SAM' is set to 'Administrators: Remote Access: Allow' (MS only) (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators: Remote Access: Allow:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Restrict clients allowed to make remote calls to SAM
```

## 2.3.10.11 Ensure 'Network access: Shares that can be accessed anonymously' is set to 'None' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
\<blank\> (i.e. None):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Shares that can be accessed anonymously
```

## 2.3.10.12 Ensure 'Network access: Sharing and security model for local accounts' is set to 'Classic - local users authenticate as themselves' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Classic - local users authenticate as themselves:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Sharing and security model for local accounts
```

## 2.3.11.1 Ensure 'Network security: Allow Local System to use computer identity for NTLM' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network security: Allow Local System to use computer identity for NTLM
```

## 2.3.11.2 Ensure 'Network security: Allow LocalSystem NULL session fallback' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network security: Allow LocalSystem NULL session fallback
```

## 2.3.11.3 Ensure 'Network Security: Allow PKU2U authentication requests to this computer to use online identities' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network Security: Allow PKU2U authentication requests to this computer to use online identities
```

## 2.3.11.4 Ensure 'Network security: Configure encryption types allowed for Kerberos' is set to 'AES128_HMAC_SHA1, AES256_HMAC_SHA1, Future encryption types' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
AES128_HMAC_SHA1, AES256_HMAC_SHA1, Future encryption types:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network security: Configure encryption types allowed for Kerberos
```

## 2.3.11.5 Ensure 'Network security: Do not store LAN Manager hash value on next password change' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network security: Do not store LAN Manager hash value on next password change
```

## 2.3.11.6 Ensure 'Network security: LAN Manager authentication level' is set to 'Send NTLMv2 response only. Refuse LM & NTLM' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to: Send
NTLMv2 response only. Refuse LM & NTLM:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network security: LAN Manager authentication level
```

## 2.3.11.7 Ensure 'Network security: LDAP client signing requirements' is set to 'Negotiate signing' or higher (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Negotiate signing (configuring to Require signing also conforms to the benchmark):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network security: LDAP client signing requirements
```

## 2.3.11.8 Ensure 'Network security: Minimum session security for NTLM SSP based (including secure RPC) clients' is set to 'Require NTLMv2 session security, Require 128-bit encryption' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Require NTLMv2 session security, Require 128-bit encryption:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network security: Minimum session security for NTLM SSP based (including secure RPC) clients
```

## 2.3.11.9 Ensure 'Network security: Minimum session security for NTLM SSP based (including secure RPC) servers' is set to 'Require NTLMv2 session security, Require 128-bit encryption' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Require NTLMv2 session security, Require 128-bit encryption:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network security: Minimum session security for NTLM SSP based (including secure RPC) servers
```

## 2.3.13.1 Ensure 'Shutdown: Allow system to be shut down without having to log on' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Shutdown: Allow system to be shut down without having to log on
```

## 2.3.15.1 Ensure 'System objects: Require case insensitivity for non-Windows subsystems' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\System objects: Require case insensitivity for non-Windows subsystems
```

## 2.3.15.2 Ensure 'System objects: Strengthen default permissions of internal system objects (e.g. Symbolic Links)' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\System objects: Strengthen default permissions of internal system objects (e.g. Symbolic Links)
```

## 2.3.17.1 Ensure 'User Account Control: Admin Approval Mode for the Built-in Administrator account' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\User Account Control: Admin Approval Mode for the Built-in Administrator account
```

## 2.3.17.2 Ensure 'User Account Control: Behavior of the elevation prompt for administrators in Admin Approval Mode' is set to 'Prompt for consent on the secure desktop' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Prompt
for consent on the secure desktop:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\User Account Control: Behavior of the elevation prompt for administrators in Admin Approval Mode
```

## 2.3.17.3 Ensure 'User Account Control: Behavior of the elevation prompt for standard users' is set to 'Automatically deny elevation requests' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to

```text
Automatically deny elevation requests:
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\User Account Control: Behavior of the elevation prompt for standard users
```

## 2.3.17.4 Ensure 'User Account Control: Detect application installations and prompt for elevation' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\User Account Control: Detect application installations and prompt for elevation
```

## 2.3.17.5 Ensure 'User Account Control: Only elevate UIAccess applications that are installed in secure locations' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\User Account Control: Only elevate UIAccess applications that are installed in secure locations
```

## 2.3.17.6 Ensure 'User Account Control: Run all administrators in Admin Approval Mode' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\User Account Control: Run all administrators in Admin Approval Mode
```

## 2.3.17.7 Ensure 'User Account Control: Switch to the secure desktop when prompting for elevation' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\User Account Control: Switch to the secure desktop when prompting for elevation
```

## 2.3.17.8 Ensure 'User Account Control: Virtualize file and registry write failures to per-user locations' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\User Account Control: Virtualize file and registry write failures to per-user locations
```

## 5.1 Ensure 'Print Spooler (Spooler)' is set to 'Disabled' (DC only) (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to:
Disabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\System Services\Print Spooler
```

## 9.1.1 Ensure 'Windows Firewall: Domain: Firewall state' is set to 'On (recommended)' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to On
(recommended):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Domain Profile\Firewall state
```

## 9.1.2 Ensure 'Windows Firewall: Domain: Inbound connections' is set to 'Block (default)' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Block
(default):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Domain Profile\Inbound connections
```

## 9.1.3 Ensure 'Windows Firewall: Domain: Outbound connections' is set to 'Allow (default)' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Allow
(default):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Domain Profile\Outbound connections
```

## 9.1.4 Ensure 'Windows Firewall: Domain: Logging: Name' is set to '%SystemRoot%\System32\logfiles\firewall\domainfw.log' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
%SystemRoot%\System32\logfiles\firewall\domainfw.log:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Domain Profile\Logging Customize\Name
```

## 9.1.5 Ensure 'Windows Firewall: Domain: Logging: Size limit (KB)' is set to '16,384 KB or greater' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to 16,384
KB or greater:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Domain Profile\Logging Customize\Size limit (KB)
```

## 9.1.6 Ensure 'Windows Firewall: Domain: Logging: Log dropped packets' is set to 'Yes' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Yes:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Domain Profile\Logging Customize\Log dropped packets
```

## 9.1.7 Ensure 'Windows Firewall: Domain: Logging: Log successful connections' is set to 'Yes' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Yes:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Domain Profile\Logging Customize\Log successful connections
```

## 9.2.1 Ensure 'Windows Firewall: Private: Firewall state' is set to 'On (recommended)' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to On
(recommended):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Private Profile\Firewall state
```

## 9.2.2 Ensure 'Windows Firewall: Private: Inbound connections' is set to 'Block (default)' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Block
(default):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Private Profile\Inbound connections
```

## 9.2.3 Ensure 'Windows Firewall: Private: Outbound connections' is set to 'Allow (default)' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Allow
(default):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Private Profile\Outbound connections
```

## 9.2.4 Ensure 'Windows Firewall: Private: Logging: Name' is set to '%SystemRoot%\System32\logfiles\firewall\privatefw.log' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
%SystemRoot%\System32\logfiles\firewall\privatefw.log:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Private Profile\Logging Customize\Name
```

## 9.2.5 Ensure 'Windows Firewall: Private: Logging: Size limit (KB)' is set to '16,384 KB or greater' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to 16,384
KB or greater:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Private Profile\Logging Customize\Size limit (KB)
```

## 9.2.6 Ensure 'Windows Firewall: Private: Logging: Log dropped packets' is set to 'Yes' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Yes:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Private Profile\Logging Customize\Log dropped packets
```

## 9.2.7 Ensure 'Windows Firewall: Private: Logging: Log successful connections' is set to 'Yes' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Yes:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Private Profile\Logging Customize\Log successful connections
```

## 9.3.1 Ensure 'Windows Firewall: Public: Firewall state' is set to 'On (recommended)' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to On

```text
(recommended):
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Public Profile\Firewall state
```

## 9.3.2 Ensure 'Windows Firewall: Public: Inbound connections' is set to 'Block (default)' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Block
(default):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Public Profile\Inbound connections
```

## 9.3.3 Ensure 'Windows Firewall: Public: Outbound connections' is set to 'Allow (default)' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Allow
(default):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Public Profile\Outbound connections
```

## 9.3.4 Ensure 'Windows Firewall: Public: Logging: Name' is set to '%SystemRoot%\System32\logfiles\firewall\publicfw.log' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
%SystemRoot%\System32\logfiles\firewall\publicfw.log:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Public Profile\Logging Customize\Name
```

## 9.3.5 Ensure 'Windows Firewall: Public: Logging: Size limit (KB)' is set to '16,384 KB or greater' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to 16,384
KB or greater:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Public Profile\Logging Customize\Size limit (KB)
```

## 9.3.6 Ensure 'Windows Firewall: Public: Logging: Log dropped packets' is set to 'Yes' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Yes:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Public Profile\Logging Customize\Log dropped packets
```

## 9.3.7 Ensure 'Windows Firewall: Public: Logging: Log successful connections' is set to 'Yes' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Yes:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Public Profile\Logging Customize\Log successful connections
```

## 17.1.1 Ensure 'Audit Credential Validation' is set to 'Success and Failure' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Success and Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Account Logon\Audit Credential Validation
```

## 17.1.2 Ensure 'Audit Kerberos Authentication Service' is set to 'Success and Failure' (DC Only) (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Success and Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Account Logon\Audit Kerberos Authentication Service
```

## 17.2.1 Ensure 'Audit Computer Account Management' is set to include 'Success and Failure' (DC only) (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to include
Success and Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Account Management\Audit Computer Account Management
```

## 17.2.2 Ensure 'Audit Distribution Group Management' is set to include 'Success and Failure' (DC only) (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to include
Success and Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Account Management\Audit Distribution Group Management
```

## 17.2.3 Ensure 'Audit Other Account Management Events' is set to include 'Success' (DC only) (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to include
Success:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Account Management\Audit Other Account Management Events
```

## 17.2.4 Ensure 'Audit Security Group Management' is set to include 'Success' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to include
Success:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Account Management\Audit Security Group Management
```

## 17.2.5 Ensure 'Audit User Account Management' is set to 'Success and Failure' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Success and Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Account Management\Audit User Account Management
```

## 17.3.1 Ensure 'Audit PNP Activity' is set to include 'Success' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to include
Success:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Detailed Tracking\Audit PNP Activity
```

## 17.3.2 Ensure 'Audit Process Creation' is set to include 'Success' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to include
Success:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Detailed Tracking\Audit Process Creation
```

## 17.5.1 Ensure 'Audit Account Lockout' is set to include 'Success and Failure' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to include
Success and Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Logon/Logoff\Audit Account Lockout
```

## 17.5.2 Ensure 'Audit Group Membership' is set to include 'Success' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to include
Success:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Logon/Logoff\Audit Group Membership
```

## 17.5.3 Ensure 'Audit Logoff' is set to include 'Success' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to include
Success:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Logon/Logoff\Audit Logoff
```

## 17.5.4 Ensure 'Audit Logon' is set to 'Success and Failure' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Success and Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Logon/Logoff\Audit Logon
```

## 17.5.5 Ensure 'Audit Other Logon/Logoff Events' is set to 'Success and Failure' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Success and Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Logon/Logoff\Audit Other Logon/Logoff Events
```

## 17.5.6 Ensure 'Audit Special Logon' is set to include 'Success' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to include
Success:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Logon/Logoff\Audit Special Logon
```

## 17.6.1 Ensure 'Audit Other Object Access Events' is set to 'Success and Failure' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Success and Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Object Access\Audit Other Object Access Events
```

## 17.6.2 Ensure 'Audit Removable Storage' is set to 'Success and Failure' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Success and Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Object Access\Audit Removable Storage
```

## 17.7.1 Ensure 'Audit Audit Policy Change' is set to include 'Success' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to include
Success:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Policy Change\Audit Audit Policy Change
```

## 17.7.2 Ensure 'Audit Authentication Policy Change' is set to include 'Success' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to include
Success:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Policy Change\Audit Authentication Policy Change
```

## 17.7.3 Ensure 'Audit MPSSVC Rule-Level Policy Change' is set to 'Success and Failure' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Success and Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Policy Change\Audit MPSSVC Rule-Level Policy Change
```

## 17.8.1 Ensure 'Audit Sensitive Privilege Use' is set to 'Success and Failure' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Success and Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Privilege Use\Audit Sensitive Privilege Use
```

## 17.9.1 Ensure 'Audit Security State Change' is set to include 'Success' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to include
Success:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\System\Audit Security State Change
```

## 17.9.2 Ensure 'Audit Security System Extension' is set to include 'Success' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to include
Success:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\System\Audit Security System Extension
```

## 17.9.3 Ensure 'Audit System Integrity' is set to 'Success and Failure' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to

```text
Success and Failure:
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\System\Audit System Integrity
```

## 18.1.1.1 Ensure 'Prevent enabling lock screen camera' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Control Panel\Personalization\Prevent enabling lock screen camera
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template ControlPanelDisplay.admx/adml that is included with the Microsoft Windows
8.1 & Server 2012 R2 Administrative Templates (or newer).

## 18.1.1.2 Ensure 'Prevent enabling lock screen slide show' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Control Panel\Personalization\Prevent enabling lock screen slide show
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template ControlPanelDisplay.admx/adml that is included with the Microsoft Windows
8.1 & Server 2012 R2 Administrative Templates (or newer).

## 18.1.2.2 Ensure 'Allow users to enable online speech recognition services' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Control Panel\Regional and Language Options\Allow users to enable online speech recognition services
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template Globalization.admx/adml that is included with the Microsoft Windows 10 RTM
(Release 1507) Administrative Templates (or newer).
Note #2: In older Microsoft Windows Administrative Templates, this setting was initially
named Allow input personalization, but it was renamed to Allow users to enable online
speech recognition services starting with the Windows 10 R1809 & Server 2019
Administrative Templates.

## 18.3.1 Ensure 'Configure SMB v1 client driver' is set to 'Enabled: Disable driver (recommended)' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Disable driver (recommended):

```text
Computer Configuration\Policies\Administrative Templates\MS Security Guide\Configure SMB v1 client driver
```

Note: This Group Policy path does not exist by default. An additional Group Policy
template (SecGuide.admx/adml) is required - it is available from Microsoft at this link.

## 18.3.2 Ensure 'Configure SMB v1 server' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\MS Security Guide\Configure SMB v1 server
```

Note: This Group Policy path does not exist by default. An additional Group Policy
template (SecGuide.admx/adml) is required - it is available from Microsoft at this link.

## 18.3.3 Ensure 'Enable Structured Exception Handling Overwrite Protection (SEHOP)' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\MS Security Guide\Enable Structured Exception Handling Overwrite Protection (SEHOP)
```

Note: This Group Policy path does not exist by default. An additional Group Policy
template (SecGuide.admx/adml) is required - it is available from Microsoft at this link.
More information is available at MSKB 956607: How to enable Structured Exception
Handling Overwrite Protection (SEHOP) in Windows operating systems

## 18.3.5 Ensure 'NetBT NodeType configuration' is set to 'Enabled: P-node (recommended)' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: P-node (recommended):

```text
Computer Configuration\Policies\Administrative Templates\MS Security Guide\NetBT NodeType configuration
```

Note: This change does not take effect until the computer has been restarted.
Note #2: This Group Policy path does not exist by default. An additional Group Policy
template (SecGuide.admx/adml) is required - it is available from Microsoft at this link.
Please note that this setting is only available in the Security baseline (FINAL) for
Windows 10 v1903 and Windows Server v1903 (or newer) release of
SecGuide.admx/adml, so if you previously downloaded this template, you may need to
update it from a newer Microsoft baseline to get this new NetBT NodeType
configuration setting.

## 18.3.6 Ensure 'WDigest Authentication' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\MS Security Guide\WDigest Authentication (disabling may require KB2871997)
```

Note: This Group Policy path does not exist by default. An additional Group Policy
template (SecGuide.admx/adml) is required - it is available from Microsoft at this link.

## 18.4.1 Ensure 'MSS: (DisableIPSourceRouting IPv6) IP source routing protection level (protects against packet spoofing)' is set to 'Enabled: Highest protection, source routing is completely disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Highest protection, source routing is completely disabled:

```text
Computer Configuration\Policies\Administrative Templates\MSS (Legacy)\MSS: (DisableIPSourceRouting IPv6) IP source routing protection level (protects against packet spoofing)
```

Note: This Group Policy path does not exist by default. An additional Group Policy
template (MSS-legacy.admx/adml) is required - it is available from this TechNet blog
post: The MSS settings – Microsoft Security Guidance blog

## 18.4.2 Ensure 'MSS: (DisableIPSourceRouting) IP source routing protection level (protects against packet spoofing)' is set to 'Enabled: Highest protection, source routing is completely disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Highest protection, source routing is completely disabled:

```text
Computer Configuration\Policies\Administrative Templates\MSS (Legacy)\MSS: (DisableIPSourceRouting) IP source routing protection level (protects against packet spoofing)
```

Note: This Group Policy path does not exist by default. An additional Group Policy
template (MSS-legacy.admx/adml) is required - it is available from this TechNet blog
post: The MSS settings – Microsoft Security Guidance blog

## 18.4.3 Ensure 'MSS: (EnableICMPRedirect) Allow ICMP redirects to override OSPF generated routes' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\MSS (Legacy)\MSS: (EnableICMPRedirect) Allow ICMP redirects to override OSPF generated routes
```

Note: This Group Policy path does not exist by default. An additional Group Policy
template (MSS-legacy.admx/adml) is required - it is available from this TechNet blog
post: The MSS settings – Microsoft Security Guidance blog

## 18.4.4 Ensure 'MSS: (NoNameReleaseOnDemand) Allow the computer to ignore NetBIOS name release requests except from WINS servers' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\MSS (Legacy)\MSS: (NoNameReleaseOnDemand) Allow the computer to ignore NetBIOS name release requests except from WINS servers
```

Note: This Group Policy path does not exist by default. An additional Group Policy
template (MSS-legacy.admx/adml) is required - it is available from this TechNet blog
post: The MSS settings – Microsoft Security Guidance blog

## 18.5.4.1 Ensure 'Turn off multicast name resolution' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Network\DNS Client\Turn off multicast name resolution
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template DnsClient.admx/adml that is included with the Microsoft Windows 8.0 & Server
2012 (non-R2) Administrative Templates (or newer).

## 18.5.8.1 Ensure 'Enable insecure guest logons' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to

```text
Disabled:
Computer Configuration\Policies\Administrative Templates\Network\Lanman Workstation\Enable insecure guest logons
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template LanmanWorkstation.admx/adml that is included with the Microsoft Windows 10
Release 1511 Administrative Templates (or newer).

## 18.5.11.2 Ensure 'Prohibit installation and configuration of Network Bridge on your DNS domain network' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Network\Network Connections\Prohibit installation and configuration of Network Bridge on your DNS domain network
```

Note: This Group Policy path is provided by the Group Policy template
NetworkConnections.admx/adml that is included with all versions of the Microsoft
Windows Administrative Templates.

## 18.5.11.3 Ensure 'Prohibit use of Internet Connection Sharing on your DNS domain network' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Network\Network Connections\Prohibit use of Internet Connection Sharing on your DNS domain network
```

Note: This Group Policy path is provided by the Group Policy template
NetworkConnections.admx/adml that is included with all versions of the Microsoft
Windows Administrative Templates.

## 18.5.14.1 Ensure 'Hardened UNC Paths' is set to 'Enabled, with "Require Mutual Authentication" and "Require Integrity" set for all NETLOGON and SYSVOL shares' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled with the following paths configured, at a minimum:

```text
\\*\NETLOGON RequireMutualAuthentication=1, RequireIntegrity=1
\\*\SYSVOL RequireMutualAuthentication=1, RequireIntegrity=1
Computer Configuration\Policies\Administrative Templates\Network\Network Provider\Hardened UNC Paths
```

Note: This Group Policy path does not exist by default. An additional Group Policy
template (NetworkProvider.admx/adml) is required - it is included with the MS15-011 /
MSKB 3000483 security update or with the Microsoft Windows 10 RTM (Release 1507)
Administrative Templates (or newer).

## 18.5.21.1 Ensure 'Minimize the number of simultaneous connections to the Internet or a Windows Domain' is set to 'Enabled: 1 = Minimize simultaneous connections' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: 1 = Minimize simultaneous connections':

```text
Computer Configuration\Policies\Administrative Templates\Network\Windows Connection Manager\Minimize the number of simultaneous connections to the Internet or a Windows Domain
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template WCM.admx/adml that is included with the Microsoft Windows 8.0 & Server 2012
(non-R2) Administrative Templates. It was updated with a new Minimize Policy Options
sub-setting starting with the Windows 10 Release 1903 Administrative Templates.

## 18.6.1 Ensure 'Allow Print Spooler to accept client connections' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Printers:Allow Print Spooler to accept client connections
```

Note: This Group Policy path is provided by the Group Policy template
Printing2.admx/adml that is included with all versions of the Microsoft Windows
Administrative Templates.

## 18.8.3.1 Ensure 'Include command line in process creation events' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Audit Process Creation\Include command line in process creation events
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template AuditSettings.admx/adml that is included with the Microsoft Windows 8.1 &
Server 2012 R2 Administrative Templates (or newer).

## 18.8.4.1 Ensure 'Encryption Oracle Remediation' is set to 'Enabled: Force Updated Clients' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Force Updated Clients:

```text
Computer Configuration\Policies\Administrative Templates\System\Credentials Delegation\Encryption Oracle Remediation
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template CredSsp.admx/adml that is included with the Microsoft Windows 10 Release
1803 Administrative Templates (or newer).

## 18.8.4.2 Ensure 'Remote host allows delegation of non- exportable credentials' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Credentials Delegation\Remote host allows delegation of non-exportable credentials
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template CredSsp.admx/adml that is included with the Microsoft Windows 10 Release
1703 Administrative Templates (or newer).

## 18.8.5.1 Ensure 'Turn On Virtualization Based Security' is set to 'Enabled' (Automated)

Level: NG

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Device Guard\Turn On Virtualization Based Security
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template DeviceGuard.admx/adml that is included with the Microsoft Windows 10 RTM
(Release 1507) Administrative Templates (or newer).

## 18.8.5.2 Ensure 'Turn On Virtualization Based Security: Select Platform Security Level' is set to 'Secure Boot and DMA Protection' (Automated)

Level: NG

To establish the recommended configuration via GP, set the following UI path to Secure
Boot and DMA Protection:

```text
Computer Configuration\Policies\Administrative Templates\System\Device Guard\Turn On Virtualization Based Security: Select Platform Security Level
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template DeviceGuard.admx/adml that is included with the Microsoft Windows 10 RTM
(Release 1507) Administrative Templates (or newer).

## 18.8.5.3 Ensure 'Turn On Virtualization Based Security: Virtualization Based Protection of Code Integrity' is set to 'Enabled with UEFI lock' (Automated)

Level: NG

To establish the recommended configuration via GP, set the following UI path to
Enabled with UEFI lock:

```text
Computer Configuration\Policies\Administrative Templates\System\Device Guard\Turn On Virtualization Based Security: Virtualization Based Protection of Code Integrity
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template DeviceGuard.admx/adml that is included with the Microsoft Windows 10 RTM
(Release 1507) Administrative Templates (or newer).

## 18.8.5.4 Ensure 'Turn On Virtualization Based Security: Require UEFI Memory Attributes Table' is set to 'True (checked)' (Automated)

Level: NG

To establish the recommended configuration via GP, set the following UI path to TRUE:

```text
Computer Configuration\Policies\Administrative Templates\System\Device Guard\Turn On Virtualization Based Security: Require UEFI Memory Attributes Table
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template DeviceGuard.admx/adml that is included with the Microsoft Windows 10
Release 1703 Administrative Templates (or newer).

## 18.8.5.5 Ensure 'Turn On Virtualization Based Security: Credential Guard Configuration' is set to 'Enabled with UEFI lock' (MS Only) (Automated)

Level: NG

To establish the recommended configuration via GP, set the following UI path to
Enabled with UEFI lock (on Member Servers only):

```text
Computer Configuration\Policies\Administrative Templates\System\Device Guard\Turn On Virtualization Based Security: Credential Guard Configuration
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template DeviceGuard.admx/adml that is included with the Microsoft Windows 10
Release 1511 Administrative Templates (or newer).

## 18.8.5.6 Ensure 'Turn On Virtualization Based Security: Credential Guard Configuration' is set to 'Disabled' (DC Only) (Automated)

Level: NG

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Device Guard\Turn On Virtualization Based Security: Credential Guard Configuration
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template DeviceGuard.admx/adml that is included with the Microsoft Windows 10
Release 1511 Administrative Templates (or newer).

## 18.8.5.7 Ensure 'Turn On Virtualization Based Security: Secure Launch Configuration' is set to 'Enabled' (Automated)

Level: NG

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Device Guard\Turn On Virtualization Based Security: Secure Launch Configuration
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template DeviceGuard.admx/adml that is included with the Microsoft Windows 10
Release 1809 & Server 2019 Administrative Templates (or newer).

## 18.8.14.1 Ensure 'Boot-Start Driver Initialization Policy' is set to 'Enabled: Good, unknown and bad but critical' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to

```text
Enabled: Good, unknown and bad but critical:
Computer Configuration\Policies\Administrative Templates\System\Early Launch Antimalware\Boot-Start Driver Initialization Policy
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template EarlyLaunchAM.admx/adml that is included with the Microsoft Windows 8.0 &
Server 2012 (non-R2) Administrative Templates (or newer).

## 18.8.21.2 Ensure 'Configure registry policy processing: Do not apply during periodic background processing' is set to 'Enabled: FALSE' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled, then set the Do not apply during periodic background processing option to
FALSE (unchecked):

```text
Computer Configuration\Policies\Administrative Templates\System\Group Policy\Configure registry policy processing
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template GroupPolicy.admx/adml that is included with the Microsoft Windows 8.0 &
Server 2012 (non-R2) Administrative Templates (or newer).

## 18.8.21.3 Ensure 'Configure registry policy processing: Process even if the Group Policy objects have not changed' is set to 'Enabled: TRUE' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled, then set the Process even if the Group Policy objects have not changed
option to TRUE (checked):

```text
Computer Configuration\Policies\Administrative Templates\System\Group Policy\Configure registry policy processing
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template GroupPolicy.admx/adml that is included with the Microsoft Windows 8.0 &
Server 2012 (non-R2) Administrative Templates (or newer).

## 18.8.21.4 Ensure 'Continue experiences on this device' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Group Policy\Continue experiences on this device
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template GroupPolicy.admx/adml that is included with the Microsoft Windows 10
Release 1607 & Server 2016 Administrative Templates (or newer).

## 18.8.21.5 Ensure 'Turn off background refresh of Group Policy' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to

```text
Disabled:
Computer Configuration\Policies\Administrative Templates\System\Group Policy\Turn off background refresh of Group Policy
```

Note: This Group Policy path is provided by the Group Policy template
GroupPolicy.admx/adml that is included with all versions of the Microsoft Windows
Administrative Templates.

## 18.8.22.1.1 Ensure 'Turn off downloading of print drivers over HTTP' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off downloading of print drivers over HTTP
```

Note: This Group Policy path is provided by the Group Policy template ICM.admx/adml
that is included with all versions of the Microsoft Windows Administrative Templates.

## 18.8.28.1 Ensure 'Block user from showing account details on sign-in' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Logon\Block user from showing account details on sign-in
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template Logon.admx/adml that is included with the Microsoft Windows 10 Release 1607
& Server 2016 Administrative Templates (or newer).

## 18.8.28.2 Ensure 'Do not display network selection UI' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Logon\Do not display network selection UI
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template Logon.admx/adml that is included with the Microsoft Windows 8.1 & Server
2012 R2 Administrative Templates (or newer).

## 18.8.36.1 Ensure 'Configure Offer Remote Assistance' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Remote Assistance\Configure Offer Remote Assistance
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template RemoteAssistance.admx/adml that is included with the Microsoft Windows 8.0
& Server 2012 (non-R2) Administrative Templates (or newer).

## 18.8.36.2 Ensure 'Configure Solicited Remote Assistance' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Remote Assistance\Configure Solicited Remote Assistance
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template RemoteAssistance.admx/adml that is included with the Microsoft Windows 8.0
& Server 2012 (non-R2) Administrative Templates (or newer).

## 18.8.37.1 Ensure 'Enable RPC Endpoint Mapper Client Authentication' is set to 'Enabled' (MS only) (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Remote Procedure Call\Enable RPC Endpoint Mapper Client Authentication
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template RPC.admx/adml that is included with the Microsoft Windows 8.0 & Server 2012
(non-R2) Administrative Templates (or newer).

## 18.8.40.1 Ensure 'Configure validation of ROCA-vulnerable WHfB keys during authentication' is set to 'Enabled: Audit' or higher (DC only) (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Audit (configuring to Enabled: Block also conforms to the benchmark):

```text
Computer Configuration\Policies\Administrative Templates\System\Security Account Manager\Configure validation of ROCA-vulnerable WHfB keys during authentication
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template Sam.admx/adml that is included with the Microsoft Windows 11 Release 21H2
Administrative Templates (or newer).

## 18.9.6.1 Ensure 'Allow Microsoft accounts to be optional' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\App runtime\Allow Microsoft accounts to be optional
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template AppXRuntime.admx/adml that is included with the Microsoft Windows 8.1 &
Server 2012 R2 Administrative Templates (or newer).

## 18.9.14.1 Ensure 'Turn off cloud consumer account state content' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Cloud Content\Turn off cloud consumer account state content
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template CloudContent.admx/adml that is included with the Microsoft Windows 11
Release 21H2 Administrative Templates (or newer).

## 18.9.14.2 Ensure 'Turn off Microsoft consumer experiences' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Cloud Content\Turn off Microsoft consumer experiences
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template CloudContent.admx/adml that is included with the Microsoft Windows 10
Release 1511 Administrative Templates (or newer).

## 18.9.16.1 Ensure 'Do not display the password reveal button' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Credential User Interface\Do not display the password reveal button
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template CredUI.admx/adml that is included with the Microsoft Windows 8.0 & Server
2012 (non-R2) Administrative Templates (or newer).

## 18.9.16.2 Ensure 'Enumerate administrator accounts on elevation' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Credential User Interface\Enumerate administrator accounts on elevation
```

Note: This Group Policy path is provided by the Group Policy template
CredUI.admx/adml that is included with all versions of the Microsoft Windows
Administrative Templates.

## 18.9.17.1 Ensure 'Allow Diagnostic Data' is set to 'Enabled: Send required diagnostic data' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Send required diagnostic data:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Data Collection and Preview Builds\Allow Diagnostic Data
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template DataCollection.admx/adml that is included with the Microsoft Windows 10
RTM (Release 1507) Administrative Templates (or newer).
Note #2: In older Microsoft Windows Administrative Templates, this setting was initially
named Allow Telemetry, but it was renamed to Allow Diagnostic Data starting with the
Windows 11 Release 21H2 Administrative Templates.

## 18.9.27.1.1 Ensure 'Application: Control Event Log behavior when the log file reaches its maximum size' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Event Log Service\Application\Control Event Log behavior when the log file reaches its maximum size
```

Note: This Group Policy path is provided by the Group Policy template
EventLog.admx/adml that is included with all versions of the Microsoft Windows
Administrative Templates.
Note #2: In older Microsoft Windows Administrative Templates, this setting was initially
named Retain old events, but it was renamed starting with the Windows 8.0 & Server
2012 (non-R2) Administrative Templates.

## 18.9.27.1.2 Ensure 'Application: Specify the maximum log file size (KB)' is set to 'Enabled: 32,768 or greater' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: 32,768 or greater:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Event Log Service\Application\Specify the maximum log file size (KB)
```

Note: This Group Policy path is provided by the Group Policy template
EventLog.admx/adml that is included with all versions of the Microsoft Windows
Administrative Templates.
Note #2: In older Microsoft Windows Administrative Templates, this setting was initially
named Maximum Log Size (KB), but it was renamed starting with the Windows 8.0 &
Server 2012 (non-R2) Administrative Templates.

## 18.9.27.2.1 Ensure 'Security: Control Event Log behavior when the log file reaches its maximum size' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Event Log Service\Security\Control Event Log behavior when the log file reaches its maximum size
```

Note: This Group Policy path is provided by the Group Policy template
EventLog.admx/adml that is included with all versions of the Microsoft Windows
Administrative Templates.
Note #2: In older Microsoft Windows Administrative Templates, this setting was initially
named Retain old events, but it was renamed starting with the Windows 8.0 & Server
2012 (non-R2) Administrative Templates.

## 18.9.27.2.2 Ensure 'Security: Specify the maximum log file size (KB)' is set to 'Enabled: 196,608 or greater' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: 196,608 or greater:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Event Log Service\Security\Specify the maximum log file size (KB)
```

Note: This Group Policy path is provided by the Group Policy template
EventLog.admx/adml that is included with all versions of the Microsoft Windows
Administrative Templates.
Note #2: In older Microsoft Windows Administrative Templates, this setting was initially
named Maximum Log Size (KB), but it was renamed starting with the Windows 8.0 &
Server 2012 (non-R2) Administrative Templates.

## 18.9.27.3.1 Ensure 'Setup: Control Event Log behavior when the log file reaches its maximum size' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Event Log Service\Setup\Control Event Log behavior when the log file reaches its maximum size
```

Note: This Group Policy path is provided by the Group Policy template
EventLog.admx/adml that is included with all versions of the Microsoft Windows
Administrative Templates.
Note #2: In older Microsoft Windows Administrative Templates, this setting was initially
named Retain old events, but it was renamed starting with the Windows 8.0 & Server
2012 (non-R2) Administrative Templates.

## 18.9.27.3.2 Ensure 'Setup: Specify the maximum log file size (KB)' is set to 'Enabled: 32,768 or greater' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: 32,768 or greater:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Event Log Service\Setup\Specify the maximum log file size (KB)
```

Note: This Group Policy path is provided by the Group Policy template
EventLog.admx/adml that is included with all versions of the Microsoft Windows
Administrative Templates.
Note #2: In older Microsoft Windows Administrative Templates, this setting was initially
named Maximum Log Size (KB), but it was renamed starting with the Windows 8.0 &
Server 2012 (non-R2) Administrative Templates.

## 18.9.27.4.1 Ensure 'System: Control Event Log behavior when the log file reaches its maximum size' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Event Log Service\System\Control Event Log behavior when the log file reaches its maximum size
```

Note: This Group Policy path is provided by the Group Policy template
EventLog.admx/adml that is included with all versions of the Microsoft Windows
Administrative Templates.
Note #2: In older Microsoft Windows Administrative Templates, this setting was initially
named Retain old events, but it was renamed starting with the Windows 8.0 & Server
2012 (non-R2) Administrative Templates.

## 18.9.27.4.2 Ensure 'System: Specify the maximum log file size (KB)' is set to 'Enabled: 32,768 or greater' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: 32,768 or greater:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Event Log Service\System\Specify the maximum log file size (KB)
```

Note: This Group Policy path is provided by the Group Policy template
EventLog.admx/adml that is included with all versions of the Microsoft Windows
Administrative Templates.
Note #2: In older Microsoft Windows Administrative Templates, this setting was initially
named Maximum Log Size (KB), but it was renamed starting with the Windows 8.0 &
Server 2012 (non-R2) Administrative Templates.

## 18.9.31.2 Ensure 'Turn off Data Execution Prevention for Explorer' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\File Explorer\Turn off Data Execution Prevention for Explorer
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template Explorer.admx/adml that is included with the Microsoft Windows 7 & Server
2008 R2 Administrative Templates (or newer).

## 18.9.31.3 Ensure 'Turn off heap termination on corruption' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\File Explorer\Turn off heap termination on corruption
```

Note: This Group Policy path is provided by the Group Policy template
Explorer.admx/adml that is included with all versions of the Microsoft Windows
Administrative Templates.

## 18.9.31.4 Ensure 'Turn off shell protocol protected mode' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\File Explorer\Turn off shell protocol protected mode
```

Note: This Group Policy path is provided by the Group Policy template
WindowsExplorer.admx/adml that is included with all versions of the Microsoft Windows
Administrative Templates.

## 18.9.46.1 Ensure 'Block all consumer Microsoft account user authentication' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to

```text
Enabled:
Computer Configuration\Policies\Administrative Templates\Windows Components\Microsoft accounts\Block all consumer Microsoft account user authentication
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSAPolicy.admx/adml that is included with the Microsoft Windows 10 Release
1703 Administrative Templates (or newer).

## 18.9.47.4.1 Ensure 'Configure local setting override for reporting to Microsoft MAPS' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Microsoft Defender Antivirus\MAPS\Configure local setting override for reporting to Microsoft MAPS
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template WindowsDefender.admx/adml that is included with the Microsoft Windows 8.1 &
Server 2012 R2 Administrative Templates (or newer).

## 18.9.47.5.1.1 Ensure 'Configure Attack Surface Reduction rules' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Microsoft Defender Antivirus\Microsoft Defender Exploit Guard\Attack Surface Reduction\Configure Attack Surface Reduction rules
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template WindowsDefender.admx/adml that is included with the Microsoft Windows 10
Release 1709 Administrative Templates (or newer).

## 18.9.47.5.1.2 Ensure 'Configure Attack Surface Reduction rules: Set the state for each ASR rule' is configured (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path so that:
9e6c4e1f-7d60-472f-ba1a-a39ef669e4b2 and e6db77e5-3df2-4cf1-b95a-636979351e5b
are each set to a value of 1:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Microsoft Defender Antivirus\Microsoft Defender Exploit Guard\Attack Surface Reduction\Configure Attack Surface Reduction rules: Set the state for each ASR rule
```

Optional Values:

```text
26190899-1602-49e8-8b27-eb1d0a1ce869, 3b576869-a4ec-4529-8536-b80a7769e899, 5beb7efe-fd9a-4556-801d-275e5ffc04cc, 75668c1f-73b5-4cf0-bb93-3ecf5cb7cc84, 7674ba52-37eb-4a4f-a9a1-f0f9a1619a2c, 92e97fa1-2edf-4476-bdd6-9dd0b4dddc7b, b2b3f03d-6a65-4f7b-a9c7-1c7ef74a9ba4, be9ba2d9-53ea-4cdc-84e5-9b1eeee46550,
```

d3e037e1-3eb8-44c8-a917-57927947596d, and d4f940ab-401b-4efc-aadc-

```text
ad5f3c50688a
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template WindowsDefender.admx/adml that is included with the Microsoft Windows 10
Release 1709 Administrative Templates (or newer).

## 18.9.47.5.3.1 Ensure 'Prevent users and apps from accessing dangerous websites' is set to 'Enabled: Block' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Block:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Microsoft Defender Antivirus\Microsoft Defender Exploit Guard\Network Protection\Prevent users and apps from accessing dangerous websites
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template WindowsDefender.admx/adml that is included with the Microsoft Windows 10
Release 1709 Administrative Templates (or newer).

## 18.9.47.9.1 Ensure 'Scan all downloaded files and attachments' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Microsoft Defender Antivirus\Real-Time Protection\Scan all downloaded files and attachments
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template WindowsDefender.admx/adml that is included with the Microsoft Windows 8.1 &
Server 2012 R2 Administrative Templates (or newer).

## 18.9.47.9.2 Ensure 'Turn off real-time protection' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Microsoft Defender Antivirus\Real-Time Protection\Turn off real-time protection
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template WindowsDefender.admx/adml that is included with the Microsoft Windows 8.1 &
Server 2012 R2 Administrative Templates (or newer).

## 18.9.47.9.3 Ensure 'Turn on behavior monitoring' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Microsoft Defender Antivirus\Real-Time Protection\Turn on behavior monitoring
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template WindowsDefender.admx/adml that is included with the Microsoft Windows 8.1 &
Server 2012 R2 Administrative Templates (or newer).

## 18.9.47.9.4 Ensure 'Turn on script scanning' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Microsoft Defender Antivirus\Real-Time Protection\Turn on script scanning
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template WindowsDefender.admx/adml that is included with the Microsoft Windows 11
Release 21H2 Administrative Templates (or newer).

## 18.9.47.12.1 Ensure 'Turn on e-mail scanning' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Microsoft Defender Antivirus\Scan\Turn on e-mail scanning
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template WindowsDefender.admx/adml that is included with the Microsoft Windows 8.1 &
Server 2012 R2 Administrative Templates (or newer).

## 18.9.47.15 Ensure 'Configure detection for potentially unwanted applications' is set to 'Enabled: Block' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Block:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Microsoft Defender Antivirus\Configure detection for potentially unwanted applications
```

Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with the Microsoft Windows 10 Release
1809 & Server 2019 Administrative Templates (or newer).

## 18.9.47.16 Ensure 'Turn off Microsoft Defender AntiVirus' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Microsoft Defender Antivirus\Turn off Microsoft Defender AntiVirus
```

Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with all versions of the Microsoft Windows
Administrative Templates.
Note #2: In older Microsoft Windows Administrative Templates, this setting was initially
named Turn off Windows Defender, but it was renamed starting with the Windows 10
Release 1703 Administrative Templates. It was again renamed to Windows Defender
Antivirus starting with the Windows 10 Release 2004 Administrative Templates.

## 18.9.65.2.2 Ensure 'Do not allow passwords to be saved' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop Connection Client\Do not allow passwords to be saved
```

Note: This Group Policy path is provided by the Group Policy template
TerminalServer.admx/adml that is included with all versions of the Microsoft Windows
Administrative Templates.

## 18.9.65.3.3.1 Ensure 'Do not allow drive redirection' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop Session Host\Device and Resource Redirection\Do not allow drive redirection
```

Note: This Group Policy path is provided by the Group Policy template
TerminalServer.admx/adml that is included with all versions of the Microsoft Windows
Administrative Templates.

## 18.9.65.3.9.1 Ensure 'Always prompt for password upon connection' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop Session Host\Security\Always prompt for password upon connection
```

Note: This Group Policy path is provided by the Group Policy template
TerminalServer.admx/adml that is included with all versions of the Microsoft Windows
Administrative Templates.
Note #2: In the Microsoft Windows Vista Administrative Templates, this setting was
named Always prompt client for password upon connection, but it was renamed starting
with the Windows Server 2008 (non-R2) Administrative Templates.

## 18.9.65.3.9.2 Ensure 'Require secure RPC communication' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop Session Host\Security\Require secure RPC communication
```

Note: This Group Policy path is provided by the Group Policy template
TerminalServer.admx/adml that is included with all versions of the Microsoft Windows
Administrative Templates.

## 18.9.65.3.9.3 Ensure 'Set client connection encryption level' is set to 'Enabled: High Level' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: High Level:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop Session Host\Security\Set client connection encryption level
```

Note: This Group Policy path is provided by the Group Policy template
TerminalServer.admx/adml that is included with all versions of the Microsoft Windows
Administrative Templates.

## 18.9.65.3.11.1 Ensure 'Do not delete temp folders upon exit' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop Session Host\Temporary Folders\Do not delete temp folders upon exit
```

Note: This Group Policy path is provided by the Group Policy template
TerminalServer.admx/adml that is included with all versions of the Microsoft Windows
Administrative Templates.
Note #2: In older Microsoft Windows Administrative Templates, this setting was named
Do not delete temp folder upon exit, but it was renamed starting with the Windows 8.0 &
Server 2012 (non-R2) Administrative Templates.

## 18.9.65.3.11.2 Ensure 'Do not use temporary folders per session' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop Session Host\Temporary Folders\Do not use temporary folders per session
```

Note: This Group Policy path is provided by the Group Policy template
TerminalServer.admx/adml that is included with all versions of the Microsoft Windows
Administrative Templates.

## 18.9.66.1 Ensure 'Prevent downloading of enclosures' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\RSS Feeds\Prevent downloading of enclosures
```

Note: This Group Policy path is provided by the Group Policy template
InetRes.admx/adml that is included with all versions of the Microsoft Windows
Administrative Templates.
Note #2: In older Microsoft Windows Administrative Templates, this setting was named
Turn off downloading of enclosures, but it was renamed starting with the Windows 8.0 &
Server 2012 (non-R2) Administrative Templates.

## 18.9.67.2 Ensure 'Allow indexing of encrypted files' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Search\Allow indexing of encrypted files
```

Note: This Group Policy path is provided by the Group Policy template
Search.admx/adml that is included with all versions of the Microsoft Windows
Administrative Templates.

## 18.9.85.1.1 Ensure 'Configure Windows Defender SmartScreen' is set to 'Enabled: Warn and prevent bypass' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Warn and prevent bypass:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Defender SmartScreen\Explorer\Configure Windows Defender SmartScreen
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template WindowsExplorer.admx/adml that is included with the Microsoft Windows 8.0 &
Server 2012 (non-R2) Administrative Templates (or newer).
Note #2: In older Microsoft Windows Administrative Templates, this setting was initially
named Configure Windows SmartScreen, but it was renamed starting with the Windows
10 Release 1703 Administrative Templates.

## 18.9.90.1 Ensure 'Allow user control over installs' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Installer\Allow user control over installs
```

Note: This Group Policy path is provided by the Group Policy template MSI.admx/adml
that is included with all versions of the Microsoft Windows Administrative Templates.
Note #2: In older Microsoft Windows Administrative Templates, this setting was named
Enable user control over installs, but it was renamed starting with the Windows 8.0 &
Server 2012 (non-R2) Administrative Templates.

## 18.9.90.2 Ensure 'Always install with elevated privileges' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Installer\Always install with elevated privileges
```

Note: This Group Policy path is provided by the Group Policy template MSI.admx/adml
that is included with all versions of the Microsoft Windows Administrative Templates.

## 18.9.91.1 Ensure 'Sign-in and lock last interactive user automatically after a restart' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Logon Options\Sign-in and lock last interactive user automatically after a restart
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template WinLogon.admx/adml that is included with the Microsoft Windows 8.1 & Server
2012 R2 Administrative Templates (or newer).
Note #2: In older Microsoft Windows Administrative Templates, this setting was initially
named Sign-in last interactive user automatically after a system-initiated restart, but it
was renamed starting with the Windows 10 Release 1903 Administrative Templates.

## 18.9.100.1 Ensure 'Turn on PowerShell Script Block Logging' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows PowerShell\Turn on PowerShell Script Block Logging
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template PowerShellExecutionPolicy.admx/adml that is included with the Microsoft
Windows 10 RTM (Release 1507) Administrative Templates (or newer).

## 18.9.100.2 Ensure 'Turn on PowerShell Transcription' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows PowerShell\Turn on PowerShell Transcription
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template PowerShellExecutionPolicy.admx/adml that is included with the Microsoft
Windows 10 RTM (Release 1507) Administrative Templates (or newer).

## 18.9.102.1.1 Ensure 'Allow Basic authentication' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Remote Management (WinRM)\WinRM Client\Allow Basic authentication
```

Note: This Group Policy path is provided by the Group Policy template
WindowsRemoteManagement.admx/adml that is included with all versions of the Microsoft
Windows Administrative Templates.

## 18.9.102.1.2 Ensure 'Allow unencrypted traffic' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Remote Management (WinRM)\WinRM Client\Allow unencrypted traffic
```

Note: This Group Policy path is provided by the Group Policy template
WindowsRemoteManagement.admx/adml that is included with all versions of the Microsoft
Windows Administrative Templates.

## 18.9.102.1.3 Ensure 'Disallow Digest authentication' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Remote Management (WinRM)\WinRM Client\Disallow Digest authentication
```

Note: This Group Policy path is provided by the Group Policy template
WindowsRemoteManagement.admx/adml that is included with all versions of the Microsoft
Windows Administrative Templates.

## 18.9.102.2.1 Ensure 'Allow Basic authentication' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Remote Management (WinRM)\WinRM Service\Allow Basic authentication
```

Note: This Group Policy path is provided by the Group Policy template
WindowsRemoteManagement.admx/adml that is included with all versions of the Microsoft
Windows Administrative Templates.

## 18.9.102.2.2 Ensure 'Allow unencrypted traffic' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Remote Management (WinRM)\WinRM Service\Allow unencrypted traffic
```

Note: This Group Policy path is provided by the Group Policy template
WindowsRemoteManagement.admx/adml that is included with all versions of the Microsoft
Windows Administrative Templates.

## 18.9.102.2.3 Ensure 'Disallow WinRM from storing RunAs credentials' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Remote Management (WinRM)\WinRM Service\Disallow WinRM from storing RunAs credentials
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template WindowsRemoteManagement.admx/adml that is included with the Microsoft
Windows 8.0 & Server 2012 (non-R2) Administrative Templates (or newer).

## 18.9.105.2.1 Ensure 'Prevent users from modifying settings' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Security\App and browser protection\Prevent users from modifying settings
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template WindowsDefenderSecurityCenter.admx/adml that is included with the Microsoft
Windows 10 Release 1709 Administrative Templates (or newer).
