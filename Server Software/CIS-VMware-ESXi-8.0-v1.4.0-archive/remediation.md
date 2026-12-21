# Remediation steps - CIS VMware ESXi 8.0 Benchmark v1.4.0 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Host hardware must have auditable, authentic, and up to date system & device firmware (Manual)

Level: L1

Proposed remediation guidelines:
1. Verify the exact server model and hardware components.
2. Obtain firmware only from the OEM/vendor:
o Dell
o HPE
o Lenovo
o Cisco
o etc.
3. Verify that the proposed firmware and associated ESXi
driver are supported for your ESXi 8 release.
4. Place the ESXi host in maintenance mode.
5. Apply firmware through the vendor-supported mechanism (for example):
o Dell iDRAC / OpenManage
o HPE iLO / SPP
o Lenovo XClarity
o Cisco UCS Manager
o Vendor bootable firmware package
o Vendor Hardware Support Manager
6. Reboot the physical host if required.
7. Re-run the firmware inventory.
8. Confirm device/driver/firmware compatibility.
9. Exit maintenance mode.

## 1.2 Host hardware must enable UEFI Secure Boot (Manual)

Level: L1

You must enable the physical server's UEFI Secure Boot in the server BIOS/UEFI.
1. Put the non-compliant Host into maintenance mode:
vim-cmd hostsvc/maintenance_mode_enter
2. Verify Secure Boot compatibility:
/usr/lib/vmware/secureboot/bin/secureBoot.py -c
3. Restart the ESXi host with the reboot command.
4. on the ESXI physical host BIOS/UEFI configuration, ensure that "boot mode" is
UEFI
5. Under Boot or Security menus, look for "Secure Boot" and set it to "Enabled".
6. Save all modified firmware changes and reboot the ESXi host.
7. Verify results.

## 1.3 Host hardware must enable Intel TXT, if available (Manual)

Level: L1

Place the ESXi host into maintenance mode and reboot the physical server. Enter the
system BIOS/UEFI configuration and enable TPM 2.0 and Intel Trusted Execution
Technology (TXT), where supported. Save the firmware configuration and perform a full
reboot.

## 1.4 Host hardware must enable and configure a TPM 2.0 (Manual)

Level: L1

1. Place the host in maintenance mode.
2. reboot into BIOS/UEFI.
3. Enable and activate the TPM
4. Select TPM 2.0 mode, and ensure UEFI/Secure Boot prerequisites required by
the server vendor are enabled.
5. Save changes.
6. reboot with command reboot
7. Verify again with esxcli hardware trustedboot get and esxcli system settings
encryption get.

## 1.5 Host integrated hardware management controller must be secure (Manual)

Level: L1

Configure the controller according to the organization's secure-management baseline.

## 1.6 Host integrated hardware management controller must enable time synchronization (Manual)

Level: L1

1. Enable NTP or the vendor-supported automatic time synchronization service.
2. Enter the organization's approved NTP servers.
3. Configure multiple authoritative NTP sources where supported.
4. Configure the appropriate time zone.
5. Save/apply the configuration.

## 1.7 Host integrated hardware management controller must enable remote logging of events (Manual)

Level: L1

Locate the controller's Syslog, Remote Logging, Event Forwarding, or equivalent
configuration and:
1. Enable remote event logging.
2. Configure the hostname or IP address of the approved centralized log collector.
3. Configure the appropriate port and protocol.
4. Use TLS or another protected transport where supported.
5. Select the required event categories, including hardware, security,
authentication, firmware, and administrative events.
6. Save the configuration.

## 1.8 Host integrated hardware management controller must secure authentication (Manual)

Level: L2

Recommended remediations by configuring authentication according to the approved
security baseline:
1. Change all default passwords.
2. Disable or rename default accounts where the platform permits.
3. Create individually assigned administrator accounts.
4. Remove or disable unused accounts.
5. Enforce strong password complexity and minimum-length requirements.
6. Configure account lockout or login throttling after repeated authentication
failures.
7. Enable MFA where supported.
8. Integrate the controller with approved centralized authentication such as Active
Directory, LDAP, RADIUS, or TACACS+ where supported.
9. Use role-based access control and grant only the privileges required for each
administrative role.
10. Disable anonymous or unauthenticated management services.
11. Restrict management access to approved management networks.
12. Ensure web, API, and remote-console authentication uses TLS or another
encrypted transport.
13. Verify successful and failed authentication attempts are logged and forwarded to
the approved logging system.

## 1.9 Host hardware must enable AMD SEV-ES, if available (Manual)

Level: L2

1. Place the ESXi host into maintenance mode and reboot the physical server.
2. Enter the server BIOS/UEFI configuration and enable the AMD virtualization and
memory-encryption features required by the platform.

## 1.10 Host hardware must enable Intel SGX, if available (Manual)

Level: L2

1. Place the ESXi host into maintenance mode
2. Reboot the physical server
3. Enter the server BIOS/UEFI configuration and enable Intel SGX.

## 1.11 Host hardware must secure unused external hardware ports (Manual)

Level: L2

1. Place the ESXi host into maintenance mode if remediation will require a reboot.
2. Access the server BIOS/UEFI or hardware-management controller and disable
unused external interfaces.

## 1.12 Host integrated hardware management controller must deactivate internal networking (Manual)

Level: L2

To disable ESXi BMC internal networking:
1. execute esxcfg-advcfg -s 0 /Net/BMCNetworkEnable
2. execute esxcfg-advcfg -g /Net/BMCNetworkEnable
Looking for: Value of BMCNetworkEnable is 0

## 2.1 Host must run software that has not reached End of General Support status (Manual)

Level: L1

To remediate this recommendation, upgrade the host to an ESXi release/build that is
still within Broadcom General Support. Use vSphere Lifecycle Manager or the vendor-
supported image, validate hardware compatibility first, place the host in maintenance
mode, remediate/upgrade, reboot, and verify the new build.

## 2.2 Host must have all software updates installed (Manual)

Level: L1

Use VMware Lifecycle Manager to update and upgrade hosts when ESXi is managed
through VMware vCenter. For standalone hosts use esxcli or API-driven methods for
applying updates.
Employ a process to keep ESXi hosts up to date with patches in accordance with
industry standards and internal guidelines. Leverage the VMware Lifecycle Manager to
test and apply patches as they become available.

## 2.3 Host must enable Secure Boot enforcement (Manual)

Level: L1

1. Enable UEFI Secure Boot and TPM 2.0 on the hardware.
2. Configure ESXi secure configuration/Secure Boot enforcement using the
supported vSphere/ESXCLI procedure for the installed ESXi 8 build.
3. Reboot if required and verify both
secureBoot.py -s and esxcli system settings encryption get

## 2.4 (Host image profile acceptance level must be PartnerSupported or higher (Automated)

Level: L1

To verify the host image profile acceptance level perform the following:
1. From the vSphere Web Client, select the host.
2. Click Configure, then under System select Security Profile.
3. Under Host Image Profile Acceptance Level select Edit
4. In the dropdown select one of the following - VMware Certified, VMware
Accepted, or Partner Supported.
To implement the recommended configuration state, run the following PowerCLI
command (in the example code, the level is Partner Supported):

