# Remediation steps - CIS OPNsense Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Ensure SSH warning banner is configured (Manual)

Level: Profile 1

In the CLI:
1. Create a banner file in the /etc/ssh/ directory via the following command

```text
vi /etc/ssh/my_banner
```

2. To ensure your banner remains, you should utilize OPNsense's Targeted
Overlays system by creating
a file in the following directory:

```text
vi /usr/local/etc/ssh/sshd_config.d/99-custom.conf
```

3. Then insert the following text in the 99-custom.conf file to reference your ssh
banner file:

```text
Banner /etc/ssh/my_banner
```

Save and exit the file
4. Restart OPNsense via the gui.

## 1.2 Ensure Backup count is set to 5 or more. (Manual)

Level: Profile 1

In the GUI.

```text
- Navigate to System -> Configuration -> Backups
- Set the "Backup Count" to 5 or more.
- Click "Save"
```

## 1.3 Ensure 'Message Of The Day (MOTD)' is set (Manual)

Level: Profile 1

In the OPNsense Shell use vi to edit the message of the day:

```text
vi /var/run/motd
```

## 1.4 Ensure Hostname is set (Automated)

Level: Profile 1

In the GUI:

```text
- Navigate to System > Settings -> General
- Update the field 'Hostname' with the new hostname, and click "Save"
```

## 1.5 Ensure DNS server is configured (Manual)

Level: Profile 1

In the GUI:

```text
- Navigate to System -> Settings -> General
- Update the field 'DNS Servers' with the Your DNS Server, and click "Save"
```

## 1.6 Ensure IPv6 is disabled if not used (Manual)

Level: Profile 1

In the GUI:

```text
Navigate to Interfaces -> Settings
Uncheck 'Allow IPv6'
```

## 1.7 Ensure 'Disable DNS Rebinding Checks' is unchecked (Manual)

Level: Profile 1

In the GUI

```text
- Navigate to System -> Settings -> Administration
- uncheck the 'Disable DNS Rebinding Checks' Field
- Click save
```

## 1.8 Ensure Web Management is Set to use HTTPS (Manual)

Level: Profile 1

In the GUI:

```text
- Navigate to System -> Settings -> Administration
- Select the 'Enable HTTP Strict Transport Security' option
- Click 'Save'
```

## 2.1 Ensure Sessions Timeout is set to less than or equal to 10 Minutes (Manual)

Level: Profile 1

In GUI:

```text
- Navigate to System > Settings > Administration
- Scroll to the 'Session Timeout'
- Set 10 in the 'Session Timeout' field
- Click Save
```

## 2.2 Ensure LDAP or RADIUS server configured (Manual)

Level: Profile 1

In the GUI:

```text
- Navigate to System > Access > Servers
- Click the Orange Plus sign in the top right
- Enter the details needed for your LDAP server
- Click 'Save' at the bottom
```

## 2.3 Ensure Console Menu is Password Protected (Manual)

Level: Profile 1

In the GUI:

```text
- Navigate to System > Settings > Administration
- Scroll to the 'Console' Section
- Ensure 'Password protect the console menu' is checked
- Click 'Save'
```

## 2.4 Ensure all default accounts are either disabled or utilize strong passwords (Manual)

Level: Profile 1

In GUI:

```text
- Navigate to System > Access > Users
- Remove any default users that are not used.
```

Note: The default admin account must remain enabled for high availability
synchronization to work. Disabling it could cause issues.

## 3.1 Ensure 'Local Account status' is set to 'Disabled' (Manual)

Level: Profile 1

Disabled Local User Account.

## 3.2 Ensure Login Protection methods are enabled. (Manual)

Level: Profile 1

```text
- Navigate to System > Access > Servers
- Click the Plus Sign to add a TOTP Server
- Give the server a descriptive name
- Select the TOTP Server Type
- Select a Token Length of 6
- Install Google Authenticator on your phone
- Add a user from System > Access > Users
- Enter a Username and Password and fill in the other fields just as you would do for any other user. Then select the Generate new (160bit) secret under OTP seed.
- Click Save
- For testing the user authentication, OPNsense offers a simple tester. Go to
```

System ‣ Access ‣ Tester

```text
- Select the Authentication server you have configured, and enter the user name. Then enter the *token + password, remember the order is token and then password in the same field.
- Hit the test button and if all goes well you should see successfully authenticated.
- Per default the system validates user credentials against the “Local
```

Database”. In System ‣ Settings ‣ Administration, section Authentication you

