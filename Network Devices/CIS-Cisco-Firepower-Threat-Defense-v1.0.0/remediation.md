# Remediation steps - CIS Cisco Firepower Threat Defense Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1.1.1 Restrict access to the local Admin account (Manual)

Level: L1

Set up alerts on the FMC Syslog logs, looking for events similar to:

```text
2021-12-25 13:31:11     User.Info       s-hof-fpmgt.mscu.com    Dec 25 18:31:11 mojo_server.pl: s-hof-fpmgt: admin@127.0.0.1, Login, Login Success<000>x0a<000>x00
```

## 1.1.1.2 Do not use the default "admin" account (Manual)

Level: L1

1. Create a New User:

```text
- Go to "System" in the FMC navigation menu.
- Under "System Configuration," click on "Users."
- Click the "Add" button to create a new user account.
- Enter the new user's details, including a unique username and password.
- Assign the appropriate role and permissions to the new user, such as Administrator or another custom role with the necessary privileges.
```

2. Disable or Delete the Default "admin" Account:

```text
- While still in the "Users" section, locate the "admin" account.
- You can either disable or delete the "admin" account. Disabling is a safer option in case you need to revert changes later, but deletion is more secure. To disable the account, simply uncheck the "Enable" option next to the "admin" account. To delete the account, select the "admin" account and click the "Delete" button.
```

3. Log Out and Log Back In: Log out of the FMC, and then log back in using the
new user account you created.
4. Test the New User Account: Verify that the new user account has the necessary
privileges and access to perform administrative tasks on the Cisco Firepower
firewall.
5. Update Documentation: Ensure that you document the changes you've made,
including the new user account details and any changes to the "admin" account.

## 1.1.2.1 Use an External Authentication Source for Administrative Logins (Manual)

Level: L1

First create an External Authentication Object:

```text
- Navigate to System / Users / External Authentication.
- Create an External Authentication Object (RADIUS or LDAP)
- Whichever method is defined, be sure to configure both a Primary and a Backup server for redundant authentication
- On the External Authentication service, it's recommended to control access by directory Groups rather than by user account (this is easily done in both RADIUS and in LDAP)
- For both RADIUS or LDAP, the various administrative users should be populated in their respective RBAC roles.  In a smaller environment, it is common to see all administrators be populated in the "Administrator" category, which gives them full administrative (read/write) rights.  If this is not done, a "Default User Role" should be selected.
- If it is desired to restrict Shell Access to specific users only, in earlier versions of FMC add them in the Shell Access Filter section.  In later versions (6.4 or later), you can control this access using RADIUS Attributes (Service Type: Administrative)
```

## 1.1.2.2 Enable SSHv2 (Automated)

Level: L1

```text
Devices > Platform Settings > Secure Shell
1. Click Add
2. Enter in IP addresses or Range
3. Select Zone/Interface
```

## 1.1.3.1 Set Appropriate Roles for all Administrative Users (Manual)

Level: L1

Navigate to System / Users
Edit the target user.
Select any of the following Roles either singly or in combination, as required:
• Administrator (Externally Set)
• External Database User (Read Only)
• Security Analyst
• Security Analyst (Read Only)
• Security Approver
• Intrusion Admin
• Access Admin
• Network Admin
• Maintenance User
• Discovery Admin
• Threat Intelligence Director (TID) User

## 1.1.3.2 Use Dedicated User Accounts for API Access (Manual)

Level: L2

## 1.1.3.3 Restrict access to the FMC CLI (Manual)

Level: L1

To block access to the Linux shell, administrators can use the system lockdown-sensor
command. Once this command is used, any non-administrator user who logs in will only
have access to the FTD CLI command.

## 1.1.4.1.1 Create a Realm (Manual)

Level: L1

```text
1. To create a new realm, click Add Realm.
2. To perform other tasks (such as enable, disable, or delete a realm), see Manage a Realm.
3. Enter the following realm information:
```

• Name: A unique name for the realm. The system supports alphanumeric and
special characters.
• Description: (Optional.) Enter a description of the realm.
• Type: The type of realm, AD for Microsoft Active Directory or LDAP for other
supported LDAP repositories.
• AD Primary Domain: For Microsoft Active Directory realms only. Domain for the
Active Directory server where users should be authenticated.
• Directory Username and Directory Password: For Microsoft Active Directory
realms only. Domain for the Active Directory server where users should be
authenticated.
• Base DN (Distinguished Name): The directory tree on the server where the
Firepower Management Center should begin searching for user data.
• Group DN: The directory tree on the server where the Firepower Management
Center should search for users with the group attribute
• Group Attribute (Optional): The group attribute for the server, Member or Unique
Member.