```text
# Set the Software AcceptanceLevel for each host<span>
Foreach ($VMHost in Get-VMHost ) {
 $ESXCli = Get-EsxCli -VMHost $VMHost
 $ESXCli.software.acceptance.Set("PartnerSupported")
}
```

## 2.5 Host must only run binaries delivered via signed VIB (Manual)

Level: L1

1. Remove unauthorized VIBs and set the kernel option with
esxcli system settings kernel set -s execInstalledOnly -v TRUE
2. Reboot if the command or build indicates a reboot is required
3. Re-run the audit command and confirm only approved signed VIB-delivered
binaries are executable.

## 2.6 Host must have reliable time synchronization sources (Automated)

Level: L1

To enable and properly configure NTP synchronization, perform the following from the
vSphere web client:
1. Select a host
2. Click Configure then expand System then select Time Configuration.
3. Select Edit next to Network Time Protocol
4. Select the Enable box, then fill in the appropriate NTP Servers.
5. in the NTP Service Startup Policy drop down select Start and stop with
host.
6. Click OK.
To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Set the NTP Settings for all hosts
# If an internal NTP server is used, replace pool.ntp.org with
# the IP address or the Fully Qualified Domain Name (FQDN) of the internal NTP server
$NTPServers = "pool.ntp.org", "pool2.ntp.org"
Get-VMHost | Add-VmHostNtpServer $NTPServers
```

## 2.7 Host must have time synchronization services enabled and running (Manual)

Level: L1

1. Configure approved NTP servers
2. Enable the NTP client firewall ruleset if required
3. Set the NTP service startup policy to start and stop with the host, and start the
service.
Example: esxcli system ntp set --enabled true after configuring approved
servers. Verify synchronization after remediation.

## 2.8 Host must require TPM-based configuration encryption (Manual)

Level: L1

1. Ensure TPM 2.0 and Secure Boot are enabled.
2. Take a backup of the ESXi recovery key
3. Configure the host to use TPM-backed configuration encryption using the
supported ESXi secure-configuration procedure.
4. Reboot if required with the reboot command
5. Re-run esxcli system settings encryption get

## 2.9 Host must not suppress warnings about unmitigated hyperthreading vulnerabilities (Manual)

Level: L1

1. Utilize the administrative PowerCLI session:
execute Get-VMHost | Get-AdvancedSetting -Name
UserVars.SuppressHyperthreadWarning | Set-AdvancedSetting -Value
0 -Confirm:$false

## 2.10 Host must restrict inter-VM transparent page sharing (Automated)

Level: L1

From the vSphere Web Client:
1. Select a host
2. Click Configure then expand System then select Advanced System settings.
3. Click Edit then Filter for Mem.ShareForceSalting.
4. Set the value to 2.
5. Click OK.
Additionally, the following PowerCLI command can be used:

```text
Get-VMHost | Get-AdvancedSetting -Name Mem.ShareForceSalting | Set-AdvancedSetting -Value 2
```

## 2.11 Host must use sufficient entropy for cryptographic operations (Manual)

Level: L1

1. Set the kernel option with:
esxcli system settings kernel set -s disableHwrng -v FALSE
2. Reboot if required by the host/build and verify the configured and runtime values
are FALSE.

## 2.12 Host must enable volatile key destruction (Manual)

Level: L2

1. Utilize the administrative PowerCLI session.
2. Execute:
Get-VMHost | Get-AdvancedSetting -Name Mem.MemEagerZero | Set-
AdvancedSetting -Value 1 -Confirm:$false

## 3.1 Host should deactivate SSH (Automated)

Level: L1

To disable SSH, perform the following:
1. From the vSphere Web Client, select the host.
2. Select Configure then expand System and select Services.
3. Click on SSH then click Edit Startup Policy.
4. Set the Startup Policy is set to Start and Stop Manually.
5. Click OK.
6. While ESXi Shell is still selected click Stop.
Alternately, use the following PowerCLI command:

```text
# Set SSH to start manually rather than automatically for all hosts
Get-VMHost | Get-VMHostService | Where { $_.key -eq "TSM-SSH" } | Set-VMHostService -Policy Off
```

## 3.2 Host must deactivate the ESXi shell (Automated)

Level: L1

To disable the ESXi shell, perform the following:
1. From the vSphere Web Client, select the host.
2. Select Configure then expand System and select Services.
3. Click on ESXi Shell then click Edit Startup Policy.
4. Set the Startup Policy is set to Start and Stop Manually.
5. Click on OK.
Alternately, use the following PowerCLI command:

```text
# Set the ESXi shell to start manually rather than automatically for all hosts
Get-VMHost | Get-VMHostService | Where { $_.key -eq "TSM" } | Set-VMHostService -Policy Off
```

## 3.3 Host must deactivate the ESXi Managed Object Browser (MOB) (Automated)

Level: L1

To disabled MOB, perform the following from the vSphere Web Client:
1. Select a host
2. Click Configure then expand System then select Advanced System Settings.
3. Click Edit then search for Config.HostAgent.plugins.solo.enableMob
4. Set the value to false.
5. Click OK.
Note: You cannot disable the MOB while a host is in lockdown mode.
Note 2: You must disable MOB from the vSphere interface not via the vim-cmd
command.

## 3.4 Host must deactivate SLP (Manual)

Level: L1

1. Stop SLP if running:
/etc/init.d/slpd stop
Note: Confirm no operational dependency requires SLP before disabling it.

## 3.5 Host must deactivate CIM (Manual)

Level: L1

Prerequisite Confirm monitoring/storage integrations do not require CIM/WBEM. If not
required:
1. Disable WBEM/CIM using: esxcli system wbem set --enable false

## 3.6 Host should deactivate SNMP (Manual)

Level: L1

1. Disable SNMP when not required with:
esxcli system snmp set --enable false
If SNMP is required, restrict targets/communities, prefer secure SNMP configurations
supported by the environment, and limit the ESXi firewall ruleset to authorized
management networks.

## 3.7 Host must automatically terminate idle DCUI sessions (Automated)

Level: L1

To correct the DCUI timeout setting, perform the following steps:
1. From the vSphere Web Client, select the host.
2. Click Configure, then under System select Advanced System Settings.
3. Select Edit then enter UserVars.DcuiTimeOut in the filter.
4. Click in the box for the current value, then set the value to 600 seconds or less.
Alternately, use the following PowerCLI command:

```text
Get-VMHost | Get-AdvancedSetting -Name UserVars.DcuiTimeOut | Set-AdvancedSetting -Value 600
```

## 3.8 Host must automatically terminate idle shells (Automated)

Level: L1

To set the timeout to the desired value, perform the following from the vSphere web
client:
1. From the vSphere Web Client, select the host.
2. Click Configure then expand System.
3. Select Advanced System Settings then click Edit.
4. Enter ESXiShellInteractiveTimeOut in the filter.
5. Set the value for this parameter is set to the appropriate value (300 seconds or
less).
6. Click OK.
Note: A value of 0 disables the ESXi ShellInteractiveTimeOut.
Alternately, use the following PowerCLI command:

```text
# Set Remove UserVars.ESXiShellInteractiveTimeOut to 300 on all hosts
Get-VMHost | Get-AdvancedSetting -Name 'UserVars.ESXiShellInteractiveTimeOut' | Set-AdvancedSetting -Value "300"
```

## 3.9 Host must automatically deactivate shell services (Automated)

Level: L1

To set the timeout to the desired value, perform the following from the vSphere web
client:
1. From the vSphere Web Client, select the host.
2. Click Configure then expand System.
3. Select Advanced System Settings then click Edit.
4. Enter ESXiShellTimeOut in the filter.
5. Set the value for this parameter is set to 3600 (1 hour) or less
6. Click OK.
Note: A value of 0 disables the ESXiShellTimeOut.
Alternately, run the following PowerCLI command:

```text
# Set UserVars.ESXiShellTimeOut to 3600 on all hosts
Get-VMHost | Get-AdvancedSetting -Name 'UserVars.ESXiShellTimeOut' | Set-AdvancedSetting -Value "3600"
```

## 3.10 Host must not suppress warnings that the shell is enabled (Manual)

Level: L1

From an administrative PowerCLI session.
1. Execute Get-VMHost | Get-AdvancedSetting -Name
UserVars.SuppressShellWarning | Set-AdvancedSetting -Value 0 -
Confirm:$false
2. Shell access should normally remain disabled; do not suppress the warning
when it is enabled.

## 3.11 Host must enforce password complexity (Manual)

Level: L1

To set the password complexity requirements, perform the following PowerCLI
command:

```text
Get-VMHOST | Get-AdvancedSetting -Name “Security.PasswordQualityControl" | Set-AdvancedSetting -Value "retry=3 min=disabled,disabled,disabled,disabled,15"
```

The above requires all passwords to be 15 or more characters long and comprised of at
least one character from four distinct character sets.

## 3.12 Host must lock an account after a specified number of failed login attempts (Automated)

Level: L1

To set the maximum failed login attempts correctly, perform the following steps:
1. From the vSphere Web Client, select the host.
2. Click Configure then expand System.
3. Select Advanced System Settings then click Edit.
4. Enter Security.AccountLockFailures in the filter.
5. Set the value for this parameter to 5.
Alternately, use the following PowerCLI command:

```text
Get-VMHost | Get-AdvancedSetting -Name Security.AccountLockFailures | Set-AdvancedSetting -Value 5
```

## 3.13 Host must unlock accounts after a specified timeout period (Automated)

Level: L1

To set the account lockout to 15 minutes, perform the following:
1. From the vSphere Web Client, select the host.
2. Click Configure then expand System.
3. Select Advanced System Settings then click Edit.
4. Enter Security.AccountUnlockTime in the filter.
5. Set the value for this parameter to 900.
Alternately, use the following PowerCLI command:

```text
Get-VMHost | Get-AdvancedSetting -Name Security.AccountUnlockTime | Set-AdvancedSetting -Value 900
```

## 3.14 Host must configure the password history setting to restrict the reuse of passwords (Manual)

Level: L1

To set the password history 5, perform the following:
1. From the vSphere Web Client, select the host.
2. Click Configure then expand System.
3. Select Advanced System Settings then click Edit.
4. Enter Security.PasswordHistory in the filter.
5. Set the value for this parameter is set to 5.
Alternately, the following PowerCLI command may be used:

```text
Get-VMHost | Get-AdvancedSetting Security.PasswordHistory | Set-AdvancedSetting -Value 5
```

## 3.15 Host must be configured with an appropriate maximum password age (Manual)

Level: L1

1. Set the approved value with Get-VMHost | Get-AdvancedSetting -Name
Security.PasswordMaxDays | Set-AdvancedSetting -Value
\<approved_days\> -Confirm:$false
2. Document any policy-driven value that differs from the benchmark baseline.

## 3.16 Host must configure a session timeout for the API (Manual)

Level: L1

1. Set the approved timeout with:
Get-VMHost | Get-AdvancedSetting -Name
Config.HostAgent.vmacore.soap.sessionTimeout | Set-
AdvancedSetting -Value \<seconds\> -Confirm:$false
2. Validate administrative integrations after the change.

## 3.17 Host must automatically terminate idle host client sessions (Manual)

Level: L1

1. Set the approved idle timeout with
Get-VMHost | Get-AdvancedSetting -Name
UserVars.HostClientSessionTimeout | Set-AdvancedSetting -Value
\<seconds\> -Confirm:$false
2. Reconnect to the Host Client and confirm inactive sessions expire as expected.

## 3.18 Host must have an accurate DCUI.Access list (Manual)

Level: L1

To set a trusted users list for DCUI, perform the following from the vSphere web client:
1. From the vSphere Web Client, select the host.
2. Click Configure then expand System.
3. Select Advanced System Settings then click Edit.
4. Enter DCUI.Access in the filter.
5. Set the DCUI.Access attribute is set to a comma-separated list of the users who
are allowed to override lockdown mode.

## 3.19 Host must have an accurate Exception Users list (Manual)

Level: L1

To correct the membership of the Exception Users list, perform the following in the
vSphere Web Client:
1. Select the host.
2. Click on Configure then expand System and select Security Profile.
3. Select Edit next to Lockdown Mode.
4. Click on Exception Users.
5. Add or delete users as appropriate.
6. Click OK.

## 3.20 Host must enable lockdown mode (Automated)

Level: L1

To enable lockdown mode, perform the following from the vSphere web client:
1. From the vSphere Web Client, select the host.
2. Select Configure then expand System and select Security Profile.
3. Across from Lockdown Mode click on Edit.
4. Click the radio button for Normal or Strict.
5. Click OK.
Alternately, run the following PowerCLI command:

```text
# Enable lockdown mode for each host
Get-VMHost | Foreach { $_.EnterLockdownMode() }
```

## 3.21 Host should enable strict lockdown mode (Automated)

Level: L2

To enable lockdown mode, perform the following from the vSphere web client:
1. From the vSphere Web Client, select the host.
2. Select Configure then expand System and select Security Profile.
3. Across from Lockdown Mode click on Edit.
4. Click the radio button for Strict.
5. Click OK.
Alternately, run the following PowerCLI command:

```text
# Enable lockdown mode for each host
Get-VMHost | Foreach { $_.EnterLockdownMode() }
```

## 3.22 Host must deny shell access for the dcui account (Manual)

Level: L1

Configure the dcui service account to have no shell access using the supported ESXi
account-management mechanism for the installed build, and verify that the account
cannot establish an interactive shell.
Note: It is advised not to manually edit /etc/passwd unless directed by Broadcom
support.

## 3.23 Host must deny shell access for the vpxuser account (Manual)

Level: L2

Do not assign an interactive shell to vpxuser. If the account was altered, restore the
vendor-supported no-shell configuration or reconnect/recreate the vCenter host
management account using supported vCenter procedures.

## 3.24 Host must display a login banner for the DCUI and Host Client (Manual)

Level: L1

Set the approved banner using Get-VMHost | Get-AdvancedSetting -Name
Annotations.WelcomeMessage | Set-AdvancedSetting -Value '\<approved banner\>' -
Confirm:$false, or configure it in Host \> Configure \> System \> Advanced System
Settings. Verify it displays in DCUI/Host Client.

## 3.25 Host must display a login banner for SSH connections (Manual)

Level: L1

1. Configure Banner /etc/issue in the SSH configuration and place the approved
warning text in the referenced file.
2. Restart SSH only if it is authorized to be running; otherwise leave SSH disabled.

## 3.26 Host must enable the highest version of TLS supported (Manual)

Level: L1

Disable unsupported/legacy protocol versions using Broadcom-supported TLS
configuration procedures for ESXi 8 and dependent services. Test vCenter, backup,
monitoring, and API integrations before broad deployment.

## 4.1 Host must configure a persistent log location for all locally stored system logs (Manual)

Level: L1

To configure persistent logging properly, perform the following from the vSphere web
client:
1. Select the host
2. Click Configure then expand System then select Advanced System Settings.
3. Select Edit then enter Syslog.global.LogDir in the filter.
4. Set Syslog.global.logDir to a persistent location specified as
[datastorename] path_to_file where the path is relative to the datastore. For
example, [datastore1] /systemlogs.
5. Click OK.
Alternatively, run the following PowerCLI command:

```text
# Set Syslog.global.logDir for each host
Get-VMHost | Foreach { Set-AdvancedConfiguration -VMHost $_ -Name Syslog.global.logDir -Value "<NewLocation>" }
```

## 4.2 Host must transmit system logs to a remote log collector (Automated)

Level: L1

To configure remote logging properly, perform the following from the vSphere web
client:
1. Select the host
2. Click Configure then expand System then select Advanced System Settings.
3. Select Edit then enter Syslog.global.logHost in the filter.
4. Set the Syslog.global.logHost to the hostname or IP address of the central
log server.
5. Click OK.
Alternately, run the following PowerCLI command:

```text
# Set Syslog.global.logHost for each host
Get-VMHost | Foreach { Set-AdvancedSetting -VMHost $_ -Name Syslog.global.logHost -Value "<NewLocation>" }
```

Note: When setting a remote log host, it is also recommended to set the
"Syslog.global.logDirUnique" to true. You must configure the syslog settings for each
host.

## 4.3 Host must log sufficient information for events (Manual)

Level: L1

1. Increase the number of rotations and/or individual log size
2. esxcli system syslog config logger set --id=vmkernel --rotate=15
--size=10240
3. esxcli system syslog config logger set --id=hostd --rotate=15 --
size=10240

## 4.4 Host must set the logging informational level to info (Manual)

Level: L1

Using the vSphere client:
Host → Configure → System → Advanced System Settings → Syslog.global.logLevel
Set: info
Execute command: esxcli system syslog config get | grep "Log Level"
Verify - Log Level: info

## 4.5 Host must deactivate log filtering (Manual)

Level: L1

1. Disable log filtering
2. execute command: esxcli system syslog config logfilter set --log-
filtering-enabled=false
3. execute: Get-VMHost | Get-AdvancedSetting -Name
"Syslog.global.logFiltersEnable"
passing value is: False

## 4.6 Host must enable audit record logging (Manual)

Level: L1

To enable local audit-record logging:
1. Execute command: esxcli system auditrecords local enable
2. Verify remediation with: esxcli system auditrecords get
3. passing results: Audit Record Storage Active: true

## 4.7 Host must configure a persistent log location for all locally stored audit records (Manual)

Level: L1

Configure a persistent datastore location with:
esxcli system auditrecords local set \ --
directory=/vmfs/volumes/\<Datastore-UUID\>/audit/\<hostname\>
then
esxcli system auditrecords local enable
verify compliance with: esxcli system auditrecords get
compliant results = Audit Record Storage Active: true Audit Record Storage Directory:
/vmfs/volumes/\<Datastore-UUID\>/audit/\<hostname\>

## 4.8 Host must store one week of audit records (Manual)

Level: L1

Increase the local audit-record storage capacity to store at least 7 days worth of audit
logs.
execute: esxcli system auditrecords local set --size=\<MiB\>

## 4.9 Host must transmit audit records to a remote log collector (Manual)

Level: L1

To configure remote logging properly, perform the following from the vSphere web
client:
1. Select the host
2. Click Configure then expand System then select Advanced System Settings.
3. Select Edit then enter Syslog.global.logHost in the filter.
4. Set the Syslog.global.logHost to the hostname or IP address of the central
log server.
5. Click OK.
Alternately, run the following PowerCLI command:

```text
# Set Syslog.global.logHost for each host
Get-VMHost | Foreach { Set-AdvancedSetting -VMHost $_ -Name Syslog.global.logHost -Value "<NewLocation>" }
```

Note: When setting a remote log host, it is also recommended to set the
"Syslog.global.logDirUnique" to true. You must configure the syslog settings for each
host.

## 4.10 Host must verify certificates for TLS remote logging endpoints (Manual)

Level: L1

Execute command: esxcli system syslog config set --check-ssl-certs=true
Verify with: esxcli system syslog config get
remediated result should include: ssl://

## 4.11 Host must use strict x509 verification for TLS-enabled remote logging endpoints (Manual)

Level: L1

Utilize PowerCLI to remediate
\</\> Powershell

```text
Get-VMHost |
    Get-AdvancedSetting -Name "Syslog.global.certificate.strictX509Compliance" |
    Set-AdvancedSetting -Value $true -Confirm:$false
