# Remediation steps - CIS VMware vSphere 7.0 ESXi STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 ESXI-70-000001 Access to the ESXi host must be limited by enabling lockdown mode. (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Security Profile \>\> Lockdown Mode.
Click "Edit...". Select the "Normal" or "Strict" radio buttons.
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

## 1.2 ESXI-70-000002 The ESXi host must verify the DCUI.Access list. (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Advanced System Settings.
Click "Edit". Select the "DCUI.Access" value and configure it to "root".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VMHost | Get-AdvancedSetting -Name DCUI.Access | Set-AdvancedSetting -Value
"root"

## 1.3 ESXI-70-000003 The ESXi host must verify the exception users list for lockdown mode. (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Security Profile.
Under "Lockdown Mode", click "Edit" and remove unnecessary users from the
Exception Users list.

## 1.4 ESXI-70-000004 Remote logging for ESXi hosts must be configured. (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Advanced System Settings.
Click "Edit". Select the "Syslog.global.logHost" value and configure it to a site-specific
syslog server.
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VMHost | Get-AdvancedSetting -Name Syslog.global.logHost | Set-
AdvancedSetting -Value ""

## 1.5 ESXI-70-000005 The ESXi host must enforce the limit of three consecutive invalid logon attempts by a user. (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Advanced System Settings.
Click "Edit". Select the "Security.AccountLockFailures" value and configure it to "3".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VMHost | Get-AdvancedSetting -Name Security.AccountLockFailures | Set-
AdvancedSetting -Value 3

## 1.6 ESXI-70-000006 The ESXi host must enforce an unlock timeout of 15 minutes after a user account is locked out. (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Advanced System Settings.
Click "Edit". Select the "Security.AccountUnlockTime" value and configure it to "900".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VMHost | Get-AdvancedSetting -Name Security.AccountUnlockTime | Set-
AdvancedSetting -Value 900