```text
4. Click OK.
5. Configure at least one directory as discussed in [Configure a Realm Directory](https://www.cisco.com/c/en/us/td/docs/security/firepower/601/configuration/guide/fpmc-config-guide-v601/Identity_Policies_and_Realms.html#task_EBC16C6927ED4A33BBEE039547353F99).
6. Configure user and user group download (required for access control) as discussed in [Download Users and Groups](https://www.cisco.com/c/en/us/td/docs/security/firepower/601/configuration/guide/fpmc-config-guide-v601/Identity_Policies_and_Realms.html#task_828D5C71131C4501AB4FE34423CD6349).
7. Click Realm Configuration.
8. Enter user session timeout values, in minutes, for Authenticated Users, Failed Authentication Users, and Guest Users.
9. When you're finished configuring the realm, click Save.
```

## 1.1.4.1.2 Create an Identity Policy (Manual)

Level: L1

```text
1. Log in to the Firepower Management Center.
2. Click Policies > Access Control > Identity and click New Policy.
3. Enter a Name and, optionally, a Description.
4. Click Save.
5. To add a rule to the policy, click Add Rule as described in [Create an Identity Rule](https://www.cisco.com/c/en/us/td/docs/security/firepower/601/configuration/guide/fpmc-config-guide-v601/Identity_Policies_and_Realms.html#task_A2FCBE057F6A42D598D24C5280D0C238)6. To create a rule category, click Add Category.
7. To configure captive portal active authentication, click Active Authentication as described in [Configure the Captive Portal Part 1: Create an Identity Policy.](https://www.cisco.com/c/en/us/td/docs/security/firepower/601/configuration/guide/fpmc-config-guide-v601/User_Identity_Sources.html#id_61520)
8. Click Save to save the identity policy.
```

## 1.1.4.1.3 Create an Identity Rule (Manual)

Level: L1

```text
1. If you haven't done so already, log in to the Firepower Management Center. 2. Click Policies > Access Control > Identity .
3. Click Edit (edit icon) next to the identity policy to which to add the identity rule.
4. If View (view button) appears instead, the configuration belongs to an ancestor domain, or you do not have permission to modify the configuration. 5. Click Add Rule.
6. Enter a Name.
7. Specify whether the rule is Enabled.
8. To add the rule to an existing category, indicate where you want to Insert the rule. To add a new category, click Add Category.
9. Choose a rule Action from the list.
10. Click Realms & Settings.
11. Choose a realm for the identity rule from the Realms list. You must associate a realm with every identity rule.
12. The only exception to the realm requirement is implementing user control using only the ISE SGT attribute tag. In this case, you do not need to configure a realm for the ISE server. ISE SGT attribute conditions can be configured in policies with or without an associated identity policy.
13. If you're configuring captive portal, see [How to Configure the Captive Portal for User Control.](https://www.cisco.com/c/en/us/td/docs/security/firepower/601/configuration/guide/fpmc-config-guide-v601/User_Identity_Sources.html#task_B09D4711593E4506890BB8BE25B39B31)
14. (Optional) To add conditions to the identity rule, see [Rule Condition Types](https://www.cisco.com/c/en/us/td/docs/security/firepower/601/configuration/guide/fpmc-config-guide-v601/fpmc-config-guide-
v601_chapter_01010111.html#id_16297).
15. Click Add.
16. In the policy editor, set the rule position. Click and drag or use the right-click menu to cut and paste. Rules are numbered starting at 1. The system matches traffic to rules in top-down order by ascending rule number. The first rule that traffic matches is the rule that handles that traffic. Proper rule order reduces the resources required to process network traffic and prevents rule preemption.
17. Click Save.
```

## 1.1.4.1.4 Manage a Realm (Manual)

Level: L1

```text
1. Log in to the Firepower Management Center.
2. Click System > Integration.
3. Click Realms.
4. To delete a realm, click Delete (delete icon).
5. To edit a realm, click Edit (edit icon) next to the realm and make changes as described in [Create a Realm](https://www.cisco.com/c/en/us/td/docs/security/firepower/601/configuration/guide/fpmc-config-guide-v601/Identity_Policies_and_Realms.html#task_F9ED2AF84F604438ACDC2124237DC518).
6. To enable a realm, slide State to the right; to disable a realm, slide it to the left.
7. To download users and user groups, click Download (download icon).
8. To copy a realm, click Copy (copy icon).
```

