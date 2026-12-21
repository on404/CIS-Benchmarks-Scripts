# Remediation steps - CIS Amazon Linux 2 STIG Benchmark v2.0.0 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1.1.1 Ensure mounting of cramfs filesystems is disabled (Automated)

Level: L1

Edit or create a file in the /etc/modprobe.d/ directory ending in .conf
Example: vim /etc/modprobe.d/cramfs.conf
and add the following line:

```text
install cramfs /bin/true
```

Run the following command to unload the cramfs module:

```text
# rmmod cramfs
```

## 1.1.1.2 Ensure mounting of squashfs filesystems is disabled (Automated)

Level: L2

Edit or create a file in the /etc/modprobe.d/ directory ending in .conf
Example: vi /etc/modprobe.d/squashfs.conf
and add the following line:

```text
install squashfs /bin/true
```

Run the following command to unload the squashfs module:

```text
# rmmod squashfs
```

## 1.1.1.3 Ensure mounting of udf filesystems is disabled (Automated)

Level: L1

Edit or create a file in the /etc/modprobe.d/ directory ending in .conf
Example: vi /etc/modprobe.d/udf.conf
and add the following line:

```text
install udf /bin/true
```

Run the following command to unload the udf module:

```text
# rmmod udf
```

## 1.1.2 Ensure /tmp is configured (Automated)

Level: L1 Server , L1 Workstation , STIG

Create or update an entry for /tmp in either /etc/fstab OR in a systemd tmp.mount file:
If /etc/fstab is used: configure /etc/fstab as appropriate.
_ Example:_

```text
tmpfs /tmp tmpfs     defaults,rw,nosuid,nodev,noexec,relatime  0 0
```

Run the following command to remount /tmp

```text
# mount -o remount,noexec,nodev,nosuid /tmp
```

OR if systemd tmp.mount file is used: run the following command to create the file
/etc/systemd/system/tmp.mount if it doesn't exist:

```text
# [ ! -f /etc/systemd/system/tmp.mount ] && cp -v /usr/lib/systemd/system/tmp.mount /etc/systemd/system/
```

Edit the file /etc/systemd/system/tmp.mount:

```text
[Mount]
What=tmpfs
Where=/tmp
Type=tmpfs
Options=mode=1777,strictatime,noexec,nodev,nosuid
```

Run the following command to reload the systemd daemon:

```text
# systemctl daemon-reload
```

Run the following command to unmask and start tmp.mount:

```text
# systemctl --now unmask tmp.mount
```

## 1.1.3 Ensure noexec option set on /tmp partition (Automated)

Level: L1

Edit the /etc/fstab file OR the /etc/systemd/system/local-
fs.target.wants/tmp.mount file:
IF /etc/fstab is used to mount /tmp
Edit the /etc/fstab file and add noexec to the fourth field (mounting options) for the /tmp
partition. See the fstab(5) manual page for more information.
Run the following command to remount /tmp:

```text
# mount -o remount,noexec /tmp
```

OR if systemd is used to mount /tmp:_
Edit /etc/systemd/system/local-fs.target.wants/tmp.mount to add noexec to the /tmp
mount options:

```text
[Mount]
Options=mode=1777,strictatime,noexec,nodev,nosuid
```

Run the following command to restart the systemd daemon:

```text
#  systemctl daemon-reload
```

Run the following command to restart tmp.mount

```text
# systemctl restart tmp.mount
```

## 1.1.4 Ensure nodev option set on /tmp partition (Automated)

Level: L1

Edit the /etc/fstab file OR the /etc/systemd/system/local-
fs.target.wants/tmp.mount file:
IF /etc/fstab is used to mount /tmp
Edit the /etc/fstab file and add nodev to the fourth field (mounting options) for the /tmp
partition. See the fstab(5) manual page for more information.
Run the following command to remount /tmp:

```text
# mount -o remount,nodev /tmp
```

OR if systemd is used to mount /tmp:
Edit /etc/systemd/system/local-fs.target.wants/tmp.mount to add nodev to the /tmp
mount options:

```text
[Mount]
Options=mode=1777,strictatime,noexec,nodev,nosuid
```

Run the following command to restart the systemd daemon:

```text
#  systemctl daemon-reload
```

Run the following command to restart tmp.mount

```text
# systemctl restart tmp.mount
```

## 1.1.5 Ensure nosuid option set on /tmp partition (Automated)

Level: L1

IF /etc/fstab is used to mount /tmp
Edit the /etc/fstab file and add nosuid to the fourth field (mounting options) for the /tmp
partition. See the fstab(5) manual page for more information.
Run the following command to remount /tmp :

```text
# mount -o remount,nosuid /tmp
```

OR if systemd is used to mount /tmp:
Edit /etc/systemd/system/local-fs.target.wants/tmp.mount to add nosuid to the /tmp
mount options:

```text
[Mount]
Options=mode=1777,strictatime,noexec,nodev,nosuid
```

Run the following command to restart the systemd daemon:

```text
#  systemctl daemon-reload
```

Run the following command to restart tmp.mount:

```text
# systemctl restart tmp.mount
```

## 1.1.6 Ensure /dev/shm is configured (Automated)

Level: L1

Edit /etc/fstab and add or edit the following line:

```text
tmpfs      /dev/shm    tmpfs   defaults,noexec,nodev,nosuid,seclabel   0 0
```

Run the following command to remount /dev/shm:

```text
# mount -o remount,noexec,nodev,nosuid /dev/shm
```

## 1.1.7 Ensure noexec option set on /dev/shm partition (Automated)

Level: L1 Server , L1 Workstation , STIG

Edit the /etc/fstab file and add noexec to the fourth field (mounting options) for the
/dev/shm partition. See the fstab(5) manual page for more information.
Run the following command to remount /dev/shm:

```text
# mount -o remount,noexec,nodev,nosuid /dev/shm
```

## 1.1.8 Ensure nodev option set on /dev/shm partition (Automated)

Level: L1 Server , L1 Workstation , STIG

Edit the /etc/fstab file and add nodev to the fourth field (mounting options) for the
/dev/shm partition. See the fstab(5) manual page for more information.
Run the following command to remount /dev/shm:

```text
# mount -o remount,noexec,nodev,nosuid /dev/shm
```

## 1.1.9 Ensure nosuid option set on /dev/shm partition (Automated)

Level: L1 Server , L1 Workstation , STIG

Edit the /etc/fstab file and add nosuid to the fourth field (mounting options) for the
/dev/shm partition. See the fstab(5) manual page for more information.
Run the following command to remount /dev/shm:

```text
# mount -o remount,noexec,nodev,nosuid /dev/shm
```

## 1.1.10 Ensure separate partition exists for /var (Automated)

Level: L2 Server , L2 Workstation , STIG

For new installations, during installation create a custom partition setup and specify a
separate partition for /var
For systems that were previously installed, create a new partition and configure
/etc/fstab as appropriate.

## 1.1.11 Ensure separate partition exists for /var/tmp (Automated)

Level: L2

For new installations, during installation create a custom partition setup and specify a
separate partition for /var/tmp .
For systems that were previously installed, create a new partition and configure
/etc/fstab as appropriate.

## 1.1.12 Ensure /var/tmp partition includes the noexec option (Automated)

Level: L1

For existing /var/tmp partitions, edit the /etc/fstab file and add noexec to the fourth field
(mounting options) of the /var/tmp entry. See the fstab(5) manual page for more
information.
Run the following command to remount /var/tmp :

```text
# mount -o remount,noexec /var/tmp
```

## 1.1.13 Ensure /var/tmp partition includes the nodev option (Automated)

Level: L1

For existing /var/tmp partitions, edit the /etc/fstab file and add nodev to the fourth field
(mounting options) of the /var/tmp entry. See the fstab(5) manual page for more
information.
Run the following command to remount /var/tmp:

```text
# mount -o remount,nodev /var/tmp
```

## 1.1.14 Ensure /var/tmp partition includes the nosuid option (Automated)

Level: L1

For existing /var/tmp partitions, edit the /etc/fstab file and add nosuid to the fourth field
(mounting options) of the /var/tmp entry. See the fstab(5) manual page for more
information.
Run the following command to remount /var/tmp :

```text
# mount -o remount,nosuid /var/tmp
```

## 1.1.15 Ensure separate partition exists for /var/log (Automated)

Level: L2

For new installations, during installation create a custom partition setup and specify a
separate partition for /var/log .
For systems that were previously installed, create a new partition and configure
/etc/fstab as appropriate.

## 1.1.16 Ensure separate partition exists for /var/log/audit (Automated)

Level: L2 Server , L2 Workstation , STIG

For new installations, during installation create a custom partition setup and specify a
separate partition for /var/log/audit .
For systems that were previously installed, create a new partition and configure
/etc/fstab as appropriate.

## 1.1.17 Ensure separate partition exists for /home (Automated)

Level: L2

For new installations, during installation create a custom partition setup and specify a
separate partition for /home .
For systems that were previously installed, create a new partition and configure
/etc/fstab as appropriate.

## 1.1.18 Ensure /home partition includes the nodev option (Automated)

Level: L1

For existing /home partitions, edit the /etc/fstab file and add nodev to the fourth field
(mounting options) of the /home entry. See the fstab(5) manual page for more
information.
Run the following command to remount /home:

```text
# mount -o remount,nodev /home
```

## 1.1.19 Ensure nosuid is set on users' home directories. (Automated)

Level: STIG

Configure the /etc/fstab to use the nosuid option on file systems that contain user home
directories.
Example: vim /etc/fstab
Update any of the file systems listed without the nosuid option"

```text
UUID=a411dc99-f2a1-4c87-9e05-184977be8539 /home ext4 rw,relatime,discard,data=ordered,nosuid 0 2
```

## 1.1.20 Ensure removable media partitions include noexec option (Automated)

Level: L1

Edit the /etc/fstab file and add noexec to the fourth field (mounting options) of all
removable media partitions. Look for entries that have mount points that contain words
such as floppy or cdrom. See the fstab(5) manual page for more information.

## 1.1.21 Ensure nodev option set on removable media partitions (Automated)

Level: L1

Edit the /etc/fstab file and add nodev to the fourth field (mounting options) of all
removable media partitions. Look for entries that have mount points that contain words
such as floppy or cdrom. See the fstab(5) manual page for more information.

## 1.1.22 Ensure nosuid option set on removable media partitions (Automated)

Level: L1 Server , L1 Workstation , STIG

Edit the /etc/fstab file and add nosuid to the fourth field (mounting options) of all
removable media partitions. Look for entries that have mount points that contain words
such as floppy or cdrom. See the fstab(5) manual page for more information.

## 1.1.23 Ensure noexec option is configured for NFS. (Automated)

Level: STIG

Configure the /etc/fstab to use the noexec option on file systems that are being imported
via NFS.
Example: vim /etc/fstab
Add, or update any NFS file systems found in the Audit to include the noexec option:

```text
UUID=e06097bb-cfcd-437b-9e4d-a691f5662a7d /store nfs rw,nosuid,noexec 0 0
```

## 1.1.24 Ensure nosuid option is set for NFS (Automated)

Level: STIG

Configure the /etc/fstab to use the nosuid option on file systems that are being imported
via NFS.
Example: vim /etc/fstab
Add, uncomment or update the NFS file systems identified in the Audit:

```text
UUID=e06097bb-cfcd-437b-9e4d-a691f5662a7d /store nfs rw,nosuid 0 0
```

## 1.1.25 Ensure sticky bit is set on all world-writable directories (Automated)

Level: L1

Run the following command to set the sticky bit on all world writable directories:

```text
# df --local -P | awk '{if (NR!=1) print $6}' | xargs -I '{}' find '{}' -xdev -type d \( -perm -0002 -a ! -perm -1000 \) 2>/dev/null | xargs -I '{}' chmod a+t '{}'
```

## 1.1.26 Ensure all world-writable directories are group-owned. (Automated)

Level: STIG

Referring to the list obatined in in the Audit above, change the group of the world-writable
directories to root with the following command:

```text
# chgrp root <directory>
```

## 1.1.27 Disable Automounting (Automated)

Level: L1 Server , L2 Workstation , STIG

Run the following command to mask autofs:

```text
# systemctl --now mask autofs
```

OR run the following command to remove autofs

```text
# yum remove autofs
```

## 1.1.28 Disable USB Storage (Automated)

Level: L1 Server , L2 Workstation , STIG

Edit or create a file in the /etc/modprobe.d/ directory ending in .conf
Example: vim /etc/modprobe.d/usb_storage.conf
Add the following line:

```text
install usb-storage /bin/true
```

Run the following command to unload the usb-storage module:

```text
rmmod usb-storage
```

## 1.2.1 Ensure GPG keys are configured (Manual)

Level: L1

Update your package manager GPG keys in accordance with site policy.

## 1.2.2 Ensure package manager repositories are configured (Manual)

Level: L1

Configure your package manager repositories according to site policy.

## 1.2.3 Ensure gpgcheck is globally activated (Automated)

Level: L1 Server , L1 Workstation , STIG