## 1.7 ESXI-70-000007 The ESXi host must display the Standard Mandatory DOD Notice and Consent Banner before granting access to the system via the Direct Console User Interface (DCUI). (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Advanced System Settings. Click
"Edit".
Select the "Annotations.WelcomeMessage" value and set it to the following. Click "OK".
{bgcolor:black} {/color}{align:left}{bgcolor:black}{color:yellow}{hostname} ,
{ip}{/color}{/bgcolor}{/align}\n{bgcolor:black}
{/color}{align:left}{bgcolor:black}{color:yellow}{esxproduct}
{esxversion}{/color}{/bgcolor}{/align}\n{bgcolor:black}
{/color}{align:left}{bgcolor:black}{color:yellow}{memory}
RAM{/color}{/bgcolor}{/align}\n{bgcolor:black}
{/color}{align:left}{bgcolor:black}{color:white} {/color}{/bgcolor}{/align}\n{bgcolor:black}
{/color}{align:left}{bgcolor:yellow}{color:black} {/color}{/bgcolor}{/align}\n{bgcolor:black}
{/color}{align:left}{bgcolor:yellow}{color:black} You are accessing a U.S. Government
(USG) Information System (IS) that is provided for USG-authorized use only. By
{/color}{/bgcolor}{/align}\n{bgcolor:black} {/color}{align:left}{bgcolor:yellow}{color:black}
using this IS (which includes any device attached to this IS), you consent to the
following conditions: {/color}{/bgcolor}{/align}\n{bgcolor:black}
{/color}{align:left}{bgcolor:yellow}{color:black} {/color}{/bgcolor}{/align}\n{bgcolor:black}
{/color}{align:left}{bgcolor:yellow}{color:black} - The USG routinely intercepts and
monitors communications on this IS for purposes including, but not limited
{/color}{/bgcolor}{/align}\n{bgcolor:black} {/color}{align:left}{bgcolor:yellow}{color:black}
to, penetration testing, COMSEC monitoring, network operations and defense,
personnel misconduct (PM), law {/color}{/bgcolor}{/align}\n{bgcolor:black}
{/color}{align:left}{bgcolor:yellow}{color:black} enforcement (LE), and counterintelligence
(CI) investigations. {/color}{/bgcolor}{/align}\n{bgcolor:black}
{/color}{align:left}{bgcolor:yellow}{color:black} {/color}{/bgcolor}{/align}\n{bgcolor:black}
{/color}{align:left}{bgcolor:yellow}{color:black} - At any time, the USG may inspect and
seize data stored on this IS. {/color}{/bgcolor}{/align}\n{bgcolor:black}
{/color}{align:left}{bgcolor:yellow}{color:black} {/color}{/bgcolor}{/align}\n{bgcolor:black}
{/color}{align:left}{bgcolor:yellow}{color:black} - Communications using, or data stored
on, this IS are not private, are subject to routine monitoring,
{/color}{/bgcolor}{/align}\n{bgcolor:black} {/color}{align:left}{bgcolor:yellow}{color:black}
interception, and search, and may be disclosed or used for any USG-authorized
purpose. {/color}{/bgcolor}{/align}\n{bgcolor:black}
{/color}{align:left}{bgcolor:yellow}{color:black} {/color}{/bgcolor}{/align}\n{bgcolor:black}
{/color}{align:left}{bgcolor:yellow}{color:black} - This IS includes security measures (e.g.,
authentication and access controls) to protect USG interests--not
{/color}{/bgcolor}{/align}\n{bgcolor:black} {/color}{align:left}{bgcolor:yellow}{color:black}
for your personal benefit or privacy. {/color}{/bgcolor}{/align}\n{bgcolor:black}
{/color}{align:left}{bgcolor:yellow}{color:black} {/color}{/bgcolor}{/align}\n{bgcolor:black}
{/color}{align:left}{bgcolor:yellow}{color:black} - Notwithstanding the above, using this IS
does not constitute consent to PM, LE or CI investigative searching
{/color}{/bgcolor}{/align}\n{bgcolor:black} {/color}{align:left}{bgcolor:yellow}{color:black}
or monitoring of the content of privileged communications, or work product, related to
personal representation {/color}{/bgcolor}{/align}\n{bgcolor:black}
{/color}{align:left}{bgcolor:yellow}{color:black} or services by attorneys,
psychotherapists, or clergy, and their assistants. Such communications and work
{/color}{/bgcolor}{/align}\n{bgcolor:black} {/color}{align:left}{bgcolor:yellow}{color:black}
product are private and confidential. See User Agreement for details.
{/color}{/bgcolor}{/align}\n{bgcolor:black} {/color}{align:left}{bgcolor:yellow}{color:black}
{/color}{/bgcolor}{/align}\n{bgcolor:black} {/color}{bgcolor:dark-grey}{color:black}
{/color}{/bgcolor}\n{bgcolor:black} {/color}{bgcolor:dark-grey}{color:black}
{/color}{/bgcolor}\n{bgcolor:black} {/color}{bgcolor:dark-grey}{color:black}
{/color}{/bgcolor}\n{bgcolor:black} {/color}{bgcolor:dark-grey}{color:black}
{/color}{/bgcolor}\n{bgcolor:black} {/color}{bgcolor:dark-grey}{color:black}
{/color}{/bgcolor}\n{bgcolor:black} {/color}{bgcolor:dark-grey}{color:black}
{/color}{/bgcolor}\n{bgcolor:black} {/color}{bgcolor:dark-grey}{color:black}
{/color}{/bgcolor}\n{bgcolor:black} {/color}{bgcolor:dark-grey}{color:black}
{/color}{/bgcolor}\n{bgcolor:black} {/color}{bgcolor:dark-grey}{color:black}
{/color}{/bgcolor}\n{bgcolor:black} {/color}{bgcolor:dark-grey}{color:black}
{/color}{/bgcolor}\n{bgcolor:black} {/color}{bgcolor:dark-grey}{color:black}
{/color}{/bgcolor}\n{bgcolor:black} {/color}{bgcolor:dark-grey}{color:black}
{/color}{/bgcolor}\n{bgcolor:black} {/color}{bgcolor:dark-grey}{color:black}
{/color}{/bgcolor}\n{bgcolor:black} {/color}{bgcolor:dark-grey}{color:black}
{/color}{/bgcolor}\n{bgcolor:black} {/color}{bgcolor:dark-grey}{color:black}
{/color}{/bgcolor}\n{bgcolor:black} {/color}{bgcolor:dark-grey}{color:black}
{/color}{/bgcolor}\n{bgcolor:black} {/color}{bgcolor:dark-grey}{color:black}
{/color}{/bgcolor}\n{bgcolor:black} {/color}{align:left}{bgcolor:dark-grey}{color:white}
\<F2\> Accept Conditions and Customize System / View Logs{/align}{align:right}\<F12\>
Accept Conditions and Shut Down/Restart {bgcolor:black}
{/color}{/color}{/bgcolor}{/align}\n{bgcolor:black} {/color}{bgcolor:dark-grey}{color:black}
{/color}{/bgcolor}
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VMHost | Get-AdvancedSetting -Name Annotations.WelcomeMessage | Set-
AdvancedSetting -Value "\<Banner text above\>"

## 1.8 ESXI-70-000008 The ESXi host must display the Standard Mandatory DOD Notice and Consent Banner before granting access to the system via Secure Shell (SSH). (Manual)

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
Value ""

## 1.9 ESXI-70-000009 The ESXi host SSH daemon must be configured with the DOD logon banner. (Manual)

Level: CAT II

From an ESXi shell, add or correct the following line in "/etc/ssh/sshd_config":
Banner /etc/issue

## 1.10 ESXI-70-000010 The ESXi host Secure Shell (SSH) daemon must use FIPS 140-2 validated cryptographic modules to protect the confidentiality of remote access sessions. (Manual)