```

Verify with

```text
Get-VMHost |
    Get-AdvancedSetting -Name "Syslog.global.certificate.strictX509Compliance"
```

Expected Calue is: Value = True

## 5.1 Host firewall must only allow traffic from authorized networks (Manual)

Level: L1

To properly restrict access to services running on an ESXi host, perform the following
from the vSphere web client:
1. Select a host
2. Click Configure then expand System then select Firewall.
3. Click Edit to view services which are enabled (indicated by a check).
4. For each enabled service, (e.g., ssh, vSphere Web Access, http client) provide a
list of allowed IP addresses.
5. Click OK.

## 5.2 Host must block network traffic by default (Manual)

Level: L1

1. Enable the ESXi firewall if disabled and disable unnecessary rulesets.
2. Use: esxcli network firewall set --enabled true
3. Configure only the required rulesets for documented services.

## 5.3 Host must restrict use of the dvFilter network API (Manual)

Level: L1

To remove the configuration for the dvfilter network API, perform the following from the
vSphere web client:
1. From the vSphere web client, select the host and click Configure then expand
System
2. Click on Advanced System Settings then Edit.
3. Search for Net.DVFilterBindIpAddress in the filter.
4. Set Net.DVFilterBindIpAddress has an empty value.
5. If an appliance is being used, make sure the value of this parameter is set to the
proper IP address.
6. Enter the proper IP address.
7. Click OK.
To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Set Net.DVFilterBindIpAddress to null on all hosts
Get-VMHost HOST1 | Foreach { Set-AdvancedSetting -VMHost $_ -Name Net.DVFilterBindIpAddress -IPValue "" }
```

