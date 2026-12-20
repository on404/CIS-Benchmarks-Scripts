# Remediation steps - CIS Microsoft Windows Server 2003 Benchmark v3.1.0 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1.1.1.1.1 Configure 'Maximum lifetime for service ticket' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Windows Settings\Security Settings\Account Policies\Kerberos Policy\Maximum lifetime for service ticket
```

## 1.1.1.1.1.2 Configure 'Enforce user logon restrictions' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Windows Settings\Security Settings\Account Policies\Kerberos Policy\Enforce user logon restrictions
```

## 1.1.1.1.1.3 Configure 'Maximum lifetime for user ticket' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Windows Settings\Security Settings\Account Policies\Kerberos Policy\Maximum lifetime for user ticket
```

## 1.1.1.1.1.4 Configure 'Maximum tolerance for computer clock synchronization' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Windows Settings\Security Settings\Account Policies\Kerberos Policy\Maximum tolerance for computer clock synchronization
```

## 1.1.1.1.1.5 Configure 'Maximum lifetime for user ticket renewal' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Windows Settings\Security Settings\Account Policies\Kerberos Policy\Maximum lifetime for user ticket renewal
```

## 1.1.1.1.2.1 Set 'Reset account lockout counter after' to '15' or more (Automated)

Level: L1

Navigate to the Group Policy UI path expressed in the Audit procedure and set Reset
account lockout counter after as recommended.

## 1.1.1.1.2.2 Set 'Account lockout duration' to '15' or greater (Automated)

Level: L1

Navigate to the Group Policy UI path expressed in the Audit procedure and set Account
lockout duration as recommended.

## 1.1.1.1.2.3 Set 'Account lockout threshold' is set to '6' or fewer (Automated)

Level: L1

Navigate to the Group Policy UI path expressed in the Audit procedure and set Account
lockout threshold as recommended.

## 1.1.1.1.3.1 Set 'Maximum password age' to '60' or less (Automated)

Level: L1

Navigate to the Group Policy UI path expressed in the Audit procedure and set Maximum
password age as recommended.

## 1.1.1.1.3.2 Set 'Enforce password history' to '24' or more (Automated)

Level: L1

Navigate to the Group Policy UI path expressed in the Audit procedure and set Enforce
password history as recommended.

## 1.1.1.1.3.3 Set 'Store passwords using reversible encryption' to 'Disabled' (Automated)

Level: L1

Navigate to the Group Policy UI path expressed in the Audit procedure and set Store
passwords using reversible encryption as recommended.

## 1.1.1.1.3.4 Set 'Minimum password age' to '1' or more (Automated)

Level: L1

Navigate to the Group Policy UI path expressed in the Audit procedure and set Minimum
password age as recommended.

## 1.1.1.1.3.5 Set 'Password must meet complexity requirements' to 'Enabled' (Automated)

Level: L1

Navigate to the Group Policy UI path expressed in the Audit procedure and set
Password must meet complexity requirements as recommended.

## 1.1.1.1.3.6 Set 'Minimum password length' to '14' or more (Automated)

Level: L1

Navigate to the Group Policy UI path expressed in the Audit procedure and set Minimum
password length as recommended.

## 1.1.1.2.1.1 Set 'Domain controller: Allow server operators to schedule tasks' to 'Disabled' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 0.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Domain controller: Allow server operators to schedule tasks
```

## 1.1.1.2.1.2 Set 'Accounts: Guest account status' to 'Disabled' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 0.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Accounts: Guest account status
```

## 1.1.1.2.1.3 Set 'Accounts: Limit local account use of blank passwords to console logon only' to 'Enabled' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 1.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Accounts: Limit local account use of blank passwords to console logon only
```

## 1.1.1.2.1.4 Set 'Domain controller: Refuse machine account password changes' to 'Disabled' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 0.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Domain controller: Refuse machine account password changes
```

## 1.1.1.2.1.5 Set 'Accounts: Administrator account status' to 'Disabled' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 0.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Accounts: Administrator account status
```

## 1.1.1.2.1.6 Set 'System objects: Default owner for objects created by members of the Administrators group' to 'Object creator' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 1.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\System objects: Default owner for objects created by members of the Administrators group
```

## 1.1.1.2.1.7 Set 'Network access: Shares that can be accessed anonymously' to 'None' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to None.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Shares that can be accessed anonymously
```

## 1.1.1.2.1.8 Set 'Interactive logon: Smart card removal behavior' to 'Lock Workstation' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 1.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Interactive logon: Smart card removal behavior
```

## 1.1.1.2.1.9 Set 'Network security: Minimum session security for NTLM SSP based (including secure RPC) clients' to 'Require message integrity,Require message confidentiality,Require NTLMv2 session security,Require 128-bit encryption' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 537395248.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Network security: Minimum session security for NTLM SSP based (including secure RPC) clients
```

## 1.1.1.2.1.10 Set 'Devices: Prevent users from installing printer drivers' to 'Enabled' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 1.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Devices: Prevent users from installing printer drivers
```

## 1.1.1.2.1.11 Set 'Devices: Unsigned driver installation behavior' to 'Warn but allow installation' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 01.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Devices: Unsigned driver installation behavior
```