## 1.1.4.1.5 Compare Realms (Manual)

Level: L1

```text
1. Log in to the Firepower Management Center.
2. Click System > Integration.
3. Click Realms.
4. Click System > Integration.
5. Click Realms.
6. Click Compare Realms.
7. Choose Compare Realm from the Compare Against list.
8. Choose the realms you want to compare from the Realm A and Realm B lists. 9. Click OK.
10. To navigate individually through changes, click Previous or Next above the title bar.
11. (Optional.) Click Comparison Report to generate the realm comparison report.
12. (Optional.) Click New Comparison to generate a new realm comparison view.
```

## 1.1.4.1.6 Manage an Identity Policy (Manual)

Level: L1

```text
1. If you haven't done so already, log in to the Firepower Management Center. 2. Click Policies > Access Control > Identity .
3. To delete a policy, click Delete (delete icon). If the controls are dimmed, the configuration belongs to an ancestor domain, or you do not have permission to modify the configuration.
4. To edit a policy, click Edit (edit icon) next to the policy and make changes as described in [Create an Identity Policy](https://www.cisco.com/c/en/us/td/docs/security/firepower/601/configuration/guide/fpmc-config-guide-v601/Identity_Policies_and_Realms.html#task_33C92E69A3F8487BAC3CBCB849102892). If View (view button) appears instead, the configuration belongs to an ancestor domain, or you do not have permission to modify the configuration. 5. To copy a policy, click Copy (copy icon).
6. To generate a report for the policy, click Report (Report icon) as described in [Generating Current Policy Reports](https://www.cisco.com/c/en/us/td/docs/security/firepower/601/configuration/guide/fpmc-config-guide-v601/Policy_Management.html#task_CCED983433824793AF09203FDAD1AF53).
7. To compare policies, see [Comparing Policies](https://www.cisco.com/c/en/us/td/docs/security/firepower/601/configuration/guide/fpmc-config-guide-v601/Policy_Management.html#task_ABA1FE48DBBB44BC9FF40243FCC58BF6).
```

## 1.1.4.1.7 Manage an Identity Rule (Manual)

Level: L1

```text
1. If you haven't already done so, log in to the Firepower Management Center. 2. Click Policies > Access Control > Identity .
3. Click Edit (edit icon) next to the policy you want to edit. If View (view button) appears instead, the configuration belongs to an ancestor domain, or you do not have permission to modify the configuration.
4. To edit an identity rule, click Edit (edit icon) and make changes as described in [Create an Identity Policy](https://www.cisco.com/c/en/us/td/docs/security/firepower/601/configuration/guide/fpmc-config-guide-v601/Identity_Policies_and_Realms.html#task_33C92E69A3F8487BAC3CBCB849102892).
5. To delete an identity rule, click Delete (delete icon).
6. To create a rule category, click Add Category and choose the position and the rule.
7. Click Save.
```

## 1.2.1 Create Periodic Backups of Firepower Management Center (Automated)

Level: L1

Navigate to

```text
System (Gear Icon) > Backup / Restore > Backup Profiles
- Choose "Create Profile"
- Assign a descriptive name
- At a minimum, choose "Back Up Configuration"
- If space permits, it is advised that "Back Up Events" is also selected, with "Back Up Threat Intelligence Director" as a second "if space permits" recommendation.
- If only these fields are completed, the backups are only stored locally on the FMC server.  This is not recommended, as any event that affects the FMC server may make these backups unavailable, or in the case of a security event the integrity of the information in the backups may be suspect.
- Because of this, choose "Copy when complete"
- Fill in the values for your site, which define an SCP / SFTP service in your environment that will host your off-device backups
- You have the option of completing authentication for your backups as userid / password.  In a more secure implementation, you also have the option to use SSH keys for authentication.
- When complete, select "Save as New"
Next, navigate to: System (Gear Icon) > Scheduling
- Select "Add Task"
- For Job Type, select "Backup"
- Choose "Recurring"
- Choose a start time in the future, preferably in an off-peak time window
- Give the job a descriptive name
- Choose "Management Center" as the Backup Type (in most environments no critical data is hosted on the managed devices)
- Choose the Backup Profile that you have created.
- There is a comment field that can be used at your discretion.
- An "Email Status to" field is available if email is a convenient way to track backup job status in your environment.
```

