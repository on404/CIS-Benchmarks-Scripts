# Remediation steps - CIS VMware vSphere 8.0 ESXi STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 ESXI-80-000005 The ESXi host must enforce the limit of three consecutive invalid logon attempts by a user. (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Advanced System Settings.
Click "Edit". Select the "Security.AccountLockFailures" value and configure it to "3".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VMHost | Get-AdvancedSetting -Name Security.AccountLockFailures | Set-
AdvancedSetting -Value 3

## 1.2 ESXI-80-000006 The ESXi host must display the Standard Mandatory DOD Notice and Consent Banner before granting access to the system via the Direct Console User Interface (DCUI). (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Advanced System Settings.
Click "Edit". Select the "Annotations.WelcomeMessage" value and set it to the following.
Click "OK".
{bgcolor:black} {/color}{align:left}{bgcolor:black}{color:yellow}{hostname} ,
{ip}{/color}{/bgcolor}{/align}
{bgcolor:black} {/color}{align:left}{bgcolor:black}{color:yellow}{esxproduct}
{esxversion}{/color}{/bgcolor}{/align}
{bgcolor:black} {/color}{align:left}{bgcolor:black}{color:yellow}{memory}
RAM{/color}{/bgcolor}{/align}
{bgcolor:black} {/color}{align:left}{bgcolor:black}{color:white} {/color}{/bgcolor}{/align}
{bgcolor:black} {/color}{align:left}{bgcolor:yellow}{color:black} {/color}{/bgcolor}{/align}
{bgcolor:black} {/color}{align:left}{bgcolor:yellow}{color:black} You are accessing a U.S.
Government (USG) Information System (IS) that is provided for USG-authorized use
only. By {/color}{/bgcolor}{/align}
{bgcolor:black} {/color}{align:left}{bgcolor:yellow}{color:black} using this IS (which
includes any device attached to this IS), you consent to the following conditions:
{/color}{/bgcolor}{/align}
{bgcolor:black} {/color}{align:left}{bgcolor:yellow}{color:black} {/color}{/bgcolor}{/align}
{bgcolor:black} {/color}{align:left}{bgcolor:yellow}{color:black} - The USG routinely
intercepts and monitors communications on this IS for purposes including, but not
limited {/color}{/bgcolor}{/align}
{bgcolor:black} {/color}{align:left}{bgcolor:yellow}{color:black} to, penetration testing,
COMSEC monitoring, network operations and defense, personnel misconduct (PM), law
{/color}{/bgcolor}{/align}
{bgcolor:black} {/color}{align:left}{bgcolor:yellow}{color:black} enforcement (LE), and
counterintelligence (CI) investigations. {/color}{/bgcolor}{/align}
{bgcolor:black} {/color}{align:left}{bgcolor:yellow}{color:black} {/color}{/bgcolor}{/align}
{bgcolor:black} {/color}{align:left}{bgcolor:yellow}{color:black} - At any time, the USG
may inspect and seize data stored on this IS. {/color}{/bgcolor}{/align}
{bgcolor:black} {/color}{align:left}{bgcolor:yellow}{color:black} {/color}{/bgcolor}{/align}
{bgcolor:black} {/color}{align:left}{bgcolor:yellow}{color:black} - Communications using,
or data stored on, this IS are not private, are subject to routine monitoring,
{/color}{/bgcolor}{/align}
{bgcolor:black} {/color}{align:left}{bgcolor:yellow}{color:black} interception, and search,
and may be disclosed or used for any USG-authorized purpose. {/color}{/bgcolor}{/align}
{bgcolor:black} {/color}{align:left}{bgcolor:yellow}{color:black} {/color}{/bgcolor}{/align}
{bgcolor:black} {/color}{align:left}{bgcolor:yellow}{color:black} - This IS includes security
measures (e.g., authentication and access controls) to protect USG interests--not
{/color}{/bgcolor}{/align}
{bgcolor:black} {/color}{align:left}{bgcolor:yellow}{color:black} for your personal benefit
or privacy. {/color}{/bgcolor}{/align}
{bgcolor:black} {/color}{align:left}{bgcolor:yellow}{color:black} {/color}{/bgcolor}{/align}
{bgcolor:black} {/color}{align:left}{bgcolor:yellow}{color:black} - Notwithstanding the
above, using this IS does not constitute consent to PM, LE or CI investigative searching
{/color}{/bgcolor}{/align}
{bgcolor:black} {/color}{align:left}{bgcolor:yellow}{color:black} or monitoring of the
content of privileged communications, or work product, related to personal
representation {/color}{/bgcolor}{/align}
{bgcolor:black} {/color}{align:left}{bgcolor:yellow}{color:black} or services by attorneys,
psychotherapists, or clergy, and their assistants. Such communications and work
{/color}{/bgcolor}{/align}
{bgcolor:black} {/color}{align:left}{bgcolor:yellow}{color:black} product are private and
confidential. See User Agreement for details. {/color}{/bgcolor}{/align}
{bgcolor:black} {/color}{align:left}{bgcolor:yellow}{color:black} {/color}{/bgcolor}{/align}
{bgcolor:black} {/color}{bgcolor:dark-grey}{color:black} {/color}{/bgcolor}
{bgcolor:black} {/color}{bgcolor:dark-grey}{color:black} {/color}{/bgcolor}
{bgcolor:black} {/color}{bgcolor:dark-grey}{color:black} {/color}{/bgcolor}
{bgcolor:black} {/color}{bgcolor:dark-grey}{color:black} {/color}{/bgcolor}
{bgcolor:black} {/color}{bgcolor:dark-grey}{color:black} {/color}{/bgcolor}
{bgcolor:black} {/color}{bgcolor:dark-grey}{color:black} {/color}{/bgcolor}
{bgcolor:black} {/color}{bgcolor:dark-grey}{color:black} {/color}{/bgcolor}
{bgcolor:black} {/color}{bgcolor:dark-grey}{color:black} {/color}{/bgcolor}
{bgcolor:black} {/color}{bgcolor:dark-grey}{color:black} {/color}{/bgcolor}
{bgcolor:black} {/color}{bgcolor:dark-grey}{color:black} {/color}{/bgcolor}
{bgcolor:black} {/color}{bgcolor:dark-grey}{color:black} {/color}{/bgcolor}
{bgcolor:black} {/color}{bgcolor:dark-grey}{color:black} {/color}{/bgcolor}
{bgcolor:black} {/color}{bgcolor:dark-grey}{color:black} {/color}{/bgcolor}
{bgcolor:black} {/color}{bgcolor:dark-grey}{color:black} {/color}{/bgcolor}
{bgcolor:black} {/color}{bgcolor:dark-grey}{color:black} {/color}{/bgcolor}
{bgcolor:black} {/color}{bgcolor:dark-grey}{color:black} {/color}{/bgcolor}
{bgcolor:black} {/color}{bgcolor:dark-grey}{color:black} {/color}{/bgcolor}
{bgcolor:black} {/color}{align:left}{bgcolor:dark-grey}{color:white} \<F2\> Accept
Conditions and Customize System / View Logs{/align}{align:right}\<F12\> Accept
Conditions and Shut Down/Restart {bgcolor:black} {/color}{/color}{/bgcolor}{/align}
{bgcolor:black} {/color}{bgcolor:dark-grey}{color:black} {/color}{/bgcolor}
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VMHost | Get-AdvancedSetting -Name Annotations.WelcomeMessage | Set-
AdvancedSetting -Value "\<Banner text above\>"

