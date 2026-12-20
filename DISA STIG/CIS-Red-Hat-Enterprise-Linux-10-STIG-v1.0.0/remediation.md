# Remediation steps - CIS Red Hat Enterprise Linux 10 STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 RHEL-10-000500 RHEL 10 must enable FIPS mode.

Level: CAT I

Configure RHEL 10 to implement FIPS mode.
If this check fails on an installed system, it is a permanent finding until the system is
reinstalled with "fips=1" during installation.
Red Hat 10 does not support switching to strict FIPS mode after installation.

## 1.2 RHEL-10-000510 RHEL 10 must implement cryptographic mechanisms to prevent unauthorized disclosure or modification of all information on local disk partitions that requires at-rest protection.

Level: CAT I

Configure RHEL 10 to prevent unauthorized modification of all information at rest by
using disk encryption.
Encrypting a partition in an already installed system is more difficult, because existing
partitions will have to be resized and changed.
To encrypt an entire partition, dedicate a partition for encryption in the partition layout.

## 1.3 RHEL-10-000520 RHEL 10 must use a separate file system for the system audit data path.

Level: CAT III

Configure RHEL 10 to use a separate file system for the system audit data path by
migrating "/var/log/audit" onto a separate file system.

## 1.4 RHEL-10-000530 RHEL 10 must use a separate file system for user home directories (such as "/home" or an equivalent).

Level: CAT II

Configure RHEL 10 to use a separate file system for user home directories by migrating
the "/home" directory onto a separate file system/partition.

## 1.5 RHEL-10-000540 RHEL 10 must use a separate file system for "/tmp".

Level: CAT II

Configure RHEL 10 to use a separate file system for temporary storage directories by
migrating the "/tmp" path onto a separate file system.

## 1.6 RHEL-10-000550 RHEL 10 must use a separate file system for "/var".

Level: CAT II

Configure RHEL 10 to use a separate file system for the "/var" directory by migrating the
"/var" path onto a separate file system.

## 1.7 RHEL-10-000560 RHEL 10 must use a separate file system for "/var/log".

Level: CAT II

Configure RHEL 10 to use a separate file system for log file directories by migrating the
"/var/log" path onto a separate file system.

## 1.8 RHEL-10-000570 RHEL 10 must use a separate file system for "/var/tmp".

Level: CAT II

Configure RHEL 10 to use a separate file system for the "/var/tmp" path by migrating
"/var/tmp" onto a separate file system.

## 1.9 RHEL-10-001000 RHEL 10 must be a vendor-supported release.

Level: CAT I

Upgrade to a supported version of RHEL 10.

## 1.10 RHEL-10-001020 RHEL 10 must ensure cryptographic verification of vendor software packages.

Level: CAT II

Configure RHEL 10 to ensure cryptographic verification of vendor software packages.
Install Red Hat package-signing keys on the system and verify their fingerprints match
vendor values.
Insert the RHEL 10 installation disc or attach the RHEL 10 installation image to the
system. Mount the disc or image to make the contents accessible inside the system.
Assuming the mounted location is "/media/cdrom", use the following command to copy
the Red Hat GPG key file onto the system:

```text
$ sudo cp /media/cdrom/RPM-GPG-KEY-redhat-release /etc/pki/rpm-gpg/
```

Import Red Hat GPG keys from the key file into the system keyring:

```text
$ sudo rpm --import /etc/pki/rpm-gpg/RPM-GPG-KEY-redhat-release
```

Using the steps listed in the Check Text, confirm the newly imported keys show as
installed on the system and verify their fingerprints match vendor values.

## 1.11 RHEL-10-001030 RHEL 10 must check the GNU Privacy Guard (GPG) signature of software packages originating from external software repositories before installation.

Level: CAT I

Configure RHEL 10 dnf to always check the GPG signature of software packages
originating from external software repositories before installation.
Add or update the following line in the [main] section of the "/etc/dnf/dnf.conf" file:
gpgcheck=1

## 1.12 RHEL-10-001040 RHEL 10 must check the GNU Privacy Guard (GPG) signature of locally installed software packages before installation.

Level: CAT I

Configure RHEL 10 dnf to always check the GPG signature of local software packages
before installation.
Add or update the following line in the [main] section of the "/etc/dnf/dnf.conf" file:
localpkg_gpgcheck=1

## 1.13 RHEL-10-001050 RHEL 10 must have GNU Privacy Guard (GPG) signature verification enabled for all software repositories.

Level: CAT I

Configure RHEL 10 software repositories defined in "/etc/yum.repos.d/" to have
"gpgcheck" enabled with the following command:

```text
$ sudo sed -i 's/gpgcheck\s*=.*/gpgcheck=1/g' /etc/yum.repos.d/*
```

## 1.14 RHEL-10-200000 RHEL 10 must remove all software components after updated versions have been installed.

Level: CAT II

Configure RHEL 10 to remove all software components after updated versions have
been installed.
Edit the file "/etc/dnf/dnf.conf" by adding or editing the following line:
clean_requirements_on_remove=True

## 1.15 RHEL-10-200010 RHEL 10 must not have the "nfs-utils" package installed.

Level: CAT II

Configure RHEL 10 to not have the "nfs-utils" package installed with the following
command:

```text
$ sudo dnf -y remove nfs-utils
```

## 1.16 RHEL-10-200020 RHEL 10 must not have the "telnet-server" package installed.

Level: CAT I

Configure RHEL 10 to not have the "telnet-server" package installed with the following
command:

```text
$ sudo dnf -y remove telnet-server
```

## 1.17 RHEL-10-200030 RHEL 10 must not have the "gssproxy" package installed.

Level: CAT II

Configure RHEL 10 to not have the "gssproxy" package installed with the following
command:

```text
$ sudo dnf -y remove gssproxy
```

## 1.18 RHEL-10-200040 RHEL 10 must not have the tuned package installed.

Level: CAT II

Configure RHEL 10 to not have the tuned package installed with the following
command:

```text
$ sudo dnf -y remove tuned
```

## 1.19 RHEL-10-200050 RHEL 10 must not have a Trivial File Transfer Protocol (TFTP) server package installed unless it is required by the mission, and if required, the TFTP daemon must be configured to operate in secure mode.

Level: CAT II

Configure RHEL 10 so that TFTP operates in secure mode if installed.
If TFTP server is not required, remove it with the following command:

```text
$ sudo dnf -y remove tftp-server
```

Configure the TFTP daemon to operate in secure mode with the following command:

```text
$ sudo systemctl edit tftp.service
```

In the editor, enter:
[Service] ExecStart=/usr/sbin/in.tftpd -s /var/lib/tftpboot
After making changes, reload the systemd daemon and restart the TFTP service as
follows:

```text
$ sudo systemctl daemon-reload
$ sudo systemctl restart tftp.service
```

## 1.20 RHEL-10-200060 RHEL 10 must not have the unbound package installed.

Level: CAT II

Configure RHEL 10 to not have the unbound package installed with the following
command:

```text
$ sudo dnf -y remove unbound
```

## 1.21 RHEL-10-200070 RHEL 10 must not have the "tftp" package installed.

Level: CAT I

Configure RHEL 10 to not have the "tftp" package installed with the following command:

```text
$ sudo dnf -y remove tftp
```

## 1.22 RHEL-10-200080 RHEL 10 must not have the "gdm" package installed.

Level: CAT II

Configure RHEL 10 to not have the "gdm" package installed with the following
command:

```text
$ sudo dnf -y remove gdm
```

## 1.23 RHEL-10-200090 RHEL 10 must not have a File Transfer Protocol (FTP) server package installed.

Level: CAT I

Configure RHEL 10 to not have the FTP package installed with the following command
(using "vsftpd" as an example):

```text
$ sudo dnf -y remove vsftpd
```

## 1.24 RHEL-10-200500 RHEL 10 must have the "subscription-manager" package installed.

Level: CAT II

Configure RHEL 10 to have the "subscription-manager" package installed with the
following command:

```text
$ sudo dnf -y install subscription-manager
```

## 1.25 RHEL-10-200510 RHEL 10 must have the "nss-tools" package installed.

Level: CAT II

Configure RHEL 10 to have the "nss-tools" package installed with the following
command:

```text
$ sudo dnf -y install nss-tools
```

## 1.26 RHEL-10-200520 RHEL 10 must have the "s-nail" package installed.

Level: CAT II

Configure RHEL 10 to have the "s-nail" package installed with the following command:

```text
$ sudo dnf -y install s-nail
```

## 1.27 RHEL-10-200530 RHEL 10 must have the "firewalld" package installed.

Level: CAT II

Configure RHEL 10 to have the "firewalld" package installed with the following
command:

```text
$ sudo dnf -y install firewalld
```

## 1.28 RHEL-10-200531 RHEL 10 must have the "firewalld" service set to active.

Level: CAT II

Configure RHEL 10 to have the "firewalld" service set to active.
To enable the "firewalld" service, run the following command:

```text
$ sudo systemctl enable --now firewalld
```

## 1.29 RHEL-10-200532 RHEL 10 must employ a deny-all, allow-by-exception policy for allowing connections to other systems.

Level: CAT II

Configure RHEL 10 so that the "firewalld" daemon employs a deny-all, allow-by-
exception policy with the following commands (using ens133 as an example interface):
Start by adding the exceptions that are required for mission functionality to the "drop"
zone. If SSH access on port 22 is needed, for example, run the following:

```text
$ sudo firewall-cmd --permanent --add-service=ssh --zone=drop
```

Reload the firewall rules to update the runtime configuration from the "--permanent"
changes made above:

```text
$ sudo firewall-cmd --reload
```

Set the default zone to the drop zone:

```text
$ sudo firewall-cmd --set-default-zone=drop
```

Note: This is a runtime and permanent change.
Add any interfaces to the newly modified "drop" zone:

```text
$ sudo firewall-cmd --permanent --zone=drop --change-interface=ens33
```

Reload the firewall rules for changes to take effect:

```text
$ sudo firewall-cmd --reload
```

## 1.30 RHEL-10-200540 RHEL 10 must have the "chrony" package installed.

Level: CAT II

Configure RHEL 10 to have the "chrony" package installed with the following command:

```text
$ sudo dnf -y install chrony
```

## 1.31 RHEL-10-200541 RHEL 10 must enable the chronyd service.

Level: CAT II

Configure RHEL 10 to enable the chronyd service with the following command:

```text
$ sudo systemctl enable --now chronyd
```

## 1.32 RHEL-10-200542 RHEL 10 must disable the chrony daemon from acting as a server.

Level: CAT II

Configure RHEL 10 to disable the chrony daemon from acting as a server by
adding/modifying the following line in the "/etc/chrony.conf" file:
port 0
Restart the chronyd service with the following command for the changes to take effect:

```text
$ sudo systemctl restart chronyd
```

## 1.33 RHEL-10-200543 RHEL 10 must disable network management of the chrony daemon.

Level: CAT II

Configure RHEL 10 to disable network management of the chrony daemon by
adding/modifying the following line in the "/etc/chrony.conf" file:
cmdport 0
Restart the chronyd service with the following command for the changes to take effect:

```text
$ sudo systemctl restart chronyd
```

## 1.34 RHEL-10-200560 RHEL 10 must have the USBGuard package installed.

Level: CAT II

Configure RHEL 10 to have the USBGuard package installed with the following
command:

```text
$ sudo dnf -y install usbguard
```

Enable the service to start on boot and then start it with the following commands:

```text
$ sudo systemctl enable usbguard
$ sudo systemctl start usbguard
```

Verify the status of the service with the following command:

```text
$ sudo systemctl status usbguard
```

Note: USBGuard must be configured to allow authorized devices once it is enabled on
RHEL 10.

## 1.35 RHEL-10-200561 RHEL 10 must have the USBGuard package enabled.

Level: CAT II

Configure RHEL 10 to have the USBGuard service enabled by running the following
command:

```text
$ sudo systemctl enable --now usbguard
```

## 1.36 RHEL-10-200563 RHEL 10 must enable audit logging for the USBGuard daemon.

Level: CAT II

Configure RHEL 10 USBGuard AuditBackend to use the audit system.
Add or edit the following line in "/etc/usbguard/usbguard-daemon.conf":
AuditBackend=LinuxAudit

## 1.37 RHEL-10-200562 RHEL 10 must block unauthorized peripherals before establishing a connection.

Level: CAT II

Configure RHEL 10 to enable the blocking of unauthorized peripherals with the following
command:
Note: This command must be run from a root shell and will create an allowlist for any
USB devices currently connected to the system.
usbguard generate-policy --no-hash \> /etc/usbguard/rules.conf
Note: Enabling and starting usbguard without properly configuring it for an individual
system will immediately prevent any access over a USB device such as a keyboard or
mouse.

## 1.38 RHEL-10-200570 RHEL 10 must have the "policycoreutils" package installed.

Level: CAT II

Configure RHEL 10 to have the "policycoreutils" package installed with the following
command:

```text
$ sudo dnf -y install policycoreutils
```

## 1.39 RHEL-10-200580 RHEL 10 must have the "policycoreutils-python-utils" package installed.

Level: CAT II

Configure RHEL 10 to have the "policycoreutils-python-utils" service package installed
with the following command:

```text
$ sudo dnf -y install policycoreutils-python-utils
```

## 1.40 RHEL-10-200590 RHEL 10 must have the "sudo" package installed.

Level: CAT II

Configure RHEL 10 to have the "sudo" package installed with the following command:

```text
$ sudo dnf -y install sudo
```

## 1.41 RHEL-10-200600 RHEL 10 must have the "fapolicy" module installed.

Level: CAT II

Configure RHEL 10 to have the "fapolicyd" package installed with the following
command:

```text
$ sudo dnf -y install fapolicyd
```

## 1.42 RHEL-10-200601 RHEL 10 must enable the "fapolicy" module.

Level: CAT II

Configure RHEL 10 to enable "fapolicyd" with the following command:

```text
$ systemctl enable --now fapolicyd
```

## 1.43 RHEL-10-200610 RHEL 10 must have the "pcsc-lite" package installed.

Level: CAT II

Configure RHEL 10 to have the "pcsc-lite" package installed with the following
command:

```text
$ sudo dnf -y install pcsc-lite
```

## 1.44 RHEL-10-200602 RHEL 10 must be configured to employ a deny-all, permit-by-exception policy to allow the execution of authorized software programs.

Level: CAT II

Configure RHEL 10 to employ a deny-all, permit-by-exception application allow listing
policy with "fapolicyd".
With the "fapolicyd" installed and enabled, configure the daemon to function in
permissive mode until the allow list is built correctly to avoid system lockout. Do this by
editing the "/etc/fapolicyd/fapolicyd.conf" file with the following line:
permissive = 1
Build the allow list in a file within the "/etc/fapolicyd/rules.d" directory, ensuring the last
rule implements a deny-all policy, such as "deny perm=any all : all".
Once it is determined the allow list is built correctly, set the "fapolicyd" to enforcing
mode by editing the "permissive" line in the /etc/fapolicyd/fapolicyd.conf file.
permissive = 0

## 1.45 RHEL-10-200611 RHEL 10 must have the "pcscd" service set to active.

Level: CAT II

Configure RHEL 10 to have the "pcscd" socket set to active with the following
command:

```text
$ sudo systemctl enable --now pcscd.socket
```

## 1.46 RHEL-10-200612 RHEL 10 must have the "pcsc-lite-ccid" package installed.

Level: CAT II

Configure RHEL 10 to have the "pcsc-lite-ccid" package installed with the following
command:

```text
$ sudo dnf -y install pcsc-lite-ccid
```

## 1.47 RHEL-10-200620 RHEL 10 must have the "opensc" package installed.

Level: CAT II

Configure RHEL 10 to have the "opensc" package installed with the following command:

```text
$ sudo dnf -y install opensc
```

## 1.48 RHEL-10-200621 RHEL 10 must use the common access card (CAC) smart card driver.

Level: CAT II

Configure RHEL 10 to load the CAC driver:

```text
$ sudo opensc-tool --set-conf-entry app:default:card_drivers:cac
```

Restart the pcscd service with the following command for the changes to take effect:

```text
$ sudo systemctl restart pcscd
```

## 1.49 RHEL-10-200630 RHEL 10 must have the Advanced Intrusion Detection Environment (AIDE) package installed.

Level: CAT II

Configure RHEL 10 so that "AIDE" is installed and initialized, and then perform a
manual check.
Install AIDE:

```text
$ sudo dnf -y install aide
```

Initialize AIDE:

```text
$ sudo /usr/sbin/aide --init
```

Example output:
Start timestamp: 2025-04-03 10:09:04 -0600 (AIDE 0.16) AIDE initialized database at
/var/lib/aide/aide.db.new.gz
Number of entries: 86833
The attributes of the (uncompressed) database(s):
/var/lib/aide/aide.db.new.gz MD5 : coZUtPHhoFoeD7+k54fUvQ== SHA1 :
DVpOEMWJwo0uPgrKZAygIUgSxeM= SHA256 :
EQiZH0XNEk001tcDmJa+5STFEjDb4MPE TGdBJ/uvZKc= SHA512 :
86KUqw++PZhoPK0SZvT3zuFq9yu9nnPP toei0nENVELJ1LPurjoMlRig6q69VR8l
+44EwO9eYyy9nnbzQsfG1g==
End timestamp: 2025-04-03 10:09:57 -0600 (run time: 0m 53s)
The new database must be renamed to be read by AIDE:

```text
$ sudo mv /var/lib/aide/aide.db.new.gz /var/lib/aide/aide.db.gz
```

Perform a manual check:

```text
$ sudo /usr/sbin/aide --check
```

Example output:
2025-04-03 10:16:08 -0600 (AIDE 0.16) AIDE found NO differences between database
and filesystem. Looks okay!!
...

## 1.50 RHEL-10-200631 RHEL 10 must use cryptographic mechanisms to protect the integrity of audit tools.

Level: CAT I

Configure RHEL 10 to use cryptographic mechanisms to protect the integrity of audit
tools.
Add or update the following lines to "/etc/aide.conf" to protect the integrity of the audit
tools.
/usr/sbin/auditctl p+i+n+u+g+s+b+acl+xattrs+sha512 /usr/sbin/auditd
p+i+n+u+g+s+b+acl+xattrs+sha512 /usr/sbin/ausearch
p+i+n+u+g+s+b+acl+xattrs+sha512 /usr/sbin/aureport
p+i+n+u+g+s+b+acl+xattrs+sha512 /usr/sbin/augenrules
p+i+n+u+g+s+b+acl+xattrs+sha512

## 1.51 RHEL-10-200632 RHEL 10 must use a file integrity tool that is configured to use FIPS 140-3-approved cryptographic hashes for validating file contents and directories.

Level: CAT II

Configure RHEL 10 so that the file integrity tool uses FIPS 140-3 cryptographic hashes
for validating file and directory contents.
If AIDE is installed, ensure the "sha512" rule is present on all uncommented file and
directory selection lists, and that no legacy hashes exist.
By default, AIDE excludes log files such as "/var/log" and other volatile files to reduce
unnecessary notifications.

## 1.52 RHEL-10-200633 RHEL 10 must routinely check the baseline configuration for unauthorized changes and notify the system administrator when anomalies in the operation of any security functions are discovered.

Level: CAT II

Configure RHEL 10 to automatically run the file integrity tool on the system at least
weekly and notify designated personnel if baseline configurations are changed in an
unauthorized manner.
The AIDE tool can be configured to email designated personnel with the use of the cron
system.
The following example output is generic. It will set cron to run AIDE daily and to send
email at the completion of the analysis:

```text
$ sudo more /etc/cron.daily/aide
```

#!/bin/bash /usr/sbin/aide --check | /bin/mail -s "$HOSTNAME - Daily aide integrity
check run" root@sysname.mil

## 1.53 RHEL-10-200634 RHEL 10 must be configured so that the file integrity tool verifies Access Control Lists (ACLs).

Level: CAT II

Configure RHEL 10 so that the file integrity tool checks file and directory ACLs.
If AIDE is installed, ensure the "acl" rule is present on all uncommented file and
directory selection lists.

## 1.54 RHEL-10-200635 RHEL 10 must be configured so that the file integrity tool verifies extended attributes.

Level: CAT II

Configure RHEL 10 so that the file integrity tool checks file and directory extended
attributes.
If AIDE is installed, ensure the "xattrs" rule is present on all uncommented file and
directory selection lists.

## 1.55 RHEL-10-200640 RHEL 10 must have the "rsyslog" package installed.

Level: CAT II

Configure RHEL 10 to have the "rsyslogd" package installed with the following
command:

```text
$ sudo dnf -y install rsyslogd
```

## 1.56 RHEL-10-200641 RHEL 10 must have the rsyslog service set to active.

Level: CAT II

Configure RHEL 10 to enable the rsyslog service with the following command:

```text
$ sudo systemctl enable --now rsyslog
```

## 1.57 RHEL-10-200642 RHEL 10 must be configured to forward audit records via Transmission Control Protocol (TCP) to a different system or media from the system being audited via rsyslog.

Level: CAT II

Configure RHEL 10 to off-load audit records onto a different system or media from the
system being audited via TCP using rsyslog by specifying the remote logging server in
"/etc/rsyslog.conf" or "/etc/rsyslog.d/[customfile].conf" with the name or IP address of the
log aggregation server.
Using legacy "@host:port" syntax example: . @@[remoteloggingserver]:[port]
Using Rainer script example: action( type="omfwd" target="logserver.example.com"
port="514" protocol="tcp" action.resumeRetryCount="-1" queue.type="linkedList"
que.size="10000" )
Note: The Rainer script above does not contain the required encryption settings.

## 1.58 RHEL-10-200643 RHEL 10 must be configured so that the rsyslog daemon does not accept log messages from other servers unless the server is being used for log aggregation.

Level: CAT II

Configure RHEL 10 to not receive remote logs using rsyslog.
Remove the lines in "/etc/rsyslog.conf" and any files in the "/etc/rsyslog.d" directory that
match any of the following:
InputTCPServerRun UDPServerRun RELPServerRun module(load="imtcp")
module(load="imudp") module(load="imrelp") input(type="imudp" port="514")
input(type="imtcp" port="514") input(type="imrelp" port="514")
Restart the rsyslog daemon with the following command for the changes to take effect:

```text
$ sudo systemctl restart rsyslog.service
```

## 1.59 RHEL-10-200644 RHEL 10 must authenticate the remote logging server for off-loading audit logs via "rsyslog".

Level: CAT II

Configure RHEL 10 to authenticate the remote logging server for off-loading audit logs
by setting the following options in "/etc/rsyslog.d/99-forwarding.conf":
streamdriver.authmode="x509/name"
Specify the logserver to prevent man-in-the-middle attacks in the following format:
streamdriver.permittedpeer="rsyslog.server.example.com"

## 1.60 RHEL-10-200645 RHEL 10 must encrypt the transfer of audit records off-loaded onto a different system or media from the system being audited via rsyslog.

Level: CAT II

Configure RHEL 10 to encrypt off-loaded audit records via rsyslog by enabling TLS
within the "omfwd" action rule.
Edit the configuration file containing the "omfwd" rule (e.g., /etc/rsyslog.d/99-
forwarding.conf) and add the tls="on" parameter.
Example: action( type="omfwd" target="logserver.example.com" protocol="tcp"
port="6514" tls="on" )
After applying the configuration, restart the rsyslog service:

```text
$ sudo systemctl restart rsyslog
```

## 1.61 RHEL-10-200646 RHEL 10 must encrypt, via the gtls driver, the transfer of audit records off-loaded onto a different system or media from the system being audited via rsyslog.

Level: CAT II

Configure RHEL 10 to explicitly define a TLS driver for rsyslog to use for encrypting off-
loaded audit records. The "ossl" driver is required for environments operating in FIPS
mode.
Add the "streamdriver" parameter to the "omfwd" action rule in its configuration file (e.g.,
/etc/rsyslog.d/99-forwarding.conf).
Example: action( type="omfwd" streamdriver="ossl" target="logserver.example.com"
protocol="tcp" port="6514" tls="on" )
After applying the configuration, restart the rsyslog service:

