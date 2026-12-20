# Remediation steps - CIS Solaris 11 SPARC STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 SOL-11.1-010040 The audit system must produce records containing sufficient information to establish the identity of any user/subject associated with the event. (Manual)

Level: CAT II

The Audit Control profile is required.
This action applies to the global zone only. Determine the zone to be secured.

```text
# zonename
```

If the command output is "global", this action applies.
If auditing has been disabled, it must be enabled with the following command:

```text
# pfexec audit -s
```

## 1.2 SOL-11.1-010060 The audit system must support an audit reduction capability. (Manual)

Level: CAT II

The Audit Control profile is required.
This action applies to the global zone only. Determine the zone that you are currently
securing.

```text
# zonename
```

If the command output is "global", this action applies.
If auditing has been disabled, it must be enabled with the following command:

```text
# pfexec audit -s
```

## 1.3 SOL-11.1-010070 The audit system records must be able to be used by a report generation capability. (Manual)

Level: CAT II

The Audit Control profile is required.
This action applies to the global zone only. Determine the zone that you are currently
securing.

```text
# zonename
```

If the command output is "global", this action applies.
If auditing has been disabled, it must be enabled with the following command:

```text
# pfexec audit -s
```

## 1.4 SOL-11.1-010080 The operating system must provide the capability to automatically process audit records for events of interest based upon selectable, event criteria. (Manual)

Level: CAT II

The Audit Control profile is required.
This action applies to the global zone only. Determine the zone that you are currently
securing.

```text
# zonename
```

If the command output is "global", this action applies.
If auditing has been disabled, it must be enabled with the following command:

```text
# pfexec audit -s
```

## 1.5 SOL-11.1-010100 The audit records must provide data for all auditable events defined at the organizational level for the organization-defined information system components. (Manual)

Level: CAT II

The Audit Control profile is required.
This action applies to the global zone only. Determine the zone that you are currently
securing.

```text
# zonename
```

If the command output is "global", this action applies.
If auditing has been disabled, it must be enabled with the following command:

```text
# pfexec audit -s
```

## 1.6 SOL-11.1-010120 The operating system must generate audit records for the selected list of auditable events as defined in DoD list of events. (Manual)

Level: CAT II

The Audit Control profile is required.
This action applies to the global zone only. Determine the zone that you are currently
securing.

```text
# zonename
```

If the command output is "global", this action applies.
If auditing has been disabled, it must be enabled with the following command:

```text
# pfexec audit -s
```

## 1.7 SOL-11.1-010130 The operating system must support the capability to compile audit records from multiple components within the system into a system-wide (logical or physical) audit trail that is time-correlated to within organization-defined level of tolerance. (Manual)

Level: CAT II

The Audit Control profile is required.
This action applies to the global zone only. Determine the zone that you are currently
securing.

```text
# zonename
```

If the command output is "global", this action applies.
If auditing has been disabled, it must be enabled with the following command:

```text
# pfexec audit -s
```

## 1.8 SOL-11.1-010140 Audit records must include what type of events occurred. (Manual)

Level: CAT II

The Audit Control profile is required.
This action applies to the global zone only. Determine the zone that you are currently
securing.

```text
# zonename
```

If the command output is "global", this action applies.
If auditing has been disabled, it must be enabled with the following command:

```text
# pfexec audit -s
```

## 1.9 SOL-11.1-010150 Audit records must include when (date and time) the events occurred. (Manual)

Level: CAT II

The Audit Control profile is required.
This action applies to the global zone only. Determine the zone that you are currently
securing.

```text
# zonename
```

If the command output is "global", this action applies.
If auditing has been disabled, it must be enabled with the following command:

```text
# pfexec audit -s
```

## 1.10 SOL-11.1-010160 Audit records must include where the events occurred. (Manual)

Level: CAT II

The Audit Control profile is required.
This action applies to the global zone only. Determine the zone that you are currently
securing.

```text
# zonename
```

If the command output is "global", this action applies.
If auditing has been disabled, it must be enabled with the following command:

```text
# pfexec audit -s
```

## 1.11 SOL-11.1-010170 Audit records must include the sources of the events that occurred. (Manual)

Level: CAT II

The Audit Control profile is required.
This action applies to the global zone only. Determine the zone that you are currently
securing.

```text
# zonename
```

If the command output is "global", this action applies.
If auditing has been disabled, it must be enabled with the following command:

```text
# pfexec audit -s
```

## 1.12 SOL-11.1-010180 Audit records must include the outcome (success or failure) of the events that occurred. (Manual)

Level: CAT II

The Audit Control profile is required.
This action applies to the global zone only. Determine the zone that you are currently
securing.

```text
# zonename
```

If the command output is "global", this action applies.
If auditing has been disabled, it must be enabled with the following command:

```text
# pfexec audit -s
```

## 1.13 SOL-11.1-010220 The audit system must be configured to audit file deletions. (Manual)

Level: CAT II

The Audit Configuration profile is required. All audit flags must be enabled in a single
command.
This action applies to the global zone only. Determine the zone that you are currently
securing.

```text
# zonename
```

If the command output is "global", this action applies.
For Solaris 11, 11.1, 11.2, and 11.3:

```text
# pfexec auditconfig -setflags cusa,-ps,fd,-fa,fm
```

For Solaris 11.4 or newer:

```text
# pfexec auditconfig -setflags cusa,-fa,-ex,-ps,fd,fm
```

Enable the audit policy to collect command line arguments.

```text
# pfexec auditconfig -setpolicy +argv
```

These changes will not affect users that are currently logged in.

## 1.14 SOL-11.1-010230 The audit system must be configured to audit account creation. (Manual)

Level: CAT II

The Audit Configuration profile is required. All audit flags must be enabled in a single
command.
This action applies to the global zone only. Determine the zone currently being secured.

```text
# zonename
```

If the command output is "global", this action applies.
For Solaris 11, 11.1, 11.2, and 11.3:

```text
# pfexec auditconfig -setflags cusa,-ps,fd,-fa,fm
```

For Solaris 11.4 or newer:

```text
# pfexec auditconfig -setflags cusa,-fa,-ex,-ps,fd,fm
```

Enable the audit policy to collect command line arguments.

```text
# pfexec auditconfig -setpolicy +argv
```

These changes will not affect users that are currently logged in.

## 1.15 SOL-11.1-010250 The audit system must be configured to audit account modification. (Manual)

Level: CAT II

The Audit Configuration profile is required. All audit flags must be enabled in a single
command.
This action applies to the global zone only. Determine the zone currently being secured.

```text
# zonename
```

If the command output is "global", this action applies.
For Solaris 11, 11.1, 11.2, and 11.3:

```text
# pfexec auditconfig -setflags cusa,-ps,fd,-fa,fm
```

For Solaris 11.4 or newer:

```text
# pfexec auditconfig -setflags cusa,-fa,-ex,-ps,fd,fm
```

Enable the audit policy to collect command line arguments.

```text
# pfexec auditconfig -setpolicy +argv
```

These changes will not affect users that are currently logged in.

## 1.16 SOL-11.1-010260 The operating system must automatically audit account disabling actions. (Manual)

Level: CAT II

The Audit Configuration profile is required. All audit flags must be enabled in a single
command.
This action applies to the global zone only. Determine the zone currently being secured.

```text
# zonename
```

If the command output is "global", this action applies.
For Solaris 11, 11.1, 11.2, and 11.3:

```text
# pfexec auditconfig -setflags cusa,-ps,fd,-fa,fm
```

For Solaris 11.4 or newer:

```text
# pfexec auditconfig -setflags cusa,-fa,-ex,-ps,fd,fm
```

Enable the audit policy to collect command line arguments.

```text
# pfexec auditconfig -setpolicy +argv
```

These changes will not affect users that are currently logged in.

## 1.17 SOL-11.1-010270 The operating system must automatically audit account termination. (Manual)

Level: CAT II

The Audit Configuration profile is required. All audit flags must be enabled in a single
command.
This action applies to the global zone only. Determine the zone currently being secured.

```text
# zonename
```

If the command output is "global", this action applies.
For Solaris 11, 11.1, 11.2, and 11.3:

```text
# pfexec auditconfig -setflags cusa,-ps,fd,-fa,fm
```

For Solaris 11.4 or newer:

```text
# pfexec auditconfig -setflags cusa,-fa,-ex,-ps,fd,fm
```

Enable the audit policy to collect command line arguments.

```text
# pfexec auditconfig -setpolicy +argv
```

These changes will not affect users that are currently logged in.

## 1.18 SOL-11.1-010290 The operating system must ensure unauthorized, security-relevant configuration changes detected are tracked. (Manual)

Level: CAT II

The Audit Configuration profile is required. All audit flags must be enabled in a single
command.
This action applies to the global zone only. Determine the zone currently being secured.

```text
# zonename
```

If the command output is "global", this action applies.
For Solaris 11, 11.1, 11.2, and 11.3:

```text
# pfexec auditconfig -setflags cusa,-ps,fd,-fa,fm
```

For Solaris 11.4 or newer:

```text
# pfexec auditconfig -setflags cusa,-fa,-ex,-ps,fd,fm
```

Enable the audit policy to collect command line arguments.

```text
# pfexec auditconfig -setpolicy +argv
```

These changes will not affect users that are currently logged in.

## 1.19 SOL-11.1-010300 The audit system must be configured to audit all administrative, privileged, and security actions. (Manual)

Level: CAT II

The Audit Configuration profile is required. All audit flags must be enabled in a single
command.
This action applies to the global zone only. Determine the zone currently being secured.

```text
# zonename
```

If the command output is "global", this action applies.
For Solaris 11, 11.1, 11.2, and 11.3:

```text
# pfexec auditconfig -setflags cusa,-ps,fd,-fa,fm
```

For Solaris 11.4 or newer:

```text
# pfexec auditconfig -setflags cusa,-fa,-ex,-ps,fd,fm
```

Enable the audit policy to collect command line arguments.

```text
# pfexec auditconfig -setpolicy +argv
```

These changes will not affect users that are currently logged in.

## 1.20 SOL-11.1-010310 The audit system must be configured to audit login, logout, and session initiation. (Manual)

Level: CAT III

The Audit Configuration profile is required. All audit flags must be enabled in a single
command.
This action applies to the global zone only. Determine the zone that you are currently
securing.

```text
# zonename
```

If the command output is "global", this action applies.
For Solaris 11, 11.1, 11.2, and 11.3:

```text
# pfexec auditconfig -setflags cusa,-ps,fd,-fa,fm
# pfexec auditconfig -setnaflags lo,na
```

For Solaris 11.4 or newer:

```text
# pfexec auditconfig -setflags cusa,-fa,-ex,-ps,fd,fm
# pfexec auditconfig -setnaflags lo,na
```

Enable the audit policy to collect command line arguments.

```text
# pfexec auditconfig -setpolicy +argv
```

These changes will not affect users that are currently logged in.

## 1.21 SOL-11.1-010320 The audit system must be configured to audit all discretionary access control permission modifications. (Manual)

Level: CAT II

The Audit Configuration profile is required. All audit flags must be enabled in a single
command.
This action applies to the global zone only. Determine the zone that you are currently
securing.

```text
# zonename
```

If the command output is "global", this action applies.
For Solaris 11, 11.1, 11.2, and 11.3:

```text
# pfexec auditconfig -setflags cusa,-ps,fd,-fa,fm
```

For Solaris 11.4 or newer:

```text
# pfexec auditconfig -setflags cusa,-fa,-ex,-ps,fd,fm
```

Enable the audit policy to collect command line arguments.

```text
# pfexec auditconfig -setpolicy +argv
```

These changes will not affect users that are currently logged in.

## 1.22 SOL-11.1-010330 The audit system must be configured to audit the loading and unloading of dynamic kernel modules. (Manual)

Level: CAT II

The Audit Configuration profile is required. All audit flags must be enabled in a single
command.
This action applies to the global zone only. Determine the zone currently being secured.

```text
# zonename
```

If the command output is "global", this action applies.
For Solaris 11, 11.1, 11.2, and 11.3:

```text
# pfexec auditconfig -setflags cusa,-ps,fd,-fa,fm
```

For Solaris 11.4 or newer:

```text
# pfexec auditconfig -setflags cusa,-fa,-ex,-ps,fd,fm
```

Enable the audit policy to collect command line arguments.

```text
# pfexec auditconfig -setpolicy +argv
```

These changes will not affect users that are currently logged in.

## 1.23 SOL-11.1-010340 The audit system must be configured to audit failed attempts to access files and programs. (Manual)

Level: CAT III

The Audit Configuration profile is required. All audit flags must be enabled in a single
command.
This action applies to the global zone only. Determine the zone that you are currently
securing.

```text
# zonename
```

If the command output is "global", this action applies.
For Solaris 11, 11.1, 11.2, and 11.3:

```text
# pfexec auditconfig -setflags cusa,-ps,fd,-fa,fm
```

For Solaris 11.4 or newer:

```text
# pfexec auditconfig -setflags cusa,-fa,-ex,-ps,fd,fm
```

Enable the audit policy to collect command line arguments.

```text
# pfexec auditconfig -setpolicy +argv
```

These changes will not affect users that are currently logged in.

## 1.24 SOL-11.1-010350 The operating system must protect against an individual falsely denying having performed a particular action. In order to do so the system must be configured to send audit records to a remote audit server. (Manual)

Level: CAT III

## 1.25 SOL-11.1-010360 The auditing system must not define a different auditing level for specific users. (Manual)

Level: CAT III

The root role is required.
This action applies to the global zone only. Determine the zone that you are currently
securing.

```text
# zonename
```

If the command output is "global", this action applies.
For each user on the system, remove all special audit configuration flags.

```text
# usermod -K audit_flags= [username]
```

## 1.26 SOL-11.1-010370 The audit system must alert the SA when the audit storage volume approaches its capacity. (Manual)

Level: CAT II

The root role is required.
This action applies to the global zone only. Determine the zone that you are currently
securing.

```text
# zonename
```

If the command output is "global", this action applies.
Add an audit_warn alias to /etc/mail/aliases that will forward to designated system
administrator(s).

```text
# pfedit /etc/mail/aliases
```

Insert a line in the form:

```text
audit_warn:user1,user2
```

Put the updated aliases file into service.

```text
# newaliases
```

## 1.27 SOL-11.1-010380 The audit system must alert the System Administrator (SA) if there is any type of audit failure. (Manual)

Level: CAT I

The root role is required.
This action applies to the global zone only. Determine the zone that you are currently
securing.

```text
# zonename
```

If the command output is "global", this action applies.
Add an audit_warn alias to /etc/mail/aliases that will forward to designated system
administrator(s).

```text
# pfedit /etc/mail/aliases
```

Insert a line in the form:

```text
audit_warn:user1,user2
```

Put the updated aliases file into service.

```text
# newaliases
```

## 1.28 SOL-11.1-010390 The operating system must alert designated organizational officials in the event of an audit processing failure. (Manual)

Level: CAT I

The root role is required.
This action applies to the global zone only. Determine the zone that you are currently
securing.

```text
# zonename
```

If the command output is "global", this action applies.
Add an audit_warn alias to /etc/mail/aliases that will forward to designated system
administrator(s).

```text
# pfedit /etc/mail/aliases
```

Insert a line in the form:

```text
audit_warn:user1,user2
```

Put the updated aliases file into service.

```text
# newaliases
```

## 1.29 SOL-11.1-010400 The operating system must allocate audit record storage capacity. (Manual)

Level: CAT II

The Audit Configuration, Audit Control and ZFS File System Management profiles are
required.
This action applies to the global zone only. Determine the zone that you are currently
securing.

```text
# zonename
```

If the command output is "global", this action applies.
Determine the audit system directory name:

```text
# pfexec auditconfig -getplugin audit_binfile
Plugin: audit_binfile (active)
```

The output of the command will appear in this form:

```text
Attributes: p_dir=/var/audit;p_fsize=4M;p_minfree=1;
```

p_dir defines the current audit file system.
Note: By default in Solaris 11.1, /var/audit is a link to /var/share/audit which is mounted
on rpool/VARSHARE.
Set a minimum percentage of free space on the audit_binfile plugin to 2%.

```text
# pfexec auditconfig -setplugin audit_binfile p_minfree=2
```

Restart the audit system.

```text
# pfexec audit -s
```

Enable compression for the audit filesystem.

```text
# pfexec zfs set compression=on [poolname/filesystemname]
```

Set a ZFS quota on the default /var/share filesystem for audit records to ensure that the
root pool is not filled up with audit logs.

```text
# pfexec zfs set quota=XXG [poolname/filesystemname]
```

This commands sets the quota to XX Gigabytes. This value should be based upon
organizational requirements.
Set a ZFS reservation on the default /var/share filesystem for audit records to ensure
that the audit file system is guaranteed a fixed amount of storage.

```text
# pfexec zfs set reservation=XXG [poolname/filesystemname]
```

This commands sets the quota to XX Gigabytes. This value should be based upon
organizational requirements.

## 1.30 SOL-11.1-010410 The operating system must configure auditing to reduce the likelihood of storage capacity being exceeded. (Manual)

Level: CAT I

The Audit Control profile is required.
This action applies to the global zone only. Determine the zone that you are currently
securing.

```text
# zonename
```

If the command output is "global", this action applies.
Set the size of a binary audit file to a specific size. The size is specified in megabytes.

```text
# pfexec auditconfig -setplugin audit_binfile p_fsize=4M
```

Restart the audit system.

```text
# pfexec audit -s
```

## 1.31 SOL-11.1-010420 The operating system must shut down by default upon audit failure (unless availability is an overriding concern). (Manual)

Level: CAT II

The Audit Configuration profile is required.
This action applies to the global zone only. Determine the zone that you are currently
securing.

```text
# zonename
```

If the command output is "global", this action applies.
Set audit policy to halt and suspend on failure.

```text
# pfexec auditconfig -setpolicy +ahlt
# pfexec auditconfig -setpolicy -cnt
```

## 1.32 SOL-11.1-010440 The operating system must protect audit information from unauthorized access. (Manual)

Level: CAT II

Note: By default in Solaris 11.1, /var/audit is a link to /var/share/audit which is mounted
on rpool/VARSHARE.
The root role is required.
This action applies to the global zone only. Determine the zone that you are currently
securing.

```text
# zonename
```

If the command output is "global", this action applies.
Determine the location of the audit trail files

```text
# pfexec auditconfig -getplugin audit_binfile|
```

The output will appear in this form:

```text
Plugin: audit_binfile (active)
Attributes: p_dir=/var/audit;p_fsize=0;p_minfree=1
```

The p_dir attribute defines the location of the audit directory.

```text
# chown root [directory]
# chgrp root [directory]
# chmod 750 [directory]
```

## 1.33 SOL-11.1-020010 The System packages must be up to date with the most recent vendor updates and security fixes. (Manual)

Level: CAT II

The Software Installation Profile is required.
An up-to-date Solaris repository must be accessible to the system. Enter the command:

```text
# pkg publisher
```

to determine the current repository publisher. If a repository is not accessible, it may
need to be locally installed and configured.
Update system packages to the current version.

```text
# pfexec pkg update
```

A reboot may be required for the updates to take effect.

## 1.34 SOL-11.1-020020 The system must verify that package updates are digitally signed. (Manual)

Level: CAT II

The Software Installation Profile is required.
Configure the package system to ensure that digital signatures are verified.

```text
# pfexec pkg set-property signature-policy verify
```

## 1.35 SOL-11.1-020030 The operating system must protect audit tools from unauthorized access. (Manual)

Level: CAT II

The Software Installation Profile is required.
Configure the package system to ensure that digital signatures are verified.

```text
# pfexec pkg set-property signature-policy verify
```

Check that package permissions are configured per vendor requirements.

```text
# pfexec pkg verify
```

If any errors are reported unrelated to STIG changes, use:

```text
# pfexec pkg fix
```

to bring configuration settings and permissions into factory compliance.

## 1.36 SOL-11.1-020040 The operating system must protect audit tools from unauthorized modification. (Manual)

Level: CAT II

The Software Installation Profile is required.
Configure the package system to ensure that digital signatures are verified.

```text
# pfexec pkg set-property signature-policy verify
```

Check that package permissions are configured per vendor requirements.

```text
# pfexec pkg verify
```

If any errors are reported unrelated to STIG changes, use:

```text
# pfexec pkg fix
```

to bring configuration settings and permissions into factory compliance.

## 1.37 SOL-11.1-020050 The operating system must protect audit tools from unauthorized deletion. (Manual)

Level: CAT II

The Software Installation Profile is required.
Configure the package system to ensure that digital signatures are verified.

```text
# pfexec pkg set-property signature-policy verify
```

Check that package permissions are configured per vendor requirements.

```text
# pfexec pkg verify
```

If any errors are reported unrelated to STIG changes, use:

```text
# pfexec pkg fix
```

to bring configuration settings and permissions into factory compliance.

## 1.38 SOL-11.1-020090 The finger daemon package must not be installed. (Manual)

Level: CAT III

The Software Installation Profile is required.

```text
# pfexec pkg uninstall service/network/finger
```

## 1.39 SOL-11.1-020080 System packages must be configured with the vendor-provided files, permissions, and ownerships. (Manual)

Level: CAT II

The Software Installation Profile is required.
Configure the package system to ensure that digital signatures are verified.

```text
# pfexec pkg set-property signature-policy verify
```

Check that package permissions are configured per vendor requirements.

```text
# pfexec pkg verify
```

If any errors are reported unrelated to STIG changes, use:

```text
# pfexec pkg fix
```

to bring configuration settings and permissions into factory compliance.

## 1.40 SOL-11.1-020100 The legacy remote network access utilities daemons must not be installed. (Manual)

Level: CAT II

The Software Installation Profile is required.

```text
# pfexec pkg uninstall service/network/legacy-remote-utilities
```

## 1.41 SOL-11.1-020110 The NIS package must not be installed. (Manual)

Level: CAT I

The Software Installation Profile is required.

```text
# pfexec pkg uninstall service/network/nis
```

## 1.42 SOL-11.1-020120 The pidgin IM client package must not be installed. (Manual)

Level: CAT III

The Software Installation Profile is required.

```text
# pfexec pkg uninstall communication/im/pidgin
```

## 1.43 SOL-11.1-020130 The FTP daemon must not be installed unless required. (Manual)

Level: CAT I

The Software Installation Profile is required.

```text
# pfexec pkg uninstall service/network/ftp
```

## 1.44 SOL-11.1-020140 The TFTP service daemon must not be installed unless required. (Manual)

Level: CAT I

The Software Installation Profile is required.

```text
# pfexec pkg uninstall install/installadm
# pfexec pkg uninstall service/network/tftp
```

## 1.45 SOL-11.1-020150 The telnet service daemon must not be installed unless required. (Manual)

Level: CAT I

The Software Installation Profile is required.

```text
# pfexec pkg uninstall service/network/telnet
```

## 1.46 SOL-11.1-020160 The UUCP service daemon must not be installed unless required. (Manual)

Level: CAT III

The Software Installation Profile is required.

```text
# pfexec pkg uninstall /service/network/uucp
```

## 1.47 SOL-11.1-020170 The rpcbind service must be configured for local only services unless organizationally defined. (Manual)

Level: CAT II

The Service Management profile is required.
If services such as portmap or rpcbind are required for system operations, the operator
must document the services used and obtain approval from their Authorizing Official.
They should also document the method(s) of blocking all other remote accesses
through tools like a firewall or tcp_wrappers.
Otherwise, configure the rpc/bind service for local only access.

````text
# svccfg -s network/rpc/bind setprop config/local_only=true```
````

## 1.48 SOL-11.1-020180 The VNC server package must not be installed unless required. (Manual)

Level: CAT II

The Software Installation Profile is required.

```text
# pfexec pkg uninstall x11/server/xvnc
```

## 1.49 SOL-11.1-020190 The operating system must employ automated mechanisms, per organization-defined frequency, to detect the addition of unauthorized components/devices into the operating system. (Manual)

Level: CAT II

The Software Installation Profile is required.
Review and report any unauthorized package installation operations.
If necessary, remove unauthorized packages.

```text
# pfexec pkg uninstall [package name]
```

## 1.50 SOL-11.1-020220 The operating system must be configured to provide essential capabilities. (Manual)

Level: CAT II

The Software Installation profile is required.
Identify packages installed on the system:

```text
# pkg list
```

uninstall unauthorized packages:

```text
# pfexec pkg uninstall [ package name]
```

## 1.51 SOL-11.1-020230 The operating system must employ automated mechanisms to prevent program execution in accordance with the organization-defined specifications. (Manual)

Level: CAT II

The Software Installation profile is required.
Identify packages installed on the system:

```text
# pkg list
```

uninstall unauthorized packages:

```text
# pfexec pkg uninstall [ package name]
```

## 1.52 SOL-11.1-020300 All run control scripts must have mode 0755 or less permissive. (Manual)

Level: CAT II

Ensure all system startup files have mode 0755 or less permissive. Examine the rc files,
and all files in the rc1.d (rc2.d, and so on) directories, and in the /etc/init.d and
/lib/svc/method directories to ensure they are not world writable. If they are world
writable, use the chmod command to correct the vulnerability and to research why.
Procedure:

```text
# chmod go-w <startupfile>
```

## 1.53 SOL-11.1-020310 All run control scripts must have no extended ACLs. (Manual)

Level: CAT II

Remove the extended ACL from the file.

```text
# chmod A- [run control script with extended ACL]
```

## 1.54 SOL-11.1-020320 Run control scripts executable search paths must contain only authorized paths. (Manual)

Level: CAT II