## 1.3 ESXI-80-000008 The ESXi host must enable lockdown mode. (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Security Profile \>\> Lockdown Mode.
Click edit and select either the "Normal" or "Strict" radio buttons.
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
commands:
$level = "lockdownNormal" OR "lockdownStrict"
$vmhost = Get-VMHost -Name | Get-View
$lockdown = Get-View $vmhost.ConfigManager.HostAccessManager
$lockdown.ChangeLockdownMode($level)
Note: In strict lockdown mode, the Direct Console User Interface (DCUI) service is
stopped. If the connection to vCenter Server is lost and the vSphere Client is no longer
available, the ESXi host becomes inaccessible.

## 1.4 ESXI-80-000010 The ESXi host client must be configured with an idle session timeout. (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Advanced System Settings.
Click "Edit". Select the "UserVars.HostClientSessionTimeout" value and configure it to
"900".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VMHost | Get-AdvancedSetting -Name UserVars.HostClientSessionTimeout | Set-
AdvancedSetting -Value "900"

## 1.5 ESXI-80-000014 The ESXi host Secure Shell (SSH) daemon must use FIPS 140-2 validated cryptographic modules to protect the confidentiality of remote access sessions. (Manual)

Level: CAT I

From an ESXi shell, run the following command:
esxcli system security fips140 ssh set -e true
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
commands:
$esxcli = Get-EsxCli -v2
$arguments = $esxcli.system.security.fips140.ssh.set.CreateArgs()
$arguments.enable = $true
$esxcli.system.security.fips140.ssh.set.Invoke($arguments)

## 1.6 ESXI-80-000015 The ESXi must produce audit records containing information to establish what type of events occurred. (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Advanced System Settings.
Click "Edit". Select the "Config.HostAgent.log.level" value and configure it to "info".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VMHost | Get-AdvancedSetting -Name Config.HostAgent.log.level | Set-
AdvancedSetting -Value "info"

## 1.7 ESXI-80-000035 The ESXi host must enforce password complexity by configuring a password quality policy. (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Advanced System Settings.
Click "Edit". Select the "Security.PasswordQualityControl" value and configure it to
"similar=deny retry=3 min=disabled,disabled,disabled,disabled,15".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VMHost | Get-AdvancedSetting -Name Security.PasswordQualityControl | Set-
AdvancedSetting -Value "similar=deny retry=3
min=disabled,disabled,disabled,disabled,15"

## 1.8 ESXI-80-000043 The ESXi host must prohibit password reuse for a minimum of five generations. (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Advanced System Settings.
Click "Edit". Select the "Security.PasswordHistory" value and configure it to "5".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VMHost | Get-AdvancedSetting -Name Security.PasswordHistory | Set-
AdvancedSetting -Value 5

## 1.9 ESXI-80-000047 The ESXi host must be configured to disable nonessential capabilities by disabling the Managed Object Browser (MOB). (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Advanced System Settings.
Click "Edit". Select the "Config.HostAgent.plugins.solo.enableMob" value and configure
it to "false".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VMHost | Get-AdvancedSetting -Name Config.HostAgent.plugins.solo.enableMob |
Set-AdvancedSetting -Value false

## 1.10 ESXI-80-000049 The ESXi host must uniquely identify and must authenticate organizational users by using Active Directory. (Manual)

Level: CAT III

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Authentication Services.
Click "Join Domain..." and enter the AD domain to join.
Select the "Using credentials" radio button and enter the credentials of an account with
permissions to join machines to AD (use UPN naming "user@domain"). Click "OK".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VMHost | Get-VMHostAuthentication | Set-VMHostAuthentication -JoinDomain -
Domain "domain name" -User "username" -Password "password"
If any local user accounts are present besides root and service accounts, delete them
by going to Host UI \>\> Manage \>\> Security & Users \>\> Users.

## 1.11 ESXI-80-000052 The ESXi host Secure Shell (SSH) daemon must ignore .rhosts files. (Manual)

Level: CAT II

From an ESXi shell, run the following command:
esxcli system ssh server config set -k ignorerhosts -v yes
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
commands:
$esxcli = Get-EsxCli -v2
$arguments = $esxcli.system.ssh.server.config.set.CreateArgs()
$arguments.keyword = 'ignorerhosts'
$arguments.value = 'yes'
$esxcli.system.ssh.server.config.set.Invoke($arguments)

## 1.12 ESXI-80-000068 The ESXi host must set a timeout to automatically end idle shell sessions after fifteen minutes. (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Advanced System Settings.
Click "Edit". Select the "UserVars.ESXiShellInteractiveTimeOut" value and configure it
to "900".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VMHost | Get-AdvancedSetting -Name UserVars.ESXiShellInteractiveTimeOut |
Set-AdvancedSetting -Value 900

## 1.13 ESXI-80-000085 The ESXi host must implement Secure Boot enforcement. (Manual)

Level: CAT II

