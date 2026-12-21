# Remediation steps - CIS Microsoft Windows Server 2012 R2 Benchmark v2.1.0 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1.1 Set 'Enforce password history' to '24 or more password(s)' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to 24 or
more password(s):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Account
Policies\Password Policy\Enforce password history
```

## 1.1.2 Set 'Maximum password age' to '60 or fewer days, but not 0' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to 60 or

```text
fewer days, but not 0:
 Computer Configuration\Policies\Windows Settings\Security Settings\Account
 Policies\Password Policy\Maximum password age
```

## 1.1.3 Set 'Minimum password age' to '1 or more day(s)' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to 1 or more
day(s):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Account
Policies\Password Policy\Minimum password age
```

## 1.1.4 Set 'Minimum password length' to '14 or more character(s)' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to 14 or
more character(s):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Account
Policies\Password Policy\Minimum password length
```

## 1.1.5 Set 'Password must meet complexity requirements' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Account
Policies\Password Policy\Password must meet complexity requirements
```

## 1.1.6 Set 'Store passwords using reversible encryption' to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Account
Policies\Password Policy\Store passwords using reversible encryption
```

## 1.2.1 Set 'Account lockout duration' to '15 or more minute(s)' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to 15 or
more minute(s):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Account
Policies\Account Lockout Policy\Account lockout duration
```

## 1.2.2 Set 'Account lockout threshold' to '10 or fewer invalid logon attempt(s), but not 0' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to 10 or
fewer invalid login attempt(s), but not 0:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Account
Policies\Account Lockout Policy\Account lockout threshold
```

## 1.2.3 Set 'Reset account lockout counter after' to '15 or more minute(s)' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to 15 or
more minute(s):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Account
Policies\Account Lockout Policy\Reset account lockout counter after
```

## 2.2.1 Set 'Access Credential Manager as a trusted caller' to 'No One' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to No One:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User
Rights Assignment\Access Credential Manager as a trusted caller
```

## 2.2.2 Configure 'Access this computer from the network' (Scored)

Level: L1

To establish the recommended configuration via GP, configure the following UI path:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User
Rights Assignment\Access this computer from the network
```

## 2.2.3 Set 'Act as part of the operating system' to 'No One' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to No One:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User
Rights Assignment\Act as part of the operating system
```

## 2.2.4 Set 'Add workstations to domain' to 'Administrators' (DC only) (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User
Rights Assignment\Add workstations to domain
```

## 2.2.5 Set 'Adjust memory quotas for a process' to 'Administrators, LOCAL SERVICE, NETWORK SERVICE' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to

```text
Administrators, LOCAL SERVICE, NETWORK SERVICE:
 Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User
 Rights Assignment\Adjust memory quotas for a process
```

## 2.2.6 Configure 'Allow log on locally' (Scored)

Level: L1

To establish the recommended configuration via GP, configure the following UI path:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User
Rights Assignment\Allow log on locally
```

## 2.2.7 Configure 'Allow log on through Remote Desktop Services' (Scored)

Level: L1

To establish the recommended configuration via GP, configure the following UI path:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User
Rights Assignment\Allow log on through Remote Desktop Services
```

## 2.2.8 Set 'Back up files and directories' to 'Administrators' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators.

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User
Rights Assignment\Back up files and directories
```

## 2.2.9 Set 'Change the system time' to 'Administrators, LOCAL SERVICE' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators, LOCAL SERVICE:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User
Rights Assignment\Change the system time
```

## 2.2.10 Set 'Change the time zone' to 'Administrators, LOCAL SERVICE' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators, LOCAL SERVICE:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User
Rights Assignment\Change the time zone
```

## 2.2.11 Set 'Create a pagefile' to 'Administrators' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to

```text
Administrators:
 Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User
 Rights Assignment\Create a pagefile
```

## 2.2.12 Set 'Create a token object' to 'No One' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to No One:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User
Rights Assignment\Create a token object
```

## 2.2.13 Set 'Create global objects' to 'Administrators, LOCAL SERVICE, NETWORK SERVICE, SERVICE' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators, LOCAL SERVICE, NETWORK SERVICE, SERVICE:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User
Rights Assignment\Create global objects
```

## 2.2.14 Set 'Create permanent shared objects' to 'No One' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to No One:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User
Rights Assignment\Create permanent shared objects
```

## 2.2.15 Configure 'Create symbolic links' (Scored)

Level: L1

To implement the recommended configuration state, configure the following UI path:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User
Rights Assignment\Create symbolic links
```

## 2.2.16 Set 'Debug programs' to 'Administrators' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User
Rights Assignment\Debug programs
```

## 2.2.17 Configure 'Deny access to this computer from the network' (Scored)

Level: L1

To establish the recommended configuration via GP, configure the following UI path:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User
Rights Assignment\Deny access to this computer from the network
```

## 2.2.18 Set 'Deny log on as a batch job' to include 'Guests' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
include Guests:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User
Rights Assignment\Deny log on as a batch job
```

## 2.2.19 Set 'Deny log on as a service' to include 'Guests' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
include Guests:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User
Rights Assignment\Deny log on as a service
```

## 2.2.20 Set 'Deny log on locally' to include 'Guests' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
include Guests:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User
Rights Assignment\Deny log on locally
```

## 2.2.21 Set 'Deny log on through Remote Desktop Services' to include 'Guests, Local account' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to include
Guests, Local account:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User
Rights Assignment\Deny log on through Remote Desktop Services
```

## 2.2.22 Configure 'Enable computer and user accounts to be trusted for delegation' (Scored)

Level: L1

To establish the recommended configuration via GP, configure the following UI path:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User
Rights Assignment\Enable computer and user accounts to be trusted for delegation
```

## 2.2.23 Set 'Force shutdown from a remote system' to 'Administrators' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User
Rights Assignment\Force shutdown from a remote system
```

## 2.2.24 Set 'Generate security audits' to 'LOCAL SERVICE, NETWORK SERVICE' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to LOCAL
SERVICE, NETWORK SERVICE:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User
Rights Assignment\Generate security audits
```

## 2.2.25 Configure 'Impersonate a client after authentication' (Scored)

Level: L1

To establish the recommended configuration via GP, configure the following UI path:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User
Rights Assignment\Impersonate a client after authentication
```

## 2.2.26 Set 'Increase scheduling priority' to 'Administrators' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User
Rights Assignment\Increase scheduling priority
```

## 2.2.27 Set 'Load and unload device drivers' to 'Administrators' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User
Rights Assignment\Load and unload device drivers
```

## 2.2.28 Set 'Lock pages in memory' to 'No One' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to No One:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User
Rights Assignment\Lock pages in memory
```

## 2.2.29 Configure 'Manage auditing and security log' (Scored)

Level: L1

To establish the recommended configuration via GP, configure the following UI path:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User
Rights Assignment\Manage auditing and security log
```

## 2.2.30 Set 'Modify an object label' to 'No One' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to No One:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User
Rights Assignment\Modify an object label
```

## 2.2.31 Set 'Modify firmware environment values' to 'Administrators' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User
Rights Assignment\Modify firmware environment values
```

## 2.2.32 Set 'Perform volume maintenance tasks' to 'Administrators' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User
Rights Assignment\Perform volume maintenance tasks
```

## 2.2.33 Set 'Profile single process' to 'Administrators' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User
Rights Assignment\Profile single process
```

## 2.2.34 Set 'Profile system performance' to 'Administrators, NT SERVICE\WdiServiceHost' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators, NT SERVICE\WdiServiceHost:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User
Rights Assignment\Profile system performance
```

## 2.2.35 Set 'Replace a process level token' to 'LOCAL SERVICE, NETWORK SERVICE' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to LOCAL
SERVICE, NETWORK SERVICE:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User
Rights Assignment\Replace a process level token
```

## 2.2.36 Set 'Restore files and directories' to 'Administrators' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User
Rights Assignment\Restore files and directories
```

## 2.2.37 Set 'Shut down the system' to 'Administrators' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User
Rights Assignment\Shut down the system
```

## 2.2.38 Set 'Synchronize directory service data' to 'No One' (DC only) (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to No One:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User
Rights Assignment\Synchronize directory service data
```

## 2.2.39 Set 'Take ownership of files or other objects' to 'Administrators' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User
Rights Assignment\Take ownership of files or other objects
```

## 2.3.1.1 Set 'Accounts: Administrator account status' to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Accounts: Administrator account status
```