```text
$ sudo systemctl restart rsyslog
```

## 1.62 RHEL-10-200647 RHEL 10 must monitor all remote access methods.

Level: CAT II

Configure RHEL 10 to monitor all remote access methods.
Add or update the following lines to the "/etc/rsyslog.conf" file or a file in "/etc/rsyslog.d":
auth.;authpriv.;daemon.* /var/log/secure
Restart the "rsyslog" service with the following command for the changes to take effect:

```text
$ sudo systemctl restart rsyslog.service
```

## 1.63 RHEL-10-200648 RHEL 10 must use cron logging.

Level: CAT II

Configure RHEL 10 rsyslog to log all cron messages by adding or updating the following
line to "/etc/rsyslog.conf" or a configuration file in the "/etc/rsyslog.d/" directory:
cron.* /var/log/cron
Restart the rsyslog daemon with the following command for the changes to take effect:

```text
$ sudo systemctl restart rsyslog.service
```

## 1.64 RHEL-10-200650 RHEL 10 must have the packages required for encrypting off-loaded audit logs installed.

Level: CAT II

Configure RHEL 10 to have the "rsyslog-gnutls" package installed with the following
command:

```text
$ sudo dnf -y install rsyslog-gnutls
```

## 1.65 RHEL-10-200660 RHEL 10 must have the "audit" package installed.

Level: CAT II

Configure RHEL 10 to have the "audit" service package installed with the following
command:

```text
$ sudo dnf -y install audit
```

## 1.66 RHEL-10-200661 RHEL 10 must enable the audit service.

Level: CAT II

Configure RHEL 10 to enable the auditd service with the following command:

```text
$ sudo systemctl enable --now auditd
```

## 1.67 RHEL-10-200662 RHEL 10 must have the "audispd-plugins" package installed.

Level: CAT III

Configure RHEL 10 to have the "audispd-plugins" package installed with the following
command:

```text
$ sudo dnf -y install audispd-plugins
```

## 1.68 RHEL-10-200680 RHEL 10 must have the "libreswan" package installed.

Level: CAT II

Configure RHEL 10 to have the "libreswan" service package installed with the following
command:

```text
$ sudo dnf -y install libreswan
```

## 1.69 RHEL-10-200690 RHEL 10 must notify designated personnel if baseline configurations are changed in an unauthorized manner.

Level: CAT II

Configure RHEL 10 to notify designated personnel if baseline configurations are
changed in an unauthorized manner.
Install the postfix package with the following command:

```text
$ sudo dnf -y install postfix
```

## 1.70 RHEL-10-200692 RHEL 10 must be configured to prevent unrestricted mail relaying.

Level: CAT II

Configure RHEL 10 so that the postfix configuration file restricts client connections to
the local network with the following command:

```text
$ sudo postconf -e 'smtpd_client_restrictions = permit_mynetworks,reject'
```

## 1.71 RHEL-10-200700 RHEL 10 must have the "cronie" package installed.

Level: CAT II

Configure RHEL 10 to have the "cronie" package installed with the following command:

```text
$ sudo dnf -y install cronie
```

## 1.72 RHEL-10-200691 RHEL 10 must have mail aliases to notify the information system security officer (ISSO) and system administrator (SA) (at a minimum) of an audit processing failure.

Level: CAT II

Configure RHEL 10 to have mail aliases notify the ISSO and SA (at a minimum) of an
audit processing failure.
Edit the aliases map file (by default /etc/aliases) used by Postfix and configure a root
alias (using the user ISSO as an example):
root: ISSO
Update the aliases database with the following command:

```text
$ sudo newaliases
```

## 1.73 RHEL-10-200720 RHEL 10 must have a Secure Shell (SSH) server installed for all networked systems.

Level: CAT II

Configure RHEL 10 to have the "openssh-server" package installed with the following
command:

```text
$ sudo dnf -y install openssh-server
```

## 1.74 RHEL-10-200721 RHEL 10 must, for all networked systems, have and implement Secure Shell (SSH) to protect the confidentiality and integrity of transmitted and received information.

Level: CAT II

Configure RHEL 10 to enable the sshd service by running the following command:

```text
$ systemctl enable --now sshd
```

## 1.75 RHEL-10-200722 RHEL 10 must have the "openssh-clients" package installed.

Level: CAT II

Configure RHEL 10 to have the "openssh-clients" package installed with the following
command:

```text
$ sudo dnf -y install openssh-clients
```

## 1.76 RHEL-10-200730 RHEL 10 must have the "pkcs11-provider" package installed.

Level: CAT II

Configure RHEL 10 to have the "openssl-pkcs11" package installed with the following
command:

```text
$ sudo dnf -y install pkcs11-provider
```

## 1.77 RHEL-10-200740 RHEL 10 must have the "gnutls-utils" package installed.

Level: CAT II

Configure RHEL 10 to have the "gnutls-utils" package installed with the following
command:

```text
$ sudo dnf -y install gnutls-utils
```

## 1.78 RHEL-10-300000 RHEL 10 must have the "crypto-policies" package installed.

Level: CAT I

Configure RHEL 10 to have the "crypto-policies" package installed with the following
command:

```text
$ sudo dnf -y install crypto-policies
```

## 1.79 RHEL-10-300010 RHEL 10 must implement a FIPS 140-3-compliant systemwide cryptographic policy.

Level: CAT I

Configure RHEL 10 to use a FIPS 140-3-compliant systemwide cryptographic policy.
Set the systemwide crypto-policy to FIPS with the following command:

```text
$ sudo update-crypto-policies --set FIPS
```

Setting system policy to FIPS
Note: Systemwide crypto-policies are applied on application startup. It is recommended
to restart the system for the change of policies to fully take place.

## 1.80 RHEL-10-300030 RHEL 10 must be configured so that Secure Shell (SSH) clients use only DOD-approved encryption ciphers employing FIPS 140-3-validated cryptographic hash algorithms to protect the confidentiality of SSH client connections.

Level: CAT I

Configure RHEL 10 SSH clients to use only ciphers employing FIPS 140-3-approved
algorithms.
Reinstall crypto-policies with the following command:

```text
$ sudo dnf -y reinstall crypto-policies
```

Set the crypto-policy to FIPS with the following command:

```text
$ sudo update-crypto-policies --set FIPS
```

Setting system policy to FIPS
Note: Systemwide crypto policies are applied on application startup. It is recommended
to restart the system for the change of policies to fully take place.

## 1.81 RHEL-10-300040 RHEL 10 must be configured so that Secure Shell (SSH) servers use only DOD-approved encryption ciphers employing FIPS 140-3-validated cryptographic hash algorithms to protect the confidentiality of SSH server connections.

Level: CAT I

Configure RHEL 10 SSH servers to use only ciphers employing FIPS 140-3-approved
algorithms.
Reinstall crypto-policies with the following command:

```text
$ sudo dnf -y reinstall crypto-policies
```

Set the crypto-policy to FIPS with the following command:

```text
$ sudo update-crypto-policies --set FIPS
```

Setting system policy to FIPS
Note: Systemwide crypto policies are applied on application startup. It is recommended
to restart the system for the change of policies to fully take place.

## 1.82 RHEL-10-300050 RHEL 10 must be configured so that Secure Shell (SSH) clients use only DOD-approved Message Authentication Codes (MACs) employing FIPS 140-3-validated cryptographic hash algorithms to protect the confidentiality of SSH client connections.

Level: CAT I

Configure RHEL 10 SSH clients to use only MACs employing FIPS 140-3-approved
algorithms.
Reinstall crypto-policies with the following command:

```text
$ sudo dnf -y reinstall crypto-policies
```

Set the crypto-policy to FIPS with the following command:

```text
$ sudo update-crypto-policies --set FIPS
```

Setting system policy to FIPS
Note: Systemwide crypto policies are applied on application startup. It is recommended
to restart the system for the change of policies to fully take place.

## 1.83 RHEL-10-300060 RHEL 10 must be configured so that Secure Shell (SSH) servers use only DOD-approved Message Authentication Codes (MACs) employing FIPS 140-3-validated cryptographic hash algorithms to protect the confidentiality of SSH server connections.

Level: CAT I

Configure RHEL 10 SSH servers to use only MACs employing FIPS 140-3-approved
algorithms.
Reinstall crypto-policies with the following command:

```text
$ sudo dnf -y reinstall crypto-policies
```

Set the crypto-policy to FIPS with the following command:

```text
$ sudo update-crypto-policies --set FIPS
```

Setting system policy to FIPS
Note: Systemwide crypto policies are applied on application startup. It is recommended
to restart the system for the change of policies to fully take place.

## 1.84 RHEL-10-300070 RHEL 10 must use FIPS 140-3-approved cryptographic algorithms for IP tunnels.

Level: CAT I

Configure RHEL 10 so that Libreswan uses the systemwide cryptographic policy.
Add the following line to "/etc/ipsec.conf":
include /etc/crypto-policies/back-ends/libreswan.config

## 1.85 RHEL-10-300080 RHEL 10 must implement DOD-approved encryption in the bind package.

Level: CAT I

Configure RHEL 10 BIND to use the systemwide cryptographic policy.
Add the following line to the "options" section in "/etc/named.conf":
include "/etc/crypto-policies/back-ends/bind.config";

## 1.86 RHEL-10-300090 RHEL 10 cryptographic policy must not be overridden.

Level: CAT I

Configure RHEL 10 to correctly implement the systemwide cryptographic policies by
reinstalling the crypto-policies package contents.
Reinstall crypto-policies with the following command:

```text
$ sudo dnf -y reinstall crypto-policies
```

Set the crypto-policy to FIPS with the following command:

```text
$ sudo update-crypto-policies --set FIPS
```

Setting system policy to FIPS
Note: Systemwide crypto policies are applied on application startup. It is recommended
to restart the system for the change of policies to fully take place.

## 1.87 RHEL-10-400000 RHEL 10 must be configured so that the "/etc/group" file is owned by root.

Level: CAT II

Configure RHEL 10 so that the owner of the file "/etc/group" is set to "root" by running
the following command:

```text
$ sudo chown root /etc/group
```

## 1.88 RHEL-10-400005 RHEL 10 must be configured so that the "/etc/group" file is group-owned by "root".

Level: CAT II

Configure RHEL 10 so that the group of the file "/etc/group" is set to "root" by running
the following command:

```text
$ sudo chgrp root /etc/group
```

## 1.89 RHEL-10-400010 RHEL 10 must be configured so that the "/etc/group-" file is owned by "root".

Level: CAT II

Configure RHEL 10 so that the owner of the "/etc/group-" file is set to "root" by running
the following command:

```text
$ sudo chown root /etc/group-
```

## 1.90 RHEL-10-400015 RHEL 10 must be configured so that the "/etc/group-" file is group-owned by "root".

Level: CAT II

Configure RHEL 10 so that the group of the "/etc/group-" file is set to "root" by running
the following command:

```text
$ sudo chgrp root /etc/group-
```

## 1.91 RHEL-10-400020 RHEL 10 must be configured so that the "/etc/gshadow" file is owned by "root".

Level: CAT II

Configure RHEL 10 so that the owner of the file "/etc/gshadow" is set to "root" by
running the following command:

```text
$ sudo chown root /etc/gshadow
```

## 1.92 RHEL-10-400025 RHEL 10 must be configured so that the "/etc/gshadow" file is group-owned by "root".

Level: CAT II

Configure RHEL 10 so that the group of the "/etc/gshadow" file is set to "root" by
running the following command:

```text
$ sudo chgrp root /etc/gshadow
```

## 1.93 RHEL-10-400030 RHEL 10 must be configured so that the "/etc/gshadow-" file is owned by "root".

Level: CAT II

Configure RHEL 10 so that the owner of the "/etc/gshadow-" file is set to "root" by
running the following command:

```text
$ sudo chown root /etc/gshadow-
```

## 1.94 RHEL-10-400035 RHEL 10 must be configured so that the "/etc/gshadow-" file is group-owned by "root".

Level: CAT II

Configure RHEL 10 so that the group of the "/etc/gshadow-" file is set to "root" by
running the following command:

```text
$ sudo chgrp root /etc/gshadow-
```

## 1.95 RHEL-10-400040 RHEL 10 must be configured so that the "/etc/passwd" file is owned by "root".

Level: CAT II

Configure RHEL 10 so that the owner of the "/etc/passwd" file is set to "root" by running
the following command:

```text
$ sudo chown root /etc/passwd
```

## 1.96 RHEL-10-400045 RHEL 10 must be configured so that the "/etc/passwd" file is group-owned by "root".

Level: CAT II

Configure RHEL 10 so that the group of the "/etc/passwd" file is set to "root" by running
the following command:

```text
$ sudo chgrp root /etc/passwd
```

## 1.97 RHEL-10-400050 RHEL 10 must be configured so that the "/etc/passwd-" file is owned by "root".

Level: CAT II

Configure RHEL 10 so that the owner of the "/etc/passwd-" file is set to "root" by running
the following command:

```text
$ sudo chown root /etc/passwd-
```

## 1.98 RHEL-10-400055 RHEL 10 must be configured so that the "/etc/passwd-" file is group-owned by "root".

Level: CAT II

Configure RHEL 10 so that the group of the "/etc/passwd-" file is set to "root" by running
the following command:

```text
$ sudo chgrp root /etc/passwd-
```

## 1.99 RHEL-10-400060 RHEL 10 must be configured so that the "/etc/shadow" file is owned by "root".

Level: CAT II

Configure RHEL 10 so that the owner of the "/etc/shadow" file is set to "root" by running
the following command:

```text
$ sudo chown root /etc/shadow
```

## 1.100 RHEL-10-400065 RHEL 10 must be configured so that the "/etc/shadow" file is group-owned by "root".

Level: CAT II

Configure RHEL 10 so that the group of the "/etc/shadow" file is set to "root" by running
the following command:

```text
$ sudo chgrp root /etc/shadow
```

## 1.101 RHEL-10-400070 RHEL 10 must be configured so that the "/etc/shadow-" file is owned by "root".

Level: CAT II

Configure RHEL 10 so that the owner of the "/etc/shadow-" file is set to "root" by running
the following command:

```text
$ sudo chown root /etc/shadow-
```

## 1.102 RHEL-10-400075 RHEL 10 must be configured so that the "/etc/shadow-" file is group-owned by "root".

Level: CAT II

Configure RHEL 10 so that the group of the "/etc/shadow-" file is set to "root" by running
the following command:

```text
$ sudo chgrp root /etc/shadow-
```

## 1.103 RHEL-10-400085 RHEL 10 must be configured so that the "/var/log" directory is group-owned by "root".

Level: CAT II

Configure RHEL 10 so that the group owner of the directory "/var/log" is set to "root" by
running the following command:

```text
$ sudo chgrp root /var/log
```

## 1.104 RHEL-10-400080 RHEL 10 must be configured so that the "/var/log" directory is owned by "root".

Level: CAT II

Configure RHEL 10 so that the owner of the directory "/var/log" is set to "root" by
running the following command:

```text
$ sudo chown root /var/log
```

## 1.105 RHEL-10-400090 RHEL 10 must be configured so that the "/var/log/"messages file is owned by root.

Level: CAT II

Configure RHEL 10 so that the owner of the "/var/log/messages" file is set to "root" by
running the following command:

```text
$ sudo chown root /var/log/messages
```

## 1.106 RHEL-10-400095 RHEL 10 must be configured so that the "/var/log/messages" file is group-owned by "root".

Level: CAT II

Configure RHEL 10 so that the group owner of the "/var/log/messages" file is set to
"root" by running the following command:

```text
$ sudo chgrp root /var/log/messages
```

## 1.107 RHEL-10-400105 RHEL 10 must be configured so that system commands are group-owned by root or a system account.

Level: CAT II

Configure RHEL 10 so that the system commands are protected from unauthorized
access.
Run the following command, replacing "[FILE]" with any system command file not
group-owned by "root" or a required system account.

```text
$ sudo chgrp root [FILE]
```

## 1.108 RHEL-10-400110 RHEL 10 must be configured so that library files are owned by "root".

Level: CAT II

Configure RHEL 10 so that the systemwide shared library files (/lib, /lib64, /usr/lib, and
/usr/lib64) are protected from unauthorized access.
Run the following command, replacing "[FILE]" with any library file not owned by "root".

```text
$ sudo chown root [FILE]
```

## 1.109 RHEL-10-400100 RHEL 10 must be configured so that system commands are owned by "root".

Level: CAT II

Configure RHEL 10 so that the system commands are protected from unauthorized
access.
Run the following command, replacing "[FILE]" with any system command file not
owned by "root".

```text
$ sudo chown root [FILE]
```

## 1.110 RHEL-10-400120 RHEL 10 must be configured so that library directories are owned by "root".

Level: CAT II

Configure RHEL 10 so that the systemwide shared library directories (/lib, /lib64, /usr/lib,
and /usr/lib64) are protected from unauthorized access.
Run the following command, replacing "[DIRECTORY]" with any library directory not
owned by "root".

```text
$ sudo chown root [DIRECTORY]
```

## 1.111 RHEL-10-400125 RHEL 10 must be configured so that library directories are group-owned by "root" or a system account.

Level: CAT II

Configure RHEL 10 so that the systemwide shared library directories (/lib, /lib64, /usr/lib
and /usr/lib64) are protected from unauthorized access.
Run the following command, replacing "[DIRECTORY]" with any library directory not
group-owned by "root".

```text
$ sudo chgrp root [DIRECTORY]
```

## 1.112 RHEL-10-400115 RHEL 10 must be configured so that library files are group-owned by "root" or a system account.

Level: CAT II

Configure RHEL 10 so that the systemwide shared library files (/lib, /lib64, /usr/lib, and
/usr/lib64) are protected from unauthorized access.
Run the following command, replacing "[FILE]" with any library file not group-owned by
"root".

```text
$ sudo chgrp root [FILE]
```

## 1.113 RHEL-10-400135 RHEL 10 must be configured so that cron configuration files directories are group-owned by root.

Level: CAT II

Configure RHEL 10 so that any cron configuration file directories are group-owned by
"root" with the following command:

```text
$ sudo chgrp root [cron config file]
```

## 1.114 RHEL-10-400130 RHEL 10 must be configured so that cron configuration file directories are owned by root.

Level: CAT II

Configure RHEL 10 so that cron configuration file directories are owned by root with the
following command:

```text
$ sudo chown root [cron config file]
```

## 1.115 RHEL-10-400145 RHEL 10 must be configured so that all system device files are correctly labeled to prevent unauthorized modification.

Level: CAT II

Configure RHEL 10 so that all system device files are correctly labeled to prevent
unauthorized modification.
Restore the SELinux policy for the affected device file from the system policy database
using the following command:

```text
$ sudo restorecon -v <device_path>
```

Substitute "\<device_path\>" with the path to the affected device file (from the output of
the previous commands). An example device file path would be "/dev/ttyUSB0".
If the output of the above command does not indicate that the device was relabeled to a
more specific SELinux type label, the SELinux policy of the system must be updated
with more specific policy for the device class specified.
If a package was used to install support for a device class, that package could be
reinstalled using the following command:

```text
$ sudo dnf reinstall <package_name>
```

If a package was not used to install the SELinux policy for a given device class, it must
be generated manually and provide specific type labels.

## 1.116 RHEL-10-400140 RHEL 10 must be configured so that world-writable directories are owned by root, sys, bin, or an application user.

Level: CAT II

Configure RHEL 10 public directories to be owned by root or a system account to
prevent unauthorized and unintended information transferred via shared system
resources.
Use the following command template to set ownership of public directories to root or a
system account:

```text
$ sudo chown [root or system account] [Public Directory]
```

## 1.117 RHEL-10-400150 RHEL 10 must be configured so that the Secure Shell (SSH) server configuration file is group-owned by "root".

Level: CAT II

Configure RHEL 10 so that the "/etc/ssh/sshd_config" file and the contents of
"/etc/ssh/sshd_config.d" are group-owned by "root" with the following command:

```text
$ sudo chgrp root /etc/ssh/sshd_config /etc/ssh/sshd_config.d
```

## 1.118 RHEL-10-400155 RHEL 10 must be configured so that the Secure Shell (SSH) server configuration file is owned by "root".

Level: CAT II

Configure RHEL 10 so that the "/etc/ssh/sshd_config" file and the contents of
"/etc/ssh/sshd_config.d" are owned by "root" with the following command:

```text
$ sudo chown -R root /etc/ssh/sshd_config /etc/ssh/sshd_config.d
```

## 1.119 RHEL-10-400160 RHEL 10 must ensure that all local interactive user home directories are group-owned by the home directory owner's primary group.

Level: CAT II

Configure RHEL 10 interactive users' home directories to be group-owned by the user's
primary GID.
Change the group owner of a local interactive user's home directory to the group found
in "/etc/passwd". To change the group owner of a local interactive user's home
directory, use the following command:
Note: The example will be for the user "disauser", who has a home directory of
"/home/disauser" and has a primary group of users.

```text
$ sudo chgrp users /home/disauser
```

## 1.120 RHEL-10-400165 RHEL 10 must enforce group ownership of audit logs by "root" or by a restricted logging group to prevent unauthorized read access.

Level: CAT II

Configure RHEL 10 to prevent unauthorized read access by ensuring that audit logs are
group-owned by root or by a restricted logging group.
Change the group of the directory of "/var/log/audit" to be owned by a correct group.
Identify the group that is configured to own audit logs:

```text
$ sudo grep -P '^[ ]*log_group[ ]+=.*$' /etc/audit/auditd.conf
```

Change the ownership to that group:

```text
$ sudo chgrp ${GROUP} /var/log/audit
```

## 1.121 RHEL-10-400170 RHEL 10 must enforce "root" ownership of the audit log directory to prevent unauthorized read access.

Level: CAT II

Configure RHEL 10 to prevent unauthorized read access by ensuring the audit log
directory is "root" owned with the following command:

```text
$ sudo chown root /var/log/audit
```

## 1.122 RHEL-10-400175 RHEL 10 must enforce "root" ownership of audit logs to prevent unauthorized access.

Level: CAT II

Configure RHEL 10 to enforce "root" ownership of audit logs to prevent unauthorized
access with the following command:

```text
$ sudo chown root [audit_log_file]
```

Replace "[audit_log_file]" with the correct audit log path. By default this location is
"/var/log/audit/audit.log".

## 1.123 RHEL-10-400180 RHEL 10 must enforce group ownership by "root" or a restricted logging group for audit log files to prevent unauthorized access.

Level: CAT II

Configure RHEL 10 to enforce group ownership by "root" or a restricted logging group
for audit log files to prevent unauthorized access.
Identify the group that is configured to own the audit log:

```text
$ sudo grep -P '^[ ]*log_group[ ]+=.*$' /etc/audit/auditd.conf
```

Change the ownership to that group using the following command:

```text
$ sudo chgrp ${log_group} ${log_file}
```

## 1.124 RHEL-10-400185 RHEL 10 must set mode "0600" or less permissive for the audit logs file to prevent unauthorized access to the audit log.

Level: CAT II

Configure RHEL 10 audit logs to have a mode of "0600" with the following command:
Replace "[audit_log_file]" with the path to each audit log file. By default, these logs are
located in "/var/log/audit/":

```text
$ sudo chmod 0600 /var/log/audit/[audit_log_file]
```

Check the group that owns the system audit logs:

```text
$ sudo grep -iw log_group /etc/audit/auditd.conf
```

If "log_group" is set to a user other than "root", configure the permissions the following
way:

```text
$ sudo chmod 0640 $log_file
$ sudo chmod 0440 $log_file.*
```

Otherwise, configure the permissions the following way:

```text
$ sudo chmod 0600 $log_file
$ sudo chmod 0400 $log_file.*
```

## 1.125 RHEL-10-400190 RHEL 10 must enforce the audit log directory to have a mode of "0750" or less permissive to prevent unauthorized read access.