This setting cannot be configured until Secure Boot is properly enabled in the servers
firmware.
From an ESXi shell, run the following commands:
esxcli system settings encryption set --require-secure-boot=true
/sbin/auto-backup.sh
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
commands:
$esxcli = Get-EsxCli -v2
$arguments = $esxcli.system.settings.encryption.set.CreateArgs()
$arguments.requiresecureboot = $true
$esxcli.system.settings.encryption.set.Invoke($arguments)
Evacuate the host and gracefully reboot for changes to take effect.

## 1.14 ESXI-80-000094 The ESXi host must enable Secure Boot. (Manual)

Level: CAT II

From an ESXi shell, run the following command:
/usr/lib/vmware/secureboot/bin/secureBoot.py -c
If the output indicates that Secure Boot cannot be enabled, correct the discrepancies
and try again.
Once all discrepancies are resolved, the server ESXi is installed on can be updated to
enable Secure Boot in the firmware.
To enable Secure Boot in the server's firmware, follow the instructions for the specific
manufacturer.

## 1.15 ESXI-80-000111 The ESXi host must enforce an unlock timeout of 15 minutes after a user account is locked out. (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Advanced System Settings.
Click "Edit". Select the "Security.AccountUnlockTime" value and configure it to "900".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VMHost | Get-AdvancedSetting -Name Security.AccountUnlockTime | Set-
AdvancedSetting -Value 900

## 1.16 ESXI-80-000113 The ESXi host must allocate audit record storage capacity to store at least one week's worth of audit records. (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Advanced System Settings.
Click "Edit". Select the "Syslog.global.auditRecord.storageCapacity" value and configure
it to "100".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VMHost | Get-AdvancedSetting -Name Syslog.global.auditRecord.storageCapacity
| Set-AdvancedSetting -Value 100

## 1.17 ESXI-80-000114 The ESXi host must offload logs via syslog. (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Advanced System Settings.
Click "Edit". Select the "Syslog.global.logHost" value and configure it to a site-specific
syslog server.
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VMHost | Get-AdvancedSetting -Name Syslog.global.logHost | Set-
AdvancedSetting -Value "enter site specific servers"

## 1.18 ESXI-80-000133 The ESXi Image Profile and vSphere Installation Bundle (VIB) acceptance level must be verified. (Manual)

Level: CAT I

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Security Profile.
Under "Host Image Profile Acceptance Level", click "Edit".
Using the drop-down selection, set the acceptance level as "VMwareCertified",
"VMwareAccepted", or "PartnerSupported". The default is "PartnerSupported".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
commands:
$esxcli = Get-EsxCli -v2
$arguments = $esxcli.software.acceptance.set.CreateArgs()
$arguments.level = "PartnerSupported"
$esxcli.software.acceptance.set.Invoke($arguments)
Note: "VMwareCertified" or "VMwareAccepted" may be substituted for
"PartnerSupported", depending on local requirements. These are case sensitive.

## 1.19 ESXI-80-000124 The ESXi host must synchronize internal information system clocks to an authoritative time source. (Manual)

Level: CAT II

To configure NTP, perform the following:
From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Time Configuration.
Click "Add Service" and select "Network Time Protocol".
Enter or update the NTP servers listed with a comma-separated list of authoritative time
servers. Click "OK".
From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Services.
Select the "NTP Daemon" service and click "Edit Startup Policy".
Select "Start and stop with host". Click "OK".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
commands:
$NTPServers = "ntpserver1","ntpserver2"
Get-VMHost | Add-VMHostNTPServer $NTPServers
Get-VMHost | Get-VMHostService | Where {$.Label -eq "NTP Daemon"} | Set-
VMHostService -Policy On
Get-VMHost | Get-VMHostService | Where {$.Label -eq "NTP Daemon"} | Start-
VMHostService
To configure PTP, perform the following:
From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Time Configuration.
Click "Add Service" and select "Precision Time Protocol".
Select the network adapter that can receive the PTP traffic.
If NTP servers are available, select "Enable fallback" and enter or update the NTP
servers listed with a comma separate list of authoritative time servers. Click "OK".
From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Services.
Select the "PTP Daemon" service and click "Edit Startup Policy".
Select "Start and stop with host". Click "OK".

## 1.20 ESXI-80-000145 The ESXi host must enable bidirectional Challenge-Handshake Authentication Protocol (CHAP) authentication for Internet Small Computer Systems Interface (iSCSI) traffic. (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> Storage \>\> Storage Adapters.
Select the iSCSI adapter \>\> Properties \>\> Authentication.
Click "Edit...". Set "Authentication Method" to "Use bidirectional CHAP" and enter a
unique secret for each traffic flow direction.
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VMHost | Get-VMHostHba | Where {$_.Type -eq "iscsi"} | Set-VMHostHba -
ChapType Required -ChapName "chapname" -ChapPassword "password" -
MutualChapEnabled $true -MutualChapName "mutualchapname" -
MutualChapPassword "mutualpassword"

## 1.21 ESXI-80-000160 The ESXi host must protect the confidentiality and integrity of transmitted information by isolating vMotion traffic. (Manual)

Level: CAT II

Configuration of the vMotion VMkernel will be unique to each environment.
For example, to modify the IP address and VLAN information to the correct network on
a distributed switch, do the following:
From the vSphere Client, go to Networking.
Select a distributed switch \>\> Select a port group \>\> Configure \>\> Settings \>\>
Properties.
Click "Edit" and select VLAN.
Change the "VLAN Type" to "VLAN" and change the "VLAN ID" to a network allocated
and dedicated to vMotion traffic exclusively. Click "OK".

## 1.22 ESXI-80-000187 The ESXi host Secure Shell (SSH) daemon must be configured to only use FIPS 140-2 validated ciphers. (Manual)

Level: CAT II

From an ESXi shell, run the following command:
esxcli system ssh server config set -k ciphers -v aes256-gcm@openssh.com,aes128-
gcm@openssh.com,aes256-ctr,aes192-ctr,aes128-ctr
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
commands:
$esxcli = Get-EsxCli -v2
$arguments = $esxcli.system.ssh.server.config.set.CreateArgs()
$arguments.keyword = 'ciphers'
$arguments.value = 'aes256-gcm@openssh.com,aes128-gcm@openssh.com,aes256-
ctr,aes192-ctr,aes128-ctr'
$esxcli.system.ssh.server.config.set.Invoke($arguments)