## 5.4 Host must filter Bridge Protocol Data Unit (BPDU) packets (Manual)

Level: L1

From an administrative PowerCLI session:
Execute -

```text
Get-VMHost | Get-AdvancedSetting -Name Net.BlockGuestBPDU | Set-AdvancedSetting -Value 1 -Confirm:$false.
```

Validate network appliances/virtual switching workloads before enforcing this setting.

## 5.5 Host should deactivate virtual hardware management network interfaces (Manual)

Level: L2

To remediate this recommendation, remove or deactivate unnecessary virtual hardware
management VMkernel interfaces and associated port groups. Keep out-of-band
BMC/iDRAC/iLO management on dedicated physical management networks wherever
possible.

## 5.6 Host should reject forged transmits on standard virtual switches and port groups (Automated)

Level: L1

To set the policy to reject forged transmissions, perform the following:
1. From the vSphere Web Client, select the host.
2. Click Configure then expand Networking.
3. Select Virtual switches then click Edit.
4. Click on Security.
5. Set Forged transmits to Reject in the dropdown.
6. Click on OK.
Alternately, the following ESXi shell command may be used:

```text
# esxcli network vswitch standard policy security set -v vSwitch2 -f false
```

## 5.7 Host should reject MAC address changes on standard virtual switches and port groups (Automated)

