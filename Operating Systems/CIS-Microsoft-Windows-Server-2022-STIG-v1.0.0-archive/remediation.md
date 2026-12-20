# Remediation steps - CIS Microsoft Windows Server 2022 STIG Benchmark v1.0.0 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1.1 Ensure 'Enforce password history' is set to '24 or more password(s)' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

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

## 1.1.3 Ensure 'Maximum password age' is set to '60 or fewer days, but not 0' (STIG only) (Automated)

Level: STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to 60 or
fewer days, but not 0:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Account Policies\Password Policy\Maximum password age
```

## 1.1.4 Ensure 'Minimum password age' is set to '1 or more day(s)' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to 1 or
more day(s):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Account Policies\Password Policy\Minimum password age
```

## 1.1.5 Ensure 'Minimum password length' is set to '14 or more character(s)' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to 14 or
more character(s):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Account Policies\Password Policy\Minimum password length
```

## 1.1.6 Ensure 'Password must meet complexity requirements' is set to 'Enabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Account Policies\Password Policy\Password must meet complexity requirements
```

## 1.1.7 Ensure 'Store passwords using reversible encryption' is set to 'Disabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Account Policies\Password Policy\Store passwords using reversible encryption
```

## 1.2.1 Ensure 'Account lockout duration' is set to '15 or more minute(s)' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to 15 or
more minute(s):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Account Policies\Account Lockout Policy\Account lockout duration
```

## 1.2.2 Ensure 'Account lockout threshold' is set to '5 or fewer invalid logon attempt(s), but not 0' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to 5 or
fewer invalid login attempt(s), but not 0:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Account Policies\Account Lockout Policy\Account lockout threshold
```

## 1.2.3 Ensure 'Account lockout threshold' is set to '3 or fewer invalid logon attempt(s), but not 0' (STIG only) (Automated)

Level: STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to 3 or
fewer invalid login attempt(s), but not 0:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Account Policies\Account Lockout Policy\Account lockout threshold
```

## 1.2.4 Ensure 'Allow Administrator account lockout' is set to 'Enabled' (Manual)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Account Policies\Account Lockout Policies\Allow Administrator account lockout
```

## 1.2.5 Ensure 'Reset account lockout counter after' is set to '15 or more minute(s)' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to 15 or
more minute(s):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Account Policies\Account Lockout Policy\Reset account lockout counter after
```

## 1.3.1 Ensure 'Enforce user logon restrictions' is set to 'Enabled' (STIG DC only) (Manual)

Level: STIG Domain Controller

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Account Policy\Kerberos Policy\Enforce user logon restrictions
```

## 1.3.2 Ensure 'Maximum lifetime for service ticket' is set to '600 or fewer minutes, but not 0' (STIG DC only) (Manual)

Level: STIG Domain Controller

To establish the recommended configuration via GP, set the following UI path to 600 or
fewer minutes, but not 0:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Account Policy\Kerberos Policy\Maximum lifetime for service ticket
```

## 1.3.3 Ensure 'Maximum lifetime for user ticket' is set to '10 or fewer hours, but not 0' (STIG DC only) (Manual)

Level: STIG Domain Controller

To establish the recommended configuration via GP, set the following UI path to 10 or
fewer hours, but not 0:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Account Policy\Kerberos Policy\Maximum lifetime for user ticket
```

## 1.3.4 Ensure 'Maximum lifetime for user ticket renewal' is set to '7 or fewer days' (STIG DC only) (Manual)

Level: STIG Domain Controller

To establish the recommended configuration via GP, set the following UI path to 7 or
fewer days:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Account Policy\Kerberos Policy\Maximum lifetime for user ticket renewal
```

## 1.3.5 Ensure 'Maximum tolerance for computer clock synchronization' is set to '5 or fewer minutes' (STIG DC only) (Manual)

Level: STIG Domain Controller

To establish the recommended configuration via GP, set the following UI path to 5 or
fewer minutes:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Account Policy\Kerberos Policy\Maximum tolerance for computer clock synchronization
```

## 2.2.1 Ensure 'Access Credential Manager as a trusted caller' is set to 'No One' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to No One:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Access Credential Manager as a trusted caller
```

## 2.2.2 Ensure 'Access this computer from the network' is set to 'Administrators, Authenticated Users, ENTERPRISE DOMAIN CONTROLLERS' (DC only) (Automated)

Level: L1 Domain Controller , STIG Domain Controller

To establish the recommended configuration via GP, configure the following UI path:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Access this computer from the network
```

## 2.2.3 Ensure 'Access this computer from the network' is set to 'Administrators, Authenticated Users' (MS only) (Automated)

Level: L1 Member Server , STIG Member Server

To establish the recommended configuration via GP, configure the following UI path:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Access this computer from the network
```

## 2.2.4 Ensure 'Act as part of the operating system' is set to 'No One' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to No One:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Act as part of the operating system
```

## 2.2.5 Ensure 'Add workstations to domain' is set to 'Administrators' (DC only) (Automated)

Level: L1 Domain Controller , STIG Domain Controller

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

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, configure the following UI path:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Allow log on locally
```

## 2.2.8 Ensure 'Allow log on through Remote Desktop Services' is set to 'Administrators' (DC only) (Automated)

Level: L1 Domain Controller , STIG Domain Controller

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

## 2.2.10 Ensure 'Back up files and directories' is set to 'Administrators' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Administrators.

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

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Administrators:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Create a pagefile
```

## 2.2.14 Ensure 'Create a token object' is set to 'No One' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to No One:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Create a token object
```

## 2.2.15 Ensure 'Create global objects' is set to 'Administrators, LOCAL SERVICE, NETWORK SERVICE, SERVICE' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Administrators, LOCAL SERVICE, NETWORK SERVICE, SERVICE:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Create global objects
```

## 2.2.16 Ensure 'Create permanent shared objects' is set to 'No One' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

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

## 2.2.19 Ensure 'Create symbolic links' is set to 'Administrators, NT VIRTUAL MACHINE\Virtual Machines' (Automated)

Level: STIG Domain Controller , STIG Member Server

To implement the recommended configuration state, configure the following UI path:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Create symbolic links
```

## 2.2.20 Ensure 'Debug programs' is set to 'Administrators' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Debug programs
```

## 2.2.21 Ensure 'Deny access to this computer from the network' to include 'Guests' (DC only) (Automated)

Level: L1 Domain Controller , STIG Domain Controller

To establish the recommended configuration via GP, configure the following UI path:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Deny access to this computer from the network
```

## 2.2.22 Ensure 'Deny access to this computer from the network' to include 'Guests, Local account and member of Administrators group' (MS only) (Automated)

Level: L1

To establish the recommended configuration via GP, configure the following UI path:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Deny access to this computer from the network
```

## 2.2.23 Ensure 'Deny access to this computer from the network' to include 'Guests, Enterprise Admins Group, Domains Admins Group, Local account, and member of Administrators group' (STIG MS only) (Automated)

Level: STIG Member Server

To establish the recommended configuration via GP, configure the following UI path:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Deny access to this computer from the network
```

## 2.2.24 Ensure 'Deny log on as a batch job' to include 'Guests' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller

To establish the recommended configuration via GP, set the following UI path to include
Guests:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Deny log on as a batch job
```

## 2.2.25 Ensure 'Deny log on as a batch job' to include 'Guests, Enterprise Admins Group, and Domain Admins Group' (STIG MS only) (Automated)

Level: STIG Member Server

To establish the recommended configuration via GP, set the following UI path to include
Guests, Enterprise Admins Group, and Domain Admins Group:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Deny log on as a batch job
```

## 2.2.26 Ensure 'Deny log on as a service' to include 'Guests' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to include
Guests:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Deny log on as a service
```

## 2.2.27 Ensure 'Deny log on as a service' to include 'No one' (STIG DC only) (Automated)

Level: STIG Domain Controller

To establish the recommended configuration via GP, set the following UI path to include
Guests:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Deny log on as a service
```

## 2.2.28 Ensure 'Deny log on as a service' to include 'Enterprise Admins Group and Domain Admins Group' (STIG MS only) (Automated)

Level: STIG Member Server

To establish the recommended configuration via GP, set the following UI path to include
Enterprise Admins Group and Domain Admins Group:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Deny log on as a service
```

## 2.2.29 Ensure 'Deny log on locally' to include 'Guests' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to include
Guests:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Deny log on locally
```

## 2.2.30 Ensure 'Deny log on locally' to include 'Guests' (STIG DC only) (Automated)

Level: STIG Domain Controller

To establish the recommended configuration via GP, set the following UI path to include
Guests:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Deny log on locally
```

## 2.2.31 Ensure 'Deny log on locally' to include 'Guests, Enterprise Admins group, and Domain Admins group' (STIG MS only) (Automated)

Level: STIG Member Server

To establish the recommended configuration via GP, set the following UI path to include
Guests, Enterprise Admins group, and Domain Admins group:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Deny log on locally
```

## 2.2.32 Ensure 'Deny log on through Remote Desktop Services' to include 'Guests' (DC only) (Automated)

Level: L1 Domain Controller , STIG Domain Controller

To establish the recommended configuration via GP, configure the following UI path:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Deny log on through Remote Desktop Services
```

## 2.2.33 Ensure 'Deny log on through Remote Desktop Services' is set to 'Guests, Local account' (MS only) (Automated)

Level: L1

To establish the recommended configuration via GP, configure the following UI path:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Deny log on through Remote Desktop Services
```

## 2.2.34 Ensure 'Deny log on through Remote Desktop Services' is set to 'Guests, Local account, Enterprise Admins Group, and Domain Admins Group' (STIG MS only) (Automated)

Level: STIG Member Server

To establish the recommended configuration via GP, configure the following UI path:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Deny log on through Remote Desktop Services
```

## 2.2.35 Ensure 'Enable computer and user accounts to be trusted for delegation' is set to 'Administrators' (DC only) (Automated)

Level: L1 Domain Controller , STIG Domain Controller

To establish the recommended configuration via GP, configure the following UI path:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Enable computer and user accounts to be trusted for delegation
```

## 2.2.36 Ensure 'Enable computer and user accounts to be trusted for delegation' is set to 'No One' (MS only) (Automated)

Level: L1 Member Server , STIG Member Server

To establish the recommended configuration via GP, configure the following UI path:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Enable computer and user accounts to be trusted for delegation
```

## 2.2.37 Ensure 'Force shutdown from a remote system' is set to 'Administrators' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Administrators:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Force shutdown from a remote system
```

## 2.2.38 Ensure 'Generate security audits' is set to 'LOCAL SERVICE, NETWORK SERVICE' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to LOCAL
SERVICE, NETWORK SERVICE:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Generate security audits
```

## 2.2.39 Ensure 'Impersonate a client after authentication' is set to 'Administrators, LOCAL SERVICE, NETWORK SERVICE, SERVICE' (DC only) (Automated)

Level: L1 Domain Controller , STIG Domain Controller

To establish the recommended configuration via GP, configure the following UI path:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Impersonate a client after authentication
```

## 2.2.40 Ensure 'Impersonate a client after authentication' is set to 'Administrators, LOCAL SERVICE, NETWORK SERVICE, SERVICE' and (when the Web Server (IIS) Role with Web Services Role Service is installed) 'IIS_IUSRS' (MS only) (Automated)

Level: L1

To establish the recommended configuration via GP, configure the following UI path:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Impersonate a client after authentication
```

## 2.2.41 Ensure 'Impersonate a client after authentication' is set to 'Administrators, LOCAL SERVICE, NETWORK SERVICE, SERVICE' (STIG MS only) (Automated)

Level: STIG Member Server

To establish the recommended configuration via GP, configure the following UI path:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Impersonate a client after authentication
```

## 2.2.42 Ensure 'Increase scheduling priority' is set to 'Administrators, Window Manager\Window Manager Group' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators, Window Manager\Window Manager Group:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Increase scheduling priority
```

## 2.2.43 Ensure 'Increase scheduling priority' is set to 'Administrators' (STIG only) (Automated)

Level: STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Administrators:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Increase scheduling priority
```

## 2.2.44 Ensure 'Load and unload device drivers' is set to 'Administrators' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Administrators:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Load and unload device drivers
```

## 2.2.45 Ensure 'Lock pages in memory' is set to 'No One' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to No One:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Lock pages in memory
```

## 2.2.46 Ensure 'Log on as a batch job' is set to 'Administrators' (DC Only) (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Administrators:

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Log on as a batch job
```

## 2.2.47 Ensure 'Log on as a batch job' is set to 'Administrators' (DC Only) (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Administrators:

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Log on as a batch job
```

## 2.2.48 Ensure 'Manage auditing and security log' is set to 'Administrators' and (when Exchange is running in the environment) 'Exchange Servers' (DC only) (Automated)

Level: L1 Domain Controller , STIG Domain Controller

To establish the recommended configuration via GP, configure the following UI path:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Manage auditing and security log
```

## 2.2.49 Ensure 'Manage auditing and security log' is set to 'Administrators' (MS only) (Automated)

Level: L1 Member Server , STIG Member Server

To establish the recommended configuration via GP, configure the following UI path:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Manage auditing and security log
```

## 2.2.50 Ensure 'Modify an object label' is set to 'No One' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to No One:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Modify an object label
```

## 2.2.51 Ensure 'Modify firmware environment values' is set to 'Administrators' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Administrators:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Modify firmware environment values
```

## 2.2.52 Ensure 'Perform volume maintenance tasks' is set to 'Administrators' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Administrators:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Perform volume maintenance tasks
```

## 2.2.53 Ensure 'Profile single process' is set to 'Administrators' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Administrators:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Profile single process
```

## 2.2.54 Ensure 'Profile system performance' is set to 'Administrators, NT SERVICE\WdiServiceHost' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators, NT SERVICE\WdiServiceHost:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Profile system performance
```

## 2.2.55 Ensure 'Replace a process level token' is set to 'LOCAL SERVICE, NETWORK SERVICE' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to LOCAL
SERVICE, NETWORK SERVICE:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Replace a process level token
```

## 2.2.56 Ensure 'Restore files and directories' is set to 'Administrators' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Administrators:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Restore files and directories
```

## 2.2.57 Ensure 'Shut down the system' is set to 'Administrators' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Shut down the system
```

## 2.2.58 Ensure 'Synchronize directory service data' is set to 'No One' (DC only) (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to No One:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Synchronize directory service data
```

## 2.2.59 Ensure 'Take ownership of files or other objects' is set to 'Administrators' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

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

## 2.3.1.3 Ensure 'Accounts: Guest account status' is set to 'Disabled' (STIG DC & MS only) (Automated)

Level: STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Accounts: Guest account status
```

## 2.3.1.4 Ensure 'Accounts: Limit local account use of blank passwords to console logon only' is set to 'Enabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Accounts: Limit local account use of blank passwords to console logon only
```

## 2.3.1.5 Configure 'Accounts: Rename administrator account' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, configure the following UI path:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Accounts: Rename administrator account
```

## 2.3.1.6 Configure 'Accounts: Rename guest account' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, configure the following UI path:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Accounts: Rename guest account
```

## 2.3.2.1 Ensure 'Audit: Force audit policy subcategory settings (Windows Vista or later) to override audit policy category settings' is set to 'Enabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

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

## 2.3.4.1 Ensure 'Devices: Allowed to format and eject removable media' is set to 'Administrators' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Administrators:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Devices: Allowed to format and eject removable media
```

## 2.3.4.2 Ensure 'Devices: Prevent users from installing printer drivers' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Devices: Prevent users from installing printer drivers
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

Level: L1 Domain Controller , STIG Domain Controller

To establish the recommended configuration via GP, set the following UI path to
Require signing:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Domain controller: LDAP server signing requirements
```

## 2.3.5.5 Ensure 'Domain controller: Refuse machine account password changes' is set to 'Disabled' (DC only) (Automated)

Level: L1 Domain Controller , STIG Domain Controller

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Domain controller: Refuse machine account password changes
```

## 2.3.6.1 Ensure 'Domain member: Digitally encrypt or sign secure channel data (always)' is set to 'Enabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Domain member: Digitally encrypt or sign secure channel data (always)
```

## 2.3.6.2 Ensure 'Domain member: Digitally encrypt secure channel data (when possible)' is set to 'Enabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Domain member: Digitally encrypt secure channel data (when possible)
```

## 2.3.6.3 Ensure 'Domain member: Digitally sign secure channel data (when possible)' is set to 'Enabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Domain member: Digitally sign secure channel data (when possible)
```

## 2.3.6.4 Ensure 'Domain member: Disable machine account password changes' is set to 'Disabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Domain member: Disable machine account password changes
```

## 2.3.6.5 Ensure 'Domain member: Maximum machine account password age' is set to '30 or fewer days, but not 0' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to 30 or
fewer days, but not 0:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Domain member: Maximum machine account password age
```

## 2.3.6.6 Ensure 'Domain member: Require strong (Windows 2000 or later) session key' is set to 'Enabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Domain member: Require strong (Windows 2000 or later) session key
```

## 2.3.7.1 Ensure 'Interactive logon: Do not require CTRL+ALT+DEL' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Interactive logon: Do not require CTRL+ALT+DEL
```

## 2.3.7.2 Ensure 'Interactive logon: Don't display last signed-in' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Interactive logon: Don't display last signed-in
```

Note: In older versions of Microsoft Windows, this setting was named Interactive logon:
Do not display last user name, but it was renamed starting with Windows Server 2019.

## 2.3.7.3 Ensure 'Interactive logon: Machine inactivity limit' is set to '900 or fewer second(s), but not 0' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to 900 or
fewer seconds, but not 0:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Interactive logon: Machine inactivity limit
```

## 2.3.7.4 Configure 'Interactive logon: Message text for users attempting to log on' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, configure the following UI path to a
value that is consistent with the security and operational requirements of your
organization:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Interactive logon: Message text for users attempting to log on
```

## 2.3.7.5 Configure 'Interactive logon: Message title for users attempting to log on' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, configure the following UI path to a
value that is consistent with the security and operational requirements of your
organization:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Interactive logon: Message title for users attempting to log on
```

## 2.3.7.6 Ensure 'Interactive logon: Number of previous logons to cache (in case domain controller is not available)' is set to '4 or fewer logon(s)' (MS only) (Automated)

Level: L2 Member Server , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to 4 or
fewer logon(s):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Interactive logon: Number of previous logons to cache (in case domain controller is not available)
```

## 2.3.7.7 Ensure 'Interactive logon: Prompt user to change password before expiration' is set to 'between 5 and 14 days' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to a value
between 5 and 14 days:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Interactive logon: Prompt user to change password before expiration
```

## 2.3.7.8 Ensure 'Interactive logon: Require Domain Controller Authentication to unlock workstation' is set to 'Enabled' (MS only) (Automated)

Level: L1

To implement the recommended configuration via GP, set the following UI path to

```text
Enabled:
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Interactive logon: Require Domain Controller Authentication to unlock workstation
```

## 2.3.7.9 Ensure 'Interactive logon: Smart card removal behavior' is set to 'Lock Workstation' or higher (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Lock
Workstation (or, if applicable for your environment, Force Logoff or Disconnect if a
Remote Desktop Services session):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Interactive logon: Smart card removal behavior
```

## 2.3.7.10 Ensure 'Interactive logon: Smart card removal behavior' is set to 'Lock Workstation' or 'Force Logoff' (STIG DC & MS only) (Automated)

Level: STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to Lock
Workstation (or, if applicable for your environment, Force Logoff or Disconnect if a
Remote Desktop Services session):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Interactive logon: Smart card removal behavior
```

## 2.3.8.1 Ensure 'Microsoft network client: Digitally sign communications (always)' is set to 'Enabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Microsoft network client: Digitally sign communications (always)
```

## 2.3.8.2 Ensure 'Microsoft network client: Digitally sign communications (if server agrees)' is set to 'Enabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Microsoft network client: Digitally sign communications (if server agrees)
```

## 2.3.8.3 Ensure 'Microsoft network client: Send unencrypted password to third-party SMB servers' is set to 'Disabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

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

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Microsoft network server: Digitally sign communications (always)
```

## 2.3.9.3 Ensure 'Microsoft network server: Digitally sign communications (if client agrees)' is set to 'Enabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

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

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Allow anonymous SID/Name translation
```

## 2.3.10.2 Ensure 'Network access: Do not allow anonymous enumeration of SAM accounts' is set to 'Enabled' (MS only) (Automated)

Level: L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Do not allow anonymous enumeration of SAM accounts
```

## 2.3.10.3 Ensure 'Network access: Do not allow anonymous enumeration of SAM accounts' is set to 'Enabled' (STIG DC & MS only) (Automated)

Level: STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Do not allow anonymous enumeration of SAM accounts
```

## 2.3.10.4 Ensure 'Network access: Do not allow anonymous enumeration of SAM accounts and shares' is set to 'Enabled' (MS only) (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Do not allow anonymous enumeration of SAM accounts and shares
```