## 1.1.1.2.1.12 Set 'Recovery console: Allow floppy copy and access to all drives and all folders' to 'Disabled' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 0.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Recovery console: Allow floppy copy and access to all drives and all folders
```

## 1.1.1.2.1.13 Set 'MSS: (DisableSavePassword) Prevent the dial- up password from being saved (recommended)' to 'Enabled' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 1.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\MSS: (DisableSavePassword) Prevent the dial-up password from being saved (recommended)
```

## 1.1.1.2.1.14 Set 'Network access: Restrict anonymous access to Named Pipes and Shares' to 'Enabled' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 1.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Restrict anonymous access to Named Pipes and Shares
```

## 1.1.1.2.1.15 Set 'MSS: (WarningLevel) Percentage threshold for the security event log at which the system will generate a warning' to '90' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 90.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\MSS: (WarningLevel) Percentage threshold for the security event log at which the system will generate a warning
```

## 1.1.1.2.1.16 Set 'MSS: (SynAttackProtect) Syn attack protection level (protects against DoS)' to 'Connections time out sooner if a SYN attack is detected' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 1.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\MSS: (SynAttackProtect) Syn attack protection level (protects against DoS)
```

## 1.1.1.2.1.17 Set 'System settings: Use Certificate Rules on Windows Executables for Software Restriction Policies' to 'Enabled' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 1.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\System settings: Use Certificate Rules on Windows Executables for Software Restriction Policies
```

## 1.1.1.2.1.18 Set 'MSS: (AutoShareServer) Enable Administrative Shares (recommended except for highly secure environments)' to 'Enabled' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 1.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\MSS: (AutoShareServer) Enable Administrative Shares (recommended except for highly secure environments)
```

## 1.1.1.2.1.19 Set 'Shutdown: Clear virtual memory pagefile' to 'Disabled' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 0.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Shutdown: Clear virtual memory pagefile
```

## 1.1.1.2.1.20 Set 'Domain member: Disable machine account password changes' to 'Disabled' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 0.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Domain member: Disable machine account password changes
```

## 1.1.1.2.1.21 Set 'Microsoft network server: Amount of idle time required before suspending session' to '15' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 15.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Microsoft network server: Amount of idle time required before suspending session
```

## 1.1.1.2.1.22 Set 'MSS: (NoNameReleaseOnDemand) Allow the computer to ignore NetBIOS name release requests except from WINS servers' to 'Enabled' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 1.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\MSS: (NoNameReleaseOnDemand) Allow the computer to ignore NetBIOS name release requests except from WINS servers
```

## 1.1.1.2.1.23 Configure 'Devices: Restrict CD-ROM access to locally logged-on user only' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Devices: Restrict CD-ROM access to locally logged-on user only
```

## 1.1.1.2.1.24 Set 'MSS: (KeepAliveTime) How often keep-alive packets are sent in milliseconds' to '300000 or 5 minutes (recommended)' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 300000.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\MSS: (KeepAliveTime) How often keep-alive packets are sent in milliseconds
```

## 1.1.1.2.1.25 Set 'Shutdown: Allow system to be shut down without having to log on' to 'Disabled' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 0.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Shutdown: Allow system to be shut down without having to log on
```

## 1.1.1.2.1.26 Set 'Interactive logon: Do not display last user name' to 'Enabled' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 1.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Interactive logon: Do not display last user name
```

## 1.1.1.2.1.27 Set 'Network security: LAN Manager authentication level' to 'Send NTLMv2 response only. Refuse LM & NTLM' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 5.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Network security: LAN Manager authentication level
```

## 1.1.1.2.1.28 Configure 'DCOM: Machine Access Restrictions in Security Descriptor Definition Language (SDDL) syntax' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\DCOM: Machine Access Restrictions in Security Descriptor Definition Language (SDDL) syntax
```

## 1.1.1.2.1.29 Configure 'MSS: (Hidden) Hide Computer From the Browse List (not recommended except for highly secure environments)' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\MSS: (Hidden) Hide Computer From the Browse List (not recommended except for highly secure environments)
```

## 1.1.1.2.1.30 Set 'MSS: (AutoAdminLogon) Enable Automatic Logon (not recommended)' to 'Disabled' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 0.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\MSS: (AutoAdminLogon) Enable Automatic Logon (not recommended)
```

## 1.1.1.2.1.31 Set 'Network security: Minimum session security for NTLM SSP based (including secure RPC) servers' to 'Require message integrity,Require message confidentiality,Require NTLMv2 session security,Require 128-bit encryption' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 537395248.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Network security: Minimum session security for NTLM SSP based (including secure RPC) servers
```

## 1.1.1.2.1.32 Set 'System objects: Require case insensitivity for non-Windows subsystems' to 'Enabled' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 1.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\System objects: Require case insensitivity for non-Windows subsystems
```

## 1.1.1.2.1.33 Configure 'DCOM: Machine Launch Restrictions in Security Descriptor Definition Language (SDDL) syntax' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\DCOM: Machine Launch Restrictions in Security Descriptor Definition Language (SDDL) syntax
```

## 1.1.1.2.1.34 Set 'System settings: Optional subsystems' to '' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to ``.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\System settings: Optional subsystems
```

## 1.1.1.2.1.35 Set 'Devices: Allowed to format and eject removable media' to 'Administrators' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 0.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Devices: Allowed to format and eject removable media
```