```text
should change this to your newly added authentication server to make sure no local user can gain access without 2FA.
```

## 3.3 Ensure default password of admin is changed (Manual)

Level: Profile 1

In the GUI:

```text
- Navigate to System > Access > Users
- Click the Pencil Icon under 'Commands'
- Change the password of the default 'root' user account.
- Click 'Save' at the bottom of the page.
```

## 4.1.1 Ensure Default Deny is Enforced on All Internal Interfaces (Manual)

Level: Profile 1

```text
- Navigate to Firewall → Rules
- Verify each internal interface contains only explicit allow rules and no broad “any/any” permits.
- Confirm traffic not explicitly allowed is denied.
- Remove broad allow rules.
- Replace with explicit allow rules using aliases.
```

## 4.1.2 Ensure Least Privilege is Applied to All Permit Rules (Manual)

Level: Profile 1

```text
1. Navigate to Firewall → Rules
2. Identify allow rules with:
- Source = any
- Destination = any
- Port = any
3. Validate business justification exists.
4. Replace broad rules with alias-driven scoped rules.
```

## 4.1.3 Ensure “Any → Any” Rules are Prohibited (Manual)

Level: Profile 1

```text
1. Navigate to Firewall → Rules → [All interfaces]
2. Identify rules where:
- Source = any
- Destination = any
- Destination port = any
3. Remove the rule.
- Replace with explicit rules using aliases.
```

## 4.1.4 Ensure Every Rule Has a Description Using a Standard Format (Manual)

Level: Profile 1

```text
1. Navigate to Firewall → Rules
2. Verify no rule has an empty description field.
3. Verify descriptions are meaningful and standardized.
4. Update any rules that do not comply
5. Save each rule
```

## 4.1.5 Ensure Aliases are Used for Hosts, Networks, and Port Groups (Manual)

Level: Profile 1

```text
1. Navigate to Firewall → Aliases
2. Confirm:
- Networks are defined as aliases
- Common port groups exist (DNS, NTP, Web, AD, etc.)
3. Confirm rules reference aliases instead of raw IPs repeatedly.
4. Create aliases and update rules accordingly.
```

## 4.1.6 Ensure Rules are Implemented on the Ingress Interface (Manual)

Level: Profile 1

```text
1. Navigate to Firewall → Rules
2. Validate each rule exists on the correct ingress interface.
3. Move rules to the correct interface, if they are on the wrong one.
```

## 4.1.7 Ensure Standard Rule Ordering is Used Per Interface (Manual)

Level: Profile 1

```text
- Navigate to Firewall → Rules → [Interface]
- Confirm Ordering matches the standard
- Reorder rules that do not comply
```

## 4.1.8 Ensure Floating Rules are Restricted to Cross-Zone Policy Use Cases (Manual)

Level: Profile 1

```text
1. Navigate to Firewall → Rules → Floating
2. Validate each floating rule has:
- documented justification
- limited scope
3. Move rules to interface rulesets when possible.
```

## 5.1.1 Ensure time zone is properly configured (Manual)

Level: Profile 1

```text
In the GUI:
- Navigate to Services > Network Time > General
- Add NTP servers under 'Time Servers'
- Select one as preferred by checking 'Prefer'
- Click 'Save'
```

## 5.2.1 Ensure 'DNSSEC' is Enable on DNS Service (Manual)

Level: Profile 1

```text
In the GUI:
- Navigate to Services > Unbound DNS > General
- Check next to 'Enable DNSSEC Support'
- Click 'Apply'
```

## 5.3.1 Ensure WireGuard is used as the default VPN method (Manual)

Level: Profile 1

```text
1. Navigate to VPN → WireGuard → Instances
2. Click the Plus Sign to add a WireGuard Instance
3. Click 'Save' when all of your instance details are entered
```

## 6.1 Ensure Logging is Enabled for Inter-Zone Deny Rules (Manual)

Level: Profile 1

```text
1. Navigate to Firewall → Rules
2. Identify deny rules between VLANs
3. Enable logging for segmentation deny rules.
```

## 6.2 Ensure Logging is Enabled for Management Plane Deny Rules (Manual)

Level: Profile 1

Enable logging on MGMT deny rules.

## 6.3 Ensure Remote Syslog is Configured (Manual)

Level: Profile 1

```text
1. Navigate to System → Settings → Logging / Targets (or Syslog depending on build)
2. Configure syslog target(s) to an enterprise log platform.
```