## 2.3.10.5 Ensure 'Network access: Do not allow anonymous enumeration of SAM accounts and shares' is set to 'Enabled' (STIG DC & MS only) (Automated)

Level: STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Do not allow anonymous enumeration of SAM accounts and shares
```

## 2.3.10.6 Ensure 'Network access: Do not allow storage of passwords and credentials for network authentication' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Do not allow storage of passwords and credentials for network authentication
```

## 2.3.10.7 Ensure 'Network access: Let Everyone permissions apply to anonymous users' is set to 'Disabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Let Everyone permissions apply to anonymous users
```

## 2.3.10.8 Configure 'Network access: Named Pipes that can be accessed anonymously' (DC only) (Automated)

Level: L1

To establish the recommended configuration via GP, configure the following UI path:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Named Pipes that can be accessed anonymously
```

## 2.3.10.9 Configure 'Network access: Named Pipes that can be accessed anonymously' (MS only) (Automated)

Level: L1

To establish the recommended configuration via GP, configure the following UI path:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Named Pipes that can be accessed anonymously
```

## 2.3.10.10 Configure 'Network access: Remotely accessible registry paths' is configured (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to:

```text
System\CurrentControlSet\Control\ProductOptions System\CurrentControlSet\Control\Server Applications Software\Microsoft\Windows NT\CurrentVersion
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Remotely accessible registry paths
```

## 2.3.10.11 Configure 'Network access: Remotely accessible registry paths and sub-paths' is configured (Automated)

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

## 2.3.10.12 Ensure 'Network access: Restrict anonymous access to Named Pipes and Shares' is set to 'Enabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Restrict anonymous access to Named Pipes and Shares
```

## 2.3.10.13 Ensure 'Network access: Restrict clients allowed to make remote calls to SAM' is set to 'Administrators: Remote Access: Allow' (MS only) (Automated)

Level: L1 Member Server , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Administrators: Remote Access: Allow:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Restrict clients allowed to make remote calls to SAM
```

## 2.3.10.14 Ensure 'Network access: Shares that can be accessed anonymously' is set to 'None' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
\<blank\> (i.e. None):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Shares that can be accessed anonymously
```

## 2.3.10.15 Ensure 'Network access: Sharing and security model for local accounts' is set to 'Classic - local users authenticate as themselves' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Classic - local users authenticate as themselves:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Sharing and security model for local accounts
```

## 2.3.11.1 Ensure 'Network security: Allow Local System to use computer identity for NTLM' is set to 'Enabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network security: Allow Local System to use computer identity for NTLM
```

## 2.3.11.2 Ensure 'Network security: Allow LocalSystem NULL session fallback' is set to 'Disabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network security: Allow LocalSystem NULL session fallback
```

## 2.3.11.3 Ensure 'Network Security: Allow PKU2U authentication requests to this computer to use online identities' is set to 'Disabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network Security: Allow PKU2U authentication requests to this computer to use online identities
```

## 2.3.11.4 Ensure 'Network security: Configure encryption types allowed for Kerberos' is set to 'AES128_HMAC_SHA1, AES256_HMAC_SHA1, Future encryption types' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
AES128_HMAC_SHA1, AES256_HMAC_SHA1, Future encryption types:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network security: Configure encryption types allowed for Kerberos
```

## 2.3.11.5 Ensure 'Network security: Do not store LAN Manager hash value on next password change' is set to 'Enabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network security: Do not store LAN Manager hash value on next password change
```

## 2.3.11.6 Ensure 'Network security: Force logoff when logon hours expire' is set to 'Enabled' (Manual)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network security: Force logoff when logon hours expire
```

## 2.3.11.7 Ensure 'Network security: LAN Manager authentication level' is set to 'Send NTLMv2 response only. Refuse LM & NTLM' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to: Send
NTLMv2 response only. Refuse LM & NTLM:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network security: LAN Manager authentication level
```

## 2.3.11.8 Ensure 'Network security: LDAP client signing requirements' is set to 'Negotiate signing' or higher (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Negotiate signing (configuring to Require signing also conforms to the benchmark):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network security: LDAP client signing requirements
```

## 2.3.11.9 Ensure 'Network security: Minimum session security for NTLM SSP based (including secure RPC) clients' is set to 'Require NTLMv2 session security, Require 128-bit encryption' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Require NTLMv2 session security, Require 128-bit encryption:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\Network security: Minimum session security for NTLM SSP based (including secure RPC) clients
```

## 2.3.11.10 Ensure 'Network security: Minimum session security for NTLM SSP based (including secure RPC) servers' is set to 'Require NTLMv2 session security, Require 128-bit encryption' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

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

## 2.3.14.1 Ensure 'System cryptography: Force strong key protection for user keys stored on the computer' is set to 'User must enter a password each time they use a key' (Automated)

Level: STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to User
must enter a password each time they use a key:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\System Cryptography: Force strong key protection for user keys stored on the computer
```

## 2.3.14.2 Ensure 'System cryptography: Use FIPS compliant algorithms for encryption, hashing, and signing' is set to 'Enabled' (Automated)

Level: STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\System cryptography: Use FIPS compliant algorithms for encryption, hashing, and signing
```

## 2.3.15.1 Ensure 'System objects: Require case insensitivity for non-Windows subsystems' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\System objects: Require case insensitivity for non-Windows subsystems
```

## 2.3.15.2 Ensure 'System objects: Strengthen default permissions of internal system objects (e.g. Symbolic Links)' is set to 'Enabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\System objects: Strengthen default permissions of internal system objects (e.g. Symbolic Links)
```

## 2.3.17.1 Ensure 'User Account Control: Admin Approval Mode for the Built-in Administrator account' is set to 'Enabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\User Account Control: Admin Approval Mode for the Built-in Administrator account
```

## 2.3.17.2 Ensure 'User Account Control: Allow UIAccess applications to prompt for elevation without using the secure desktop' is set to 'Disabled' (Automated)

Level: STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\User Account Control: Allow UIAccess applications to prompt for elevation without using the secure desktop
```

## 2.3.17.3 Ensure 'User Account Control: Behavior of the elevation prompt for administrators in Admin Approval Mode' is set to 'Prompt for consent on the secure desktop' or higher (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to Prompt
for consent on the secure desktop or Prompt for credentials on the secure
desktop:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\User Account Control: Behavior of the elevation prompt for administrators in Admin Approval Mode
```

## 2.3.17.4 Ensure 'User Account Control: Behavior of the elevation prompt for administrators in Admin Approval Mode' is set to 'Prompt for consent on the secure desktop or Prompt for credentials on the secure desktop' (STIG only) (Automated)

Level: STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to Prompt
for consent on the secure desktop or Prompt for credentials on the secure
desktop:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\User Account Control: Behavior of the elevation prompt for administrators in Admin Approval Mode
```

## 2.3.17.5 Ensure 'User Account Control: Behavior of the elevation prompt for standard users' is set to 'Automatically deny elevation requests' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to

```text
Automatically deny elevation requests:
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\User Account Control: Behavior of the elevation prompt for standard users
```

## 2.3.17.6 Ensure 'User Account Control: Detect application installations and prompt for elevation' is set to 'Enabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\User Account Control: Detect application installations and prompt for elevation
```

## 2.3.17.7 Ensure 'User Account Control: Only elevate UIAccess applications that are installed in secure locations' is set to 'Enabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\User Account Control: Only elevate UIAccess applications that are installed in secure locations
```

## 2.3.17.8 Ensure 'User Account Control: Run all administrators in Admin Approval Mode' is set to 'Enabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\User Account Control: Run all administrators in Admin Approval Mode
```

## 2.3.17.9 Ensure 'User Account Control: Switch to the secure desktop when prompting for elevation' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\User Account Control: Switch to the secure desktop when prompting for elevation
```

## 2.3.17.10 Ensure 'User Account Control: Virtualize file and registry write failures to per-user locations' is set to 'Enabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Local Policies\Security Options\User Account Control: Virtualize file and registry write failures to per-user locations
```

## 5.1 Ensure 'Microsoft FTP Service (FTPSVC)' is set to 'Not Installed' (STIG only) (Automated)

Level: STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to: Not
Installed.

```text
Computer Configuration\Policies\Windows Settings\Security Settings\System Services\Microsoft FTP Service
```

OR
To Uninstall the FTP Server role:
• Start Server Manager
• Select the server with the role
• Scroll down to ROLES AND FEATURES in the right pane
• Select Remove Roles and Features from the drop-down TASKS list
• Select the appropriate server on the Server Selection page and click Next
• Deselect FTP Server under Web Server (IIS) on the Roles page
• Click Next and Remove as prompted (if installed).

## 5.2 Ensure 'Peer Name Resolution Protocol (PNRPsvc)' is set to 'Not Installed' (Automated)

Level: STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to: Not
Installed.

```text
Computer Configuration\Policies\Windows Settings\Security Settings\System Services\Peer Name Resolution Protocol
```

OR
To Uninstall the Peer Name Resolution Protocol feature:
• Start "Server Manager"
• Select the server with the role
• Scroll down to "ROLES AND FEATURES" in the right pane
• Select "Remove Roles and Features" from the drop-down "TASKS" list
• Select the appropriate server on the "Server Selection" page and click "Next"
• Deselect "Peer Name Resolution Protocol" on the "Features" page
• Click "Next" and "Remove" as prompted (if installed).

## 5.3 Ensure 'Print Spooler (Spooler)' is set to 'Disabled' (DC only) (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to:
Disabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\System Services\Print Spooler
```

## 5.4 Ensure 'Print Spooler (Spooler)' is set to 'Disabled' (MS only) (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to:
Disabled:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\System Services\Print Spooler
```

## 5.5 Ensure 'Simple TCP/IP Services (simptcp)' is set to 'Not Installed' (Automated)

Level: STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to:
Disabled or ensure the service is not installed.

```text
Computer Configuration\Policies\Windows Settings\Security Settings\System Services\Simple TCP/IP Services
```

OR
To Uninstall the Simple TCP/IP Services (simptcp) feature:
• Start "Server Manager"
• Select the server with the role
• Scroll down to "ROLES AND FEATURES" in the right pane
• Select "Remove Roles and Features" from the drop-down "TASKS" list
• Select the appropriate server on the "Server Selection" page and click "Next"
• Deselect "Simple TCP/IP Services" on the "Features" page
• Click "Next" and "Remove" as prompted (if installed).

## 9.1.1 Ensure 'Windows Firewall: Domain: Firewall state' is set to 'On (recommended)' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to On
(recommended):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Domain Profile\Firewall state
```

## 9.1.2 Ensure 'Windows Firewall: Domain: Inbound connections' is set to 'Block (default)' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to Block
(default):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Domain Profile\Inbound connections
```

## 9.1.3 Ensure 'Windows Firewall: Domain: Outbound connections' is set to 'Allow (default)' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to Allow
(default):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Domain Profile\Outbound connections
```

## 9.1.4 Ensure 'Windows Firewall: Domain: Settings: Display a notification' is set to 'No' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to No:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Domain Profile\Settings Customize\Display a notification
```

## 9.1.5 Ensure 'Windows Firewall: Domain: Logging: Name' is set to '%SystemRoot%\System32\logfiles\firewall\domainfw.log' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
%SystemRoot%\System32\logfiles\firewall\domainfw.log:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Domain Profile\Logging Customize\Name
```

## 9.1.6 Ensure 'Windows Firewall: Domain: Logging: Size limit (KB)' is set to '16,384 KB or greater' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to 16,384
KB or greater:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Domain Profile\Logging Customize\Size limit (KB)
```

## 9.1.7 Ensure 'Windows Firewall: Domain: Logging: Log dropped packets' is set to 'Yes' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to Yes:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Domain Profile\Logging Customize\Log dropped packets
```

## 9.1.8 Ensure 'Windows Firewall: Domain: Logging: Log successful connections' is set to 'Yes' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to Yes:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Domain Profile\Logging Customize\Log successful connections
```

## 9.2.1 Ensure 'Windows Firewall: Private: Firewall state' is set to 'On (recommended)' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to On
(recommended):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Private Profile\Firewall state
```

## 9.2.2 Ensure 'Windows Firewall: Private: Inbound connections' is set to 'Block (default)' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to Block
(default):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Private Profile\Inbound connections
```

## 9.2.3 Ensure 'Windows Firewall: Private: Outbound connections' is set to 'Allow (default)' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to Allow
(default):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Private Profile\Outbound connections
```

## 9.2.4 Ensure 'Windows Firewall: Private: Settings: Display a notification' is set to 'No' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to No:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Private Profile\Settings Customize\Display a notification
```

## 9.2.5 Ensure 'Windows Firewall: Private: Logging: Name' is set to '%SystemRoot%\System32\logfiles\firewall\privatefw.log' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
%SystemRoot%\System32\logfiles\firewall\privatefw.log:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Private Profile\Logging Customize\Name
```

## 9.2.6 Ensure 'Windows Firewall: Private: Logging: Size limit (KB)' is set to '16,384 KB or greater' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to 16,384
KB or greater:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Private Profile\Logging Customize\Size limit (KB)
```

## 9.2.7 Ensure 'Windows Firewall: Private: Logging: Log dropped packets' is set to 'Yes' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to Yes:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Private Profile\Logging Customize\Log dropped packets
```

## 9.2.8 Ensure 'Windows Firewall: Private: Logging: Log successful connections' is set to 'Yes' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to Yes:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Private Profile\Logging Customize\Log successful connections
```

## 9.3.1 Ensure 'Windows Firewall: Public: Firewall state' is set to 'On (recommended)' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to On

```text
(recommended):
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Public Profile\Firewall state
```

## 9.3.2 Ensure 'Windows Firewall: Public: Inbound connections' is set to 'Block (default)' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to Block
(default):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Public Profile\Inbound connections
```

## 9.3.3 Ensure 'Windows Firewall: Public: Outbound connections' is set to 'Allow (default)' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to Allow
(default):

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Public Profile\Outbound connections
```

## 9.3.4 Ensure 'Windows Firewall: Public: Settings: Display a notification' is set to 'No' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to 'No':

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Public Profile\Settings Customize\Display a notification
```

## 9.3.5 Ensure 'Windows Firewall: Public: Settings: Apply local firewall rules' is set to 'No' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to No:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Public Profile\Settings Customize\Apply local firewall rules
```

## 9.3.6 Ensure 'Windows Firewall: Public: Settings: Apply local connection security rules' is set to 'No' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to No:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Public Profile\Settings Customize\Apply local connection security rules
```

## 9.3.7 Ensure 'Windows Firewall: Public: Logging: Name' is set to '%SystemRoot%\System32\logfiles\firewall\publicfw.log' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
%SystemRoot%\System32\logfiles\firewall\publicfw.log:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Public Profile\Logging Customize\Name
```

## 9.3.8 Ensure 'Windows Firewall: Public: Logging: Size limit (KB)' is set to '16,384 KB or greater' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to 16,384
KB or greater:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Public Profile\Logging Customize\Size limit (KB)
```

## 9.3.9 Ensure 'Windows Firewall: Public: Logging: Log dropped packets' is set to 'Yes' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to Yes:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Public Profile\Logging Customize\Log dropped packets
```

## 9.3.10 Ensure 'Windows Firewall: Public: Logging: Log successful connections' is set to 'Yes' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to Yes:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Windows Firewall with Advanced Security\Windows Firewall with Advanced Security\Windows Firewall Properties\Public Profile\Logging Customize\Log successful connections
```

## 17.1.1 Ensure 'Audit Credential Validation' is set to 'Success and Failure' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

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

## 17.1.3 Ensure 'Audit Kerberos Service Ticket Operations' is set to 'Success and Failure' (DC Only) (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Success and Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Account Logon\Audit Kerberos Service Ticket Operations
```

## 17.2.1 Ensure 'Audit Application Group Management' is set to 'Success and Failure' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Success and Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Account Management\Audit Application Group Management
```

## 17.2.2 Ensure 'Audit Computer Account Management' is set to include 'Success' (DC only) (Automated)

Level: L1 Domain Controller , STIG Domain Controller

To establish the recommended configuration via GP, set the following UI path to include
Success:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Account Management\Audit Computer Account Management
```

## 17.2.3 Ensure 'Audit Distribution Group Management' is set to include 'Success' (DC only) (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to include
Success:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Account Management\Audit Distribution Group Management
```

## 17.2.4 Ensure 'Audit Other Account Management Events' is set to include 'Success' (DC only) (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to include
Success:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Account Management\Audit Other Account Management Events
```

## 17.2.5 Ensure 'Audit Other Account Management Events' is set to include 'Success' (STIG only) (Automated)

Level: STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to include
Success:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Account Management\Audit Other Account Management Events
```

## 17.2.6 Ensure 'Audit Security Group Management' is set to include 'Success' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to include
Success:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Account Management\Audit Security Group Management
```

## 17.2.7 Ensure 'Audit User Account Management' is set to 'Success and Failure' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Success and Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Account Management\Audit User Account Management
```

## 17.3.1 Ensure 'Audit PNP Activity' is set to include 'Success' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to include
Success:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Detailed Tracking\Audit PNP Activity
```

## 17.3.2 Ensure 'Audit Process Creation' is set to include 'Success' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to include
Success:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Detailed Tracking\Audit Process Creation
```

## 17.4.1 Ensure 'Audit Directory Service Access' is set to include 'Failure' (DC only) (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to include
Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\DS Access\Audit Directory Service Access
```

## 17.4.2 Ensure 'Audit Directory Service Access' is set to include 'Success and Failure' (STIG DC only) (Automated)

Level: STIG Domain Controller

To establish the recommended configuration via GP, set the following UI path to include
Success and Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\DS Access\Audit Directory Service Access
```

## 17.4.3 Ensure 'Audit Directory Service Changes' is set to include 'Success' (DC only) (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to include
Success:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\DS Access\Audit Directory Service Changes
```

## 17.4.4 Ensure 'Audit Directory Service Changes' is set to include 'Success' (STIG DC only) (Automated)

Level: STIG Domain Controller

To establish the recommended configuration via GP, set the following UI path to include
Success:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\DS Access\Audit Directory Service Changes
```

## 17.5.1 Ensure 'Audit Account Lockout' is set to include 'Failure' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to include
Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Logon/Logoff\Audit Account Lockout
```

## 17.5.2 Ensure 'Audit Group Membership' is set to include 'Success' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to include
Success:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Logon/Logoff\Audit Group Membership
```

## 17.5.3 Ensure 'Audit Logoff' is set to include 'Success' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to include
Success:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Logon/Logoff\Audit Logoff
```

## 17.5.4 Ensure 'Audit Logon' is set to 'Success and Failure' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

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

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to include
Success:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Logon/Logoff\Audit Special Logon
```

## 17.6.1 Ensure 'Audit Detailed File Share' is set to include 'Failure' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to include
Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Object Access\Audit Detailed File Share
```

## 17.6.2 Ensure 'Audit File Share' is set to 'Success and Failure' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Success and Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Object Access\Audit File Share
```

## 17.6.3 Ensure 'Audit Other Object Access Events' is set to 'Success and Failure' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Success and Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Object Access\Audit Other Object Access Events
```

## 17.6.4 Ensure 'Audit Removable Storage' is set to 'Success and Failure' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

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

## 17.7.2 Ensure 'Audit Audit Policy Change' is set to include 'Success and Failure' (STIG only) (Automated)

Level: STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to include
Success and Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Policy Change\Audit Audit Policy Change
```

## 17.7.3 Ensure 'Audit Authentication Policy Change' is set to include 'Success' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to include
Success:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Policy Change\Audit Authentication Policy Change
```

## 17.7.4 Ensure 'Audit Authorization Policy Change' is set to include 'Success' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to include
Success:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Policy Change\Audit Authorization Policy Change
```

## 17.7.5 Ensure 'Audit MPSSVC Rule-Level Policy Change' is set to 'Success and Failure' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Success and Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Policy Change\Audit MPSSVC Rule-Level Policy Change
```

## 17.7.6 Ensure 'Audit Other Policy Change Events' is set to include 'Failure' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to include
Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Policy Change\Audit Other Policy Change Events
```

## 17.8.1 Ensure 'Audit Sensitive Privilege Use' is set to 'Success and Failure' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Success and Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\Privilege Use\Audit Sensitive Privilege Use
```

## 17.9.1 Ensure 'Audit IPsec Driver' is set to 'Success and Failure' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Success and Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\System\Audit IPsec Driver
```

## 17.9.2 Ensure 'Audit Other System Events' is set to 'Success and Failure' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Success and Failure:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\System\Audit Other System Events
```

## 17.9.3 Ensure 'Audit Security State Change' is set to include 'Success' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to include
Success:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\System\Audit Security State Change
```

## 17.9.4 Ensure 'Audit Security System Extension' is set to include 'Success' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to include
Success:

```text
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\System\Audit Security System Extension
```

## 17.9.5 Ensure 'Audit System Integrity' is set to 'Success and Failure' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to

