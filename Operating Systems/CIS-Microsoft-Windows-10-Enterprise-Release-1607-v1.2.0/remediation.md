# Remediation steps - CIS Microsoft Windows 10 Enterprise Release 1607 Benchmark v1.2.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1.1 Ensure 'Enforce password history' is set to '24 or more password(s)' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to 24 or
more password(s):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Account Policies\Password Policy\Enforce password history
```

## 1.1.2 Ensure 'Maximum password age' is set to '60 or fewer days, but not 0' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to 60 or
fewer days, but not 0:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Account Policies\Password Policy\Maximum password age
```

## 1.1.3 Ensure 'Minimum password age' is set to '1 or more day(s)' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to 1 or more
day(s):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Account Policies\Password Policy\Minimum password age
```

## 1.1.4 Ensure 'Minimum password length' is set to '14 or more character(s)' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to 14 or
more character(s):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Account Policies\Password Policy\Minimum password length
```

## 1.1.5 Ensure 'Password must meet complexity requirements' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Account Policies\Password Policy\Password must meet complexity requirements
```

## 1.1.6 Ensure 'Store passwords using reversible encryption' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Account Policies\Password Policy\Store passwords using reversible encryption
```

## 1.2.1 Ensure 'Account lockout duration' is set to '15 or more minute(s)' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to 15 or
more minute(s):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Account Policies\Account Lockout Policy\Account lockout duration
```

## 1.2.2 Ensure 'Account lockout threshold' is set to '10 or fewer invalid logon attempt(s), but not 0' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to 10 or
fewer invalid login attempt(s), but not 0:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Account Policies\Account Lockout Policy\Account lockout threshold
```

## 1.2.3 Ensure 'Reset account lockout counter after' is set to '15 or more minute(s)' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to 15 or
more minute(s):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Account Policies\Account Lockout Policy\Reset account lockout counter after
```

## 2.2.1 Ensure 'Access Credential Manager as a trusted caller' is set to 'No One' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to No One:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Access Credential Manager as a trusted caller
```

## 2.2.2 Ensure 'Access this computer from the network' is set to 'Administrators, Remote Desktop Users' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators, Remote Desktop Users:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Access this computer from the network
```

## 2.2.3 Ensure 'Act as part of the operating system' is set to 'No One' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to No One:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Act as part of the operating system
```

## 2.2.4 Ensure 'Adjust memory quotas for a process' is set to 'Administrators, LOCAL SERVICE, NETWORK SERVICE' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators, LOCAL SERVICE, NETWORK SERVICE:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Adjust memory quotas for a process
```

## 2.2.5 Ensure 'Allow log on locally' is set to 'Administrators, Users' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators, Users:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Allow log on locally
```

## 2.2.6 Ensure 'Allow log on through Remote Desktop Services' is set to 'Administrators, Remote Desktop Users' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators, Remote Desktop Users:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Allow log on through Remote Desktop Services
```

## 2.2.7 Ensure 'Back up files and directories' is set to 'Administrators' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators.

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Back up files and directories
```

## 2.2.8 Ensure 'Change the system time' is set to 'Administrators, 'LOCAL SERVICE' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators, LOCAL SERVICE:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Change the system time
```

## 2.2.9 Ensure 'Change the time zone' is set to 'Administrators, LOCAL SERVICE, Users' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators, LOCAL SERVICE, Users:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Change the time zone
```

## 2.2.10 Ensure 'Create a pagefile' is set to 'Administrators' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Create a pagefile
```

## 2.2.11 Ensure 'Create a token object' is set to 'No One' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to No One:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Create a token object
```

## 2.2.12 Ensure 'Create global objects' is set to 'Administrators, LOCAL SERVICE, NETWORK SERVICE, SERVICE' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators, LOCAL SERVICE, NETWORK SERVICE, SERVICE:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Create global objects
```

## 2.2.13 Ensure 'Create permanent shared objects' is set to 'No One' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to No One:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Create permanent shared objects
```

## 2.2.14 Configure 'Create symbolic links' (Scored)

Level: L1

To implement the recommended configuration state, configure the following UI path:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Create symbolic links
```

## 2.2.15 Ensure 'Debug programs' is set to 'Administrators' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Debug programs
```

## 2.2.16 Ensure 'Deny access to this computer from the network' to include 'Guests, Local account' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to include
Guests, Local account:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Deny access to this computer from the network
```

## 2.2.17 Ensure 'Deny log on as a batch job' to include 'Guests' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to include
Guests:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Deny log on as a batch job
```

## 2.2.18 Ensure 'Deny log on as a service' to include 'Guests' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to include
Guests:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Deny log on as a service
```

## 2.2.19 Ensure 'Deny log on locally' to include 'Guests' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to include
Guests:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Deny log on locally
```

## 2.2.20 Ensure 'Deny log on through Remote Desktop Services' to include 'Guests, Local account' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to include
Guests, Local account:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Deny log on through Remote Desktop Services
```

## 2.2.21 Ensure 'Enable computer and user accounts to be trusted for delegation' is set to 'No One' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to No One:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Enable computer and user accounts to be trusted for delegation
```

## 2.2.22 Ensure 'Force shutdown from a remote system' is set to 'Administrators' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Force shutdown from a remote system
```

## 2.2.23 Ensure 'Generate security audits' is set to 'LOCAL SERVICE, NETWORK SERVICE' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to LOCAL
SERVICE, NETWORK SERVICE:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Generate security audits
```

## 2.2.24 Ensure 'Impersonate a client after authentication' is set to 'Administrators, LOCAL SERVICE, NETWORK SERVICE, SERVICE' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators, LOCAL SERVICE, NETWORK SERVICE, SERVICE:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Impersonate a client after authentication
```

## 2.2.25 Ensure 'Increase scheduling priority' is set to 'Administrators' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Increase scheduling priority
```

## 2.2.26 Ensure 'Load and unload device drivers' is set to 'Administrators' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Load and unload device drivers
```

## 2.2.27 Ensure 'Lock pages in memory' is set to 'No One' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to No One:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Lock pages in memory
```

## 2.2.28 Ensure 'Log on as a batch job' is set to 'Administrators' (Scored)

Level: L2

To implement the recommended configuration state, set the following Group Policy setting
to Administrators:

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Log on as a batch job
```

## 2.2.29 Ensure 'Log on as a service' is set to 'No One' (Scored)

Level: L2

To implement the recommended configuration state, set the following Group Policy setting
to No One:

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Log on as a service
```

## 2.2.30 Ensure 'Manage auditing and security log' is set to 'Administrators' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Manage auditing and security log
```

## 2.2.31 Ensure 'Modify an object label' is set to 'No One' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to No One:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Modify an object label
```

## 2.2.32 Ensure 'Modify firmware environment values' is set to 'Administrators' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Modify firmware environment values
```

## 2.2.33 Ensure 'Perform volume maintenance tasks' is set to 'Administrators' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Perform volume maintenance tasks
```

## 2.2.34 Ensure 'Profile single process' is set to 'Administrators' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Profile single process
```

## 2.2.35 Ensure 'Profile system performance' is set to 'Administrators, NT SERVICE\WdiServiceHost' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators, NT SERVICE\WdiServiceHost:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Profile system performance
```

## 2.2.36 Ensure 'Replace a process level token' is set to 'LOCAL SERVICE, NETWORK SERVICE' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to LOCAL
SERVICE, NETWORK SERVICE:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Replace a process level token
```

## 2.2.37 Ensure 'Restore files and directories' is set to 'Administrators' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Restore files and directories
```

## 2.2.38 Ensure 'Shut down the system' is set to 'Administrators, Users' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators, Users:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Shut down the system
```

## 2.2.39 Ensure 'Take ownership of files or other objects' is set to 'Administrators' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Take ownership of files or other objects
```

## 2.3.1.1 Ensure 'Accounts: Administrator account status' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Accounts: Administrator account status
```

## 2.3.1.2 Ensure 'Accounts: Block Microsoft accounts' is set to 'Users can't add or log on with Microsoft accounts' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Users
can't add or log on with Microsoft accounts:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Accounts: Block Microsoft accounts
```

## 2.3.1.3 Ensure 'Accounts: Guest account status' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Accounts: Guest account status
```

## 2.3.1.4 Ensure 'Accounts: Limit local account use of blank passwords to console logon only' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Accounts: Limit local account use of blank passwords to console logon only
```

## 2.3.1.5 Configure 'Accounts: Rename administrator account' (Scored)

Level: L1

To establish the recommended configuration via GP, configure the following UI path:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Accounts: Rename administrator account
```

## 2.3.1.6 Configure 'Accounts: Rename guest account' (Scored)

Level: L1

To establish the recommended configuration via GP, configure the following UI path:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Accounts: Rename guest account
```

## 2.3.2.1 Ensure 'Audit: Force audit policy subcategory settings (Windows Vista or later) to override audit policy category settings' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Audit: Force audit policy subcategory settings (Windows Vista or later) to override audit policy category settings
```

## 2.3.2.2 Ensure 'Audit: Shut down system immediately if unable to log security audits' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Audit: Shut down system immediately if unable to log security audits
```

## 2.3.4.1 Ensure 'Devices: Allowed to format and eject removable media' is set to 'Administrators and Interactive Users' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators and Interactive Users:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Devices: Allowed to format and eject removable media
```

## 2.3.4.2 Ensure 'Devices: Prevent users from installing printer drivers' is set to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Devices: Prevent users from installing printer drivers
```

## 2.3.6.1 Ensure 'Domain member: Digitally encrypt or sign secure channel data (always)' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Domain member: Digitally encrypt or sign secure channel data (always)
```

## 2.3.6.2 Ensure 'Domain member: Digitally encrypt secure channel data (when possible)' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Domain member: Digitally encrypt secure channel data (when possible)
```

## 2.3.6.3 Ensure 'Domain member: Digitally sign secure channel data (when possible)' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Domain member: Digitally sign secure channel data (when possible)
```

## 2.3.6.4 Ensure 'Domain member: Disable machine account password changes' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Domain member: Disable machine account password changes
```

## 2.3.6.5 Ensure 'Domain member: Maximum machine account password age' is set to '30 or fewer days, but not 0' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to 30 or
fewer days, but not 0:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Domain member: Maximum machine account password age
```

## 2.3.6.6 Ensure 'Domain member: Require strong (Windows 2000 or later) session key' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Domain member: Require strong (Windows 2000 or later) session key
```

## 2.3.7.1 Ensure 'Interactive logon: Do not display last user name' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Interactive logon: Do not display last user name
```

## 2.3.7.2 Ensure 'Interactive logon: Do not require CTRL+ALT+DEL' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Interactive logon: Do not require CTRL+ALT+DEL
```

## 2.3.7.3 Ensure 'Interactive logon: Machine account lockout threshold' is set to '10 or fewer invalid logon attempts, but not 0' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to 10 or
fewer invalid logon attempts, but not 0:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Interactive logon: Machine account lockout threshold
```

## 2.3.7.4 Ensure 'Interactive logon: Machine inactivity limit' is set to '900 or fewer second(s), but not 0' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to 900 or
fewer seconds, but not 0:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Interactive logon: Machine inactivity limit
```

## 2.3.7.5 Configure 'Interactive logon: Message text for users attempting to log on' (Scored)

Level: L1

To establish the recommended configuration via GP, configure the following UI path to a
value that is consistent with the security and operational requirements of your
organization:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Interactive logon: Message text for users attempting to log on
```

## 2.3.7.6 Configure 'Interactive logon: Message title for users attempting to log on' (Scored)

Level: L1

To establish the recommended configuration via GP, configure the following UI path to a
value that is consistent with the security and operational requirements of your
organization:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Interactive logon: Message title for users attempting to log on
```

## 2.3.7.7 Ensure 'Interactive logon: Number of previous logons to cache (in case domain controller is not available)' is set to '4 or fewer logon(s)' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to 4 or
fewer logon(s):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Interactive logon: Number of previous logons to cache (in case domain controller is not available)
```

## 2.3.7.8 Ensure 'Interactive logon: Prompt user to change password before expiration' is set to 'between 5 and 14 days' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to a value
between 5 and 14 days:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Interactive logon: Prompt user to change password before expiration
```

## 2.3.7.9 Ensure 'Interactive logon: Smart card removal behavior' is set to 'Lock Workstation' or higher (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Lock
Workstation(or, if applicable for your environment, Force Logoff or Disconnect if a
Remote Desktop Services session):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Interactive logon: Smart card removal behavior
```

## 2.3.8.1 Ensure 'Microsoft network client: Digitally sign communications (always)' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Microsoft network client: Digitally sign communications (always)
```

## 2.3.8.2 Ensure 'Microsoft network client: Digitally sign communications (if server agrees)' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Microsoft network client: Digitally sign communications (if server agrees)
```

## 2.3.8.3 Ensure 'Microsoft network client: Send unencrypted password to third-party SMB servers' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Microsoft network client: Send unencrypted password to third-party SMB servers
```

## 2.3.9.1 Ensure 'Microsoft network server: Amount of idle time required before suspending session' is set to '15 or fewer minute(s), but not 0' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to 15 or
fewer minute(s), but not 0:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Microsoft network server: Amount of idle time required before suspending session
```

## 2.3.9.2 Ensure 'Microsoft network server: Digitally sign communications (always)' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Microsoft network server: Digitally sign communications (always)
```

## 2.3.9.3 Ensure 'Microsoft network server: Digitally sign communications (if client agrees)' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Microsoft network server: Digitally sign communications (if client agrees)
```

## 2.3.9.4 Ensure 'Microsoft network server: Disconnect clients when logon hours expire' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Microsoft network server: Disconnect clients when logon hours expire
```

## 2.3.9.5 Ensure 'Microsoft network server: Server SPN target name validation level' is set to 'Accept if provided by client' or higher (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Accept if
provided by client (configuring to Required from client also conforms to the
benchmark):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Microsoft network server: Server SPN target name validation level
```

## 2.3.10.1 Ensure 'Network access: Allow anonymous SID/Name translation' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Allow anonymous SID/Name translation
```

## 2.3.10.2 Ensure 'Network access: Do not allow anonymous enumeration of SAM accounts' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Do not allow anonymous enumeration of SAM accounts
```

## 2.3.10.3 Ensure 'Network access: Do not allow anonymous enumeration of SAM accounts and shares' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Do not allow anonymous enumeration of SAM accounts and shares
```