## 1.23 ESXI-80-000189 The ESXi host DCUI.Access list must be verified. (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Advanced System Settings.
Click "Edit". Select the "DCUI.Access" value and configure it to "root".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VMHost | Get-AdvancedSetting -Name DCUI.Access | Set-AdvancedSetting -Value
"root"

## 1.24 ESXI-80-000191 The ESXi host must display the Standard Mandatory DOD Notice and Consent Banner before granting access to the system via Secure Shell (SSH). (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Advanced System Settings.
Click "Edit". Select the "Config.Etc.issue" value and set it to the following:

```text
"You are accessing a U.S. Government (USG) Information System (IS) that is provided for USG-authorized use only. By using this IS (which includes any device attached to this IS), you consent to the following conditions: -The USG routinely intercepts and monitors communications on this IS for purposes including, but not limited to, penetration testing, COMSEC monitoring, network operations and defense, personnel misconduct (PM), law enforcement (LE), and counterintelligence (CI) investigations. -At any time, the USG may inspect and seize data stored on this IS. -Communications using, or data stored on, this IS are not private, are subject to routine monitoring, interception, and search, and may be disclosed or used for any USG-authorized purpose. -This IS includes security measures (e.g., authentication and access controls) to protect USG interests--not for your personal benefit or privacy. -Notwithstanding the above, using this IS does not constitute consent to PM, LE or CI investigative searching or monitoring of the content of privileged communications, or work product, related to personal representation or services by attorneys, psychotherapists, or clergy, and their assistants. Such communications and work product are private and confidential. See User Agreement for details."
```

or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VMHost | Get-AdvancedSetting -Name Config.Etc.issue | Set-AdvancedSetting -
Value "\<Banner text above\>"

## 1.25 ESXI-80-000192 The ESXi host Secure Shell (SSH) daemon must display the Standard Mandatory DOD Notice and Consent Banner before granting access to the system. (Manual)

Level: CAT II

From an ESXi shell, run the following command:
esxcli system ssh server config set -k banner -v /etc/issue
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
commands:
$esxcli = Get-EsxCli -v2
$arguments = $esxcli.system.ssh.server.config.set.CreateArgs()
$arguments.keyword = 'banner'
$arguments.value = '/etc/issue'
$esxcli.system.ssh.server.config.set.Invoke($arguments)

## 1.26 ESXI-80-000193 The ESXi host must be configured to disable nonessential capabilities by disabling Secure Shell (SSH). (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Services.
Under "Services", select the "SSH" service and click the "Stop" button.
Click the "Edit Startup policy..." button.
Select the "Start and stop manually" radio button.
Click "OK".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
commands:
Get-VMHost | Get-VMHostService | Where {$.Label -eq "SSH"} | Set-VMHostService -
Policy Off
Get-VMHost | Get-VMHostService | Where {$.Label -eq "SSH"} | Stop-VMHostService

## 1.27 ESXI-80-000194 The ESXi host must be configured to disable nonessential capabilities by disabling the ESXi shell. (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Services.
Under "Services", select the "ESXi Shell" service and click the "Stop" button.
Click the "Edit Startup policy..." button.
Select the "Start and stop manually" radio button.
Click "OK".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
commands:
Get-VMHost | Get-VMHostService | Where {$.Label -eq "ESXi Shell"} | Set-
VMHostService -Policy Off
Get-VMHost | Get-VMHostService | Where {$.Label -eq "ESXi Shell"} | Stop-
VMHostService

## 1.28 ESXI-80-000195 The ESXi host must automatically stop shell services after 10 minutes. (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Advanced System Settings.
Click "Edit". Select the "UserVars.ESXiShellTimeOut" value and configure it to "600".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VMHost | Get-AdvancedSetting -Name UserVars.ESXiShellTimeOut | Set-
AdvancedSetting -Value 600

## 1.29 ESXI-80-000196 The ESXi host must set a timeout to automatically end idle DCUI sessions after 10 minutes. (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Advanced System Settings.
Click "Edit". Select the "UserVars.DcuiTimeOut" value and configure it to "600".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VMHost | Get-AdvancedSetting -Name UserVars.DcuiTimeOut | Set-
AdvancedSetting -Value 600

## 1.30 ESXI-80-000198 The ESXi host must protect the confidentiality and integrity of transmitted information by isolating ESXi management traffic. (Manual)

Level: CAT II

Configuration of the management VMkernel will be unique to each environment.
For example, to modify the IP address and VLAN information to the correct network on
a distributed switch, do the following:
From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> Networking \>\> VMkernel adapters.
Select the Management VMkernel and click "Edit". On the Port properties tab, uncheck
all services except for "Management". Click "OK".
From the vSphere Client, go to Networking.
Select a distributed switch \>\> Select a port group \>\> Configure \>\> Settings \>\>
Properties.
Click "Edit" and select VLAN.
Change the "VLAN Type" to "VLAN" and change the "VLAN ID" to a network allocated
and dedicated to management traffic exclusively. Click "OK".

## 1.31 ESXI-80-000199 The ESXi host must protect the confidentiality and integrity of transmitted information by isolating IP-based storage traffic. (Manual)

Level: CAT II

Configuration of an IP-Based VMkernel will be unique to each environment.
From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> Networking \>\> VMkernel adapters.
Select the VMkernel used for IP-based storage and click "Edit". On the "Port" properties
tab, uncheck all services. Click "OK".
Note: For VMkernels used for vSAN leave the vSAN service enabled and uncheck all
others.
From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> Networking \>\> Virtual switches.
Find the port group that is dedicated to IP-based storage and click the '...' button next to
the name. Click "Edit Settings".
On the "Properties" tab, change the "VLAN ID" to one dedicated for IP-based storage
traffic. Click "OK".

## 1.32 ESXI-80-000201 The ESXi host lockdown mode exception users list must be verified. (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Security Profile.
Under "Lockdown Mode", click "Edit" and remove unnecessary users from the
Exception Users list.

## 1.33 ESXI-80-000202 The ESXi host Secure Shell (SSH) daemon must not allow host-based authentication. (Manual)

Level: CAT II