```text
Success and Failure:
Computer Configuration\Policies\Windows Settings\Security Settings\Advanced Audit Policy Configuration\Audit Policies\System\Audit System Integrity
```

## 18.1.1.1 Ensure 'Prevent enabling lock screen camera' is set to 'Enabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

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

## 18.1.3 Ensure 'Allow Online Tips' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Control Panel\Allow Online Tips
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template ControlPanel.admx/adml that is included with the Microsoft Windows 10
Release 1709 Administrative Templates (or newer).

## 18.3.1 Ensure LAPS AdmPwd GPO Extension / CSE is installed (MS only) (Automated)

Level: L1

In order to utilize LAPS, a minor Active Directory Schema update is required, and a
Group Policy Client Side Extension (CSE) must be installed on each managed
computer. When LAPS is installed, the file AdmPwd.dll must be present in the following
location and registered in Windows (the LAPS AdmPwd GPO Extension / CSE
installation does this for you):

```text
C:\Program Files\LAPS\CSE\AdmPwd.dll
```

## 18.3.2 Ensure 'Do not allow password expiration time longer than required by policy' is set to 'Enabled' (MS only) (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\LAPS\Do not allow password expiration time longer than required by policy
```

Note: This Group Policy path does not exist by default. An additional Group Policy
template (AdmPwd.admx/adml) is required - it is included with Microsoft Local
Administrator Password Solution (LAPS).

## 18.3.3 Ensure 'Enable Local Admin Password Management' is set to 'Enabled' (MS only) (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\LAPS\Enable Local Admin Password Management
```

Note: This Group Policy path does not exist by default. An additional Group Policy
template (AdmPwd.admx/adml) is required - it is included with Microsoft Local
Administrator Password Solution (LAPS).

## 18.3.4 Ensure 'Password Settings: Password Complexity' is set to 'Enabled: Large letters + small letters + numbers + special characters' (MS only) (Automated)

Level: L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Enabled, and configure the Password Complexity option to Large letters + small
letters + numbers + special characters:

```text
Computer Configuration\Policies\Administrative Templates\LAPS\Password Settings
```

Note: This Group Policy path does not exist by default. An additional Group Policy
template (AdmPwd.admx/adml) is required - it is included with Microsoft Local
Administrator Password Solution (LAPS).

## 18.3.5 Ensure 'Password Settings: Password Length' is set to 'Enabled: 15 or more' (MS only) (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled, and configure the Password Length option to 15 or more:

```text
Computer Configuration\Policies\Administrative Templates\LAPS\Password Settings
```

Note: This Group Policy path does not exist by default. An additional Group Policy
template (AdmPwd.admx/adml) is required - it is included with Microsoft Local
Administrator Password Solution (LAPS).

## 18.3.6 Ensure 'Password Settings: Password Age (Days)' is set to 'Enabled: 30 or fewer' (MS only) (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled, and configure the Password Age (Days) option to 30 or fewer:

```text
Computer Configuration\Policies\Administrative Templates\LAPS\Password Settings
```

Note: This Group Policy path does not exist by default. An additional Group Policy
template (AdmPwd.admx/adml) is required - it is included with Microsoft Local
Administrator Password Solution (LAPS).

## 18.4.1 Ensure 'Apply UAC restrictions to local accounts on network logons' is set to 'Enabled' (MS only) (Automated)

Level: L1 Member Server , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\MS Security Guide\Apply UAC restrictions to local accounts on network logons
```

Note: This Group Policy path does not exist by default. An additional Group Policy
template (SecGuide.admx/adml) is required - it is available from Microsoft at this link.

## 18.4.2 Ensure 'Configure RPC packet level privacy setting for incoming connections' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\MS Security Guide\Configure RPC packet level privacy setting for incoming connections
```

Note: This Group Policy path does not exist by default. An additional Group Policy
template (SecGuide.admx/adml) is required - it is available from Microsoft at this link.

## 18.4.3 Ensure 'Configure SMB v1 client driver' is set to 'Enabled: Disable driver (recommended)' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Enabled: Disable driver (recommended):

```text
Computer Configuration\Policies\Administrative Templates\MS Security Guide\Configure SMB v1 client driver
```

Note: This Group Policy path does not exist by default. An additional Group Policy
template (SecGuide.admx/adml) is required - it is available from Microsoft at this link.

## 18.4.4 Ensure 'Configure SMB v1 server' is set to 'Disabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\MS Security Guide\Configure SMB v1 server
```

Note: This Group Policy path does not exist by default. An additional Group Policy
template (SecGuide.admx/adml) is required - it is available from Microsoft at this link.

## 18.4.5 Ensure 'Enable Structured Exception Handling Overwrite Protection (SEHOP)' is set to 'Enabled' (Automated)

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

## 18.4.6 Ensure 'NetBT NodeType configuration' is set to 'Enabled: P-node (recommended)' (Automated)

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

## 18.4.7 Ensure 'WDigest Authentication' is set to 'Disabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\MS Security Guide\WDigest Authentication (disabling may require KB2871997)
```

Note: This Group Policy path does not exist by default. An additional Group Policy
template (SecGuide.admx/adml) is required - it is available from Microsoft at this link.

## 18.5.1 Ensure 'MSS: (AutoAdminLogon) Enable Automatic Logon (not recommended)' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\MSS (Legacy)\MSS: (AutoAdminLogon) Enable Automatic Logon (not recommended)
```

Note: This Group Policy path does not exist by default. An additional Group Policy
template (MSS-legacy.admx/adml) is required - it is available from this TechNet blog
post: The MSS settings – Microsoft Security Guidance blog

## 18.5.2 Ensure 'MSS: (DisableIPSourceRouting IPv6) IP source routing protection level (protects against packet spoofing)' is set to 'Enabled: Highest protection, source routing is completely disabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Enabled: Highest protection, source routing is completely disabled:

```text
Computer Configuration\Policies\Administrative Templates\MSS (Legacy)\MSS: (DisableIPSourceRouting IPv6) IP source routing protection level (protects against packet spoofing)
```

Note: This Group Policy path does not exist by default. An additional Group Policy
template (MSS-legacy.admx/adml) is required - it is available from this TechNet blog
post: The MSS settings – Microsoft Security Guidance blog

## 18.5.3 Ensure 'MSS: (DisableIPSourceRouting) IP source routing protection level (protects against packet spoofing)' is set to 'Enabled: Highest protection, source routing is completely disabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Enabled: Highest protection, source routing is completely disabled:

```text
Computer Configuration\Policies\Administrative Templates\MSS (Legacy)\MSS: (DisableIPSourceRouting) IP source routing protection level (protects against packet spoofing)
```

Note: This Group Policy path does not exist by default. An additional Group Policy
template (MSS-legacy.admx/adml) is required - it is available from this TechNet blog
post: The MSS settings – Microsoft Security Guidance blog

## 18.5.4 Ensure 'MSS: (EnableICMPRedirect) Allow ICMP redirects to override OSPF generated routes' is set to 'Disabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\MSS (Legacy)\MSS: (EnableICMPRedirect) Allow ICMP redirects to override OSPF generated routes
```

Note: This Group Policy path does not exist by default. An additional Group Policy
template (MSS-legacy.admx/adml) is required - it is available from this TechNet blog
post: The MSS settings – Microsoft Security Guidance blog

## 18.5.5 Ensure 'MSS: (KeepAliveTime) How often keep-alive packets are sent in milliseconds' is set to 'Enabled: 300,000 or 5 minutes (recommended)' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled: 300,000 or 5 minutes (recommended):

```text
Computer Configuration\Policies\Administrative Templates\MSS (Legacy)\MSS: (KeepAliveTime) How often keep-alive packets are sent in milliseconds
```

Note: This Group Policy path does not exist by default. An additional Group Policy
template (MSS-legacy.admx/adml) is required - it is available from this TechNet blog
post: The MSS settings – Microsoft Security Guidance blog

## 18.5.6 Ensure 'MSS: (NoNameReleaseOnDemand) Allow the computer to ignore NetBIOS name release requests except from WINS servers' is set to 'Enabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\MSS (Legacy)\MSS: (NoNameReleaseOnDemand) Allow the computer to ignore NetBIOS name release requests except from WINS servers
```

Note: This Group Policy path does not exist by default. An additional Group Policy
template (MSS-legacy.admx/adml) is required - it is available from this TechNet blog
post: The MSS settings – Microsoft Security Guidance blog

## 18.5.7 Ensure 'MSS: (PerformRouterDiscovery) Allow IRDP to detect and configure Default Gateway addresses (could lead to DoS)' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\MSS (Legacy)\MSS: (PerformRouterDiscovery) Allow IRDP to detect and configure Default Gateway addresses (could lead to DoS)
```

Note: This Group Policy path does not exist by default. An additional Group Policy
template (MSS-legacy.admx/adml) is required - it is available from this TechNet blog
post: The MSS settings – Microsoft Security Guidance blog

## 18.5.8 Ensure 'MSS: (SafeDllSearchMode) Enable Safe DLL search mode (recommended)' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\MSS (Legacy)\MSS: (SafeDllSearchMode) Enable Safe DLL search mode (recommended)
```

Note: This Group Policy path does not exist by default. An additional Group Policy
template (MSS-legacy.admx/adml) is required - it is available from this TechNet blog
post: The MSS settings – Microsoft Security Guidance blog

## 18.5.9 Ensure 'MSS: (ScreenSaverGracePeriod) The time in seconds before the screen saver grace period expires (0 recommended)' is set to 'Enabled: 5 or fewer seconds' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: 5 or fewer seconds:

```text
Computer Configuration\Policies\Administrative Templates\MSS (Legacy)\MSS: (ScreenSaverGracePeriod) The time in seconds before the screen saver grace period expires (0 recommended)
```

Note: This Group Policy path does not exist by default. An additional Group Policy
template (MSS-legacy.admx/adml) is required - it is available from this TechNet blog
post: The MSS settings – Microsoft Security Guidance blog

## 18.5.10 Ensure 'MSS: (TcpMaxDataRetransmissions IPv6) How many times unacknowledged data is retransmitted' is set to 'Enabled: 3' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled: 3:

```text
Computer Configuration\Policies\Administrative Templates\MSS (Legacy)\MSS:(TcpMaxDataRetransmissions IPv6) How many times unacknowledged data is retransmitted
```

Note: This Group Policy path does not exist by default. An additional Group Policy
template (MSS-legacy.admx/adml) is required - it is available from this TechNet blog
post: The MSS settings – Microsoft Security Guidance blog

## 18.5.11 Ensure 'MSS: (TcpMaxDataRetransmissions) How many times unacknowledged data is retransmitted' is set to 'Enabled: 3' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled: 3:

```text
Computer Configuration\Policies\Administrative Templates\MSS (Legacy)\MSS:(TcpMaxDataRetransmissions) How many times unacknowledged data is retransmitted
```

Note: This Group Policy path does not exist by default. An additional Group Policy
template (MSS-legacy.admx/adml) is required - it is available from this TechNet blog
post: The MSS settings – Microsoft Security Guidance blog

## 18.5.12 Ensure 'MSS: (WarningLevel) Percentage threshold for the security event log at which the system will generate a warning' is set to 'Enabled: 90% or less' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: 90% or less:

```text
Computer Configuration\Policies\Administrative Templates\MSS (Legacy)\MSS: (WarningLevel) Percentage threshold for the security event log at which the system will generate a warning
```

Note: This Group Policy path does not exist by default. An additional Group Policy
template (MSS-legacy.admx/adml) is required - it is available from this TechNet blog
post: The MSS settings – Microsoft Security Guidance blog

## 18.6.4.1 Ensure 'Configure DNS over HTTPS (DoH) name resolution' is set to 'Enabled: Allow DoH' or higher (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Allow DoH (configuring to Enabled: Require DoH also conforms to the
benchmark):

```text
Computer Configuration\Policies\Administrative Templates\Network\DNS Client\Configure DNS over HTTPS (DoH) name resolution
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template DnsClient.admx/adml that is included with the Microsoft Windows 10 Release
21H2 Administrative Templates (or newer).

## 18.6.4.2 Ensure 'Configure NetBIOS settings' is set to 'Enabled: Disable NetBIOS name resolution on public networks' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Disable NetBIOS name resolution on public networks:

```text
Computer Configuration\Policies\Administrative Templates\Network\DNS Client\Configure NetBIOS settings
```

## 18.6.4.3 Ensure 'Turn off multicast name resolution' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Network\DNS Client\Turn off multicast name resolution
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template DnsClient.admx/adml that is included with the Microsoft Windows 8.0 & Server
2012 (non-R2) Administrative Templates (or newer).

## 18.6.5.1 Ensure 'Enable Font Providers' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Network\Fonts\Enable Font Providers
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template GroupPolicy.admx/adml that is included with the Microsoft Windows 10
Release 1607 & Server 2016 Administrative Templates (or newer).

## 18.6.8.1 Ensure 'Enable insecure guest logons' is set to 'Disabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to

```text
Disabled:
Computer Configuration\Policies\Administrative Templates\Network\Lanman Workstation\Enable insecure guest logons
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template LanmanWorkstation.admx/adml that is included with the Microsoft Windows 10
Release 1511 Administrative Templates (or newer).

## 18.6.9.1 Ensure 'Turn on Mapper I/O (LLTDIO) driver' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Network\Link-Layer Topology Discovery\Turn on Mapper I/O (LLTDIO) driver
```

Note: This Group Policy path is provided by the Group Policy template
LinkLayerTopologyDiscovery.admx/adml that is included with all versions of the
Microsoft Windows Administrative Templates.

## 18.6.9.2 Ensure 'Turn on Responder (RSPNDR) driver' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Network\Link-Layer Topology Discovery\Turn on Responder (RSPNDR) driver
```

Note: This Group Policy path is provided by the Group Policy template
LinkLayerTopologyDiscovery.admx/adml that is included with all versions of the
Microsoft Windows Administrative Templates.

## 18.6.10.2 Ensure 'Turn off Microsoft Peer-to-Peer Networking Services' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Network\Microsoft Peer-to-Peer Networking Services\Turn off Microsoft Peer-to-Peer Networking Services
```

Note: This Group Policy path is provided by the Group Policy template P2P-
pnrp.admx/adml that is included with all versions of the Microsoft Windows
Administrative Templates.

## 18.6.11.2 Ensure 'Prohibit installation and configuration of Network Bridge on your DNS domain network' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Network\Network Connections\Prohibit installation and configuration of Network Bridge on your DNS domain network
```

Note: This Group Policy path is provided by the Group Policy template
NetworkConnections.admx/adml that is included with all versions of the Microsoft
Windows Administrative Templates.

## 18.6.11.3 Ensure 'Prohibit use of Internet Connection Sharing on your DNS domain network' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Network\Network Connections\Prohibit use of Internet Connection Sharing on your DNS domain network
```

Note: This Group Policy path is provided by the Group Policy template
NetworkConnections.admx/adml that is included with all versions of the Microsoft
Windows Administrative Templates.

## 18.6.11.4 Ensure 'Require domain users to elevate when setting a network's location' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Network\Network Connections\Require domain users to elevate when setting a network's location
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template NetworkConnections.admx/adml that is included with the Microsoft Windows 7
& Server 2008 R2 Administrative Templates (or newer).

## 18.6.14.1 Ensure 'Hardened UNC Paths' is set to 'Enabled, with "Require Mutual Authentication" and "Require Integrity" set for all NETLOGON and SYSVOL shares' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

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

## 18.6.19.2.1 Disable IPv6 (Ensure TCPIP6 Parameter 'DisabledComponents' is set to '0xff (255)') (Automated)

Level: L2

To establish the recommended configuration, set the following Registry value to 0xff
(255) (DWORD):

```text
HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\TCPIP6\Parameters:DisabledComponents
```

Note: This change does not take effect until the computer has been restarted.
Note #2: Although Microsoft does not provide an ADMX template to configure this
registry value, a custom .ADM template (Disable-IPv6-Components-KB929852.adm) is
provided in the CIS Benchmark Remediation Kit to facilitate its configuration. Be aware
though that simply turning off the group policy setting in the .ADM template will not
"undo" the change once applied. Instead, the opposite setting must be applied to
change the registry value to the opposite state.

## 18.6.20.1 Ensure 'Configuration of wireless settings using Windows Connect Now' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to

```text
Disabled:
Computer Configuration\Policies\Administrative Templates\Network\Windows Connect Now\Configuration of wireless settings using Windows Connect Now
```

Note: This Group Policy path is provided by the Group Policy template
WindowsConnectNow.admx/adml that is included with all versions of the Microsoft
Windows Administrative Templates.

## 18.6.20.2 Ensure 'Prohibit access of the Windows Connect Now wizards' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Network\Windows Connect Now\Prohibit access of the Windows Connect Now wizards
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template WindowsConnectNow.admx/adml that is included with the Microsoft Windows 8.0
& Server 2012 (non-R2) Administrative Templates (or newer).

## 18.6.21.1 Ensure 'Minimize the number of simultaneous connections to the Internet or a Windows Domain' is set to 'Enabled: 3 = Prevent Wi-Fi when on Ethernet' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: 3 = Prevent Wi-Fi when on Ethernet:

```text
Computer Configuration\Policies\Administrative Templates\Network\Windows Connection Manager\Minimize the number of simultaneous connections to the Internet or a Windows Domain
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template WCM.admx/adml that is included with the Microsoft Windows 8.0 & Server 2012
(non-R2) Administrative Templates. It was updated with a new Minimize Policy Options
sub-setting starting with the Windows 10 Release 1903 Administrative Templates.

## 18.6.21.2 Ensure 'Prohibit connection to non-domain networks when connected to domain authenticated network' is set to 'Enabled' (MS only) (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Network\Windows Connection Manager\Prohibit connection to non-domain networks when connected to domain authenticated network
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template WCM.admx/adml that is included with the Microsoft Windows 8.0 & Server 2012
(non-R2) Administrative Templates (or newer).

## 18.7.1 Ensure 'Allow Print Spooler to accept client connections' is set to 'Disabled' (Automated)

Level: L1 Domain Controller , L2 Member Server

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Printers:Allow Print Spooler to accept client connections
```

Note: This Group Policy path is provided by the Group Policy template
Printing2.admx/adml that is included with all versions of the Microsoft Windows
Administrative Templates.

## 18.7.2 Ensure 'Configure Redirection Guard' is set to 'Enabled: Redirection Guard Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Redirection Guard Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Printers\Configure Redirection Guard
```

Note: This Group Policy path is provided by the Group Policy template
Printing.admx/adml that is included with the Microsoft Windows 11 Release 22H2
Administrative Templates (and newer).

## 18.7.3 Ensure 'Configure RPC connection settings: Protocol to use for outgoing RPC connections' is set to 'Enabled: RPC over TCP' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: RPC over TCP:

```text
Computer Configuration\Policies\Administrative Templates\Printers\Configure RPC connection settings: Protocol to use for outgoing RPC connections
```

Note: This Group Policy path is provided by the Group Policy template
Printing.admx/adml that is included with the Microsoft Windows 11 Release 22H2
Administrative Templates (and newer).

## 18.7.4 Ensure 'Configure RPC connection settings: Use authentication for outgoing RPC connections' is set to 'Enabled: Default' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Default:

```text
Computer Configuration\Policies\Administrative Templates\Printers\Configure RPC connection settings: Use authentication for outgoing RPC connections
```

Note: This Group Policy path is provided by the Group Policy template
Printing.admx/adml that is included with the Microsoft Windows 11 Release 22H2
Administrative Templates (and newer).

## 18.7.5 Ensure 'Configure RPC listener settings: Protocols to allow for incoming RPC connections' is set to 'Enabled: RPC over TCP' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: RCP over TCP:

```text
Computer Configuration\Policies\Administrative Templates\Printers\Configure RPC listener settings: Configure protocol options for incoming RPC connections
```

Note: This Group Policy path is provided by the Group Policy template
Printing.admx/adml that is included with the Microsoft Windows 11 Release 22H2
Administrative Templates (and newer).

## 18.7.6 Ensure 'Configure RPC listener settings: Authentication protocol to use for incoming RPC connections:' is set to 'Enabled: Negotiate' or higher (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Negotiate or higher:

```text
Computer Configuration\Policies\Administrative Templates\Printers\Configure RPC listener settings: Configure protocol options for incoming RPC connections
```

Note: This Group Policy path is provided by the Group Policy template
Printing.admx/adml that is included with the Microsoft Windows 11 Release 22H2
Administrative Templates (and newer).

## 18.7.7 Ensure 'Configure RPC over TCP port' is set to 'Enabled: 0' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: 0:

```text
Computer Configuration\Policies\Administrative Templates\Printers\Configure RPC over TCP port
```

Note: This Group Policy path is provided by the Group Policy template
Printing.admx/adml that is included with the Microsoft Windows 11 Release 22H2
Administrative Templates (and newer).

## 18.7.8 Ensure 'Limits print driver installation to Administrators' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Policies\Administrative Templates\Printers\Limits print driver installation to Administrators
```