## 1.1.1.2.1.36 Set 'Microsoft network client: Digitally sign communications (always)' to 'Enabled' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 1.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Microsoft network client: Digitally sign communications (always)
```

## 1.1.1.2.1.37 Set 'Interactive logon: Prompt user to change password before expiration' to '14' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 14.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Interactive logon: Prompt user to change password before expiration
```

## 1.1.1.2.1.38 Set 'Domain member: Maximum machine account password age' to '30' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 30.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Domain member: Maximum machine account password age
```

## 1.1.1.2.1.39 Set 'MSS: (SafeDllSearchMode) Enable Safe DLL search mode (recommended)' to 'Enabled' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 1.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\MSS: (SafeDllSearchMode) Enable Safe DLL search mode (recommended)
```

## 1.1.1.2.1.40 Configure 'Interactive logon: Display user information when the session is locked' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Interactive logon: Display user information when the session is locked
```

## 1.1.1.2.1.41 Set 'MSS: (TcpMaxDataRetransmissions) How many times unacknowledged data is retransmitted (3 recommended, 5 is default)' to '3' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 3.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\MSS: (TcpMaxDataRetransmissions) How many times unacknowledged data is retransmitted (3 recommended, 5 is default)
```

## 1.1.1.2.1.42 Set 'Domain member: Digitally sign secure channel data (when possible)' to 'Enabled' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 1.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Domain member: Digitally sign secure channel data (when possible)
```

## 1.1.1.2.1.43 Set 'Domain member: Digitally encrypt secure channel data (when possible)' to 'Enabled' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 1.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Domain member: Digitally encrypt secure channel data (when possible)
```

## 1.1.1.2.1.44 Configure 'Domain controller: LDAP server signing requirements' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Domain controller: LDAP server signing requirements
```

## 1.1.1.2.1.45 Set 'Microsoft network client: Send unencrypted password to third-party SMB servers' to 'Disabled' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 0.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Microsoft network client: Send unencrypted password to third-party SMB servers
```

## 1.1.1.2.1.46 Set 'Interactive logon: Do not require CTRL+ALT+DEL' to 'Disabled' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 0.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Interactive logon: Do not require CTRL+ALT+DEL
```

## 1.1.1.2.1.47 Configure 'Interactive logon: Message title for users attempting to log on' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Interactive logon: Message title for users attempting to log on
```

## 1.1.1.2.1.48 Configure 'Interactive logon: Message text for users attempting to log on' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Interactive logon: Message text for users attempting to log on
```

## 1.1.1.2.1.49 Set 'MSS: (ScreenSaverGracePeriod) The time in seconds before the screen saver grace period expires (0 recommended)' to '0' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 0.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\MSS: (ScreenSaverGracePeriod) The time in seconds before the screen saver grace period expires (0 recommended)
```

## 1.1.1.2.1.50 Set 'Microsoft network client: Digitally sign communications (if server agrees)' to 'Enabled' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 1.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Microsoft network client: Digitally sign communications (if server agrees)
```

## 1.1.1.2.1.51 Set 'Domain member: Digitally encrypt or sign secure channel data (always)' to 'Enabled' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 1.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Domain member: Digitally encrypt or sign secure channel data (always)
```

## 1.1.1.2.1.52 Set 'System objects: Strengthen default permissions of internal system objects (e.g. Symbolic Links)' to 'Enabled' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 1.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\System objects: Strengthen default permissions of internal system objects (e.g. Symbolic Links)
```

## 1.1.1.2.1.53 Set 'Network security: Do not store LAN Manager hash value on next password change' to 'Enabled' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 1.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Network security: Do not store LAN Manager hash value on next password change
```

## 1.1.1.2.1.54 Set 'Network access: Remotely accessible registry paths and sub-paths' to 'System\CurrentControlSet\Control\Print\Printers System\CurrentControlSet\Services\Eventlog Software\Microsoft\OLAP Server Software\Microsoft\Windows NT\CurrentVersion\Print Sof (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to System\CurrentControlSet\Control\Print\Printers
System\CurrentControlSet\Services\Eventlog Software\Microsoft\OLAP Server
Software\Microsoft\Windows NT\CurrentVersion\Print Software\Microsoft\Windows
NT\CurrentVersion\Windows System\CurrentControlSet\Control\ContentIndex
System\CurrentControlSet\Control\Terminal Server
System\CurrentControlSet\Control\Terminal Server\UserConfig
System\CurrentControlSet\Control\Terminal Server\DefaultUserConfiguration
Software\Microsoft\Windows NT\CurrentVersion\Perflib
System\CurrentControlSet\Services\SysmonLog.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Remotely accessible registry paths and sub-paths
```

## 1.1.1.2.1.55 Configure 'System cryptography: Force strong key protection for user keys stored on the computer' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\System cryptography: Force strong key protection for user keys stored on the computer
```

## 1.1.1.2.1.56 Set 'MSS: (DisableIPSourceRouting) IP source routing protection level (protects against packet spoofing)' to 'Highest protection, source routing is completely disabled' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 2.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\MSS: (DisableIPSourceRouting) IP source routing protection level (protects against packet spoofing)
```

## 1.1.1.2.1.57 Set 'MSS: (PerformRouterDiscovery) Allow IRDP to detect and configure Default Gateway addresses (could lead to DoS)' to 'Disabled' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 0.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\MSS: (PerformRouterDiscovery) Allow IRDP to detect and configure Default Gateway addresses (could lead to DoS)
```