## 2.3.1.2 Set 'Accounts: Block Microsoft accounts' to 'Users can't add or log on with Microsoft accounts' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Users
can't add or log on with Microsoft accounts:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Accounts: Block Microsoft accounts
```

## 2.3.1.3 Set 'Accounts: Guest account status' to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Accounts: Guest account status
```

## 2.3.1.4 Set 'Accounts: Limit local account use of blank passwords to console logon only' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Accounts: Limit local account use of blank passwords to
console logon only
```

## 2.3.1.5 Configure 'Accounts: Rename administrator account' (Scored)

Level: L1

To establish the recommended configuration via GP, configure the following UI path:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Accounts: Rename administrator account
```

## 2.3.1.6 Configure 'Accounts: Rename guest account' (Scored)

Level: L1

To establish the recommended configuration via GP, configure the following UI path:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Accounts: Rename guest account
```

## 2.3.2.1 Set 'Audit: Force audit policy subcategory settings (Windows Vista or later) to override audit policy category settings' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Audit: Force audit policy subcategory settings (Windows
Vista or later) to override audit policy category settings
```

## 2.3.2.2 Set 'Audit: Shut down system immediately if unable to log security audits' to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Audit: Shut down system immediately if unable to log
security audits
```

## 2.3.4.1 Set 'Devices: Allowed to format and eject removable media' to 'Administrators' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Devices: Allowed to format and eject removable media
```

## 2.3.4.2 Set 'Devices: Prevent users from installing printer drivers' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Devices: Prevent users from installing printer drivers
```

## 2.3.5.1 Set 'Domain controller: Allow server operators to schedule tasks' to 'Disabled' (DC only) (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Domain controller: Allow server operators to schedule tasks
```

## 2.3.5.2 Set 'Domain controller: LDAP server signing requirements' to 'Require signing' (DC only) (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Require
signing:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Domain controller: LDAP server signing requirements
```

## 2.3.5.3 Set 'Domain controller: Refuse machine account password changes' to 'Disabled' (DC only) (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Domain controller: Refuse machine account password changes
```

## 2.3.6.1 Set 'Domain member: Digitally encrypt or sign secure channel data (always)' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Domain member: Digitally encrypt or sign secure channel data (always)
```

## 2.3.6.2 Set 'Domain member: Digitally encrypt secure channel data (when possible)' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Domain member: Digitally encrypt secure channel data (when
possible)
```

## 2.3.6.3 Set 'Domain member: Digitally sign secure channel data (when possible)' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Domain member: Digitally sign secure channel data (when
possible)
```

## 2.3.6.4 Set 'Domain member: Disable machine account password changes' to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Domain member: Disable machine account password changes
```

## 2.3.6.5 Set 'Domain member: Maximum machine account password age' to '30 or fewer days, but not 0' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to 30 or
fewer days, but not 0:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Domain member: Maximum machine account password age
```

## 2.3.6.6 Set 'Domain member: Require strong (Windows 2000 or later) session key' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Domain member: Require strong (Windows 2000 or later)
session key
```

## 2.3.7.1 Set 'Interactive logon: Do not display last user name' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Interactive logon: Do not display last user name
```

## 2.3.7.2 Set 'Interactive logon: Do not require CTRL+ALT+DEL' to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Interactive logon: Do not require CTRL+ALT+DEL
```

## 2.3.7.3 Set 'Interactive logon: Machine inactivity limit' to '900 or fewer second(s), but not 0' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to 900 or
fewer seconds, but not 0:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Interactive logon: Machine inactivity limit
```

## 2.3.7.4 Configure 'Interactive logon: Message text for users attempting to log on' (Scored)

Level: L1

To establish the recommended configuration via GP, configure the following UI path to a
value that is consistent with the security and operational requirements of your
organization:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Interactive logon: Message text for users attempting to log
on
```

## 2.3.7.5 Configure 'Interactive logon: Message title for users attempting to log on' (Scored)

Level: L1

To establish the recommended configuration via GP, configure the following UI path to a
value that is consistent with the security and operational requirements of your
organization:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Interactive logon: Message title for users attempting to log
on
```

## 2.3.7.6 Set 'Interactive logon: Number of previous logons to cache (in case domain controller is not available)' to '4 or fewer logon(s)' (MS only) (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to 4 or
fewer logon(s):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Interactive logon: Number of previous logons to cache (in
case domain controller is not available)
```

## 2.3.7.7 Set 'Interactive logon: Prompt user to change password before expiration' to 'between 5 and 14 days' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to a
value between 5 and 14 days:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Interactive logon: Prompt user to change password before
expiration
```

## 2.3.7.8 Set 'Interactive logon: Require Domain Controller Authentication to unlock workstation' to 'Enabled' (MS only) (Scored)

Level: L1

To implement the recommended configuration via GP, set the following UI path
to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Interactive logon: Require Domain Controller Authentication
to unlock workstation
```

## 2.3.7.9 Set 'Interactive logon: Smart card removal behavior' to 'Lock Workstation' or higher (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Lock
Workstation (or, if applicable for your environment, Force Logoff or Disconnect if a
Remote Desktop Services session):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Interactive logon: Smart card removal behavior
```

## 2.3.8.1 Set 'Microsoft network client: Digitally sign communications (always)' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Microsoft network client: Digitally sign communications
(always)
```

## 2.3.8.2 Set 'Microsoft network client: Digitally sign communications (if server agrees)' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Microsoft network client: Digitally sign communications (if
server agrees)
```

## 2.3.8.3 Set 'Microsoft network client: Send unencrypted password to third-party SMB servers' to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Microsoft network client: Send unencrypted password to
third-party SMB servers
```

## 2.3.9.1 Set 'Microsoft network server: Amount of idle time required before suspending session' to '15 or fewer minute(s), but not 0' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to 15 or
fewer minute(s), but not 0:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Microsoft network server: Amount of idle time required
before suspending session
```

## 2.3.9.2 Set 'Microsoft network server: Digitally sign communications (always)' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Microsoft network server: Digitally sign communications
(always)
```

## 2.3.9.3 Set 'Microsoft network server: Digitally sign communications (if client agrees)' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Microsoft network server: Digitally sign communications (if
client agrees)
```

## 2.3.9.4 Set 'Microsoft network server: Disconnect clients when logon hours expire' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Microsoft network server: Disconnect clients when logon
hours expire
```

## 2.3.9.5 Set 'Microsoft network server: Server SPN target name validation level' to 'Accept if provided by client' or higher (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Accept if
provided by client (configuring to Required from client also conforms with the
benchmark):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Microsoft network server: Server SPN target name validation
level
```

## 2.3.10.1 Set 'Network access: Allow anonymous SID/Name translation' to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Network access: Allow anonymous SID/Name translation
```

## 2.3.10.2 Set 'Network access: Do not allow anonymous enumeration of SAM accounts' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Network access: Do not allow anonymous enumeration of SAM
accounts
```

## 2.3.10.3 Set 'Network access: Do not allow anonymous enumeration of SAM accounts and shares' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Network access: Do not allow anonymous enumeration of SAM
accounts and shares
```

## 2.3.10.4 Set 'Network access: Do not allow storage of passwords and credentials for network authentication' to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Network access: Do not allow storage of passwords and
credentials for network authentication
```

## 2.3.10.5 Set 'Network access: Let Everyone permissions apply to anonymous users' to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Network access: Let Everyone permissions apply to anonymous
users
```

## 2.3.10.6 Configure 'Network access: Named Pipes that can be accessed anonymously' (Scored)

Level: L1

To establish the recommended configuration via GP, configure the following UI path:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Network access: Named Pipes that can be accessed anonymously
```

## 2.3.10.7 Set 'Network access: Remotely accessible registry paths' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to

```text
System\CurrentControlSet\Control\ProductOptions System\CurrentControlSet\Control\Server Applications
Software\Microsoft\Windows NT\CurrentVersion:
 Computer Configuration\Policies\Windows Settings\Security Settings\Local
 Policies\Security Options\Network access: Remotely accessible registry paths
```

## 2.3.10.8 Set 'Network access: Remotely accessible registry paths and sub-paths' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to System\CurrentControlSet\Control\Print\Printers

```text
System\CurrentControlSet\Services\Eventlog
Software\Microsoft\OLAP Server
Software\Microsoft\Windows NT\CurrentVersion\Print
Software\Microsoft\Windows NT\CurrentVersion\Windows System\CurrentControlSet\Control\ContentIndex System\CurrentControlSet\Control\Terminal Server System\CurrentControlSet\Control\Terminal Server\UserConfig System\CurrentControlSet\Control\Terminal Server\DefaultUserConfiguration Software\Microsoft\Windows NT\CurrentVersion\Perflib System\CurrentControlSet\Services\SysmonLog:
 Computer Configuration\Policies\Windows Settings\Security Settings\Local
 Policies\Security Options\Network access: Remotely accessible registry paths and sub-
 paths