Level: L1

To set the policy to reject, perform the following:
1. From the vSphere Web Client, select the host.
2. Click Configure then expand Networking.
3. Select Virtual switches then click Edit.
4. Click on Security.
5. Set MAC address changes to Reject in the dropdown.
6. Click on OK.
Alternately, perform the following using the ESXi shell:

```text
# esxcli network vswitch standard policy security set -v vSwitch2 -m false
```

## 5.8 Host should reject promiscuous mode requests on standard virtual switches and port groups (Automated)

Level: L1

To set the policy to reject, perform the following:
1. From the vSphere Web Client, select the host.
2. Click Configure then expand Networking.
3. Select Virtual switches then click Edit.
4. Click on Security.
5. Set Promiscuous mode to Reject in the dropdown.
6. Click on OK.
Alternately, perform the following via the ESXi shell:

```text
# esxcli network vswitch standard policy security set -v vSwitch2 -p false
```

## 5.9 Host must restrict access to a default or native VLAN on standard virtual switches (Automated)

Level: L1

To stop using the native VLAN ID for port groups, perform the following:
1. From the vSphere Web Client, select the host.
2. Click Configure then expand Networking.
3. Select Virtual switches.
4. Expand the Standard vSwitch.
5. View the topology diagram of the switch, which shows the various port groups
associated with that switch.
6. For each port group on the vSwitch, verify and record the VLAN IDs used.
7. If a VLAN ID change is needed, click the name of the port group in the topology
diagram of the virtual switch.
8. Click the Edit settings option.
9. In the Properties section, enter an appropriate name in the Network label field.
10. In the VLAN ID dropdown select or type a new VLAN.
11. Click OK.

## 5.10 Host must restrict the use of Virtual Guest Tagging (VGT) on standard virtual switches (Automated)

Level: L1

To set port groups to values other than 4095 and 0 unless VGT is required, perform the
following:
1. From the vSphere Web Client, select the host.
2. Click Configure then expand Networking.
3. Select Virtual switches.
4. Expand the Standard vSwitch.
5. View the topology diagram of the switch, which shows the various port groups
associated with that switch.
6. For each port group on the vSwitch, verify and record the VLAN IDs used.
7. If a VLAN ID change is needed, click the name of the port group in the topology
diagram of the virtual switch.
8. Click the Edit settings option.
9. In the Properties section, enter an appropriate name in the Network label field.
10. In the VLAN ID dropdown select or type a new VLAN.
11. Click OK.

## 5.11 Host must isolate management communications (Manual)

Level: L1

To remediate this recommendation, create or move management VMkernel interfaces
to dedicated management port groups/VLANs, apply firewall/ACL restrictions, and
remove management service flags from interfaces that do not require them. Test
vCenter connectivity before deleting the old path.

## 6.1.1 Host CIM services, if enabled, must limit access (Manual)

Level: L1

To limit CIM access, perform the following:
1. Create a limited-privileged service account for CIM and other third-party
applications.
2. This account should access the system via vCenter.
3. Give the account the CIM Interaction privilege only. This will enable the
account to obtain a CIM ticket, which can then be used to perform both read and
write CIM operations on the target host. If an account must connect to the host
directly, this account must be granted the full "Administrator" role on the host.
This is not recommended unless required by the monitoring software being used.
Alternately, run the following PowerCLI command:

```text
# Create a new host user account -Host Local connection required-
New-VMHostAccount -ID ServiceUser -Password <password> -UserAccount
```

## 6.2.1 Host must isolate storage communications (Manual)

Level: L1

The remediation procedures to properly segregate SAN activity are SAN vendor or
product-specific.
In general, with ESXi hosts, use a single-initiator zoning or a single-initiator-single-target
zoning. The latter is a preferred zoning practice. Using the more restrictive zoning
prevents problems and misconfigurations that can occur on the SAN.

## 6.2.2 Host must ensure all datastores have unique names (Manual)

Level: L1

## 6.3.1 Host iSCSI client, if enabled, must employ bidirectional/mutual CHAP authentication (Automated)

Level: L1

To enable bidirectional CHAP authentication for iSCSI traffic, perform the following:
1. From the vSphere Web Client, select the host.
2. Click Configure then expand Storage.
3. Select Storage Adapters then select the iSCSI Adapter.
4. Under Properties click on Edit next to Authentication.
5. Next to Authentication Method select Use bidirectional CHAP from the
dropdown.
6. Specify the outgoing CHAP name.
• Make sure that the name you specify matches the name configured on the
storage side.
o To set the CHAP name to the iSCSI adapter name, select "Use initiator
name".
o To set the CHAP name to anything other than the iSCSI initiator name,
deselect "Use initiator name" and type a name in the Name text box.
8. Enter an outgoing CHAP secret to be used as part of authentication. Use the
same secret as your storage side secret.
9. Specify incoming CHAP credentials. Make sure your outgoing and incoming
secrets do not match.
10. Click OK.
11. Click the second to last symbol labeled Rescan Adapter.
Alternately, run the following PowerCLI command:

```text
# Set the Chap settings for the Iscsi Adapter
Get-VMHost | Get-VMHostHba | Where {$_.Type -eq "Iscsi"} | Set-VMHostHba # Use desired parameters here
```

## 6.3.2 Host iSCSI client, if enabled, must employ unique CHAP authentication secrets (Manual)

Level: L1

To change the values of CHAP secrets so they are unique, perform the following:
1. From the vSphere Web Client, select the host.
2. Click Configure then expand Storage.
3. Select Storage Adapters then select the iSCSI Adapter.
4. Under Properties click on Edit next to Authentication.
5. Next to Authentication Method specify the authentication method from the
dropdown.
o None
o Use unidirectional CHAP if required by target
o Use unidirectional CHAP unless prohibited by target
o Use unidirectional CHAP
o Use bidirectional CHAP
6. Specify the outgoing CHAP name.
• Make sure that the name you specify matches the name configured on the
storage side.
o To set the CHAP name to the iSCSI adapter name, select "Use initiator
name".
o To set the CHAP name to anything other than the iSCSI initiator name,
deselect "Use initiator name" and type a name in the Name text box.
8. Enter an outgoing CHAP secret to be used as part of authentication. Use the
same secret as your storage side secret.
9. If configuring with bidirectional CHAP, specify incoming CHAP credentials.
• Make sure your outgoing and incoming secrets do not match.
10. If configuring with bidirectional CHAP, specify incoming CHAP credentials.
• Make sure your outgoing and incoming secrets do not match.
11. Click OK.
12. Click the second to last symbol labeled Rescan Adapter