## 2.3.10.4 Ensure 'Network access: Do not allow storage of passwords and credentials for network authentication' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Do not allow storage of passwords and credentials for network authentication
```

## 2.3.10.5 Ensure 'Network access: Let Everyone permissions apply to anonymous users' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Let Everyone permissions apply to anonymous users
```

## 2.3.10.6 Ensure 'Network access: Named Pipes that can be accessed anonymously' is set to 'None' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to \<blank\>
(i.e. None):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Named Pipes that can be accessed anonymously
```

## 2.3.10.7 Ensure 'Network access: Remotely accessible registry paths' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to:

```text
System\CurrentControlSet\Control\ProductOptions System\CurrentControlSet\Control\Server Applications SOFTWARE\Microsoft\Windows NT\CurrentVersion
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Remotely accessible registry paths
```

## 2.3.10.8 Ensure 'Network access: Remotely accessible registry paths and sub-paths' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to:

```text
System\CurrentControlSet\Control\Print\Printers System\CurrentControlSet\Services\Eventlog SOFTWARE\Microsoft\OLAP Server SOFTWARE\Microsoft\Windows NT\CurrentVersion\Print SOFTWARE\Microsoft\Windows NT\CurrentVersion\Windows System\CurrentControlSet\Control\ContentIndex System\CurrentControlSet\Control\Terminal Server System\CurrentControlSet\Control\Terminal Server\UserConfig System\CurrentControlSet\Control\Terminal Server\DefaultUserConfiguration SOFTWARE\Microsoft\Windows NT\CurrentVersion\Perflib System\CurrentControlSet\Services\SysmonLog
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Remotely accessible registry paths and sub-paths
```

## 2.3.10.9 Ensure 'Network access: Restrict anonymous access to Named Pipes and Shares' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Restrict anonymous access to Named Pipes and Shares
```

## 2.3.10.10 Ensure 'Network access: Restrict clients allowed to make remote calls to SAM' is set to 'Administrators: Remote Access: Allow' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators: Remote Access: Allow:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Restrict clients allowed to make remote calls to SAM
```

## 2.3.10.11 Ensure 'Network access: Shares that can be accessed anonymously' is set to 'None' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to \<blank\>
(i.e. None):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Shares that can be accessed anonymously
```

## 2.3.10.12 Ensure 'Network access: Sharing and security model for local accounts' is set to 'Classic - local users authenticate as themselves' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Classic -
local users authenticate as themselves:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Sharing and security model for local accounts
```

## 2.3.11.1 Ensure 'Network security: Allow Local System to use computer identity for NTLM' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network security: Allow Local System to use computer identity for NTLM
```

## 2.3.11.2 Ensure 'Network security: Allow LocalSystem NULL session fallback' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network security: Allow LocalSystem NULL session fallback
```

## 2.3.11.3 Ensure 'Network Security: Allow PKU2U authentication requests to this computer to use online identities' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network Security: Allow PKU2U authentication requests to this computer to use online identities
```

## 2.3.11.4 Ensure 'Network security: Configure encryption types allowed for Kerberos' is set to 'RC4_HMAC_MD5, AES128_HMAC_SHA1, AES256_HMAC_SHA1, Future encryption types' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
RC4_HMAC_MD5, AES128_HMAC_SHA1, AES256_HMAC_SHA1, Future encryption types:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network security: Configure encryption types allowed for Kerberos
```

## 2.3.11.5 Ensure 'Network security: Do not store LAN Manager hash value on next password change' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network security: Do not store LAN Manager hash value on next password change
```

## 2.3.11.6 Ensure 'Network security: Force logoff when logon hours expire' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled.

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network security: Force logoff when logon hours expire
```

## 2.3.11.7 Ensure 'Network security: LAN Manager authentication level' is set to 'Send NTLMv2 response only. Refuse LM & NTLM' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to: Send
NTLMv2 response only. Refuse LM & NTLM:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network security: LAN Manager authentication level
```

## 2.3.11.8 Ensure 'Network security: LDAP client signing requirements' is set to 'Negotiate signing' or higher (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Negotiate
signing (configuring to Require signing also conforms with the benchmark):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network security: LDAP client signing requirements
```

## 2.3.11.9 Ensure 'Network security: Minimum session security for NTLM SSP based (including secure RPC) clients' is set to 'Require NTLMv2 session security, Require 128-bit encryption' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Require
NTLMv2 session security, Require 128-bit encryption:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network security: Minimum session security for NTLM SSP based (including secure RPC) clients
```

## 2.3.11.10 Ensure 'Network security: Minimum session security for NTLM SSP based (including secure RPC) servers' is set to 'Require NTLMv2 session security, Require 128-bit encryption' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Require
NTLMv2 session security, Require 128-bit encryption:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network security: Minimum session security for NTLM SSP based (including secure RPC) servers
```

## 2.3.14.1 Ensure 'System cryptography: Force strong key protection for user keys stored on the computer' is set to 'User is prompted when the key is first used' or higher (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to User is
prompted when the key is first used (configuring to User must enter a password
each time they use a key also conforms with the benchmark):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\System cryptography: Force strong key protection for user keys stored on the computer
```

## 2.3.15.1 Ensure 'System objects: Require case insensitivity for non- Windows subsystems' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\System objects: Require case insensitivity for non-Windows subsystems
```

## 2.3.15.2 Ensure 'System objects: Strengthen default permissions of internal system objects (e.g. Symbolic Links)' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\System objects: Strengthen default permissions of internal system objects (e.g. Symbolic Links)
```

## 2.3.17.1 Ensure 'User Account Control: Admin Approval Mode for the Built-in Administrator account' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\User Account Control: Admin Approval Mode for the Built-in Administrator account
```

## 2.3.17.2 Ensure 'User Account Control: Allow UIAccess applications to prompt for elevation without using the secure desktop' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\User Account Control: Allow UIAccess applications to prompt for elevation without using the secure desktop
```

## 2.3.17.3 Ensure 'User Account Control: Behavior of the elevation prompt for administrators in Admin Approval Mode' is set to 'Prompt for consent on the secure desktop' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Prompt
for consent on the secure desktop:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\User Account Control: Behavior of the elevation prompt for administrators in Admin Approval Mode
```

## 2.3.17.4 Ensure 'User Account Control: Behavior of the elevation prompt for standard users' is set to 'Automatically deny elevation requests' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to

```text
Automatically deny elevation requests:
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\User Account Control: Behavior of the elevation prompt for standard users
```

## 2.3.17.5 Ensure 'User Account Control: Detect application installations and prompt for elevation' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\User Account Control: Detect application installations and prompt for elevation
```

## 2.3.17.6 Ensure 'User Account Control: Only elevate UIAccess applications that are installed in secure locations' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\User Account Control: Only elevate UIAccess applications that are installed in secure locations
```

## 2.3.17.7 Ensure 'User Account Control: Run all administrators in Admin Approval Mode' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\User Account Control: Run all administrators in Admin Approval Mode
```

## 2.3.17.8 Ensure 'User Account Control: Switch to the secure desktop when prompting for elevation' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\User Account Control: Switch to the secure desktop when prompting for elevation
```

## 2.3.17.9 Ensure 'User Account Control: Virtualize file and registry write failures to per-user locations' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\User Account Control: Virtualize file and registry write failures to per-user locations
```

## 5.1 Ensure 'Bluetooth Handsfree Service (BthHFSrv)' is set to 'Disabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to: Disabled.

```text
Computer Configuration\Policies\Windows Settings\Security Settings\System Services\Bluetooth Handsfree Service
```

## 5.2 Ensure 'Bluetooth Support Service (bthserv)' is set to 'Disabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to: Disabled.

```text
Computer Configuration\Policies\Windows Settings\Security Settings\System Services\Bluetooth Support Service
```

## 5.3 Ensure 'Computer Browser (Browser)' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to: Disabled.

```text
Computer Configuration\Policies\Windows Settings\Security Settings\System Services\Computer Browser
```

## 5.4 Ensure 'Downloaded Maps Manager (MapsBroker)' is set to 'Disabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to: Disabled.

```text
Computer Configuration\Policies\Windows Settings\Security Settings\System Services\Downloaded Maps Manager
```

## 5.5 Ensure 'Geolocation Service (lfsvc)' is set to 'Disabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to: Disabled.

```text
Computer Configuration\Policies\Windows Settings\Security Settings\System Services\Geolocation Service
```

## 5.6 Ensure 'HomeGroup Listener (HomeGroupListener)' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to: Disabled.

```text
Computer Configuration\Policies\Windows Settings\Security Settings\System Services\HomeGroup Listener
```

## 5.7 Ensure 'HomeGroup Provider (HomeGroupProvider)' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to: Disabled.

```text
Computer Configuration\Policies\Windows Settings\Security Settings\System Services\HomeGroup Provider
```

## 5.8 Ensure 'IIS Admin Service (IISADMIN)' is set to 'Disabled' or 'Not Installed' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to: Disabled
or ensure the service is not installed.

```text
Computer Configuration\Policies\Windows Settings\Security Settings\System Services\IIS Admin Service
```

## 5.9 Ensure 'Infrared monitor service (irmon)' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to: Disabled.

```text
Computer Configuration\Policies\Windows Settings\Security Settings\System Services\Infrared monitor service
```

## 5.10 Ensure 'Internet Connection Sharing (ICS) (SharedAccess) ' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to: Disabled.

```text
Computer Configuration\Policies\Windows Settings\Security Settings\System Services\Internet Connection Sharing (ICS)
```

## 5.11 Ensure 'Link-Layer Topology Discovery Mapper (lltdsvc)' is set to 'Disabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to: Disabled.

```text
Computer Configuration\Policies\Windows Settings\Security Settings\System Services\Link-Layer Topology Discovery Mapper
```

## 5.12 Ensure 'LxssManager (LxssManager)' is set to 'Disabled' or 'Not Installed' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to: Disabled
or ensure the service is not installed.

```text
Computer Configuration\Policies\Windows Settings\Security Settings\System Services\LxssManager
```

## 5.13 Ensure 'Microsoft FTP Service (FTPSVC)' is set to 'Disabled' or 'Not Installed' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to: Disabled
or ensure the service is not installed.

```text
Computer Configuration\Policies\Windows Settings\Security Settings\System Services\Microsoft FTP Service
```

## 5.14 Ensure 'Microsoft iSCSI Initiator Service (MSiSCSI)' is set to 'Disabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to: Disabled.

```text
Computer Configuration\Policies\Windows Settings\Security Settings\System Services\Microsoft iSCSI Initiator Service
```

## 5.15 Ensure 'Peer Name Resolution Protocol (PNRPsvc)' is set to 'Disabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to: Disabled.

```text
Computer Configuration\Policies\Windows Settings\Security Settings\System Services\Peer Name Resolution Protocol
```

## 5.16 Ensure 'Peer Networking Grouping (p2psvc)' is set to 'Disabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to: Disabled.

```text
Computer Configuration\Policies\Windows Settings\Security Settings\System Services\Peer Networking Grouping
```

## 5.17 Ensure 'Peer Networking Identity Manager (p2pimsvc)' is set to 'Disabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to: Disabled.

```text
Computer Configuration\Policies\Windows Settings\Security Settings\System Services\Peer Networking Identity Manager
```

## 5.18 Ensure 'PNRP Machine Name Publication Service (PNRPAutoReg)' is set to 'Disabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to: Disabled.

```text
Computer Configuration\Policies\Windows Settings\Security Settings\System Services\PNRP Machine Name Publication Service
```

## 5.19 Ensure 'Problem Reports and Solutions Control Panel Support (wercplsupport)' is set to 'Disabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to: Disabled.

```text
Computer Configuration\Policies\Windows Settings\Security Settings\System Services\Problem Reports and Solutions Control Panel Support
```

## 5.20 Ensure 'Remote Access Auto Connection Manager (RasAuto)' is set to 'Disabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to: Disabled.

```text
Computer Configuration\Policies\Windows Settings\Security Settings\System Services\Remote Access Auto Connection Manager
```

## 5.21 Ensure 'Remote Desktop Configuration (SessionEnv)' is set to 'Disabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to: Disabled.

```text
Computer Configuration\Policies\Windows Settings\Security Settings\System Services\Remote Desktop Configuration
```

## 5.22 Ensure 'Remote Desktop Services (TermService)' is set to 'Disabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to: Disabled.

```text
Computer Configuration\Policies\Windows Settings\Security Settings\System Services\Remote Desktop Services
```

## 5.23 Ensure 'Remote Desktop Services UserMode Port Redirector (UmRdpService)' is set to 'Disabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to: Disabled.

```text
Computer Configuration\Policies\Windows Settings\Security Settings\System Services\Remote Desktop Services UserMode Port Redirector
```

## 5.24 Ensure 'Remote Procedure Call (RPC) Locator (RpcLocator)' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to: Disabled.

```text
Computer Configuration\Policies\Windows Settings\Security Settings\System Services\Remote Procedure Call (RPC) Locator
```

## 5.25 Ensure 'Remote Registry (RemoteRegistry)' is set to 'Disabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to: Disabled.

```text
Computer Configuration\Policies\Windows Settings\Security Settings\System Services\Remote Registry
```

## 5.26 Ensure 'Routing and Remote Access (RemoteAccess)' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to: Disabled.

```text
Computer Configuration\Policies\Windows Settings\Security Settings\System Services\Routing and Remote Access
```

## 5.27 Ensure 'Server (LanmanServer)' is set to 'Disabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to: Disabled.

```text
Computer Configuration\Policies\Windows Settings\Security Settings\System Services\Server
```

## 5.28 Ensure 'Simple TCP/IP Services (simptcp)' is set to 'Disabled' or 'Not Installed' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to: Disabled
or ensure the service is not installed.

```text
Computer Configuration\Policies\Windows Settings\Security Settings\System Services\Simple TCP/IP Services
```

## 5.29 Ensure 'SNMP Service (SNMP)' is set to 'Disabled' or 'Not Installed' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to: Disabled
or ensure the service is not installed.

```text
Computer Configuration\Policies\Windows Settings\Security Settings\System Services\SNMP Service
```

## 5.30 Ensure 'SSDP Discovery (SSDPSRV)' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to: Disabled.

```text
Computer Configuration\Policies\Windows Settings\Security Settings\System Services\SSDP Discovery
```

## 5.31 Ensure 'UPnP Device Host (upnphost)' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to: Disabled.

```text
Computer Configuration\Policies\Windows Settings\Security Settings\System Services\UPnP Device Host
```

## 5.32 Ensure 'Web Management Service (WMSvc)' is set to 'Disabled' or 'Not Installed' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to: Disabled
or ensure the service is not installed.