Edit the run control script and remove the relative path entries from the executable
search path variable that have not been documented with the ISSO.
Edit the run control script and remove any empty path entries from the file.

## 1.55 SOL-11.1-020330 Run control scripts library search paths must contain only authorized paths. (Manual)

Level: CAT II

Edit the run control script and remove the relative path entries from the library search
path variables that have not been documented with the ISSO.
Edit the run control script and remove any empty path entries from the file.

## 1.56 SOL-11.1-020340 Run control scripts lists of preloaded libraries must contain only authorized paths. (Manual)

Level: CAT II

Edit the run control script and remove the relative path entries from the library preload
variables that have not been documented with the ISSO.
Edit the run control script and remove any empty path entries from the file.

## 1.57 SOL-11.1-020350 Run control scripts must not execute world writable programs or scripts. (Manual)

Level: CAT II

Remove the world writable permission from programs or scripts executed by run control
scripts.
Procedure:

```text
# chmod o-w <program or script executed from run control script>
```

## 1.58 SOL-11.1-020360 All system start-up files must be owned by root. (Manual)

Level: CAT II

Change the ownership of the run control script(s) with incorrect ownership.

```text
# chown root <run control script>
```

## 1.59 SOL-11.1-020370 All system start-up files must be group-owned by root, sys, or bin. (Manual)

Level: CAT II

Change the group ownership of the run control script(s) with incorrect group ownership.
Procedure:

```text
# chgrp root <run control script>
```

## 1.60 SOL-11.1-020380 System start-up files must only execute programs owned by a privileged UID or an application. (Manual)

Level: CAT II

Change the ownership of the file executed from system startup scripts to root, bin, or
sys.

```text
# chown root <executed file>
```

## 1.61 SOL-11.1-020500 Any X Windows host must write .Xauthority files. (Manual)

Level: CAT II

Ensure the X Windows host is configured to write .Xauthority files into user home
directories.
Edit the Xaccess file. Ensure the line that writes the .Xauthority file is uncommented.

## 1.62 SOL-11.1-020510 All .Xauthority files must have mode 0600 or less permissive. (Manual)

Level: CAT II

Change the mode of the .Xauthority files.
Procedure:

```text
# chmod 0600 .Xauthority
```

## 1.63 SOL-11.1-020520 The .Xauthority files must not have extended ACLs. (Manual)

Level: CAT II

Remove the extended ACL from the file.

```text
# chmod A- .Xauthority
```

## 1.64 SOL-11.1-020530 X displays must not be exported to the world. (Manual)

Level: CAT I

If using an xhost-type authentication the xhost - command can be used to remove
current trusted hosts and then selectively allow only trusted hosts to connect with xhost
+ commands. A cryptographically secure authentication, such as provided by the xauth
program, is always preferred. Refer to your X11 server's documentation for further
security information.

## 1.65 SOL-11.1-020540 .Xauthority or X*.hosts (or equivalent) file(s) must be used to restrict access to the X server. (Manual)

Level: CAT II

Create an X*.hosts file, where * is a display number that may be used to limit X window
connections.
Add the list of authorized X clients to the file.

## 1.66 SOL-11.1-020550 The .Xauthority utility must only permit access to authorized hosts. (Manual)

Level: CAT II

Remove unauthorized clients from the xauth configuration.
Procedure:

```text
# xauth remove <display name>
```

## 1.67 SOL-11.1-020560 X Window System connections that are not required must be disabled. (Manual)

Level: CAT II

Disable the X Windows server on the system.

## 1.68 SOL-11.1-030010 The graphical login service provides the capability of logging into the system using an X-Windows type interface from the console. If graphical login access for the console is required, the service must be in local-only mode. (Manual)

Level: CAT II

The System Administrator profile is required:
Configure the X11 server for local system only graphics access.

```text
# pfexec svccfg -s svc:/application/x11/x11-server setprop options/tcp_listen=false
```

## 1.69 SOL-11.1-030030 Generic Security Services (GSS) must be disabled. (Manual)

Level: CAT III

The Service Management profile is required:
Disable the GSS service.

```text
# pfexec svcadm disable svc:/network/rpc/gss
```

## 1.70 SOL-11.1-030040 Systems services that are not required must be disabled. (Manual)

Level: CAT III

The Service Management profile is required:
Disable any other service not required.

```text
# pfexec svcadm disable [service name]
```

## 1.71 SOL-11.1-030050 TCP Wrappers must be enabled and configured per site policy to only allow access by approved hosts and services. (Manual)

Level: CAT II

The root role is required.
To enable TCP Wrappers, run the following commands:
1. Create and customize your policy in /etc/hosts.allow:

```text
# echo "ALL: [net]/[mask], [net]/[mask], ..." > /etc/hosts.allow
```