## 1.1.1.2.1.58 Set 'MSS: (TcpMaxConnectResponseRetransmissions) SYN-ACK retransmissions when a connection request is not acknowledged' to '3 & 6 seconds, half-open connections dropped after 21 seconds' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 2.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\MSS: (TcpMaxConnectResponseRetransmissions) SYN-ACK retransmissions when a connection request is not acknowledged
```

## 1.1.1.2.1.59 Set 'Microsoft network server: Disconnect clients when logon hours expire' to 'Enabled' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 1.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Microsoft network server: Disconnect clients when logon hours expire
```

## 1.1.1.2.1.60 Set 'Network access: Let Everyone permissions apply to anonymous users' to 'Disabled' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 0.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Let Everyone permissions apply to anonymous users
```

## 1.1.1.2.1.61 Set 'Microsoft network server: Digitally sign communications (always)' to 'Enabled' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 1.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Microsoft network server: Digitally sign communications (always)
```

## 1.1.1.2.1.62 Set 'Network security: LDAP client signing requirements' to 'Negotiate signing' or better (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 1.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Network security: LDAP client signing requirements
```

## 1.1.1.2.1.63 Set 'Devices: Allow undock without having to log on' to 'Disabled' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 0.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Devices: Allow undock without having to log on
```

## 1.1.1.2.1.64 Set 'Audit: Audit the access of global system objects' to 'Disabled' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 0.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Audit: Audit the access of global system objects
```

## 1.1.1.2.1.65 Set 'MSS: (AutoReboot) Allow Windows to automatically restart after a system crash (recommended except for highly secure environments)' to 'Enabled' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 1.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\MSS: (AutoReboot) Allow Windows to automatically restart after a system crash (recommended except for highly secure environments)
```

## 1.1.1.2.1.66 Set 'Interactive logon: Require smart card' to 'Disabled' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 0.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Interactive logon: Require smart card
```

## 1.1.1.2.1.67 Configure 'Devices: Restrict floppy access to locally logged-on user only' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Devices: Restrict floppy access to locally logged-on user only
```

## 1.1.1.2.1.68 Set 'Network access: Allow anonymous SID/Name translation' to 'Disabled' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to False.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Allow anonymous SID/Name translation
```

## 1.1.1.2.1.69 Set 'Domain member: Require strong (Windows 2000 or later) session key' to 'Enabled' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 1.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Domain member: Require strong (Windows 2000 or later) session key
```

## 1.1.1.2.1.70 Set 'Network access: Remotely accessible registry paths' to 'System\CurrentControlSet\Control\ProductOptions System\CurrentControlSet\Control\Server Applications Software\Microsoft\Windows NT\CurrentVersion' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to System\CurrentControlSet\Control\ProductOptions
System\CurrentControlSet\Control\Server Applications Software\Microsoft\Windows
NT\CurrentVersion.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Remotely accessible registry paths
```

## 1.1.1.2.1.71 Set 'Interactive logon: Number of previous logons to cache (in case domain controller is not available)' to '0' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 0.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Interactive logon: Number of previous logons to cache (in case domain controller is not available)
```

## 1.1.1.2.1.72 Configure 'Network access: Named Pipes that can be accessed anonymously' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Named Pipes that can be accessed anonymously
```

## 1.1.1.2.1.73 Set 'Network access: Do not allow anonymous enumeration of SAM accounts and shares' to 'Enabled' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 1.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Do not allow anonymous enumeration of SAM accounts and shares
```

## 1.1.1.2.1.74 Set 'Recovery console: Allow automatic administrative logon' to 'Disabled' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 0.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Recovery console: Allow automatic administrative logon
```

## 1.1.1.2.1.75 Set 'Audit: Shut down system immediately if unable to log security audits' to 'Disabled' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 0.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Audit: Shut down system immediately if unable to log security audits
```

## 1.1.1.2.1.76 Set 'Microsoft network server: Digitally sign communications (if client agrees)' to 'Enabled' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 1.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Microsoft network server: Digitally sign communications (if client agrees)
```

## 1.1.1.2.1.77 Set 'Network access: Sharing and security model for local accounts' to 'Classic - local users authenticate as themselves' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 0.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Sharing and security model for local accounts
```

## 1.1.1.2.1.78 Set 'Network access: Do not allow anonymous enumeration of SAM accounts' to 'Enabled' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 1.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Do not allow anonymous enumeration of SAM accounts
```

## 1.1.1.2.1.79 Set 'Interactive logon: Require Domain Controller authentication to unlock workstation' to 'Enabled' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 1.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Interactive logon: Require Domain Controller authentication to unlock workstation
```

## 1.1.1.2.1.80 Set 'Network access: Do not allow storage of credentials or .NET Passports for network authentication' to 'Enabled' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 1.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Network access: Do not allow storage of credentials or .NET Passports for network authentication
```

## 1.1.1.2.1.81 Set 'MSS: (EnableDeadGWDetect) Allow automatic detection of dead network gateways (could lead to DoS)' to 'Disabled' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 0.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\MSS: (EnableDeadGWDetect) Allow automatic detection of dead network gateways (could lead to DoS)
```

## 1.1.1.2.1.82 Set 'System cryptography: Use FIPS compliant algorithms for encryption, hashing, and signing' to 'Disabled' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 0.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\System cryptography: Use FIPS compliant algorithms for encryption, hashing, and signing
```

## 1.1.1.2.1.83 Set 'Audit: Audit the use of Backup and Restore privilege' to 'Disabled' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 00.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\Audit: Audit the use of Backup and Restore privilege
```