```text
Computer Configuration\Policies\Windows Settings\Security Settings\System Services\Web Management Service
```

## 5.33 Ensure 'Windows Error Reporting Service (WerSvc)' is set to 'Disabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to: Disabled.

```text
Computer Configuration\Policies\Windows Settings\Security Settings\System Services\Windows Error Reporting Service
```

## 5.34 Ensure 'Windows Event Collector (Wecsvc)' is set to 'Disabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to: Disabled.

```text
Computer Configuration\Policies\Windows Settings\Security Settings\System Services\Windows Event Collector
```

## 5.35 Ensure 'Windows Media Player Network Sharing Service (WMPNetworkSvc)' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to: Disabled.

```text
Computer Configuration\Policies\Windows Settings\Security Settings\System Services\Windows Media Player Network Sharing Service
```

## 5.36 Ensure 'Windows Mobile Hotspot Service (icssvc)' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to: Disabled.

```text
Computer Configuration\Policies\Windows Settings\Security Settings\System Services\Windows Mobile Hotspot Service
```

## 5.37 Ensure 'Windows Remote Management (WS-Management) (WinRM)' is set to 'Disabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to: Disabled.

```text
Computer Configuration\Policies\Windows Settings\Security Settings\System Services\Windows Remote Management (WS-Management)
```

## 5.38 Ensure 'WinHTTP Web Proxy Auto-Discovery Service (WinHttpAutoProxySvc)' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to: Disabled.

```text
Computer Configuration\Policies\Windows Settings\Security Settings\System Services\WinHTTP Web Proxy Auto-Discovery Service
```

## 5.39 Ensure 'World Wide Web Publishing Service (W3SVC)' is set to 'Disabled' or 'Not Installed' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to: Disabled
or ensure the service is not installed.

```text
Computer Configuration\Policies\Windows Settings\Security Settings\System Services\World Wide Web Publishing Service
```

## 5.40 Ensure 'Xbox Live Auth Manager (XblAuthManager)' is set to 'Disabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to: Disabled.

```text
Computer Configuration\Policies\Windows Settings\Security Settings\System Services\Xbox Live Auth Manager
```

## 5.41 Ensure 'Xbox Live Game Save (XblGameSave)' is set to 'Disabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to: Disabled.

```text
Computer Configuration\Policies\Windows Settings\Security Settings\System Services\Xbox Live Game Save
```

## 5.42 Ensure 'Xbox Live Networking Service (XboxNetApiSvc)' is set to 'Disabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to: Disabled.

```text
Computer Configuration\Policies\Windows Settings\Security Settings\System Services\Xbox Live Networking Service
```

## 9.1.1 Ensure 'Windows Firewall: Domain: Firewall state' is set to 'On (recommended)' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to On
(recommended):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Domain Profile\Firewall state
```

## 9.1.2 Ensure 'Windows Firewall: Domain: Inbound connections' is set to 'Block (default)' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Block
(default):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Domain Profile\Inbound connections
```

## 9.1.3 Ensure 'Windows Firewall: Domain: Outbound connections' is set to 'Allow (default)' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Allow
(default):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Domain Profile\Outbound connections
```

## 9.1.4 Ensure 'Windows Firewall: Domain: Settings: Display a notification' is set to 'No' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to No:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Domain Profile\Settings Customize\Display a notification
```

## 9.1.5 Ensure 'Windows Firewall: Domain: Settings: Apply local firewall rules' is set to 'Yes (default)' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Yes
(default):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Domain Profile\Settings Customize\Apply local firewall rules
```

## 9.1.6 Ensure 'Windows Firewall: Domain: Settings: Apply local connection security rules' is set to 'Yes (default)' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Yes
(default):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Domain Profile\Settings Customize\Apply local connection security rules
```

## 9.1.7 Ensure 'Windows Firewall: Domain: Logging: Name' is set to '%SYSTEMROOT%\System32\logfiles\firewall\domainfw.log' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
%SYSTEMROOT%\System32\logfiles\firewall\domainfw.log:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Domain Profile\Logging Customize\Name
```

## 9.1.8 Ensure 'Windows Firewall: Domain: Logging: Size limit (KB)' is set to '16,384 KB or greater' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to 16,384 KB
or greater:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Domain Profile\Logging Customize\Size limit (KB)
```

## 9.1.9 Ensure 'Windows Firewall: Domain: Logging: Log dropped packets' is set to 'Yes' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Yes:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Domain Profile\Logging Customize\Log dropped packets
```

## 9.1.10 Ensure 'Windows Firewall: Domain: Logging: Log successful connections' is set to 'Yes' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Yes:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Domain Profile\Logging Customize\Log successful connections
```

## 9.2.1 Ensure 'Windows Firewall: Private: Firewall state' is set to 'On (recommended)' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to On
(recommended):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Private Profile\Firewall state
```

## 9.2.2 Ensure 'Windows Firewall: Private: Inbound connections' is set to 'Block (default)' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Block
(default):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Private Profile\Inbound connections
```

## 9.2.3 Ensure 'Windows Firewall: Private: Outbound connections' is set to 'Allow (default)' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Allow
(default):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Private Profile\Outbound connections
```

## 9.2.4 Ensure 'Windows Firewall: Private: Settings: Display a notification' is set to 'No' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to No:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Private Profile\Settings Customize\Display a notification
```

## 9.2.5 Ensure 'Windows Firewall: Private: Settings: Apply local firewall rules' is set to 'Yes (default)' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Yes
(default):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Private Profile\Settings Customize\Apply local firewall rules
```

## 9.2.6 Ensure 'Windows Firewall: Private: Settings: Apply local connection security rules' is set to 'Yes (default)' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Yes
(default):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Private Profile\Settings Customize\Apply local connection security rules
```

## 9.2.7 Ensure 'Windows Firewall: Private: Logging: Name' is set to '%SYSTEMROOT%\System32\logfiles\firewall\privatefw.log' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
%SYSTEMROOT%\System32\logfiles\firewall\privatefw.log:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Private Profile\Logging Customize\Name
```

## 9.2.8 Ensure 'Windows Firewall: Private: Logging: Size limit (KB)' is set to '16,384 KB or greater' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to 16,384 KB
or greater:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Private Profile\Logging Customize\Size limit (KB)
```

## 9.2.9 Ensure 'Windows Firewall: Private: Logging: Log dropped packets' is set to 'Yes' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Yes:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Private Profile\Logging Customize\Log dropped packets
```

## 9.2.10 Ensure 'Windows Firewall: Private: Logging: Log successful connections' is set to 'Yes' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Yes:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Private Profile\Logging Customize\Log successful connections
```

## 9.3.1 Ensure 'Windows Firewall: Public: Firewall state' is set to 'On (recommended)' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to On

```text
(recommended):
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Public Profile\Firewall state
```

## 9.3.2 Ensure 'Windows Firewall: Public: Inbound connections' is set to 'Block (default)' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Block
(default):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Public Profile\Inbound connections
```

## 9.3.3 Ensure 'Windows Firewall: Public: Outbound connections' is set to 'Allow (default)' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Allow
(default):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Public Profile\Outbound connections
```

## 9.3.4 Ensure 'Windows Firewall: Public: Settings: Display a notification' is set to 'Yes' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Yes:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Public Profile\Settings Customize\Display a notification
```

## 9.3.5 Ensure 'Windows Firewall: Public: Settings: Apply local firewall rules' is set to 'No' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to No:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Public Profile\Settings Customize\Apply local firewall rules
```

## 9.3.6 Ensure 'Windows Firewall: Public: Settings: Apply local connection security rules' is set to 'No' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to No:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Public Profile\Settings Customize\Apply local connection security rules
```

## 9.3.7 Ensure 'Windows Firewall: Public: Logging: Name' is set to '%SYSTEMROOT%\System32\logfiles\firewall\publicfw.log' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
%SYSTEMROOT%\System32\logfiles\firewall\publicfw.log:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Public Profile\Logging Customize\Name
```

## 9.3.8 Ensure 'Windows Firewall: Public: Logging: Size limit (KB)' is set to '16,384 KB or greater' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to 16,384 KB
or greater:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Public Profile\Logging Customize\Size limit (KB)
```

## 9.3.9 Ensure 'Windows Firewall: Public: Logging: Log dropped packets' is set to 'Yes' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Yes:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Public Profile\Logging Customize\Log dropped packets
```

## 9.3.10 Ensure 'Windows Firewall: Public: Logging: Log successful connections' is set to 'Yes' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Yes.

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Public Profile\Logging Customize\Log successful connections
```

## 17.1.1 Ensure 'Audit Credential Validation' is set to 'Success and Failure' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Success
and Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Account Logon\Audit Credential Validation
```

## 17.2.1 Ensure 'Audit Application Group Management' is set to 'Success and Failure' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Success
and Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Account Management\Audit Application Group Management
```

## 17.2.2 Ensure 'Audit Computer Account Management' is set to 'Success and Failure' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Success
and Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Account Management\Audit Computer Account Management
```

## 17.2.3 Ensure 'Audit Other Account Management Events' is set to 'Success and Failure' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Success
and Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Account Management\Audit Other Account Management Events
```

## 17.2.4 Ensure 'Audit Security Group Management' is set to 'Success and Failure' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Success

```text
and Failure:
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Account Management\Audit Security Group Management
```

## 17.2.5 Ensure 'Audit User Account Management' is set to 'Success and Failure' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Success
and Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Account Management\Audit User Account Management
```

## 17.3.1 Ensure 'Audit PNP Activity' is set to 'Success' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Success:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Detailed Tracking\Audit PNP Activity
```

## 17.3.2 Ensure 'Audit Process Creation' is set to 'Success' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Success:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Detailed Tracking\Audit Process Creation
```

## 17.5.1 Ensure 'Audit Account Lockout' is set to 'Success and Failure' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Success
and Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Logon/Logoff\Audit Account Lockout
```

## 17.5.2 Ensure 'Audit Group Membership' is set to 'Success' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Success:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Logon/Logoff\Audit Group Membership
```

## 17.5.3 Ensure 'Audit Logoff' is set to 'Success' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Success:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Logon/Logoff\Audit Logoff
```

## 17.5.4 Ensure 'Audit Logon' is set to 'Success and Failure' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Success
and Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Logon/Logoff\Audit Logon
```

## 17.5.5 Ensure 'Audit Other Logon/Logoff Events' is set to 'Success and Failure' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Success
and Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Logon/Logoff\Audit Other Logon/Logoff Events
```

## 17.5.6 Ensure 'Audit Special Logon' is set to 'Success' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Success:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Logon/Logoff\Audit Special Logon
```

## 17.6.1 Ensure 'Audit Removable Storage' is set to 'Success and Failure' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Success
and Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Object Access\Audit Removable Storage
```

## 17.7.1 Ensure 'Audit Audit Policy Change' is set to 'Success and Failure' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Success
and Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Policy Change\Audit Audit Policy Change
```

## 17.7.2 Ensure 'Audit Authentication Policy Change' is set to 'Success' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Success:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Policy Change\Audit Authentication Policy Change
```

## 17.7.3 Ensure 'Audit Authorization Policy Change' is set to 'Success' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Success:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Policy Change\Audit Authorization Policy Change
```

## 17.8.1 Ensure 'Audit Sensitive Privilege Use' is set to 'Success and Failure' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Success
and Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Privilege Use\Audit Sensitive Privilege Use
```

## 17.9.1 Ensure 'Audit IPsec Driver' is set to 'Success and Failure' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Success
and Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\System\Audit IPsec Driver
```

## 17.9.2 Ensure 'Audit Other System Events' is set to 'Success and Failure' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Success
and Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\System\Audit Other System Events
```

## 17.9.3 Ensure 'Audit Security State Change' is set to 'Success' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Success:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\System\Audit Security State Change
```

## 17.9.4 Ensure 'Audit Security System Extension' is set to 'Success and Failure' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Success
and Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\System\Audit Security System Extension
```

## 17.9.5 Ensure 'Audit System Integrity' is set to 'Success and Failure' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Success

```text
and Failure:
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\System\Audit System Integrity
```

## 18.1.1.1 Ensure 'Prevent enabling lock screen camera' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Control Panel\Personalization\Prevent enabling lock screen camera
```

## 18.1.1.2 Ensure 'Prevent enabling lock screen slide show' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Control Panel\Personalization\Prevent enabling lock screen slide show
```

## 18.1.2.1 Ensure 'Allow Input Personalization' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Control Panel\Regional and Language Options\Allow Input Personalization
```

## 18.2.1 Ensure LAPS AdmPwd GPO Extension / CSE is installed (Scored)

Level: L1

In order to utilize LAPS, a minor Active Directory Schema update is required, and a Group
Policy Client Side Extension (CSE) must be installed on each managed computer. When
LAPS is installed, the file AdmPwd.dll must be present in the following location and
registered in Windows (the LAPS AdmPwd GPO Extension / CSE installation does this for
you):

```text
C:\Program Files\LAPS\CSE\AdmPwd.dll
```

## 18.2.2 Ensure 'Do not allow password expiration time longer than required by policy' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\LAPS\Do not allow password expiration time longer than required by policy
```

Note: This Group Policy path does not exist by default. An additional Group Policy template
(AdmPwd.admx/adml) is required - it is included with Microsoft Local Administrator
Password Solution (LAPS).

## 18.2.3 Ensure 'Enable Local Admin Password Management' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\LAPS\Enable Local Admin Password Management
```

Note: This Group Policy path does not exist by default. An additional Group Policy template
(AdmPwd.admx/adml) is required - it is included with Microsoft Local Administrator
Password Solution (LAPS).

## 18.2.4 Ensure 'Password Settings: Password Complexity' is set to 'Enabled: Large letters + small letters + numbers + special characters' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled,
and configure the Password Complexity option to Large letters + small letters +
numbers + special characters:

```text
Computer Configuration\Policies\Administrative Templates\LAPS\Password Settings
```

Note: This Group Policy path does not exist by default. An additional Group Policy template
(AdmPwd.admx/adml) is required - it is included with Microsoft Local Administrator
Password Solution (LAPS).

## 18.2.5 Ensure 'Password Settings: Password Length' is set to 'Enabled: 15 or more' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled,
and configure the Password Length option to 15 or more:

```text
Computer Configuration\Policies\Administrative Templates\LAPS\Password Settings
```

Note: This Group Policy path does not exist by default. An additional Group Policy template
(AdmPwd.admx/adml) is required - it is included with Microsoft Local Administrator
Password Solution (LAPS).

