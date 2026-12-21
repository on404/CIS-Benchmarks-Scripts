# Remediation steps - CIS SUSE Linux Enterprise 12 Benchmark v2.0.0 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1.1.1 Ensure mounting of cramfs filesystems is disabled (Scored)

Level: L1

Edit or create the file /etc/modprobe.d/CIS.conf and add the following line:

```text
install cramfs /bin/true
```

## 1.1.1.2 Ensure mounting of freevxfs filesystems is disabled (Scored)

Level: L1

Edit or create the file /etc/modprobe.d/CIS.conf and add the following line:

```text
install freevxfs /bin/true
```

## 1.1.1.3 Ensure mounting of jffs2 filesystems is disabled (Scored)

Level: L1

Edit or create the file /etc/modprobe.d/CIS.conf and add the following line:

```text
install jffs2 /bin/true
```

## 1.1.1.4 Ensure mounting of hfs filesystems is disabled (Scored)

Level: L1

Edit or create the file /etc/modprobe.d/CIS.conf and add the following line:

```text
install hfs /bin/true
```

## 1.1.1.5 Ensure mounting of hfsplus filesystems is disabled (Scored)

Level: L1

Edit or create the file /etc/modprobe.d/CIS.conf and add the following line:

```text
install hfsplus /bin/true
```

## 1.1.1.6 Ensure mounting of squashfs filesystems is disabled (Scored)

Level: L1

Edit or create the file /etc/modprobe.d/CIS.conf and add the following line:

```text
install squashfs /bin/true
```

## 1.1.1.7 Ensure mounting of udf filesystems is disabled (Scored)

Level: L1

Edit or create the file /etc/modprobe.d/CIS.conf and add the following line:

```text
install udf /bin/true
```

## 1.1.1.8 Ensure mounting of FAT filesystems is disabled (Scored)

Level: L1 Server , L2 Workstation

Edit or create the file /etc/modprobe.d/CIS.conf and add the following line:

```text
install vfat /bin/true
```

## 1.1.2 Ensure separate partition exists for /tmp (Scored)

Level: L2

For new installations, during installation create a custom partition setup and specify a
separate partition for /tmp.
For systems that were previously installed, create a new partition and
configure /etc/fstab or the systemd tmp.mount service as appropriate.

## 1.1.3 Ensure nodev option set on /tmp partition (Scored)

Level: L1

Edit the /etc/fstab file and add nodev to the fourth field (mounting options) for
the /tmp partition. See the fstab(5) manual page for more information.
Run the following command to remount /tmp:

```text
# mount -o remount,nodev /tmp
```

Notes:
systemd includes the tmp.mount service which should be used instead of
configuring /etc/fstab.  Mounting options are configured in the Options setting
in /etc/systemd/system/tmp.mount.

## 1.1.4 Ensure nosuid option set on /tmp partition (Scored)

Level: L1

Edit the /etc/fstab file and add nosuid to the fourth field (mounting options) for
the /tmp partition. See the fstab(5) manual page for more information.
Run the following command to remount /tmp:

```text
# mount -o remount,nosuid /tmp
```

Notes:
systemd includes the tmp.mount service which should be used instead of
configuring /etc/fstab.  Mounting options are configured in the Options setting
in /etc/systemd/system/tmp.mount.

## 1.1.5 Ensure noexec option set on /tmp partition (Scored)

Level: L1

Edit the /etc/fstab file and add noexec to the fourth field (mounting options) for
the /tmp partition. See the fstab(5) manual page for more information.
Run the following command to remount /tmp:

```text
# mount -o remount,noexec /tmp
```

Notes:
systemd includes the tmp.mount service which should be used instead of
configuring /etc/fstab.  Mounting options are configured in the Options setting
in /etc/systemd/system/tmp.mount.

## 1.1.6 Ensure separate partition exists for /var (Scored)

Level: L2

For new installations, during installation create a custom partition setup and specify a
separate partition for /var.
For systems that were previously installed, create a new partition and
configure /etc/fstab as appropriate.

## 1.1.7 Ensure separate partition exists for /var/tmp (Scored)

Level: L2

For new installations, during installation create a custom partition setup and specify a
separate partition for /var/tmp.
For systems that were previously installed, create a new partition and
configure /etc/fstab as appropriate.

## 1.1.8 Ensure nodev option set on /var/tmp partition (Scored)

Level: L1

Edit the /etc/fstab file and add nodev to the fourth field (mounting options) for
the /var/tmp partition. See the fstab(5) manual page for more information.
Run the following command to remount /var/tmp:

```text
# mount -o remount,nodev /var/tmp
```

## 1.1.9 Ensure nosuid option set on /var/tmp partition (Scored)

Level: L1

Edit the /etc/fstab file and add nosuid to the fourth field (mounting options) for
the /var/tmp partition. See the fstab(5) manual page for more information.
Run the following command to remount /var/tmp:

```text
# mount -o remount,nosuid /var/tmp
```

## 1.1.10 Ensure noexec option set on /var/tmp partition (Scored)

Level: L1

Edit the /etc/fstab file and add noexec to the fourth field (mounting options) for the
/var/tmp partition. See the fstab(5) manual page for more information.
Run the following command to remount /var/tmp:

```text
# mount -o remount,noexec /var/tmp
```

## 1.1.11 Ensure separate partition exists for /var/log (Scored)

Level: L2

For new installations, during installation create a custom partition setup and specify a
separate partition for /var/log.
For systems that were previously installed, create a new partition and
configure /etc/fstab as appropriate.

## 1.1.12 Ensure separate partition exists for /var/log/audit (Scored)

Level: L2

For new installations, during installation create a custom partition setup and specify a
separate partition for /var/log/audit.
For systems that were previously installed, create a new partition and
configure /etc/fstab as appropriate.

## 1.1.13 Ensure separate partition exists for /home (Scored)

Level: L2

For new installations, during installation create a custom partition setup and specify a
separate partition for /home.
For systems that were previously installed, create a new partition and
configure /etc/fstab as appropriate.

## 1.1.14 Ensure nodev option set on /home partition (Scored)

Level: L1

Edit the /etc/fstab file and add nodev to the fourth field (mounting options) for the
/home partition. See the fstab(5) manual page for more information.

```text
# mount -o remount,nodev /home
```

Notes:
The actions in this recommendation refer to the /home partition, which is the default user
partition that is defined. If you have created other user partitions, it is recommended that
the Remediation and Audit steps be applied to these partitions as well.

## 1.1.15 Ensure nodev option set on /dev/shm partition (Scored)

Level: L1

Edit the /etc/fstab file and add nodev to the fourth field (mounting options) for
the /dev/shm partition. See the fstab(5) manual page for more information.
Run the following command to remount /dev/shm:

```text
# mount -o remount,nodev /dev/shm
```

Notes:
/dev/shm is not specified in /etc/fstab despite being mounted by default.  The following
line will implement the recommended /dev/shm mount options in /etc/fstab:

```text
tmpfs  /dev/shm  tmpfs  defaults,nodev,nosuid,noexec  0 0
```

## 1.1.16 Ensure nosuid option set on /dev/shm partition (Scored)

Level: L1

Edit the /etc/fstab file and add nosuid to the fourth field (mounting options) for
the /dev/shm partition. See the fstab(5) manual page for more information.
Run the following command to remount /dev/shm:

```text
# mount -o remount,nosuid /dev/shm
```

Notes:
/dev/shm is not specified in /etc/fstab despite being mounted by default.  The following
line will implement the recommended /dev/shm mount options in /etc/fstab:

```text
tmpfs  /dev/shm  tmpfs  defaults,nodev,nosuid,noexec  0 0
```

## 1.1.17 Ensure noexec option set on /dev/shm partition (Scored)

Level: L1

Edit the /etc/fstab file and add noexec to the fourth field (mounting options) for
the /dev/shm partition. See the fstab(5) manual page for more information.
Run the following command to remount /dev/shm:

```text
# mount -o remount,noexec /dev/shm
```

Notes:
/dev/shm is not specified in /etc/fstab despite being mounted by default.  The following
line will implement the recommended /dev/shm mount options in /etc/fstab:

```text
tmpfs  /dev/shm  tmpfs  defaults,nodev,nosuid,noexec  0 0
```

## 1.1.18 Ensure nodev option set on removable media partitions (Not Scored)

Level: L1

Edit the /etc/fstab file and add nodev to the fourth field (mounting options) of all
removable media partitions. Look for entries that have mount points that contain words
such as floppy or cdrom. See the fstab(5) manual page for more information.

## 1.1.19 Ensure nosuid option set on removable media partitions (Not Scored)

Level: L1

Edit the /etc/fstab file and add nosuid to the fourth field (mounting options) of all
removable media partitions. Look for entries that have mount points that contain words
such as floppy or cdrom. See the fstab(5) manual page for more information.

## 1.1.20 Ensure noexec option set on removable media partitions (Not Scored)

Level: L1

Edit the /etc/fstab file and add noexec to the fourth field (mounting options) of all
removable media partitions. Look for entries that have mount points that contain words
such as floppy or cdrom. See the fstab(5) manual page for more information.

## 1.1.21 Ensure sticky bit is set on all world-writable directories (Scored)

Level: L1

Run the following command to set the sticky bit on all world writable directories:

```text
# df --local -P | awk {'if (NR!=1) print $6'} | xargs -I '{}' find '{}' -xdev -type d -perm -0002 2>/dev/null | xargs chmod a+t
```

## 1.1.22 Disable Automounting (Scored)

Level: L1 Server , L2 Workstation

Run the following command to disable autofs:

```text
# systemctl disable autofs
```

## 1.2.1 Ensure package manager repositories are configured (Not Scored)

Level: L1

Configure your package manager repositories according to site policy.

## 1.2.2 Ensure GPG keys are configured (Not Scored)

Level: L1

Update your package manager GPG keys in accordance with site policy.
1.3 Filesystem Integrity Checking
AIDE is a file integrity checking tool, similar in nature to Tripwire. While it cannot prevent
intrusions, it can detect unauthorized changes to configuration files by alerting when the
files are changed. When setting up AIDE, decide internally what the site policy will be
concerning integrity checking. Review the AIDE quick start guide and AIDE documentation
before proceeding.

## 1.3.1 Ensure AIDE is installed (Scored)

Level: L1

Run the following command to install aide:

```text
# zypper install aide
```

Configure AIDE as appropriate for your environment.  Consult the AIDE documentation for
options.
Initialize AIDE:

```text
# aide --init
# mv /var/lib/aide/aide.db.new /var/lib/aide/aide.db
```

The name of the aide.db.new database may be different on your system.

## 1.3.2 Ensure filesystem integrity is regularly checked (Scored)

Level: L1

Run the following command:

```text
# crontab -u root -e
```

Add the following line to the crontab:

```text
0 5 * * * /usr/bin/aide --check
```

Notes:
The checking in this recommendation occurs every day at 5am. Alter the frequency and
time of the checks in compliance with site policy.
1.4 Secure Boot Settings
The recommendations in this section focus on securing the bootloader and settings
involved in the boot process directly.

## 1.4.1 Ensure permissions on bootloader config are configured (Scored)

Level: L1

Run the following commands to set permissions on your grub configuration:

```text
# chown root:root /boot/grub2/grub.cfg
# chmod og-rwx /boot/grub2/grub.cfg
```

Notes:
This recommendation is designed around the grub bootloader, if LILO or another
bootloader is in use in your environment enact equivalent settings.

## 1.4.2 Ensure bootloader password is set (Scored)

Level: L1

Create an encrypted password with grub-mkpasswd-pbkdf2:

```text
# grub2-mkpasswd-pbkdf2
Enter password: <password>
Reenter password: <password>
Your PBKDF2 is <encrypted-password>
```

Add the following into /etc/grub.d/01_users or a custom /etc/grub.d configuration file:

```text
cat <<EOF
set superusers="<username>"
password_pbkdf2 <username> <encrypted-password>
EOF
```

Run the following command to update the grub2 configuration:

```text
# grub2-mkconfig > /boot/grub2/grub.cfg
```

Notes:
This recommendation is designed around the grub bootloader, if LILO or another
bootloader is in use in your environment enact equivalent settings.

## 1.4.3 Ensure authentication required for single user mode (Not Scored)

Level: L1

Edit /usr/lib/systemd/system/rescue.service and
/usr/lib/systemd/system/emergency.service and set ExecStart to use '/sbin/sulogin':

```text
ExecStart=-/bin/sh -c "/sbin/sulogin; /usr/bin/systemctl --fail --no-block default"
```