Level: CAT II

From an ESXi shell, run the following command:

```text
# esxcli system security fips140 ssh set -e true
```

or
From a PowerCLI command prompt while connected to the ESXi host, run the following
commands:
$esxcli = Get-EsxCli -v2
$arguments = $esxcli.system.security.fips140.ssh.set.CreateArgs()
$arguments.enable = $true
$esxcli.system.security.fips140.ssh.set.Invoke($arguments)

## 1.11 ESXI-70-000012 The ESXi host Secure Shell (SSH) daemon must ignore ".rhosts" files. (Manual)

Level: CAT II

From an ESXi shell, add or correct the following line in "/etc/ssh/sshd_config":
IgnoreRhosts yes

## 1.12 ESXI-70-000013 The ESXi host Secure Shell (SSH) daemon must not allow host-based authentication. (Manual)

Level: CAT II

From an ESXi shell, add or correct the following line in "/etc/ssh/sshd_config":
HostbasedAuthentication no

## 1.13 ESXI-70-000015 The ESXi host Secure Shell (SSH) daemon must not allow authentication using an empty password. (Manual)

Level: CAT III

From an ESXi shell, add or correct the following line in "/etc/ssh/sshd_config":
PermitEmptyPasswords no

## 1.14 ESXI-70-000016 The ESXi host Secure Shell (SSH) daemon must not permit user environment settings. (Manual)

Level: CAT II

From an ESXi shell, add or correct the following line in "/etc/ssh/sshd_config":
PermitUserEnvironment no

## 1.15 ESXI-70-000020 The ESXi host Secure Shell (SSH) daemon must perform strict mode checking of home directory configuration files. (Manual)

Level: CAT II

From an ESXi shell, add or correct the following line in "/etc/ssh/sshd_config":
StrictModes yes

## 1.16 ESXI-70-000021 The ESXi host Secure Shell (SSH) daemon must not allow compression or must only allow compression after successful authentication. (Manual)

Level: CAT II

From an ESXi shell, add or correct the following line in "/etc/ssh/sshd_config":
Compression no

## 1.17 ESXI-70-000023 The ESXi host Secure Shell (SSH) daemon must be configured to not allow X11 forwarding. (Manual)

Level: CAT II

From an ESXi shell, add or correct the following line in "/etc/ssh/sshd_config":
X11Forwarding no

## 1.18 ESXI-70-000022 The ESXi host Secure Shell (SSH) daemon must be configured to not allow gateway ports. (Manual)

Level: CAT III

From an ESXi shell, add or correct the following line in "/etc/ssh/sshd_config":
GatewayPorts no

## 1.19 ESXI-70-000025 The ESXi host Secure Shell (SSH) daemon must not permit tunnels. (Manual)

Level: CAT II

From an ESXi shell, add or correct the following line in "/etc/ssh/sshd_config":
PermitTunnel no

## 1.20 ESXI-70-000026 The ESXi host Secure Shell (SSH) daemon must set a timeout count on idle sessions. (Manual)

Level: CAT III

From an ESXi shell, add or correct the following line in "/etc/ssh/sshd_config":
ClientAliveCountMax 3

## 1.21 ESXI-70-000030 The ESXi host must produce audit records containing information to establish what type of events occurred. (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Advanced System Settings. Click
"Edit".
Select the "Config.HostAgent.log.level" value and configure it to "info".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VMHost | Get-AdvancedSetting -Name Config.HostAgent.log.level | Set-
AdvancedSetting -Value "info"

## 1.22 ESXI-70-000027 The ESXi host Secure Shell (SSH) daemon must set a timeout interval on idle sessions. (Manual)

Level: CAT III

From an ESXi shell, add or correct the following line in "/etc/ssh/sshd_config":
ClientAliveInterval 200

## 1.23 ESXI-70-000031 The ESXi host must be configured with a sufficiently complex password policy. (Manual)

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

## 1.24 ESXI-70-000032 The ESXi host must prohibit the reuse of passwords within five iterations. (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Advanced System Settings.
Click "Edit". Select the "Security.PasswordHistory" value and configure it to "5".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VMHost | Get-AdvancedSetting -Name Security.PasswordHistory | Set-
AdvancedSetting -Value 5

## 1.25 ESXI-70-000034 The ESXi host must disable the Managed Object Browser (MOB). (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Advanced System Settings. Click
"Edit".
Click "Edit". Select the "Config.HostAgent.plugins.solo.enableMob" value and configure
it to "false".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VMHost | Get-AdvancedSetting -Name Config.HostAgent.plugins.solo.enableMob |
Set-AdvancedSetting -Value false

## 1.26 ESXI-70-000035 The ESXi host must be configured to disable nonessential capabilities by disabling Secure Shell (SSH). (Manual)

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

## 1.27 ESXI-70-000036 The ESXi host must disable ESXi Shell unless needed for diagnostics or troubleshooting. (Manual)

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