## 18.2.6 Ensure 'Password Settings: Password Age (Days)' is set to 'Enabled: 30 or fewer' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled,
and configure the Password Age (Days) option to 30 or fewer:

```text
Computer Configuration\Policies\Administrative Templates\LAPS\Password Settings
```

Note: This Group Policy path does not exist by default. An additional Group Policy template
(AdmPwd.admx/adml) is required - it is included with Microsoft Local Administrator
Password Solution (LAPS).

## 18.3.1 Ensure 'MSS: (AutoAdminLogon) Enable Automatic Logon (not recommended)' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\MSS (Legacy)\MSS: (AutoAdminLogon) Enable Automatic Logon (not recommended)
```

Note: This Group Policy path does not exist by default. An additional Group Policy template
(MSS-legacy.admx/adml) is required - it is included with Microsoft Security Compliance
Manager (SCM), or available from this TechNet blog post:
https://blogs.technet.microsoft.com/secguide/2016/10/02/the-mss-settings/

## 18.3.2 Ensure 'MSS: (DisableIPSourceRouting IPv6) IP source routing protection level (protects against packet spoofing)' is set to 'Enabled: Highest protection, source routing is completely disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:
Highest protection, source routing is completely disabled:

```text
Computer Configuration\Policies\Administrative Templates\MSS (Legacy)\MSS: (DisableIPSourceRouting IPv6) IP source routing protection level (protects against packet spoofing)
```

Note: This Group Policy path does not exist by default. An additional Group Policy template
(MSS-legacy.admx/adml) is required - it is included with Microsoft Security Compliance
Manager (SCM), or available from this TechNet blog post:
https://blogs.technet.microsoft.com/secguide/2016/10/02/the-mss-settings/

## 18.3.3 Ensure 'MSS: (DisableIPSourceRouting) IP source routing protection level (protects against packet spoofing)' is set to 'Enabled: Highest protection, source routing is completely disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:
Highest protection, source routing is completely disabled:

```text
Computer Configuration\Policies\Administrative Templates\MSS (Legacy)\MSS: (DisableIPSourceRouting) IP source routing protection level (protects against packet spoofing)
```

Note: This Group Policy path does not exist by default. An additional Group Policy template
(MSS-legacy.admx/adml) is required - it is included with Microsoft Security Compliance
Manager (SCM), or available from this TechNet blog post:
https://blogs.technet.microsoft.com/secguide/2016/10/02/the-mss-settings/

## 18.3.4 Ensure 'MSS: (DisableSavePassword) Prevent the dial-up password from being saved' is set to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\MSS (Legacy)\MSS:(DisableSavePassword) Prevent the dial-up password from being saved
```

Note: This Group Policy path does not exist by default. An additional Group Policy template
(MSS-legacy.admx/adml) is required - it is included with Microsoft Security Compliance
Manager (SCM), or available from this TechNet blog post:
https://blogs.technet.microsoft.com/secguide/2016/10/02/the-mss-settings/

## 18.3.5 Ensure 'MSS: (EnableICMPRedirect) Allow ICMP redirects to override OSPF generated routes' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\MSS (Legacy)\MSS: (EnableICMPRedirect) Allow ICMP redirects to override OSPF generated routes
```

Note: This Group Policy path does not exist by default. An additional Group Policy template
(MSS-legacy.admx/adml) is required - it is included with Microsoft Security Compliance
Manager (SCM), or available from this TechNet blog post:
https://blogs.technet.microsoft.com/secguide/2016/10/02/the-mss-settings/

## 18.3.6 Ensure 'MSS: (KeepAliveTime) How often keep-alive packets are sent in milliseconds' is set to 'Enabled: 300,000 or 5 minutes (recommended)' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:
300,000 or 5 minutes (recommended):

```text
Computer Configuration\Policies\Administrative Templates\MSS (Legacy)\MSS: (KeepAliveTime) How often keep-alive packets are sent in milliseconds
```

Note: This Group Policy path does not exist by default. An additional Group Policy template
(MSS-legacy.admx/adml) is required - it is included with Microsoft Security Compliance
Manager (SCM), or available from this TechNet blog post:
https://blogs.technet.microsoft.com/secguide/2016/10/02/the-mss-settings/

## 18.3.7 Ensure 'MSS: (NoNameReleaseOnDemand) Allow the computer to ignore NetBIOS name release requests except from WINS servers' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\MSS (Legacy)\MSS: (NoNameReleaseOnDemand) Allow the computer to ignore NetBIOS name release requests except from WINS servers
```

Note: This Group Policy path does not exist by default. An additional Group Policy template
(MSS-legacy.admx/adml) is required - it is included with Microsoft Security Compliance
Manager (SCM), or available from this TechNet blog post:
https://blogs.technet.microsoft.com/secguide/2016/10/02/the-mss-settings/

## 18.3.8 Ensure 'MSS: (PerformRouterDiscovery) Allow IRDP to detect and configure Default Gateway addresses (could lead to DoS)' is set to 'Disabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\MSS (Legacy)\MSS: (PerformRouterDiscovery) Allow IRDP to detect and configure Default Gateway addresses (could lead to DoS)
```

Note: This Group Policy path does not exist by default. An additional Group Policy template
(MSS-legacy.admx/adml) is required - it is included with Microsoft Security Compliance
Manager (SCM), or available from this TechNet blog post:
https://blogs.technet.microsoft.com/secguide/2016/10/02/the-mss-settings/

## 18.3.9 Ensure 'MSS: (SafeDllSearchMode) Enable Safe DLL search mode (recommended)' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\MSS (Legacy)\MSS: (SafeDllSearchMode) Enable Safe DLL search mode (recommended)
```

Note: This Group Policy path does not exist by default. An additional Group Policy template
(MSS-legacy.admx/adml) is required - it is included with Microsoft Security Compliance
Manager (SCM), or available from this TechNet blog post:
https://blogs.technet.microsoft.com/secguide/2016/10/02/the-mss-settings/

## 18.3.10 Ensure 'MSS: (ScreenSaverGracePeriod) The time in seconds before the screen saver grace period expires (0 recommended)' is set to 'Enabled: 5 or fewer seconds' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:
5 or fewer seconds:

```text
Computer Configuration\Policies\Administrative Templates\MSS (Legacy)\MSS: (ScreenSaverGracePeriod) The time in seconds before the screen saver grace period expires (0 recommended)
```

Note: This Group Policy path does not exist by default. An additional Group Policy template
(MSS-legacy.admx/adml) is required - it is included with Microsoft Security Compliance
Manager (SCM), or available from this TechNet blog post:
https://blogs.technet.microsoft.com/secguide/2016/10/02/the-mss-settings/

## 18.3.11 Ensure 'MSS: (TcpMaxDataRetransmissions IPv6) How many times unacknowledged data is retransmitted' is set to 'Enabled: 3' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:
3:

```text
Computer Configuration\Policies\Administrative Templates\MSS (Legacy)\MSS:(TcpMaxDataRetransmissions IPv6) How many times unacknowledged data is retransmitted
```

Note: This Group Policy path does not exist by default. An additional Group Policy template
(MSS-legacy.admx/adml) is required - it is included with Microsoft Security Compliance
Manager (SCM), or available from this TechNet blog post:
https://blogs.technet.microsoft.com/secguide/2016/10/02/the-mss-settings/

## 18.3.12 Ensure 'MSS: (TcpMaxDataRetransmissions) How many times unacknowledged data is retransmitted' is set to 'Enabled: 3' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:
3:

```text
Computer Configuration\Policies\Administrative Templates\MSS (Legacy)\MSS:(TcpMaxDataRetransmissions) How many times unacknowledged data is retransmitted
```

Note: This Group Policy path does not exist by default. An additional Group Policy template
(MSS-legacy.admx/adml) is required - it is included with Microsoft Security Compliance
Manager (SCM), or available from this TechNet blog post:
https://blogs.technet.microsoft.com/secguide/2016/10/02/the-mss-settings/

## 18.3.13 Ensure 'MSS: (WarningLevel) Percentage threshold for the security event log at which the system will generate a warning' is set to 'Enabled: 90% or less' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:
90% or less:

```text
Computer Configuration\Policies\Administrative Templates\MSS (Legacy)\MSS: (WarningLevel) Percentage threshold for the security event log at which the system will generate a warning
```

Note: This Group Policy path does not exist by default. An additional Group Policy template
(MSS-legacy.admx/adml) is required - it is included with Microsoft Security Compliance
Manager (SCM), or available from this TechNet blog post:
https://blogs.technet.microsoft.com/secguide/2016/10/02/the-mss-settings/

## 18.4.4.1 Set 'NetBIOS node type' to 'P-node' (Ensure NetBT Parameter 'NodeType' is set to '0x2 (2)') (Scored)

Level: L1

To establish the recommended configuration, set the following Registry value to 0x2 (2)
(DWORD):

```text
HKEY_LOCAL_MACHINE\System\CurrentControlSet\Services\NetBT\Parameters:NodeType
```

Note: This change does not take effect until the computer has been restarted. Note #2:
Although Microsoft does not provide an ADMX template to configure this registry value, a
custom .ADM template (Set-NetBIOS-node-type-KB160177.adm) is provided in the CIS
Benchmark Remediation Kit to facilitate its configuration. Be aware though that simply
turning off the group policy setting in the .ADM template will not "undo" the change once
applied. Instead, the opposite setting must be applied to change the registry value to the
opposite state.

## 18.4.4.2 Ensure 'Turn off multicast name resolution' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Network\DNS Client\Turn off multicast name resolution
```

## 18.4.5.1 Ensure 'Enable Font Providers' is set to 'Disabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Network\Fonts\Enable Font Providers
```

Note: This Group Policy path does not exist by default. An updated Group Policy template
(GroupPolicy.admx/adml) is required - it is included with the Microsoft Windows 10
Release 1607 & Server 2016 Administrative Templates (or newer).

## 18.4.8.1 Ensure 'Enable insecure guest logons' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Network\Lanman Workstation\Enable insecure guest logons
```

Note: This Group Policy path does not exist by default. It is included with the Group Policy
template (lanmanworkstation.admx/adml) that is included with the Microsoft Windows 10
Administrative Templates (or newer).

## 18.4.9.1 Ensure 'Turn on Mapper I/O (LLTDIO) driver' is set to 'Disabled' (Scored)

Level: L2

To implement the recommended configuration state, set the following Group Policy setting
to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Network\Link-Layer Topology Discovery\Turn on Mapper I/O (LLTDIO) driver
```

## 18.4.9.2 Ensure 'Turn on Responder (RSPNDR) driver' is set to 'Disabled' (Scored)

Level: L2

To implement the recommended configuration state, set the following Group Policy setting
to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Network\Link-Layer Topology Discovery\Turn on Responder (RSPNDR) driver
```

## 18.4.10.2 Ensure 'Turn off Microsoft Peer-to-Peer Networking Services' is set to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Network\Microsoft Peer-to-Peer Networking Services\Turn off Microsoft Peer-to-Peer Networking Services
```

## 18.4.11.2 Ensure 'Prohibit installation and configuration of Network Bridge on your DNS domain network' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Network\Network Connections\Prohibit installation and configuration of Network Bridge on your DNS domain network
```

## 18.4.11.3 Ensure 'Prohibit use of Internet Connection Sharing on your DNS domain network' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Network\Network Connections\Prohibit use of Internet Connection Sharing on your DNS domain network
```

## 18.4.11.4 Ensure 'Require domain users to elevate when setting a network's location' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Network\Network Connections\Require domain users to elevate when setting a network's location
```

## 18.4.14.1 Ensure 'Hardened UNC Paths' is set to 'Enabled, with "Require Mutual Authentication" and "Require Integrity" set for all NETLOGON and SYSVOL shares' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled
with the following paths configured, at a minimum:

```text
\\*\NETLOGON RequireMutualAuthentication=1, RequireIntegrity=1
\\*\SYSVOL RequireMutualAuthentication=1, RequireIntegrity=1
Computer Configuration\Policies\Administrative Templates\Network\Network Provider\Hardened UNC Paths
```

Note: This Group Policy path does not exist by default. An additional Group Policy template
(NetworkProvider.admx/adml) is required - it is included with KB3000483 or with the
Microsoft Windows 10 Administrative Templates.

## 18.4.19.2.1 Disable IPv6 (Ensure TCPIP6 Parameter 'DisabledComponents' is set to '0xff (255)') (Scored)

Level: L2

To establish the recommended configuration, set the following Registry value to 0xff
(255) (DWORD):

```text
HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\TCPIP6\Parameters:DisabledComponents
```

Note: This change does not take effect until the computer has been restarted. Note #2:
Although Microsoft does not provide an ADMX template to configure this registry value, a
custom .ADM template (Disable-IPv6-Components-KB929852.adm) is provided in the CIS
Benchmark Remediation Kit to facilitate its configuration. Be aware though that simply
turning off the group policy setting in the .ADM template will not "undo" the change once
applied. Instead, the opposite setting must be applied to change the registry value to the
opposite state.

## 18.4.20.1 Ensure 'Configuration of wireless settings using Windows Connect Now' is set to 'Disabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Network\Windows Connect Now\Configuration of wireless settings using Windows Connect Now
```

## 18.4.20.2 Ensure 'Prohibit access of the Windows Connect Now wizards' is set to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Network\Network\Windows Connect Now\Prohibit access of the Windows Connect Now wizards
```

## 18.4.21.1 Ensure 'Minimize the number of simultaneous connections to the Internet or a Windows Domain' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Network\Windows Connection Manager\Minimize the number of simultaneous connections to the Internet or a Windows Domain
```

## 18.4.21.2 Ensure 'Prohibit connection to non-domain networks when connected to domain authenticated network' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Network\Windows Connection Manager\Prohibit connection to non-domain networks when connected to domain authenticated network
```

## 18.4.23.2.1 Ensure 'Allow Windows to automatically connect to suggested open hotspots, to networks shared by contacts, and to hotspots offering paid services' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Network\WLAN Service\WLAN Settings\Allow Windows to automatically connect to suggested open hotspots, to networks shared by contacts, and to hotspots offering paid services
```

Note: This Group Policy path does not exist by default. An updated Group Policy template
(wlansvc.admx/adml) is required - it is included with the Microsoft Windows 10 Release
1511 Administrative Templates (or newer).

## 18.6.1 Ensure 'Apply UAC restrictions to local accounts on network logons' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\SCM: Pass the Hash Mitigations\Apply UAC restrictions to local accounts on network logons
```

Note: This Group Policy path does not exist by default. An additional Group Policy template
(PtH.admx/adml) is required - it is included with Microsoft Security Compliance Manager
(SCM).

## 18.6.2 Ensure 'WDigest Authentication' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\SCM: Pass the Hash Mitigations\WDigest Authentication (disabling may require KB2871997)
```