Note: This Group Policy path is provided by the Group Policy template
Printing.admx/adml that is included with the Microsoft Windows 10 Release 21H2
Administrative Templates (and newer).

## 18.7.9 Ensure 'Manage processing of Queue-specific files' is set to 'Enabled: Limit Queue-specific files to Color profiles' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Limit Queue-specific files to Color profiles:

```text
Computer Configuration\Policies\Administrative Templates\Printers\Manage processing of Queue-specific files
```

Note: This Group Policy path is provided by the Group Policy template
Printing.admx/adml that is included with the Microsoft Windows 11 Release 22H2
Administrative Templates (and newer).

## 18.7.10 Ensure 'Point and Print Restrictions: When installing drivers for a new connection' is set to 'Enabled: Show warning and elevation prompt' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Show warning and elevation prompt:

```text
Computer Configuration\Policies\Administrative Templates\Printers\Point and Print Restrictions: When installing drivers for a new connection
```

Note: This Group Policy path is provided by the Group Policy template
Printing.admx/adml that is included with all versions of the Microsoft Windows
Administrative Templates.

## 18.7.11 Ensure 'Point and Print Restrictions: When updating drivers for an existing connection' is set to 'Enabled: Show warning and elevation prompt' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Show warning and elevation prompt:

```text
Computer Configuration\Policies\Administrative Templates\Printers\Point and Print Restrictions: When updating drivers for an existing connection
```

Note: This Group Policy path is provided by the Group Policy template
Printing.admx/adml that is included with all versions of the Microsoft Windows
Administrative Templates.

## 18.8.1.1 Ensure 'Turn off notifications network usage' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Start Menu and Taskbar\Turn off notifications network usage
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template WPN.admx/adml that is included with the Microsoft Windows 10 Release 1607 &
Server 2016 Administrative Templates (or newer).

## 18.9.3.1 Ensure 'Include command line in process creation events' is set to 'Enabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Audit Process Creation\Include command line in process creation events
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template AuditSettings.admx/adml that is included with the Microsoft Windows 8.1 &
Server 2012 R2 Administrative Templates (or newer).

## 18.9.4.1 Ensure 'Encryption Oracle Remediation' is set to 'Enabled: Force Updated Clients' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Force Updated Clients:

```text
Computer Configuration\Policies\Administrative Templates\System\Credentials Delegation\Encryption Oracle Remediation
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template CredSsp.admx/adml that is included with the Microsoft Windows 10 Release
1803 Administrative Templates (or newer).

## 18.9.4.2 Ensure 'Remote host allows delegation of non-exportable credentials' is set to 'Enabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Credentials Delegation\Remote host allows delegation of non-exportable credentials
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template CredSsp.admx/adml that is included with the Microsoft Windows 10 Release
1703 Administrative Templates (or newer).

## 18.9.5.1 Ensure 'Turn On Virtualization Based Security' is set to 'Enabled' (Automated)

Level: NG , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Device Guard\Turn On Virtualization Based Security
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template DeviceGuard.admx/adml that is included with the Microsoft Windows 10 RTM
(Release 1507) Administrative Templates (or newer).

## 18.9.5.2 Ensure 'Turn On Virtualization Based Security: Select Platform Security Level' is set to 'Secure Boot' or higher (Automated)

Level: NG

To establish the recommended configuration via GP, set the following UI path to Secure
Boot or Secure Boot and DMA Protection:

```text
Computer Configuration\Policies\Administrative Templates\System\Device Guard\Turn On Virtualization Based Security: Select Platform Security Level
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template DeviceGuard.admx/adml that is included with the Microsoft Windows 10 RTM
(Release 1507) Administrative Templates (or newer).

## 18.9.5.3 Ensure 'Turn On Virtualization Based Security: Virtualization Based Protection of Code Integrity' is set to 'Enabled with UEFI lock' (Automated)

Level: NG

To establish the recommended configuration via GP, set the following UI path to
Enabled with UEFI lock:

```text
Computer Configuration\Policies\Administrative Templates\System\Device Guard\Turn On Virtualization Based Security: Virtualization Based Protection of Code Integrity
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template DeviceGuard.admx/adml that is included with the Microsoft Windows 10 RTM
(Release 1507) Administrative Templates (or newer).

## 18.9.5.4 Ensure 'Turn On Virtualization Based Security: Require UEFI Memory Attributes Table' is set to 'True (checked)' (Automated)

Level: NG

To establish the recommended configuration via GP, set the following UI path to TRUE:

```text
Computer Configuration\Policies\Administrative Templates\System\Device Guard\Turn On Virtualization Based Security: Require UEFI Memory Attributes Table
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template DeviceGuard.admx/adml that is included with the Microsoft Windows 10
Release 1703 Administrative Templates (or newer).

## 18.9.5.5 Ensure 'Turn On Virtualization Based Security: Credential Guard Configuration' is set to 'Enabled with UEFI lock' (MS Only) (Automated)

Level: NG

To establish the recommended configuration via GP, set the following UI path to
Enabled with UEFI lock (on Member Servers only):

```text
Computer Configuration\Policies\Administrative Templates\System\Device Guard\Turn On Virtualization Based Security: Credential Guard Configuration
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template DeviceGuard.admx/adml that is included with the Microsoft Windows 10
Release 1511 Administrative Templates (or newer).

## 18.9.5.6 Ensure 'Turn On Virtualization Based Security: Credential Guard Configuration' is set to 'Disabled' (DC Only) (Automated)

Level: NG , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Device Guard\Turn On Virtualization Based Security: Credential Guard Configuration
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template DeviceGuard.admx/adml that is included with the Microsoft Windows 10
Release 1511 Administrative Templates (or newer).

## 18.9.5.7 Ensure 'Turn On Virtualization Based Security: Secure Launch Configuration' is set to 'Enabled' (Automated)

Level: NG

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Device Guard\Turn On Virtualization Based Security: Secure Launch Configuration
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template DeviceGuard.admx/adml that is included with the Microsoft Windows 10
Release 1809 & Server 2019 Administrative Templates (or newer).

## 18.9.7.2 Ensure 'Prevent device metadata retrieval from the Internet' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Device Installation\Prevent device metadata retrieval from the Internet
```

Note: This Group Policy path is provided by the Group Policy template
DeviceInstallation.admx/adml that is included with the Microsoft Windows 7 & Server
2008 R2 Administrative Templates, or with the Group Policy template
DeviceSetup.admx/adml that is included with the Microsoft Windows 8.0 & Server 2012
(non-R2) Administrative Templates (or newer).

## 18.9.13.1 Ensure 'Boot-Start Driver Initialization Policy' is set to 'Enabled: Good, unknown and bad but critical' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to

```text
Enabled: Good, unknown and bad but critical:
Computer Configuration\Policies\Administrative Templates\System\Early Launch Antimalware\Boot-Start Driver Initialization Policy
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template EarlyLaunchAM.admx/adml that is included with the Microsoft Windows 8.0 &
Server 2012 (non-R2) Administrative Templates (or newer).

## 18.9.19.2 Ensure 'Configure registry policy processing: Do not apply during periodic background processing' is set to 'Enabled: FALSE' (Automated)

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

## 18.9.19.3 Ensure 'Configure registry policy processing: Process even if the Group Policy objects have not changed' is set to 'Enabled: TRUE' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Enabled, then set the Process even if the Group Policy objects have not changed
option to TRUE (checked):

```text
Computer Configuration\Policies\Administrative Templates\System\Group Policy\Configure registry policy processing
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template GroupPolicy.admx/adml that is included with the Microsoft Windows 8.0 &
Server 2012 (non-R2) Administrative Templates (or newer).

## 18.9.19.4 Ensure 'Continue experiences on this device' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Group Policy\Continue experiences on this device
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template GroupPolicy.admx/adml that is included with the Microsoft Windows 10
Release 1607 & Server 2016 Administrative Templates (or newer).

## 18.9.19.5 Ensure 'Turn off background refresh of Group Policy' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to

```text
Disabled:
Computer Configuration\Policies\Administrative Templates\System\Group Policy\Turn off background refresh of Group Policy
```

Note: This Group Policy path is provided by the Group Policy template
GroupPolicy.admx/adml that is included with all versions of the Microsoft Windows
Administrative Templates.

## 18.9.20.1.1 Ensure 'Turn off downloading of print drivers over HTTP' is set to 'Enabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off downloading of print drivers over HTTP
```

Note: This Group Policy path is provided by the Group Policy template ICM.admx/adml
that is included with all versions of the Microsoft Windows Administrative Templates.

## 18.9.20.1.2 Ensure 'Turn off handwriting personalization data sharing' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to

```text
Enabled:
Computer Configuration\Policies\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off handwriting personalization data sharing
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template ShapeCollector.admx/adml that is included with the Microsoft Windows 7 &
Server 2008 R2 Administrative Templates (or newer).

## 18.9.20.1.3 Ensure 'Turn off handwriting recognition error reporting' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off handwriting recognition error reporting
```

Note: This Group Policy path is provided by the Group Policy template
InkWatson.admx/adml that is included with all versions of the Microsoft Windows
Administrative Templates.

## 18.9.20.1.4 Ensure 'Turn off Internet Connection Wizard if URL connection is referring to Microsoft.com' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off Internet Connection Wizard if URL connection is referring to Microsoft.com
```

Note: This Group Policy path is provided by the Group Policy template ICM.admx/adml
that is included with all versions of the Microsoft Windows Administrative Templates.

## 18.9.20.1.5 Ensure 'Turn off Internet download for Web publishing and online ordering wizards' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off Internet download for Web publishing and online ordering wizards
```

Note: This Group Policy path is provided by the Group Policy template ICM.admx/adml
that is included with all versions of the Microsoft Windows Administrative Templates.

## 18.9.20.1.6 Ensure 'Turn off printing over HTTP' is set to 'Enabled' (Automated)

Level: L2 Domain Controller , L2 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off printing over HTTP
```

Note: This Group Policy path is provided by the Group Policy template ICM.admx/adml
that is included with all versions of the Microsoft Windows Administrative Templates.

## 18.9.20.1.7 Ensure 'Turn off Registration if URL connection is referring to Microsoft.com' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off Registration if URL connection is referring to Microsoft.com
```

Note: This Group Policy path is provided by the Group Policy template ICM.admx/adml
that is included with all versions of the Microsoft Windows Administrative Templates.

## 18.9.20.1.8 Ensure 'Turn off Search Companion content file updates' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off Search Companion content file updates
```

Note: This Group Policy path is provided by the Group Policy template ICM.admx/adml
that is included with all versions of the Microsoft Windows Administrative Templates.

## 18.9.20.1.9 Ensure 'Turn off the "Order Prints" picture task' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off the "Order Prints" picture task
```

Note: This Group Policy path is provided by the Group Policy template ICM.admx/adml
that is included with all versions of the Microsoft Windows Administrative Templates.

## 18.9.20.1.10 Ensure 'Turn off the "Publish to Web" task for files and folders' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off the "Publish to Web" task for files and folders
```

Note: This Group Policy path is provided by the Group Policy template ICM.admx/adml
that is included with all versions of the Microsoft Windows Administrative Templates.

## 18.9.20.1.11 Ensure 'Turn off the Windows Messenger Customer Experience Improvement Program' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off the Windows Messenger Customer Experience Improvement Program
```

Note: This Group Policy path is provided by the Group Policy template ICM.admx/adml
that is included with all versions of the Microsoft Windows Administrative Templates.

## 18.9.20.1.12 Ensure 'Turn off Windows Customer Experience Improvement Program' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off Windows Customer Experience Improvement Program
```

Note: This Group Policy path is provided by the Group Policy template ICM.admx/adml
that is included with all versions of the Microsoft Windows Administrative Templates.

## 18.9.20.1.13 Ensure 'Turn off Windows Error Reporting' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off Windows Error Reporting
```

Note: This Group Policy path is provided by the Group Policy template ICM.admx/adml
that is included with all versions of the Microsoft Windows Administrative Templates.

## 18.9.23.1 Ensure 'Support device authentication using certificate' is set to 'Enabled: Automatic' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled: Automatic:

```text
Computer Configuration\Policies\Administrative Templates\System\Kerberos\Support device authentication using certificate
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template Kerberos.admx/adml that is included with the Microsoft Windows 10 RTM
(Release 1507) Administrative Templates (or newer).

## 18.9.24.1 Ensure 'Enumeration policy for external devices incompatible with Kernel DMA Protection' is set to 'Enabled: Block All' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Block All:

```text
Computer Configuration\Policies\Administrative Templates\System\Kernel DMA Protection\Enumeration policy for external devices incompatible with Kernel DMA Protection
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template DmaGuard.admx/adml that is included with the Microsoft Windows 10 Release
1809 & Server 2019 Administrative Templates (or newer).

## 18.9.25.1 Ensure 'Allow Custom SSPs and APs to be loaded into LSASS' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Local Security Authority\Allow Custom SSPs and APs to be loaded into LSASS
```

## 18.9.25.2 Ensure 'Configures LSASS to run as a protected process' is set to 'Enabled: Enabled with UEFI Lock' (Automated)

Level: NG

To establish the recommended configuration via GP, set the following UI path to
Enabled: Enabled with UEFI Lock:

```text
Computer Configuration\Policies\Administrative Templates\System\Local Security Authority\Configures LSASS to run as a protected process
```

## 18.9.26.1 Ensure 'Disallow copying of user input methods to the system account for sign-in' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Locale Services\Disallow copying of user input methods to the system account for sign-in
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template Globalization.admx/adml that is included with the Microsoft Windows 8.0 &
Server 2012 (non-R2) Administrative Templates (or newer).

## 18.9.27.1 Ensure 'Block user from showing account details on sign-in' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Logon\Block user from showing account details on sign-in
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template Logon.admx/adml that is included with the Microsoft Windows 10 Release 1607
& Server 2016 Administrative Templates (or newer).

## 18.9.27.2 Ensure 'Do not display network selection UI' is set to 'Enabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Logon\Do not display network selection UI
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template Logon.admx/adml that is included with the Microsoft Windows 8.1 & Server
2012 R2 Administrative Templates (or newer).

## 18.9.27.3 Ensure 'Do not enumerate connected users on domain- joined computers' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Logon\Do not enumerate connected users on domain-joined computers
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template Logon.admx/adml that is included with the Microsoft Windows 8.0 & Server
2012 (non-R2) Administrative Templates (or newer).

## 18.9.27.4 Ensure 'Enumerate local users on domain-joined computers' is set to 'Disabled' (MS only) (Automated)

Level: L1 Member Server , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Logon\Enumerate local users on domain-joined computers
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template Logon.admx/adml that is included with the Microsoft Windows 8.0 & Server
2012 (non-R2) Administrative Templates (or newer).

## 18.9.27.5 Ensure 'Turn off app notifications on the lock screen' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Logon\Turn off app notifications on the lock screen
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template Logon.admx/adml that is included with the Microsoft Windows 8.0 & Server
2012 (non-R2) Administrative Templates (or newer).

## 18.9.27.6 Ensure 'Turn off picture password sign-in' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Logon\Turn off picture password sign-in
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template CredentialProviders.admx/adml that is included with the Microsoft Windows
8.0 & Server 2012 (non-R2) Administrative Templates (or newer).

## 18.9.27.7 Ensure 'Turn on convenience PIN sign-in' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Logon\Turn on convenience PIN sign-in
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template CredentialProviders.admx/adml that is included with the Microsoft Windows
8.0 & Server 2012 (non-R2) Administrative Templates (or newer).
Note #2: In older Microsoft Windows Administrative Templates, this setting was initially
named Turn on PIN sign-in, but it was renamed starting with the Windows 10 Release
1511 Administrative Templates.

## 18.9.30.1 Ensure 'Allow Clipboard synchronization across devices' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\System\OS Policies\Allow Clipboard synchronization across devices
```

## 18.9.30.2 Ensure 'Allow upload of User Activities' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\System\OS Policies\Allow upload of User Activities
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template OSPolicy.admx/adml that is included with the Microsoft Windows 10 Release
1803 Administrative Templates (or newer).

## 18.9.32.6.1 Ensure 'Allow network connectivity during connected- standby (on battery)' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Power Management\Sleep Settings\Allow network connectivity during connected-standby (on battery)
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template Power.admx/adml that is included with the Microsoft Windows 10 Release 1607
& Server 2016 Administrative Templates (or newer).

## 18.9.32.6.2 Ensure 'Allow network connectivity during connected- standby (plugged in)' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Power Management\Sleep Settings\Allow network connectivity during connected-standby (plugged in)
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template Power.admx/adml that is included with the Microsoft Windows 10 Release 1607
& Server 2016 Administrative Templates (or newer).

## 18.9.32.6.3 Ensure 'Require a password when a computer wakes (on battery)' is set to 'Enabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Power Management\Sleep Settings\Require a password when a computer wakes (on battery)
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template Power.admx/adml that is included with the Microsoft Windows 8.0 & Server
2012 (non-R2) Administrative Templates (or newer).

## 18.9.32.6.4 Ensure 'Require a password when a computer wakes (plugged in)' is set to 'Enabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Power Management\Sleep Settings\Require a password when a computer wakes (plugged in)
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template Power.admx/adml that is included with the Microsoft Windows 8.0 & Server
2012 (non-R2) Administrative Templates (or newer).

## 18.9.34.1 Ensure 'Configure Offer Remote Assistance' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Remote Assistance\Configure Offer Remote Assistance
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template RemoteAssistance.admx/adml that is included with the Microsoft Windows 8.0
& Server 2012 (non-R2) Administrative Templates (or newer).

## 18.9.34.2 Ensure 'Configure Solicited Remote Assistance' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Remote Assistance\Configure Solicited Remote Assistance
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template RemoteAssistance.admx/adml that is included with the Microsoft Windows 8.0
& Server 2012 (non-R2) Administrative Templates (or newer).

## 18.9.35.1 Ensure 'Enable RPC Endpoint Mapper Client Authentication' is set to 'Enabled' (MS only) (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Remote Procedure Call\Enable RPC Endpoint Mapper Client Authentication
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template RPC.admx/adml that is included with the Microsoft Windows 8.0 & Server 2012
(non-R2) Administrative Templates (or newer).

## 18.9.35.2 Ensure 'Restrict Unauthenticated RPC clients' is set to 'Enabled: Authenticated' (MS only) (Automated)

Level: L2 Member Server , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Enabled: Authenticated:

```text
Computer Configuration\Policies\Administrative Templates\System\Remote Procedure Call\Restrict Unauthenticated RPC clients
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template RPC.admx/adml that is included with the Microsoft Windows 8.0 & Server 2012
(non-R2) Administrative Templates (or newer).

## 18.9.38.1 Ensure 'Configure validation of ROCA-vulnerable WHfB keys during authentication' is set to 'Enabled: Audit' or higher (DC only) (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Audit (configuring to Enabled: Block also conforms to the benchmark):

```text
Computer Configuration\Policies\Administrative Templates\System\Security Account Manager\Configure validation of ROCA-vulnerable WHfB keys during authentication
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template Sam.admx/adml that is included with the Microsoft Windows 11 Release 21H2
Administrative Templates (or newer).

## 18.9.46.5.1 Ensure 'Microsoft Support Diagnostic Tool: Turn on MSDT interactive communication with support provider' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Troubleshooting and Diagnostics\Microsoft Support Diagnostic Tool\Microsoft Support Diagnostic Tool: Turn on MSDT interactive communication with support provider
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSDT.admx/adml that is included with the Microsoft Windows 8.0 & Server 2012
(non-R2) Administrative Templates (or newer).

## 18.9.46.11.1 Ensure 'Enable/Disable PerfTrack' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to

```text
Disabled:
Computer Configuration\Policies\Administrative Templates\System\Troubleshooting and Diagnostics\Windows Performance PerfTrack\Enable/Disable PerfTrack
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template PerformancePerftrack.admx/adml that is included with the Microsoft Windows
7 & Server 2008 R2 Administrative Templates (or newer).

## 18.9.48.1 Ensure 'Turn off the advertising ID' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\System\User Profiles\Turn off the advertising ID
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template UserProfiles.admx/adml that is included with the Microsoft Windows 8.1 &
Server 2012 R2 Administrative Templates (or newer).

## 18.9.50.1.1 Ensure 'Enable Windows NTP Client' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to

```text
Enabled:
Computer Configuration\Policies\Administrative Templates\System\Windows Time Service\Time Providers\Enable Windows NTP Client
```

Note: This Group Policy path is provided by the Group Policy template
W32Time.admx/adml that is included with all versions of the Microsoft Windows
Administrative Templates.

## 18.9.50.1.2 Ensure 'Configure Windows NTP Client' is set to 'Enabled: NT5DS' (Automated)

Level: STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Enabled: NT5DS:

```text
Computer Configuration\Policies\Administrative Templates\System\Windows Time Service\Time Providers\Configure Windows NTP Client
```