```

When a server holds the Active Directory Certificate Services Role with Certification
Authority Role Service, the above list should also
include: System\CurrentControlSet\Services\CertSvc.
When a server has the WINS Server Feature installed, the above list should also include:

```text
System\CurrentControlSet\Services\WINS
```

## 2.3.10.9 Set 'Network access: Restrict anonymous access to Named Pipes and Shares' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Network access: Restrict anonymous access to Named Pipes and
Shares
```

## 2.3.10.10 Set 'Network access: Shares that can be accessed anonymously' to 'None' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to \<blank\>
(i.e. None):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Network access: Shares that can be accessed anonymously
```

## 2.3.10.11 Set 'Network access: Sharing and security model for local accounts' to 'Classic - local users authenticate as themselves' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Classic -
local users authenticate as themselves:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Network access: Sharing and security model for local
accounts
```

## 2.3.11.1 Set 'Network security: Allow Local System to use computer identity for NTLM' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Network security: Allow Local System to use computer
identity for NTLM
```

## 2.3.11.2 Set 'Network security: Allow LocalSystem NULL session fallback' to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Network security: Allow LocalSystem NULL session fallback
```

## 2.3.11.3 Set 'Network Security: Allow PKU2U authentication requests to this computer to use online identities' to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Network Security: Allow PKU2U authentication requests to
this computer to use online identities
```

## 2.3.11.4 Set 'Network Security: Configure encryption types allowed for Kerberos' to 'RC4_HMAC_MD5, AES128_HMAC_SHA1, AES256_HMAC_SHA1, Future encryption types' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
RC4_HMAC_MD5, AES128_HMAC_SHA1, AES256_HMAC_SHA1, Future encryption types:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Network Security: Configure encryption types allowed for
Kerberos
```

## 2.3.11.5 Set 'Network security: Do not store LAN Manager hash value on next password change' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Network security: Do not store LAN Manager hash value on
next password change
```

## 2.3.11.6 Set 'Network security: Force logoff when logon hours expire' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled.

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Network security: Force logoff when logon hours expire
```

## 2.3.11.7 Set 'Network security: LAN Manager authentication level' to 'Send NTLMv2 response only. Refuse LM & NTLM' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to: Send
NTLMv2 response only. Refuse LM & NTLM:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Network security: LAN Manager authentication level
```

## 2.3.11.8 Set 'Network security: LDAP client signing requirements' to 'Negotiate signing or higher' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Negotiate
signing or higher:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Network security: LDAP client signing requirements
```

## 2.3.11.9 Set 'Network security: Minimum session security for NTLM SSP based (including secure RPC) clients' to 'Require NTLMv2 session security, Require 128-bit encryption' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Require
NTLMv2 session security, Require 128-bit encryption:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Network security: Minimum session security for NTLM SSP
based (including secure RPC) clients
```

## 2.3.11.10 Set 'Network security: Minimum session security for NTLM SSP based (including secure RPC) servers' to 'Require NTLMv2 session security, Require 128-bit encryption' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Require NTLMv2 session security, Require 128-bit encryption:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Network security: Minimum session security for NTLM SSP
based (including secure RPC) servers
```

## 2.3.12.1 Set 'Recovery console: Allow automatic administrative logon' to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Recovery console: Allow automatic administrative logon
```

## 2.3.12.2 Set 'Recovery console: Allow floppy copy and access to all drives and all folders' to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Recovery console: Allow floppy copy and access to all drives
and all folders
```

## 2.3.13.1 Set 'Shutdown: Allow system to be shut down without having to log on' to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\Shutdown: Allow system to be shut down without having to log
on
```

## 2.3.15.1 Set 'System objects: Require case insensitivity for non- Windows subsystems' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\System objects: Require case insensitivity for non-Windows subsystems
```

## 2.3.15.2 Set 'System objects: Strengthen default permissions of internal system objects (e.g. Symbolic Links)' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\System objects: Strengthen default permissions of internal
system objects (e.g. Symbolic Links)
```

## 2.3.17.1 Set 'User Account Control: Admin Approval Mode for the Built-in Administrator account' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\User Account Control: Admin Approval Mode for the Built-in Administrator account
```

## 2.3.17.2 Set 'User Account Control: Allow UIAccess applications to prompt for elevation without using the secure desktop' to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\User Account Control: Allow UIAccess applications to prompt
for elevation without using the secure desktop
```

## 2.3.17.3 Set 'User Account Control: Behavior of the elevation prompt for administrators in Admin Approval Mode' to 'Prompt for consent on the secure desktop' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Prompt
for consent on the secure desktop:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\User Account Control: Behavior of the elevation prompt for administrators in Admin Approval Mode
```

## 2.3.17.4 Set 'User Account Control: Behavior of the elevation prompt for standard users' to 'Automatically deny elevation requests' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to

```text
Automatically deny elevation requests:
 Computer Configuration\Policies\Windows Settings\Security Settings\Local
 Policies\Security Options\User Account Control: Behavior of the elevation prompt for
 standard users
```

## 2.3.17.5 Set 'User Account Control: Detect application installations and prompt for elevation' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\User Account Control: Detect application installations and
prompt for elevation
```

## 2.3.17.6 Set 'User Account Control: Only elevate UIAccess applications that are installed in secure locations' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\User Account Control: Only elevate UIAccess applications
that are installed in secure locations
```

## 2.3.17.7 Set 'User Account Control: Run all administrators in Admin Approval Mode' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\User Account Control: Run all administrators in Admin
Approval Mode
```

## 2.3.17.8 Set 'User Account Control: Switch to the secure desktop when prompting for elevation' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\User Account Control: Switch to the secure desktop when
prompting for elevation
```

## 2.3.17.9 Set 'User Account Control: Virtualize file and registry write failures to per-user locations' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local
Policies\Security Options\User Account Control: Virtualize file and registry write
failures to per-user locations
```

## 9.1.1 Set 'Windows Firewall: Domain: Firewall state' to 'On (recommended)' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to On
(recommended):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall
with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Domain Profile\Firewall state
```

## 9.1.2 Set 'Windows Firewall: Domain: Inbound connections' to 'Block (default)' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Block
(default):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall
with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Domain Profile\Inbound connections
```

## 9.1.3 Set 'Windows Firewall: Domain: Outbound connections' to 'Allow (default)' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Allow
(default):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall
with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Domain Profile\Outbound connections
```

## 9.1.4 Set 'Windows Firewall: Domain: Settings: Display a notification' to 'Yes' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Yes:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall
with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Domain Profile\Settings Customize\Display a notification
```

## 9.1.5 Set 'Windows Firewall: Domain: Settings: Allow unicast response' to 'No' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to No:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall
with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Domain Profile\Settings Customize\Allow unicast response
```

## 9.1.6 Set 'Windows Firewall: Domain: Settings: Apply local firewall rules' to 'Yes (default)' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Yes
(default):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall
with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Domain Profile\Settings Customize\Apply local firewall rules
```

## 9.1.7 Set 'Windows Firewall: Domain: Settings: Apply local connection security rules' to 'Yes (default)' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Yes
(default):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall
with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Domain Profile\Settings Customize\Apply local connection security rules
```

## 9.1.8 Set 'Windows Firewall: Domain: Logging: Name' to '%SYSTEMROOT%\System32\logfiles\firewall\domainfw.log' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
%SYSTEMROOT%\System32\logfiles\firewall\domainfw.log:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall
with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Domain Profile\Logging Customize\Name
```

## 9.1.9 Set 'Windows Firewall: Domain: Logging: Size limit (KB)' to '16,384 KB or greater' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to 16,384 KB
or greater:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall
with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Domain Profile\Logging Customize\Size limit (KB)
```

## 9.1.10 Set 'Windows Firewall: Domain: Logging: Log dropped packets' to 'Yes' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Yes:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall
with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Domain Profile\Logging Customize\Log dropped packets
```

## 9.1.11 Set 'Windows Firewall: Domain: Logging: Log successful connections' to 'Yes' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Yes:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall
with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Domain Profile\Logging Customize\Log successful connections
```