## 6.4.1 Host SNMP services, if enabled, must limit access (Manual)

Level: L1

To correct the SNMP configuration, perform the following from the ESXi Shell or vCLI:
1. If SNMP is not needed, disable it by running:

```text
esxcli system snmp set --enable false
```

2. If SNMP is needed, refer to the vSphere Monitoring and Performance guide,
chapter 8 for steps to configure it.
Additionally, the following PowerCLI command may be used to implement the
configuration:

```text
# Update the host SNMP Configuration (single host connection required)
Get-VmHostSNMP | Set-VMHostSNMP -Enabled:$true -ReadOnlyCommunity '<secret>'
```

Notes:
• SNMP must be configured on each ESXi host
• SNMP settings can be configured using Host Profiles

## 6.5.1 Host SSH daemon, if enabled, must use FIPS 140-2/140-3 validated ciphers (Manual)

Level: L1

To remediate this recommendation, configure the SSH daemon to use only the
approved FIPS-capable cipher list supported by the installed ESXi build. Validate
access from approved administration clients before deploying broadly.

## 6.5.2 Host SSH daemon, if enabled, must use FIPS 140-2/140-3 validated cryptographic modules (Manual)

Level: L1

To remediate this recommendation, remove unsupported SSH/cryptographic binaries
and restore the signed ESXi components from an approved image/profile. Keep ESXi
patched so the validated cryptographic modules remain current.

## 6.5.3 Host SSH daemon, if enabled, must not allow use of gateway ports (Manual)

Level: L1

To remediate this recommendation, set GatewayPorts no in the supported ESXi SSH
configuration. Restart SSH only during an authorized maintenance/admin window and
verify the effective setting.

## 6.5.4 Host SSH daemon, if enabled, must not allow host-based authentication (Manual)

Level: L1

To remediate this recommendation, set HostbasedAuthentication no, restart SSH if
it is authorized to run, and verify host-based authentication is rejected.

## 6.5.5 Host SSH daemon, if enabled, must set a timeout count on idle sessions (Manual)

Level: L1

To remediate this recommendation, set ClientAliveCountMax to the approved value,
then restart SSH if enabled and test that inactive sessions are closed after the
configured interval/count.

## 6.5.6 Host SSH daemon, if enabled, must set a timeout interval on idle sessions (Manual)

Level: L1

To remediate this recommendation, set ClientAliveInterval to the approved number
of seconds. Restart SSH if enabled and validate timeout behavior together with
ClientAliveCountMax.

## 6.5.7 Host SSH daemon, if enabled, must display the system login banner before granting access (Manual)

Level: L1

To remediate this recommendation, configure the approved SSH banner file and
Banner directive. Restart SSH only if enabled/authorized and confirm the banner
appears before authentication.

## 6.5.8 Host SSH daemon, if enabled, must ignore .rhosts files (Manual)

Level: L1

To remediate this recommendation, set IgnoreRhosts yes, restart SSH if authorized,
and verify .rhosts-based trust is ignored.

## 6.5.9 Host SSH daemon, if enabled, must disable stream local forwarding (Manual)

Level: L1

To remediate this recommendation, set AllowStreamLocalForwarding no, restart
SSH if authorized, and verify stream-local forwarding cannot be established.

## 6.5.10 Host SSH daemon, if enabled, must disable TCP forwarding (Manual)

Level: L1

To remediate this recommendation, set AllowTcpForwarding no, restart SSH if
authorized, and test that TCP forwarding is blocked. Document any approved exception.

## 6.5.11 Host SSH daemon, if enabled, must not permit tunnels (Manual)

Level: L1

To remediate this recommendation, set PermitTunnel no, restart SSH if authorized,
and verify SSH tunnel devices cannot be created.

## 6.5.12 Host SSH daemon, if enabled, must not permit user environment settings (Manual)

Level: L1

To remediate this recommendation, set PermitUserEnvironment no, restart SSH if
authorized, and verify users cannot alter the SSH environment through per-user
environment settings.

## 7.1 Virtual machines must enable Secure Boot (Manual)

Level: L2

The following PowerCLI command may be used:

```text
$VMobj = (Get-VM -Name $VM)
$ConfigSpec = New-Object VMware.Vim.VirtualMachineConfigSpec
$bootOptions = New-Object VMware.Vim.VirtualMachineBootOptions $bootOptions.EfiSecureBootEnabled = $true
$ConfigSpec.BootOptions = $bootOptions
$task = $VMobj.ExtensionData.ReconfigVM_Task($ConfigSpec)
```

## 7.2 Virtual machines must require encryption for vMotion (Manual)

Level: L1

The following PowerCLI command may be used:

```text
$VMview = Get-VM -Name $VM | Get-View
$ConfigSpec = New-Object VMware.Vim.VirtualMachineConfigSpec $ConfigSpec.MigrateEncryption = New-Object VMware.Vim.VirtualMachineConfigSpecEncryptedVMotionModes $ConfigSpec.MigrateEncryption = "required" $VMview.ReconfigVM_Task($ConfigSpec)
```

## 7.3 Virtual machines must require encryption for Fault Tolerance (Manual)

Level: L1

The following PowerCLI command may be used:

```text
$VMview = Get-VM -Name $VM | Get-View
$ConfigSpec = New-Object VMware.Vim.VirtualMachineConfigSpec $ConfigSpec.FtEncryptionMode = New-object VMware.Vim.VirtualMachineConfigSpecEncryptedFtModes $ConfigSpec.FtEncryptionMode = "ftEncryptionRequired" $VMview.ReconfigVM_Task($ConfigSpec)
```

## 7.4 Virtual machines should deactivate 3D graphics features when not required (Automated)

Level: L2

The following PowerCLI command may be used:

```text
Get-VM -Name $VM | Get-AdvancedSetting mks.enable3d | Set-AdvancedSetting -Value FALSE
```

## 7.5 Virtual machines must be configured to lock when the last console connection is closed (Manual)

Level: L1

The following PowerCLI command may be used:
If the audit returns blank or the value is not yet set

```text
Get-VM -Name $VM | New-AdvancedSetting -Name tools.guest.desktop.autolock $True
```

otherwise use

```text
Get-VM | get-AdvancedSetting -Name tools.guest.desktop.autolock | set-advancedsetting -Value $True
```

## 7.6 Virtual machines must limit console sharing. (Automated)

Level: L1

To set this configuration utilize the vSphere interface as follows:
1. Select the VM then select Actions followed by Edit Settings.
2. Click on the VM Options tab then expand Advanced.
3. Click on EDIT CONFIGURATION.
4. Click on ADD CONFIGURATION PARAMS then input
RemoteDisplay.maxConnections with a value of 1.
5. Click OK, then OK again.
Alternatively, run the following PowerCLI command for VMs that do not specify the
setting:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "RemoteDisplay.maxConnections" -value 1
```

Run the following PowerCLI command for VMs that specify the setting but have the
wrong value for it:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "RemoteDisplay.maxConnections" -value 1 -Force
```