Note: This Group Policy path is provided by the Group Policy template
W32Time.admx/adml that is included with all versions of the Microsoft Windows
Administrative Templates.
Note #2: Other configurations within this setting might need to be configured for this
GPO to be effective.

## 18.9.50.1.3 Ensure 'Enable Windows NTP Server' is set to 'Disabled' (MS only) (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\System\Windows Time Service\Time Providers\Enable Windows NTP Server
```

Note: This Group Policy path is provided by the Group Policy template
W32Time.admx/adml that is included with all versions of the Microsoft Windows
Administrative Templates.

## 18.10.3.1 Ensure 'Allow a Windows app to share application data between users' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\App Package Deployment\Allow a Windows app to share application data between users
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template AppxPackageManager.admx/adml that is included with the Microsoft Windows 10
RTM (Release 1507) Administrative Templates (or newer).

## 18.10.5.1 Ensure 'Allow Microsoft accounts to be optional' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\App runtime\Allow Microsoft accounts to be optional
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template AppXRuntime.admx/adml that is included with the Microsoft Windows 8.1 &
Server 2012 R2 Administrative Templates (or newer).

## 18.10.6.1 Ensure 'Turn off Inventory Collector' is set to 'Enabled' (STIG only) (Automated)

Level: STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Application Compatibility\Turn off Inventory Collector
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template AppCompat.admx/adml that is included with the Microsoft Windows 7 & Server
2008R2 Administrative Templates (or newer).

## 18.10.7.1 Ensure 'Disallow Autoplay for non-volume devices' is set to 'Enabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\AutoPlay Policies\Disallow Autoplay for non-volume devices
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template AutoPlay.admx/adml that is included with the Microsoft Windows 8.0 & Server
2012 (non-R2) Administrative Templates (or newer).

## 18.10.7.2 Ensure 'Set the default behavior for AutoRun' is set to 'Enabled: Do not execute any autorun commands' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Enabled: Do not execute any autorun commands:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\AutoPlay Policies\Set the default behavior for AutoRun
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template AutoPlay.admx/adml that is included with the Microsoft Windows 8.0 & Server
2012 (non-R2) Administrative Templates (or newer).

## 18.10.7.3 Ensure 'Turn off Autoplay' is set to 'Enabled: All drives' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Enabled: All drives:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\AutoPlay Policies\Turn off Autoplay
```

Note: This Group Policy path is provided by the Group Policy template
AutoPlay.admx/adml that is included with all versions of the Microsoft Windows
Administrative Templates.

## 18.10.8.1.1 Ensure 'Configure enhanced anti-spoofing' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Biometrics\Facial Features\Configure enhanced anti-spoofing
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template Biometrics.admx/adml that is included with the Microsoft Windows 10 Release
1511 Administrative Templates (or newer).
Note #2: In the Windows 10 Release 1511 and Windows 10 Release 1607 & Server
2016 Administrative Templates, this setting was initially named Use enhanced anti-
spoofing when available. It was renamed to Configure enhanced anti-spoofing starting
with the Windows 10 Release 1703 Administrative Templates.

## 18.10.10.1 Ensure 'Allow Use of Camera' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Camera\Allow Use of Camera
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template Camera.admx/adml that is included with the Microsoft Windows 10 Release
1607 & Server 2016 Administrative Templates (or newer).

## 18.10.12.1 Ensure 'Turn off cloud consumer account state content' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Cloud Content\Turn off cloud consumer account state content
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template CloudContent.admx/adml that is included with the Microsoft Windows 11
Release 21H2 Administrative Templates (or newer).

## 18.10.12.2 Ensure 'Turn off cloud optimized content' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Cloud Content\Turn off cloud optimized content
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template CloudContent.admx/adml that is included with the Microsoft Windows 10
Release 20H2 Administrative Templates (or newer).

## 18.10.12.3 Ensure 'Turn off Microsoft consumer experiences' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Cloud Content\Turn off Microsoft consumer experiences
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template CloudContent.admx/adml that is included with the Microsoft Windows 10
Release 1511 Administrative Templates (or newer).

## 18.10.13.1 Ensure 'Require pin for pairing' is set to 'Enabled: First Time' OR 'Enabled: Always' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: First Time OR Enabled: Always:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Connect\Require pin for pairing
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template WirelessDisplay.admx/adml that is included with the Microsoft Windows 10
Release 1607 & Server 2016 Administrative Templates (or newer). The new Choose one
of the following actions sub-option was later added as of the Windows 10 Release
1809 Administrative Templates. Choosing Enabled in the older templates is the
equivalent of choosing Enabled: First Time in the newer templates.

## 18.10.14.1 Ensure 'Do not display the password reveal button' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Credential User Interface\Do not display the password reveal button
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template CredUI.admx/adml that is included with the Microsoft Windows 8.0 & Server
2012 (non-R2) Administrative Templates (or newer).

## 18.10.14.2 Ensure 'Enumerate administrator accounts on elevation' is set to 'Disabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Credential User Interface\Enumerate administrator accounts on elevation
```

Note: This Group Policy path is provided by the Group Policy template
CredUI.admx/adml that is included with all versions of the Microsoft Windows
Administrative Templates.

## 18.10.15.1 Ensure 'Allow Diagnostic Data' is set to 'Enabled: Diagnostic data off (not recommended)' or 'Enabled: Send required diagnostic data' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Enabled: Diagnostic data off (not recommended) or Enabled: Send required
diagnostic data:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Data Collection and Preview Builds\Allow Diagnostic Data
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template DataCollection.admx/adml that is included with the Microsoft Windows 10
RTM (Release 1507) Administrative Templates (or newer).
Note #2: In older Microsoft Windows Administrative Templates, this setting was initially
named Allow Telemetry, but it was renamed to Allow Diagnostic Data starting with the
Windows 11 Release 21H2 Administrative Templates.

## 18.10.15.2 Ensure 'Configure Authenticated Proxy usage for the Connected User Experience and Telemetry service' is set to 'Enabled: Disable Authenticated Proxy usage' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled: Disable Authenticated Proxy usage:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Data Collection and Preview Builds\Configure Authenticated Proxy usage for the Connected User Experience and Telemetry service
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template DataCollection.admx/adml that is included with the Microsoft Windows 10
Release 1703 Administrative Templates (or newer).

## 18.10.15.3 Ensure 'Disable OneSettings Downloads' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Data Collection and Preview Builds\Disable OneSettings Downloads
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template DataCollection.admx/adml that is included with the Microsoft Windows 11
Release 21H2 Administrative Templates (or newer).

## 18.10.15.4 Ensure 'Do not show feedback notifications' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Data Collection and Preview Builds\Do not show feedback notifications
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template FeedbackNotifications.admx/adml that is included with the Microsoft Windows
10 Release 1511 Administrative Templates (or newer).

## 18.10.15.5 Ensure 'Enable OneSettings Auditing' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Data Collection and Preview Builds\Enable OneSettings Auditing
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template DataCollection.admx/adml that is included with the Microsoft Windows 11
Release 21H2 Administrative Templates (or newer).

## 18.10.15.6 Ensure 'Limit Diagnostic Log Collection' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Data Collection and Preview Builds\Limit Diagnostic Log Collection
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template DataCollection.admx/adml that is included with the Microsoft Windows 11
Release 21H2 Administrative Templates (or newer).

## 18.10.15.7 Ensure 'Limit Dump Collection' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled.

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Data Collection and Preview Builds\Limit Dump Collection
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template DataCollection.admx/adml that is included with the Microsoft Windows 11
Release 21H2 Administrative Templates (or newer).

## 18.10.15.8 Ensure 'Toggle user control over Insider builds' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Data Collection and Preview Builds\Toggle user control over Insider builds
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template AllowBuildPreview.admx/adml that is included with the Microsoft Windows 10
RTM (Release 1507) Administrative Templates (or newer).

## 18.10.16.1 Ensure 'Download Mode' is set to 'Enabled' (STIG only) (Automated)

Level: STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Enabled with any option except 3 = Internet

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Delivery Optimization\Download Mode
```

Note: This Group Policy path may not exist by default. This Group Policy section is
provided by the Group Policy template DeliveryOptimization.admx/adml that is
included with the Microsoft Windows 10 RTM (Release 1507) Administrative Templates
(or newer).

## 18.10.17.1 Ensure 'Enable App Installer' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Desktop App Installer\Enable App Installer
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template DesktopAppInstaller.admx/adml that is included with the Microsoft Windows
11 Release 22H2 Administrative Templates (or newer).

## 18.10.17.2 Ensure 'Enable App Installer Experimental Features' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Desktop App Installer\Enable App Installer Experimental Features
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template DesktopAppInstaller.admx/adml that is included with the Microsoft Windows
11 Release 22H2 Administrative Templates (or newer).

## 18.10.17.3 Ensure 'Enable App Installer Hash Override' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Desktop App Installer\Enable App Installer Hash Override
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template DesktopAppInstaller.admx/adml that is included with the Microsoft Windows
11 Release 22H2 Administrative Templates (or newer).

## 18.10.17.4 Ensure 'Enable App Installer ms-appinstaller protocol' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Desktop App Installer\Enable App Installer ms-appinstaller protocol
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template DesktopAppInstaller.admx/adml that is included with the Microsoft Windows
11 Release 22H2 Administrative Templates (or newer).

## 18.10.26.1.1 Ensure 'Application: Control Event Log behavior when the log file reaches its maximum size' is set to 'Disabled' (Automated)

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

## 18.10.26.1.2 Ensure 'Application: Specify the maximum log file size (KB)' is set to 'Enabled: 32,768 or greater' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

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

## 18.10.26.2.1 Ensure 'Security: Control Event Log behavior when the log file reaches its maximum size' is set to 'Disabled' (Automated)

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

## 18.10.26.2.2 Ensure 'Security: Specify the maximum log file size (KB)' is set to 'Enabled: 196,608 or greater' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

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

## 18.10.26.3.1 Ensure 'Setup: Control Event Log behavior when the log file reaches its maximum size' is set to 'Disabled' (Automated)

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

## 18.10.26.3.2 Ensure 'Setup: Specify the maximum log file size (KB)' is set to 'Enabled: 32,768 or greater' (Automated)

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

## 18.10.26.4.1 Ensure 'System: Control Event Log behavior when the log file reaches its maximum size' is set to 'Disabled' (Automated)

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

## 18.10.26.4.2 Ensure 'System: Specify the maximum log file size (KB)' is set to 'Enabled: 32,768 or greater' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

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

## 18.10.29.2 Ensure 'Turn off Data Execution Prevention for Explorer' is set to 'Disabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\File Explorer\Turn off Data Execution Prevention for Explorer
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template Explorer.admx/adml that is included with the Microsoft Windows 7 & Server
2008 R2 Administrative Templates (or newer).

## 18.10.29.3 Ensure 'Turn off heap termination on corruption' is set to 'Disabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\File Explorer\Turn off heap termination on corruption
```

Note: This Group Policy path is provided by the Group Policy template
Explorer.admx/adml that is included with all versions of the Microsoft Windows
Administrative Templates.

## 18.10.29.4 Ensure 'Turn off shell protocol protected mode' is set to 'Disabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\File Explorer\Turn off shell protocol protected mode
```

Note: This Group Policy path is provided by the Group Policy template
WindowsExplorer.admx/adml that is included with all versions of the Microsoft Windows
Administrative Templates.

## 18.10.37.1 Ensure 'Turn off location' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Location and Sensors\Turn off location
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template Sensors.admx/adml that is included with the Microsoft Windows 7 & Server
2008 R2 Administrative Templates (or newer).

## 18.10.41.1 Ensure 'Allow Message Service Cloud Sync' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to

```text
Disabled:
Computer Configuration\Policies\Administrative Templates\Windows Components\Messaging\Allow Message Service Cloud Sync
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template Messaging.admx/adml that is included with the Microsoft Windows 10 Release
1709 Administrative Templates (or newer).

## 18.10.42.1 Ensure 'Block all consumer Microsoft account user authentication' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to

```text
Enabled:
Computer Configuration\Policies\Administrative Templates\Windows Components\Microsoft accounts\Block all consumer Microsoft account user authentication
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template MSAPolicy.admx/adml that is included with the Microsoft Windows 10 Release
1703 Administrative Templates (or newer).

## 18.10.43.5.1 Ensure 'Configure local setting override for reporting to Microsoft MAPS' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Microsoft Defender Antivirus\MAPS\Configure local setting override for reporting to Microsoft MAPS
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template WindowsDefender.admx/adml that is included with the Microsoft Windows 8.1 &
Server 2012 R2 Administrative Templates (or newer).

## 18.10.43.5.2 Ensure 'Join Microsoft MAPS' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Microsoft Defender Antivirus\MAPS\Join Microsoft MAPS
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template WindowsDefender.admx/adml that is included with the Microsoft Windows 8.1 &
Server 2012 R2 Administrative Templates (or newer).

## 18.10.43.6.1.1 Ensure 'Configure Attack Surface Reduction rules' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Microsoft Defender Antivirus\Microsoft Defender Exploit Guard\Attack Surface Reduction\Configure Attack Surface Reduction rules
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template WindowsDefender.admx/adml that is included with the Microsoft Windows 10
Release 1709 Administrative Templates (or newer).

## 18.10.43.6.1.2 Ensure 'Configure Attack Surface Reduction rules: Set the state for each ASR rule' is configured (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path so that
26190899-1602-49e8-8b27-eb1d0a1ce869, 3b576869-a4ec-4529-8536-b80a7769e899,
56a863a9-875e-4185-98a7-b882c64b5ce5, 5beb7efe-fd9a-4556-801d-275e5ffc04cc,
75668c1f-73b5-4cf0-bb93-3ecf5cb7cc84, 7674ba52-37eb-4a4f-a9a1-f0f9a1619a2c,
92e97fa1-2edf-4476-bdd6-9dd0b4dddc7b, 9e6c4e1f-7d60-472f-ba1a-a39ef669e4b2,
b2b3f03d-6a65-4f7b-a9c7-1c7ef74a9ba4, be9ba2d9-53ea-4cdc-84e5-9b1eeee46550,
d3e037e1-3eb8-44c8-a917-57927947596d, d4f940ab-401b-4efc-aadc-ad5f3c50688a, and
e6db77e5-3df2-4cf1-b95a-636979351e5b are each set to a value of 1:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Microsoft Defender Antivirus\Microsoft Defender Exploit Guard\Attack Surface Reduction\Configure Attack Surface Reduction rules: Set the state for each ASR rule
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template WindowsDefender.admx/adml that is included with the Microsoft Windows 10
Release 1709 Administrative Templates (or newer).

## 18.10.43.6.3.1 Ensure 'Prevent users and apps from accessing dangerous websites' is set to 'Enabled: Block' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Block:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Microsoft Defender Antivirus\Microsoft Defender Exploit Guard\Network Protection\Prevent users and apps from accessing dangerous websites
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template WindowsDefender.admx/adml that is included with the Microsoft Windows 10
Release 1709 Administrative Templates (or newer).

## 18.10.43.7.1 Ensure 'Enable file hash computation feature' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Microsoft Defender Antivirus\MpEngine\Enable file hash computation feature
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template WindowsDefender.admx/adml that is included with the Microsoft Windows 10
Release 2004 Administrative Templates (or newer).

## 18.10.43.10.1 Ensure 'Scan all downloaded files and attachments' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Microsoft Defender Antivirus\Real-Time Protection\Scan all downloaded files and attachments
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template WindowsDefender.admx/adml that is included with the Microsoft Windows 8.1 &
Server 2012 R2 Administrative Templates (or newer).

## 18.10.43.10.2 Ensure 'Turn off real-time protection' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Microsoft Defender Antivirus\Real-Time Protection\Turn off real-time protection
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template WindowsDefender.admx/adml that is included with the Microsoft Windows 8.1 &
Server 2012 R2 Administrative Templates (or newer).

## 18.10.43.10.3 Ensure 'Turn on behavior monitoring' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Microsoft Defender Antivirus\Real-Time Protection\Turn on behavior monitoring
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template WindowsDefender.admx/adml that is included with the Microsoft Windows 8.1 &
Server 2012 R2 Administrative Templates (or newer).

## 18.10.43.10.4 Ensure 'Turn on script scanning' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Microsoft Defender Antivirus\Real-Time Protection\Turn on script scanning
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template WindowsDefender.admx/adml that is included with the Microsoft Windows 11
Release 21H2 Administrative Templates (or newer).

## 18.10.43.12.1 Ensure 'Configure Watson events' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Microsoft Defender Antivirus\Reporting\Configure Watson events
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template WindowsDefender.admx/adml that is included with the Microsoft Windows 8.1 &
Server 2012 R2 Administrative Templates (or newer).

## 18.10.43.13.1 Ensure 'Scan removable drives' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Microsoft Defender Antivirus\Scan\Scan removable drives
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template WindowsDefender.admx/adml that is included with the Microsoft Windows 8.1 &
Server 2012 R2 Administrative Templates (or newer).

## 18.10.43.13.2 Ensure 'Turn on e-mail scanning' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Microsoft Defender Antivirus\Scan\Turn on e-mail scanning
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template WindowsDefender.admx/adml that is included with the Microsoft Windows 8.1 &
Server 2012 R2 Administrative Templates (or newer).

## 18.10.43.16 Ensure 'Configure detection for potentially unwanted applications' is set to 'Enabled: Block' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: Block:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Microsoft Defender Antivirus\Configure detection for potentially unwanted applications
```

Note: This Group Policy path is provided by the Group Policy template
WindowsDefender.admx/adml that is included with the Microsoft Windows 10 Release
1809 & Server 2019 Administrative Templates (or newer).

## 18.10.43.17 Ensure 'Turn off Microsoft Defender AntiVirus' is set to 'Disabled' (Automated)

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

## 18.10.51.1 Ensure 'Prevent the usage of OneDrive for file storage' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\OneDrive\Prevent the usage of OneDrive for file storage
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template SkyDrive.admx/adml that is included with the Microsoft Windows 8.1 & Server
2012 R2 Administrative Templates (or newer). However, we strongly recommend you
only use the version included with the Microsoft Windows 10 Release 1607 & Server
2016 Administrative Templates (or newer). Older versions of the templates had
conflicting settings in different template files for both OneDrive & SkyDrive, until it was
cleaned up properly in the above version.
Note #2: In older Microsoft Windows Administrative Templates, this setting was named
Prevent the usage of SkyDrive for file storage, but it was renamed starting with the
Windows 10 RTM (Release 1507) Administrative Templates.

## 18.10.56.1 Ensure 'Turn off Push To Install service' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Push to Install\Turn off Push To Install service
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template PushToInstall.admx/adml that is included with the Microsoft Windows 10
Release 1709 Administrative Templates (or newer).

## 18.10.57.2.2 Ensure 'Do not allow passwords to be saved' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop Connection Client\Do not allow passwords to be saved
```

Note: This Group Policy path is provided by the Group Policy template
TerminalServer.admx/adml that is included with all versions of the Microsoft Windows
Administrative Templates.

## 18.10.57.3.2.1 Ensure 'Restrict Remote Desktop Services users to a single Remote Desktop Services session' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop Session Host\Connections\Restrict Remote Desktop Services users to a single Remote Desktop Services session
```

Note: This Group Policy path is provided by the Group Policy template
TerminalServer.admx/adml that is included with all versions of the Microsoft Windows
Administrative Templates.
Note #2: In older Microsoft Windows Administrative Templates, this setting was named
Restrict Terminal Services users to a single remote session, but it was renamed starting
with the Windows 7 & Server 2008 R2 Administrative Templates.

## 18.10.57.3.3.1 Ensure 'Allow UI Automation redirection' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop Session Host\Device and Resource Redirection\Allow UI Automation redirection
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template TerminalServer.admx/adml that is included with the Microsoft Windows 10
Release 21H2 Administrative Templates (or newer).

## 18.10.57.3.3.2 Ensure 'Do not allow COM port redirection' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop Session Host\Device and Resource Redirection\Do not allow COM port redirection
```

Note: This Group Policy path is provided by the Group Policy template
TerminalServer.admx/adml that is included with all versions of the Microsoft Windows
Administrative Templates.

## 18.10.57.3.3.3 Ensure 'Do not allow drive redirection' is set to 'Enabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop Session Host\Device and Resource Redirection\Do not allow drive redirection
```

Note: This Group Policy path is provided by the Group Policy template
TerminalServer.admx/adml that is included with all versions of the Microsoft Windows
Administrative Templates.

## 18.10.57.3.3.4 Ensure 'Do not allow location redirection' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop Session Host\Device and Resource Redirection\Do not allow location redirection
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template TerminalServer.admx/adml that is included with the Microsoft Windows 10
Release 21H2 Administrative Templates (or newer).

## 18.10.57.3.3.5 Ensure 'Do not allow LPT port redirection' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop Session Host\Device and Resource Redirection\Do not allow LPT port redirection
```