## 9.2.1 Set 'Windows Firewall: Private: Firewall state' to 'On (recommended)' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to On
(recommended):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall
with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Private Profile\Firewall state
```

## 9.2.2 Set 'Windows Firewall: Private: Inbound connections' to 'Block (default)' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Block
(default):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall
with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Private Profile\Inbound connections
```

## 9.2.3 Set 'Windows Firewall: Private: Outbound connections' to 'Allow (default)' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Allow
(default):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall
with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Private Profile\Outbound connections
```

## 9.2.4 Set 'Windows Firewall: Private: Settings: Display a notification' to 'Yes' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Yes:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall
with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Private Profile\Settings Customize\Display a notification
```

## 9.2.5 Set 'Windows Firewall: Private: Settings: Allow unicast response' to 'No' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to No:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall
with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Private Profile\Settings Customize\Allow unicast response
```

## 9.2.6 Set 'Windows Firewall: Private: Settings: Apply local firewall rules' to 'Yes (default)' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Yes
(default):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall
with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Private Profile\Settings Customize\Apply local firewall rules
```

## 9.2.7 Set 'Windows Firewall: Private: Settings: Apply local connection security rules' to 'Yes (default)' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Yes
(default):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall
with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Private Profile\Settings Customize\Apply local connection security rules
```

## 9.2.8 Set 'Windows Firewall: Private: Logging: Name' to '%SYSTEMROOT%\System32\logfiles\firewall\privatefw.log' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
%SYSTEMROOT%\System32\logfiles\firewall\privatefw.log:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall
with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Private Profile\Logging Customize\Name
```

## 9.2.9 Set 'Windows Firewall: Private: Logging: Size limit (KB)' to '16,384 KB or greater' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to 16,384 KB
or greater:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall
with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Private Profile\Logging Customize\Size limit (KB)
```

## 9.2.10 Set 'Windows Firewall: Private: Logging: Log dropped packets' to 'Yes' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Yes:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall
with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Private Profile\Logging Customize\Log dropped packets
```

## 9.2.11 Set 'Windows Firewall: Private: Logging: Log successful connections' to 'Yes' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Yes:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall
with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Private Profile\Logging Customize\Log successful connections
```

## 9.3.1 Set 'Windows Firewall: Public: Firewall state' to 'On (recommended)' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to On

```text
(recommended):
 Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall
 with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall
 Properties\Public Profile\Firewall state
```

## 9.3.2 Set 'Windows Firewall: Public: Inbound connections' to 'Block (default)' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Block
(default):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall
with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Public Profile\Inbound connections
```

## 9.3.3 Set 'Windows Firewall: Public: Outbound connections' to 'Allow (default)' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Allow
(default):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall
with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Public Profile\Outbound connections
```

## 9.3.4 Set 'Windows Firewall: Public: Display a notification' to 'Yes' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Yes:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall
with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Public Profile\Settings Customize\Display a notification
```

## 9.3.5 Set 'Windows Firewall: Public: Allow unicast response' to 'No' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to No:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall
with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Public Profile\Settings Customize\Allow unicast response
```

## 9.3.6 Set 'Windows Firewall: Public: Apply local firewall rules' to 'Yes (default)' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Yes
(default):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall
with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Public Profile\Settings Customize\Apply local firewall rules
```

## 9.3.7 Set 'Windows Firewall: Public: Apply local connection security rules' to 'No' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to No:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall
with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Public Profile\Settings Customize\Apply local connection security rules
```

## 9.3.8 Set 'Windows Firewall: Public: Logging: Name' to '%SYSTEMROOT%\System32\logfiles\firewall\publicfw.log' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
%SYSTEMROOT%\System32\logfiles\firewall\publicfw.log:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall
with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Public Profile\Logging Customize\Name
```

## 9.3.9 Set 'Windows Firewall: Public: Logging: Size limit (KB)' to '16,384 KB or greater' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to 16,384 KB
or greater:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall
with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Public Profile\Logging Customize\Size limit (KB)
```

## 9.3.10 Set 'Windows Firewall: Public: Logging: Log dropped packets' to 'Yes' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Yes:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall
with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Public Profile\Logging Customize\Log dropped packets
```

## 9.3.11 Set 'Windows Firewall: Public: Logging: Log successful connections' to 'Yes' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Yes:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall
with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Public Profile\Logging Customize\Log successful connections
```

## 17.1.1 Set 'Audit Credential Validation' to 'Success and Failure' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Success
and Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit
Policy Configuration\Audit Policies\Account Logon\Audit Credential Validation
```

## 17.2.1 Set 'Audit Application Group Management' to 'Success and Failure' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Success
and Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit
Policy Configuration\Audit Policies\Account Management\Audit Application Group
Management
```

## 17.2.2 Set 'Audit Computer Account Management' to 'Success and Failure' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Success
and Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit
Policy Configuration\Audit Policies\Account Management\Audit Computer Account
Management
```

## 17.2.3 Set 'Audit Distribution Group Management' to 'Success and Failure' (DC only) (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Success
and Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit
Policy Configuration\Audit Policies\Account Management\Audit Distribution Group
Management
```

## 17.2.4 Set 'Audit Other Account Management Events' to 'Success and Failure' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Success
and Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit
Policy Configuration\Audit Policies\Account Management\Audit Other Account Management
Events
```

## 17.2.5 Set 'Audit Security Group Management' to 'Success and Failure' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Success
and Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit
Policy Configuration\Audit Policies\Account Management\Audit Security Group Management
```

## 17.2.6 Set 'Audit User Account Management' to 'Success and Failure' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Success
and Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit
Policy Configuration\Audit Policies\Account Management\Audit User Account Management
```

## 17.3.1 Set 'Audit Process Creation' to 'Success' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Success:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit
Policy Configuration\Audit Policies\Detailed Tracking\Audit Process Creation
```

## 17.4.1 Set 'Audit Directory Service Access' to 'Success and Failure' (DC only) (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Success
and Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit
Policy Configuration\Audit Policies\DS Access\Audit Directory Service Access
```

## 17.4.2 Set 'Audit Directory Service Changes' to 'Success and Failure' (DC only) (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Success
and Failure.

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit
Policy Configuration\Audit Policies\DS Access\Audit Directory Service Changes
```

## 17.5.1 Set 'Audit Account Lockout' to 'Success' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Success:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit
Policy Configuration\Audit Policies\Logon/Logoff\Audit Account Lockout
```

## 17.5.2 Set 'Audit Logoff' to 'Success' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Success:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit
Policy Configuration\Audit Policies\Logon/Logoff\Audit Logoff
```

## 17.5.3 Set 'Audit Logon' to 'Success and Failure' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Success
and Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit
Policy Configuration\Audit Policies\Logon/Logoff\Audit Logon
```

## 17.5.4 Set 'Audit Other Logon/Logoff Events' to 'Success and Failure' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Success
and Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit
Policy Configuration\Audit Policies\Logon/Logoff\Audit Other Logon/Logoff Events
```

## 17.5.5 Set 'Audit Special Logon' to 'Success' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Success:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit
Policy Configuration\Audit Policies\Logon/Logoff\Audit Special Logon
```

## 17.6.1 Set 'Audit Removable Storage' to 'Success and Failure' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Success
and Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit
Policy Configuration\Audit Policies\Object Access\Audit Removable Storage
```

## 17.7.1 Set 'Audit Audit Policy Change' to 'Success and Failure' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Success
and Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit
Policy Configuration\Audit Policies\Policy Change\Audit Audit Policy Change
```

## 17.7.2 Set 'Audit Authentication Policy Change' to 'Success' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Success:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit
Policy Configuration\Audit Policies\Policy Change\Audit Authentication Policy Change
```

## 17.8.1 Set 'Audit Sensitive Privilege Use' to 'Success and Failure' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Success
and Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit
Policy Configuration\Audit Policies\Privilege Use\Audit Sensitive Privilege Use
```

## 17.9.1 Set 'Audit IPsec Driver' to 'Success and Failure' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Success
and Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit
Policy Configuration\Audit Policies\System\Audit IPsec Driver
```

## 17.9.2 Set 'Audit Other System Events' to 'Success and Failure' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Success
and Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit
Policy Configuration\Audit Policies\System\Audit Other System Events
```

## 17.9.3 Set 'Audit Security State Change' to 'Success and Failure' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Success
and Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit
Policy Configuration\Audit Policies\System\Audit Security State Change
```

## 17.9.4 Set 'Audit Security System Extension' to 'Success and Failure' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Success
and Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit
Policy Configuration\Audit Policies\System\Audit Security System Extension
```

## 17.9.5 Set 'Audit System Integrity' to 'Success and Failure' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Success