## 7.7 Virtual machines must limit PCI/PCIe device passthrough functionality (Automated)

Level: L1

The following PowerCLI command can be used:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "pciPassthru*.present" -value "false"
```

## 7.8 Ensure unauthorized modification and disconnection of devices is disabled (Automated)

Level: L1

To prevent unauthorized device modifications and disconnections, run the following
PowerCLI command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.device.edit.disable" -value $true
```

## 7.9 Virtual machines must prevent unauthorized connection of devices (Automated)

Level: L1

To prevent unauthorized device connections, run the following PowerCLI command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.device.connectable.disable" -value $true
```

## 7.10 Virtual machines must remove unnecessary audio devices (Manual)

Level: L1

To remediate this recommendation, power off the VM when required, remove
unnecessary sound/audio devices from Virtual Hardware, and validate the guest
application after the change. Document any approved exception.

## 7.11 Virtual machines must remove unnecessary AHCI devices (Manual)

Level: L1

To remediate this recommendation, power off the VM if required and remove unused
AHCI/SATA controllers only after removing or moving dependent devices. Do not
remove a controller that is actively backing a required virtual disk.

## 7.12 Virtual machines must remove unnecessary USB/XHCI devices (Automated)

Level: L1

To disconnect all USB devices from VMs, run the following PowerCLI command:

```text
# Remove all USB Devices attached to VMs
Get-VM | Get-USBDevice | Remove-USBDevice
```

The VM will need to be powered off for this change to take effect.

## 7.13 Virtual machines must remove unnecessary serial port devices (Automated)

Level: L1

To disconnect all serial ports from VMs, run the following PowerCLI command:

```text
# In this Example you will need to add the functions from this post: http://blogs.vmware.com/vipowershell/2012/05/working-with-vm-devices-in-powercli.html
# Remove all Serial Ports attached to VMs
Get-VM | Get-SerialPort | Remove-SerialPort
```

The VM will need to be powered off for this change to take effect.

## 7.14 Virtual machines must remove unnecessary parallel port devices (Automated)

Level: L1

To disconnect all parallel ports from VMs, run the following PowerCLI command:

```text
# In this Example you will need to add the functions from this post: http://blogs.vmware.com/vipowershell/2012/05/working-with-vm-devices-in-powercli.html
# Remove all Parallel Ports attached to VMs
Get-VM | Get-ParallelPort | Remove-ParallelPort
```

The VM will need to be powered off for this change to take effect.

## 7.15 Virtual machines must remove unnecessary CD/DVD devices (Automated)

Level: L2

To disconnect all CD/DVD drives from VMs, run the following PowerCLI command:

```text
# Remove all CD/DVD Drives attached to VMs
Get-VM | Get-CDDrive | Remove-CDDrive
```

The VM will need to be powered off for this change to take effect.

## 7.16 Virtual machines must remove unnecessary floppy devices (Automated)

Level: L1

To disconnect all floppy drives from VMs, run the following PowerCLI command:

```text
# Remove all Floppy drives attached to VMs
Get-VM | Get-FloppyDrive | Remove-FloppyDrive
```

The VM will need to be powered off for this change to take effect.

## 7.17 Virtual machines must deactivate console drag and drop operations (Automated)

Level: L1

To set this configuration utilize the vSphere interface as follows:
1. Select the VM then select Actions followed by Edit Settings.
2. Click on the VM Options tab then expand Advanced.
3. Click on EDIT CONFIGURATION.
4. Click on ADD CONFIGURATION PARAMS then input
isolation.tools.dnd.disable with a value of TRUE.
5. Click OK, then OK again.
To explicitly disable VM console drag and drop operations, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM -Name $VM | Remove-AdvancedSetting -Name isolation.tools.dnd.disable
```

## 7.18 Virtual machines must deactivate console copy operations (Automated)

Level: L1

To set this configuration utilize the vSphere interface as follows:
1. Select the VM then select Actions followed by Edit Settings.
2. Click on the VM Options tab then expand Advanced.
3. Click on EDIT CONFIGURATION.
4. Click on ADD CONFIGURATION PARAMS then input
isolation.tools.copy.disable with a value of TRUE.
5. Click OK, then OK again.
To explicitly disable VM console copy operations, run the following PowerCLI command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.copy.disable" -value $true
```

## 7.19 Virtual machines must deactivate console paste operations (Automated)

Level: L1

To set this configuration utilize the vSphere interface as follows:
1. Select the VM then select Actions followed by Edit Settings.
2. Click on the VM Options tab then expand Advanced.
3. Click on EDIT CONFIGURATION.
4. Click on ADD CONFIGURATION PARAMS then input
isolation.tools.paste.disable with a value of TRUE.
5. Click OK, then OK again.
To explicitly disable VM console paste operations, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.paste.disable" -value $true
```

## 7.20 Virtual machines must limit access through the "dvfilter" network API (Manual)

Level: L1

To set this configuration utilize the vSphere interface as follows:
1. Select the VM then select Actions followed by Edit Settings.
2. Click on the VM Options tab then expand Advanced.
3. Click on EDIT CONFIGURATION.
4. Remove the value from ethernet0.filter1.name = dv-filter.
• Parameters are removed when no value is present
5. Click OK.
You may also configure a VM to allow dvfilter access via the following method in the
VMX file:
1. Configure the following in the VMX file: ethernet0.filter1.name = dv-
filter1 where ethernet0 is the network adapter interface of the virtual
machine that is to be protected, filter1 is the number of the filter that is being
used, and dv-filter1 is the name of the particular data path kernel module that
is protecting the VM.
• If dvfilter access should not be permitted: Remove the following from its VMX
file: ethernet0.filter1.name = dv-filter1.
2. Set the name of the data path kernel correctly.

## 7.21 Virtual machines must deactivate virtual disk shrinking operations (Automated)

Level: L1

To set this configuration utilize the vSphere interface as follows:
1. Select the VM then select Actions followed by Edit Settings.
2. Click on the VM Options tab then expand Advanced.
3. Click on EDIT CONFIGURATION.
4. Click on ADD CONFIGURATION PARAMS then input
isolation.tools.diskShrink.disable with a value of TRUE.
5. Click OK, then OK again.
To implement the recommended configuration state, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.diskShrink.disable" -value $true
```

## 7.22 Virtual machines must deactivate virtual disk wiping operations (Automated)

Level: L1

To set this configuration utilize the vSphere interface as follows:
1. Select the VM then select Actions followed by Edit Settings.
2. Click on the VM Options tab then expand Advanced.
3. Click on EDIT CONFIGURATION.
4. Click on ADD CONFIGURATION PARAMS then input
isolation.tools.diskWiper.disable with a value of TRUE.
5. Click OK, then OK again.
To disable virtual disk wiping, run the following PowerCLI command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "isolation.tools.diskWiper.disable" -value $true
```

## 7.23 Virtual machines must restrict sharing of memory pages with other VMs (Manual)

Level: L1