From an ESXi shell, run the following command:
esxcli system ssh server config set -k hostbasedauthentication -v no
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
commands:
$esxcli = Get-EsxCli -v2
$arguments = $esxcli.system.ssh.server.config.set.CreateArgs()
$arguments.keyword = 'hostbasedauthentication'
$arguments.value = 'no'
$esxcli.system.ssh.server.config.set.Invoke($arguments)

## 1.34 ESXI-80-000204 The ESXi host Secure Shell (SSH) daemon must not permit user environment settings. (Manual)

Level: CAT II

From an ESXi shell, run the following command:
esxcli system ssh server config set -k permituserenvironment -v no
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
commands:
$esxcli = Get-EsxCli -v2
$arguments = $esxcli.system.ssh.server.config.set.CreateArgs()
$arguments.keyword = 'permituserenvironment'
$arguments.value = 'no'
$esxcli.system.ssh.server.config.set.Invoke($arguments)

## 1.35 ESXI-80-000207 The ESXi host Secure Shell (SSH) daemon must be configured to not allow gateway ports. (Manual)

Level: CAT III

From an ESXi shell, run the following command:
esxcli system ssh server config set -k gatewayports -v no
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
commands:
$esxcli = Get-EsxCli -v2
$arguments = $esxcli.system.ssh.server.config.set.CreateArgs()
$arguments.keyword = 'gatewayports'
$arguments.value = 'no'
$esxcli.system.ssh.server.config.set.Invoke($arguments)

## 1.36 ESXI-80-000209 The ESXi host Secure Shell (SSH) daemon must not permit tunnels. (Manual)

Level: CAT II

From an ESXi shell, run the following command:
esxcli system ssh server config set -k permittunnel -v no
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
commands:
$esxcli = Get-EsxCli -v2
$arguments = $esxcli.system.ssh.server.config.set.CreateArgs()
$arguments.keyword = 'permittunnel'
$arguments.value = 'no'
$esxcli.system.ssh.server.config.set.Invoke($arguments)

## 1.37 ESXI-80-000210 The ESXi host Secure Shell (SSH) daemon must set a timeout count on idle sessions. (Manual)

Level: CAT III

From an ESXi shell, run the following command:
esxcli system ssh server config set -k clientalivecountmax -v 3
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
commands:
$esxcli = Get-EsxCli -v2
$arguments = $esxcli.system.ssh.server.config.set.CreateArgs()
$arguments.keyword = 'clientalivecountmax'
$arguments.value = '3'
$esxcli.system.ssh.server.config.set.Invoke($arguments)

## 1.38 ESXI-80-000211 The ESXi host Secure Shell (SSH) daemon must set a timeout interval on idle sessions. (Manual)

Level: CAT III

From an ESXi shell, run the following command:
esxcli system ssh server config set -k clientaliveinterval -v 200
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
commands:
$esxcli = Get-EsxCli -v2
$arguments = $esxcli.system.ssh.server.config.set.CreateArgs()
$arguments.keyword = 'clientaliveinterval'
$arguments.value = '200'
$esxcli.system.ssh.server.config.set.Invoke($arguments)

## 1.39 ESXI-80-000212 The ESXi host must disable Simple Network Management Protocol (SNMP) v1 and v2c. (Manual)

Level: CAT II

To disable SNMP from an ESXi shell, run the following command:
esxcli system snmp set -e no
or
From a PowerCLI command prompt while connected to the ESXi Host:
Get-VMHostSnmp | Set-VMHostSnmp -Enabled $false

## 1.40 ESXI-80-000213 The ESXi host must disable Inter-Virtual Machine (VM) Transparent Page Sharing. (Manual)

Level: CAT III

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Advanced System Settings.
Click "Edit". Select the "Mem.ShareForceSalting" value and set it to "2".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VMHost | Get-AdvancedSetting -Name Mem.ShareForceSalting | Set-
AdvancedSetting -Value 2

## 1.41 ESXI-80-000214 The ESXi host must configure the firewall to block network traffic by default. (Manual)

Level: CAT II

From an ESXi shell, run the following command:
esxcli network firewall set --default-action false --enabled true
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
commands:
$esxcli = Get-EsxCli -v2
$arguments = $esxcli.network.firewall.set.CreateArgs()
$arguments.enabled = $true
$arguments.defaultaction = $false
$esxcli.network.firewall.set.Invoke($arguments)

## 1.42 ESXI-80-000215 The ESXi host must enable Bridge Protocol Data Units (BPDU) filter on the host to prevent being locked out of physical switch ports with Portfast and BPDU Guard enabled. (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Advanced System Settings.
Click "Edit". Select the "Net.BlockGuestBPDU" value and configure it to "1".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VMHost | Get-AdvancedSetting -Name Net.BlockGuestBPDU | Set-
AdvancedSetting -Value 1

## 1.43 ESXI-80-000216 The ESXi host must configure virtual switch security policies to reject forged transmits. (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> Networking \>\> Virtual Switches.
On each standard switch, click "Edit" and select Security.
Set "Forged transmits" to "Reject". Click "OK".
For each port group, click the '...' button and select "Edit Settings" then Security.
Set "Forged transmits" to "Reject" and uncheck the "Override" box. Click "OK".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
commands:
Get-VirtualSwitch | Get-SecurityPolicy | Set-SecurityPolicy -ForgedTransmits $false
Get-VirtualPortGroup | Get-SecurityPolicy | Set-SecurityPolicy -
ForgedTransmitsInherited $true

## 1.44 ESXI-80-000217 The ESXi host must configure virtual switch security policies to reject Media Access Control (MAC) address changes. (Manual)

Level: CAT I

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> Networking \>\> Virtual Switches.
On each standard switch, click "Edit" and select Security.
Set "MAC Address Changes" to "Reject". Click "OK".
For each port group, click the '...' button and select "Edit Settings" then Security.
Set "MAC Address Changes" to "Reject" and uncheck the "Override" box. Click "OK".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
commands:
Get-VirtualSwitch | Get-SecurityPolicy | Set-SecurityPolicy -MacChanges $false
Get-VirtualPortGroup | Get-SecurityPolicy | Set-SecurityPolicy -MacChangesInherited
$true