Level: CAT II

Configure RHEL 10 so that the audit log directories have a mode of "0750" or less
permissive to prevent unauthorized read access with the following command:

```text
$ sudo chmod 0700 /var/log/audit
```

Note: The correct permissions are "0700" if the directory is owned by "root"; otherwise,
the correct permissions are "0750".
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.126 RHEL-10-400195 RHEL 10 must enforce root ownership of the "/etc/audit/" directory.

Level: CAT II

Configure RHEL 10 so that the "/etc/audit/" directory is owned by "root" with the
following command:

```text
$ sudo chown root /etc/audit/
```

## 1.127 RHEL-10-400200 RHEL 10 must enforce root group ownership of the "/etc/audit/" directory.

Level: CAT II

Configure RHEL 10 so that the "/etc/audit/" directory is group-owned by "root" with the
following command:

```text
$ sudo chgrp root /etc/audit/
```

## 1.128 RHEL-10-400205 RHEL 10 must enforce mode "755" or less permissive for system commands.

Level: CAT II

Configure RHEL 10 so that the system commands to be protected from unauthorized
access.
Run the following command, replacing "[FILE]" with any system command with a mode
more permissive than "755".

```text
$ sudo chmod 755 [FILE]
```

## 1.129 RHEL-10-400210 RHEL 10 must enforce mode "755" or less permissive on library directories.

Level: CAT II

Configure RHEL 10 so that the systemwide shared library directories (/lib, /lib64, /usr/lib,
and /usr/lib64) are protected from unauthorized access.
Run the following command, replacing "[DIRECTORY]" with any library directory with a
mode more permissive than "755".

```text
$ sudo chmod 755 [DIRECTORY]
```

## 1.130 RHEL-10-400215 RHEL 10 must enforce mode "755" or less permissive for library files.

Level: CAT II

Configure RHEL 10 so that the library files are protected from unauthorized access. Run
the following command, replacing "[FILE]" with any library file with a mode more
permissive than "755".

```text
$ sudo chmod 755 [FILE]
```

## 1.131 RHEL-10-400220 RHEL 10 must enforce mode "0755" or less permissive for the "/var/log" directory.

Level: CAT II

Configure RHEL 10 so that the "/var/log" directory has a mode of "0755" by running the
following command:

```text
$ sudo chmod 0755 /var/log
```

## 1.132 RHEL-10-400225 RHEL 10 must enforce mode "0640" or less permissive for the "/var/log/messages" file.

Level: CAT II

Configure RHEL 10 so that the "/var/log/messages" file has a mode of "0640" by
running the following command:

```text
$ sudo chmod 0640 /var/log/messages
```

## 1.133 RHEL-10-400230 RHEL 10 must be configured to prohibit modification of permissions for cron configuration files and directories from the operating system defaults.

Level: CAT II

Configure RHEL 10 to prohibit modification of permissions for cron configuration files
and directories from the operating system defaults with the following commands:

```text
$ sudo dnf reinstall cronie crontabs
$ rpm --setugids cronie crontabs
$ rpm --setperms cronie crontabs
```

## 1.134 RHEL-10-400235 RHEL 10 must enforce mode "0740" or less permissive for local initialization files.

Level: CAT II

Configure RHEL 10 so that all local initialization files have a mode of "0740" or less
permissive with the following command:
Note: The example will be for the "disauser" user, who has a home directory of
"/home/disauser".

```text
$ sudo chmod 0740 /home/disauser/.<INIT_FILE>
```

## 1.135 RHEL-10-400245 RHEL 10 must enforce mode "0644" or less permissive for the "/etc/group" file to prevent unauthorized access.

Level: CAT II

Configure RHEL 10 so that the mode of the file "/etc/group" is set to "0644" by running
the following command:

```text
$ sudo chmod 0644 /etc/group
```

## 1.136 RHEL-10-400240 RHEL 10 must enforce mode "0750" or less permissive for local interactive user home directories.

Level: CAT II

Configure RHEL 10 so that the mode of interactive user's home directories is set to
"0750".
To change the mode of a local interactive user's home directory, use the following
command:
Note: The example will be for the user "disauser".

```text
$ sudo chmod 0750 /home/disauser
```

## 1.137 RHEL-10-400250 RHEL 10 must enforce mode "0644" or less permissive for the "/etc/group-" file to prevent unauthorized access.

Level: CAT II

Configure RHEL 10 so that the mode of the "/etc/group-" file is set to "0644" by running
the following command:

```text
$ sudo chmod 0644 /etc/group-
```

## 1.138 RHEL-10-400255 RHEL 10 must enforce mode "0000" or less permissive for the "/etc/gshadow" file to prevent unauthorized access.

Level: CAT II

Configure RHEL 10 so that the mode of the "/etc/gshadow" file is set to "0000" by
running the following command:

```text
$ sudo chmod 0000 /etc/gshadow
```

## 1.139 RHEL-10-400260 RHEL 10 must enforce mode "0000" or less permissive for the "/etc/gshadow-" file to prevent unauthorized access.

Level: CAT II

Configure RHEL 10 so that the mode of the "/etc/gshadow-" file is set to "0000" by
running the following command:

```text
$ sudo chmod 0000 /etc/gshadow-
```

## 1.140 RHEL-10-400265 RHEL 10 must enforce mode "0644" or less permissive for the "/etc/passwd" file to prevent unauthorized access.

Level: CAT II

Configure RHEL 10 so that the mode of the file "/etc/passwd" is set to "0644" by running
the following command:

```text
$ sudo chmod 0644 /etc/passwd
```

## 1.141 RHEL-10-400270 RHEL 10 must enforce mode "0644" or less permissive for "/etc/passwd-" file to prevent unauthorized access.

Level: CAT II

Configure RHEL 10 so that the mode of the "/etc/passwd-" file is set to "0644" by
running the following command:

```text
$ sudo chmod 0644 /etc/passwd-
```

## 1.142 RHEL-10-400275 RHEL 10 must enforce mode "0000" or less permissive for "/etc/shadow-" file to prevent unauthorized access.

Level: CAT II

Configure RHEL 10 so that the mode of the "/etc/shadow-" file is set to "0000" by
running the following command:

```text
$ sudo chmod 0000 /etc/shadow-
```

## 1.143 RHEL-10-400280 RHEL 10 must be configured so that a sticky bit is set on all public directories.

Level: CAT II

Configure RHEL 10 so that all world-writable directories have the sticky bit set to
prevent unauthorized and unintended information transferred via shared system
resources.
Set the sticky bit on all world-writable directories using the following command (replace
"[World-Writable Directory]" with any directory path missing the sticky bit):

```text
$ chmod a+t [World-Writable Directory]
```

## 1.144 RHEL-10-400285 RHEL 10 must be configured so that all local files and directories have a valid group owner.

Level: CAT II

Configure RHEL 10 so that all local files and directories have a valid group owner.
Either remove all files and directories from RHEL 10 that do not have a valid group, or
assign a valid group to all files and directories on the system with the "chgrp" command:

```text
$ sudo chgrp <group> <file>
```

## 1.145 RHEL-10-400290 RHEL 10 must be configured so that all local files and directories must have a valid owner.

Level: CAT II

Configure RHEL 10 so that all local files and directories must have a valid owner.
Either remove all files and directories that do not have a valid user from the system, or
assign a valid user to all unowned files and directories on RHEL 10 with the "chown"
command:

```text
$ sudo chown <user> <file>
```

## 1.146 RHEL-10-400295 RHEL 10 must enforce mode "0000" for "/etc/shadow" to prevent unauthorized access.

Level: CAT II

Configure RHEL 10 to enforce mode "0000" for "/etc/shadow" to prevent unauthorized
access.
Change the mode of the file "/etc/shadow" to "0000" by running the following command:

```text
$ sudo chmod 0000 /etc/shadow
```

## 1.147 RHEL-10-400300 RHEL 10 must be configured so that audit tools are owned by "root".

Level: CAT II

Configure RHEL 10 so that the audit tools are owned by "root" by running the following
command:

```text
$ sudo chown root [audit_tool]
```

Replace "[audit_tool]" with each audit tool not owned by "root".

## 1.148 RHEL-10-400305 RHEL 10 must be configured so that audit tools are group-owned by "root".

Level: CAT II

Configure RHEL 10 so that the audit tools are group-owned by "root" by running the
following command:

```text
$ sudo chgrp root [audit_tool]
```

Replace "[audit_tool]" with each audit tool not group-owned by "root".

## 1.149 RHEL-10-400310 RHEL 10 must set the umask value to "077" for all local interactive user accounts.

Level: CAT II

Configure RHEL 10 to set the umask value for all local interactive user accounts to
"077".
Remove the umask statement from all local interactive users' initialization files.
If the account is for an application, the requirement for a umask less restrictive than
"077" can be documented with the information system security officer. However, the
user agreement for access to the account must specify that the local interactive user
must log in to their account first and then switch the user to the application account with
the correct option to gain the account's environment variables.

## 1.150 RHEL-10-400315 RHEL 10 must define default permissions for the bash shell.

Level: CAT II

Configure RHEL 10 to define default permissions for all authenticated users using the
bash shell.
Add or edit the lines for the "umask" parameter in the "/etc/bashrc" file to "077":
umask 077

## 1.151 RHEL-10-400320 RHEL 10 must define default permissions for the c shell.

Level: CAT II

Configure RHEL 10 to define default permissions for all authenticated users using the c
shell.
Add or edit the lines for the "umask" parameter in the "/etc/csh.cshrc" file to "077":
umask 077

## 1.152 RHEL-10-400325 RHEL 10 must define default permissions for all authenticated users in such a way that the user can read and modify only their own files.

Level: CAT II

Configure RHEL 10 to define default permissions for all authenticated users in such a
way that the user can read and modify only their own files.
Add or edit the lines for the "umask" parameter in the "/etc/login.defs" file to "077":
umask 077

## 1.153 RHEL-10-400330 RHEL 10 must define default permissions for the system default profile.

Level: CAT II

Configure RHEL 10 to define default permissions for all authenticated users in such a
way that the user can read and modify only their own files.
Add or edit the lines for the "umask" parameter in the "/etc/profile" file to "077":
umask 077

## 1.154 RHEL-10-400335 RHEL 10 must enforce that all local initialization files configured by systemd-tmpfiles have mode "0600" or less permissive.

Level: CAT II

Configure RHEL 10 to enforce that all local initialization files configured by systemd-
tmpfiles have mode "0600" or less permissive.
Ensure the following lines are in a ".conf" file under "/etc/tmpfiles.d/":
C /root/.bash_logout 600 root root - /usr/share/rootfiles/.bash_logout C
/root/.bash_profile 600 root root - /usr/share/rootfiles/.bash_profile C /root/.bashrc 600
root root - /usr/share/rootfiles/.bashrc C /root/.cshrc 600 root root -
/usr/share/rootfiles/.cshrc C /root/.tcshrc 600 root root - /usr/share/rootfiles/.tcshrc

## 1.155 RHEL-10-400340 RHEL 10 must enforce mode "0600" or less permissive for Secure Shell (SSH) private host key files.

Level: CAT II

Configure RHEL 10 to enforce mode "0600" for SSH private host key files with the
following command:

```text
$ sudo chmod 0600 /etc/ssh/ssh_host*key
```

Restart the SSH daemon for the changes to take effect:

```text
$ sudo systemctl restart sshd.service
```

## 1.156 RHEL-10-400345 RHEL 10 must enforce "root" group ownership of the "/boot/grub2/grub.cfg" file.

Level: CAT II

Configure RHEL 10 to enforce group ownership of the "/boot/grub2/grub.cfg" file.
Change the group owner of the file "/boot/grub2/grub.cfg" to "root" by running the
following command:

```text
$ sudo chgrp root /boot/grub2/grub.cfg
```

## 1.157 RHEL-10-400350 RHEL 10 must enforce "root" ownership of the "/boot/grub2/grub.cfg" file.

Level: CAT II

Configure RHEL 10 to enforce ownership of the "/boot/grub2/grub.cfg" file.
Change the owner of the "/boot/grub2/grub.cfg" file to "root" by running the following
command:

```text
$ sudo chown root /boot/grub2/grub.cfg
```

## 1.158 RHEL-10-400355 RHEL 10 must prevent device files from being interpreted on file systems that contain user home directories.

Level: CAT II

Configure RHEL 10 to prevent device files from being interpreted on file systems that
contain user home directories.
Modify "/etc/fstab" to use the "nodev" option on the "/home" directory.

## 1.159 RHEL-10-400360 RHEL 10 must prevent files with the "setuid" and "setgid" bit set from being executed on file systems that contain user home directories.

Level: CAT II

Configure RHEL 10 to prevent files with the "setuid" and "setgid" bit set from being
executed on file systems that contain user home directories.
Modify "/etc/fstab" to use the "nosuid" option on the "/home" directory.

## 1.160 RHEL-10-400365 RHEL 10 must prevent code from being executed on file systems that contain user home directories.

Level: CAT II

Configure RHEL 10 to prevent code from being executed on file systems that contain
user home directories.
Modify "/etc/fstab" to use the "noexec" option on the "/home" directory.

## 1.161 RHEL-10-400400 RHEL 10 must mount "/var/log/audit" with the "nodev" option.

Level: CAT II

Configure RHEL 10 to mount "/var/log/audit" with the "nodev" option.
Modify "/etc/fstab" to use the "nodev" option on the "/var/log/audit" directory.

## 1.162 RHEL-10-400405 RHEL 10 must mount "/var/log/audit" with the "noexec" option.

Level: CAT II

Configure RHEL 10 to mount "/var/log/audit" with the "noexec" option.
Modify "/etc/fstab" to use the "noexec" option on the "/var/log/audit" directory.

## 1.163 RHEL-10-400410 RHEL 10 must mount "/var/log/audit" with the "nosuid" option.

Level: CAT II

Configure RHEL 10 to mount "/var/log/audit" with the "nosuid" option.
Modify "/etc/fstab" to use the "nosuid" option on the "/var/log/audit" directory.

## 1.164 RHEL-10-400450 RHEL 10 must enforce a mode of "0755" or less permissive for audit tools.

Level: CAT II

Configure RHEL 10 so that the audit tools to have a mode of "0755" by running the
following command:

```text
$ sudo chmod 0755 [audit_tool]
```

Replace "[audit_tool]" with each audit tool that has a mode more permissive than
"0755".

## 1.165 RHEL-10-400500 RHEL 10 must prohibit local initialization files from executing world-writable programs.

Level: CAT II

Configure RHEL 10 so that local initialization files do not execute world-writable
programs with the following command:

```text
$ sudo chmod 0755 <file>
```

## 1.166 RHEL-10-500000 RHEL 10 must enable the systemd-journald service.

Level: CAT II

Configure RHEL 10 to enable the systemd-journald service.
To enable the systemd-journald service, run the following command:

```text
$ sudo systemctl enable --now systemd-journald
```

## 1.167 RHEL-10-500005 RHEL 10 must enable auditing of processes that start prior to the audit daemon.

Level: CAT II

Configure RHEL 10 to enable auditing of processes that start prior to the audit daemon
with the following command:

```text
$ sudo grubby --update-kernel=ALL --args="audit=1"
```

Add or modify the following line in "/etc/default/grub" to ensure the configuration
survives kernel updates:
GRUB_CMDLINE_LINUX="audit=1"

## 1.168 RHEL-10-500010 RHEL 10 must audit local events.

Level: CAT II

Configure RHEL 10 to generate audit records for local events by adding or updating the
following line in "/etc/audit/auditd.conf":
local_events = yes
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.169 RHEL-10-500015 RHEL 10 must write audit records to disk.

Level: CAT II

Configure the RHEL 10 audit system to write log files to the disk.
Edit the "/etc/audit/auditd.conf" file and add or update the "write_logs" option to "yes":
write_logs = yes
Restart the audit daemon with the following command for changes to take effect:

```text
$ sudo service auditd restart
```

## 1.170 RHEL-10-500020 RHEL 10 must log username information when unsuccessful login attempts occur.

Level: CAT II

Configure RHEL 10 to log username information when unsuccessful login attempts
occur.
Enable the feature using the following command:

```text
$ sudo authselect enable-feature with-faillock
```

Add/modify the "/etc/security/faillock.conf" file to match the following line:
audit

## 1.171 RHEL-10-500025 RHEL 10 must allow only the information system security manager (ISSM) (or individuals or roles appointed by the ISSM) to select which auditable events are to be audited.

Level: CAT II

Configure RHEL 10 so that the files in directory "/etc/audit/rules.d/" and the
"/etc/audit/auditd.conf" file have a mode of "0640" with the following commands:

```text
$ sudo chmod 0600 /etc/audit/rules.d/audit.rules
$ sudo chmod 0640 /etc/audit/rules.d/[customrulesfile].rules
$ sudo chmod 0640 /etc/audit/auditd.conf
```

## 1.172 RHEL-10-500030 RHEL 10 must allocate an "audit_backlog_limit" of sufficient size to capture processes that start prior to the audit daemon.

Level: CAT II

Configure RHEL 10 to allocate sufficient "audit_backlog_limit" to capture processes that
start prior to the audit daemon with the following command:

```text
$ sudo grubby --update-kernel=ALL --args=audit_backlog_limit=8192
```

The setting will be applied on reboot.

## 1.173 RHEL-10-500035 RHEL 10 must take appropriate action when a critical audit processing failure occurs.

Level: CAT II

Configure RHEL 10 to shut down when auditing failures occur.
Add the following line to the bottom of the "/etc/audit/rules.d/audit.rules" file:
-f 2

## 1.174 RHEL-10-500040 RHEL 10 must take action when allocated audit record storage volume reaches 75 percent of the audit record storage capacity.

Level: CAT II

Configure RHEL 10 to initiate an action when allocated audit record storage volume
reaches 75 percent of the repository maximum audit record storage capacity by
adding/modifying the following line in the /etc/audit/auditd.conf file:
space_left = 25%
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.175 RHEL-10-500045 RHEL 10 must label all off-loaded audit logs before sending them to the central log server.

Level: CAT II

Configure RHEL 10 so that all off-loaded audit logs are labeled before sending them to
the central log server.
Edit the "/etc/audit/auditd.conf" file and add or update the "name_format" option:
name_format = hostname
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.176 RHEL-10-500100 RHEL 10 must allocate audit record storage capacity to store at least one week's worth of audit records.

Level: CAT III

Configure RHEL 10 to allocate enough storage capacity for at least one week of audit
records when audit records are not immediately sent to a central audit record storage
facility.
If audit records are stored on a partition made specifically for audit records, resize the
partition with sufficient space to contain one week of audit records.
If audit records are not stored on a partition made specifically for audit records, a new
partition with sufficient space must be created.

## 1.177 RHEL-10-500105 RHEL 10 must take action when allocated audit record storage volume reaches 95 percent of the audit record storage capacity.

Level: CAT II

Configure RHEL 10 to initiate an action when allocated audit record storage volume
reaches 95 percent of the repository maximum audit record storage capacity by
adding/modifying the following line in the /etc/audit/auditd.conf file:
admin_space_left = 5%
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.178 RHEL-10-500110 RHEL 10 must take action when allocated audit record storage volume reaches 95 percent of the repository maximum audit record storage capacity.

Level: CAT II

Configure RHEL 10 auditd service to take action if allocated audit record storage
volume reaching 95 percent of the repository maximum audit record storage capacity.
Edit the following line in "/etc/audit/auditd.conf" to ensure the system is forced into
single user mode if the audit record storage volume is about to reach maximum
capacity:
admin_space_left_action = single
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.179 RHEL-10-500115 RHEL 10 must take appropriate action when the internal event queue is full.

Level: CAT II

Configure RHEL 10 to take appropriate action when the internal event queue is full.
Edit the "/etc/audit/auditd.conf" file and add or update the "overflow_action" option:
overflow_action = syslog
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.180 RHEL-10-500120 RHEL 10 must produce audit records containing information to establish the identity of any individual or process associated with the event.

Level: CAT II

Configure RHEL 10 audit system to resolve audit information before writing to disk.
Edit the "/etc/audit/auditd.conf" file and add or update the "log_format" option:
log_format = ENRICHED
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.181 RHEL-10-500125 RHEL 10 must periodically flush audit records to disk to ensure that audit records are not lost.

Level: CAT II

Configure RHEL 10 to flush audit records to disk by adding or updating the following
rule in "/etc/audit/rules.d/audit.rules":
freq = 100
Restart the audit daemon with the following command for changes to take effect:

```text
$ sudo service auditd restart
```

## 1.182 RHEL-10-500205 RHEL 10 must notify the system administrator (SA) and information system security officer (ISSO) (at a minimum) when allocated audit record storage volume 75 percent utilization.

Level: CAT II

Configure RHEL 10 to initiate an action to notify the SA and ISSO (at a minimum) when
allocated audit record storage volume reaches 75 percent of the repository maximum
audit record storage capacity by adding/modifying the following line in the
"/etc/audit/auditd.conf" file.
space_left_action = email
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.183 RHEL-10-500210 RHEL 10 must notify the system administrator (SA) and/or information system security officer (ISSO) (at a minimum) of an audit processing failure.

Level: CAT II

Configure RHEL 10 to notify the SA and/or ISSO (at a minimum) of an audit processing
failure.
Edit the following line in "/etc/audit/auditd.conf" to ensure administrators are notified via
email for those situations:
action_mail_acct = root
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.184 RHEL-10-500215 RHEL 10 must log Secure Shell (SSH) connection attempts and failures to the server.

Level: CAT II

Configure RHEL 10 to log connection attempts by adding or modifying the following line
in "/etc/ssh/sshd_config" or in a file in "/etc/ssh/sshd_config.d":
LogLevel VERBOSE
Restart the SSH daemon with the following command for the settings to take effect:

```text
$ sudo systemctl restart sshd.service
```

## 1.185 RHEL-10-500300 RHEL 10 must generate audit records for successful and unsuccessful uses of the "execve" system call.

Level: CAT II

Configure RHEL 10 to generate audit records upon successful and unsuccessful
attempts to use the "execve" system call.
Add or update the following file system rules to "/etc/audit/rules.d/audit.rules":
-a always,exit -F arch=b32 -S execve -C uid!=euid -F euid=0 -k execpriv
-a always,exit -F arch=b64 -S execve -C uid!=euid -F euid=0 -k execpriv
-a always,exit -F arch=b32 -S execve -C gid!=egid -F egid=0 -k execpriv
-a always,exit -F arch=b64 -S execve -C gid!=egid -F egid=0 -k execpriv
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.186 RHEL-10-500310 RHEL 10 must generate audit records for successful and unsuccessful uses of the "setxattr", "fsetxattr", "lsetxattr", "removexattr", "fremovexattr", and "lremovexattr" system calls.

Level: CAT II

Configure RHEL 10 to generate audit records upon successful and unsuccessful
attempts to use the "setxattr", "fsetxattr", "lsetxattr", "removexattr", "fremovexattr", and
"lremovexattr" system calls by adding or updating the following lines to
"/etc/audit/rules.d/audit.rules":
-a always,exit -F arch=b32 -S
setxattr,fsetxattr,lsetxattr,removexattr,fremovexattr,lremovexattr -F auid\>=1000 -F
auid!=unset -k perm_mod -a always,exit -F arch=b64 -S
setxattr,fsetxattr,lsetxattr,removexattr,fremovexattr,lremovexattr -F auid\>=1000 -F
auid!=unset -k perm_mod
-a always,exit -F arch=b32 -S
setxattr,fsetxattr,lsetxattr,removexattr,fremovexattr,lremovexattr -F auid=0 -k perm_mod
-a always,exit -F arch=b64 -S
setxattr,fsetxattr,lsetxattr,removexattr,fremovexattr,lremovexattr -F auid=0 -k perm_mod
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.187 RHEL-10-500320 RHEL 10 must generate audit records for successful and unsuccessful uses of "umount" system calls.

Level: CAT II