```text
and Failure:
 Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit
 Policy Configuration\Audit Policies\System\Audit System Integrity
```

## 18.1.1.1 Set 'Prevent enabling lock screen camera' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Control
Panel\Personalization\Prevent enabling lock screen camera
```

## 18.1.1.2 Set 'Prevent enabling lock screen slide show' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
 Computer Configuration\Policies\Administrative Templates\Control Panel\Personalization\Prevent enabling lock screen slide show
```

## 18.2.1 Ensure LAPS AdmPwd GPO Extension / CSE is installed (MS only) (Scored)

Level: L1

In order to utilize LAPS, a minor Active Directory Schema update is required, and a Group
Policy Client Side Extension (CSE) must be installed on each managed computer. When
LAPS is installed, the file  AdmPwd.dll must be present in the following location and
registered in Windows (the LAPS AdmPwd GPO Extension / CSE installation does this for
you):

```text
C:\Program Files\LAPS\CSE\AdmPwd.dll
```

## 18.2.2 Set 'Do not allow password expiration time longer than required by policy' to 'Enabled' (MS only) (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\LAPS\Enable Local Admin
Password Management
```

Note: This Group Policy path does not exist by default. An additional Group Policy template
(AdmPwd.admx/adml) is required - it is included with Microsoft Local Administrator
Password Solution (LAPS).

## 18.2.3 Set 'Enable Local Admin Password Management' to 'Enabled' (MS only) (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\LAPS\Enable Local Admin
Password Management
```

Note: This Group Policy path does not exist by default. An additional Group Policy template
(AdmPwd.admx/adml) is required - it is included with Microsoft Local Administrator
Password Solution (LAPS).

## 18.2.4 Set 'Password Settings: Password Complexity' to 'Enabled: Large letters + small letters + numbers + special characters' (MS only) (Scored)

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

## 18.2.5 Set 'Password Settings: Password Length' to 'Enabled: 15 or more' (MS only) (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled,
and configure the Password Length option to 15 or more:

```text
Computer Configuration\Policies\Administrative Templates\LAPS\Password Settings
```

Note: This Group Policy path does not exist by default. An additional Group Policy template
(AdmPwd.admx/adml) is required - it is included with Microsoft Local Administrator
Password Solution (LAPS).

## 18.2.6 Set 'Password Settings: Password Age (Days)' to 'Enabled: 30 or fewer' (MS only) (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled,
and configure the Password Age (Days) option to 30 or fewer:

```text
Computer Configuration\Policies\Administrative Templates\LAPS\Password Settings
```

Note: This Group Policy path does not exist by default. An additional Group Policy template
(AdmPwd.admx/adml) is required - it is included with Microsoft Local Administrator
Password Solution (LAPS).

## 18.3.1 Set 'MSS: (AutoAdminLogon) Enable Automatic Logon (not recommended)' to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\MSS (Legacy)\MSS:
(AutoAdminLogon) Enable Automatic Logon (not recommended)
```

Note: This Group Policy path does not exist by default. An additional Group Policy template
(MSS-legacy.admx/adml) is required - it is included with Microsoft Security Compliance
Manager (SCM).

## 18.3.2 Set 'MSS: (DisableIPSourceRouting IPv6) IP source routing protection level (protects against packet spoofing)' to 'Enabled: Highest protection, source routing is completely disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:
Highest protection, source routing is completely disabled:

```text
Computer Configuration\Policies\Administrative Templates\MSS (Legacy)\MSS: (DisableIPSourceRouting IPv6) IP source routing protection level (protects against
packet spoofing)
```

Note: This Group Policy path does not exist by default. An additional Group Policy template
(MSS-legacy.admx/adml) is required - it is included with Microsoft Security Compliance
Manager (SCM).

## 18.3.3 Set 'MSS: (DisableIPSourceRouting) IP source routing protection level (protects against packet spoofing)' to 'Enabled: Highest protection, source routing is completely disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:
Highest protection, source routing is completely disabled:

```text
Computer Configuration\Policies\Administrative Templates\MSS (Legacy)\MSS: (DisableIPSourceRouting) IP source routing protection level (protects against packet
spoofing)
```

Note: This Group Policy path does not exist by default. An additional Group Policy template
(MSS-legacy.admx/adml) is required - it is included with Microsoft Security Compliance
Manager (SCM).

## 18.3.4 Set 'MSS: (EnableICMPRedirect) Allow ICMP redirects to override OSPF generated routes' to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\MSS (Legacy)\MSS: (EnableICMPRedirect) Allow ICMP redirects to override OSPF generated routes
```

Note: This Group Policy path does not exist by default. An additional Group Policy template
(MSS-legacy.admx/adml) is required - it is included with Microsoft Security Compliance
Manager (SCM).

## 18.3.5 Set 'MSS: (KeepAliveTime) How often keep-alive packets are sent in milliseconds' to 'Enabled: 300,000 or 5 minutes (recommended)' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:
300,000 or 5 minutes (recommended):

```text
Computer Configuration\Policies\Administrative Templates\MSS (Legacy)\MSS:
(KeepAliveTime) How often keep-alive packets are sent in milliseconds
```

Note: This Group Policy path does not exist by default. An additional Group Policy template
(MSS-legacy.admx/adml) is required - it is included with Microsoft Security Compliance
Manager (SCM).

## 18.3.6 Set 'MSS: (NoNameReleaseOnDemand) Allow the computer to ignore NetBIOS name release requests except from WINS servers' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\MSS (Legacy)\MSS: (NoNameReleaseOnDemand) Allow the computer to ignore NetBIOS name release requests
except from WINS servers
```

Note: This Group Policy path does not exist by default. An additional Group Policy template
(MSS-legacy.admx/adml) is required - it is included with Microsoft Security Compliance
Manager (SCM).

## 18.3.7 Set 'MSS: (PerformRouterDiscovery) Allow IRDP to detect and configure Default Gateway addresses (could lead to DoS)' to 'Disabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\MSS (Legacy)\MSS: (PerformRouterDiscovery) Allow IRDP to detect and configure Default Gateway addresses
(could lead to DoS)
```

Note: This Group Policy path does not exist by default. An additional Group Policy template
(MSS-legacy.admx/adml) is required - it is included with Microsoft Security Compliance
Manager (SCM).

## 18.3.8 Set 'MSS: (SafeDllSearchMode) Enable Safe DLL search mode (recommended)' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\MSS (Legacy)\MSS:
(SafeDllSearchMode) Enable Safe DLL search mode (recommended)
```

Note: This Group Policy path does not exist by default. An additional Group Policy template
(MSS-legacy.admx/adml) is required - it is included with Microsoft Security Compliance
Manager (SCM).

## 18.3.9 Set 'MSS: (ScreenSaverGracePeriod) The time in seconds before the screen saver grace period expires (0 recommended)' to 'Enabled: 5 or fewer seconds' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:
5 or fewer seconds:

```text
Computer Configuration\Policies\Administrative Templates\MSS (Legacy)\MSS: (ScreenSaverGracePeriod) The time in seconds before the screen saver grace period
expires (0 recommended)
```

Note: This Group Policy path does not exist by default. An additional Group Policy template
(MSS-legacy.admx/adml) is required - it is included with Microsoft Security Compliance
Manager (SCM).

## 18.3.10 Set 'MSS: (TcpMaxDataRetransmissions IPv6) How many times unacknowledged data is retransmitted' to 'Enabled: 3' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:
3:

```text
Computer Configuration\Policies\Administrative Templates\MSS (Legacy)\MSS:(TcpMaxDataRetransmissions IPv6) How many times unacknowledged data is retransmitted
```

Note: This Group Policy path does not exist by default. An additional Group Policy template
(MSS-legacy.admx/adml) is required - it is included with Microsoft Security Compliance
Manager (SCM).

## 18.3.11 Set 'MSS: (TcpMaxDataRetransmissions) How many times unacknowledged data is retransmitted' to 'Enabled: 3' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:
3:

```text
Computer Configuration\Policies\Administrative Templates\MSS (Legacy)\MSS:(TcpMaxDataRetransmissions) How many times unacknowledged data is
retransmitted
```

Note: This Group Policy path does not exist by default. An additional Group Policy template
(MSS-legacy.admx/adml) is required - it is included with Microsoft Security Compliance
Manager (SCM).

## 18.3.12 Set 'MSS: (WarningLevel) Percentage threshold for the security event log at which the system will generate a warning' to 'Enabled: 90% or less' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:
90% or less:

```text
Computer Configuration\Policies\Administrative Templates\MSS (Legacy)\MSS:
(WarningLevel) Percentage threshold for the security event log at which the system
will generate a warning
```

Note: This Group Policy path does not exist by default. An additional Group Policy template
(MSS-legacy.admx/adml) is required - it is included with Microsoft Security Compliance
Manager (SCM).

## 18.4.8.1 Set 'Turn on Mapper I/O (LLTDIO) driver' to 'Disabled' (Scored)

Level: L2

To implement the recommended configuration state, set the following Group Policy setting
to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Network\Link-Layer Topology Discovery\Turn on Mapper I/O (LLTDIO) driver
```