## 1.1.1.2.1.84 Set 'MSS: (EnableICMPRedirect) Allow ICMP redirects to override OSPF generated routes' to 'Disabled' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 0.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\MSS: (EnableICMPRedirect) Allow ICMP redirects to override OSPF generated routes
```

## 1.1.1.2.1.85 Set 'MSS: (NoDefaultExempt) Configure IPSec exemptions for various types of network traffic.' to 'Only ISAKMP is exempt (recommended for Windows Server 2003)' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 3.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Security Options\MSS: (NoDefaultExempt) Configure IPSec exemptions for various types of network traffic.
```

## 1.1.1.2.2.1 Set 'Audit directory service access' to 'Failure' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Failure.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Audit Policy\Audit directory service access
```

## 1.1.1.2.2.2 Set 'Audit account logon events' to 'Success, Failure' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Success, Failure.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Audit Policy\Audit account logon events
```

## 1.1.1.2.2.3 Set 'Audit logon events' to 'Success, Failure' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Success, Failure.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Audit Policy\Audit logon events
```

## 1.1.1.2.2.4 Set 'Audit process tracking' to 'No Auditing' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to No Auditing.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Audit Policy\Audit process tracking
```

## 1.1.1.2.2.5 Set 'Audit account management' to 'Success, Failure' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Success, Failure.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Audit Policy\Audit account management
```

## 1.1.1.2.2.6 Set 'Audit policy change' to 'Success' (minimum) or 'Success and Failure' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Success or Success and Failure.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Audit Policy\Audit policy change
```

## 1.1.1.2.2.7 Set 'Audit system events' to 'Success' (minimum) or 'Success and Failure' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Success or Success and Failure.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Audit Policy\Audit system events
```

## 1.1.1.2.2.8 Set 'Audit privilege use' to 'Failure' (minimum) or 'Success and Failure' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Failure or Success and Failure.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Audit Policy\Audit privilege use
```

## 1.1.1.2.2.9 Configure 'Audit object access' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\Audit Policy\Audit object access
```

## 1.1.1.2.3.1 Set 'Allow log on through Terminal Services' to 'Administrators' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Administrators.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Allow log on through Terminal Services
```

## 1.1.1.2.3.2 Set 'Allow log on through Terminal Services' to 'Administrators, Remote desktop Users' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Administrators, Remote desktop Users.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Allow log on through Terminal Services
```

## 1.1.1.2.3.3 Set 'Take ownership of files or other objects' to 'Administrators' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Administrators.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Take ownership of files or other objects
```

## 1.1.1.2.3.4 Set 'Enable computer and user accounts to be trusted for delegation' to 'Administrators' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Administrators.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Enable computer and user accounts to be trusted for delegation
```

## 1.1.1.2.3.5 Configure 'Enable computer and user accounts to be trusted for delegation' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Enable computer and user accounts to be trusted for delegation
```

## 1.1.1.2.3.6 Set 'Remove computer from docking station' to 'Administrators' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Administrators.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Remove computer from docking station
```

## 1.1.1.2.3.7 Configure 'Create permanent shared objects' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Create permanent shared objects
```

## 1.1.1.2.3.8 Set 'Debug programs' to 'Administrators' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Administrators.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Debug programs
```

## 1.1.1.2.3.9 Configure 'Load and unload device drivers' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Load and unload device drivers
```

## 1.1.1.2.3.10 Set 'Adjust memory quotas for a process' to 'Administrators, LOCAL SERVICE, NETWORK SERVICE' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Administrators, LOCAL SERVICE, NETWORK SERVICE.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Adjust memory quotas for a process
```

## 1.1.1.2.3.11 Configure 'Generate security audits' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Generate security audits
```

## 1.1.1.2.3.12 Set 'Shut down the system' to 'Administrators' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Administrators.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Shut down the system
```

## 1.1.1.2.3.13 Configure 'Increase scheduling priority' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Increase scheduling priority
```

## 1.1.1.2.3.14 Set 'Replace a process level token' to 'LOCAL SERVICE, NETWORK SERVICE' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to LOCAL SERVICE, NETWORK SERVICE.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Replace a process level token
```

## 1.1.1.2.3.15 Configure 'Add workstations to domain' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Add workstations to domain
```

## 1.1.1.2.3.16 Configure 'Change the system time' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Change the system time
```

## 1.1.1.2.3.17 Configure 'Restore files and directories' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Restore files and directories
```

## 1.1.1.2.3.18 Configure 'Create a token object' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Create a token object
```

## 1.1.1.2.3.19 Configure 'Synchronize directory service data' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Synchronize directory service data
```

## 1.1.1.2.3.20 Set 'Profile system performance' to 'Administrators' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Administrators.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Profile system performance
```

## 1.1.1.2.3.21 Configure 'Access this computer from the network' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Access this computer from the network
```

## 1.1.1.2.3.22 Set 'Profile single process' to 'Administrators' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Administrators.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Profile single process
```

## 1.1.1.2.3.23 Configure 'Impersonate a client after authentication' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Impersonate a client after authentication
```

## 1.1.1.2.3.24 Set 'Create a pagefile' to 'Administrators' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Administrators.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Create a pagefile
```

## 1.1.1.2.3.25 Set 'Deny log on as a batch job' to 'Guests' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Guests.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Deny log on as a batch job
```