## 1.3.1 Scheduled Rule Updates (Automated)

Level: L1

```text
- Navigate to System (Gear Icon) > Updates
- Choose "Rule Updates"
- Under "Recurring Rule Update Imports", choose "Enable Recurring Rule Update Imports from the Support Site"
- Choose an update frequency and schedule.  Daily updates are recommended, the update time is should be schedule for an off-peak time window to minimize the potential affect on traffic that IPS rule updates can have.  (note that this impact is usually considered to be of low risk)
- Choose "Policy Deploy", unless there is an equivalent manual test / deploy procedure in place.
```

## 1.3.2 Scheduled Geolocation Updates (Automated)

Level: L1

```text
- Navigate to System (Gear Icon) > Updates
- Choose "Geolocation Updates"
- Under "Recurring Rule Update Imports", enable "Enable Recurring Weekly Updates from the Support Site"
- Set the scheduled day and time to match any policies your organization may have in place.
```

## 1.3.3 Update of URL Filtering Database (Automated)

Level: L1

```text
Navigate to System (Gear Icon) > Scheduling
Choose "Add Task"
For "Job Type", select "Update URL Filtering Database"
Choose Recurring, with a cadence of one daily or less.  It may be desirable to update this database more frequently.
Set the scheduled time to match your organizations policies.
Give the job a descriptive name.
Choose "Save"
```

## 1.3.4 Regularly update the FMC Server Version (Manual)

Level: L1

Before updating, it is recommended that the release notes for the target version are
reviewed to assess any potential new issues that may be introduced, or any new
functions or behavior changes that need to be accounted for. The release notes will also
often have update time estimates, which can help in appropriately scheduling
maintenance windows.
It is also recommended that a formal testing procedure be written for Firepower, and
that this procedure is executed after each update to ensure full functionality post
update.
To update FMC:

```text
- Navigate to System (Gear Icon) > Updates > Product Updates
- If needed, upload the required FMC Update to the update list
- Choose "Deploy" on the required update
- Select the FMC Server that is the target of the update
- Choose "Launch Readiness Check".  Note that this can take an extended period of time.
- If this completes successfully, Choose "Install".  Note that this can take an extended period of time, and will frequently take the FMC Server out of service and/or reboot the server.  It is recommended that this only be done in a scheduled maintenance window.
- Execute your testing procedure to ensure that there are no functional changes that will affect the people or clients that use systems that are protected by your FMC installation.
```

## 1.3.5 Regularly update the Firepower Sensors (Automated)

Level: L1

Before updating, it is recommended that the release notes for the target version are
reviewed to assess any potential new issues that may be introduced, or any new
functions or behavior changes that need to be accounted for. The release notes will also
often have update time estimates, which can help in appropriately scheduling
maintenance windows.
It is also recommended that a formal testing procedure be written for Firepower, and
that this procedure is executed after each update to ensure full functionality post
update.
To update a Firepower sensor:

```text
- Navigate to System (Gear Icon) > Updates > Product Updates
- If needed, upload the required Sensor Update to the update list
- Choose "Deploy" on the required update
- Select the Sensor (or Sensors if multiple devices are being updated at once) that is/are the target of the update
- Choose "Launch Readiness Check". Note that this can take an extended period of time.
- If this completes successfully, Choose "Install". Note that this can take an extended period of time, and will frequently take the Firepower Sensor(s) out of service and/or reboot the sensor.
- Updating Firepower Sensors will almost always interrupt service, which means that it is recommended that this only be done in a scheduled maintenance window.
- If redundant sensors are deployed, usually only one sensor in a pair will be updated at once to eliminate the service outage aspect of the update.
- Execute your testing procedure to ensure that there are no functional changes that will affect the people or clients that use systems that are protected by your Firepower installation.
```

## 1.4.1.1 Create a Health Policy for your FMC Server (Automated)

Level: L1

```text
- Navigate to System (Gear logo) > Health > Policy
- Create a New Policy or Edit the existing one
- Set the following Values:
```