## 1.45 ESXI-80-000218 The ESXi host must configure virtual switch security policies to reject promiscuous mode requests. (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> Networking \>\> Virtual Switches.
On each standard switch, click "Edit" and select Security.
Set "Promiscuous Mode" to "Reject". Click "OK".
For each port group, click the '...' button and select "Edit Settings" then Security.
Set "Promiscuous Mode" to "Reject" and uncheck the "Override" box. Click "OK".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
commands:
Get-VirtualSwitch | Get-SecurityPolicy | Set-SecurityPolicy -AllowPromiscuous $false
Get-VirtualPortGroup | Get-SecurityPolicy | Set-SecurityPolicy -
AllowPromiscuousInherited $true

## 1.46 ESXI-80-000219 The ESXi host must restrict use of the dvFilter network application programming interface (API). (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Advanced System Settings.
Click "Edit". Select the "Net.DVFilterBindIpAddress" value and remove any incorrect
addresses.
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VMHost | Get-AdvancedSetting -Name Net.DVFilterBindIpAddress | Set-
AdvancedSetting -Value ""

## 1.47 ESXI-80-000220 The ESXi host must restrict the use of Virtual Guest Tagging (VGT) on standard switches. (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> Networking \>\> Virtual Switches.
For each port group on a standard switch that is configured to a native VLAN, click the
'...' button next to the port group.
Click "Edit Settings". On the "Properties" tab, change the "VLAN ID" to an appropriate
VLAN ID. Click "OK".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VirtualPortGroup -Name "portgroup name" | Set-VirtualPortGroup -VLanId "New
VLAN"

## 1.48 ESXI-80-000221 The ESXi host must have all security patches and updates installed. (Manual)

Level: CAT I

ESXi can be patched in multiple ways, and this fix text does not cover all methods.
Manual patching when image profiles are not used:
• Download the latest "offline bundle" .zip update from vmware.com. Verify the
hash.
• Transfer the file to a datastore accessible by the ESXi host, local or remote.
• Put the ESXi host into maintenance mode.
• From an ESXi shell, run the following command:
esxcli software vib update -d
Manual patching when image profiles are used:
From an ESXi shell, run the following command:
esxcli software sources profile list -d /vmfs/volumes//
Note the available profiles. The organization will usually want the one ending in "-
standard".
esxcli software profile update -p -d /vmfs/volumes//
There will be little output during the update. Once complete, reboot the host for changes
to take effect.

## 1.49 ESXI-80-000222 The ESXi host must not suppress warnings that the local or remote shell sessions are enabled. (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Advanced System Settings.
Click "Edit". Select the "UserVars.SuppressShellWarning" value and configure it to "0".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VMHost | Get-AdvancedSetting -Name UserVars.SuppressShellWarning | Set-
AdvancedSetting -Value 0

## 1.50 ESXI-80-000223 The ESXi host must not suppress warnings about unmitigated hyperthreading vulnerabilities. (Manual)

Level: CAT II

From the vSphere Client go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Advanced System Settings.
Click "Edit". Select the "UserVars.SuppressHyperthreadWarning" value and configure it
to "0".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VMHost | Get-AdvancedSetting -Name UserVars.SuppressHyperthreadWarning |
Set-AdvancedSetting -Value 0

## 1.51 ESXI-80-000224 The ESXi host must verify certificates for SSL syslog endpoints. (Manual)

Level: CAT II

To configure SSL syslog endpoint certificate checking, it must be turned on and the
trusted certificate chain must be added to ESXi's trusted store.
From the vSphere Client go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Advanced System Settings.
Click "Edit". Select the "Syslog.global.certificate.checkSSLCerts" value and configure it
to "true".
Copy the PEM formatted trusted CA certificate so that is accessible to the host and
append the contents to /etc/vmware/ssl/castore.pem by running the following command:
\<path/to/cacert\> \>\> /etc/vmware/ssl/castore.pem
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
commands:
Get-VMHost | Get-AdvancedSetting -Name Syslog.global.certificate.checkSSLCerts |
Set-AdvancedSetting -Value "true"
Copy the PEM formatted trusted CA certificate so that is accessible to the host.
$esxcli = Get-EsxCli -v2
$arguments = $esxcli.system.security.certificatestore.add.CreateArgs()
$arguments.filename = \<path/to/cacert\>
$esxcli.system.security.certificatestore.add.Invoke($arguments)

## 1.52 ESXI-80-000225 The ESXi host must enable volatile key destruction. (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Advanced System Settings.
Click "Edit". Select the "Mem.MemEagerZero" value and configure it to "1".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VMHost | Get-AdvancedSetting -Name Mem.MemEagerZero | Set-
AdvancedSetting -Value 1

## 1.53 ESXI-80-000226 The ESXi host must configure a session timeout for the vSphere API. (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Advanced System Settings.
Click "Edit". Select the "Config.HostAgent.vmacore.soap.sessionTimeout" value and
configure it to "30".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VMHost | Get-AdvancedSetting -Name
Config.HostAgent.vmacore.soap.sessionTimeout | Set-AdvancedSetting -Value 30

## 1.54 ESXI-80-000227 The ESXi host must be configured with an appropriate maximum password age. (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Advanced System Settings.
Click "Edit". Select the "Security.PasswordMaxDays" value and configure it to "90".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VMHost | Get-AdvancedSetting -Name Security.PasswordMaxDays | Set-
AdvancedSetting -Value 90

## 1.55 ESXI-80-000228 The ESXi Common Information Model (CIM) service must be disabled. (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Services.
Under "Services" select the "CIM Server" service and click the "Stop" button.
Click "Edit Startup policy..." and select the "Start and stop manually" radio button. Click
"OK".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
commands:
Get-VMHost | Get-VMHostService | Where {$.Label -eq "CIM Server"} | Set-
VMHostService -Policy Off
Get-VMHost | Get-VMHostService | Where {$.Label -eq "CIM Server"} | Stop-
VMHostService

## 1.56 ESXI-80-000229 The ESXi host must use DOD-approved certificates. (Manual)

Level: CAT II