Note: This Group Policy path does not exist by default. An additional Group Policy template
(PtH.admx/adml) is required - it is included with Microsoft Security Compliance Manager
(SCM).

## 18.8.3.1 Ensure 'Include command line in process creation events' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Audit Process Creation\Include command line in process creation events
```

## 18.8.6.1.1 Ensure 'Prevent installation of devices that match any of these device IDs' is set to 'Enabled' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Device Installation\Device Installation Restrictions\Prevent installation of devices that match any of these device IDs
```

## 18.8.6.1.2 Ensure 'Prevent installation of devices that match any of these device IDs: Prevent installation of devices that match any of these device IDs' is set to 'PCI\CC_0C0A' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled,
and add PCI\CC_0C0A to the Device IDs list:

```text
Computer Configuration\Policies\Administrative Templates\System\Device Installation\Device Installation Restrictions\Prevent installation of devices that match any of these device IDs
```

## 18.8.6.1.3 Ensure 'Prevent installation of devices that match any of these device IDs: Also apply to matching devices that are already installed.' is set to 'True' (checked) (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled,
and check the Also apply to matching devices that are already installed.
checkbox:

```text
Computer Configuration\Policies\Administrative Templates\System\Device Installation\Device Installation Restrictions\Prevent installation of devices that match any of these device IDs
```

## 18.8.6.1.4 Ensure 'Prevent installation of devices using drivers that match these device setup classes' is set to 'Enabled' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Device Installation\Device Installation Restrictions\Prevent installation of devices using drivers that match these device setup classes
```

## 18.8.6.1.5 Ensure 'Prevent installation of devices using drivers that match these device setup classes: Prevent installation of devices using drivers for these device setup' is set to '{d48179be-ec20-11d1-b6b8- 00c04fa372a7}' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled,
and add {d48179be-ec20-11d1-b6b8-00c04fa372a7} to the device setup classes list:

```text
Computer Configuration\Policies\Administrative Templates\System\Device Installation\Device Installation Restrictions\Prevent installation of devices using drivers that match these device setup classes
```

## 18.8.6.1.6 Ensure 'Prevent installation of devices using drivers that match these device setup classes: Also apply to matching devices that are already installed.' is set to 'True' (checked) (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled,
and check the Also apply to matching devices that are already installed.
checkbox:

```text
Computer Configuration\Policies\Administrative Templates\System\Device Installation\Device Installation Restrictions\Prevent installation of devices using drivers that match these device setup classes
```

## 18.8.12.1 Ensure 'Boot-Start Driver Initialization Policy' is set to 'Enabled: Good, unknown and bad but critical' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Good, unknown and bad but critical:
Computer Configuration\Policies\Administrative Templates\System\Early Launch Antimalware\Boot-Start Driver Initialization Policy
```

## 18.8.19.2 Ensure 'Configure registry policy processing: Do not apply during periodic background processing' is set to 'Enabled: FALSE' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled,
then set the Do not apply during periodic background processing option to FALSE
(unchecked):

```text
Computer Configuration\Policies\Administrative Templates\System\Group Policy\Configure registry policy processing
```

## 18.8.19.3 Ensure 'Configure registry policy processing: Process even if the Group Policy objects have not changed' is set to 'Enabled: TRUE' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled,
then set the Process even if the Group Policy objects have not changed option to
TRUE (checked):

```text
Computer Configuration\Policies\Administrative Templates\System\Group Policy\Configure registry policy processing
```

## 18.8.19.4 Ensure 'Continue experiences on this device' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Group Policy\Continue experiences on this device
```

## 18.8.19.5 Ensure 'Turn off background refresh of Group Policy' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Group Policy\Turn off background refresh of Group Policy
```

## 18.8.20.1.1 Ensure 'Turn off access to the Store' is set to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off access to the Store
```

## 18.8.20.1.2 Ensure 'Turn off downloading of print drivers over HTTP' is set to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off downloading of print drivers over HTTP
```

## 18.8.20.1.3 Ensure 'Turn off handwriting personalization data sharing' is set to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off handwriting personalization data sharing
```

Note: This Group Policy setting is provided by the Group Policy template
"ShapeCollector.admx/adml" that is included with the Microsoft Windows 7/2008R2,
8/2012, 8.1/2012R2 and Windows 10 Administrative Templates.

## 18.8.20.1.4 Ensure 'Turn off handwriting recognition error reporting' is set to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off handwriting recognition error reporting
```

## 18.8.20.1.5 Ensure 'Turn off Internet Connection Wizard if URL connection is referring to Microsoft.com' is set to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off Internet Connection Wizard if URL connection is referring to Microsoft.com
```

## 18.8.20.1.6 Ensure 'Turn off Internet download for Web publishing and online ordering wizards' is set to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off Internet download for Web publishing and online ordering wizards
```

## 18.8.20.1.7 Ensure 'Turn off printing over HTTP' is set to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off printing over HTTP
```

## 18.8.20.1.8 Ensure 'Turn off Registration if URL connection is referring to Microsoft.com' is set to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off Registration if URL connection is referring to Microsoft.com
```

## 18.8.20.1.9 Ensure 'Turn off Search Companion content file updates' is set to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off Search Companion content file updates
```

## 18.8.20.1.10 Ensure 'Turn off the "Order Prints" picture task' is set to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off the "Order Prints" picture task
```

## 18.8.20.1.11 Ensure 'Turn off the "Publish to Web" task for files and folders' is set to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off the "Publish to Web" task for files and folders
```

## 18.8.20.1.12 Ensure 'Turn off the Windows Messenger Customer Experience Improvement Program' is set to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off the Windows Messenger Customer Experience Improvement Program
```

## 18.8.20.1.13 Ensure 'Turn off Windows Customer Experience Improvement Program' is set to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off Windows Customer Experience Improvement Program
```

## 18.8.20.1.14 Ensure 'Turn off Windows Error Reporting' is set to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off Windows Error Reporting
```

## 18.8.23.1 Ensure 'Support device authentication using certificate' is set to 'Enabled: Automatic' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:
Automatic:

```text
Computer Configuration\Policies\Administrative Templates\System\Kerberos\Support device authentication using certificate
```

## 18.8.24.1 Ensure 'Disallow copying of user input methods to the system account for sign-in' is set to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Locale Services\Disallow copying of user input methods to the system account for sign-in
```

## 18.8.25.1 Ensure 'Block user from showing account details on sign- in' is set to 'Enabled' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Logon\Block user from showing account details on sign-in
```

Note: This Group Policy path does not exist by default. An updated Group Policy template
(Logon.admx/adml) is required - it is included with the Microsoft Windows 10 Release 1607
& Server 2016 Administrative Templates (or newer).

## 18.8.25.2 Ensure 'Do not display network selection UI' is set to 'Enabled' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Logon\Do not display network selection UI
```

## 18.8.25.3 Ensure 'Do not enumerate connected users on domain- joined computers' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Logon\Do not enumerate connected users on domain-joined computers
```

## 18.8.25.4 Ensure 'Enumerate local users on domain-joined computers' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Logon\Enumerate local users on domain-joined computers
```

## 18.8.25.5 Ensure 'Turn off app notifications on the lock screen' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Logon\Turn off app notifications on the lock screen
```

## 18.8.25.6 Ensure 'Turn on convenience PIN sign-in' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Logon\Turn on convenience PIN sign-in
```

Note: In older Microsoft Windows Administrative Templates, this setting was simply
named "Turn on PIN sign-in", but it was renamed as of the Windows 10 Release 1511
Administrative Templates.

## 18.8.26.1 Ensure 'Untrusted Font Blocking' is set to 'Enabled: Block untrusted fonts and log events' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:
Block untrusted fonts and log events:

```text
Computer Configuration\Policies\Administrative Templates\System\Mitigation Options\Untrusted Font Blocking
```

## 18.8.29.5.1 Ensure 'Allow network connectivity during connected- standby (on battery)' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Power Management\Sleep Settings\Allow network connectivity during connected-standby (on battery)
```

Note: This Group Policy path does not exist by default. An updated Group Policy template
(Power.admx/adml) is required - it is included with the Microsoft Windows 10 Release 1607
& Server 2016 Administrative Templates (or newer).

## 18.8.29.5.2 Ensure 'Allow network connectivity during connected- standby (plugged in)' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Power Management\Sleep Settings\Allow network connectivity during connected-standby (plugged in)
```

Note: This Group Policy path does not exist by default. An updated Group Policy template
(Power.admx/adml) is required - it is included with the Microsoft Windows 10 Release 1607
& Server 2016 Administrative Templates (or newer).

## 18.8.29.5.3 Ensure 'Allow standby states (S1-S3) when sleeping (on battery)' is set to 'Disabled' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Power Management\Sleep Settings\Allow standby states (S1-S3) when sleeping (on battery)
```

## 18.8.29.5.4 Ensure 'Allow standby states (S1-S3) when sleeping (plugged in)' is set to 'Disabled' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Power Management\Sleep Settings\Allow standby states (S1-S3) when sleeping (plugged in)
```

## 18.8.29.5.5 Ensure 'Require a password when a computer wakes (on battery)' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Power Management\Sleep Settings\Require a password when a computer wakes (on battery)
```

## 18.8.29.5.6 Ensure 'Require a password when a computer wakes (plugged in)' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Power Management\Sleep Settings\Require a password when a computer wakes (plugged in)
```

## 18.8.31.1 Ensure 'Configure Offer Remote Assistance' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Remote Assistance\Configure Offer Remote Assistance
```

## 18.8.31.2 Ensure 'Configure Solicited Remote Assistance' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Remote Assistance\Configure Solicited Remote Assistance
```

## 18.8.32.1 Ensure 'Enable RPC Endpoint Mapper Client Authentication' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Remote Procedure Call\Enable RPC Endpoint Mapper Client Authentication
```

## 18.8.32.2 Ensure 'Restrict Unauthenticated RPC clients' is set to 'Enabled: Authenticated' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:
Authenticated:

```text
Computer Configuration\Policies\Administrative Templates\System\Remote Procedure Call\Restrict Unauthenticated RPC clients
```

## 18.8.39.5.1 Ensure 'Microsoft Support Diagnostic Tool: Turn on MSDT interactive communication with support provider' is set to 'Disabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Troubleshooting and Diagnostics\Microsoft Support Diagnostic Tool\Microsoft Support Diagnostic Tool: Turn on MSDT interactive communication with support provider
```

## 18.8.39.11.1 Ensure 'Enable/Disable PerfTrack' is set to 'Disabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Troubleshooting and Diagnostics\Windows Performance PerfTrack\Enable/Disable PerfTrack
```

## 18.8.41.1 Ensure 'Turn off the advertising ID' is set to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\User Profiles\Turn off the advertising ID
```

## 18.8.44.1.1 Ensure 'Enable Windows NTP Client' is set to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Windows Time Service\Time Providers\Enable Windows NTP Client
```

## 18.8.44.1.2 Ensure 'Enable Windows NTP Server' is set to 'Disabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Windows Time Service\Time Providers\Enable Windows NTP Server
```

## 18.9.4.1 Ensure 'Allow a Windows app to share application data between users' is set to 'Disabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\App Package Deployment\Allow a Windows app to share application data between users
```

## 18.9.5.1 Ensure 'Let Windows apps access account information' is set to 'Enabled: Force Deny' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI paths to Enabled:
Force Deny:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\App Privacy\Let Windows apps access account information
```

Note: This Group Policy path does not exist by default. An updated Group Policy template
(AppPrivacy.admx/adml) is required to configure it - it is included with the Microsoft
Windows 10 Release 1607 & Server 2016 Administrative Templates (or newer).

## 18.9.5.2 Ensure 'Let Windows apps access call history' is set to 'Enabled: Force Deny' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI paths to Enabled:
Force Deny:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\App Privacy\Let Windows apps access call history
```

Note: This Group Policy path does not exist by default. An updated Group Policy template
(AppPrivacy.admx/adml) is required to configure it - it is included with the Microsoft
Windows 10 Release 1607 & Server 2016 Administrative Templates (or newer).

## 18.9.5.3 Ensure 'Let Windows apps access contacts' is set to 'Enabled: Force Deny' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI paths to Enabled:
Force Deny:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\App Privacy\Let Windows apps access contacts
```

Note: This Group Policy path does not exist by default. An updated Group Policy template
(AppPrivacy.admx/adml) is required to configure it - it is included with the Microsoft
Windows 10 Release 1607 & Server 2016 Administrative Templates (or newer).

## 18.9.5.4 Ensure 'Let Windows apps access email' is set to 'Enabled: Force Deny' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI paths to Enabled:
Force Deny:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\App Privacy\Let Windows apps access email
```

Note: This Group Policy path does not exist by default. An updated Group Policy template
(AppPrivacy.admx/adml) is required to configure it - it is included with the Microsoft
Windows 10 Release 1607 & Server 2016 Administrative Templates (or newer).

## 18.9.5.5 Ensure 'Let Windows apps access location' is set to 'Enabled: Force Deny' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI paths to Enabled:
Force Deny:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\App Privacy\Let Windows apps access location
```

Note: This Group Policy path does not exist by default. An updated Group Policy template
(AppPrivacy.admx/adml) is required to configure it - it is included with the Microsoft
Windows 10 Release 1607 & Server 2016 Administrative Templates (or newer).

## 18.9.5.6 Ensure 'Let Windows apps access messaging' is set to 'Enabled: Force Deny' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI paths to Enabled:
Force Deny:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\App Privacy\Let Windows apps access messaging
```

Note: This Group Policy path does not exist by default. An updated Group Policy template
(AppPrivacy.admx/adml) is required to configure it - it is included with the Microsoft
Windows 10 Release 1607 & Server 2016 Administrative Templates (or newer).

## 18.9.5.7 Ensure 'Let Windows apps access motion' is set to 'Enabled: Force Deny' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI paths to Enabled:
Force Deny:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\App Privacy\Let Windows apps access motion
```

Note: This Group Policy path does not exist by default. An updated Group Policy template
(AppPrivacy.admx/adml) is required to configure it - it is included with the Microsoft
Windows 10 Release 1607 & Server 2016 Administrative Templates (or newer).

## 18.9.5.8 Ensure 'Let Windows apps access the calendar' is set to 'Enabled: Force Deny' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI paths to Enabled:
Force Deny:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\App Privacy\Let Windows apps access the calendar
```

