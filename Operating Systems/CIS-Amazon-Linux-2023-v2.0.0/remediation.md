# Remediation steps - CIS Amazon Linux 2023 Benchmark v2.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1.1.1 Ensure overlay kernel module is not available (Automated)

Level: L2

Unload and disable the overlay kernel module.
1. Run the following commands to unload the overlay kernel module:

```text
# modprobe -r overlay 2>/dev/null
# rmmod overlay 2>/dev/null
```

2. Perform the following to disable the overlay kernel module:
Create a file ending in .conf with install overlay /bin/false in the
/etc/modprobe.d/ directory.
Example:

```text
# printf '%s\n' "" "install overlay /bin/false" >> /etc/modprobe.d/60-overlay.conf
```

Create a file ending in .conf with blacklist overlay in the /etc/modprobe.d/
directory.
Example:

```text
# printf '%s\n' "" "blacklist overlay" >> /etc/modprobe.d/60-overlay.conf
```

## 1.1.1.2 Ensure squashfs kernel module is not available (Automated)

Level: L2

Unload and disable the squashfs kernel module.
1. Run the following commands to unload the squashfs kernel module:

```text
# modprobe -r squashfs 2>/dev/null
# rmmod squashfs 2>/dev/null
```

2. Perform the following to disable the squashfs kernel module:
Create a file ending in .conf with install squashfs /bin/false in the
/etc/modprobe.d/ directory.
Example:

```text
# printf '%s\n' "" "install squashfs /bin/false" >> /etc/modprobe.d/60-squashfs.conf
```

Create a file ending in .conf with blacklist squashfs in the /etc/modprobe.d/
directory.
Example:

```text
# printf '%s\n' "" "blacklist squashfs" >> /etc/modprobe.d/60-squashfs.conf
```

## 1.1.1.3 Ensure udf kernel module is not available (Automated)

Level: L2

Unload and disable the udf kernel module.
1. Run the following commands to unload the udf kernel module:

```text
# modprobe -r udf 2>/dev/null
# rmmod udf 2>/dev/null
```

2. Perform the following to disable the udf kernel module:
Create a file ending in .conf with install udf /bin/false in the
/etc/modprobe.d/ directory.
Example:

```text
# printf '%s\n' "" "install udf /bin/false" >> /etc/modprobe.d/60-udf.conf
```

Create a file ending in .conf with blacklist udf in the /etc/modprobe.d/
directory.
Example:

```text
# printf '%s\n' "" "blacklist udf" >> /etc/modprobe.d/60-udf.conf
```

## 1.1.1.4 Ensure usb-storage kernel module is not available (Automated)

Level: L1

Unload and disable the usb-storage kernel module.
1. Run the following commands to unload the usb-storage kernel module:

```text
# modprobe -r usb-storage 2>/dev/null
# rmmod usb-storage 2>/dev/null
```

2. Perform the following to disable the usb-storage kernel module:
Create a file ending in .conf with install usb_storage /bin/false in the
/etc/modprobe.d/ directory.
Example:

```text
# printf '%s\n' "" "install usb_storage /bin/false" >> /etc/modprobe.d/60-usb-storage.conf
```

Create a file ending in .conf with blacklist usb_storage in the
/etc/modprobe.d/ directory.
Example:

```text
# printf '%s\n' "" "blacklist usb_storage" >> /etc/modprobe.d/60-usb-storage.conf
```

## 1.1.1.5 Ensure unused filesystems kernel modules are not available (Manual)

Level: L1

- IF - the module is available in the running kernel:
• Unload the filesystem kernel module from the kernel
• Create a file ending in .conf with install filesystem kernel modules /bin/false
in the /etc/modprobe.d/ directory
• Create a file ending in .conf with deny list filesystem kernel modules in the
/etc/modprobe.d/ directory
WARNING: Unloading, disabling or denylisting filesystem modules that are in
use on the system may be FATAL. It is extremely important to thoroughly
review the filesystems returned by the audit before following the remediation
procedure.
Example of unloading the exfat kernel module:

```text
# modprobe -r exfat 2>/dev/null
# rmmod exfat 2>/dev/null
```

Example of fully disabling the exfat kernel module:

```text
# printf '%s\n' "" "blacklist exfat" "install exfat /bin/false" >> /etc/modprobe.d/exfat.conf
```

Note:
• Disable a kernel module by modifying the command above
for each unused filesystem kernel module.
• The example exfat must be updated with the appropriate
module name for the command or example script below to
run correctly.
Below is an example script that can be modified to use on
various filesystem kernel modules manual remediation
process:
Example Script

```text
#!/usr/bin/env bash
{
   a_output2=(); a_output3=(); l_dl="" # Initialize arrays and clear variables
   l_mod_name="exfat" # set module name
   l_mod_type="fs" # set module type
   l_mod_path="$(readlink -f /usr/lib/modules/**/kernel/$l_mod_type || readlink -f /lib/modules/**/kernel/$l_mod_type)"
   f_module_fix()
   {
      l_dl="y" # Set to ignore duplicate checks
      a_showconfig=() # Create array with modprobe output
      while IFS= read -r l_showconfig; do
         a_showconfig+=("$l_showconfig")
      done < <(modprobe --showconfig | grep -P --'\b(install|blacklist)\h+'"${l_mod_name//-/_}"'\b')
      if  lsmod | grep "$l_mod_name" &> /dev/null; then # Check if the module is currently loaded
         a_output2+=(" - unloading kernel module: \"$l_mod_name\"")
         modprobe -r "$l_mod_name" 2>/dev/null; rmmod "$l_mod_name" 2>/dev/null
      fi
      if ! grep -Pq -- '\binstall\h+'"${l_mod_name//-/_}"'\h+(\/usr)?\/bin\/(true|false)\b' <<< "${a_showconfig[*]}"; then
         a_output2+=(" - setting kernel module: \"$l_mod_name\" to \"$(readlink -f /bin/false)\"")
         printf '%s\n' "install $l_mod_name $(readlink -f /bin/false)" >> /etc/modprobe.d/"$l_mod_name".conf
      fi
      if ! grep -Pq -- '\bblacklist\h+'"${l_mod_name//-/_}"'\b' <<< "${a_showconfig[*]}"; then
         a_output2+=(" - denylisting kernel module: \"$l_mod_name\"")
         printf '%s\n' "blacklist $l_mod_name" >> /etc/modprobe.d/"$l_mod_name".conf
      fi
   }
   for l_mod_base_directory in $l_mod_path; do # Check if the module exists on the system
      if [ -d "$l_mod_base_directory/${l_mod_name//-/\/}" ] && [ -n "$(ls -A "$l_mod_base_directory/${l_mod_name//-/\/}")" ]; then
         a_output3+=("  - \"$l_mod_base_directory\"")
         [ "$l_mod_name" = "overlayfs" ] && l_mod_name="overlay"
         [ "$l_dl" != "y" ] && f_module_fix
      else
         printf '%s\n' " - kernel module: \"$l_mod_name\" doesn't exist in \"$l_mod_base_directory\""
      fi
   done
   [ "${#a_output3[@]}" -gt 0 ] && printf '%s\n' "" " -- INFO --" " - module: \"$l_mod_name\" exists in:" "${a_output3[@]}"
   [ "${#a_output2[@]}" -gt 0 ] && printf '%s\n' "" "${a_output2[@]}" || printf '%s\n' "" " - No changes needed"
   printf '%s\n' "" " - remediation of kernel module: \"$l_mod_name\" complete" ""
}
```

## 1.1.2.1.1 Ensure /tmp is tmpfs or a separate partition (Automated)

Level: L1

First ensure that systemd is correctly configured to ensure that /tmp will be mounted at
boot time.

```text
# systemctl unmask tmp.mount
```

For specific configuration requirements of the /tmp mount for your environment, modify
/etc/fstab.
Example of using tmpfs with specific mount options:

```text
tmpfs /tmp tmpfs defaults,rw,nosuid,nodev,noexec,relatime,size=2G 0 0
```

Note: The size=2G option is an example of setting a specific size for
tmpfs.
Example of using a volume or disk with specific mount options. The source location of
the volume or disk will vary depending on your environment:

```text
<device> /tmp    <fstype>    defaults,nodev,nosuid,noexec   0 0
```

## 1.1.2.1.2 Ensure nodev option set on /tmp partition (Automated)

Level: L1

- IF - /tmp is a separate partition or a tmpfs mount:
Edit the /etc/fstab file and add nodev to the fourth field (mounting options) of the
/tmp entry. If /tmp has no entry in /etc/fstab, add one as described in the section
overview.
Example:

```text
<device> /tmp    <fstype>     defaults,rw,nosuid,nodev,noexec,relatime  0 0
```

Run the following command to remount /tmp with the configured options:

```text
# mount -o remount /tmp
```

## 1.1.2.1.3 Ensure nosuid option set on /tmp partition (Automated)

Level: L1

- IF - /tmp is a separate partition or a tmpfs mount:
Edit the /etc/fstab file and add nosuid to the fourth field (mounting options) of the
/tmp entry. If /tmp has no entry in /etc/fstab, add one as described in the section
overview.
Example:

```text
<device> /tmp    <fstype>     defaults,rw,nosuid,nodev,noexec,relatime  0 0
```

Run the following command to remount /tmp with the configured options:

```text
# mount -o remount /tmp
```

## 1.1.2.1.4 Ensure noexec option set on /tmp partition (Automated)

Level: L1

- IF - /tmp is a separate partition or a tmpfs mount:
Edit the /etc/fstab file and add noexec to the fourth field (mounting options) of the
/tmp entry. If /tmp has no entry in /etc/fstab, add one as described in the section
overview.
Example:

```text
<device> /tmp    <fstype>     defaults,rw,nosuid,nodev,noexec,relatime  0 0
```

Run the following command to remount /tmp with the configured options:

```text
# mount -o remount /tmp
```

## 1.1.2.2.1 Ensure /dev/shm is tmpfs or a separate partition (Automated)

Level: L1

For specific configuration requirements of the /dev/shm mount for your environment,
modify /etc/fstab. A separate partition is not required; an /etc/fstab entry that
mounts tmpfs on /dev/shm with the required options is sufficient.
Example:

```text
tmpfs /dev/shm tmpfs defaults,rw,nosuid,nodev,noexec,relatime,size=2G 0 0
```

## 1.1.2.2.2 Ensure nodev option set on /dev/shm partition (Automated)

Level: L1

- IF - /dev/shm is mounted:
Edit the /etc/fstab file and add nodev to the fourth field (mounting options) of the
/dev/shm entry. If /dev/shm has no entry in /etc/fstab, add one as described in
the section overview. See the fstab(5) manual page for more information.
Example:

```text
tmpfs /dev/shm    tmpfs     defaults,rw,nosuid,nodev,noexec,relatime  0 0
```

Run the following command to remount /dev/shm with the configured options:

```text
# mount -o remount /dev/shm
```

## 1.1.2.2.3 Ensure nosuid option set on /dev/shm partition (Automated)

Level: L1

- IF - /dev/shm is mounted:
Edit the /etc/fstab file and add nosuid to the fourth field (mounting options) of the
/dev/shm entry. If /dev/shm has no entry in /etc/fstab, add one as described in
the section overview. See the fstab(5) manual page for more information.
Example:

```text
tmpfs /dev/shm    tmpfs     defaults,rw,nosuid,nodev,noexec,relatime  0 0
```

Run the following command to remount /dev/shm with the configured options:

```text
# mount -o remount /dev/shm
```

## 1.1.2.2.4 Ensure noexec option set on /dev/shm partition (Automated)

Level: L1

- IF - /dev/shm is mounted:
Edit the /etc/fstab file and add noexec to the fourth field (mounting options) of the
/dev/shm entry. If /dev/shm has no entry in /etc/fstab, add one as described in
the section overview. See the fstab(5) manual page for more information.
Example:

```text
tmpfs /dev/shm    tmpfs     defaults,rw,nosuid,nodev,noexec,relatime  0 0
```

Run the following command to remount /dev/shm with the configured options:

```text
# mount -o remount /dev/shm
```

## 1.1.2.3.1 Ensure separate partition exists for /home (Automated)

Level: L2

Configure /home as a separate mount on persistent (non-volatile) storage.
New installations: During installation, create a custom partitioning layout and assign a
separate partition or logical volume to /home.
Existing systems: Create a new filesystem for /home and add it to the mount table.
For example, using LVM (adjust the volume group, size, and device to suit the host):

```text
# lvcreate -L <size> -n home <vg_name>
# mkfs.xfs /dev/<vg_name>/home
```

Add the mount to /etc/fstab:

```text
/dev/<vg_name>/home  /home  xfs  defaults,nodev,nosuid  0 0
```

Migrate the existing contents into the new filesystem and activate the mount using the
repartitioning steps in the section overview, then run mount /home (or reboot).

## 1.1.2.3.2 Ensure nodev option set on /home partition (Automated)

Level: L1

- IF - a separate partition exists for /home:
Edit the /etc/fstab file and add nodev to the fourth field (mounting options) for the
/home partition.
Example:

```text
<device> /home    <fstype>     defaults,rw,nosuid,nodev,relatime  0 0
```

Run the following command to remount /home with the configured options:

```text
# mount -o remount /home
```

## 1.1.2.3.3 Ensure nosuid option set on /home partition (Automated)

Level: L1

- IF - a separate partition exists for /home:
Edit the /etc/fstab file and add nosuid to the fourth field (mounting options) for the
/home partition.
Example:

```text
<device> /home    <fstype>     defaults,rw,nosuid,nodev,relatime  0 0
```

Run the following command to remount /home with the configured options:

```text
# mount -o remount /home
```

## 1.1.2.4.1 Ensure separate partition exists for /var (Automated)

Level: L2

Configure /var as a separate mount on persistent (non-volatile) storage.
New installations: During installation, create a custom partitioning layout and assign a
separate partition or logical volume to /var.
Existing systems: Create a new filesystem for /var and add it to the mount table. For
example, using LVM (adjust the volume group, size, and device to suit the host):

```text
# lvcreate -L <size> -n var <vg_name>
# mkfs.xfs /dev/<vg_name>/var
```

Add the mount to /etc/fstab:

```text
/dev/<vg_name>/var  /var  xfs  defaults,nodev,nosuid  0 0
```

Migrate the existing contents into the new filesystem and activate the mount using the
repartitioning steps in the section overview, then run mount /var (or reboot).

## 1.1.2.4.2 Ensure nodev option set on /var partition (Automated)

Level: L1

- IF - a separate partition exists for /var:
Edit the /etc/fstab file and add nodev to the fourth field (mounting options) for the
/var partition.
Example:

```text
<device> /var    <fstype>     defaults,rw,nosuid,nodev,relatime  0 0
```

Run the following command to remount /var with the configured options:

```text
# mount -o remount /var
```

## 1.1.2.4.3 Ensure nosuid option set on /var partition (Automated)

Level: L1

- IF - a separate partition exists for /var:
Edit the /etc/fstab file and add nosuid to the fourth field (mounting options) for the
/var partition.
Example:

```text
<device> /var    <fstype>     defaults,rw,nosuid,nodev,relatime  0 0
```

Run the following command to remount /var with the configured options:

```text
# mount -o remount /var
```

## 1.1.2.5.1 Ensure separate partition exists for /var/tmp (Automated)

Level: L2

Configure /var/tmp as a separate mount on persistent (non-volatile) storage.
New installations: During installation, create a custom partitioning layout and assign a
separate partition or logical volume to /var/tmp.
Existing systems: Create a new filesystem for /var/tmp and add it to the mount
table. For example, using LVM (adjust the volume group, size, and device to suit the
host):

```text
# lvcreate -L <size> -n var_tmp <vg_name>
# mkfs.xfs /dev/<vg_name>/var_tmp
```

Add the mount to /etc/fstab:

```text
/dev/<vg_name>/var_tmp  /var/tmp  xfs  defaults,nodev,nosuid,noexec  0 0
```

Migrate the existing contents into the new filesystem and activate the mount using the
repartitioning steps in the section overview, then run mount /var/tmp (or reboot).

## 1.1.2.5.2 Ensure nodev option set on /var/tmp partition (Automated)

Level: L1

- IF - a separate partition exists for /var/tmp:
Edit the /etc/fstab file and add nodev to the fourth field (mounting options) for the
/var/tmp partition.
Example:

```text
<device> /var/tmp    <fstype>     defaults,rw,nosuid,nodev,noexec,relatime  0 0
```

Run the following command to remount /var/tmp with the configured options:

```text
# mount -o remount /var/tmp
```

## 1.1.2.5.3 Ensure nosuid option set on /var/tmp partition (Automated)

Level: L1

- IF - a separate partition exists for /var/tmp:
Edit the /etc/fstab file and add nosuid to the fourth field (mounting options) for the
/var/tmp partition.
Example:

```text
<device> /var/tmp    <fstype>     defaults,rw,nosuid,nodev,noexec,relatime  0 0
```

Run the following command to remount /var/tmp with the configured options:

```text
# mount -o remount /var/tmp
```

## 1.1.2.5.4 Ensure noexec option set on /var/tmp partition (Automated)

Level: L1

- IF - a separate partition exists for /var/tmp:
Edit the /etc/fstab file and add noexec to the fourth field (mounting options) for the
/var/tmp partition.
Example:

```text
<device> /var/tmp    <fstype>     defaults,rw,nosuid,nodev,noexec,relatime  0 0
```

Run the following command to remount /var/tmp with the configured options:

```text
# mount -o remount /var/tmp
```

## 1.1.2.6.1 Ensure separate partition exists for /var/log (Automated)

Level: L2

Configure /var/log as a separate mount on persistent (non-volatile) storage.
New installations: During installation, create a custom partitioning layout and assign a
separate partition or logical volume to /var/log.
Existing systems: Create a new filesystem for /var/log and add it to the mount
table. For example, using LVM (adjust the volume group, size, and device to suit the
host):

```text
# lvcreate -L <size> -n var_log <vg_name>
# mkfs.xfs /dev/<vg_name>/var_log
```

Add the mount to /etc/fstab:

```text
/dev/<vg_name>/var_log  /var/log  xfs  defaults,nodev,nosuid,noexec  0 0
```

Migrate the existing contents into the new filesystem and activate the mount using the
repartitioning steps in the section overview, then run mount /var/log (or reboot).

## 1.1.2.6.2 Ensure nodev option set on /var/log partition (Automated)

Level: L1

- IF - a separate partition exists for /var/log:
Edit the /etc/fstab file and add nodev to the fourth field (mounting options) for the
/var/log partition.
Example:

```text
<device> /var/log    <fstype>     defaults,rw,nosuid,nodev,noexec,relatime  0 0
```

Run the following command to remount /var/log with the configured options:

```text
# mount -o remount /var/log
```

## 1.1.2.6.3 Ensure nosuid option set on /var/log partition (Automated)

Level: L1

- IF - a separate partition exists for /var/log:
Edit the /etc/fstab file and add nosuid to the fourth field (mounting options) for the
/var/log partition.
Example:

```text
<device> /var/log    <fstype>     defaults,rw,nosuid,nodev,noexec,relatime  0 0
```

Run the following command to remount /var/log with the configured options:

```text
# mount -o remount /var/log
```

## 1.1.2.6.4 Ensure noexec option set on /var/log partition (Automated)

Level: L1

- IF - a separate partition exists for /var/log:
Edit the /etc/fstab file and add noexec to the fourth field (mounting options) for the
/var/log partition.
Example:

```text
<device> /var/log    <fstype>     defaults,rw,nosuid,nodev,noexec,relatime  0 0
```

Run the following command to remount /var/log with the configured options:

```text
# mount -o remount /var/log
```

## 1.1.2.7.1 Ensure separate partition exists for /var/log/audit (Automated)

Level: L2

Configure /var/log/audit as a separate mount on persistent (non-volatile) storage.
New installations: During installation, create a custom partitioning layout and assign a
separate partition or logical volume to /var/log/audit.
Existing systems: Create a new filesystem for /var/log/audit and add it to the
mount table. For example, using LVM (adjust the volume group, size, and device to suit
the host):

```text
# lvcreate -L <size> -n var_log_audit <vg_name>
# mkfs.xfs /dev/<vg_name>/var_log_audit
```

Add the mount to /etc/fstab:

```text
/dev/<vg_name>/var_log_audit  /var/log/audit  xfs  defaults,nodev,nosuid,noexec  0 0
```

Migrate the existing contents into the new filesystem and activate the mount using the
repartitioning steps in the section overview, then run mount /var/log/audit (or
reboot).

## 1.1.2.7.2 Ensure nodev option set on /var/log/audit partition (Automated)

Level: L1

- IF - a separate partition exists for /var/log/audit:
Edit the /etc/fstab file and add nodev to the fourth field (mounting options) for the
/var/log/audit partition.
Example:

```text
<device> /var/log/audit    <fstype>     defaults,rw,nosuid,nodev,noexec,relatime  0 0
```

Run the following command to remount /var/log/audit with the configured options:

```text
# mount -o remount /var/log/audit
```

## 1.1.2.7.3 Ensure nosuid option set on /var/log/audit partition (Automated)

Level: L1

- IF - a separate partition exists for /var/log/audit:
Edit the /etc/fstab file and add nosuid to the fourth field (mounting options) for the
/var/log/audit partition.
Example:

```text
<device> /var/log/audit    <fstype>     defaults,rw,nosuid,nodev,noexec,relatime  0 0
```

Run the following command to remount /var/log/audit with the configured options:

```text
# mount -o remount /var/log/audit
```

## 1.1.2.7.4 Ensure noexec option set on /var/log/audit partition (Automated)

Level: L1

- IF - a separate partition exists for /var/log/audit:
Edit the /etc/fstab file and add noexec to the fourth field (mounting options) for the
/var/log/audit partition.
Example:

```text
<device> /var/log/audit    <fstype>     defaults,rw,nosuid,nodev,noexec,relatime  0 0
```

Run the following command to remount /var/log/audit with the configured options:

```text
# mount -o remount /var/log/audit
```

## 1.2.1.1 Ensure GPG keys are configured (Manual)

Level: L1

Update your package manager GPG keys in accordance with site policy.

## 1.2.1.2 Ensure gpgcheck is configured (Automated)

Level: L1

Set gpgcheck=1 in the [main] section of /etc/dnf/dnf.conf:

```text
[main]
gpgcheck=1
```

Ensure no repository overrides this with gpgcheck=0. In any repository definition file
under /etc/yum.repos.d (or another configured reposdir directory) that sets
gpgcheck=0, change it to gpgcheck=1 (or remove the line so the repository inherits
the global setting).

## 1.2.1.3 Ensure repo_gpgcheck is configured (Automated)

Level: L2

Global configuration:
Edit /etc/dnf/dnf.conf and set the following in the [main] section:

```text
[main]
repo_gpgcheck=1
```

Per-repository exceptions:
For any repository that does not support signed repodata, override the global setting in
that repository's definition file under /etc/yum.repos.d (or another repository drop-in
directory) by setting repo_gpgcheck=0 for that repository. Per-repository settings take
precedence over the global configuration. Limit exceptions to trusted repositories that
genuinely do not support the option; their metadata will not be signature-verified.
Amazon Linux 2023:
Pin releasever to 2023.11.20260406 or later before enabling repo_gpgcheck=1
(earlier versions lack signed repository metadata). Ensure every unattended dnf
command that refreshes metadata passes -y, so the repository signing-key import is
accepted rather than declined; audit your automation (CI, image/container builds, cloud-
init, cron) accordingly.

## 1.2.1.4 Ensure package manager repositories are configured (Manual)

Level: L1

Configure your package manager repositories according to site policy.

## 1.2.1.5 Ensure weak dependencies are configured (Automated)

Level: L2

Edit /etc/dnf/dnf.conf and set install_weak_deps=0 in the [main] section.

```text
[main]
install_weak_deps=0
```

Example script:

```text
#!/usr/bin/env bash
{
   if grep -Pq '^install_weak_deps' /etc/dnf/dnf.conf; then
      sed -i 's/^install_weak_deps\s*=\s*.*/install_weak_deps=0/' /etc/dnf/dnf.conf
   else
      printf '%s\n' "" "install_weak_deps=0" >> /etc/dnf/dnf.conf
   fi
}
```

## 1.2.2.1 Ensure updates, patches, and additional security software are installed (Manual)

Level: L1

Use your package manager to update all packages on the system according to site
policy.
Run the following command to install all available updates from the configured release:

```text
# dnf upgrade
```

Amazon Linux 2023 publishes new updates in new releases. Run the following
command to list the newer releases:

```text
# dnf check-release-update
```

Upgrade to the release chosen by site policy:

```text
# dnf upgrade --releasever=<VERSION>
```

Example:

```text
# dnf upgrade --releasever=2023.12.20260930
```

After the upgrade completes, the new release becomes the default release version for
future dnf operations. Use a specific, tested release version rather than latest, so
that the same changes are deployed across systems.
Once the update process is complete, verify whether a reboot is required to load
changes:

```text
# dnf needs-restarting -r
```

## 1.3.1.1 Ensure SELinux is installed (Automated)

Level: L1

Run the following command to install SELinux:

```text
# dnf install libselinux
```

## 1.3.1.2 Ensure SELinux is not disabled in bootloader configuration (Automated)

Level: L1

Run the following command to remove the selinux=0 and enforcing=0 parameters
from the boot entries:

```text
# grubby --update-kernel ALL --remove-args "selinux=0 enforcing=0"
```

Edit /etc/kernel/cmdline and remove selinux=0 and enforcing=0 if present.
Edit /etc/default/grub and remove selinux=0 and enforcing=0 from the
GRUB_CMDLINE_LINUX and GRUB_CMDLINE_LINUX_DEFAULT lines if present.
If the audit found either parameter in a kernelopts setting under /boot/grub2 or
/boot/efi, run the following command to regenerate the GRUB configuration:

```text
# grub2-mkconfig -o /boot/grub2/grub.cfg
```

Note: On UEFI systems, /boot/efi/EFI/amzn/grub.cfg loads
/boot/grub2/grub.cfg, so the same file is regenerated.

## 1.3.1.3 Ensure SELinux policy is configured (Automated)

Level: L1

Edit /etc/selinux/config and set the SELINUXTYPE line to targeted or mls:
Example:

```text
SELINUXTYPE=targeted
```

## 1.3.1.4 Ensure the SELinux mode is not disabled (Automated)

Level: L1

1. Edit /etc/selinux/config and update the SELINUX parameter to either
SELINUX=enforcing or SELINUX=permissive:
Example:

```text
SELINUX=enforcing
```

2. Update the SELinux running state to either enforcing or permissive:
If SELinux is currently disabled:
If SELinux was disabled with the selinux=0 kernel parameter, remove it as described
in "Ensure SELinux is not disabled in bootloader configuration"; editing
/etc/selinux/config alone does not enable SELinux.
Run the following command to create /.autorelabel:

```text
# touch /.autorelabel
```

Run the following command to reboot the system:

```text
# reboot
```

WARNING: The autorelabel may be a long running process and require significant
downtime. This should be planned for before executing the reboot!
If SELinux is not currently disabled:
Run one of the following commands to set SELinux's running mode:
• Run the following command to set SELinux running mode to Enforcing:

```text
# setenforce 1
```

- OR -
• Run the following command to set SELinux running mode to Permissive:

```text
# setenforce 0
```

## 1.3.1.5 Ensure the SELinux mode is enforcing (Automated)

Level: L2

1. Edit /etc/selinux/config and update the SELINUX parameter to
SELINUX=enforcing:
Example:

```text
SELINUX=enforcing
```

2. Update the SELinux running state to enforcing:
• If SELinux is currently disabled:
Enabling SELinux from a fully disabled state requires a filesystem relabel and a reboot
(SELinux cannot be loaded into the kernel at runtime from disabled).
If SELinux was disabled with the selinux=0 kernel parameter, remove it as described
in "Ensure SELinux is not disabled in bootloader configuration"; editing
/etc/selinux/config alone does not enable SELinux.
Run the following command to schedule a full relabel on the next boot:

```text
# touch /.autorelabel
```

Run the following command to reboot the system:

```text
# reboot
```

WARNING: The autorelabel may be a long running process and require significant
downtime. This should be planned for before executing the reboot!
• If SELinux is not currently disabled:
Run the following command to set SELinux's running mode to Enforcing:

```text
# setenforce 1
```

If a filesystem relabel is also required (for example, after correcting mislabeled files), it
can be performed online, without a reboot, because SELinux is already loaded:

```text
# fixfiles relabel
```

Note: fixfiles relabel prompts to clean out /tmp. Answer N to
preserve existing /tmp files and complete the relabel without a reboot;
answering Y removes the files in /tmp and requires a reboot afterward.

## 1.3.1.6 Ensure no unconfined services exist (Manual)

Level: L2

Investigate any unconfined processes found during the audit action. If necessary create
a customized SELinux policy to allow necessary actions for the service.
Warning: Knowledge about creating and configuring SELinux policies is needed. A
basic example on how to create a policy is included below.
1. Identify the unconfined service: determine the name and process of the service
2. Identify the functionality: determine if the functionality is required for operations
3. Create or add to the custom allow list in the SELinux policy configuration
Example SELinux policy configuration: service_allowlist_policy.te

```text
# Example SELinux policy configuration for allowing access to specific actions and resources for a service
module my_service 1.0;
require {
    type my_service_t;
    type system_resource_t;
    class file { read write execute };
    class dir { read write add_name };
    class tcp_socket name_connect;
}
allow my_service_t system_resource_t:file { read write execute }; # Allow my_service_t to read, write, and execute files with the system_resource_t context allow my_service_t system_resource_t:dir { read write add_name }; # Allow my_service_t to read and write to directories with the system_resource_t context allow my_service_t system_resource_t:tcp_socket name_connect; # Allow my_service_t to establish TCP connections
```

4. Compile the policy

```text
# checkmodule -M -m -o service_allowlist_policy.mod service_allowlist_policy.te
```

5. Create the package

```text
# semodule_package -o service_allowlist_policy.pp -m service_allowlist_policy.mod
```

6. Load the policy

```text
# semodule -i service_allowlist_policy.pp
```

7. Apply the policy to the service (a label set with chcon is lost when the file system
is relabeled):

```text
# semanage fcontext -a -t my_service_exec_t '/path/to/service_binary'
# restorecon -v /path/to/service_binary
```

## 1.3.1.7 Ensure the MCS Translation Service (mcstrans) is not installed (Automated)

Level: L1

Run the following command to uninstall mcstrans:

```text
# dnf remove mcstrans
```

## 1.3.1.8 Ensure SETroubleshoot is not installed (Automated)

Level: L1

Run the following command to uninstall setroubleshoot:

```text
# dnf remove setroubleshoot
```

## 1.4.1 Ensure bootloader password is set (Automated)

Level: L2

Create an encrypted password with grub2-setpassword:

```text
# grub2-setpassword
Enter password: <password>
Confirm password: <password>
```

## 1.4.2 Ensure access to bootloader config is configured (Automated)

Level: L2

