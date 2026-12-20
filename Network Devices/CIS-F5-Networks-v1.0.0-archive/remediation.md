# Remediation steps - CIS F5 Networks Benchmark v1.0.0 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1.1 Ensure default password of root is not allowed (Automated)

Level: L1

```text
- Log in to the Configuration utility.
- For System, select Platform.
- Under User Administration, choose the Password box for either Root Account or Admin Account.
- Enter the new password.
- Enter the same password in the Confirm box for the account that you chose in step 3.
- Select Update.
- If you have updated the password for Admin Account, the system logs you out of the Configuration
utility, and you must log in again using the new password.
```

## 1.1.2 Ensure default password of admin is not used (Automated)

Level: L1

```text
- Log in to the Configuration utility.
- For System, select Platform.
- Under User Administration, choose the Password box for either Root Account or Admin Account.
- Enter the new password.
- Enter the same password in the Confirm box for the account that you chose in step 3.
- Select Update.
- If you have updated the password for Admin Account, the system logs you out of the Configuration
utility, and you must log in again using the new password.
```

## 1.1.3 Configure Secure Password Policy (Manual)

Level: L1

```text
Configuring the password policy using the Configuration utility
1. Log in to the Configuration utility.
2. Navigate to System > Users > Authentication.
3. Under Password Policy, locate the Secure Password Enforcement setting and set it to meet below minimum requirements :
Configuring the password policy using tmsh
1. Log in to tmsh by typing the following command:
tmsh:
modify /auth password-policy
The minimum requirements :
- Secure Password Enforcement : Enabled
- Minimum Password Length is 12
- Required Lowercase is 1
- Required Uppercase is 1
- Required Numeric is 1
- Required Special Characters is 1
- Maximum Duration (in Days): 180
- Minimum Duration (in Days): 90
- Expiration Warning ( in days):14
- EnsurePassword Memory is 24
- Ensure Maximum Login Failures is 3
- User Lockout :  Automatically enable locked-out users after : 300 seconds **Notice: Some settings can be done through Configuration Utility only while others are done through tmsh only.**
```

## 2.1 Ensure that Remote Radius is used for Authentication Only (Automated)

Level: L2

```text
1-Log in to the Configuration utility using the administrator account.
2-Navigate to System > Users > Authentication.
3-In the Authentication section, click Change.
4-Select Remote - RADIUS from the User Directory drop-down menu.
5-Define the RADIUS server configuration settings, including the port and shared secret settings:
6- For "Service Type": select "Authentication Only"
7-Click Finished.
```

## 2.2 Ensure redundant remote authentication servers are configured (Manual)

Level: L2

```text
1-Log in to the Configuration utility using the administrator account.
2-Navigate to System > Users > Authentication.
3-In the Authentication section, click Change.
4-Select Remote - RADIUS from the User Directory drop-down menu.
5-Define the RADIUS server configuration settings, including the port and shared secret settings:
6-For "Service Type": select "Authentication Only"
7-This should be completed for Primary RADIUS server as well as for Secondary RADIUS server.
8-Click Finished.
```

## 2.3 Ensure that "Fallback to local" option is disabled for Remote Authentication Settings (Manual)

Level: L2

```text
1. Log in to the Configuration utility.
2. Go to System > Users > Authentication.
3. Select Change.
4. Select the Fallback to Local check box.
5. Select Finished.
```

## 2.4 Ensure External Users' role is set to "No Access" (Automated)

Level: L2

```text
1. Log in to the Configuration utility.
2. Go to System > Users > Authentication.
3. Under External Users , click "Change".
4. Set Role to "No Access".
```

## 2.5 Ensure External Users' has access to needed Partitions only (Automated)

Level: L1

```text
1. Log in to the Configuration utility.
2. Go to System > Users > Authentication.
3. Under External Users , click "Change".
4. For Partition Access , specify which partitions are allowed for External Users.
```

## 2.6 Ensure External Users' Terminal Access is Disabled (Automated)

Level: L1