Default Settings:
• Policy Run Time Interval: 5 minutes (adjust downwards as needed, keeping
available resources in mind)
• AMP For Endpoints Status: On
• AMP for Firepower Status: On
• Appliance Heartbeat: On
• Automatic Application Bypass Status: On
• Backlog Status: On
• CPU Usage: On (Warning = 80%, Critical = 90%, adjust downwards as needed)
• Appliance Configuration Resource Utilization
• Cluster/Failover Status: On
• Configuration Database: On (Warning = 15GB, Critical = 50GB, adjust
downwards as needed)
• Disk Status: On
• Disk Usage: On (Warning = 85%, Critical = 90%, 2HD Warning = 97%, 2HD
Critical = 99%, adjust downward as needed)
• FMC HA Status: On
• Hardware Alarms: On
• Health Monitor Process: On (Warning - 30 minutes since last event, Criticalk = 60
minutes, adjust downward as required)
• Host Limit: On (Warning = 50 hosts, Critical = 10, adjust upwards as needed)
• Inline Link Mismatch Alarms: On
• Interface Status: On
• Intrusion and File Event Rate: On (Warning Threshold = 30 events per second,
Critical = 50, adjust downward as required)
• Link State Propagation: On
• Local Malware Analysis: On
• Memory Usage: On (Warning Threshold = 80%, Critical = 90%, adjust downward
as required)
• Platform Faults: On (Severity is set to Critical, do not suggest changing this)
• Power Supply: On
• Process Status: On
• RRD Server Process: On (Warning = 2 restarts, Critical = 3, do not recommend
adjusting)
• Realm: On (Warning mismatch at 50%, adjust downwards as required)
• Reconfiguring Detection: On
• Security Intelligence: On
• Smart License Monitor: On
• Snort Identity Memory Usage: On (Critical Threshold = 80%, adjust downward as
required)
• Threat Data Updates on Devices: On (Warning = 1 hr, Critical = 24 hrs, adjust
downward as required)
• Time Series Data Monitor: On
• Time Synchronization Status: On
• URL Filtering Monitor: On (Warning = hr, Critical = 24 hrs, adjust downward as
required)
• User Agent Status (deprecated): On (if still in use, move to ISE/PIC)
• VPN Status: On
Non-Default Settings:
• ISE Connection Status Monitor: On (Only if ISE or ISE/PIC is deployed)
• Card Reset: On (Only for FMC instances running on physical hardware)
Notes:
"Host Limit" defines how many hosts can be monitored at one time by Firepower. The
values in the Health Policy are how many host entries remain in the table before
generating an alert. The total for the various FMC models are:

```text
FMC Model  Hosts
MC750      2,000
MC1000    50,000
MC1500    50,000
FS2000   150,000
MC2500   150,000
MC3500   300,000
MC4000   600,000
MC4500   600,000
vFMC      50,000
```

"Configuration Database" limit is the size of the Config database at which the event is
generated
In the Disk Usage Section, 2HD = Second SSD, used for On Platform Malware storage

## 1.4.1.2 Ensure that the Health Policy is assigned to the managed Firepower Appliances (Automated)

Level: L1

```text
- Navigate to System (Gear icon) > Health > Policy
- Click the "checkmark" icon next to the Policy being applied
- Select the Devices and FMC servers that you wish to apply this policy to
- Press "Apply"
```

## 1.4.1.3 Ensure that the Health Policy is assigned to all FMC Servers (Automated)

Level: L1

```text
- Navigate to System (Gear icon) > Health > Policy
- Click the "checkmark" icon next to the Policy being applied
- Select the Devices and FMC servers that you wish to apply this policy to
- Press "Apply"
```

## 1.4.2.1 Configure Central Logging for FMC (Automated)

Level: L1

First, create a Syslog Alert Configuration:

```text
- Navigate to Policies > Actions > Alerts > Alerts
- Create an Alert Configuration
- Set a Host Name, IP, Port (default 514) and Severity
- Choose "Save"
Next, navigate to Policies > Actions > Alerts > Impact Flag Alerts
```

• At a minimum, set your created Syslog server as a target
• Set email and SNMP alert destinations as appropriate to your organization
• Set destinations for all Impact Flags. Syslog should be set for all, set email and
SNMP notifications for each as appropriate for your organization

```text
Next, navigate to Policies > Actions > Alerts > Discover Event Alerts
```

• At a minimum, set your created Syslog server as a target
• Set email and SNMP alert destinations as appropriate to your organization
• Set destinations for all Events. Syslog should be set for all, set email and SNMP
notifications for each as appropriate for your organization

