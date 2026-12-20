# Remediation steps - CIS pfSense Firewall Benchmark v1.1.1

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Ensure SSH warning banner is configured (Manual)

Level: L1

In the CLI: Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
Banner /etc/issue.net
```

## 1.2 Ensure AutoConfigBackup is enable (Manual)

Level: L1

In the GUI.

```text
- Navigate to Services > Auto Config Backup.
- Click the Setting at the top.
- Check on the Enable ACB.
- Click Save
```

## 1.3 Ensure 'Message Of The Day (MOTD)' is set (Manual)

Level: L1

In pfSense Shell:

```text
Type 'Message Of The Day (MOTD)' message here
vi /etc/motd
```

## 1.4 Ensure Hostname is set (Manual)

Level: L1

In the GUI:

```text
- Navigate to System > General Setup
- Update the field 'Hostname' with the new hostname, and click "Save"
```

## 1.5 Ensure DNS server is configured (Manual)

Level: L1

In the GUI:

```text
- Navigate to System > General Setup
- Update the field DNS Servers' with the Your DNS Server, and click "Save"
```

## 1.6 Ensure IPv6 is disabled if not used (Manual)

Level: L1

In the CLI:

```text
Add below in the `/etc/sysctl.conf` file and reboot.
- net.ipv6.conf.all.disable_ipv6=1
- net.ipv6.conf.default.disable_ipv6=1
- net.ipv6.conf.lo.disable_ipv6 = 1
```

In the GUI:

```text
Navigate to System > Advanced > Networking
Uncheck 'Allow IPv6'
```

## 1.7 Ensure 'DNS Rebind Check' is unchecked (Manual)

Level: L1

In the GUI

```text
- Navigate to System > Advance
- Uncheck on 'DNS Rebind Check' Field
```

## 1.8 Ensure Web Management is Set to use HTTPS (Manual)

Level: L1

In the GUI:

```text
- Navigate to System > Advanced > Admin Access
- Select 'HTTPS' in the 'webConfigurator'.
- Click 'Save'
```

## 1.9 Ensure a synchronized High Availability peer is configured (Manual)

Level: L1

In the GUI:

```text
- Navigate to System > High Avail. Sync
- Setup each field and Hit Save
```

## 2.1 Ensure Sessions Timeout is set to less than or equal to 10 Minutes (Manual)

Level: L1

In GUI:

```text
- Navigate to System > User Manager
- Click the Setting at the top.
- set 10 in the 'Session Timeout' field.
- Click Save
```

## 2.2 Ensure LDAP or RADIUS server configured (Manual)

Level: L1

In the GUI:

```text
- Navigate to System > User Manager.
- Click the Authentication Servers at the top.
- Configure "Authentication Servers" Setting
```

## 2.3 Ensure Console Menu is Password Protected (Manual)

Level: L1

In the GUI:

```text
- Navigate to System > Advanced > Admin Access.
- Set "Console Options" Setting
- Click "Save"
```

## 2.4 Ensure all default accounts are either disabled or utilize strong passwords (Manual)

Level: L1

In GUI:

```text
- Navigate to System > User Manager > Users
- Remove any default users that are not used.
```

Note: The default admin account must remain enabled for high availability
synchronization to work. Disabling it could cause issues.

## 3.1 Ensure 'Local Account status' is set to 'Disabled' (Manual)

Level: L1

Disabled Local User Account.

## 3.2 Ensure Login Protection Threshold is set to 30 or less (Manual)

Level: L1

In the GUI:

```text
- Navigate to System > Advanced
- Set 30 in the 'Login Protection' > 'Threshold' Field
- Click 'Save'
```

## 3.3 Ensure Allow access again after time is set to 300 or more second (Manual)

Level: L2

In GUI:

```text
- Navigate to System > Advanced > Admin Access
- set the 'Login Protection' options.
- set 'Blocktime' value to 300.
- Click Save
```

## 3.4 Ensure default password of admin is changed (Manual)

Level: L1

In the GUI:

```text
- Navigate to System > User Manager
- Click the Pencil Icon under 'Actions'
- Change the password of the default 'admin' user account.
- Click 'Save' at the bottom of the page.
```

## 4.1.1 Ensure no Allow Rule with Any in Destination Field present in the Firewall Rules (Manual)

Level: L1

Delete or Disable the rule from the firewall which has Any used in the Destination field.

## 4.1.2 Ensure no Allow Rule with Any in Source field present in the Firewall Rules (Manual)

Level: L1

Delete the rule from the firewall which has Any used in the Source field.

## 4.1.3 Ensure no Allow Rule with Any in Services field present in the Firewall Rules (Manual)

Level: L1

Delete the rule from the firewall which has Any used in the Service field.

## 4.1.4 Ensure there are no Unused Policies (Manual)

Level: L1

Disable and then delete any unused firewall policies.

## 4.1.5 Ensure Logging is Enable for All Firewall Rules (Manual)

Level: L1

In the GUI:

```text
- Navigate to Status > System Logs > Settings
- Check Desired Logging Options to enable.
```

## 4.1.6 Ensure ICMP Request is securely configured (Manual)

Level: L1

In GUI:

```text
- Navigate to Firewall > Rules
- Review the firewall rules to determine if any ICMP request rules are present. - Review the firewall rules to determine if any ICMP request rules are present. - Check the configured ICMP request types for each rule to ensure that only necessary types are allowed
```

## 5.1.1 Ensure SNMP traps receivers is set (Manual)

Level: L1

In GUI:

```text
- Navigate to Services > SNMP.
- Check "SNMP Traps Enable" is enable.
- Configured the "SNMP Trap Settings" value.
- Click Save
```

## 5.1.2 Ensure SNMP traps is enabled (Manual)

Level: L1

IN GUI:

```text
- Navigate to Services > SNMP.
- set checkbox "SNMP Traps Enable".
- Click on Save
```

## 5.1.3 Ensure that the add-on package NET-SNMP is installed and configured securely (Manual)

Level: L2

## 5.2.1 Ensure time zone is properly configured (Manual)

Level: L1

In the GUI:

```text
- Navigate to Services > NTP
- Checked the 'Enable NTP Server' Field
- Click 'Save'
```

## 5.3.1 Ensure 'DNSSEC' is Enable on DNS Service (Manual)

Level: L1

In the GUI:

```text
- Navigate to Services > DNS Resolver > General DNS Resolver Options
- Check the box next to 'DNSSEC' and set Enable
- Click 'Save'
```

## 5.4.1 Ensure RADIUS or LDAP are being used for VPN Authentication (Manual)

Level: L1

In the GUI:

```text
- Navigate to System > User Manager.
- Click the Authentication Servers at the top.
- Configure 'Authentication Servers' Setting
```

## 5.4.2 Apply a Trusted Signed Certificate for VPN Portal (Manual)

Level: L1

In GUI:

```text
- Navigate to System > Cert. Manager > CAs
- Click "Add"
- In "Method" use the 'Import an existing Certificate Authority'
- Fill Textbox and Hit save.
```

## 5.4.3 Ensure that OpenVPN is configured to use TLS encryption for secure communications. (Manual)

Level: L2

In GUI
Open the pfSense web interface and navigate to VPN \> OpenVPN.
Click on the server configuration you want to configure.
Under the "Cryptographic Settings" section, set the "TLS Configuration" option to
"Enable".
Choose the appropriate TLS key length, key direction, and digest algorithm.
Click "Save" to save the changes.

## 5.5.1 Ensure that OpenVPN use strong ciphers or hashing algorithms (Manual)

Level: L1

## 6.1 Ensure syslog is configured (Manual)

Level: L1

In GUI:

```text
- Navigate to Status > System Logs > Settings.
- Configure 'Enable Remote Logging' Options
```