Configure RHEL 10 to generate audit records upon successful and unsuccessful
attempts to use the "umount" command by adding or updating the following rules in
"/etc/audit/rules.d/audit.rules":
-a always,exit -F path=/usr/bin/umount -F perm=x -F auid\>=1000 -F auid!=unset -k
privileged-mount
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.188 RHEL-10-500330 RHEL 10 must generate audit records for successful and unsuccessful uses of the "chacl" command.

Level: CAT II

Configure RHEL 10 to generate audit records upon successful and unsuccessful
attempts to use the "chacl" command by adding or updating the following rule in
"/etc/audit/rules.d/audit.rules":
-a always,exit -F path=/usr/bin/chacl -F perm=x -F auid\>=1000 -F auid!=unset -k
perm_mod
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.189 RHEL-10-500340 RHEL 10 must generate audit records for successful and unsuccessful uses of the "setfacl" command.

Level: CAT II

Configure RHEL 10 to generate audit records upon successful and unsuccessful
attempts to use the "setfacl" command by adding or updating the following rule in
"/etc/audit/rules.d/audit.rules":
-a always,exit -F path=/usr/bin/setfacl -F perm=x -F auid\>=1000 -F auid!=unset -k
perm_mod
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.190 RHEL-10-500350 RHEL 10 must generate audit records for successful and unsuccessful uses of the "chcon" command.

Level: CAT II

Configure RHEL 10 to generate audit records upon successful and unsuccessful
attempts to use the "chcon" command by adding or updating the following rule in
"/etc/audit/rules.d/audit.rules":
-a always,exit -F path=/usr/bin/chcon -F perm=x -F auid\>=1000 -F auid!=unset -k
perm_mod
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.191 RHEL-10-500360 RHEL 10 must generate audit records for successful and unsuccessful uses of the "semanage" command.

Level: CAT II

Configure RHEL 10 to generate audit records upon successful and unsuccessful
attempts to use the "semanage" command by adding or updating the following rule in
"/etc/audit/rules.d/audit.rules":
-a always,exit -F path=/usr/sbin/semanage -F perm=x -F auid\>=1000 -F auid!=unset -k
privileged-unix-update
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.192 RHEL-10-500370 RHEL 10 must generate audit records for successful and unsuccessful uses of the "setfiles" command.

Level: CAT II

Configure RHEL 10 to generate audit records upon successful and unsuccessful
attempts to use the "setfiles" command by adding or updating the following rule in
"/etc/audit/rules.d/audit.rules":
-a always,exit -F path=/usr/sbin/setfiles -F perm=x -F auid\>=1000 -F auid!=unset -k
privileged-unix-update
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.193 RHEL-10-500380 RHEL 10 must generate audit records for successful and unsuccessful uses of the "setsebool" command.

Level: CAT II

Configure RHEL 10 to generate audit records upon successful and unsuccessful use of
the "setsebool " command by adding or updating the following rules in the
"/etc/audit/rules.d/audit.rules" file:
-a always,exit -F path=/usr/sbin/setsebool -F perm=x -F auid\>=1000 -F auid!=unset -F
key=privileged
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.194 RHEL-10-500390 RHEL 10 must generate audit records for successful and unsuccessful uses of the "truncate", "ftruncate", "creat", "open", "openat", and "open_by_handle_at" system calls.

Level: CAT II

Configure RHEL 10 to generate audit records upon successful and unsuccessful use of
the "truncate", "ftruncate", "creat", "open", "openat", and "open_by_handle_at" system
calls by adding or updating the following rules in the "/etc/audit/rules.d/audit.rules" file:
-a always,exit -F arch=b32 -S truncate,ftruncate,creat,open,openat,open_by_handle_at
-F exit=-EPERM -F auid\>=1000 -F auid!=unset -k perm_access -a always,exit -F
arch=b64 -S truncate,ftruncate,creat,open,openat,open_by_handle_at -F exit=-EPERM
-F auid\>=1000 -F auid!=unset -k perm_access
-a always,exit -F arch=b32 -S truncate,ftruncate,creat,open,openat,open_by_handle_at
-F exit=-EACCES -F auid\>=1000 -F auid!=unset -k perm_access -a always,exit -F
arch=b64 -S truncate,ftruncate,creat,open,openat,open_by_handle_at -F exit=-
EACCES -F auid\>=1000 -F auid!=unset -k perm_access
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.195 RHEL-10-500400 RHEL 10 must generate audit records for successful and unsuccessful uses of the "delete_module" system call.

Level: CAT II

Configure RHEL 10 to generate audit records upon successful and unsuccessful use of
the "delete_module" system call by adding or updating the following rules in the
"/etc/audit/rules.d/audit.rules" file:
-a always,exit -F arch=b32 -S delete_module -F auid\>=1000 -F auid!=unset -k
module_chng -a always,exit -F arch=b64 -S delete_module -F auid\>=1000 -F
auid!=unset -k module_chng
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.196 RHEL-10-500410 RHEL 10 must generate audit records for successful and unsuccessful uses of the "init_module" and "finit_module" system calls.

Level: CAT II

Configure RHEL 10 to generate audit records upon successful and unsuccessful use of
the "init_module" and "finit_module" system calls by adding or updating the following
rules in the "/etc/audit/rules.d/audit.rules" file:
-a always,exit -F arch=b32 -S init_module,finit_module -F auid\>=1000 -F auid!=unset -k
module_chng -a always,exit -F arch=b64 -S init_module,finit_module -F auid\>=1000 -F
auid!=unset -k module_chng
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.197 RHEL-10-500420 RHEL 10 must generate audit records for successful and unsuccessful uses of the "chage" command.

Level: CAT II

Configure RHEL 10 to generate audit records upon successful and unsuccessful
attempts to use the "chage" command by adding or updating the following rule in
"/etc/audit/rules.d/audit.rules":
-a always,exit -F path=/usr/bin/chage -F perm=x -F auid\>=1000 -F auid!=unset -k
privileged-chage
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.198 RHEL-10-500430 RHEL 10 must generate audit records for successful and unsuccessful uses of the "chsh" command.

Level: CAT II

Configure RHEL 10 to generate audit records upon successful and unsuccessful
attempts to use the "chsh" command by adding or updating the following rule in
"/etc/audit/rules.d/audit.rules":
-a always,exit -F path=/usr/bin/chsh -F perm=x -F auid\>=1000 -F auid!=unset -k
priv_cmd
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.199 RHEL-10-500440 RHEL 10 must generate audit records for successful and unsuccessful uses of the "crontab" command.

Level: CAT II

Configure RHEL 10 to generate audit records upon successful and unsuccessful
attempts to use the "crontab" command by adding or updating the following rule in
"/etc/audit/rules.d/audit.rules":
-a always,exit -F path=/usr/bin/crontab -F perm=x -F auid\>=1000 -F auid!=unset -k
privileged-crontab
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.200 RHEL-10-500450 RHEL 10 must generate audit records for successful and unsuccessful uses of the "gpasswd" command.

Level: CAT II

Configure RHEL 10 to generate audit records upon successful and unsuccessful
attempts to use the "gpasswd" command by adding or updating the following rule in
"/etc/audit/rules.d/audit.rules":
-a always,exit -F path=/usr/bin/gpasswd -F perm=x -F auid\>=1000 -F auid!=unset -k
privileged-gpasswd
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.201 RHEL-10-500460 RHEL 10 must generate audit records for successful and unsuccessful uses of the "kmod" command.

Level: CAT II

Configure RHEL 10 to generate audit records upon successful and unsuccessful
attempts to use the "kmod" command by adding or updating the following rule in
"/etc/audit/rules.d/audit.rules":
-a always,exit -F path=/usr/bin/kmod -F perm=x -F auid\>=1000 -F auid!=unset -k
modules
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.202 RHEL-10-500470 RHEL 10 must generate audit records for successful and unsuccessful uses of the "newgrp" command.

Level: CAT II

Configure RHEL 10 to generate audit records upon successful and unsuccessful
attempts to use the "newgrp" command by adding or updating the following rule in
"/etc/audit/rules.d/audit.rules":
-a always,exit -F path=/usr/bin/newgrp -F perm=x -F auid\>=1000 -F auid!=unset -k
priv_cmd
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.203 RHEL-10-500480 RHEL 10 must generate audit records for successful and unsuccessful uses of the "pam_timestamp_check" command.

Level: CAT II

Configure RHEL 10 to generate audit records upon successful and unsuccessful
attempts to use the "pam_timestamp_check" command by adding or updating the
following rule in "/etc/audit/rules.d/audit.rules":
-a always,exit -F path=/usr/sbin/pam_timestamp_check -F perm=x -F auid\>=1000 -F
auid!=unset -k privileged-pam_timestamp_check
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.204 RHEL-10-500490 RHEL 10 must generate audit records for successful and unsuccessful uses of the "passwd" command.

Level: CAT II

Configure RHEL 10 to generate audit records upon successful and unsuccessful
attempts to use the "passwd" command by adding or updating the following rule in
"/etc/audit/rules.d/audit.rules":
-a always,exit -F path=/usr/bin/passwd -F perm=x -F auid\>=1000 -F auid!=unset -k
privileged-passwd
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.205 RHEL-10-500500 RHEL 10 must generate audit records for successful and unsuccessful uses of the "postdrop" command.

Level: CAT II

Configure RHEL 10 to generate audit records upon successful and unsuccessful
attempts to use the "postdrop" command by adding or updating the following rule in
"/etc/audit/rules.d/audit.rules":
-a always,exit -F path=/usr/sbin/postdrop -F perm=x -F auid\>=1000 -F auid!=unset -k
privileged-unix-update
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.206 RHEL-10-500510 RHEL 10 must generate audit records for successful and unsuccessful uses of the "postqueue" command.

Level: CAT II

Configure RHEL 10 to generate audit records upon successful and unsuccessful
attempts to use the "postqueue" command by adding or updating the following rule in
"/etc/audit/rules.d/audit.rules":
-a always,exit -F path=/usr/sbin/postqueue -F perm=x -F auid\>=1000 -F auid!=unset -k
privileged-unix-update
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.207 RHEL-10-500520 RHEL 10 must generate audit records for successful and unsuccessful uses of the ssh-agent command.

Level: CAT II

Configure RHEL 10 to generate audit records upon successful and unsuccessful
attempts to use the "ssh-agent" command by adding or updating the following rule in
"/etc/audit/rules.d/audit.rules":
-a always,exit -F path=/usr/bin/ssh-agent -F perm=x -F auid\>=1000 -F auid!=unset -k
privileged-ssh
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.208 RHEL-10-500530 RHEL 10 must generate audit records for successful and unsuccessful uses of the "ssh-keysign" command.

Level: CAT II

Configure RHEL 10 to generate audit records upon successful and unsuccessful
attempts to use the "ssh-keysign" command by adding or updating the following rule in
"/etc/audit/rules.d/audit.rules":
-a always,exit -F path=/usr/libexec/openssh/ssh-keysign -F perm=x -F auid\>=1000 -F
auid!=unset -k privileged-ssh
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.209 RHEL-10-500540 RHEL 10 must generate audit records for successful and unsuccessful uses of the "su" command.

Level: CAT II

Configure RHEL 10 to generate audit records upon successful and unsuccessful
attempts to use the "su" command by adding or updating the following rule in
"/etc/audit/rules.d/audit.rules":
-a always,exit -F path=/usr/bin/su -F perm=x -F auid\>=1000 -F auid!=unset -k
privileged-priv_change
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.210 RHEL-10-500550 RHEL 10 must generate audit records for successful and unsuccessful uses of the "sudo" command.

Level: CAT II

Configure RHEL 10 to generate audit records upon successful and unsuccessful
attempts to use the "sudo" command by adding or updating the following rule in
"/etc/audit/rules.d/audit.rules":
-a always,exit -F path=/usr/bin/sudo -F perm=x -F auid\>=1000 -F auid!=unset -k
priv_cmd
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.211 RHEL-10-500560 RHEL 10 must generate audit records for successful and unsuccessful uses of the "sudoedit" command.

Level: CAT II

Configure RHEL 10 to generate audit records upon successful and unsuccessful
attempts to use the "sudoedit" command by adding or updating the following rule in
"/etc/audit/rules.d/audit.rules":
-a always,exit -F path=/usr/bin/sudoedit -F perm=x -F auid\>=1000 -F auid!=unset -k
priv_cmd
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.212 RHEL-10-500570 RHEL 10 must generate audit records for successful and unsuccessful uses of the "unix_chkpwd" command.

Level: CAT II

Configure RHEL 10 to generate audit records upon successful and unsuccessful
attempts to use the "unix_chkpwd" command by adding or updating the following rule in
"/etc/audit/rules.d/audit.rules":
-a always,exit -F path=/usr/sbin/unix_chkpwd -F perm=x -F auid\>=1000 -F auid!=unset -
k privileged-unix-update
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.213 RHEL-10-500580 RHEL 10 must generate audit records for successful and unsuccessful uses of the "unix_update" command.

Level: CAT II

Configure RHEL 10 to generate audit records upon successful and unsuccessful
attempts to use the "unix_update" command by adding or updating the following rule in
"/etc/audit/rules.d/audit.rules":
-a always,exit -F path=/usr/sbin/unix_update -F perm=x -F auid\>=1000 -F auid!=unset -
k privileged-unix-update
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.214 RHEL-10-500590 RHEL 10 must generate audit records for successful and unsuccessful uses of the "userhelper" command.

Level: CAT II

Configure RHEL 10 to generate audit records upon successful and unsuccessful
attempts to use the "userhelper" command by adding or updating the following rule in
"/etc/audit/rules.d/audit.rules":
-a always,exit -F path=/usr/sbin/userhelper -F perm=x -F auid\>=1000 -F auid!=unset -k
privileged-unix-update
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.215 RHEL-10-500600 RHEL 10 must generate audit records for successful and unsuccessful uses of the "usermod" command.

Level: CAT II

Configure RHEL 10 to generate audit records upon successful and unsuccessful
attempts to use the "usermod" command by adding or updating the following rule in
"/etc/audit/rules.d/audit.rules":
-a always,exit -F path=/usr/sbin/usermod -F perm=x -F auid\>=1000 -F auid!=unset -k
privileged-usermod
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.216 RHEL-10-500610 RHEL 10 must generate audit records for successful and unsuccessful uses of the "mount" command.

Level: CAT II

Configure RHEL 10 to generate audit records upon successful and unsuccessful
attempts to use the "mount" command by adding or updating the following rule in
"/etc/audit/rules.d/audit.rules":
-a always,exit -F arch=b32 -S mount -F auid\>=1000 -F auid!=unset -k export -a
always,exit -F arch=b64 -S mount -F auid\>=1000 -F auid!=unset -k export
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.217 RHEL-10-500620 RHEL 10 must generate audit records for successful and unsuccessful uses of the "init" command.

Level: CAT II

Configure RHEL 10 to generate audit records upon successful and unsuccessful uses
of the "init" command by adding or updating the following rule in the
"/etc/audit/rules.d/audit.rules" file:
-a always,exit -F path=/usr/sbin/init -F perm=x -F auid\>=1000 -F auid!=unset -k
privileged-init
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.218 RHEL-10-500630 RHEL 10 must generate audit records for successful and unsuccessful uses of the "poweroff" command.

Level: CAT II

Configure RHEL 10 to generate audit records upon successful and unsuccessful uses
of the "poweroff" command by adding or updating the following rule in the
"/etc/audit/rules.d/audit.rules" file:
-a always,exit -F path=/usr/sbin/poweroff -F perm=x -F auid\>=1000 -F auid!=unset -k
privileged-poweroff
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.219 RHEL-10-500640 RHEL 10 must generate audit records for successful and unsuccessful uses of the "reboot" command.

Level: CAT II

Configure RHEL 10 to generate audit records upon successful and unsuccessful uses
of the "reboot" command by adding or updating the following rule in the
"/etc/audit/rules.d/audit.rules" file:
-a always,exit -F path=/usr/sbin/reboot -F perm=x -F auid\>=1000 -F auid!=unset -k
privileged-reboot
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.220 RHEL-10-500650 RHEL 10 must generate audit records for successful and unsuccessful uses of the shutdown command.

Level: CAT II

Configure RHEL 10 to generate audit records upon successful and unsuccessful uses
of the "shutdown" command by adding or updating the following rule in the
"/etc/audit/rules.d/audit.rules" file:
-a always,exit -F path=/usr/sbin/shutdown -F perm=x -F auid\>=1000 -F auid!=unset -k
privileged-shutdown
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.221 RHEL-10-500660 RHEL 10 must generate audit records for successful and unsuccessful uses of the "umount" system call.

Level: CAT II

Configure RHEL 10 to generate audit records upon successful and unsuccessful uses
of the "umount" system call by adding or updating the following rules in
"/etc/audit/audit.rules" and adding the following rules to
"/etc/audit/rules.d/perm_mod.rules" or updating the existing rules in files in the
"/etc/audit/rules.d/" directory:
-a always,exit -F arch=b32 -S umount -F auid\>=1000 -F auid!=unset -k privileged-
umount
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.222 RHEL-10-500670 RHEL 10 must generate audit records for successful and unsuccessful uses of the "umount2" system call.

Level: CAT II

Configure RHEL 10 to generate audit records upon successful and unsuccessful uses
of the "umount2" system call by adding or updating the following rules in a file in
"/etc/audit/rules.d":
-a always,exit -F arch=b32 -S umount2 -F auid\>=1000 -F auid!=unset -k privileged-
umount -a always,exit -F arch=b64 -S umount2 -F auid\>=1000 -F auid!=unset -k
privileged-umount
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.223 RHEL-10-500680 RHEL 10 must generate audit records for all account creations, modifications, disabling, and termination events that affect "/etc/sudoers".

Level: CAT II

Configure RHEL 10 to generate audit records for all account creations, modifications,
disabling, and termination events that affect "/etc/sudoers".
Add or update the following file system rule to "/etc/audit/rules.d/audit.rules":
-a always,exit -F arch=b32 -F path=/etc/sudoers -F perm=wa -F key=logins -a
always,exit -F arch=b64 -F path=/etc/sudoers -F perm=wa -F key=logins
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.224 RHEL-10-500690 RHEL 10 must generate audit records for all account creations, modifications, disabling, and termination events that affect the "/etc/sudoers.d/" directory.

Level: CAT II

Configure RHEL 10 to generate audit records for all account creations, modifications,
disabling, and termination events that affect "/etc/sudoers.d/".
Add or update the following file system rule to "/etc/audit/rules.d/audit.rules":
-a always,exit -F arch=b32 -F path=/etc/sudoers.d/ -F perm=wa -F key=identity -a
always,exit -F arch=b64 -F path=/etc/sudoers.d/ -F perm=wa -F key=identity
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.225 RHEL-10-500700 RHEL 10 must generate audit records for all account creations, modifications, disabling, and termination events that affect "/etc/group".

Level: CAT II

Configure RHEL 10 to generate audit records for all account creations, modifications,
disabling, and termination events that affect "/etc/group".
Add or update the following file system rule to "/etc/audit/rules.d/audit.rules":
-a always,exit -F arch=b32 -F path=/etc/group -F perm=wa -F key=identity -a
always,exit -F arch=b64 -F path=/etc/group -F perm=wa -F key=identity
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.226 RHEL-10-500710 RHEL 10 must generate audit records for all account creations, modifications, disabling, and termination events that affect "/etc/gshadow".

Level: CAT II

Configure RHEL 10 to generate audit records for all account creations, modifications,
disabling, and termination events that affect "/etc/gshadow".
Add or update the following file system rule to "/etc/audit/rules.d/audit.rules":
-a always,exit -F arch=b32 -F path=/etc/gshadow -F perm=wa -F key=identity -a
always,exit -F arch=b64 -F path=/etc/gshadow -F perm=wa -F key=identity
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.227 RHEL-10-500720 RHEL 10 must generate audit records for all account creations, modifications, disabling, and termination events that affect "/etc/opasswd".

Level: CAT II