Edit /etc/yum.conf and set 'gpgcheck=1' in the [main] section.
Edit any failing files in /etc/yum.repos.d/*.repo and set all instances of gpgcheck to 1.

## 1.2.4 Ensure software packages have been digitally signed by a Certificate Authority (CA) (Automated)

Level: STIG

Configure the operating system to verify the signature of local packages prior to install by
setting the following option in the /etc/yum.conf file:
Example: vim /etc/yum.conf
and add the following line:

```text
localpkg_gpgcheck=1
```

## 1.2.5 Ensure removal of software components after update (Automated)

Level: STIG

Configure the operating system to remove all software components after updated versions
have been installed.
Set the clean_requirements_on_remove option to 1 in the /etc/yum.conf file:
Example: vim /etc/yum.conf
Add, uncomment or update the following line:

```text
clean_requirements_on_remove=1
```

## 1.2.6 Ensure the version of the operating system is an active vendor supported release (Manual)

Level: STIG

Upgrade to a supported version of the operating system.

## 1.3.1 Ensure AIDE is installed (Automated)

Level: L1 Server , L1 Workstation , STIG

Run the following command to install AIDE:

```text
# yum install aide
```

Configure AIDE as appropriate for your environment. Consult the AIDE documentation for
options.
Initialize AIDE:
Run the following commands:

```text
# aide --init
# mv /var/lib/aide/aide.db.new.gz /var/lib/aide/aide.db.gz
```

## 1.3.2 Ensure filesystem integrity is regularly checked (Automated)

Level: L1 Server , L1 Workstation , STIG

If cron will be used to schedule and run aide check
Run the following command:

```text
# crontab -u root -e
```

Add the following line to the crontab:

```text
0 5 * * * /usr/sbin/aide --check
```

OR if aidecheck.service and aidecheck.timer will be used to schedule and run aide check:
Create or edit the file /etc/systemd/system/aidecheck.service and add the following
lines:

```text
[Unit]
Description=Aide Check
[Service]
Type=simple
ExecStart=/usr/sbin/aide --check
[Install]
WantedBy=multi-user.target
```

Create or edit the file /etc/systemd/system/aidecheck.timer and add the following lines:

```text
[Unit]
Description=Aide check every day at 5AM
[Timer]
OnCalendar=*-*-* 05:00:00
Unit=aidecheck.service
[Install]
WantedBy=multi-user.target
```

Run the following commands:

```text
# chown root:root /etc/systemd/system/aidecheck.*
# chmod 0644 /etc/systemd/system/aidecheck.*
# systemctl daemon-reload
# systemctl enable aidecheck.service
# systemctl --now enable aidecheck.timer
```

## 1.3.3 Ensure AIDE is configured to verify ACLs (Manual)

Level: STIG

Configure the file integrity tool to check file and directory ACLs.
If AIDE is installed, ensure the acl rule is present on all uncommented file and directory
selection lists.
Example: vim /etc/aide.conf
add a rule that includes the acl example:

```text
All= p+i+n+u+g+s+m+S+sha512+acl+xattrs+selinux
/bin All # apply the custom rule to the files in bin
/sbin All # apply the same custom rule to the files in sbin
```

## 1.3.4 Ensure AIDE is configured to verify XATTRS (Manual)

Level: STIG

Configure the file integrity tool to check file and directory extended attributes.
If AIDE is installed, ensure the xattrs rule is present on all uncommented file and directory
selection lists.
Example: vim /etc/aide.conf
add rule that includes the xattrs example:

```text
All= p+i+n+u+g+s+m+S+sha512+acl+xattrs+selinux
/bin All # apply the custom rule to the files in bin
/sbin All # apply the same custom rule to the files in sbin
```

## 1.3.5 Ensure AIDE is configured to use FIPS 140-2 (Manual)

Level: STIG

Configure the file integrity tool to use FIPS 140-2 cryptographic hashes for validating file
and directory contents.
If AIDE is installed, ensure the sha512 rule is present on all uncommented file and directory
selection lists.
Example: vim /etc/aide.conf
add a rule that includes the sha512 example:

```text
All=p+i+n+u+g+s+m+S+sha512+acl+xattrs+selinux
/bin All # apply the custom rule to the files in bin
/sbin All # apply the same custom rule to the files in sbin
```

## 1.4.1 Ensure bootloader password is set (Automated)

Level: STIG

For newer grub2 based systems (Release 7.2 and newer), create an encrypted password
with grub2-setpassword :

```text
# grub2-setpassword
Enter password: <password>
Confirm password: <password>
```

Run the following command to script the grub2 configuration:

```text
#!/usr/bin/env bash
GFCU()
{
   grubfile=$(find /boot -type f \( -name 'grubenv' -o -name 'grub.conf' -o -name 'grub.cfg' \) -exec grep -Pl '^\h*(kernelopts=|linux|kernel)' {} \;)
   grubdir=$(dirname "$grubfile")
   grub2-mkconfig -o "$grubdir/grub.cfg"
}
GFCU
```

OR for older grub2 based systems, create an encrypted password with grub2-mkpasswd-
pbkdf2:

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

Note:
 If placing the information in a custom file, do not include the "cat \<\< EOF" and "EOF"
lines as the content is automatically added from these files
 The superuser/user information and password should not be contained in the
/etc/grub.d/00_header file. The information can be placed in any /etc/grub.d file
as long as that file is incorporated into grub.cfg. It is preferable to enter this data into
a custom file, such as /etc/grub.d/40_custom, so it is not overwritten should the Grub
package be updated
Run the following command to script the grub2 configuration:

```text
#!/usr/bin/env bash
GFCU()
{
   grubfile=$(find /boot -type f \( -name 'grubenv' -o -name 'grub.conf' -o -name 'grub.cfg' \) -exec grep -Pl '^\h*(kernelopts=|linux|kernel)' {} \;)
   grubdir=$(dirname "$grubfile")
   grub2-mkconfig -o "$grubdir/grub.cfg"
}
GFCU
```

## 1.4.2 Ensure permissions on bootloader config are configured (Automated)

Level: L1

Run the following commands to set ownership and permissions on your grub configuration
file(s):

```text
# [ -f /boot/grub2/grub.cfg ] && chown root:root /boot/grub2/grub.cfg
# [ -f /boot/grub2/grub.cfg ] && chmod og-rwx /boot/grub2/grub.cfg
# [ -f /boot/grub2/user.cfg ] && chown root:root /boot/grub2/user.cfg
# [ -f /boot/grub2/user.cfg ] && chmod og-rwx /boot/grub2/user.cfg
```

OR If the system uses UEFI, edit /etc/fstab and add the fmask=0077, uid=0, and gid=0
options:
Example:

```text
<device> /boot/efi vfat defaults,umask=0027,fmask=0077,uid=0,gid=0 0 0
```

Note: This may require a re-boot to enable the change

## 1.4.3 Ensure authentication required for single user mode (Automated)

Level: L1 Server , L1 Workstation , STIG

Edit /usr/lib/systemd/system/rescue.service and
/usr/lib/systemd/system/emergency.service and set ExecStart to use /sbin/sulogin or
/usr/sbin/sulogin:

```text
ExecStart=-/bin/sh -c "/sbin/sulogin; /usr/bin/systemctl --fail --no-block default"
```

## 1.4.4 Ensure boot loader does not allow removable media (Automated)

Level: STIG

Remove alternate methods of booting the system from removable media or document the
configuration to boot from removable media with the Authorizing Official.
Example: vim /etc/default/grub
Add this in the first menu entry

```text
set root=(hd0,1)
```

Any changes made to /etc/default/grub require you to run grub2-mkconfig to re-
generate the /boot/grub2/grub.cfg file.
Example:

```text
# grub2-mkconfig –o /boot/grub2/grub.cfg
```

## 1.4.5 Ensure version 7.2 or newer booted with a BIOS have a unique name for the grub superusers account (Manual)

Level: STIG

Configure the system to have a unique name for the grub superusers account.
Edit the /boot/grub2/grub.cfg file and add or modify the following lines in the "### BEGIN
/etc/grub.d/01_users ###" section:

```text
set superusers="[someuniquestringhere]"
export superusers
password_pbkdf2 [someuniquestringhere] ${GRUB2_PASSWORD}
```

## 1.4.6 Ensure version 7.2 or newer booted with UEFI have a unique name for the grub superusers account (Manual)

Level: STIG

Configure the system to have a unique name for the grub superusers account.
Edit the /boot/efi/EFI/redhat/grub.cfg file and add or modify the following lines in the
"### BEGIN /etc/grub.d/01_users ###" section:

```text
set superusers="[someuniquestringhere]"
export superusers
password_pbkdf2 [someuniquestringhere] ${GRUB2_PASSWORD}
```

## 1.5.1 Ensure core dumps are restricted (Automated)

Level: L1

Add the following line to /etc/security/limits.conf or a /etc/security/limits.d/*
file:

```text
* hard core 0
```

Set the following parameter in /etc/sysctl.conf or a /etc/sysctl.d/* file:

```text
fs.suid_dumpable = 0
```

Run the following command to set the active kernel parameter:

```text
# sysctl -w fs.suid_dumpable=0
```

If systemd-coredump is installed:
edit /etc/systemd/coredump.conf and add/modify the following lines:

```text
Storage=none
ProcessSizeMax=0
```

Run the command:

```text
systemctl daemon-reload
```

## 1.5.2 Ensure XD/NX support is enabled (Automated)

Level: L1

On 32 bit systems install a kernel with PAE support, no installation is required on 64 bit
systems:
If necessary configure your bootloader to load the new kernel and reboot the system.
You may need to enable NX or XD support in your bios.

## 1.5.3 Ensure address space layout randomization (ASLR) is enabled (Automated)

Level: L1 Server , L1 Workstation , STIG

Set the following parameter in /etc/sysctl.conf or a /etc/sysctl.d/* file:

```text
kernel.randomize_va_space = 2
```

Run the following command to set the active kernel parameter:

```text
# sysctl -w kernel.randomize_va_space=2
```

## 1.5.4 Ensure prelink is not installed (Automated)

Level: L1

Run the following command to restore binaries to normal:

```text
# prelink -ua
```

Run the following command to uninstall prelink:

```text
# yum remove prelink
```

## 1.5.5 Ensure number of concurrent sessions is limited (Automated)

Level: STIG

Configure the operating system to limit the number of concurrent sessions to 10 for all
accounts and/or account types.
Example: vim /etc/security/limits.conf
Add the following line to the top of the /etc/security/limits.conf:

```text
* hard maxlogins 10
```

## 1.5.6 Ensure the Ctrl-Alt-Delete key sequence is disabled. (Automated)

Level: STIG

Configure the system to disable the Ctrl-Alt_Delete sequence for the command line with
the following command:

```text
# systemctl mask ctrl-alt-del.target
```

If GNOME is active on the system, create a database to contain the system-wide setting (if it
does not already exist) with the following command:

```text
# touch /etc/dconf/db/local.d/00-disable-CAD
```

Add the setting to disable the Ctrl-Alt_Delete sequence for GNOME:

```text
[org/gnome/settings-daemon/plugins/media-keys]
logout=''
```

## 1.5.7 Ensure kernel core dumps are disabled. (Automated)

Level: STIG

If kernel core dumps are not required, disable the kdump service with the following
command:

```text
# systemctl disable kdump.service
```

If kernel core dumps are required, document the need with the Authorizing Official.

## 1.5.8 Ensure DNS is servers are configured (Automated)

Level: STIG

Configure the operating system to use two or more name servers for DNS resolution.
Edit the /etc/resolv.conf file to uncomment or add the two or more nameserver option
lines with the IP address of local authoritative name servers. If local host resolution is
being performed, the /etc/resolv.conf file must be empty. An empty /etc/resolv.conf
file can be created as follows:

```text
# echo -n > /etc/resolv.conf
```

And then make the file immutable with the following command:

```text
# chattr +i /etc/resolv.conf
```

If the /etc/resolv.conf file must be mutable, the required configuration must be
documented with the Authorizing Official and the file must be verified by the system file
integrity tool.

## 1.5.9 Ensure NIST FIPS-validated cryptography is configured (Automated)

Level: STIG

Configure the operating system to implement DoD-approved encryption by installing the
dracut-fips package.
To enable strict FIPS compliance, the fips=1 kernel option needs to be added to the kernel
command line during system installation so key generation is done with FIPS- approved
algorithms and continuous monitoring tests in place.
Configure the operating system to implement DoD-approved encryption by following the
steps below:
The fips=1 kernel option needs to be added to the kernel command line during system
installation so that key generation is done with FIPS-approved algorithms and continuous
monitoring tests in place. Users should also ensure that the system has plenty of entropy
during the installation process by moving the mouse around, or if no mouse is available,
ensuring that many keystrokes are typed. The recommended amount of keystrokes is 256
and more. Less than 256 keystrokes may generate a non-unique key.
Install the dracut-fips package with the following command:

```text
# yum install dracut-fips
```

Recreate the initramfs file with the following command:
Note: This command will overwrite the existing initramfs file.

```text
# dracut -f
```

Modify the kernel command line of the current kernel in the grub.cfg file by adding the
following option to the GRUB_CMDLINE_LINUX key in the /etc/default/grub file and then
rebuild the grub.cfg file:

```text
fips=1
```

Changes to /etc/default/grub require rebuilding the grub.cfg file as follows:
On BIOS-based machines, use the following command:

```text
# grub2-mkconfig -o /boot/grub2/grub.cfg
```

On UEFI-based machines, use the following command:

```text
# grub2-mkconfig -o /boot/efi/EFI/redhat/grub.cfg
```

If /boot or /boot/efi reside on separate partitions, the kernel parameter boot=\<partition
of /boot or /boot/efi\> must be added to the kernel command line. You can identify a
partition by running the df /boot or df /boot/efi command:

```text
# df /boot
Filesystem 1K-blocks Used Available Use% Mounted on
/dev/sda1 495844 53780 416464 12% /boot
```

To ensure the boot= configuration option will work even if device naming changes occur
between boots, identify the universally unique identifier (UUID) of the partition with the
following command:

```text
# blkid /dev/sda1
/dev/sda1: UUID="05c000f1-a213-759e-c7a2-f11b7424c797" TYPE="ext4"
```

For the example above, append the following string to the kernel command line:

```text
boot=UUID=05c000f1-a213-759e-c7a2-f11b7424c797
```

Reboot the system for the changes to take effect.

## 1.6.1.1 Ensure SELinux is installed (Automated)

Level: L1

Run the following command to install SELinux:

```text
# yum install libselinux
```

## 1.6.1.2 Ensure SELinux is not disabled in bootloader configuration (Automated)

Level: L1

Edit /etc/default/grub and remove all instances of selinux=0 and enforcing=0 from all
CMDLINE_LINUX parameters:

```text
GRUB_CMDLINE_LINUX_DEFAULT="quiet"
GRUB_CMDLINE_LINUX=""
```

Run the following script to update the grub2 configuration:

```text
#!/usr/bin/env bash
GFCU()
{
   grubfile=$(find /boot -type f \( -name 'grubenv' -o -name 'grub.conf' -o -name 'grub.cfg' \) -exec grep -Pl '^\h*(kernelopts=|linux|kernel)' {} \;)
   grubdir=$(dirname "$grubfile")
   grub2-mkconfig -o "$grubdir/grub.cfg"
}
GFCU
```

## 1.6.1.3 Ensure SELinux policy is configured (Automated)

Level: L1 Server , L1 Workstation , STIG

Edit the /etc/selinux/config file to set the SELINUXTYPE parameter:

```text
SELINUXTYPE=targeted
```

## 1.6.1.4 Ensure the SELinux mode is enforcing or permissive (Automated)

Level: L1

Run one of the following commands to set SELinux's running mode:
To set SELinux mode to Enforcing:

```text
# setenforce 1
```

OR
To set SELinux mode to Permissive:

```text
# setenforce 0
```

Edit the /etc/selinux/config file to set the SELINUX parameter:
For Enforcing mode:

```text
SELINUX=enforcing
```

OR
For Permissive mode:

```text
SELINUX=permissive
```

## 1.6.1.5 Ensure the SELinux mode is enforcing (Automated)

Level: L2 Server , L2 Workstation , STIG

Run the following command to set SELinux's running mode:

```text
# setenforce 1
```

Edit the /etc/selinux/config file to set the SELINUX parameter:
For Enforcing mode:

```text
SELINUX=enforcing
```

## 1.6.1.6 Ensure no unconfined services exist (Automated)

Level: L1

Investigate any unconfined processes found during the audit action. They may need to have
an existing security context assigned to them or a policy built for them.

## 1.6.1.7 Ensure SETroubleshoot is not installed (Automated)

Level: L1

Run the following command to Uninstall setroubleshoot:

```text
# yum remove setroubleshoot
```

## 1.6.1.8 Ensure the MCS Translation Service (mcstrans) is not installed (Automated)

Level: L1

Run the following command to uninstall mcstrans:

```text
# yum remove mcstrans
```

## 1.6.1.9 Ensure non-privileged users are prevented from executing privileged functions (Manual)

Level: STIG

Configure the operating system to prevent non-privileged users from executing privileged
functions to include disabling, circumventing, or altering implemented security
safeguards/countermeasures.
Utilizing the list of users gathered in the Audit section run the applicable command for that
user below.
Use the following command to map a new user to the sysdam_u role:

```text
# semanage login -a -s sysadm_u <username>
```

Use the following command to map an existing user to the sysdam_u role:

```text
# semanage login -m -s sysadm_u <username>
```

Use the following command to map a new user to the staff_u role:

```text
# semanage login -a -s staff_u <username>
```

Use the following command to map an existing user to the staff_u role:

```text
# semanage login -m -s staff_u <username>
```

Use the following command to map a new user to the user_u role:

```text
# semanage login -a -s user_u <username>
```

Use the following command to map an existing user to the user_u role:

```text
# semanage login -m -s user_u <username>
```

## 1.6.1.10 Ensure system device files are labeled. (Manual)

Level: STIG

Run the following command to determine which package owns the device file:

```text
# rpm -qf <filename>
```

The package can be reinstalled from a yum repository using the command:

```text
# sudo yum reinstall <packagename>
```

Alternatively, the package can be reinstalled from trusted media using the command:

```text
# sudo rpm -Uvh <packagename>
```

## 1.7.1 Ensure message of the day is configured properly (Automated)

Level: L1

Edit the /etc/motd file with the appropriate contents according to your site policy, remove
any instances of \m , \r , \s , \v or references to the OS platform
OR
If the motd is not used, this file can be removed.
Run the following command to remove the motd file:

```text
# rm /etc/motd
```

## 1.7.2 Ensure local login warning banner is configured properly (Automated)

Level: L1

Edit the /etc/issue file with the appropriate contents according to your site policy,
remove any instances of \m , \r , \s , \v or references to the OS platform

```text
# echo "Authorized uses only. All activity may be monitored and reported." > /etc/issue
```

## 1.7.3 Ensure the Standard Mandatory DoD Notice and Consent Banner are configured (Automated)

Level: STIG

Edit /etc/issue and replace the text with:

```text
"You are accessing a U.S. Government (USG) Information System (IS) that is provided for USG-authorized use only.
By using this IS (which includes any device attached to this IS), you consent to the following conditions:
-The USG routinely intercepts and monitors communications on this IS for purposes including, but not limited to, penetration testing, COMSEC monitoring, network operations and defense, personnel misconduct (PM), law enforcement (LE), and counterintelligence (CI) investigations.
-At any time, the USG may inspect and seize data stored on this IS. -Communications using, or data stored on, this IS are not private, are subject to routine monitoring, interception, and search, and may be disclosed or used for any USG-authorized purpose.
-This IS includes security measures (e.g., authentication and access controls) to protect USG interests--not for your personal benefit or privacy. -Notwithstanding the above, using this IS does not constitute consent to PM, LE or CI investigative searching or monitoring of the content of privileged communications, or work product, related to personal representation or services by attorneys, psychotherapists, or clergy, and their assistants. Such communications and work product are private and confidential. See User Agreement for details."
```

## 1.7.4 Ensure remote login warning banner is configured properly (Automated)

Level: L1

Edit the /etc/issue.net file with the appropriate contents according to your site policy,
remove any instances of \m , \r , \s , \v or references to the OS platform

```text
# echo "Authorized uses only. All activity may be monitored and reported." > /etc/issue.net
```

## 1.7.5 Ensure permissions on /etc/motd are configured (Automated)

Level: L1

Run the following commands to set permissions on /etc/motd :

```text
# chown root:root /etc/motd
# chmod u-x,go-wx /etc/motd
```

## 1.7.6 Ensure permissions on /etc/issue are configured (Automated)

Level: L1

Run the following commands to set permissions on /etc/issue :

```text
# chown root:root /etc/issue
# chmod u-x,go-wx /etc/issue
```

## 1.7.7 Ensure permissions on /etc/issue.net are configured (Automated)

Level: L1

Run the following commands to set permissions on /etc/issue.net :

```text
# chown root:root /etc/issue.net
# chmod u-x,go-wx /etc/issue.net
```

## 1.7.8 Ensure the Standard Mandatory DoD Notice and Consent Banner are configured (Manual)

Level: STIG

Configure the operating system to display the Standard Mandatory DoD Notice and Consent
Banner before granting access to the system via the ssh.
Edit the /etc/ssh/sshd_config file to uncomment the banner keyword and configure it to
point to a file that will contain the logon banner (this file may be named differently or be in
a different location if using a version of SSH that is provided by a third-party vendor).
Example: vim /etc/sshd_config
An example configuration line is:

```text
banner /etc/issue
```

Either create the file containing the banner or replace the text in the file with the Standard
Mandatory DoD Notice and Consent Banner.
Example: vim /etc/issue
The DoD required text is:

```text
"You are accessing a U.S. Government (USG) Information System (IS) that is provided for USG-authorized use only. By using this IS (which includes any device attached to this IS), you consent to the following conditions:
-The USG routinely intercepts and monitors communications on this IS for purposes including, but not limited to, penetration testing, COMSEC monitoring, network operations and defense, personnel misconduct (PM), law enforcement (LE), and counterintelligence (CI) investigations.
-At any time, the USG may inspect and seize data stored on this IS. -Communications using, or data stored on, this IS are not private, are subject to routine monitoring, interception, and search, and may be disclosed or used for any USG-authorized purpose.
-This IS includes security measures (e.g., authentication and access controls) to protect USG interests--not for your personal benefit or privacy. -Notwithstanding the above, using this IS does not constitute consent to PM, LE or CI investigative searching or monitoring of the content of privileged communications, or work product, related to personal representation or services by attorneys, psychotherapists, or clergy, and their assistants. Such communications and work product are private and confidential. See User Agreement for details."
```

The SSH service must be restarted for changes to take effect.
Examples:

```text
Type the following command:
# /etc/init.d/sshd restart
or use the service command:
# service sshd restart
or with systemd enter:
$ sudo systemctl restart sshd
```

## 1.8.1 Ensure GDM login banner is configured (Manual)

Level: STIG

Edit or create the file /etc/dconf/profile/local and add the following:

```text
user-db:user
system-db:local
file-db:/usr/share/local/greeter-dconf-defaults
```

Edit or create the file /etc/dconf/db/local.d/ and add the following: (This is typically
/etc/dconf/db/local.d/01-banner-message)

```text
[org/gnome/login-screen]
banner-message-enable=true
banner-message-text='<banner message>'
```

Example Banner Text: 'Authorized users only. All activity may be monitored and reported.'
Run the following command to update the system databases:

```text
# dconf update
```

## 1.8.2 Ensure Standard Mandatory DoD Notice and Consent Banner displayed via a graphical user logon (Manual)

Level: STIG

Configure the operating system to display the approved Standard Mandatory DoD Notice
and Consent Banner before granting access to the system.
Note: If the system does not have a Graphical User Interface installed, this requirement is
Not Applicable.
Create a database to contain the system-wide graphical user logon settings (if it does not
already exist) with the following command:

```text
# touch /etc/dconf/db/local.d/01-banner-message
```

Add the following line to the [org/gnome/login-screen] section of the
"/etc/dconf/db/local.d/01-banner-message":

```text
[org/gnome/login-screen]
banner-message-enable=true
banner-message-text='You are accessing a U.S. Government (USG) Information System (IS) that is provided for USG-authorized use only.\nBy using this IS (which includes any device attached to this IS), you consent to the following conditions:\n-The USG routinely intercepts and monitors communications on this IS for purposes including, but not limited to, penetration testing, COMSEC monitoring, network operations and defense, personnel misconduct (PM), law enforcement (LE), and counterintelligence (CI) investigations.\n-At any time, the USG may inspect and seize data stored on this IS.\n-Communications using, or data stored on, this IS are not private, are subject to routine monitoring, interception, and search, and may be disclosed or used for any USG-authorized purpose.\n-This IS includes security measures (e.g., authentication and access controls) to protect USG interests--not for your personal benefit or privacy.\n-Notwithstanding the above, using this IS does not constitute consent to PM, LE or CI investigative searching or monitoring of the content of privileged communications, or work product, related to personal representation or services by attorneys, psychotherapists, or clergy, and their assistants. Such communications and work product are private and confidential. See User Agreement for details. '
```

Note: The "\n " characters are for formatting only. They will not be displayed on the
Graphical User Interface.
Run the following command to update the database:

```text
# dconf update
```

## 1.8.3 Ensure GDM session lock is enabled (Automated)

Level: STIG

Edit or create the file /etc/dconf/profile/gdm and add the following:

```text
user-db:user
system-db:gdm
file-db:/usr/share/gdm/greeter-dconf-defaults
```

Edit or create a file in /etc/dconf/db/gdm.d/ and add the following: _(This is typically
/etc/dconf/db/gdm.d/00-screensaver)

```text
[org/gnome/desktop/screensaver]
# Set this to true to lock the screen when the screensaver activates
lock-enabled=true
```

Run the following command to update the system databases:

```text
# dconf update
```

Note: Users must log out and back in again before the system-wide settings take effect.

## 1.8.4 Ensure the graphical user Ctrl-Alt-Delete key sequence is disabled (Automated)

Level: STIG

Configure the system to disable the Ctrl-Alt-Delete sequence for the graphical user
interface with the following command:

```text
# touch /etc/dconf/db/local.d/00-disable-CAD
```

Add the setting to disable the Ctrl-Alt-Delete sequence for the graphical user interface:

```text
[org/gnome/settings-daemon/plugins/media-keys]
logout=''
```

## 1.8.5 Ensure users must authenticate users using MFA via a graphical user logon (Automated)

Level: STIG

Configure the operating system to uniquely identify and authenticate users using
multifactor authentication via a graphical user logon.
Note: If the system does not have GNOME installed, this requirement is Not Applicable.
Create a database to contain the system-wide screensaver settings (if it does not already
exist) with the following command:
Note: The example is using the database local for the system, so if the system is using
another database in "/etc/dconf/profile/user", the file should be created under the
appropriate subdirectory.

```text
# touch /etc/dconf/db/local.d/00-defaults
```

Edit "[org/gnome/login-screen]" and add or update the following line:

```text
enable-smartcard-authentication=true
```

Update the system databases:

```text
# dconf update
```

## 1.8.6 Ensure GNOME Screensaver period of inactivity is configured (Automated)

Level: STIG

Configure the operating system to initiate a screensaver after a 15-minute period of
inactivity for graphical user interfaces.
Create a database to contain the system-wide screensaver settings (if it does not already
exist) with the following command:

```text
# touch /etc/dconf/db/local.d/00-screensaver
```

Edit /etc/dconf/db/local.d/00-screensaver and add or update the following lines:
Set the lock time out to 900 seconds before the session is considered idle
You must include the uint32 along with the integer key values as shown.

```text
[org/gnome/desktop/session]
idle-delay=uint32 900
```

Update the system databases:

```text
# dconf update
```

## 1.8.7 Ensure screensaver lock-enabled is set (Automated)

Level: STIG

Configure the operating system to prevent a user from overriding a screensaver lock after a
15-minute period of inactivity for graphical user interfaces.
Create a database to contain the system-wide screensaver settings (if it does not already
exist) with the following command:
Note: The example below is using the database local for the system, so if the system is
using another database in /etc/dconf/profile/user, the file should be created under the
appropriate subdirectory.

```text
# touch /etc/dconf/db/local.d/locks/session
```

Add the setting to lock the screensaver lock-enabled setting:

```text
/org/gnome/desktop/screensaver/lock-enabled
```

## 1.8.8 Ensure overriding the screensaver lock-delay setting is prevented (Automated)

Level: STIG

Configure the operating system to prevent a user from overriding a screensaver lock after a
15-minute period of inactivity for graphical user interfaces.
Create a database to contain the system-wide screensaver settings (if it does not already
exist) with the following command:
Note: The example below is using the database local for the system, so if the system is
using another database in /etc/dconf/profile/user, the file should be created under the
appropriate subdirectory.

```text
# touch /etc/dconf/db/local.d/locks/session
```

Add the setting to lock the screensaver lock delay:

```text
/org/gnome/desktop/screensaver/lock-delay
```

## 1.8.9 Ensure session idle-delay settings is enforced (Automated)

Level: STIG

Configure the operating system to prevent a user from overriding a session lock after a 15-
minute period of inactivity for graphical user interfaces.
Create a database to contain the system-wide screensaver settings (if it does not already
exist) with the following command:
Note: The example below is using the database local for the system, so if the system is
using another database in /etc/dconf/profile/user, the file should be created under the
appropriate subdirectory.

```text
# touch /etc/dconf/db/local.d/locks/session
```

Add the setting to lock the session idle delay:

```text
/org/gnome/desktop/session/idle-delay
```

## 1.8.10 Ensure GNOME Idle activation is set (Automated)

Level: STIG

Configure the operating system to initiate a session lock after a 15-minute period of
inactivity for graphical user interfaces.
Create a database to contain the system-wide screensaver settings (if it does not already
exist) with the following command:

```text
# touch /etc/dconf/db/local.d/00-screensaver
```

Add the setting to enable screensaver locking after 15 minutes of inactivity:

```text
[org/gnome/desktop/screensaver]
idle-activation-enabled=true
```

Update the system databases:

```text
# dconf update
```

## 1.8.11 Ensure the screensaver idle-activation-enabled setting (Automated)

Level: STIG

Configure the operating system to prevent a user from overriding a screensaver lock after a
15-minute period of inactivity for graphical user interfaces.
Create a database to contain the system-wide screensaver settings (if it does not already
exist) with the following command:
Note: The example below is using the database local for the system, so if the system is
using another database in /etc/dconf/profile/user, the file should be created under the
appropriate subdirectory.

```text
# touch /etc/dconf/db/local.d/locks/session
```

Add the setting to lock the screensaver idle-activation-enabled setting:

```text
/org/gnome/desktop/screensaver/idle-activation-enabled
```

## 1.8.12 Ensure GNOME Lock Delay is configured (Automated)

Level: STIG

Configure the operating system to initiate a session lock for graphical user interfaces when
a screensaver is activated.
Create a database to contain the system-wide screensaver settings (if it does not already
exist) with the following command:

```text
# touch /etc/dconf/db/local.d/00-screensaver
```

Add the setting to enable session locking when a screensaver is activated:
The uint32 must be included along with the integer key values as shown.

```text
[org/gnome/desktop/screensaver]
lock-delay=uint32 5
```

Update the system databases:

```text
# dconf update
```

## 1.8.13 Ensure automatic logon via GUI is not allowed (Automated)

Level: STIG

Configure the operating system to not allow an unattended or automatic logon to the
system via a graphical user interface.
Add or edit the line for the AutomaticLoginEnable parameter in the [daemon] section of
the /etc/gdm/custom.conf file to false:
Example: vim /etc/gdm/custom.conf

```text
[daemon]
AutomaticLoginEnable=false
```

## 1.8.14 Ensure unrestricted logon is not allowed (Automated)

Level: STIG

Configure the operating system to not allow an unrestricted account to log on to the system
via a graphical user interface.
Add or edit the line for the TimedLoginEnable parameter in the [daemon] section of the
/etc/gdm/custom.conf file to false:
Example: vim /etc/gdm/custom.conf

```text
[daemon]
TimedLoginEnable=false
```

## 1.8.15 Ensure graphical user interface automounter is disabled (Automated)

Level: STIG

Configure the graphical user interface to disable the ability to automount devices.
Note: The example below is using the database "local" for the system, so the path is
"/etc/dconf/db/local.d". This path must be modified if a database other than "local" is
being used.
Create or edit the /etc/dconf/db/local.d/00-No-Automount file and add the following:

```text
[org/gnome/desktop/media-handling]
automount=false
automount-open=false
autorun-never=true
```

Create or edit the /etc/dconf/db/local.d/locks/00-No-Automount file and add the
following:

```text
/org/gnome/desktop/media-handling/automount
/org/gnome/desktop/media-handling/automount-open
/org/gnome/desktop/media-handling/autorun-never
```

Run the following command to update the database:

```text
# dconf update
```

## 1.9 Ensure updates, patches, and additional security software are installed (Manual)

Level: L1 Server , L1 Workstation , STIG

Use your package manager to update all packages on the system according to site policy.
The following command will install all available packages

```text
# yum update
```

## 1.10 Ensure required packages for multifactor authentication are installed (Automated)

Level: STIG

To configure the operating system to implement multifactor authentication by installing
the required packages.
Install the esc and pam_pkcs11 packages on the system with the following command:

```text
# yum install esc pam_pkcs11
```

## 1.11 Ensure anti-virus is installed and running (Manual)

Level: STIG

Install an antivirus solution on the system.
Document which solution is installed on the system with the ISSO.

## 1.12 Ensure host-based intrusion detection tool is used (Manual)

Level: STIG

Install and enable the latest McAfee HIPS package, available from USCYBERCOM.
Note: If the system does not support the McAfee HIPS package, install and enable a
supported intrusion detection system application and document its use with the
Authorizing Official.

## 2.1.1 Ensure xinetd is not installed (Automated)

Level: L1

Run the following command to remove xinetd:

```text
# yum remove xinetd
```

## 2.2.1.1 Ensure time synchronization is in use (Manual)

Level: L1

Run One of the following commands to install chrony or NTP:
To install chrony, run the following command:

```text
# yum install chrony
```

OR
To install ntp, run the following command:

```text
# yum install ntp
```

Note: On systems where host based time synchronization is available consult your
virtualization software documentation and setup host based synchronization.

## 2.2.1.2 Ensure chrony is configured (Automated)

Level: L1

Add or edit server or pool lines to /etc/chrony.conf as appropriate:

```text
server <remote-server>
```

Add or edit the OPTIONS in /etc/sysconfig/chronyd to include '-u chrony':

```text
OPTIONS="-u chrony"
```

## 2.2.1.3 Ensure ntp is configured (Automated)

Level: L1

Add or edit restrict lines in /etc/ntp.conf to match the following:

```text
restrict -4 default kod nomodify notrap nopeer noquery
restrict -6 default kod nomodify notrap nopeer noquery
```

Add or edit server or pool lines to /etc/ntp.conf as appropriate:

```text
server <remote-server>
```

Add or edit the OPTIONS in /etc/sysconfig/ntpd to include '-u ntp:ntp':

```text
OPTIONS="-u ntp:ntp"
```

Reload the systemd daemon:

```text
systemctl daemon-reload
```

Enable and start the ntp service:

```text
systemctl --now enable ntpd
```

## 2.2.1.4 Ensure internal information system clocks are synchronizing (Automated)

Level: STIG

Edit the "/etc/ntp.conf" or "/etc/chrony.conf" file and add or update an entry to define
"maxpoll" to "10" as follows:

```text
server 0.rhel.pool.ntp.org iburst maxpoll 10
```

If NTP was running and "maxpoll" was updated, the NTP service must be restarted:

```text
# systemctl restart ntpd
```

If NTP was not running, it must be started:

```text
# systemctl start ntpd
```

If "chronyd" was running and "maxpoll" was updated, the service must be restarted:

```text
# systemctl restart chronyd.service
```

If "chronyd" was not running, it must be started:

```text
# systemctl start chronyd.service
```

## 2.2.2 Ensure X11 Server components are not installed (Automated)

Level: L1 Server , STIG

Run the following command to remove the X Windows Server packages:

```text
# yum remove xorg-x11-server*
```

## 2.2.3 Ensure Avahi Server is not installed (Automated)

Level: L1 Server , L2 Workstation

Run the following commands to stop, mask and remove avahi-autoipd and avahi:

```text
# systemctl stop avahi-daemon.socket avahi-daemon.service
# yum remove avahi-autoipd avahi
```

## 2.2.4 Ensure CUPS is not installed (Automated)

Level: L1

Run the following command to remove cups:

```text
# yum remove cups
```

## 2.2.5 Ensure DHCP Server is not installed (Automated)

Level: L1

Run the following command to remove dhcp:

```text
# yum remove dhcp
```

## 2.2.6 Ensure LDAP server is not installed (Automated)

Level: L1

Run the following command to remove openldap-servers:

```text
# yum remove openldap-servers
```

## 2.2.7 Ensure DNS Server is not installed (Automated)

Level: L1

Run the following command to remove bind:

```text
# yum remove bind
```

## 2.2.8 Ensure FTP Server is not installed (Automated)

Level: L1 Server , L1 Workstation , STIG

Run the following command to remove vsftpd:

```text
# yum remove vsftpd
```

## 2.2.9 Ensure HTTP server is not installed (Automated)

Level: L1

Run the following command to remove httpd:

```text
# yum remove httpd
```

## 2.2.10 Ensure IMAP and POP3 server is not installed (Automated)

Level: L1

Run the following command to remove dovecot:

```text
# yum remove dovecot
```

## 2.2.11 Ensure Samba is not installed (Automated)

Level: L1

Run the following command to remove samba:

```text
# yum remove samba
```

## 2.2.12 Ensure HTTP Proxy Server is not installed (Automated)

Level: L1

Run the following command to remove the squid package:

```text
# yum remove squid
```

## 2.2.13 Ensure net-snmp is not installed (Automated)

Level: L1

Run the following command to remove net-snmpd:

```text
# yum remove net-snmp
```

## 2.2.14 Ensure NIS server is not installed (Automated)

Level: L1 Server , L1 Workstation , STIG

Run the following command to remove ypserv:

```text
# yum remove ypserv
```

## 2.2.15 Ensure telnet-server is not installed (Automated)

Level: L1

Run the following command to remove the telnet-server package:

```text
# yum remove telnet-server
```

## 2.2.16 Ensure mail transfer agent is configured for local-only mode (Automated)

Level: L1

Edit /etc/postfix/main.cf and add the following line to the RECEIVING MAIL section. If
the line already exists, change it to look like the line below:

```text
inet_interfaces = loopback-only
```

Run the following command to restart postfix:

```text
# systemctl restart postfix
```

## 2.2.17 Ensure nfs-utils is not installed or the nfs-server service is masked (Automated)

Level: L1

Run the following command to remove nfs-utils:

```text
# yum remove nfs-utils
```

OR
If the nfs-package is required as a dependency, run the following command to stop and
mask the nfs-server service:

```text
# systemctl --now mask nfs-server
```

## 2.2.18 Ensure rpcbind is not installed or the rpcbind services are masked (Automated)

Level: L1

Run the following command to remove nfs-utils:

```text
# yum remove rpcbind
```

OR
If the rpcbind package is required as a dependency, run the following commands to stop
and mask the rpcbind and rpcbind.socket services:

```text
# systemctl --now mask rpcbind
# systemctl --now mask rpcbind.socket
```

## 2.2.19 Ensure rsync is not installed or the rsyncd service is masked (Automated)

Level: L1

Run the following command to remove the rsync package:

```text
# yum remove rsync
```

OR
Run the following command to mask the rsyncd service:

```text
# systemctl --now mask rsyncd
```

## 2.2.20 Ensure the rsh package has been removed (Automated)

Level: STIG

Configure the operating system to disable non-essential capabilities by removing the rsh-
server package from the system with the following command:

```text
# yum remove rsh-server
```

## 2.2.21 Ensure the TFTP server has not been installed (Automated)

Level: STIG

Remove the TFTP package from the system with the following command:

```text
# yum remove tftp-server
```

## 2.2.22 Ensure TFTP daemon is configured to operate in secure mode (Automated)

Level: STIG

Configure the TFTP daemon to operate in secure mode by adding the following line to
/etc/xinetd.d/tftp (or modify the line to have the required value):
Example: vim /etc/xinetd.d/tftp
Add this line.

```text
server_args = -s /var/lib/tftpboot
```

## 2.2.23 Ensure default SNMP community strings don't exist (Automated)

Level: STIG

If the /etc/snmp/snmpd.conf file exists, modify any lines that contain a community string
value of public or private to another string value.

```text
Example: vim /etc/snmp/snmpd.conf
```

Example of changing the public and private string value:

```text
snmp-server community nEV8rM1ndthi$ RO
```

## 2.2.24 Ensure NFS is configured to use RPCSEC_GSS (Automated)

Level: STIG

Update the /etc/fstab file so the option sec is defined for each NFS mounted file system
and the sec option does not have the sys setting.
Example: vim /etc/fstab
Ensure the sec option is defined as krb5:krb5i:krb5p.

```text
192.168.21.5:/mnt/export /data1 nfs4 rw,sync ,soft,sec=krb5:krb5i:krb5p
```

## 2.2.25 Ensure unrestricted mail relaying is prevented (Automated)

Level: STIG

If postfix is installed, modify the /etc/postfix/main.cf file to restrict client connections
to the local network with the following command:

```text
Example: vim /etc/postfix/main.cf
```

Add this line:

```text
# postconf -e 'smtpd_client_restrictions = permit_mynetworks,reject'
```

## 2.2.26 Ensure ldap_tls_cacert is set for LDAP. (Automated)

Level: STIG

Configure the operating system to implement cryptography to protect the integrity of LDAP
remote access sessions.
Add or modify the following line in /etc/sssd/sssd.conf:
Example: vim /etc/sssd/sssd.conf
Add, uncomment or update the following line:

```text
ldap_tls_cacert = /etc/pki/tls/certs/ca-bundle.crt
```

## 2.2.27 Ensure ldap_id_use_start_tls is set for LDAP. (Automated)

Level: STIG

Configure the operating system to implement cryptography to protect the integrity of LDAP
authentication sessions.
Add or modify the following line in /etc/sssd/sssd.conf:
Example: vim /etc/sssd/sssd.conf
Add, uncomment or update the following line:

```text
ldap_id_use_start_tls = true
```

## 2.2.28 Ensure ldap_tls_reqcert is set for LDAP (Automated)

Level: STIG

Configure the operating system to implement cryptography to protect the integrity of LDAP
remote access sessions.
Add or modify the following line in /etc/sssd/sssd.conf:
Example: vim /etc/sssd/sssd.conf
Add, uncomment or update the following line:

```text
ldap_tls_reqcert = demand
```

## 2.3.1 Ensure NIS Client is not installed (Automated)

Level: L1

Run the following command to remove the ypbind package:

```text
# yum remove ypbind
```

## 2.3.2 Ensure rsh client is not installed (Automated)

Level: L1

Run the following command to remove the rsh package:

```text
# yum remove rsh
```

## 2.3.3 Ensure talk client is not installed (Automated)

Level: L1

Run the following command to remove the talk package:

```text
# yum remove talk
```

## 2.3.4 Ensure telnet client is not installed (Automated)

Level: L1 Server , L1 Workstation , STIG

Run the following command to remove the telnet package:

```text
# yum remove telnet
```

## 2.3.5 Ensure LDAP client is not installed (Automated)

Level: L1

Run the following command to remove the openldap-clients package:

```text
# yum remove openldap-clients
```

## 2.4 Ensure nonessential services are removed or masked (Manual)

Level: L1

Run the following command to remove the package containing the service:

```text
# yum remove <package_name>
```

OR If required packages have a dependency:
Run the following command to stop and mask the service:

```text
# systemctl --now mask <service_name>
```

## 3.1.1 Disable IPv6 (Manual)

Level: L2

Use one of the two following methods to disable IPv6 on the system:
To disable IPv6 through the GRUB2 config:
Edit /etc/default/grub and add ipv6.disable=1 to the GRUB_CMDLINE_LINUX parameters:

```text
GRUB_CMDLINE_LINUX="ipv6.disable=1"
```

Ru the following command to update the grub2 configuration:

```text
# grub2-mkconfig –o /boot/grub2/grub.cfg
```

OR
To disable IPv6 through sysctl settings:
Set the following parameters in /etc/sysctl.conf or a /etc/sysctl.d/* file:

```text
net.ipv6.conf.all.disable_ipv6 = 1
net.ipv6.conf.default.disable_ipv6 = 1
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv6.conf.all.disable_ipv6=1
# sysctl -w net.ipv6.conf.default.disable_ipv6=1
# sysctl -w net.ipv6.route.flush=1
```

## 3.1.2 Ensure wireless interfaces are disabled (Automated)

Level: L1 Server , L2 Workstation , STIG

Run the following script to disable any wireless interfaces:

```text
#!/bin/bash
if command -v nmcli >/dev/null 2>&1 ; then
   nmcli radio all off
else
   if [ -n "$(find /sys/class/net/*/ -type d -name wireless)" ]; then
      mname=$(for driverdir in $(find /sys/class/net/*/ -type d -name wireless | xargs -0 dirname); do basename "$(readlink -f "$driverdir"/device/driver/module)";done | sort -u)
      for dm in $mname; do
         echo "install $dm /bin/true" >> /etc/modprobe.d/disable_wireless.conf
      done
   fi
fi
```

## 3.2.1 Ensure IP forwarding is disabled (Automated)

Level: L1 Server , L1 Workstation , STIG

Run the following commands to restore the default parameters and set the active kernel
parameters:

```text
# grep -Els "^\s*net\.ipv4\.ip_forward\s*=\s*1" /etc/sysctl.conf /etc/sysctl.d/*.conf /usr/lib/sysctl.d/*.conf /run/sysctl.d/*.conf | while read filename; do sed -ri "s/^\s*(net\.ipv4\.ip_forward\s*)(=)(\s*\S+\b).*$/# *REMOVED* \1/" $filename; done; sysctl -w net.ipv4.ip_forward=0; sysctl -w net.ipv4.route.flush=1
# grep -Els "^\s*net\.ipv6\.conf\.all\.forwarding\s*=\s*1" /etc/sysctl.conf /etc/sysctl.d/*.conf /usr/lib/sysctl.d/*.conf /run/sysctl.d/*.conf | while read filename; do sed -ri "s/^\s*(net\.ipv6\.conf\.all\.forwarding\s*)(=)(\s*\S+\b).*$/# *REMOVED* \1/" $filename; done; sysctl -w net.ipv6.conf.all.forwarding=0; sysctl -w net.ipv6.route.flush=1
```

## 3.2.2 Ensure packet redirect sending is disabled (Automated)

Level: L1 Server , L1 Workstation , STIG

Set the following parameters in /etc/sysctl.conf or a /etc/sysctl.d/* file:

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

## 3.3.1 Ensure source routed packets are not accepted (Automated)

Level: L1 Server , L1 Workstation , STIG

Set the following parameters in /etc/sysctl.conf or a /etc/sysctl.d/* file:

```text
net.ipv4.conf.all.accept_source_route = 0 net.ipv4.conf.default.accept_source_route = 0
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv4.conf.all.accept_source_route=0
# sysctl -w net.ipv4.conf.default.accept_source_route=0
# sysctl -w net.ipv4.route.flush=1
```

IF IPv6 is not disabled:
Set the following parameters in /etc/sysctl.conf or a /etc/sysctl.d/* file:

```text
net.ipv6.conf.all.accept_source_route = 0 net.ipv6.conf.default.accept_source_route = 0
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv6.conf.all.accept_source_route=0
# sysctl -w net.ipv6.conf.default.accept_source_route=0
# sysctl -w net.ipv6.route.flush=1
```

## 3.3.2 Ensure ICMP redirects are not accepted (Automated)

Level: L1 Server , L1 Workstation , STIG

Set the following parameters in /etc/sysctl.conf or a /etc/sysctl.d/* file:

```text
net.ipv4.conf.all.accept_redirects = 0 net.ipv4.conf.default.accept_redirects = 0
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv4.conf.all.accept_redirects=0
# sysctl -w net.ipv4.conf.default.accept_redirects=0
# sysctl -w net.ipv4.route.flush=1
```

IF IPv6 is not disabled
Set the following parameters in /etc/sysctl.conf or a /etc/sysctl.d/* file:

```text
net.ipv6.conf.all.accept_redirects = 0 net.ipv6.conf.default.accept_redirects = 0
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv6.conf.all.accept_redirects=0
# sysctl -w net.ipv6.conf.default.accept_redirects=0
# sysctl -w net.ipv6.route.flush=1
```

## 3.3.3 Ensure network interfaces are not in promiscuous mode (Manual)

Level: STIG

Configure network interfaces to turn off promiscuous mode unless approved and
documented.
Set the promiscuous mode of an interface to off with the following command:

```text
# ip link set dev <devicename> multicast off promisc off
```

## 3.3.4 Ensure secure ICMP redirects are not accepted (Automated)

Level: L1

Set the following parameters in /etc/sysctl.conf or a /etc/sysctl.d/* file:

```text
net.ipv4.conf.all.secure_redirects = 0 net.ipv4.conf.default.secure_redirects = 0
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv4.conf.all.secure_redirects=0
# sysctl -w net.ipv4.conf.default.secure_redirects=0
# sysctl -w net.ipv4.route.flush=1
```

## 3.3.5 Ensure suspicious packets are logged (Automated)

Level: L1

Set the following parameters in /etc/sysctl.conf or a /etc/sysctl.d/* file:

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

## 3.3.6 Ensure broadcast ICMP requests are ignored (Automated)

Level: L1 Server , L1 Workstation , STIG

Set the following parameters in /etc/sysctl.conf or a /etc/sysctl.d/* file:

```text
net.ipv4.icmp_echo_ignore_broadcasts = 1
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv4.icmp_echo_ignore_broadcasts=1
# sysctl -w net.ipv4.route.flush=1
```

## 3.3.7 Ensure bogus ICMP responses are ignored (Automated)

Level: L1

Set the following parameter in /etc/sysctl.conf or a /etc/sysctl.d/* file:

```text
net.ipv4.icmp_ignore_bogus_error_responses = 1
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv4.icmp_ignore_bogus_error_responses=1
# sysctl -w net.ipv4.route.flush=1
```

## 3.3.8 Ensure Reverse Path Filtering is enabled (Automated)

Level: L1 Server , L1 Workstation , STIG

Set the following parameters in /etc/sysctl.conf or a /etc/sysctl.d/* file:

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

## 3.3.9 Ensure TCP SYN Cookies is enabled (Automated)

Level: L1

Set the following parameters in /etc/sysctl.conf or a /etc/sysctl.d/* file:

```text
net.ipv4.tcp_syncookies = 1
```

Run the following commands to set the active kernel parameters:

```text
# sysctl -w net.ipv4.tcp_syncookies=1
# sysctl -w net.ipv4.route.flush=1
```

## 3.3.10 Ensure IPv6 router advertisements are not accepted (Automated)

Level: L1

IF IPv6 is enabled:
Set the following parameters in /etc/sysctl.conf or a /etc/sysctl.d/* file:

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

## 3.4.1 Ensure DCCP is disabled (Automated)

Level: L2 Server , L2 Workstation , STIG

Edit or create a file in the /etc/modprobe.d/ directory ending in .conf
Example: vim /etc/modprobe.d/dccp.conf
Add the following line:

```text
install dccp /bin/true
```

## 3.4.2 Ensure SCTP is disabled (Automated)

Level: L2

Edit or create a file in the /etc/modprobe.d/ directory ending in .conf
Example: vim /etc/modprobe.d/sctp.conf
Add the following line:

```text
install sctp /bin/true
```

## 3.5.1.1 Ensure firewalld is installed (Automated)

Level: L1

Run the following command to install FirewallD and iptables:

```text
# yum install firewalld iptables
```

## 3.5.1.2 Ensure iptables-services not installed with firewalld (Automated)

Level: L1

Run the following commands to stop the services included in the iptables-services
package and remove the iptables-services package

```text
# systemctl stop iptables
# systemctl stop ip6tables
# yum remove iptables-services
```

## 3.5.1.3 Ensure nftables either not installed or masked with firewalld (Automated)

Level: L1

Run the following command to remove nftables:

```text
# yum remove nftables
```

OR
Run the following command to stop and mask nftables"

```text
systemctl --now mask nftables
```

## 3.5.1.4 Ensure firewalld service enabled and running (Automated)

Level: L1 Server , L1 Workstation , STIG

Run the following command to unmask firewalld

```text
# systemctl unmask firewalld
```

Run the following command to enable and start firewalld

```text
# systemctl --now enable firewalld
```

## 3.5.1.5 Ensure firewalld default zone is set (Automated)

Level: L1 Server , L1 Workstation , STIG

Run the following command to set the default zone:

```text
# firewall-cmd --set-default-zone=<NAME_OF_ZONE>
```

Example:

```text
# firewall-cmd --set-default-zone=public
```

## 3.5.1.6 Ensure network interfaces are assigned to appropriate zone (Manual)

Level: L1

Run the following command to assign an interface to the approprate zone.

```text
# firewall-cmd --zone=<Zone NAME> --change-interface=<INTERFACE NAME>
```

Example:

```text
# firewall-cmd --zone=customezone --change-interface=eth0
```

## 3.5.1.7 Ensure firewalld drops unnecessary services and ports (Manual)

Level: L1

Run the following command to remove an unnecessary service:

```text
# firewall-cmd --remove-service=<service>
```

Example:

```text
# firewall-cmd --remove-service=cockpit
```

Run the following command to remove an unnecessary port:

```text
# firewall-cmd --remove-port=<port-number>/<port-type>
```

Example:

```text
# firewall-cmd --remove-port=25/tcp
```

Run the following command to make new settings persistent:

```text
# firewall-cmd --runtime-to-permanent
```

## 3.5.2.1 Ensure nftables is installed (Automated)

Level: L1

Run the following command to install nftables

```text
# yum install nftables
```

## 3.5.2.2 Ensure firewalld is either not installed or masked with nftables (Automated)

Level: L1

Run the following command to remove firewalld

```text
# yum remove firewalld
```

OR
Run the following command to stop and mask firewalld

```text
# systemctl --now mask firewalld
```

## 3.5.2.3 Ensure iptables-services not installed with nftables (Automated)

Level: L1

Run the following commands to stop the services included in the iptables-services
package and remove the iptables-services package

```text
# systemctl stop iptables
# systemctl stop ip6tables
# yum remove iptables-services
```

## 3.5.2.4 Ensure iptables are flushed with nftables (Manual)

Level: L1

Run the following commands to flush iptables:
For iptables:

```text
# iptables -F
```

For ip6tables:

```text
# ip6tables -F
```

## 3.5.2.5 Ensure an nftables table exists (Automated)

Level: L1

Run the following command to create a table in nftables

```text
# nft create table inet <table name>
```

Example:

```text
# nft create table inet filter
```

## 3.5.2.6 Ensure nftables base chains exist (Automated)

Level: L1

Run the following command to create the base chains:

```text
# nft create chain inet <table name> <base chain name> { type filter hook <(input|forward|output)> priority 0 \; }
```

Example:

```text
# nft create chain inet filter input { type filter hook input priority 0 \; }
# nft create chain inet filter forward { type filter hook forward priority 0 \; }
# nft create chain inet filter output { type filter hook output priority 0 \;
}
```

## 3.5.2.7 Ensure nftables loopback traffic is configured (Automated)

Level: L1

Run the following commands to implement the loopback rules:

```text
# nft add rule inet filter input iif lo accept
# nft create rule inet filter input ip saddr 127.0.0.0/8 counter drop
```

IF IPv6 is enabled:
Run the following command to implement the IPv6 loopback rules:

```text
# nft add rule inet filter input ip6 saddr ::1 counter drop
```

## 3.5.2.8 Ensure nftables outbound and established connections are configured (Manual)

Level: L1

Configure nftables in accordance with site policy. The following commands will implement
a policy to allow all outbound connections and all established connections:

```text
# nft add rule inet filter input ip protocol tcp ct state established accept
# nft add rule inet filter input ip protocol udp ct state established accept
# nft add rule inet filter input ip protocol icmp ct state established accept
# nft add rule inet filter output ip protocol tcp ct state new,related,established accept
# nft add rule inet filter output ip protocol udp ct state new,related,established accept
# nft add rule inet filter output ip protocol icmp ct state new,related,established accept
```

## 3.5.2.9 Ensure nftables default deny firewall policy (Automated)

Level: L1

Run the following command for the base chains with the input, forward, and output hooks
to implement a default DROP policy:

```text
# nft chain <table family> <table name> <chain name> { policy drop \; }
```

Example:

```text
# nft chain inet filter input { policy drop \; }
# nft chain inet filter forward { policy drop \; }
# nft chain inet filter output { policy drop \; }
```

## 3.5.2.10 Ensure nftables service is enabled (Automated)

Level: L1

Run the following command to enable the nftables service:

```text
# systemctl enable nftables
```

## 3.5.2.11 Ensure nftables rules are permanent (Automated)

Level: L1

Edit the /etc/sysconfig/nftables.conf file and un-comment or add a line with include
\<Absolute path to nftables rules file\> for each nftables file you want included in the
nftables ruleset on boot:
Example:

```text
include "/etc/nftables/nftables.rules"
```

## 3.5.3.1.1 Ensure iptables packages are installed (Automated)

Level: L1

Run the following command to install iptables and iptables-services

```text
# yum install iptables iptables-services
```

## 3.5.3.1.2 Ensure nftables is not installed with iptables (Automated)

Level: L1

Run the following command to remove nftables:

```text
# yum remove nftables
```

## 3.5.3.1.3 Ensure firewalld is either not installed or masked with iptables (Automated)

Level: L1

Run the following command to remove firewalld

```text
# yum remove firewalld
```

OR
Run the following command to stop and mask firewalld

```text
# systemctl --now mask firewalld
```

## 3.5.3.2.1 Ensure iptables loopback traffic is configured (Automated)

Level: L1

Run the following commands to implement the loopback rules:

```text
# iptables -A INPUT -i lo -j ACCEPT
# iptables -A OUTPUT -o lo -j ACCEPT
# iptables -A INPUT -s 127.0.0.0/8 -j DROP
```

## 3.5.3.2.2 Ensure iptables outbound and established connections are configured (Manual)

Level: L1

Configure iptables in accordance with site policy. The following commands will implement
a policy to allow all outbound connections and all established connections:

```text
# iptables -A OUTPUT -p tcp -m state --state NEW,ESTABLISHED -j ACCEPT
# iptables -A OUTPUT -p udp -m state --state NEW,ESTABLISHED -j ACCEPT
# iptables -A OUTPUT -p icmp -m state --state NEW,ESTABLISHED -j ACCEPT
# iptables -A INPUT -p tcp -m state --state ESTABLISHED -j ACCEPT
# iptables -A INPUT -p udp -m state --state ESTABLISHED -j ACCEPT
# iptables -A INPUT -p icmp -m state --state ESTABLISHED -j ACCEPT
```

## 3.5.3.2.3 Ensure iptables rules exist for all open ports (Automated)

Level: L1 Server , L1 Workstation , STIG

For each port identified in the audit which does not have a firewall rule establish a proper
rule for accepting inbound connections:

```text
# iptables -A INPUT -p <protocol> --dport <port> -m state --state NEW -j ACCEPT
```

## 3.5.3.2.4 Ensure iptables default deny firewall policy (Automated)

Level: L1

Run the following commands to implement a default DROP policy:

```text
# iptables -P INPUT DROP
# iptables -P OUTPUT DROP
# iptables -P FORWARD DROP
```

## 3.5.3.2.5 Ensure iptables rules are saved (Automated)

Level: L1

Run the following commands to create or update the /etc/sysconfig/iptables file:
Run the following command to review the current running iptables configuration:

```text
# iptables -L
```

Output should include:

```text
Chain INPUT (policy DROP)
target     prot opt source               destination
ACCEPT     all  --  anywhere             anywhere
DROP       all  --  loopback/8           anywhere
ACCEPT     tcp  --  anywhere             anywhere             state ESTABLISHED
ACCEPT     udp  --  anywhere             anywhere             state ESTABLISHED
ACCEPT     icmp --  anywhere             anywhere             state ESTABLISHED
ACCEPT     tcp  --  anywhere             anywhere             tcp dpt:ssh state NEW
Chain FORWARD (policy DROP)
target     prot opt source               destination
Chain OUTPUT (policy DROP)
target     prot opt source               destination
ACCEPT     all  --  anywhere             anywhere
ACCEPT     tcp  --  anywhere             anywhere             state NEW,ESTABLISHED
ACCEPT     udp  --  anywhere             anywhere             state NEW,ESTABLISHED
ACCEPT     icmp --  anywhere             anywhere             state NEW,ESTABLISHED
```

Run the following command to save the verified running configuration to the file
/etc/sysconfig/iptables:

```text
# service iptables save
iptables: Saving firewall rules to /etc/sysconfig/iptables:[  OK  ]
```

## 3.5.3.2.6 Ensure iptables is enabled and running (Automated)

Level: L1

Run the following command to enable and start iptables:

```text
# systemctl --now enable iptables
```

## 3.5.3.3.1 Ensure ip6tables loopback traffic is configured (Automated)

Level: L1

Run the following commands to implement the loopback rules:

```text
# ip6tables -A INPUT -i lo -j ACCEPT
# ip6tables -A OUTPUT -o lo -j ACCEPT
# ip6tables -A INPUT -s ::1 -j DROP
```

## 3.5.3.3.2 Ensure ip6tables outbound and established connections are configured (Manual)

Level: L1

Configure iptables in accordance with site policy. The following commands will implement
a policy to allow all outbound connections and all established connections:

```text
# ip6tables -A OUTPUT -p tcp -m state --state NEW,ESTABLISHED -j ACCEPT
# ip6tables -A OUTPUT -p udp -m state --state NEW,ESTABLISHED -j ACCEPT
# ip6tables -A OUTPUT -p icmp -m state --state NEW,ESTABLISHED -j ACCEPT
# ip6tables -A INPUT -p tcp -m state --state ESTABLISHED -j ACCEPT
# ip6tables -A INPUT -p udp -m state --state ESTABLISHED -j ACCEPT
# ip6tables -A INPUT -p icmp -m state --state ESTABLISHED -j ACCEPT
```

## 3.5.3.3.3 Ensure ip6tables firewall rules exist for all open ports (Automated)

Level: L1

For each port identified in the audit which does not have a firewall rule establish a proper
rule for accepting inbound connections:

```text
# ip6tables -A INPUT -p <protocol> --dport <port> -m state --state NEW -j ACCEPT
```

## 3.5.3.3.4 Ensure ip6tables default deny firewall policy (Automated)

Level: L1

Run the following commands to implement a default DROP policy:

```text
# ip6tables -P INPUT DROP
# ip6tables -P OUTPUT DROP
# ip6tables -P FORWARD DROP
```

## 3.5.3.3.5 Ensure ip6tables rules are saved (Automated)

Level: L1

Run the following commands to create or update the /etc/sysconfig/ip6tables file:
Run the following command to review the current running iptables configuration:

```text
# ip6tables -L
```

Output should include:

```text
Chain INPUT (policy DROP)
target     prot opt source               destination
ACCEPT     all      anywhere             anywhere
DROP       all      localhost            anywhere
ACCEPT     tcp      anywhere             anywhere             state ESTABLISHED
ACCEPT     udp      anywhere             anywhere             state ESTABLISHED
ACCEPT     icmp     anywhere             anywhere             state ESTABLISHED
ACCEPT     tcp      anywhere             anywhere             tcp dpt:ssh state NEW
Chain FORWARD (policy DROP)
target     prot opt source               destination
Chain OUTPUT (policy DROP)
target     prot opt source               destination
ACCEPT     all      anywhere             anywhere
ACCEPT     tcp      anywhere             anywhere             state NEW,ESTABLISHED
ACCEPT     udp      anywhere             anywhere             state NEW,ESTABLISHED
ACCEPT     icmp     anywhere             anywhere             state NEW,ESTABLISHED
```

Run the following command to save the verified running configuration to the file
/etc/sysconfig/ip6tables:

```text
# service ip6tables save
ip6tables: Saving firewall rules to /etc/sysconfig/ip6table[  OK  ]
```

## 3.5.3.3.6 Ensure ip6tables is enabled and running (Automated)

Level: L1

Run the following command to enable and start ip6tables:

```text
# systemctl --now start ip6tables
```

## 3.5.4 Ensure IP tunnels are not configured (Automated)

Level: STIG

Remove all unapproved tunnels from the system, or document them with the Authorizing
Official.
To remove them edit the /etc/ipsec.conf and /etc/ipsec.d/*.conf files removing any
lines indicating a conn parameter is configured.
Example: vim /etc/ipsec.conf

```text
Remove and lines with a "conn" parameter set.
```

## 4.1.1.1 Ensure auditd is installed (Automated)

Level: L2

Run the following command to install auditd

```text
# yum install audit audit-libs
```

## 4.1.1.2 Ensure auditd service is enabled and running (Automated)

Level: L2 Server , L2 Workstation , STIG

Run the following command to enable and start auditd :

```text
# systemctl --now enable auditd
```

## 4.1.1.3 Ensure auditing for processes that start prior to auditd is enabled (Automated)

Level: L2

Edit /etc/default/grub and add audit=1 to GRUB_CMDLINE_LINUX:

```text
GRUB_CMDLINE_LINUX="audit=1"
```

Run the following script to update the grub2 configuration:

```text
#!/usr/bin/env bash
GFCU()
{
   grubfile=$(find /boot -type f \( -name 'grubenv' -o -name 'grub.conf' -o -name 'grub.cfg' \) -exec grep -Pl '^\h*(kernelopts=|linux|kernel)' {} \;)
   grubdir=$(dirname "$grubfile")
   grub2-mkconfig -o "$grubdir/grub.cfg"
}
GFCU
```

## 4.1.2.1 Ensure audit log storage size is configured (Automated)

Level: L2

Set the following parameter in /etc/audit/auditd.conf in accordance with site policy:

```text
max_log_file = <MB>
```

## 4.1.2.2 Ensure audit logs are not automatically deleted (Automated)

Level: L2

Set the following parameter in /etc/audit/auditd.conf:

```text
max_log_file_action = keep_logs
```

## 4.1.2.3 Ensure audit system is set to single when the disk is full. (Automated)

Level: STIG

Configure the action the operating system takes if the disk the audit records are written to
becomes full.
Uncomment or edit the disk_full_action option in /etc/audisp/audisp-remote.conf.
Example: vim /etc/audisp/audisp-remote.conf
Set it to syslog, single, or halt, such as the following example:

```text
disk_full_action = single
```

## 4.1.2.4 Ensure system notification is sent out when volume is 75% full (Manual)

Level: STIG

Configure the operating system to initiate an action to notify the Authorizing Official (at a
minimum) when allocated audit record storage volume reaches 75 percent of the
repository maximum audit record storage capacity.
Check the system configuration to determine the partition the audit records are being
written to:

```text
# grep -iw log_file /etc/audit/auditd.conf
```

Determine the size of the partition that audit records are written to (with the example
being /var/log/audit/):

```text
# df -h /var/log/audit/
```

Set the value of the space_left keyword in /etc/audit/auditd.conf to 75 percent of the
partition size.
Example: vim /etc/audit/auditd.conf
Add the line with space_left set to 75% or the partition size.
Example:

```text
space_left = 225
```

## 4.1.2.5 Ensure system is disabled when audit logs are full (Automated)

Level: L2 Server , L2 Workstation , STIG

Set the following parameters in /etc/audit/auditd.conf:

```text
space_left_action = email
action_mail_acct = root
admin_space_left_action = halt
```

## 4.1.2.6 Ensure audit system action is defined for sending errors (Automated)

Level: STIG

Configure the action the operating system takes if there is an error sending audit records to
a remote system.
Uncomment the network_failure_action option in /etc/audisp/audisp-remote.conf
and set it to syslog, single, or halt.
Example: vim /etc/audisp/audisp-remote.conf
Add the line as shown in below

```text
network_failure_action = syslog
```

## 4.1.2.7 Ensure audit_backlog_limit is sufficient (Automated)

Level: L2

Edit /etc/default/grub and add audit_backlog_limit=\<BACKLOG SIZE\> to
GRUB_CMDLINE_LINUX:
Example:

```text
GRUB_CMDLINE_LINUX="audit_backlog_limit=8192"
```

Run the following script to update the grub2 configuration:

```text
#!/usr/bin/env bash
GFCU()
{
   grubfile=$(find /boot -type f \( -name 'grubenv' -o -name 'grub.conf' -o -name 'grub.cfg' \) -exec grep -Pl '^\h*(kernelopts=|linux|kernel)' {} \;)
   grubdir=$(dirname "$grubfile")
   grub2-mkconfig -o "$grubdir/grub.cfg"
}
GFCU
```

## 4.1.2.8 Ensure audit logs are stored on a different system. (Manual)

Level: STIG

Configure the operating system to off-load audit records onto a different system or media
from the system being audited.
Set the remote server option in /etc/audisp/audisp-remote.conf with the IP address of
the log aggregation server.
Example: vim /etc/audisp/audisp-remote.conf
Add, uncomment or update the following line:
Note: The ip address listed is just for an example. Replace it with the IP address or the log
aggregation server in your environment.

```text
remote_server = 10.0.21.1
```

## 4.1.2.9 Ensure audit logs on separate system are encrypted. (Automated)

Level: STIG

Configure the operating system to encrypt the transfer of off-loaded audit records onto a
different system or media from the system being audited.
Add or update the /etc/audisp/audisp-remote.conf and set it with the following line:
Example: vim /etc/audisp/audisp-remote.conf
Add, uncomment or update the following line:

```text
enable_krb5 = yes
```

## 4.1.2.10 Ensure the auditing processing failures are handled. (Automated)

Level: STIG

Configure the operating system to shut down or notify staff in the event of an audit
processing failure.
To add or correct the option to shut down the operating system use the following
command:

```text
# auditctl -f 2
```

Edit the /etc/audit/rules.d/audit.rules file and add the following line:
Example: vim /etc/audit/rules.d/audit.rules
Add this line:

```text
-f 2
```

If availability has been determined to be more important, and this decision is documented
with the Authorizing Official, configure the operating system to notify the
appropriate staff in the event of an audit processing failure with the following command:

```text
# auditctl -f 1
```

Edit the /etc/audit/rules.d/audit.rules file and add the following line:
Example: vim /etc/audit/rules.d/audit.rules
Add this line:

```text
-f 1
```

The audit daemon must be restarted for changes to take effect:

```text
# service auditd restart
```

## 4.1.2.11 Ensure off-load of audit logs. (Automated)

Level: STIG

Edit the /etc/audisp/plugins.d/au-remote.conf file and add, uncomment or update the
following values:
Example: vim /etc/audisp/plugins.d/au-remote.conf
Add uncomment or update the following lines:

```text
direction = out
path = /sbin/audisp-remote
type = always
```

The audit daemon must be restarted for changes to take effect:

```text
# service auditd restart
```

## 4.1.2.12 Ensure action is taken when audisp-remote buffer is full (Automated)

Level: STIG

Edit the /etc/audisp/audispd.conf file and add or update the overflow_action option:
Example: vim /etc/audisp/audispd.conf
Add, update or uncomment the following line:

```text
overflow_action = syslog
```

The audit daemon must be restarted for changes to take effect:

```text
# service auditd restart
```

## 4.1.2.13 Ensure off-loaded audit logs are labeled. (Automated)

Level: STIG

Edit the /etc/audisp/audispd.conf file and add or update the name_format option:
Example: vim /etc/audisp/audispd.conf
Add the name format to include hostname, fqd, or numeric.
Example:

```text
name_format = hostname
```

The audit daemon must be restarted for changes to take effect:

```text
# service auditd restart
```

## 4.1.3.1 Ensure events that modify date and time information are collected (Automated)

Level: L2

For 32 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/50-time_change.rules
Add the following lines:

```text
-a always,exit -F arch=b32 -S adjtimex -S settimeofday -S stime -k time-change
-a always,exit -F arch=b32 -S clock_settime -k time-change
-w /etc/localtime -p wa -k time-change
```

For 64 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/50-time_change.rules
Add the following lines:

```text
-a always,exit -F arch=b64 -S adjtimex -S settimeofday -k time-change
-a always,exit -F arch=b32 -S adjtimex -S settimeofday -S stime -k time-change
-a always,exit -F arch=b64 -S clock_settime -k time-change
-a always,exit -F arch=b32 -S clock_settime -k time-change
-w /etc/localtime -p wa -k time-change
```

## 4.1.3.2 Ensure system administrator command executions (sudo) are collected (Automated)

Level: L2

For 32 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in
.rules:
Example: vi /etc/audit/rules.d/50-actions.rules
Add the following line:

```text
-a exit,always -F arch=b32 -C euid!=uid -F euid=0 -F auid>=1000 -F auid!=4294967295 -S execve -k actions
```

For 64 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in
.rules:
Example: vi /etc/audit/rules.d/50-actions.rules
Add the following lines:

```text
-a always,exit -F arch=b64 -C euid!=uid -F euid=0 -F auid>=1000 -F auid!=4294967295 -S execve -k actions
-a always,exit -F arch=b32 -C euid!=uid -F euid=0 -F auid>=1000 -F auid!=4294967295 -S execve -k actions
```

## 4.1.3.3 Ensure session initiation information is collected (Automated)

Level: L2

Edit or create a file in the /etc/audit/rules.d/ directory ending in .rules
Example: vi /etc/audit/rules.d/50-session.rules
Add the following lines:

```text
-w /var/run/utmp -p wa -k session
-w /var/log/wtmp -p wa -k logins
-w /var/log/btmp -p wa -k logins
```

## 4.1.3.4 Ensure events that modify the system's Mandatory Access Controls are collected (Automated)

Level: L2

Edit or create a file in the /etc/audit/rules.d/ directory ending in .rules
Example: vi /etc/audit/rules.d/50-MAC_policy.rules
Add the following lines:

```text
-w /etc/selinux/ -p wa -k MAC-policy
-w /usr/share/selinux/ -p wa -k MAC-policy
```

## 4.1.3.5 Ensure events that modify the system's network environment are collected (Automated)

Level: L2

For 32 bit systems edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/50-system_local.rules
Add the following lines:

```text
-a always,exit -F arch=b32 -S sethostname -S setdomainname -k system-locale -w /etc/issue -p wa -k system-locale
-w /etc/issue.net -p wa -k system-locale
-w /etc/hosts -p wa -k system-locale
-w /etc/sysconfig/network -p wa -k system-locale
```

For 64 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/50-system_local.rules
Add the following lines:

```text
-a always,exit -F arch=b64 -S sethostname -S setdomainname -k system-locale -a always,exit -F arch=b32 -S sethostname -S setdomainname -k system-locale -w /etc/issue -p wa -k system-locale
-w /etc/issue.net -p wa -k system-locale
-w /etc/hosts -p wa -k system-locale
-w /etc/sysconfig/network -p wa -k system-locale
```

## 4.1.3.6 Ensure successful file system mounts are collected (Automated)

Level: L2

For 32 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/50-mounts.rules
Add the following lines:

```text
-a always,exit -F arch=b32 -S mount -F auid>=1000 -F auid!=4294967295 -k mounts
```

For 64 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/50-mounts.rules
Add the following lines:

```text
-a always,exit -F arch=b64 -S mount -F auid>=1000 -F auid!=4294967295 -k mounts
-a always,exit -F arch=b32 -S mount -F auid>=1000 -F auid!=4294967295 -k mounts
```

## 4.1.3.7 Ensure kernel module loading and unloading is collected (Automated)

Level: L2 Server , L2 Workstation , STIG

For 32 bit systems edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/50-modules.rules
Add the following lines:

```text
-w /sbin/insmod -p x -k modules
-w /sbin/rmmod -p x -k modules
-w /sbin/modprobe -p x -k modules
-a always,exit -F arch=b32 -S init_module -S delete_module -k modules
```

For 64 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/50-modules.rules
Add the following lines:

```text
-w /sbin/insmod -p x -k modules
-w /sbin/rmmod -p x -k modules
-w /sbin/modprobe -p x -k modules
-a always,exit -F arch=b64 -S init_module -S delete_module -k modules
```

## 4.1.3.8 Ensure changes to system administration scope (sudoers) is collected (Automated)

Level: L2 Server , L2 Workstation , STIG

Edit or create a file in the /etc/audit/rules.d/ directory ending in .rules
_Example: vi /etc/audit/rules.d/50-scope.rules
Add the following lines:

```text
-w /etc/sudoers -p wa -k scope
-w /etc/sudoers.d/ -p wa -k scope
```

## 4.1.3.9 Ensure file deletion events by users are collected (Automated)

Level: L2 Server , L2 Workstation , STIG

For 32 bit systems edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/50-deletion.rules
Add the following lines:

```text
-a always,exit -F arch=b32 -S unlink -S unlinkat -S rename -S renameat -F
auid>=1000 -F auid!=4294967295 -k delete
```

For 64 bit systems edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/50-deletion.rules
Add the following lines:

```text
-a always,exit -F arch=b64 -S unlink -S unlinkat -S rename -S renameat -F
auid>=1000 -F auid!=4294967295 -k delete
-a always,exit -F arch=b32 -S unlink -S unlinkat -S rename -S renameat -F
auid>=1000 -F auid!=4294967295 -k delete
```

## 4.1.3.10 Ensure use of privileged commands is collected (Automated)

Level: L2 Server , L2 Workstation , STIG

To remediate this issue, the system administrator will have to execute a find command to
locate all the privileged programs and then add an audit line for each one of them.
The audit parameters associated with this are as follows:
 -F path=" $1 " - will populate each file name found through the find command and
processed by awk.
 -F perm=x - will write an audit record if the file is executed.
 -F audit\>=1000 - will write a record if the user executing the command is not a
privileged user.
 -F auid!= 4294967295 - will ignore Daemon events
All audit records should be tagged with the identifier "privileged".
Run the following command replacing with a list of partitions where programs can be
executed from on your system:

```text
# find <partition> -xdev \( -perm -4000 -o -perm -2000 \) -type f | awk '{print "-a always,exit -F path=" $1 " -F perm=x -F auid>='"$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)"' -F auid!=4294967295 -k privileged" }'
```

Edit or create a file in the /etc/audit/rules.d/ directory ending in .rules and add all
resulting lines to the file.
Example:

```text
# find / -xdev \( -perm -4000 -o -perm -2000 \) -type f | awk '{print "-a always,exit -F path=" $1 " -F perm=x -F auid>='"$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)"' -F auid!=4294967295 -k privileged" }' >> /etc/audit/rules.d/50-privileged.rules
```

## 4.1.3.11 Ensure unsuccessful unauthorized file access attempts are collected (Automated)

Level: L2 Server , L2 Workstation , STIG

For 32 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/50-access.rules
Add the following lines:

```text
-a always,exit -F arch=b32 -S creat -S open -S openat -S truncate -S ftruncate -F exit=-EACCES -F auid>=1000 -F auid!=4294967295 -k access
-a always,exit -F arch=b32 -S creat -S open -S openat -S truncate -S ftruncate -F exit=-EPERM -F auid>=1000 -F auid!=4294967295 -k access
```

For 64 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/50-access.rules
Add the following lines:

```text
-a always,exit -F arch=b64 -S creat -S open -S openat -S truncate -S ftruncate -F exit=-EACCES -F auid>=1000 -F auid!=4294967295 -k access
-a always,exit -F arch=b32 -S creat -S open -S openat -S truncate -S ftruncate -F exit=-EACCES -F auid>=1000 -F auid!=4294967295 -k access
-a always,exit -F arch=b64 -S creat -S open -S openat -S truncate -S ftruncate -F exit=-EPERM -F auid>=1000 -F auid!=4294967295 -k access
-a always,exit -F arch=b32 -S creat -S open -S openat -S truncate -S ftruncate -F exit=-EPERM -F auid>=1000 -F auid!=4294967295 -k access
```

## 4.1.3.12 Ensure discretionary access control permission modification events are collected (Automated)

Level: L2 Server , L2 Workstation , STIG

For 32 bit systems edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/50-perm_mod.rules
Add the following lines:

```text
-a always,exit -F arch=b32 -S chmod -S fchmod -S fchmodat -F auid>=1000 -F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b32 -S chown -S fchown -S fchownat -S lchown -F
auid>=1000 -F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b32 -S setxattr -S lsetxattr -S fsetxattr -S removexattr -S lremovexattr -S fremovexattr -F auid>=1000 -F auid!=4294967295 -k perm_mod
```

For 64 bit systems Edit or create a file in the /etc/audit/rules.d/ directory ending in

```text
.rules
```

Example: vi /etc/audit/rules.d/50-perm_mod.rules
Add the following lines:

```text
-a always,exit -F arch=b64 -S chmod -S fchmod -S fchmodat -F auid>=1000 -F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b32 -S chmod -S fchmod -S fchmodat -F auid>=1000 -F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b64 -S chown -S fchown -S fchownat -S lchown -F
auid>=1000 -F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b32 -S chown -S fchown -S fchownat -S lchown -F
auid>=1000 -F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b64 -S setxattr -S lsetxattr -S fsetxattr -S removexattr -S lremovexattr -S fremovexattr -F auid>=1000 -F auid!=4294967295 -k perm_mod
-a always,exit -F arch=b32 -S setxattr -S lsetxattr -S fsetxattr -S removexattr -S lremovexattr -S fremovexattr -F auid>=1000 -F auid!=4294967295 -k perm_mod
```

## 4.1.3.13 Ensure login and logout events are collected (Automated)

Level: L2 Server , L2 Workstation , STIG

Edit or create a file in the /etc/audit/rules.d/ directory ending in .rules
Example: vi /etc/audit/rules.d/50-logins.rules
Add the following lines:

```text
-w /var/log/lastlog -p wa -k logins
-w /var/run/faillock/ -p wa -k logins
```

## 4.1.3.14 Ensure events that modify user/group information are collected (Automated)

Level: L2 Server , L2 Workstation , STIG

Edit or create a file in the /etc/audit/rules.d/ directory ending in .rules
Example: vi /etc/audit/rules.d/50-identity.rules
Add the following lines:

```text
-w /etc/group -p wa -k identity
-w /etc/passwd -p wa -k identity
-w /etc/gshadow -p wa -k identity
-w /etc/shadow -p wa -k identity
-w /etc/security/opasswd -p wa -k identity
```

## 4.1.3.15 Ensure all uses of the passwd command are audited. (Automated)

Level: STIG

Configure the operating system to generate audit records when successful/unsuccessful
attempts to use the passwd command occur.
Add or update the following rule in /etc/audit/rules.d/audit.rules:
Example: vim /etc/audit/rules.d/audit.rules
Add, update or uncomment this line below

```text
-a always,exit -F path=/usr/bin/passwd -F auid>=1000 -F auid!=4294967295 -k privileged-passwd
```

The audit daemon must be restarted for the changes to take effect.

```text
# service auditd restart
```

## 4.1.3.16 Ensure auditing of the unix_chkpwd command (Automated)

Level: STIG

Configure the operating system to generate audit records when successful/unsuccessful
attempts to use the unix_chkpwd command occur.
Add or update the following rule in /etc/audit/rules.d/audit.rules:
Example: vim /etc/audit/rules.d/audit.rules
Add, uncomment or update this line:

```text
-a always,exit -F path=/usr/sbin/unix_chkpwd -F auid>=1000 -F auid!=4294967295 -k privileged-passwd
```

The audit daemon must be restarted for the changes to take effect.

```text
# service auditd restart
```

## 4.1.3.17 Ensure audit of the gpasswd command (Automated)

Level: STIG

Configure the operating system to generate audit records when successful/unsuccessful
attempts to use the gpasswd command occur.
Add or update the following rule in /etc/audit/rules.d/audit.rules:
Example: vim /etc/audit/rules.d/audit.rules
Add, uncomment or update the following line:

```text
-a always,exit -F path=/usr/bin/gpasswd -F auid>=1000 -F auid!=4294967295 -k privileged-passwd
```

The audit daemon must be restarted for the changes to take effect.

```text
# service auditd restart
```

## 4.1.3.18 Ensure audit all uses of chage (Automated)

Level: STIG

Configure the operating system to generate audit records when successful/unsuccessful
attempts to use the chage command occur.
Add or update the following rule in /etc/audit/rules.d/audit.rules:
Example: vim /etc/audit/rules.d/audit.rules
Add, uncomment or update the line:

```text
-a always,exit -F path=/usr/bin/chage -F auid>=1000 -F auid!=4294967295 -k privileged-passwd
```

The audit daemon must be restarted for the changes to take effect.

```text
# service auditd restart
```

## 4.1.3.19 Ensure audit all uses of the chsh command. (Automated)

Level: STIG

Configure the operating system to generate audit records when successful/unsuccessful
attempts to use the chsh command occur.
Add or update the following rule in /etc/audit/rules.d/audit.rules:
Example: vim /etc/audit/rules.d/audit.rules
Add, uncomment or update the following line:

```text
-a always,exit -F path=/usr/bin/chsh -F auid>=1000 -F auid!=4294967295 -k privileged-priv_change
```

The audit daemon must be restarted for the changes to take effect.

```text
# service auditd restart
```

## 4.1.3.20 Ensure audit the umount command (Automated)

Level: STIG

Configure the operating system to generate audit records when successful/unsuccessful
attempts to use the umount command occur.
Add or update the following rule in /etc/audit/rules.d/audit.rules:
Example: vim /etc/audit/rules.d/audit.rules
Add, uncomment or update the following line:

```text
-a always,exit -F path=/usr/bin/umount -F auid>=1000 -F auid!=4294967295 -k privileged-mount
```

The audit daemon must be restarted for the changes to take effect.

```text
# service auditd restart
```

## 4.1.3.21 Ensure audit of postdrop command (Automated)

Level: STIG

Configure the operating system to generate audit records when successful/unsuccessful
attempts to use the postdrop command occur.
Add or update the following rule in /etc/audit/rules.d/audit.rules:
Example: vim /etc/audit/rules.d/audit.rules
Add, uncomment or update the following line:

```text
-a always,exit -F path=/usr/sbin/postdrop -F auid>=1000 -F auid!=4294967295 -k privileged-postfix
```

The audit daemon must be restarted for the changes to take effect.

```text
# service auditd restart
```

## 4.1.3.22 Ensure audit of postqueue command. (Automated)

Level: STIG

Configure the operating system to generate audit records when successful/unsuccessful
attempts to use the postqueue command occur.
Add or update the following rule in /etc/audit/rules.d/audit.rules`:
Example: vim /etc/audit/rules.d/audit.rules
Add, uncomment or update the following line:

```text
-a always,exit -F path=/usr/sbin/postqueue -F auid>=1000 -F auid!=4294967295 -k privileged-postfix
```

The audit daemon must be restarted for the changes to take effect.

```text
# service auditd restart
```

## 4.1.3.23 Ensure audit ssh-keysign command. (Automated)

Level: STIG

Configure the operating system to generate audit records when successful/unsuccessful
attempts to use the ssh-keysign command occur.
Add or update the following rule in /etc/audit/rules.d/audit.rules:
Example: vim /etc/audit/rules.d/audit.rules
Add, uncomment or update the following line:

```text
-a always,exit -F path=/usr/libexec/openssh/ssh-keysign -F auid>=1000 -F auid!=4294967295 -k privileged-ssh
```

The audit daemon must be restarted for the changes to take effect.

```text
# service auditd restart
```

## 4.1.3.24 Ensure audit of crontab command (Automated)

Level: STIG

Configure the operating system to generate audit records when successful/unsuccessful
attempts to use the crontab command occur.
Add or update the following rule in /etc/audit/rules.d/audit.rules:
Example: vim /etc/audit/rules.d/audit.rules
Add, uncomment or update the following line:

```text
-a always,exit -F path=/usr/bin/crontab -F auid>=1000 -F auid!=4294967295 -k privileged-cron
```

The audit daemon must be restarted for the changes to take effect.

```text
# service auditd restart
```

## 4.1.3.25 Ensure audit of kmod command (Automated)

Level: STIG

Configure the operating system to generate audit records when successful/unsuccessful
attempts to use the kmod command occur.
Add or update the following rule in /etc/audit/rules.d/audit.rules:
Example: vim /etc/audit/rules.d/audit.rules
Add, uncomment or update the following line:

```text
-w /usr/bin/kmod -p x -F auid!=4294967295 -k module-change
```

The audit daemon must be restarted for the changes to take effect.

```text
# service auditd restart
```

## 4.1.3.26 Ensure audit of the rmdir syscall (Automated)

Level: STIG

Configure the operating system to generate audit records when successful/unsuccessful
attempts to use the rmdir syscall occur.
Add the following rules in /etc/audit/rules.d/audit.rules:
Note: The rules are duplicated to cover both 32-bit and 64-bit architectures. Only the lines
appropriate for the system architecture must be configured.
Example: vim /etc/audit/rules.d/audit.rules
Add, uncomment or update the following line that fits your system architecture:

```text
-a always,exit -F arch=b32 -S rmdir -F auid>=1000 -F auid!=4294967295 -k delete
-a always,exit -F arch=b64 -S rmdir -F auid>=1000 -F auid!=4294967295 -k delete
```

The audit daemon must be restarted for the changes to take effect.

```text
# service auditd restart
```

## 4.1.3.27 Ensure audit of unlink syscall (Automated)

Level: STIG

Configure the operating system to generate audit records when successful/unsuccessful
attempts to use the unlink syscall occur.
Add the following rules in /etc/audit/rules.d/audit.rules:
Example: vim /etc/audit/rules.d/audit.rules
Add, uncomment or update the following line depending on your system architecture:
Note: The rules are duplicated to cover both 32-bit and 64-bit architectures. Only the lines
appropriate for the system architecture must be configured.

```text
-a always,exit -F arch=b32 -S unlink -F auid>=1000 -F auid!=4294967295 -k delete
-a always,exit -F arch=b64 -S unlink -F auid>=1000 -F auid!=4294967295 -k delete
```

The audit daemon must be restarted for the changes to take effect.

```text
# service auditd restart
```

## 4.1.3.28 Ensure audit unlinkat syscall (Automated)

Level: STIG

Configure the operating system to generate audit records when successful/unsuccessful
attempts to use the unlinkat syscall occur.
Add the following rules in /etc/audit/rules.d/audit.rules:
Example: vim /etc/audit/rules.d/audit.rules
Add, uncomment, update the following line for the appropriate system architecture.
Note: The rules are duplicated to cover both 32-bit and 64-bit architectures. Only the lines
appropriate for the system architecture must be configured.

```text
-a always,exit -F arch=b32 -S unlinkat -F auid>=1000 -F auid!=4294967295 -k delete
-a always,exit -F arch=b64 -S unlinkat -F auid>=1000 -F auid!=4294967295 -k delete
```

The audit daemon must be restarted for the changes to take effect.

```text
# service auditd restart
```

## 4.1.3.29 Ensure audit pam_timestamp_check command (Automated)

Level: STIG

Configure the operating system to generate audit records when successful/unsuccessful
attempts to use the pam_timestamp_check command occur.
Add or update the following rule in /etc/audit/rules.d/audit.rules:
Example: vim /etc/audit/rules.d/audit.rules
Add, uncomment or update the following line:

```text
-a always,exit -F path=/usr/sbin/pam_timestamp_check -F auid>=1000 -F auid!=4294967295 -k privileged-pam
```

The audit daemon must be restarted for the changes to take effect.

```text
# service auditd restart
```

## 4.1.3.30 Ensure audit of the finit_module syscall (Automated)

Level: STIG

Configure the operating system to generate audit records when successful/unsuccessful
attempts to use the finit_module syscall occur.
Add or update the following rules in /etc/audit/rules.d/audit.rules:
Example: vim /etc/audit/rules.d/audit.rules
Note: The rules are duplicated to cover both 32-bit and 64-bit architectures. Only the lines
appropriate for the system architecture must be configured.
Add, uncomment or update the following line for the appropriate architecture:

```text
-a always,exit -F arch=b32 -S finit_module -k module-change
-a always,exit -F arch=b64 -S finit_module -k module-change
```

The audit daemon must be restarted for the changes to take effect.

```text
# service auditd restart
```

## 4.1.3.31 Ensure audit of the create_module syscall (Automated)

Level: STIG

Configure the operating system to generate audit records when successful/unsuccessful
attempts to use the create_module syscall occur.
Add or update the following rules in /etc/audit/rules.d/audit.rules:
Example: vim /etc/audit/rules.d/audit.rules
Note: The rules are duplicated to cover both 32-bit and 64-bit architectures. Only the lines
appropriate for the system architecture must be configured.
Add, uncomment or update the following line appropriate for the architecture you are
running.

```text
-a always,exit -F arch=b32 -S create_module -k module-change
-a always,exit -F arch=b64 -S create_module -k module-change
```

The audit daemon must be restarted for the changes to take effect.

```text
# service auditd restart
```

## 4.1.3.32 Ensure auditing of all privileged functions (Automated)

Level: STIG

Configure the operating system to audit the execution of privileged functions.
Add or update the following rule in /etc/audit/rules.d/audit.rules:
Example: vim /etc/audit/rules.d/audit.rules
Note: The rules are duplicated to cover both 32-bit and 64-bit architectures. Only the lines
appropriate for the system architecture must be configured.

```text
-a always,exit -F arch=b32 -S execve -C uid!=euid -F euid=0 -k setuid
-a always,exit -F arch=b64 -S execve -C uid!=euid -F euid=0 -k setuid
-a always,exit -F arch=b32 -S execve -C gid!=egid -F egid=0 -k setgid
-a always,exit -F arch=b64 -S execve -C gid!=egid -F egid=0 -k setgid
```

The audit daemon must be restarted for the changes to take effect.

```text
# service auditd restart
```

## 4.1.3.33 Ensure audit of semanage command (Automated)

Level: STIG

Configure the operating system to generate audit records when successful/unsuccessful
attempts to use the semanage command occur.
Add or update the following rule in /etc/audit/rules.d/audit.rules:
Example: vim /etc/audit/rules.d/audit.rules
Add, uncomment or update the following line:

```text
-a always,exit -F path=/usr/sbin/semanage -F auid>=1000 -F auid!=4294967295 -k privileged-priv_change
```

The audit daemon must be restarted for the changes to take effect.

```text
# service auditd restart
```

## 4.1.3.34 Ensure audit of the setsebool command. (Automated)

Level: STIG

Configure the operating system to generate audit records when successful/unsuccessful
attempts to use the setsebool command occur.
Add or update the following rule in /etc/audit/rules.d/audit.rules:
Example: vim /etc/audit/rules.d/audit.rules
Add, uncomment or update the following line:

```text
-a always,exit -F path=/usr/sbin/setsebool -F auid>=1000 -F auid!=4294967295 -k privileged-priv_change
```

The audit daemon must be restarted for the changes to take effect.

```text
# service auditd restart
```

## 4.1.3.35 Ensure audit of the chcon command (Automated)

Level: STIG

Configure the operating system to generate audit records when successful/unsuccessful
attempts to use the chcon command occur.
Add or update the following rule in /etc/audit/rules.d/audit.rules:
Example: vim /etc/audit/rules.d/audit.rules
Add, uncomment or update the following line:

```text
-a always,exit -F path=/usr/bin/chcon -F auid>=1000 -F auid!=4294967295 -k privileged-priv_change
```

The audit daemon must be restarted for the changes to take effect.

```text
# service auditd restart
```

## 4.1.3.36 Ensure audit of the userhelper command (Automated)

Level: STIG

Configure the operating system to generate audit records when successful/unsuccessful
attempts to use the userhelper command occur.
Add or update the following rule in /etc/audit/rules.d/audit.rules:
Example: vim /etc/audit/rules.d/audit.rules
Add, uncomment or update the following line:

```text
-a always,exit -F path=/usr/sbin/userhelper -F auid>=1000 -F auid!=4294967295 -k privileged-passwd
```

The audit daemon must be restarted for the changes to take effect.

```text
# service auditd restart
```

## 4.1.3.37 Ensure audit of the mount command and syscall (Automated)

Level: STIG

Configure the operating system to generate audit records when successful/unsuccessful
attempts to use the mount command and syscall occur.
Add or update the following rules in /etc/audit/rules.d/audit.rules:
Example: vim /etc/audit/rules.d/audit.rules
Note: The rules are duplicated to cover both 32-bit and 64-bit architectures. Only the lines
appropriate for the system architecture must be configured.
Add the following lines appropriate for the architecture:

```text
-a always,exit -F arch=b32 -S mount -F auid>=1000 -F auid!=4294967295 -k privileged-mount
-a always,exit -F arch=b64 -S mount -F auid>=1000 -F auid!=4294967295 -k privileged-mount
-a always,exit -F path=/usr/bin/mount -F auid>=1000 -F auid!=4294967295 -k privileged-mount
```

The audit daemon must be restarted for the changes to take effect.

```text
# service auditd restart
```

## 4.1.3.38 Ensure audit of the su command (Automated)

Level: STIG

Configure the operating system to generate audit records when successful/unsuccessful
attempts to use the su command occur.
Add or update the following rule in /etc/audit/rules.d/audit.rules:
Example: vim /etc/audit/rules.d/audit.rules
Add the following line:

```text
-a always,exit -F path=/usr/bin/su -F auid>=1000 -F auid!=4294967295 -k privileged-priv_change
```

The audit daemon must be restarted for the changes to take effect.

```text
# service auditd restart
```

## 4.1.3.39 Ensure audit of setfiles command (Automated)

Level: STIG

Configure the operating system to generate audit records when successful/unsuccessful
attempts to use the setfiles command occur.
Add or update the following rule in /etc/audit/rules.d/audit.rules:
Example: vim /etc/audit/rules.d/audit.rules
Add, uncomment or update the following line:

```text
-a always,exit -F path=/usr/sbin/setfiles -F auid>=1000 -F auid!=4294967295 -k privileged-priv_change
```

The audit daemon must be restarted for the changes to take effect.

```text
# service auditd restart
```

## 4.1.3.40 Ensure audit all uses of the newgrp command (Automated)

Level: STIG

Configure the operating system to generate audit records when successful/unsuccessful
attempts to use the newgrp command occur.
Add or update the following rule in /etc/audit/rules.d/audit.rules:
Example: vim /etc/audit/rules.d/audit.rules
Add, uncomment or update the following line:

```text
-a always,exit -F path=/usr/bin/newgrp -F auid>=1000 -F auid!=4294967295 -k privileged-priv_change
```

The audit daemon must be restarted for the changes to take effect.

```text
# service auditd restart
```

## 4.1.3.41 Ensure the audit configuration is immutable (Automated)

Level: L2

Edit or create the file /etc/audit/rules.d/99-finalize.rules and add the following line
at the end of the file:

```text
-e 2
```

## 4.1.4.1 Ensure Audit logs are owned by root and mode 0600 or less permissive (Automated)

Level: STIG

Change the mode of the audit log files with the following command:

```text
# chmod 0600 [audit_file]
```

Change the owner and group owner of the audit log files with the following command:

```text
# chown root:root [audit_file]
```

## 4.2.1.1 Ensure rsyslog is installed (Automated)

Level: L1

Run the following command to install rsyslog:

```text
# yum install rsyslog
```

## 4.2.1.2 Ensure rsyslog Service is enabled and running (Automated)

Level: L1

Run the following command to enable and start rsyslog:

```text
# systemctl --now enable rsyslog
```

## 4.2.1.3 Ensure rsyslog default file permissions configured (Automated)

Level: L1

Edit the /etc/rsyslog.conf and /etc/rsyslog.d/*.conf files and set $FileCreateMode to
0640 or more restrictive:

```text
$FileCreateMode 0640
```

## 4.2.1.4 Ensure logging is configured (Manual)

Level: L1 Server , L1 Workstation , STIG

Edit the following lines in the /etc/rsyslog.conf and /etc/rsyslog.d/*.conf files as
appropriate for your environment:

```text
*.emerg                                  :omusrmsg:*
auth,authpriv.*                          /var/log/secure
mail.*                                  -/var/log/mail
mail.info                               -/var/log/mail.info
mail.warning                            -/var/log/mail.warn
mail.err                                 /var/log/mail.err
news.crit                               -/var/log/news/news.crit
news.err                                -/var/log/news/news.err
news.notice                             -/var/log/news/news.notice *.=warning;*.=err                       -/var/log/warn
*.crit                                   /var/log/warn *.*;mail.none;news.none                 -/var/log/messages
local0,local1.*                         -/var/log/localmessages local2,local3.*                         -/var/log/localmessages local4,local5.*                         -/var/log/localmessages local6,local7.*                         -/var/log/localmessages
```

Run the following command to reload the rsyslogd configuration:

```text
# systemctl restart rsyslog
```

## 4.2.1.5 Ensure rsyslog is configured to send logs to a remote log host (Automated)

Level: L1 Server , L1 Workstation , STIG

Edit the /etc/rsyslog.conf and /etc/rsyslog.d/*.conf files and add one of the following
lines:
Newer syntax:

```text
<files to sent to the remote log server> action(type="omfwd" target="<FQDN or ip of loghost>" port="<port number>" protocol="tcp" action.resumeRetryCount="<number of re-tries>"
                                                queue.type="LinkedList" queue.size=<number of messages to queue>")
```

Example:

```text
*.* action(type="omfwd" target="192.168.2.100" port="514" protocol="tcp"
           action.resumeRetryCount="100"
           queue.type="LinkedList" queue.size="1000")
```

Older syntax:

```text
*.* @@<FQDN or ip of loghost>
```

Example:

```text
*.* @@192.168.2.100
```

Run the following command to reload the rsyslog configuration:

```text
# systemctl restart rsyslog
```

## 4.2.1.6 Ensure remote rsyslog messages are only accepted on designated log hosts. (Manual)

Level: L1 Server , L1 Workstation , STIG

For hosts that are designated as log hosts, edit the /etc/rsyslog.conf file and un-
comment or add the following lines:

```text
$ModLoad imtcp
$InputTCPServerRun 514
```

For hosts that are not designated as log hosts, edit the /etc/rsyslog.conf file and
comment or remove the following lines:

```text
# $ModLoad imtcp
# $InputTCPServerRun 514
```

Run the following command to reload the rsyslogd configuration:

```text
# systemctl restart rsyslog
```

## 4.2.2.1 Ensure journald is configured to send logs to rsyslog (Automated)

Level: L1

Edit the /etc/systemd/journald.conf file and add the following line:

```text
ForwardToSyslog=yes
```

## 4.2.2.2 Ensure journald is configured to compress large log files (Automated)

Level: L1

Edit the /etc/systemd/journald.conf file and add the following line:

```text
Compress=yes
```

## 4.2.2.3 Ensure journald is configured to write logfiles to persistent disk (Automated)

Level: L1

Edit the /etc/systemd/journald.conf file and add the following line:

```text
Storage=persistent
```

## 4.2.3 Ensure logrotate is configured (Manual)

Level: L1

Edit /etc/logrotate.conf and /etc/logrotate.d/* to ensure logs are rotated according
to site policy.

## 4.2.4 Ensure permissions on all logfiles are configured (Manual)

Level: L1

Run the following commands to set permissions on all existing log files:

```text
# find /var/log -type f -exec chmod g-wx,o-rwx "{}" +
```

Note: The configuration for your logging software or services may need to also be modified for
any logs that had incorrect permissions, otherwise, the permissions may be reverted to the
incorrect permissions

## 5.1.1 Ensure cron daemon is enabled and running (Automated)

Level: L1

Run the following command to enable and start cron:

```text
# systemctl --now enable crond
```

OR
Run the following command to remove cron:

```text
# yum remove cronie
```

## 5.1.2 Ensure permissions on /etc/crontab are configured (Automated)

Level: L1

Run the following commands to set ownership and permissions on /etc/crontab:

```text
# chown root:root /etc/crontab
# chmod u-x,og-rwx /etc/crontab
```

OR
Run the following command to remove cron:

```text
# yum remove cronie
```

## 5.1.3 Ensure permissions on /etc/cron.hourly are configured (Automated)

Level: L1

Run the following commands to set ownership and permissions on the /etc/cron.hourly/
directory:

```text
# chown root:root /etc/cron.hourly/
# chmod og-rwx /etc/cron.hourly/
```

OR
Run the following command to remove cron

```text
# yum remove cronie
```

## 5.1.4 Ensure permissions on /etc/cron.daily are configured (Automated)

Level: L1

Run the following commands to set ownership and permissions on /etc/cron.daily
directory:

```text
# chown root:root /etc/cron.daily
# chmod og-rwx /etc/cron.daily
```

OR
Run the following command to remove cron:

```text
# yum remove cronie
```

## 5.1.5 Ensure permissions on /etc/cron.weekly are configured (Automated)

Level: L1

Run the following commands to set ownership and permissions on /etc/cron.weekly/
directory:

```text
# chown root:root /etc/cron.weekly/
# chmod og-rwx /etc/cron.weekly/
```

OR
Run the following command to remove cron:

```text
# yum remove cronie
```

## 5.1.6 Ensure permissions on /etc/cron.monthly are configured (Automated)

Level: L1

Run the following commands to set ownership and permissions on /etc/cron.monthly
directory:

```text
# chown root:root /etc/cron.monthly
# chmod og-rwx /etc/cron.monthly
```

OR
Run the following command to remove cron:

```text
# yum remove cronie
```

## 5.1.7 Ensure permissions on /etc/cron.d are configured (Automated)

Level: L1

Run the following commands to set ownership and permissions on /etc/cron.d directory:

```text
# chown root:root /etc/cron.d
# chmod og-rwx /etc/cron.d
```

OR
Run the following command to remove cron:

```text
# yum remove cronie
```

## 5.1.8 Ensure cron is restricted to authorized users (Automated)

Level: L1 Server , L1 Workstation , STIG

Run the following command to remove /etc/cron.deny:

```text
# rm /etc/cron.deny
```

Run the following command to create /etc/cron.allow

```text
# touch /etc/cron.allow
```

Run the following commands to set the owner and permissions on /etc/cron.allow:

```text
# chown root:root /etc/cron.allow
# chmod u-x,og-rwx /etc/cron.allow
```

OR
Run the following command to remove cron

```text
# yum remove cronie
```

## 5.1.9 Ensure at is restricted to authorized users (Automated)

Level: L1

Run the following command to remove /etc/at.deny:

```text
# rm /etc/at.deny
```

Run the following command to create /etc/at.allow

```text
# touch /etc/at.allow
```

Run the following commands to set the owner and permissions on /etc/at.allow:

```text
# chown root:root /etc/at.allow
# chmod u-x,og-rwx /etc/at.allow
```

OR
Run the following command to remove at:

```text
# yum remove at
```

## 5.2.1 Ensure sudo is installed (Automated)

Level: L1

Run the following command to install sudo.

```text
# yum install sudo
```

## 5.2.2 Ensure sudo commands use pty (Automated)

Level: L1

Edit the file /etc/sudoers or a file in /etc/sudoers.d/ with visudo or visudo -f \<PATH
TO FILE\> and add the following line:

```text
Defaults use_pty
```

## 5.2.3 Ensure sudo log file exists (Automated)

Level: L1

edit the file /etc/sudoers or a file in /etc/sudoers.d/ with visudo or visudo -f \<PATH
TO FILE\> and add the following line:

```text
Defaults  logfile="<PATH TO CUSTOM LOG FILE>"
```

Example:

```text
Defaults  logfile="/var/log/sudo.log"
```

## 5.2.4 Ensure users must provide password for escalation (Automated)

Level: STIG

Configure the operating system to require users to supply a password for privilege
escalation.
Check the configuration of the /etc/sudoers file with the following command:

```text
# vim /etc/sudoers
```

Remove any occurrences of NOPASSWD tags in the file.
Check the configuration of the /etc/sudoers.d/* files with the following command to get
the list:

```text
# grep -i nopasswd /etc/sudoers.d/*
```

Edit the list of files using this command:

```text
# vim /etc/sudoers.d/path_of_file
```

Remove any occurrences of NOPASSWD tags in the file.

## 5.2.5 Ensure users must re-authenticate for privilege escalation (Automated)

Level: STIG

Configure the operating system to require users to reauthenticate for privilege escalation.
Check the configuration of the /etc/sudoers file with the following command:

```text
# vim /etc/sudoers
```

Remove any occurrences of !authenticate tags in the file.
Check the configuration of the /etc/sudoers.d/* files with the following command:

```text
# grep -i authenticate /etc/sudoers /etc/sudoers.d/*
```

Edit the list of files using this command:

```text
# vim /etc/sudoers.d/{path_of_file}
```

Remove any occurrences of !authenticate tags in the file(s).

## 5.2.6 Ensure the sudoers file restricts sudo access to authorized personnel (Automated)

Level: STIG

Remove the following entries from the sudoers file:

```text
ALL ALL=(ALL) ALL
ALL ALL=(ALL:ALL) ALL
```

## 5.2.7 Ensure sudo authentication timeout is configured (Automated)

Level: STIG

Configure the "sudo" command to require re-authentication.
Edit the /etc/sudoers file:

```text
# visudo
```

Add or modify the following line:

```text
Defaults timestamp_timeout=[value]
```

Note: The "[value]" must be a number that is greater than or equal to "0".

## 5.2.8 Ensure users password required for privilege escalation when using sudo (Automated)

Level: STIG

Define the following in the Defaults section of the /etc/sudoers file or a configuration file in
the /etc/sudoers.d/ directory:

```text
Defaults !targetpw
Defaults !rootpw
Defaults !runaspw
```

## 5.3.1 Ensure SSH is installed (Automated)

Level: STIG

Install SSH packages onto the host with the following commands:

```text
# yum install openssh-server
```

## 5.3.2 Ensure SSH is running (Automated)

Level: STIG

Configure the SSH service to start and automatically start after reboot with the following
command:

```text
# systemctl --now enable sshd.service
```

## 5.3.3 Ensure permissions on /etc/ssh/sshd_config are configured (Automated)

Level: L1

Run the following commands to set ownership and permissions on /etc/ssh/sshd_config:

```text
# chown root:root /etc/ssh/sshd_config
# chmod og-rwx /etc/ssh/sshd_config
```

## 5.3.4 Ensure permissions on SSH private host key files are configured (Automated)

Level: L1 Server , L1 Workstation , STIG

Run the following commands to set permissions, ownership, and group on the private SSH
host key files:

```text
# find /etc/ssh -xdev -type f -name 'ssh_host_*_key' -exec chmod u-x,g-wx,o-rwx {} \;
# find /etc/ssh -xdev -type f -name 'ssh_host_*_key' -exec chown root:ssh_keys
        OR
# find /etc/ssh -xdev -type f -name 'ssh_host_*_key' -exec chown root:root {} \;
```

## 5.3.5 Ensure permissions on SSH public host key files are configured (Automated)

Level: L1 Server , L1 Workstation , STIG

Run the following commands to set permissions and ownership on the SSH host public key
files

```text
# find /etc/ssh -xdev -type f -name 'ssh_host_*_key.pub' -exec chmod u-x,go-wx {} \;
# find /etc/ssh -xdev -type f -name 'ssh_host_*_key.pub' -exec chown root:root {} \;
```

## 5.3.6 Ensure SSH access is limited (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set one or more of the parameter as follows:

```text
AllowUsers <userlist>
```

OR

```text
AllowGroups <grouplist>
```

OR

```text
DenyUsers <userlist>
```

OR

```text
DenyGroups <grouplist>
```

## 5.3.7 Ensure SSH LogLevel is appropriate (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
LogLevel VERBOSE
```

OR

```text
LogLevel INFO
```

## 5.3.8 Ensure SSH X11 forwarding is disabled (Automated)

Level: L1 Workstation , L2 Server , STIG

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
X11Forwarding no
```

## 5.3.9 Ensure SSH MaxAuthTries is set to 4 or less (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
MaxAuthTries 4
```

## 5.3.10 Ensure SSH IgnoreRhosts is enabled (Automated)

Level: L1 Server , L1 Workstation , STIG

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
IgnoreRhosts yes
```

## 5.3.11 Ensure SSH HostbasedAuthentication is disabled (Automated)

Level: L1 Server , L1 Workstation , STIG

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
HostbasedAuthentication no
```

## 5.3.12 Ensure SSH root login is disabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
PermitRootLogin no
```

## 5.3.13 Ensure SSH PermitEmptyPasswords is disabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
PermitEmptyPasswords no
```

## 5.3.14 Ensure SSH PermitUserEnvironment is disabled (Automated)

Level: L1 Server , L1 Workstation , STIG

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
PermitUserEnvironment no
```

## 5.3.15 Ensure only strong Ciphers are used (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file add/modify the Ciphers line to contain a comma
separated list of the site approved ciphers
Example:

```text
Ciphers chacha20-poly1305@openssh.com,aes256-gcm@openssh.com,aes128-gcm@openssh.com,aes256-ctr,aes192-ctr,aes128-ctr
```

## 5.3.16 Ensure only FIPS 140-2 ciphers are used for SSH (Automated)

Level: STIG

Configure SSH to use FIPS 140-2 approved cryptographic algorithms.
Add the following line (or modify the line to have the required value) to the
/etc/ssh/sshd_config file (this file may be named differently or be in a different location
if using a version of SSH that is provided by a third-party vendor).
Example: vim /etc/ssh/sshd_config
Add, uncomment or update the following line:

```text
Ciphers aes128-ctr,aes192-ctr,aes256-ctr
```

The SSH service must be restarted for changes to take effect.

```text
# systemctl restart sshd.service
```

## 5.3.17 Ensure only strong MAC algorithms are used (Automated)

Level: L1 Server , L1 Workstation , STIG

Edit the /etc/ssh/sshd_config file and add/modify the MACs line to contain a comma
separated list of the site approved MACs
Example:

```text
MACs hmac-sha2-512-etm@openssh.com,hmac-sha2-256-etm@openssh.com,hmac-sha2-512,hmac-sha2-256
```

## 5.3.18 Ensure only strong Key Exchange algorithms are used (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file add/modify the KexAlgorithms line to contain a comma
separated list of the site approved key exchange algorithms
Example:

```text
KexAlgorithms curve25519-sha256,curve25519-sha256@libssh.org,ecdh-sha2-nistp521,ecdh-sha2-nistp384,ecdh-sha2-nistp256,diffie-hellman-group-exchange-sha256
```

## 5.3.19 Ensure SSH Idle Timeout Interval is configured (Automated)

Level: L1 Server , L1 Workstation , STIG

Edit the /etc/ssh/sshd_config file to set the parameters according to site policy. This
should include ClientAliveInterval between 1 and 600 and ClientAliveCountMax of 0:

```text
ClientAliveInterval 600
ClientAliveCountMax 0
```

## 5.3.20 Ensure SSH LoginGraceTime is set to one minute or less (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
LoginGraceTime 60
```

## 5.3.21 Ensure SSH warning banner is configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
Banner /etc/issue.net
```

## 5.3.22 Ensure SSH PAM is enabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
UsePAM yes
```

## 5.3.23 Ensure SSH AllowTcpForwarding is disabled (Automated)

Level: L2

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
AllowTcpForwarding no
```

## 5.3.24 Ensure SSH MaxStartups is configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
maxstartups 10:30:60
```

## 5.3.25 Ensure SSH MaxSessions is limited (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
MaxSessions 10
```

## 5.3.26 Ensure RSA rhosts authentication is not allowed (Automated)

Level: STIG

Configure the SSH daemon to not allow authentication using RSA rhosts authentication.
Add the following line in /etc/ssh/sshd_config, or uncomment the line and set the value
to no:
Example: vim /etc/ssh/sshd_config
Add, uncomment or update the following line:

```text
RhostsRSAAuthentication no
```

The SSH service must be restarted for changes to take effect.

```text
# systemctl restart sshd.service
```

## 5.3.27 Ensure Printlastlog is enabled (Automated)

Level: STIG

Configure SSH to provide users with feedback on when account accesses last occurred by
setting the required configuration options in /etc/pam.d/sshd or in the sshd_config file
used by the system (/etc/ssh/sshd_config will be used in the example) (this file may be
named differently or be in a different location if using a version of SSH that is provided by a
third-party vendor).
Modify the PrintLastLog line in /etc/ssh/sshd_config to match the following:
Example: vim /etc/ssh/sshd_config
Add, uncomment or update the following line:

```text
PrintLastLog yes
```

The SSH service must be restarted for changes to sshd_config to take effect.

```text
# systemctl restart sshd.service
```

## 5.3.28 Ensure SSH IgnoreUserKnownHosts is enabled (Automated)

Level: STIG

Configure the SSH daemon to not allow authentication using known hosts authentication.
Add the following line in /etc/ssh/sshd_config, or uncomment the line and set the value
to yes:
Example: vim /etc/ssh/sshd_config
Add, uncomment, or update the following line.

```text
IgnoreUserKnownHosts yes
```

The SSH service must be restarted for changes to take effect.

```text
# systemctl restart sshd.service
```

## 5.3.29 Ensure SSH Protocol is set to 2 (Automated)

Level: STIG

Remove all Protocol lines that reference version "1" in "/etc/ssh/sshd_config" (this file may
be named differently or be in a different location if using a version of SSH that is provided
by a third-party vendor). The "Protocol" line must be as follows:

```text
Protocol 2
```

The SSH service must be restarted for changes to take effect

## 5.3.30 Ensure SSH does not permit GSSAPI (Automated)

Level: STIG

Uncomment the GSSAPIAuthentication keyword in /etc/ssh/sshd_config (this file may
be named differently or be in a different location if using a version of SSH that is provided
by a third-party vendor) and set the value to no:
Example: vim /etc/ssh/sshd_config
Add, uncomment or update the following line:

```text
GSSAPIAuthentication no
```

The SSH service must be restarted for changes to take effect.

```text
# systemctl restart sshd.service
```

If GSSAPI authentication is required, it must be documented, to include the location of the
configuration file.

## 5.3.31 Ensure SSH does not permit Kerberos authentication (Automated)

Level: STIG

Uncomment the KerberosAuthentication keyword in /etc/ssh/sshd_config (this file
may be named differently or be in a different location if using a version of SSH that is
provided by a third-party vendor) and set the value to no:
Example: vim /etc/ssh/sshd_config
Add, uncomment or update the following line:

```text
KerberosAuthentication no
```

The SSH service must be restarted for changes to take effect.

```text
# systemctl restart sshd.service
```

If Kerberos authentication is required, it must be documented, to include the location of the
configuration file.

## 5.3.32 Ensure SSH performs checks of home directory configuration files (Automated)

Level: STIG

Uncomment the StrictModes keyword in /etc/ssh/sshd_config (this file may be named
differently or be in a different location if using a version of SSH that is provided by a third-
party vendor) and set the value to yes:
Example: vim /etc/ssh/sshd_config
Add, uncomment or update the following line:

```text
StrictModes yes
```

The SSH service must be restarted for changes to take effect.

```text
# systemctl restart sshd.service
```

## 5.3.33 Ensure SSH uses privilege separation (Automated)

Level: STIG

Uncomment the UsePrivilegeSeparation keyword in /etc/ssh/sshd_config (this file
may be named differently or be in a different location if using a version of SSH that is
provided by a third-party vendor) and set the value to sandbox or yes:
Example: vim /etc/ssh/sshd_config
Add, uncomment or update the following line:

```text
UsePrivilegeSeparation sandbox
```

The SSH service must be restarted for changes to take effect.

```text
# systemctl restart sshd.service
```

## 5.3.34 Ensure SSH compressions setting is delayed (Automated)

Level: STIG

Uncomment the Compression keyword in /etc/ssh/sshd_config (this file may be named
differently or be in a different location if using a version of SSH that is provided by a third-
party vendor) on the system and set the value to delayed or no:
Example: vim /etc/ssh/sshd_config
Add, uncomment or update the following line:

```text
Compression no
```

The SSH service must be restarted for changes to take effect.

```text
# systemctl restart sshd.service
```

## 5.3.35 Ensure SSH X11UseLocalhost is enabled (Automated)

Level: STIG

Configure the SSH daemon to prevent remote hosts from connecting to the proxy display.
Edit the "/etc/ssh/sshd_config" file to uncomment or add the line for the
"X11UseLocalhost" keyword and set its value to "yes" (this file may be named differently or
be in a different location if using a version of SSH that is provided by a third-party vendor):

```text
X11UseLocalhost yes
```

## 5.3.36 Ensure no ".shosts" files exist on the system (Manual)

Level: STIG

Remove any found .shosts files from the system.
Refer to the list found in the Audit section and apply the path to the file in the example
below:

```text
# rm /[path]/[to]/[file]/.shosts
```

## 5.3.37 Ensure no "shosts.equiv" files exist on the system (Manual)

Level: STIG

Remove any found shosts.equiv files from the system.
Refer to the list found in the Audit section and apply the path to the file in the example
below:

```text
# rm /[path]/[to]/[file]/shosts.equiv
```

## 5.4.1 Ensure password creation requirements are configured (Automated)

Level: L1 Server , L1 Workstation , STIG

Edit the file /etc/security/pwquality.conf and add or modify the following line for
password length to conform to site policy

```text
minlen = 14
```

Edit the file /etc/security/pwquality.conf and add or modify the following line for
password complexity to conform to site policy

```text
minclass = 4
```

OR

```text
dcredit = -1
ucredit = -1
ocredit = -1
lcredit = -1
```

Edit the /etc/pam.d/password-auth and /etc/pam.d/system-auth files to include the
appropriate options for pam_pwquality.so and to conform to site policy:

```text
password requisite pam_pwquality.so try_first_pass retry=3
```

## 5.4.2 Ensure lockout for failed password attempts is configured (Automated)

Level: L1

Edit the files /etc/pam.d/system-auth and /etc/pam.d/password-auth and add the
following lines:
Modify the deny= and unlock_time= parameters to conform to local site policy, Not to be
greater than deny=5
To use pam_faillock.so module, add the following lines to the auth section:

```text
auth        required      pam_faillock.so preauth silent audit deny=5 unlock_time=900
auth        [default=die] pam_faillock.so authfail audit deny=5 unlock_time=900
```

The auth sections should look similar to the following example:
Note: The ordering on the lines in the auth section is important. The preauth line needs to
below the line auth required pam_env.so and above all password validation lines. The
authfail line needs to be after all password validation lines such as pam_sss.so. Incorrect
order can cause you to be locked out of the system
Example:

```text
auth        required      pam_env.so
auth        required      pam_faillock.so preauth silent audit deny=5 unlock_time=900 # <- Under "auth required pam_env.so"
auth        sufficient    pam_unix.so nullok try_first_pass
auth        [default=die] pam_faillock.so authfail audit deny=5 unlock_time=900 # <- Last auth line before "auth requisite
pam_succeed_if.so"
auth        requisite     pam_succeed_if.so uid >= 1000 quiet_success
auth        required      pam_deny.so
```

Add the following line to the account section:

```text
account     required      pam_faillock.so
```

Example:

```text
account     required     pam_faillock.so
account     required     pam_unix.so
account     sufficient   pam_localuser.so
account     sufficient   pam_pam_succeed_if.so uid < 1000 quiet
account     required     pam_permit.so
```

OR
To use the pam_tally2.so module, add the following line to the auth section:

```text
auth        required      pam_tally2.so deny=5 onerr=fail unlock_time=900
```

The auth sections should look similar to the following example:
Note: The ordering on the lines in the auth section is important. the additional line needs to
below the line auth required pam_env.so and above all password validation lines.
Example:

```text
auth        required      pam_env.so
auth        required      pam_tally2.so deny=5 onerr=fail unlock_time=900 # <- Under "auth required pam_env.so"
auth        sufficient    pam_unix.so nullok try_first_pass
auth        requisite     pam_succeed_if.so uid >= 1000 quiet_success
auth        required      pam_deny.so
```

Add the following line to the account section:

```text
account     required      pam_tally2.so
```

Example:

```text
account     required     pam_tally2.so
account     required     pam_unix.so
account     sufficient   pam_localuser.so
account     sufficient   pam_pam_succeed_if.so uid < 1000 quiet
account     required     pam_permit.so
```

## 5.4.3 Ensure password hashing algorithm is SHA-512 (Automated)

Level: L1 Server , L1 Workstation , STIG

Edit the /etc/pam.d/password-auth and /etc/pam.d/system-auth files to include sha512
option and remove the md5 option for pam_unix.so:

```text
password sufficient pam_unix.so sha512
```

Note:
 Any system accounts that need to be expired should be carefully done separately by the
system administrator to prevent any potential problems.
 If it is determined that the password algorithm being used is not SHA-512, once it is
changed, it is recommended that all user ID's be immediately expired and forced to
change their passwords on next login, In accordance with local site policies.
 To accomplish this, the following command can be used.
o This command intentionally does not effect the root account. The root
account's password will also need to be changed.

```text
# awk -F: '( $3<'"$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)"' && $1 !~ /^(nfs)?nobody$/ && $1 != "root" ) { print $1 }' /etc/passwd | xargs -n 1 chage -d 0
```

## 5.4.4 Ensure password reuse is limited (Automated)

Level: L1

Edit both the /etc/pam.d/password-auth and /etc/pam.d/system-auth files to include the
remember option and conform to site policy as shown:
Note: Add or modify the line containing the pam_pwhistory.so after the first occurrence of
password requisite:

```text
password    required      pam_pwhistory.so remember=5
```

Example: (Second line is modified)

```text
password    requisite     pam_pwquality.so try_first_pass local_users_only authtok_type=
password    required      pam_pwhistory.so use_authtok remember=5 retry=3 password    sufficient    pam_unix.so sha512 shadow nullok try_first_pass use_authtok
password    required      pam_deny.so
```

## 5.4.5 Ensure system-auth is used when changing passwords (Automated)

Level: STIG

Configure PAM to utilize /etc/pam.d/system-auth when changing passwords.
Add the following line to /etc/pam.d/passwd (or modify the line to have the required
value):
Example: vim /etc/pam.d/passwd
Add, uncomment or update the following line:

```text
password substack system-auth
```

## 5.4.6 Ensure no accounts are configured with blank or null passwords (Automated)

Level: STIG

If an account is configured for password authentication but does not have an assigned
password, it may be possible to log on to the account without authenticating.
Remove any instances of the "nullok" option in "/etc/pam.d/system-auth" and
"/etc/pam.d/password-auth" to prevent logons with empty passwords.
Note: Manual changes to the listed files may be overwritten by the "authconfig" program.
The "authconfig" program should not be used to update the configurations listed in this
requirement.

## 5.4.7 Ensure minimum and maximum requirements are set for password changes (Automated)

Level: STIG

Configure the operating system to require the change of at least 8 of the total number of
characters when passwords are changed by setting the difok option and the minclass
option and the maxrepeat option and the maxclassrepeat and the minlen option as defined
below.
Add the following lines to /etc/security/pwquality.conf (or modify the line to have the
required value):
Example: vim /etc/security/pwquality.conf

```text
difok = 8
minclass = 4
maxrepeat = 3
maxclassrepeat = 4
minlen = 15
```

## 5.4.8 Ensure date and time of last successful logon (Automated)

Level: STIG

Configure the operating system to provide users with feedback on when account accesses
last occurred by setting the required configuration options in /etc/pam.d/postlogin.
Example: vim /etc/pam.d/postlogin
Add the following line to the top of the file:

```text
session required pam_lastlog.so showfailed
```

## 5.4.9 Ensure multifactor authentication for access to privileged accounts (Automated)

Level: STIG

Configure the operating system to implement multifactor authentication for remote access
to privileged accounts via PAM.
Modify all of the services lines in /etc/sssd/sssd.conf or in configuration files found
under /etc/sssd/conf.d to include pam.
Example: vim /etc/sssd/sssd.conf
Add pam to the service line as shown here:

```text
services = nss, pam
```

## 5.4.10 Ensure certificate status checking for PKI authentication (Automated)

Level: STIG

Configure the operating system to do certificate status checking for PKI authentication.
Modify all of the cert_policy lines in /etc/pam_pkcs11/pam_pkcs11.conf to include
ocsp_on.
Note: Make sure there is a minimum of 3 cert_policy lines.
Example: vim /etc/pam_pkcs11/pam_pkcs11.conf
Add, uncomment or update the cert_policy lines to inlcude ocsp_on:

```text
cert_policy = ca, ocsp_on, signature;
cert_policy = ca, ocsp_on, signature;
cert_policy = ca, ocsp_on, signature;
```

## 5.4.11 Ensure password prohibited reuse is at a minimum 5 (Automated)

Level: STIG

To configure the operating system to prohibit password reuse for a minimum of 5
generations.
Add the following line in /etc/pam.d/system-auth and /etc/pam.d/password-auth (or
modify the line to have the required value):
Example: vim /etc/pam.d/system-auth
Add, uncomment or update the following line:

```text
password requisite pam_pwhistory.so use_authtok remember=5 retry=3
```

Note: Manual changes to the listed files may be overwritten by the authconfig program.
The authconfig program should not be used to update the configurations listed in this
requirement.

## 5.4.12 Ensure accounts lock for a minimum of 15 minutes after three unsuccessful logon attempts within a 15-minute timeframe (Automated)

Level: STIG

Configure the operating system to lock an account for the maximum period when three
unsuccessful logon attempts in 15 minutes are made.
Add/Modify the appropriate sections of the "/etc/pam.d/system-auth" and
"/etc/pam.d/password-auth" files to match the following lines:

```text
auth required pam_faillock.so preauth silent audit deny=3 even_deny_root fail_interval=900 unlock_time=900
auth sufficient pam_unix.so try_first_pass
auth [default=die] pam_faillock.so authfail audit deny=3 even_deny_root fail_interval=900 unlock_time=900
account required pam_faillock.so
```

Note: Manual changes to the listed files may be overwritten by the "authconfig" program.
The "authconfig" program should not be used to update the configurations listed in this
requirement.

## 5.4.13 Ensure lockout for unsuccessful root logon attempts (Automated)

Level: STIG

To configure the operating system to lock automatically the root account until the locked
account is released by an administrator when 3 unsuccessful logon attempts in 15 minutes
are made.
Modify the first 3 lines of the auth section and the first line of the account section of the
/etc/pam.d/system-auth and /etc/pam.d/password-auth files to match the following
lines:
Example: vim /etc/pam.d/system-auth
Add, uncomment or update the following lines in each file:

```text
auth required pam_faillock.so preauth silent audit deny=3 even_deny_root fail_interval=900 unlock_time=900
auth sufficient pam_unix.so try_first_pass
auth [default=die] pam_faillock.so authfail audit deny=3 even_deny_root fail_interval=900 unlock_time=900
account required pam_faillock.so
```

## 5.5.1.1 Ensure password expiration is 365 days or less (Automated)

Level: L1

Set the PASS_MAX_DAYS parameter to conform to site policy in /etc/login.defs :

```text
PASS_MAX_DAYS 365
```

Modify user parameters for all users with a password set to match:

```text
# chage --maxdays 365 <user>
```

## 5.5.1.2 Ensure minimum days between password changes is configured (Automated)

Level: L1 Server , L1 Workstation , STIG

Set the PASS_MIN_DAYS parameter to 1 in /etc/login.defs :

```text
PASS_MIN_DAYS 1
```

Modify user parameters for all users with a password set to match:

```text
# chage --mindays 1 <user>
```

## 5.5.1.3 Ensure password expiration warning days is 7 or more (Automated)

Level: L1

Set the PASS_WARN_AGE parameter to 7 in /etc/login.defs :

```text
PASS_WARN_AGE 7
```

Modify user parameters for all users with a password set to match:

```text
# chage --warndays 7 <user>
```

## 5.5.1.4 Ensure inactive password lock is 30 days or less (Automated)

Level: L1

Run the following command to set the default password inactivity period to 30 days:

```text
# useradd -D -f 30
```

Modify user parameters for all users with a password set to match:

```text
# chage --inactive 30 <user>
```

## 5.5.1.5 Ensure all users last password change date is in the past (Automated)

Level: L1

Investigate any users with a password change date in the future and correct them. Locking
the account, expiring the password, or resetting the password manually may be
appropriate.

## 5.5.1.6 Ensure shadow file is configured to use only encrypted representations of passwords (Automated)

Level: STIG

Configure the operating system to store only SHA512 encrypted representations of
passwords.
Add or update the following line in /etc/login.defs:

```text
ENCRYPT_METHOD SHA512
```

## 5.5.1.7 Ensure password expiration is 60 Day maximum for new users (Automated)

Level: STIG

Configure the operating system to enforce a 60-day maximum password lifetime
restriction.
Add the following line in /etc/login.defs (or modify the line to have the required value):

```text
PASS_MAX_DAYS 60
```

## 5.5.1.8 Ensure password expiration is 60 Day maximum for existing passwords (Automated)

Level: STIG

Configure non-compliant accounts to enforce a 60-day maximum password lifetime
restriction.
Using the list or accounts collected in the Audit and run this command on the Users:

```text
# chage -M 60 [user]
```

## 5.5.1.9 Ensure inactive password lock is 0 days (Automated)

Level: STIG

Configure the operating system to disable account identifiers (individuals, groups, roles,
and devices) after the password expires.
Add the following line to /etc/default/useradd (or modify the line to have the required
value):
Example: vim /etc/default/useradd
Add, uncomment or update the following line:

```text
INACTIVE=0
```

## 5.5.1.10 Ensure delay between logon prompts on failure (Automated)

Level: STIG

Configure the operating system to enforce a delay of at least four seconds between logon
prompts following a failed console logon attempt.
Modify the /etc/login.defs file to set the FAIL_DELAY parameter to 4 or greater:
Example: vim /etc/login.defs
Add, uncomment or update the following line:

```text
FAIL_DELAY 4
```

## 5.5.2 Ensure system accounts are secured (Automated)

Level: L1

Run the commands appropriate for your distribution:
Set the shell for any accounts returned by the audit to nologin:

```text
# usermod -s $(which nologin) <user>
```

Lock any non root accounts returned by the audit:

```text
# usermod -L <user>
```

The following command will set all system accounts to a non login shell:

```text
awk -F: '($1!="root" && $1!="sync" && $1!="shutdown" && $1!="halt" && $1!~/^\+/ && $3<'"$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)"' && $7!="'"$(which nologin)"'" && $7!="/bin/false" && $7!="/usr/bin/false") {print $1}' /etc/passwd | while read -r user; do usermod -s "$(which nologin)" "$user"; done
```

The following command will automatically lock not root system accounts:

```text
awk -F: '($1!="root" && $1!~/^\+/ && $3<'"$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)"') {print $1}' /etc/passwd | xargs -I '{}' passwd -S '{}' | awk '($2!="L" && $2!="LK") {print $1}' | while read -r user; do usermod -L "$user"; done
```

## 5.5.3 Ensure default group for the root account is GID 0 (Automated)

Level: L1

Run the following command to set the root user default group to GID 0 :

```text
# usermod -g 0 root
```

## 5.5.4 Ensure default user shell timeout is configured (Automated)

Level: L1 Server , L1 Workstation , STIG

Review /etc/bashrc, /etc/profile, and all files ending in *.sh in the /etc/profile.d/
directory and remove or edit all TMOUT=_n_ entries to follow local site policy. TMOUT should
not exceed 900 or be equal to 0.
Configure TMOUT in one of the following files:
 A file in the /etc/profile.d/ directory ending in .sh
 /etc/profile
 /etc/bashrc
TMOUT configuration examples:
 As multiple lines:

```text
TMOUT=900
readonly TMOUT
export TMOUT
```

 As a single line:

```text
readonly TMOUT=900 ; export TMOUT
```

## 5.5.5 Ensure default user umask is configured (Automated)

Level: L1

Review /etc/bashrc, /etc/profile, and all files ending in *.sh in the /etc/profile.d/ directory
and remove or edit all umask entries to follow local site policy. Any remaining entries
should be: umask 027, umask u=rwx,g=rx,o= or more restrictive.
Configure umask in one of the following files:
 A file in the /etc/profile.d/ directory ending in .sh
 /etc/profile
 /etc/bashrc
Example:

```text
# vi /etc/profile.d/set_umask.sh
umask 027
```

Run the following command and remove or modify the umask of any returned files:

```text
# grep -RPi '(^|^[^#]*)\s*umask\s+([0-7][0-7][01][0-7]\b|[0-7][0-7][0-7][0-6]\b|[0-7][01][0-7]\b|[0-7][0-7][0-6]\b|(u=[rwx]{0,3},)?(g=[rwx]{0,3},)?o=[rwx]+\b|(u=[rwx]{1,3},)?g=[^rx]{1,3}(,o=[rwx]{0,3})?\b)' /etc/login.defs /etc/profile* /etc/bashrc*
```

Follow one of the following methods to set the default user umask:
Edit /etc/login.defs and edit the UMASK and USERGROUPS_ENAB lines as follows:

```text
UMASK 027
USERGROUPS_ENAB no
```

Edit the files /etc/pam.d/password-auth and /etc/pam.d/system-auth and add or edit the
following:

```text
session     optional      pam_umask.so
```

OR Configure umask in one of the following files:
 A file in the /etc/profile.d/ directory ending in .sh
 /etc/profile
 /etc/bashrc
Example: /etc/profile.d/set_umask.sh

```text
umask 027
```

Note: this method only applies to bash and shell. If other shells are supported on the
system, it is recommended that their configuration files also are checked.

## 5.5.6 Ensure user and group account administration utilities are configured to store only encrypted representations of passwords (Automated)

Level: STIG

Configure the operating system to store only SHA512 encrypted representations of
passwords.
Add or update the following line in "/etc/libuser.conf" in the [defaults] section:

```text
crypt_style = sha512
```

## 5.5.7 Ensure multi-factor authentication is enable for users (Automated)

Level: STIG

Configure the operating system to require individuals to be authenticated with a
multifactor authenticator.
Enable smartcard logons with the following commands:

```text
# authconfig --enablesmartcard --smartcardaction=0 --update
# authconfig --enablerequiresmartcard -update
```

Modify the /etc/pam_pkcs11/pkcs11_eventmgr.conf file to uncomment the following line:
Example: vim /etc/pam_pkcs11/pkcs11_eventmgr.conf
Uncomment the following line:

```text
/usr/X11R6/bin/xscreensaver-command -lock
```

Note: Modify the /etc/pam_pkcs11/pam_pkcs11.conf file to use the cackey module if
required.

## 5.5.8 Ensure Default user umask is 077 (Automated)

Level: STIG

Configure the operating system to define default permissions for all authenticated users in
such a way that the user can only read and modify their own files.
Add or edit the line for the UMASK parameter in /etc/login.defs file to 077:
Example: vim /etc/login.defs
Add, uncomment or update the following line:

```text
UMASK 077
```

## 5.5.9 Ensure local interactive user accounts umask is 077 (Automated)

Level: STIG

Remove the umask statement from all local interactive user's initialization files.
Using the list collected in the audit run the following command on all the files located with
a less restrictive umask:

```text
user@server# ~]$ echo 'umask 077' [] /home/user/path_to_file
```

If the account is for an application, the requirement for a umask less restrictive than 077
can be documented, but the user agreement for access to the account must specify that the
local interactive user must log on to their account first and then switch the user to the
application account with the correct option to gain the account's environment variables.

## 5.5.10 Ensure upon user creation a home directory is assigned. (Automated)

Level: STIG

Configure the operating system to assign home directories to all new local interactive users
by setting the CREATE_HOME parameter in /etc/login.defs to yes as follows.
Example: vim /etc/login.defs
Add, uncomment or update the following line:

```text
CREATE_HOME yes
```

## 5.6 Ensure root login is restricted to system console (Manual)

Level: L1

Remove entries for any consoles that are not in a physically secure location.

## 5.7 Ensure access to the su command is restricted (Automated)

Level: L1

Create an empty group that will be specified for use of the su command. The group should
be named according to site policy.
Example:

```text
# groupadd sugroup
```

Add the following line to the /etc/pam.d/su file, specifying the empty group:

```text
auth required pam_wheel.so use_uid group=sugroup
```

## 6.1.1 Audit system file permissions (Manual)

Level: L2 Server , L2 Workstation , STIG

Investigate the results to ensure any discrepancies found are understood and support
proper secure operation of the system.

## 6.1.2 Ensure permissions on /etc/passwd are configured (Automated)

Level: L1

Run the following commands to set owner, group, and permissions on /etc/passwd :

```text
# chown root:root /etc/passwd
# chmod u-x,g-wx,o-wx /etc/passwd
```

## 6.1.3 Ensure permissions on /etc/passwd- are configured (Automated)

Level: L1

Run the following commands to set owner, group, and permissions on /etc/passwd- :

```text
# chown root:root /etc/passwd-
# chmod u-x,go-wx /etc/passwd-
```

## 6.1.4 Ensure permissions on /etc/shadow are configured (Automated)

Level: L1

Run the following commands to set owner, group, and permissions on /etc/shadow :

```text
# chown root:root /etc/shadow
# chmod 0000 /etc/shadow
```

## 6.1.5 Ensure permissions on /etc/shadow- are configured (Automated)

Level: L1

Run the following commands to set owner, group, and permissions on /etc/shadow- :

```text
# chown root:root /etc/shadow-
# chmod 0000 /etc/shadow-
```

## 6.1.6 Ensure permissions on /etc/gshadow- are configured (Automated)

Level: L1

Run the following commands to set owner, group, and permissions on /etc/gshadow- :

```text
# chown root:root /etc/gshadow-
# chmod 0000 /etc/gshadow-
```

## 6.1.7 Ensure permissions on /etc/gshadow are configured (Automated)

Level: L1

Run the following commands to set owner, group, and permissions on /etc/gshadow :

```text
# chown root:root /etc/gshadow
# chmod 0000 /etc/gshadow
```

## 6.1.8 Ensure permissions on /etc/group are configured (Automated)

Level: L1

Run the following commands to set owner, group, and permissions on /etc/group :

```text
# chown root:root /etc/group
# chmod u-x,g-wx,o-wx /etc/group
```

## 6.1.9 Ensure permissions on /etc/group- are configured (Automated)

Level: L1

Run the following commands to set owner, group, and permissions on /etc/group-:

```text
# chown root:root /etc/group-
# chmod u-x,go-wx /etc/group-
```

## 6.1.10 Ensure no world writable files exist (Automated)

Level: L1 Server , L1 Workstation , STIG

Removing write access for the "other" category ( chmod o-w \<filename\> ) is advisable, but
always consult relevant vendor documentation to avoid breaking any application
dependencies on a given file.

## 6.1.11 Ensure no unowned files or directories exist (Automated)

Level: L1 Server , L1 Workstation , STIG

Locate files that are owned by users or groups not listed in the system configuration files,
and reset the ownership of these files to some active user on the system as appropriate.

## 6.1.12 Ensure no ungrouped files or directories exist (Automated)

Level: L1 Server , L1 Workstation , STIG

Locate files that are owned by users or groups not listed in the system configuration files,
and reset the ownership of these files to some active user on the system as appropriate.

## 6.1.13 Audit SUID executables (Manual)

Level: L1

Ensure that no rogue SUID programs have been introduced into the system. Review the
files returned by the action in the Audit section and confirm the integrity of these binaries.

## 6.1.14 Audit SGID executables (Manual)

Level: L1

Ensure that no rogue SGID programs have been introduced into the system. Review the
files returned by the action in the Audit section and confirm the integrity of these binaries.

## 6.1.15 Ensure the file permissions ownership and group membership of system files and commands match the vendor values (Manual)

Level: STIG

Run the following command to determine which package owns the file:

```text
# rpm -qf <filename>
```

Reset the user and group ownership of files within a package with the following command:

```text
# rpm --setugids <packagename>
```

Reset the permissions of files within a package with the following command:

```text
# rpm --setperms <packagename>
```

## 6.1.16 Ensure all world-writable directorys are owned by root, sys, bin, or an application User Identifier (Manual)

Level: STIG

All directories in local partitions which are world-writable should be owned by root or
another system account. If any world-writable directories are not owned by a system
account, this should be investigated. Following this, the files should be deleted or assigned
to an appropriate group.

## 6.2.1 Ensure accounts in /etc/passwd use shadowed passwords (Automated)

Level: L1

If any accounts in the /etc/passwd file do not have a single x in the password field, run the
following command to set these accounts to use shadowed passwords:

```text
# sed -e 's/^\([a-zA-Z0-9_]*\):[^:]*:/\1:x:/' -i /etc/passwd
```

Investigate to determine if the account is logged in and what it is being used for, to
determine if it needs to be forced off.

## 6.2.2 Ensure /etc/shadow password fields are not empty (Automated)

Level: L1

If any accounts in the /etc/shadow file do not have a password, run the following command
to lock the account until it can be determined why it does not have a password:

```text
# passwd -l <username>
```

Also, check to see if the account is logged in and investigate what it is being used for to
determine if it needs to be forced off.

## 6.2.3 Ensure all groups in /etc/passwd exist in /etc/group (Automated)

Level: L1 Server , L1 Workstation , STIG

Analyze the output of the Audit step above and perform the appropriate action to correct
any discrepancies found.

## 6.2.4 Ensure shadow group is empty (Automated)

Level: L1

Run the following command to remove all users from the shadow group

```text
# sed -ri 's/(^shadow:[^:]*:[^:]*:)([^:]+$)/\1/' /etc/group
```

Change the primary group of any users with shadow as their primary group.

```text
# usermod -g <primary group> <user>
```

## 6.2.5 Ensure no duplicate user names exist (Automated)

Level: L1

Based on the results of the audit script, establish unique user names for the users. File
ownerships will automatically reflect the change as long as the users have unique UIDs.

## 6.2.6 Ensure no duplicate group names exist (Automated)

Level: L1

Based on the results of the audit script, establish unique names for the user groups. File
group ownerships will automatically reflect the change as long as the groups have unique
GIDs.

## 6.2.7 Ensure no duplicate UIDs exist (Automated)

Level: L1

Based on the results of the audit script, establish unique UIDs and review all files owned by
the shared UIDs to determine which UID they are supposed to belong to.

## 6.2.8 Ensure no duplicate GIDs exist (Automated)

Level: L1

Based on the results of the audit script, establish unique GIDs and review all files owned by
the shared GID to determine which group they are supposed to belong to.

## 6.2.9 Ensure root is the only UID 0 account (Automated)

Level: L1 Server , L1 Workstation , STIG

Remove any users other than root with UID 0 or assign them a new UID if appropriate.

## 6.2.10 Ensure root PATH Integrity (Automated)

Level: L1

Correct or justify any items discovered in the Audit step.

## 6.2.11 Ensure all users' home directories exist (Automated)

Level: L1 Server , L1 Workstation , STIG

If any users' home directories do not exist, create them and make sure the respective user
owns the directory. Users without an assigned home directory should be removed or
assigned a home directory as appropriate.
The following script will create a home directory for users with an interactive shell whose
home directory doesn't exist:

```text
#!/bin/bash
awk -F: '($1!~/(halt|sync|shutdown|nfsnobody)/ && $7!~/^(\/usr)?\/sbin\/nologin(\/)?$/ && $7!~/(\/usr)?\/bin\/false(\/)?$/) { print $1 " " $6 }' /etc/passwd | while read -r user dir; do
   if [ ! -d "$dir" ]; then
      mkdir "$dir"
      chmod g-w,o-wrx "$dir"
      chown "$user" "$dir"
   fi
done
```

## 6.2.12 Ensure users own their home directories (Automated)

Level: L1 Server , L1 Workstation , STIG

Change the ownership of any home directories that are not owned by the defined user to
the correct user.
The following script will create missing home directories, set the owner, and set the
permissions for interactive users' home directories:

```text
#!/bin/bash
awk -F: '($1!~/(halt|sync|shutdown|nfsnobody)/ && $7!~/^(\/usr)?\/sbin\/nologin(\/)?$/ && $7!~/(\/usr)?\/bin\/false(\/)?$/) { print $1 " " $6 }' /etc/passwd | while read -r user dir; do
   if [ ! -d "$dir" ]; then
      echo "User: \"$user\" home directory: \"$dir\" does not exist, creating home directory"
      mkdir "$dir"
      chmod g-w,o-rwx "$dir"
      chown "$user" "$dir"
   else
      owner=$(stat -L -c "%U" "$dir")
      if [ "$owner" != "$user" ]; then
         chmod g-w,o-rwx "$dir"
         chown "$user" "$dir"
      fi
   fi
done
```

## 6.2.13 Ensure users' home directories permissions are 750 or more restrictive (Automated)

Level: L1 Server , L1 Workstation , STIG

Making global modifications to user home directories without alerting the user community
can result in unexpected outages and unhappy users. Therefore, it is recommended that a
monitoring policy be established to report user file permissions and determine the action
to be taken in accordance with site policy.
The following script can be used to remove permissions is excess of 750 from users' home
directories:

```text
#!/bin/bash
awk -F: '($1!~/(halt|sync|shutdown|nfsnobody)/ && $7!~/^(\/usr)?\/sbin\/nologin(\/)?$/ && $7!~/(\/usr)?\/bin\/false(\/)?$/) {print $6}' /etc/passwd | while read -r dir; do
   if [ -d "$dir" ]; then
      dirperm=$(stat -L -c "%A" "$dir")
      if [ "$(echo "$dirperm" | cut -c6)" != "-" ] || [ "$(echo "$dirperm" | cut -c8)" != "-" ] || [ "$(echo "$dirperm" | cut -c9)" != "-" ] || [ "$(echo "$dirperm" | cut -c10)" != "-" ]; then
         chmod g-w,o-rwx "$dir"
      fi
   fi
done
```

## 6.2.14 Ensure users' dot files are not group or world writable (Automated)

Level: L1

Making global modifications to users' files without alerting the user community can result
in unexpected outages and unhappy users. Therefore, it is recommended that a monitoring
policy be established to report user dot file permissions and determine the action to be
taken in accordance with site policy.
The following script will remove excessive permissions on dot files within interactive
users' home directories.

```text
#!/bin/bash
awk -F: '($1!~/(halt|sync|shutdown|nfsnobody)/ && $7!~/^(\/usr)?\/sbin\/nologin(\/)?$/ && $7!~/(\/usr)?\/bin\/false(\/)?$/) { print $6 }' /etc/passwd | while read -r dir; do
   if [ -d "$dir" ]; then
      for file in "$dir"/.*; do
         if [ ! -h "$file" ] && [ -f "$file" ]; then
            fileperm=$(stat -L -c "%A" "$file")
            if [ "$(echo "$fileperm" | cut -c6)" != "-" ] || [ "$(echo "$fileperm" | cut -c9)" != "-" ]; then
               chmod go-w "$file"
            fi
         fi
      done
   fi
done
```

## 6.2.15 Ensure no users have .forward files (Automated)

Level: L1

Making global modifications to users' files without alerting the user community can result
in unexpected outages and unhappy users. Therefore, it is recommended that a monitoring
policy be established to report user .forward files and determine the action to be taken in
accordance with site policy.
The following script will remove .forward files from interactive users' home directories

```text
#!/bin/bash
awk -F: '($1!~/(root|halt|sync|shutdown|nfsnobody)/ && $7!~/^(\/usr)?\/sbin\/nologin(\/)?$/ && $7!~/(\/usr)?\/bin\/false(\/)?$/) { print $6 }' /etc/passwd | while read -r dir; do
   if [ -d "$dir" ]; then
      file="$dir/.forward"
      [ ! -h "$file" ] && [ -f "$file" ] && rm -f "$file"
   fi
done
```

## 6.2.16 Ensure no users have .netrc files (Automated)

Level: L1

Making global modifications to users' files without alerting the user community can result
in unexpected outages and unhappy users. Therefore, it is recommended that a monitoring
policy be established to report user .netrc files and determine the action to be taken in
accordance with site policy.
The following script will remove .netrc files from interactive users' home directories

```text
#!/bin/bash
awk -F: '($1!~/(halt|sync|shutdown|nfsnobody)/ && $7!~/^(\/usr)?\/sbin\/nologin(\/)?$/ && $7!~/(\/usr)?\/bin\/false(\/)?$/) { print $6 }'  /etc/passwd | while read -r dir; do
   if [ -d "$dir" ]; then
      file="$dir/.netrc"
      [ ! -h "$file" ] && [ -f "$file" ] && rm -f "$file"
   fi
done
```

## 6.2.17 Ensure no users have .rhosts files (Automated)

Level: L1

Making global modifications to users' files without alerting the user community can result
in unexpected outages and unhappy users. Therefore, it is recommended that a monitoring
policy be established to report user .rhosts files and determine the action to be taken in
accordance with site policy.
The following script will remove .rhosts files from interactive users' home directories

```text
#!/bin/bash
awk -F: '($1!~/(root|halt|sync|shutdown|nfsnobody)/ && $7!~/^(\/usr)?\/sbin\/nologin(\/)?$/ && $7!~/(\/usr)?\/bin\/false(\/)?$/) { print $6 }' /etc/passwd | while read -r dir; do
   if [ -d "$dir" ]; then
      file="$dir/.rhosts"
      [ ! -h "$file" ] && [ -f "$file" ] && rm -f "$file"
   fi
done
```

## 6.2.18 Ensure there are no unnecessary accounts (Manual)

Level: STIG

Configure the system so all accounts on the system are assigned to an active system,
application, or user account.
Remove accounts that do not support approved system activities or that allow for a normal
user to perform administrative-level actions.
To remove the user, the user's home directory and the users mail spool

```text
# userdel -r user's username
```

Document all authorized accounts on the system.

## 6.2.19 Ensure all local interactive user home directories are group- owned (Automated)

Level: STIG

Change the group owner of a local interactive user's home directory to the group found in
/etc/passwd. To change the group owner of a local interactive user's home directory, use
the following command:
Note: The example will be for the user smithj, who has a home directory of /home/smithj,
and has a primary group of users.

```text
# chgrp users /home/smithj
```

## 6.2.20 Ensure that all files and directories contained in local interactive user home directories are owned by the user (Automated)

Level: STIG

Change the owner of a local interactive user's files and directories to that owner. To change
the owner of a local interactive user's files and directories, use the following command:
Note: The example will be for the user smithj, who has a home directory of /home/smithj.

```text
# chown smithj /home/smithj/<file or directory>
```

## 6.2.21 Ensure local interactive user is a member of the group owner. (Automated)

Level: STIG

Change the group of a local interactive user's files and directories to a group that the
interactive user is a member of. To change the group owner of a local interactive user's files
and directories, use the following command:
Note: The example will be for the user smithj, who has a home directory of /home/smithj
and is a member of the users group.

```text
# chgrp users /home/smithj/<file>
```

## 6.2.22 Ensure users' files and directories within the home directory permissions are 750 or more restrictive (Automated)

Level: STIG

Set the mode on files and directories in the local interactive user home directory with the
following command:
Note: The example will be for the user smithj, who has a home directory of /home/smithj
and is a member of the users group.

```text
# chmod 0750 /home/smithj/<file>
```

## 6.2.23 Ensure local interactive users' dot files for are owned by the user or root. (Automated)

Level: STIG

Set the owner of the local initialization files for interactive users to either the home
directory owner or root with the following command:
Note: The example will be for the smithj user, who has a home directory of /home/smithj.

```text
# chown smithj /home/smithj/.*
```

## 6.2.24 Ensure local interactive users' dot files are group-owned by the users group or root. (Automated)

Level: STIG

Change the group owner of a local interactive user's files to the group found in
/etc/passwd for the user. To change the group owner of a local interactive user's home
directory, use the following command:
Note: The example will be for the user smithj, who has a home directory of /home/smithj,
and has a primary group of users.

```text
# chgrp users /home/smithj/<file>
```

## 6.2.25 Ensure users' dot files have 0740 or less set. (Automated)

Level: STIG

Set the mode of the local initialization files to 0740 with the following command:
Note: The example will be for the smithj user, who has a home directory of /home/smithj.

```text
# chmod 0740 /home/smithj/.<INIT_FILE>
```

## 6.2.26 Ensure local interactive users' dot files executable paths resolve to the users home directory. (Manual)

Level: STIG

Edit the local interactive user initialization files to change any PATH variable statements
that reference directories other than their home directory.
Note: The example will be for the smithj user, which has a home directory of
/home/smithj.
Utilizing the files listed in the Audit run this command to edit them and change the PATH
variable statement.
Example: vim /home/smithj/.bash_profile
Update the PATH accordingly:

```text
:PATH=$PATH:$HOME/.local/bin:$HOME/bin
```

If a local interactive user requires path variables to reference a directory owned by the
application, it must be documented with the ISSO.