```text
Next, navigate to Policies > Actions > Alerts > Advanced Malware Protection Alerts
```

• At a minimum, set your created Syslog server as a target
• Set email and SNMP alert destinations as appropriate to your organization
• Set destinations for all Events. Syslog should be set for all, set email and SNMP
notifications for each as appropriate for your organization

## 1.4.2.2 Configure Central Logging for FMC Managed Devices (Automated)

Level: L1

```text
- Navigate to devices / platform settings
- Edit or create a Platform Settings Policy
- Under Syslog, make the following configuration changes:
- Set "Enable Logging"
- If applicable, set "Enable Logging on failover standby unit"
- Under "VPN Logging Settings", enable "Enable Logging to FMC", and set a logging level of "Informational"
- Under "Logging Destinations" set the logging destination to "Syslog Servers" in lower security environments.
- Understand that this setting sends the logs in clear text, so ensure that you secure the path between the logging devices and the syslog server
- Under "Syslog Servers" set the server(s) IP addresses, Protocol and Port to match your syslog server.
- Under "Reachable By", set the appropriate interface that should send syslog logs.
```

## 1.4.2.3 Monitor for Clock Drift within the Firepower Infrastructure (Automated)

Level: L1

```text
- Navigate to System (Gear Icon) > Health > Policy
- Create a Policy or Edit the existing Policy
- Choose "Time Synchronization Status"
- Choose "Enabled"
- Save the Policy change, this applies the change to the FMC server
- Deploy the policy to Deploy this change to all managed devices.
```

## 1.4.2.4 Set FMC Time Synchronization to Multiple Reliable NTP Source(s) (Automated)

Level: L1

```text
- Navigate to: System (Gear Icon) > Configuration > Time Synchronization
- Set "Serve Time via NTP" to "Enabled"
- Configure "Set My Clock" to "Via NTP"
- Ensure that multiple independent NTP sources are in the NTP Server List in this window
- Depending on your organization, your policy may be to use internal NTP Servers, external NTP Servers or some mix of the two.
```

## 1.4.2.5 Set Firepower Sensor / Devices to Synchronize time to FMC (Automated)

Level: L1

```text
Navigate to Devices > Platform Settings
Edit or create a Platform Settings Policy
Under Time Synchronization, Change "Set My Clock" to "Via NTP from Management Center"
Save this change
Select "Policy Assignments" (top right of the page)
Ensure that the appropriate devices are in the "Selected Devices" column for this Policy.
Repeat for all managed devices if multiple policies are required to cover all devices.
Again, save your change
Deploy to apply the change to all devices
```

## 1.4.2.6 Configure Audit Logging to be Sent to Syslog (Automated)

Level: L1

```text
- Navigate to System (Gear Icon) > Configuration > Audit Log
- Set "Send Audit Log to Syslog" to enabled
- Set the "Host" field to the correct Syslog Host
- Set the "Severity" value to "INFO" (the default value)
```

## 1.4.3.1 If SNMP is configured, ensure that SNMP v3 only is used to Manage your FMC Server (Manual)

Level: L1

```text
- Navigate to System (Gear Icon) / SNMP
- Set the SNMP Version to "Version 3"
- Choose "Add User"
- Configure SNMPv3 Users such that:
- If applicable, set the "Encryption Password Type" is set to "Encrypted"
- If applicable, set the "Auth Algorithm Type" to SHA or SHA256
- If applicable, set the "Encryption Type" to AES256
- Save your changes
```

## 1.4.3.2 If SNMP is configured, ensure that SNMP v3 only is used to Manage your Firepower Managed Devices (Manual)

Level: L1

```text
- Navigate to devices / platform settings
- Edit or create a Platform Settings Policy
- Under "SNMP", ensure that "Enable SNMP Servers" is enabled
- Ensure that the "Read Community String" field is empty
- Under "Users" configure the Username
- If applicable, set the "Encryption Password Type" is set to "Encrypted"
- If applicable, set the "Auth Algorithm Type" to SHA or SHA256
- If applicable, set the "Encryption Type" to AES256
- Under the "Hosts" tab:
- Set the IP address of your SNMP Server
- Set the SNMP Version to 3
- Set the Username that was configured above
- Set polling hosts with a permission of "Poll"
- Set logging hosts with a permission of "Trap"
- Set the interface that will be allowed to send or receive SNMPv3 requests - Under "Policy Assignments" (upper right of this display), ensure that the "Selected Devices" column contains all applicable devices for this policy.
- Ensure that all managed devices are governed by a Platform Settings Policy as described above.
```