## 1.28 ESXI-70-000037 The ESXi host must use Active Directory for local user authentication. (Manual)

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

## 1.29 ESXI-70-000038 ESXi hosts using Host Profiles and/or Auto Deploy must use the vSphere Authentication Proxy to protect passwords when adding themselves to Active Directory. (Manual)

Level: CAT II

From the vSphere Client, go to Home \>\> Policies and Profiles \>\> Host Profiles.
Click a Host Profile \>\> Configure \>\> Security and Services \>\> Security Settings \>\>
Authentication Configuration \>\> Active Directory Configuration.
Click "Edit Host Profile...". Set the "Join Domain Method" to "Use vSphere
Authentication Proxy to add the host to domain" and provide the IP address of the
vSphere Authentication Proxy server.
Click "Save".

## 1.30 ESXI-70-000039 Active Directory ESX Admin group membership must not be used when adding ESXi hosts to Active Directory. (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Advanced System Settings.
Click "Edit". Select the "Config.HostAgent.plugins.hostsvc.esxAdminsGroup" key and
configure its value to an appropriate Active Directory group other than "ESX Admins".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VMHost | Get-AdvancedSetting -Name
Config.HostAgent.plugins.hostsvc.esxAdminsGroup | Set-AdvancedSetting -Value \<AD
Group\>

## 1.31 ESXI-70-000041 The ESXi host must set a timeout to automatically disable idle shell sessions after two minutes. (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Advanced System Settings.
Click "Edit". Select the "UserVars.ESXiShellInteractiveTimeOut" value and configure it
to "120".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VMHost | Get-AdvancedSetting -Name UserVars.ESXiShellInteractiveTimeOut |
Set-AdvancedSetting -Value 120

## 1.32 ESXI-70-000042 The ESXi host must terminate shell services after 10 minutes. (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Advanced System Settings.
Click "Edit". Select the "UserVars.ESXiShellTimeOut" value and configure it to "600".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
commands:
Get-VMHost | Get-AdvancedSetting -Name UserVars.ESXiShellTimeOut | Set-
AdvancedSetting -Value 600

## 1.33 ESXI-70-000043 The ESXi host must log out of the console UI after two minutes. (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Advanced System Settings.
Click "Edit". Select the "UserVars.DcuiTimeOut" value and configure it to "120".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VMHost | Get-AdvancedSetting -Name UserVars.DcuiTimeOut | Set-
AdvancedSetting -Value 120

## 1.34 ESXI-70-000045 The ESXi host must enable a persistent log location for all locally stored logs. (Manual)

Level: CAT II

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

## 1.35 ESXI-70-000046 The ESXi host must configure NTP time synchronization. (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Time Configuration.
Under "Network Time Protocol", click "Edit...". Ensure the "NTP Servers" are authorized
DOD time sources.
Ensure the "NTP Service Startup Policy" is set to "Start and stop with host".
Ensure the "Enable" checkbox, in the upper left, is checked. Click "OK".
Click "Edit" to configure the NTP service to start and stop with the host and with
authoritative DOD time sources.
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
commands:
$NTPServers = "ntpserver1","ntpserver2"
Get-VMHost | Add-VMHostNTPServer $NTPServers
Get-VMHost | Get-VMHostService | Where {$.Label -eq "NTP Daemon"} | Set-
VMHostService -Policy On
Get-VMHost | Get-VMHostService | Where {$.Label -eq "NTP Daemon"} | Start-
VMHostService

## 1.36 ESXI-70-000047 The ESXi Image Profile and vSphere Installation Bundle (VIB) acceptance levels must be verified. (Manual)

Level: CAT I

From the vSphere Client, select the ESXi Host and go to Configure \>\> System \>\>
Security Profile.
Under "Host Image Profile Acceptance Level", click "Edit...".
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

## 1.37 ESXI-70-000048 The ESXi host must protect the confidentiality and integrity of transmitted information by isolating vMotion traffic. (Manual)

Level: CAT II

Configuration of the vMotion VMkernel will be unique to each environment.
As an example, to modify the IP address and VLAN information to the correct network
on a distributed switch do the following:
From the vSphere Client, go to Networking.
Select a distributed switch, select a port group, and then go to Configure \>\> Settings \>\>
Edit \>\> VLAN.
Change the "VLAN Type" to "VLAN" and change the "VLAN ID" to a network allocated
and dedicated to vMotion traffic exclusively.

## 1.38 ESXI-70-000050 The ESXi host must protect the confidentiality and integrity of transmitted information by isolating IP-based storage traffic. (Manual)

Level: CAT II