Run the following to update the mode, ownership, and group ownership of the grub
configuration files:
- IF - Files are located in /boot/efi/EFI/* (a vfat file system):
Edit /etc/fstab and add the fmask=0077, uid=0, and gid=0 options:
Example:

```text
<device> /boot/efi vfat defaults,umask=0027,fmask=0077,uid=0,gid=0 0 0
```

Note: This may require a reboot to enable the change.
- OR -
- IF - Files are located in /boot/grub2/*:
Run the following commands to set ownership and permissions on your grub
configuration file(s):

```text
# [ -f /boot/grub2/grub.cfg ] && chown root:root /boot/grub2/grub.cfg
# [ -f /boot/grub2/grub.cfg ] && chmod u-x,go-rwx /boot/grub2/grub.cfg
# [ -f /boot/grub2/grubenv ] && chown root:root /boot/grub2/grubenv
# [ -f /boot/grub2/grubenv ] && chmod u-x,go-rwx /boot/grub2/grubenv
# [ -f /boot/grub2/user.cfg ] && chown root:root /boot/grub2/user.cfg
# [ -f /boot/grub2/user.cfg ] && chmod u-x,go-rwx /boot/grub2/user.cfg
```

## 1.4.3 Ensure authentication is required when booting into rescue mode (Automated)

Level: L2

Ensure the root account has a valid password set, then require authentication for rescue
mode by creating a systemd drop-in override.
Create or edit /etc/systemd/system/rescue.service.d/00-require-
auth.conf with the following content:

```text
[Service]
ExecStart=
ExecStart=-/usr/lib/systemd/systemd-sulogin-shell rescue
```

The empty ExecStart= line clears the inherited command; without it, systemd rejects
the unit.
Reload the systemd manager configuration:

```text
# systemctl daemon-reload
```

## 1.4.4 Ensure authentication is required when booting into emergency mode (Automated)

Level: L2

Ensure the root account has a valid password set, then require authentication for
emergency mode by creating a systemd drop-in override.
Create or edit /etc/systemd/system/emergency.service.d/00-require-
auth.conf with the following content:

```text
[Service]
ExecStart=
ExecStart=-/usr/lib/systemd/systemd-sulogin-shell emergency
```

The empty ExecStart= line clears the inherited command; without it, systemd rejects
the unit.
Reload the systemd manager configuration:

```text
# systemctl daemon-reload
```

## 1.4.5 Ensure systemd ability to spawn an interactive boot process is disabled (Automated)

Level: L1

Run the following command to remove the systemd.confirm_spawn argument from
all boot entries:

```text
# grubby --update-kernel ALL --remove-args=systemd.confirm_spawn
```

Then edit /etc/default/grub and remove systemd.confirm_spawn from the
GRUB_CMDLINE_LINUX (and GRUB_CMDLINE_LINUX_DEFAULT) line so it is not
reintroduced on the next kernel or bootloader update. Also remove it from
/etc/kernel/cmdline, which Amazon Linux 2023 uses for new kernels.

## 1.5.1 Ensure fs.protected_hardlinks is configured (Automated)

Level: L1

1. Review the sysctl files under /etc (/etc/sysctl.conf and
/etc/sysctl.d/*.conf) and comment out or remove all
fs.protected_hardlinks lines that are not fs.protected_hardlinks=1.
Do not edit vendor files under /usr/lib/sysctl.d/; the file created in step 2
overrides them (see the section overview). If a vendor file is ordered after that
file, create a file with the same name in /etc/sysctl.d/ to override it.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="fs.protected_hardlinks" l_value="1"
   l_grep="${l_option//./[./]}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      [[ "$l_file" =~ ^/(usr/)?lib/ ]] && continue
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '\%^\s*'"$l_grep"'\s*=\s*(0|[2-9]|[1-9][0-9]+)\b%s%^%# %' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit
or add the following line:

```text
fs.protected_hardlinks = 1
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "fs.protected_hardlinks = 1" >> /etc/sysctl.d/60-fs_sysctl.conf
```

3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 1.5.2 Ensure fs.protected_symlinks is configured (Automated)

Level: L2

1. Review the sysctl files under /etc (/etc/sysctl.conf and
/etc/sysctl.d/*.conf) and comment out or remove all
fs.protected_symlinks lines that are not fs.protected_symlinks=1.
Do not edit vendor files under /usr/lib/sysctl.d/; the file created in step 2
overrides them (see the section overview). If a vendor file is ordered after that
file, create a file with the same name in /etc/sysctl.d/ to override it.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="fs.protected_symlinks" l_value="1"
   l_grep="${l_option//./[./]}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      [[ "$l_file" =~ ^/(usr/)?lib/ ]] && continue
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '\%^\s*'"$l_grep"'\s*=\s*(0|[2-9]|[1-9][0-9]+)\b%s%^%# %' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit
or add the following line:

```text
fs.protected_symlinks = 1
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "fs.protected_symlinks = 1" >> /etc/sysctl.d/60-fs_sysctl.conf
```

3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 1.5.3 Ensure fs.suid_dumpable is configured (Automated)

Level: L1

1. Review the sysctl files under /etc (/etc/sysctl.conf and
/etc/sysctl.d/*.conf) and comment out or remove all
fs.suid_dumpable lines that are not fs.suid_dumpable=0. Do not edit
vendor files under /usr/lib/sysctl.d/; the file created in step 2 overrides
them (see the section overview). If a vendor file is ordered after that file, create a
file with the same name in /etc/sysctl.d/ to override it.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="fs.suid_dumpable" l_value="0"
   l_grep="${l_option//./[./]}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      [[ "$l_file" =~ ^/(usr/)?lib/ ]] && continue
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '\%^\s*'"$l_grep"'\s*=\s*([1-9][0-9]*)\b%s%^%# %' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit
or add the following line:

```text
fs.suid_dumpable = 0
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "fs.suid_dumpable = 0" >> /etc/sysctl.d/60-fs_sysctl.conf
```

3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 1.5.4 Ensure kernel.dmesg_restrict is configured (Automated)

Level: L1

1. Review the sysctl files under /etc (/etc/sysctl.conf and
/etc/sysctl.d/*.conf) and comment out or remove all
kernel.dmesg_restrict lines that are not kernel.dmesg_restrict=1.
Do not edit vendor files under /usr/lib/sysctl.d/; the file created in step 2
overrides them (see the section overview). If a vendor file is ordered after that
file, create a file with the same name in /etc/sysctl.d/ to override it.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="kernel.dmesg_restrict" l_value="1"
   l_grep="${l_option//./[./]}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      [[ "$l_file" =~ ^/(usr/)?lib/ ]] && continue
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '\%^\s*'"$l_grep"'\s*=\s*(0|[2-9]|[1-9][0-9]+)\b%s%^%# %' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit
or add the following line:

```text
kernel.dmesg_restrict = 1
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "kernel.dmesg_restrict = 1" >> /etc/sysctl.d/60-kernel_sysctl.conf
```

3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 1.5.5 Ensure kernel.kptr_restrict is configured (Automated)

Level: L1

1. Review the sysctl files under /etc (/etc/sysctl.conf and
/etc/sysctl.d/*.conf) and comment out or remove all
kernel.kptr_restrict lines that are not kernel.kptr_restrict=1 or
kernel.kptr_restrict=2. Do not edit vendor files under
/usr/lib/sysctl.d/; the file created in step 2 overrides them (see the
section overview). If a vendor file is ordered after that file, create a file with the
same name in /etc/sysctl.d/ to override it.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="kernel.kptr_restrict" l_value="(1|2)"
   l_grep="${l_option//./[./]}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Pio '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      [[ "$l_file" =~ ^/(usr/)?lib/ ]] && continue
      grep -Poi '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Pivq '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '\%^\s*'"$l_grep"'\s*=\s*(0|[3-9]|[1-9][0-9]+)\b%s%^%# %' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit
or add the following line:

```text
kernel.kptr_restrict = {N}
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "kernel.kptr_restrict = 2" >> /etc/sysctl.d/60-kernel_sysctl.conf
```

Note: The example uses kernel.kptr_restrict = 2 but value may be
set to 1 or 2
3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 1.5.6 Ensure kernel.randomize_va_space is configured (Automated)

Level: L1

1. Review the sysctl files under /etc (/etc/sysctl.conf and
/etc/sysctl.d/*.conf) and comment out or remove all
kernel.randomize_va_space lines that are not
kernel.randomize_va_space=2. Do not edit vendor files under
/usr/lib/sysctl.d/; the file created in step 2 overrides them (see the
section overview). If a vendor file is ordered after that file, create a file with the
same name in /etc/sysctl.d/ to override it.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="kernel.randomize_va_space" l_value="2"
   l_grep="${l_option//./[./]}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      [[ "$l_file" =~ ^/(usr/)?lib/ ]] && continue
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '\%^\s*'"$l_grep"'\s*=\s*([01]|[3-9]|[1-9][0-9]+)\b%s%^%# %' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit
or add the following line:

```text
kernel.randomize_va_space = 2
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "kernel.randomize_va_space = 2" >> /etc/sysctl.d/60-kernel_sysctl.conf
```

3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 1.5.7 Ensure kernel.yama.ptrace_scope is configured (Automated)

Level: L1

1. Review the sysctl files under /etc (/etc/sysctl.conf and
/etc/sysctl.d/*.conf) and comment out or remove all
kernel.yama.ptrace_scope lines that are not
kernel.yama.ptrace_scope=1, kernel.yama.ptrace_scope=2, or
kernel.yama.ptrace_scope=3. Do not edit vendor files under
/usr/lib/sysctl.d/; the file created in step 2 overrides them (see the
section overview). If a vendor file is ordered after that file, create a file with the
same name in /etc/sysctl.d/ to override it.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="kernel.yama.ptrace_scope" l_value="(1|2|3)"
   l_grep="${l_option//./[./]}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      [[ "$l_file" =~ ^/(usr/)?lib/ ]] && continue
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '\%^\s*'"$l_grep"'\s*=\s*(0|[4-9]|[1-9][0-9]+)\b%s%^%# %' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit
or add the following line:

```text
kernel.yama.ptrace_scope = {N}
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "kernel.yama.ptrace_scope = 2" >> /etc/sysctl.d/60-kernel_sysctl.conf
```

Note: The examples use the recommended value 2; a value of 1, 2, or 3 is
compliant.
3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 1.5.8 Ensure core file size is configured (Automated)

Level: L1

1. Run the following command to comment out any entries that include a hard
value for core greater than 0 in /etc/security/limits.conf and any file(s)
in the /etc/security/limits.d/ directory.
Example:

```text
# sed -ri '/^\s*[^#\n\r]+\s+hard\s+core\s+([1-9][0-9]*|unlimited|infinity)/s/^/# /' /etc/security/limits.conf /etc/security/limits.d/*
```

2. Create or edit a file in /etc/security/limits.d/ and add the following line:

```text
* hard core 0
```

Example:

```text
# printf '%s\n' "" "* hard core 0" >> /etc/security/limits.d/60-limits.conf
```

## 1.5.9 Ensure systemd-coredump ProcessSizeMax is configured (Automated)

Level: L1

1. Review all files ending in .conf in the /etc/systemd/coredump.conf.d/
directory and comment out or remove all ProcessSizeMax= lines in the
[Coredump] block that are not ProcessSizeMax=0.
Example script:

```text
#!/usr/bin/env bash
{
   l_block="Coredump" l_option="ProcessSizeMax" l_value="0"
   while IFS= read -r -d $'\0' l_file; do
      awk '/\['"$l_block"'\]/{a=1;next}/\[/{a=0}a' "$l_file" 2>/dev/null | \
      grep -Poi '\h*'"$l_option"'\h*=\h*\H+\b' | \
      grep -Pivq '^\h*'"$l_option"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*[Pp]rocess[Ss]ize[Mm]ax\s*=/s/^/# /' "$l_file"
   done < <(find /etc/systemd/coredump.conf.d/ -type f -name '*.conf' -print0)
}
```

2. Create or edit a file in the /etc/systemd/coredump.conf.d directory ending
in .conf and edit or add the following line to the [Coredump] section:

```text
ProcessSizeMax=0
```

Example:

```text
#!/usr/bin/env bash
{
   [ ! -d /etc/systemd/coredump.conf.d/ ] && mkdir -p /etc/systemd/coredump.conf.d/
   l_file="/etc/systemd/coredump.conf.d/60-coredump.conf"
   if grep -Psq -- '^\h*\[Coredump\]' "$l_file"; then
      sed -ri '/^\s*\[Coredump\]/a ProcessSizeMax=0' "$l_file"
   else
      printf '%s\n' "" "[Coredump]" "ProcessSizeMax=0" >> "$l_file"
   fi
}
```

3. Run the following command to load the updated configuration:

```text
# systemctl reload-or-restart systemd-coredump.socket
```

## 1.5.10 Ensure systemd-coredump Storage is configured (Automated)

Level: L1

1. Review all files ending in .conf in the /etc/systemd/coredump.conf.d/
directory and comment out or remove all Storage= lines in the [Coredump]
block that are not Storage=none.
Example script:

```text
#!/usr/bin/env bash
{
   l_block="Coredump" l_option="Storage" l_value="none"
   while IFS= read -r -d $'\0' l_file; do
      awk '/\['"$l_block"'\]/{a=1;next}/\[/{a=0}a' "$l_file" 2>/dev/null | \
      grep -Poi '\h*'"$l_option"'\h*=\h*\H+\b' | \
      grep -Pivq '^\h*'"$l_option"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*[Ss]torage\s*=/s/^/# /' "$l_file"
   done < <(find /etc/systemd/coredump.conf.d/ -type f -name '*.conf' -print0)
}
```

2. Create or edit a file in the /etc/systemd/coredump.conf.d directory ending
in .conf and edit or add the following line to the [Coredump] section:

```text
Storage=none
```

Example:

```text
#!/usr/bin/env bash
{
   [ ! -d /etc/systemd/coredump.conf.d/ ] && mkdir -p \
   /etc/systemd/coredump.conf.d/
   l_file="/etc/systemd/coredump.conf.d/60-coredump.conf"
   if grep -Psq -- '^\h*\[Coredump\]' "$l_file"; then
      sed -ri '/^\s*\[Coredump\]/a Storage=none' "$l_file"
   else
      printf '%s\n' "" "[Coredump]" "Storage=none" >> "$l_file"
   fi
}
```

3. Run the following command to load the updated configuration:

```text
# systemctl reload-or-restart systemd-coredump.socket
```

## 1.6.1 Ensure system wide crypto policy is not legacy (Automated)

Level: L1

Run the following command to change the system-wide crypto policy:

```text
# update-crypto-policies --set <CRYPTO POLICY>
```

Example:

```text
# update-crypto-policies --set DEFAULT
```

Run the following command to reboot the system so all services load the updated
policy:

```text
# reboot
```

## 1.6.2 Ensure system wide crypto policy disables sha1 hash and signature support (Automated)

Level: L1

1. Run the following command to set the system-wide cryptographic policy so it
includes the operating system's provided NO-SHA1 subpolicy, listed together with
every other subpolicy that should remain active (a subpolicy that is not listed is
not applied):

```text
# update-crypto-policies --set <CRYPTO_POLICY>:<CRYPTO_SUBPOLICY1>:<CRYPTO_SUBPOLICY2>:<CRYPTO_SUBPOLICY3>
```

Example:

```text
# update-crypto-policies --set DEFAULT:NO-SHA1:NO-WEAKMAC:NO-SSHCBC:NO-SSHCHACHA20
```

2. Run the following command to reboot the system so all services load the updated
policy:

```text
# reboot
```

Note: NO-SHA1 disables SHA-1 in the global directives only; the operating
system's legacy-interop scopes (such as RPM) are left at their defaults. If the
audit returned SHA-1 enabled in a specific non-exempt backend scope,
create an additional subpolicy module (a .pmod file with an upper-case
name) containing hash@\<scope\> = -SHA1 and include it in the --set list
above.

## 1.6.3 Ensure system wide crypto policy macs are configured (Automated)

Level: L1

Create or edit a file ending in .pmod in /etc/crypto-
policies/policies/modules/ and add the following line to disable weak (less than
128-bit) MACs:

```text
mac = -*-64
```

Example:

```text
# printf '%s\n' "# Disable weak (less than 128-bit) MACs" "mac = -*-64" >> /etc/crypto-policies/policies/modules/NO-WEAKMAC.pmod
```

Apply the subpolicy together with every other subpolicy that should remain active (a
subpolicy that is not listed is not applied), then reboot:

```text
# update-crypto-policies --set <CRYPTO_POLICY>:<SUBPOLICY1>:<SUBPOLICY2>:<SUBPOLICY3>
```

Example:

```text
# update-crypto-policies --set DEFAULT:NO-SHA1:NO-WEAKMAC
```

Reboot the system for the updated policy to take effect.

## 1.6.4 Ensure system wide crypto policy disables cbc for ssh (Automated)

Level: L1

Create or edit a file in /etc/crypto-policies/policies/modules/ ending
in .pmod and add or modify one of the following lines:

```text
cipher@SSH = -*-CBC # Disables the CBC cipher for SSH
```

Example:

```text
# printf '%s\n' "# This is a subpolicy to disable all CBC mode ciphers" "# for the SSH protocol (libssh and OpenSSH)" "cipher@SSH = -*-CBC" >> /etc/crypto-policies/policies/modules/NO-SSHCBC.pmod
```

Run the following command to update the system-wide cryptographic policy:

```text
# update-crypto-policies --set <CRYPTO_POLICY>:<CRYPTO_SUBPOLICY1>:<CRYPTO_SUBPOLICY2>:<CRYPTO_SUBPOLICY3>
```

Example:

```text
# update-crypto-policies --set DEFAULT:NO-SHA1:NO-WEAKMAC:NO-SSHCBC
```

Run the following command to reboot the system to make your cryptographic settings
effective for already running services and applications:

```text
# reboot
```

## 1.6.5 Ensure system wide crypto policy disables chacha20- poly1305 for ssh (Manual)

Level: L1

- IF - CVE-2023-48795 (the Terrapin attack) has been addressed, for example, the
system runs OpenSSH 9.6 or later, or an OpenSSH package that includes the vendor
fix (on Amazon Linux 2023, rpm -q --changelog openssh | grep CVE-2023-
48795 returns the fix), and this meets local site policy, this recommendation may be
skipped.
Create or edit a file in /etc/crypto-policies/policies/modules/ ending
in .pmod and add or modify one of the following lines:

```text
cipher@SSH = -CHACHA20-POLY1305 # Disables the chacha20-poly1305 cipher for SSH
```

Example:

```text
# printf '%s\n' "# This is a subpolicy to disable the chacha20-poly1305 ciphers" "# for the SSH protocol (libssh and OpenSSH)" "cipher@SSH = -CHACHA20-POLY1305" >> /etc/crypto-policies/policies/modules/NO-SSHCHACHA20.pmod
```

Run the following command to update the system-wide cryptographic policy:

```text
# update-crypto-policies --set <CRYPTO_POLICY>:<CRYPTO_SUBPOLICY1>:<CRYPTO_SUBPOLICY2>:<CRYPTO_SUBPOLICY3>
```

Example:

```text
# update-crypto-policies --set DEFAULT:NO-SHA1:NO-WEAKMAC:NO-SSHCBC:NO-SSHCHACHA20
```

Run the following command to reboot the system to make your cryptographic settings
effective for already running services and applications:

```text
# reboot
```

## 1.6.6 Ensure system wide crypto policy disables EtM for ssh (Manual)

Level: L1

- IF - CVE-2023-48795 (the Terrapin attack) has been addressed, for example, the
system runs OpenSSH 9.6 or later, or an OpenSSH package that includes the vendor
fix (on Amazon Linux 2023, rpm -q --changelog openssh | grep CVE-2023-
48795 returns the fix), and this meets local site policy, this recommendation may be
skipped.
Create or edit a file in /etc/crypto-policies/policies/modules/ ending
in .pmod and add or modify the following line:

```text
etm@SSH = DISABLE_ETM # This disables EtM for openSSH and libssh
```

Example:

```text
# printf '%s\n' "# This is a subpolicy to disable Encrypt then MAC" "# for the SSH protocol (libssh and OpenSSH)" "etm@SSH = DISABLE_ETM" >> /etc/crypto-policies/policies/modules/NO-SSHETM.pmod
```

Run the following command to update the system-wide cryptographic policy:

```text
# update-crypto-policies --set <CRYPTO_POLICY>:<CRYPTO_SUBPOLICY1>:<CRYPTO_SUBPOLICY2>:<CRYPTO_SUBPOLICY3>
```

Example:

```text
# update-crypto-policies --set DEFAULT:NO-SHA1:NO-WEAKMAC:NO-SSHCBC:NO-SSHCHACHA20:NO-SSHETM
```

Run the following command to reboot the system to make your cryptographic settings
effective for already running services and applications:

```text
# reboot
```

## 1.6.7 Ensure system wide crypto policy enables post-quantum algorithms (Automated)

Level: L2

- IF - the PQ subpolicy is not available on this release (the file /usr/share/crypto-
policies/policies/modules/PQ.pmod does not exist), this recommendation is
Not Applicable and the following steps do not apply.
Run the following command to apply the PQ subpolicy on top of the active base policy.
Replace DEFAULT with the active base policy if it differs, and include any other
subpolicies already in use:

```text
# update-crypto-policies --set DEFAULT:PQ
```

Run the following command to reboot the system to make your cryptographic settings
effective for already running services and applications:

```text
# reboot
```

## 1.7.1 Ensure /etc/motd is configured (Automated)

Level: L1

Edit any /etc/motd or /etc/motd.d/* file to remove the \m, \r, \s, and \v escape
sequences and any reference to the OS platform, and ensure the remaining contents
follow local site policy.
Run the audit script to identify the files that still contain system information.
- OR -
If a message of the day is not in use, remove the file:

```text
# rm /etc/motd
```

On Amazon Linux 2023:
• /usr/lib/motd.d/30-banner (provided by the system-release package)
displays the operating system banner after login. Override it with a link to
/dev/null of the same name in /etc/motd.d/, which takes precedence:

```text
# ln -sf /dev/null /etc/motd.d/30-banner
```

pam_motd reads these files as the user who logs in, so an override file must be
readable by all users. An empty file created with touch under a restrictive umask (for
example 027) cannot be read, and the banner is still shown.
• /etc/motd is a link to /var/lib/update-motd/motd, which update-motd
regenerates from the scripts in /etc/update-motd.d/; its release notification
names the operating system. Disable the regeneration before editing
/etc/motd:

```text
# update-motd --disable
```

## 1.7.2 Ensure /etc/issue is configured (Automated)

Level: L1

Edit the /etc/issue file with the appropriate contents according to your site policy,
and remove any instances of \m, \r, \s, \v or references to the OS platform:
Example:

```text
# echo "Authorized users only. All activity may be monitored and reported." > /etc/issue
```

Note: On Amazon Linux 2023, /etc/issue is a symbolic link to
/usr/lib/issue, a configuration file of the system-release package,
and the command above writes the banner to that file. Verify the banner after
system-release updates.

## 1.7.3 Ensure /etc/issue.net is configured (Automated)

Level: L1

Edit the /etc/issue.net file with the appropriate contents according to your site
policy, and remove any instances of \m, \r, \s, \v or references to the OS platform:
Example:

```text
# echo "Authorized users only. All activity may be monitored and reported." > /etc/issue.net
```

Note: On Amazon Linux 2023, /etc/issue.net is a symbolic link to
/usr/lib/issue.net, a configuration file of the system-release
package, and the command above writes the banner to that file. Verify the
banner after system-release updates.

## 1.7.4 Ensure access to /etc/motd is configured (Automated)

Level: L1

Run the following commands to set mode, owner, and group on /etc/motd:

```text
# chown root:root $(readlink -e /etc/motd)
# chmod u-x,go-wx $(readlink -e /etc/motd)
```

- OR -
Run the following command to remove the /etc/motd file:

```text
# rm /etc/motd
```

## 1.7.5 Ensure access to /etc/issue is configured (Automated)

Level: L1

Run the following commands to set mode, owner, and group on /etc/issue:

```text
# chown root:root $(readlink -e /etc/issue)
# chmod u-x,go-wx $(readlink -e /etc/issue)
```

## 1.7.6 Ensure access to /etc/issue.net is configured (Automated)

Level: L1

Run the following commands to set mode, owner, and group on /etc/issue.net:

```text
# chown root:root $(readlink -e /etc/issue.net)
# chmod u-x,go-wx $(readlink -e /etc/issue.net)
```

## 1.8.1 Ensure GDM login banner is configured (Automated)

Level: L1

1. Create or edit the file /etc/dconf/profile/user and add the following lines
if they do not exist:

```text
user-db:user
system-db:local
```

Example:

```text
#!/usr/bin/env bash
{
   l_dir="/etc/dconf/profile/"
   [ ! -d "$l_dir" ] && mkdir /etc/dconf/profile/
   ! grep -Psq '^\h*user-db:user\b' "$l_dir/user" && \
   printf '%s\n' "" "user-db:user" >> "$l_dir/user"
   ! grep -Psq '^\h*system-db:local\b' "$l_dir/user" && \
   sed -ri '/^\s*user-db:user/a system-db:local' "$l_dir/user"
}
```

2. Run the following command to create the /etc/dconf/db/local.d/ and
/etc/dconf/db/local.d/locks/ directories if either does not exist:

```text
# [ ! -d "/etc/dconf/db/local.d/locks/" ] && mkdir -p /etc/dconf/db/local.d/locks/
```

3. Create or edit a file in /etc/dconf/db/local.d/locks/ and add the
following lines to lock the login banner configuration:

```text
/org/gnome/login-screen/banner-message-enable
/org/gnome/login-screen/banner-message-text
```

Example:

```text
# printf '%s\n' "" "/org/gnome/login-screen/banner-message-enable" \
"/org/gnome/login-screen/banner-message-text" >> /etc/dconf/db/local.d/locks/60-banner-message
```

4. Run the following script to comment out any incorrect settings in a local system-
wide database keyfile:

```text
#!/usr/bin/env bash
{
   f_key_file_fix()
   {
      while IFS= read -r -d $'\0' l_file; do
         grep -Psiq -- "^\h*$l_parameter$l_value(\b|\h*$)" "$l_file" && \
         sed -ri '/^\s*'"$l_parameter"'/s/^/# /g' "$l_file"
      done < <(find /etc/dconf/db -mindepth 2 -maxdepth 2 -type f -print0)
   }
   l_parameter="banner-message-enable=" l_value="false"; f_key_file_fix
   l_parameter="banner-message-text=" l_value="(['\"]{2})?"; f_key_file_fix
}
```

5. Create or edit a local keyfile for machine-wide settings in
/etc/dconf/db/local.d/ with the following lines to set the login banner
configuration:

```text
[org/gnome/login-screen]
banner-message-enable=true
banner-message-text='Type the banner message here.'
```

Example script:

```text
#!/usr/bin/env bash
{
   l_file="/etc/dconf/db/local.d/60-banner-message"
   l_banner="'Authorized users only. All activity may be monitored and reported.'"
   a_keyfile=("[org/gnome/login-screen]" "banner-message-enable=true" \
   "banner-message-text=$l_banner")
   if grep -Psq -- '^\h*\[org\/gnome\/login-screen\]' "$l_file"; then
      ! grep -Psiq -- '^\h*banner-message-enable=true\b' "$l_file" && \
      sed -ri '/^\s*\[org\/gnome\/login-screen\]/a banner-message-enable=true' "$l_file"
      ! grep -Psiq -- '^\h*banner-message-text=[^#\n\r]+' "$l_file" && \
      sed -ri '/^\s*\[org\/gnome\/login-screen\]/a banner-message-text='"$l_banner"'' "$l_file"
   else
      printf '%s\n' "" "${a_keyfile[@]}" >> "$l_file"
   fi
}
```

6. Run the following command to update the dconf database:

```text
# dconf update
```

Note:
• Set banner-message-text in accordance with local site
policy.
• Users must log out and back in again before the system-
wide settings take effect.
• There is no character limit for the banner message.
GNOME Shell detects longer stretches of text and displays
them in two columns.
• The banner message cannot be read from an external file.

## 1.8.2 Ensure GDM disable-user-list is configured (Automated)

Level: L1

1. Create or edit the file /etc/dconf/profile/user and add the following lines
if they do not exist:

```text
user-db:user
system-db:local
```

Example:

```text
#!/usr/bin/env bash
{
   l_dir="/etc/dconf/profile/"
   [ ! -d "$l_dir" ] && mkdir /etc/dconf/profile/
   ! grep -Psq '^\h*user-db:user\b' "$l_dir/user" && \
   printf '%s\n' "" "user-db:user" >> "$l_dir/user"
   ! grep -Psq '^\h*system-db:local\b' "$l_dir/user" && \
   sed -ri '/^\s*user-db:user/a system-db:local' "$l_dir/user"
}
```

2. Run the following command to create the /etc/dconf/db/local.d/ and
/etc/dconf/db/local.d/locks/ directories if either does not exist:

```text
# [ ! -d "/etc/dconf/db/local.d/locks/" ] && mkdir -p /etc/dconf/db/local.d/locks/
```

3. Create or edit a file in /etc/dconf/db/local.d/locks/ and add the
following lines:

```text
/org/gnome/login-screen/disable-user-list
```

Example:

```text
# printf '%s\n' "" "/org/gnome/login-screen/disable-user-list" >> /etc/dconf/db/local.d/locks/60-login-screen
```

4. Run the following script to comment out any incorrect settings in a local system-
wide database keyfile:

```text
#!/usr/bin/env bash
{
   l_parameter="disable-user-list=" l_value="false"
   while IFS= read -r -d $'\0' l_file; do
      grep -Psiq -- "^\h*$l_parameter$l_value(\b|\h*$)" "$l_file" && \
      sed -ri '/^\s*'"$l_parameter"'/s/^/# /g' "$l_file"
   done < <(find /etc/dconf/db -mindepth 2 -maxdepth 2 -type f -print0)
}
```

5. Create or edit a local keyfile for machine-wide settings in
/etc/dconf/db/local.d/ with the following lines:

```text
[org/gnome/login-screen]
disable-user-list=true
```

Example script:

```text
#!/usr/bin/env bash
{
   l_file="/etc/dconf/db/local.d/60-login-screen"
   a_keyfile=("[org/gnome/login-screen]" "disable-user-list=true")
   if grep -Psq -- '^\h*\[org\/gnome\/login-screen\]' "$l_file"; then
      ! grep -Psiq -- '^\h*disable-user-list=true\b' "$l_file" && \
      sed -ri '/^\s*\[org\/gnome\/login-screen\]/a disable-user-list=true' "$l_file"
      grep -Psiq -- '^\h*disable-user-list=false\b' "$l_file" && \
      sed -ri 's/^\s*(disable-user-list=)(false).*$/\1true/' "$l_file"
   else
      printf '%s\n' "" "${a_keyfile[@]}" >> "$l_file"
   fi
}
```

6. Run the following command to update the dconf databases:

```text
# dconf update
```

Note: Users must log out and back in again before the system-wide settings
take effect.

## 1.8.3 Ensure GDM screen lock is configured (Automated)

Level: L1

1. Create or edit the file /etc/dconf/profile/user and add the following lines
if they do not exist:

```text
user-db:user
system-db:local
```

Example:

```text
#!/usr/bin/env bash
{
   l_dir="/etc/dconf/profile/"
   [ ! -d "$l_dir" ] && mkdir /etc/dconf/profile/
   ! grep -Psq '^\h*user-db:user\b' "$l_dir/user" && \
   printf '%s\n' "" "user-db:user" >> "$l_dir/user"
   ! grep -Psq '^\h*system-db:local\b' "$l_dir/user" && \
   sed -ri '/^\s*user-db:user/a system-db:local' "$l_dir/user"
}
```

2. Run the following command to create the /etc/dconf/db/local.d/ and
/etc/dconf/db/local.d/locks/ directories if either does not exist:

```text
# [ ! -d "/etc/dconf/db/local.d/locks/" ] && mkdir -p /etc/dconf/db/local.d/locks/
```

3. Create or edit a file in /etc/dconf/db/local.d/locks/ and add the
following lines to lock the screen lock settings:

```text
/org/gnome/desktop/session/idle-delay
/org/gnome/desktop/screensaver/lock-delay
```

Example:

```text
# printf '%s\n' "" "/org/gnome/desktop/session/idle-delay" \
"/org/gnome/desktop/screensaver/lock-delay" >> /etc/dconf/db/local.d/locks/60-screensaver
```

4. Run the following script to comment out any incorrect settings in a local system-
wide database keyfile:

```text
#!/usr/bin/env bash
{
   f_key_file_fix()
   {
      while IFS= read -r -d $'\0' l_file; do
         grep -Psiq -- "^\h*$l_parameter\h+$l_value(\b|\h*$)" "$l_file" && \
         sed -ri '/^\s*'"$l_parameter"'/s/^/# /g' "$l_file"
      done < <(find /etc/dconf/db -mindepth 2 -maxdepth 2 -type f -print0)
   }
   l_parameter="idle-delay=uint32" l_value="(0|90[1-9]|9[1-9][0-9]|[1-9][0-9]{3,})"; f_key_file_fix
   l_parameter="lock-delay=uint32" l_value="([6-9]|[1-9][0-9]+)"; f_key_file_fix
}
```

5. Create or edit a local keyfile for machine-wide settings in
/etc/dconf/db/local.d/ with the following lines:

```text
[org/gnome/desktop/session]
idle-delay=uint32 900
[org/gnome/desktop/screensaver]
lock-delay=uint32 5
```

• idle-delay=uint32 {n}: the number of seconds of inactivity before the
screen goes blank. It should be 900 (15 minutes) or less, and not 0 (disabled).
• lock-delay=uint32 {n}: the number of seconds after the screen is blank
before the screen is locked. It should be 5 or less.
Example script:

```text
#!/usr/bin/env bash
{
   l_file="/etc/dconf/db/local.d/60-screensaver"
   a_keyfile1=("[org/gnome/desktop/session]" "idle-delay=uint32 900")
   a_keyfile2=("[org/gnome/desktop/screensaver]" "lock-delay=uint32 5")
   if grep -Psq -- '^\h*\[org\/gnome\/desktop\/session\]' "$l_file"; then
      ! grep -Psiq -- '^\h*idle-delay=' "$l_file" && \
      sed -ri '/^\s*\[org\/gnome\/desktop\/session\]/a idle-delay=uint32 900' "$l_file"
      grep -Psiq -- '^\h*idle-delay=uint32\h+(0|90[1-9]|9[1-9][0-9]|[1-9][0-9]{3,})\b' \
      "$l_file" && sed -ri 's/^\s*(idle-delay=uint32)\s+([0-9]|[1-9][0-9]+).*$/\1 900/' "$l_file"
   else
      printf '%s\n' "" "${a_keyfile1[@]}" >> "$l_file"
   fi
   if grep -Psq -- '^\h*\[org\/gnome\/desktop\/screensaver\]' "$l_file"; then
      ! grep -Psiq -- '^\h*lock-delay=' "$l_file" && \
      sed -ri '/^\s*\[org\/gnome\/desktop\/screensaver\]/a lock-delay=uint32 5' "$l_file"
      grep -Psiq -- '^\h*lock-delay=uint32\h+([6-9]|[1-9][0-9]+)\b' "$l_file" && \
      sed -ri 's/^\s*(lock-delay=uint32)\s+([6-9]|[1-9][0-9]+).*$/\1 5/' "$l_file"
   else
      printf '%s\n' "" "${a_keyfile2[@]}" >> "$l_file"
   fi
}
```

6. Run the following command to update the dconf database:

```text
# dconf update
```

Note: Users must log out and back in again before the system-wide settings
take effect.

## 1.8.4 Ensure GDM automount is configured (Automated)

Level: L1

1. Create or edit the file /etc/dconf/profile/user and add the following lines
if they do not exist:

```text
user-db:user
system-db:local
```

Example:

```text
#!/usr/bin/env bash
{
   l_dir="/etc/dconf/profile/"
   [ ! -d "$l_dir" ] && mkdir /etc/dconf/profile/
   ! grep -Psq '^\h*user-db:user\b' "$l_dir/user" && \
   printf '%s\n' "" "user-db:user" >> "$l_dir/user"
   ! grep -Psq '^\h*system-db:local\b' "$l_dir/user" && \
   sed -ri '/^\s*user-db:user/a system-db:local' "$l_dir/user"
}
```

2. Run the following command to create the /etc/dconf/db/local.d/ and
/etc/dconf/db/local.d/locks/ directories if either does not exist:

```text
# [ ! -d "/etc/dconf/db/local.d/locks/" ] && mkdir -p /etc/dconf/db/local.d/locks/
```

3. Create or edit a file in /etc/dconf/db/local.d/locks/ and add the
following lines:

```text
/org/gnome/desktop/media-handling/automount
/org/gnome/desktop/media-handling/automount-open
```

Example:

```text
# printf '%s\n' "" "/org/gnome/desktop/media-handling/automount" \
"/org/gnome/desktop/media-handling/automount-open" >> \
/etc/dconf/db/local.d/locks/60-media-automount
```

4. Run the following script to comment out any incorrect settings in a local system-
wide database keyfile:

```text
#!/usr/bin/env bash
{
   f_key_file_fix()
   {
      while IFS= read -r -d $'\0' l_file; do
         grep -Psiq -- "^\h*$l_parameter$l_value(\b|\h*$)" "$l_file" && \
         sed -ri '/^\s*'"$l_parameter"'/s/^/# /g' "$l_file"
      done < <(find /etc/dconf/db -mindepth 2 -maxdepth 2 -type f -print0)
   }
   l_parameter="automount=" l_value="true"; f_key_file_fix
   l_parameter="automount-open=" l_value="true"; f_key_file_fix
}
```

5. Create or edit a local keyfile for machine-wide settings in
/etc/dconf/db/local.d/ with the following lines:

```text
[org/gnome/desktop/media-handling]
automount=false
automount-open=false
```

Example script:

```text
#!/usr/bin/env bash
{
   l_file="/etc/dconf/db/local.d/60-media-automount"
   a_keyfile=("[org/gnome/desktop/media-handling]" "automount=false" "automount-open=false")
   if grep -Psq -- '^\h*\[org\/gnome\/desktop\/media-handling\]' "$l_file"; then
      ! grep -Psiq -- '^\h*automount-open=false\b' "$l_file" && \
      sed -ri '/^\s*\[org\/gnome\/desktop\/media-handling\]/a automount-open=false' "$l_file"
      ! grep -Psiq -- '^\h*automount=false\b' "$l_file" && \
      sed -ri '/^\s*\[org\/gnome\/desktop\/media-handling\]/a automount=false' "$l_file"
      grep -Psiq -- '^\h*automount=true\b' "$l_file" && \
      sed -ri 's/^\s*(automount=)(true).*$/\1false/' "$l_file"
      grep -Psiq -- '^\h*automount-open=true\b' "$l_file" && \
      sed -ri 's/^\s*(automount-open=)(true).*$/\1false/' "$l_file"
   else
      printf '%s\n' "" "${a_keyfile[@]}" >> "$l_file"
   fi
}
```

6. Run the following command to update the dconf databases:

```text
# dconf update
```

Note: Users must log out and back in again before the system-wide settings
take effect.

## 1.8.5 Ensure GDM autorun-never is configured (Automated)

Level: L1

1. Create or edit the file /etc/dconf/profile/user and add the following lines
if they do not exist:

```text
user-db:user
system-db:local
```

Example:

```text
#!/usr/bin/env bash
{
   l_dir="/etc/dconf/profile/"
   [ ! -d "$l_dir" ] && mkdir /etc/dconf/profile/
   ! grep -Psq '^\h*user-db:user\b' "$l_dir/user" && \
   printf '%s\n' "" "user-db:user" >> "$l_dir/user"
   ! grep -Psq '^\h*system-db:local\b' "$l_dir/user" && \
   sed -ri '/^\s*user-db:user/a system-db:local' "$l_dir/user"
}
```

2. Run the following command to create the /etc/dconf/db/local.d/ and
/etc/dconf/db/local.d/locks/ directories if either does not exist:

```text
# [ ! -d "/etc/dconf/db/local.d/locks/" ] && mkdir -p /etc/dconf/db/local.d/locks/
```

3. Create or edit a file in /etc/dconf/db/local.d/locks/ and add the
following lines:

```text
/org/gnome/desktop/media-handling/autorun-never
```

Example:

```text
# printf '%s\n' "" "/org/gnome/desktop/media-handling/autorun-never" >> \
/etc/dconf/db/local.d/locks/60-media-autorun
```

4. Run the following script to comment out any incorrect settings in a local system-
wide database keyfile:

```text
#!/usr/bin/env bash
{
   l_parameter="autorun-never=" l_value="false"
   while IFS= read -r -d $'\0' l_file; do
      grep -Psiq -- "^\h*$l_parameter$l_value(\b|\h*$)" "$l_file" && \
      sed -ri '/^\s*'"$l_parameter"'/s/^/# /g' "$l_file"
   done < <(find /etc/dconf/db -mindepth 2 -maxdepth 2 -type f -print0)
}
```

5. Create or edit a local keyfile for machine-wide settings in
/etc/dconf/db/local.d/ with the following lines:

```text
[org/gnome/desktop/media-handling]
autorun-never=true
```

Example script:

```text
#!/usr/bin/env bash
{
   l_file="/etc/dconf/db/local.d/60-media-autorun"
   a_keyfile=("[org/gnome/desktop/media-handling]" "autorun-never=true")
   if grep -Psq -- '^\h*\[org\/gnome\/desktop\/media-handling\]' "$l_file"; then
      ! grep -Psiq -- '^\h*autorun-never=true\b' "$l_file" && \
      sed -ri '/^\s*\[org\/gnome\/desktop\/media-handling\]/a autorun-never=true' "$l_file"
      grep -Psiq -- '^\h*autorun-never=false\b' "$l_file" && \
      sed -ri 's/^\s*(autorun-never=)(false).*$/\1true/' "$l_file"
   else
      printf '%s\n' "" "${a_keyfile[@]}" >> "$l_file"
   fi
}
```

6. Run the following command to update the dconf databases:

```text
# dconf update
```

Note: Users must log out and back in again before the system-wide settings
take effect.

## 1.8.6 Ensure XDMCP is not enabled (Automated)

Level: L1

Edit all files returned by the audit and remove or comment out the Enable=true line in
the [xdmcp] block:
Example File:

```text
# GDM configuration storage
#
# See /usr/share/gdm/gdm.schemas for a list of available options.
[daemon]
# Uncomment the line below to force the login screen to use Xorg
#WaylandEnable=false
# Enabling automatic login
#  AutomaticLoginEnable = true
#  AutomaticLogin = user1
# Enabling timed login
#  TimedLoginEnable = true
#  TimedLogin = user1
#  TimedLoginDelay = 10
[security]
[xdmcp]
# Enable=true <- **This line should be removed or commented out**
[chooser]
[debug]
# Uncomment the line below to turn on debugging
# More verbose logs
# Additionally lets the X server dump core if it crashes
#Enable=true
```

## 1.8.7 Ensure Wayland is configured (Automated)

Level: L1

If Wayland has been disabled, edit the GDM configuration file
(/etc/gdm/custom.conf or /etc/gdm3/custom.conf) and remove or comment
out the WaylandEnable=false line in the [daemon] block so that GDM uses the
default Wayland display server. For example:

```text
# sed -ri '/^\s*\[daemon\]/,/^\s*\[/ s/^(\s*WaylandEnable\s*=\s*false)/# \1/I' /etc/gdm/custom.conf
```

Reboot the system, or restart GDM, for the change to take effect.

## 2.1.1 Ensure autofs services are not in use (Automated)

Level: L1

Run the following commands to stop autofs.service and remove autofs package:

```text
# systemctl stop autofs.service
# dnf remove autofs
```

- OR -
- IF - the autofs package is required as a dependency:
Run the following commands to stop and mask autofs.service:

```text
# systemctl stop autofs.service
# systemctl mask autofs.service
```

## 2.1.2 Ensure avahi daemon services are not in use (Automated)

Level: L1

Run the following commands to stop avahi-daemon.socket and avahi-
daemon.service, and remove the avahi package:

```text
# systemctl stop avahi-daemon.socket avahi-daemon.service
# dnf remove avahi
```

- OR -
- IF - the avahi package is required as a dependency:
Run the following commands to stop and mask the avahi-daemon.socket and
avahi-daemon.service:

```text
# systemctl stop avahi-daemon.socket avahi-daemon.service
# systemctl mask avahi-daemon.socket avahi-daemon.service
```

## 2.1.3 Ensure dns server services are not in use (Automated)

Level: L1

Run the following commands to stop named.service and remove bind package:

```text
# systemctl stop named.service
# dnf remove bind
```

- OR -
- IF - the bind package is required as a dependency:
Run the following commands to stop and mask named.service:

```text
# systemctl stop named.service
# systemctl mask named.service
```

## 2.1.4 Ensure dnsmasq services are not in use (Automated)

Level: L1

Run the following commands to stop dnsmasq.service and remove dnsmasq
package:

```text
# systemctl stop dnsmasq.service
# dnf remove dnsmasq
```

- OR -
- IF - the dnsmasq package is required as a dependency:
Run the following commands to stop and mask the dnsmasq.service:

```text
# systemctl stop dnsmasq.service
# systemctl mask dnsmasq.service
```

## 2.1.5 Ensure samba file server services are not in use (Automated)

Level: L1

Run the following command to stop smb.service and remove samba package:

```text
# systemctl stop smb.service
# dnf remove samba
```

- OR -
- IF - the samba package is required as a dependency:
Run the following commands to stop and mask the smb.service:

```text
# systemctl stop smb.service
# systemctl mask smb.service
```

## 2.1.6 Ensure ftp server services are not in use (Automated)

Level: L1

Run the following commands to stop vsftpd.service and remove vsftpd package:

```text
# systemctl stop vsftpd.service
# dnf remove vsftpd
```

- OR -
- IF - the vsftpd package is required as a dependency:
Run the following commands to stop and mask the vsftpd.service:

```text
# systemctl stop vsftpd.service
# systemctl mask vsftpd.service
```

Note: Other ftp server packages may exist. If not required and authorized by
local site policy, they should also be removed. If the package is required for a
dependency, the service should be stopped and masked.

## 2.1.7 Ensure message access server services are not in use (Automated)

Level: L1

Run the following commands to stop dovecot.socket and dovecot.service, and
remove the dovecot package:

```text
# systemctl stop dovecot.socket dovecot.service
# dnf remove dovecot
```

- OR -
- IF - the package is installed and is required for dependencies:
Run the following commands to stop and mask dovecot.socket and
dovecot.service:

```text
# systemctl stop dovecot.socket dovecot.service
# systemctl mask dovecot.socket dovecot.service
```

## 2.1.8 Ensure network file system services are not in use (Automated)

Level: L1

Run the following command to stop nfs-server.service and remove nfs-utils
package:

```text
# systemctl stop nfs-server.service
# dnf remove nfs-utils
```

- OR -
- IF - the nfs-utils package is required as a dependency:
Run the following commands to stop and mask the nfs-server.service:

```text
# systemctl stop nfs-server.service
# systemctl mask nfs-server.service
```

## 2.1.9 Ensure print server services are not in use (Automated)

Level: L1

Run the following commands to stop cups.socket and cups.service, and remove
the cups package:

```text
# systemctl stop cups.socket cups.service
# dnf remove cups
```

- OR -
- IF - the cups package is required as a dependency:
Run the following commands to stop and mask the cups.socket and cups.service:

```text
# systemctl stop cups.socket cups.service
# systemctl mask cups.socket cups.service
```

## 2.1.10 Ensure rpcbind services are not in use (Automated)

Level: L1

Run the following commands to stop rpcbind.socket and rpcbind.service, and
remove the rpcbind package:

```text
# systemctl stop rpcbind.socket rpcbind.service
# dnf remove rpcbind
```

- OR -
- IF - the rpcbind package is required as a dependency:
Run the following commands to stop and mask the rpcbind.socket and
rpcbind.service:

```text
# systemctl stop rpcbind.socket rpcbind.service
# systemctl mask rpcbind.socket rpcbind.service
```

## 2.1.11 Ensure rsync services are not in use (Automated)

Level: L1

Run the following commands to stop rsyncd.socket and rsyncd.service, and
remove the rsync-daemon package:

```text
# systemctl stop rsyncd.socket rsyncd.service
# dnf remove rsync-daemon
```

- OR -
- IF - the rsync-daemon package is required as a dependency:
Run the following commands to stop and mask the rsyncd.socket and
rsyncd.service:

```text
# systemctl stop rsyncd.socket rsyncd.service
# systemctl mask rsyncd.socket rsyncd.service
```

## 2.1.12 Ensure snmp services are not in use (Automated)

Level: L1

Run the following commands to stop snmpd.service and remove net-snmp
package:

```text
# systemctl stop snmpd.service
# dnf remove net-snmp
```

- OR - If the package is required for dependencies:
Run the following commands to stop and mask the snmpd.service:

```text
# systemctl stop snmpd.service
# systemctl mask snmpd.service
```

## 2.1.13 Ensure telnet server services are not in use (Automated)

Level: L1

Run the following commands to stop telnet.socket and remove the telnet-
server package:

```text
# systemctl stop telnet.socket
# dnf remove telnet-server
```

- OR -
- IF - a package is installed and is required for dependencies:
Run the following commands to stop and mask telnet.socket:

```text
# systemctl stop telnet.socket
# systemctl mask telnet.socket
```

## 2.1.14 Ensure tftp server services are not in use (Automated)

Level: L1

Run the following commands to stop tftp.socket and tftp.service, and remove
the tftp-server package:

```text
# systemctl stop tftp.socket tftp.service
# dnf remove tftp-server
```

- OR -
- IF - the tftp-server package is required as a dependency:
Run the following commands to stop and mask tftp.socket and tftp.service:

```text
# systemctl stop tftp.socket tftp.service
# systemctl mask tftp.socket tftp.service
```

## 2.1.15 Ensure web proxy server services are not in use (Automated)

Level: L1

Run the following commands to stop squid.service and remove the squid
package:

```text
# systemctl stop squid.service
# dnf remove squid
```

- OR - If the squid package is required as a dependency:
Run the following commands to stop and mask the squid.service:

```text
# systemctl stop squid.service
# systemctl mask squid.service
```

## 2.1.16 Ensure web server services are not in use (Automated)

Level: L1

Run the following commands to stop httpd.socket and httpd.service and
remove the httpd package:

```text
# systemctl stop httpd.socket httpd.service
# dnf remove httpd
```

Run the following commands to stop nginx.service and remove the nginx
package:

```text
# systemctl stop nginx.service
# dnf remove nginx
```

- OR -
- IF - a package is installed and is required for dependencies:
- IF - the httpd package is required for dependencies:
Run the following commands to stop and mask httpd.socket and httpd.service:

```text
# systemctl stop httpd.socket httpd.service
# systemctl mask httpd.socket httpd.service
```

- IF - the nginx package is required for dependencies:
Run the following commands to stop and mask nginx.service:

```text
# systemctl stop nginx.service
# systemctl mask nginx.service
```

Note: Other web server packages may exist. If not required and authorized
by local site policy, they should also be removed. If the package is required
for a dependency, the service and socket should be stopped and masked.

## 2.1.17 Ensure mail transfer agents are configured for local-only mode (Automated)

Level: L1

Edit /etc/postfix/main.cf and add the following line to the RECEIVING MAIL
section. If the line already exists, change it to look like the line below:

```text
inet_interfaces = loopback-only
```

Run the following command to restart postfix:

```text
# systemctl restart postfix
```

Note:
• This recommendation is designed around the postfix mail
server.
• Depending on your environment, you may have an
alternative MTA installed, such as sendmail or
OpenSMTPD. If this is the case, consult the documentation
for your installed MTA to configure the recommended state.

## 2.1.18 Ensure a graphical user interface is not in use (Automated)

Level: L2

Run the following to remove the graphical user interface.
1. Run the following commands to review the packages that will be removed, and
then remove the graphical user interface packages:

```text
# dnf remove --assumeno gdm gnome-shell tigervnc-server
# dnf remove gdm gnome-shell tigervnc-server
```

Packages that depend on these packages are removed as well. Libraries and
applications installed with the graphical environment, such as fonts and firefox,
remain installed; review and remove them in accordance with local site policy.
2. Set the default target to multi-user and reboot:

```text
# systemctl set-default multi-user.target
# reboot
```

- OR -
- IF - a graphical package is required as a dependency but a graphical session is not
needed, set the default target so the system does not boot into the graphical interface,
then reboot:

```text
# systemctl set-default multi-user.target
# reboot
```

## 2.1.19 Ensure X window server services are not in use (Automated)

Level: L2

- IF - a Graphical Desktop Manager or X-Windows server is not required and approved
by local site policy:
Run the following command to remove the X Windows Server packages:

```text
# dnf remove xorg-x11-server-common tigervnc-server-minimal
```

## 2.1.20 Ensure Xwayland is not in use (Automated)

Level: L2

1. Run the following command to confirm removal is limited to the xorg-x11-
server-Xwayland package:

```text
# dnf remove --assumeno xorg-x11-server-Xwayland
```

Only xorg-x11-server-Xwayland should be listed. To intentionally remove a
graphical environment, remove the environment group (see the graphical user interface
recommendation).
2. Run the following command to remove the xorg-x11-server-Xwayland
package:

```text
# dnf remove xorg-x11-server-Xwayland
```

## 2.1.21 Ensure only approved services are listening on a network interface (Manual)

Level: L1

Run the following commands to stop the service and remove the package containing
the service:

```text
# systemctl stop <service_name>.socket <service_name>.service
# dnf remove <package_name>
```

- OR - If required packages have a dependency:
Run the following commands to stop and mask the service and socket:

```text
# systemctl stop <service_name>.socket <service_name>.service
# systemctl mask <service_name>.socket <service_name>.service
```

Note: Replace \<service_name\> with the appropriate service name.

## 2.2.1 Ensure ftp client is not installed (Automated)

Level: L1

Run the following command to remove ftp and lftp:

```text
# dnf remove ftp lftp
```

## 2.2.2 Ensure ldap client is not installed (Automated)

Level: L2

Run the following command to remove the openldap-clients package:

```text
# dnf remove openldap-clients
```

## 2.2.3 Ensure telnet client is not installed (Automated)

Level: L1

Run the following command to remove the telnet package:

```text
# dnf remove telnet
```

## 2.2.4 Ensure tftp client is not installed (Automated)

Level: L1

Run the following command to remove tftp:

```text
# dnf remove tftp
```

## 2.3.1 Ensure time synchronization is in use (Automated)

Level: L1

Run the following command to install chrony:

```text
# dnf install chrony
```

## 2.3.2 Ensure chrony is configured (Automated)

Level: L1

Add or edit server and/or pool directives that reference authorized time sources
according to local site policy, either in a file with the .sources extension in
/etc/chrony.d/ (for example, /etc/chrony.d/site.sources) or in
/etc/chrony.conf. The directive format is:

```text
server <remote-server> iburst
pool <remote-pool> iburst
```

For example:

```text
server time-a-g.nist.gov iburst
pool 2.pool.ntp.org iburst
```

Remove or update any server, pool, or refclock directives that do not reference
authorized time sources, including those in the sourcedir and confdir directories.
On Amazon EC2 instances that support the precision time protocol (PTP) hardware
clock, the hardware clock can be added as a refclock source, either in
/etc/chrony.conf or in a file with the .conf extension in /etc/chrony.d/. Files
with the .sources extension cannot contain refclock directives. For example:

```text
refclock PHC /dev/ptp_ena poll 0 delay 0.000010 prefer
```

Run the following command to reload the chronyd configuration:

```text
# systemctl reload-or-restart chronyd
```

Note:
• On Amazon Linux 2023, /etc/chrony.conf reads time
sources from sourcedir /run/chrony.d and
sourcedir /etc/chrony.d, and includes .conf files
from confdir /etc/chrony.d. Before chronyd starts,
amazon-chrony-config, if installed, writes Amazon
Time Sync Service sources to /run/chrony.d; otherwise
chronyd.service links /usr/share/chrony/ntp-
pool.sources into it. Files with the .sources extension
may contain only server, pool, and peer directives.
• On Amazon Linux 2023, unless
/run/chrony.d/.configured exists, restarting
chronyd fails once it has run since boot:
chronyd.service tries to link
/usr/share/chrony/ntp-pool.sources into
/run/chrony.d again, and journalctl -u chronyd
shows ln: failed to create symbolic link
'/run/chrony.d/ntp-pool.sources': File
exists. Remove that link (rm /run/chrony.d/ntp-
pool.sources) and run systemctl start chronyd;
the service recreates it.

## 2.3.3 Ensure chrony is not run as the root user (Automated)

Level: L1

Edit the file /etc/sysconfig/chronyd and add or modify the following line to
remove -u root from any OPTIONS= argument:
Example:

```text
OPTIONS="-F 2"
```

Remove any user root directive from /etc/chrony.conf and from the .conf files
in /etc/chrony.d/.
Run the following command to reload the chronyd.service configuration:

```text
# systemctl reload-or-restart chronyd.service
```

Note: On Amazon Linux 2023, unless /run/chrony.d/.configured
exists, restarting chronyd fails once it has run since boot:
chronyd.service tries to link /usr/share/chrony/ntp-
pool.sources into /run/chrony.d again, and journalctl -u
chronyd shows ln: failed to create symbolic link
'/run/chrony.d/ntp-pool.sources': File exists. Remove that
link (rm /run/chrony.d/ntp-pool.sources) and run systemctl
start chronyd; the service recreates it.

## 2.4.1.1 Ensure cron daemon is enabled and active (Automated)

Level: L1

- IF - cron is installed on the system:
Run the following commands to unmask, enable, and start cron:

```text
# systemctl unmask "$(systemctl list-unit-files | awk '$1~/^crond?\.service/{print $1}')"
# systemctl --now enable "$(systemctl list-unit-files | awk '$1~/^crond?\.service/{print $1}')"
```

## 2.4.1.2 Ensure access to /etc/crontab is configured (Automated)

Level: L1

- IF - cron is installed on the system:
Run the following commands to set ownership and permissions on /etc/crontab:

```text
# chown root:root /etc/crontab
# chmod og-rwx /etc/crontab
```

## 2.4.1.3 Ensure access to /etc/cron.hourly is configured (Automated)

Level: L1

- IF - cron is installed on the system:
Run the following commands to set ownership and permissions on the
/etc/cron.hourly directory:

```text
# chown root:root /etc/cron.hourly/
# chmod og-rwx /etc/cron.hourly/
```

## 2.4.1.4 Ensure access to /etc/cron.daily is configured (Automated)

Level: L1

- IF - cron is installed on the system:
Run the following commands to set ownership and permissions on the
/etc/cron.daily directory:

```text
# chown root:root /etc/cron.daily/
# chmod og-rwx /etc/cron.daily/
```

## 2.4.1.5 Ensure access to /etc/cron.weekly is configured (Automated)

Level: L1

- IF - cron is installed on the system:
Run the following commands to set ownership and permissions on the
/etc/cron.weekly directory:

```text
# chown root:root /etc/cron.weekly/
# chmod og-rwx /etc/cron.weekly/
```

## 2.4.1.6 Ensure access to /etc/cron.monthly is configured (Automated)

Level: L1

- IF - cron is installed on the system:
Run the following commands to set ownership and permissions on the
/etc/cron.monthly directory:

```text
# chown root:root /etc/cron.monthly/
# chmod og-rwx /etc/cron.monthly/
```

## 2.4.1.7 Ensure access to /etc/cron.yearly is configured (Automated)

Level: L1

- IF - cron is installed on the system:
Run the following commands to set ownership and permissions on the
/etc/cron.yearly directory:

```text
# chown root:root /etc/cron.yearly/
# chmod og-rwx /etc/cron.yearly/
```

## 2.4.1.8 Ensure access to /etc/cron.d is configured (Automated)

Level: L1

- IF - cron is installed on the system:
Run the following commands to set ownership and permissions on the /etc/cron.d
directory:

```text
# chown root:root /etc/cron.d/
# chmod og-rwx /etc/cron.d/
```

## 2.4.1.9 Ensure access to crontab is configured (Automated)

Level: L1

- IF - cron is installed on the system:
Run the following script to:
• Create /etc/cron.allow if it does not exist
• Change owner to user root
• Change group owner to group root - OR - group crontab if it exists
• Change mode to 640 or more restrictive

```text
#!/usr/bin/env bash
{
   [ ! -e "/etc/cron.allow" ] && touch /etc/cron.allow
   chmod u-x,g-wx,o-rwx /etc/cron.allow
   if grep -Pq -- '^\h*crontab\:' /etc/group; then
      chown root:crontab /etc/cron.allow
   else
      chown root:root /etc/cron.allow
   fi
}
```

- IF - /etc/cron.deny exists, run the following script to:
• Change owner to user root
• Change group owner to group root - OR - group crontab if it exists
• Change mode to 640 or more restrictive

```text
#!/usr/bin/env bash
{
   if [ -e "/etc/cron.deny" ]; then
      chmod u-x,g-wx,o-rwx /etc/cron.deny
      if grep -Pq -- '^\h*crontab\:' /etc/group; then
         chown root:crontab /etc/cron.deny
      else
         chown root:root /etc/cron.deny
      fi
   fi
}
```

Note:
• When the /etc/cron.allow file exists, a user must be
listed, one user per line, in the /etc/cron.allow file in
order to be allowed to use the crontab command.
• If both /etc/cron.allow and /etc/cron.deny exist,
/etc/cron.allow takes precedence. Which means that
/etc/cron.deny is not considered and users must be
listed in /etc/cron.allow in order to use the crontab.
• If the /etc/cron.allow file does not exist but the
/etc/cron.deny file does exist, then you must not be
listed in the /etc/cron.deny file in order to use the
crontab command.
• Regardless of the existence of any of these files, the root
administrative user is always allowed to setup a crontab.
• On systems where cron is configured to use the group
crontab, if the group crontab is not set as the owner of
/etc/cron.allow, then cron will deny access to all users
but root, with an error similar to the following:

```text
You (<USERNAME>) are not allowed to use this program (crontab)
See crontab(1) for more information
```

## 2.4.2.1 Ensure access to at is configured (Automated)

Level: L1

- IF - at is installed on the system:
Run the following script to:
• /etc/at.allow:
• Create the file if it does not exist
• Change the owner to user root
• If group daemon exists, change to group daemon, else change group to
root
• Change mode to 640 or more restrictive
• - IF - /etc/at.deny exists:
• Change the owner to user root
• If group daemon exists, change to group daemon, else change group to
root
• Change mode to 640 or more restrictive

```text
#!/usr/bin/env bash
{
   grep -Pq -- '^daemon\b' /etc/group && l_group="daemon" || l_group="root"
   [ ! -e "/etc/at.allow" ] && touch /etc/at.allow
   chown root:"$l_group" /etc/at.allow
   chmod u-x,g-wx,o-rwx /etc/at.allow
   [ -e "/etc/at.deny" ] && chown root:"$l_group" /etc/at.deny
   [ -e "/etc/at.deny" ] && chmod u-x,g-wx,o-rwx /etc/at.deny
}
```

## 3.1.1 Ensure IPv6 status is identified (Manual)

Level: L1

This recommendation is informational: identify whether IPv6 is enabled and account for
it when hardening the system.
• If IPv6 is enabled (the expected state on most systems): apply the IPv6-specific
network hardening recommendations in this Benchmark.
• If IPv6 is not required and no installed software or service depends on it: it may
be disabled to reduce the attack surface, in accordance with local site policy.
Many modern components rely on IPv6 (including the loopback address ::1), so
test thoroughly before disabling.
Where a change of state is required by local site policy, IPv6 can be disabled by setting
the kernel parameters net.ipv6.conf.all.disable_ipv6 = 1 and
net.ipv6.conf.default.disable_ipv6 = 1 (then reloading with sysctl --
system), or by adding the ipv6.disable=1 kernel boot parameter; remove or
reverse these to enable IPv6.

## 3.1.2 Ensure bluetooth services are not in use (Automated)

Level: L2

Run the following commands to stop bluetooth.service, and remove the bluez
package:

```text
# systemctl stop bluetooth.service
# dnf remove bluez
```

- OR -
- IF - the bluez package is required as a dependency:
Run the following commands to stop and mask bluetooth.service:

```text
# systemctl stop bluetooth.service
# systemctl mask bluetooth.service
```

Note: A reboot may be required.

## 3.2.1 Ensure rds kernel module is not available (Automated)

Level: L1

Unload and disable the rds kernel module.
1. Run the following commands to unload the rds kernel module:

```text
# modprobe -r rds 2>/dev/null
# rmmod rds 2>/dev/null
```

2. Perform the following to disable the rds kernel module:
Create a file ending in .conf with install rds /bin/false in the
/etc/modprobe.d/ directory.
Example:

```text
# printf '\n%s\n' "install rds /bin/false" >> /etc/modprobe.d/60-rds.conf
```

Create a file ending in .conf with blacklist rds in the /etc/modprobe.d/
directory.
Example:

```text
# printf '\n%s\n' "blacklist rds" >> /etc/modprobe.d/60-rds.conf
```

## 3.2.2 Ensure sctp kernel module is not available (Automated)

Level: L1

Unload and disable the sctp kernel module.
1. Run the following commands to unload the sctp kernel module:

```text
# modprobe -r sctp 2>/dev/null
# rmmod sctp 2>/dev/null
```

2. Perform the following to disable the sctp kernel module:
Create a file ending in .conf with install sctp /bin/false in the
/etc/modprobe.d/ directory.
Example:

```text
# printf '\n%s\n' "install sctp /bin/false" >> /etc/modprobe.d/60-sctp.conf
```

Create a file ending in .conf with blacklist sctp in the /etc/modprobe.d/
directory.
Example:

```text
# printf '\n%s\n' "blacklist sctp" >> /etc/modprobe.d/60-sctp.conf
```

## 3.2.3 Ensure can kernel module is not available (Automated)

Level: L1

Unload and disable the can kernel module.
1. Run the following commands to unload the can kernel module:

```text
# modprobe -r can 2>/dev/null
# rmmod can 2>/dev/null
```

2. Perform the following to disable the can kernel module:
Create a file ending in .conf with install can /bin/false in the
/etc/modprobe.d/ directory.
Example:

```text
# printf '\n%s\n' "install can /bin/false" >> /etc/modprobe.d/60-can.conf
```

Create a file ending in .conf with blacklist can in the /etc/modprobe.d/
directory.
Example:

```text
# printf '\n%s\n' "blacklist can" >> /etc/modprobe.d/60-can.conf
```

## 3.3.1.1 Ensure net.ipv4.ip_forward is configured (Automated)

Level: L2

1. Review the sysctl files under /etc (/etc/sysctl.conf and
/etc/sysctl.d/*.conf) and comment out or remove all
net.ipv4.ip_forward lines that are not net.ipv4.ip_forward=0. Do not
edit vendor files under /usr/lib/sysctl.d/; the file created in step 2
overrides them (see the section overview). If a vendor file is ordered after that
file, create a file with the same name in /etc/sysctl.d/ to override it.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="net.ipv4.ip_forward" l_value="0"
   l_grep="${l_option//./[./]}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      [[ "$l_file" =~ ^/(usr/)?lib/ ]] && continue
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '\%^\s*'"$l_grep"'\s*=\s*([1-9][0-9]*)\b%s%^%# %' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit
or add the following line:

```text
net.ipv4.ip_forward = 0
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.ip_forward = 0" \
>> /etc/sysctl.d/60-ipv4_sysctl.conf
```

3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 3.3.1.2 Ensure net.ipv4.conf.all.forwarding is configured (Automated)

Level: L1

1. Review the sysctl files under /etc (/etc/sysctl.conf and
/etc/sysctl.d/*.conf) and comment out or remove all
net.ipv4.conf.all.forwarding lines that are not
net.ipv4.conf.all.forwarding=0. Do not edit vendor files under
/usr/lib/sysctl.d/; the file created in step 2 overrides them (see the
section overview). If a vendor file is ordered after that file, create a file with the
same name in /etc/sysctl.d/ to override it.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="net.ipv4.conf.all.forwarding" l_value="0"
   l_grep="${l_option//./[./]}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      [[ "$l_file" =~ ^/(usr/)?lib/ ]] && continue
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '\%^\s*'"$l_grep"'\s*=\s*([1-9][0-9]*)\b%s%^%# %' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit
or add the following line:

```text
net.ipv4.conf.all.forwarding = 0
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.conf.all.forwarding = 0" \
>> /etc/sysctl.d/60-ipv4_sysctl.conf
```

3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 3.3.1.3 Ensure net.ipv4.conf.default.forwarding is configured (Automated)

Level: L1

1. Review the sysctl files under /etc (/etc/sysctl.conf and
/etc/sysctl.d/*.conf) and comment out or remove all
net.ipv4.conf.default.forwarding lines that are not
net.ipv4.conf.default.forwarding=0. Do not edit vendor files under
/usr/lib/sysctl.d/; the file created in step 2 overrides them (see the
section overview). If a vendor file is ordered after that file, create a file with the
same name in /etc/sysctl.d/ to override it.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="net.ipv4.conf.default.forwarding" l_value="0"
   l_grep="${l_option//./[./]}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      [[ "$l_file" =~ ^/(usr/)?lib/ ]] && continue
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '\%^\s*'"$l_grep"'\s*=\s*([1-9][0-9]*)\b%s%^%# %' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit
or add the following line:

```text
net.ipv4.conf.default.forwarding = 0
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.conf.default.forwarding = 0" \
>> /etc/sysctl.d/60-ipv4_sysctl.conf
```

3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 3.3.1.4 Ensure net.ipv4.conf.all.send_redirects is configured (Automated)

Level: L1

1. Review the sysctl files under /etc (/etc/sysctl.conf and
/etc/sysctl.d/*.conf) and comment out or remove all
net.ipv4.conf.all.send_redirects lines that are not
net.ipv4.conf.all.send_redirects=0. Do not edit vendor files under
/usr/lib/sysctl.d/; the file created in step 2 overrides them (see the
section overview). If a vendor file is ordered after that file, create a file with the
same name in /etc/sysctl.d/ to override it.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="net.ipv4.conf.all.send_redirects" l_value="0"
   l_grep="${l_option//./[./]}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      [[ "$l_file" =~ ^/(usr/)?lib/ ]] && continue
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '\%^\s*'"$l_grep"'\s*=\s*([1-9][0-9]*)\b%s%^%# %' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit
or add the following line:

```text
net.ipv4.conf.all.send_redirects = 0
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.conf.all.send_redirects = 0" \
>> /etc/sysctl.d/60-ipv4_sysctl.conf
```

3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 3.3.1.5 Ensure net.ipv4.conf.default.send_redirects is configured (Automated)

Level: L1

1. Review the sysctl files under /etc (/etc/sysctl.conf and
/etc/sysctl.d/*.conf) and comment out or remove all
net.ipv4.conf.default.send_redirects lines that are not
net.ipv4.conf.default.send_redirects=0. Do not edit vendor files
under /usr/lib/sysctl.d/; the file created in step 2 overrides them (see the
section overview). If a vendor file is ordered after that file, create a file with the
same name in /etc/sysctl.d/ to override it.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="net.ipv4.conf.default.send_redirects" l_value="0"
   l_grep="${l_option//./[./]}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      [[ "$l_file" =~ ^/(usr/)?lib/ ]] && continue
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '\%^\s*'"$l_grep"'\s*=\s*([1-9][0-9]*)\b%s%^%# %' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit
or add the following line:

```text
net.ipv4.conf.default.send_redirects = 0
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.conf.default.send_redirects = 0" \
>> /etc/sysctl.d/60-ipv4_sysctl.conf
```

3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 3.3.1.6 Ensure net.ipv4.icmp_ignore_bogus_error_responses is configured (Automated)

Level: L1

1. Review the sysctl files under /etc (/etc/sysctl.conf and
/etc/sysctl.d/*.conf) and comment out or remove all
net.ipv4.icmp_ignore_bogus_error_responses lines that are not
net.ipv4.icmp_ignore_bogus_error_responses=1. Do not edit vendor
files under /usr/lib/sysctl.d/; the file created in step 2 overrides them (see
the section overview). If a vendor file is ordered after that file, create a file with
the same name in /etc/sysctl.d/ to override it.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="net.ipv4.icmp_ignore_bogus_error_responses" l_value="1"
   l_grep="${l_option//./[./]}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      [[ "$l_file" =~ ^/(usr/)?lib/ ]] && continue
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '\%^\s*'"$l_grep"'\s*=\s*(0|[2-9]|[1-9][0-9]+)\b%s%^%# %' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit
or add the following line:

```text
net.ipv4.icmp_ignore_bogus_error_responses = 1
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.icmp_ignore_bogus_error_responses = 1" \
>> /etc/sysctl.d/60-ipv4_sysctl.conf
```

3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 3.3.1.7 Ensure net.ipv4.icmp_echo_ignore_broadcasts is configured (Automated)

Level: L1

1. Review the sysctl files under /etc (/etc/sysctl.conf and
/etc/sysctl.d/*.conf) and comment out or remove all
net.ipv4.icmp_echo_ignore_broadcasts lines that are not
net.ipv4.icmp_echo_ignore_broadcasts=1. Do not edit vendor files
under /usr/lib/sysctl.d/; the file created in step 2 overrides them (see the
section overview). If a vendor file is ordered after that file, create a file with the
same name in /etc/sysctl.d/ to override it.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="net.ipv4.icmp_echo_ignore_broadcasts" l_value="1"
   l_grep="${l_option//./[./]}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      [[ "$l_file" =~ ^/(usr/)?lib/ ]] && continue
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '\%^\s*'"$l_grep"'\s*=\s*(0|[2-9]|[1-9][0-9]+)\b%s%^%# %' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit
or add the following line:

```text
net.ipv4.icmp_echo_ignore_broadcasts = 1
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.icmp_echo_ignore_broadcasts = 1" \
>> /etc/sysctl.d/60-ipv4_sysctl.conf
```

3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 3.3.1.8 Ensure net.ipv4.conf.all.accept_redirects is configured (Automated)

Level: L1

1. Review the sysctl files under /etc (/etc/sysctl.conf and
/etc/sysctl.d/*.conf) and comment out or remove all
net.ipv4.conf.all.accept_redirects lines that are not
net.ipv4.conf.all.accept_redirects=0. Do not edit vendor files under
/usr/lib/sysctl.d/; the file created in step 2 overrides them (see the
section overview). If a vendor file is ordered after that file, create a file with the
same name in /etc/sysctl.d/ to override it.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="net.ipv4.conf.all.accept_redirects" l_value="0"
   l_grep="${l_option//./[./]}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      [[ "$l_file" =~ ^/(usr/)?lib/ ]] && continue
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '\%^\s*'"$l_grep"'\s*=\s*([1-9][0-9]*)\b%s%^%# %' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit
or add the following line:

```text
net.ipv4.conf.all.accept_redirects = 0
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.conf.all.accept_redirects = 0" \
>> /etc/sysctl.d/60-ipv4_sysctl.conf
```

3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 3.3.1.9 Ensure net.ipv4.conf.default.accept_redirects is configured (Automated)

Level: L1

1. Review the sysctl files under /etc (/etc/sysctl.conf and
/etc/sysctl.d/*.conf) and comment out or remove all
net.ipv4.conf.default.accept_redirects lines that are not
net.ipv4.conf.default.accept_redirects=0. Do not edit vendor files
under /usr/lib/sysctl.d/; the file created in step 2 overrides them (see the
section overview). If a vendor file is ordered after that file, create a file with the
same name in /etc/sysctl.d/ to override it.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="net.ipv4.conf.default.accept_redirects" l_value="0"
   l_grep="${l_option//./[./]}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      [[ "$l_file" =~ ^/(usr/)?lib/ ]] && continue
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '\%^\s*'"$l_grep"'\s*=\s*([1-9][0-9]*)\b%s%^%# %' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit
or add the following line:

```text
net.ipv4.conf.default.accept_redirects = 0
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.conf.default.accept_redirects = 0" \
>> /etc/sysctl.d/60-ipv4_sysctl.conf
```

3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 3.3.1.10 Ensure net.ipv4.conf.all.secure_redirects is configured (Automated)

Level: L1

1. Review the sysctl files under /etc (/etc/sysctl.conf and
/etc/sysctl.d/*.conf) and comment out or remove all
net.ipv4.conf.all.secure_redirects lines that are not
net.ipv4.conf.all.secure_redirects=0. Do not edit vendor files under
/usr/lib/sysctl.d/; the file created in step 2 overrides them (see the
section overview). If a vendor file is ordered after that file, create a file with the
same name in /etc/sysctl.d/ to override it.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="net.ipv4.conf.all.secure_redirects" l_value="0"
   l_grep="${l_option//./[./]}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      [[ "$l_file" =~ ^/(usr/)?lib/ ]] && continue
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '\%^\s*'"$l_grep"'\s*=\s*([1-9][0-9]*)\b%s%^%# %' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit
or add the following line:

```text
net.ipv4.conf.all.secure_redirects = 0
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.conf.all.secure_redirects = 0" \
>> /etc/sysctl.d/60-ipv4_sysctl.conf
```

3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 3.3.1.11 Ensure net.ipv4.conf.default.secure_redirects is configured (Automated)

Level: L1

1. Review the sysctl files under /etc (/etc/sysctl.conf and
/etc/sysctl.d/*.conf) and comment out or remove all
net.ipv4.conf.default.secure_redirects lines that are not
net.ipv4.conf.default.secure_redirects=0. Do not edit vendor files
under /usr/lib/sysctl.d/; the file created in step 2 overrides them (see the
section overview). If a vendor file is ordered after that file, create a file with the
same name in /etc/sysctl.d/ to override it.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="net.ipv4.conf.default.secure_redirects" l_value="0"
   l_grep="${l_option//./[./]}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      [[ "$l_file" =~ ^/(usr/)?lib/ ]] && continue
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '\%^\s*'"$l_grep"'\s*=\s*([1-9][0-9]*)\b%s%^%# %' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit
or add the following line:

```text
net.ipv4.conf.default.secure_redirects = 0
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.conf.default.secure_redirects = 0" \
>> /etc/sysctl.d/60-ipv4_sysctl.conf
```

3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 3.3.1.12 Ensure net.ipv4.conf.all.rp_filter is configured (Automated)

Level: L1

1. Review the sysctl files under /etc (/etc/sysctl.conf and
/etc/sysctl.d/*.conf) and comment out or remove all
net.ipv4.conf.all.rp_filter lines that are not
net.ipv4.conf.all.rp_filter=1. Do not edit vendor files under
/usr/lib/sysctl.d/; the file created in step 2 overrides them (see the
section overview). If a vendor file is ordered after that file, create a file with the
same name in /etc/sysctl.d/ to override it.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="net.ipv4.conf.all.rp_filter" l_value="1"
   l_grep="${l_option//./[./]}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      [[ "$l_file" =~ ^/(usr/)?lib/ ]] && continue
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '\%^\s*'"$l_grep"'\s*=\s*(0|[2-9]|[1-9][0-9]+)\b%s%^%# %' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit
or add the following lines:

```text
net.ipv4.conf.all.rp_filter = 1
net.ipv4.conf.*.rp_filter = 1
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.conf.all.rp_filter = 1" "net.ipv4.conf.*.rp_filter = 1" \
>> /etc/sysctl.d/60-ipv4_sysctl.conf
```

3. Run the following commands to load all sysctl configuration files. sysctl --
system does not apply glob entries such as net.ipv4.conf.*.rp_filter;
restarting systemd-sysctl does:

```text
# sysctl --system
# systemctl restart systemd-sysctl
```

## 3.3.1.13 Ensure net.ipv4.conf.default.rp_filter is configured (Automated)

Level: L1

1. Review the sysctl files under /etc (/etc/sysctl.conf and
/etc/sysctl.d/*.conf) and comment out or remove all
net.ipv4.conf.default.rp_filter lines that are not
net.ipv4.conf.default.rp_filter=1. Do not edit vendor files under
/usr/lib/sysctl.d/; the file created in step 2 overrides them (see the
section overview). If a vendor file is ordered after that file, create a file with the
same name in /etc/sysctl.d/ to override it.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="net.ipv4.conf.default.rp_filter" l_value="1"
   l_grep="${l_option//./[./]}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      [[ "$l_file" =~ ^/(usr/)?lib/ ]] && continue
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '\%^\s*'"$l_grep"'\s*=\s*(0|[2-9]|[1-9][0-9]+)\b%s%^%# %' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit
or add the following lines:

```text
net.ipv4.conf.default.rp_filter = 1
net.ipv4.conf.*.rp_filter = 1
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.conf.default.rp_filter = 1" "net.ipv4.conf.*.rp_filter = 1" \
>> /etc/sysctl.d/60-ipv4_sysctl.conf
```

3. Run the following commands to load all sysctl configuration files. sysctl --
system does not apply glob entries such as net.ipv4.conf.*.rp_filter;
restarting systemd-sysctl does:

```text
# sysctl --system
# systemctl restart systemd-sysctl
```

## 3.3.1.14 Ensure net.ipv4.conf.all.accept_source_route is configured (Automated)

Level: L1

1. Review the sysctl files under /etc (/etc/sysctl.conf and
/etc/sysctl.d/*.conf) and comment out or remove all
net.ipv4.conf.all.accept_source_route lines that are not
net.ipv4.conf.all.accept_source_route=0. Do not edit vendor files
under /usr/lib/sysctl.d/; the file created in step 2 overrides them (see the
section overview). If a vendor file is ordered after that file, create a file with the
same name in /etc/sysctl.d/ to override it.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="net.ipv4.conf.all.accept_source_route" l_value="0"
   l_grep="${l_option//./[./]}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      [[ "$l_file" =~ ^/(usr/)?lib/ ]] && continue
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '\%^\s*'"$l_grep"'\s*=\s*([1-9][0-9]*)\b%s%^%# %' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit
or add the following line:

```text
net.ipv4.conf.all.accept_source_route = 0
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.conf.all.accept_source_route = 0" \
>> /etc/sysctl.d/60-ipv4_sysctl.conf
```

3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 3.3.1.15 Ensure net.ipv4.conf.default.accept_source_route is configured (Automated)

Level: L1

1. Review the sysctl files under /etc (/etc/sysctl.conf and
/etc/sysctl.d/*.conf) and comment out or remove all
net.ipv4.conf.default.accept_source_route lines that are not
net.ipv4.conf.default.accept_source_route=0. Do not edit vendor
files under /usr/lib/sysctl.d/; the file created in step 2 overrides them (see
the section overview). If a vendor file is ordered after that file, create a file with
the same name in /etc/sysctl.d/ to override it.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="net.ipv4.conf.default.accept_source_route" l_value="0"
   l_grep="${l_option//./[./]}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      [[ "$l_file" =~ ^/(usr/)?lib/ ]] && continue
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '\%^\s*'"$l_grep"'\s*=\s*([1-9][0-9]*)\b%s%^%# %' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit
or add the following line:

```text
net.ipv4.conf.default.accept_source_route = 0
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.conf.default.accept_source_route = 0" \
>> /etc/sysctl.d/60-ipv4_sysctl.conf
```

3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 3.3.1.16 Ensure net.ipv4.conf.all.log_martians is configured (Automated)

Level: L1

1. Review the sysctl files under /etc (/etc/sysctl.conf and
/etc/sysctl.d/*.conf) and comment out or remove all
net.ipv4.conf.all.log_martians lines that are not
net.ipv4.conf.all.log_martians=1. Do not edit vendor files under
/usr/lib/sysctl.d/; the file created in step 2 overrides them (see the
section overview). If a vendor file is ordered after that file, create a file with the
same name in /etc/sysctl.d/ to override it.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="net.ipv4.conf.all.log_martians" l_value="1"
   l_grep="${l_option//./[./]}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      [[ "$l_file" =~ ^/(usr/)?lib/ ]] && continue
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '\%^\s*'"$l_grep"'\s*=\s*(0|[2-9]|[1-9][0-9]+)\b%s%^%# %' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit
or add the following line:

```text
net.ipv4.conf.all.log_martians = 1
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.conf.all.log_martians = 1" \
>> /etc/sysctl.d/60-ipv4_sysctl.conf
```

3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 3.3.1.17 Ensure net.ipv4.conf.default.log_martians is configured (Automated)

Level: L1

1. Review the sysctl files under /etc (/etc/sysctl.conf and
/etc/sysctl.d/*.conf) and comment out or remove all
net.ipv4.conf.default.log_martians lines that are not
net.ipv4.conf.default.log_martians=1. Do not edit vendor files under
/usr/lib/sysctl.d/; the file created in step 2 overrides them (see the
section overview). If a vendor file is ordered after that file, create a file with the
same name in /etc/sysctl.d/ to override it.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="net.ipv4.conf.default.log_martians" l_value="1"
   l_grep="${l_option//./[./]}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      [[ "$l_file" =~ ^/(usr/)?lib/ ]] && continue
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '\%^\s*'"$l_grep"'\s*=\s*(0|[2-9]|[1-9][0-9]+)\b%s%^%# %' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit
or add the following line:

```text
net.ipv4.conf.default.log_martians = 1
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.conf.default.log_martians = 1" \
>> /etc/sysctl.d/60-ipv4_sysctl.conf
```

3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 3.3.1.18 Ensure net.ipv4.tcp_syncookies is configured (Automated)

Level: L1

1. Review the sysctl files under /etc (/etc/sysctl.conf and
/etc/sysctl.d/*.conf) and comment out or remove all
net.ipv4.tcp_syncookies lines that are not
net.ipv4.tcp_syncookies=1. Do not edit vendor files under
/usr/lib/sysctl.d/; the file created in step 2 overrides them (see the
section overview). If a vendor file is ordered after that file, create a file with the
same name in /etc/sysctl.d/ to override it.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="net.ipv4.tcp_syncookies" l_value="1"
   l_grep="${l_option//./[./]}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      [[ "$l_file" =~ ^/(usr/)?lib/ ]] && continue
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '\%^\s*'"$l_grep"'\s*=\s*(0|[2-9]|[1-9][0-9]+)\b%s%^%# %' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit
or add the following line:

```text
net.ipv4.tcp_syncookies = 1
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.tcp_syncookies = 1" \
>> /etc/sysctl.d/60-ipv4_sysctl.conf
```

3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 3.3.1.19 Ensure net.ipv4.conf.all.route_localnet is configured (Automated)

Level: L1

1. Review the sysctl files under /etc (/etc/sysctl.conf and
/etc/sysctl.d/*.conf) and comment out or remove all
net.ipv4.conf.all.route_localnet lines that are not
net.ipv4.conf.all.route_localnet=0. Do not edit vendor files under
/usr/lib/sysctl.d/; the file created in step 2 overrides them (see the
section overview). If a vendor file is ordered after that file, create a file with the
same name in /etc/sysctl.d/ to override it.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="net.ipv4.conf.all.route_localnet" l_value="0"
   l_grep="${l_option//./[./]}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      [[ "$l_file" =~ ^/(usr/)?lib/ ]] && continue
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '\%^\s*'"$l_grep"'\s*=\s*([1-9][0-9]*)\b%s%^%# %' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit
or add the following line:

```text
net.ipv4.conf.all.route_localnet = 0
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.conf.all.route_localnet = 0" \
>> /etc/sysctl.d/60-ipv4_sysctl.conf
```

3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 3.3.1.20 Ensure net.ipv4.conf.default.route_localnet is configured (Automated)

Level: L1

1. Review the sysctl files under /etc (/etc/sysctl.conf and
/etc/sysctl.d/*.conf) and comment out or remove all
net.ipv4.conf.default.route_localnet lines that are not
net.ipv4.conf.default.route_localnet=0. Do not edit vendor files
under /usr/lib/sysctl.d/; the file created in step 2 overrides them (see the
section overview). If a vendor file is ordered after that file, create a file with the
same name in /etc/sysctl.d/ to override it.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="net.ipv4.conf.default.route_localnet" l_value="0"
   l_grep="${l_option//./[./]}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      [[ "$l_file" =~ ^/(usr/)?lib/ ]] && continue
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '\%^\s*'"$l_grep"'\s*=\s*([1-9][0-9]*)\b%s%^%# %' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit
or add the following line:

```text
net.ipv4.conf.default.route_localnet = 0
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.conf.default.route_localnet = 0" \
>> /etc/sysctl.d/60-ipv4_sysctl.conf
```

3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 3.3.2.1 Ensure net.ipv6.conf force_forwarding is not enabled (Automated)

Level: L1

1. Comment out or remove every line in the sysctl files under /etc
(/etc/sysctl.conf and /etc/sysctl.d/*.conf) that sets
force_forwarding to 1 for an interface or for default. Do not edit vendor
files under /usr/lib/sysctl.d/; if a vendor file sets it, create a file with the
same name in /etc/sysctl.d/ to override it.
Example script:

```text
#!/usr/bin/env bash
{
   l_grep='net[./]ipv6[./]conf[./][^[:space:]=]+[./]force_forwarding'
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   while IFS= read -r l_file; do
      [[ "$l_file" =~ ^/(usr/)?lib/ ]] && continue
      grep -Eq -- '^\s*'"$l_grep"'\s*=\s*1\b' "$l_file" && \
      sed -ri '\%^\s*'"$l_grep"'\s*=\s*1\b%s%^%# %' "$l_file"
   done < <("$l_systemdsysctl" --cat-config | grep -Po -- '^#\h*\K/\S+\.conf\b' \
   | xargs -r readlink -e | sort -u)
}
```

2. Run the following command to clear force_forwarding on all interfaces in the
running configuration:

```text
# sysctl -w net.ipv6.conf.all.forwarding=0
```

Note: Setting net.ipv6.conf.all.forwarding to 0 resets
force_forwarding to 0 on all interfaces. The setting from "Ensure
net.ipv6.conf.all.forwarding is configured" applies it at boot.

## 3.3.2.2 Ensure net.ipv6.conf.all.forwarding is configured (Automated)

Level: L1

1. Review the sysctl files under /etc (/etc/sysctl.conf and
/etc/sysctl.d/*.conf) and comment out or remove all
net.ipv6.conf.all.forwarding lines that are not
net.ipv6.conf.all.forwarding=0. Do not edit vendor files under
/usr/lib/sysctl.d/; the file created in step 2 overrides them (see the
section overview). If a vendor file is ordered after that file, create a file with the
same name in /etc/sysctl.d/ to override it.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="net.ipv6.conf.all.forwarding" l_value="0"
   l_grep="${l_option//./[./]}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      [[ "$l_file" =~ ^/(usr/)?lib/ ]] && continue
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '\%^\s*'"$l_grep"'\s*=\s*([1-9][0-9]*)\b%s%^%# %' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit
or add the following line:

```text
net.ipv6.conf.all.forwarding = 0
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv6.conf.all.forwarding = 0" >> /etc/sysctl.d/60-ipv6_sysctl.conf
```

3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 3.3.2.3 Ensure net.ipv6.conf.default.forwarding is configured (Automated)

Level: L1

1. Review the sysctl files under /etc (/etc/sysctl.conf and
/etc/sysctl.d/*.conf) and comment out or remove all
net.ipv6.conf.default.forwarding lines that are not
net.ipv6.conf.default.forwarding=0. Do not edit vendor files under
/usr/lib/sysctl.d/; the file created in step 2 overrides them (see the
section overview). If a vendor file is ordered after that file, create a file with the
same name in /etc/sysctl.d/ to override it.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="net.ipv6.conf.default.forwarding" l_value="0"
   l_grep="${l_option//./[./]}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      [[ "$l_file" =~ ^/(usr/)?lib/ ]] && continue
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '\%^\s*'"$l_grep"'\s*=\s*([1-9][0-9]*)\b%s%^%# %' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit
or add the following line:

```text
net.ipv6.conf.default.forwarding = 0
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv6.conf.default.forwarding = 0" >> /etc/sysctl.d/60-ipv6_sysctl.conf
```

3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 3.3.2.4 Ensure net.ipv6.conf.all.accept_redirects is configured (Automated)

Level: L1

1. Review the sysctl files under /etc (/etc/sysctl.conf and
/etc/sysctl.d/*.conf) and comment out or remove all
net.ipv6.conf.all.accept_redirects lines that are not
net.ipv6.conf.all.accept_redirects=0. Do not edit vendor files under
/usr/lib/sysctl.d/; the file created in step 2 overrides them (see the
section overview). If a vendor file is ordered after that file, create a file with the
same name in /etc/sysctl.d/ to override it.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="net.ipv6.conf.all.accept_redirects" l_value="0"
   l_grep="${l_option//./[./]}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      [[ "$l_file" =~ ^/(usr/)?lib/ ]] && continue
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '\%^\s*'"$l_grep"'\s*=\s*([1-9][0-9]*)\b%s%^%# %' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit
or add the following line:

```text
net.ipv6.conf.all.accept_redirects = 0
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv6.conf.all.accept_redirects = 0" >> /etc/sysctl.d/60-ipv6_sysctl.conf
```

3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 3.3.2.5 Ensure net.ipv6.conf.default.accept_redirects is configured (Automated)

Level: L1

1. Review the sysctl files under /etc (/etc/sysctl.conf and
/etc/sysctl.d/*.conf) and comment out or remove all
net.ipv6.conf.default.accept_redirects lines that are not
net.ipv6.conf.default.accept_redirects=0. Do not edit vendor files
under /usr/lib/sysctl.d/; the file created in step 2 overrides them (see the
section overview). If a vendor file is ordered after that file, create a file with the
same name in /etc/sysctl.d/ to override it.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="net.ipv6.conf.default.accept_redirects" l_value="0"
   l_grep="${l_option//./[./]}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      [[ "$l_file" =~ ^/(usr/)?lib/ ]] && continue
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '\%^\s*'"$l_grep"'\s*=\s*([1-9][0-9]*)\b%s%^%# %' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit
or add the following line:

```text
net.ipv6.conf.default.accept_redirects = 0
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv6.conf.default.accept_redirects = 0" >> /etc/sysctl.d/60-ipv6_sysctl.conf
```

3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 3.3.2.6 Ensure net.ipv6.conf.all.accept_source_route is configured (Automated)

Level: L1

1. Review the sysctl files under /etc (/etc/sysctl.conf and
/etc/sysctl.d/*.conf) and comment out or remove all
net.ipv6.conf.all.accept_source_route lines that are not
net.ipv6.conf.all.accept_source_route=0. Do not edit vendor files
under /usr/lib/sysctl.d/; the file created in step 2 overrides them (see the
section overview). If a vendor file is ordered after that file, create a file with the
same name in /etc/sysctl.d/ to override it.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="net.ipv6.conf.all.accept_source_route" l_value="0"
   l_grep="${l_option//./[./]}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      [[ "$l_file" =~ ^/(usr/)?lib/ ]] && continue
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '\%^\s*'"$l_grep"'\s*=\s*([1-9][0-9]*)\b%s%^%# %' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit
or add the following line:

```text
net.ipv6.conf.all.accept_source_route = 0
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv6.conf.all.accept_source_route = 0" >> /etc/sysctl.d/60-ipv6_sysctl.conf
```

3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 3.3.2.7 Ensure net.ipv6.conf.default.accept_source_route is configured (Automated)

Level: L1

1. Review the sysctl files under /etc (/etc/sysctl.conf and
/etc/sysctl.d/*.conf) and comment out or remove all
net.ipv6.conf.default.accept_source_route lines that are not
net.ipv6.conf.default.accept_source_route=0. Do not edit vendor
files under /usr/lib/sysctl.d/; the file created in step 2 overrides them (see
the section overview). If a vendor file is ordered after that file, create a file with
the same name in /etc/sysctl.d/ to override it.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="net.ipv6.conf.default.accept_source_route" l_value="0"
   l_grep="${l_option//./[./]}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      [[ "$l_file" =~ ^/(usr/)?lib/ ]] && continue
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '\%^\s*'"$l_grep"'\s*=\s*([1-9][0-9]*)\b%s%^%# %' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit
or add the following line:

```text
net.ipv6.conf.default.accept_source_route = 0
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv6.conf.default.accept_source_route = 0" >> /etc/sysctl.d/60-ipv6_sysctl.conf
```

3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 3.3.2.8 Ensure net.ipv6.conf.all.accept_ra is configured (Automated)

Level: L1

1. Review the sysctl files under /etc (/etc/sysctl.conf and
/etc/sysctl.d/*.conf) and comment out or remove all
net.ipv6.conf.all.accept_ra lines that are not
net.ipv6.conf.all.accept_ra=0. Do not edit vendor files under
/usr/lib/sysctl.d/; the file created in step 2 overrides them (see the
section overview). If a vendor file is ordered after that file, create a file with the
same name in /etc/sysctl.d/ to override it.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="net.ipv6.conf.all.accept_ra" l_value="0"
   l_grep="${l_option//./[./]}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      [[ "$l_file" =~ ^/(usr/)?lib/ ]] && continue
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '\%^\s*'"$l_grep"'\s*=\s*([1-9][0-9]*)\b%s%^%# %' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit
or add the following line:

```text
net.ipv6.conf.all.accept_ra = 0
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv6.conf.all.accept_ra = 0" >> /etc/sysctl.d/60-ipv6_sysctl.conf
```

3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 3.3.2.9 Ensure net.ipv6.conf.default.accept_ra is configured (Automated)

Level: L1

1. Review the sysctl files under /etc (/etc/sysctl.conf and
/etc/sysctl.d/*.conf) and comment out or remove all
net.ipv6.conf.default.accept_ra lines that are not
net.ipv6.conf.default.accept_ra=0. Do not edit vendor files under
/usr/lib/sysctl.d/; the file created in step 2 overrides them (see the
section overview). If a vendor file is ordered after that file, create a file with the
same name in /etc/sysctl.d/ to override it.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="net.ipv6.conf.default.accept_ra" l_value="0"
   l_grep="${l_option//./[./]}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      [[ "$l_file" =~ ^/(usr/)?lib/ ]] && continue
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '\%^\s*'"$l_grep"'\s*=\s*([1-9][0-9]*)\b%s%^%# %' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit
or add the following line:

```text
net.ipv6.conf.default.accept_ra = 0
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv6.conf.default.accept_ra = 0" >> /etc/sysctl.d/60-ipv6_sysctl.conf
```

3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 4.1.1 Ensure firewalld is installed (Automated)

Level: L2

Run the following command to install firewalld:

```text
# dnf install firewalld
```

## 4.1.2 Ensure firewalld backend is configured (Automated)

Level: L2

Edit the file /etc/firewalld/firewalld.conf and add or modify the following line:

```text
FirewallBackend=nftables
```

## 4.1.3 Ensure firewalld.service is configured (Automated)

Level: L2

Run the following commands to unmask, enable, and start firewalld.service:

```text
# systemctl unmask firewalld.service
# systemctl --now enable firewalld.service
```

On a cloud or Amazon EC2 instance, before enabling or reloading firewalld with a
restrictive default zone, ensure the SSH management path is permitted in the active
zone, or the session will be terminated and a headless instance may become
unreachable. For example, add the ssh service to the zone first:

```text
# firewall-cmd --permanent --zone=<active-zone> --add-service=ssh
# firewall-cmd --reload
```

Alternatively, pre-stage the zone's XML configuration before starting firewalld.
Recovery from a lockout requires the EC2 Serial Console or a change to the instance
Security Group.

## 4.1.4 Ensure firewalld active zone target is configured (Automated)

Level: L2

On Amazon Linux 2023, first assign each network interface to the zone (interfaces
managed by systemd-networkd are not assigned to a zone):

```text
# firewall-cmd --permanent --zone={ACTIVE_ZONE} --change-interface={INTERFACE}
```

Run the following command to update an active zone target and write a permanent
firewalld rule:

```text
# firewall-cmd --zone={ACTIVE_ZONE} --set-target={TARGET} --permanent
```

Example:

```text
# firewall-cmd --zone=public --set-target=DROP --permanent
```

Run the following command to reload firewalld so the runtime target matches the
permanent rule:

```text
# firewall-cmd --reload
```

Note: --set-target=default is also acceptable.

## 4.1.5 Ensure firewalld loopback traffic is configured (Manual)

Level: L2

1. Run one of the following commands to add the lo interface to the trusted zone.
If the lo interface is not currently assigned to a zone:

```text
# firewall-cmd --permanent --zone=trusted --add-interface=lo
```

- OR - if the lo interface is currently assigned to a zone:

```text
# firewall-cmd --permanent --zone=trusted --change-interface=lo
```

2. Run the following command to reload firewalld:

```text
# firewall-cmd --reload
```

## 4.1.6 Ensure firewalld loopback source address traffic is configured (Manual)

Level: L2

Add the appropriate rich rules by running the following commands:

```text
# firewall-cmd --permanent --zone={ZONE_NAME} --add-rich-rule='rule family=ipv4 source address="127.0.0.0/8" destination not address="127.0.0.0/8" drop'
# firewall-cmd --permanent --zone={ZONE_NAME} --add-rich-rule='rule family=ipv6 source address="::1" destination not address="::1" drop'
```

Example script:

```text
#!/usr/bin/env bash
{
   while IFS= read -r l_zone; do
      firewall-cmd --permanent --zone="$l_zone" --add-rich-rule='rule family=ipv4 source address="127.0.0.0/8" destination not address="127.0.0.0/8" drop'
      firewall-cmd --permanent --zone="$l_zone" --add-rich-rule='rule family=ipv6 source address="::1" destination not address="::1" drop'
   done < <(firewall-cmd --get-zone-of-interface=lo | xargs)
}
```

Run the following command to load the updated firewalld rules:

```text
# firewall-cmd --reload
```

## 4.1.7 Ensure firewalld services and ports are configured (Manual)

Level: L2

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

## 4.1.8 Ensure firewalld default zone is set to drop (Manual)

Level: L2

Run the following command to set the drop zone as the default:

```text
# firewall-cmd --set-default-zone=drop
```

Run the following command to reload firewalld for the change to take effect:

```text
# firewall-cmd --reload
```

On a cloud or Amazon EC2 instance, before enabling or reloading firewalld with a
restrictive default zone, ensure the SSH management path is permitted in the active
zone, or the session will be terminated and a headless instance may become
unreachable. For example, add the ssh service to the zone first:

```text
# firewall-cmd --permanent --zone=<active-zone> --add-service=ssh
# firewall-cmd --reload
```

Alternatively, pre-stage the zone's XML configuration before starting firewalld.
Recovery from a lockout requires the EC2 Serial Console or a change to the instance
Security Group.

## 4.1.9 Ensure conflicting firewall utilities are not in use with firewalld (Automated)

Level: L2

For any conflicting firewall manager found in the Audit, migrate any required rules into
firewalld first, then disable or remove it.
Stop, disable, and mask a standalone nftables.service:

```text
# systemctl stop nftables.service
# systemctl --now disable nftables.service
# systemctl mask nftables.service
```

Remove the iptables-services package if installed:

```text
# dnf remove iptables-services
```

Remove the ufw package if installed:

```text
# dnf remove ufw
```

Reload firewalld to apply the firewalld-managed ruleset:

```text
# firewall-cmd --reload
```

## 4.1.10 Ensure firewalld logs denied packets (Automated)

Level: L2

Run the following command to enable logging of denied packets (replace all with the
value that meets local site policy):

```text
# firewall-cmd --set-log-denied=all
```

Run the following command to reload firewalld:

```text
# firewall-cmd --reload
```

## 4.1.11 Ensure firewalld blocks ICMP timestamp requests and replies (Automated)

Level: L2

Block the ICMP timestamp message types on each active zone that filters network
traffic (target default). A zone whose target is ACCEPT (such as trusted) or
DROP/REJECT already handles these messages and needs no change.
1. For each such zone, block both message types:

```text
# firewall-cmd --permanent --zone=<ZONE> --add-icmp-block=timestamp-request
# firewall-cmd --permanent --zone=<ZONE> --add-icmp-block=timestamp-reply
```

2. Reload firewalld to apply the change:

```text
# firewall-cmd --reload
```

Example (blocking on the public zone):

```text
# firewall-cmd --permanent --zone=public --add-icmp-block=timestamp-request
# firewall-cmd --permanent --zone=public --add-icmp-block=timestamp-reply
# firewall-cmd --reload
```

## 5.1.1 Ensure access to /etc/ssh/sshd_config is configured (Automated)

Level: L1

Run the following script to set ownership and permissions on
/etc/ssh/sshd_config and files ending in .conf in the
/etc/ssh/sshd_config.d directory:

```text
#!/usr/bin/env bash
{
   chmod u-x,og-rwx /etc/ssh/sshd_config
   chown root:root /etc/ssh/sshd_config
   while IFS= read -r -d $'\0' l_file; do
      if [ -e "$l_file" ]; then
         chmod u-x,og-rwx "$l_file"
         chown root:root "$l_file"
      fi
   done < <(find /etc/ssh/sshd_config.d -type f -print0 2>/dev/null)
}
```

- IF - other locations are listed in an Include statement, the access of the *.conf files
in those locations should also be modified.

## 5.1.2 Ensure access to /etc/ssh/sshd_config.d/ directory is configured (Automated)

Level: L1

Run the following commands to set ownership and mode on
/etc/ssh/sshd_config.d/:

```text
# chown root:root /etc/ssh/sshd_config.d/
# chmod 0700 /etc/ssh/sshd_config.d/
```

Note: If the SSH server reads drop-in files from an additional Include
location, apply the same ownership and mode to each such directory.
No service reload is required: the directory mode does not affect the running sshd
process, only future reads of the directory.

## 5.1.3 Ensure access to SSH private host key files is configured (Automated)

Level: L1

Run the following script to set the owner and restrict permissions on each SSH private
host key file from the running sshd configuration:

```text
#!/usr/bin/env bash
{
   while IFS= read -r l_file; do
      ssh-keygen -lf "$l_file" &>/dev/null || continue
      chown root:root "$l_file"
      chmod u-x,go-rwx "$l_file"
   done < <(sshd -T 2>/dev/null | awk '$1=="hostkey"{print $2}')
}
```

- OR - where host-based authentication requires the ssh_keys group to read the host
keys, set group ownership to ssh_keys with mode 0640 or more restrictive instead:

```text
#!/usr/bin/env bash
{
   while IFS= read -r l_file; do
      ssh-keygen -lf "$l_file" &>/dev/null || continue
      chown root:ssh_keys "$l_file"
      chmod u-x,g-wx,o-rwx "$l_file"
   done < <(sshd -T 2>/dev/null | awk '$1=="hostkey"{print $2}')
}
```

## 5.1.4 Ensure access to SSH public host key files is configured (Automated)

Level: L1

Run the following script to set the owner, group, and restrict permissions on each SSH
public host key file from the running sshd configuration:

```text
#!/usr/bin/env bash
{
   while IFS= read -r l_key; do
      l_file="${l_key}.pub"
      [ -e "$l_file" ] || continue
      chown root:root "$l_file"
      chmod u-x,go-wx "$l_file"
   done < <(sshd -T 2>/dev/null | awk '$1=="hostkey"{print $2}')
}
```

## 5.1.5 Ensure sshd Ciphers are configured (Automated)

Level: L1

The ciphers available to the SSH server are governed by the system-wide crypto policy.
Disable the weak ciphers by configuring the system-wide crypto policy as described in
the "Configure system wide crypto policy" section.
- IF - CVE-2023-48795 (Terrapin) has not been reviewed and addressed, chacha20-
poly1305 should also be disabled through the system-wide crypto policy.
Once the crypto policy has been updated, reload the SSH daemon:

```text
# systemctl reload-or-restart sshd
```

## 5.1.6 Ensure sshd KexAlgorithms is configured (Automated)

Level: L1

The key exchange algorithms available to the SSH server are governed by the system-
wide crypto policy. The weak key exchange algorithms in scope are SHA1-based;
disable them by disabling SHA1 hash and signature support in the system-wide crypto
policy as described in the "Configure system wide crypto policy" section.
Once the crypto policy has been updated, reload the SSH daemon:

```text
# systemctl reload-or-restart sshd
```

## 5.1.7 Ensure sshd MACs are configured (Automated)

Level: L1

The MAC algorithms available to the SSH server are governed by the system-wide
crypto policy. Disable the weak MACs by configuring the system-wide crypto policy as
described in the "Configure system wide crypto policy" section.
- IF - CVE-2023-48795 (Terrapin) has not been reviewed and addressed, the Encrypt-
then-MAC (EtM) MACs should also be disabled through the system-wide crypto policy.
Once the crypto policy has been updated, reload the SSH daemon:

```text
# systemctl reload-or-restart sshd
```

## 5.1.8 Ensure sshd access is configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set one or more of the parameters above any
Include and Match set statements as follows:

```text
AllowUsers <userlist>
AllowGroups <grouplist>
```

Set one or both of these parameters.
Note:
• Be advised that these options are "ANDed" together. If
both AllowUsers and AllowGroups are set, connections
will be limited to the list of users that are also a member of
an allowed group. It is recommended that only one be set
for clarity and ease of administration.
• It is easier to manage an allow list than a deny list: a new
user or group that should be denied can easily be left out of
a deny list.

## 5.1.9 Ensure sshd Banner is configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the Banner parameter above any
Include and Match entries as follows:

```text
Banner /etc/issue.net
```

Edit the file being called by the Banner argument with the appropriate contents
according to your site policy, remove any instances of \m , \r , \s , \v or references to
the OS platform
Example:

```text
# printf '%s\n' "Authorized users only. All activity may be monitored and reported." > "$(sshd -T | awk '$1 == "banner" {print $2}')"
```

## 5.1.10 Ensure sshd ClientAliveInterval and ClientAliveCountMax are configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the ClientAliveInterval and
ClientAliveCountMax parameters above any Include and Match entries
according to site policy.
Example:

```text
ClientAliveInterval 15
ClientAliveCountMax 3
```

## 5.1.11 Ensure sshd DisableForwarding is enabled (Automated)

Level: L2

Edit the /etc/ssh/sshd_config file to set the DisableForwarding parameter to
yes above any Include entry as follows:

```text
DisableForwarding yes
```

## 5.1.12 Ensure sshd GSSAPIAuthentication is disabled (Automated)

Level: L2

Edit the /etc/ssh/sshd_config file to set the GSSAPIAuthentication parameter
to no above any Include and Match entries as follows:

```text
GSSAPIAuthentication no
```

## 5.1.13 Ensure sshd HostbasedAuthentication is disabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the HostbasedAuthentication
parameter to no above any Include and Match entries as follows:

```text
HostbasedAuthentication no
```

## 5.1.14 Ensure sshd IgnoreRhosts is enabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the IgnoreRhosts parameter to yes
above any Include entry as follows:

```text
IgnoreRhosts yes
```

## 5.1.15 Ensure sshd LoginGraceTime is configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the LoginGraceTime parameter to 60
seconds or less above any Include entry as follows:

```text
LoginGraceTime 60
```

## 5.1.16 Ensure sshd LogLevel is configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the LogLevel parameter to VERBOSE or
INFO above any Include and Match entries as follows:

```text
LogLevel VERBOSE
```

- OR -

```text
LogLevel INFO
```

## 5.1.17 Ensure sshd MaxAuthTries is configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the MaxAuthTries parameter to 4 or
less above any Include and Match entries as follows:

```text
MaxAuthTries 4
```

## 5.1.18 Ensure sshd MaxStartups is configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the MaxStartups parameter to
10:30:60 or more restrictive above any Include entries as follows:

```text
MaxStartups 10:30:60
```

## 5.1.19 Ensure sshd MaxSessions is configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the MaxSessions parameter to 10 or
less above any Include and Match entries as follows:

```text
MaxSessions 10
```

## 5.1.20 Ensure sshd PermitEmptyPasswords is disabled (Automated)

Level: L1

Edit /etc/ssh/sshd_config and set the PermitEmptyPasswords parameter to no
above any Include and Match entries as follows:

```text
PermitEmptyPasswords no
```

The SSH daemon must be restarted for the changes to take effect. To restart the SSH
daemon, run the following command:

```text
# systemctl reload-or-restart sshd.service
```

## 5.1.21 Ensure sshd PermitRootLogin is disabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the PermitRootLogin parameter to no
above any Include and Match entries as follows:

```text
PermitRootLogin no
```

## 5.1.22 Ensure sshd PermitUserEnvironment is disabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the PermitUserEnvironment
parameter to no above any Include entries as follows:

```text
PermitUserEnvironment no
```

## 5.1.23 Ensure sshd UsePAM is enabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the UsePAM parameter to yes above any
Include entries as follows:

```text
UsePAM yes
```

## 5.2.1 Ensure sudo is installed (Automated)

Level: L1

Run the following command to install sudo:

```text
# dnf install sudo
```

## 5.2.2 Ensure access on sudoers configuration files is configured (Automated)

Level: L1

Set the owner, group, and permissions on the sudoers files so that only root can read or
modify them:

```text
# chown root:root /etc/sudoers
# chmod u-wx,g-wx,o-rwx /etc/sudoers
# find /etc/sudoers.d/ -type f -exec chown root:root {} +
# find /etc/sudoers.d/ -type f -exec chmod u-wx,g-wx,o-rwx {} +
```

Modify sudoers content only with visudo.

## 5.2.3 Ensure access on the /etc/sudoers.d directory is configured (Automated)

Level: L1

Set the owner, group, and permissions on the directory so that only root can add,
remove, or list drop-in policy files:

```text
# chown root:root /etc/sudoers.d
# chmod g-w,o-rwx /etc/sudoers.d
```

## 5.2.4 Ensure sudo commands use pty (Automated)

Level: L1

Edit the file /etc/sudoers with visudo and any files in /etc/sudoers.d/ with
visudo -f \<PATH TO FILE\> and remove any occurrence of !use_pty.
To make the setting explicit (required on sudo releases earlier than 1.9.14), add the
following line to /etc/sudoers or a file in /etc/sudoers.d/:

```text
Defaults use_pty
```

Because sudo applies the last matching Defaults definition, place this setting so that
no later-parsed file in /etc/sudoers.d overrides it; see this section's overview for
how the sudoers files combine.
Note:
• sudo will read each file in /etc/sudoers.d, skipping file
names that end in ~ or contain a . character to avoid
causing problems with package manager or editor
temporary/backup files.
• Files are parsed in sorted lexical order. That is,
/etc/sudoers.d/01_first will be parsed before
/etc/sudoers.d/10_second.
• Be aware that because the sorting is lexical, not numeric,
/etc/sudoers.d/1_whoops would be loaded after
/etc/sudoers.d/10_second.
• Using a consistent number of leading zeroes in the file
names can be used to avoid such problems.

## 5.2.5 Ensure sudo log file exists (Automated)

Level: L1

Edit the file /etc/sudoers or a file in /etc/sudoers.d/ with visudo -f \<PATH
TO FILE\> and add the following line:

```text
Defaults logfile="<PATH TO CUSTOM LOG FILE>"
```

Example:

```text
Defaults logfile="/var/log/sudo.log"
```

Because sudo applies the last matching Defaults definition, place this setting so that
no later-parsed file in /etc/sudoers.d overrides it; see this section's overview for
how the sudoers files combine.
Note:
• sudo will read each file in /etc/sudoers.d, skipping file
names that end in ~ or contain a . character to avoid
causing problems with package manager or editor
temporary/backup files.
• Files are parsed in sorted lexical order. That is,
/etc/sudoers.d/01_first will be parsed before
/etc/sudoers.d/10_second.
• Be aware that because the sorting is lexical, not numeric,
/etc/sudoers.d/1_whoops would be loaded after
/etc/sudoers.d/10_second.
• Using a consistent number of leading zeroes in the file
names can be used to avoid such problems.

## 5.2.6 Ensure users must provide password for escalation (Automated)

Level: L2

Based on the outcome of the audit procedure, use visudo -f \<PATH TO FILE\> to
edit the relevant sudoers file.
Note: Before removing a NOPASSWD entry, ensure the affected account has a
password or another authentication method that sudo can use. On Amazon
EC2, cloud-init grants ec2-user NOPASSWD:ALL in /etc/sudoers.d/90-
cloud-init-users, and ec2-user normally has no password (it logs in
with an SSH key).
Remove any line with occurrences of NOPASSWD tags in the file.
Because sudo applies the last matching Defaults (and per-rule) definition, ensure no
later-parsed file in /etc/sudoers.d re-introduces a NOPASSWD tag; see this section's
overview for how the sudoers files combine.

## 5.2.7 Ensure re-authentication for privilege escalation is not disabled globally (Automated)

Level: L1

Configure the operating system to require users to reauthenticate for privilege
escalation.
Based on the outcome of the audit procedure, use visudo -f \<PATH TO FILE\> to
edit the relevant sudoers file.
Remove any occurrences of !authenticate tags in the file(s).
Because sudo applies the last matching definition, ensure no later-parsed file in
/etc/sudoers.d re-introduces an !authenticate tag; see this section's overview
for how the sudoers files combine.

## 5.2.8 Ensure sudo pwfeedback is configured (Automated)

Level: L1

Ensure sudo does not display feedback while the password is typed. Edit the
appropriate sudoers file with visudo and remove any line that enables pwfeedback, or
explicitly disable it:

```text
# visudo
```

Add or correct the line:

```text
Defaults !pwfeedback
```

## 5.2.9 Ensure sudo visiblepw is configured (Automated)

Level: L1

Ensure sudo will not prompt for a password on a terminal where it would be displayed.
Edit the appropriate sudoers file with visudo and remove any line that enables
visiblepw, or explicitly disable it:

```text
# visudo
```

Add or correct the line:

```text
Defaults !visiblepw
```

## 5.2.10 Ensure sudo timestamp_timeout is configured (Automated)

Level: L1

Edit the file listed in the audit section with visudo -f \<PATH TO FILE\> and modify
the entry timestamp_timeout= to 15 minutes or less as per your site policy. The
value is in minutes. This particular entry may appear on its own, or on the same line as
env_reset. See the following two examples:
Example 1:

```text
Defaults    env_reset, timestamp_timeout=15
```

Example 2:

```text
Defaults    timestamp_timeout=15
Defaults    env_reset
```

Because sudo applies the last matching Defaults definition, place this setting so that
no later-parsed file in /etc/sudoers.d overrides it with a larger value; see this
section's overview for how the sudoers files combine.

## 5.2.11 Ensure sudo timestamp_type is configured (Automated)

Level: L1

Ensure the sudo authentication timestamp is scoped to the terminal rather than shared
globally. Edit the appropriate sudoers file with visudo and remove any Defaults
timestamp_type=global, or set a non-global value:

```text
# visudo
Defaults timestamp_type=tty
```

## 5.2.12 Ensure access to the su command is restricted (Automated)

Level: L1

Create an empty group that will be specified for use of the su command. The group
should be named according to site policy.
Example:

```text
# groupadd sugroup
```

Add the following line to the /etc/pam.d/su file, specifying the empty group:

```text
auth required pam_wheel.so use_uid group=sugroup
```

## 5.3.1.1 Ensure latest version of pam is installed (Automated)

Level: L1

Run the following command to install or update pam to the latest version:

```text
# dnf install pam
```

## 5.3.1.2 Ensure latest version of authselect is installed (Automated)

Level: L1

Run the following command to install or update authselect to the latest version:

```text
# dnf install authselect
```

## 5.3.1.3 Ensure latest version of libpwquality is installed (Automated)

Level: L1

Run the following command to install or update libpwquality to the latest version:

```text
# dnf install libpwquality
```

## 5.3.2.1 Ensure PAM is managed by an active authselect profile (Automated)

Level: L1

Configure the system to manage PAM through an authselect profile.
On Amazon Linux 2023, install authselect first:

```text
# dnf install authselect
```

Create a custom profile based on the minimal profile (local users), select it with the
features used by this Benchmark, and apply it:

```text
# authselect create-profile custom-profile -b minimal
# authselect select custom/custom-profile with-faillock without-nullok --force
# authselect apply-changes
```

--force is required on a system not previously managed by authselect. authselect
stores a backup of the files it replaces in /var/lib/authselect/backups/.
Note: On a system that authenticates through SSSD (for example, a host
joined to an IdM or Active Directory domain), use the sssd profile as the
base instead of minimal. A custom profile is required because
pam_pwhistory is added to the profile templates; authselect 1.2.5 does not
provide it as a feature.
If authselect check reports the configuration is not valid, restore a valid
configuration as described in the section overview.

## 5.3.2.2 Ensure pam_faillock module is enabled (Automated)

Level: L1

On a system already managed by an authselect profile, run the following commands to
enable the faillock feature and apply the changes:

```text
# authselect enable-feature with-faillock
# authselect apply-changes
```

authselect regenerates /etc/pam.d/system-auth and /etc/pam.d/password-
auth with the pam_faillock.so lines.
If the system is not yet managed by authselect, or authselect check reports the
configuration is not valid, first establish or restore the profile as described in the section
overview, then run the commands above.

## 5.3.2.3 Ensure pam_pwquality module is enabled (Automated)

Level: L1

pam_pwquality is part of the default authselect profiles, so a system using a default
profile already provides it.
On a system already managed by an authselect profile, ensure the active profile
includes pam_pwquality:
• The default profiles include it; no change is required.
• If a custom profile has removed it, add the following line to the custom profile's
system-auth and password-auth templates in
/etc/authselect/custom/\<profile\>/:

```text
password    requisite    pam_pwquality.so
```

Then apply the configuration:

```text
# authselect apply-changes
```

If the system is not yet managed by authselect, or authselect check reports the
configuration is not valid, first establish or restore the profile as described in the section
overview.
Note: pam_pwquality is a base-profile module; there is no with-
pwquality feature to enable (unlike with-faillock).

## 5.3.2.4 Ensure pam_pwhistory module is enabled (Automated)

Level: L1

authselect 1.2.5, shipped with Amazon Linux 2023, has no with-pwhistory feature
(authselect enable-feature with-pwhistory fails with Unknown profile
feature), so pam_pwhistory.so is added to the active custom profile.
On a system using a custom authselect profile, add the following line to the password
stack of the profile's system-auth and password-auth templates in
/etc/authselect/custom/\<profile\>/, directly after the pam_pwquality.so
line:

```text
password    requisite    pam_pwhistory.so remember=24 enforce_for_root use_authtok
```

Example:

```text
#!/usr/bin/env bash
{
   l_profile="$(head -1 /etc/authselect/authselect.conf | grep 'custom/')"
   for l_pam_file in system-auth password-auth; do
      l_file="/etc/authselect/$l_profile/$l_pam_file"
      grep -Pq -- '^\h*password\h+(requisite|required)\h+pam_pwhistory\.so\b' "$l_file" || \
         sed -ri '/^\s*password\s+requisite\s+pam_pwquality\.so/a password requisite    pam_pwhistory.so remember=24 enforce_for_root use_authtok' "$l_file"
   done
   authselect apply-changes
}
```

authselect regenerates /etc/pam.d/system-auth and /etc/pam.d/password-
auth with the pam_pwhistory.so line.
If the system is not yet managed by a custom authselect profile, or authselect
check reports the configuration is not valid, first establish or restore the profile as
described in the section overview, then add the line as above.

## 5.3.2.5 Ensure pam_unix module is enabled (Automated)

Level: L1

pam_unix is part of the default authselect profiles, so a system using a default profile
already provides it.
On a system already managed by an authselect profile, ensure the active profile
includes pam_unix:
• The default profiles include it; no change is required.
• If a custom profile has removed it, restore its auth, account, password, and
session pam_unix.so entries to the custom profile's system-auth and
password-auth templates in /etc/authselect/custom/\<profile\>/
(copy them from the corresponding default profile under
/usr/share/authselect/default/\<profile\>/).
Then apply the configuration:

```text
# authselect apply-changes
```

If the system is not yet managed by authselect, or authselect check reports the
configuration is not valid, first establish or restore the profile as described in the section
overview.
Note: pam_unix is a base-profile module; there is no with-unix feature to
enable (unlike with-faillock).

## 5.3.3.1.1 Ensure password failed attempts lockout is configured (Automated)

Level: L1

Create or edit the following line in /etc/security/faillock.conf setting the deny
option to 5 or less:

```text
deny = 5
```

Run the following script to remove the deny argument from the pam_faillock.so
module in the PAM files:

```text
#!/usr/bin/env bash
{
   for l_pam_file in system-auth password-auth; do
     l_authselect_file="/etc/authselect/$(head -1 /etc/authselect/authselect.conf | grep 'custom/')/$l_pam_file"
     sed -ri 's/(^\s*auth\s+(requisite|required|sufficient)\s+pam_faillock\.so.*)(\s+deny\s*=\s*\S+)(.*$)/\1\4/' "$l_authselect_file"
   done
   authselect apply-changes
}
```

## 5.3.3.1.2 Ensure password unlock time is configured (Automated)

Level: L1

Set password unlock time to conform to site policy. unlock_time should be 0 (never),
or 900 seconds or greater.
Edit /etc/security/faillock.conf and update or add the following line:

```text
unlock_time = 900
```

Run the following script to remove the unlock_time argument from the
pam_faillock.so module in the PAM files:

```text
#!/usr/bin/env bash
{
   for l_pam_file in system-auth password-auth; do
     l_authselect_file="/etc/authselect/$(head -1 /etc/authselect/authselect.conf | grep 'custom/')/$l_pam_file"
     sed -ri 's/(^\s*auth\s+(requisite|required|sufficient)\s+pam_faillock\.so.*)(\s+unlock_time\s*=\s*\S+)(.*$)/\1\4/' "$l_authselect_file"
   done
   authselect apply-changes
}
```

## 5.3.3.1.3 Ensure password failed attempts lockout includes root account (Automated)

Level: L2

Edit /etc/security/faillock.conf:
• Remove or update any line containing root_unlock_time, - OR - set it to a
value of 60 or more
• Update or add the following line:

```text
even_deny_root
```

Run the following script to remove the even_deny_root and root_unlock_time
arguments from the pam_faillock.so module in the PAM files:

```text
#!/usr/bin/env bash
{
   for l_pam_file in system-auth password-auth; do
     l_authselect_file="/etc/authselect/$(head -1 /etc/authselect/authselect.conf | grep 'custom/')/$l_pam_file"
     sed -ri 's/(^\s*auth\s+(.*)\s+pam_faillock\.so.*)(\s+even_deny_root)(.*$)/\1\4/' "$l_authselect_file"
     sed -ri 's/(^\s*auth\s+(.*)\s+pam_faillock\.so.*)(\s+root_unlock_time\s*=\s*\S+)(.*$)/\1\4/' "$l_authselect_file"
   done
   authselect apply-changes
}
```

## 5.3.3.2.1 Ensure password number of changed characters is configured (Automated)

Level: L1

Create or modify a file ending in .conf in the
/etc/security/pwquality.conf.d/ directory or the file
/etc/security/pwquality.conf and add or modify the following line to set difok
to 2 or more. Ensure setting conforms to local site policy:

```text
difok = 2
```

Example:

```text
# sed -ri 's/^\s*difok\s*=/# &/' /etc/security/pwquality.conf
# printf '%s\n' "" "difok = 2" >> /etc/security/pwquality.conf.d/50-pwdifok.conf
```

Run the following script to remove setting difok on the pam_pwquality.so module
in the PAM files:

```text
#!/usr/bin/env bash
{
   for l_pam_file in system-auth password-auth; do
     l_authselect_file="/etc/authselect/$(head -1 /etc/authselect/authselect.conf | grep 'custom/')/$l_pam_file"
     sed -ri 's/(^\s*password\s+(requisite|required|sufficient)\s+pam_pwquality\.so.*)(\s+difok\s*=\s*\S+)(.*$)/\1\4/' "$l_authselect_file"
   done
   authselect apply-changes
}
```

## 5.3.3.2.2 Ensure password length is configured (Automated)

Level: L1

Create or modify a file ending in .conf in the
/etc/security/pwquality.conf.d/ directory or the file
/etc/security/pwquality.conf and add or modify the following line to set
password length of 14 or more characters. Ensure that password length conforms to
local site policy.
Example:

```text
# sed -ri 's/^\s*minlen\s*=/# &/' /etc/security/pwquality.conf
# printf '%s\n' "" "minlen = 14" >> /etc/security/pwquality.conf.d/50-pwlength.conf
```

Run the following script to remove setting minlen on the pam_pwquality.so module
in the PAM files:

```text
#!/usr/bin/env bash
{
   for l_pam_file in system-auth password-auth; do
     l_authselect_file="/etc/authselect/$(head -1 /etc/authselect/authselect.conf | grep 'custom/')/$l_pam_file"
     sed -ri 's/(^\s*password\s+(requisite|required|sufficient)\s+pam_pwquality\.so.*)(\s+minlen\s*=\s*[0-9]+)(.*$)/\1\4/' "$l_authselect_file"
   done
   authselect apply-changes
}
```

## 5.3.3.2.3 Ensure password complexity is configured (Manual)

Level: L1

Create or modify a file ending in .conf in the
/etc/security/pwquality.conf.d/ directory or the file
/etc/security/pwquality.conf and add or modify the following line to set:
• minclass = 4
- AND/OR -
• dcredit = -_N_
• ucredit = -_N_
• ocredit = -_N_
• lcredit = -_N_
Example:

```text
# sed -ri 's/^\s*minclass\s*=/# &/' /etc/security/pwquality.conf
# printf '\n%s' "minclass = 4" >> /etc/security/pwquality.conf.d/50-pwcomplexity.conf
```

- AND/OR -

```text
# sed -ri 's/^\s*[dulo]credit\s*=/# &/' /etc/security/pwquality.conf
# printf '%s\n' "" "dcredit = -1" "ucredit = -1" "ocredit = -1" "lcredit = -1" > /etc/security/pwquality.conf.d/50-pwcomplexity.conf
```

Run the following script to remove setting minclass, dcredit, ucredit, lcredit,
and ocredit on the pam_pwquality.so module in the PAM files:

```text
#!/usr/bin/env bash
{
   for l_pam_file in system-auth password-auth; do
     l_authselect_file="/etc/authselect/$(head -1 /etc/authselect/authselect.conf | grep 'custom/')/$l_pam_file"
     sed -ri 's/(^\s*password\s+(requisite|required|sufficient)\s+pam_pwquality\.so.*)(\s+minclass\s*=\s*\S+)(.*$)/\1\4/' "$l_authselect_file"
     sed -ri 's/(^\s*password\s+(requisite|required|sufficient)\s+pam_pwquality\.so.*)(\s+dcredit\s*=\s*\S+)(.*$)/\1\4/' "$l_authselect_file"
     sed -ri 's/(^\s*password\s+(requisite|required|sufficient)\s+pam_pwquality\.so.*)(\s+ucredit\s*=\s*\S+)(.*$)/\1\4/' "$l_authselect_file"
     sed -ri 's/(^\s*password\s+(requisite|required|sufficient)\s+pam_pwquality\.so.*)(\s+lcredit\s*=\s*\S+)(.*$)/\1\4/' "$l_authselect_file"
     sed -ri 's/(^\s*password\s+(requisite|required|sufficient)\s+pam_pwquality\.so.*)(\s+ocredit\s*=\s*\S+)(.*$)/\1\4/' "$l_authselect_file"
   done
   authselect apply-changes
}
```

Note: CIS password complexity requirements may differ from those
mandated by local site policy or other frameworks; where they conflict,
adherence to site-specific policy is imperative.

## 5.3.3.2.4 Ensure password same consecutive characters is configured (Automated)

Level: L1

Create or modify a file ending in .conf in the
/etc/security/pwquality.conf.d/ directory or the file
/etc/security/pwquality.conf and add or modify the following line to set
maxrepeat to 3 or less and not 0. Ensure setting conforms to local site policy:
Example:

```text
# sed -ri 's/^\s*maxrepeat\s*=/# &/' /etc/security/pwquality.conf
# printf '%s\n' "" "maxrepeat = 3" >> /etc/security/pwquality.conf.d/50-pwrepeat.conf
```

Run the following script to remove setting maxrepeat on the pam_pwquality.so
module in the PAM files:

```text
#!/usr/bin/env bash
{
   for l_pam_file in system-auth password-auth; do
     l_authselect_file="/etc/authselect/$(head -1 /etc/authselect/authselect.conf | grep 'custom/')/$l_pam_file"
     sed -ri 's/(^\s*password\s+(requisite|required|sufficient)\s+pam_pwquality\.so.*)(\s+maxrepeat\s*=\s*\S+)(.*$)/\1\4/' "$l_authselect_file"
   done
   authselect apply-changes
}
```

## 5.3.3.2.5 Ensure password maximum sequential characters is configured (Automated)

Level: L1

Create or modify a file ending in .conf in the
/etc/security/pwquality.conf.d/ directory or the file
/etc/security/pwquality.conf and add or modify the following line to set
maxsequence to 3 or less and not 0. Ensure setting conforms to local site policy:
Example:

```text
# sed -ri 's/^\s*maxsequence\s*=/# &/' /etc/security/pwquality.conf
# printf '%s\n' "" "maxsequence = 3" >> /etc/security/pwquality.conf.d/50-pwmaxsequence.conf
```

Run the following script to remove setting maxsequence on the pam_pwquality.so
module in the PAM files:

```text
#!/usr/bin/env bash
{
   for l_pam_file in system-auth password-auth; do
     l_authselect_file="/etc/authselect/$(head -1 /etc/authselect/authselect.conf | grep 'custom/')/$l_pam_file"
     sed -ri 's/(^\s*password\s+(requisite|required|sufficient)\s+pam_pwquality\.so.*)(\s+maxsequence\s*=\s*\S+)(.*$)/\1\4/' "$l_authselect_file"
   done
   authselect apply-changes
}
```

## 5.3.3.2.6 Ensure password dictionary check is enabled (Automated)

Level: L1

Edit any file ending in .conf in the /etc/security/pwquality.conf.d/ directory
and/or the file /etc/security/pwquality.conf and comment out or remove any
instance of dictcheck = 0:
Example:

```text
# sed -ri 's/^\s*dictcheck\s*=/# &/' /etc/security/pwquality.conf /etc/security/pwquality.conf.d/*.conf
```

Run the following script to remove setting dictcheck on the pam_pwquality.so
module in the PAM files:

```text
#!/usr/bin/env bash
{
   for l_pam_file in system-auth password-auth; do
     l_authselect_file="/etc/authselect/$(head -1 /etc/authselect/authselect.conf | grep 'custom/')/$l_pam_file"
     sed -ri 's/(^\s*password\s+(requisite|required|sufficient)\s+pam_pwquality\.so.*)(\s+dictcheck\s*=\s*\S+)(.*$)/\1\4/' "$l_authselect_file"
   done
   authselect apply-changes
}
```

## 5.3.3.2.7 Ensure password quality is enforced for the root user (Automated)

Level: L1

Edit or add the following line in a *.conf file in
/etc/security/pwquality.conf.d or in /etc/security/pwquality.conf:
Example:

```text
# printf '%s\n' "" "enforce_for_root" >> /etc/security/pwquality.conf.d/50-pwroot.conf
```

## 5.3.3.3.1 Ensure password history remember is configured (Automated)

Level: L1

Edit the pam_pwhistory.so line in the password stack of the active custom profile's
system-auth and password-auth templates in
/etc/authselect/custom/\<profile\>/ so that it includes remember=24 or more:

```text
password    requisite    pam_pwhistory.so remember=24 enforce_for_root use_authtok
```

Run the following script to set remember=24 on the pam_pwhistory.so line in the
active custom profile and apply the change:

```text
#!/usr/bin/env bash
{
   l_profile="$(head -1 /etc/authselect/authselect.conf | grep 'custom/')"
   for l_pam_file in system-auth password-auth; do
      sed -ri '/pam_pwhistory\.so/ { s/\s+remember=\S+//; s/(pam_pwhistory\.so)/\1 remember=24/ }' "/etc/authselect/$l_profile/$l_pam_file"
   done
   authselect apply-changes
}
```

If the pam_pwhistory.so line is not present, add it as described in the
recommendation to ensure the pam_pwhistory module is enabled.

## 5.3.3.3.2 Ensure password history is enforced for the root user (Automated)

Level: L1

Edit the pam_pwhistory.so line in the password stack of the active custom profile's
system-auth and password-auth templates in
/etc/authselect/custom/\<profile\>/ so that it includes enforce_for_root:

```text
password    requisite    pam_pwhistory.so remember=24 enforce_for_root use_authtok
```

Run the following script to add enforce_for_root to the pam_pwhistory.so line in
the active custom profile and apply the change:

```text
#!/usr/bin/env bash
{
   l_profile="$(head -1 /etc/authselect/authselect.conf | grep 'custom/')"
   for l_pam_file in system-auth password-auth; do
      sed -ri '/pam_pwhistory\.so/ { /enforce_for_root/! s/(pam_pwhistory\.so)/\1 enforce_for_root/ }' "/etc/authselect/$l_profile/$l_pam_file"
   done
   authselect apply-changes
}
```

If the pam_pwhistory.so line is not present, add it as described in the
recommendation to ensure the pam_pwhistory module is enabled.

## 5.3.3.3.3 Ensure pam_pwhistory includes use_authtok (Automated)

Level: L1

On an authselect-managed system, use_authtok is a module-line argument and must
be present on the pam_pwhistory.so line in the active profile's password stack. Set it
in the active custom profile's templates so that it persists across authselect apply-
changes.
Edit the active custom profile's system-auth and password-auth templates under
/etc/authselect/custom/\<profile\>/ so that the pam_pwhistory.so line in
the password stack includes use_authtok:

```text
password    requisite    pam_pwhistory.so    use_authtok
```

Apply the changes to regenerate the PAM configuration:

```text
# authselect apply-changes
```

Note: If the system is not yet using a custom authselect profile, first create
one from the active base profile and select it, then edit its templates as above
and apply:

```text
# authselect create-profile <profile> -b <current-base>
# authselect select custom/<profile> <features>
```

See the section overview for the authselect profile mechanics.

## 5.3.3.4.1 Ensure pam_unix does not include nullok (Automated)

Level: L1

without-nullok is provided as an authselect feature, so it is enabled on the active
profile directly and does not require a custom profile (see the section overview for the
authselect profile model).
Enable the feature on the active profile:

```text
# authselect enable-feature without-nullok
```

Apply the change so that /etc/pam.d/system-auth and /etc/pam.d/password-
auth are regenerated without the nullok argument:

```text
# authselect apply-changes
```

## 5.3.3.4.2 Ensure pam_unix does not include remember (Automated)

Level: L1

The pam_unix arguments are set on the pam_unix.so module lines in the active
authselect profile; editing /etc/pam.d/system-auth or /etc/pam.d/password-
auth directly is not durable, because authselect regenerates those files (see the
section overview for the authselect profile model).
Remove the remember argument so password history is handled by pam_pwhistory
rather than pam_unix:
1. Ensure the system is using a custom authselect profile. If it is still on a stock
profile, create and select one first, as described in the section overview.
2. On the pam_unix.so lines in the active custom profile templates
(/etc/authselect/custom/\<profile\>/system-auth and
/etc/authselect/custom/\<profile\>/password-auth), remove any
remember=N argument. A compliant line reads:

```text
password    sufficient    pam_unix.so yescrypt shadow use_authtok
```

3. Apply the change so that /etc/pam.d/system-auth and
/etc/pam.d/password-auth are regenerated without the remember
argument:

```text
# authselect apply-changes
```

## 5.3.3.4.3 Ensure pam_unix includes a strong password hashing algorithm (Automated)

Level: L1

The pam_unix arguments are configured through the active authselect profile so that
the change is durable; editing /etc/pam.d/system-auth or
/etc/pam.d/password-auth directly is not durable, because authselect regenerates
those files (see the section overview for the authselect profile model).
Set yescrypt, the recommended algorithm (the authselect minimal profile sets it):
1. Ensure the system is using a custom authselect profile. If it is still on a stock
profile, create and select one first, as described in the section overview.
2. On the pam_unix.so line in the password stack of the active custom profile
templates (/etc/authselect/custom/\<profile\>/system-auth and
/etc/authselect/custom/\<profile\>/password-auth), ensure the
hashing algorithm is set to yescrypt and remove any other algorithm such as
md5, sha256, bigcrypt, or blowfish. A compliant line reads:

```text
password    sufficient    pam_unix.so yescrypt shadow use_authtok
```

3. Apply the change so that /etc/pam.d/system-auth and
/etc/pam.d/password-auth are regenerated with the strong hashing
algorithm:

```text
# authselect apply-changes
```

Note: The hashing algorithm applies to passwords set after the change;
existing password hashes remain in place until each account's password is
next changed.
Systems with a FIPS 140 requirement:
yescrypt is not a FIPS-approved algorithm and must not be used where FIPS
compliance is mandated. Use sha512 instead, which is also a strong algorithm, by
specifying sha512 in place of yescrypt in step 2 and then applying the change. Such
environments additionally enable system-wide FIPS mode, which aligns the system
crypto policy with the FIPS-approved algorithm:

```text
# fips-mode-setup --enable
```

## 5.3.3.4.4 Ensure pam_unix includes use_authtok (Automated)

Level: L1

The pam_unix arguments are set on the pam_unix.so module lines in the active
authselect profile; editing /etc/pam.d/system-auth or /etc/pam.d/password-
auth directly is not durable, because authselect regenerates those files (see the
section overview for the authselect profile model).
Add the use_authtok argument so pam_unix uses the password already validated by
the preceding modules:
1. Ensure the system is using a custom authselect profile. If it is still on a stock
profile, create and select one first, as described in the section overview.
2. On the pam_unix.so line in the password stack of the active custom profile
templates (/etc/authselect/custom/\<profile\>/system-auth and
/etc/authselect/custom/\<profile\>/password-auth), add
use_authtok. A compliant line reads:

```text
password    sufficient    pam_unix.so yescrypt shadow use_authtok
```

3. Apply the change so that /etc/pam.d/system-auth and
/etc/pam.d/password-auth are regenerated with the use_authtok argument:

```text
# authselect apply-changes
```

## 5.4.1.1 Ensure password expiration is configured (Automated)

Level: L1

Edit /etc/login.defs and set PASS_MAX_DAYS to a value greater than 0 and no
greater than 365 that follows local site policy:
Example:

```text
PASS_MAX_DAYS 365
```

Run the following command to modify user parameters for all users with a password set
to a maximum age no greater than 365 or less than 1 that follows local site policy:

```text
# chage --maxdays <N> <user>
```

Example:

```text
# awk -F: '($2~/^\$.+\$/) {if($5 > 365 || $5 < 1)system ("chage --maxdays 365 " $1)}' /etc/shadow
```

Warning: If a password has been set at system install or kickstart, the last
change date field is not set. In this case, setting PASS_MAX_DAYS will
immediately expire the password. One possible solution is to populate the
last change date field through a command like chage -d "$(date
+%Y-%m-%d)" root.

## 5.4.1.2 Ensure minimum password days is configured (Manual)

Level: L2

Edit /etc/login.defs and set PASS_MIN_DAYS to a value greater than 0 that
follows local site policy:
Example:

```text
PASS_MIN_DAYS 1
```

Run the following command to modify user parameters for all users with a password set
to a minimum days greater than zero that follows local site policy:

```text
# chage --mindays <N> <user>
```

Example:

```text
# awk -F: '($2~/^\$.+\$/) {if($4 < 1)system ("chage --mindays 1 " $1)}' /etc/shadow
```

## 5.4.1.3 Ensure password expiration warning days is configured (Automated)

Level: L1

Edit /etc/login.defs and set PASS_WARN_AGE to a value of 7 or more that follows
local site policy:
Example:

```text
PASS_WARN_AGE 7
```

Run the following command to modify user parameters for all users with a password set
to a minimum warning to 7 or more days that follows local site policy:

```text
# chage --warndays <N> <user>
```

Example:

```text
# awk -F: '($2~/^\$.+\$/) {if($6 < 7)system ("chage --warndays 7 " $1)}' /etc/shadow
```

## 5.4.1.4 Ensure strong password hashing algorithm is configured (Automated)

Level: L1

Edit /etc/login.defs and set the ENCRYPT_METHOD to SHA512 or YESCRYPT:

```text
ENCRYPT_METHOD <HASHING_ALGORITHM>
```

Example:

```text
ENCRYPT_METHOD SHA512
```

Note:
• This only affects local group passwords created after
updating the file to use sha512 or yescrypt.
• If it is determined that the password algorithm being used is
not sha512 or yescrypt, once it is changed, it is
recommended that all group passwords be updated to use
the stronger hashing algorithm.
• It is recommended that the chosen hashing algorithm is
consistent across /etc/login.defs and the PAM
configuration.

## 5.4.1.5 Ensure inactive password lock is configured (Automated)

Level: L1

Run the following command to set the default password inactivity period to 45 days or
less that meets local site policy:

```text
# useradd -D -f <N>
```

Example:

```text
# useradd -D -f 45
```

Run the following command to modify user parameters for all users with a password set
to an inactive age of 45 days or less that follows local site policy:

```text
# chage --inactive <N> <user>
```

Example:

```text
# awk -F: '($2~/^\$.+\$/) {if($7 > 45 || $7 < 0)system ("chage --inactive 45 " $1)}' /etc/shadow
```

## 5.4.1.6 Ensure all users last password change date is in the past (Automated)

Level: L1

Investigate any users with a password change date in the future and correct them.
Locking the account, expiring the password, or resetting the password manually may be
appropriate.
Examples:
Reset the last change date to today for a single user:

```text
# chage -d "$(date +%Y-%m-%d)" <user>
```

Force a password change at next login (recommended companion):

```text
# chage -d 0 <user>
```

## 5.4.2.1 Ensure root is the only UID 0 account (Automated)

Level: L1

1. Run the following command to reassign any account other than root that has UID
0 to a new, unused UID (and update ownership of that account's files):

```text
# usermod -u <NEW_UID> <username>
```

Example:

```text
# usermod -u 1234 bsmith
```

2. If the root account's UID is not 0, run the following command to reset it:

```text
# usermod -u 0 root
```

## 5.4.2.2 Ensure root is the only GID 0 account (Automated)

Level: L1

Run the following command to reassign any account other than root that has primary
GID 0 to an appropriate group:

```text
# usermod -g <NEW_GID> <username>
```

Example:

```text
# usermod -g 100 bsmith
```

If the root account's primary GID is not 0, run the following command to reset it:

```text
# usermod -g 0 root
```

## 5.4.2.3 Ensure group root is the only GID 0 group (Automated)

Level: L1

Run the following command to reassign any group other than root that has GID 0 to an
unused GID:

```text
# groupmod -g <NEW_GID> <groupname>
```

Example:

```text
# groupmod -g 200 legacyadmins
```

If the root group's GID is not 0, run the following command to reset it:

```text
# groupmod -g 0 root
```

## 5.4.2.4 Ensure root account access is controlled (Automated)

Level: L1

Run the following command to set a password for the root user:

```text
# passwd root
```

- OR -
Run the following command to lock the root user account:

```text
# usermod -L root
```

## 5.4.2.5 Ensure root path integrity (Automated)

Level: L1

For each non-compliant item identified by the audit, correct root's PATH as follows.
Edit the shell initialization file that sets root's PATH (for example
/root/.bash_profile, /root/.bashrc, or the relevant file under
/etc/profile.d/) and remove any current-working-directory (.) entry, any empty
entry (::), and any trailing colon (:).
For each directory in root's PATH that is not owned by root, run the following command
to set its owner to root:

```text
# chown root <directory>
```

For each directory in root's PATH that is writable by group or other, run the following
command to remove those permissions so the mode is 0755 or more restrictive:

```text
# chmod 0755 <directory>
```

For each PATH entry that does not exist and could be created by a user other than root,
either remove it from root's PATH, or correct the ownership and mode of the directory
above it that the audit names (owned by root, mode 0755 or more restrictive), or run the
following command to create the entry with root ownership and an appropriate mode:

```text
# mkdir -p <directory> && chown root <directory> && chmod 0755 <directory>
```

After making these changes, re-run the audit to confirm root's PATH contains only root-
owned directories that are not writable by group or other, and entries that do not exist
only where no user other than root could create them, with no empty, trailing, or .
entries.

## 5.4.2.6 Ensure root user umask is configured (Automated)

Level: L1

Add the following line at the end of /root/.bashrc (after the line that sources
/etc/bashrc), or modify an existing umask line there, to set root's umask to 0027 or
more restrictive. /root/.bash_profile sources /root/.bashrc, so the setting
applies to both login and non-login root shells:

```text
umask 027
```

After making the change, verify that root's effective login umask resolves to 0027 or
more restrictive, since a umask set in a system-wide location (for example
/etc/profile, /etc/bashrc or a file under /etc/profile.d/) can override the
value set in root's shell initialization files. On Amazon Linux 2023, /etc/bashrc sets
umask 022 for root in non-login shells, so a umask line placed before
/root/.bashrc sources /etc/bashrc is overridden.
Note: The recommendation "Ensure default user umask is configured"
includes guidance to set the default umask.

## 5.4.2.7 Ensure system accounts do not have a valid login shell (Automated)

Level: L1

Run the following command to set the shell for any service accounts returned by the
audit to nologin:

```text
# usermod -s $(command -v nologin) <user>
```

Example script:

```text
#!/usr/bin/env bash
{
   l_valid_shells="^($(awk -F/ '($NF != "nologin" && $NF != "false") {print}' /etc/shells | paste -s -d '|' -))$"
   awk -v pat="$l_valid_shells" -F: '($1!~/^(root|halt|sync|shutdown|nfsnobody)$/ && ($3<'"$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)"' || $3 == 65534) && $(NF) ~ pat) {system ("usermod -s '"$(command -v nologin)"' " $1)}' /etc/passwd
}
```

## 5.4.2.8 Ensure accounts without a valid login shell are locked (Automated)

Level: L1

Run the following command to lock any non-root accounts without a valid login shell
returned by the audit:

```text
# usermod -L <user>
```

Example script:

```text
#!/usr/bin/env bash
{
   l_valid_shells="^($(awk -F/ '($NF != "nologin" && $NF != "false") {print}' /etc/shells | paste -s -d '|' -))$"
   while IFS= read -r l_user; do
      passwd -S "$l_user" | awk '$2 !~ /^L/ {system ("usermod -L " $1)}'
   done < <(awk -v pat="$l_valid_shells" -F: '($1 != "root" && $(NF) !~ pat) {print $1}' /etc/passwd)
}
```

## 5.4.3.1 Ensure nologin is not listed in /etc/shells (Automated)

Level: L2

Edit /etc/shells and remove any lines that include nologin.

## 5.4.3.2 Ensure default user shell timeout is configured (Automated)

Level: L1

Configure TMOUT in a single file. Because best practice marks TMOUT readonly, a
second assignment from a later-sourced file produces a "TMOUT: readonly variable"
error at every login, so it must be set exactly once.
1. Run the following command to locate any existing TMOUT assignments in the
shell initialization files:

```text
# grep -PHrs -- '\bTMOUT\b' /etc/profile /etc/profile.d/ /etc/bashrc /etc/*bashrc
```

2. In each file returned in step one, remove or comment out the TMOUT lines so
TMOUT is no longer set in more than one location.
3. Create a single drop-in file in /etc/profile.d/ that sets, marks readonly, and
exports TMOUT in one statement, using a value greater than 0 and no greater
than 900 seconds in line with local site policy.
Example:

```text
# printf '%s\n' "# Set a 900 second interactive shell timeout" "typeset -xr TMOUT=900" > /etc/profile.d/50-tmout.sh
```

## 5.4.3.3 Ensure default user umask is configured in /etc/login.defs (Automated)

Level: L1

Edit /etc/login.defs and set the UMASK line to 0027 or more restrictive:

```text
UMASK 027
```

## 5.4.3.4 Ensure default user umask is configured (Automated)

Level: L1

Identify any shell-initialization umask statement less restrictive than 0027, and tighten
or remove it. When no shell-initialization source sets a umask, the /etc/login.defs
baseline (a separate recommendation) governs the default.
1. Locate the umask statements in the shell-initialization files:

```text
# grep -PHrsi -- '^\h*umask\b' /etc/profile /etc/profile.d/ /etc/bashrc /etc/bash.bashrc
```

2. For each statement returned that is less restrictive than 0027, edit the file to set a
compliant value:

```text
umask 027
```

or remove the statement so the /etc/login.defs baseline governs the default.
Note: On Amazon Linux 2023, /etc/bashrc sets umask 002 (for
accounts with a UID above 199 whose primary group has the same name as
the account) or umask 022 in its non-login shell branch. Both lines must be
changed or removed. /etc/bashrc is a configuration file of the setup
package and is preserved across package updates.

## 6.1.1.1 Ensure journald service is active (Automated)

Level: L1

Run the following commands to unmask and start systemd-journald.service:

```text
# systemctl unmask systemd-journald.service
# systemctl start systemd-journald.service
```

## 6.1.1.2 Ensure systemd-journal-remote is not in use (Automated)

Level: L1

Run the following commands to stop and mask systemd-journal-remote.socket
and systemd-journal-remote.service:

```text
# systemctl stop systemd-journal-remote.socket systemd-journal-remote.service
# systemctl mask systemd-journal-remote.socket systemd-journal-remote.service
```

## 6.1.1.3 Ensure journald is configured to send logs to rsyslog (Automated)

Level: L1

Ensure ForwardToSyslog is set to yes and that no other entry overrides it.
1. Run the following command to locate every file that sets ForwardToSyslog:

```text
# grep -PHrs -- '^\h*ForwardToSyslog\h*=' /etc/systemd/journald.conf /etc/systemd/journald.conf.d/
```

2. In each file returned, remove or comment out the ForwardToSyslog line so the
setting is defined in only one place.
3. Set ForwardToSyslog=yes in a drop-in file in
/etc/systemd/journald.conf.d/ ending in .conf.
Example:

```text
# [ ! -d /etc/systemd/journald.conf.d ] && mkdir -p /etc/systemd/journald.conf.d
# printf '%s\n' "[Journal]" "ForwardToSyslog=yes" >> /etc/systemd/journald.conf.d/60-journald.conf
```

Run the following command to apply the change to the running service:

```text
# systemctl reload-or-restart systemd-journald.service
```

Note: Amazon Linux 2023 does not install rsyslog by default; the rsyslog
recommendations in this section install it. Once installed, rsyslog reads the
journal directly: the default /etc/rsyslog.conf loads the imjournal
module and sets SysSock.Use="off" on imuxsock, so rsyslog does not
read the socket that ForwardToSyslog writes to. With the default Amazon
Linux 2023 configuration, this setting does not change which messages
rsyslog receives.

## 6.1.1.4 Ensure journald log file rotation is configured (Manual)

Level: L1

Set the journal rotation parameters in a drop-in file in
/etc/systemd/journald.conf.d/ ending in .conf. Set the parameters in the
[Journal] section, adjusting the values to site policy, and ensure no other file
overrides them.
Example:

```text
[Journal]
SystemMaxUse=1G
SystemKeepFree=500M
SystemMaxFileSize=100M
RuntimeMaxUse=200M
RuntimeKeepFree=50M
RuntimeMaxFileSize=50M
MaxFileSec=1month
```

Note: These parameters have specific edge cases and interactions; review
journald.conf(5) for the exact semantics.

## 6.1.1.5 Ensure journald log file access is configured (Manual)

Level: L1

Set the journald log file mode to 0640 (or a more restrictive value per site policy), then
correct any existing files.
1. Run the following command to create a local override of the tmpfiles
configuration, if it does not already exist, so the change survives package
updates:

```text
# [ -f /etc/tmpfiles.d/systemd.conf ] || cp /usr/lib/tmpfiles.d/systemd.conf /etc/tmpfiles.d/systemd.conf
```

2. Edit /etc/tmpfiles.d/systemd.conf and set the mode field (the third
column) of each journald log file directive to 0640 or more restrictive.
Run the following command to apply the updated tmpfiles configuration:

```text
# systemd-tmpfiles --create
```

Run the following command to correct the mode of any existing journald log files that
are looser than 0640 (this removes only the excess permission bits and does not loosen
files that are already more restrictive):

```text
# find /var/log/journal /run/log/journal -type f -name '*.journal*' -perm /0137 -exec chmod u-x,g-wx,o-rwx {} +
```

## 6.1.2.1 Ensure rsyslog is installed (Automated)

Level: L1

Run the following command to install rsyslog:

```text
# dnf install rsyslog
```

## 6.1.2.2 Ensure rsyslog service is enabled and active (Automated)

Level: L1

Run the following commands to unmask, enable, and start rsyslog.service:

```text
# systemctl unmask rsyslog.service
# systemctl enable rsyslog.service
# systemctl start rsyslog.service
```

## 6.1.2.3 Ensure rsyslog log file creation mode is configured (Automated)

Level: L1

1. Run the following command to list any existing file-creation-mode directives:

```text
# grep -PHrs -- '^\h*(\$FileCreateMode\b|[^#]*\bfileCreateMode\h*=)' /etc/rsyslog.conf /etc/rsyslog.d/
```

Remove or correct any $FileCreateMode or fileCreateMode= line more
permissive than 0640, and remove any global(fileCreateMode=...) line, which
rsyslog rejects.
2. Create a drop-in file (for example /etc/rsyslog.d/20-file-create-
mode.conf) with the following content, setting the mode to 0640 or more
restrictive:

```text
$FileCreateMode 0640
```

3. Run the following command to restart rsyslog:

```text
# systemctl restart rsyslog
```

Note: On Amazon Linux 2023 the default rules in /etc/rsyslog.conf use
the basic format, and /etc/rsyslog.conf includes the
/etc/rsyslog.d/*.conf drop-ins before those rules, so a
$FileCreateMode directive in a drop-in applies to them. An advanced-
format action(type="omfile" ...) can instead set
fileCreateMode="0640" on that action.

## 6.1.2.4 Ensure access to rsyslog configuration files is configured (Automated)

Level: L1

Run the following commands to set ownership to root:root and remove group write, all
access for other accounts, and all execute bits from the rsyslog configuration files,
resulting in mode 0640 or more restrictive:

```text
# chown root:root /etc/rsyslog.conf
# chmod u-x,g-wx,o-rwx /etc/rsyslog.conf
# find /etc/rsyslog.d/ -type f -name '*.conf' -exec chown root:root {} +
# find /etc/rsyslog.d/ -type f -name '*.conf' -exec chmod u-x,g-wx,o-rwx {} +
```

## 6.1.2.5 Ensure access to the /etc/rsyslog.d directory is configured (Automated)

Level: L1

Run the following commands to set ownership to root:root and remove group and other
write from the directory:

```text
# chown root:root /etc/rsyslog.d
# chmod g-w,o-w /etc/rsyslog.d
```

## 6.1.2.6 Ensure access to the rsyslog work directory is configured (Automated)

Level: L1

Run the following commands to set ownership to root:root and remove all group and
other access from the work directory (substitute a non-default work directory path if
configured):

```text
# chown root:root /var/lib/rsyslog
# chmod go-rwx /var/lib/rsyslog
```

## 6.1.2.7 Ensure rsyslog is not configured as a log server (Automated)

Level: L1

1. Should any active log server configuration be found by the audit, edit the file(s)
where those directives appear (/etc/rsyslog.conf, a drop-in under
/etc/rsyslog.d/, or any non-standard file identified by the audit's
configuration discovery) and remove or comment out the remote-input module
load, input, and run directives for all of imtcp, imudp, imptcp, and imrelp.
Ensure none of the following entries are present:
advanced format

```text
module(load="imtcp")
module(load="imudp")
module(load="imptcp")
module(load="imrelp")
input(type="imtcp" port="514")
input(type="imudp" port="514")
input(type="imptcp" port="514")
input(type="imrelp" port="2514")
```

deprecated legacy format

```text
$ModLoad imtcp
$ModLoad imudp
$ModLoad imptcp
$ModLoad imrelp
$InputTCPServerRun 514
$UDPServerRun 514
$InputPTCPServerRun 514
$InputRELPServerRun 2514
```

2. Run the following command to restart rsyslog:

```text
# systemctl restart rsyslog
```

## 6.1.2.8 Ensure rsyslog logging rules are configured (Manual)

Level: L1

1. Edit the logging rules in /etc/rsyslog.conf and /etc/rsyslog.d/*.conf
as appropriate for your environment. The following rules are the Amazon Linux
2023 defaults:

```text
*.info;mail.none;authpriv.none;cron.none                /var/log/messages authpriv.*                                              /var/log/secure
mail.*                                                  -/var/log/maillog
cron.*                                                  /var/log/cron
*.emerg                                                 :omusrmsg:*
uucp,news.crit                                          /var/log/spooler
local7.*                                                /var/log/boot.log
```

Note: The configuration above is shown for example purposes only. Due
care should be given to how the organization wishes to store log data.
2. Run the following command to restart rsyslog:

```text
# systemctl restart rsyslog
```

## 6.1.2.9 Ensure rsyslog is configured to send logs to a remote log host (Manual)

Level: L1

1. Edit the /etc/rsyslog.conf and /etc/rsyslog.d/*.conf files and add a
forwarding action (where loghost.example.com is the name of your central
log host; the target directive may be a fully qualified domain name or an IP
address):

```text
*.* action(type="omfwd" target="loghost.example.com" port="514" protocol="tcp"
           action.resumeRetryCount="100"
           queue.type="LinkedList" queue.size="1000")
```

2. Run the following command to restart rsyslog:

```text
# systemctl restart rsyslog
```

## 6.1.2.10 Ensure a rsyslog TLS network stream driver is installed (Automated)

Level: L2

Run the following command to install the rsyslog-openssl package, which provides
the OpenSSL (ossl) driver:

```text
# dnf install rsyslog-openssl
```

Note: rsyslog-gnutls is not available for Amazon Linux 2023.

## 6.1.2.11 Ensure rsyslog network forwarding uses TLS (Automated)

Level: L2

Configure rsyslog to forward over TLS using a drop-in file, the recommended method for
local rsyslog configuration, and ensure no plaintext forwarding action remains.
1. Run the following command to locate any existing forwarding actions for review:

```text
# grep -PHns -- 'type="omfwd"|^\h*[^#]*@' /etc/rsyslog.conf /etc/rsyslog.d/*.conf
```

2. In each file returned, remove or convert to TLS any forwarding action that is not
already TLS-secured, so the only remaining forwarding path uses TLS.
3. Create a drop-in file such as /etc/rsyslog.d/60-forward-tls.conf with
the TLS forwarding configuration. The example below uses the OpenSSL driver
(ossl), the driver available on Amazon Linux 2023:

```text
# Select the TLS driver and trust material globally
global(
  DefaultNetstreamDriver="ossl"
  DefaultNetstreamDriverCAFile="/etc/pki/tls/certs/ca-bundle.crt"
)
# Forward all messages to the remote collector over TLS only
*.* action(type="omfwd"
           target="loghost.example.com" port="6514" protocol="tcp"
           StreamDriver="ossl"
           StreamDriverMode="1"
           StreamDriverAuthMode="x509/name"
           StreamDriverPermittedPeers="loghost.example.com"
           action.resumeRetryCount="100"
           queue.type="LinkedList" queue.size="1000")
```

4. Run the following command to restart rsyslog:

```text
# systemctl restart rsyslog
```

## 6.1.2.12 Ensure rsyslog TLS CA certificate is configured (Manual)

Level: L2

Configure rsyslog with the CA certificate that signs the remote log server's TLS
certificate.
1. Add the global CA directive to the drop-in file that defines the TLS forwarding
action (for example /etc/rsyslog.d/60-forward-tls.conf):

```text
global(DefaultNetstreamDriverCAFile="/etc/pki/tls/certs/ca-bundle.crt")
```

Set the path to the CA that signed the log server certificate: use the system trust bundle
/etc/pki/tls/certs/ca-bundle.crt when the server certificate chains to a CA
already in the system trust store, or a dedicated CA file (for example
/etc/pki/rsyslog/ca.pem) for an internal certificate authority.
2. Run the following command to restart rsyslog:

```text
# systemctl restart rsyslog
```

Note: On rsyslog 8.2108.0 and later (Amazon Linux 2023 provides 8.2204),
the CA may instead be set per forwarding action with
StreamDriver.CAFile="..." inside the action(type="omfwd" ...)
block, preferred when different targets use different CA chains.
If a non-default CA path is used on a system with SELinux in enforcing mode, label the
path so rsyslogd can read it, for example:

```text
# semanage fcontext -a -t cert_t '/etc/pki/rsyslog(/.*)?'
# restorecon -Rv /etc/pki/rsyslog
```

## 6.1.2.13 Ensure rsyslog TLS client certificate is configured (Manual)

Level: L2

Provision a client certificate and private key issued by a CA the receiving log server
trusts, then configure rsyslog to present them.
1. Add the following to a drop-in such as /etc/rsyslog.d/60-forward-
tls.conf:

```text
global(
  DefaultNetstreamDriver="ossl"
  DefaultNetstreamDriverCAFile="/etc/pki/tls/certs/ca-bundle.crt"
  DefaultNetstreamDriverCertFile="/etc/pki/tls/certs/rsyslog-client.crt"
  DefaultNetstreamDriverKeyFile="/etc/pki/tls/private/rsyslog-client.key"
)
```

2. Run the following command to restrict permissions on the private key:

```text
# chmod 0600 /etc/pki/tls/private/rsyslog-client.key
```

3. Run the following command to restart rsyslog:

```text
# systemctl restart rsyslog
```

On the receiving log server, require and authorize client certificates (for example
StreamDriverAuthMode="x509/name" with an appropriate permittedPeer list)
so only authenticated forwarders may connect.

## 6.1.2.14 Ensure logrotate is configured (Manual)

Level: L1

Edit /etc/logrotate.conf (and any files under /etc/logrotate.d/) to rotate
logs on a fixed schedule, retain a bounded number of rotations, compress old logs, and
set a maximum age. Apply the following baseline in /etc/logrotate.conf:

```text
# rotate log files weekly
weekly
# keep 13 weeks of backlogs
rotate 13
# remove rotated logs older than 90 days
maxage 90
# compress rotated logs
compress
# create new (empty) log files after rotating old ones
create
```

Note:
• Tune the weekly, rotate, and maxage values to your
organization's log-retention policy; the values above are a
recommended starting point.
• On Amazon Linux 2023, /etc/logrotate.d/rsyslog
comes from the rsyslog-logrotate package, which
dnf installs with rsyslog as a weak dependency. Where
weak dependencies are disabled
(install_weak_deps=False), install it with dnf
install rsyslog-logrotate; otherwise the rsyslog log
files are not rotated.
• /etc/logrotate.d/rsyslog lists /var/log/cron,
/var/log/maillog, /var/log/messages,
/var/log/secure and /var/log/spooler.
/var/log/boot.log, written by the default local7.*
rule, is not rotated unless it is added.

## 6.1.3.1 Ensure access to all logfiles has been configured (Automated)

Level: L1

Log file access is most reliably enforced at the point of creation: if the mechanism that
creates each log sets the correct mode and ownership, new and rotated logs are born
compliant and the state does not drift back on the next rotation or reboot. Correct the
creating mechanism first, then adjust any existing files.
1. Configure the log-creating mechanisms so new logs are created with restrictive
access:
• For the general system and authentication logs written by rsyslog, set the
file creation mode to 0640 or more restrictive (see the recommendation for
configuring the rsyslog log file creation mode).
• For the sysstat data files under /var/log/sa/, set UMASK=0027 in
/etc/sysconfig/sysstat so new daily files are created mode 0640.
• For the chrony logs under /var/log/chrony/ (written because
/etc/chrony.conf sets log measurements statistics
tracking on Amazon Linux 2023), create a systemd drop-in for
chronyd.service that sets UMask=0027 (for example
/etc/systemd/system/chronyd.service.d/60-umask.conf
containing [Service] and UMask=0027), then run systemctl
daemon-reload and restart chronyd, so new logs are created mode
0640. If the chrony logs are not needed, remove the log directive instead.
• systemd journal files are created mode 0640, group systemd-journal
by systemd-journald; no change is required.
• For logs rotated by logrotate, use a create directive with the correct
mode and ownership so rotated files retain the restrictive access (see the
recommendation for configuring logrotate).
2. Correct existing files. For each file returned by the Audit, set its mode and
ownership to match its class in the table. For a general system or authentication
log that is more permissive than 0640, or not owned by root:root, run the
following commands to restrict its access and set its ownership:

```text
# chmod u-x,g-wx,o-rwx <file>
# chown root:root <file>
```

For the other classes, apply the corresponding values instead:
• Login accounting (wtmp*, btmp*, lastlog*): mode 0664 or more restrictive,
group utmp.
• systemd journal (*.journal, *.journal~): group systemd-journal.
• README: no change; it is a link to a package documentation file.
• Package-manager logs (files written by the system package manager, e.g.
/var/log/apt/, /var/log/dnf.*, /var/log/dnf5.log,
/var/log/zypp/): mode 0644 or more restrictive, group root or adm.
• Cloud or agent logs (cloud-init.log*, localmessages*, waagent.log*):
mode 0644 or more restrictive.
• Service-account logs: keep that account as the owner and group; only remove
world and any excess access. Do not force root ownership, as it can break the
service that writes the log.
3. Re-run the Audit to confirm no files remain.
Note:
• Each class's ceiling matches the platform's default creation
mode, so a file corrected to its class value stays compliant
when the service or logrotate recreates it, provided the
creating mechanism in step 1 is set correctly. Applying step
2 without step 1 may allow a sensitive log to be recreated
world-readable on the next rotation.
• On Amazon Linux 2023, if systemctl restart
chronyd fails with ln: failed to create symbolic
link '/run/chrony.d/ntp-pool.sources': File
exists, remove that link (rm /run/chrony.d/ntp-
pool.sources) and run systemctl start chronyd;
the service recreates it.

## 6.2.1.1 Ensure auditd packages are installed (Automated)

Level: L2

Run the following command to install audit and audit-libs:

```text
# dnf install audit audit-libs
```

## 6.2.1.2 Ensure auditing for processes that start prior to auditd is enabled (Automated)

Level: L2

Run the following command to update the grub2 configuration with audit=1:

```text
# grubby --update-kernel ALL --args 'audit=1'
```

Edit /etc/default/grub and add audit=1 to the GRUB_CMDLINE_LINUX= line
between the opening and closing double quotes. If the file has no
GRUB_CMDLINE_LINUX= line (the Amazon Linux 2023 default, which sets only
GRUB_CMDLINE_LINUX_DEFAULT), add one; do not change
GRUB_CMDLINE_LINUX_DEFAULT:
Example:

```text
GRUB_CMDLINE_LINUX="quiet audit=1"
```

Note:
• audit=1 is a kernel boot parameter; the change takes
effect on the next reboot.
• On Amazon Linux 2023, new kernels take their boot options
from /etc/kernel/cmdline, which grubby --
update-kernel ALL updates. grubby updates
/etc/default/grub only when the file already has a
GRUB_CMDLINE_LINUX= line.

## 6.2.1.3 Ensure audit_backlog_limit is configured (Automated)

Level: L2

Run the following command to add audit_backlog_limit=\<BACKLOG SIZE\> to the
boot options of all installed kernels:

```text
# grubby --update-kernel ALL --args 'audit_backlog_limit=<BACKLOG SIZE>'
```

Example:

```text
# grubby --update-kernel ALL --args 'audit_backlog_limit=8192'
```

Edit /etc/default/grub and add audit_backlog_limit=\<BACKLOG SIZE\> to
the GRUB_CMDLINE_LINUX= line between the opening and closing double quotes. If
the file has no GRUB_CMDLINE_LINUX= line (the Amazon Linux 2023 default, which
sets only GRUB_CMDLINE_LINUX_DEFAULT), add one; do not change
GRUB_CMDLINE_LINUX_DEFAULT:
Example:

```text
GRUB_CMDLINE_LINUX="quiet audit_backlog_limit=8192"
```

Note:
• audit_backlog_limit is a kernel boot parameter; the
change takes effect on the next reboot.
• On Amazon Linux 2023, new kernels take their boot options
from /etc/kernel/cmdline, which grubby --
update-kernel ALL updates. grubby updates
/etc/default/grub only when the file already has a
GRUB_CMDLINE_LINUX= line.

## 6.2.1.4 Ensure auditd service is enabled and active (Automated)

Level: L2

Run the following commands to unmask, enable, and start auditd:

```text
# systemctl unmask auditd
# systemctl enable auditd
# systemctl start auditd
```

## 6.2.2.1 Ensure audit log storage size is configured (Automated)

Level: L2

Set the following parameter in /etc/audit/auditd.conf in accordance with site
policy:

```text
max_log_file = <MB>
```

## 6.2.2.2 Ensure audit logs are not automatically deleted (Automated)

Level: L2

Set the following parameter in /etc/audit/auditd.conf:

```text
max_log_file_action = keep_logs
```

## 6.2.2.3 Ensure system is disabled when audit logs are full (Automated)

Level: L2

Set both of the following parameters in /etc/audit/auditd.conf, choosing the
values according to your local security policy:

```text
disk_full_action = <halt|single>
disk_error_action = <syslog|single|halt>
```

Example:

```text
disk_full_action = halt
disk_error_action = halt
```

## 6.2.2.4 Ensure system warns when audit logs are low on space (Automated)

Level: L2

1. Set the space_left_action parameter in /etc/audit/auditd.conf to
email, exec, single, or halt:

```text
space_left_action = email
```

2. Set the admin_space_left_action parameter in
/etc/audit/auditd.conf to single or halt:

```text
admin_space_left_action = single
```

Note: A Mail Transfer Agent (MTA) must be installed and configured to use
space_left_action = email. Amazon Linux 2023 does not install an
MTA by default; without one, choose exec, single, or halt, or install and
configure an MTA.

## 6.2.3.1 Ensure modification of the /etc/sudoers file is collected (Automated)

Level: L2

1. Add the audit rule(s) that monitor changes to /etc/sudoers and
/etc/sudoers.d. The procedure adds each rule only for targets that exist, so
augenrules --load does not error. Run:

```text
#!/usr/bin/env bash
{
   [ -e /etc/sudoers ] && printf '%s\n' "-a always,exit -S all -F path=/etc/sudoers -F perm=wa -F key=scope"
   [ -e /etc/sudoers.d ] && printf '%s\n' "-a always,exit -S all -F dir=/etc/sudoers.d -F perm=wa -F key=scope"
} >> /etc/audit/rules.d/50-scope.rules
```

2. Merge and load the rules into active configuration:

```text
# augenrules --load
```

3. Check if reboot is required:

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.2.3.2 Ensure actions as another user are always logged (Automated)

Level: L2

1. Add the audit rule(s) for the execve and execveat system calls. The procedure
adds a rule for each audit ABI (b64/b32) the running kernel supports and skips
any unsupported ABI or system call, so augenrules --load does not error.
Run:

```text
for ARCH in b64 b32; do
   CALLS=""; for C in execve execveat; do ausyscall "$ARCH" "$C" >/dev/null 2>&1 && CALLS="${CALLS:+$CALLS,}$C"; done
   [ -n "$CALLS" ] && printf '%s\n' "-a always,exit -F arch=$ARCH -C euid!=uid -F auid!=unset -S $CALLS -k user_emulation"
done >> /etc/audit/rules.d/50-user_emulation.rules
```

2. Merge and load the rules into active configuration:

```text
# augenrules --load
```

3. Check if reboot is required:

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.2.3.3 Ensure events that modify the sudo log file are collected (Automated)

Level: L2

1. Edit the file /etc/sudoers or a file in /etc/sudoers.d/ with visudo -f
\<PATH TO FILE\> and add the following line:

```text
Defaults logfile="<PATH TO CUSTOM LOG FILE>"
```

Example:

```text
Defaults logfile="/var/log/sudo.log"
```

2. Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor events that modify the sudo log file.
The rule is added only if the configured log file exists.
Example:

```text
[ -e /var/log/sudo.log ] && printf '%s\n' "-a always,exit -S all -F path=/var/log/sudo.log -F perm=wa -F key=sudo_log_file" >> /etc/audit/rules.d/50-sudo.rules
```

3. Merge and load the rules into active configuration:

```text
# augenrules --load
```

4. Check if reboot is required:

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.2.3.4 Ensure events that modify date and time information are collected (Automated)

Level: L2

1. Add the audit rule(s) for the adjtimex, settimeofday, and clock_settime
system calls and changes to /etc/localtime. The procedure adds a rule for
each audit ABI (b64/b32) the running kernel supports, skips any unsupported ABI
or system call, and adds the watch only when its target exists, so augenrules
--load does not error. Run:

```text
for ARCH in b64 b32; do
   CALLS=""; for C in adjtimex settimeofday; do ausyscall "$ARCH" "$C" >/dev/null
2>&1 && CALLS="${CALLS:+$CALLS,}$C"; done
   [ -n "$CALLS" ] && printf '%s\n' "-a always,exit -F arch=$ARCH -S $CALLS -k time-change"
   CALLS=""; for C in clock_settime; do ausyscall "$ARCH" "$C" >/dev/null 2>&1 && CALLS="${CALLS:+$CALLS,}$C"; done
   [ -n "$CALLS" ] && printf '%s\n' "-a always,exit -F arch=$ARCH -S $CALLS -F a0=0x0 -k time-change"
done >> /etc/audit/rules.d/50-time-change.rules
[ -e /etc/localtime ] && printf '%s\n' "-a always,exit -S all -F path=/etc/localtime -F perm=wa -F key=time-change" >> /etc/audit/rules.d/50-time-change.rules
```

2. Merge and load the rules into active configuration:

```text
# augenrules --load
```

3. Check if reboot is required:

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.2.3.5 Ensure events that modify sethostname and setdomainname are collected (Automated)

Level: L2

1. Add the audit rule(s) for the sethostname and setdomainname system calls.
The procedure adds a rule for each audit ABI (b64/b32) the running kernel
supports and skips any unsupported ABI or system call, so augenrules --
load does not error. Run:

```text
#!/usr/bin/env bash
{
   for ARCH in b64 b32; do
      CALLS=""; for C in sethostname setdomainname; do ausyscall "$ARCH"
"$C" >/dev/null 2>&1 && CALLS="${CALLS:+$CALLS,}$C"; done
      [ -n "$CALLS" ] && printf '%s\n' "-a always,exit -F arch=$ARCH -S $CALLS -k system-locale"
   done >> /etc/audit/rules.d/50-system_locale.rules
}
```

2. Merge and load the rules into active configuration:

```text
# augenrules --load
```

3. Check if reboot is required:

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.2.3.6 Ensure events that modify /etc/issue and /etc/issue.net are collected (Automated)

Level: L2

1. Add the audit rule(s) that monitor changes to /etc/issue and
/etc/issue.net. The procedure adds each rule only for targets that exist, so
augenrules --load does not error. Run:

```text
#!/usr/bin/env bash
{
   [ -e /etc/issue ] && printf '%s\n' "-a always,exit -S all -F path=/etc/issue -F perm=wa -F key=system-locale"
   [ -e /etc/issue.net ] && printf '%s\n' "-a always,exit -S all -F path=/etc/issue.net -F perm=wa -F key=system-locale"
} >> /etc/audit/rules.d/50-system_locale.rules
```

2. Merge and load the rules into active configuration:

```text
# augenrules --load
```

3. Check if reboot is required:

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.2.3.7 Ensure events that modify /etc/hosts and /etc/hostname are collected (Automated)

Level: L2

1. Add the audit rule(s) that monitor changes to /etc/hosts and
/etc/hostname. The procedure adds each rule only for targets that exist, so
augenrules --load does not error. Run:

```text
#!/usr/bin/env bash
{
   [ -e /etc/hosts ] && printf '%s\n' "-a always,exit -S all -F path=/etc/hosts -F perm=wa -F key=system-locale"
   [ -e /etc/hostname ] && printf '%s\n' "-a always,exit -S all -F path=/etc/hostname -F perm=wa -F key=system-locale"
} >> /etc/audit/rules.d/50-system_locale.rules
```

2. Merge and load the rules into active configuration:

```text
# augenrules --load
```

3. Check if reboot is required:

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.2.3.8 Ensure events that modify /etc/sysconfig/network and /etc/NetworkManager/system-connections/ are collected (Automated)

Level: L2

1. Add the audit rule(s) that monitor changes to /etc/sysconfig/network and
/etc/NetworkManager/system-connections. The procedure adds each
rule only for targets that exist, so augenrules --load does not error. Run:

```text
#!/usr/bin/env bash
{
   [ -e /etc/sysconfig/network ] && printf '%s\n' "-a always,exit -S all -F path=/etc/sysconfig/network -F perm=wa -F key=system-locale"
   [ -d /etc/NetworkManager/system-connections ] && printf '%s\n' "-a always,exit -S all -F dir=/etc/NetworkManager/system-connections -F perm=wa -F key=system-locale"
} >> /etc/audit/rules.d/50-system_locale.rules
```

2. Merge and load the rules into active configuration:

```text
# augenrules --load
```

3. Check if reboot is required:

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

Note: NetworkManager is not installed on Amazon Linux 2023 by default; the
/etc/NetworkManager/system-connections rule applies only where
NetworkManager is installed. Amazon Linux 2023 configures its network
interfaces with systemd-networkd (/etc/systemd/network), which is
covered by the recommendation for the /etc/systemd/network directory.

## 6.2.3.9 Ensure events that modify the /etc/systemd/network directory are collected (Automated)

Level: L2

1. Add the audit rule(s) that monitor changes to /etc/systemd/network. The
procedure adds each rule only for targets that exist, so augenrules --load
does not error. Run:

```text
#!/usr/bin/env bash
{
   [ -d /etc/systemd/network ] && printf '%s\n' "-a always,exit -S all -F dir=/etc/systemd/network -F perm=wa -F key=system-locale"
} >> /etc/audit/rules.d/50-system_locale.rules
```

2. Merge and load the rules into active configuration:

```text
# augenrules --load
```

3. Check if reboot is required:

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.2.3.10 Ensure use of privileged commands are collected (Automated)

Level: L2

Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor the use of privileged commands.
Example script:

```text
#!/usr/bin/env bash
{
  UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
  AUDIT_RULE_FILE="/etc/audit/rules.d/50-privileged.rules"
  # Emit a rule only for the audit ABIs the running kernel supports
  ARCHES=""; for ARCH in b64 b32; do ausyscall "$ARCH" execve >/dev/null 2>&1 && ARCHES="${ARCHES:+$ARCHES }$ARCH"; done
  NEW_DATA=()
  for PARTITION in $(findmnt -n -l -k -it $(awk '/nodev/ { print $2 }' /proc/filesystems | paste -sd,) | grep -Pv "noexec|nosuid" | awk '{print $1}'); do
    while IFS= read -r FILE; do
      for ARCH in $ARCHES; do
        NEW_DATA+=("-a always,exit -F arch=$ARCH -S all -F path=${FILE} -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k privileged")
      done
    done < <(find "${PARTITION}" -xdev \( -path "*/containers/storage/*" -o -path "*/containerd/*" -o -path "*/kubelet/*" -o -path "/snap/*" \) -prune -o -perm /6000 -type f -print)
  done
  readarray &> /dev/null -t OLD_DATA < "${AUDIT_RULE_FILE}"
  COMBINED_DATA=( "${OLD_DATA[@]}" "${NEW_DATA[@]}" )
  printf '%s\n' "${COMBINED_DATA[@]}" | sort -u > "${AUDIT_RULE_FILE}"
}
```

Merge and load the rules into active configuration:

```text
# augenrules --load
```

Check if reboot is required.

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

Special mount points
If there are any special mount points that are not visible by default from just scanning /,
change the PARTITION variable to the appropriate partition and re-run the remediation.
Excluded paths. noexec/nosuid mounts, and the ephemeral container/snap layer
paths pruned above (*/containers/storage/*, */containerd/*,
*/kubelet/*, /snap/*), are intentionally out of scope: those setuid files live in
versioned/overlay paths that churn and execute inside container namespaces, so a host
-F path= rule cannot usefully audit them. The recommendation targets unprivileged
use of host privileged commands.

## 6.2.3.11 Ensure unsuccessful file access attempts are collected (Automated)

Level: L2

1. Add the audit rule(s) for the creat, open, openat, truncate, and ftruncate
system calls. The procedure adds a rule for each audit ABI (b64/b32) the running
kernel supports and skips any unsupported ABI or system call, so augenrules
--load does not error. Run:

```text
#!/usr/bin/env bash
{
   UID_MIN="$(awk '/^[[:space:]]*UID_MIN/{print $2}' /etc/login.defs)"
   for ARCH in b64 b32; do
      CALLS=""; for C in creat open openat truncate ftruncate; do ausyscall "$ARCH" "$C" >/dev/null 2>&1 && CALLS="${CALLS:+$CALLS,}$C"; done
      [ -n "$CALLS" ] && printf '%s\n' "-a always,exit -F arch=$ARCH -S $CALLS -F exit=-EACCES -F auid>=$UID_MIN -F auid!=unset -k access"
      [ -n "$CALLS" ] && printf '%s\n' "-a always,exit -F arch=$ARCH -S $CALLS -F exit=-EPERM -F auid>=$UID_MIN -F auid!=unset -k access"
   done >> /etc/audit/rules.d/50-access.rules
}
```

2. Merge and load the rules into active configuration:

```text
# augenrules --load
```

3. Check if reboot is required:

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.2.3.12 Ensure events that modify /etc/group information are collected (Automated)

Level: L2

1. Add the audit rule(s) that monitor changes to /etc/group. The procedure adds
each rule only for targets that exist, so augenrules --load does not error.
Run:

```text
#!/usr/bin/env bash
{
   [ -e /etc/group ] && printf '%s\n' "-a always,exit -S all -F path=/etc/group -F perm=wa -F key=identity"
} >> /etc/audit/rules.d/50-identity.rules
```

2. Merge and load the rules into active configuration:

```text
# augenrules --load
```

3. Check if reboot is required:

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.2.3.13 Ensure events that modify /etc/passwd information are collected (Automated)

Level: L2

1. Add the audit rule(s) that monitor changes to /etc/passwd. The procedure
adds each rule only for targets that exist, so augenrules --load does not
error. Run:

```text
#!/usr/bin/env bash
{
   [ -e /etc/passwd ] && printf '%s\n' "-a always,exit -S all -F path=/etc/passwd -F perm=wa -F key=identity"
} >> /etc/audit/rules.d/50-identity.rules
```

2. Merge and load the rules into active configuration:

```text
# augenrules --load
```

3. Check if reboot is required:

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.2.3.14 Ensure events that modify /etc/shadow and /etc/gshadow are collected (Automated)

Level: L2

1. Add the audit rule(s) that monitor changes to /etc/gshadow and
/etc/shadow. The procedure adds each rule only for targets that exist, so
augenrules --load does not error. Run:

```text
#!/usr/bin/env bash
{
   [ -e /etc/gshadow ] && printf '%s\n' "-a always,exit -S all -F path=/etc/gshadow -F perm=wa -F key=identity"
   [ -e /etc/shadow ] && printf '%s\n' "-a always,exit -S all -F path=/etc/shadow -F perm=wa -F key=identity"
} >> /etc/audit/rules.d/50-identity.rules
```

2. Merge and load the rules into active configuration:

```text
# augenrules --load
```

3. Check if reboot is required:

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.2.3.15 Ensure events that modify /etc/security/opasswd are collected (Automated)

Level: L2

1. Add the audit rule(s) that monitor changes to /etc/security/opasswd. The
procedure adds each rule only for targets that exist, so augenrules --load
does not error. Run:

```text
#!/usr/bin/env bash
{
   [ -e /etc/security/opasswd ] && printf '%s\n' "-a always,exit -S all -F path=/etc/security/opasswd -F perm=wa -F key=identity"
} >> /etc/audit/rules.d/50-identity.rules
```

2. Merge and load the rules into active configuration:

```text
# augenrules --load
```

3. Check if reboot is required:

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.2.3.16 Ensure events that modify /etc/nsswitch.conf file are collected (Automated)

Level: L2

1. Add the audit rule(s) that monitor changes to /etc/nsswitch.conf. The
procedure adds each rule only for targets that exist, so augenrules --load
does not error. Run:

```text
#!/usr/bin/env bash
{
   [ -e /etc/nsswitch.conf ] && printf '%s\n' "-a always,exit -S all -F path=/etc/nsswitch.conf -F perm=wa -F key=identity"
} >> /etc/audit/rules.d/50-identity.rules
```

2. Merge and load the rules into active configuration:

```text
# augenrules --load
```

3. Check if reboot is required:

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.2.3.17 Ensure events that modify /etc/pam.conf and /etc/pam.d/ information are collected (Automated)

Level: L2

1. Add the audit rule(s) that monitor changes to /etc/pam.conf and
/etc/pam.d. The procedure adds each rule only for targets that exist, so
augenrules --load does not error. Run:

```text
#!/usr/bin/env bash
{
   [ -e /etc/pam.conf ] && printf '%s\n' "-a always,exit -S all -F path=/etc/pam.conf -F perm=wa -F key=identity"
   [ -d /etc/pam.d ] && printf '%s\n' "-a always,exit -S all -F dir=/etc/pam.d -F perm=wa -F key=identity"
} >> /etc/audit/rules.d/50-identity.rules
```

2. Merge and load the rules into active configuration:

```text
# augenrules --load
```

3. Check if reboot is required:

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.2.3.18 Ensure discretionary access control permission modification events chmod,fchmod,fchmodat are collected (Automated)

Level: L2

1. Add the audit rule(s) for the chmod, fchmod, and fchmodat system calls. The
procedure adds a rule for each audit ABI (b64/b32) the running kernel supports
and skips any unsupported ABI or system call, so augenrules --load does
not error. Run:

```text
#!/usr/bin/env bash
{
   UID_MIN="$(awk '/^[[:space:]]*UID_MIN/{print $2}' /etc/login.defs)"
   for ARCH in b64 b32; do
      CALLS=""; for C in chmod fchmod fchmodat; do ausyscall "$ARCH"
"$C" >/dev/null 2>&1 && CALLS="${CALLS:+$CALLS,}$C"; done
      [ -n "$CALLS" ] && printf '%s\n' "-a always,exit -F arch=$ARCH -S $CALLS -F
auid>=$UID_MIN -F auid!=unset -F key=perm_mod"
   done >> /etc/audit/rules.d/50-perm_mod.rules
}
```

2. Merge and load the rules into active configuration:

```text
# augenrules --load
```

3. Check if reboot is required:

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.2.3.19 Ensure discretionary access control permission modification events chown,fchown,lchown,fchownat are collected (Automated)

Level: L2

1. Add the audit rule(s) for the chown, fchown, lchown, and fchownat system
calls. The procedure adds a rule for each audit ABI (b64/b32) the running kernel
supports and skips any unsupported ABI or system call, so augenrules --
load does not error. Run:

```text
#!/usr/bin/env bash
{
   UID_MIN="$(awk '/^[[:space:]]*UID_MIN/{print $2}' /etc/login.defs)"
   for ARCH in b64 b32; do
      CALLS=""; for C in chown fchown lchown fchownat; do ausyscall "$ARCH"
"$C" >/dev/null 2>&1 && CALLS="${CALLS:+$CALLS,}$C"; done
      [ -n "$CALLS" ] && printf '%s\n' "-a always,exit -F arch=$ARCH -S $CALLS -F
auid>=$UID_MIN -F auid!=unset -F key=perm_mod"
   done >> /etc/audit/rules.d/50-perm_mod.rules
}
```

2. Merge and load the rules into active configuration:

```text
# augenrules --load
```

3. Check if reboot is required:

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.2.3.20 Ensure discretionary access control permission modification events setxattr,lsetxattr,fsetxattr,removexattr,lremovexattr,fremovexattr collected (Automated)

Level: L2

1. Add the audit rule(s) for the setxattr, lsetxattr, fsetxattr,
removexattr, lremovexattr, and fremovexattr system calls. The
procedure adds a rule for each audit ABI (b64/b32) the running kernel supports
and skips any unsupported ABI or system call, so augenrules --load does
not error. Run:

```text
#!/usr/bin/env bash
{
   UID_MIN="$(awk '/^[[:space:]]*UID_MIN/{print $2}' /etc/login.defs)"
   for ARCH in b64 b32; do
      CALLS=""; for C in setxattr lsetxattr fsetxattr removexattr lremovexattr fremovexattr; do ausyscall "$ARCH" "$C" >/dev/null 2>&1 && CALLS="${CALLS:+$CALLS,}$C"; done
      [ -n "$CALLS" ] && printf '%s\n' "-a always,exit -F arch=$ARCH -S $CALLS -F
auid>=$UID_MIN -F auid!=unset -F key=perm_mod"
   done >> /etc/audit/rules.d/50-perm_mod.rules
}
```

2. Merge and load the rules into active configuration:

```text
# augenrules --load
```

3. Check if reboot is required:

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.2.3.21 Ensure successful file system mounts are collected (Automated)

Level: L2

1. Add the audit rule(s) for the mount system call. The procedure adds a rule for
each audit ABI (b64/b32) the running kernel supports and skips any unsupported
ABI or system call, so augenrules --load does not error. Run:

```text
#!/usr/bin/env bash
{
   UID_MIN="$(awk '/^[[:space:]]*UID_MIN/{print $2}' /etc/login.defs)"
   for ARCH in b64 b32; do
      CALLS=""; for C in mount; do ausyscall "$ARCH" "$C" >/dev/null 2>&1 && CALLS="${CALLS:+$CALLS,}$C"; done
      [ -n "$CALLS" ] && printf '%s\n' "-a always,exit -F arch=$ARCH -S $CALLS -F
auid>=$UID_MIN -F auid!=unset -k mounts"
   done >> /etc/audit/rules.d/50-mounts.rules
}
```

2. Merge and load the rules into active configuration:

```text
# augenrules --load
```

3. Check if reboot is required:

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.2.3.22 Ensure session initiation information is collected (Automated)

Level: L2

1. Add the audit rule(s) that monitor changes to /var/run/utmp,
/var/log/wtmp, and /var/log/btmp. The procedure adds each rule only for
targets that exist, so augenrules --load does not error. Run:

```text
#!/usr/bin/env bash
{
   [ -e /var/run/utmp ] && printf '%s\n' "-a always,exit -S all -F path=/var/run/utmp -F perm=wa -F key=session"
   [ -e /var/log/wtmp ] && printf '%s\n' "-a always,exit -S all -F path=/var/log/wtmp -F perm=wa -F key=session"
   [ -e /var/log/btmp ] && printf '%s\n' "-a always,exit -S all -F path=/var/log/btmp -F perm=wa -F key=session"
} >> /etc/audit/rules.d/50-session.rules
```

2. Merge and load the rules into active configuration:

```text
# augenrules --load
```

3. Check if reboot is required:

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.2.3.23 Ensure login and logout events are collected (Automated)

Level: L2

1. Add the audit rule(s) that monitor changes to /var/log/lastlog and
/var/run/faillock. The procedure adds each rule only for targets that exist,
so augenrules --load does not error. Run:

```text
#!/usr/bin/env bash
{
   [ -e /var/log/lastlog ] && printf '%s\n' "-a always,exit -S all -F path=/var/log/lastlog -F perm=wa -F key=logins"
   [ -d /var/run/faillock ] && printf '%s\n' "-a always,exit -S all -F dir=/var/run/faillock -F perm=wa -F key=logins"
} >> /etc/audit/rules.d/50-login.rules
```

2. Merge and load the rules into active configuration:

```text
# augenrules --load
```

3. Check if reboot is required:

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.2.3.24 Ensure unlink file deletion events by users are collected (Automated)

Level: L2

1. Add the audit rule(s) for the unlink and unlinkat system calls. The procedure
adds a rule for each audit ABI (b64/b32) the running kernel supports and skips
any unsupported ABI or system call, so augenrules --load does not error.
Run:

```text
#!/usr/bin/env bash
{
   UID_MIN="$(awk '/^[[:space:]]*UID_MIN/{print $2}' /etc/login.defs)"
   for ARCH in b64 b32; do
      CALLS=""; for C in unlink unlinkat; do ausyscall "$ARCH" "$C" >/dev/null 2>&1 && CALLS="${CALLS:+$CALLS,}$C"; done
      [ -n "$CALLS" ] && printf '%s\n' "-a always,exit -F arch=$ARCH -S $CALLS -F
auid>=$UID_MIN -F auid!=unset -F key=delete"
   done >> /etc/audit/rules.d/50-delete.rules
}
```

2. Merge and load the rules into active configuration:

```text
# augenrules --load
```

3. Check if reboot is required:

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.2.3.25 Ensure rename file deletion events by users are collected (Automated)

Level: L2

1. Add the audit rule(s) for the rename, renameat, and renameat2 system calls.
The procedure adds a rule for each audit ABI (b64/b32) the running kernel
supports and skips any unsupported ABI or system call, so augenrules --
load does not error. Run:

```text
#!/usr/bin/env bash
{
   UID_MIN="$(awk '/^[[:space:]]*UID_MIN/{print $2}' /etc/login.defs)"
   for ARCH in b64 b32; do
      CALLS=""; for C in rename renameat renameat2; do ausyscall "$ARCH"
"$C" >/dev/null 2>&1 && CALLS="${CALLS:+$CALLS,}$C"; done
      [ -n "$CALLS" ] && printf '%s\n' "-a always,exit -F arch=$ARCH -S $CALLS -F
auid>=$UID_MIN -F auid!=unset -F key=delete"
   done >> /etc/audit/rules.d/50-delete.rules
}
```

2. Merge and load the rules into active configuration:

```text
# augenrules --load
```

3. Check if reboot is required:

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.2.3.26 Ensure events that modify the system's Mandatory Access Controls are collected (Automated)

Level: L2

1. Add the audit rule(s) that monitor changes to /etc/selinux,
/usr/share/selinux, and /var/lib/selinux. The procedure adds each
rule only for targets that exist, so augenrules --load does not error. Run:

```text
#!/usr/bin/env bash
{
   [ -d /etc/selinux ] && printf '%s\n' "-a always,exit -S all -F dir=/etc/selinux -F perm=wa -F key=MAC-policy"
   [ -d /usr/share/selinux ] && printf '%s\n' "-a always,exit -S all -F dir=/usr/share/selinux -F perm=wa -F key=MAC-policy"
   [ -d /var/lib/selinux ] && printf '%s\n' "-a always,exit -S all -F dir=/var/lib/selinux -F perm=wa -F key=MAC-policy"
} >> /etc/audit/rules.d/50-MAC-policy.rules
```

2. Merge and load the rules into active configuration:

```text
# augenrules --load
```

3. Check if reboot is required:

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.2.3.27 Ensure successful and unsuccessful attempts to use the chcon command are collected (Automated)

Level: L2

1. Add the audit rule(s) that monitor use of the /usr/bin/chcon command. The
procedure adds the rule only when the command exists, so augenrules --
load does not error. Run:

```text
#!/usr/bin/env bash
{
   UID_MIN="$(awk '/^[[:space:]]*UID_MIN/{print $2}' /etc/login.defs)"
   [ -e /usr/bin/chcon ] && printf '%s\n' "-a always,exit -S all -F path=/usr/bin/chcon -F perm=x -F auid>=$UID_MIN -F auid!=unset -k perm_chng"
} >> /etc/audit/rules.d/50-perm_chng.rules
```

2. Merge and load the rules into active configuration:

```text
# augenrules --load
```

3. Check if reboot is required:

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.2.3.28 Ensure successful and unsuccessful attempts to use the setfacl command are collected (Automated)

Level: L2

1. Add the audit rule(s) that monitor use of the /usr/bin/setfacl command.
The procedure adds the rule only when the command exists, so augenrules -
-load does not error. Run:

```text
#!/usr/bin/env bash
{
   UID_MIN="$(awk '/^[[:space:]]*UID_MIN/{print $2}' /etc/login.defs)"
   [ -e /usr/bin/setfacl ] && printf '%s\n' "-a always,exit -S all -F path=/usr/bin/setfacl -F perm=x -F auid>=$UID_MIN -F auid!=unset -k perm_chng"
} >> /etc/audit/rules.d/50-perm_chng.rules
```

2. Merge and load the rules into active configuration:

```text
# augenrules --load
```

3. Check if reboot is required:

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.2.3.29 Ensure successful and unsuccessful attempts to use the chacl command are collected (Automated)

Level: L2

1. Add the audit rule(s) that monitor use of the /usr/bin/chacl command. The
procedure adds the rule only when the command exists, so augenrules --
load does not error. Run:

```text
#!/usr/bin/env bash
{
   UID_MIN="$(awk '/^[[:space:]]*UID_MIN/{print $2}' /etc/login.defs)"
   [ -e /usr/bin/chacl ] && printf '%s\n' "-a always,exit -S all -F path=/usr/bin/chacl -F perm=x -F auid>=$UID_MIN -F auid!=unset -k perm_chng"
} >> /etc/audit/rules.d/50-perm_chng.rules
```

2. Merge and load the rules into active configuration:

```text
# augenrules --load
```

3. Check if reboot is required:

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.2.3.30 Ensure successful and unsuccessful attempts to use the usermod command are collected (Automated)

Level: L2

1. Add the audit rule(s) that monitor use of the /usr/sbin/usermod command.
The procedure adds the rule only when the command exists, so augenrules -
-load does not error. Run:

```text
#!/usr/bin/env bash
{
   UID_MIN="$(awk '/^[[:space:]]*UID_MIN/{print $2}' /etc/login.defs)"
   [ -e /usr/sbin/usermod ] && printf '%s\n' "-a always,exit -S all -F path=/usr/sbin/usermod -F perm=x -F auid>=$UID_MIN -F auid!=unset -k usermod"
} >> /etc/audit/rules.d/50-usermod.rules
```

2. Merge and load the rules into active configuration:

```text
# augenrules --load
```

3. Check if reboot is required:

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.2.3.31 Ensure kernel module loading unloading and modification is collected (Automated)

Level: L2

1. Add the audit rule(s) that monitor use of the /usr/bin/kmod command. The
procedure adds each rule only for targets that exist, so augenrules --load
does not error. Run:

```text
#!/usr/bin/env bash
{
   UID_MIN="$(awk '/^[[:space:]]*UID_MIN/{print $2}' /etc/login.defs)"
   [ -e /usr/bin/kmod ] && printf '%s\n' "-a always,exit -S all -F path=/usr/bin/kmod -F perm=x -F auid>=$UID_MIN -F auid!=unset -k kernel_modules"
} >> /etc/audit/rules.d/50-kernel_modules.rules
```

2. Merge and load the rules into active configuration:

```text
# augenrules --load
```

3. Check if reboot is required:

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.2.3.32 Ensure kernel "init_module" and "finit_module" loading unloading and modification is collected (Automated)

Level: L2

1. Add the audit rule(s) for the init_module and finit_module system calls.
The procedure adds a rule for each audit ABI (b64/b32) the running kernel
supports and skips any unsupported ABI or system call, so augenrules --
load does not error. Run:

```text
#!/usr/bin/env bash
{
   UID_MIN="$(awk '/^[[:space:]]*UID_MIN/{print $2}' /etc/login.defs)"
   for ARCH in b64 b32; do
      CALLS=""; for C in init_module finit_module; do ausyscall "$ARCH"
"$C" >/dev/null 2>&1 && CALLS="${CALLS:+$CALLS,}$C"; done
      [ -n "$CALLS" ] && printf '%s\n' "-a always,exit -F arch=$ARCH -S $CALLS -F
auid>=$UID_MIN -F auid!=unset -k kernel_modules"
   done >> /etc/audit/rules.d/50-kernel_modules.rules
}
```

2. Merge and load the rules into active configuration:

```text
# augenrules --load
```

3. Check if reboot is required:

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.2.3.33 Ensure kernel "delete_module" loading unloading and modification is collected (Automated)

Level: L2

1. Add the audit rule(s) for the delete_module system call. The procedure adds a
rule for each audit ABI (b64/b32) the running kernel supports and skips any
unsupported ABI or system call, so augenrules --load does not error. Run:

```text
#!/usr/bin/env bash
{
   UID_MIN="$(awk '/^[[:space:]]*UID_MIN/{print $2}' /etc/login.defs)"
   for ARCH in b64 b32; do
      CALLS=""; for C in delete_module; do ausyscall "$ARCH" "$C" >/dev/null 2>&1 && CALLS="${CALLS:+$CALLS,}$C"; done
      [ -n "$CALLS" ] && printf '%s\n' "-a always,exit -F arch=$ARCH -S $CALLS -F
auid>=$UID_MIN -F auid!=unset -k kernel_modules"
   done >> /etc/audit/rules.d/50-kernel_modules.rules
}
```

2. Merge and load the rules into active configuration:

```text
# augenrules --load
```

3. Check if reboot is required:

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.2.3.34 Ensure the audit task list is configured (Automated)

Level: L2

Comment out any -a task,never or -a never,task line (including the -A form) in
the audit rules files:

```text
# sed -ri 's/^(\s*-[aA]\s*(task,never|never,task)\b.*)$/# \1/' /etc/audit/rules.d/*.rules
```

Merge and load the rules, then reboot so that every process, including services started
at boot, is created with system-call auditing enabled:

```text
# augenrules --load
# reboot
```

## 6.2.3.35 Ensure the audit configuration is loaded regardless of errors (Automated)

Level: L2

Edit or create the file /etc/audit/rules.d/01-initialize.rules and add the
line -c at the end of the file:
Example:

```text
# printf '%s\n' "" "-c" >> /etc/audit/rules.d/01-initialize.rules
```

Load audit rules
Merge and load the rules into active configuration:

```text
# augenrules --load
```

Check if reboot is required.

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.2.3.36 Ensure the audit configuration is immutable (Automated)

Level: L2

Edit or create the file /etc/audit/rules.d/99-finalize.rules and add the line
-e 2 at the end of the file:
Example:

```text
# printf '%s\n' "" "-e 2" >> /etc/audit/rules.d/99-finalize.rules
```

Load audit rules
Merge and load the rules into active configuration:

```text
# augenrules --load
```

Check if reboot is required.

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.2.3.37 Ensure the running and on disk configuration is the same (Automated)

Level: L2

If the rules are not aligned across all three areas (the *.rules files in
/etc/audit/rules.d/, the merged /etc/audit/audit.rules, and the running
kernel configuration), run the following command to merge and load all rules:

```text
# augenrules --load
```

Check if reboot is required:

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then echo "Reboot required to load rules"; fi
```

## 6.2.4.1 Ensure the audit log file directory mode is configured (Automated)

Level: L2

Run the following command to configure the audit log directory to have a mode of 0750
or more restrictive:

```text
# chmod g-w,o-rwx "$(dirname "$(awk -F= '/^\s*log_file\s*/{print $2}' /etc/audit/auditd.conf | xargs)")"
```

## 6.2.4.2 Ensure audit log files mode is configured (Automated)

Level: L2

Run the following command to remove more permissive mode than 0640 from audit log
files:

```text
# [ -f /etc/audit/auditd.conf ] && find "$(dirname "$(awk -F= '/^\s*log_file\s*/{print $2}' /etc/audit/auditd.conf | xargs)")" -maxdepth 1 -type f -perm /0137 -exec chmod u-x,g-wx,o-rwx {} +
```

## 6.2.4.3 Ensure audit log files owner is configured (Automated)

Level: L2

Run the following command to configure the audit log files to be owned by the root
user:

```text
# [ -f /etc/audit/auditd.conf ] && find "$(dirname "$(awk -F= '/^\s*log_file\s*/{print $2}' /etc/audit/auditd.conf | xargs)")" -maxdepth 1 -type f ! -user root -exec chown root {} +
```

## 6.2.4.4 Ensure audit log files group owner is configured (Automated)

Level: L2

1. Run the following command to configure the audit log files to be group-owned by
the root group:

```text
# [ -f /etc/audit/auditd.conf ] && find "$(dirname "$(awk -F= '/^\s*log_file\s*/{print $2}' /etc/audit/auditd.conf | xargs)")" -maxdepth 1 -type f \( ! -group root -a ! -group adm \) -exec chgrp root {} +
```

2. Run the following command to set the log_group parameter in the audit
configuration file to log_group = root:

```text
# sed -ri 's/^\s*#?\s*log_group\s*=\s*\S+(\s*#.*)?.*$/log_group = root\1/' /etc/audit/auditd.conf
```

3. Run the following command to restart the audit daemon to reload the
configuration file:

```text
# service auditd restart
```

Note:
• If the audit log file directory is not configured (log_file is
unset in /etc/audit/auditd.conf), set a valid
log_file location before applying the steps above.
• The adm group is also accepted. On Amazon Linux 2023,
cloud-init adds the default user ec2-user to adm, so use
log_group = adm only where every member of adm may
read the audit logs.

## 6.2.4.5 Ensure audit configuration files mode is configured (Automated)

Level: L2

Run the following command to remove more permissive mode than 0640 from the audit
configuration files:

```text
# find /etc/audit/ -type f \( -name '*.conf' -o -name '*.rules' \) -exec chmod u-x,g-wx,o-rwx {} +
```

Note: Rules files created by the remediations in "Configure auditd Rules" (for
example /etc/audit/rules.d/50-*.rules) take the shell's umask; with
the default umask 0022 they are created with mode 0644. Run this
remediation after those remediations.

## 6.2.4.6 Ensure audit configuration files owner is configured (Automated)

Level: L2

Run the following command to change ownership to root user:

```text
# find /etc/audit/ -type f \( -name '*.conf' -o -name '*.rules' \) ! -user root -exec chown root {} +
```

## 6.2.4.7 Ensure audit configuration files group owner is configured (Automated)

Level: L2

Run the following command to change group to root:

```text
# find /etc/audit/ -type f \( -name '*.conf' -o -name '*.rules' \) ! -group root -exec chgrp root {} +
```

## 6.2.4.8 Ensure audit tools mode is configured (Automated)

Level: L2

Run the following command to remove more permissive mode from the audit tools:

```text
# chmod go-w /sbin/auditctl /sbin/aureport /sbin/ausearch /sbin/autrace /sbin/auditd /sbin/augenrules
```

## 6.2.4.9 Ensure audit tools owner is configured (Automated)

Level: L2

Run the following command to change the owner of the audit tools to the root user:

```text
# chown root /sbin/auditctl /sbin/aureport /sbin/ausearch /sbin/autrace /sbin/auditd /sbin/augenrules
```

## 6.2.4.10 Ensure audit tools group owner is configured (Automated)

Level: L2

Run the following command to change group ownership to the group root:

```text
# chgrp root /sbin/auditctl /sbin/aureport /sbin/ausearch /sbin/autrace /sbin/auditd /sbin/augenrules
```

## 6.3.1 Ensure AIDE is installed (Automated)

Level: L1

1. Run the following command to install aide:

```text
# dnf install aide
```

2. Configure aide as appropriate for your environment. Consult the aide
documentation for options.
3. Run the following command to initialize aide:

```text
# aide --init
```

4. Run the following command to create a baseline copy of the AIDE database:

```text
# mv /var/lib/aide/aide.db.new.gz /var/lib/aide/aide.db.gz
```

## 6.3.2 Ensure filesystem integrity is regularly checked (Automated)

Level: L1

Configure a systemd timer to run a periodic AIDE integrity check.
1. Create the file /etc/systemd/system/aidecheck.service with the
following content:

```text
[Unit]
Description=Aide Check
[Service]
Type=oneshot
ExecStart=/usr/sbin/aide --check
```

2. Create the file /etc/systemd/system/aidecheck.timer with the following
content:

```text
[Unit]
Description=Aide check every day at 5AM
[Timer]
OnCalendar=*-*-* 05:00:00
Persistent=true
Unit=aidecheck.service
[Install]
WantedBy=timers.target
```

3. Run the following commands to set access on the unit files, reload systemd, and
enable the timer:

```text
# chown root:root /etc/systemd/system/aidecheck.service /etc/systemd/system/aidecheck.timer
# chmod 0644 /etc/systemd/system/aidecheck.service /etc/systemd/system/aidecheck.timer
# systemctl daemon-reload
# systemctl enable --now aidecheck.timer
```

## 6.3.3 Ensure cryptographic mechanisms are used to protect the integrity of audit tools (Automated)

Level: L1

1. Run the following command to determine the absolute path to the non-symlinked
version of the audit tools:

```text
# readlink -f /sbin
```

The output will be either /usr/sbin or /sbin. On Amazon Linux 2023 /sbin is a
symlink to /usr/sbin, so the command returns /usr/sbin. Use the path returned.
2. Edit /etc/aide.conf and add or update the following selection lines, replacing
\<PATH\> with the path returned by the command above:

```text
# Audit Tools
<PATH>/auditctl p+i+n+u+g+s+b+acl+xattrs+sha512
<PATH>/auditd p+i+n+u+g+s+b+acl+xattrs+sha512
<PATH>/ausearch p+i+n+u+g+s+b+acl+xattrs+sha512
<PATH>/aureport p+i+n+u+g+s+b+acl+xattrs+sha512
<PATH>/autrace p+i+n+u+g+s+b+acl+xattrs+sha512
<PATH>/augenrules p+i+n+u+g+s+b+acl+xattrs+sha512
```

Example:

```text
# printf '\n%s' "# Audit Tools" "$(readlink -f /sbin/auditctl) p+i+n+u+g+s+b+acl+xattrs+sha512" "$(readlink -f /sbin/auditd) p+i+n+u+g+s+b+acl+xattrs+sha512" "$(readlink -f /sbin/ausearch) p+i+n+u+g+s+b+acl+xattrs+sha512" "$(readlink -f /sbin/aureport) p+i+n+u+g+s+b+acl+xattrs+sha512" "$(readlink -f /sbin/autrace) p+i+n+u+g+s+b+acl+xattrs+sha512" "$(readlink -f /sbin/augenrules) p+i+n+u+g+s+b+acl+xattrs+sha512" >> /etc/aide.conf
```

Note: /etc/aide.conf may include other configuration files with an
@@x_include statement, for example @@x_include /etc/aide.conf.d
^[a-zA-Z0-9_-]+$, and the selection lines may be placed in an included
file:
• @@x_include FILE and @@x_include DIRECTORY
REGEX include configuration files in the same way as
@@include, except that an executable configuration file is
run and its output is used as configuration.
• If an executable configuration file exits with a status greater
than zero, or writes to stderr, AIDE stops with an error.
• For security reasons, the directory and each executable
configuration file must be owned by the current user and
must not be group or world writable.

## 6.3.4 Ensure report_url is configured (Automated)

Level: L1

Edit /etc/aide.conf and add a report_url directive that writes the check report to
the system log, using a syslog facility that the system logging service is configured to
collect (the local-use facilities LOG_LOCAL0 through LOG_LOCAL7 are commonly used
for this):

```text
report_url=syslog:<facility>
```

Example:

```text
report_url=syslog:LOG_LOCAL0
```

AIDE supports multiple report_url destinations, so an existing destination (such as
report_url=file:@@{LOGDIR}/aide.log) may be kept alongside the syslog
entry. Ensure the system logging service is configured to collect and retain the selected
facility (see the logging recommendations) so the report is captured in the central log
stream.
Note: The comment in the packaged /etc/aide.conf that marks
report_url=syslog: as not implemented is out of date: AIDE 0.18.6 on
Amazon Linux 2023 supports it. On Amazon Linux 2023 /dev/log is
provided by systemd-journald.

## 7.1.1 Ensure access to /etc/passwd is configured (Automated)

Level: L1

Run the following commands to remove excess permissions, set owner, and set group
on /etc/passwd:

```text
# chmod u-x,go-wx /etc/passwd
# chown root:root /etc/passwd
```

## 7.1.2 Ensure access to /etc/passwd- is configured (Automated)

Level: L1

Run the following commands to remove excess permissions, set owner, and set group
on /etc/passwd-:

```text
# chmod u-x,go-wx /etc/passwd-
# chown root:root /etc/passwd-
```

## 7.1.3 Ensure access to /etc/group is configured (Automated)

Level: L1

Run the following commands to remove excess permissions, set owner, and set group
on /etc/group:

```text
# chmod u-x,go-wx /etc/group
# chown root:root /etc/group
```

## 7.1.4 Ensure access to /etc/group- is configured (Automated)

Level: L1

Run the following commands to remove excess permissions, set owner, and set group
on /etc/group-:

```text
# chmod u-x,go-wx /etc/group-
# chown root:root /etc/group-
```

## 7.1.5 Ensure access to /etc/shadow is configured (Automated)

Level: L1

Run the following commands to set mode, owner, and group on /etc/shadow:

```text
# chown root:root /etc/shadow
# chmod 0000 /etc/shadow
```

## 7.1.6 Ensure access to /etc/shadow- is configured (Automated)

Level: L1

Run the following commands to set mode, owner, and group on /etc/shadow-:

```text
# chown root:root /etc/shadow-
# chmod 0000 /etc/shadow-
```

## 7.1.7 Ensure access to /etc/gshadow is configured (Automated)

Level: L1

Run the following commands to set mode, owner, and group on /etc/gshadow:

```text
# chown root:root /etc/gshadow
# chmod 0000 /etc/gshadow
```

## 7.1.8 Ensure access to /etc/gshadow- is configured (Automated)

Level: L1

Run the following commands to set mode, owner, and group on /etc/gshadow-:

```text
# chown root:root /etc/gshadow-
# chmod 0000 /etc/gshadow-
```

## 7.1.9 Ensure access to /etc/shells is configured (Automated)

Level: L1

Run the following commands to remove excess permissions, set owner, and set group
on /etc/shells:

```text
# chmod u-x,go-wx /etc/shells
# chown root:root /etc/shells
```

## 7.1.10 Ensure access to /etc/security/opasswd is configured (Automated)

Level: L1

Run the following commands to remove excess permissions, set owner, and set group
on /etc/security/opasswd and /etc/security/opasswd.old if they exist:

```text
# [ -e "/etc/security/opasswd" ] && chmod u-x,go-rwx /etc/security/opasswd
# [ -e "/etc/security/opasswd" ] && chown root:root /etc/security/opasswd
# [ -e "/etc/security/opasswd.old" ] && chmod u-x,go-rwx /etc/security/opasswd.old
# [ -e "/etc/security/opasswd.old" ] && chown root:root /etc/security/opasswd.old
```

## 7.1.11 Ensure world writable files and directories are secured (Automated)

Level: L1

• World Writable Files:
• It is recommended that write access is removed from other with the
command chmod o-w \<filename\>, but always consult relevant vendor
documentation to avoid breaking any application dependencies on a given
file.
• World Writable Directories:
• Set the sticky bit on all world writable directories with the command chmod
a+t \<directory_name\>.
Run the following script to:
• Remove other write permission from any world writable files.
• Add the sticky bit to all world writable directories.

```text
#!/usr/bin/env bash
{
   l_smask='01000' a_file=() a_dir=()
   a_path=(-path "*/containers/storage/*" -o -path "*/containerd/*" -o -path "*/kubelet/*" -o -path "*/docker/*" -o -path "/sys/*" -o -path "/snap/*" -o -path "/boot/efi/*")
   l_exclude="nfs|proc|cifs|smb|vfat|iso9660|efivarfs|selinuxfs|ncpfs"
   l_exclude2="\/run|\/tmp|\/var\/tmp"
   while IFS= read -r l_mount; do
      while IFS= read -r -d $'\0' l_file; do
         l_mode="$(stat -Lc '%#a' "$l_file" 2>/dev/null)"
         if [ -f "$l_file" ]; then # Remove excess permissions from WW files
            printf '%s\n' "" " - File: \"$l_file\" is mode: \"$l_mode\"" \
            "  - removing write permission on \"$l_file\" from \"other\""
            chmod o-w "$l_file"
         fi
         if [ -d "$l_file" ]; then # Add sticky bit
            if [ ! $(( $l_mode & $l_smask )) -gt 0 ]; then
               printf '%s\n' "" " - Directory: \"$l_file\" is mode: \"$l_mode\"" \
               "    and doesn't have the sticky bit set" \
               "  - Adding the sticky bit"
               chmod a+t "$l_file"
            fi
         fi
      done < <(find "$l_mount" -mount -xdev \( "${a_path[@]}" \) \
      -prune -o \( -type f -o -type d \) -perm -0002 -print0 2> /dev/null)
   done < <(findmnt -Dkerno fstype,target | \
   awk '($1 !~ /^[[:space:]]*('"$l_exclude"')/ && $2 !~ /^('"$l_exclude2"')(\/|$)/){print $2}')
}
```

## 7.1.12 Ensure no files or directories without an owner and a group exist (Automated)

Level: L1

Remove or set ownership and group ownership of these files and/or directories to an
active user on the system as appropriate.

## 7.1.13 Ensure SUID and SGID files are reviewed (Manual)

Level: L1

Ensure that no rogue SUID or SGID programs have been introduced into the system.
Review the files returned by the action in the Audit section and confirm the integrity of
these binaries.

## 7.2.1 Ensure accounts in /etc/passwd use shadowed passwords (Automated)

Level: L1

Run the following command to set accounts to use shadowed passwords and migrate
passwords in /etc/passwd to /etc/shadow:

```text
# pwconv
```

## 7.2.2 Ensure /etc/shadow password fields are not empty (Automated)

Level: L1

If any accounts in the /etc/shadow file do not have a password, run the following
command to lock the account until it can be determined why it does not have a
password:

```text
# passwd -l <username>
```

Also, check to see if the account is logged in and investigate what it is being used for to
determine if it needs to be forced off.

## 7.2.3 Ensure all groups in /etc/passwd exist in /etc/group (Automated)

Level: L1

Based on the Audit Procedure output, for each local interactive user whose primary
group ID (the fourth field of the user's /etc/passwd entry) has no matching group in
/etc/group, follow local site policy and perform one of the following:
• If the group is legitimate and should exist, create it with the reported GID:

```text
# groupadd -g <GID> <groupname>
```

• If the user should instead belong to an existing group, change the user's primary
group to a valid one:

```text
# usermod -g <groupname> <username>
```

## 7.2.4 Ensure no duplicate UIDs exist (Automated)

Level: L1

Based on the Audit Procedure output, for each UID shared by more than one account,
keep the UID on the correct account and assign a new, unused UID to each of the other
accounts:

```text
# usermod -u <UID> <username>
```

usermod reassigns ownership of files in the account's home directory automatically.
Review any other files owned by the previously shared UID and reassign ownership to
the correct account as appropriate.

## 7.2.5 Ensure no duplicate GIDs exist (Automated)

Level: L1

Based on the Audit Procedure output, for each GID shared by more than one group,
keep the GID on the correct group and assign a new, unused GID to each of the other
groups:

```text
# groupmod -g <GID> <groupname>
```

Review any files group-owned by the previously shared GID and reassign group
ownership to the correct group as appropriate.

## 7.2.6 Ensure no duplicate user names exist (Automated)

Level: L1

Based on the Audit Procedure output, for each duplicated user name, determine which
entry is correct and make each user name unique. Use vipw to safely edit the user
database and either remove the redundant entry or rename it to a unique user name:

```text
# vipw
```

File ownerships will reflect the change automatically as long as each account has a
unique UID.

## 7.2.7 Ensure no duplicate group names exist (Automated)

Level: L1

Based on the Audit Procedure output, for each duplicated group name, determine which
entry is correct and make each group name unique. Use vigr to safely edit the group
database and either remove the redundant entry or rename it to a unique group name:

```text
# vigr
```

File group ownerships will reflect the change automatically as long as each group has a
unique GID.

## 7.2.8 Ensure local interactive user home directories are configured (Automated)

Level: L1

1. If a local interactive user's home directory is undefined and/or does not exist,
follow local site policy and perform one of the following:
• Lock the user account
• Remove the user from the system
• Create a directory for the user. If the home directory is undefined, set it to the
absolute path of that directory:

```text
# usermod --home <directory> <username>
```

2. For each existing home directory reported by the Audit Procedure, make changes
in accordance with local site policy and apply the corresponding action:
• If the directory is not owned by its user, set the owner:

```text
# chown <user> <home_directory>
```

• If the directory is more permissive than mode 0750, remove the excess
permissions:

```text
# chmod g-w,o-rwx <home_directory>
```

## 7.2.9 Ensure local interactive user dot files access is configured (Automated)

Level: L1

Making global modifications to users' files without alerting the user community can result
in unexpected outages and unhappy users. Establish a monitoring policy to report user
dot-file permissions and ownership, and take action in accordance with local site policy.
For each file reported by the Audit Procedure, in the affected user's home directory,
apply the corresponding action:
• If a .forward or .rhosts file exists, review its contents and remove it:

```text
# rm <file>
```

• If the file is more permissive than allowed, remove the excess permissions (0600
or more restrictive for .netrc and .bash_history, 0644 or more restrictive for
other dot files):

```text
# chmod u-x,go-rwx <file>    # .netrc and .bash_history
# chmod u-x,go-wx  <file>    # other dot files
```

• If the file is not owned by its user, set the owner:

```text
# chown <user> <file>
```

• If the file is not group-owned by the user's primary group, set the group:

```text
# chgrp <group> <file>
```