Note: This Group Policy path is provided by the Group Policy template
TerminalServer.admx/adml that is included with all versions of the Microsoft Windows
Administrative Templates.

## 18.10.57.3.3.6 Ensure 'Do not allow supported Plug and Play device redirection' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop Session Host\Device and Resource Redirection\Do not allow supported Plug and Play device redirection
```

Note: This Group Policy path is provided by the Group Policy template
TerminalServer.admx/adml that is included with all versions of the Microsoft Windows
Administrative Templates.

## 18.10.57.3.3.7 Ensure 'Do not allow WebAuthn redirection' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop Session Host\Device and Resource Redirection\Do not allow WebAuthn redirection
```

Note: This Group Policy path is provided by the Group Policy template
TerminalServer.admx/adml that is included with the Microsoft Windows 11 Release
22H2 Administrative Templates (or newer).

## 18.10.57.3.9.1 Ensure 'Always prompt for password upon connection' is set to 'Enabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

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

## 18.10.57.3.9.2 Ensure 'Require secure RPC communication' is set to 'Enabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop Session Host\Security\Require secure RPC communication
```

Note: This Group Policy path is provided by the Group Policy template
TerminalServer.admx/adml that is included with all versions of the Microsoft Windows
Administrative Templates.

## 18.10.57.3.9.3 Ensure 'Require use of specific security layer for remote (RDP) connections' is set to 'Enabled: SSL' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: SSL:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop Session Host\Security\Require use of specific security layer for remote (RDP) connections
```

Note: This Group Policy path is provided by the Group Policy template
TerminalServer.admx/adml that is included with all versions of the Microsoft Windows
Administrative Templates.

## 18.10.57.3.9.4 Ensure 'Require user authentication for remote connections by using Network Level Authentication' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop Session Host\Security\Require user authentication for remote connections by using Network Level Authentication
```

Note: This Group Policy path is provided by the Group Policy template
TerminalServer.admx/adml that is included with all versions of the Microsoft Windows
Administrative Templates.
Note #2: In the Microsoft Windows Vista Administrative Templates, this setting was
initially named Require user authentication using RDP 6.0 for remote connections, but it
was renamed starting with the Windows Server 2008 (non-R2) Administrative
Templates.

## 18.10.57.3.9.5 Ensure 'Set client connection encryption level' is set to 'Enabled: High Level' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Enabled: High Level:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop Session Host\Security\Set client connection encryption level
```

Note: This Group Policy path is provided by the Group Policy template
TerminalServer.admx/adml that is included with all versions of the Microsoft Windows
Administrative Templates.

## 18.10.57.3.10.1 Ensure 'Set time limit for active but idle Remote Desktop Services sessions' is set to 'Enabled: 15 minutes or less, but not Never (0)' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled: 15 minutes or less, but not Never (0):

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop Session Host\Session Time Limits\Set time limit for active but idle Remote Desktop Services sessions
```

Note: This Group Policy path is provided by the Group Policy template
TerminalServer.admx/adml that is included with all versions of the Microsoft Windows
Administrative Templates.
Note #2: In older Microsoft Windows Administrative Templates, this setting was named
Set time limit for active but idle Terminal Services sessions, but it was renamed starting
with the Windows 7 & Server 2008 R2 Administrative Templates.

## 18.10.57.3.10.2 Ensure 'Set time limit for disconnected sessions' is set to 'Enabled: 1 minute' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled: 1 minute:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop Session Host\Session Time Limits\Set time limit for disconnected sessions
```

Note: This Group Policy path is provided by the Group Policy template
TerminalServer.admx/adml that is included with all versions of the Microsoft Windows
Administrative Templates.

## 18.10.57.3.11.1 Ensure 'Do not delete temp folders upon exit' is set to 'Disabled' (Automated)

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

## 18.10.57.3.11.2 Ensure 'Do not use temporary folders per session' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop Session Host\Temporary Folders\Do not use temporary folders per session
```

Note: This Group Policy path is provided by the Group Policy template
TerminalServer.admx/adml that is included with all versions of the Microsoft Windows
Administrative Templates.

## 18.10.58.1 Ensure 'Prevent downloading of enclosures' is set to 'Enabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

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

## 18.10.58.2 Ensure 'Turn on Basic feed authentication over HTTP' is set to 'Not configured' or 'Disabled' (STIG only) (Automated)

Level: STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to Not
configured or Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\RSS Feeds\Turn on Basic feed authentication over HTTP
```

Note: This Group Policy path is provided by the Group Policy template
InetRes.admx/adml that is included with all versions of the Microsoft Windows
Administrative Templates.

## 18.10.59.2 Ensure 'Allow Cloud Search' is set to 'Enabled: Disable Cloud Search' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled: Disable Cloud Search:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Search\Allow Cloud Search
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template Search.admx/adml that is included with the Microsoft Windows 10 Release
1709 Administrative Templates (or newer).

## 18.10.59.3 Ensure 'Allow indexing of encrypted files' is set to 'Disabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Search\Allow indexing of encrypted files
```

Note: This Group Policy path is provided by the Group Policy template
Search.admx/adml that is included with all versions of the Microsoft Windows
Administrative Templates.

## 18.10.59.4 Ensure 'Allow search highlights' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Search\Allow search highlights
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template Search.admx/adml that is included with the Microsoft Windows 10 Release
21H2 Administrative Templates (or newer).

## 18.10.63.1 Ensure 'Turn off KMS Client Online AVS Validation' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Software Protection Platform\Turn off KMS Client Online AVS Validation
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template AVSValidationGP.admx/adml that is included with the Microsoft Windows 10
RTM (Release 1507) Administrative Templates (or newer).

## 18.10.76.2.1 Ensure 'Configure Windows Defender SmartScreen' is set to 'Enabled: Warn and prevent bypass' (Automated)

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

## 18.10.76.2.2 Ensure 'Configure Windows Defender SmartScreen' is set to 'Enabled: Warn' or 'Enabled: Warn and prevent bypass' (STIG only) (Automated)

Level: STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Enabled: Warn or Enabled: Warn and prevent bypass:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Defender SmartScreen\Explorer\Configure Windows Defender SmartScreen
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template WindowsExplorer.admx/adml that is included with the Microsoft Windows 8.0 &
Server 2012 (non-R2) Administrative Templates (or newer).
Note #2: In older Microsoft Windows Administrative Templates, this setting was initially
named Configure Windows SmartScreen, but it was renamed starting with the Windows
10 Release 1703 Administrative Templates.

## 18.10.80.1 Ensure 'Allow suggested apps in Windows Ink Workspace' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Ink Workspace\Allow suggested apps in Windows Ink Workspace
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template WindowsInkWorkspace.admx/adml that is included with the Microsoft Windows
10 Release 1607 & Server 2016 Administrative Templates (or newer).

## 18.10.80.2 Ensure 'Allow Windows Ink Workspace' is set to 'Enabled: On, but disallow access above lock' OR 'Enabled: Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: On, but disallow access above lock OR Enabled: Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Ink Workspace\Allow Windows Ink Workspace
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template WindowsInkWorkspace.admx/adml that is included with the Microsoft Windows
10 Release 1607 & Server 2016 Administrative Templates (or newer).

## 18.10.81.1 Ensure 'Allow user control over installs' is set to 'Disabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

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

## 18.10.81.2 Ensure 'Always install with elevated privileges' is set to 'Disabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Installer\Always install with elevated privileges
```

Note: This Group Policy path is provided by the Group Policy template MSI.admx/adml
that is included with all versions of the Microsoft Windows Administrative Templates.

## 18.10.81.3 Ensure 'Prevent Internet Explorer security prompt for Windows Installer scripts' is set to 'Disabled' (Automated)

Level: L2 Domain Controller , L2 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Installer\Prevent Internet Explorer security prompt for Windows Installer scripts
```

Note: This Group Policy path is provided by the Group Policy template MSI.admx/adml
that is included with all versions of the Microsoft Windows Administrative Templates.
Note #2: In older Microsoft Windows Administrative Templates, this setting was initially
named Disable IE security prompt for Windows Installer scripts, but it was renamed
starting with the Windows 8.0 & Server 2012 (non-R2) Administrative Templates.

## 18.10.82.1 Ensure 'Enable MPR notifications for the system' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Logon Options\Enable MPR notifications for the system
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template WinLogon.admx/adml that is included with the Microsoft Windows 11 Release
22H2 Administrative Templates (or newer).

## 18.10.82.2 Ensure 'Sign-in and lock last interactive user automatically after a restart' is set to 'Disabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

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

## 18.10.87.1 Ensure 'Turn on PowerShell Script Block Logging' is set to 'Enabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows PowerShell\Turn on PowerShell Script Block Logging
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template PowerShellExecutionPolicy.admx/adml that is included with the Microsoft
Windows 10 RTM (Release 1507) Administrative Templates (or newer).

## 18.10.87.2 Ensure 'Turn on PowerShell Transcription' is set to 'Enabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows PowerShell\Turn on PowerShell Transcription
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template PowerShellExecutionPolicy.admx/adml that is included with the Microsoft
Windows 10 RTM (Release 1507) Administrative Templates (or newer).

## 18.10.89.1.1 Ensure 'Allow Basic authentication' is set to 'Disabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Remote Management (WinRM)\WinRM Client\Allow Basic authentication
```

Note: This Group Policy path is provided by the Group Policy template
WindowsRemoteManagement.admx/adml that is included with all versions of the Microsoft
Windows Administrative Templates.

## 18.10.89.1.2 Ensure 'Allow unencrypted traffic' is set to 'Disabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Remote Management (WinRM)\WinRM Client\Allow unencrypted traffic
```

Note: This Group Policy path is provided by the Group Policy template
WindowsRemoteManagement.admx/adml that is included with all versions of the Microsoft
Windows Administrative Templates.

## 18.10.89.1.3 Ensure 'Disallow Digest authentication' is set to 'Enabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Remote Management (WinRM)\WinRM Client\Disallow Digest authentication
```

Note: This Group Policy path is provided by the Group Policy template
WindowsRemoteManagement.admx/adml that is included with all versions of the Microsoft
Windows Administrative Templates.

## 18.10.89.2.1 Ensure 'Allow Basic authentication' is set to 'Disabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Remote Management (WinRM)\WinRM Service\Allow Basic authentication
```

Note: This Group Policy path is provided by the Group Policy template
WindowsRemoteManagement.admx/adml that is included with all versions of the Microsoft
Windows Administrative Templates.

## 18.10.89.2.2 Ensure 'Allow remote server management through WinRM' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to

```text
Disabled:
Computer Configuration\Administrative Templates\Windows Components\Windows Remote Management (WinRM)\WinRM Service\Allow remote server management through WinRM
```

Note: This Group Policy path is provided by the Group Policy template
WindowsRemoteManagement.admx/adml that is included with all versions of the Microsoft
Windows Administrative Templates.
Note #2: In older Microsoft Windows Administrative Templates, this setting was initially
named Allow automatic configuration of listeners, but it was renamed starting with the
Windows 8.0 & Server 2012 (non-R2) Administrative Templates.

## 18.10.89.2.3 Ensure 'Allow unencrypted traffic' is set to 'Disabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Remote Management (WinRM)\WinRM Service\Allow unencrypted traffic
```

Note: This Group Policy path is provided by the Group Policy template
WindowsRemoteManagement.admx/adml that is included with all versions of the Microsoft
Windows Administrative Templates.

## 18.10.89.2.4 Ensure 'Disallow WinRM from storing RunAs credentials' is set to 'Enabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Remote Management (WinRM)\WinRM Service\Disallow WinRM from storing RunAs credentials
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template WindowsRemoteManagement.admx/adml that is included with the Microsoft
Windows 8.0 & Server 2012 (non-R2) Administrative Templates (or newer).

## 18.10.90.1 Ensure 'Allow Remote Shell Access' is set to 'Disabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Remote Shell\Allow Remote Shell Access
```

Note: This Group Policy path is provided by the Group Policy template
WindowsRemoteShell.admx/adml that is included with all versions of the Microsoft
Windows Administrative Templates.

## 18.10.92.2.1 Ensure 'Prevent users from modifying settings' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Security\App and browser protection\Prevent users from modifying settings
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template WindowsDefenderSecurityCenter.admx/adml that is included with the Microsoft
Windows 10 Release 1709 Administrative Templates (or newer).

## 18.10.93.1.1 Ensure 'No auto-restart with logged on users for scheduled automatic updates installations' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Update\Legacy Policies\No auto-restart with logged on users for scheduled automatic updates installations
```

Note: This Group Policy path is provided by the Group Policy template
WindowsUpdate.admx/adml that is included with all versions of the Microsoft Windows
Administrative Templates.
Note #2: In older Microsoft Windows Administrative Templates, this setting was initially
named No auto-restart for scheduled Automatic Updates installations, but it was
renamed starting with the Windows 7 & Server 2008 R2 Administrative Templates.

## 18.10.93.2.1 Ensure 'Configure Automatic Updates' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Update\Manage end user experience\Configure Automatic Updates
```

Note: This Group Policy path is provided by the Group Policy template
WindowsUpdate.admx/adml that is included with all versions of the Microsoft Windows
Administrative Templates.

## 18.10.93.2.2 Ensure 'Configure Automatic Updates: Scheduled install day' is set to '0 - Every day' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to 0 -
Every day:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Update\Manage end user experience\Configure Automatic
Updates: Scheduled install day
```

Note: This Group Policy path is provided by the Group Policy template
WindowsUpdate.admx/adml that is included with all versions of the Microsoft Windows
Administrative Templates.

## 18.10.93.4.1 Ensure 'Manage preview builds' is set to 'Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Update\Manage updates offered from Windows Update\Manage preview builds
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template WindowsUpdate.admx/adml that is included with the Microsoft Windows 10
Release 1709 Administrative Templates (or newer).

## 18.10.93.4.2 Ensure 'Select when Preview Builds and Feature Updates are received' is set to 'Enabled: 180 or more days' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled: 180 or more days:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Update\Manage updates offered from Windows Update\Select when Preview Builds and Feature Updates are received
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template WindowsUpdate.admx/adml that is included with the Microsoft Windows 10
Release 1607 & Server 2016 Administrative Templates (or newer).
Note #2: In older Microsoft Windows Administrative Templates, this setting was initially
named Select when Feature Updates are received, but it was renamed to Select when
Preview Builds and Feature Updates are received starting with the Windows 10 Release
1709 Administrative Templates.

## 18.10.93.4.3 Ensure 'Select when Quality Updates are received' is set to 'Enabled: 0 days' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:0 days:

```text
Computer Configuration\Policies\Administrative Templates\Windows Components\Windows Update\Manage updates offered from Windows Update\Select when Quality Updates are received
```

Note: This Group Policy path does not exist by default. An updated Group Policy
template (WindowsUpdate.admx/adml) is required - it is included with the Microsoft
Windows 10 Release 1607 & Server 2016 Administrative Templates (or newer).

## 19.1.3.1 Ensure 'Enable screen saver' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
User Configuration\Policies\Administrative Templates\Control Panel\Personalization\Enable screen saver
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template ControlPanelDisplay.admx/adml that is included with the Microsoft Windows 7
& Server 2008 R2 Administrative Templates (or newer).

## 19.1.3.2 Ensure 'Password protect the screen saver' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
User Configuration\Policies\Administrative Templates\Control Panel\Personalization\Password protect the screen saver
```

Note: This Group Policy path is provided by the Group Policy template
ControlPanelDisplay.admx/adml that is included with all versions of the Microsoft
Windows Administrative Templates.

## 19.1.3.3 Ensure 'Screen saver timeout' is set to 'Enabled: 900 seconds or fewer, but not 0' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Enabled: 900 or fewer, but not 0:

```text
User Configuration\Policies\Administrative Templates\Control Panel\Personalization\Screen saver timeout
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template ControlPanelDisplay.admx/adml that is included with the Microsoft Windows 7
& Server 2008 R2 Administrative Templates (or newer).

## 19.5.1.1 Ensure 'Turn off toast notifications on the lock screen' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
User Configuration\Policies\Administrative Templates\Start Menu and Taskbar\Notifications\Turn off toast notifications on the lock screen
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template WPN.admx/adml that is included with the Microsoft Windows 8.0 & Server 2012
(non-R2) Administrative Templates (or newer).

## 19.6.6.1.1 Ensure 'Turn off Help Experience Improvement Program' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to

```text
Enabled:
User Configuration\Policies\Administrative Templates\System\Internet Communication Management\Internet Communication Settings\Turn off Help Experience Improvement Program
```

Note: This Group Policy path is provided by the Group Policy template
HelpAndSupport.admx/adml that is included with all versions of the Microsoft Windows
Administrative Templates.

## 19.7.4.1 Ensure 'Do not preserve zone information in file attachments' is set to 'Disabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
User Configuration\Policies\Administrative Templates\Windows Components\Attachment Manager\Do not preserve zone information in file attachments
```

Note: This Group Policy path is provided by the Group Policy template
AttachmentManager.admx/adml that is included with all versions of the Microsoft
Windows Administrative Templates.

## 19.7.4.2 Ensure 'Notify antivirus programs when opening attachments' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
User Configuration\Policies\Administrative Templates\Windows Components\Attachment Manager\Notify antivirus programs when opening attachments
```

Note: This Group Policy path is provided by the Group Policy template
AttachmentManager.admx/adml that is included with all versions of the Microsoft
Windows Administrative Templates.

## 19.7.7.1 Ensure 'Configure Windows spotlight on lock screen' is set to Disabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
User Configuration\Policies\Administrative Templates\Windows Components\Cloud Content\Configure Windows spotlight on lock screen
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template CloudContent.admx/adml that is included with the Microsoft Windows 10
Release 1607 & Server 2016 Administrative Templates (or newer).

## 19.7.7.2 Ensure 'Do not suggest third-party content in Windows spotlight' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
User Configuration\Policies\Administrative Templates\Windows Components\Cloud Content\Do not suggest third-party content in Windows spotlight
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template CloudContent.admx/adml that is included with the Microsoft Windows 10
Release 1607 & Server 2016 Administrative Templates (or newer).

## 19.7.7.3 Ensure 'Do not use diagnostic data for tailored experiences' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
User Configuration\Policies\Administrative Templates\Windows Components\Cloud Content\Do not use diagnostic data for tailored experiences
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template CloudContent.admx/adml that is included with the Microsoft Windows 10
Release 1703 Administrative Templates (or newer).

## 19.7.7.4 Ensure 'Turn off all Windows spotlight features' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
User Configuration\Policies\Administrative Templates\Windows Components\Cloud Content\Turn off all Windows spotlight features
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template CloudContent.admx/adml that is included with the Microsoft Windows 10
Release 1607 & Server 2016 Administrative Templates (or newer).

## 19.7.7.5 Ensure 'Turn off Spotlight collection on Desktop' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to
Enabled:

```text
User Configuration\Policies\Administrative Templates\Windows Components\Cloud Content\Turn off Spotlight collection on Desktop
```

Note: This Group Policy path may not exist by default. It is provided by the Group Policy
template CloudContent.admx/adml that is included with the Microsoft Windows 11
Release 21H2 Administrative Templates (or newer).

## 19.7.25.1 Ensure 'Prevent users from sharing files within their profile.' is set to 'Enabled' (Automated)

Level: L1

To establish the recommended configuration via GP, set the following UI path to

```text
Enabled:
User Configuration\Policies\Administrative Templates\Windows Components\Network Sharing\Prevent users from sharing files within their profile.
```

Note: This Group Policy path is provided by the Group Policy template
Sharing.admx/adml that is included with all versions of the Microsoft Windows
Administrative Templates.

## 19.7.40.1 Ensure 'Always install with elevated privileges' is set to 'Disabled' (Automated)

Level: L1 Domain Controller , L1 Member Server , STIG Domain Controller , STIG Member Server

To establish the recommended configuration via GP, set the following UI path to
Disabled:

```text
User Configuration\Policies\Administrative Templates\Windows Components\Windows Installer\Always install with elevated privileges
```

Note: This Group Policy path is provided by the Group Policy template MSI.admx/adml
that is included with all versions of the Microsoft Windows Administrative Templates.

## 19.7.42.2.1 Ensure 'Prevent Codec Download' is set to 'Enabled' (Automated)

Level: L2

To establish the recommended configuration via GP, set the following UI path to

```text
Enabled:
User Configuration\Policies\Administrative Templates\Windows Components\Windows Media Player\Playback\Prevent Codec Download
```

Note: This Group Policy path is provided by the Group Policy template
WindowsMediaPlayer.admx/adml that is included with all versions of the Microsoft
Windows Administrative Templates.

## 20.1 Ensure 'Accounts require passwords' (Manual)

Level: STIG Domain Controller , STIG Member Server

Configure all enabled accounts to require passwords.
Note: The password required flag can be set by entering the following on a command
line: "Net user [username] /passwordreq:yes", substituting [username] with the name of
the user account.

## 20.2 Ensure 'Active Directory AdminSDHolder object is configured with proper audit settings' (STIG DC only) (Manual)