## 18.4.8.2 Set 'Turn on Responder (RSPNDR) driver' to 'Disabled' (Scored)

Level: L2

To implement the recommended configuration state, set the following Group Policy setting
to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Network\Link-Layer Topology Discovery\Turn on Responder (RSPNDR) driver
```

## 18.4.9.2 Set 'Turn off Microsoft Peer-to-Peer Networking Services' to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
 Computer Configuration\Policies\Administrative Templates\Network\Microsoft Peer-to-
Peer Networking Services\Turn off Microsoft Peer-to-Peer Networking Services
```

## 18.4.10.2 Set 'Prohibit installation and configuration of Network Bridge on your DNS domain network' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Network\Network
Connections\Prohibit installation and configuration of Network Bridge on your DNS
domain network
```

## 18.4.10.3 Set 'Require domain users to elevate when setting a network's location' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Network\Network
Connections\Require domain users to elevate when setting a network's location
```

## 18.4.13.1 Set 'Hardened UNC Paths' to 'Enabled, with "Require Mutual Authentication" and "Require Integrity" set for all NETLOGON and SYSVOL shares' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled
with the following paths configured, at a minimum:

```text
\\*\NETLOGON RequireMutualAuthentication=1, RequireIntegrity=1
\\*\SYSVOL RequireMutualAuthentication=1, RequireIntegrity=1
 Computer Configuration\Policies\Administrative Templates\Network\Network
 Provider\Hardened UNC Paths
```

Note: This Group Policy path does not exist by default. An additional Group Policy template
(NetworkProvider.admx/adml) is required - it is included with KB3000483 or with the
Microsoft Windows 10 Administrative Templates.

## 18.4.18.2.1 Disable IPv6 (Set TCPIP6 Parameter 'DisabledComponents' to '0xff (255)') (Scored)

Level: L2

To establish the recommended configuration, set the following Registry value to 0xff
(255) (DWORD):

```text
HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\TCPIP6\Parameters:DisabledCompone
nts
```

Note: Although Microsoft does not provide an ADMX template to configure this registry
value, a custom .ADM template (Disable-IPv6-Components-KB929852.adm) is provided in
the CIS Benchmark Remediation Kit to facilitate its configuration. Be aware though that
simply turning off the group policy setting in the .ADM template will not "undo" the change
once applied. Instead, the opposite setting must be applied to change the registry value to
the opposite state.

## 18.4.19.1 Set 'Configuration of wireless settings using Windows Connect Now' to 'Disabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Network\Windows Connect Now\Configuration of wireless settings using Windows Connect Now
```

## 18.4.19.2 Set 'Prohibit access of the Windows Connect Now wizards' to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Network\Network\Windows
Connect Now\Prohibit access of the Windows Connect Now wizards
```

## 18.4.20.1 Set 'Prohibit connection to non-domain networks when connected to domain authenticated network' to 'Enabled' (MS only) (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Network\Windows Connection Manager\Prohibit connection to non-domain networks when connected to domain
authenticated network
```

## 18.6.1 Set 'Apply UAC restrictions to local accounts on network logons' to 'Enabled' (MS only) (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\SCM: Pass the Hash
Mitigations\Apply UAC restrictions to local accounts on network logons
```

Note: This Group Policy path does not exist by default. An additional Group Policy template
(PtH.admx/adml) is required - it is included with Microsoft Security Compliance Manager
(SCM).

## 18.6.2 Set 'WDigest Authentication' to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\SCM: Pass the Hash Mitigations\WDigest Authentication (disabling may require KB2871997)
```

Note: This Group Policy path does not exist by default. An additional Group Policy template
(PtH.admx/adml) is required - it is included with Microsoft Security Compliance Manager
(SCM).

## 18.9.2.1 Set 'Include command line in process creation events' to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Audit Process
Creation\Include command line in process creation events
```

## 18.9.11.1 Set 'Boot-Start Driver Initialization Policy' to 'Enabled: Good, unknown and bad but critical' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Good, unknown and bad but critical:
 Computer Configuration\Policies\Administrative Templates\System\Early Launch
 Antimalware\Boot-Start Driver Initialization Policy
```

## 18.9.18.2 Set 'Configure registry policy processing: Do not apply during periodic background processing' to 'Enabled: FALSE' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled,
then set the Do not apply during periodic background processing option to FALSE
(unchecked):

```text
Computer Configuration\Policies\Administrative Templates\System\Group Policy\Configure registry policy processing
```

## 18.9.18.3 Set 'Configure registry policy processing: Process even if the Group Policy objects have not changed' to 'Enabled: TRUE' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled,
then set the Process even if the Group Policy objects have not changed option to
TRUE (checked):

```text
Computer Configuration\Policies\Administrative Templates\System\Group Policy\Configure registry policy processing
```

## 18.9.18.4 Set 'Turn off background refresh of Group Policy' to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Group Policy\Turn off background refresh of Group Policy
```

## 18.9.19.1.1 Set 'Turn off downloading of print drivers over HTTP' to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off downloading of print drivers over
HTTP
```

## 18.9.19.1.2 Set 'Turn off handwriting personalization data sharing' to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off handwriting personalization data
sharing
```

Note: This Group Policy setting is provided by the Group Policy template
"ShapeCollector.admx/adml" that is included with the Microsoft Windows 7/2008R2,
8/2012, 8.1/2012R2 and Windows 10 Administrative Templates.

## 18.9.19.1.3 Set 'Turn off handwriting recognition error reporting' to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off handwriting recognition error
reporting
```

## 18.9.19.1.4 Set 'Turn off Internet Connection Wizard if URL connection is referring to Microsoft.com' to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off Internet Connection Wizard if URL connection is referring to Microsoft.com
```

## 18.9.19.1.5 Set 'Turn off Internet download for Web publishing and online ordering wizards' to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off Internet download for Web
publishing and online ordering wizards
```

## 18.9.19.1.6 Set 'Turn off printing over HTTP' to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off printing over HTTP
```

## 18.9.19.1.7 Set 'Turn off Registration if URL connection is referring to Microsoft.com' to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off Registration if URL connection is referring to Microsoft.com
```

## 18.9.19.1.8 Set 'Turn off Search Companion content file updates' to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off Search Companion content file
updates
```

## 18.9.19.1.9 Set 'Turn off the "Order Prints" picture task' to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off the "Order Prints" picture task
```

## 18.9.19.1.10 Set 'Turn off the "Publish to Web" task for files and folders' to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off the "Publish to Web" task for
files and folders
```

## 18.9.19.1.11 Set 'Turn off the Windows Messenger Customer Experience Improvement Program' to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off the Windows Messenger Customer
Experience Improvement Program
```

## 18.9.19.1.12 Set 'Turn off Windows Customer Experience Improvement Program' to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off Windows Customer Experience
Improvement Program
```

## 18.9.19.1.13 Set 'Turn off Windows Error Reporting' to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off Windows Error Reporting
```

## 18.9.23.1 Set 'Disallow copying of user input methods to the system account for sign-in' to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Locale
Services\Disallow copying of user input methods to the system account for sign-in
```

## 18.9.24.1 Set 'Do not display network selection UI' to 'Enabled' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Logon\Do not display
network selection UI
```

## 18.9.24.2 Set 'Do not enumerate connected users on domain-joined computers' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Logon\Do not enumerate connected users on domain-joined computers
```

## 18.9.24.3 Set 'Enumerate local users on domain-joined computers' to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Logon\Enumerate local
users on domain-joined computers
```

## 18.9.24.4 Set 'Turn off app notifications on the lock screen' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Logon\Turn off app notifications on the lock screen
```

## 18.9.24.5 Set 'Turn on PIN sign-in' to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Logon\Turn on PIN
sign-in
```

## 18.9.28.4.1 Set 'Require a password when a computer wakes (on battery)' to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Power Management\Sleep Settings\Require a password when a computer wakes (on battery)
```