Configuration of an IP-based VMkernel will be unique to each environment.
From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> Networking \>\> VMkernel adapters.
Select the VMkernel used for IP-based storage and click "Edit...". On the "Port"
properties tab, uncheck all services. Click "OK".
Note: For VMkernels used for vSAN, leave the vSAN service enabled and uncheck all
others.
From the vSphere Client, go to Hosts and Clusters \>\> select the ESXi Host \>\>
Configure \>\> Networking \>\> Virtual switches.
Find the port group that is dedicated to IP-based storage and click the "..." button next
to the name. Click "Edit Settings".
On the "Properties" tab, change the "VLAN ID" to one dedicated for IP-based storage
traffic. Click "OK".

## 1.39 ESXI-70-000053 Simple Network Management Protocol (SNMP) must be configured properly on the ESXi host. (Manual)

Level: CAT II

To disable SNMP from an ESXi shell, run the following command:

```text
# esxcli system snmp set -e no
```

or
From a PowerCLI command prompt while connected to the ESXi Host:
Get-VMHostSnmp | Set-VMHostSnmp -Enabled $false
To configure SNMP for v3 targets, use the "esxcli system snmp set" command set
locally on the host or remotely via PowerCLI.
From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> Networking \>\> VMkernel adapters.
Select the Management VMkernel and click "Edit...". On the "Port" properties tab,
uncheck all services except "Management". Click "OK".
From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> Networking \>\> Virtual switches.
Find the port group that contains the Management VMkernel and click the "..." button
next to the name. Click "Edit Settings".
On the "Properties" tab, change the "VLAN ID" to one dedicated to Management traffic.
Click "OK".

## 1.41 ESXI-70-000054 The ESXi host must enable bidirectional Challenge-Handshake Authentication Protocol (CHAP) authentication for Internet Small Computer Systems Interface (iSCSI) traffic. (Manual)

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

## 1.42 ESXI-70-000055 The ESXi host must disable Inter-Virtual Machine (VM) Transparent Page Sharing. (Manual)

Level: CAT III

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Advanced System Settings.
Click "Edit". Select the "Mem.ShareForceSalting" value and set it to "2".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VMHost | Get-AdvancedSetting -Name Mem.ShareForceSalting | Set-
AdvancedSetting -Value 2

## 1.43 ESXI-70-000056 The ESXi host must configure the firewall to restrict access to services running on the host. (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Firewall.
Click "Edit...". For each enabled service, uncheck the check box to "Allow connections
from any IP address" and input the site-specific network(s) required.
The following example formats are acceptable:
192.168.0.0/24
192.168.1.2, 2001::1/64
fd3e:29a6:0a81:e478::/64
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
commands:
$esxcli = Get-EsxCli -v2
#This disables the allow all rule for the target service. We are targeting the sshServer
service in this example.
$arguments = $esxcli.network.firewall.ruleset.set.CreateArgs()
$arguments.rulesetid = "sshServer"
$arguments.allowedall = $false
$esxcli.network.firewall.ruleset.set.Invoke($arguments)
#Next add the allowed IPs for the service. Note doing the "vSphere Web Client" service
this way may disable access but may be done through vCenter or through the console.
$arguments = $esxcli.network.firewall.ruleset.allowedip.add.CreateArgs()
$arguments.rulesetid = "sshServer"
$arguments.ipaddress = "10.0.0.0/8"
$esxcli.network.firewall.ruleset.allowedip.add.Invoke($arguments)
This must be done for each enabled service.

## 1.44 ESXI-70-000057 The ESXi host must configure the firewall to block network traffic by default. (Manual)

Level: CAT II

From an ESXi shell, run the following command:

```text
# esxcli network firewall set --default-action=false
```

or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VMHostFirewallDefaultPolicy | Set-VMHostFirewallDefaultPolicy -AllowIncoming
$false -AllowOutgoing $false

## 1.45 ESXI-70-000058 The ESXi host must enable Bridge Protocol Data Units (BPDU) filter on the host to prevent being locked out of physical switch ports with Portfast and BPDU Guard enabled. (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Advanced System Settings.
Click "Edit". Select the "Net.BlockGuestBPDU" value and configure it to "1".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VMHost | Get-AdvancedSetting -Name Net.BlockGuestBPDU | Set-
AdvancedSetting -Value 1

## 1.47 ESXI-70-000060 All port groups on standard switches must be configured to reject guest Media Access Control (MAC) address changes. (Manual)

Level: CAT I CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> Networking \>\> Virtual Switches.
On each standard switch, click the "..." button next to each port group. Click Edit
Settings \>\> Security tab.
Set "MAC Address Changes" to "Reject".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
commands:
Get-VirtualSwitch -Standard | Get-SecurityPolicy | Set-SecurityPolicy -MacChanges
$false
Get-VirtualPortGroup -Standard | Get-SecurityPolicy | Set-SecurityPolicy -
MacChangesInherited $true
From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> Networking \>\> Virtual Switches.
On each standard switch, click the "..." button next to each port group. Click Edit
Settings \>\> Security tab.
Set "Forged transmits" to "Reject".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
commands:
Get-VirtualSwitch -Standard | Get-SecurityPolicy | Set-SecurityPolicy -ForgedTransmits
$false
Get-VirtualPortGroup -Standard | Get-SecurityPolicy | Set-SecurityPolicy -
ForgedTransmitsInherited $true