Note: This Group Policy path does not exist by default. An updated Group Policy template
(AppPrivacy.admx/adml) is required to configure it - it is included with the Microsoft
Windows 10 Release 1607 & Server 2016 Administrative Templates (or newer).

## 18.9.5.9 Ensure 'Let Windows apps access the camera' is set to 'Enabled: Force Deny' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI paths to Enabled:
Force Deny:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\App Privacy\Let Windows apps access  the camera
```

Note: This Group Policy path does not exist by default. An updated Group Policy template
(AppPrivacy.admx/adml) is required to configure it - it is included with the Microsoft
Windows 10 Release 1607 & Server 2016 Administrative Templates (or newer).

## 18.9.5.10 Ensure 'Let Windows apps access the microphone' is set to 'Enabled: Force Deny' (Scored)

Level: L2

o establish the recommended configuration via GP, set the following UI paths to Enabled:
Force Deny:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\App Privacy\Let Windows apps access the microphone
```

Note: This Group Policy path does not exist by default. An updated Group Policy template
(AppPrivacy.admx/adml) is required to configure it - it is included with the Microsoft
Windows 10 Release 1607 & Server 2016 Administrative Templates (or newer).

## 18.9.5.11 Ensure 'Let Windows apps access trusted devices' is set to 'Enabled: Force Deny' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI paths to Enabled:
Force Deny:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\App Privacy\Let Windows apps access trusted devices
```

Note: This Group Policy path does not exist by default. An updated Group Policy template
(AppPrivacy.admx/adml) is required to configure it - it is included with the Microsoft
Windows 10 Release 1607 & Server 2016 Administrative Templates (or newer).

## 18.9.5.12 Ensure 'Let Windows apps control radios' is set to 'Enabled: Force Deny' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI paths to Enabled:
Force Deny:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\App Privacy\Let Windows apps control radios
```

Note: This Group Policy path does not exist by default. An updated Group Policy template
(AppPrivacy.admx/adml) is required to configure it - it is included with the Microsoft
Windows 10 Release 1607 & Server 2016 Administrative Templates (or newer).

## 18.9.5.13 Ensure 'Let Windows apps sync with devices' is set to 'Enabled: Force Deny' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI paths to Enabled:
Force Deny:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\App Privacy\Let Windows apps sync with devices
```

Note: This Group Policy path does not exist by default. An updated Group Policy template
(AppPrivacy.admx/adml) is required to configure it - it is included with the Microsoft
Windows 10 Release 1607 & Server 2016 Administrative Templates (or newer).

## 18.9.5.14 Ensure 'Let Windows apps make phone calls' is set to 'Enabled: Force Deny' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI paths to Enabled:
Force Deny:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\App Privacy\Let Windows apps make phone calls
```

Note: This Group Policy path does not exist by default. An updated Group Policy template
(AppPrivacy.admx/adml) is required to configure it - it is included with the Microsoft
Windows 10 Release 1607 & Server 2016 Administrative Templates (or newer).

## 18.9.5.15 Ensure 'Let Windows apps access notifications' is set to 'Enabled: Force Deny' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI paths to Enabled:
Force Deny:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\App Privacy\Let Windows apps access notifications
```

Note: This Group Policy path does not exist by default. An updated Group Policy template
(AppPrivacy.admx/adml) is required to configure it - it is included with the Microsoft
Windows 10 Release 1607 & Server 2016 Administrative Templates (or newer).

## 18.9.6.1 Ensure 'Allow Microsoft accounts to be optional' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\App runtime\Allow Microsoft accounts to be optional
```

## 18.9.6.2 Ensure 'Block launching Windows Store apps with Windows Runtime API access from hosted content.' is set to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\App runtime\Block launching Windows Store apps with Windows Runtime API access from hosted content.
```

NOTE: A reboot may be required after the setting is applied.

## 18.9.8.1 Ensure 'Disallow Autoplay for non-volume devices' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\AutoPlay Policies\Disallow Autoplay for non-volume devices
```

## 18.9.8.2 Ensure 'Set the default behavior for AutoRun' is set to 'Enabled: Do not execute any autorun commands' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:
Do not execute any autorun commands:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\AutoPlay Policies\Set the default behavior for AutoRun
```

## 18.9.8.3 Ensure 'Turn off Autoplay' is set to 'Enabled: All drives' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:
All drives:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\AutoPlay Policies\Turn off Autoplay
```

## 18.9.10.1.1 Ensure 'Use enhanced anti-spoofing when available' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Biometrics\Facial Features\Use enhanced anti-spoofing when available
```

## 18.9.11.1.1 Ensure 'Allow access to BitLocker-protected fixed data drives from earlier versions of Windows' is set to 'Disabled' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Fixed Data Drives\Allow access to BitLocker-protected fixed data drives from earlier versions of Windows
```

## 18.9.11.1.2 Ensure 'Choose how BitLocker-protected fixed drives can be recovered' is set to 'Enabled' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Fixed Data Drives\Choose how BitLocker-protected fixed drives can be recovered
```

## 18.9.11.1.3 Ensure 'Choose how BitLocker-protected fixed drives can be recovered: Allow data recovery agent' is set to 'Enabled: True' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled:
True (checked):

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Fixed Data Drives\Choose how BitLocker-protected fixed drives can be recovered: Allow data recovery agent
```

## 18.9.11.1.4 Ensure 'Choose how BitLocker-protected fixed drives can be recovered: Recovery Password' is set to 'Enabled: Allow 48-digit recovery password' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled:
Allow 48-digit recovery password:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Fixed Data Drives\Choose how BitLocker-protected fixed drives can be recovered: Recovery Password
```

## 18.9.11.1.5 Ensure 'Choose how BitLocker-protected fixed drives can be recovered: Recovery Key' is set to 'Enabled: Allow 256-bit recovery key' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled:
Allow 256-bit recovery key:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Fixed Data Drives\Choose how BitLocker-protected fixed drives can be recovered: Recovery Key
```

## 18.9.11.1.6 Ensure 'Choose how BitLocker-protected fixed drives can be recovered: Omit recovery options from the BitLocker setup wizard' is set to 'Enabled: True' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled:
True (checked):

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Fixed Data Drives\Choose how BitLocker-protected fixed drives can be recovered: Omit recovery options from the BitLocker setup wizard
```

## 18.9.11.1.7 Ensure 'Choose how BitLocker-protected fixed drives can be recovered: Save BitLocker recovery information to AD DS for fixed data drives' is set to 'Enabled: False' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled:
False (unchecked):

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Fixed Data Drives\Choose how BitLocker-protected fixed drives can be recovered: Save BitLocker recovery information to AD DS for fixed data drives
```

## 18.9.11.1.8 Ensure 'Choose how BitLocker-protected fixed drives can be recovered: Configure storage of BitLocker recovery information to AD DS' is set to 'Enabled: Backup recovery passwords and key packages' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled:
Backup recovery passwords and key packages:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Fixed Data Drives\Choose how BitLocker-protected fixed drives can be recovered: Configure storage of BitLocker recovery information to AD DS:
```

## 18.9.11.1.9 Ensure 'Choose how BitLocker-protected fixed drives can be recovered: Do not enable BitLocker until recovery information is stored to AD DS for fixed data drives' is set to 'Enabled: False' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled:
False (unchecked):

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Fixed Data Drives\Choose how BitLocker-protected fixed drives can be recovered: Do not enable BitLocker until recovery information is stored to AD DS for fixed data drives
```

## 18.9.11.1.10 Ensure 'Configure use of hardware-based encryption for fixed data drives' is set to 'Enabled' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Fixed Data Drives\Configure use of hardware-based encryption for fixed data drives
```

## 18.9.11.1.11 Ensure 'Configure use of hardware-based encryption for fixed data drives: Use BitLocker software-based encryption when hardware encryption is not available' is set to 'Enabled: True' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled:
True (checked):

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Fixed Data Drives\Configure use of hardware-based encryption for fixed data drives: Use BitLocker software-based encryption when hardware encryption is not available
```

## 18.9.11.1.12 Ensure 'Configure use of hardware-based encryption for fixed data drives: Restrict encryption algorithms and cipher suites allowed for hardware-based encryption' is set to 'Enabled: False' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled:
False (unchecked):

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Fixed Data Drives\Configure use of hardware-based encryption for fixed data drives: Restrict encryption algorithms and cipher suites allowed for hardware-based encryption
```

## 18.9.11.1.13 Ensure 'Configure use of hardware-based encryption for fixed data drives: Restrict crypto algorithms or cipher suites to the following:' is set to 'Enabled: 2.16.840.1.101.3.4.1.2;2.16.840.1.101.3.4.1.42' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled:
2.16.840.1.101.3.4.1.2;2.16.840.1.101.3.4.1.42:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Fixed Data Drives\Configure use of hardware-based encryption for fixed data drives: Restrict crypto algorithms or cipher suites to the following:
```

## 18.9.11.1.14 Ensure 'Configure use of passwords for fixed data drives' is set to 'Disabled' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Fixed Data Drives\Configure use of passwords for fixed data drives
```

## 18.9.11.1.15 Ensure 'Configure use of smart cards on fixed data drives' is set to 'Enabled' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Fixed Data Drives\Configure use of smart cards on fixed data drives
```

## 18.9.11.1.16 Ensure 'Configure use of smart cards on fixed data drives: Require use of smart cards on fixed data drives' is set to 'Enabled: True' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled:
True (checked):

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Fixed Data Drives\Configure use of smart cards on fixed data drives: Require use of smart cards on fixed data drives
```

## 18.9.11.2.1 Ensure 'Allow enhanced PINs for startup' is set to 'Enabled' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating System Drives\Allow enhanced PINs for startup
```

## 18.9.11.2.2 Ensure 'Allow Secure Boot for integrity validation' is set to 'Enabled' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating System Drives\Allow Secure Boot for integrity validation
```

## 18.9.11.2.3 Ensure 'Choose how BitLocker-protected operating system drives can be recovered' is set to 'Enabled' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating System Drives\Choose how BitLocker-protected operating system drives can be recovered
```

## 18.9.11.2.4 Ensure 'Choose how BitLocker-protected operating system drives can be recovered: Allow data recovery agent' is set to 'Enabled: False' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled:
False (unchecked):

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating System Drives\Choose how BitLocker-protected operating system drives can be recovered: Allow data recovery agent
```

## 18.9.11.2.5 Ensure 'Choose how BitLocker-protected operating system drives can be recovered: Recovery Password' is set to 'Enabled: Require 48-digit recovery password' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled:
Require 48-digit recovery password:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating System Drives\Choose how BitLocker-protected operating system drives can be recovered: Recovery Password
```

## 18.9.11.2.6 Ensure 'Choose how BitLocker-protected operating system drives can be recovered: Recovery Key' is set to 'Enabled: Do not allow 256-bit recovery key' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled:
Do not allow 256-bit recovery key:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating System Drives\Choose how BitLocker-protected operating system drives can be recovered: Recovery Key
```

## 18.9.11.2.7 Ensure 'Choose how BitLocker-protected operating system drives can be recovered: Omit recovery options from the BitLocker setup wizard' is set to 'Enabled: True' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled:
True (checked):

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating System Drives\Choose how BitLocker-protected operating system drives can be recovered: Omit recovery options from the BitLocker setup wizard
```

## 18.9.11.2.8 Ensure 'Choose how BitLocker-protected operating system drives can be recovered: Save BitLocker recovery information to AD DS for operating system drives' is set to 'Enabled: True' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled:
True (checked):

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating System Drives\Choose how BitLocker-protected operating system drives can be recovered: Save BitLocker recovery information to AD DS for operating system drives
```

## 18.9.11.2.9 Ensure 'Choose how BitLocker-protected operating system drives can be recovered: Configure storage of BitLocker recovery information to AD DS:' is set to 'Enabled: Store recovery passwords and key packages' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled:
Store recovery passwords and key packages:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating System Drives\Choose how BitLocker-protected operating system drives can be recovered: Configure storage of BitLocker recovery information to AD DS:
```

## 18.9.11.2.10 Ensure 'Choose how BitLocker-protected operating system drives can be recovered: Do not enable BitLocker until recovery information is stored to AD DS for operating system drives' is set to 'Enabled: True' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled:
True (checked):

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating System Drives\Choose how BitLocker-protected operating system drives can be recovered: Do not enable BitLocker until recovery information is stored to AD DS for operating system drives
```

## 18.9.11.2.11 Ensure 'Configure minimum PIN length for startup' is set to 'Enabled: 7 or more characters' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
7 or more characters:
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating System Drives\Configure minimum PIN length for startup
```

## 18.9.11.2.12 Ensure 'Configure use of hardware-based encryption for operating system drives' is set to 'Enabled' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating System Drives\Configure use of hardware-based encryption for operating system drives
```

## 18.9.11.2.13 Ensure 'Configure use of hardware-based encryption for operating system drives: Use BitLocker software-based encryption when hardware encryption is not available' is set to 'Enabled: True' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled:
True (checked):

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating System Drives\Configure use of hardware-based encryption for operating system drives: Use BitLocker software-based encryption when hardware encryption is not available
```

## 18.9.11.2.14 Ensure 'Configure use of hardware-based encryption for operating system drives: Restrict encryption algorithms and cipher suites allowed for hardware-based encryption' is set to 'Enabled: False' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled:
False (unchecked):

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating System Drives\Configure use of hardware-based encryption for fixed data drives: Restrict encryption algorithms and cipher suites allowed for hardware-based encryption
```

## 18.9.11.2.15 Ensure 'Configure use of hardware-based encryption for operating system drives: Restrict crypto algorithms or cipher suites to the following:' is set to 'Enabled: 2.16.840.1.101.3.4.1.2;2.16.840.1.101.3.4.1.42' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled:
2.16.840.1.101.3.4.1.2;2.16.840.1.101.3.4.1.42:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating System Drives\Configure use of hardware-based encryption for operating system drives: Restrict crypto algorithms or cipher suites to the following:
```

## 18.9.11.2.16 Ensure 'Configure use of passwords for operating system drives' is set to 'Disabled' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating System Drives\Configure use of passwords for operating system drives
```

## 18.9.11.2.17 Ensure 'Require additional authentication at startup' is set to 'Enabled' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating System Drives\Require additional authentication at startup
```