```text
1. Log in to the Configuration utility.
2. Go to System > Users > Authentication.
3. Under External Users , click "Change".
4. Set Terminal Access as "Disabled"
```

## 3.1 Ensure 'Idle timeout' is less than or equal to 10 minutes for Configuration utility sessions (Automated)

Level: L1

On Configuration utility:

```text
System > Preferences, Under Security settings...set the value of Idle Time Before Automatic Logout to 600 seconds
```

## 3.2 Ensure access to Configuration utility by clients using TLS version 1.2 or later (Automated)

Level: L1

If the value is different, execute the following command to modify the protocol used to
access GUI:

```text
tmsh modify /sys httpd ssl-protocol "TLSv1.2"
tmsh save sys config
```

## 3.3 Ensure access to Configuration utility is restricted to needed IP addresses only (Automated)

Level: L1

If the output of the above command show ALL, the following command would be executed
to modify the settings:

```text
modify modify /sys httpd allow replace-all-with { <IP address or IP address
range> }
```

## 4.1 Ensure Prelogin 'Login Banner' is set (Manual)

Level: L1

```text
1-Log in to the Configuration utility.
2-Navigate to System > Configuration > Device
3-Click SSHD.
4-Enter the desired pre-login message banner in the text box and enable appropriate options.
5-To enable this banner message, check the Show The Security Banner On The Login Screen option.
To disable this message banner, clear the Show The Security Banner On The Login Screen option.
6-Click Update.
```

## 4.2 Ensure 'Idle timeout' is less than or equal to 10 minutes for SSH connections (Manual)

Level: L1

```text
1-Log in to tmsh by typing the following command:
tmsh
2-To configure an automatic logout idle time (10 minutes) for SSH sessions, use the following command syntax:
modify /sys sshd inactivity-timeout 600
3-Save the change by typing the following command:
save /sys config
```

## 4.3 Ensure 'Idle timeout' is less than or equal to 10 minutes for tmsh sessions (Manual)

Level: L1

```text
1.Log in to tmsh by typing the following command: tmsh
2.To configure an automatic logout idle time for tmsh sessions, use the following command syntax: modify /cli global-settings idle-timeout 10
3.Save the change by typing the following command: save /sys config
```

## 4.4 Ensure 'Idle timeout' is less than or equal to 10 minutes for serial console sessions (Manual)

Level: L1

```text
- Log in to tmsh by typing the following command:
 tmsh
- To configure an automatic logout idle time for serial console sessions, use the following command :
 modify /sys global-settings console-inactivity-timeout 600
- Save the change by typing the following command:
 save /sys config
```

## 4.5 Ensure minimum SSH Encryption algorithm is set to aes128-cbc (Manual)

Level: L1

```text
1-Log in to tmsh by typing the following command:tmsh
2-To modify the sshd configuration, type the following command to start
the vi editor:edit /sys sshd all-properties
3-To change the list of ciphers, you can navigate to the line that starts with the include statement, and use the keyword Ciphers :
  include "Ciphers aes128-cbc,aes128-ctr,aes192-ctr,aes256-ctr,arcfour128,arcfour256,arcfour"
```

## 4.6 Ensure to set SSH MAC algorithm to hmac-sha2-256 (Manual)

Level: L1

```text
1-Log in to tmsh by typing the following command:tmsh
2-To modify the sshd configuration, type the following command to start
the vi editor:edit /sys sshd all-properties
3-To change the list of ciphers, you can navigate to the line that starts with the include statement, and use the keyword MACs ,and adding the list of desired MACs to the 2-line include statement:
include "Ciphers aes128-cbc,aes128-ctr,aes192-ctr,aes256-ctr,arcfour128,arcfour256,arcfour
MACs hmac-sha2-256"
```

## 4.7 Ensure to set Strong SSH KEY Exchange algorithm (Manual)

Level: L1