• Save your changes

## 1.5.1.1 Run Scheduled Nmap Scans (Manual)

Level: L2

```text
- Navigate to Policies > Network Discovery > Actions > Scanners
- Choose "Add Nmap Instance"
- Give your scanner a meaningful name
- The scan defaults are generally reasonable, but can be adjusted in any way that optimizes the scan duration and impact for your environment.  The important thing is that the scan occurs.
- Press Save
- Navigate to Policies > Network Discovery > Actions > Scanners > Targets
- Choose "Create Scan Target"
- Give the target a meaningful name
- In the IP Range, add all target subnets.  Be sure to limit this scope such that the scan will complete in a reasonable time.
- In the "Ports" field, the default port range is 1-1024.  This is a good default for an initial scan, but should be expanded to include all ports once you have a better gauge of  the scan times and impacts.
- After the first test scans are complete, this field should be changed to 1-65535.  However this is not a good range for the initial scan(s).
- Under System > Tools > Scheduling
- Select "Add Task"
- Choose "Nmap Scan"
- Give the Nmap Scan a meaningful name
- Choose "Recurring"
- Repeat every "1" days
- Run during production hours, the goal being to discover all servers and workstations, not just the ones on the network during off hours
- For the Target, choose the one that is defined above
- For the "Remediation", choose the Nmap Scanner instance that is defined above
- Press "Save"
```

## 1.6.1 Set Database Retention Policies (Manual)

Level: L1

```text
System > Configuration > Database
```

These values are often set to values that don't reflect day-to-day working environments
for many organizations.
In many environments, these settings can be adjusted down as these event volumes
are usually lower:
• Health Event Database
• Audit Event Database
• White List Violation History Database
• Remediation Status Event Database
If no VPN is configured (such as in a FirePower Services installation) then that
database is not needed at all. Similarly, if a feature is not licensed (for instance the
Malware license, which uses the Malware and File databases), those databases can be
reduced or zero'd out (note that the minimum value for the Malware Events Database is
10,000, even in the absence of a license)
In a storage constrained setting (such as when using the Virtual FMC), these settings
can often also be considered for reduction:
• Intrusion Event Database
• Malware Event Database
After reductions are completed, the Connection Database and Connection Summary
Database will often be increased.
The goal is usually to have each event Database hold roughly the same time-period of
events. In most environments, it is desired to have a longer retention of "catastrophic"
events such as those stored in the Intrusion or Malware databases than "operational"
events such as those in the Connection database. However, the Connection database
is the one most often referenced to troubleshoot rule issues or monitor behaviours, so in
most environments at least 1-4 weeks is desired in that database.
This makes for an interesting "tightrope" of configurations that can take an extended
period of time to optimize for many organizations.

## 2.1.1 Access Policy Default Logging (Manual)

Level: L1

In the GUI

```text
Device > Platform Setting > Threat Defense Policy > Syslog > Logging Destinations
```

## 2.1.2 Create an outbound SSL Policy (Manual)

Level: L1

• Verify that you have a written policy that permits decryption that has been
communicated to the people that are affected by that policy.
• Navigate to Policies \> SSL
• Create rules to define what is exempted from decryption. At a minimum the site
categories: "Finance", "Government and Law", "Health and Medicine" should
have a "do not decrypt" action assigned to them
• Assess other "Decrypt - Resign" and "Do not Decrypt" assignments for
compliance to your policy
• Verify that any sites assigned a "Do not decrypt" action for performance or
operational reasons still fall within the parameters of your policy
• In most rulesets, there will be a "default" rule at the bottom of the list, which will
either decrypt all other sites, or exempt all other sites from decryption.
• Verify that your SSL Policy is assigned in the Access Policy (Policies \> Access
Control \> \<Your Access Policy\> \> SSL Policy)

## 2.1.3 Intrusion prevention policy (Automated)

Level: L2

```text
Policies > Access Control > Intrusion
```

Create Policy using a minimum of the Base Policy.

## 2.1.4 Enable TLS server identity discovery (Automated)

Level: L1

```text
Policies > Access Control > Advanced
```

Check TLS Server Identity Discovery

## 2.1.5 Access Policy File Policy (Manual)

Level: L1