## 18.9.11.2.18 Ensure 'Require additional authentication at startup: Allow BitLocker without a compatible TPM' is set to 'Enabled: False' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled:
False (unchecked):

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating System Drives\Require additional authentication at startup: Allow BitLocker without a compatible TPM
```

## 18.9.11.2.19 Ensure 'Require additional authentication at startup: Configure TPM startup:' is set to 'Enabled: Do not allow TPM' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled:
Do not allow TPM:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating System Drives\Require additional authentication at startup: Configure TPM startup:
```

## 18.9.11.2.20 Ensure 'Require additional authentication at startup: Configure TPM startup PIN:' is set to 'Enabled: Require startup PIN with TPM' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled:
Require startup PIN with TPM:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating System Drives\Require additional authentication at startup: Configure TPM startup PIN:
```

## 18.9.11.2.21 Ensure 'Require additional authentication at startup: Configure TPM startup key:' is set to 'Enabled: Do not allow startup key with TPM' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled:
Do not allow startup key with TPM:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating System Drives\Require additional authentication at startup: Configure TPM startup key:
```

## 18.9.11.2.22 Ensure 'Require additional authentication at startup: Configure TPM startup key and PIN:' is set to 'Enabled: Do not allow startup key and PIN with TPM' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled:
Do not allow startup key and PIN with TPM:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Operating System Drives\Require additional authentication at startup: Configure TPM startup key and PIN:
```

## 18.9.11.3.1 Ensure 'Allow access to BitLocker-protected removable data drives from earlier versions of Windows' is set to 'Disabled' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Removable Data Drives\Allow access to BitLocker-protected removable data drives from earlier versions of Windows
```

## 18.9.11.3.2 Ensure 'Choose how BitLocker-protected removable drives can be recovered' is set to 'Enabled' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Removable Data Drives\Choose how BitLocker-protected removable drives can be recovered
```

## 18.9.11.3.3 Ensure 'Choose how BitLocker-protected removable drives can be recovered: Allow data recovery agent' is set to 'Enabled: True' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled:
True (checked):

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Removable Data Drives\Choose how BitLocker-protected removable drives can be recovered: Allow data recovery agent
```

## 18.9.11.3.4 Ensure 'Choose how BitLocker-protected removable drives can be recovered: Recovery Password' is set to 'Enabled: Do not allow 48-digit recovery password' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled:
Do not allow 48-digit recovery password:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Removable Data Drives\Choose how BitLocker-protected removable drives can be recovered: Recovery Password
```

## 18.9.11.3.5 Ensure 'Choose how BitLocker-protected removable drives can be recovered: Recovery Key' is set to 'Enabled: Do not allow 256-bit recovery key' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled:
Do not allow 256-bit recovery key:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Removable Data Drives\Choose how BitLocker-protected removable drives can be recovered: Recovery Key
```

## 18.9.11.3.6 Ensure 'Choose how BitLocker-protected removable drives can be recovered: Omit recovery options from the BitLocker setup wizard' is set to 'Enabled: True' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled:
True (checked):

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Removable Data Drives\Choose how BitLocker-protected removable drives can be recovered: Omit recovery options from the BitLocker setup wizard
```

## 18.9.11.3.7 Ensure 'Choose how BitLocker-protected removable drives can be recovered: Save BitLocker recovery information to AD DS for removable data drives' is set to 'Enabled: False' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled:
False (unchecked):

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Removable Data Drives\Choose how BitLocker-protected removable drives can be recovered: Save BitLocker recovery information to AD DS for removable data drives
```

## 18.9.11.3.8 Ensure 'Choose how BitLocker-protected removable drives can be recovered: Configure storage of BitLocker recovery information to AD DS:' is set to 'Enabled: Backup recovery passwords and key packages' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled:
Backup recovery passwords and key packages:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Removable Data Drives\Choose how BitLocker-protected removable drives can be recovered: Configure storage of BitLocker recovery information to AD DS:
```

## 18.9.11.3.9 Ensure 'Choose how BitLocker-protected removable drives can be recovered: Do not enable BitLocker until recovery information is stored to AD DS for removable data drives' is set to 'Enabled: False' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled:
False (unchecked):

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Removable Data Drives\Choose how BitLocker-protected removable drives can be recovered: Do not enable BitLocker until recovery information is stored to AD DS for removable data drives
```

## 18.9.11.3.10 Ensure 'Configure use of hardware-based encryption for removable data drives' is set to 'Enabled' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Removable Data Drives\Configure use of hardware-based encryption for removable data drives
```

## 18.9.11.3.11 Ensure 'Configure use of hardware-based encryption for removable data drives: Use BitLocker software-based encryption when hardware encryption is not available' is set to 'Enabled: True' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled:
True (checked):

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Removable Data Drives\Configure use of hardware-based encryption for removable data drives: Use BitLocker software-based encryption when hardware encryption is not available
```

## 18.9.11.3.12 Ensure 'Configure use of hardware-based encryption for removable data drives: Restrict encryption algorithms and cipher suites allowed for hardware-based encryption' is set to 'Enabled: False' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled:
False (unchecked):

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Removable Data Drives\Configure use of hardware-based encryption for removable data drives: Restrict encryption algorithms and cipher suites allowed for hardware-based encryption
```

## 18.9.11.3.13 Ensure 'Configure use of hardware-based encryption for removable data drives: Restrict crypto algorithms or cipher suites to the following:' is set to 'Enabled: 2.16.840.1.101.3.4.1.2;2.16.840.1.101.3.4.1.42' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
2.16.840.1.101.3.4.1.2;2.16.840.1.101.3.4.1.42:
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Removable Data Drives\Configure use of hardware-based encryption for removable data drives: Restrict crypto algorithms or cipher suites to the following:
```

## 18.9.11.3.14 Ensure 'Configure use of passwords for removable data drives' is set to 'Disabled' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Removable Data Drives\Configure use of passwords for removable data drives
```

## 18.9.11.3.15 Ensure 'Configure use of smart cards on removable data drives' is set to 'Enabled' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Removable Data Drives\Configure use of smart cards on removable data drives
```

## 18.9.11.3.16 Ensure 'Configure use of smart cards on removable data drives: Require use of smart cards on removable data drives' is set to 'Enabled: True' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled:
True (checked):

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Removable Data Drives\Configure use of smart cards on removable data drives: Require use of smart cards on removable data drives
```

## 18.9.11.3.17 Ensure 'Deny write access to removable drives not protected by BitLocker' is set to 'Enabled' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Removable Data Drives\Deny write access to removable drives not protected by BitLocker
```

## 18.9.11.3.18 Ensure 'Deny write access to removable drives not protected by BitLocker: Do not allow write access to devices configured in another organization' is set to 'Enabled: False' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled:
False (unchecked):

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Removable Data Drives\Deny write access to removable drives not protected by BitLocker: Do not allow write access to devices configured in another organization
```

## 18.9.11.4 Ensure 'Choose drive encryption method and cipher strength (Windows 10 [Version 1511] and later)' is set to 'Enabled: XTS- AES 256-bit' (Scored)

Level: L1+BL , L2+BL

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
XTS-AES 256-bit (for operating system drives) XTS-AES 256-bit (for fixed data drives) AES-CBC 256-bit (for removable data drives)
Computer Configuration\Policies\Administrative Templates\Windows Components\BitLocker Drive Encryption\Choose drive encryption method and cipher strength
```

## 18.9.12.1 Ensure 'Allow Use of Camera' is set to 'Disabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Camera\Allow Use of Camera
```

Note: This Group Policy path does not exist by default. An updated Group Policy template
(Camera.admx/adml) is required - it is included with the Microsoft Windows 10 Release
1607 & Server 2016 Administrative Templates (or newer).

## 18.9.13.1 Ensure 'Turn off Microsoft consumer experiences' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Cloud Content\Turn off Microsoft consumer experiences
```

## 18.9.14.1 Ensure 'Require pin for pairing' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Connect\Require pin for pairing
```

Note: This Group Policy path does not exist by default. An updated Group Policy template
(WirelessDisplay.admx/adml) is required - it is included with the Microsoft Windows 10
Release 1607 & Server 2016 Administrative Templates (or newer).

## 18.9.15.1 Ensure 'Do not display the password reveal button' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Credential User Interface\Do not display the password reveal button
```

## 18.9.15.2 Ensure 'Enumerate administrator accounts on elevation' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Credential User Interface\Enumerate administrator accounts on elevation
```

## 18.9.16.1 Ensure 'Allow Telemetry' is set to 'Enabled: 0 - Security [Enterprise Only]' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:
0 - Security [Enterprise Only]:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Data Collection and Preview Builds\Allow Telemetry
```

Note: This Group Policy path does not exist by default. An additional Group Policy template
(datacollection.admx/adml) is required - it is included with the Microsoft Windows 10
Administrative Templates.

## 18.9.16.2 Ensure 'Disable pre-release features or settings' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Data Collection and Preview Builds\Disable pre-release features or settings
```

Note: This Group Policy path does not exist by default. An additional Group Policy template
(datacollection.admx/adml) is required - it is included with the Microsoft Windows 10
Administrative Templates.

## 18.9.16.3 Ensure 'Do not show feedback notifications' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Data Collection and Preview Builds\Do not show feedback notifications
```

## 18.9.16.4 Ensure 'Toggle user control over Insider builds' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Data Collection and Preview Builds\Toggle user control over Insider builds
```

Note: This Group Policy path does not exist by default. An additional Group Policy template
(allowbuildpreview.admx/adml) is required - it is included with the Microsoft Windows
10 Administrative Templates.

## 18.9.17.1 Ensure 'Download Mode' is NOT set to 'Enabled: Internet' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to any value
other than Enabled: Internet:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Delivery Optimization\Download Mode
```

Note: This Group Policy path does not exist by default. An additional Group Policy template
(DeliveryOptimization.admx/adml) is required - it is included with the Microsoft
Windows 10 Administrative Templates.

## 18.9.26.1.1 Ensure 'Application: Control Event Log behavior when the log file reaches its maximum size' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following Group Policy setting
to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Event Log Service\Application\Control Event Log behavior when the log file reaches its maximum size
```

## 18.9.26.1.2 Ensure 'Application: Specify the maximum log file size (KB)' is set to 'Enabled: 32,768 or greater' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following Group Policy setting
to Enabled: 32,768 or greater:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Event Log Service\Application\Specify the maximum log file size (KB)
```

## 18.9.26.2.1 Ensure 'Security: Control Event Log behavior when the log file reaches its maximum size' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following Group Policy setting
to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Event Log Service\Security\Control Event Log behavior when the log file reaches its maximum size
```

## 18.9.26.2.2 Ensure 'Security: Specify the maximum log file size (KB)' is set to 'Enabled: 196,608 or greater' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following Group Policy setting
to Enabled: 196,608 or greater:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Event Log Service\Security\Specify the maximum log file size (KB)
```

## 18.9.26.3.1 Ensure 'Setup: Control Event Log behavior when the log file reaches its maximum size' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following Group Policy setting
to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Event Log Service\Setup\Control Event Log behavior when the log file reaches its maximum size
```

## 18.9.26.3.2 Ensure 'Setup: Specify the maximum log file size (KB)' is set to 'Enabled: 32,768 or greater' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following Group Policy setting
to Enabled: 32,768 or greater:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Event Log Service\Setup\Specify the maximum log file size (KB)
```

## 18.9.26.4.1 Ensure 'System: Control Event Log behavior when the log file reaches its maximum size' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following Group Policy setting
to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Event Log Service\System\Control Event Log behavior when the log file reaches its maximum size
```

## 18.9.26.4.2 Ensure 'System: Specify the maximum log file size (KB)' is set to 'Enabled: 32,768 or greater' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following Group Policy setting
to Enabled: 32,768 or greater:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Event Log Service\System\Specify the maximum log file size (KB)
```

## 18.9.30.2 Ensure 'Configure Windows SmartScreen' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following Group Policy setting
to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\File Explorer\Configure Windows SmartScreen
```

## 18.9.30.3 Ensure 'Turn off Data Execution Prevention for Explorer' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following Group Policy setting
to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\File Explorer\Turn off Data Execution Prevention for Explorer
```

## 18.9.30.4 Ensure 'Turn off heap termination on corruption' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following Group Policy setting
to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\File Explorer\Turn off heap termination on corruption
```

## 18.9.30.5 Ensure 'Turn off shell protocol protected mode' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following Group Policy setting
to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\File Explorer\Turn off shell protocol protected mode
```

## 18.9.33.1 Ensure 'Prevent the computer from joining a homegroup' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following Group Policy setting
to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\HomeGroup\Prevent the computer from joining a homegroup
```

## 18.9.37.2 Ensure 'Turn off location' is set to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Location and Sensors\Turn off location
```

## 18.9.41.1 Ensure 'Allow Extensions' is set to 'Disabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Microsoft Edge\Allow Extensions
```

## 18.9.41.2 Ensure 'Allow InPrivate Browsing' is set to 'Disabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Microsoft Edge\Allow InPrivate Browsing
```

## 18.9.41.3 Ensure 'Configure cookies' is set to 'Enabled: Block only 3rd-party cookies' or higher (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:
Block only 3rd-party cookies(or, if applicable for your environment, Enabled: Block
all cookies):

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Microsoft Edge\Configure cookies
```

## 18.9.41.4 Ensure 'Configure Password Manager' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Microsoft Edge\Configure Password Manager
```

## 18.9.41.5 Ensure 'Configure Pop-up Blocker' is set to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Microsoft Edge\Configure Pop-up Blocker
```

## 18.9.41.6 Ensure 'Configure search suggestions in Address bar' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Microsoft Edge\Configure search suggestions in Address bar
```

## 18.9.41.7 Ensure 'Configure SmartScreen Filter' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Microsoft Edge\Configure SmartScreen Filter
```

## 18.9.41.8 Ensure 'Prevent access to the about:flags page in Microsoft Edge' is set to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Microsoft Edge\Prevent access to the about:flags page in Microsoft Edge
```

## 18.9.41.9 Ensure 'Prevent bypassing SmartScreen prompts for files' is set to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Microsoft Edge\Prevent bypassing SmartScreen prompts for files
```

## 18.9.41.10 Ensure 'Prevent bypassing SmartScreen prompts for sites' is set to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Microsoft Edge\Prevent bypassing SmartScreen prompts for sites
```

## 18.9.41.11 Ensure 'Prevent using Localhost IP address for WebRTC' is set to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Microsoft Edge\Prevent using Localhost IP address for WebRTC
```

## 18.9.47.1 Ensure 'Prevent the usage of OneDrive for file storage' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following Group Policy setting
to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\OneDrive\Prevent the usage of OneDrive for file storage
```