## 18.9.28.4.2 Set 'Require a password when a computer wakes (plugged in)' to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Power Management\Sleep Settings\Require a password when a computer wakes (plugged in)
```

## 18.9.30.1 Set 'Configure Offer Remote Assistance' to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Remote
Assistance\Configure Offer Remote Assistance
```

## 18.9.30.2 Set 'Configure Solicited Remote Assistance' to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Remote
Assistance\Configure Solicited Remote Assistance
```

## 18.9.31.1 Set 'Enable RPC Endpoint Mapper Client Authentication' to 'Enabled' (MS only) (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Remote Procedure
Call\Enable RPC Endpoint Mapper Client Authentication
```

## 18.9.31.2 Set 'Restrict Unauthenticated RPC clients' to 'Enabled: Authenticated' (MS only) (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:
Authenticated:

```text
Computer Configuration\Policies\Administrative Templates\System\Remote Procedure
Call\Restrict Unauthenticated RPC clients
```

## 18.9.38.11.1 Set 'Enable/Disable PerfTrack' to 'Disabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Troubleshooting and Diagnostics\Windows Performance PerfTrack\Enable/Disable PerfTrack
```

## 18.9.43.1.1 Set 'Enable Windows NTP Client' to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Windows Time
Service\Time Providers\Enable Windows NTP Client
```

## 18.9.43.1.2 Set 'Enable Windows NTP Server' to 'Disabled' (MS only) (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Windows Time
Service\Time Providers\Enable Windows NTP Server
```

## 18.10.5.1 Set 'Allow Microsoft accounts to be optional' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\App
runtime\Allow Microsoft accounts to be optional
```

## 18.10.7.1 Set 'Disallow Autoplay for non-volume devices' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\AutoPlay Policies\Disallow Autoplay for non-volume devices
```

## 18.10.7.2 Set 'Set the default behavior for AutoRun' to 'Enabled: Do not execute any autorun commands' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:
Do not execute any autorun commands:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\AutoPlay Policies\Set the default behavior for AutoRun
```

## 18.10.7.3 Set 'Turn off Autoplay' to 'Enabled: All drives' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:
All drives:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\AutoPlay Policies\Turn off Autoplay
```

## 18.10.11.1 Set 'Do not display the password reveal button' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Credential
User Interface\Do not display the password reveal button
```

## 18.10.11.2 Set 'Enumerate administrator accounts on elevation' to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Credential
User Interface\Enumerate administrator accounts on elevation
```

## 18.10.11.3 Set 'Require trusted path for credential entry' to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Credential
User Interface\Require trusted path for credential entry
```

## 18.10.20.1 Ensure EMET is installed (Scored)

Level: L1

Install EMET 5.2 or higher.

## 18.10.20.2 Set 'Default Protections for Internet Explorer' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows
Components\EMET\Default Protections for Internet Explorer
```

Note: This Group Policy path does not exist by default. An additional Group Policy template
(EMET.admx/adml) is required - it is included with Microsoft Enhanced Mitigation
Experience Toolkit (EMET).

## 18.10.20.3 Set 'Default Protections for Popular Software' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows
Components\EMET\Default Protections for Popular Explorer
```

Note: This Group Policy path does not exist by default. An additional Group Policy template
(EMET.admx/adml) is required - it is included with Microsoft Enhanced Mitigation
Experience Toolkit (EMET).

## 18.10.20.4 Set 'Default Protections for Recommended Software' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows
Components\EMET\Default Protections for Recommended Software
```

Note: This Group Policy path does not exist by default. An additional Group Policy template
(EMET.admx/adml) is required - it is included with Microsoft Enhanced Mitigation
Experience Toolkit (EMET).

## 18.10.20.5 Set 'System ASLR' to 'Enabled: Application Opt-In' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:
Application Opt-In:

```text
 Computer Configuration\Policies\Administrative Templates\Windows
Components\EMET\System ASLR
```

Note: This Group Policy path does not exist by default. An additional Group Policy template
(EMET.admx/adml) is required - it is included with Microsoft Enhanced Mitigation
Experience Toolkit (EMET).

## 18.10.20.6 Set 'System DEP' to 'Enabled: Application Opt-Out' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:
Application Opt-Out:

```text
 Computer Configuration\Policies\Administrative Templates\Windows
Components\EMET\System DEP
```

Note: This Group Policy path does not exist by default. An additional Group Policy template
(EMET.admx/adml) is required - it is included with Microsoft Enhanced Mitigation
Experience Toolkit (EMET).

## 18.10.20.7 Set 'System SEHOP' to 'Enabled: Application Opt-Out' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:
Application Opt-Out:

```text
 Computer Configuration\Policies\Administrative Templates\Windows
Components\EMET\System SEHOP
```

Note: This Group Policy path does not exist by default. An additional Group Policy template
(EMET.admx/adml) is required - it is included with Microsoft Enhanced Mitigation
Experience Toolkit (EMET).

## 18.10.22.1.1 Set 'Application: Control Event Log behavior when the log file reaches its maximum size' to 'Disabled' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Event Log Service\Application\Control Event Log behavior when the log file reaches its maximum
size
```

## 18.10.22.1.2 Set 'Application: Specify the maximum log file size (KB)' to 'Enabled: 32,768 or greater' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following Group Policy setting
to Enabled: 32,768 or greater:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Event Log Service\Application\Specify the maximum log file size (KB)
```

## 18.10.22.2.1 Set 'Security: Control Event Log behavior when the log file reaches its maximum size' to 'Disabled' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Event Log Service\Security\Control Event Log behavior when the log file reaches its maximum size
```

## 18.10.22.2.2 Set 'Security: Specify the maximum log file size (KB)' to 'Enabled: 196,608 or greater' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following Group Policy setting
to Enabled: 196,608 or greater:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Event Log Service\Security\Specify the maximum log file size (KB)
```

## 18.10.22.3.1 Set 'Setup: Control Event Log behavior when the log file reaches its maximum size' to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following Group Policy
setting to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Event Log Service\Setup\Control Event Log behavior when the log file reaches its maximum size
```

## 18.10.22.3.2 Set 'Setup: Specify the maximum log file size (KB)' to 'Enabled: 32,768 or greater' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following Group Policy setting
to Enabled: 32,768 or greater:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Event Log Service\Setup\Specify the maximum log file size (KB)
```

## 18.10.22.4.1 Set 'System: Control Event Log behavior when the log file reaches its maximum size' to 'Disabled' (Scored)

Level: L1

To implement the recommended configuration state, set the following Group Policy setting
to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Event Log Service\System\Control Event Log behavior when the log file reaches its maximum size
```

## 18.10.22.4.2 Set 'System: Specify the maximum log file size (KB)' to 'Enabled: 32,768 or greater' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following Group Policy setting
to Enabled: 32,768 or greater:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Event Log Service\System\Specify the maximum log file size (KB)
```

## 18.10.26.2 Set 'Configure Windows SmartScreen' to 'Enabled: Require approval from an administrator before running downloaded unknown software' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following Group Policy setting
to Enabled: Require approval from an administrator before running downloaded
unknown software:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\File Explorer\Configure Windows SmartScreen
```

## 18.10.26.3 Set 'Turn off Data Execution Prevention for Explorer' to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following Group Policy setting
to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\File
Explorer\Turn off Data Execution Prevention for Explorer
```

## 18.10.26.4 Set 'Turn off heap termination on corruption' to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following Group Policy setting
to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\File
Explorer\Turn off heap termination on corruption
```

## 18.10.26.5 Set 'Turn off shell protocol protected mode' to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following Group Policy
setting to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\File
Explorer\Turn off shell protocol protected mode
```

## 18.10.40.1 Set 'Prevent the usage of OneDrive for file storage' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following Group Policy setting
to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows
Components\OneDrive\Prevent the usage of OneDrive for file storage
```

Note: This Group Policy path does not exist by default. An additional Group Policy template
(SkyDrive.admx/adml) is required - it is included with the Microsoft Windows 8.1/2012R2
and Windows 10 Administrative Templates.

## 18.10.45.2.2 Set 'Do not allow passwords to be saved' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following Group Policy setting
to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Remote
Desktop Services\Remote Desktop Connection Client\Do not allow passwords to be saved
```

## 18.10.45.3.2.1 Set 'Restrict Remote Desktop Services users to a single Remote Desktop Services session' to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Remote
Desktop Services\Remote Desktop Session Host\Connections\Restrict Remote Desktop
Services users to a single Remote Desktop Services session
```