## 1.1.1.2.3.26 Set 'Deny log on through Terminal Services' to 'Guests' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Guests.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Deny log on through Terminal Services
```

## 1.1.1.2.3.27 Configure 'Act as part of the operating system' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Act as part of the operating system
```

## 1.1.1.2.3.28 Configure 'Back up files and directories' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Back up files and directories
```

## 1.1.1.2.3.29 Set 'Log on as a service' to 'NETWORK SERVICE' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to NETWORK SERVICE.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Log on as a service
```

## 1.1.1.2.3.30 Set 'Deny access to this computer from the network' to 'ANONYMOUS LOGON, Guests' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to ANONYMOUS LOGON, Guests.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Deny access to this computer from the network
```

## 1.1.1.2.3.31 Configure 'Perform volume maintenance tasks' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Perform volume maintenance tasks
```

## 1.1.1.2.3.32 Configure 'Deny log on locally' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Deny log on locally
```

## 1.1.1.2.3.33 Set 'Allow log on locally' to 'Administrators' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Administrators.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Allow log on locally
```

## 1.1.1.2.3.34 Configure 'Create global objects' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Create global objects
```

## 1.1.1.2.3.35 Configure 'Bypass traverse checking' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Bypass traverse checking
```

## 1.1.1.2.3.36 Configure 'Deny log on as a service' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Deny log on as a service
```

## 1.1.1.2.3.37 Set 'Manage auditing and security log' to 'Administrators' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Administrators.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Manage auditing and security log
```

## 1.1.1.2.3.38 Configure 'Lock pages in memory' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Lock pages in memory
```

## 1.1.1.2.3.39 Configure 'Force shutdown from a remote system' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Force shutdown from a remote system
```

## 1.1.1.2.3.40 Set 'Modify firmware environment values' to 'Administrators' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Administrators.

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Modify firmware environment values
```

## 1.1.1.2.3.41 Configure 'Log on as a batch job' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Windows Settings\Security Settings\Local Policies\User Rights Assignment\Log on as a batch job
```

## 1.1.1.3.1 Set 'Retention method for system log' to 'Overwrites events as needed' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to WhenNeeded.

```text
Computer Configuration\Windows Settings\Security Settings\Event Log\Retention method for system log
```

## 1.1.1.3.2 Set 'Maximum application log size' to '16384' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 16384.

```text
Computer Configuration\Windows Settings\Security Settings\Event Log\Maximum application log size
```

## 1.1.1.3.3 Set 'Retention method for security log' to 'Overwrites events as needed' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to WhenNeeded.

```text
Computer Configuration\Windows Settings\Security Settings\Event Log\Retention method for security log
```

## 1.1.1.3.4 Set 'Maximum system log size' to '16384' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 16384.

```text
Computer Configuration\Windows Settings\Security Settings\Event Log\Maximum system log size
```

## 1.1.1.3.5 Set 'Maximum security log size' to '81920' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to 81920.

```text
Computer Configuration\Windows Settings\Security Settings\Event Log\Maximum security log size
```

## 1.1.1.3.6 Set 'Retention method for application log' to 'Overwrites events as needed' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to WhenNeeded.

```text
Computer Configuration\Windows Settings\Security Settings\Event Log\Retention method for application log
```

## 1.1.1.3.7 Configure 'Retain system log' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Windows Settings\Security Settings\Event Log\Retain system log
```

## 1.1.1.3.8 Configure 'Retain security log' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Windows Settings\Security Settings\Event Log\Retain security log
```

## 1.1.1.3.9 Configure 'Retain application log' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Windows Settings\Security Settings\Event Log\Retain application log
```

## 1.2.1.1.1.1.1 Configure 'Windows Firewall: Allow ICMP exceptions' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\Network\Network Connections\Windows Firewall\Standard Profile\Windows Firewall: Allow ICMP exceptions
```

## 1.2.1.1.1.1.2 Configure 'Windows Firewall: Define inbound port exceptions' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\Network\Network Connections\Windows Firewall\Standard Profile\Windows Firewall: Define inbound port exceptions
```

## 1.2.1.1.1.1.3 Configure 'Windows Firewall: Prohibit unicast response to multicast or broadcast requests' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\Network\Network Connections\Windows Firewall\Standard Profile\Windows Firewall: Prohibit unicast response to multicast or broadcast requests
```

## 1.2.1.1.1.1.4 Configure 'Windows Firewall: Allow local program exceptions' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\Network\Network Connections\Windows Firewall\Standard Profile\Windows Firewall: Allow local program exceptions
```

## 1.2.1.1.1.1.5 Configure 'Windows Firewall: Allow inbound remote administration exception' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\Network\Network Connections\Windows Firewall\Standard Profile\Windows Firewall: Allow inbound remote administration exception
```

## 1.2.1.1.1.1.6 Configure 'Windows Firewall: Allow inbound Remote Desktop exceptions' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\Network\Network Connections\Windows Firewall\Standard Profile\Windows Firewall: Allow inbound Remote Desktop exceptions
```

## 1.2.1.1.1.1.7 Configure 'Windows Firewall: Allow inbound UPnP framework exceptions' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\Network\Network Connections\Windows Firewall\Standard Profile\Windows Firewall: Allow inbound UPnP framework exceptions
```