Level: STIG Domain Controller

Configure the audit settings for AdminSDHolder object to include at least the following:
Type - Fail, Principal - Everyone, Access - Full Control, Inherited from - None,
and Applies to - This object only
• Open Active Directory Users and Computers
• Ensure Advanced Features is selected in the View menu
• Select System under the domain being reviewed
• Right-click the AdminSDHolder object
• Select Properties
• Select the Security tab
• Select the Advanced button
• Select the Auditing tab.
Configure the above audit permission settings.
Note: The success types listed below are defaults. Where Special is listed in the
summary screens for Access, detailed Permissions are provided for reference. Various
Properties selections may also exist by default.
• Type - Success
• Principal - Everyone
• Access - Special
• Inherited from - None
• Applies to - This object only
• (Access - Special = Write all properties, Modify permissions, Modify owner)
Two instances with the following summary information will be listed:
• Type - Success
• Principal - Everyone
• Access - (blank)
• Inherited from - (CN of domain)
• Applies to - Descendant Organizational Unit objects

## 20.3 Ensure 'Active Directory Domain Controllers Organizational Unit (OU) object have the proper access control permissions' (STIG DC only) (Manual)

Level: STIG Domain Controller

Limit the permissions on the Domain Controllers OU to restrict changes to: System,
Domain Admins, Enterprise Admins, and Administrators.
• Open Active Directory Users and Computers
• Ensure Advanced Features is selected in the View menu
• Select the Domain Controllers OU
• Right-click and select Properties
• Select the Security tab
Ensure the permissions are set to the above recommendation.
Note: The default permissions listed below satisfy this requirement. The permissions
shown are at the summary level. More detailed permissions can be viewed by selecting
the Advanced button, the desired Permission entry, and the View or Edit button.
Note #2: Except where noted otherwise, the special permissions may include a wide
range of permissions and properties and are acceptable for this requirement.
Summary:
CREATOR OWNER - Special permissions, SELF - Special permissions, and

```text
Authenticated Users - Read, Special permissions
```

The special permissions for Authenticated Users are Read types. If detailed
permissions include any Create, Delete, Modify, or Write Permissions or Properties it is
not in compliance with this recommendation.
Detailed:
SYSTEM - Full Control, Domain Admins - Read, Write, Create all child objects,

```text
Generate resultant set of policy (logging), Generate resultant set of policy
```

(planning), Special permissions, Enterprise Admins - Full Control, Key Admins -
Special permissions, Enterprise Key Admins - Special permissions,

```text
Administrators - Read, Write, Create all child objects, Generate resultant set of policy (logging), and Generate resultant set of policy (planning),
```

Special permissions, Pre-Windows 2000 Compatible Access - Special permissions,
and ENTERPRISE DOMAIN CONTROLLERS - Read, Special permissions
Note: The Special permissions for Pre-Windows 2000 Compatible Access are Read
types.
Note #2: If detailed permissions include any Create, Delete, Modify, or Write
Permissions or Properties it is not in compliance with this recommendation.

## 20.4 Ensure 'Active Directory Domain Controllers Organizational Unit (OU) object is configured with proper audit settings' (STIG DC only) (Manual)

Level: STIG Domain Controller

Configure the audit settings for Domain Controllers Organizational Unit (OU) object to
include at least the following: Type - Fail, Principal - Everyone, Access - Full
Control, and Inherited from - None.
• Open Active Directory Users and Computers
• Ensure Advanced Features is selected in the View menu
• Select System under the domain being reviewed
• Right-click the Domain Controllers Organizational Unit (OU) object and select
Properties
• Select the Security tab
• Select the Advanced button
• Select the Auditing tab
Note: These audit settings apply to this object and all descendant objects.
Note #2: The success types listed below are defaults. Where Special is listed in the
summary screens for Access, detailed Permissions are provided for reference. Various
Properties selections may also exist by default.
• Type - Success
• Principal - Everyone
• Access - Special
• Inherited from - None
• (Access - Special = Write all properties, All extended rights, Change RID master)
Two instances with the following summary information will be listed:
• Type - Success
• Principal - Everyone
• Access - (blank)
• Inherited from - (CN of domain)

## 20.5 Ensure 'Active Directory Domain object is configured with proper audit settings' (STIG DC only) (Manual)

Level: STIG Domain Controller

Configure audit settings for Domain object to include at least the following:: Type -
Fail, Principal - Everyone, Access - Full Control, and Inherited from - None.
These audit settings apply to this object only.
• Open Active Directory Users and Computers
• Ensure Advanced Features is selected in the View menu
• Select System under the domain being reviewed
• Right-click the Domain object and select Properties
• Select the Security tab
• Select the Advanced button
• Select the Auditing tab
Note: The success types listed below are defaults. Where Special is listed in the
summary screens for Access, detailed Permissions are provided for reference. Various
Properties selections may also exist by default.
Two instances with the following summary information will be listed:
• Type - Success
• Principal - Everyone
• Access - (blank)
• Inherited from - None
• Applies to - Special
OR
• Type - Success
• Principal - Domain Users
• Access - All extended rights
• Inherited from - None
Applies to - This object only
• Type - Success
• Principal - Administrators
• Access - All extended rights
• Inherited from - None
Applies to - This object only
OR
• Type - Success
• Principal - Everyone
• Access - Special
• Inherited from - None
Applies to - This object only (Access - Special = Permissions: Write all properties,
Modify permissions, Modify owner)

## 20.6 Ensure 'Active Directory Group Policy objects are configured with proper audit settings' (STIG DC only) (Manual)

Level: STIG Domain Controller

Configure the audit settings for Group Policy objects to include at least the following:
Type - Fail, Principal - Everyone, Access - Full Control, and Inherited from -
None.
Note: These audit settings apply to this object and all descendant objects or
Descendant groupPolicyContainer objects.
• Open Active Directory Users and Computers
• Ensure Advanced Features is selected in the View menu
• Select System under the domain being reviewed
• Right-click Policies and select Properties
• Select the Security tab
• Select the Advanced button
• Select the Auditing tab
Ensure at least the above auditing permissions are set.
Note: The three Success types listed below are defaults inherited from the Parent
Object. Where Special is listed in the summary screens for Access, detailed
Permissions are provided for reference.
• Type - Success
• Principal - Everyone
• Access - Special (Permissions: Write all properties, Modify permissions;
Properties: all "Write" type selected)
• Inherited from - Parent Object
Applies to - Descendant groupPolicyContainer objects
Two instances with the following summary information will be listed:
• Type - Success
• Principal - Everyone
• Access - blank (Permissions: none selected; Properties: one instance - Write
gPLink, one instance - Write gPOptions)
• Inherited from - Parent Object
Applies to - Descendant Organization Unit Objects

## 20.7 Ensure 'Active Directory Group Policy objects have proper access control permissions' (STIG DC only) (Manual)

Level: STIG Domain Controller

Maintain the permissions on Group Policy objects to not allow greater than Read and
Apply group policy for standard user accounts or groups.
The default permissions below meet this requirement:

```text
Authenticated Users - Read, Apply group policy, Special permissions
```

The special permissions for Authenticated Users are for Read-type Properties.
CREATOR OWNER - Special permissions, SYSTEM - Read, Write, Create all child
objects, Delete all child objects, Special permissions, Domain Admins - Read,

```text
Write, Create all child objects, Delete all child objects, Special
```

permissions, Enterprise Admins - Read, Write, Create all child objects, Delete
all child objects, Special permissions, and ENTERPRISE DOMAIN CONTROLLERS -

```text
Read, Special permissions
```

Document any other access permissions that allow the objects to be updated with the
ISSO.
The Domain Admins and Enterprise Admins will not have the Delete all child objects
permission on the two default Group Policy objects: Default Domain Policy and Default
Domain Controllers Policy. They will have this permission on created Group Policy
objects.

## 20.8 Ensure 'Active Directory Infrastructure object is configured with proper audit settings' (STIG DC only) (Manual)

Level: STIG Domain Controller

Configure the audit settings for Infrastructure object to include at least the following:
Type - Fail, Principal - Everyone, Access - Full Control, and Inherited from -
None.
• Open Active Directory Users and Computers
• Ensure Advanced Features is selected in the View menu
• Select System under the domain being reviewed
• Right-click the Infrastructure object and select Properties
• Select the Security tab
• Select the Advanced button
• Select the Auditing tab
Configure the above audit permission settings.
Note: The success types listed below are defaults. Where Special is listed in the
summary screens for Access, detailed Permissions are provided for reference. Various
Properties selections may also exist by default.
• Type - Success
• Principal - Everyone
• Access - Special
• Inherited from - None
• (Access - Special = Write all properties, All extended rights, Change RID master)
Two instances with the following summary information will be listed:
• Type - Success
• Principal - Everyone
• Access - (blank)
• Inherited from - (CN of domain)

## 20.9 Ensure 'Active Directory RID Manager$ object is configured with proper audit settings' (STIG DC only) (Manual)

Level: STIG Domain Controller

Configure the audit settings for RID Manager$ object to include at least the following:
Type - Fail, Principal - Everyone, Access - Full Control, and Inherited from -

```text
None
```

• Open Active Directory Users and Computers
• Ensure Advanced Features is selected in the View menu
• Select System under the domain being reviewed
• Right-click the RID Manager$ object and select Properties
• Select the Security tab
• Select the Advanced button
• Select the Auditing tab
Configure the above audit permissions.
Note: The success types listed below are defaults. Where Special is listed in the
summary screens for Access, detailed Permissions are provided for reference. Various
Properties selections may also exist by default.
• Type - Success
• Principal - Everyone
• Access - Special
• Inherited from - None
• (Access - Special = Write all properties, All extended rights, Change RID master)
Two instances with the following summary information will be listed:
• Type - Success
• Principal - Everyone
• Access - (blank)
• Inherited from - (CN of domain)

## 20.10 Ensure 'Active Directory SYSVOL directory must have the proper access control permissions' (STIG DC only) (Manual)

Level: STIG Domain Controller

Modify permissions on the SYSVOL directory, if necessary. Do not allow greater than
Read & execute permissions for standard user accounts or groups. The defaults below
meet this requirement:
• Open File Explorer
• Navigate to \Windows\SYSVOL (or the directory noted previously if different)
• Right-click the directory and select properties
• Select the Security tab
• Click Advanced
Configure the audit permission settings.
C:\Windows\SYSVOL Type - "Allow" for all Inherited from - "None" for all
Principal - Access - Applies to
Authenticated Users - Read & execute - This folder, subfolder, and files,
Server Operators - Read & execute- This folder, subfolder, and files,

```text
Administrators - Special - This folder only (Special = Basic Permissions: all
```

selected except Full control), CREATOR OWNER - Full control - Subfolders and
files only, Administrators - Full control - Subfolders and files only, and

```text
SYSTEM - Full control - This folder, subfolders, and files
```

## 20.11 Ensure 'Active Directory user accounts are configured to require the use of a Common Access Card (CAC), Personal Identity Verification (PIV)-compliant hardware token, or Alternate Logon Token (ALT)' (STIG DC only) (Manual)

Level: STIG Domain Controller

To configure all user accounts, including administrator accounts in Active Directory to
enable the option Smart card is required for interactive logon, do the following:
• Open Active Directory Users and Computer
• Right click the user account and select properties
• Select the account tab
• Ensure Smart card is required for interactive logon is checked

## 20.12 Ensure 'Administrative accounts can not be used with applications that access the Internet, such as web browsers, or with potential Internet sources, such as email' (Manual)

Level: STIG Domain Controller , STIG Member Server

Establish a policy, at minimum, to prohibit administrative accounts from using
applications that access the Internet, such as web browsers, or with potential Internet
sources, such as email. Ensure the policy is enforced.
Note: The organization may use technical means such as whitelisting to prevent the
use of browsers and mail applications to enforce this requirement.

## 20.13 Ensure 'Audit records must be backed up to a different system or media than the system being audited' (Manual)

Level: STIG Domain Controller , STIG Member Server

Establish and implement a process for backing up log data to another system or media
other than the system being audited.

## 20.14 Ensure 'Automated mechanisms must be employed to determine the state of system components...' (Manual)

Level: STIG Domain Controller , STIG Member Server

Install a DoD approved HBSS software and ensure it is operating continuously. In
addition, a documented configuration for an installed HBSS or if the HBSS software
needs to be created.

## 20.15 Ensure 'Data files owned by users must be on a different logical partition from the directory server data files' (STIG DC only) (Manual)

Level: STIG Domain Controller , STIG Member Server

Move shares used to store files owned by users to a different logical partition than the
directory server data files.

## 20.16 Ensure 'Default permissions for the HKEY_LOCAL_MACHINE registry hive must be maintained' (Manual)

Level: STIG Domain Controller , STIG Member Server

Maintain the default permissions for the registry keys of the HKEY_LOCAL_MACHINE
hive as noted below.
• Open Regedit
• Right-click on the registry areas noted below
Select Permissions and the Advanced button.
HKEY_LOCAL_MACHINE\SECURITY
Type - "Allow" for all
Inherited from - "None" for all
Principal - Access - Applies to
SYSTEM - Full Control - This key and subkeys, and Administrators - Special -

```text
This key and subkeys
```

HKEY_LOCAL_MACHINE\SOFTWARE
Type - "Allow" for all
Inherited from - "None" for all
Principal - Access - Applies to
Users - Read - This key and subkeys, Administrators - Full Control - This key
and subkeys, SYSTEM - Full Control - This key and subkeys, CREATOR OWNER - Full
Control - This key and subkeys, and ALL APPLICATION PACKAGES - Read - This key

```text
and subkeys
```

HKEY_LOCAL_MACHINE\SYSTEM
Type - "Allow" for all
Inherited from - "None" for all
Principal - Access - Applies to:

```text
Users - Read - This key and subkeys
```

Administrators - Full Control - This key and subkeys, SYSTEM - Full Control -
This key and subkeys, CREATOR OWNER - Full Control - Subkeys only, and ALL

```text
APPLICATION PACKAGES - Read - This key and subkeys
```

Note: Microsoft has given Read permission to the SOFTWARE and SYSTEM registry
keys in Windows Server 2019 to the following SID: S-1-15-3-1024-1065365936-

```text
1281604716-3511738428-1654721687-432734479-3232135806-4053264122-3456934681
```

this is in compliance with the recommendation.

## 20.17 Ensure 'Deny-all, permit-by-exception policy to allow the execution of authorized software programs' (Manual)

Level: STIG Domain Controller , STIG Member Server

Configure an application allow-listing program to employ a deny-all, permit-by-exception
policy to allow the execution of authorized software programs.
If AppLocker is used, it is configured through group policy:

```text
Computer Configuration\Windows Settings\Security Settings\Application Control Policies\AppLocker
```

Implementation guidance for AppLocker is available in the NSA paper: Application
Whitelisting using Microsoft AppLocker.

## 20.18 Ensure 'Directory data (outside the root DSE) of a non- public directory is configured' (STIG DC only) (Manual)

Level: STIG Domain Controller

Configure directory data outside the root DSE)of a non-public directory to prevent
anonymous access.
For Active Directory, there are multiple configuration items that could enable
anonymous access.
Changing the access permissions on the domain naming context object (from the
secure defaults) could enable anonymous access. If the check procedures indicate this
is the cause, the process that was used to change the permissions should be reversed.
This could have been through the Windows Support Tools ADSI Edit console
(adsiedit.msc).
The dsHeuristics option is used. This is addressed in check V-8555 in the Active
Directory Forest STIG.

## 20.19 Ensure 'Directory service must be configured to terminate LDAP-based network connections to the directory server after five minutes of inactivity' (STIG DC only) (Manual)

Level: STIG Domain Controller

Configure the directory service to terminate LDAP-based network connections to the
directory server after 300 (5 minutes) or less of inactivity:
• Open an elevated Command Prompt (run as administrator), type ntdsutil
• At the ntdsutil: prompt: type LDAP policies
• At the ldap policy: prompt: type connections
• At the server connections: prompt: type connect to server [host-name] (where
[host-name] is the computer name of the domain controller)
• At the server connections: prompt, type q
• At the ldap policy: prompt: type Set MaxConnIdleTime to 300
• Type Commit Changes to save
• Type Show values to verify changes
• Type _q _at the ldap policy: and ntdsutil: prompts to exit

## 20.20 Ensure 'DoD Interoperability Root CA cross-certificates' are installed in the 'Untrusted Certificates Store' on unclassified systems (Manual)

Level: STIG Domain Controller , STIG Member Server

Install the following DoD Root CA certificates in the Untrusted Certificates Store:

```text
DoD Root CA 2 - DoD Interoperability Root CA 1 -
```

A8C27332CCB4CA49554CE55D34062A7DD2850C02 and DoD Root CA 3 - DoD

```text
Interoperability Root CA 2 - AC06108CA348CC03B53795C64BF84403C1DBD341
```

Note: The InstallRoot tool is available on IASE at http://iase.disa.mil/pki-
pke/Pages/tools.aspx.
Note #2: The Certificate Store can be loaded by executing the Microsoft Management
Console (MMC) and loading the Certificates snap-in.

## 20.21 Ensure 'DoD Root Certificate Authority (CA) certificates' are installed in the 'Trusted Root Store' (Manual)

Level: STIG Domain Controller , STIG Member Server

Install the following DoD Root CA certificates in the Trusted Certificate Store:
DoD Root CA 2, DoD Root CA 3, DoD Root CA 4, and DoD Root CA 5
With the Value for the thumbprint filed as followed:
DoD Root CA 2 Thumbprint: 8C941B34EA1EA6ED9AE2BC54CF687252B4C9B561 Valid to:
Wednesday, December 5, 2029
DoD Root CA 3 Thumbprint: D73CA91102A2204A36459ED32213B467D7CE97FB Valid to:
Sunday, December 30, 2029
DoD Root CA 4 Thumbprint: B8269F25DBD937ECAFD4C35A9838571723F2D026 Valid to:
Sunday, July 25, 2032
DoD Root CA 5 Thumbprint: 4ECB5CC3095670454DA1CBD410FC921F46B8564B Valid to:
Friday, June 14, 2041
Note: The InstallRoot tool is available on IASE at http://iase.disa.mil/pki-
pke/Pages/tools.aspx.
Note #2: The Certificate Store can be loaded by executing the Microsoft Management
Console (MMC) and loading the Certificates snap-in.

## 20.22 Ensure 'Domain Controller PKI certificates must be issued by the DoD PKI or an approved External Certificate Authority' (STIG DC only) (Manual)

Level: STIG Domain Controller

Install DoD PKI or an approved ECA certificates.
Note: The Global Directory Service (GDS) website provides an online source for
approved certificates.
Note #2: DoD Public Key Enablement (PKE) Engineering Support maintains the
InstallRoot utility to manage DoD supported root certificates on Windows computers,
which includes a list of authorized CAs. The utility package can be downloaded from the
PKI and PKE Tools page on IASE.

## 20.23 Ensure 'Domain controllers have a PKI server certificate' (STIG DC only) (Manual)

Level: STIG Domain Controller

If no certificate exists, install an approved certificate on the Domain Controller.
Note: The Certificate Store can be loaded by executing the Microsoft Management
Console (MMC) and loading the Certificates snap-in (Computer account).

## 20.24 Ensure 'Domain Controllers run on a machine dedicated to that function' (STIG DC only) (Manual)

Level: STIG Domain Controller

Remove any Roles and Features or Programs and Features that are not required for the
domain controller to function.

## 20.25 Ensure 'Domain-joined systems have a Trusted Platform Module (TPM) enabled and ready for use' (Manual)

Level: STIG Domain Controller , STIG Member Server

Ensure that domain-joined systems have a TPM that is configured for use. (Versions 2.0
or 1.2 support Credential Guard.)
Execute tpm.msc for configuration options in the Windows Operating System.

## 20.26 Ensure 'Emergency accounts must be automatically removed or disabled after the crisis is resolved or within 72 hours' (Manual)

Level: STIG Domain Controller , STIG Member Server

Remove any emergency administrator accounts after a crisis has been resolved or
configure the accounts to automatically expire within 72 hours.
Domain accounts can be configured with an account expiration date, under Account
properties.
Local accounts can be configured to expire with the following command:
• Open the Command Prompt
• Type Net user [username] /expires:[mm/dd/yyyy] where username is the name of
the temporary user account

## 20.27 Ensure 'Event Viewer must be protected from unauthorized modification and deletion' (Manual)

Level: STIG Domain Controller , STIG Member Server

To establish the recommended configuration, set the NTFS permissions on the file
below to TrustedInstaller - Full Control, Administrators - Read & Execute,
SYSTEM - Read & Execute, Users - Read & Execute, ALL APPLICATION PACKAGES -
Read & Execute, and ALL RESTRICTED APPLICATION PACKAGES - Read & Execute:

```text
%SystemRoot%\ System32\Eventvwr.exe
```

## 20.28 Ensure 'Fax Server role' is set to 'Not Installed' (Manual)