Join the ESXi host to vCenter before replacing the certificate.
Obtain a DOD-issued certificate and private key for the host following the requirements
below:
Key size: 2048 bits or more (PEM encoded)
Key format: PEM
VMware supports PKCS8 and PKCS1 (RSA keys)
x509 version 3
SubjectAltName must contain DNS Name=\<machine_FQDN\>
CRT (Base-64) format
Contains the following Key Usages: Digital Signature, Non Repudiation, Key
Encipherment
Start time of one day before the current time
CN (and SubjectAltName) set to the host name (or IP address) that the ESXi host has in
the vCenter Server inventory
From the vSphere Web Client, select the ESXi host's vCenter Server \>\> Configure \>\>
System \>\> Advanced Settings.
Select the "vpxd.certmgmt.mode" value and ensure it is set to "custom".
Put the host into maintenance mode.
Temporarily enable Secure Shell (SSH) on the host. Use Secure Copy Protocol (SCP)
to transfer the new certificate and key to /tmp. SSH to the host. Back up the existing
certificate and key:
mv /etc/vmware/ssl/rui.crt /etc/vmware/ssl/rui.crt.bak
mv /etc/vmware/ssl/rui.key /etc/vmware/ssl/rui.key.bak
Copy the new certificate and key to "/etc/vmware/ssl/" and rename them to "rui.crt" and
"rui.key" respectively.
Restart management agents to implement the new certificate:
services.sh restart

## 1.57 ESXI-80-000230 The ESXi host Secure Shell (SSH) daemon must disable port forwarding. (Manual)

Level: CAT II

From an ESXi shell, run the following command:
esxcli system ssh server config set -k allowtcpforwarding -v no
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
commands:
$esxcli = Get-EsxCli -v2
$arguments = $esxcli.system.ssh.server.config.set.CreateArgs()
$arguments.keyword = 'allowtcpforwarding'
$arguments.value = 'no'
$esxcli.system.ssh.server.config.set.Invoke($arguments)

## 1.58 ESXI-80-000231 The ESXi host OpenSLP service must be disabled. (Manual)

Level: CAT II

From the vSphere Client go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Services.
Under "Services" select the "slpd" service and click the "Stop" button.
Click "Edit Startup policy..." and select the "Start and stop manually" radio button. Click
"OK".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
commands:
Get-VMHost | Get-VMHostService | Where {$.Label -eq "slpd"} | Set-VMHostService -
Policy Off
Get-VMHost | Get-VMHostService | Where {$.Label -eq "slpd"} | Stop-VMHostService

## 1.59 ESXI-80-000232 The ESXi host must enable audit logging. (Manual)

Level: CAT II

Note: ESXI-80-000113 and ESXI-80-000243 must be configured and validated prior to
enabling audit logging.
From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Advanced System Settings.
Click "Edit". Select the "Syslog.global.auditRecord.storageEnable" value and configure it
to "true".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VMHost | Get-AdvancedSetting -Name Syslog.global.auditRecord.storageEnable |
Set-AdvancedSetting -Value "true"

## 1.60 ESXI-80-000233 The ESXi host must off-load audit records via syslog. (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Advanced System Settings.
Click "Edit". Select the "Syslog.global.auditRecord.remoteEnable" value and configure it
to "true".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VMHost | Get-AdvancedSetting -Name Syslog.global.auditRecord.remoteEnable |
Set-AdvancedSetting -Value "true"

## 1.61 ESXI-80-000234 The ESXi host must enable strict x509 verification for SSL syslog endpoints. (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Advanced System Settings.
Click "Edit". Select the "Syslog.global.certificate.strictX509Compliance" value and
configure it to "true".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VMHost | Get-AdvancedSetting -Name
Syslog.global.certificate.strictX509Compliance | Set-AdvancedSetting -Value "true"

## 1.62 ESXI-80-000235 The ESXi host must forward audit records containing information to establish what type of events occurred. (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Advanced System Settings.
Click "Edit". Select the "Syslog.global.logLevel" value and configure it to "info".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VMHost | Get-AdvancedSetting -Name Syslog.global.logLevel | Set-
AdvancedSetting -Value "info"

## 1.63 ESXI-80-000236 The ESXi host must not be configured to override virtual machine (VM) configurations. (Manual)

Level: CAT II

From an ESXi shell, run the following command:
echo -n \>/etc/vmware/settings

## 1.64 ESXI-80-000237 The ESXi host must not be configured to override virtual machine (VM) logger settings. (Manual)

Level: CAT II

From an ESXi shell, run the following commands:
cp /etc/vmware/config /etc/vmware/config.bak
grep -v "^vmx.log" /etc/vmware/config.bak\>/etc/vmware/config

## 1.65 ESXI-80-000238 The ESXi host must require TPM-based configuration encryption. (Manual)

Level: CAT II

Ensure the TPM 2.0 chip is enabled in the BIOS and the ESX UI does not show any
errors about a present but unavailable TPM.
This setting cannot be configured until the TPM is properly enabled in firmware.
From an ESXi shell, run the following command:
esxcli system settings encryption set --mode=TPM
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
commands:
$esxcli = Get-EsxCli -v2
$arguments = $esxcli.system.settings.encryption.set.CreateArgs()
$arguments.mode = "TPM"
$esxcli.system.settings.encryption.set.Invoke($arguments)
Enter the host into maintenance mode and reboot for changes to take effect.

## 1.66 ESXI-80-000239 The ESXi host must configure the firewall to restrict access to services running on the host. (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Firewall.
Click "Edit...". For each user-configurable enabled service, uncheck the check box to
"Allow connections from any IP address" and input the site-specific network(s) required.
The following example formats are acceptable:
192.168.0.0/24
192.168.1.2, 2001::1/64
fd3e:29a6:0a81:e478::/64
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
commands:
$esxcli = Get-EsxCli -v2
This disables the allow all rule for the target service. The sshServer service is the target
in this example.
$arguments = $esxcli.network.firewall.ruleset.set.CreateArgs()
$arguments.rulesetid = "sshServer"
$arguments.allowedall = $false
$esxcli.network.firewall.ruleset.set.Invoke($arguments)
Next add the allowed IPs for the service. Note that executing the "vSphere Web Client"
service this way may disable access but may be done through vCenter or through the
console.
$arguments = $esxcli.network.firewall.ruleset.allowedip.add.CreateArgs()
$arguments.rulesetid = "sshServer"
$arguments.ipaddress = "10.0.0.0/8"
$esxcli.network.firewall.ruleset.allowedip.add.Invoke($arguments)
This must be done for each user-configurable enabled service.