```text
1-Log in to tmsh by typing the following command:tmsh
2-To modify the sshd configuration, type the following command to start the vi editor:edit /sys sshd all-properties
3-Set a Key-Exchange algorithm with key of size 256 or longer  example diffie-hellman-group14-sha256)
4-To change the list of ciphers, you can navigate to the line that starts with the include statement, and use the keyword KexAlgorithms ,and adding the list of desired KexAlgorithms to the 2-line include statement:
include "Ciphers aes128-cbc,aes128-ctr,aes192-ctr,aes256-ctr,arcfour128,arcfour256,arcfour
MACs hmac-sha2-256
KexAlgorithms  diffie-hellman-group14-sha256
```

## 4.8 Ensure access SSH to CLI interface is restricted to needed IP addresses only (Manual)

Level: L1

```text
1-Log in to the Configuration utility.
2-Go to System > Platform.
3-For SSH IP Allow, select Specify Range and then enter the IP addresses or address ranges for the remote systems allowed to use SSH to communicate with this system.
```

## 5.1 Ensure redundant NTP servers are configured appropriately (Manual)

Level: L1

```text
1-Log in to the Configuration utility.
2-Navigate to System > Configuration > Device
3-Click NTP : add trusted NTP servers IP addresses .
```

## 5.2 Ensure to exclude inode information from ETags HTTP Header (Manual)

Level: L1

```text
1-Log in to tmsh by entering the following command: tmsh
2-To specify the format to be used for the Etag header, enter the following command:
3-modify /sys httpd include "FileETag MTime Size"
  Save the configuration change by entering the following command:
 4-save /sys config
5-To restart the httpd service, enter the following command:
restart /sys service httpd
```

## 5.3 Ensure port lockdown for self IP is set (Manual)

Level: L1

```text
1-Log in to the Configuration utility.
2-Go to Network > Self IPs.
3-Select the relevant self IP address.
4-If the specified interface does not need to listen to incoming connections ( Example BGP ,BDF ..etc) , set "Port Lockdown" to "Allow None"
5-If the specified interface need to listen for incoming connections , set "Port Lockdown" to "Allow Custom". Then in the "Custom List" add needed ports only.
```

## 5.4 Ensure to disable unused services in BIG-IP configuration (Manual)

Level: L1

```text
1- Log in to the Configuration utility.
2- Go to System > Services > Services List
3-Select the unnecessary services you want to disable , then click "stop"
4-Click OK
```

## 6.1 Ensure that SNMP access is allowed to trusted agents IPs only (Manual)

Level: L1

```text
1-Login to Configuration utility
2- Go to System > SNMP > Agent > Configuration
3- Add trusted IP addresses in "Client Allow List"
```

## 6.2 Ensure minimum SNMP version is set to V3 for agent access (Manual)

Level: L1

```text
1-Login to Configuration utility
2- Go to System > SNMP > Agent > SNMP Access (v1, v2c) :
Select all listed entries and click “Delete”
3-Go to System > SNMP > Agent > SNMP Access (v3) :
Make sure there is one entry at least , otherwise create one.
```

## 6.3 Ensure to lockdown access logs to "Administrator , Resource Administrator and Auditor " roles only (Manual)

Level: L1

```text
1-Login to Configuration utility
2-Go to System > Logs > Configuration > Options
3- Under Log Access : select “Allow” for:
Administrator
Resource Administrator
Auditor
Select “Deny” for other users .
```

## 6.4 Ensure that audit logging for "MCP, tmsh and GUI" is set to enabled (Manual)

Level: L1

```text
1-Login to Configuration utility
2-Go to System > Logs > Configuration > Options
3- Under Audit Logging :
Select “Enable” for all items : “MCP” , “tmsh” and "GUI"
```

## 6.5 Ensure that Remote Syslog Servers are configured (Manual)

Level: L1

```text
1-Log in to the Configuration utility.
2-Go to System > Logs > Configuration > Remote Logging.
3-For Remote IP, enter the destination syslog server IP address, or FQDN. (DNS server configuration required)
4-For Remote Port, enter the remote syslog server UDP port (default is 514). 5-Select Add.
6-Select Update.
```