Level: STIG Domain Controller , STIG Member Server

To Uninstall the Fax Server role:
• Start "Server Manager"
• Select the server with the role
• Scroll down to "ROLES AND FEATURES" in the right pane
• Select "Remove Roles and Features" from the drop-down "TASKS" list
• Select the appropriate server on the "Server Selection" page and click "Next"
• Deselect "Fax Server" on the "Roles" page
• Click "Next" and "Remove" as prompted (if installed).

## 20.29 Ensure 'FTP servers are configured to prevent access to the system drive' (Manual)

Level: STIG Domain Controller , STIG Member Server

Configure the FTP sites to allow access only to specific FTP shared resources. Do not
allow access to other areas of the system.

## 20.30 Ensure 'FTP servers must be configured to prevent anonymous logons' (Manual)

Level: STIG Domain Controller , STIG Member Server

To configure the FTP service to prevent anonymous logons:
• Open Internet Information Services (IIS) Manager
• Select the server, double-click FTP Authentication
• Select Anonymous Authentication
• Select Disabled under Actions

## 20.31 Ensure 'Host-based firewall is installed and enabled' (Manual)

Level: STIG Domain Controller , STIG Member Server

Install and enable a host-based firewall on the system.

## 20.32 Ensure 'krbtgt account password' is no more than '180 days old' (STIG DC only) (Manual)

Level: STIG Domain Controller

Reset the krbtgt account password via PowerShell. PowerShell scripts to reset the
password can be found at the following Microsoft webpage: Browse code samples |
Microsoft Docs
Note: The password must be changed twice to effectively remove the password history.
Changing the password once and waiting for replication to complete and then changing
again reduces the risk of issues. Changing the password twice in rapid succession
forces clients to re-authenticate (including application services) but is desired if a
compromise is suspected.

## 20.33 Ensure 'Local volumes must use a format that supports NTFS attributes' (Manual)

Level: STIG Domain Controller , STIG Member Server

Format volumes to use NTFS or ReFS.

## 20.34 Ensure 'Manually managed application account passwords are 15 characters in length' (Manual)

Level: STIG Domain Controller , STIG Member Server

Establish a policy that requires application/service account passwords that are manually
managed to be 15 characters or more in length. Ensure that the policy is enforced.

## 20.35 Ensure 'Manually managed application account passwords be changed at least annually or when a system administrator with knowledge of the password leaves the organization' (Manual)

Level: STIG Domain Controller , STIG Member Server

Change passwords for manually managed application/service accounts at least
annually or when an administrator with knowledge of the password leaves the
organization.

## 20.36 Ensure 'Members of the Backup Operators group have separate accounts for backup duties and normal operational tasks' (Manual)

Level: STIG Domain Controller , STIG Member Server

Ensure each member of the Backup Operators group has separate accounts for backup
functions and standard user functions.

## 20.37 Ensure 'Non-administrative accounts or groups only have print permissions on printer shares' (Manual)

Level: STIG Domain Controller , STIG Member Server

Configure the permissions on shared printers to restrict standard users to only have
Print permissions.
Open Printers & scanners in Settings.
For each printer:
• Select the printer
• Select Manage
• Select Printer Properties
• Select the Sharing tab
If Share this printer is checked, select the Security tab and change the permissions.

## 20.38 Ensure 'Non-system-created file shares must limit access to groups that require it' (Manual)

Level: STIG Domain Controller , STIG Member Server

If a non-system-created share is required on a system, configure the share and NTFS
permissions to limit access to the specific groups or accounts that require it.
Remove any unnecessary non-system-created shares.

## 20.39 Ensure 'Off-load of audit records of interconnected systems in real time and off-load standalone systems weekly' (Manual)

Level: STIG Domain Controller , STIG Member Server

Configure the system to, at a minimum, off-load audit records of interconnected systems
in real time and off-load standalone systems weekly.

## 20.40 Ensure 'Only Administrators have Administrator rights on the system' (STIG MS only) (Manual)

Level: STIG Member Server

Remove any unauthorized or standard user accounts from the Administrators group.
Stand-alone system
• Open Local Users and Groups
• Navigate to Groups
• Review the Administrators group for unauthorized accounts or standard user
accounts that should not have administrator privileges.
Remove any unauthorized or standard user accounts.
Domain-joined system
• Open Active Directory Users and Computers
• Review the Administrators and Domain Admins groups (which must be replaced
with a domain member server administrator group) group for unauthorized
accounts or standard user accounts that should not have administrator privileges.
Remove any unauthorized or standard user accounts.

## 20.41 Ensure 'Only administrators responsible for the Domain Controller to have Administrator rights on the system' (STIG DC only) (Manual)

Level: STIG Domain Controller

Remove any unauthorized or standard user accounts from the Administrators group.
Stand-alone system
• Open Local Users and Groups
• Select Groups and review the Administrators group for unauthorized accounts
or standard user accounts that should not have administrator privileges.
Remove any unauthorized or standard user accounts.
Domain-joined system
• Open Active Directory Users and Computers and review the Administrators
group for unauthorized accounts or standard user accounts that should not have
administrator privileges.
Remove any unauthorized or standard user accounts.

## 20.42 Ensure 'Operating System is maintained at a supported servicing level' (Manual)

Level: STIG Domain Controller , STIG Member Server

Update the system to a Version 21H2 (Build 20348.xxx) or newer.

## 20.43 Ensure 'Organization created Active Directory Organizational Unit (OU) objects have proper access control permissions' (STIG DC only) (Manual)

Level: STIG Domain Controller

Maintain the Allow type permissions on organization-defined OUs to be at least as
restrictive as the defaults below.
• Open Active Directory Users and Computers
• Ensure Advanced Features is selected in the View menu
For each OU that is defined (folder in folder icon) excluding the Domain Controllers OU:
• Right-click the OU and select Properties
• Select the Security tab
Set the permission to the following: CREATOR OWNER - Special permissions, Self -
Special permissions, Authenticated Users - Read, Special permissions, SYSTEM -
Full Control, Domain Admins - Full Control, Enterprise Admins - Full Control,
Key Admins - Special permissions, Enterprise Key Admins - Special permissions,

```text
Administrators - Read, Write, Create all child objects, Generate resultant set of policy (logging), Generate resultant set of policy (planning), Special
```

permissions, Pre-Windows 2000 Compatible Access - Special permissions, and
ENTERPRISE DOMAIN CONTROLLERS - Read, Special permissions.
Note: The special permissions for Authenticated Users are Read type.
Note #2: The special permissions for Pre-Windows 2000 Compatible Access are for
Read types.
Note #3: Document any additional permissions above Read with the ISSO if an
approved distributed administration model (help desk or other user support staff) is
implemented.

## 20.44 Ensure 'Orphaned security identifiers (SIDs) must be removed from user rights' (Manual)

Level: STIG Domain Controller , STIG Member Server

Remove any unresolved SIDs found in User Rights assignments and determined to not
be for currently valid accounts or groups by removing the accounts or groups from the
appropriate group policy.

## 20.45 Ensure 'Outdated or unused accounts are removed or disabled' (Manual)

Level: STIG Domain Controller , STIG Member Server

Regularly review accounts to determine if they are still active. Remove or disable
accounts that have not been used in the last 35 days.

## 20.46 Ensure 'Permissions for program file directories must conform to minimum requirements' (Manual)

Level: STIG Domain Controller , STIG Member Server

Maintain the default permissions for program file directories (Program Files and
Program Files [x86]) and configure 2.3.10.5 Ensure 'Network access: Let Everyone
permissions apply to anonymous users' is set to 'Disabled' (WN19-SO-000240).
Changing in File Explorer:
View the Properties of program file directories (Program Files and Program Files [x86]).
• For each folder, view the Properties
• Select the Security tab
• Select the Advanced button
TrustedInstaller - Full control - This folder and subfolders, SYSTEM - Modify
- This folder only, SYSTEM - Full control - Subfolders and files only,
Administrators - Modify - This folder only, Administrators - Full control -
Subfolders and files only, Users - Read & execute - This folder, subfolders
and files, CREATOR OWNER - Full control - Subfolders and files only, ALL
APPLICATION PACKAGES - Read & execute - This folder, subfolders, and files,
and ALL RESTRICTED APPLICATION PACKAGES - Read & execute - This folder,

```text
subfolders, and files
```

## 20.47 Ensure 'Permissions for the Application Event Log must prevent access by non-privileged accounts' (Manual)

Level: STIG Domain Controller , STIG Member Server

To establish the recommended configuration, set the NTFS permissions on the file
below to Eventlog - Full Control, SYSTEM - Full Control, and Administrators -
Full Control:

```text
%SystemRoot%\ System32\winevt\Logs\Application.evtx
```

Note: If the location of the event logs has been changed, when adding permissions, the
event log user, Eventlog must be entered as NT Service\Eventlog.

## 20.48 Ensure 'Permissions for the Security Event Log must prevent access by non-privileged accounts' (Manual)

Level: STIG Domain Controller , STIG Member Server

To establish the recommended configuration, set the NTFS permissions on the file
below to Eventlog - Full Control, SYSTEM - Full Control, and Administrators -
Full Control:

```text
%SystemRoot%\ System32\winevt\Logs\Security.evtx
```

Note: If the location of the event logs has been changed, when adding permissions, the
event log user, Eventlog must be entered as NT Service\Eventlog.

## 20.49 Ensure 'Permissions for the System Event Log must prevent access by non-privileged accounts' (Manual)

Level: STIG Domain Controller , STIG Member Server

To establish the recommended configuration, set the NTFS permissions on the file
below to Eventlog - Full Control, SYSTEM - Full Control, and Administrators -
Full Control:

```text
%SystemRoot%\ System32\winevt\Logs\System.evtx
```

Note: If the location of the event logs has been changed, when adding permissions, the
event log user, Eventlog must be entered as NT Service\Eventlog.

## 20.50 Ensure 'Permissions for the system drive root directory must conform to minimum requirements' (Manual)

Level: STIG Domain Controller , STIG Member Server

Maintain the default permissions for the system drive's root directory and configure
2.3.10.5 Ensure 'Network access: Let Everyone permissions apply to anonymous users'
is set to 'Disabled' (WN19-SO-000240).
Changing in File Explorer:
• View the Properties of the system drive's root directory (usually C:)
• Select the Security tab
• Select the Advanced button
Change the permissions to match the default.
Default permissions:
C:
Type - "Allow" for all
Inherited from - "None" for all
Principal - Access - Applies to SYSTEM - Full control - This folder, subfolders,
and files, Administrators - Full control - This folder, subfolders, and files,
Users - Read & execute - This folder, subfolders, and files, Users - Create
folders/append data - This folder and subfolders, Users - Create files/write
data - Subfolders only, and CREATOR OWNER - Full Control - Subfolders and

```text
files only
```

## 20.51 Ensure 'Permissions for the Windows installation directory conform to minimum requirements' (Manual)

Level: STIG Domain Controller , STIG Member Server

Maintain the default permissions for the Windows installation directory and configure
2.3.10.5 Ensure 'Network access: Let Everyone permissions apply to anonymous users'
is set to 'Disabled' (WN19-SO-000240).
• View the Properties of the Windows installation directory
• Select the Security tab
• Select the Advanced button
Change the permissions to match the default.
Default permissions:
\Windows
Type - "Allow" for all
Inherited from - "None" for all
Principal - Access - Applies to
TrustedInstaller - Full control - This folder and subfolders, SYSTEM - Modify
- This folder only, SYSTEM - Full control - Subfolders and files only,
Administrators - Modify - This folder only, Administrators - Full control -
Subfolders and files only, Users - Read & execute - This folder, subfolders,
and files, CREATOR OWNER - Full control - Subfolders and files only, ALL
APPLICATION PACKAGES - Read & execute - This folder, subfolders, and files,
and ALL RESTRICTED APPLICATION PACKAGES - Read & execute - This folder,

```text
subfolders, and files
```

## 20.52 Ensure 'Permissions on Active Directory data files only allow System and Administrator access' (STIG DC only) (Manual)

Level: STIG Domain Controller

Change the permissions on the NTDS database and log files to the following:

```text
NT AUTHORITY\SYSTEM:(I)(F)
BUILTIN\Administrators:(I)(F)
```

(I) - permission inherited from parent container
(F) - full access

## 20.53 Ensure 'PKI certificates associated with user accounts must be issued by a DoD PKI or an approved External Certificate Authority (ECA)' (STIG DC only) (Manual)

Level: STIG Domain Controller

Map the user account to PKI certificates using the appropriate User Principal Name
(UPN) for the network. See PKE documentation for details.

## 20.54 Ensure 'Protection methods such as TLS, encrypted VPN's, or IPsec must be implemented if the data owner has a strict requirement for ensuring data integrity and confidentiality is maintained at every step of the data transfer and handling process' (Manual)

Level: STIG Domain Controller , STIG Member Server

Configure protection methods such as TLS, encrypted VPNs, or IPsec when the data
owner has a strict requirement for ensuring data integrity and confidentiality is
maintained at every step of the data transfer and handling process.

## 20.55 Ensure 'Separate NSA-approved (Type 1) cryptography is used' (STIG DC only) (Manual)

Level: STIG Domain Controller

Configure a NSA-approved (Type 1) cryptography to protect the directory data in transit
for directory service implementations at a classified confidentiality level that transfer
replication data through a network cleared to a lower level than the data.

## 20.56 Ensure 'Server Message Block (SMB) v1 protocol must not be installed' (Manual)

Level: STIG Domain Controller , STIG Member Server

To uninstall the SMBv1 protocol:
• Start Server Manager
• Select the server with the role
• Scroll down to ROLES AND FEATURES in the right pane
• Select Remove Roles and Features from the drop-down TASKS list
• Select the appropriate server on the Server Selection page and click Next
• Deselect SMB 1.0/CIFS File Sharing Support on the Features page
• Click next and Remove as prompted (if installed).
OR
• Open Windows PowerShell with elevated privileges (run as administrator)
• Type Uninstall-WindowsFeature -Name FS-SMB1 -Restart (Omit the Restart
parameter if an immediate restart of the system cannot be done.)

## 20.57 Ensure 'Shared user accounts do not exist' (Manual)

Level: STIG Domain Controller , STIG Member Server

Remove unapproved shared accounts from the system.
Note: Shared accounts, such as required by an application, may be approved by the
organization. This must be documented with the ISSO. Documentation must include the
reason for the account, who has access to the account, and how the risk of using the
shared account is mitigated to include monitoring account activity.

## 20.58 Ensure 'Software certificate installation files must be removed' (Manual)

Level: STIG Domain Controller , STIG Member Server

Remove any certificate installation files *.p12 and *.pfx found on a system.
Note: The Certificate Store can be loaded by executing the Microsoft Management
Console (MMC) and loading the Certificates snap-in.
Note #2: This does not apply to server-based applications that have a requirement for
.p12 certificate files or Adobe PreFlight certificate files. Some applications create files
with extensions of .p12 that are not certificate installation files. Removal of non-
certificate installation files from systems is not required. These must be documented
with the ISSO.

## 20.59 Ensure 'System files must be monitored for unauthorized changes' (Manual)

Level: STIG Domain Controller , STIG Member Server

Monitor the system for unauthorized changes to system files (e.g., *.exe, *.bat, *.com,
*.cmd, and *.dll) against a baseline on a weekly basis. This can be done with the use of
various monitoring tools including the approved DoD HBSS solution that supports a File
Integrity Monitor (FIM) module.

## 20.60 Ensure 'Systems requiring data at rest protections must employ cryptographic mechanisms to prevent unauthorized disclosure and modification of the information at rest' (Manual)

Level: STIG Domain Controller , STIG Member Server

Configure systems that require additional protections due to factors such as inadequate
physical protection or sensitivity of the data to employ encryption to protect the
confidentiality and integrity of all information at rest.
Note: This requirement addresses protection of user-generated data as well as
operating system-specific configuration data. Organizations may choose to employ
different mechanisms to achieve confidentiality and integrity protections, as appropriate,
in accordance with the security category and/or classification of the information.

## 20.61 Ensure 'Telnet Client is not installed' (Manual)

Level: STIG Domain Controller , STIG Member Server

To establish the recommended configuration, navigate to the the following and
Uninstall the Telnet Client feature:
To Uninstall the Telnet Client feature:
• Start Server Manager
• Select the server with the role
• Scroll down to ROLES AND FEATURES in the right pane
• Select Remove Roles and Features from the drop-down TASKS list
• Select the appropriate server on the Server Selection page and click Next
• Deselect Telnet Client on the Features page
• Click Next and Remove as prompted (if installed).

## 20.62 Ensure 'Temporary user accounts must be automatically removed or disabled after 72 hours' (Manual)

Level: STIG Domain Controller , STIG Member Server

Remove any temporary user accounts after a crisis has been resolved or configure the
accounts to automatically expire within 72 hours.
Domain accounts can be configured with an account expiration date, under Account
properties.
Local accounts can be configured to expire with the following command:
• Open the Command Prompt
• Type Net user [username] /expires:[mm/dd/yyyy] where username is the name of
the temporary user account

## 20.63 Ensure 'TFTP Client' is 'not installed' (Manual)

Level: STIG Domain Controller , STIG Member Server

To Uninstall the TFTP Client feature:
• Start "Server Manager"
• Select the server with the role
• Scroll down to "ROLES AND FEATURES" in the right pane
• Select "Remove Roles and Features" from the drop-down "TASKS" list
• Select the appropriate server on the "Server Selection" page and click "Next"
• Deselect "TFTP Client" on the "Features" page
• Click "Next" and "Remove" as prompted (if installed).

## 20.64 Ensure 'The system must have the Roles and Features required for it documented' (Manual)

Level: STIG Domain Controller , STIG Member Server

Document the roles and features required for the system to operate. Uninstall roles and
features that are not required.

## 20.65 Ensure 'The system uses a host-based intrusion detection or prevention system' (Manual)

Level: STIG Domain Controller , STIG Member Server

Install a HIDS or HIPS on each server.

## 20.66 Ensure 'The system uses an anti-virus program' (Manual)

Level: STIG Domain Controller , STIG Member Server

If no anti-virus software is in use, install Windows Defender or third-party anti-virus.
• Open PowerShell
• Type Install-WindowsFeature -Name Windows-Defender
For third-party anti-virus, install per anti-virus instructions and disable Windows
Defender.
• Open PowerShell
• Type Uninstall-WindowsFeature -Name Windows-Defender

## 20.67 Ensure 'Unified Extensible Firmware Interface (UEFI) firmware must be configured and run in UEFI mode, not Legacy BIOS' (Manual)

Level: STIG Domain Controller , STIG Member Server

To enable UEFI firmware to run in UEFI mode, not Legacy BIOS mode.
• Open the PC BIOS menu. This menu can usually be accessed by pressing a key
during the bootup sequence, such as F1, F2, F12, or Esc
• OR from Windows, hold the Shift key while selecting Restart. Go to Troubleshoot
\> Advanced Options: UEFI Firmware Settings
• Find the Boot Device Menu select the command that identifies both the firmware
mode and the device
• Select UEFI mode
• Save changes and exit. The PC will reboot

## 20.68 Ensure 'US DoD CCEB Interoperability Root CA cross- certificates' are installed in the 'Untrusted Certificates Store' on unclassified systems (Manual)

Level: STIG Domain Controller , STIG Member Server

Install the following DoD Root CA certificates in the Untrusted Certificates Store:

```text
DoD Root CA 3 - US DoD CCEB Interoperability Root CA 2 -
```

AF132AC65DE86FC4FB3FE51FD637EBA0FF0B12A9 and

```text
DoD Root CA 3 - US DoD CCEB Interoperability Root CA 2 -929BF3196896994C0A201DF4A5B71F603FEFBF2E
```

Note: The InstallRoot tool is available on IASE at http://iase.disa.mil/pki-
pke/Pages/tools.aspx.
Note #2: The Certificate Store can be loaded by executing the Microsoft Management
Console (MMC) and loading the Certificates snap-in.

## 20.69 Ensure 'Users with Administrative privileges have separate accounts for administrative duties and normal operational tasks' (Manual)

Level: STIG Domain Controller , STIG Member Server

If a standard user account is found to have administrative privileges, remove the
privileges from the standard user account, and create an administrative account for the
user.

## 20.70 Ensure 'Windows PowerShell 2.0' is 'not installed' (Manual)

Level: STIG Domain Controller , STIG Member Server

To Uninstall the Windows PowerShell 2.0 Engine feature:
• Open Server Manager
• Select the server with the role
• Scroll down to ROLES AND FEATURES in the right pane
• Select Remove Roles and Features from the drop-down TASKS list
• Select the appropriate server on the Server Selection page and click next
• Deselect Windows PowerShell 2.0 Engine under Windows PowerShell on the
Features page
• Click next and Remove as prompted (if installed)
Note: Windows PowerShell 5.0 added advanced logging features that can provide
additional detail when malware has been run on a system.