## 1.48 ESXI-70-000061 All port groups on standard switches must be configured to reject guest promiscuous mode requests. (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> Networking \>\> Virtual Switches.
On each standard switch, click the "..." button next to each port group. Click Edit
Settings \>\> Security tab.
Set "Promiscuous Mode" to "Reject".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
commands:
Get-VirtualSwitch -Standard | Get-SecurityPolicy | Set-SecurityPolicy -
AllowPromiscuous $false
Get-VirtualPortGroup -Standard | Get-SecurityPolicy | Set-SecurityPolicy -
AllowPromiscuousInherited $true

## 1.49 ESXI-70-000062 Use of the dvFilter network application programming interfaces (APIs) must be restricted. (Manual)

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

## 1.50 ESXI-70-000063 All port groups on standard switches must be configured to a value other than that of the native virtual local area network (VLAN). (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> Networking \>\> Virtual switches.
For each port group on a standard switch that is configured to a native VLAN, click the
"..." button next to the port group.
Click "Edit Settings". On the "Properties" tab, change the "VLAN ID" to a non-native
VLAN and click "OK".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VirtualPortGroup -Name "portgroup name" | Set-VirtualPortGroup -VLanId "New
VLAN#"

## 1.51 ESXI-70-000064 All port groups on standard switches must not be configured to virtual local area network (VLAN) 4095 unless Virtual Guest Tagging (VGT) is required. (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> Networking \>\> Virtual switches.
For each port group on a standard switch that is configured to a native VLAN, click the
"..." button next to the port group.
Click "Edit Settings". On the "Properties" tab, change the "VLAN ID" to an appropriate
VLAN ID and click "OK".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VirtualPortGroup -Name "portgroup name" | Set-VirtualPortGroup -VLanId "New
VLAN#"

## 1.52 ESXI-70-000065 All port groups on standard switches must not be configured to virtual local area network (VLAN) values reserved by upstream physical switches. (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> Networking \>\> Virtual switches.
For each port group on a standard switch that is configured to a reserved VLAN, click
the "..." button next to the port group.
Click "Edit Settings". On the "Properties" tab, change the "VLAN ID" to an appropriate
VLAN ID and click "OK".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VirtualPortGroup -Name "portgroup name" | Set-VirtualPortGroup -VLanId "New
VLAN#"

## 1.53 ESXI-70-000070 The ESXi host must not provide root/administrator-level access to Common Information Model (CIM)-based hardware monitoring tools or other third-party applications. (Manual)

Level: CAT II

If write access is required, create a new role for the CIM service account:
From the Host Client, go to Manage \>\> Security & Users.
Select "Roles" and click "Add role".
Provide a name for the new role and select Host \>\> Cim \>\> Ciminteraction and click
"Add".
Add a CIM service account:
From the Host Client, go to Manage \>\> Security & Users.
Select "Users" and click "Add user".
Provide a name, description, and password for the new user and click "Add".
Assign the CIM service account permissions to the host with the new role:
From the Host Client, select the ESXi host, right-click, and go to "Permissions".
Click "Add User", select the CIM service account from the drop-down list, and select
either "Read-only" or the role just created. Click "Add User".

## 1.54 ESXI-70-000072 The ESXi host must have all security patches and updates installed. (Manual)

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

```text
# esxcli software sources profile list -d /vmfs/volumes//
```

Note the available profiles. The organization will usually want the one ending in "-
standard".

```text
# esxcli software profile update -p -d /vmfs/volumes//
```

There will be little output during the update. Once complete, reboot the host for changes
to take effect.

## 1.55 ESXI-70-000074 The ESXi host must exclusively enable Transport Layer Security (TLS) 1.2 for all endpoints. (Manual)

Level: CAT I

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Advanced System Settings.
Select the "UserVars.ESXiVPsDisabledProtocols" value and set it to the following:
tlsv1,tlsv1.1,sslv3
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VMHost | Get-AdvancedSetting -Name UserVars.ESXiVPsDisabledProtocols | Set-
AdvancedSetting -Value "tlsv1,tlsv1.1,sslv3"
Reboot the host for changes to take effect.

## 1.56 ESXI-70-000076 The ESXi host must enable Secure Boot. (Manual)

Level: CAT II

From an ESXi shell, run the following command:

```text
# /usr/lib/vmware/secureboot/bin/secureBoot.py -c
```

If the output indicates that Secure Boot cannot be enabled, correct the discrepancies
and try again.
If the discrepancies cannot be rectified, this finding is downgraded to a CAT III.

## 1.57 ESXI-70-000078 The ESXi host must use DOD-approved certificates. (Manual)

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