• Verify that your organization has a written and approved policy that has been
communicated to the people affected by that policy.
• Navigate to Policies \> Malware and File
• Edit or Create your file policy
• Verify that your file policy implements the written policy as closely as possible.
• Apply this file policy to all "Permit" rules in the Access Control Policy (Policies \>
Access Control)

## 2.1.6 Decrypt traffic (Automated)

Level: L2

```text
Policy > SSL Decryption > enable SSL Decryption.
```

After you enable SSL decryption

```text
Policy > SSL Decryption > configure default action for policy.
```

## 2.1.7 Access Policy - URL Filtering (Manual)

Level: L1

• Verify that a written policy is in place to restrict access to internet sites by
category.
• Navigate to Policies \> Access Control.
• Edit the Access Control Policy
• Create one or more "block by category" rules, with blocked categories in
compliance with the written policy.

## 2.1.8 Enable secure VPN anyconnect tunnelling protocols (Manual)

Level: L1

Follow Cisco's Guidance

```text
https://www.cisco.com/c/en/us/support/docs/security-vpn/secure-socket-layer-ssl/217040-configure-ssl-anyconnect-management-vpn.html#anc0
```

## 2.1.9 Enable secure Site to Site VPN tunnelling protocols (Manual)

Level: L1

Follow Cisco's Guidance

```text
https://www.cisco.com/c/en/us/support/docs/security-vpn/ipsec-negotiation-ike-protocols/215470-site-to-site-vpn-configuration-on-ftd-ma.html#toc-hId--1324915693
```

## 2.1.10 Access Policy Application Settings should be set (Manual)

Level: L1

For each Access Policy Rule:
• Choose "Edit"
• Choose the "Applications" tab for that rule
• Select all applications that are applicable for that rule
Note that if any application other than "Any" is selected, then the application list must be
complete, or some desired traffic will be blocked (or undesired traffic will be permitted).
This means that this is often an iterative process.
A common method is to have a rule with the Application list implemented, then follow
that rule with an identical one, but with "Any" selected for the application field. This
second rule will log differently - with a higher severity or to a different log server, so that
as the second rule triggers, exceptions are easily seen and the first rule can be
adjusted. After some period of time the second rule will no longer trigger and will be
deleted.

## 3.1.1 Secure the Network Time Protocol Server (Manual)

Level: L1

```text
Devices > Platform Settings > Time Synchronization >
**_Configure one of the following clock options:_**
**Via NTP from Defense Center—(Default)**. The managed device gets time from the NTP servers you configured for the management center (except for authenticated NTP servers) and synchronizes time with those servers directly. However, if any of the following are true, the managed device synchronizes time from the management center:
The management center’s NTP servers are not reachable by the device.
The management center has no unauthenticated servers.
**Via NTP from**—If your management center is using NTP servers on the network, select this option and enter the fully-qualified DNS name (such as ntp.example.com), or IPv4 or IPv6 address, of the same NTP servers you specified in System > Configuration > Time Synchronization. If the NTP servers are not reachable, the management center acts as an NTP server.
```

## 3.1.2 Secure the Domain Name System (DNS) (Manual)

Level: L1

```text
Devices > Platform Settings > DNS > DNS Settings >
Check Enable DNS name resolution by device
Configure the DNS Server Groups
```

## 3.2.1 Disable fragment reassembly (Automated)

Level: L2

```text
Devices > Platform Settings > create an FTD policy > Fragment Settings > set Chain (Packet) to ‘1’ > Save and Deploy
```

## 3.2.2 Block older SSL and TLS versions (Automated)

Level: L1

```text
Policies > Access Control > SSL
1. Click add rule
2. In the _Name_ field enter a name for the rule
3. From the _Action_ list select **Block** or **Block with reset**
4. Click _Version_
5. Select older versions of TLS
6. Save Rule
```

Because this is a specific rule, order it earlier in your policy than more general rules
such as application-matching rules.

## 3.3 Configure default action to Block (Automated)

Level: L1

```text
In the GUI
Policies > Access Control > in the Default Action dropdown at the bottom, select Block > select the At Beginning and End of Connection radio button > OK
In the API
HTTP PUT /policy/accesspolicies/{objId}
{
    "name": "NGFW-Access-Policy",
    "version": "<version>",
    "defaultAction": {
      "action": "DENY",
      "eventLogAction": "LOG_BOTH",
      "type": "accessdefaultaction"
    },
    "type": "accesspolicy"
  }
```