## 1.2.1.1.1.1.8 Configure 'Windows Firewall: Allow inbound file and printer sharing exception' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\Network\Network Connections\Windows Firewall\Standard Profile\Windows Firewall: Allow inbound file and printer sharing exception
```

## 1.2.1.1.1.1.9 Configure 'Windows Firewall: Define inbound program exceptions' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\Network\Network Connections\Windows Firewall\Standard Profile\Windows Firewall: Define inbound program exceptions
```

## 1.2.1.1.1.1.10 Configure 'Windows Firewall: Allow local port exceptions' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\Network\Network Connections\Windows Firewall\Standard Profile\Windows Firewall: Allow local port exceptions
```

## 1.2.1.1.1.1.11 Configure 'Windows Firewall: Prohibit notifications' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\Network\Network Connections\Windows Firewall\Standard Profile\Windows Firewall: Prohibit notifications
```

## 1.2.1.1.1.1.12 Configure 'Windows Firewall: Do not allow exceptions' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\Network\Network Connections\Windows Firewall\Standard Profile\Windows Firewall: Do not allow exceptions
```

## 1.2.1.1.1.1.13 Configure 'Windows Firewall: Protect all network connections' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\Network\Network Connections\Windows Firewall\Standard Profile\Windows Firewall: Protect all network connections
```

## 1.2.1.1.1.2.1 Configure 'Windows Firewall: Allow inbound UPnP framework exceptions' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\Network\Network Connections\Windows Firewall\Domain Profile\Windows Firewall: Allow inbound UPnP framework exceptions
```

## 1.2.1.1.1.2.2 Configure 'Windows Firewall: Do not allow exceptions' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\Network\Network Connections\Windows Firewall\Domain Profile\Windows Firewall: Do not allow exceptions
```

## 1.2.1.1.1.2.3 Configure 'Windows Firewall: Allow local program exceptions' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\Network\Network Connections\Windows Firewall\Domain Profile\Windows Firewall: Allow local program exceptions
```

## 1.2.1.1.1.2.4 Configure 'Windows Firewall: Allow local port exceptions' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\Network\Network Connections\Windows Firewall\Domain Profile\Windows Firewall: Allow local port exceptions
```

## 1.2.1.1.1.2.5 Configure 'Windows Firewall: Allow inbound remote administration exception' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\Network\Network Connections\Windows Firewall\Domain Profile\Windows Firewall: Allow inbound remote administration exception
```

## 1.2.1.1.1.2.6 Configure 'Windows Firewall: Allow inbound file and printer sharing exception' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\Network\Network Connections\Windows Firewall\Domain Profile\Windows Firewall: Allow inbound file and printer sharing exception
```

## 1.2.1.1.1.2.7 Configure 'Windows Firewall: Allow ICMP exceptions' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\Network\Network Connections\Windows Firewall\Domain Profile\Windows Firewall: Allow ICMP exceptions
```

## 1.2.1.1.1.2.8 Configure 'Windows Firewall: Prohibit notifications' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\Network\Network Connections\Windows Firewall\Domain Profile\Windows Firewall: Prohibit notifications
```

## 1.2.1.1.1.2.9 Configure 'Windows Firewall: Define inbound port exceptions' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\Network\Network Connections\Windows Firewall\Domain Profile\Windows Firewall: Define inbound port exceptions
```

## 1.2.1.1.1.2.10 Configure 'Windows Firewall: Protect all network connections' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\Network\Network Connections\Windows Firewall\Domain Profile\Windows Firewall: Protect all network connections
```

## 1.2.1.1.1.2.11 Configure 'Windows Firewall: Prohibit unicast response to multicast or broadcast requests' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\Network\Network Connections\Windows Firewall\Domain Profile\Windows Firewall: Prohibit unicast response to multicast or broadcast requests
```

## 1.2.1.1.1.2.12 Configure 'Windows Firewall: Define inbound program exceptions' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\Network\Network Connections\Windows Firewall\Domain Profile\Windows Firewall: Define inbound program exceptions
```

## 1.2.1.1.1.2.13 Configure 'Windows Firewall: Allow inbound Remote Desktop exceptions' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\Network\Network Connections\Windows Firewall\Domain Profile\Windows Firewall: Allow inbound Remote Desktop exceptions
```

## 1.2.2.1.1 Configure 'Offer Remote Assistance' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\System\Remote Assistance\Offer Remote Assistance
```

## 1.2.2.1.2 Configure 'Solicited Remote Assistance' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\System\Remote Assistance\Solicited Remote Assistance
```

## 1.2.2.2.1.1 Configure 'Turn off Windows Update device driver searching' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off Windows Update device driver searching
```

## 1.2.2.2.1.2 Configure 'Turn off Search Companion content file updates' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off Search Companion content file updates
```

## 1.2.2.2.1.3 Configure 'Turn off Internet download for Web publishing and online ordering wizards' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off Internet download for Web publishing and online ordering wizards
```

## 1.2.2.2.1.4 Configure 'Turn off the Windows Messenger Customer Experience Improvement Program' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off the Windows Messenger Customer Experience Improvement Program
```

## 1.2.2.2.1.5 Configure 'Turn off printing over HTTP' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off printing over HTTP
```