Configure RHEL 10 to generate audit records for all account creations, modifications,
disabling, and termination events that affect "/etc/security/opasswd".
Add or update the following file system rule to "/etc/audit/rules.d/audit.rules":
-a always,exit -F arch=b32 -F path=/etc/security/opasswd -F perm=wa -F key=identity -a
always,exit -F arch=b64 -F path=(/etc/security/opasswd -F perm=wa -F key=identity
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.228 RHEL-10-500730 RHEL 10 must generate audit records for all account creations, modifications, disabling, and termination events that affect "/etc/passwd".

Level: CAT II

Configure RHEL 10 to generate audit records for all account creations, modifications,
disabling, and termination events that affect "/etc/passwd".
Add or update the following file system rule to "/etc/audit/rules.d/audit.rules":
-a always,exit -F arch=b32 -F path=/etc/passwd -F perm=wa -F key=identity -a
always,exit -F arch=b64 -F path=/etc/passwd -F perm=wa -F key=identity
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.229 RHEL-10-500740 RHEL 10 must generate audit records for all account creations, modifications, disabling, and termination events that affect "/etc/shadow".

Level: CAT II

Configure RHEL 10 to generate audit records for all account creations, modifications,
disabling, and termination events that affect "/etc/shadow".
Add or update the following file system rule to "/etc/audit/rules.d/audit.rules":
-a always,exit -F arch=b32 -F path=/etc/shadow -F perm=wa -F key=identity -a
always,exit -F arch=b64 -F path=/etc/shadow -F perm=wa -F key=identity
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.230 RHEL-10-500750 RHEL 10 must generate audit records for all account creations, modifications, disabling, and termination events that affect "/var/log/faillock".

Level: CAT II

Configure RHEL 10 to generate audit records for all account creations, modifications,
disabling, and termination events that affect "/var/log/faillock".
Add or update the following file system rule to "/etc/audit/rules.d/audit.rules":
-a always,exit -F arch=b32 -F path=/var/log/faillock -F perm=wa -F key=identity -a
always,exit -F arch=b64 -F path=/var/log/faillock -F perm=wa -F key=identity
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.231 RHEL-10-500760 RHEL 10 must generate audit records for all account creations, modifications, disabling, and termination events that affect "/var/log/lastlog".

Level: CAT II

Configure RHEL 10 to generate audit records for all account creations, modifications,
disabling, and termination events that affect "/var/log/lastlog".
Add or update the following file system rule to "/etc/audit/rules.d/audit.rules":
-a always,exit -F arch=b32 -F path=/var/log/lastlog -F perm=wa -F key=logins -a
always,exit -F arch=b64 -F path=/var/log/lastlog -F perm=wa -F key=logins
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.232 RHEL-10-500780 RHEL 10 must generate audit records for all uses of the "chmod", "fchmod", "fchmodat", and "fchmodat2" syscalls.

Level: CAT II

Configure RHEL 10 to generate audit records upon successful and unsuccessful
attempts to use the "chmod", "fchmod", "fchmodat", and "fchmodat2" syscalls.
Add or update the following rules in "/etc/audit/rules.d/audit.rules":
-a always,exit -F arch=b32 -S chmod,fchmod,fchmodat,fchmodat2 -F auid\>=1000 -F
auid!=unset -k perm_mod
-a always,exit -F arch=b64 -S chmod,fchmod,fchmodat,fchmodat2 -F auid\>=1000 -F
auid!=unset -k perm_mod
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.233 RHEL-10-500790 RHEL 10 must generate audit records for all uses of the "chown", "fchown", "fchownat", and "lchown" syscalls.

Level: CAT II

Configure RHEL 10 to generate audit records upon successful/unsuccessful attempts to
use the "chown", "fchown", "fchownat", and "lchown"" syscalls.
Add or update the following rules in "/etc/audit/rules.d/audit.rules":
-a always,exit -F arch=b32 -S chown,fchown,fchownat,lchown -F auid\>=1000 -F
auid!=unset -k perm_mod -a always,exit -F arch=b64 -S chown,fchown,fchownat,lchown
-F auid\>=1000 -F auid!=unset -k perm_mod
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.234 RHEL-10-500810 RHEL 10 must generate audit records for all uses of the "rename", "unlink", "rmdir", "renameat", "renameat2", and "unlinkat" system calls.

Level: CAT II

Configure RHEL 10 to generate an audit event for any successful/unsuccessful use of
the "rename", "unlink", "rmdir", "renameat", "renameat2", and "unlinkat" system calls by
adding or updating the following rules in the "/etc/audit/rules.d/audit.rules" file:
-a always,exit -F arch=b32 -S rename,unlink,rmdir,renameat,renameat2,unlinkat -F
auid\>=1000 -F auid!=unset -k delete -a always,exit -F arch=b64 -S
rename,unlink,rmdir,renameat,renameat2,unlinkat -F auid\>=1000 -F auid!=unset -k
delete
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```

## 1.235 RHEL-10-600000 RHEL 10 must require a boot loader superuser password.

Level: CAT II

Configure RHEL 10 to require a grub bootloader password for the grub superuser
account.
Generate an encrypted grub2 password for the grub superuser account with the
following command:

```text
$ sudo grub2-setpassword
```

Enter password: Confirm password:

## 1.236 RHEL-10-600010 RHEL 10 must require a unique superusers name upon booting into single-user and maintenance modes.

Level: CAT II

Configure RHEL 10 to have a unique username for the grub superuser account.
Edit the "/etc/grub.d/01_users" file and add or modify the following lines with a
nondefault username for the superuser account:
set superusers="\<accountname\>" export superusers
Once the superuser account has been added, update the "grub.cfg" file by regenerating
the GRUB configuration with the following command:

```text
$ sudo grub2-mkconfig -o /boot/grub2/grub.cfg --update-bls-cmdline
```

Reboot the system:

```text
$ sudo reboot
```

## 1.237 RHEL-10-600020 RHEL 10 must not assign an interactive login shell for system accounts.

Level: CAT II

Configure RHEL 10 so that all noninteractive accounts on the system do not have an
interactive shell assigned to them.
If the system account needs a shell assigned for mission operations, document the
need with the ISSO.
Run the following command to disable the interactive shell for a specific noninteractive
user account:
Replace \<user\> with the user that has a login shell.

```text
$ sudo usermod --shell /sbin/nologin <user>
```

Do not perform the steps in this section on the root account. Doing so will cause the
system to become inaccessible.

## 1.238 RHEL-10-600100 RHEL 10 must, for new users or password changes, have a 60-day maximum password lifetime restriction for user account passwords in "/etc/login.defs".

Level: CAT II

Configure RHEL 10 to enforce a 60-day maximum password lifetime.
Add or modify the following line in the "/etc/login.defs" file:
PASS_MAX_DAYS 60

## 1.239 RHEL-10-600110 RHEL 10 must, for user account passwords, have a 60-day maximum password lifetime restriction.

Level: CAT II

Configure RHEL 10 to enforce a 60-day maximum password lifetime restriction on user
account passwords.
Set the 60-day maximum password lifetime restriction with the following command:

```text
$ sudo passwd -x 60 [user]
```

## 1.240 RHEL-10-600120 RHEL 10 must assign a home directory for local interactive user accounts upon creation.

Level: CAT II

Configure RHEL 10 to assign home directories to all new local interactive users by
setting the "CREATE_HOME" parameter in "/etc/login.defs" to "yes" as follows:
CREATE_HOME yes

## 1.241 RHEL-10-600130 RHEL 10 must not allow duplicate user IDs (UIDs) to exist for interactive users.

Level: CAT II

Configure RHEL 10 to not allow duplicate UIDs to exist for interactive users.
Edit the file "/etc/passwd", and provide each interactive user account that has a
duplicate UID with a unique UID.

## 1.242 RHEL-10-600140 RHEL 10 must automatically expire temporary accounts within 72 hours.

Level: CAT II

Configure RHEL 10 to expire temporary accounts after 72 hours with the following
command:

```text
$ sudo chage -E $(date -d +3days +%Y-%m-%d) <temporary_account_name>
```

## 1.243 RHEL-10-600150 RHEL 10 must assign a primary group to all interactive users.

Level: CAT II

Configure RHEL 10 so that all GIDs referenced in "/etc/passwd" are defined in
"/etc/group".
Edit the file "/etc/passwd" and ensure that every user's GID is a valid GID.

## 1.244 RHEL-10-600160 RHEL 10 must disable account identifiers (individuals, groups, roles, and devices) after 35 days of inactivity.

Level: CAT II

Configure RHEL 10 to disable account identifiers after 35 days of inactivity after the
password expiration.
Run the following command to change the configuration for "useradd":

```text
$ sudo useradd -D -f 35
```

A recommendation is 35 days, but a lower value is acceptable.

## 1.245 RHEL-10-600170 RHEL 10 must be configured so that all local interactive user initialization file executable search path statements do not contain statements that will reference a working directory other than user home directories.

Level: CAT II

Configure RHEL 10 so that all local interactive user initialization file executable search
path statements do not contain statements that will reference a working directory other
than user home directories.
Edit the local interactive user initialization files to change any PATH variable statements
that reference directories other than their home directory.
If a local interactive user requires path variables to reference a directory owned by the
application, it must be documented with the ISSO.

## 1.246 RHEL-10-600180 RHEL 10 must assign a home directory to all local interactive users in the "/etc/passwd" file.

Level: CAT II

Configure RHEL 10 interactive users to have a home directory assigned in the
"/etc/passwd" file.
Create and assign home directories to all local interactive users on RHEL 10 that do not
have a home directory assigned.

## 1.247 RHEL-10-600190 RHEL 10 must ensure that all local interactive user home directories defined in the "/etc/passwd" file must exist.

Level: CAT II

Configure RHEL 10 interactive users' home directories to exist on the system.
Create home directories to all local interactive users that do not have a home directory
assigned. Use the following commands to create the user home directory assigned in
"/etc/ passwd":
Note: The example will be for the user "disauser", who has a home directory of
"/home/disauser", a user identifier (UID) of "disauser", and a group identifier (GID) of
"users assigned" in "/etc/passwd".

```text
$ sudo mkdir /home/disauser
$ sudo chown disauser /home/disauser
$ sudo chgrp users /home/disauser
$ sudo chmod 0750 /home/disauser
```

## 1.248 RHEL-10-600200 RHEL 10 must enforce a delay of at least four seconds between login prompts following a failed login attempt.

Level: CAT II

Configure RHEL 10 to enforce a delay of at least four seconds between login prompts
following a failed console login attempt.
Modify the "/etc/login.defs" file to set the "FAIL_DELAY" parameter to "4" or greater:
FAIL_DELAY 4

## 1.249 RHEL-10-600210 RHEL 10 must enforce a 24-hours minimum password lifetime restriction for passwords for new users or password changes in "/etc/login.defs".

Level: CAT II

Configure RHEL 10 to enforce 24 hours as the minimum password lifetime.
Add the following line in "/etc/login.defs" (or modify the line to have the required value):
PASS_MIN_DAYS 1

## 1.250 RHEL-10-600220 RHEL 10 must enforce that passwords be created with a minimum of 15 characters.

Level: CAT II

Configure RHEL 10 to enforce a minimum 15-character password length.
Add or update the following line in the "/etc/security/pwquality.conf" file or a
configuration file in the "/etc/security/pwquality.conf.d/" directory to contain the "minlen"
parameter:
minlen = 15

## 1.251 RHEL-10-600230 RHEL 10 must enforce password complexity by requiring at least one special character to be used.

Level: CAT II

Configure RHEL 10 to enforce password complexity by requiring that at least one
special character be used by setting the "ocredit" option.
Add or update the following line in the "/etc/security/pwquality.conf" file or a
configuration file in the "/etc/security/pwquality.conf.d/" directory to contain the "ocredit"
parameter:
ocredit = -1

## 1.252 RHEL-10-600240 RHEL 10 must enforce password complexity by requiring that at least one lowercase character be used.

Level: CAT II

Configure RHEL 10 to enforce password complexity by requiring that at least one
lowercase character be used by setting the "lcredit" option.
Add or update the following line in the "/etc/security/pwquality.conf" file or a
configuration file in the "/etc/security/pwquality.conf.d/" directory to contain the "lcredit"
parameter:
lcredit = -1

## 1.253 RHEL-10-600250 RHEL 10 must enforce password complexity by requiring that at least one uppercase character be used.

Level: CAT II

Configure RHEL 10 to enforce password complexity by requiring that at least one
uppercase character be used by setting the "ucredit" option.
Add or update the following line in the "/etc/security/pwquality.conf" file or a
configuration file in the "/etc/security/pwquality.conf.d/" directory to contain the "ucredit"
parameter:
ucredit = -1

## 1.254 RHEL-10-600260 RHEL 10 must require the change of at least eight characters when passwords are changed.

Level: CAT II

Configure RHEL 10 to require the change of at least eight of the total number of
characters when passwords are changed by setting the "difok" option.
Add or update the following line in the "/etc/security/pwquality.conf" file or a
configuration file in the "/etc/security/pwquality.conf.d/" directory to contain the "difok"
parameter:
difok = 8

## 1.255 RHEL-10-600270 RHEL 10 must enforce that passwords have a 24 hours/1 day minimum lifetime restriction in "/etc/shadow".

Level: CAT II

Configure RHEL 10 so that noncompliant accounts enforce a 24 hours/1 day minimum
password lifetime:

```text
$ sudo passwd -n 1 [user]
```

## 1.256 RHEL-10-600280 RHEL 10 must require the maximum number of repeating characters of the same character class to be limited to four when passwords are changed.

Level: CAT II

Configure RHEL 10 to require the change of the number of repeating characters of the
same character class when passwords are changed by setting the "maxclassrepeat"
option.
Add or update the following line in the "/etc/security/pwquality.conf" file or a
configuration file in the "/etc/security/pwquality.conf.d/" directory to contain the
"maxclassrepeat" parameter:
maxclassrepeat = 4

## 1.257 RHEL-10-600290 RHEL 10 must require that the maximum number of repeating characters be limited to three when passwords are changed.

Level: CAT II

Configure RHEL 10 to require the change of the number of repeating consecutive
characters when passwords are changed by setting the "maxrepeat" option.
Add or update the following line in the "/etc/security/pwquality.conf" file or a
configuration file in the "/etc/security/pwquality.conf.d/" directory to contain the
"maxrepeat" parameter:
maxrepeat = 3

## 1.258 RHEL-10-600300 RHEL 10 must require the change of at least four character classes when passwords are changed.

Level: CAT II

Configure RHEL 10 to require the change of at least four character classes when
passwords are changed by setting the "minclass" option.
Add or update the following line in the "/etc/security/pwquality.conf" file or a
configuration file in the "/etc/security/pwquality.conf.d/" directory to contain the
"minclass" parameter:
minclass = 4

## 1.259 RHEL-10-600310 RHEL 10 must enforce password complexity by requiring that at least one numeric character be used.

Level: CAT II

Configure RHEL 10 to enforce password complexity by requiring that at least one
numeric character be used by setting the "dcredit" option.
Add or update the following line in the "/etc/security/pwquality.conf" file or a
configuration file in the "/etc/security/pwquality.conf.d/" directory to contain the "dcredit"
parameter:
dcredit = -1

## 1.260 RHEL-10-600320 RHEL 10 must prevent the use of dictionary words for passwords.

Level: CAT II

Configure RHEL 10 to prevent the use of dictionary words for passwords.
Add or update the following line in the "/etc/security/pwquality.conf" file or a
configuration file in the "/etc/security/pwquality.conf.d/" directory to contain the
"dictcheck" parameter:
dictcheck=1

## 1.261 RHEL-10-600400 RHEL 10 must allow only the root account to have unrestricted access to the system.

Level: CAT II

Configure RHEL 10 so that only the "root" account has a UID assignment of "0".
Change the UID of any account on the system, other than "root", that has a UID of "0".
If the account is associated with system commands or applications, the UID should be
changed to one greater than "0" but less than "1000". Otherwise, assign a UID of
greater than "1000" that has not already been assigned.

## 1.262 RHEL-10-600405 RHEL 10 must enforce password complexity rules for the "root" account.

Level: CAT II

Configure RHEL 10 to enforce password complexity on the "root" account.
Add or update the following line in the "/etc/security/pwquality.conf" file or a
configuration file in the "/etc/security/pwquality.conf.d/" directory to contain the
"enforce_for_root" parameter:
enforce_for_root

## 1.263 RHEL-10-600410 RHEL 10 must automatically lock an account when three unsuccessful login attempts occur.

Level: CAT II

Configure RHEL 10 to lock an account when three unsuccessful login attempts occur.
Add/modify the "/etc/security/faillock.conf" file to match the following line:
deny = 3

## 1.264 RHEL-10-600415 RHEL 10 must automatically lock the root account until the root account is released by an administrator when three unsuccessful login attempts occur during a 15-minute time period.

Level: CAT II

Configure RHEL 10 to lock out the "root" account after a number of incorrect login
attempts using "pam_faillock.so".
Enable the feature using the following command:

```text
$ sudo authselect enable-feature with-faillock
```

Edit the "/etc/security/faillock.conf" by uncommenting or adding the following line:
even_deny_root

## 1.265 RHEL-10-600420 RHEL 10 must automatically lock an account when three unsuccessful login attempts occur during a 15-minute time period.

Level: CAT II

Configure RHEL 10 to lock out the "root" account after a number of incorrect login
attempts within 15 minutes using "pam_faillock.so".
Enable the feature using the following command:

```text
$ authselect enable-feature with-faillock
```

Edit the "/etc/security/faillock.conf" file as follows:
fail_interval = 900

## 1.266 RHEL-10-600425 RHEL 10 must maintain an account lock until the locked account is released by an administrator.

Level: CAT II

Configure RHEL 10 to lock an account after three unsuccessful login attempts until
released by an administrator with the following command:

```text
$ authselect enable-feature with-faillock
```

Edit the "/etc/security/faillock.conf" file as follows:
unlock_time = 0

## 1.267 RHEL-10-600430 RHEL 10 must ensure account lockouts persist.

Level: CAT II

Configure RHEL 10 to maintain the contents of the "faillock" directory after a reboot.
Add/modify the "/etc/security/faillock.conf" file to match the following line:
dir = /var/log/faillock

## 1.268 RHEL-10-600450 RHEL 10 must not have unauthorized accounts.

Level: CAT II

Configure RHEL 10 to have no unauthorized local interactive user accounts with the
following command, where \<unauthorized_user\> is the unauthorized account:

```text
$ sudo userdel  <unauthorized_user>
```

## 1.269 RHEL-10-600455 RHEL 10 must not allow blank or null passwords.

Level: CAT II

Configure RHEL 10 to prohibit the use of null passwords.
If PAM is managed with "authselect", use the following command to remove instances
of "nullok":

```text
$ sudo authselect enable-feature without-nullok
```

Otherwise, remove any instances of the "nullok" option in the "/etc/pam.d/password-
auth" and "/etc/pam.d/system-auth" files to prevent logins with empty passwords.
Note: Manual changes to the listed file may be overwritten by the "authselect" program.

## 1.270 RHEL-10-600460 RHEL 10 must not have accounts configured with blank or null passwords.

Level: CAT II

Configure RHEL 10 so that all accounts have a password, or lock the account with the
following commands:
Perform a password reset:

```text
$ sudo passwd [username]
```

To lock an account:

```text
$ sudo passwd -l [username]
```

## 1.271 RHEL-10-600470 RHEL 10 must have a unique group ID (GID) for each group in "/etc/group".

Level: CAT II

Configure RHEL 10 to contain no duplicate GIDs for interactive users.
Edit the file "/etc/group", and provide each group that has a duplicate GID with a unique
GID.

## 1.272 RHEL-10-600475 RHEL 10 must limit the number of concurrent sessions to 10 for all accounts and/or account types.

Level: CAT III

Configure RHEL 10 to limit the number of concurrent sessions to "10" for all accounts
and/or account types.
Add the following line to the top of "/etc/security/limits.conf" or in a ".conf" file defined in
"/etc/security/limits.d/":
• hard maxlogins 10

## 1.273 RHEL-10-600485 RHEL 10 must ensure the password complexity module in the system-auth file is configured for three or fewer retries.

Level: CAT II

Configure RHEL 10 to limit the "pwquality" retry option to "3".
Add or update the following line in the "/etc/security/pwquality.conf" file or a file in the
"/etc/security/pwquality.conf.d/" directory to contain the "retry" parameter:
retry = 3

## 1.274 RHEL-10-600500 RHEL 10 must restrict the use of the "su" command.

Level: CAT II

Configure RHEL 10 to require users to be in the "wheel" group to run the "su"
command.
Edit the configuration file:

```text
$ sudo vi /etc/pam.d/su
```

Add the following lines:
auth required pam_wheel.so use_uid

```text
$ sed '/^[[:space:]]*#[[:space:]]*auth[[:space:]]\+required[[:space:]]\+pam_wheel\.so[[:space:]]\+use_uid$/s/^[[:space:]]*#//' -i /etc/pam.d/su
```

If necessary, create a "wheel" group and add administrative users to the group.

## 1.275 RHEL-10-600510 RHEL 10 must be configured to not bypass password requirements for privilege escalation.

Level: CAT II

Configure RHEL 10 to require users to supply a password for privilege escalation.
Remove any occurrences of " pam_succeed_if " in the "/etc/pam.d/sudo" file.

## 1.276 RHEL-10-600520 RHEL 10 must restrict privilege elevation to authorized personnel.

Level: CAT II

Configure RHEL 10 to restrict privilege elevation to authorized personnel.
Remove the following entries from the "/etc/sudoers" file or configuration file under
"/etc/sudoers.d/":
ALL ALL=(ALL) ALL ALL ALL=(ALL:ALL) ALL

## 1.277 RHEL-10-600530 RHEL 10 must require users to reauthenticate for privilege escalation.

Level: CAT II

Configure RHEL 10 to not allow users to execute privileged actions without
authenticating.
Remove any occurrence of "!authenticate" found in the "/etc/sudoers" file or files in the
"/etc/sudoers.d" directory:

```text
$ sudo sed -i '/\!authenticate/ s/^/# /g' /etc/sudoers /etc/sudoers.d/*
```

## 1.278 RHEL-10-600540 RHEL 10 must require reauthentication when using the "sudo" command.

Level: CAT II

Configure RHEL 10 to reauthenticate "sudo" commands after the specified timeout.
Add the following line to "/etc/sudoers" or a file in "/etc/sudoers.d":
Defaults timestamp_timeout=0

## 1.279 RHEL-10-600550 RHEL 10 must use the invoking user's password for privilege escalation when using "sudo".

Level: CAT II

Configure RHEL 10 to use the invoking user's password for privilege escalation when
using "sudo".
Define the following in the Defaults section of the /etc/sudoers file or a single
configuration file in the /etc/sudoers.d/ directory:
Defaults !targetpw Defaults !rootpw Defaults !runaspw

## 1.280 RHEL-10-600560 RHEL 10 must require users to provide a password for privilege escalation.

Level: CAT I

Configure RHEL 10 to not allow users to execute privileged actions without
authenticating with a password.
Remove any occurrence of "NOPASSWD" found in the "/etc/sudoers" file or files in the
"/etc/sudoers.d" directory:

```text
$ sudo find /etc/sudoers /etc/sudoers.d -type f -exec sed -i '/NOPASSWD/ s/^/# /g' {} \;
```

## 1.281 RHEL-10-600600 RHEL 10 must configure the use of the pam_faillock.so module in the "/etc/pam.d/system-auth" file.

Level: CAT II

Configure RHEL 10 to include the use of the pam_faillock.so module in the
"/etc/pam.d/system-auth" file.
If PAM is managed with authselect, enable the feature with the following command:

```text
$ sudo authselect enable-feature with-faillock
```

Otherwise, add/modify the appropriate sections of the "/etc/pam.d/system-auth" file to
match the following lines:
Note: The "preauth" line must be listed before pam_unix.so.
auth required pam_faillock.so preauth auth required pam_faillock.so authfail account
required pam_faillock.so

## 1.282 RHEL-10-600610 RHEL 10 must configure the use of the pam_faillock.so module in the "/etc/pam.d/password-auth" file.

Level: CAT II

Configure RHEL 10 to include the use of the pam_faillock.so module in the
"/etc/pam.d/password-auth" file. If PAM is managed with "authselect", enable the feature
with the following command:

```text
$ sudo authselect enable-feature with-faillock
```

Otherwise, add/modify the appropriate sections of the "/etc/pam.d/password-auth" file to
match the following lines:
Note: The "preauth" line must be listed before pam_unix.so.
auth required pam_faillock.so preauth auth required pam_faillock.so authfail account
required pam_faillock.so

## 1.283 RHEL-10-600620 RHEL 10 must ensure the password complexity module is enabled in the "password-auth" file.

Level: CAT II

Configure RHEL 10 to use "pwquality" to enforce password complexity rules.
Add the following line to the "/etc/pam.d/password-auth" file (or modify the line to have
the required value):
password required pam_pwquality.so

## 1.284 RHEL-10-600630 RHEL 10 must ensure the password complexity module is enabled in the "system-auth" file.

Level: CAT II

Configure RHEL 10 to use "pwquality" to enforce password complexity rules.
Add the following line to the "/etc/pam.d/system-auth" file (or modify the line to have the
required value):
password required pam_pwquality.so

## 1.285 RHEL-10-600640 RHEL 10 must enable the Pluggable Authentication Module (PAM) interface for SSHD.

Level: CAT I

Configure RHEL 10 SSHD to use the "UsePAM" interface by adding or modifying the
following line in "/etc/ssh/sshd_config" or in a file in "/etc/ssh/sshd_config.d".
UsePAM yes
Restart the SSH daemon with the following command for the settings to take effect:

```text
$ sudo systemctl restart sshd.service
```

## 1.286 RHEL-10-600650 RHEL 10 must ensure that the pam_unix.so module is configured in the password-auth file to use a FIPS 140-3-approved cryptographic hashing algorithm for system authentication.

Level: CAT II

Configure RHEL 10 to use the sha512 cryptographic hashing algorithm for local account
passwords.
Edit/modify the following line in the "/etc/pam.d/password-auth" file to include the
sha512 option for pam_unix.so:
password sufficient pam_unix.so sha512

## 1.287 RHEL-10-600700 RHEL 10 must be configured to use a sufficient number of hashing rounds for the shadow password suite.

Level: CAT II

Configure RHEL 10 to use a sufficient number of hashing rounds for shadow password
suite.
Add or modify the following line in "/etc/pam.d/system-auth" and set "rounds" to 100000:
password sufficient pam_unix.so sha512 rounds=100000

## 1.288 RHEL-10-600710 RHEL 10 must be configured to use a FIPS 140-3-approved cryptographic hashing algorithm for system authentication by ensuring that the pam_unix.so module is configured in the "system-auth" file.

Level: CAT II

Configure RHEL 10 to use a FIPS 140-3-approved cryptographic hashing algorithm for
system authentication in "/etc/pam.d/system-auth" via the "pam_unix.so" module.
Edit/modify the following line in the "/etc/pam.d/system-auth" file to include the sha512
option for pam_unix.so:
password sufficient pam_unix.so sha512

## 1.289 RHEL-10-600720 RHEL 10 must be configured so that password-auth uses a sufficient number of hashing rounds.

Level: CAT II

Configure RHEL 10 to use "100000" hashing rounds for hashing passwords.
Add or modify the following line in "/etc/pam.d/password-auth" and set "rounds" to
"100000":
password sufficient pam_unix.so sha512 rounds=100000

## 1.290 RHEL-10-600730 RHEL 10 must employ FIPS 140-3-approved cryptographic hashing algorithms for all stored passwords.

Level: CAT I

Configure RHEL 10 to employ FIPS 140-3-approved cryptographic hashing algorithms
for all stored passwords.
Lock all interactive user accounts not using SHA-512 hashing until the passwords can
be regenerated with SHA-512.

## 1.291 RHEL-10-600740 RHEL 10 must be configured to use the shadow file to store only encrypted representations of passwords.

Level: CAT I

Configure RHEL 10 to store only SHA512 encrypted representations of passwords.
Add or update the following line in the "/etc/login.defs" file:
ENCRYPT_METHOD SHA512

## 1.292 RHEL-10-600750 RHEL 10 must be configured so that user and group account administration utilities are configured to store only encrypted representations of passwords.

Level: CAT I

Configure RHEL 10 to use the SHA-512 algorithm for password hashing.
Add or change the following line in the "[default]" section of the "/etc/libuser.conf" file:
crypt_style = sha512

## 1.293 RHEL-10-700010 RHEL 10 must display the Standard Mandatory DOD Notice and Consent Banner before granting local or remote access to the system via a Secure Shell (SSH) login.

Level: CAT II

Configure RHEL 10 to display the Standard Mandatory DOD Notice and Consent
Banner before granting access to the system via SSH.
Edit a file in "/etc/ssh/sshd_config.d" to uncomment or add the banner keyword and
configure it to point to a file that will contain the login banner (this file may be named
differently or be in a different location if using a version of SSH that is provided by a
third-party vendor).
An example configuration line is:
Banner /etc/issue

## 1.294 RHEL-10-700020 RHEL 10 must display the Standard Mandatory DOD Notice and Consent Banner before granting local or remote access to the system via a graphical user login.

Level: CAT II

Configure RHEL 10 to display the Standard Mandatory DOD Notice and Consent
Banner before granting access to the system.
Add the following lines to the [org/gnome/login-screen] section of the
"/etc/dconf/db/local.d/01-banner-message":
banner-message-text='You are accessing a U.S. Government (USG) Information
System (IS) that is provided for USG-authorized use only.\nBy using this IS (which
includes any device attached to this IS), you consent to the following conditions:\n-The
USG routinely intercepts and monitors communications on this IS for purposes
including, but not limited to, penetration testing, COMSEC monitoring, network
operations and defense, personnel misconduct (PM), law enforcement (LE), and
counterintelligence (CI) investigations.\n-At any time, the USG may inspect and seize
data stored on this IS.\n-Communications using, or data stored on, this IS are not
private, are subject to routine monitoring, interception, and search, and may be
disclosed or used for any USG-authorized purpose.\n-This IS includes security
measures (e.g., authentication and access controls) to protect USG interests--not for
your personal benefit or privacy.\n-Notwithstanding the above, using this IS does not
constitute consent to PM, LE or CI investigative searching or monitoring of the content
of privileged communications, or work product, related to personal representation or
services by attorneys, psychotherapists, or clergy, and their assistants. Such
communications and work product are private and confidential. See User Agreement for
details. '
Note: The "\n " characters are for formatting only. They will not be displayed on the
graphical interface.
Run the following command to update the database:

```text
$ sudo dconf update
```

## 1.295 RHEL-10-700030 RHEL 10 must prevent a user from overriding the banner-message-enable setting for the graphical user interface.

Level: CAT II

Configure RHEL 10 to prevent a user from overriding the banner setting for graphical
user interfaces.
Create a database to contain the systemwide graphical user login settings (if it does not
already exist) with the following command:

```text
$ sudo vi /etc/dconf/db/local.d/locks/session
```

Add the following setting to prevent nonprivileged users from modifying it:
/org/gnome/login-screen/banner-message-enable
Run the following command to update the database:

```text
$ sudo dconf update
```

## 1.296 RHEL-10-700040 RHEL 10 must display the Standard Mandatory DOD Notice and Consent Banner before granting local or remote access to the system via a command line user login.

Level: CAT II

Configure RHEL 10 to display the Standard Mandatory DOD Notice and Consent
Banner before granting access to the system via command line login.
Edit the "/etc/issue" file to replace the default text with the Standard Mandatory DOD
Notice and Consent Banner. The DOD-required text is:
"You are accessing a U.S. Government (USG) Information System (IS) that is provided
for USG-authorized use only.
By using this IS (which includes any device attached to this IS), you consent to the
following conditions:
-The USG routinely intercepts and monitors communications on this IS for purposes
including, but not limited to, penetration testing, COMSEC monitoring, network
operations and defense, personnel misconduct (PM), law enforcement (LE), and
counterintelligence (CI) investigations.
-At any time, the USG may inspect and seize data stored on this IS.
-Communications using, or data stored on, this IS are not private, are subject to routine
monitoring, interception, and search, and may be disclosed or used for any USG-
authorized purpose.
-This IS includes security measures (e.g., authentication and access controls) to protect
USG interests -- not for your personal benefit or privacy.
-Notwithstanding the above, using this IS does not constitute consent to PM, LE or CI
investigative searching or monitoring of the content of privileged communications, or
work product, related to personal representation or services by attorneys,
psychotherapists, or clergy, and their assistants. Such communications and work
product are private and confidential. See User Agreement for details."

## 1.297 RHEL-10-700100 RHEL 10 must prevent special devices on file systems that are imported via Network File System (NFS).

Level: CAT II

Configure RHEL 10 to prevent special devices on file systems that are imported via
NFS.
Update each NFS mounted file system to use the "nodev" option on file systems that
are being imported via NFS.

## 1.298 RHEL-10-700105 RHEL 10 must prevent code from being executed on file systems that are imported via Network File System (NFS).

Level: CAT II

Configure RHEL 10 to prevent code from being executed on file systems that are
imported via NFS.
Update each NFS mounted file system to use the "noexec" option on file systems that
are being imported via NFS.

## 1.299 RHEL-10-700110 RHEL 10 must prevent files with the "setuid" and "setgid" bit set from being executed on file systems that are imported via Network File System (NFS).

Level: CAT II

Configure RHEL 10 to prevent files with the "setuid" and "setgid" bit set from being
executed on file systems that are imported via NFS.
Update each NFS mounted file system to use the "nosuid" option on file systems that
are being imported via NFS.

## 1.300 RHEL-10-700115 RHEL 10 must be configured so that the Network File System (NFS) is configured to use RPCSEC_GSS.

Level: CAT II

Configure RHEL 10 so that the "/etc/fstab" file "sec" option is defined for each NFS
mounted file system, and the "sec" option does not have the "sys" setting.
Ensure the "sec" option is defined as "krb5p:krb5i:krb5".

## 1.301 RHEL-10-700120 RHEL 10 must mount "/boot" with the "nodev" option.

Level: CAT II

Configure RHEL 10 to mount "/boot" with the "nodev" option.
Modify "/etc/fstab" to use the "nodev" option on the "/boot" directory.
To reload all implicit mount units and update the dependency graph so that new options
will apply correctly at next remount, run the following command:

```text
$ sudo systemctl daemon-reload
```

Use the following command to apply the changes immediately without a reboot:

```text
$ sudo mount -o remount /boot
```

## 1.302 RHEL-10-700125 RHEL 10 must prevent files with the "setuid" and "setgid" bit set from being executed on the "/boot" directory.

Level: CAT II

Configure RHEL 10 to prevent files with the "setuid" and "setgid" bit set from being
executed on the "/boot" directory.
Modify "/etc/fstab" to use the "nosuid" option on the "/boot" directory.
To reload all implicit mount units and update the dependency graph so that new options
will apply correctly at next remount, run the following command:

```text
$ sudo systemctl daemon-reload
```

Use the following command to apply the changes immediately without a reboot:

```text
$ sudo mount -o remount /boot
```

## 1.303 RHEL-10-700130 RHEL 10 must prevent files with the "setuid" and "setgid" bit set from being executed on the "/boot/efi" directory.

Level: CAT II

Configure RHEL 10 to prevent files with the "setuid" and "setgid" bit set from being
executed on the "/boot/efi" directory.
Modify "/etc/fstab" to use the "nosuid" option on the "/boot/efi" directory.
To reload all implicit mount units and update the dependency graph so that new options
will apply correctly at next remount, run the following command:

```text
$ sudo systemctl daemon-reload
```

Use the following command to apply the changes immediately without a reboot:

```text
$ sudo mount -o remount /boot/efi
```

## 1.304 RHEL-10-700135 RHEL 10 must mount "/dev/shm" with the "nodev" option.

Level: CAT II

Configure RHEL 10 to mount "/dev/shm" with the "nodev" option.
Modify "/etc/fstab" to use the "nodev" option on the "/dev/shm" file system.
To reload all implicit mount units and update the dependency graph so that new options
will apply correctly at next remount, run the following command:

```text
$ sudo systemctl daemon-reload
```

Use the following command to apply the changes immediately without a reboot:

```text
$ sudo mount -o remount /dev/shm
```

## 1.305 RHEL-10-700140 RHEL 10 must mount "/dev/shm" with the "noexec" option.

Level: CAT II

Configure RHEL 10 to mount "/dev/shm" with the "noexec" option.
Modify "/etc/fstab" to use the "noexec" option on the "/dev/shm" file system.
To reload all implicit mount units and update the dependency graph so that new options
will apply correctly at next remount, run the following command:

```text
$ sudo systemctl daemon-reload
```

Use the following command to apply the changes immediately without a reboot:

```text
$ sudo mount -o remount /dev/shm
```

## 1.306 RHEL-10-700145 RHEL 10 must mount "/dev/shm" with the "nosuid" option.

Level: CAT II

Configure RHEL 10 to mount "/dev/shm" with the "nosuid" option.
Modify "/etc/fstab" to use the "nosuid" option on the "/dev/shm" file system.
To reload all implicit mount units and update the dependency graph so that new options
will apply correctly at next remount, run the following command:

```text
$ sudo systemctl daemon-reload
```

Use the following command to apply the changes immediately without a reboot:

```text
$ sudo mount -o remount /dev/shm
```

## 1.307 RHEL-10-700150 RHEL 10 must mount "/tmp" with the "nodev" option.

Level: CAT II

Configure RHEL 10 to mount "/tmp" with the "nodev" option.
Modify "/etc/fstab" to use the "nodev" option on the "/tmp" directory.
To reload all implicit mount units and update the dependency graph so that new options
will apply correctly at next remount, run the following command:

```text
$ sudo systemctl daemon-reload
```

Use the following command to apply the changes immediately without a reboot:

```text
$ sudo mount -o remount /tmp
```

## 1.308 RHEL-10-700155 RHEL 10 must mount "/tmp" with the "noexec" option.

Level: CAT II

Configure RHEL 10 to mount "/tmp" with the "noexec" option.
Modify "/etc/fstab" to use the "noexec" option on the "/tmp" directory.
To reload all implicit mount units and update the dependency graph so that new options
will apply correctly at next remount, run the following command:

```text
$ sudo systemctl daemon-reload
```

Use the following command to apply the changes immediately without a reboot:

```text
$ sudo mount -o remount /tmp
```

## 1.309 RHEL-10-700160 RHEL 10 must mount "/tmp" with the "nosuid" option.

Level: CAT II

Configure RHEL 10 to mount "/tmp" with the "nosuid" option.
Modify "/etc/fstab" to use the "nosuid" option on the "/tmp" directory.
To reload all implicit mount units and update the dependency graph so that new options
will apply correctly at next remount, run the following command:

```text
$ sudo systemctl daemon-reload
```

Use the following command to apply the changes immediately without a reboot:

```text
$ sudo mount -o remount /tmp
```

## 1.310 RHEL-10-700165 RHEL 10 must mount "/var" with the "nodev" option.

Level: CAT II

Configure RHEL 10 to mount "/var" with the "nodev" option.
Modify "/etc/fstab" to use the "nodev" option on the "/var" directory.
To reload all implicit mount units and update the dependency graph so that new options
will apply correctly at next remount, run the following command:

```text
$ sudo systemctl daemon-reload
```

Use the following command to apply the changes immediately without a reboot:

```text
$ sudo mount -o remount /var
```

## 1.311 RHEL-10-700170 RHEL 10 must mount "/var/log" with the "nodev" option.

Level: CAT II

Configure RHEL 10 to mount "/var/log" with the "nodev" option.
Modify "/etc/fstab" to use the "nodev" option on the "/var/log" directory.
To reload all implicit mount units and update the dependency graph so that new options
will apply correctly at next remount, run the following command:

```text
$ sudo systemctl daemon-reload
```

Use the following command to apply the changes immediately without a reboot:

```text
$ sudo mount -o remount /var/log
```

## 1.312 RHEL-10-700175 RHEL 10 must mount "/var/log" with the "noexec" option.

Level: CAT II

Configure RHEL 10 to mount "/var/log" with the "noexec" option.
Modify "/etc/fstab" to use the "noexec" option on the "/var/log" directory.
To reload all implicit mount units and update the dependency graph so that new options
will apply correctly at next remount, run the following command:

```text
$ sudo systemctl daemon-reload
```

Use the following command to apply the changes immediately without a reboot:

```text
$ sudo mount -o remount /var/log
```

## 1.313 RHEL-10-700180 RHEL 10 must mount "/var/log" with the "nosuid" option.

Level: CAT II

Configure RHEL 10 to mount "/var/log" with the "nosuid" option.
Modify "/etc/fstab" to use the "nosuid" option on the "/var/log" directory.
To reload all implicit mount units and update the dependency graph so that new options
will apply correctly at next remount, run the following command:

```text
$ sudo systemctl daemon-reload
```

Use the following command to apply the changes immediately without a reboot:

```text
$ sudo mount -o remount /var/log
```

## 1.314 RHEL-10-700185 RHEL 10 must mount "/var/tmp" with the "nodev" option.

Level: CAT II

Configure RHEL 10 to mount "/var/tmp" with the "nodev" option.
Modify "/etc/fstab" to use the "nodev" option on the "/var/tmp" directory.
To reload all implicit mount units and update the dependency graph so that new options
will apply correctly at next remount, run the following command:

```text
$ sudo systemctl daemon-reload
```

Use the following command to apply the changes immediately without a reboot:

```text
$ sudo mount -o remount /var/tmp
```

## 1.315 RHEL-10-700190 RHEL 10 must mount "/var/tmp" with the "noexec" option.

Level: CAT II

Configure RHEL 10 to mount "/var/tmp" with the "noexec" option.
Modify "/etc/fstab" to use the "noexec" option on the "/var/tmp" directory.
To reload all implicit mount units and update the dependency graph so that new options
will apply correctly at next remount, run the following command:

```text
$ sudo systemctl daemon-reload
```

Use the following command to apply the changes immediately without a reboot:

```text
$ sudo mount -o remount /var/tmp
```

## 1.316 RHEL-10-700195 RHEL 10 must mount "/var/tmp" with the "nosuid" option.

Level: CAT II

Configure RHEL 10 to mount "/var/tmp" with the "nosuid" option.
Modify "/etc/fstab" to use the "nosuid" option on the "/var/tmp" directory.
To reload all implicit mount units and update the dependency graph so that new options
will apply correctly at next remount, run the following command:

```text
$ sudo systemctl daemon-reload
```

Use the following command to apply the changes immediately without a reboot:

```text
$ sudo mount -o remount /var/tmp
```

## 1.317 RHEL-10-700200 RHEL 10 must prevent special devices on nonroot local partitions.

Level: CAT II

Configure RHEL 10 so that "/etc/fstab" uses the "nodev" option on all nonroot local
partitions.

## 1.318 RHEL-10-700400 RHEL 10 must enable the SELinux targeted policy.

Level: CAT II

Configure RHEL 10 to use the targeted SELINUX policy.
Edit the file "/etc/selinux/config" and add or modify the following line:
SELINUXTYPE=targeted
A reboot is required for the changes to take effect.

## 1.319 RHEL-10-700410 RHEL 10 must elevate the SELinux context when an administrator calls the sudo command.

Level: CAT II

Configure RHEL 10 to elevate the SELinux context when an administrator calls the sudo
command.
Edit a file in the "/etc/sudoers.d" directory with the following command:

```text
$ sudo visudo -f /etc/sudoers.d/
```

Use the following example to build the file in the "/etc/sudoers.d" directory to allow any
administrator belonging to a designated sudoers admin group to elevate their SELinux
context with the use of the sudo command:
%{designated_group_or_user_name} ALL=(ALL) TYPE=sysadm_t ROLE=sysadm_r
ALL
Remove any configurations that conflict with the above from the following locations:
/etc/sudoers /etc/sudoers.d/

## 1.320 RHEL-10-700420 RHEL 10 must use a Linux Security Module configured to enforce limits on system services.

Level: CAT II

Configure RHEL 10 to enforce correct operation of security functions.
Edit the file "/etc/selinux/config" and add or modify the following line:
SELINUX=enforcing
A reboot is required for the changes to take effect.

## 1.321 RHEL-10-700430 RHEL 10 must configure SELinux context type to allow the use of a nondefault faillock tally directory.

Level: CAT II

Configure RHEL 10 to allow the use of a nondefault faillock tally directory while SELinux
enforces a targeted policy.
Enable the feature using the following command:

```text
$ sudo authselect enable-feature with-faillock
```

Create a nondefault faillock tally directory (if it does not already exist) with the following
example:

```text
$ sudo mkdir /var/log/faillock
```

Add/modify the "/etc/security/faillock.conf" file to match the following line:
dir = /var/log/faillock
Update "/etc/selinux/targeted/contexts/files/file_contexts.local" with "faillog_t" context
type for the nondefault faillock tally directory with the following command:

```text
$ sudo semanage fcontext -a -t faillog_t "/var/log/faillock(/.*)?"
```

Update the context type of the nondefault faillock directory/subdirectories and files with
the following command:

```text
$ sudo restorecon -R -v /var/log/faillock
```

## 1.322 RHEL-10-700500 RHEL 10 must be configured so that Secure Shell (SSH) public host key files have mode "0644" or less permissive.

Level: CAT II

Configure RHEL 10 SSH public host key files to have mode "0644" or less permissive.
Change the mode of public host key files under "/etc/ssh" to "0644" with the following
command:

```text
$ sudo chmod 0644 /etc/ssh/*key.pub
```

Restart the SSH daemon with the following command for the changes to take effect:

```text
$ sudo systemctl restart sshd.service
```

## 1.323 RHEL-10-700510 RHEL 10 must be configured so that the Secure Shell (SSH) daemon does not allow Generic Security Service Application Program Interface (GSSAPI) authentication.

Level: CAT II

Configure RHEL 10 SSH daemons to not allow GSSAPI authentication.
In "/etc/ssh/sshd_config.d", create a drop file that will lexicographically precede 50-
redhat.conf and add the following line:
GSSAPIAuthentication no
Restart the SSH service with the following command for the changes to take effect:

```text
$ sudo systemctl restart sshd.service
```

## 1.324 RHEL-10-700520 RHEL 10 must be configured so that the Secure Shell (SSH) daemon does not allow Kerberos authentication.

Level: CAT II

Configure RHEL 10 SSH daemons to not allow Kerberos authentication.
In "/etc/ssh/sshd_config.d", create a drop file that will lexicographically precede 50-
redhat.conf and add the following line:
KerberosAuthentication no
Restart the SSH service with the following command for the changes to take effect:

```text
$ sudo systemctl restart sshd.service
```

## 1.325 RHEL-10-700530 RHEL 10 must be configured so that the Secure Shell (SSH) daemon does not allow rhosts authentication.

Level: CAT II

Configure RHEL 10 SSH daemons to not allow rhosts authentication.
In "/etc/ssh/sshd_config.d", create a drop file that will lexicographically precede 50-
redhat.conf and add the following line:
IgnoreRhosts yes
Restart the SSH service with the following command for the changes to take effect:

```text
$ sudo systemctl restart sshd.service
```

## 1.326 RHEL-10-700540 RHEL 10 must be configured so that the Secure Shell (SSH) daemon does not allow known hosts authentication.

Level: CAT II

Configure RHEL 10 SSH daemons to not allow known hosts authentication.
In "/etc/ssh/sshd_config.d", create a drop file that will lexicographically precede 50-
redhat.conf and add the following line:
IgnoreUserKnownHosts yes
Restart the SSH service with the following command for the changes to take effect:

```text
$ sudo systemctl restart sshd.service
```

## 1.327 RHEL-10-700550 RHEL 10 must be configured so that the Secure Shell (SSH) daemon disables remote X connections for interactive users.

Level: CAT II

Configure RHEL 10 SSH daemons to not allow X11 forwarding.
In "/etc/ssh/sshd_config.d", create a drop file that will lexicographically precede 50-
redhat.conf and add the following line:
X11forwarding no
Restart the SSH service with the following command for the changes to take effect:

```text
$ sudo systemctl restart sshd.service
```

## 1.328 RHEL-10-700560 RHEL 10 must be configured so that the Secure Shell (SSH) daemon performs strict mode checking of home directory configuration files.

Level: CAT II

Configure RHEL 10 SSH daemons to perform strict mode checking of home directory
configuration files.
In "/etc/ssh/sshd_config.d", create a drop file that will lexicographically precede 50-
redhat.conf and add the following line:
StrictModes yes
Restart the SSH service with the following command for the changes to take effect:

```text
$ sudo systemctl restart sshd.service
```

## 1.329 RHEL-10-700570 RHEL 10 must be configured so that the Secure Shell (SSH) daemon displays the date and time of the last successful account login upon an SSH login.

Level: CAT II

Configure RHEL 10 SSH daemons to provide users with feedback on when account
accesses last occurred.
In "/etc/ssh/sshd_config.d", create a drop file that will lexicographically precede 50-
redhat.conf and add the following line:
PrintLastLog yes
Restart the SSH service with the following command for the changes to take effect:

```text
$ sudo systemctl restart sshd.service
```

## 1.330 RHEL-10-700580 RHEL 10 must be configured so that the Secure Shell (SSH) daemon prevents remote hosts from connecting to the proxy display.

Level: CAT II

Configure RHEL 10 SSH daemons to prevent remote hosts from connecting to the
proxy display.
In "/etc/ssh/sshd_config.d", create a drop file that will lexicographically precede 50-
redhat.conf and add the following line:
X11UseLocalhost yes
Restart the SSH service with the following command for the changes to take effect:

```text
$ sudo systemctl restart sshd.service
```

## 1.331 RHEL-10-700590 RHEL 10 must be configured so that Secure Shell (SSH) server configuration files' permissions are not modified.

Level: CAT II

Configure RHEL 10 so that SSH server configuration files' permissions are not modified.
Run the following commands to restore the correct permissions of OpenSSH server
configuration files:

```text
$ sudo rpm --setugids openssh-server
$ sudo rpm --setperms openssh-server
```

## 1.332 RHEL-10-700600 RHEL 10 must be configured so that SSHD accepts public key authentication.

Level: CAT II

Configure RHEL 10 to accept public key authentication.
In "/etc/ssh/sshd_config.d", create a drop file that will lexicographically precede 50-
redhat.conf and add the following line:
PubkeyAuthentication yes
Restart the SSH daemon with the following command for the settings to take effect:

```text
$ sudo systemctl restart sshd.service
```

## 1.333 RHEL-10-700610 RHEL 10 must be configured so that SSHD does not allow blank passwords.

Level: CAT II

Configure RHEL 10 to prevent SSH users from logging on with blank passwords.
In "/etc/ssh/sshd_config.d", create a drop file that will lexicographically precede 50-
redhat.conf and add the following line:
PermitEmptyPasswords no
Restart the SSH daemon with the following command for the settings to take effect:

```text
$ sudo systemctl restart sshd.service
```

## 1.334 RHEL-10-700620 RHEL 10 must not permit direct logins to the root account using remote access via Secure Shell (SSH).

Level: CAT II

Configure RHEL 10 to prevent SSH users from logging on directly as root.
In "/etc/ssh/sshd_config.d", create a drop-in file that will lexicographically precede 50-
redhat.conf and add the following line:
PermitRootLogin no
Restart the SSH daemon with the following command for the settings to take effect:

```text
$ sudo systemctl restart sshd.service
```

## 1.335 RHEL-10-700630 RHEL 10 must not allow a noncertificate trusted host Secure Shell (SSH) login to the system.

Level: CAT II

Configure RHEL 10 to not allow a noncertificate trusted host SSH login to the system.
In "/etc/ssh/sshd_config.d", create a drop file that will lexicographically precede 50-
redhat.conf and add the following line:
HostbasedAuthentication no
Restart the SSH daemon with the following command for the settings to take effect:

```text
$ sudo systemctl restart sshd.service
```

## 1.336 RHEL-10-700640 RHEL 10 must not allow users to override Secure Shell (SSH) environment variables.

Level: CAT I

Configure RHEL 10 to disable unattended or automatic login via SSH.
In "/etc/ssh/sshd_config.d", create a drop file that will lexicographically precede 50-
redhat.conf and add the following line:
PermitUserEnvironment no
Restart the SSH daemon with the following command for the setting to take effect:

```text
$ sudo systemctl restart sshd.service
```

## 1.337 RHEL-10-700650 RHEL 10 must force a frequent session key renegotiation for Secure Shell (SSH) connections to the server.

Level: CAT I

Configure RHEL 10 to force a frequent session key renegotiation for SSH connections
to the server.
In "/etc/ssh/sshd_config.d", create a drop file that will lexicographically precede 50-
redhat.conf and add the following line:
RekeyLimit 1G 1h
Restart the SSH daemon with the following command for the settings to take effect:

```text
$ sudo systemctl restart sshd.service
```

## 1.338 RHEL-10-700660 RHEL 10 must be configured so that all network connections associated with Secure Shell (SSH) traffic terminate after becoming unresponsive.

Level: CAT II

Configure RHEL 10 to automatically terminate all network connections associated with
SSH traffic at the end of a session or after 10 minutes of inactivity.
In "/etc/ssh/sshd_config.d", create a drop file that will lexicographically precede 50-
redhat.conf and add the following line:
ClientAliveCountMax 1
Restart the SSH daemon with the following command for the changes to take effect:

```text
$ sudo systemctl restart sshd.service
```

## 1.339 RHEL-10-700670 RHEL 10 must forward mail from postmaster to the root account using a postfix alias.

Level: CAT II

Configure RHEL 10 to have a valid email address as an alias for the root account.
Append the following line to "/etc/aliases":
postmaster: root
Run the following command:

```text
$ sudo newaliases
```

## 1.340 RHEL-10-700680 RHEL 10 must not have a "shosts.equiv" file on the system.

Level: CAT II

Configure RHEL 10 to not have a "shosts.equiv" file on the system.
Remove any found "shosts.equiv" files from the system:

```text
$ sudo rm /[path]/[to]/[file]/shosts.equiv
```

## 1.341 RHEL-10-700690 RHEL 10 must not have any ".shosts" files on the system.

Level: CAT II

Configure RHEL 10 to not have any ".shosts" files on the system.
Remove any found ".shosts" files from the system with the following command:

```text
$ sudo rm /[path]/[to]/[file]/.shosts
```

## 1.342 RHEL-10-700700 RHEL 10 must prevent a user from overriding the disabling of the graphical user interface automount function.

Level: CAT II

Configure RHEL 10 so that the GNOME desktop does not allow a user to change the
setting that disables automated mounting of removable media.
Note: The example below is using the database "local" for the system. If the system is
using another database in "/etc/dconf/profile/user", the file should be created under the
appropriate subdirectory.
Update the "/etc/dconf/db/local.d/locks/00-security-settings-lock" file to prevent user
modification:

```text
$ sudo vi /etc/dconf/db/local.d/locks/00-security-settings-lock
```

/org/gnome/desktop/media-handling/automount-open
Update the dconf system databases:

```text
$ sudo dconf update
```

## 1.343 RHEL-10-700710 RHEL 10 must prevent a user from overriding the disabling of the graphical user interface autorun function.

Level: CAT II

Configure RHEL 10 so that the GNOME desktop does not allow a user to change the
setting that disables autorun on removable media.
Note: The example below is using the database "local" for the system. If the system is
using another database in "/etc/dconf/profile/user", the file should be created under the
appropriate subdirectory.
Update the "/etc/dconf/db/local.d/locks/00-security-settings-lock" file to prevent user
modification:

```text
$ sudo vi /etc/dconf/db/local.d/locks/00-security-settings-lock
```

/org/gnome/desktop/media-handling/autorun-never
Update the dconf system databases:

```text
$ sudo dconf update
```

## 1.344 RHEL-10-700720 RHEL 10 must not allow unattended or automatic login via the graphical user interface.

Level: CAT I

Configure RHEL 10 so that the GNOME desktop display manager disables automatic
login.
Update the "/etc/gdm/custom.conf" file to disable automatic login to the GNOME
desktop:

```text
$ sudo vi /etc/gdm/custom.conf
```

[daemon] AutomaticLoginEnable=false

## 1.345 RHEL-10-700730 RHEL 10 must prevent a user from overriding the disabling of the graphical user smart card removal action.

Level: CAT II

Configure RHEL 10 to prevent a user from overriding the disabling of the graphical user
smart card removal action.
Add the following line to "/etc/dconf/db/local.d/locks/00-security-settings-lock" to prevent
user override of the smart card removal action:
/org/gnome/settings-daemon/peripherals/smartcard/removal-action
Update the dconf system databases:

```text
$ sudo dconf update
```

## 1.346 RHEL-10-700740 RHEL 10 must prevent a user from overriding the screensaver lock-enabled setting for the graphical user interface.

Level: CAT II

Configure RHEL 10 to prevent a user from overriding settings for graphical user
interfaces.
Create a database to contain the systemwide screensaver settings (if it does not
already exist) with the following command:
Note: The example below is using the database "local" for the system. If the system is
using another database in "/etc/dconf/profile/user", the file should be created under the
appropriate subdirectory.
Update the "/etc/dconf/db/local.d/locks/session" file to prevent nonprivileged users from
modifying the screensaver lock:

```text
$ sudo vi /etc/dconf/db/local.d/locks/session
```

/org/gnome/desktop/screensaver/lock-enabled
Run the following command to update the database:

```text
$ sudo dconf update
```

## 1.347 RHEL-10-700750 RHEL 10 must automatically lock graphical user sessions after 15 minutes of inactivity.

Level: CAT II

Configure RHEL 10 to initiate a screensaver after a 15-minute period of inactivity for
graphical user interfaces.
Note: The example below is using the database "local" for the system. If the system is
using another database in "/etc/dconf/profile/user", the file should be created under the
appropriate subdirectory.
Update the "/etc/dconf/db/local.d/00-screensaver" file to prevent nonprivileged users
from modifying the screensaver idle-delay setting:

```text
$ sudo vi /etc/dconf/db/local.d/00-screensaver
```

[org/gnome/desktop/session]
Set the lock time out to 900 seconds before the session is considered idle
idle-delay=uint32 900
Update the system databases:

```text
$ sudo dconf update
```

## 1.348 RHEL-10-700760 RHEL 10 must prevent a user from overriding the session idle-delay setting for the graphical user interface.

Level: CAT II

Configure RHEL 10 to prevent a user from overriding settings for graphical user
interfaces.
Note: The example below is using the database "local" for the system. If the system is
using another database in "/etc/dconf/profile/user", the file should be created under the
appropriate subdirectory.
Update the "/etc/dconf/db/local.d/locks/session" file to prevent nonprivileged users from
modifying the idle-delay lock:

```text
$ sudo vi /etc/dconf/db/local.d/locks/session
```

/org/gnome/desktop/session/idle-delay
Run the following command to update the database:

```text
$ sudo dconf update
```

## 1.349 RHEL-10-700770 RHEL 10 must initiate a session lock for graphical user interfaces when the screensaver is activated.

Level: CAT II

Configure RHEL 10 to initiate a session lock for graphical user interfaces when a
screensaver is activated.
Note: The example below is using the database "local" for the system. If the system is
using another database in "/etc/dconf/profile/user", the file should be created under the
appropriate subdirectory.
Create a database to contain the systemwide screensaver settings (if it does not
already exist) with the following command:

```text
$ sudo vi /etc/dconf/db/local.d/00-screensaver
```

[org/gnome/desktop/screensaver] lock-delay=uint32 5
The "uint32" must be included along with the integer key values as shown.
Update the system databases:

```text
$ sudo dconf update
```

## 1.350 RHEL-10-700780 RHEL 10 must prevent a user from overriding the session lock-delay setting for the graphical user interface.

Level: CAT II

Configure RHEL 10 to prevent a user from overriding settings for graphical user
interfaces.
Note: The example below is using the database "local" for the system. If the system is
using another database in "/etc/dconf/profile/user", the file should be created under the
appropriate subdirectory.
Update the "/etc/dconf/db/local.d/locks/session" file to prevent nonprivileged users from
modifying the lock-delay setting:

```text
$ sudo vi /etc/dconf/db/local.d/locks/session
```

/org/gnome/desktop/screensaver/lock-delay
Run the following command to update the database:

```text
$ sudo dconf update
```

## 1.351 RHEL-10-700790 RHEL 10 must conceal, via the session lock, information previously visible on the display with a publicly viewable image.

Level: CAT II

Configure RHEL 10 to prevent a user from overriding the picture-uri setting for graphical
user interfaces.
Note: The example below is using the database "local" for the system. If the system is
using another database in "/etc/dconf/profile/user", the file should be created under the
appropriate subdirectory.
Update the "/etc/dconf/db/local.d/00-security-settings" file to prevent a user from
overriding the "picture-uri" setting:

```text
$ sudo vi /etc/dconf/db/local.d/00-security-settings
```

[org/gnome/desktop/screensaver] picture-uri=''
Update the "/etc/dconf/db/local.d/locks/00-security-settings-lock" file to prevent a user
from modifying the lock applied to the "picture-uri" setting:

```text
$ sudo vi /etc/dconf/db/local.d/locks/00-security-settings-lock
```

/org/gnome/desktop/screensaver/picture-uri
Update the dconf system databases:

```text
$ sudo dconf update
```

## 1.352 RHEL-10-700800 RHEL 10 must ensure effective dconf policy matches the policy keyfiles.

Level: CAT II

Configure RHEL 10 to ensure that the effective dconf policy matches the policy keyfiles.
Update the dconf databases by running the following command:

```text
$ sudo dconf update
```

## 1.353 RHEL-10-700810 RHEL 10 must prevent a user from overriding the disable-restart-buttons setting for the graphical user interface.

Level: CAT II

Configure RHEL 10 to prevent a user from overriding the disable-restart-buttons setting
for graphical user interfaces.
Note: The example below is using the database "local" for the system. If the system is
using another database in "/etc/dconf/profile/user", the file should be created under the
appropriate subdirectory.
Update the "/etc/dconf/db/local.d/locks/session" file to prevent nonprivileged users from
modifying the disable-restart-buttons setting:

```text
$ sudo vi /etc/dconf/db/local.d/locks/session
```

/org/gnome/login-screen/disable-restart-buttons
Run the following command to update the database:

```text
$ sudo dconf update
```

## 1.354 RHEL-10-700820 RHEL 10 must prevent a user from overriding the Ctrl-Alt-Del sequence settings for the graphical user interface.

Level: CAT II

Configure RHEL 10 to disallow the user changing the Ctrl-Alt-Del sequence in the
GNOME desktop.
Note: The example below is using the database "local" for the system. If the system is
using another database in "/etc/dconf/profile/user", the file should be created under the
appropriate subdirectory.
Update the "/etc/dconf/db/local.d/locks/session" file to prevent nonprivileged users from
modifying the Ctrl-Alt-Del setting:

```text
$ sudo vi /etc/dconf/db/local.d/locks/session
```

/org/gnome/settings-daemon/plugins/media-keys/logout
Run the following command to update the database:

```text
$ sudo dconf update
```

## 1.355 RHEL-10-700830 RHEL 10 must disable the ability of a user to accidentally press Ctrl-Alt-Del and cause a system to shut down or reboot.

Level: CAT II

Configure RHEL 10 to ignore the Ctrl-Alt-Del sequence in the GNOME desktop.
Note: The example below is using the database "local" for the system. If the system is
using another database in "/etc/dconf/profile/user", the file should be created under the
appropriate subdirectory.
Update the "/etc/dconf/db/local.d/00-media-keys" file to set the media-keys logout
setting as an empty string array:

```text
$ sudo vi /etc/dconf/db/local.d/00-media-keys
```

[org/gnome/settings-daemon/plugins/media-keys] logout=@as []
Run the following command to update the database:

```text
$ sudo dconf update
```

## 1.356 RHEL-10-700840 RHEL 10 must disable the user list at login for graphical user interfaces.

Level: CAT II

Configure RHEL 10 to disable the user list at login for graphical user interfaces.
Note: The example below is using the database "local" for the system. If the system is
using another database in "/etc/dconf/profile/user", the file should be created under the
appropriate subdirectory.
Create a database to contain the systemwide screensaver settings (if it does not
already exist) with the following command:

```text
$ sudo vi /etc/dconf/db/local.d/02-login-screen
```

[org/gnome/login-screen] disable-user-list=true
Update the system databases:

```text
$ sudo dconf update
```

## 1.357 RHEL-10-700850 RHEL 10 must be configured to disable USB mass storage.

Level: CAT II

Configure RHEL 10 to prevent the usb-storage kernel module from being loaded.
Add the following lines to the file "/etc/modprobe.d/usb-storage.conf" (or create "usb-
storage.conf" if it does not exist):

```text
$ sudo vi /etc/modprobe.d/usb-storage.conf
```

install usb-storage /bin/false blacklist usb-storage

## 1.358 RHEL-10-700860 RHEL 10 must disable Bluetooth.

Level: CAT II

Configure RHEL 10 to disable the Bluetooth adapter when not in use.
Add the following lines to the file "/etc/modprobe.d/bluetooth.conf" (or create
"bluetooth.conf" if it does not exist):

```text
$ sudo vi /etc/modprobe.d/bluetooth.conf
```

install bluetooth /bin/false blacklist bluetooth
Reboot the system for the settings to take effect.

## 1.359 RHEL-10-700870 RHEL 10 must disable wireless network adapters.

Level: CAT II

Configure RHEL 10 to disable all wireless network interfaces with the following
command:

```text
$ nmcli radio all off
```

## 1.360 RHEL-10-700880 RHEL 10 must disable the graphical user interface automounter unless required.

Level: CAT II

Configure RHEL 10 GNOME to disable automated mount of removable media.
Note: The example below is using the database "local" for the system. If the system is
using another database in "/etc/dconf/profile/user", the file should be created under the
appropriate subdirectory.
Update the "/etc/dconf/db/local.d/00-security-settings" database file with the following
lines:

```text
$ sudo vi /etc/dconf/db/local.d/00-security-settings
```

[org/gnome/desktop/media-handling] automount-open=false
Update the dconf system databases:

```text
$ sudo dconf update
```

## 1.361 RHEL-10-700890 RHEL 10 must disable the graphical user interface autorunner unless required.

Level: CAT III

Configure RHEL 10 GNOME to disable autorunning of removable media.
Note: The example below is using the database "local" for the system. If the system is
using another database in "/etc/dconf/profile/user", the file should be created under the
appropriate subdirectory.
Update the "/etc/dconf/db/local.d/00-security-settings" database to disable the GUI
autorun function:

```text
$ sudo vi /etc/dconf/db/local.d/00-security-settings
```

[org/gnome/desktop/media-handling] autorun-never=true
Update the dconf system databases:

```text
$ sudo dconf update
```

## 1.362 RHEL-10-700900 RHEL 10 must implement nonexecutable data to protect its memory from unauthorized code execution.

Level: CAT II

Configure RHEL 10 to implement nonexecutable data to protect its memory from
unauthorized code execution.
Update the GRUB 2 bootloader configuration.
Run the following command:

```text
$ sudo grubby --update-kernel=ALL --remove-args=noexec
```

## 1.363 RHEL-10-700920 RHEL 10 must automatically exit interactive command shell user sessions after 15 minutes of inactivity.

Level: CAT II

Configure RHEL 10 to exit interactive command shell user sessions after 15 minutes of
inactivity.
Add or edit the following line in "/etc/profile.d/tmout.sh":
#!/bin/bash
declare -xr TMOUT=600

## 1.364 RHEL-10-700930 RHEL 10 must be configured with a timeout interval for the Secure Shell (SSH) daemon.

Level: CAT II

Configure RHEL 10 to automatically terminate all network connections associated with
SSH traffic at the end of a session or after 10 minutes of inactivity.
Note: This setting must be applied in conjunction with RHEL-10-700660 to function
correctly.
In "/etc/ssh/sshd_config.d", create a drop file that will lexicographically precede 50-
redhat.conf and add the following line:
ClientAliveInterval 600
Restart the SSH daemon with the following command for the changes to take effect:

```text
$ sudo systemctl restart sshd.service
```

## 1.365 RHEL-10-700940 RHEL 10 must not default to the graphical display manager unless approved.

Level: CAT II

Configure RHEL 10 to boot to the command line by setting the default target to "multi-
user" with the following command:

```text
$ sudo systemctl set-default multi-user.target
```

## 1.366 RHEL-10-700950 RHEL 10 must disable the systemd Ctrl-Alt-Delete burst key sequence.

Level: CAT I

Configure RHEL 10 to disable the "CtrlAltDelBurstAction".
Update the "/etc/systemd/system.conf" configuration file as follows:

```text
$ sudo vi /etc/systemd/system.conf
```

CtrlAltDelBurstAction=none
Reload the daemon for this change to take effect:

```text
$ sudo systemctl daemon-reload
```

## 1.367 RHEL-10-700960 RHEL 10 must disable the x86 Ctrl-Alt-Delete key sequence.

Level: CAT I

Configure RHEL 10 to disable the "ctrl-alt-del.target" with the following command:

```text
$ sudo systemctl disable --now ctrl-alt-del.target
$ sudo systemctl mask --now ctrl-alt-del.target
```

## 1.368 RHEL-10-700970 RHEL 10 must disable the debug-shell systemd service.

Level: CAT II

Configure RHEL 10 to mask the debug-shell systemd service with the following
command:

```text
$ sudo systemctl disable --now debug-shell.service
$ sudo systemctl mask --now debug-shell.service
```

## 1.369 RHEL-10-700980 RHEL 10 must disable the ability of systemd to spawn an interactive boot process.

Level: CAT II

Configure RHEL 10 so that the current GRUB 2 configuration disables the ability of
systemd to spawn an interactive boot process with the following command:

```text
$ sudo grubby --update-kernel=ALL --remove-args="systemd.confirm_spawn"
```

## 1.370 RHEL-10-700990 RHEL 10 must disable virtual system calls.

Level: CAT II

Configure RHEL 10 to disable virtual system calls with the following command:

```text
$ sudo grubby --update-kernel=ALL --args="vsyscall=none"
```

## 1.371 RHEL-10-701000 RHEL 10 must clear the page allocator to prevent use-after-free attacks.

Level: CAT II

Configure RHEL 10 to enable page poisoning with the following commands:

```text
$ sudo grubby --update-kernel=ALL --args="page_poison=1"
```

## 1.372 RHEL-10-701010 RHEL 10 must clear memory when it is freed to prevent use-after-free attacks.

Level: CAT II

Configure RHEL 10 to enable "init_on_free" with the following command:

```text
$ sudo grubby --update-kernel=ALL --args="init_on_free=1"
```

## 1.373 RHEL-10-701020 RHEL 10 must enable mitigations against processor-based vulnerabilities.

Level: CAT II

Configure RHEL 10 to enable kernel page-table isolation with the following command:

```text
$ sudo grubby --update-kernel=ALL --args="pti=on"
```

## 1.374 RHEL-10-701030 RHEL 10 must restrict access to the kernel message buffer.

Level: CAT II

Configure RHEL 10 to restrict access to the kernel message buffer.
Create a drop-in if it does not already exist:

```text
$ sudo vi /etc/sysctl.d/99-dmesg_restrict.conf
```

Add the following to the file:
kernel.dmesg_restrict = 1
Reload settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.375 RHEL-10-701040 RHEL 10 must prevent kernel profiling by nonprivileged users.

Level: CAT II

Configure RHEL 10 to prevent kernel profiling by nonprivileged users.
Create a drop-in if it does not already exist:

```text
$ sudo vi /etc/sysctl.d/99-kernel_perf_event_paranoid.conf
```

Add the following to the file:
kernel.perf_event_paranoid = 2
Reload settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.376 RHEL-10-701050 RHEL 10 must prevent the loading of a new kernel for later execution.

Level: CAT I

Configure RHEL 10 to disable kernel image loading.
Create a drop-in if it does not already exist:

```text
$ sudo vi /etc/sysctl.d/99-kernel_kexec_load_disabled.conf
```

Add the following to the file:
kernel.kexec_load_disabled = 1
Reload settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.377 RHEL-10-701060 RHEL 10 must restrict exposed kernel pointer address access.

Level: CAT II

Configure RHEL 10 to restrict exposed kernel pointer address access.
Create a drop-in if it does not already exist:

```text
$ sudo vi /etc/sysctl.d/99-kernel_kptr_restrict.conf
```

Add the following to the file:
kernel.kptr_restrict = 1
Reload settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.378 RHEL-10-701070 RHEL 10 must enable kernel parameters to enforce discretionary access control (DAC) on hardlinks.

Level: CAT II

Configure RHEL 10 to enable DAC on hardlinks.
Create a drop-in if it does not already exist:

```text
$ sudo vi /etc/sysctl.d/99-fs_protected_hardlinks.conf
```

Add the following to the file:
fs.protected_hardlinks = 1
Reload settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.379 RHEL-10-701080 RHEL 10 must enable kernel parameters to enforce discretionary access control (DAC) on symlinks.

Level: CAT II

Configure RHEL 10 to enable DAC on symlinks with the following:
Create a drop-in if it does not already exist:

```text
$ sudo vi /etc/sysctl.d/99-fs_protected_symlinks.conf
```

Add the following to the file:
fs.protected_symlinks = 1
Reload settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.380 RHEL-10-701090 RHEL 10 must disable the "kernel.core_pattern".

Level: CAT II

Configure RHEL 10 to disable storing core dumps.
Create a drop-in if it does not already exist:

```text
$ sudo vi /etc/sysctl.d/99-kernel_core_pattern.conf
```

Add the following to the file:
kernel.core_pattern = |/bin/false
Reload settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.381 RHEL-10-701100 RHEL 10 must be configured to disable the Controller Area Network (CAN) kernel module.

Level: CAT II

Configure RHEL 10 to disable the ability to load the CAN kernel module.
Create a drop-in if it does not already exist:

```text
$ sudo vi /etc/modprobe.d/can.conf
```

Add the following lines to the file:
install can /bin/false blacklist can

## 1.382 RHEL-10-701110 RHEL 10 must disable the Stream Control Transmission Protocol (SCTP) kernel module.

Level: CAT II

Configure RHEL 10 to disable the ability to load the sctp kernel module.
Create a drop-in if it does not already exist:

```text
$ sudo vi /etc/modprobe.d/sctp.conf
```

Add the following lines to the file:
install sctp /bin/false blacklist sctp

## 1.383 RHEL-10-701120 RHEL 10 must disable the Transparent Inter Process Communication (TIPC) kernel module.

Level: CAT II

Configure RHEL 10 to disable the ability to load the tipc kernel module.
Create a drop-in if it does not already exist:

```text
$ sudo vi /etc/modprobe.d/tipc.conf
```

Add the following lines to the file:
install tipc /bin/false blacklist tipc

## 1.384 RHEL-10-701130 RHEL 10 must implement address space layout randomization (ASLR) to protect its memory from unauthorized code execution.

Level: CAT II

Configure RHEL 10 to implement ASLR.
Create the drop-in if it does not already exist:

```text
$ sudo vi /etc/sysctl.d/99-kernel_randomize_va_space.conf
```

Add the following line to the file:
kernel.randomize_va_space = 2
Reload settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.385 RHEL-10-701140 RHEL 10 must restrict usage of ptrace to descendant processes.

Level: CAT II

Configure RHEL 10 to restrict the usage of ptrace to descendant processes.
Create the drop-in if it does not already exist:

```text
$ sudo vi /etc/sysctl.d/99-kernel_yama.ptrace_scope.conf
```

Add the following line to the file:
kernel.yama.ptrace_scope = 1
Reload settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.386 RHEL-10-701150 RHEL 10 must disable core dump backtraces.

Level: CAT II

Configure RHEL 10 to disable core dump backtraces.
Create or edit the setting in a drop-in configuration file:

```text
$ sudo vi /etc/systemd/coredump.conf:
```

Add the following line:
ProcessSizeMax=0

## 1.387 RHEL-10-701160 RHEL 10 must disable storing core dumps.

Level: CAT II

Configure RHEL 10 to disable storing core dumps for all users.
Create or edit the setting in a drop-in configuration file:

```text
$ sudo vi /etc/systemd/coredump.conf
```

Add the following line:
Storage=none

## 1.388 RHEL-10-701170 RHEL 10 must disable core dumps for all users.

Level: CAT II

Configure RHEL 10 to disable core dumps for all users.
Create or edit the setting in a drop-in configuration file:

```text
$ sudo vi /etc/security/limits.d/core_dumps.conf
```

Add the following line:
• hard core 0
Remove any entries for users or groups with a value set to anything other than "0".

## 1.389 RHEL-10-701180 RHEL 10 must disable acquiring, saving, and processing core dumps.

Level: CAT II

Configure RHEL 10 to disable the systemd-coredump.socket with the following
command:

```text
$ sudo systemctl mask --now systemd-coredump.socket
```

Created symlink /etc/systemd/system/systemd-coredump.socket -\> /dev/null
Reload the daemon for this change to take effect.

```text
$ sudo systemctl daemon-reload
```

## 1.390 RHEL-10-701190 RHEL 10 must implement nonexecutable data to protect its memory from unauthorized code execution.

Level: CAT II

Configure RHEL 10 to enable ExecShield.
If "/proc/cpuinfo" shows that one or more processors do not enable ExecShield (lack the
"nx" feature flag), verify the NX/XD feature is not disabled in the BIOS or UEFI. If it is
disabled, enable it.
If the "noexec" option is present on the kernel command line, update the GRUB 2
bootloader configuration to remove it by running the following command:

```text
$ sudo grubby --update-kernel=ALL --remove-args=noexec
```

## 1.391 RHEL-10-701200 RHEL 10 must disable the kdump service.

Level: CAT II

Configure RHEL 10 to disable and mask the kdump service.
To disable the kdump service, run the following command:

```text
$ sudo systemctl disable --now kdump
```

Removed '/etc/systemd/system/multi-user.target.wants/kdump.service'.
To mask the kdump service, run the following command:

```text
$ sudo systemctl mask --now kdump
```

Created symlink '/etc/systemd/system/kdump.service' ? '/dev/null'.

## 1.392 RHEL-10-701210 RHEL 10 must disable file system automount function unless required.

Level: CAT II

Configure RHEL 10 to disable the ability to automount devices.
The "autofs" service can be disabled with the following command:

```text
$ sudo systemctl mask --now autofs.service
```

## 1.393 RHEL-10-701220 RHEL 10 must enable certificate-based smart card authentication.

Level: CAT II

Configure RHEL 10 to enable certificate-based smart card authentication.
Edit the file "/etc/sssd/sssd.conf" or a configuration file in "/etc/sssd/conf.d" and add or
edit the following line:
pam_cert_auth = True

## 1.394 RHEL-10-701230 RHEL 10 must implement certificate status checking for multifactor authentication.

Level: CAT II

Configure RHEL 10 to implement certificate status checking for multifactor
authentication.
Review the "/etc/sssd/conf.d/certificate_verification.conf" file to determine if the system
is configured to prevent OCSP or certificate verification.
Add the following line to the [sssd] section of the
"/etc/sssd/conf.d/certificate_verification.conf" file:
certificate_verification = ocsp_dgst=sha512
Set the correct ownership and permissions on the
"/etc/sssd/conf.d/certificate_verification.conf" file by running these commands:

```text
$ sudo chown root:root "/etc/sssd/conf.d/certificate_verification.conf"
$ sudo chmod 600 "/etc/sssd/conf.d/certificate_verification.conf"
```

Restart the "sssd" service with the following command for the changes to take effect:

```text
$ sudo systemctl restart sssd.service
```

## 1.395 RHEL-10-701240 RHEL 10 must, for PKI-based authentication, enforce authorized access to the corresponding private key.

Level: CAT II

Configure RHEL 10, for PKI-based authentication, enforces authorized access to the
corresponding private key.
Create a new private and public key pair that uses a passcode with the following
command:

```text
$ sudo ssh-keygen -N [passphrase]
```

## 1.396 RHEL-10-701250 RHEL 10 must require authentication to access emergency mode.

Level: CAT II

Configure RHEL 10 to require authentication for emergency mode.
Create a directory for supplementary configuration files:

```text
$ sudo mkdir /etc/systemd/system/emergency.service.d/
```

Copy the original "emergency.service" file to the new directory with:

```text
$ sudo cp  /usr/lib/systemd/system/emergency.service /etc/systemd/system/emergency.service.d/emergency.service.conf
```

Open the new file:

```text
$ sudo vi /etc/systemd/system/emergency.service.d/emergency.service.conf
```

Add or modify the following line in the new file:
ExecStart=-/usr/lib/systemd/systemd-sulogin-shell emergency
Comment out or remove the ExecStart and ExecStartPre lines in
"/usr/lib/systemd/system/emergency.service" as they can only exist in one location.
Apply changes to unit files without rebooting the system:

```text
$ sudo systemctl daemon-reload
```

## 1.397 RHEL-10-701260 RHEL 10 must require authentication to access single-user mode.

Level: CAT II

Configure RHEL 10 to require authentication for single-user mode.
Create a directory for supplementary configuration files:

```text
$ sudo mkdir /etc/systemd/system/rescue.service.d/
```

Copy the original "rescue.service" file to the new directory with:

```text
$ sudo cp  /usr/lib/systemd/system/rescue.service /etc/systemd/system/rescue.service.d/rescue.service.conf
```

Open the new file:

```text
$ sudo vi /etc/systemd/system/rescue.service.d/rescue.service.conf
```

Add or modify the following line in the new file:
ExecStart=-/usr/lib/systemd/systemd-sulogin-shell rescue
Comment out or remove the "ExecStart" and "ExecStartPre" lines in
"/usr/lib/systemd/system/rescue.service" as they can only exist in one location.
Apply changes to unit files without rebooting the system:

```text
$ sudo systemctl daemon-reload
```

## 1.398 RHEL-10-701270 RHEL 10 must, for PKI-based authentication, validate certificates by constructing a certification path (which includes status information) to an accepted trust anchor.

Level: CAT II

Configure RHEL 10, for PKI-based authentication, to validate certificates by
constructing a certification path (which includes status information) to an accepted trust
anchor.
Obtain a valid copy of the DOD root CA file from the PKI CA certificate bundle from
cyber.mil and copy the DoD_PKE_CA_chain.pem into the following file:
/etc/sssd/pki/sssd_auth_ca_db.pem

## 1.399 RHEL-10-701280 RHEL 10 must map the authenticated identity to the user or group account for public key infrastructure (PKI)-based authentication.

Level: CAT II

Configure RHEL 10 to map the authenticated identity to the user or group account by
adding or modifying the certmap section of the "/etc/sssd/sssd.conf" file based on the
following example:
[certmap/testing.test/rule_name] matchrule = .*EDIPI@mil maprule =
(userCertificate;binary={cert!bin}) domains = testing.test
Restart the "sssd" service with the following command for the changes to take effect:

```text
$ sudo systemctl restart sssd.service
```

## 1.400 RHEL-10-701290 RHEL 10 must prohibit the use of cached authenticators after one day.

Level: CAT II

Configure RHEL 10 SSSD to prohibit the use of cached authentications after one day.
Edit the file "/etc/sssd/sssd.conf" or a configuration file in "/etc/sssd/conf.d" and add or
edit the following line just below the line [pam]:
offline_credentials_expiration = 1
Restart the "sssd" service with the following command for the changes to take effect:

```text
$ sudo systemctl restart sssd.service
```

## 1.401 RHEL-10-800000 RHEL 10 must control remote access methods.

Level: CAT II

Configure RHEL 10 to allow approved settings and/or running services to comply with
the PPSM CLSA for the site or program and the PPSM CAL.
To open a port for a service, configure "firewalld" using the following command:

```text
$ sudo firewall-cmd --permanent --add-port=port_number/tcp
```

or

```text
$ sudo firewall-cmd --permanent --add-service=service_name
```

## 1.402 RHEL-10-800010 RHEL 10 must be configured to prohibit or restrict the use of functions, ports, protocols, and/or services, as defined in the Ports, Protocols, and Services Management (PPSM) Category Assignments List (CAL) and vulnerability assessments.

Level: CAT II

Configure RHEL 10 to prohibit or restrict the use of functions, ports, protocols, and/or
services as defined in the PPSM CAL and vulnerability assessments.
Update the host's firewall settings and/or running services to comply with the PPSM
CLSA for the site or program and the PPSM CAL.
Run the following command to load the newly created rule(s):

```text
$ sudo firewall-cmd --reload
```

## 1.403 RHEL-10-800020 RHEL 10 must enforce that network interfaces not be in promiscuous mode.

Level: CAT II

Configure RHEL 10 network interfaces to turn off promiscuous mode unless approved
by the ISSO and documented.
Set the promiscuous mode of an interface to "off" with the following command:

```text
$ sudo ip link set dev <devicename> multicast off promisc off
```

## 1.404 RHEL-10-800030 RHEL 10 must disable access to the network bpf system call from nonprivileged processes.

Level: CAT II

Configure RHEL 10 to prevent privilege escalation through the kernel by disabling
access to the bpf system call.
Create the drop-in file if it does not already exist:

```text
$ sudo vi /etc/sysctl.d/99-kernel_unprivileged_bpf_disabled
```

Add the following line to the file:
kernel.unprivileged_bpf_disabled = 1
Reload settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.405 RHEL-10-800040 RHEL 10 must securely compare internal information system clocks at least every 24 hours.

Level: CAT II

Configure RHEL 10 to securely compare internal information system clocks at least
every 24 hours with an NTP server by adding/modifying the following line in the
"/etc/chrony.conf" file:
server [ntp.server.name] iburst maxpoll 16

## 1.406 RHEL-10-800050 RHEL 10 must enable hardening for the Berkeley Packet Filter (BPF) just-in-time compiler.

Level: CAT II

Configure RHEL 10 to enable hardening for the BPF JIT compiler.
Create the drop-in file if it does not already exist:

```text
$ sudo vi /etc/sysctl.d/99-net_core-bpf_jit_harden.conf
```

Add the following line to the file:
net.core.bpf_jit_harden = 2
Reload settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.407 RHEL-10-800060 RHEL 10 must have at least two name servers configured for systems using Domain Name Server (DNS) resolution.

Level: CAT II

Configure RHEL 10 to use two or more name servers for DNS resolution based on the
DNS mode of the system.
If the NetworkManager DNS mode is set to "none", add the following lines to
"/etc/resolv.conf":
nameserver [name server 1] nameserver [name server 2]
Replace [name server 1] and [name server 2] with the IPs of two different DNS
resolvers.
If the NetworkManager DNS mode is set to "default", add two DNS servers to a
NetworkManager connection using the following command:

```text
$ nmcli connection modify [connection name] ipv4.dns [name server 1],[name server 2]
```

Replace [name server 1] and [name server 2] with the IPs of two different DNS
resolvers.
Replace [connection name] with a valid NetworkManager connection name on the
system.
Replace ipv4 with ipv6 if IPv6 DNS servers are used.

## 1.408 RHEL-10-800070 RHEL 10 must not have unauthorized IP tunnels configured.

Level: CAT II

Configure RHEL 10 to not have unauthorized IP tunnels configured.
Remove all unapproved tunnels from the system, or document them with the ISSO.

## 1.409 RHEL-10-800080 RHEL 10 must be configured to use Transmission Control Protocol (TCP) syncookies.

Level: CAT II

Configure RHEL 10 to use TCP syncookies.
Create a configuration file if it does not already exist:

```text
$ sudo vi /etc/sysctl.d/99-ipv4_tcp_syncookies.conf
```

Add the following line to the file:
net.ipv4.tcp_syncookies = 1
Reload settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.410 RHEL-10-800090 RHEL 10 must ignore Internet Protocol version 4 (IPv4) Internet Control Message Protocol (ICMP) redirect messages.

Level: CAT II

Configure RHEL 10 to ignore IPv4 ICMP redirect messages.
Create a configuration file if it does not already exist:

```text
$ sudo vi /etc/sysctl.d/99-ipv4_accept_redirects.conf
```

Add the following line to the file:
net.ipv4.conf.all.accept_redirects = 0
Reload settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.411 RHEL-10-800100 RHEL 10 must not forward Internet Protocol version 4 (IPv4) source-routed packets.

Level: CAT II

Configure RHEL 10 to ignore IPv4 source-routed packets.
Create a configuration file if it does not already exist:

```text
$ sudo vi /etc/sysctl.d/99-ipv4_accept_source.conf
```

Add the following line to the file:
net.ipv4.conf.all.accept_source_route = 0
Reload settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.412 RHEL-10-800110 RHEL 10 must log Internet Protocol version 4 (IPv4) packets with impossible addresses.

Level: CAT II

Configure RHEL 10 to log martian packets on IPv4 interfaces.
Create a configuration file if it does not already exist:

```text
$ sudo vi /etc/sysctl.d/99-ipv4_log_martians.conf
```

Add the following line to the file:
net.ipv4.conf.all.log_martians=1
Reload settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.413 RHEL-10-800120 RHEL 10 must log Internet Protocol version 4 (IPv4) packets with impossible addresses by default.

Level: CAT II

Configure RHEL 10 to log martian packets on IPv4 interfaces by default.
Create a configuration file if it does not already exist:

```text
$ sudo vi /etc/sysctl.d/99-ipv4_log_martians.conf
```

Add the following line to the file:
net.ipv4.conf.default.log_martians=1
Reload settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.414 RHEL-10-800130 RHEL 10 must use reverse path filtering on all Internet Protocol version 4 (IPv4) interfaces.

Level: CAT II

Configure RHEL 10 to use reverse path filtering on all IPv4 interfaces.
Create a configuration file if it does not already exist:

```text
$ sudo vi /etc/sysctl.d/99-ipv4_rp_filter.conf
```

Add the following line to the file:
net.ipv4.conf.all.rp_filter = 1
Reload settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.415 RHEL-10-800140 RHEL 10 must prevent Internet Protocol version 4 (IPv4) Internet Control Message Protocol (ICMP) redirect messages from being accepted.

Level: CAT II

Configure RHEL 10 to prevent IPv4 ICMP redirect messages from being accepted.
Create a configuration file if it does not already exist:

```text
$ sudo vi /etc/sysctl.d/99-ipv4_accept_redirects.conf
```

Add the following line to the file:
net.ipv4.conf.default.accept_redirects = 0
Reload settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.416 RHEL-10-800150 RHEL 10 must not forward Internet Protocol version 4 (IPv4) source-routed packets by default.

Level: CAT II

Configure RHEL 10 to not forward IPv4 source-routed packets by default.
Create a configuration file if it does not already exist:

```text
$ sudo vi /etc/sysctl.d/99-ipv4_accept_source_route.conf
```

Add the following line to the file:
net.ipv4.conf.default.accept_source_route = 0
Reload settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.417 RHEL-10-800160 RHEL 10 must use a reverse-path filter for Internet Protocol version 4 (IPv4) network traffic when possible by default.

Level: CAT II

Configure RHEL 10 to use reverse path filtering on IPv4 interfaces by default.
Create a configuration file if it does not already exist:

```text
$ sudo vi /etc/sysctl.d/ipv4_rp_filter.conf
```

Add the following line to the file:
net.ipv4.conf.default.rp_filter = 1
Reload settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.418 RHEL-10-800170 RHEL 10 must not respond to Internet Control Message Protocol (ICMP) echoes sent to a broadcast address.

Level: CAT II

Configure RHEL 10 to ignore Internet Protocol version 4 (IPv4) ICMP echoes sent to a
broadcast address.
Create a configuration file if it does not already exist:

```text
$ sudo vi /etc/sysctl.d/ipv4_icmp_echo_ignore_broadcasts.conf
```

Add the following line to the file:
net.ipv4.icmp_echo_ignore_broadcasts = 1
Reload settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.419 RHEL-10-800180 RHEL 10 must limit the number of bogus Internet Control Message Protocol (ICMP) response errors logs.

Level: CAT II

Configure RHEL 10 to not log bogus ICMP errors.
Create a configuration file if it does not already exist:

```text
$ sudo vi /etc/sysctl.d/ipv4_icmp_ignore_bogus_error_responses.conf
```

Add the following line to the file:
net.ipv4.icmp_ignore_bogus_error_responses = 1
Reload settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.420 RHEL-10-800190 RHEL 10 must not send Internet Control Message Protocol (ICMP) redirects.

Level: CAT II

Configure RHEL 10 to not send IPv4 ICMP redirect messages.
Create a configuration file if it does not already exist:

```text
$ sudo vi /etc/sysctl.d/ipv4_send_redirects.conf
```

Add the following line to the file:
net.ipv4.conf.all.send_redirects = 0
Reload settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.421 RHEL-10-800200 RHEL 10 must not allow interfaces to perform Internet Control Message Protocol (ICMP) redirects by default.

Level: CAT II

Configure RHEL 10 to not allow interfaces to perform IPv4 ICMP redirects by default.
Create a configuration file if it does not already exist:

```text
$ sudo vi /etc/sysctl.d/ipv4_send_redirects.conf
```

Add the following line to the file:
net.ipv4.conf.default.send_redirects = 0
Reload settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.422 RHEL-10-800210 RHEL 10 must not enable Internet Protocol version 4 (IPv4) packet forwarding unless the system is a router.

Level: CAT II

Configure RHEL 10 to not allow IPv4 packet forwarding unless the system is a router.
Create a configuration file if it does not already exist:

```text
$ sudo vi /etc/sysctl.d/ipv4_forwarding.conf
```

Add the following line to the file:
net.ipv4.conf.all.forwarding = 0
Reload settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.423 RHEL-10-800220 RHEL 10 must not accept router advertisements on all Internet Protocol version 6 (IPv6) interfaces.

Level: CAT II

Configure RHEL 10 to not accept router advertisements on all IPv6 interfaces, unless
the system is a router.
Create a configuration file if it does not already exist:

```text
$ sudo vi /etc/sysctl.d/ipv4_accept_ra.conf
```

Add the following line to the file:
net.ipv6.conf.all.accept_ra = 0
Reload settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.424 RHEL-10-800230 RHEL 10 must ignore IPv6 Internet Control Message Protocol (ICMP) redirect messages.

Level: CAT II

Configure RHEL 10 to ignore Internet Protocol version 6 (IPv6) ICMP redirect
messages.
Create a configuration file if it does not already exist:

```text
$ sudo vi /etc/sysctl.d/ipv6_accept_redirects.conf
```

Add the following line to the file:
net.ipv6.conf.all.accept_redirects = 0
Reload settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.425 RHEL-10-800240 RHEL 10 must not forward Internet Protocol version 6 (IPv6) source-routed packets.

Level: CAT II

Configure RHEL 10 to not accept IPv6 source-routed packets.
Create a configuration file if it does not already exist:

```text
$ sudo vi /etc/sysctl.d/ipv6_accept_source_route.conf
```

Add the following line to the file:
net.ipv6.conf.all.accept_source_route = 0
Reload settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.426 RHEL-10-800250 RHEL 10 must not enable Internet Protocol version 6 (IPv6) packet forwarding unless the system is a router.

Level: CAT II

Configure RHEL 10 to not allow IPv6 packet forwarding unless the system is a router.
Create a configuration file if it does not already exist:

```text
$ sudo vi /etc/sysctl.d/ipv6_forwarding.conf
```

Add the following line to the file:
net.ipv6.conf.all.forwarding = 0
Reload settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.427 RHEL-10-800260 RHEL 10 must not accept router advertisements on all Internet Protocol version 6 (IPv6) interfaces by default.

Level: CAT II

Configure RHEL 10 to not accept router advertisements on all IPv6 interfaces by
default, unless the system is a router.
Create a configuration file if it does not already exist:

```text
$ sudo vi /etc/sysctl.d/ipv6_accept_ra.conf
```

Add the following line to the file:
net.ipv6.conf.default.accept_ra = 0
Reload settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.428 RHEL-10-800270 RHEL 10 must prevent Internet Protocol version 6 (IPv6) Internet Control Message Protocol (ICMP) redirect messages from being accepted.

Level: CAT II

Configure RHEL 10 to prevent IPv6 ICMP redirect messages from being accepted.
Create a configuration file if it does not already exist:

```text
$ sudo vi /etc/sysctl.d/ipv6_accept_redirects.conf
```

Add the following line to the file:
net.ipv6.conf.default.accept_redirects = 0
Reload settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.429 RHEL-10-800280 RHEL 10 must not forward Internet Protocol version 6 (IPv6) source-routed packets by default.

Level: CAT II

Configure RHEL 10 to not accept IPv6 source-routed packets by default.
Create a configuration file if it does not already exist:

```text
$ sudo vi /etc/sysctl.d/ipv6_accept_source_route.conf
```

Add the following line to the file:
net.ipv6.conf.default.accept_source_route = 0
Reload settings from all system configuration files with the following command:

```text
$ sudo sysctl --system
```

## 1.430 RHEL-10-800290 RHEL 10 must protect against or limit the effects of denial-of-service (DoS) attacks by ensuring that rate-limiting measures on impacted network interfaces are implemented.

Level: CAT II

Configure RHEL 10 so that "nftables" is the default "firewallbackend" for "firewalld" by
adding or editing the following line in "/etc/firewalld/firewalld.conf":
FirewallBackend=nftables
Establish rate-limiting rules based on organization-defined types of DoS attacks on
impacted network interfaces.

## 1.431 RHEL-10-800300 RHEL 10 must configure a DNS processing mode in Network Manager to avoid conflicts with other Domain Name Server (DNS) managers and to not leak DNS queries to untrusted networks.

Level: CAT II

Configure RHEL 10 to use a DNS mode in Network Manager.
In "/etc/NetworkManager/NetworkManager.conf", add the following line in the "[main]"
section:
dns = none
Where \<dns processing mode\> is default, none, or systemd-resolved.
Network Manager must be reloaded for the change to take effect:

```text
$ sudo systemctl reload NetworkManager
```

## 1.432 RHEL-10-800310 RHEL 10 must be configured to operate in secure mode if the Trivial File Transfer Protocol (TFTP) server service is required.

Level: CAT II

Configure RHEL 10 TFTP to operate in secure mode with the following command:

```text
$ sudo systemctl edit tftp.service
```

In the editor, enter the following:
[Service] ExecStart=/usr/sbin/in.tftpd -s /var/lib/tftpboot
After making changes, reload the systemd daemon and restart the TFTP service as
follows:

```text
$ sudo systemctl daemon-reload
$ sudo systemctl restart tftp.service
```

## 1.433 RHEL-10-900000 RHEL 10 must enforce mode "0640" or less for the "/etc/audit/auditd.conf" file to prevent unauthorized access.

Level: CAT II

Configure RHEL 10 to set the mode of the "/etc/audit/auditd.conf" file to "0640" with the
following command:

```text
$ sudo chmod 0640 /etc/audit/auditd.conf
```

## 1.434 RHEL-10-900100 RHEL 10 must prevent unauthorized changes to the audit system.

Level: CAT II

Configure RHEL 10 to protect the audit system from unauthorized changes.
Set the audit rules to be immutable by adding the following line to end of
"/etc/audit/rules.d/audit.rules":
-e 2
Restart the audit daemon with the following command for the changes to take effect:

```text
$ sudo service auditd restart
```