1.5 Additional Process Hardening

## 1.5.1 Ensure core dumps are restricted (Scored)

Level: L1

Add the following line to the /etc/security/limits.conf file or a
/etc/security/limits.d/* file:

```text
* hard core 0
```

Set the following parameter in the /etc/sysctl.conf file:

```text
fs.suid_dumpable = 0
```

Run the following command to set the active kernel parameter:

```text
# sysctl -w fs.suid_dumpable=0
```

## 1.5.2 Ensure XD/NX support is enabled (Not Scored)

Level: L1

On 32 bit systems install a kernel with PAE support, no installation is required on 64 bit
systems:
If necessary configure your bootloader to load the new kernel and reboot the system.
You may need to enable NX or XD support in your bios.
Notes:
Ensure your system supports the XD or NX bit and has PAE support before implementing
this recommendation as this may prevent it from booting if these are not supported by
your hardware.

## 1.5.3 Ensure address space layout randomization (ASLR) is enabled (Scored)

Level: L1

Set the following parameter in the /etc/sysctl.conf file:

```text
kernel.randomize_va_space = 2
```

Run the following command to set the active kernel parameter:

```text
# sysctl -w kernel.randomize_va_space=2
```

## 1.5.4 Ensure prelink is disabled (Scored)

Level: L1

Run the following commands to restore binaries to normal and uninstall prelink:

```text
# prelink -ua
# zypper remove prelink
```

1.6 Mandatory Access Control
Mandatory Access Control (MAC) provides an additional layer of access restrictions to
processes on top of the base Discretionary Access Controls.  By restricting how processes
can access files and resources on a system the potential impact from vulnerabilities in the
processes can be reduced.
Impact: Mandatory Access Control limits the capabilities of applications and daemons on a
system, while this can prevent unauthorized access the configuration of MAC can be
complex and difficult to implement correctly preventing legitimate access from occurring.
1.6.1 Configure SELinux
SELinux provides a Mandatory Access Control (MAC) system that greatly augments the
default Discretionary Access Control (DAC) model. Under SELinux, every process and every
object (files, sockets, pipes) on the system is assigned a security context, a label that
includes detailed type information about the object. The kernel allows processes to access
objects only if that access is explicitly allowed by the policy in effect. The policy defines
transitions, so that a user can be allowed to run software, but the software can run under a
different context than the user's default. This automatically limits the damage that the
software can do to files accessible by the calling user. The user does not need to take any
action to gain this benefit. For an action to occur, both the traditional DAC permissions
must be satisfied as well as the SELinux MAC rules. The action will not be allowed if either
one of these models does not permit the action. In this way, SELinux rules can only make a
system's permissions more restrictive and secure. SELinux requires a complex policy to
allow all the actions required of a system under normal operation. Three such policies have
been designed for use with SUSE 12 and are included with the system: targeted, strict,
and mls. These are described as follows:
 targeted: consists mostly of Type Enforcement (TE) rules, and a small number of
Role-Based Access Control (RBAC) rules. Targeted restricts the actions of many
types of programs, but leaves interactive users largely unaffected.
 strict: also uses TE and RBAC rules, but on more programs and more aggressively.
 mls: implements Multi-Level Security (MLS), which introduces even more kinds of
labels (sensitivity and category) and rules that govern access based on these.
This section provides guidance for the configuration of the targeted policy.
Note: This section only applies if SELinux is in use on the system.  Recommendations for
AppArmor are included in the Distribution Independent Linux benchmark, and additional
Mandatory Access Control systems exist beyond these two.

## 1.6.1.1 Ensure SELinux is not disabled in bootloader configuration (Scored)

Level: L2

Edit /etc/default/grub and remove all instances of selinux=0 and enforcing=0 from all
CMDLINE_LINUX parameters:

```text
GRUB_CMDLINE_LINUX_DEFAULT="quiet"
GRUB_CMDLINE_LINUX=""
```

Run the following command to update the grub2 configuration:

```text
# grub2-mkconfig > /boot/grub2/grub.cfg
```

Notes:
This recommendation is designed around the grub bootloader, if LILO or another
bootloader is in use in your environment enact equivalent settings.

## 1.6.1.2 Ensure the SELinux state is enforcing (Scored)

Level: L2

Edit the /etc/selinux/config file to set the SELINUX parameter:

```text
SELINUX=enforcing
```

## 1.6.1.3 Ensure SELinux policy is configured (Scored)

Level: L2

Edit the /etc/selinux/config file to set the SELINUXTYPE parameter:

```text
SELINUXTYPE=targeted
```

Notes:
If your organization requires stricter policies, ensure that they are set in
the /etc/selinux/config file.

## 1.6.1.4 Ensure SETroubleshoot is not installed (Scored)

Level: L2

Run the following command to uninstall setroubleshoot:

```text
# zypper remove setroubleshoot
```

## 1.6.1.5 Ensure the MCS Translation Service (mcstrans) is not installed (Scored)

Level: L2

Run the following command to uninstall mcstrans:

```text
# zypper remove mcstrans
```

## 1.6.1.6 Ensure no unconfined daemons exist (Scored)

Level: L2

Investigate any unconfined daemons found during the audit action.  They may need to have
an existing security context assigned to them or a policy built for them.
Notes:
Occasionally certain daemons such as backup or centralized management software may
require running unconfined.  Any such software should be carefully analyzed and
documented before such an exception is made.
1.6.2 Configure AppArmor
AppArmor provides a Mandatory Access Control (MAC) system that greatly augments the
default Discretionary Access Control (DAC) model.  Under AppArmor MAC rules are applied
by file paths instead of by security contexts as in other MAC systems.  As such it does not
require support in the filesystem and can be applied to network mounted filesystems for
example.  AppArmor security policies define what system resources applications can access
and what privileges they can do so with.  This automatically limits the damage that the
software can do to files accessible by the calling user. The user does not need to take any
action to gain this benefit. For an action to occur, both the traditional DAC permissions
must be satisfied as well as the AppArmor MAC rules. The action will not be allowed if
either one of these models does not permit the action. In this way, AppArmor rules can only
make a system's permissions more restrictive and secure.
Note: This section only applies if AppArmor is in use on the system.  Recommendations for
SELinux are also included, and additional Mandatory Access Control systems exist beyond
these two.

## 1.6.2.1 Ensure AppArmor is not disabled in bootloader configuration (Scored)

Level: L2

Edit /etc/default/grub and remove all instances of apparmor=0 from
all CMDLINE_LINUX parameters:

```text
GRUB_CMDLINE_LINUX_DEFAULT="quiet"
GRUB_CMDLINE_LINUX=""
```

Run the following command to update the grub2 configuration:

```text
# grub2-mkconfig > /boot/grub2/grub.cfg
```

Notes:
This recommendation is designed around the grub bootloader, if LILO or another
bootloader is in use in your environment enact equivalent settings.

## 1.6.2.2 Ensure all AppArmor Profiles are enforcing (Scored)

Level: L2

Run the following command to set all profiles to enforce mode:

```text
# enforce /etc/apparmor.d/*
```

Any unconfined processes may need to have a profile created or activated for them and
then be restarted.

## 1.6.3 Ensure SELinux or AppArmor are installed (Not Scored)

Level: L2

Install SELinux or apparmor using one of the following commands:

```text
# zypper install libselinux1 selinux-policy
# zypper install libapparmor1 apparmor-utils
```

The previous commands install SELinux, use the appropriate package if AppArmor is
desired.
1.7 Warning Banners
Presenting a warning message prior to the normal user login may assist in the prosecution
of trespassers on the computer system. Changing some of these login banners also has the
side effect of hiding OS version information and other detailed system information from
attackers attempting to target specific exploits at a system.
Guidelines published by the US Department of Defense require that warning messages
include at least the name of the organization that owns the system, the fact that the system
is subject to monitoring and that such monitoring is in compliance with local statutes, and
that use of the system implies consent to such monitoring. It is important that the
organization's legal counsel review the content of all messages before any system
modifications are made, as these warning messages are inherently site-specific. More
information (including citations of relevant case law) can be found at
http://www.justice.gov/criminal/cybercrime/
Note: The text provided in the remediation actions for these items is intended as an
example only. Please edit to include the specific text for your organization as approved by
your legal department.
1.7.1 Command Line Warning Banners
The /etc/motd, /etc/issue, and /etc/issue.net files govern warning banners for
standard command line logins for both local and remote users.

## 1.7.1.1 Ensure message of the day is configured properly (Scored)

Level: L1

Edit the /etc/motd file with the appropriate contents according to your site policy, remove
any instances of \m, \r, \s, or \v.

## 1.7.1.2 Ensure local login warning banner is configured properly (Not Scored)

Level: L1

Edit the /etc/issue file with the appropriate contents according to your site policy,
remove any instances of \m, \r, \s, or \v:

```text
# echo "Authorized uses only. All activity may be monitored and reported." > /etc/issue
```

## 1.7.1.3 Ensure remote login warning banner is configured properly (Not Scored)

Level: L1

Edit the /etc/issue.net file with the appropriate contents according to your site policy,
remove any instances of \m, \r, \s, or \v:

```text
# echo "Authorized uses only. All activity may be monitored and reported." > /etc/issue.net
```

## 1.7.1.4 Ensure permissions on /etc/motd are configured (Not Scored)

Level: L1

Run the following commands to set permissions on /etc/motd:

```text
# chown root:root /etc/motd
# chmod 644 /etc/motd
```

## 1.7.1.5 Ensure permissions on /etc/issue are configured (Scored)

Level: L1

Run the following commands to set permissions on /etc/issue:

```text
# chown root:root /etc/issue
# chmod 644 /etc/issue
```

## 1.7.1.6 Ensure permissions on /etc/issue.net are configured (Not Scored)

Level: L1

Run the following commands to set permissions on /etc/issue.net:

```text
# chown root:root /etc/issue.net
# chmod 644 /etc/issue.net
```

## 1.7.2 Ensure GDM login banner is configured (Scored)

Level: L1

Create the /etc/dconf/profile/gdm file with the following contents:

```text
user-db:user
system-db:gdm
file-db:/usr/share/gdm/greeter-dconf-defaults
```

Create or edit the banner-message-enable and banner-message-text options
in /etc/dconf/db/gdm.d/01-banner-message:

```text
[org/gnome/login-screen]
banner-message-enable=true
banner-message-text='Authorized uses only. All activity may be monitored and reported.'
```

Run the following command to update the system databases:

```text
# dconf update
```

Notes:
Additional options and sections may appear in the /etc/dconf/db/gdm.d/01-banner-
message file.
If a different GUI login service is in use, consult your documentation and apply an
equivalent banner.

## 1.8 Ensure updates, patches, and additional security software are installed (Not Scored)

Level: L1

Use your package manager to update all packages on the system according to site policy.
The following command will install all available updates:

```text
# zypper update
```

Notes:
Site policy may mandate a testing period before install onto production systems for
available updates.
2 Services
While applying system updates and patches helps correct known vulnerabilities, one of the
best ways to protect the system against as yet unreported vulnerabilities is to disable all
services that are not required for normal system operation.  This prevents the exploitation
of vulnerabilities discovered at a later date. If a service is not enabled, it cannot be
exploited.  The actions in this section of the document provide guidance on some services
which can be safely disabled and under which circumstances, greatly reducing the number
of possible threats to the resulting system.  Additionally some services which should
remain enabled but with secure configuration are covered as well as insecure service
clients.
2.1 inetd Services
inetd is a super-server daemon that provides internet services and passes connections to
configured services.  While not commonly used inetd and any unneeded inetd based
services should be disabled if possible.

## 2.1.1 Ensure chargen services are not enabled (Scored)

Level: L1

Run the following commands to disable chargen and chargen-udp:

```text
# chkconfig chargen off
# chkconfig chargen-udp off
```

## 2.1.2 Ensure daytime services are not enabled (Scored)

Level: L1

Run the following commands to disable daytime and daytime-udp:

```text
# chkconfig daytime off
# chkconfig daytime-udp off
```

## 2.1.3 Ensure discard services are not enabled (Scored)

Level: L1

Run the following commands to disable discard and discard-udp:

```text
# chkconfig discard off
# chkconfig discard-udp off
```

## 2.1.4 Ensure echo services are not enabled (Scored)

Level: L1

Run the following commands to disable echo and echo-udp:

```text
# chkconfig echo off
# chkconfig echo-udp off
```

## 2.1.5 Ensure time services are not enabled (Scored)

Level: L1

Run the following commands to disable time and time-udp:

```text
# chkconfig time off
# chkconfig time-udp off
```

## 2.1.6 Ensure rsh server is not enabled (Scored)

Level: L1

Run the following commands to disable rsh, rlogin, and rexec:

```text
# chkconfig rexec off
# chkconfig rlogin off
# chkconfig rsh off
```

## 2.1.7 Ensure talk server is not enabled (Scored)

Level: L1

Run the following command to disable talk:

```text
# chkconfig talk off
```

## 2.1.8 Ensure telnet server is not enabled (Scored)

Level: L1

Run the following command to disable telnet:

```text
# chkconfig telnet off
```

## 2.1.9 Ensure tftp server is not enabled (Scored)

Level: L1

Run the following command to disable tftp:

```text
# chkconfig tftp off
# systemctl disable tftp.socket
```

## 2.1.10 Ensure rsync service is not enabled (Scored)

Level: L1

Run the following command to disable rsync:

```text
# chkconfig rsync off
```

## 2.1.11 Ensure xinetd is not enabled (Scored)

Level: L1

Run the following command to disable xinetd:

```text
# systemctl disable xinetd
```

2.2 Special Purpose Services
This section describes services that are installed on systems that specifically need to run
these services. If any of these services are not required, it is recommended that they be
disabled or deleted from the system to reduce the potential attack surface.
2.2.1 Time Synchronization
It is recommended that physical systems and virtual guests lacking direct access to the
physical host's clock be configured to synchronize their time using a service such as NTP or
chrony.

## 2.2.1.1 Ensure time synchronization is in use (Not Scored)

Level: L1

On physical systems or virtual systems where host based time synchronization is not
available run one of the following commands to install either ntp or chrony:

```text
# zypper install ntp
# zypper install chrony
```

On virtual systems where host based time synchronization is available consult your
virtualization software documentation and setup host based synchronization.

## 2.2.1.2 Ensure ntp is configured (Scored)

Level: L1

Add or edit restrict lines in /etc/ntp.conf to match the following:

```text
restrict -4 default kod nomodify notrap nopeer noquery
restrict -6 default kod nomodify notrap nopeer noquery
```

Add or edit server lines to /etc/ntp.conf as appropriate:

```text
server <remote-server>
```

Add or edit the NTPD_OPTIONS in /etc/sysconfig/ntp to include '-u ntp:ntp':

```text
NTPD_OPTIONS="-u ntp:ntp"
```

## 2.2.1.3 Ensure chrony is configured (Scored)

Level: L1

Add or edit server lines to /etc/chrony.conf as appropriate:

```text
server <remote-server>
```

Add or edit the OPTIONS in /etc/sysconfig/chronyd to include '-u chrony':

```text
OPTIONS="-u chrony"
```

## 2.2.2 Ensure X Window System is not installed (Scored)

Level: L1

Run the following command to remove the X Windows System packages:

```text
# zypper remove xorg-x11*
```

## 2.2.3 Ensure Avahi Server is not enabled (Scored)

Level: L1

Run the following command to disable avahi-daemon:

```text
# systemctl disable avahi-daemon
```

## 2.2.4 Ensure CUPS is not enabled (Scored)

Level: L1 Server , L2 Workstation

Run the following command to disable cups:

```text
# systemctl disable cups
```

## 2.2.5 Ensure DHCP Server is not enabled (Scored)

Level: L1

Run the following command to disable dhcpd:

```text
# systemctl disable dhcpd
```

## 2.2.6 Ensure LDAP server is not enabled (Scored)

Level: L1

Run the following command to disable slapd:

```text
# systemctl disable slapd
```

## 2.2.7 Ensure NFS and RPC are not enabled (Scored)

Level: L1

Run the following commands to disable nfs and rpcbind:

```text
# systemctl disable nfs
# systemctl disable rpcbind
```

## 2.2.8 Ensure DNS Server is not enabled (Scored)

Level: L1

Run the following command to disable named:

```text
# systemctl disable named
```

## 2.2.9 Ensure FTP Server is not enabled (Scored)

Level: L1

Run the following command to disable vsftpd:

```text
# systemctl disable vsftpd
```

Notes:
Additional FTP servers also exist and should be audited.

## 2.2.10 Ensure HTTP server is not enabled (Scored)

Level: L1

Run the following command to disable apache2:

```text
# systemctl disable apache2
```

Notes:
Several httpd servers exist and can use other service names.  apache, apache2, lighttpd,
and nginx are example services that provide an HTTP server.  These and other services
should also be audited.

## 2.2.11 Ensure IMAP and POP3 server is not enabled (Scored)

Level: L1

Run the following command to disable dovecot:

```text
# systemctl disable dovecot
```

Notes:
Several IMAP/POP3 servers exist and can use other service names.   cyrus-imap is an
example service that provides an IMAP/POP3 server.  These and other services should also
be audited.

## 2.2.12 Ensure Samba is not enabled (Scored)

Level: L1

Run the following command to disable smb:

```text
# systemctl disable smb
```

## 2.2.13 Ensure HTTP Proxy Server is not enabled (Scored)

Level: L1

Run the following command to disable squid:

```text
# systemctl disable squid
```

Notes:
Several HTTP proxy servers exist.  These and other services should be checked.

## 2.2.14 Ensure SNMP Server is not enabled (Scored)

Level: L1

Run the following command to disable snmpd:

```text
# systemctl disable snmpd
```

## 2.2.15 Ensure mail transfer agent is configured for local-only mode (Scored)

Level: L1

Edit /etc/postfix/main.cf and add the following line to the RECEIVING MAIL section. If
the line already exists, change it to look like the line below:

```text
inet_interfaces = localhost
```

Restart postfix:

```text
# service postfix restart
```

Notes:
This recommendation is designed around the postfix mail server, depending on your
environment you may have an alternative MTA installed such as sendmail.  If this is the
case consult the documentation for your installed MTA to configure the recommended
state.

## 2.2.16 Ensure NIS Server is not enabled (Scored)

Level: L1

Run the following command to disable ypserv:

```text
# systemctl disable ypserv
```

## 2.2.17 Ensure tftp server is not enabled (Scored)

Level: L1

Run the following command to disable tftp:

```text
# systemctl disable tftp.socket
```

2.3 Service Clients
A number of insecure services exist.  While disabling the servers prevents a local attack
against these services, it is advised to remove their clients unless they are required.
Note: This should not be considered a comprehensive list of insecure service clients.  You
may wish to consider additions to those listed here for your environment.

## 2.3.1 Ensure NIS Client is not installed (Scored)

Level: L1

Run the following command to uninstall ypbind:

```text
# zypper remove ypbind
```

## 2.3.2 Ensure rsh client is not installed (Scored)

Level: L1

Run the following command to uninstall rsh:

```text
# zypper remove rsh
```

## 2.3.3 Ensure talk client is not installed (Scored)

Level: L1

Run the following command to uninstall talk:

```text
# zypper remove talk
```

## 2.3.4 Ensure telnet client is not installed (Scored)

Level: L1

Run the following command to uninstall telnet:

```text
# zypper remove telnet
```

## 2.3.5 Ensure LDAP client is not installed (Scored)

Level: L1

Run the following command to uninstall openldap2-client:

```text
# zypper remove openldap2-client
```

## 3.1.1 Ensure IP forwarding is disabled (Scored)

Level: L1

Set the following parameter in the /etc/sysctl.conf file:

```text
net.ipv4.ip_forward = 0
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv4.ip_forward=0
# sysctl -w net.ipv4.route.flush=1
```

## 3.1.2 Ensure packet redirect sending is disabled (Scored)

Level: L1

Set the following parameters in the /etc/sysctl.conf file:

```text
net.ipv4.conf.all.send_redirects = 0
net.ipv4.conf.default.send_redirects = 0
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv4.conf.all.send_redirects=0
# sysctl -w net.ipv4.conf.default.send_redirects=0
# sysctl -w net.ipv4.route.flush=1
```

3.2 Network Parameters (Host and Router)
The following network parameters are intended for use on both host only and router
systems.  A system acts as a router if it has at least two interfaces and is configured to
perform routing functions.

## 3.2.1 Ensure source routed packets are not accepted (Scored)

Level: L1

Set the following parameters in the /etc/sysctl.conf file:

```text
net.ipv4.conf.all.accept_source_route = 0
net.ipv4.conf.default.accept_source_route = 0
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv4.conf.all.accept_source_route=0
# sysctl -w net.ipv4.conf.default.accept_source_route=0
# sysctl -w net.ipv4.route.flush=1
```

## 3.2.2 Ensure ICMP redirects are not accepted (Scored)

Level: L1

Set the following parameters in the /etc/sysctl.conf file:

```text
net.ipv4.conf.all.accept_redirects = 0
net.ipv4.conf.default.accept_redirects = 0
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv4.conf.all.accept_redirects=0
# sysctl -w net.ipv4.conf.default.accept_redirects=0
# sysctl -w net.ipv4.route.flush=1
```

## 3.2.3 Ensure secure ICMP redirects are not accepted (Scored)

Level: L1

Set the following parameters in the /etc/sysctl.conf file:

```text
net.ipv4.conf.all.secure_redirects = 0
net.ipv4.conf.default.secure_redirects = 0
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv4.conf.all.secure_redirects=0
# sysctl -w net.ipv4.conf.default.secure_redirects=0
# sysctl -w net.ipv4.route.flush=1
```

## 3.2.4 Ensure suspicious packets are logged (Scored)

Level: L1

Set the following parameters in the /etc/sysctl.conf file:

```text
net.ipv4.conf.all.log_martians = 1
net.ipv4.conf.default.log_martians = 1
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv4.conf.all.log_martians=1
# sysctl -w net.ipv4.conf.default.log_martians=1
# sysctl -w net.ipv4.route.flush=1
```

## 3.2.5 Ensure broadcast ICMP requests are ignored (Scored)

Level: L1

Set the following parameter in the /etc/sysctl.conf file:

```text
net.ipv4.icmp_echo_ignore_broadcasts = 1
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv4.icmp_echo_ignore_broadcasts=1
# sysctl -w net.ipv4.route.flush=1
```

## 3.2.6 Ensure bogus ICMP responses are ignored (Scored)

Level: L1

Set the following parameter in the /etc/sysctl.conf file:

```text
net.ipv4.icmp_ignore_bogus_error_responses = 1
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv4.icmp_ignore_bogus_error_responses=1
# sysctl -w net.ipv4.route.flush=1
```

## 3.2.7 Ensure Reverse Path Filtering is enabled (Scored)

Level: L1

Set the following parameters in the /etc/sysctl.conf file:

```text
net.ipv4.conf.all.rp_filter = 1
net.ipv4.conf.default.rp_filter = 1
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv4.conf.all.rp_filter=1
# sysctl -w net.ipv4.conf.default.rp_filter=1
# sysctl -w net.ipv4.route.flush=1
```

## 3.2.8 Ensure TCP SYN Cookies is enabled (Scored)

Level: L1

Set the following parameter in the /etc/sysctl.conf file:

```text
net.ipv4.tcp_syncookies = 1
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv4.tcp_syncookies=1
# sysctl -w net.ipv4.route.flush=1
```

3.3 IPv6
IPv6 is a networking protocol that supersedes IPv4. It has more routable addresses and has
built in security.  If IPv6 is to be used, follow this section of the benchmark to configure
IPv6, otherwise disable IPv6.

## 3.3.1 Ensure IPv6 router advertisements are not accepted (Scored)

Level: L1

Set the following parameters in the /etc/sysctl.conf file:

```text
net.ipv6.conf.all.accept_ra = 0
net.ipv6.conf.default.accept_ra = 0
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv6.conf.all.accept_ra=0
# sysctl -w net.ipv6.conf.default.accept_ra=0
# sysctl -w net.ipv6.route.flush=1
```

## 3.3.2 Ensure IPv6 redirects are not accepted (Scored)

Level: L1

Set the following parameters in the /etc/sysctl.conf file:

```text
net.ipv6.conf.all.accept_redirects = 0
net.ipv6.conf.default.accept_redirects = 0
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv6.conf.all.accept_redirects=0
# sysctl -w net.ipv6.conf.default.accept_redirects=0
# sysctl -w net.ipv6.route.flush=1
```

## 3.3.3 Ensure IPv6 is disabled (Not Scored)

Level: L1

Edit /etc/default/grub and add 'ipv6.disable=1' to GRUB_CMDLINE_LINUX:

```text
GRUB_CMDLINE_LINUX="ipv6.disable=1"
```

Run the following command to update the grub2 configuration:

```text
# grub2-mkconfig > /boot/grub2/grub.cfg
```

3.4 TCP Wrappers

## 3.4.1 Ensure TCP Wrappers is installed (Scored)

Level: L1

Run the following command to install tcpd:

```text
# zypper install tcpd
```

Notes:
To verify if a service supports TCP Wrappers, run the following command:

```text
# ldd <path-to-daemon> | grep libwrap.so
```

If there is any output, then the service supports TCP Wrappers.

## 3.4.2 Ensure /etc/hosts.allow is configured (Scored)

Level: L1

Run the following command to create /etc/hosts.allow:

```text
# echo "ALL: <net>/<mask>, <net>/<mask>, ..." >/etc/hosts.allow
```

where each \<net\>/\<mask\> combination  (for example, "192.168.1.0/255.255.255.0")
represents one network block in use by your organization that requires access to this
system.
Notes:
Contents of the /etc/hosts.allow file will vary depending on your network configuration.

## 3.4.3 Ensure /etc/hosts.deny is configured (Scored)

Level: L1

Run the following command to create /etc/hosts.deny:

```text
# echo "ALL: ALL" >> /etc/hosts.deny
```

Notes:
Contents of the /etc/hosts.deny file may include additional options depending on your
network configuration.

## 3.4.4 Ensure permissions on /etc/hosts.allow are configured (Scored)

Level: L1

Run the following commands to set permissions on /etc/hosts.allow:

```text
# chown root:root /etc/hosts.allow
# chmod 644 /etc/hosts.allow
```

## 3.4.5 Ensure permissions on /etc/hosts.deny are 644 (Scored)

Level: L1

Run the following commands to set permissions on /etc/hosts.deny:

```text
# chown root:root /etc/hosts.deny
# chmod 644 /etc/hosts.deny
```

3.5 Uncommon Network Protocols
The Linux kernel modules support several network protocols that are not commonly used.
If these protocols are not needed, it is recommended that they be disabled in the kernel.
Note: This should not be considered a comprehensive list of uncommon network protocols,
you may wish to consider additions to those listed here for your environment.

## 3.5.1 Ensure DCCP is disabled (Not Scored)

Level: L1

Edit or create the file /etc/modprobe.d/CIS.conf and add the following line:

```text
install dccp /bin/true
```

## 3.5.2 Ensure SCTP is disabled (Not Scored)

Level: L1

Edit or create the file /etc/modprobe.d/CIS.conf and add the following line:

```text
install sctp /bin/true
```

## 3.5.3 Ensure RDS is disabled (Not Scored)

Level: L1

Edit or create the file /etc/modprobe.d/CIS.conf and add the following line:

```text
install rds /bin/true
```

## 3.5.4 Ensure TIPC is disabled (Not Scored)

Level: L1

Edit or create the file /etc/modprobe.d/CIS.conf and add the following line:

```text
install tipc /bin/true
```

3.6 Firewall Configuration
IPtables is an application that allows a system administrator to configure the IPv4 tables,
chains and rules provided by the Linux kernel firewall.  While several methods of
configuration exist this section is intended only to ensure the resulting IPtables rules are in
place, not how they are configured.  If IPv6 is in use in your environment, similar settings
should be applied to the IP6tables as well.
Note: This section broadly assumes starting with an empty IPtables firewall ruleset
(established by flushing the rules with iptables -F).  Remediation steps included only
affect the live system, you will also need to configure your default firewall configuration to
apply on boot.  Configuration of a live systems firewall directly over a remote connection
will often result in being locked out.  It is advised to have a known good firewall
configuration set to run on boot and to configure an entire firewall structure in a script that
is then run and tested before saving to boot.  The following script will implement the
firewall rules of this section and open port 22(ssh) from anywhere:

```text
#!/bin/bash
# Flush IPtables rules
iptables -F
# Ensure default deny firewall policy
iptables -P INPUT DROP
iptables -P OUTPUT DROP
iptables -P FORWARD DROP
# Ensure loopback traffic is configured
iptables -A INPUT -i lo -j ACCEPT
iptables -A OUTPUT -o lo -j ACCEPT
iptables -A INPUT -s 127.0.0.0/8 -j DROP
# Ensure outbound and established connections are configured
iptables -A OUTPUT -p tcp -m state --state NEW,ESTABLISHED -j ACCEPT
iptables -A OUTPUT -p udp -m state --state NEW,ESTABLISHED -j ACCEPT
iptables -A OUTPUT -p icmp -m state --state NEW,ESTABLISHED -j ACCEPT
iptables -A INPUT -p tcp -m state --state ESTABLISHED -j ACCEPT
iptables -A INPUT -p udp -m state --state ESTABLISHED -j ACCEPT
iptables -A INPUT -p icmp -m state --state ESTABLISHED -j ACCEPT
# Open inbound ssh(tcp port 22) connections
iptables -A INPUT -p tcp --dport 22 -m state --state NEW -j ACCEPT
```

SUSE is distributed with the SuSEFirewall2 service which acts as a front end to
iptables.  The default configuration of SuSEFirewall2 implements a configuration very
similar to that recommended here.  IPTables configuration allows for far more complex
implementations than those listed here which may satisfy the intent of these
recommendations without strictly matching the examples provided.

## 3.6.1 Ensure iptables is installed (Scored)

Level: L1

Run the following command to install iptables:

```text
# zypper install iptables
```

## 3.6.2 Ensure default deny firewall policy (Scored)

Level: L1

Run the following commands to implement a default DROP policy:

```text
# iptables -P INPUT DROP
# iptables -P OUTPUT DROP
# iptables -P FORWARD DROP
```

Notes:
Changing firewall settings while connected over network can result in being locked out of
the system.
Remediation will only affect the active system firewall, be sure to configure the default
policy in your firewall management to apply on boot as well.

## 3.6.3 Ensure loopback traffic is configured (Scored)

Level: L1

Run the following commands to implement the loopback rules:

```text
# iptables -A INPUT -i lo -j ACCEPT
# iptables -A OUTPUT -o lo -j ACCEPT
# iptables -A INPUT -s 127.0.0.0/8 -j DROP
```

Notes:
Changing firewall settings while connected over network can result in being locked out of
the system.
Remediation will only affect the active system firewall, be sure to configure the default
policy in your firewall management to apply on boot as well.

## 3.6.4 Ensure outbound and established connections are configured (Not Scored)

Level: L1

Configure iptables in accordance with site policy.  The following commands will implement
a policy to allow all outbound connections and all established connections:

```text
# iptables -A OUTPUT -p tcp -m state --state NEW,ESTABLISHED -j ACCEPT
# iptables -A OUTPUT -p udp -m state --state NEW,ESTABLISHED -j ACCEPT
# iptables -A OUTPUT -p icmp -m state --state NEW,ESTABLISHED -j ACCEPT
# iptables -A INPUT -p tcp -m state --state ESTABLISHED -j ACCEPT
# iptables -A INPUT -p udp -m state --state ESTABLISHED -j ACCEPT
# iptables -A INPUT -p icmp -m state --state ESTABLISHED -j ACCEPT
```

Notes:
Changing firewall settings while connected over network can result in being locked out of
the system.
Remediation will only affect the active system firewall, be sure to configure the default
policy in your firewall management to apply on boot as well.

## 3.6.5 Ensure firewall rules exist for all open ports (Scored)

Level: L1

For each port identified in the audit which does not have a firewall rule establish a proper
rule for accepting inbound connections:

```text
# iptables -A INPUT -p <protocol> --dport <port> -m state --state NEW -j ACCEPT
```

Notes:
Changing firewall settings while connected over network can result in being locked out of
the system.
Remediation will only affect the active system firewall, be sure to configure the default
policy in your firewall management to apply on boot as well.
The remediation command opens up the port to traffic from all sources.  Consult iptables
documentation and set any restrictions in compliance with site policy.

## 3.7 Ensure wireless interfaces are disabled (Not Scored)

Level: L1 Server , L2 Workstation

Run the following command to disable any wireless interfaces:

```text
# ip link set <interface> down
```

Disable any wireless interfaces in your network configuration.

## 4.1.1.1 Ensure audit log storage size is configured (Not Scored)

Level: L2

Set the following parameter in /etc/audit/auditd.conf in accordance with site policy:

```text
max_log_file = <MB>
```

Notes:
The max_log_file parameter is measured in megabytes.

## 4.1.1.2 Ensure system is disabled when audit logs are full (Scored)

Level: L2

Set the following parameters in /etc/audit/auditd.conf:

```text
space_left_action = email
action_mail_acct = root
admin_space_left_action = halt
```

## 4.1.1.3 Ensure audit logs are not automatically deleted (Scored)

Level: L2

Set the following parameter in /etc/audit/auditd.conf:

```text
max_log_file_action = keep_logs
```

## 4.1.2 Ensure auditd service is enabled (Scored)

Level: L2

Run the following command to enable auditd:

```text
# systemctl enable auditd
```

## 4.1.3 Ensure auditing for processes that start prior to auditd is enabled (Scored)

Level: L2

Edit /etc/default/grub and add audit=1 to GRUB_CMDLINE_LINUX:

```text
GRUB_CMDLINE_LINUX="audit=1"
```

Run the following command to update the grub2 configuration:

```text
# grub2-mkconfig > /boot/grub2/grub.cfg
```

Notes:
This recommendation is designed around the grub bootloader, if LILO or another
bootloader is in use in your environment enact equivalent settings.

## 4.1.4 Ensure events that modify date and time information are collected (Scored)

Level: L2

For 32 bit systems add the following lines to the /etc/audit/audit.rules file:

```text
-a always,exit -F arch=b32 -S adjtimex -S settimeofday -S stime -k time-change
-a always,exit -F arch=b32 -S clock_settime -k time-change
-w /etc/localtime -p wa -k time-change
```

For 64 bit systems add the following lines to the /etc/audit/audit.rules file:

```text
-a always,exit -F arch=b64 -S adjtimex -S settimeofday -k time-change
-a always,exit -F arch=b32 -S adjtimex -S settimeofday -S stime -k time-change
-a always,exit -F arch=b64 -S clock_settime -k time-change
-a always,exit -F arch=b32 -S clock_settime -k time-change
-w /etc/localtime -p wa -k time-change
```

## 4.1.5 Ensure events that modify user/group information are collected (Scored)

Level: L2

Add the following lines to the /etc/audit/audit.rules file:

```text
-w /etc/group -p wa -k identity
-w /etc/passwd -p wa -k identity
-w /etc/gshadow -p wa -k identity
-w /etc/shadow -p wa -k identity
-w /etc/security/opasswd -p wa -k identity
```

## 4.1.6 Ensure events that modify the system's network environment are collected (Scored)

Level: L2

For 32 bit systems add the following lines to the /etc/audit/audit.rules file:

```text
-a always,exit -F arch=b32 -S sethostname -S setdomainname -k system-locale
-w /etc/issue -p wa -k system-locale
-w /etc/issue.net -p wa -k system-locale
-w /etc/hosts -p wa -k system-locale
-w /etc/sysconfig/network -p wa -k system-locale
```

For 64 bit systems add the following lines to the /etc/audit/audit.rules file:

```text
-a always,exit -F arch=b64 -S sethostname -S setdomainname -k system-locale
-a always,exit -F arch=b32 -S sethostname -S setdomainname -k system-locale
-w /etc/issue -p wa -k system-locale
-w /etc/issue.net -p wa -k system-locale
-w /etc/hosts -p wa -k system-locale
-w /etc/sysconfig/network -p wa -k system-locale
```

## 4.1.7 Ensure events that modify the system's Mandatory Access Controls are collected (Scored)

Level: L2

Add the following line to the /etc/audit/audit.rules file:

```text
-w /etc/selinux/ -p wa -k MAC-policy
```

## 4.1.8 Ensure login and logout events are collected (Scored)

Level: L2

Add the following lines to the /etc/audit/audit.rules file:

```text
-w /var/log/lastlog -p wa -k logins
-w /var/run/faillock/ -p wa -k logins
```

## 4.1.9 Ensure session initiation information is collected (Scored)

Level: L2

Add the following lines to the /etc/audit/audit.rules file:

```text
-w /var/run/utmp -p wa -k session
-w /var/log/wtmp -p wa -k session
-w /var/log/btmp -p wa -k session
```

Notes:
The last command can be used to read /var/log/wtmp (last with no parameters)
and /var/run/utmp (last -f /var/run/utmp)

## 4.1.10 Ensure discretionary access control permission modification events are collected (Scored)

Level: L2

For 32 bit systems add the following lines to the /etc/audit/audit.rules file:

```text
-a always,exit -F arch=b32 -S chmod -S fchmod -S fchmodat -F auid>=1000 -F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b32 -S chown -S fchown -S fchownat -S lchown -F auid>=1000 -F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b32 -S setxattr -S lsetxattr -S fsetxattr -S removexattr -S lremovexattr -S fremovexattr -F auid>=1000 -F auid!=4294967295 -k perm_mod
```

For 64 bit systems add the following lines to the /etc/audit/audit.rules file:

```text
-a always,exit -F arch=b64 -S chmod -S fchmod -S fchmodat -F auid>=1000 -F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b32 -S chmod -S fchmod -S fchmodat -F auid>=1000 -F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b64 -S chown -S fchown -S fchownat -S lchown -F auid>=1000 -F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b32 -S chown -S fchown -S fchownat -S lchown -F auid>=1000 -F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b64 -S setxattr -S lsetxattr -S fsetxattr -S removexattr -S lremovexattr -S fremovexattr -F auid>=1000 -F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b32 -S setxattr -S lsetxattr -S fsetxattr -S removexattr -S lremovexattr -S fremovexattr -F auid>=1000 -F auid!=4294967295 -k perm_mod
```

## 4.1.11 Ensure unsuccessful unauthorized file access attempts are collected (Scored)

Level: L2

For 32 bit systems add the following lines to the /etc/audit/audit.rules file:

```text
-a always,exit -F arch=b32 -S creat -S open -S openat -S truncate -S ftruncate -F exit=-EACCES -F auid>=1000 -F auid!=4294967295 -k access
-a always,exit -F arch=b32 -S creat -S open -S openat -S truncate -S ftruncate -F exit=-EPERM -F auid>=1000 -F auid!=4294967295 -k access
```

For 64 bit systems add the following lines to the /etc/audit/audit.rules file:

```text
-a always,exit -F arch=b64 -S creat -S open -S openat -S truncate -S ftruncate -F exit=-EACCES -F auid>=1000 -F auid!=4294967295 -k access
-a always,exit -F arch=b32 -S creat -S open -S openat -S truncate -S ftruncate -F exit=-EACCES -F auid>=1000 -F auid!=4294967295 -k access
-a always,exit -F arch=b64 -S creat -S open -S openat -S truncate -S ftruncate -F exit=-EPERM -F auid>=1000 -F auid!=4294967295 -k access
-a always,exit -F arch=b32 -S creat -S open -S openat -S truncate -S ftruncate -F exit=-EPERM -F auid>=1000 -F auid!=4294967295 -k access
```

## 4.1.12 Ensure use of privileged commands is collected (Scored)

Level: L2

To remediate this issue, the system administrator will have to execute a find command to
locate all the privileged programs and then add an audit line for each one of them. The
audit parameters associated with this are as follows:
-F path=" $1 " - will populate each file name found through the find command and
processed by awk.
-F perm=x - will write an audit record if the file is executed.
-F auid\>=1000 - will write a record if the user executing the command is not a privileged
user.
-F auid!= 4294967295 - will ignore Daemon events
All audit records should be tagged with the identifier "privileged".
Run the following command replacing \<partition\> with a list of partitions where programs
can be executed from on your system:

```text
# find <partition> -xdev \( -perm -4000 -o -perm -2000 \) -type f | awk '{print "-a always,exit -F path=" $1 " -F perm=x -F auid>=1000 -F auid!=4294967295 -k privileged" }'
```

Add all resulting lines to the /etc/audit/audit.rules file.

## 4.1.13 Ensure successful file system mounts are collected (Scored)

Level: L2

For 32 bit systems add the following lines to the /etc/audit/audit.rules file:

```text
-a always,exit -F arch=b32 -S mount -F auid>=1000 -F auid!=4294967295 -k mounts
```

For 64 bit systems add the following lines to the /etc/audit/audit.rules file:

```text
-a always,exit -F arch=b64 -S mount -F auid>=1000 -F auid!=4294967295 -k mounts
-a always,exit -F arch=b32 -S mount -F auid>=1000 -F auid!=4294967295 -k mounts
```

Notes:
This tracks successful and unsuccessful mount commands. File system mounts do not have
to come from external media and this action still does not verify write (e.g. CD ROMS).

## 4.1.14 Ensure file deletion events by users are collected (Scored)

Level: L2

For 32 bit systems add the following lines to the /etc/audit/audit.rules file:

```text
-a always,exit -F arch=b32 -S unlink -S unlinkat -S rename -S renameat -F auid>=1000 -F auid!=4294967295 -k delete
```

For 64 bit systems add the following lines to the /etc/audit/audit.rules file:

```text
-a always,exit -F arch=b64 -S unlink -S unlinkat -S rename -S renameat -F auid>=1000 -F auid!=4294967295 -k delete
-a always,exit -F arch=b32 -S unlink -S unlinkat -S rename -S renameat -F auid>=1000 -F auid!=4294967295 -k delete
```

Notes:
At a minimum, configure the audit system to collect file deletion events for all users and
root.

## 4.1.15 Ensure changes to system administration scope (sudoers) is collected (Scored)

Level: L2

Add the following line to the /etc/audit/audit.rules file:

```text
-w /etc/sudoers -p wa -k scope
-w /etc/sudoers.d -p wa -k scope
```

## 4.1.16 Ensure system administrator actions (sudolog) are collected (Scored)

Level: L2

Add the following lines to the /etc/audit/audit.rules file:

```text
-w /var/log/sudo.log -p wa -k actions
```

Notes:
The system must be configured with su disabled (See Item 5.6 Ensure access to the su
command is restricted) to force all command execution through sudo. This will not be
effective on the console, as administrators can log in as root.

## 4.1.17 Ensure kernel module loading and unloading is collected (Scored)

Level: L2

For 32 bit systems add the following lines to the /etc/audit/audit.rules file:

```text
-w /sbin/insmod -p x -k modules
-w /sbin/rmmod -p x -k modules
-w /sbin/modprobe -p x -k modules
-a always,exit -F arch=b32 -S init_module -S delete_module -k modules
```

For 64 bit systems add the following lines to the /etc/audit/audit.rules file:

```text
-w /sbin/insmod -p x -k modules
-w /sbin/rmmod -p x -k modules
-w /sbin/modprobe -p x -k modules
-a always,exit -F arch=b64 -S init_module -S delete_module -k modules
```

## 4.1.18 Ensure the audit configuration is immutable (Scored)

Level: L2

Add the following line to the end of the/etc/audit/audit.rules file.

```text
-e 2
```

4.2 Configure Logging
Logging services should be configured to prevent information leaks and to aggregate logs
on a remote server so that they can be reviewed in the event of a system compromise and
ease log analysis.
4.2.1 Configure rsyslog
The rsyslog software is recommended as a replacement for the syslogd daemon and
provides improvements over syslogd, such as connection-oriented (i.e. TCP) transmission
of logs, the option to log to database formats, and the encryption of log data en route to a
central logging server.
Note: This section only applies if rsyslog is installed on the system.

## 4.2.1.1 Ensure rsyslog Service is enabled (Scored)

Level: L1

Run the following command to enable rsyslog:

```text
# systemctl enable rsyslog
```

## 4.2.1.2 Ensure logging is configured (Not Scored)

Level: L1

Edit the following lines in the /etc/rsyslog.conf file as appropriate for your
environment:

```text
*.emerg                                  :omusrmsg:*
mail.*                                  -/var/log/mail
mail.info                               -/var/log/mail.info
mail.warning                            -/var/log/mail.warn
mail.err                                 /var/log/mail.err
news.crit                               -/var/log/news/news.crit
news.err                                -/var/log/news/news.err
news.notice                             -/var/log/news/news.notice
*.=warning;*.=err                       -/var/log/warn
*.crit                                   /var/log/warn
*.*;mail.none;news.none                 -/var/log/messages
local0,local1.*                         -/var/log/localmessages
local2,local3.*                         -/var/log/localmessages
local4,local5.*                         -/var/log/localmessages
local6,local7.*                         -/var/log/localmessages
```

Run the following command to restart rsyslogd:

```text
# pkill -HUP rsyslogd
```

## 4.2.1.3 Ensure rsyslog default file permissions configured (Scored)

Level: L1

Edit the /etc/rsyslog.conf and set $FileCreateMode to 0640 or more restrictive:

```text
$FileCreateMode 0640
```

## 4.2.1.4 Ensure rsyslog is configured to send logs to a remote log host (Scored)

Level: L1

Edit the /etc/rsyslog.conf file and add the following line (where loghost.example.com is
the name of your central log host).

```text
*.* @@loghost.example.com
```

Run the following command to restart rsyslog:

```text
# pkill -HUP rsyslogd
```

## 4.2.1.5 Ensure remote rsyslog messages are only accepted on designated log hosts. (Not Scored)

Level: L1

For hosts that are designated as log hosts, edit the /etc/rsyslog.conf file and un-
comment or add the following lines:

```text
$ModLoad imtcp.so
$InputTCPServerRun 514
```

For hosts that are not designated as log hosts, edit the /etc/rsyslog.conf file and
comment or remove the following lines:

```text
# $ModLoad imtcp.so
# $InputTCPServerRun 514
```

Run the following command to restart rsyslogd:

```text
# pkill -HUP rsyslogd
```

## 4.2.2.1 Ensure syslog-ng service is enabled (Scored)

Level: L1

Run the following command to enable syslog-ng:

```text
# systemctl enable syslog-ng
```

## 4.2.2.2 Ensure logging is configured (Not Scored)

Level: L1

Edit the log lines in the /etc/syslog-ng/syslog-ng.conf file as appropriate for your
environment:

```text
log { source(src); source(chroots); filter(f_console); destination(console); };
log { source(src); source(chroots); filter(f_console); destination(xconsole); };
log { source(src); source(chroots); filter(f_newscrit); destination(newscrit); };
log { source(src); source(chroots); filter(f_newserr); destination(newserr); };
log { source(src); source(chroots); filter(f_newsnotice); destination(newsnotice); }; log { source(src); source(chroots); filter(f_mailinfo); destination(mailinfo); };
log { source(src); source(chroots); filter(f_mailwarn); destination(mailwarn); };
log { source(src); source(chroots); filter(f_mailerr);  destination(mailerr); };
log { source(src); source(chroots); filter(f_mail); destination(mail); };
log { source(src); source(chroots); filter(f_acpid); destination(acpid); flags(final); };
log { source(src); source(chroots); filter(f_acpid_full); destination(devnull); flags(final); };
log { source(src); source(chroots); filter(f_acpid_old); destination(acpid); flags(final); };
log { source(src); source(chroots); filter(f_netmgm); destination(netmgm); flags(final); };
log { source(src); source(chroots); filter(f_local); destination(localmessages); }; log { source(src); source(chroots); filter(f_messages); destination(messages); };
log { source(src); source(chroots); filter(f_iptables); destination(firewall); };
log { source(src); source(chroots); filter(f_warn); destination(warn); };
```

Run the following command to restart syslog-ng:

```text
# pkill -HUP syslog-ng
```

## 4.2.2.3 Ensure syslog-ng default file permissions configured (Scored)

Level: L1

Edit the /etc/syslog-ng/syslog-ng.conf and set perm option to 0640 or more restrictive:

```text
options { chain_hostnames(off); flush_lines(0); perm(0640); stats_freq(3600); threaded(yes); };
```

## 4.2.2.4 Ensure syslog-ng is configured to send logs to a remote log host (Not Scored)

Level: L1

Edit the /etc/syslog-ng/syslog-ng.conf file and add the following lines (where
logfile.example.com is the name of your central log host).

```text
destination logserver { tcp("logfile.example.com" port(514)); };
log { source(src); destination(logserver); };
```

Run the following command to restart syslog-ng:

```text
# pkill -HUP syslog-ng
```

## 4.2.2.5 Ensure remote syslog-ng messages are only accepted on designated log hosts (Not Scored)

Level: L1

On designated log hosts edit the /etc/syslog-ng/syslog-ng.conf file and configure the
following lines are appropriately:

```text
source net{ tcp(); };
destination remote { file("/var/log/remote/${FULLHOST}-log"); };
log { source(net); destination(remote); };
```

On non designated log hosts edit the /etc/syslog-ng/syslog-ng.conf file and remove or
edit any sources that accept network sourced log messages.
Run the following command to restart syslog-ng:

```text
# pkill -HUP syslog-ng
```

## 4.2.3 Ensure rsyslog or syslog-ng is installed (Scored)

Level: L1

Install rsyslog or syslog-ng using one of the following commands:

```text
# zypper install rsyslog
# zypper install syslog-ng
```

## 4.2.4 Ensure permissions on all logfiles are configured (Scored)

Level: L1

Run the following command to set permissions on all existing log files:

```text
# find /var/log -type f -exec chmod g-wx,o-rwx {} +
```

Notes:
You may also need to change the configuration for your logging software or services for any
logs that had incorrect permissions.

## 4.3 Ensure logrotate is configured (Not Scored)

Level: L1

Edit /etc/logrotate.conf and /etc/logrotate.d/* to ensure logs are rotated according
to site policy.
5 Access, Authentication and Authorization
5.1 Configure cron

## 5.1.1 Ensure cron daemon is enabled (Scored)

Level: L1

Run the following command to enable cron:

```text
# systemctl enable cron
```

## 5.1.2 Ensure permissions on /etc/crontab are configured (Scored)

Level: L1

Run the following commands to set ownership and permissions on /etc/crontab:

```text
# chown root:root /etc/crontab
# chmod og-rwx /etc/crontab
```

## 5.1.3 Ensure permissions on /etc/cron.hourly are configured (Scored)

Level: L1

Run the following commands to set ownership and permissions on /etc/cron.hourly:

```text
# chown root:root /etc/cron.hourly
# chmod og-rwx /etc/cron.hourly
```

## 5.1.4 Ensure permissions on /etc/cron.daily are configured (Scored)

Level: L1

Run the following commands to set ownership and permissions on /etc/cron.daily:

```text
# chown root:root /etc/cron.daily
# chmod og-rwx /etc/cron.daily
```

## 5.1.5 Ensure permissions on /etc/cron.weekly are configured (Scored)

Level: L1

Run the following commands to set ownership and permissions on /etc/cron.weekly:

```text
# chown root:root /etc/cron.weekly
# chmod og-rwx /etc/cron.weekly
```

## 5.1.6 Ensure permissions on /etc/cron.monthly are configured (Scored)

Level: L1

Run the following commands to set ownership and permissions on /etc/cron.monthly:

```text
# chown root:root /etc/cron.monthly
# chmod og-rwx /etc/cron.monthly
```

## 5.1.7 Ensure permissions on /etc/cron.d are configured (Scored)

Level: L1

Run the following commands to set ownership and permissions on /etc/cron.d:

```text
# chown root:root /etc/cron.d
# chmod og-rwx /etc/cron.d
```

## 5.1.8 Ensure at/cron is restricted to authorized users (Scored)

Level: L1

Run the following commands to remove /etc/cron.deny and /etc/at.deny and create and
set permissions and ownership for /etc/cron.allow and /etc/at.allow:

```text
# rm /etc/cron.deny
# rm /etc/at.deny
# touch /etc/cron.allow
# touch /etc/at.allow
# chmod og-rwx /etc/cron.allow
# chmod og-rwx /etc/at.allow
# chown root:root /etc/cron.allow
# chown root:root /etc/at.allow
```

5.2 SSH Server Configuration
SSH is a secure, encrypted replacement for common login services such as telnet, ftp,
rlogin, rsh, and rcp.  It is strongly recommended that sites abandon older clear-text login
protocols and use SSH to prevent session hijacking and sniffing of sensitive data off the
network.
Note: The recommendations in this section only apply if the SSH daemon is installed on the
system, if remote access is not required the SSH daemon can be removed and this section
skipped.
Note: Once all configuration changes have been made to /etc/ssh/sshd_config, the sshd
configuration must be reloaded:

```text
# service sshd reload
```

## 5.2.1 Ensure permissions on /etc/ssh/sshd_config are configured (Scored)

Level: L1

Run the following commands to set ownership and permissions on /etc/ssh/sshd_config:

```text
# chown root:root /etc/ssh/sshd_config
# chmod og-rwx /etc/ssh/sshd_config
```

## 5.2.2 Ensure SSH Protocol is set to 2 (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
Protocol 2
```

## 5.2.3 Ensure SSH LogLevel is set to INFO (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
LogLevel INFO
```

## 5.2.4 Ensure SSH X11 forwarding is disabled (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
X11Forwarding no
```

## 5.2.5 Ensure SSH MaxAuthTries is set to 4 or less (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
MaxAuthTries 4
```

## 5.2.6 Ensure SSH IgnoreRhosts is enabled (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
IgnoreRhosts yes
```

## 5.2.7 Ensure SSH HostbasedAuthentication is disabled (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
HostbasedAuthentication no
```

## 5.2.8 Ensure SSH root login is disabled (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
PermitRootLogin no
```

## 5.2.9 Ensure SSH PermitEmptyPasswords is disabled (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
PermitEmptyPasswords no
```

## 5.2.10 Ensure SSH PermitUserEnvironment is disabled (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
PermitUserEnvironment no
```

## 5.2.11 Ensure only approved ciphers are used (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
Ciphers aes256-ctr,aes192-ctr,aes128-ctr
```

## 5.2.12 Ensure only approved MAC algorithms are used (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter in accordance with site
policy.  The following includes all supported and accepted MACs:

```text
MACs hmac-sha2-512-etm@openssh.com,hmac-sha2-256-etm@openssh.com,umac-128-etm@openssh.com,hmac-sha2-512,hmac-sha2-256,umac-128@openssh.com
```

## 5.2.13 Ensure SSH Idle Timeout Interval is configured (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameters as follows:

```text
ClientAliveInterval 300
ClientAliveCountMax 0
```

## 5.2.14 Ensure SSH LoginGraceTime is set to one minute or less (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
LoginGraceTime 60
```

## 5.2.15 Ensure SSH access is limited (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set one or more of the parameter as follows:

```text
AllowUsers <userlist>
AllowGroups <grouplist>
DenyUsers <userlist>
DenyGroups <grouplist>
```

## 5.2.16 Ensure SSH warning banner is configured (Scored)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
Banner /etc/issue.net
```

5.3 Configure PAM
PAM (Pluggable Authentication Modules) is a service that implements modular
authentication modules on UNIX systems. PAM is implemented as a set of shared objects
that are loaded and executed when a program needs to authenticate a user. Files for PAM
are typically located in the /etc/pam.d directory. PAM must be carefully configured to
secure system authentication. While this section covers some of PAM, please consult other
PAM resources to fully understand the configuration capabilities.

## 5.3.1 Ensure password creation requirements are configured (Scored)

Level: L1

Edit the /etc/pam.d/common-password file to include the appropriate options for
pam_cracklib.so and to conform to site policy:

```text
password requisite pam_cracklib.so try_first_pass retry=3 minlen=14 dcredit=-1 ucredit=-1 ocredit=-1 lcredit=-1
```

Notes:
pam-config may overwrite any changes made as part of this recommendation.  It is
advisable to maintain a backup and audit this recommendation anytime pam-config is
used.

## 5.3.2 Ensure lockout for failed password attempts is configured (Scored)

Level: L1

Edit the /etc/pam.d/common-auth file and add the following pam_tally2.so line:

```text
auth required pam_tally2.so onerr=fail audit silent deny=5 unlock_time=900
```

Edit the /etc/pam.d/common-account file and add the following pam_tally2.so line:

```text
account required pam_tally2.so
```

Notes:
Additional module options may be set, recommendation only covers those listed here.
If a user has been locked out because they have reached the maximum consecutive failure
count defined by deny= in the pam_tally2.so module, the user can be unlocked by issuing
the command pam_tally2 -u \<username\> --reset.  This command sets the failed count to 0,
effectively unlocking the user.

## 5.3.3 Ensure password reuse is limited (Scored)

Level: L1

Edit the /etc/pam.d/common-password file to include the remember option and conform to
site policy as shown:

```text
password required pam_pwhistory.so remember=5
```

Notes:
Additional module options may be set, recommendation only covers those listed here.

## 5.3.4 Ensure password hashing algorithm is SHA-512 (Scored)

Level: L1

Edit the /etc/pam.d/common-password file to include the sha512 option for pam_unix.so
as shown:

```text
password required pam_unix.so sha512
```

Notes:
Additional module options may be set, recommendation only covers those listed here.
If it is determined that the password algorithm being used is not SHA-512, once it is
changed, it is recommended that all user ID's be immediately expired and forced to change
their passwords on next login. To accomplish that, the following commands can be used.
Any system accounts that need to be expired should be carefully done separately by the
system administrator to prevent any potential problems.

```text
# cat /etc/passwd | awk -F: '( $3 >= 1000 && $1 != "nfsnobody" ) { print $1 }' | xargs -n 1 chage -d 0
```

5.4 User Accounts and Environment
This section provides guidance on setting up secure defaults for system and user accounts
and their environment.
5.4.1 Set Shadow Password Suite Parameters
While a majority of the password control parameters have been moved to PAM, some
parameters are still available through the shadow password suite.  Any changes made to
/etc/login.defs will only be applied if the usermod command is used.  If user IDs are
added a different way, use the chage command to effect changes to individual user IDs.

## 5.4.1.1 Ensure password expiration is 90 days or less (Scored)

Level: L1

Set the PASS_MAX_DAYS parameter to 90 in /etc/login.defs:

```text
PASS_MAX_DAYS 90
```

Modify user parameters for all users with a password set to match:

```text
# chage --maxdays 90 <user>
```

Notes:
You can also check this setting in /etc/shadow directly.  The 5th field should be 90 or less
for all users with a password.

## 5.4.1.2 Ensure minimum days between password changes is 7 or more (Scored)

Level: L1

Set the PASS_MIN_DAYS parameter to 7 in /etc/login.defs:

```text
PASS_MIN_DAYS 7
```

Modify user parameters for all users with a password set to match:

```text
# chage --mindays 7 <user>
```

Notes:
You can also check this setting in /etc/shadow directly.  The 5th field should be 7 or more
for all users with a password.

## 5.4.1.3 Ensure password expiration warning days is 7 or more (Scored)

Level: L1

Set the PASS_WARN_AGE parameter to 7 in /etc/login.defs:

```text
PASS_WARN_AGE 7
```

Modify user parameters for all users with a password set to match:

```text
# chage --warndays 7 <user>
```

Notes:
You can also check this setting in /etc/shadow directly.  The 6th field should be 7 or more
for all users with a password.

## 5.4.1.4 Ensure inactive password lock is 30 days or less (Scored)

Level: L1

Run the following command to set the default password inactivity period to 30 days:

```text
# useradd -D -f 30
```

Modify user parameters for all users with a password set to match:

```text
# chage --inactive 30 <user>
```

Notes:
You can also check this setting in /etc/shadow directly.  The 7th field should be 30 or less
for all users with a password.

## 5.4.2 Ensure system accounts are non-login (Scored)

Level: L1

Set the shell for any accounts returned by the audit script to /sbin/nologin:

```text
# usermod -s /sbin/nologin <user>
```

The following script will automatically set all user shells required to /sbin/nologin and
lock the sync, shutdown, and halt users:

```text
#!/bin/bash
for user in `awk -F: '($3 < 1000) {print $1 }' /etc/passwd`; do
  if [ $user != "root" ]; then
    usermod -L $user
    if [ $user != "sync" ] && [ $user != "shutdown" ] && [ $user != "halt" ]; then
      usermod -s /sbin/nologin $user
    fi
  fi
done
```

## 5.4.3 Ensure default group for the root account is GID 0 (Scored)

Level: L1

Run the following command to set the root user default group to GID 0:

```text
# usermod -g 0 root
```

## 5.4.4 Ensure default user umask is 027 or more restrictive (Scored)

Level: L1

Edit the /etc/bash.bashrc.local and /etc/profile.local files (and the appropriate files
for any other shell supported on your system) and add or edit any umask parameters as
follows:

```text
umask 027
```

Notes:
The audit and remediation in this recommendation apply to bash and shell. If other shells
are supported on the system, it is recommended that their configuration files also are
checked.
Other methods of setting a default user umask exist however the shell configuration files
are the last run and will override other settings if they exist therefor our recommendation
is to configure in the shell configuration files.  If other methods are in use in your
environment they should be audited and the shell configs should be verified to not
override.

## 5.5 Ensure root login is restricted to system console (Not Scored)

Level: L1

Remove entries for any consoles that are not in a physically secure location.

## 5.6 Ensure access to the su command is restricted (Scored)

Level: L1

Add the following line to the /etc/pam.d/su file:

```text
auth required pam_wheel.so use_uid
```

Create a comma separated list of users in the wheel statement in the /etc/group file:

```text
wheel:x:10:root,<user list>
```

6 System Maintenance
Recommendations in this section are intended as maintenance and are intended to be
checked on a frequent basis to ensure system stability.  Many recommendations do not
have quick remediations and require investigation into the cause and best fix available and
may indicate an attempted breach of system security.
6.1 System File Permissions
This section provides guidance on securing aspects of system files and directories.

## 6.1.1 Audit system file permissions (Not Scored)

Level: L2

Correct any discrepancies found and rerun the audit until output is clean or risk is
mitigated or accepted.

## 6.1.2 Ensure permissions on /etc/passwd are configured (Scored)

Level: L1

Run the following command to set permissions on /etc/passwd:

```text
# chown root:root /etc/passwd
# chmod 644 /etc/passwd
```

## 6.1.3 Ensure permissions on /etc/shadow are configured (Scored)

Level: L1

Run the following commands to set permissions on /etc/shadow:

```text
# chown root:root /etc/shadow
# chmod 000 /etc/shadow
```

## 6.1.4 Ensure permissions on /etc/group are configured (Scored)

Level: L1

Run the following command to set permissions on /etc/group:

```text
# chown root:root /etc/group
# chmod 644 /etc/group
```

## 6.1.5 Ensure permissions on /etc/passwd- are configured (Scored)

Level: L1

Run the following command to set permissions on /etc/passwd-:

```text
# chown root:root /etc/passwd-
# chmod 600 /etc/passwd-
```

## 6.1.6 Ensure permissions on /etc/shadow- are configured (Scored)

Level: L1

Run the following command to set permissions on /etc/shadow-:

```text
# chown root:root /etc/shadow-
# chmod 600 /etc/shadow-
```

## 6.1.7 Ensure permissions on /etc/group- are configured (Scored)

Level: L1

Run the following command to set permissions on /etc/group-:

```text
# chown root:root /etc/group-
# chmod 600 /etc/group-
```

## 6.1.8 Ensure no world writable files exist (Scored)

Level: L1

Removing write access for the "other" category (chmod o-w \<filename\>) is advisable, but
always consult relevant vendor documentation to avoid breaking any application
dependencies on a given file.

## 6.1.9 Ensure no unowned files or directories exist (Scored)

Level: L1

Locate files that are owned by users or groups not listed in the system configuration files,
and reset the ownership of these files to some active user on the system as appropriate.

## 6.1.10 Ensure no ungrouped files or directories exist (Scored)

Level: L1

Locate files that are owned by users or groups not listed in the system configuration files,
and reset the ownership of these files to some active user on the system as appropriate.

## 6.1.11 Audit SUID executables (Not Scored)

Level: L1

Ensure that no rogue SUID programs have been introduced into the system. Review the
files returned by the action in the Audit section and confirm the integrity of these binaries.

## 6.1.12 Audit SGID executables (Not Scored)

Level: L1

Ensure that no rogue SGID programs have been introduced into the system. Review the
files returned by the action in the Audit section and confirm the integrity of these binaries.
6.2 User and Group Settings
This section provides guidance on securing aspects of the users and groups.

## 6.2.1 Ensure password fields are not empty (Scored)

Level: L1

If any accounts in the /etc/shadow file do not have a password, run the following
command to lock the account until it can be determined why it does not have a password:

```text
# passwd -l <username>
```

Also, check to see if the account is logged in and investigate what it is being used for to
determine if it needs to be forced off.

## 6.2.2 Ensure no legacy "+" entries exist in /etc/passwd (Scored)

Level: L1

Remove any legacy '+' entries from /etc/passwd if they exist.

## 6.2.3 Ensure no legacy "+" entries exist in /etc/shadow (Scored)

Level: L1

Remove any legacy '+' entries from /etc/shadow if they exist.

## 6.2.4 Ensure no legacy "+" entries exist in /etc/group (Scored)

Level: L1

Remove any legacy '+' entries from /etc/group if they exist.

## 6.2.5 Ensure root is the only UID 0 account (Scored)

Level: L1

Remove any users other than root with UID 0 or assign them a new UID if appropriate.

## 6.2.6 Ensure root PATH Integrity (Scored)

Level: L1

Correct or justify any items discovered in the Audit step.

## 6.2.7 Ensure all users' home directories exist (Scored)

Level: L1

If any users' home directories do not exist, create them and make sure the respective user
owns the directory.  Users without an assigned home directory should be removed or
assigned a home directory as appropriate.

## 6.2.8 Ensure users' home directories permissions are 750 or more restrictive (Scored)

Level: L1

Making global modifications to user home directories without alerting the user community
can result in unexpected outages and unhappy users. Therefore, it is recommended that a
monitoring policy be established to report user file permissions and determine the action
to be taken in accordance with site policy.

## 6.2.9 Ensure users own their home directories (Scored)

Level: L1

Change the ownership of any home directories that are not owned by the defined user to
the correct user.

## 6.2.10 Ensure users' dot files are not group or world writable (Scored)

Level: L1

Making global modifications to users' files without alerting the user community can result
in unexpected outages and unhappy users. Therefore, it is recommended that a monitoring
policy be established to report user dot file permissions and determine the action to be
taken in accordance with site policy.

## 6.2.11 Ensure no users have .forward files (Scored)

Level: L1

Making global modifications to users' files without alerting the user community can result
in unexpected outages and unhappy users. Therefore, it is recommended that a monitoring
policy be established to report user .forward files and determine the action to be taken in
accordance with site policy.

## 6.2.12 Ensure no users have .netrc files (Scored)

Level: L1

Making global modifications to users' files without alerting the user community can result
in unexpected outages and unhappy users. Therefore, it is recommended that a monitoring
policy be established to report user .netrc files and determine the action to be taken in
accordance with site policy.

## 6.2.13 Ensure users' .netrc Files are not group or world accessible (Scored)

Level: L1

Making global modifications to users' files without alerting the user community can result
in unexpected outages and unhappy users. Therefore, it is recommended that a monitoring
policy be established to report user .netrc file permissions and determine the action to be
taken in accordance with site policy.
Notes:
While the complete removal of .netrc files is recommended if any are required on the
system secure permissions must be applied.

## 6.2.14 Ensure no users have .rhosts files (Scored)

Level: L1

Making global modifications to users' files without alerting the user community can result
in unexpected outages and unhappy users. Therefore, it is recommended that a monitoring
policy be established to report user .rhosts files and determine the action to be taken in
accordance with site policy.

## 6.2.15 Ensure all groups in /etc/passwd exist in /etc/group (Scored)

Level: L1

Analyze the output of the Audit step above and perform the appropriate action to correct
any discrepancies found.

## 6.2.16 Ensure no duplicate UIDs exist (Scored)

Level: L1

Based on the results of the audit script, establish unique UIDs and review all files owned by
the shared UIDs to determine which UID they are supposed to belong to.

## 6.2.17 Ensure no duplicate GIDs exist (Scored)

Level: L1

Based on the results of the audit script, establish unique GIDs and review all files owned by
the shared GID to determine which group they are supposed to belong to.
Notes:
You can also use the grpck command to check for other inconsistencies in the /etc/group
file.

## 6.2.18 Ensure no duplicate user names exist (Scored)

Level: L1

Based on the results of the audit script, establish unique user names for the users. File
ownerships will automatically reflect the change as long as the users have unique UIDs.

## 6.2.19 Ensure no duplicate group names exist (Scored)

Level: L1

Based on the results of the audit script, establish unique names for the user groups. File
group ownerships will automatically reflect the change as long as the groups have unique
GIDs.
Appendix: Summary Table
Control Set
Correctly
Yes No
1 Initial Setup
1.1 Filesystem Configuration
1.1.1 Disable unused filesystems
1.1.1.1 Ensure mounting of cramfs filesystems is disabled (Scored)  
1.1.1.2 Ensure mounting of freevxfs filesystems is disabled (Scored)  
1.1.1.3 Ensure mounting of jffs2 filesystems is disabled (Scored)  
1.1.1.4 Ensure mounting of hfs filesystems is disabled (Scored)  
1.1.1.5 Ensure mounting of hfsplus filesystems is disabled (Scored)  
1.1.1.6 Ensure mounting of squashfs filesystems is disabled (Scored)  
1.1.1.7 Ensure mounting of udf filesystems is disabled (Scored)  
1.1.1.8 Ensure mounting of FAT filesystems is disabled (Scored)  
1.1.2 Ensure separate partition exists for /tmp (Scored)  
1.1.3 Ensure nodev option set on /tmp partition (Scored)  
1.1.4 Ensure nosuid option set on /tmp partition (Scored)  
1.1.5 Ensure noexec option set on /tmp partition (Scored)  
1.1.6 Ensure separate partition exists for /var (Scored)  
1.1.7 Ensure separate partition exists for /var/tmp (Scored)  
1.1.8 Ensure nodev option set on /var/tmp partition (Scored)  
1.1.9 Ensure nosuid option set on /var/tmp partition (Scored)  
1.1.10 Ensure noexec option set on /var/tmp partition (Scored)  
1.1.11 Ensure separate partition exists for /var/log (Scored)  
1.1.12 Ensure separate partition exists for /var/log/audit (Scored)  
1.1.13 Ensure separate partition exists for /home (Scored)  
1.1.14 Ensure nodev option set on /home partition (Scored)  
1.1.15 Ensure nodev option set on /dev/shm partition (Scored)  
1.1.16 Ensure nosuid option set on /dev/shm partition (Scored)  
1.1.17 Ensure noexec option set on /dev/shm partition (Scored)  
1.1.18 Ensure nodev option set on removable media partitions (Not
 
Scored)
1.1.19 Ensure nosuid option set on removable media partitions (Not
 
Scored)
1.1.20 Ensure noexec option set on removable media partitions (Not
 
Scored)
1.1.21 Ensure sticky bit is set on all world-writable directories
 
(Scored)
1.1.22 Disable Automounting (Scored)  
1.2 Configure Software Updates
1.2.1 Ensure package manager repositories are configured (Not
 
Scored)
1.2.2 Ensure GPG keys are configured (Not Scored)  
1.3 Filesystem Integrity Checking
1.3.1 Ensure AIDE is installed (Scored)  
1.3.2 Ensure filesystem integrity is regularly checked (Scored)  
1.4 Secure Boot Settings
1.4.1 Ensure permissions on bootloader config are configured
 
(Scored)
 1.4.2 Ensure bootloader password is set (Scored)
1.4.3 Ensure authentication required for single user mode (Not
 
Scored)
1.5 Additional Process Hardening
1.5.1 Ensure core dumps are restricted (Scored)  
1.5.2 Ensure XD/NX support is enabled (Not Scored)  
1.5.3 Ensure address space layout randomization (ASLR) is enabled
 
(Scored)
1.5.4 Ensure prelink is disabled (Scored)  
1.6 Mandatory Access Control
1.6.1 Configure SELinux
1.6.1.1 Ensure SELinux is not disabled in bootloader configuration
 
(Scored)
1.6.1.2 Ensure the SELinux state is enforcing (Scored)  
1.6.1.3 Ensure SELinux policy is configured (Scored)  
1.6.1.4 Ensure SETroubleshoot is not installed (Scored)  
1.6.1.5 Ensure the MCS Translation Service (mcstrans) is not
 
installed (Scored)
1.6.1.6 Ensure no unconfined daemons exist (Scored)  
1.6.2 Configure AppArmor
1.6.2.1 Ensure AppArmor is not disabled in bootloader configuration
 
(Scored)
1.6.2.2 Ensure all AppArmor Profiles are enforcing (Scored)  
1.6.3 Ensure SELinux or AppArmor are installed (Not Scored)  
1.7 Warning Banners
1.7.1 Command Line Warning Banners
 1.7.1.1 Ensure message of the day is configured properly (Scored)
1.7.1.2 Ensure local login warning banner is configured properly
 
(Not Scored)
1.7.1.3 Ensure remote login warning banner is configured properly
 
(Not Scored)
1.7.1.4 Ensure permissions on /etc/motd are configured (Not
 
Scored)
1.7.1.5 Ensure permissions on /etc/issue are configured (Scored)  
1.7.1.6 Ensure permissions on /etc/issue.net are configured (Not
 
Scored)
1.7.2 Ensure GDM login banner is configured (Scored)  
1.8 Ensure updates, patches, and additional security software are
 
installed (Not Scored)
2 Services
2.1 inetd Services
 2.1.1 Ensure chargen services are not enabled (Scored)
 2.1.2 Ensure daytime services are not enabled (Scored)
 2.1.3 Ensure discard services are not enabled (Scored)
 2.1.4 Ensure echo services are not enabled (Scored)
2.1.5 Ensure time services are not enabled (Scored)  
2.1.6 Ensure rsh server is not enabled (Scored)  
2.1.7 Ensure talk server is not enabled (Scored)  
2.1.8 Ensure telnet server is not enabled (Scored)  
2.1.9 Ensure tftp server is not enabled (Scored)  
2.1.10 Ensure rsync service is not enabled (Scored)  
2.1.11 Ensure xinetd is not enabled (Scored)  
2.2 Special Purpose Services
2.2.1 Time Synchronization
2.2.1.1 Ensure time synchronization is in use (Not Scored)  
2.2.1.2 Ensure ntp is configured (Scored)  
2.2.1.3 Ensure chrony is configured (Scored)  
2.2.2 Ensure X Window System is not installed (Scored)  
2.2.3 Ensure Avahi Server is not enabled (Scored)  
2.2.4 Ensure CUPS is not enabled (Scored)  
2.2.5 Ensure DHCP Server is not enabled (Scored)  
2.2.6 Ensure LDAP server is not enabled (Scored)  
2.2.7 Ensure NFS and RPC are not enabled (Scored)  
2.2.8 Ensure DNS Server is not enabled (Scored)  
2.2.9 Ensure FTP Server is not enabled (Scored)  
2.2.10 Ensure HTTP server is not enabled (Scored)  
2.2.11 Ensure IMAP and POP3 server is not enabled (Scored)  
2.2.12 Ensure Samba is not enabled (Scored)  
2.2.13 Ensure HTTP Proxy Server is not enabled (Scored)  
2.2.14 Ensure SNMP Server is not enabled (Scored)  
2.2.15 Ensure mail transfer agent is configured for local-only mode
 
(Scored)
2.2.16 Ensure NIS Server is not enabled (Scored)  
2.2.17 Ensure tftp server is not enabled (Scored)  
2.3 Service Clients
2.3.1 Ensure NIS Client is not installed (Scored)  
2.3.2 Ensure rsh client is not installed (Scored)  
2.3.3 Ensure talk client is not installed (Scored)  
2.3.4 Ensure telnet client is not installed (Scored)  
2.3.5 Ensure LDAP client is not installed (Scored)  
3 Network Configuration
3.1 Network Parameters (Host Only)
3.1.1 Ensure IP forwarding is disabled (Scored)  
3.1.2 Ensure packet redirect sending is disabled (Scored)  
3.2 Network Parameters (Host and Router)
3.2.1 Ensure source routed packets are not accepted (Scored)  
3.2.2 Ensure ICMP redirects are not accepted (Scored)  
3.2.3 Ensure secure ICMP redirects are not accepted (Scored)  
3.2.4 Ensure suspicious packets are logged (Scored)  
3.2.5 Ensure broadcast ICMP requests are ignored (Scored)  
3.2.6 Ensure bogus ICMP responses are ignored (Scored)  
3.2.7 Ensure Reverse Path Filtering is enabled (Scored)  
3.2.8 Ensure TCP SYN Cookies is enabled (Scored)  
3.3 IPv6
3.3.1 Ensure IPv6 router advertisements are not accepted (Scored)  
3.3.2 Ensure IPv6 redirects are not accepted (Scored)  
3.3.3 Ensure IPv6 is disabled (Not Scored)  
3.4 TCP Wrappers
 3.4.1 Ensure TCP Wrappers is installed (Scored)
 3.4.2 Ensure /etc/hosts.allow is configured (Scored)
 3.4.3 Ensure /etc/hosts.deny is configured (Scored)
3.4.4 Ensure permissions on /etc/hosts.allow are configured
 
(Scored)
3.4.5 Ensure permissions on /etc/hosts.deny are 644 (Scored)  
3.5 Uncommon Network Protocols
3.5.1 Ensure DCCP is disabled (Not Scored)  
3.5.2 Ensure SCTP is disabled (Not Scored)  
3.5.3 Ensure RDS is disabled (Not Scored)  
3.5.4 Ensure TIPC is disabled (Not Scored)  
3.6 Firewall Configuration
3.6.1 Ensure iptables is installed (Scored)  
3.6.2 Ensure default deny firewall policy (Scored)  
 3.6.3 Ensure loopback traffic is configured (Scored)
3.6.4 Ensure outbound and established connections are configured
 
(Not Scored)
3.6.5 Ensure firewall rules exist for all open ports (Scored)  
3.7 Ensure wireless interfaces are disabled (Not Scored)  
4 Logging and Auditing
4.1 Configure System Accounting (auditd)
4.1.1 Configure Data Retention
4.1.1.1 Ensure audit log storage size is configured (Not Scored)  
4.1.1.2 Ensure system is disabled when audit logs are full (Scored)  
4.1.1.3 Ensure audit logs are not automatically deleted (Scored)  
4.1.2 Ensure auditd service is enabled (Scored)  
4.1.3 Ensure auditing for processes that start prior to auditd is
 
enabled (Scored)
4.1.4 Ensure events that modify date and time information are
 
collected (Scored)
4.1.5 Ensure events that modify user/group information are
 
collected (Scored)
4.1.6 Ensure events that modify the system's network environment
 
are collected (Scored)
4.1.7 Ensure events that modify the system's Mandatory Access
 
Controls are collected (Scored)
4.1.8 Ensure login and logout events are collected (Scored)  
4.1.9 Ensure session initiation information is collected (Scored)  
4.1.10 Ensure discretionary access control permission modification
 
events are collected (Scored)
4.1.11 Ensure unsuccessful unauthorized file access attempts are
 
collected (Scored)
4.1.12 Ensure use of privileged commands is collected (Scored)  
4.1.13 Ensure successful file system mounts are collected (Scored)  
4.1.14 Ensure file deletion events by users are collected (Scored)  
4.1.15 Ensure changes to system administration scope (sudoers) is
 
collected (Scored)
4.1.16 Ensure system administrator actions (sudolog) are collected
 
(Scored)
4.1.17 Ensure kernel module loading and unloading is collected
 
(Scored)
4.1.18 Ensure the audit configuration is immutable (Scored)  
4.2 Configure Logging
4.2.1 Configure rsyslog
4.2.1.1 Ensure rsyslog Service is enabled (Scored)  
4.2.1.2 Ensure logging is configured (Not Scored)  
4.2.1.3 Ensure rsyslog default file permissions configured (Scored)  
4.2.1.4 Ensure rsyslog is configured to send logs to a remote log host
 
(Scored)
4.2.1.5 Ensure remote rsyslog messages are only accepted on
 
designated log hosts. (Not Scored)
4.2.2 Configure syslog-ng
4.2.2.1 Ensure syslog-ng service is enabled (Scored)  
4.2.2.2 Ensure logging is configured (Not Scored)  
4.2.2.3 Ensure syslog-ng default file permissions configured (Scored)  
4.2.2.4 Ensure syslog-ng is configured to send logs to a remote log
 
host (Not Scored)
4.2.2.5 Ensure remote syslog-ng messages are only accepted on
 
designated log hosts (Not Scored)
4.2.3 Ensure rsyslog or syslog-ng is installed (Scored)  
4.2.4 Ensure permissions on all logfiles are configured (Scored)  
4.3 Ensure logrotate is configured (Not Scored)  
5 Access, Authentication and Authorization
5.1 Configure cron
 5.1.1 Ensure cron daemon is enabled (Scored)
 5.1.2 Ensure permissions on /etc/crontab are configured (Scored)
5.1.3 Ensure permissions on /etc/cron.hourly are configured
 
(Scored)
5.1.4 Ensure permissions on /etc/cron.daily are configured
 
(Scored)
5.1.5 Ensure permissions on /etc/cron.weekly are configured
 
(Scored)
5.1.6 Ensure permissions on /etc/cron.monthly are configured
 
(Scored)
5.1.7 Ensure permissions on /etc/cron.d are configured (Scored)  
 5.1.8 Ensure at/cron is restricted to authorized users (Scored)
5.2 SSH Server Configuration
5.2.1 Ensure permissions on /etc/ssh/sshd_config are configured
 
(Scored)
5.2.2 Ensure SSH Protocol is set to 2 (Scored)  
5.2.3 Ensure SSH LogLevel is set to INFO (Scored)  
5.2.4 Ensure SSH X11 forwarding is disabled (Scored)  
5.2.5 Ensure SSH MaxAuthTries is set to 4 or less (Scored)  
5.2.6 Ensure SSH IgnoreRhosts is enabled (Scored)  
5.2.7 Ensure SSH HostbasedAuthentication is disabled (Scored)  
5.2.8 Ensure SSH root login is disabled (Scored)  
5.2.9 Ensure SSH PermitEmptyPasswords is disabled (Scored)  
5.2.10 Ensure SSH PermitUserEnvironment is disabled (Scored)  
5.2.11 Ensure only approved ciphers are used (Scored)  
5.2.12 Ensure only approved MAC algorithms are used (Scored)  
 5.2.13 Ensure SSH Idle Timeout Interval is configured (Scored)
5.2.14 Ensure SSH LoginGraceTime is set to one minute or less
 
(Scored)
5.2.15 Ensure SSH access is limited (Scored)  
5.2.16 Ensure SSH warning banner is configured (Scored)  
5.3 Configure PAM
5.3.1 Ensure password creation requirements are configured
 
(Scored)
5.3.2 Ensure lockout for failed password attempts is configured
 
(Scored)
5.3.3 Ensure password reuse is limited (Scored)  
5.3.4 Ensure password hashing algorithm is SHA-512 (Scored)  
5.4 User Accounts and Environment
5.4.1 Set Shadow Password Suite Parameters
5.4.1.1 Ensure password expiration is 90 days or less (Scored)  
5.4.1.2 Ensure minimum days between password changes is 7 or
 
more (Scored)
5.4.1.3 Ensure password expiration warning days is 7 or more
 
(Scored)
5.4.1.4 Ensure inactive password lock is 30 days or less (Scored)  
5.4.2 Ensure system accounts are non-login (Scored)  
5.4.3 Ensure default group for the root account is GID 0 (Scored)  
5.4.4 Ensure default user umask is 027 or more restrictive (Scored)  
5.5 Ensure root login is restricted to system console (Not Scored)  
5.6 Ensure access to the su command is restricted (Scored)  
6 System Maintenance
6.1 System File Permissions
6.1.1 Audit system file permissions (Not Scored)  
 6.1.2 Ensure permissions on /etc/passwd are configured (Scored)
 6.1.3 Ensure permissions on /etc/shadow are configured (Scored)
 6.1.4 Ensure permissions on /etc/group are configured (Scored)
 6.1.5 Ensure permissions on /etc/passwd- are configured (Scored)
 6.1.6 Ensure permissions on /etc/shadow- are configured (Scored)
6.1.7 Ensure permissions on /etc/group- are configured (Scored)  
6.1.8 Ensure no world writable files exist (Scored)  
6.1.9 Ensure no unowned files or directories exist (Scored)  
6.1.10 Ensure no ungrouped files or directories exist (Scored)  
6.1.11 Audit SUID executables (Not Scored)  
6.1.12 Audit SGID executables (Not Scored)  
6.2 User and Group Settings
6.2.1 Ensure password fields are not empty (Scored)  
6.2.2 Ensure no legacy "+" entries exist in /etc/passwd (Scored)  
6.2.3 Ensure no legacy "+" entries exist in /etc/shadow (Scored)  
6.2.4 Ensure no legacy "+" entries exist in /etc/group (Scored)  
6.2.5 Ensure root is the only UID 0 account (Scored)  
6.2.6 Ensure root PATH Integrity (Scored)  
6.2.7 Ensure all users' home directories exist (Scored)  
6.2.8 Ensure users' home directories permissions are 750 or more
 
restrictive (Scored)
6.2.9 Ensure users own their home directories (Scored)  
6.2.10 Ensure users' dot files are not group or world writable  
(Scored)
6.2.11 Ensure no users have .forward files (Scored)  
6.2.12 Ensure no users have .netrc files (Scored)  
6.2.13 Ensure users' .netrc Files are not group or world accessible
 
(Scored)
6.2.14 Ensure no users have .rhosts files (Scored)  
6.2.15 Ensure all groups in /etc/passwd exist in /etc/group (Scored)  
6.2.16 Ensure no duplicate UIDs exist (Scored)  
6.2.17 Ensure no duplicate GIDs exist (Scored)  
6.2.18 Ensure no duplicate user names exist (Scored)  
6.2.19 Ensure no duplicate group names exist (Scored)  
Appendix: Change History
Date Version Changes for this version
12-07-2016 2.0.0 Initial Release