## 1.2.2.2.1.6 Configure 'Turn off the "Publish to Web" task for files and folders' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off the "Publish to Web" task for files and folders
```

## 1.2.2.2.1.7 Configure 'Turn off downloading of print drivers over HTTP' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\System\Internet Communication Management\Internet Communication settings\Turn off downloading of print drivers over HTTP
```

## 1.2.2.3.1 Configure 'Registry policy processing' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\System\Group Policy\Registry policy processing
```

## 1.2.2.3.2 Configure 'Do not apply during periodic background processing' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\System\Group Policy:Do not apply during periodic background processing
```

## 1.2.2.3.3 Configure 'Process even if the Group Policy objects have not changed' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\System\Group Policy:Process even if the Group Policy objects have not changed
```

## 1.2.2.4.1 Set 'RPC Endpoint Mapper Client Authentication' to 'Enabled' (Manual)

Level: L1

Configure the following Group Policy setting to Enabled:

```text
Computer Configuration\Administrative Templates\System\Remote Procedure Call\RPC Endpoint Mapper Client Authentication
```

## 1.2.2.4.2 Set 'Restrictions for Unauthenticated RPC clients' to 'Enabled:Authenticated' (Automated)

Level: L1

Configure the following Group Policy setting to Enabled:Authenticated:

```text
Computer Configuration\Administrative Templates\System\Remote Procedure Call\Restrictions for Unauthenticated RPC clients
```

## 1.2.2.5.1 Configure 'Do not process the legacy run list' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\System\Logon\Do not process the legacy run list
```

## 1.2.2.5.2 Configure 'Do not process the run once list' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\System\Logon\Do not process the run once list
```

## 1.2.3.1.1 Set 'Turn off Autoplay' to 'Enabled:All drives' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Enabled. Then set the available option to All drives.

```text
Computer Configuration\Administrative Templates\Windows Components\AutoPlay Policies\Turn off Autoplay
```

## 1.2.3.2.1 Configure 'Configure Automatic Updates' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\Windows Components\Windows Update\Configure Automatic Updates
```

## 1.2.3.2.2 Configure 'Specify intranet Microsoft update service location' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\Windows Components\Windows Update\Specify intranet Microsoft update service location
```

## 1.2.3.2.3 Configure 'Set the intranet statistics server' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\Windows Components\Windows Update:Set the intranet statistics server
```

## 1.2.3.2.4 Configure 'Set the intranet update service for detecting updates' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\Windows Components\Windows Update:Set the intranet update service for detecting updates
```

## 1.2.3.2.5 Configure 'No auto-restart with logged on users for scheduled automatic updates installations' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\Windows Components\Windows Update\No auto-restart with logged on users for scheduled automatic updates installations
```

## 1.2.3.2.6 Configure 'Do not display 'Install Updates and Shut Down' option in Shut Down Windows dialog box' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\Windows Components\Windows Update\Do not display 'Install Updates and Shut Down' option in Shut Down Windows dialog box
```

## 1.2.3.2.7 Configure 'Do not adjust default option to 'Install Updates and Shut Down' in Shut Down Windows dialog box' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\Windows Components\Windows Update\Do not adjust default option to 'Install Updates and Shut Down' in Shut Down Windows dialog box
```

## 1.2.3.2.8 Configure 'Reschedule Automatic Updates scheduled installations' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\Windows Components\Windows Update\Reschedule Automatic Updates scheduled installations
```

## 1.2.3.3.1 Configure 'Do not allow Windows Messenger to be run' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\Windows Components\Windows Messenger\Do not allow Windows Messenger to be run
```

## 1.2.3.4.1.1 Configure 'Do not allow passwords to be saved' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop Connection Client\Do not allow passwords to be saved
```

## 1.2.3.4.2.1.1 Configure 'Do not allow drive redirection' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop Session Host\Device and Resource Redirection\Do not allow drive redirection
```

## 1.2.3.4.2.2.1 Configure 'Allow users to connect remotely using Remote Desktop Services' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop Session Host\Connections\Allow users to connect remotely using Remote Desktop Services
```

## 1.2.3.4.2.3.1 Configure 'Set client connection encryption level' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop Session Host\Security\Set client connection encryption level
```

## 1.2.3.4.2.3.2 Configure 'Always prompt for password upon connection' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\Windows Components\Remote Desktop Services\Remote Desktop Session Host\Security\Always prompt for password upon connection
```

## 1.2.3.5.1.1 Configure 'Report operating system errors' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\Windows Components\Windows Error Reporting\Advanced Error Reporting Settings\Report operating system errors
```

## 1.2.3.5.2 Configure 'Display Error Notification' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\Windows Components\Windows Error Reporting\Display Error Notification
```

## 1.2.3.6.1 Configure 'Disable remote Desktop Sharing' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\Windows Components\NetMeeting\Disable remote Desktop Sharing
```

## 1.2.3.7.1 Set 'Always install with elevated privileges' to 'Disabled' (Automated)

Level: L1

To implement the recommended configuration state, set the following Group Policy
setting to Disabled.

```text
Computer Configuration\Administrative Templates\Windows Components\Windows Installer\Always install with elevated privileges
```

## 1.2.3.8.1 Configure 'Require trusted path for credential entry.' (Manual)

Level: L1

Configure the following Group Policy setting in a manner that is consistent with the
security and operational requirements of your organization:

```text
Computer Configuration\Administrative Templates\Windows Components\Credential User Interface\Require trusted path for credential entry.
```