## 1.67 ESXI-80-000240 The ESXi host when using Host Profiles and/or Auto Deploy must use the vSphere Authentication Proxy to protect passwords when adding themselves to Active Directory. (Manual)

Level: CAT II

From the vSphere Client, go to Home \>\> Policies and Profiles \>\> Host Profiles.
Click a Host Profile \>\> Configure \>\> Security and Services \>\> Security Settings \>\>
Authentication Configuration \>\> Active Directory Configuration.
Click "Edit Host Profile...". Set the "Join Domain Method" to "Use vSphere
Authentication Proxy to add the host to domain" and provide the IP address of the
vSphere Authentication Proxy server.
Click "Save".

## 1.68 ESXI-80-000241 The ESXi host must not use the default Active Directory ESX Admin group. (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Advanced System Settings.
Click "Edit". Select the "Config.HostAgent.plugins.hostsvc.esxAdminsGroup" key and
configure its value to an appropriate Active Directory group other than "ESX Admins".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VMHost | Get-AdvancedSetting -Name
Config.HostAgent.plugins.hostsvc.esxAdminsGroup | Set-AdvancedSetting -Value
"\<site specific AD group\>"
Note: Changing the group name does not remove the permissions of the previous
group.

## 1.69 ESXI-80-000244 The ESXi host must enforce the exclusive running of executables from approved VIBs. (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Advanced System Settings.
Click "Edit". Select the "VMkernel.Boot.execInstalledOnly" value and configure it to
"true".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VMHost | Get-AdvancedSetting -Name VMkernel.Boot.execInstalledOnly | Set-
AdvancedSetting -Value True
From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Advanced System Settings.
Click "Edit". Select the "Syslog.global.logDir" value and set it to a known persistent
location.
An example is shown below, where 51dda02d-fade5016-8a08-005056171889 is the
UUID of the target datastore:
/vmfs/volumes/51dda02d-fade5016-8a08-005056171889
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VMHost | Get-AdvancedSetting -Name Syslog.global.logDir | Set-AdvancedSetting
-Value "New Log Location"
Note: The new location should not include a subfolder as enabling audit logging will
create a folder and will fail if a subfolder is specified.

## 1.70 ESXI-80-000245 The ESXi host must use sufficient entropy for cryptographic operations. (Manual)

Level: CAT II

From an ESXi shell, run the following commands:
esxcli system settings kernel set -s disableHwrng -v FALSE
esxcli system settings kernel set -s entropySources -v 0
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
commands:
$esxcli = Get-EsxCli -v2
$arguments = $esxcli.system.settings.kernel.set.CreateArgs()
$arguments.setting = "disableHwrng"
$arguments.value = "FALSE"
$esxcli.system.settings.kernel.set.invoke($arguments)
$arguments.setting = "entropySources"
$arguments.value = "0"
$esxcli.system.settings.kernel.set.invoke($arguments)
Reboot the ESXi host after updating entropy settings.

## 1.72 ESXI-80-000246 The ESXi host must not enable log filtering. (Manual)

Level: CAT II

From an ESXi shell, run the following command:
esxcli system syslog config logfilter set --log-filtering-enabled=false
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
commands:
$esxcli = Get-EsxCli -v2
$arguments = $esxcli.system.syslog.config.logfilter.set.CreateArgs()
$arguments.logfilteringenabled = $false
$esxcli.system.syslog.config.logfilter.set.invoke($arguments)

## 1.73 ESXI-80-000247 The ESXi host must use DOD-approved encryption to protect the confidentiality of network sessions. (Manual)

Level: CAT II

TLS Profiles can be configured with vSphere Configuration Profiles or manually on each
host for clusters not using vSphere Configuration Profiles.
For ESXi hosts in clusters managed with vSphere Configuration Profiles do the
following:
Note: These steps assume a vSphere Configuration Profile is already in use for the
target cluster.
From the vSphere Client, go to Host and Clusters.
Select the vCenter Server \>\> Select the target cluster \>\> Configure \>\> Desired State \>\>
Configuration \>\> Draft.
Click "Create Draft" or "Import from Host" if a draft does not exist.
Select system \>\> tls_server \>\> Configure Settings.
Select "NIST_2024" from the drop down for profile and click "Save".
Click "Apply Changes" and run through the pre-check to enforce the change.
Note: Updating this setting through a vSphere Configuration Profile will place hosts into
maintenance mode and perform a rolling reboot of all hosts in the cluster.
For standalone hosts or clusters not managed with vSphere Configuration Profiles do
the following:
Prior to changing the TLS profile it is highly recommended to place the host in
maintenance mode.
From an ESXi shell, run the following command:
esxcli system tls server set -p NIST_2024
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
commands:
$esxcli = Get-EsxCli -v2
$arguments = $esxcli.system.tls.server.set.CreateArgs()
$arguments.profile = "NIST_2024"
$esxcli.system.tls.server.set.invoke($arguments)
A reboot is required to complete the process of changing profiles.

## 1.74 ESXI-80-000248 The ESXi host must disable key persistence. (Manual)

Level: CAT II

From an ESXi shell, run the following command:
esxcli system security keypersistence disable --remove-all-stored-keys
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
commands:
$esxcli = Get-EsxCli -v2
$arguments = $esxcli.system.security.keypersistence.disable.CreateArgs()
$arguments.removeallstoredkeys = $true
$esxcli.system.security.keypersistence.disable.invoke($arguments)

## 1.75 ESXI-80-000249 The ESXi host must deny shell access for the dcui account. (Manual)

Level: CAT II

From an ESXi shell, run the following command:
esxcli system account set -i dcui -s false
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
commands:
$esxcli = Get-EsxCli -v2
$arguments = $esxcli.system.account.set.CreateArgs()
$arguments.id = "dcui"
$arguments.shellaccess = "false"
$esxcli.system.account.set.invoke($arguments)

## 1.76 ESXI-80-000250 The ESXi host must disable virtual hardware management network interfaces. (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Advanced System Settings.
Click "Edit". Select the "Net.BMCNetworkEnable" value and configure it to "0".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VMHost | Get-AdvancedSetting -Name Net.BMCNetworkEnable | Set-
AdvancedSetting -Value 0