Note: This Group Policy path may not exist by default. An additional Group Policy template
(SkyDrive.admx/adml) may be required - we strongly recommend you only use the version
included with the Microsoft Windows 10 Release 1607 & Server 2016 Administrative
Templates (or newer). Older versions of the templates had conflicting settings in different
template files for both OneDrive & SkyDrive, until it was cleaned up properly in the above
version.

## 18.9.52.2.2 Ensure 'Do not allow passwords to be saved' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following Group Policy setting
to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop Connection Client\Do not allow passwords to be saved
```

## 18.9.52.3.2.1 Ensure 'Allow users to connect remotely by using Remote Desktop Services' is set to 'Disabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop Session Host\Connections\Allow users to connect remotely by using Remote Desktop Services
```

## 18.9.52.3.3.1 Ensure 'Do not allow COM port redirection' is set to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop Session Host\Device and Resource Redirection\Do not allow COM port redirection
```

## 18.9.52.3.3.2 Ensure 'Do not allow drive redirection' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop Session Host\Device and Resource Redirection\Do not allow drive redirection
```

## 18.9.52.3.3.3 Ensure 'Do not allow LPT port redirection' is set to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop Session Host\Device and Resource Redirection\Do not allow LPT port redirection
```

## 18.9.52.3.3.4 Ensure 'Do not allow supported Plug and Play device redirection' is set to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop Session Host\Device and Resource Redirection\Do not allow supported Plug and Play device redirection
```

## 18.9.52.3.9.1 Ensure 'Always prompt for password upon connection' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop Session Host\Security\Always prompt for password upon connection
```

## 18.9.52.3.9.2 Ensure 'Require secure RPC communication' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop Session Host\Security\Require secure RPC communication
```

## 18.9.52.3.9.3 Ensure 'Set client connection encryption level' is set to 'Enabled: High Level' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:
High Level:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop Session Host\Security\Set client connection encryption level
```

## 18.9.52.3.10.1 Ensure 'Set time limit for active but idle Remote Desktop Services sessions' is set to 'Enabled: 15 minutes or less' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:
15 minutes or less:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop Session Host\Session Time Limits\Set time limit for active but idle Remote Desktop Services sessions
```

## 18.9.52.3.10.2 Ensure 'Set time limit for disconnected sessions' is set to 'Enabled: 1 minute' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:
1 minute:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop Session Host\Session Time Limits\Set time limit for disconnected sessions
```

## 18.9.52.3.11.1 Ensure 'Do not delete temp folders upon exit' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop Session Host\Temporary Folders\Do not delete temp folders upon exit
```

## 18.9.52.3.11.2 Ensure 'Do not use temporary folders per session' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop Session Host\Temporary Folders\Do not use temporary folders per session
```

## 18.9.53.1 Ensure 'Prevent downloading of enclosures' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\RSS Feeds\Prevent downloading of enclosures
```

## 18.9.54.2 Ensure 'Allow Cortana' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Search\Allow Cortana
```

Note: This Group Policy path does not exist by default. An updated Group Policy template
(Search.admx/adml) is required - it is included with the Microsoft Windows 10
Administrative Templates.

## 18.9.54.3 Ensure 'Allow Cortana above lock screen' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Search\Allow Cortana above lock screen
```

Note: This Group Policy path does not exist by default. An updated Group Policy template
(Search.admx/adml) is required - it is included with the Microsoft Windows 10 Release
1607 & Server 2016 Administrative Templates (or newer).

## 18.9.54.4 Ensure 'Allow indexing of encrypted files' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Search\Allow indexing of encrypted files
```

Note: This Group Policy path does not exist by default. An additional Group Policy template
(Search.admx/adml) is required - it is included with the Microsoft Windows Vista, 2008,
7/2008R2, 8/2012, 8.1/2012R2 and Windows 10 Administrative Templates.

## 18.9.54.5 Ensure 'Allow search and Cortana to use location' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Search\Allow search and Cortana to use location
```

Note: This Group Policy path does not exist by default. An updated Group Policy template
(Search.admx/adml) is required - it is included with the Microsoft Windows 10
Administrative Templates.

## 18.9.59.1 Ensure 'Turn off KMS Client Online AVS Validation' is set to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Software Protection Platform\Turn off KMS Client Online AVS Validation
```

Note: This Group Policy setting is provided by the Group Policy template
"avsvalidationgp.admx/adml" that is included with the Microsoft Windows 10
Administrative Templates.

## 18.9.61.1 Ensure 'Disable all apps from Windows Store' is set to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Store\Disable all apps from Windows Store
```

## 18.9.61.2 Ensure 'Turn off Automatic Download and Install of updates' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Store\Turn off Automatic Download and Install of updates
```

## 18.9.61.3 Ensure 'Turn off the offer to update to the latest version of Windows' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Store\Turn off the offer to update to the latest version of Windows
```

## 18.9.61.4 Ensure 'Turn off the Store application' is set to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Store\Turn off the Store application
```

## 18.9.69.3.1 Ensure 'Join Microsoft MAPS' is set to 'Disabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Defender\MAPS\Join Microsoft MAPS
```

## 18.9.69.8.1 Ensure 'Configure Watson events' is set to 'Disabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Defender\Reporting\Configure Watson events
```

Note: This Group Policy path does not exist by default. An updated Group Policy template
(WindowsDefender.admx/adml) is required - it is included with the Microsoft Windows 10
Release 1607 & Server 2016 Administrative Templates (or newer).

## 18.9.71.1 Ensure 'Enables or disables Windows Game Recording and Broadcasting' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Game Recording and Broadcasting\Enables or disables Windows Game Recording and Broadcasting
```

Note: This Group Policy path does not exist by default. An additional Group Policy template
(gamedvr.admx/adml) is required - it is included with the Microsoft Windows 10
Administrative Templates.

## 18.9.73.1 Ensure 'Allow suggested apps in Windows Ink Workspace' is set to 'Disabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Ink Workspace\Allow suggested apps in Windows Ink Workspace
```

Note: This Group Policy path does not exist by default. An updated Group Policy template
(WindowsInkWorkspace.admx/adml) is required - it is included with the Microsoft Windows
10 Release 1607 & Server 2016 Administrative Templates (or newer).

## 18.9.73.2 Ensure 'Allow Windows Ink Workspace' is set to 'Enabled: On, but disallow access above lock' OR 'Disabled' but not 'Enabled: On' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:
On, but disallow access above lock OR Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Ink Workspace\Allow Windows Ink Workspace
```

Note: This Group Policy path does not exist by default. An updated Group Policy template
(WindowsInkWorkspace.admx/adml) is required - it is included with the Microsoft Windows
10 Release 1607 & Server 2016 Administrative Templates (or newer).

## 18.9.74.1 Ensure 'Allow user control over installs' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Installer\Allow user control over installs
```

## 18.9.74.2 Ensure 'Always install with elevated privileges' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Installer\Always install with elevated privileges
```

## 18.9.74.3 Ensure 'Prevent Internet Explorer security prompt for Windows Installer scripts' is set to 'Disabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Installer\Prevent Internet Explorer security prompt for Windows Installer scripts
```

## 18.9.75.1 Ensure 'Sign-in last interactive user automatically after a system-initiated restart' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Logon Options\Sign-in last interactive user automatically after a system-initiated restart
```

## 18.9.84.1 Ensure 'Turn on PowerShell Script Block Logging' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following Group Policy setting
to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows PowerShell\Turn on PowerShell Script Block Logging
```

Note: This Group Policy path does not exist by default. A newer version of the
"powershellexecutionpolicy.admx/adml" Administrative Template is required - it is
included with the Microsoft Windows 10 Administrative Templates.

## 18.9.84.2 Ensure 'Turn on PowerShell Transcription' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following Group Policy setting
to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows PowerShell\Turn on PowerShell Transcription
```

Note: This Group Policy path does not exist by default. A newer version of the
"powershellexecutionpolicy.admx/adml" Administrative Template is required - it is
included with the Microsoft Windows 10 Administrative Templates.

## 18.9.86.1.1 Ensure 'Allow Basic authentication' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Remote Management (WinRM)\WinRM Client\Allow Basic authentication
```

## 18.9.86.1.2 Ensure 'Allow unencrypted traffic' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Remote Management (WinRM)\WinRM Client\Allow unencrypted traffic
```

## 18.9.86.1.3 Ensure 'Disallow Digest authentication' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Remote Management (WinRM)\WinRM Client\Disallow Digest authentication
```

## 18.9.86.2.1 Ensure 'Allow Basic authentication' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Remote Management (WinRM)\WinRM Service\Allow Basic authentication
```

## 18.9.86.2.2 Ensure 'Allow remote server management through WinRM' is set to 'Disabled' (Scored)

Level: L2

To implement the recommended configuration state, set the following Group Policy setting
to Disabled:

```text
Computer Configuration\Administrative Templates\Windows Components\Windows Remote Management (WinRM)\WinRM Service\Allow remote server management through WinRM
```

## 18.9.86.2.3 Ensure 'Allow unencrypted traffic' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Remote Management (WinRM)\WinRM Service\Allow unencrypted traffic
```

## 18.9.86.2.4 Ensure 'Disallow WinRM from storing RunAs credentials' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Remote Management (WinRM)\WinRM Service\Disallow WinRM from storing RunAs credentials
```

## 18.9.87.1 Ensure 'Allow Remote Shell Access' is set to 'Disabled' (Scored)

Level: L2

To implement the recommended configuration state, set the following Group Policy setting
to Disabled:

```text
Computer Configuration\Administrative Templates\Windows Components\Windows Remote Shell\Allow Remote Shell Access
```

## 18.9.90.1.1 Ensure 'Select when Feature Updates are received' is set to 'Enabled: Current Branch for Business, 180 days' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:
Current Branch for Business, 180 days:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Update\Defer Windows Updates\Select when Feature Updates are received
```

Note: This Group Policy path does not exist by default. An updated Group Policy template
(WindowsUpdate.admx/adml) is required - it is included with the Microsoft Windows 10
Release 1607 & Server 2016 Administrative Templates (or newer).

## 18.9.90.1.2 Ensure 'Select when Quality Updates are received' is set to 'Enabled: 0 days' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:0
days:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Update\Defer Windows Updates\Select when Quality Updates are received
```

Note: This Group Policy path does not exist by default. An updated Group Policy template
(WindowsUpdate.admx/adml) is required - it is included with the Microsoft Windows 10
Release 1607 & Server 2016 Administrative Templates (or newer).

## 18.9.90.2 Ensure 'Configure Automatic Updates' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Update\Configure Automatic Updates
```

## 18.9.90.3 Ensure 'Configure Automatic Updates: Scheduled install day' is set to '0 - Every day' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to 0 - Every
day:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Update\Configure Automatic Updates: Scheduled install day
```

## 18.9.90.4 Ensure 'No auto-restart with logged on users for scheduled automatic updates installations' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Update\No auto-restart with logged on users for scheduled automatic updates installations
```

## 19.1.3.1 Ensure 'Enable screen saver' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
User Configuration\Policies\Administrative Templates\Control Panel\Personalization\Enable screen saver
```

## 19.1.3.2 Ensure 'Force specific screen saver: Screen saver executable name' is set to 'Enabled: scrnsave.scr' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:
scrnsave.scr:

```text
User Configuration\Policies\Administrative Templates\Control Panel\Personalization\Force specific screen saver
```

## 19.1.3.3 Ensure 'Password protect the screen saver' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
User Configuration\Policies\Administrative Templates\Control Panel\Personalization\Password protect the screen saver
```

## 19.1.3.4 Ensure 'Screen saver timeout' is set to 'Enabled: 900 seconds or fewer, but not 0' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:
900 or fewer, but not 0:

```text
User Configuration\Policies\Administrative Templates\Control Panel\Personalization\Screen saver timeout
```

## 19.5.1.1 Ensure 'Turn off toast notifications on the lock screen' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
User Configuration\Policies\Administrative Templates\Start Menu and Taskbar\Notifications\Turn off toast notifications on the lock screen
```

## 19.6.5.1.1 Ensure 'Turn off Help Experience Improvement Program' is set to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
User Configuration\Policies\Administrative Templates\System\Internet Communication Management\Internet Communication Settings\Turn off Help Experience Improvement Program
```

## 19.7.4.1 Ensure 'Do not preserve zone information in file attachments' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
User Configuration\Policies\Administrative Templates\Windows Components\Attachment Manager\Do not preserve zone information in file attachments
```

## 19.7.4.2 Ensure 'Notify antivirus programs when opening attachments' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
User Configuration\Policies\Administrative Templates\Windows Components\Attachment Manager\Notify antivirus programs when opening attachments
```

## 19.7.7.1 Ensure 'Configure Windows spotlight on Lock Screen' is set to Disabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
User Configuration\Policies\Administrative Templates\Windows Components\Cloud Content\Configure Windows spotlight on Lock Screen
```

Note: This Group Policy path does not exist by default. An updated Group Policy template
(CloudContent.admx/adml) is required - it is included with the Microsoft Windows 10
Release 1607 & Server 2016 Administrative Templates (or newer).

## 19.7.7.2 Ensure 'Do not suggest third-party content in Windows spotlight' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
User Configuration\Policies\Administrative Templates\Windows Components\Cloud Content\Do not suggest third-party content in Windows spotlight
```

Note: This Group Policy path does not exist by default. An updated Group Policy template
(CloudContent.admx/adml) is required - it is included with the Microsoft Windows 10
Release 1607 & Server 2016 Administrative Templates (or newer).

## 19.7.7.3 Ensure 'Turn off all Windows spotlight features' is set to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
User Configuration\Policies\Administrative Templates\Windows Components\Cloud Content\Turn off all Windows spotlight features
```

Note: This Group Policy path does not exist by default. An updated Group Policy template
(CloudContent.admx/adml) is required - it is included with the Microsoft Windows 10
Release 1607 & Server 2016 Administrative Templates (or newer).

## 19.7.26.1 Ensure 'Prevent users from sharing files within their profile.' is set to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
User Configuration\Policies\Administrative Templates\Windows Components\Network Sharing\Prevent users from sharing files within their profile.
```

## 19.7.39.1 Ensure 'Always install with elevated privileges' is set to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
User Configuration\Policies\Administrative Templates\Windows Components\Windows Installer\Always install with elevated privileges
```

## 19.7.43.2.1 Ensure 'Prevent Codec Download' is set to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
User Configuration\Policies\Administrative Templates\Windows Components\Windows Media Player\Playback\Prevent Codec Download
```