```text
# mv /etc/vmware/ssl/rui.crt /etc/vmware/ssl/rui.crt.bak
# mv /etc/vmware/ssl/rui.key /etc/vmware/ssl/rui.key.bak
```

Copy the new certificate and key to "/etc/vmware/ssl/" and rename them to "rui.crt" and
"rui.key" respectively.
Restart management agents to implement the new certificate:

```text
# services.sh restart
```

## 1.58 ESXI-70-000079 The ESXi host must not suppress warnings that the local or remote shell sessions are enabled. (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Advanced System Settings.
Click "Edit". Select the "UserVars.SuppressShellWarning" value and set it to "0".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VMHost | Get-AdvancedSetting -Name UserVars.SuppressShellWarning | Set-
AdvancedSetting -Value "0"

## 1.59 ESXI-70-000081 The ESXi host must not suppress warnings about unmitigated hyperthreading vulnerabilities. (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Advanced System Settings.
Click "Edit". Select the "UserVars.SuppressHyperthreadWarning" value and set it to "0".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VMHost | Get-AdvancedSetting -Name UserVars.SuppressHyperthreadWarning |
Set-AdvancedSetting -Value "0"

## 1.60 ESXI-70-000082 The ESXi host Secure Shell (SSH) daemon must disable port forwarding. (Manual)

Level: CAT II

From an ESXi shell, add or correct the following line in "/etc/ssh/sshd_config":
AllowTcpForwarding no

## 1.61 ESXI-70-000083 The ESXi host OpenSLP service must be disabled. (Manual)

Level: CAT II

From the vSphere Client go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Services.
Select the "slpd" service. If the service is started, click "Stop".
Click "Edit Startup Policy...". Select "Start and stop manually". Click "OK".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VMHost | Get-VMHostService | Where {$.Label -eq "slpd"} | Set-VMHostService -
Policy Off
Get-VMHost | Get-VMHostService | Where {$.Label -eq "slpd"} | Stop-VMHostService

## 1.62 ESXI-70-000084 The ESXi host must enable audit logging. (Manual)

Level: CAT II

From an ESXi shell, run the following commands:
Optional: Set the audit log location to persistent storage. This is set to
"/scratch/auditLog" by default and does not normally need to be changed.

```text
# esxcli system auditrecords local set --directory="/full/path/here"
```

Mandatory:

```text
 # esxcli system auditrecords local set --size=100
# esxcli system auditrecords local enable
# esxcli system auditrecords remote enable
# esxcli system syslog reload
```

or
From a PowerCLI command prompt while connected to the ESXi host, run the following
commands:
$esxcli = Get-EsxCli -v2
$arguments = $esxcli.system.auditrecords.local.set.CreateArgs()
Optional $arguments.directory = "/full/path/here"
$arguments.size="100"
$esxcli.system.auditrecords.local.set.Invoke($arguments)
$esxcli.system.auditrecords.local.enable.Invoke()
$esxcli.system.auditrecords.remote.enable.Invoke()

## 1.63 ESXI-70-000085 The ESXi host must enable strict x509 verification for SSL syslog endpoints. (Manual)

Level: CAT II

From an ESXi shell, run the following commands:

```text
 # esxcli system syslog config set --x509-strict="true"
# esxcli system syslog reload
```

or
From a PowerCLI command prompt while connected to the ESXi host, run the following
commands:
$esxcli = Get-EsxCli -v2
$arguments = $esxcli.system.syslog.config.set.CreateArgs()
$arguments.x509strict = $true
$esxcli.system.syslog.config.set.Invoke($arguments)
$esxcli.system.syslog.reload.Invoke()

## 1.64 ESXI-70-000086 The ESXi host must verify certificates for SSL syslog endpoints. (Manual)

Level: CAT II

To configure SSL syslog endpoint certificate checking it must be turned on and also the
trusted certificate chain must be added to ESXi's trusted store.
From the vSphere Client go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Advanced System Settings.
Select the "Syslog.global.logCheckSSLCerts" value and set it to "true".
Copy the PEM formatted trusted CA certificate so that is accessible to the host and
append the contents to /etc/vmware/ssl/castore.pem by running the follow command:
# \<path/to/cacert\> \>\> /etc/vmware/ssl/castore.pem
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VMHost | Get-AdvancedSetting -Name Syslog.global.logCheckSSLCerts | Set-
AdvancedSetting -Value "true"
Copy the PEM formatted trusted CA certificate so that is accessible to the host.
$esxcli = Get-EsxCli -v2
$arguments = $esxcli.system.security.certificatestore.add.CreateArgs()
$arguments.filename = \<path/to/cacert\>
$esxcli.system.security.certificatestore.add.Invoke($arguments)

## 1.65 ESXI-70-000087 The ESXi host must enable volatile key destruction. (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Advanced System Settings.
Click "Edit". Select the "Mem.MemEagerZero" value and set it to "1".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VMHost | Get-AdvancedSetting -Name Mem.MemEagerZero | Set-
AdvancedSetting -Value "1"