To remediate this recommendation, remove legacy settings that deliberately use a
common salt across VMs. Where an explicit salt is required, configure a unique value
per VM and maintain the ESXi default behavior that prevents inter-VM page sharing.

## 7.24 Virtual machines must not be able to obtain host information from the hypervisor (Automated)

Level: L1

To set this configuration utilize the vSphere interface as follows:
1. Select the VM then select Actions followed by Edit Settings.
2. Click on the VM Options tab then expand Advanced.
3. Click on EDIT CONFIGURATION.
4. Click on ADD CONFIGURATION PARAMS then input
tools.guestlib.enableHostInfo with a value of FALSE.
5. Click OK, then OK again.
To prevent host information from being sent to guests, run the following PowerCLI
command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "tools.guestlib.enableHostInfo" -value $false
```

## 7.25 Virtual machines must enable diagnostic logging (Manual)

Level: L1

To remediate this recommendation, set logging to TRUE for affected VMs using Set-
AdvancedSetting or create the setting with New-AdvancedSetting if necessary. Verify
new VM log entries are generated.

## 7.26 Virtual machines must limit the number of retained diagnostic logs (Automated)

Level: L1

To set this configuration utilize the vSphere interface as follows:
1. Select the VM then select Actions followed by Edit Settings.
2. Click on the VM Options tab then expand Advanced.
3. Click on EDIT CONFIGURATION.
4. Click on ADD CONFIGURATION PARAMS then input log.keepOld with a value of
10.
5. Click OK, then OK again.
To set the number of log files to be used to 10, run the following PowerCLI command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "log.keepOld" -value "10"
```

## 7.27 Virtual machines must limit the size of diagnostic logs (Automated)

Level: L1

To set this configuration utilize the vSphere interface as follows:
1. Select the VM then select Actions followed by Edit Settings.
2. Click on the VM Options tab then expand Advanced.
3. Click on EDIT CONFIGURATION.
4. Click on ADD CONFIGURATION PARAMS then input log.rotateSize with a value
of 1024000.
5. Click OK, then OK again.
To properly limit the maximum log file size, run the following PowerCLI command:

```text
# Add the setting to all VMs
Get-VM | New-AdvancedSetting -Name "log.rotateSize" -value "1024000"
```

## 7.28 Virtual machines must limit informational messages from the virtual machine to the VMX file (Manual)

Level: L1

To remediate this recommendation, set tools.setInfo.sizeLimit to the
organization-approved limit using Set-AdvancedSetting/New-AdvancedSetting.
Validate any guest-management tooling that relies on guest information exchange.

## 7.29 Virtual machines should have virtual machine hardware version 19 or newer (Manual)

Level: L2

Before remediation, confirm guest OS and application compatibility, take required
backups/snapshots according to policy, then use vSphere Client \> Compatibility \>
Upgrade VM Compatibility or PowerCLI to upgrade to hardware version 19 or later. A
VM power cycle may be required.

## 8.1 VMware Tools must be a version that has not reached End of General Support status (Manual)

Level: L1

To remediate this recommendation, upgrade VMware Tools to a supported release
using vSphere, the guest package manager/open-vm-tools, or an enterprise software
deployment tool. Reboot the guest if required and verify the installed version.

## 8.2 VMware Tools must have all software updates installed (Manual)

Level: L1

To remediate this recommendation, install all approved VMware Tools updates using
vSphere, open-vm-tools packages, or enterprise endpoint management. Reboot if
required and verify the post-update version.

## 8.3 VMware Tools should configure automatic upgrades as appropriate for the environment (Manual)

Level: L1

To remediate this recommendation, enable automatic VMware Tools upgrades only
where appropriate, or configure a controlled centralized update process. In vSphere
select the approved 'check and upgrade Tools during power cycling' behavior as
appropriate for the environment.

## 8.4 VMware Tools on deployed virtual machines must prevent being recustomized (Manual)

Level: L2

To remediate this recommendation, disable post-deployment recustomization using the
VMware Tools configuration supported for the guest OS and environment. Test
provisioning/customization workflows first and retain customization capability only on
approved templates or build images.

## 8.5 VMware Tools must limit the automatic addition of features (Manual)

Level: L1

To remediate this recommendation, configure VMware Tools so optional features are
not automatically added during reconfiguration/upgrade. Use the supported vmware-
toolbox-cmd config set/Windows VMwareToolboxCmd.exe config set mechanism or
enterprise deployment package and document required exceptions.

## 8.6 VMware Tools must limit the automatic removal of features (Manual)

Level: L1

To remediate this recommendation, configure VMware Tools to prevent automatic
removal of installed features during reconfiguration/upgrade unless required. Apply the
guest-OS-specific VMware Tools configuration and validate application dependencies.

## 8.7 VMware Tools must deactivate GlobalConf unless required (Manual)

Level: L1

To remediate this recommendation, execute VMwareToolboxCmd.exe equivalent.
Restart VMware Tools if required and verify the setting.

## 8.8 VMware Tools must deactivate ContainerInfo unless required (Manual)

Level: L2

To remediate this recommendation, execute vmware-toolbox-cmd config set
containerinfo poll-interval 0 (or VMwareToolboxCmd.exe on Windows where
supported). Restart Tools if required and verify the plugin no longer gathers container
information.

## 8.9 VMware Tools must deactivate Appinfo information gathering unless required (Manual)

Level: L2

To remediate this recommendation, execute vmware-toolbox-cmd config set
appinfo disabled true or the Windows equivalent. Restart Tools if required and
verify AppInfo collection is disabled.

## 8.10 VMware Tools must deactivate Guest Store Upgrade operations unless required (Manual)

Level: L1

To remediate this recommendation, execute vmware-toolbox-cmd config set
gueststoreupgrade policy off or the Windows equivalent. Restart VMware Tools if
required and verify the setting.

## 8.11 VMware Tools must deactivate Service Discovery unless required (Manual)

Level: L2

To remediate this recommendation, execute vmware-toolbox-cmd config set
servicediscovery disabled true or the Windows equivalent. Restart VMware Tools
if required and verify the plugin is disabled.

## 8.12 VMware Tools must limit the use of MSI transforms when reconfiguring VMware Tools (Manual)

Level: L1

To remediate this recommendation, execute VMwareToolboxCmd.exe config set
autoupgrade allow-msi-transforms false. Restart VMware Tools if required and verify the
value remains false.

## 8.13 VMware Tools must enable VMware Tools logging (Manual)

Level: L1

Enable VMware Tools logging using the guest's supported tools.conf/vmware-toolbox-
cmd config set mechanism. Restart the VMware Tools service if required and verify log
generation.

## 8.14 VMware Tools must send VMware Tools logs to the system log service (Manual)

Level: L1

To remediate this recommendation, configure VMware Tools logging to use the system
log service for the guest OS. Restart VMware Tools if required and verify a test Tools
event reaches the system log.

## 8.15 VMware Tools must deactivate Guest Operations unless required (Manual)

Level: L2

To remediate this recommendation, execute vmware-toolbox-cmd config set
guestoperations disabled true or VMwareToolboxCmd.exe config set guestoperations
disabled true. Restart VMware Tools if required and test dependent workflows such as
guest customization, backup, automation, and orchestration.
