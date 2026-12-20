# Remediation steps - CIS Microsoft Intune MDM Service Desktop & Mobile STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 MSIN-25-000030 Microsoft Intune service must initiate a session lock after a 15-minute period of inactivity. (Manual)

Level: CAT II

Sign in to portal.office365.com (or .us if the user is a GCCH or DOD tenant).
1. Navigate to Admin \>\> Settings \>\> Org Settings \>\> Security and Privacy (tab on
top of page) \>\> Idle Session Timeout.
2. Select the check box to enable "Turn on to set the period of inactivity".
3. Select custom option, then enter "15".
4. Select "Save".

## 1.2 MSIN-25-000370 Microsoft Intune service must be configured to transfer Intune logs to another server for storage, analysis, and reporting at least every seven days. (Manual)

Level: CAT II

There are many methods for off-loading Intune logs, including downloading to a third-
party log management server and sending logs to Azure Storage, Event Hubs, or Log
Analytics, which are all part of Diagnostics Settings in Intune. Procedures will vary
depending on which log management process is used at the site.
If the site is sending logs to Azure Monitor, follow the setup procedures found here:
https://learn.microsoft.com/en-us/mem/intune-service/fundamentals/review-logs-using-
azure-monitor
1. Sign in to the Microsoft Intune admin center.
2. Select Reports \>\> Diagnostics settings. The first time opening it, turn it on.
Otherwise, add a setting.
If the Azure subscription is not shown, navigate to the top right corner, select the
signed in account, and choose "Switch directory". Enter the Azure subscription
account, if necessary.
3. Enter the following properties:
• Name: Enter a name for the diagnostic settings. This setting includes all the
properties entered. For example, enter Route audit logs to storage account.
• Archive to a storage account: Saves the log data to an Azure Storage account.
To save or archive the data, choose this option, then select "Configure". Choose
an existing storage account from the list, then click "OK".
• Stream to an event hub: Streams the logs to Azure Event Hubs. To have
analytics on log data using SIEM tools such as Splunk and QRadar, choose this
option, then select "Configure". Choose an existing Event Hubs namespace and
policy from the list, then click "OK".
• Send to Log Analytics: Sends the data to Azure Log Analytics. To use
visualizations, monitoring and alerting for logs, choose this option, then select
"Configure". Create a new workspace and enter the workspace details or choose
an existing workspace from the list, then click "OK".
• LOG \> AuditLogs: Choose this option to send the Intune audit logs to the storage
account, Event Hubs, or Log Analytics. The audit logs show the history of every
task that generates a change in Intune, including who did it and when. For more
information, go to IntuneAuditLogs.
Note: If using a storage account, enter how many days to keep the data
(retention). To keep data forever, set Retention (days) to "0".
• LOG \> OperationalLogs: Operational logs show the success or failure of users
and devices that enroll in Intune, and details on noncompliant devices. Choose
this option to send the enrollment logs to the storage account, Event Hubs, or
Log Analytics. For more information, go to IntuneOperationalLogs.
To use a storage account, enter how many days to keep the data (retention). To
keep data forever, set Retention (days) to "0".
• LOG \> DeviceComplianceOrg: Device compliance organizational logs show the
organizational report for Device Compliance in Intune and details of
noncompliant devices. Choose this option to send the compliance logs to the
storage account, Event Hubs, or Log Analytics. For more information, go to
IntuneDeviceComplianceOrg.
To use a storage account, enter how many days to keep the data (retention). To
keep data forever, set Retention (days) to "0".
• LOG \> IntuneDevices: The Intune Device log shows device inventory and status
information for Intune enrolled and managed devices. Choose this option to send
the IntuneDevices logs to your storage account, Event Hubs, or Log Analytics.
For more reference information, go to IntuneDevices.
Note: To use a storage account, enter how many days to keep the data
(retention). To keep data forever, set Retention (days) to "0".
4. Save the changes. The setting is shown in the list. Once the settings are created,
settings can be changed by selecting Edit setting \>\> Save.