where each [net\>/[mask\> combination (for example, the Class C address block
"192.168.1.0/255.255.255.0") can represent one network block in use by your
organization that requires access to this system.
2. Create a default deny policy in /etc/hosts.deny:

```text
# echo "ALL: ALL" >/etc/hosts.deny
```

3. Enable TCP Wrappers for all services started by inetd:

```text
# inetadm -M tcp_wrappers=TRUE
```

The versions of SunSSH (0.5.11) and sendmail that ship with Solaris 11 will
automatically use TCP Wrappers to filter access if a hosts.allow or hosts.deny file
exists.
The use of OpenSSH access is controlled by the sshd_config file starting with Solaris
11.3.
SunSSH is removed starting with Solaris 11.4.

## 1.72 SOL-11.1-030060 The operating system must disable information system functionality that provides the capability for automatic execution of code on mobile devices without user direction. (Manual)

Level: CAT II

The Service Management profile is required.
This action applies to the global zone only. Determine the zone that you are currently
securing.

```text
# zonename
```

If the command output is "global", this action applies.
Disable the rmvolmgr service.

```text
# pfexec svcadm disable svc:/system/filesystem/rmvolmgr:default
```

## 1.73 SOL-11.1-040010 User passwords must be changed at least every 60 days. (Manual)

Level: CAT II

The User Security role is required.
For Solaris 11, 11.1, 11.2, and 11.3:
Change each username to enforce 56 day password changes.

```text
# pfexec passwd -x 56 [username]
# pfedit /etc/default/passwd
```

Search for MAXWEEKS. Change the line to read:

```text
MAXWEEKS=8
```

For Solaris 11.4 or newer:
Change each username to enforce 60 day password changes.

```text
# pfexec passwd -x 60 [username]
# pfedit /etc/default/passwd
```

Note: It is an error to set both the WEEKS and the DAYS variant for a given
MIN/MAX/WARN variable.
Search for MAXDAYS. Change the line to read:

```text
MAXDAYS=60
```

Search for MAXWEEKS. Change the line to read:

```text
#MAXWEEKS=
```

## 1.74 SOL-11.1-040020 The operating system must automatically terminate temporary accounts within 72 hours. (Manual)

Level: CAT III

The User Security role is required.
Apply an expiration date to temporary users.

```text
# pfexec usermod -e "[date]" [username]
```

Enter the date in the form mm/dd/yyyy such that it is within 72 hours.

## 1.75 SOL-11.1-040030 The operating system must enforce minimum password lifetime restrictions. (Manual)

Level: CAT II

The root role is required.
For Solaris 11, 11.1, 11.2, and 11.3:

```text
# pfedit /etc/default/passwd file.
```

Locate the line containing:

```text
MINWEEKS
```

Change the line to read:

```text
MINWEEKS=1
```

Set the per-user minimum password change times by using the following command on
each user account.

```text
# passwd -n [number of days] [accountname]
```

For Solaris 11.4 or newer:

```text
# pfedit /etc/default/passwd file.
```

Note: It is an error to set both the WEEKS and the DAYS variant for a given
MIN/MAX/WARN variable.
Search for MINDAYS. Change the line to read:

```text
MINDAYS=1
```

Search for MINWEEKS. Change the line to read:

```text
#MINWEEKS=
```

Set the per-user minimum password change times by using the following command on
each user account.

```text
# passwd -n [number of days] [accountname]
```

## 1.76 SOL-11.1-040040 User passwords must be at least 15 characters in length. (Manual)

Level: CAT II

The root role is required.

```text
# pfedit /etc/default/passwd
```

Locate the line containing:

```text
PASSLENGTH
```

Change the line to read:

```text
PASSLENGTH=15
```

## 1.77 SOL-11.1-040060 The system must require at least eight characters be changed between the old and new passwords during a password change. (Manual)

Level: CAT II

The root role is required.

```text
# pfedit /etc/default/passwd
```

Search for MINDIFF. Change the line to read:

```text
MINDIFF=8
```

## 1.78 SOL-11.1-040070 The system must require passwords to contain at least one uppercase alphabetic character. (Manual)

Level: CAT II

The root role is required.

```text
# pfedit /etc/default/passwd
```

Locate the line containing:

```text
MINUPPER
```

Change the line to read:

```text
MINUPPER=1
```

## 1.79 SOL-11.1-040080 The operating system must enforce password complexity requiring that at least one lowercase character is used. (Manual)

Level: CAT II

The root role is required.

```text
# pfedit /etc/default/passwd
```

Locate the line containing:

```text
MINLOWER
```

Change the line to read:

```text
MINLOWER=1
```

## 1.80 SOL-11.1-040090 The system must require passwords to contain at least one numeric character. (Manual)

Level: CAT II

The root role is required.

```text
# pfedit /etc/default/passwd
```

Locate the line containing:

```text
MINDIGIT
```

Change the line to read:

```text
MINDIGIT=1
```

## 1.81 SOL-11.1-040100 The system must require passwords to contain at least one special character. (Manual)

Level: CAT II

The root role is required.

```text
# pfedit /etc/default/passwd a
```

Locate the line containing:

```text
MINSPECIAL
```

Change the line to read:

```text
MINSPECIAL=1
```

## 1.82 SOL-11.1-040110 The system must require passwords to contain no more than three consecutive repeating characters. (Manual)

Level: CAT III

The root role is required.

```text
# pfedit /etc/default/passwd
```

Locate the line containing:

```text
MAXREPEATS
```

Change the line to read:

```text
MAXREPEATS=3
```

## 1.83 SOL-11.1-040120 The system must not have accounts configured with blank or null passwords. (Manual)

Level: CAT II

The root role is required.
Remove, lock, or configure a password for any account with a blank password.

```text
# passwd [username]
```

or
Use the passwd -l command to lock accounts that are not permitted to execute
commands.
or
Use the passwd -N command to set accounts to be non-login.

## 1.84 SOL-11.1-040130 Systems must employ cryptographic hashes for passwords using the SHA-2 family of algorithms or FIPS 140-2 approved successors. (Manual)

Level: CAT II

The root role is required.
Configure the system to disallow the use of UNIX encryption and enable SHA256 as the
default encryption hash.

```text
# pfedit /etc/security/policy.conf
```

Check that the following lines exist and are not commented out:

```text
CRYPT_DEFAULT=6
CRYPT_ALGORITHMS_ALLOW=5,6
```

## 1.85 SOL-11.1-040140 The system must disable accounts after three consecutive unsuccessful login attempts. (Manual)

Level: CAT II

The root role is required.

```text
# pfedit /etc/default/login
```

Change the line:

```text
#RETRIES=5
```

to read

```text
RETRIES=3
pfedit /etc/security/policy.conf
```

Change the line containing

```text
#LOCK_AFTER_RETRIES
```

to read:

```text
LOCK_AFTER_RETRIES=YES
```

If a user has lock_after_retries set to "no", update the user's attributes using the
command:

```text
# usermod -K lock_after_retries=yes [username]
```

## 1.86 SOL-11.1-040160 The delay between login prompts following a failed login attempt must be at least 4 seconds. (Manual)

Level: CAT II

The root role is required.

```text
# pfedit the /etc/default/login
```

Locate the line containing:

```text
SLEEPTIME
```

Change the line to read:

```text
SLEEPTIME=4
```

## 1.87 SOL-11.1-040170 The system must require users to re-authenticate to unlock a graphical desktop environment. (Manual)

Level: CAT II

The root role is required.
Edit the global screensaver configuration file to ensure 15 minute screen lock.

```text
# pfedit /usr/share/X11/app-defaults/XScreenSaver
```

Find the timeout control lines and change them to read:

```text
*timeout: 0:15:00
*lockTimeout: 0:00:05
*lock: True
```

For each user on the system, edit their local $HOME/.xscreensaver file and change the
timeout values.

```text
# pfedit $HOME/.xscreensaver
```

Find the timeout control lines and change them to read:

```text
timeout: 0:15:00
lockTimeout: 0:00:05
lock: True
```

## 1.88 SOL-11.1-040180 Graphical desktop environments provided by the system must automatically lock after 15 minutes of inactivity. (Manual)

Level: CAT II

The root role is required.
Edit the global screensaver configuration file to ensure 15 minute screen lock.

```text
# pfedit /usr/share/X11/app-defaults/XScreenSaver
```

Find the timeout control lines and change them to read:

```text
*timeout: 0:15:00
*lockTimeout:0:00:05
*lock: True
```

For each user on the system, edit their local $HOME/.xscreensaver file and change the
timeout values.

```text
# pfedit $HOME/.xscreensaver
```

Find the timeout control lines and change them to read:

```text
timeout: 0:15:00
lockTimeout:0:00:05
lock: True
```

## 1.89 SOL-11.1-040190 The system must prevent the use of dictionary words for passwords. (Manual)

Level: CAT II

The root role is required.

```text
# pfedit /etc/default/passwd
```

Insert the lines:

```text
DICTIONLIST=/usr/share/lib/dict/words
DICTIONDBDIR=/var/passwd
```

Generate the password dictionary by running the mkpwdict command.

```text
# mkpwdict -s /usr/share/lib/dict/words
```

## 1.90 SOL-11.1-040200 The system must restrict the ability of users to assume excessive privileges to members of a defined group and prevent unauthorized users from accessing administrative tools. (Manual)

Level: CAT II

The root role is required.
Convert the root user into a role.

```text
# usermod -K type=role root
```

Add the root role to authorized users' logins.

```text
# usermod -R +root [username]
```

Remove the root role from users who should not be authorized to assume it.

```text
# usermod -R -root [username]
```

## 1.91 SOL-11.1-040230 The operating system must require individuals to be authenticated with an individual authenticator prior to using a group authenticator. (Manual)

Level: CAT II

The root role is required.
Convert the root user into a role.

```text
# usermod -K type=role root
```

Add the root role to authorized users' logins.

```text
# usermod -R +root [username]
```

Remove the root role from users who should not be authorized to assume it.

```text
# usermod -R -root [username]
```

## 1.92 SOL-11.1-040250 The default umask for system and users must be 077. (Manual)

Level: CAT II

The root role is required.
Edit local and global initialization files containing "umask" and change them to use 077.

```text
# pfedit /etc/default/login
```

Insert the line

```text
UMASK=077
# pfedit [user initialization file]
```

Insert the line

```text
umask 077
```

## 1.93 SOL-11.1-040260 The default umask for FTP users must be 077. (Manual)

Level: CAT III

The root role is required.

```text
# pkg list service/network/ftp
```

If the output of this command is:

```text
pkg list: no packages matching 'service/network/ftp' installed
```

no further action is required. Otherwise, edit the FTP configuration file.

```text
# pfedit /etc/proftpd.conf
```

Locate the line containing:

```text
Umask
```

Change the line to read:

```text
Umask 077
```

## 1.94 SOL-11.1-040270 The value mesg n must be configured as the default setting for all users. (Manual)

Level: CAT III

The root role is required.
Edit the default profile configuration files.

```text
# pfedit /etc/profile
# pfedit /etc/.login
```

In each file add a new line:

```text
mesg n
```

For each user on the system, enter the command:

```text
# mesg n
```

## 1.95 SOL-11.1-040280 User accounts must be locked after 35 days of inactivity. (Manual)

Level: CAT II

The root role is required.
Perform the following to implement the recommended state:

```text
# useradd -D -f 35
```

To set this policy on a user account, use the command(s):

```text
# usermod -f 35 [username]
```

To set this policy on a role account, use the command(s):

```text
# rolemod -f 35 [name]
```

## 1.96 SOL-11.1-040310 Login services for serial ports must be disabled. (Manual)

Level: CAT II

The Service Operator profile is required.
Disable serial terminal services.

```text
# pfexec svcadm disable svc:/system/console-login:terma
# pfexec svcadm disable svc:/system/console-login:termb
```

## 1.97 SOL-11.1-040315 Access to a domain console via telnet must be restricted to the local host. (Manual)

Level: CAT II

The root role is required. This action applies only to the control domain.
Determine the domain that you are currently securing.

```text
# virtinfo
Domain role: LDoms control I/O service root
The current domain is the control domain, which is also an I/O domain, the service domain, and a root I/O domain.
```

If the current domain is not the control domain, this action does not apply.
Create a password-controlled role that has the solaris.vntsd.consoles authorization,
which permits access to all domain consoles.

```text
# roleadd -A solaris.vntsd.consoles [role-name]
# passwd [role-name]
```

Assign the new role to a user.

```text
# usermod -R [role-name] [username]
```

## 1.98 SOL-11.1-040316 Access to a logical domain console must be restricted to authorized users. (Manual)

Level: CAT II

The root role is required. This action applies only to the control domain.
Determine the domain that you are currently securing.

```text
# virtinfo
Domain role: LDoms control I/O service root
The current domain is the control domain, which is also an I/O domain, the service domain, and a root I/O domain.
```

If the current domain is not the control domain, this action does not apply.
Configure the vntsd service to require authorization.

```text
# svccfg -s vntsd setprop vntsd/authorization = true
```

The vntsd service must be restarted for the changes to take effect.

```text
# svcadm restart vntsd
```

## 1.99 SOL-11.1-040320 The nobody access for RPC encryption key storage service must be disabled. (Manual)

Level: CAT II

Determine if the rpc-authdes package is installed:

```text
# pkg list solaris/legacy/security/rpc-authdes
```

If the output of this command is:

```text
pkg list: no packages matching 'solaris/legacy/security/rpc-authdes' installed
```

no further action is required.
The root role is required.
Modify the /etc/default/keyserv file.

```text
# pfedit /etc/default/keyserv
```

Locate the line:

```text
#ENABLE_NOBODY_KEYS=YES
```

Change it to:

```text
ENABLE_NOBODY_KEYS=NO
```

## 1.100 SOL-11.1-040330 X11 forwarding for SSH must be disabled. (Manual)

Level: CAT II

The root role is required.
Modify the sshd_config file.

```text
# pfedit /etc/ssh/sshd_config
```

Locate the line containing:

```text
X11Forwarding
```

Change it to:

```text
X11Forwarding no
```

Restart the SSH service.

```text
# svcadm restart svc:/network/ssh
```

## 1.101 SOL-11.1-040331 The sshd server must bind the X11 forwarding server to the loopback address. (Manual)

Level: CAT II

The root role is required.
Modify the sshd_config file.

```text
# vi /etc/ssh/sshd_config
```

Locate the line containing:

```text
X11UseLocalhost
```

Change it to:

```text
X11UseLocalhost yes
```

Restart the SSH service.

```text
# svcadm restart svc:/network/ssh
```

## 1.102 SOL-11.1-040340 Consecutive login attempts for SSH must be limited to 3. (Manual)

Level: CAT III

The root role is required.
Modify the sshd_config file.

```text
# pfedit /etc/ssh/sshd_config
```

Locate the line containing:

```text
MaxAuthTries
```

Change it to:

```text
MaxAuthTries 6
```

Restart the SSH service.

```text
# svcadm restart svc:/network/ssh
```

Note: Solaris SSH MaxAuthTries of 6 maps to 3 actual failed attempts.

## 1.103 SOL-11.1-040350 The rhost-based authentication for SSH must be disabled. (Manual)

Level: CAT II

The root role is required.
Modify the sshd_config file

```text
# pfedit /etc/ssh/sshd_config
```

Locate the line containing:

```text
IgnoreRhosts
```

Change it to:

```text
IgnoreRhosts yes
```

Restart the SSH service.

```text
# svcadm restart svc:/network/ssh
```

This action will only set the IgnoreRhosts line if it already exists in the file to ensure that
it is set to the proper value. If the IgnoreRhosts line does not exist in the file, the default
setting of "Yes" is automatically used, so no additional changes are needed.

## 1.104 SOL-11.1-040360 Direct root account login must not be permitted for SSH access. (Manual)

Level: CAT II

The root role is required.
Modify the sshd_config file

```text
# pfedit /etc/ssh/sshd_config
```

Locate the line containing:

```text
PermitRootLogin
```

Change it to:

```text
PermitRootLogin no
```

Restart the SSH service.

```text
# svcadm restart svc:/network/ssh
```

## 1.105 SOL-11.1-040370 Login must not be permitted with empty/null passwords for SSH. (Manual)

Level: CAT I

The root role is required.
Modify the sshd_config file

```text
# pfedit /etc/ssh/sshd_config
```

Locate the line containing:

```text
PermitEmptyPasswords
```

Change it to:

```text
PermitEmptyPasswords no
```

Restart the SSH service.

```text
# svcadm restart svc:/network/ssh
```

## 1.106 SOL-11.1-040380 The operating system must terminate the network connection associated with a communications session at the end of the session or after 10 minutes of inactivity. (Manual)

Level: CAT III

The root role is required.
Configure the system to disconnect SSH sessions after 10 minutes of inactivity.
Modify the sshd_config file:

```text
# pfedit /etc/ssh/sshd_config
```

Modify or add the lines containing:

```text
ClientAliveInterval
ClientAliveCountMax
```

Change them to:

```text
ClientAliveInterval 600
ClientAliveCountMax 0
```

Restart the SSH service:

```text
# svcadm restart svc:/network/ssh
```

## 1.107 SOL-11.1-040390 Host-based authentication for login-based services must be disabled. (Manual)

Level: CAT II

Note: This is the location for Solaris 11.1. For earlier versions, the information is in
/etc/pam.conf.
The root role is required.

```text
# ls -l /etc/pam.d
```

to identify the various configuration files used by PAM.
Search each file for the pam_rhosts_auth.so.1 entry.

```text
# grep pam_rhosts_auth.so.1 [filename]
```

Identify the file with the line pam_hosts_auth.so.1 in it.

```text
# pfedit [filename]
```

Insert a comment character (#) at the beginning of the line containing
"pam_hosts_auth.so.1".

## 1.108 SOL-11.1-040400 The use of FTP must be restricted. (Manual)

Level: CAT II

The root role is required.
Determine if the FTP server package is installed:

```text
# pkg list service/network/ftp
```

If the output of this command is:

```text
pkg list: no packages matching 'service/network/ftp' installed
```

no further action is required.

```text
# for user in `logins -s | awk '{ print $1 }'` \
aiuser noaccess nobody nobody4; do
$(echo $user >> /etc/ftpd/ftpusers)
done
# sort -u /etc/ftpd/ftpusers > /etc/ftpd/ftpusers.temp
# mv /etc/ftpd/ftpusers.temp /etc/ftpd/ftpusers
```

## 1.109 SOL-11.1-040410 The system must not allow autologin capabilities from the GNOME desktop. (Manual)

Level: CAT I

The root role is required.
Modify the /etc/pam.d/gdm-autologin file.

```text
# pfedit /etc/pam.d/gdm-autologin
```

Locate the lines:

```text
auth required pam_unix_cred.so.1
auth sufficient pam_allow.so.1
account sufficient pam_allow.so.1
```

Change the lines to read:

```text
#auth required pam_unix_cred.so.1
#auth sufficient pam_allow.so.1
#account sufficient pam_allow.so.1
```

## 1.110 SOL-11.1-040420 Unauthorized use of the at or cron capabilities must not be permitted. (Manual)

Level: CAT II

The root role is required.
Modify the cron configuration files.

```text
# mv /etc/cron.d/cron.deny /etc/cron.d/cron.deny.temp
# mv /etc/cron.d/at.deny /etc/cron.d/at.deny.temp
```

Skip the remaining steps only if using the “solaris.jobs.user” RBAC role.

```text
# echo root > /etc/cron.d/cron.allow
# cp /dev/null /etc/cron.d/at.allow
# chown root:root /etc/cron.d/cron.allow /etc/cron.d/at.allow
# chmod 400 /etc/cron.d/cron.allow /etc/cron.d/at.allow
```

## 1.111 SOL-11.1-040430 Logins to the root account must be restricted to the system console only. (Manual)

Level: CAT II

The root role is required.
Modify the /etc/default/login file

```text
# pfedit /etc/default/login
```

Locate the line containing:

```text
CONSOLE
```

Change it to read:

```text
CONSOLE=/dev/console
```

## 1.112 SOL-11.1-040450 The operating system, upon successful logon, must display to the user the date and time of the last logon (access). (Manual)

Level: CAT III

The root role is required for this action.

```text
# pfedit /etc/ssh/sshd_config
```

Locate the line containing:

```text
PrintLastLog no
```

and place a comment sign ("# ")at the beginning of the line or delete the line

```text
# PrintLastLog no
```

Restart the ssh service

```text
# pfexec svcadm restart svc:/network/ssh
```

## 1.113 SOL-11.1-040460 The operating system must provide the capability for users to directly initiate session lock mechanisms. (Manual)

Level: CAT II

User-initiated session lock is accessible from the GNOME graphical desktop menu
GNOME 2: System \>\> Lock Screen.
GNOME 3: Status Menu (top right corner) \>\> Lock Icon.
However, the user has the option to disable screensaver lock.
For Solaris 11, 11.1, 11.2, and 11.3:
In the GNOME 2 desktop: System \>\> Preferences \>\> Screensaver.
For Solaris 11.4 or newer:
If using the default GNOME desktop: Activities \>\> Show Applications \>\> select
"Screensaver" icon.
If using the GNOME Classic desktop: Applications \>\> Other \>\> Screensaver.
Ensure that "Mode" is set to "Blank Screen only".

## 1.114 SOL-11.1-040470 The operating system session lock mechanism, when activated on a device with a display screen, must place a publicly viewable pattern onto the associated display, hiding what was previously visible on the screen. (Manual)

Level: CAT II

For Solaris 11, 11.1, 11.2, and 11.3:
In the GNOME 2 desktop: System \>\> Preferences \>\> Screensaver.
For Solaris 11.4 or newer:
If using the default GNOME desktop: Activities \>\> Show Applications \>\> select
“Screensaver” icon.
If using the GNOME Classic desktop: Applications \>\> Other \>\> Screensaver.
Click on Mode's pull-down.
Select: "Blank Screen Only".
Ensure that "Blank Screen Only" is selected.

## 1.115 SOL-11.1-040480 The operating system must not allow logins for users with blank passwords. (Manual)

Level: CAT I

The root role is required.
Modify the /etc/default/login file.

```text
# pfedit /etc/default/login
```

Insert the line:

```text
PASSREQ=YES
```

## 1.116 SOL-11.1-040490 The operating system must prevent remote devices that have established a non-remote connection with the system from communicating outside of the communication path with resources in external networks. (Manual)

Level: CAT II

The root Role is required.
Remove net_access privilege from users who may be accessing the systems externally.
1. Create an RBAC Profile with net_access restriction

```text
# profiles -p RestrictOutbound
profiles:RestrictOutbound> set desc="Restrict Outbound Connections" profiles:RestrictOutbound> set limitpriv=zone,!net_access profiles:RestrictOutbound> exit
```

2. Assign the RBAC Profile to a user

```text
# usermod -P +RestrictOutbound [username]
```

This prevents the user from initiating any outbound network connections.

## 1.117 SOL-11.1-040500 The operating system must limit the number of concurrent sessions for each account to an organization-defined number of sessions. (Manual)

Level: CAT III

Identify the organizational requirements for maximum number of sessions and which
users must be restricted. If there are no requirements to limit concurrent sessions, this
item does not apply.
The Project Management profile is required.
For each user requiring concurrent session restrictions, add the user to the special
user.[username] project where [username] is the user's account username where [MAX]
is equal to the organizational requirement.

```text
# pfexec projadd -K 'project.max-tasks=(privileged,[MAX],deny)' user.[username]
```

Determine the project membership for the user.

```text
# projects [username]
```

If the user is a member of any projects other than default, group.[groupname], or
user.[username], remove that project from the user's account.
The root role is required.

```text
# pfedit /etc/user_attr
```

Locate the line containing the user's username. Remove any project=[projectname]
entries from the fifth field.

```text
# pfedit /etc/project
```

Locate the line containing the user's username in a project other than default,
group.[groupname], or user.[username], and remove the user from the project's entry or
entries from the fourth field.

## 1.118 SOL-11.1-050010 The system must disable directed broadcast packet forwarding. (Manual)

Level: CAT III

The Network Management profile is required.
Disable directed broadcast packet forwarding.

```text
# pfexec ipadm set-prop -p _forward_directed_broadcasts=0 ip
```

## 1.119 SOL-11.1-050020 The system must not respond to ICMP timestamp requests. (Manual)

Level: CAT III

The Network Management profile is required.
Disable source respond to timestamp.

```text
# pfexec ipadm set-prop -p _respond_to_timestamp=0 ip
```

## 1.120 SOL-11.1-050030 The system must not respond to ICMP broadcast timestamp requests. (Manual)

Level: CAT III

The Network Management profile is required.
Disable respond to timestamp broadcasts.

```text
# pfexec ipadm set-prop -p _respond_to_timestamp_broadcast=0 ip
```

## 1.121 SOL-11.1-050040 The system must not respond to ICMP broadcast netmask requests. (Manual)

Level: CAT III

The Network Management profile is required.
Disable responses to address mask broadcast.

```text
# pfexec ipadm set-prop -p _respond_to_address_mask_broadcast=0 ip
```

## 1.122 SOL-11.1-050050 The system must not respond to broadcast ICMP echo requests. (Manual)

Level: CAT II

The Network Management profile is required.
Disable respond to echo broadcast.

```text
# pfexec ipadm set-prop -p _respond_to_echo_broadcast=0 ip
```

## 1.123 SOL-11.1-050060 The system must not respond to multicast echo requests. (Manual)

Level: CAT III

The Network Management profile is required.
Disable respond to echo multi-cast for IPv4 and IPv6.

```text
# pfexec ipadm set-prop -p _respond_to_echo_multicast=0 ipv4
# pfexec ipadm set-prop -p _respond_to_echo_multicast=0 ipv6
```

## 1.124 SOL-11.1-050070 The system must ignore ICMP redirect messages. (Manual)

Level: CAT III

The Network Management profile is required.
Disable ignore redirects for IPv4 and IPv6.

```text
# pfexec ipadm set-prop -p _ignore_redirect=1 ipv4
# pfexec ipadm set-prop -p _ignore_redirect=1 ipv6
```

## 1.125 SOL-11.1-050080 The system must set strict multihoming. (Manual)

Level: CAT II

The Network Management profile is required.
Disable strict multihoming for IPv4 and IPv6.

```text
# pfexec ipadm set-prop -p _strict_dst_multihoming=1 ipv4
# pfexec ipadm set-prop -p _strict_dst_multihoming=1 ipv6
```

## 1.126 SOL-11.1-050090 The system must disable ICMP redirect messages. (Manual)

Level: CAT III

The Network Management profile is required.
If the version of Solaris is earlier than Solaris 11.2, disable send redirects for IPv4 and
IPv6.

```text
# pfexec ipadm set-prop -p _send_redirects=0 ipv4
# pfexec ipadm set-prop -p _send_redirects=0 ipv6
```

If the version of Solaris is Solaris 11.2 or later, disable send redirects for IPv4 and IPv6.

```text
# pfexec ipadm set-prop -p send_redirects=off ipv4
# pfexec ipadm set-prop -p send_redirects=off ipv6
```

## 1.127 SOL-11.1-050100 The system must disable TCP reverse IP source routing. (Manual)

Level: CAT III

The Network Management profile is required.
Disable reverse source routing.

```text
# pfexec ipadm set-prop -p _rev_src_routes=0 tcp
```

## 1.128 SOL-11.1-050110 The system must set maximum number of half-open TCP connections to 4096. (Manual)

Level: CAT II

The Network Management profile is required
Configure maximum TCP connections for IPv4 and IPv6.

```text
# pfexec ipadm set-prop -p _conn_req_max_q0=4096 tcp
```

## 1.129 SOL-11.1-050120 The system must set maximum number of incoming connections to 1024. (Manual)

Level: CAT III

The Network Management profile is required.
Configure maximum number of incoming connections.

```text
# pfexec ipadm set-prop -p _conn_req_max_q=1024 tcp
```

## 1.130 SOL-11.1-050130 The system must disable network routing unless required. (Manual)

Level: CAT II

The Network Management profile is required.
Disable routing for IPv4 and IPv6.

```text
# pfexec routeadm -d ipv4-forwarding -d ipv4-routing
# pfexec routeadm -d ipv6-forwarding -d ipv6-routing
```

To apply these changes to the running system, use the command:

```text
# pfexec routeadm -u
```

## 1.131 SOL-11.1-050140 The system must implement TCP Wrappers. (Manual)

Level: CAT III

The root role is required.
Configure allowed and denied hosts per organizational policy.
1. Create and customize the policy in /etc/hosts.allow:

```text
# echo "ALL: [net]/[mask] , [net]/[mask], ..." > /etc/hosts.allow
```

where each [net\>/[mask\> combination (for example, the Class C address block
"192.168.1.0/255.255.255.0") can represent one network block in use by the
organization that requires access to this system.
2. Create a default deny policy in /etc/hosts.deny:

```text
# echo "ALL: ALL" >/etc/hosts.deny
```

3. Enable TCP Wrappers for all services started by inetd:

```text
# inetadm -M tcp_wrappers=TRUE
```

## 1.132 SOL-11.1-050240 The boundary protection system (firewall) must be configured to deny network traffic by default and must allow network traffic by exception (i.e., deny all, permit by exception). (Manual)

Level: CAT II

The root role is required.
For Solaris 11, 11.1, 11.2, and 11.3, that use IP Filter, configure and enable the IP
Filters policy.

```text
# pfedit /etc/ipf/ipf.conf.
```

Add the following lines to the file:

```text
# Do not allow all outbound traffic, keep state, and log
block out log all keep state keep frags
# Block and log everything else that comes in
block in log all
block in log from any to 255.255.255.255
block in log from any to 127.0.0.1/32
```

Enable ipfilter.

```text
# svcadm enable ipfilter
```

Notify ipfilter to use the new configuration file.

```text
# ipf -Fa -f /etc/ipf/ipf.conf
```

For Solaris 11.3 or newer, that use Packet Filter, configure and enable the Packet
Filter’s policy.

```text
# pfedit /etc/firewall/pf.conf.
```

Add either of the following lines to the file:

```text
# Block and log all traffic on all interfaces in either direction from anywhere to anywhere
block log all
```

or

```text
# Drop traffic and log it to a fllog interface for more detailed inspection or analysis using tools like tcpdump
block drop log (to pflog0) all
```

Enable Packet Filter.

```text
# svcadm enable firewall:default
```

Enable Packet Filter logging daemon.

```text
# svcadm enable firewall/pflog:default
```

Note: Because the default firewall rules block all network access to the system, ensure
that there is still a method to access the system such as SSH or console access prior to
activating the firewall rules. Operational requirements may dictate the addition of
protocols such as SSH, DNS, NTP, HTTP, and HTTPS to be allowed.

## 1.133 SOL-11.1-050370 The system must prevent local applications from generating source-routed packets. (Manual)

Level: CAT III

The root role is required.

```text
# pfedit /etc/ipf/ipf.conf
```

For Solaris 11, 11.1, 11.2, and 11.3 that use IP Filter dd rules to block outgoing source-
routed packets, such as:

```text
block out log quick all with opt lsrr
block out log quick all with opt ssrr
```

Reload the IPF rules.

```text
# ipf -Fa -A -f /etc/ipf/ipf.conf
```

For Solaris 11.3 or newer that use Packet Filter remove or modify any rules that include
"allow-opts".
Reload the Packet Filter rules:

```text
# svcadm refresh firewall:default
```

## 1.134 SOL-11.1-050380 The operating system must display the DoD approved system use notification message or banner before granting access to the system for general system logons. (Manual)

Level: CAT III

The root role is required.
Edit the contents of these two files and ensure that the proper DoD banner message is
viewable.

```text
# pfedit /etc/motd
# pfedit /etc/issue
```

The DoD required text is:

```text
"You are accessing a U.S. Government (USG) Information System (IS) that is provided for USG-authorized use only. By using this IS (which includes any device attached to this IS), you consent to the following conditions:
-The USG routinely intercepts and monitors communications on this IS for purposes including, but not limited to, penetration testing, COMSEC monitoring, network operations and defense, personnel misconduct (PM), law enforcement (LE), and counterintelligence (CI) investigations.
-At any time, the USG may inspect and seize data stored on this IS. -Communications using, or data stored on, this IS are not private, are subject to routine monitoring, interception, and search, and may be disclosed or used for any USG-authorized purpose.
-This IS includes security measures (e.g., authentication and access controls) to protect USG interests -- not for your personal benefit or privacy. -Notwithstanding the above, using this IS does not constitute consent to PM, LE or CI investigative searching or monitoring of the content of privileged communications, or work product, related to personal representation or services by attorneys, psychotherapists, or clergy, and their assistants. Such communications and work product are private and confidential. See User Agreement for details."
```

## 1.135 SOL-11.1-050390 The operating system must display the DoD approved system use notification message or banner for SSH connections. (Manual)

Level: CAT III

The root role is required.
Edit the SSH configuration file.

```text
# pfedit /etc/ssh/sshd_config
```

Locate the file containing:

```text
Banner
```

Change the line to read:

```text
Banner /etc/issue
```

Edit the /etc/issue file

```text
# pfedit /etc/issue
```

The DoD required text is:

```text
"You are accessing a U.S. Government (USG) Information System (IS) that is provided for USG-authorized use only. By using this IS (which includes any device attached to this IS), you consent to the following conditions:
-The USG routinely intercepts and monitors communications on this IS for purposes including, but not limited to, penetration testing, COMSEC monitoring, network operations and defense, personnel misconduct (PM), law enforcement (LE), and counterintelligence (CI) investigations.
-At any time, the USG may inspect and seize data stored on this IS. -Communications using, or data stored on, this IS are not private, are subject to routine monitoring, interception, and search, and may be disclosed or used for any USG-authorized purpose.
-This IS includes security measures (e.g., authentication and access controls) to protect USG interests -- not for your personal benefit or privacy. -Notwithstanding the above, using this IS does not constitute consent to PM, LE or CI investigative searching or monitoring of the content of privileged communications, or work product, related to personal representation or services by attorneys, psychotherapists, or clergy, and their assistants. Such communications and work product are private and confidential. See User Agreement for details."
```

Restart the SSH service

```text
# svcadm restart svc:/network/ssh
```

## 1.136 SOL-11.1-050410 The GNOME service must display the DoD approved system use notification message or banner before granting access to the system. (Manual)

Level: CAT III

The root role is required.
If the system does not use XWindows, this is not applicable.

```text
# pfedit /etc/issue
```

Insert the proper DoD banner message text. The DoD required text is:

```text
"You are accessing a U.S. Government (USG) Information System (IS) that is provided for USG-authorized use only. By using this IS (which includes any device attached to this IS), you consent to the following conditions:
-The USG routinely intercepts and monitors communications on this IS for purposes including, but not limited to, penetration testing, COMSEC monitoring, network operations and defense, personnel misconduct (PM), law enforcement (LE), and counterintelligence (CI) investigations.
-At any time, the USG may inspect and seize data stored on this IS. -Communications using, or data stored on, this IS are not private, are subject to routine monitoring, interception, and search, and may be disclosed or used for any USG-authorized purpose.
-This IS includes security measures (e.g., authentication and access controls) to protect USG interests -- not for your personal benefit or privacy. -Notwithstanding the above, using this IS does not constitute consent to PM, LE or CI investigative searching or monitoring of the content of privileged communications, or work product, related to personal representation or services by attorneys, psychotherapists, or clergy, and their assistants. Such communications and work product are private and confidential. See User Agreement for details."
# pfedit /etc/gdm/Init/Default
```

Add the following content before the "exit 0" line of the file.

```text
/usr/bin/zenity --text-info --width=800 --height=300 \
--title="Security Message" --filename=/etc/issue
```

## 1.137 SOL-11.1-050430 The FTP service must display the DoD approved system use notification message or banner before granting access to the system. (Manual)

Level: CAT III

The root role is required.
The package: pkg:/service/network/ftp must be installed.

```text
# pfedit /etc/issue
```

Insert the proper DoD banner message text. The DoD required text is:

```text
"You are accessing a U.S. Government (USG) Information System (IS) that is provided for USG-authorized use only. By using this IS (which includes any device attached to this IS), you consent to the following conditions:
-The USG routinely intercepts and monitors communications on this IS for purposes including, but not limited to, penetration testing, COMSEC monitoring, network operations and defense, personnel misconduct (PM), law enforcement (LE), and counterintelligence (CI) investigations.
-At any time, the USG may inspect and seize data stored on this IS. -Communications using, or data stored on, this IS are not private, are subject to routine monitoring, interception, and search, and may be disclosed or used for any USG-authorized purpose.
-This IS includes security measures (e.g., authentication and access controls) to protect USG interests -- not for your personal benefit or privacy. -Notwithstanding the above, using this IS does not constitute consent to PM, LE or CI investigative searching or monitoring of the content of privileged communications, or work product, related to personal representation or services by attorneys, psychotherapists, or clergy, and their assistants. Such communications and work product are private and confidential. See User Agreement for details."
# echo "DisplayConnect /etc/issue" >> /etc/proftpd.conf
# svcadm restart ftp
```

## 1.138 SOL-11.1-050460 The operating system must terminate all sessions and network connections when nonlocal maintenance is completed. (Manual)

Level: CAT II

The root role is required.
Configure the system to disconnect SSH sessions after 10 minutes of inactivity.

```text
# pfedit /etc/ssh/sshd_config
```

Insert the two lines:

```text
ClientAliveInterval 600
ClientAliveCountMax 0
```

Restart the SSH service with the new configuration.

```text
# svcadm restart svc:/network/ssh
```

## 1.139 SOL-11.1-050470 The operating system must prevent internal users from sending out packets which attempt to manipulate or spoof invalid IP addresses. (Manual)

Level: CAT II

Determine the name of the zone that you are currently securing.

```text
# zonename
```

If the command output is "global", then only the "phys" and "SR-IOV" interfaces
assigned to the global zone require configuration. If using a non-Global zone, then all
"phys" and "SR-IOV" interfaces assigned to the zone require configuration.
The Network Link Security profile is required.
Determine which network interfaces are available and what protection modes are
enabled and required.
Enable link protection based on each configured network interface type.
For InfiniBand:

```text
# pfexec dladm set-linkprop -p protection=restricted,ip-nospoof,dhcp-nospoof [interface name]
```

For IP forwarding:

```text
# pfexec dladm set-linkprop -p protection=mac-nospoof,restricted,dhcp-nospoof [interface name]
```

For SR-IOV:

```text
# pfexec dladm set-linkprop -p protection=mac-nospoof,restricted,dhcp-nospoof [interface name]
```

For Ethernet without IP forwarding:

```text
# pfexec dladm set-linkprop -p protection=mac-nospoof,restricted,ip-nospoof,dhcp-nospoof [interface name]
```

## 1.140 SOL-11.1-050480 Wireless network adapters must be disabled. (Manual)

Level: CAT II

Configure the system to disable all wireless network interfaces.

## 1.141 SOL-11.1-060010 The operating system must use mechanisms for authentication to a cryptographic module meeting the requirements of applicable federal laws, Executive orders, directives, policies, regulations, standards, and guidance for such authentication. (Manual)

Level: CAT II

The Crypto Management profile is required to execute this command.
This action applies to the global zone only. Determine the zone that you are currently
securing.

```text
# zonename
```

If the command output is "global", this action applies.
Enable FIPS-140 mode.

```text
# pfexec cryptoadm enable fips-140
```

Reboot the system as requested.

## 1.142 SOL-11.1-060060 The operating system must employ FIPS-validate or NSA-approved cryptography to implement digital signatures. (Manual)

Level: CAT II

The Crypto Management profile is required to execute this command.
This action applies to the global zone only. Determine the zone that you are currently
securing.

```text
# zonename
```

If the command output is "global", this action applies.
Enable FIPS-140 mode.

```text
# pfexec cryptoadm enable fips-140
```

Reboot the system as requested.

## 1.143 SOL-11.1-060070 The operating system must protect the integrity of transmitted information. (Manual)

Level: CAT II

Configure SSH to be enabled.

```text
# svcadm enable svc:/network/ssh
```

## 1.144 SOL-11.1-060080 The operating system must employ cryptographic mechanisms to recognize changes to information during transmission unless otherwise protected by alternative physical measures. (Manual)

Level: CAT II

Configure SSH to be enabled.

```text
# svcadm enable svc:/network/ssh
```

## 1.145 SOL-11.1-060090 The operating system must maintain the integrity of information during aggregation, packaging, and transformation in preparation for transmission. (Manual)

Level: CAT II

All remote sessions must be conducted via SSH and IPsec. Ensure that SSH and IPsec
are the only protocols used.

## 1.146 SOL-11.1-060100 The operating system must protect the confidentiality of transmitted information. (Manual)

Level: CAT II

All remote sessions must be conducted via SSH and IPsec. Ensure that SSH and IPsec
are the only protocols used.

## 1.147 SOL-11.1-060110 The operating system must employ cryptographic mechanisms to prevent unauthorized disclosure of information during transmission unless otherwise protected by alternative physical measures. (Manual)

Level: CAT II

All remote sessions must be conducted via SSH and IPsec. Ensure that SSH and IPsec
are the only protocols used.

## 1.148 SOL-11.1-060120 The operating system must maintain the confidentiality of information during aggregation, packaging, and transformation in preparation for transmission. (Manual)

Level: CAT II

All remote sessions must be conducted via SSH and IPsec. Ensure that SSH and IPsec
are the only protocols used.

## 1.149 SOL-11.1-060130 The operating system must implement DoD-approved encryption to protect the confidentiality of remote access sessions. (Manual)

Level: CAT II

The root role is required.
Modify the sshd_config file.

```text
# pfedit /etc/ssh/sshd_config
```

Change or set the ciphers line to the following:

```text
ciphers aes256-ctr,aes192-ctr,aes128-ctr
```

Restart the SSH service.

```text
# svcadm restart svc:/network/ssh
```

## 1.150 SOL-11.1-060140 The operating system must use cryptographic mechanisms to protect and restrict access to information on portable digital media. (Manual)

Level: CAT II

The root role is required.
Format a removable device as a ZFS encrypted file system.
This action applies to the global zone only. Determine the zone that you are currently
securing.

```text
# zonename
```

If the command output is "global", this action applies.
The ZFS File System Management and ZFS Storage management profiles are required.
Insert the removable device:

```text
# rmformat
```

This command lists all attached removable devices. Note the device logical node name.
For example: /dev/rdsk/c8t0d0p0
Create an encrypted zpool on this device using a poolname of your choice:

```text
# pfexec zpool create -O encryption=on [poolname] c8t0d0p0
```

Enter a passphrase and confirm the passphrase. Keep the passphrase secure.
Export the zpool before removing the media:

```text
# pfexec export [poolname]
```

It will be necessary to enter the passphrase when inserting and importing the removable
media zpool:
Insert the removable media

```text
# pfexec import [poolname]
```

Only store data in the encrypted file system.

## 1.151 SOL-11.1-060150 The operating system must employ cryptographic mechanisms to protect information in storage. (Manual)

Level: CAT III

The ZFS file system management profile is required.
ZFS file system encryption may only be enabled on creation of the file system. If a file
system must be encrypted and is not, its data should be archived, it must be removed
and re-created.
First, stop running applications using the file systems, archive the data, unmount, and
then remove the file system.

```text
# umount [file system name]
# zfs destroy [file system name]
```

When creating ZFS file systems, ensure that they are created as encrypted file systems.

```text
# pfexec zfs create -o encryption=on [file system name]
Enter passphrase for '[file system name]': xxxxxxx
Enter again: xxxxxxx
```

Store the passphrase in a safe location. The passphrase will be required to mount the
file systems upon system reboot. If automated mounting is required, the passphrase
must be stored in a file.

## 1.152 SOL-11.1-060160 The operating system must protect the confidentiality and integrity of information at rest. (Manual)

Level: CAT III

The ZFS file system management profile is required.
ZFS file system encryption may only be enabled on creation of the file system. If a file
system must be encrypted and is not, its data should be archived, it must be removed
and re-created.
First, stop running applications using the file systems, archive the data, unmount, and
then remove the file system.

```text
# umount [file system name]
# zfs destroy [file system name]
```

When creating ZFS file systems, ensure that they are created as encrypted file systems.

```text
# pfexec zfs create -o encryption=on [file system name]
Enter passphrase for '[file system name]': xxxxxxx
Enter again: xxxxxxx
```

Store the passphrase in a safe location. The passphrase will be required to mount the
file systems upon system reboot. If automated mounting is required, the passphrase
must be stored in a file.

## 1.153 SOL-11.1-060170 The operating system must employ cryptographic mechanisms to prevent unauthorized disclosure of information at rest unless otherwise protected by alternative physical measures. (Manual)

Level: CAT III

The ZFS file system management profile is required.
ZFS file system encryption may only be enabled on creation of the file system. If a file
system must be encrypted and is not, its data should be archived, it must be removed
and re-created.
First, stop running applications using the file systems, archive the data, unmount, and
then remove the file system.

```text
# umount [file system name]
# zfs destroy [file system name]
```

When creating ZFS file systems, ensure that they are created as encrypted file systems.

```text
# pfexec zfs create -o encryption=on [file system name]
Enter passphrase for '[file system name]': xxxxxxx
Enter again: xxxxxxx
```

Store the passphrase in a safe location. The passphrase will be required to mount the
file systems upon system reboot. If automated mounting is required, the passphrase
must be stored in a file.

## 1.154 SOL-11.1-060180 The operating system must use cryptographic mechanisms to protect the integrity of audit information. (Manual)

Level: CAT III

The ZFS File System Management and ZFS Storage Management profiles are required.
This action applies to the global zone only. Determine the zone that you are currently
securing.

```text
# zonename
```

If the command output is "global", this action applies.
The Audit Configuration and the Audit Control profiles are required.
If necessary, create a new ZFS pool to store the encrypted audit logs.

```text
# pfexec zpool create auditp mirror [device] [device]
```

Create an encryption key:

```text
# pktool genkey keystore=file outkey=/[filename] keytype=aes keylen=256
```

Create a new file system to store the audit logs with encryption enabled. Use the file
name created in the previous step as the keystore.

```text
# pfexec zfs create -o encryption=aes-256-ccm -o keysource=raw,file:///[filename] -o compression=on -o mountpoint=/audit auditp/auditf
```

Configure auditing to use this encrypted directory.

```text
# pfexec auditconfig -setplugin audit_binfile p_dir=/audit/
```

Refresh the audit service for the setting to be applied:

```text
# pfexec audit -s
```

## 1.155 SOL-11.1-060190 The operating system must protect the integrity of transmitted information. (Manual)

Level: CAT II

The Service Management profile is required.
Configure IPsec encrypted tunneling between two systems.
On both systems review the file /etc/inet/ipsecinit.conf. Ensure that connections
between hosts are configured properly in this file per the Solaris 11 documentation.
Ensure that the IPsec policy service is online:
Enable the IPsec service:

```text
# svcadm enable svc:/network/ipsec/policy:default
```

## 1.156 SOL-11.1-070010 The sticky bit must be set on all world writable directories. (Manual)

Level: CAT II

The root role is required.
Ensure that the "sticky bit" is set on any directories identified during the check steps.

```text
# chmod +t [directory name]
```

## 1.157 SOL-11.1-070020 Permissions on user home directories must be 750 or less permissive. (Manual)

Level: CAT II

The root role is required.
Change the permissions on users' directories to 750 or less permissive.

```text
# chmod 750 [directory name]
```

## 1.158 SOL-11.1-070030 Permissions on user . (hidden) files must be 750 or less permissive. (Manual)

Level: CAT II

The root role is required.
Change the permissions on users' "." files to 750 or less permissive.

```text
# chmod 750 [file name]
```

## 1.159 SOL-11.1-070040 Permissions on user .netrc files must be 750 or less permissive. (Manual)

Level: CAT II

The root role is required.
Change the permissions on users' .netrc files to 750 or less permissive.

```text
# chmod 750 [file name]
```

## 1.160 SOL-11.1-070050 There must be no user .rhosts files. (Manual)

Level: CAT I

The root role is required.
Remove any .rhosts files found.

```text
# rm [file name]
```

## 1.161 SOL-11.1-070060 Groups assigned to users must exist in the /etc/group file. (Manual)

Level: CAT II

The root role is required.
Correct or justify any items discovered in the Audit step. Determine if any groups are in
passwd but not in group, and work with those users or group owners to determine the
best course of action in accordance with site policy.

## 1.162 SOL-11.1-070070 Users must have a valid home directory assignment. (Manual)

Level: CAT III

The root role is required.
Correct or justify any items discovered in the check step. Determine if there exists any
users who are in passwd but do not have a home directory, and work with those users
to determine the best course of action in accordance with site policy. This generally
means deleting the user or creating a valid home directory.

## 1.163 SOL-11.1-070080 All user accounts must be configured to use a home directory that exists. (Manual)

Level: CAT III

The root role is required.
Work with users identified in the check step to determine the best course of action in
accordance with site policy. This generally means deleting the user account or creating
a valid home directory.

## 1.164 SOL-11.1-070090 All home directories must be owned by the respective user assigned to it in /etc/passwd. (Manual)

Level: CAT II

The root role is required.
Correct the owner of any directory that does not match the password file entry for that
user.

```text
# chown [user] [home directory]
```

## 1.165 SOL-11.1-070100 Duplicate User IDs (UIDs) must not exist for users within the organization. (Manual)

Level: CAT II

The root role is required.
Determine if there exists any users who share a common UID, and work with those
users to determine the best course of action in accordance with site policy.
Change user account names and UID or delete accounts, so each account has a
unique name and UID.

## 1.166 SOL-11.1-070110 Duplicate UIDs must not exist for multiple non-organizational users. (Manual)

Level: CAT II

The root role is required.
Determine if there exists any users who share a common UID, and work with those
users to determine the best course of action in accordance with site policy.
Change user account names and UID or delete accounts, so each account has a
unique name and UID.

## 1.167 SOL-11.1-070120 Duplicate Group IDs (GIDs) must not exist for multiple groups. (Manual)

Level: CAT II

The root role is required.
Work with each respective group owner to remediate this issue and ensure that the
group ownership of their files are set to an appropriate value.

## 1.168 SOL-11.1-070130 Reserved UIDs 0-99 must only be used by system accounts. (Manual)

Level: CAT II

The root role is required.
Correct or justify any items discovered in the Check step. Determine if there are any
accounts using these reserved UIDs, and work with their owners to determine the best
course of action in accordance with site policy. This may require deleting users or
changing UIDs for users.

## 1.169 SOL-11.1-070140 Duplicate user names must not exist. (Manual)

Level: CAT II

The root role is required.
Correct or justify any items discovered in the Check step. Determine if there are any
duplicate user names, and work with their respective owners to determine the best
course of action in accordance with site policy. Delete or change the user name of
duplicate users.

## 1.170 SOL-11.1-070150 Duplicate group names must not exist. (Manual)

Level: CAT II

The root role is required.
Correct or justify any items discovered in the Check step. Determine if there are any
duplicate group names, and work with their respective owners to determine the best
course of action in accordance with site policy. Delete or change the group name of
duplicate groups.

## 1.171 SOL-11.1-070160 User .netrc files must not exist. (Manual)

Level: CAT II

The root role is required.
Determine if any .netrc files exist, and work with the owners to determine the best
course of action in accordance with site policy.

## 1.172 SOL-11.1-070170 The system must not allow users to configure .forward files. (Manual)

Level: CAT II

The root role is required.
Remove any .forward files that are found.

```text
# pfexec rm [filename]
```

## 1.173 SOL-11.1-070180 World-writable files must not exist. (Manual)

Level: CAT II

The root role is required.
Change the permissions of the files identified in the check step to remove the world-
writable permission.

```text
# pfexec chmod o-w [filename]
```

## 1.174 SOL-11.1-070190 All valid SUID/SGID files must be documented. (Manual)

Level: CAT III

The root role is required.
Determine the existence of any set-UID programs that do not belong on the system, and
work with the owners (or system administrator) to determine the best course of action in
accordance with site policy.

## 1.175 SOL-11.1-070200 The operating system must have no unowned files. (Manual)

Level: CAT II

The root role is required.
Correct or justify any items discovered in the Check step. Determine the existence of
any files that are not attributed to current users or groups on the system, and determine
the best course of action in accordance with site policy. Remove the files and directories
or change their ownership.

## 1.176 SOL-11.1-070210 The operating system must have no files with extended attributes. (Manual)

Level: CAT III

The root role is required.
Correct or justify any items discovered in the Check step. Determine the existence of
any files having extended file attributes, and determine the best course of action in
accordance with site policy.
Remove the files or the extended attributes.

## 1.177 SOL-11.1-070220 The root account must be the only account with GID of 0. (Manual)

Level: CAT II

The root role is required.
Change the default GID of non-root accounts to a valid GID other than 0.

## 1.178 SOL-11.1-070240 The operating system must reveal error messages only to authorized personnel. (Manual)

Level: CAT III

The root role is required.
Change the permissions and owner on the /var/adm/messages file:

```text
# chmod 640 /var/adm/messages
# chown root /var/adm/messages
# chgrp root /var/adm/messages
```

Change the permissions and owner on the /var/adm directory:

```text
# chmod 750 /var/adm
# chown root /var/adm
# chgrp sys /var/adm
```

## 1.179 SOL-11.1-070250 The operating system must protect the audit records resulting from non-local accesses to privileged accounts and the execution of privileged functions. (Manual)

Level: CAT II

The root role is required.
Determine the location of the local audit trail files.

```text
# pfexec auditconfig -getplugin audit_binfile
Plugin: audit_binfile (active)
Attributes: p_dir=/var/audit;p_fsize=4M;p_minfree=1
```

In this example, the audit files can be found in /var/audit.
Change the permissions on the audit trail files and the audit directory.

```text
# chmod 640 /var/share/audit/*
# chmod 750 /var/share/audit
```

Note: The default Solaris 11 location for /var/audit is a link to /var/share/audit.

## 1.180 SOL-11.1-070260 The operator must document all file system objects that have non-standard access control list settings. (Manual)

Level: CAT II

The root role is required.
Remove ACLs that are not approved in the security policy.
For ZFS file systems, remove all extended ACLs with the following command:

```text
# chmod A- [filename]
```

For UFS file systems
Determine the ACLs that are set on a file:

```text
# getfacl [filename]
```

Remove any ACL configurations that are set:

```text
# setfacl -d [ACL] [filename]
```

## 1.181 SOL-11.1-080010 The operating system must be a supported release. (Manual)

Level: CAT I

Upgrade to a supported version of the operating system.

## 1.182 SOL-11.1-080020 The system must implement non-executable program stacks. (Manual)

Level: CAT II

The root role is required.
Determine the OS version you are currently securing.

```text
# uname –v
```

If the OS version is 11.3 or newer, enable non-executable program stacks using the
"sxadm" command.

```text
# pfexec sxadm enable nxstack
```

For Solaris 11, 11.1, and 11.2, this action applies to the global zone only and the
"/etc/system" file is updated. Determine the zone that you are currently securing.

```text
# zonename
```

If the command output is "global", modify the "/etc/system" file.

```text
# pfedit /etc/system
```

add the line:

```text
set noexec_user_stack=1
```

Solaris 11, 11.1, and 11.2 systems will need to be restarted for the setting to take effect.

## 1.183 SOL-11.1-080030 Address Space Layout Randomization (ASLR) must be enabled. (Manual)

Level: CAT III

The root role is required.
This action applies to the global zone only. Determine the zone that you are currently
securing.

```text
# zonename
```

If the command output is "global", this action applies.
Enable address space layout randomization.

```text
# sxadm delcust aslr
```

Enabling ASLR may affect the function or stability of some applications, including those
that use Solaris Intimate Shared Memory features.

## 1.184 SOL-11.1-080040 Process core dumps must be disabled unless needed. (Manual)

Level: CAT II

The Maintenance and Repair profile is required.
Change the process core dump configuration to disable core dumps globally and on a
per process basis.

```text
# coreadm -d global
# coreadm -d process
# coreadm -d global-setid
# coreadm -d proc-setid
# coreadm -e log
```

## 1.185 SOL-11.1-080045 The system must be configured to store any process core dumps in a specific, centralized directory. (Manual)

Level: CAT II

The root role is required.
Set the core file directory and file pattern.

```text
# coreadm -g /var/share/cores/core.%f.%p
```

## 1.186 SOL-11.1-080050 The centralized process core dump data directory must be owned by root. (Manual)

Level: CAT II

The root role is required.
Change the owner of the core file directory.

```text
# chown root [core file directory]
```

## 1.187 SOL-11.1-080060 The centralized process core dump data directory must be group-owned by root, bin, or sys. (Manual)

Level: CAT II

The root role is required.
Change the group-owner of the core file directory to root, bin, or sys.
Example: # chgrp root [core file directory]

## 1.188 SOL-11.1-080070 The centralized process core dump data directory must have mode 0700 or less permissive. (Manual)

Level: CAT II

The root role is required.
Change the mode of the core file directory.

```text
# chmod 0700 [core file directory]
```

## 1.189 SOL-11.1-080080 Kernel core dumps must be disabled unless needed. (Manual)

Level: CAT II

The root role is required.
This action applies to the global zone only. Determine the zone that you are currently
securing.

```text
# zonename
```

If the command output is "global", this action applies.
Disable savecore.

```text
# dumpadm -n
```

## 1.190 SOL-11.1-080090 The kernel core dump data directory must be owned by root. (Manual)

Level: CAT II

The root role is required.
This action applies to the global zone only. Determine the zone that you are currently
securing.

```text
# zonename
```

If the command output is "global", this action applies.
Determine the location of the system dump directory.

```text
# dumpadm | grep directory
```

Change the owner of the kernel core dump data directory to root.

```text
# chown root [savecore directory]
```

In Solaris 11, /var/crash is linked to /var/share/crash.

## 1.191 SOL-11.1-080100 The kernel core dump data directory must be group-owned by root. (Manual)

Level: CAT II

The root role is required.
This action applies to the global zone only. Determine the zone that you are currently
securing.

```text
# zonename
```

If the command output is "global", this action applies.
Determine the location of the system dump directory.

```text
# dumpadm | grep directory
```

Change the group-owner of the kernel core dump data directory.

```text
# chgrp root [kernel core dump data directory]
```

In Solaris 11, /var/crash is linked to /var/share/crash.

## 1.192 SOL-11.1-080110 The kernel core dump data directory must have mode 0700 or less permissive. (Manual)

Level: CAT II

The root role is required.
This action applies to the global zone only. Determine the zone that you are currently
securing.

```text
# zonename
```

If the command output is "global", this action applies.
Determine the location of the system dump directory.

```text
# dumpadm | grep directory
```

Change the group-owner of the kernel core dump data directory.

```text
# chmod 0700 [savecore directory]
```

## 1.193 SOL-11.1-080130 The system must require passwords to change the boot device settings. (SPARC) (Manual)

Level: CAT III

The root role is required.
This action applies to the global zone only. Determine the zone that you are currently
securing.

```text
# zonename
```

If the command output is "global", this action applies.

```text
# eeprom security-mode=command
```

After entering the command above, the administrator will be prompted for a password.
This password will be required to authorize any future command issued at boot-level on
the system (the ok or \> prompt) except for the normal multi-user boot command (i.e.,
the system will be able to reboot unattended).
Write down the password and store it in a secure location.

## 1.194 SOL-11.1-080150 The operating system must implement transaction recovery for transaction-based systems. (Manual)

Level: CAT II

The root role is required.
Solaris 11 ZFS copy-on-write model allows filesystem accesses to work according to a
transactional model, such that on-disk content is always consistent and cannot be
configured to be out of compliance.
If any UFS file systems are mounted with the "nologging" options, remove that option
from the /etc/vfstab file.

```text
# pfedit /etc/vfstab
```

Locate any file systems listed with the "nologging" option and delete the keyword
"nologging".

## 1.195 SOL-11.1-080160 SNMP communities, users, and passphrases must be changed from the default. (Manual)

Level: CAT I

The root role is required.
Change the default snmpd.conf community passwords. To change them, locate the
snmpd.conf file and edit it.

```text
# pfedit [filename]
```

Locate the line system-group-read-community which has a default password of public
and make the password something more random (less guessable). Make the same
changes for the lines that read system- group-write-community, read-community, write-
community, trap, and trap-community. Read the information in the file carefully. The trap
is defining who to send traps to, for instance, by default. It is not a password, but the
name of a host.

## 1.196 SOL-11.1-090010 A file integrity baseline must be created, maintained, and reviewed at least weekly to determine if unauthorized changes have been made to important system files located in the root file system. (Manual)

Level: CAT II

The root role is required.
Solaris 11 includes the Basic Account and Reporting Tool (BART) which uses
cryptographic-strength checksums and file system metadata to determine changes. By
default, the manifest generator catalogs all attributes of all files in the root (/) file system.
File systems mounted on the root file system are cataloged only if they are of the same
type as the root file system.
Create a protected area to store BART manifests.

```text
# mkdir /var/adm/log/bartlogs
# chmod 700 /var/adm/log/bartlogs
```

After initial installation and configuration of the system, create a manifest report of the
current baseline.

```text
# bart create > /var/adm/log/bartlogs/[baseline manifest filename]
```

## 1.197 SOL-11.1-090020 The operating system must synchronize internal information system clocks with a server that is synchronized to one of the redundant United States Naval Observatory (USNO) time servers or a time server designated for the appropriate DOD network (NIPRNet/SIPRNet), and/or the Global Positioning System (GPS). (Manual)

Level: CAT II

The root role is required.
Determine the zone to be secured.

```text
# zonename
```

If the command output is not "global", then NTP must be disabled.

```text
# svcadm disable ntp
```

If the output from "zonename" is "global", then NTP must be enabled.
To activate the ntpd daemon, the ntp.conf file must first be created.

```text
# cp /etc/inet/ntp.client /etc/inet/ntp.conf
# pfedit /etc/inet/ntp.conf
```

Make site-specific changes to this file as needed in the form.
server [ntpserver]
Locate the line containing maxpoll (if it exists).
Delete the line.
Start the ntpd daemon.

```text
# svcadm enable ntp
```

Use a local authoritative time server synchronizing to an authorized DOD time source, a
USNO-based time server, or a GPS. Ensure all systems in the facility feed from one or
more local time servers that feed from the authoritative time server.
Edit the NTP configuration files and make the necessary changes to add the approved
time servers per Solaris documentation.

## 1.198 SOL-11.1-090030 Direct logins must not be permitted to shared, default, application, or utility accounts. (Manual)

Level: CAT II

The root role is required.
This action applies to the global zone only. Determine the zone that you are currently
securing.

```text
# zonename
```

If the command output is "global", this action applies.
Use the switch user ("su") command from a named account login to access shared
accounts. Maintain audit trails that identify the actual user of the account name.
Document requirements and procedures for users/administrators to log into their own
accounts first and then switch user ("su") to the shared account.

## 1.199 SOL-11.1-090040 The system must not have any unnecessary accounts. (Manual)

Level: CAT III

The root role is required.
Remove all unnecessary accounts, such as games, from the /etc/passwd file before
connecting a system to the network. Other accounts, such as news and gopher,
associated with a service not in use should also be removed.
Identify unnecessary accounts.

```text
# getent passwd
```

Remove unnecessary accounts.

```text
# userdel [username]
```

## 1.200 SOL-11.1-090050 The operating system must conduct backups of user-level information contained in the operating system per organization-defined frequency to conduct backups consistent with recovery time and recovery point objectives. (Manual)

Level: CAT II

The operations staff shall install, configure, test, and verify operating system backup
software.
Additionally, all backup procedures must be documented.

## 1.201 SOL-11.1-090060 The operating system must conduct backups of system-level information contained in the information system per organization-defined frequency to conduct backups that are consistent with recovery time and recovery point objectives. (Manual)

Level: CAT II

The operations staff shall install, configure, test, and verify operating system backup
software.
Additionally, all backup procedures must be documented.

## 1.202 SOL-11.1-090070 The operating system must conduct backups of operating system documentation including security-related documentation per organization-defined frequency to conduct backups that is consistent with recovery time and recovery point objectives. (Manual)

Level: CAT II

The operations staff shall install, configure, test, and verify operating system backup
software.
Additionally, all backup procedures must be documented.

## 1.203 SOL-11.1-090100 The operating system must prevent the execution of prohibited mobile code. (Manual)

Level: CAT II

In the address bar type: about:config
Click on "I accept the risk" button.
In search bar type: javascript.enabled
Double click on the javascript.enabled and Value true will change to false.
In the address bar type: about:addons
Click on "Plugins".
If Java is displayed, disable Java by clicking on the
Never Activate selection

## 1.204 SOL-11.1-090115 The operating system must employ PKI solutions at workstations, servers, or mobile computing devices on the network to create, manage, distribute, use, store, and revoke digital certificates. (Manual)

Level: CAT II

The operator will ensure that a DoD approved PKI software is installed and operating
continuously.

## 1.205 SOL-11.1-090120 The operating system must prevent non-privileged users from circumventing malicious code protection capabilities. (Manual)

Level: CAT II

The operator will ensure that anti-virus software is installed and operating.

## 1.206 SOL-11.1-090130 The operating system must employ malicious code protection mechanisms at workstations, servers, or mobile computing devices on the network to detect and eradicate malicious code transported by electronic mail, electronic mail attachments, web accesses, removable media, or other common means. (Manual)

Level: CAT II

The operator will ensure that anti-virus software is installed and operating.

## 1.207 SOL-11.1-090220 The operating system must back up audit records at least every seven days onto a different system or system component than the system or component being audited. (Manual)

Level: CAT II

This fix applies to the global zone only. Determine the zone that you are currently
securing.

```text
# zonename
```

If the command output is "global", this check applies.
The operator shall back up audit records at least every seven days.

## 1.208 SOL-11.1-090240 All manual editing of system-relevant files shall be done using the pfedit command, which logs changes made to the files. (Manual)

Level: CAT III

Advise the operators to use pfedit or other appropriate command line tools to make
system changes instead of vi, emacs, or gedit.
Oracle Solaris includes administrative configuration files which use pfedit, and the
solaris.admin.edit/path_to_file authorization is not recommended. Alternate commands
exist which are both domain-specific and safer. For example, for the /etc/passwd,
/etc/shadow, or /etc/user_attr files, use instead passwd, useradd, userdel, or usermod.
For the /etc/group file, use instead groupadd, groupdel, or groupmod. For updating
/etc/security/auth_attr, /etc/security/exec_attr, or /etc/security/prof_attr, the preferred
command is profiles.

## 1.209 SOL-11.1-090250 The operating system must verify the correct operation of security functions in accordance with organization-defined conditions and in accordance with organization-defined frequency (if periodic verification). (Manual)

Level: CAT II

Install, configure, and run DoD-approved SCAP compliance checking software on a
periodic basis. Review the output of the software and document any out-of-compliance
issues.

## 1.210 SOL-11.1-090270 The operating system must identify potentially security-relevant error conditions. (Manual)

Level: CAT II

Install, configure, and run DoD-approved SCAP compliance checking software on a
periodic basis. Review the output of the software and document any out-of-compliance
issues.

## 1.211 SOL-11.1-090280 The operating system must manage excess capacity, bandwidth, or other redundancy to limit the effects of information flooding types of denial of service attacks. (Manual)

Level: CAT II

The Network Management profile is required.
Set each link's speed-duplex protection to an appropriate value based on each
configured network interface's POSSIBLE settings.
Determine the OS version that is being secured:

```text
# uname -a
```

For Solaris 11, 11.1, 11.2, and 11.3:

```text
# pfexec dladm set-linkprop -p en_1000fdx_cap=1 net0
```

Verify EFFECTIVE column

```text
# dladm show-linkprop net0 | egrep "LINK|en_" | sort|uniq
LINK     PROPERTY        PERM VALUE        EFFECTIVE    DEFAULT   POSSIBLE net0     en_1000fdx_cap  rw   1            1            1         1,0
net0     en_1000hdx_cap  r-   0            0            0         1,0
net0     en_100fdx_cap   rw   1            1            1         1,0
net0     en_100hdx_cap   rw   1            1            1         1,0
net0     en_10fdx_cap    rw   1            1            1         1,0
net0     en_10gfdx_cap   --   --           --           0         1,0
net0     en_10hdx_cap    rw   1            1            1         1,0
```

Do the above for all available/connected network adapters.
For Solaris 11.4.x or newer:

```text
# pfexec dladm set-linkprop -p speed-duplex=1g-f,100m-f net0
```

Verify EFFECTIVE column

```text
# dladm show-linkprop -p speed-duplex net0
LINK     PROPERTY        PERM VALUE        EFFECTIVE    DEFAULT   POSSIBLE net0     speed-duplex    rw   1g-f,100m-f  1g-f,100m-f  1g-f,     1g-f,100m-f,
                                                        100m-f,   100m-h,10m-f,
                                                        100m-h,   10m-h
                                                        10m-f,
                                                        10m-h
```

Do the above for all available/connected network adapters.

## 1.212 SOL-11.1-100010 The /etc/zones directory, and its contents, must have the vendor default owner, group, and permissions. (Manual)

Level: CAT III

This check applies to the global zone only. Determine the zone that you are currently
securing.

```text
# zonename
```

If the command output is "global", this check applies.
The Software Installation profile is required.
Change the ownership and permissions of the files and directories to the factory default.

```text
# pkg fix system/zones
```

## 1.213 SOL-11.1-100020 The limitpriv zone option must be set to the vendor default or less permissive. (Manual)

Level: CAT III

This check applies to the global zone only. Determine the zone that you are currently
securing.

```text
# zonename
```

If the command output is "global", this check applies.
The Zone Security profile is required:
Change the "limitpriv" setting to default.

```text
# pfexec zonecfg -z [zone] set limitpriv=default
```

## 1.214 SOL-11.1-100030 The systems physical devices must not be assigned to non-global zones. (Manual)

Level: CAT II

This check applies to the global zone only. Determine the zone that you are currently
securing.

```text
# zonename
```

If the command output is "global", this check applies.
The Zone Security profile is required:
Remove all device assignments from the non-global zone.

```text
# pfexec zonecfg -z [zone] delete device [device]
```

## 1.215 SOL-11.1-100040 The audit system must identify in which zone an event occurred. (Manual)

Level: CAT III

This check applies to the global zone only. Determine the zone that you are currently
securing.

```text
# zonename
```

If the command output is "global", this check applies.
List the non-global zones on the system.

```text
# zoneadm list -vi | grep -v global
```

The Audit Configuration profile is required.
Enable the "zonename" auditing policy.

```text
# pfexec auditconfig -setpolicy +zonename
```

## 1.216 SOL-11.1-100050 The audit system must maintain a central audit trail for all zones. (Manual)

Level: CAT III

This check applies to the global zone only. Determine the zone that you are currently
securing.

```text
# zonename
```

If the command output is "global", this check applies.
List the non-global zones on the system.

```text
# zoneadm list -vi | grep -v global
```

The Audit Configuration profile is required.
Disable the "perzone" auditing policy.

```text
# pfexec auditconfig -setpolicy -perzone
```

## 1.217 SOL-11.1-120410 The operating system must monitor for unauthorized connections of mobile devices to organizational information systems. (Manual)

Level: CAT II

The root role is required.
This check applies to the global zone only. Determine the zone that you are currently
securing.

```text
# zonename
```

If the command output is "global" this check applies.
Modify the /etc/system file.
Determine the OS version you are currently securing.

```text
# uname –v
```

For Solaris 11GA and 11.1

```text
# pfedit /etc/system
```

Add a line containing:

```text
exclude: scsa2usb
```

Note that the global zone will need to be rebooted for this change to take effect.
For Solaris 11.2 or newer
Modify an /etc/system.d file.

```text
# pfedit /etc/system.d/USB:MassStorage
```

Add a line containing:

```text
exclude: scsa2usb
```

Note that the global zone will need to be rebooted for this change to take effect.