## 1.66 ESXI-70-000088 The ESXi host must configure a session timeout for the vSphere API. (Manual)

Level: CAT II

From the vSphere Client go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Advanced System Settings.
Select the "Config.HostAgent.vmacore.soap.sessionTimeout" value and set it to "30".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VMHost | Get-AdvancedSetting -Name
Config.HostAgent.vmacore.soap.sessionTimeout | Set-AdvancedSetting -Value "30"

## 1.67 ESXI-70-000089 The ESXi Host Client must be configured with a session timeout. (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Advanced System Settings.
Select the "UserVars.HostClientSessionTimeout" value and set it to "600".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VMHost | Get-AdvancedSetting -Name UserVars.HostClientSessionTimeout | Set-
AdvancedSetting -Value "600"

## 1.68 ESXI-70-000090 The ESXi host rhttpproxy daemon must use FIPS 140-2 validated cryptographic modules to protect the confidentiality of remote access sessions. (Manual)

Level: CAT II

From an ESXi shell, run the following command:

```text
# esxcli system security fips140 rhttpproxy set -e true
```

or
From a PowerCLI command prompt while connected to the ESXi host, run the following
commands:
$esxcli = Get-EsxCli -v2
$arguments = $esxcli.system.security.fips140.rhttpproxy.set.CreateArgs()
$arguments.enable = $true
$esxcli.system.security.fips140.rhttpproxy.set.Invoke($arguments)

## 1.69 ESXI-70-000091 The ESXi host must be configured with an appropriate maximum password age. (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Advanced System Settings.
Click "Edit". Select the "Security.PasswordMaxDays" value and set it to "90".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
command:
Get-VMHost | Get-AdvancedSetting -Name Security.PasswordMaxDays | Set-
AdvancedSetting -Value "90"

## 1.70 ESXI-70-000092 The ESXi host must not be configured to override virtual machine (VM) configurations. (Manual)

Level: CAT II

From an ESXi shell, run the following command:

```text
# echo -n >/etc/vmware/settings
```

## 1.71 ESXI-70-000093 The ESXi host must not be configured to override virtual machine (VM) logger settings. (Manual)

Level: CAT II

From an ESXi shell, run the following commands:

```text
# cp /etc/vmware/config /etc/vmware/config.bak
# grep -v "^vmx.log" /etc/vmware/config.bak>/etc/vmware/config
```

## 1.72 ESXI-70-000094 The ESXi host must require TPM-based configuration encryption. (Manual)

Level: CAT II

Ensure the TPM 2.0 chip is enabled in the BIOS and the ESX UI does not show any
errors about a present but unavailable TPM.
This setting cannot be configured until the TPM is properly enabled in the BIOS.
From an ESXi shell, run the following command:
#esxcli system settings encryption set --mode=TPM
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
commands:
$esxcli = Get-EsxCli -v2
$arguments = $esxcli.system.settings.encryption.set.CreateArgs()
$arguments.mode = "TPM"
$esxcli.system.settings.encryption.set.Invoke($arguments)
Evacuate the host and gracefully reboot for changes to take effect.

## 1.73 ESXI-70-000095 The ESXi host must implement Secure Boot enforcement. (Manual)

Level: CAT II

This setting cannot be configured until Secure Boot is properly enabled in the BIOS.
From an ESXi shell, run the following command:

```text
# esxcli system settings encryption set --require-secure-boot=true
```

or
From a PowerCLI command prompt while connected to the ESXi host, run the following
commands:
$esxcli = Get-EsxCli -v2
$arguments = $esxcli.system.settings.encryption.set.CreateArgs()
$arguments.requiresecureboot = $true
$esxcli.system.settings.encryption.set.Invoke($arguments)
Evacuate the host and gracefully reboot for changes to take effect.

## 1.74 ESXI-70-000097 The ESXi Common Information Model (CIM) service must be disabled. (Manual)

Level: CAT II

From the vSphere Client, go to Hosts and Clusters.
Select the ESXi Host \>\> Configure \>\> System \>\> Services.
Select the "CIM Server" service. If the service is started, click "Stop".
Click "Edit Startup Policy...". Select "Start and stop manually". Click "OK".
or
From a PowerCLI command prompt while connected to the ESXi host, run the following
commands:
Get-VMHost | Get-VMHostService | Where {$.Label -eq "CIM Server"} | Set-
VMHostService -Policy Off
Get-VMHost | Get-VMHostService | Where {$.Label -eq "CIM Server"} | Stop-
VMHostService

## 1.75 ESXI-70-000274 The ESXi host SSH daemon must be configured to only use FIPS 140-2 validated ciphers. (Manual)

Level: CAT II

From an ESXi shell, add or correct the following line in "/etc/ssh/sshd_config":
Ciphers aes256-gcm@openssh.com,aes128-gcm@openssh.com,aes256-ctr,aes192-
ctr,aes128-ctr