## 18.10.45.3.3.1 Set 'Do not allow COM port redirection' to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Remote
Desktop Services\Remote Desktop Session Host\Device and Resource Redirection\Do not
allow COM port redirection
```

## 18.10.45.3.3.2 Set 'Do not allow drive redirection' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Remote
Desktop Services\Remote Desktop Session Host\Device and Resource Redirection\Do not
allow drive redirection
```

## 18.10.45.3.3.3 Set 'Do not allow LPT port redirection' to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Remote
Desktop Services\Remote Desktop Session Host\Device and Resource Redirection\Do not
allow LPT port redirection
```

## 18.10.45.3.3.4 Set 'Do not allow supported Plug and Play device redirection' to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Remote
Desktop Services\Remote Desktop Session Host\Device and Resource Redirection\Do not
allow supported Plug and Play device redirection
```

## 18.10.45.3.9.1 Set 'Always prompt for password upon connection' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Remote
Desktop Services\Remote Desktop Session Host\Security\Always prompt for password upon connection
```

## 18.10.45.3.9.2 Set 'Require secure RPC communication' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Remote
Desktop Services\Remote Desktop Session Host\Security\Require secure RPC communication
```

## 18.10.45.3.9.3 Set 'Set client connection encryption level' to 'Enabled: High Level' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:
High Level:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Remote
Desktop Services\Remote Desktop Session Host\Security\Set client connection encryption
level
```

## 18.10.45.3.10.1 Set 'Set time limit for active but idle Remote Desktop Services sessions' to 'Enabled: 15 minutes or less' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:
15 minutes or less:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Remote
Desktop Services\Remote Desktop Session Host\Session Time Limits\Set time limit for
active but idle Remote Desktop Services sessions
```

## 18.10.45.3.10.2 Set 'Set time limit for disconnected sessions' to 'Enabled: 1 minute' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:
1 minute:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Remote
Desktop Services\Remote Desktop Session Host\Session Time Limits\Set time limit for disconnected sessions
```

## 18.10.45.3.11.1 Set 'Do not use temporary folders per session' to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Remote
Desktop Services\Remote Desktop Session Host\Temporary Folders\Do not use temporary
folders per session
```

## 18.10.47.2 Set 'Allow indexing of encrypted files' to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows
Components\Search\Allow indexing of encrypted files
```

Note: This Group Policy path does not exist by default. An additional Group Policy template
(Search.admx/adml) is required - it is included with the Microsoft Windows Vista, 2008,
7/2008R2, 8/2012, 8.1/2012R2 and Windows 10 Administrative Templates.

## 18.10.47.3 Set 'Set what information is shared in Search' to 'Enabled: Anonymous info' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:
Anonymous info:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Search\Set
what information is shared in Search
```

Note: This Group Policy path does not exist by default. An additional Group Policy template
(Search.admx/adml) is required - it is included with the Microsoft Windows Vista, 2008,
7/2008R2, 8/2012, 8.1/2012R2 and Windows 10 Administrative Templates.

## 18.10.52.1 Set 'Turn off KMS Client Online AVS Validation' to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Software Protection Platform\Turn off KMS Client Online AVS Validation
```

Note: This Group Policy setting is provided by the Group Policy template
"avsvalidationgp.admx/adml" that is included with the Microsoft Windows 10
Administrative Templates.

## 18.10.62.3.1 Set 'Join Microsoft MAPS' to 'Disabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Defender\MAPS\Join Microsoft MAPS
```

## 18.10.65.1 Set 'Always install with elevated privileges' to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Installer\Always install with elevated privileges
```

## 18.10.65.2 Set 'Prevent Internet Explorer security prompt for Windows Installer scripts' to 'Disabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Installer\Prevent Internet Explorer security prompt for Windows Installer scripts
```

## 18.10.66.1 Set 'Sign-in last interactive user automatically after a system-initiated restart' to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows
Logon Options\Sign-in last interactive user automatically after a system-initiated
restart
```

## 18.10.75.1 Set 'Turn on PowerShell Script Block Logging' to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following Group Policy setting
to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Powershell\Turn on PowerShell Script Block Logging
```

Note: This Group Policy path does not exist by default. A newer version of the
"powershellexecutionpolicy.admx/adml" Administrative Template is required - it is
included with the Microsoft Windows 10 Administrative Templates.

## 18.10.75.2 Set 'Turn on PowerShell Transcription' to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following Group Policy setting
to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Powershell\Turn on PowerShell Transcription
```

Note: This Group Policy path does not exist by default. A newer version of the
"powershellexecutionpolicy.admx/adml" Administrative Template is required - it is
included with the Microsoft Windows 10 Administrative Templates.

## 18.10.77.1.1 Set 'Allow Basic authentication' to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows
Remote Management (WinRM)\WinRM Client\Allow Basic authentication
```

## 18.10.77.1.2 Set 'Allow unencrypted traffic' to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows
Remote Management (WinRM)\WinRM Client\Allow unencrypted traffic
```

## 18.10.77.1.3 Set 'Disallow Digest authentication' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows
Remote Management (WinRM)\WinRM Client\Disallow Digest authentication
```

## 18.10.77.2.1 Set 'Allow Basic authentication' to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows
Remote Management (WinRM)\WinRM Service\Allow Basic authentication
```

## 18.10.77.2.2 Set 'Allow unencrypted traffic' to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows
Remote Management (WinRM)\WinRM Service\Allow unencrypted traffic
```

## 18.10.77.2.3 Set 'Disallow WinRM from storing RunAs credentials' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows
Remote Management (WinRM)\WinRM Service\Disallow WinRM from storing RunAs credentials
```

## 18.10.81.1 Set 'Configure Automatic Updates' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Update\Configure Automatic Updates
```

## 18.10.81.2 Set 'Configure Automatic Updates: Scheduled install day' to '0 - Every day' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to 0 - Every
day:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Update\Configure Automatic Updates: Scheduled install day
```

## 18.10.81.3 Set 'No auto-restart with logged on users for scheduled automatic updates installations' to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows
Update\No auto-restart with logged on users for scheduled automatic updates
installations
```

## 19.1.3.1 Set 'Enable screen saver' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
User Configuration\Policies\Administrative Templates\Control
Panel\Personalization\Enable screen saver
```

## 19.1.3.2 Set 'Force specific screen saver: Screen saver executable name' to 'Enabled: scrnsave.scr' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:
scrnsave.scr:

```text
User Configuration\Policies\Administrative Templates\Control
Panel\Personalization\Force specific screen saver
```

## 19.1.3.3 Set 'Password protect the screen saver' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
User Configuration\Policies\Administrative Templates\Control
Panel\Personalization\Password protect the screen saver
```

## 19.1.3.4 Set 'Screen saver timeout' to 'Enabled: 900 seconds or fewer, but not 0' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:
900 or fewer, but not 0:

```text
User Configuration\Policies\Administrative Templates\Control
Panel\Personalization\Screen saver timeout
```

## 19.5.1.1 Set 'Turn off toast notifications on the lock screen' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
User Configuration\Policies\Administrative Templates\Start Menu and
Taskbar\Notifications\Turn off toast notifications on the lock screen
```

## 19.6.5.1.1 Set 'Turn off Help Experience Improvement Program' to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
User Configuration\Policies\Administrative Templates\System\Internet Communication Management\Internet Communication Settings\Turn off Help Experience Improvement
Program
```

## 19.7.4.1 Set 'Do not preserve zone information in file attachments' to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
User Configuration\Policies\Administrative Templates\Windows Components\Attachment
Manager\Do not preserve zone information in file attachments
```

## 19.7.4.2 Set 'Notify antivirus programs when opening attachments' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
User Configuration\Policies\Administrative Templates\Windows Components\Attachment Manager\Notify antivirus programs when opening attachments
```

## 19.7.25.1 Set 'Prevent users from sharing files within their profile.' to 'Enabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
User Configuration\Policies\Administrative Templates\Windows Components\Network Sharing\Prevent users from sharing files within their profile.
```

## 19.7.37.1 Set 'Always install with elevated privileges' to 'Disabled' (Scored)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Disabled:

```text
User Configuration\Policies\Administrative Templates\Windows Components\Windows Installer\Always install with elevated privileges
```

## 19.7.41.2.1 Set 'Prevent Codec Download' to 'Enabled' (Scored)

Level: L2

To establish the recommended configuration via GP, set the following UI path to Enabled:

```text
User Configuration\Policies\Administrative Templates\Windows Components\Windows Media Player\Playback\Prevent Codec Download
```
