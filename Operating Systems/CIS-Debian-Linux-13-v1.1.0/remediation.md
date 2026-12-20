# Remediation steps - CIS Debian Linux 13 Benchmark v1.1.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1.1.1 Ensure cramfs kernel module is not available (Automated)

Level: L1

Unload and disable the cramfs kernel module.
1. Run the following commands to unload the cramfs kernel module:

```text
# modprobe -r cramfs 2>/dev/null
# rmmod cramfs 2>/dev/null
```

2. Perform the following to disable the cramfs kernel module:
Create a file ending in .conf with install cramfs /bin/false in the
/etc/modprobe.d/ directory.
Example:

```text
# printf '%s\n' "" "install cramfs /bin/false" >> /etc/modprobe.d/60-cramfs.conf
```

Create a file ending in .conf with blacklist cramfs in the /etc/modprobe.d/
directory.
Example:

```text
# printf '%s\n' "" "blacklist cramfs" >> /etc/modprobe.d/60-cramfs.conf
```

## 1.1.1.2 Ensure freevxfs kernel module is not available (Automated)

Level: L1

Unload and disable the freevxfs kernel module.
1. Run the following commands to unload the freevxfs kernel module:

```text
# modprobe -r freevxfs 2>/dev/null
# rmmod freevxfs 2>/dev/null
```

2. Perform the following to disable the freevxfs kernel module:
Create a file ending in .conf with install freevxfs /bin/false in the
/etc/modprobe.d/ directory.
Example:

```text
# printf '%s\n' "" "install freevxfs /bin/false" >> /etc/modprobe.d/60-freevxfs.conf
```

Create a file ending in .conf with blacklist freevxfs in the /etc/modprobe.d/
directory.
Example:

```text
# printf '%s\n' "" "blacklist freevxfs" >> /etc/modprobe.d/60-freevxfs.conf
```

## 1.1.1.3 Ensure hfs kernel module is not available (Automated)

Level: L1

Unload and disable the hfs kernel module.
1. Run the following commands to unload the hfs kernel module:

```text
# modprobe -r hfs 2>/dev/null
# rmmod hfs 2>/dev/null
```

2. Perform the following to disable the hfs kernel module:
Create a file ending in .conf with install hfs /bin/false in the /etc/modprobe.d/
directory.
Example:

```text
# printf '%s\n' "" "install hfs /bin/false" >> /etc/modprobe.d/60-hfs.conf
```

Create a file ending in .conf with blacklist hfs in the /etc/modprobe.d/ directory.
Example:

```text
# printf '%s\n' "" "blacklist hfs" >> /etc/modprobe.d/60-hfs.conf
```

## 1.1.1.4 Ensure hfsplus kernel module is not available (Automated)

Level: L1

Unload and disable the hfsplus kernel module.
1. Run the following commands to unload the hfsplus kernel module:

```text
# modprobe -r hfsplus 2>/dev/null
# rmmod hfsplus 2>/dev/null
```

2. Perform the following to disable the hfsplus kernel module:
Create a file ending in .conf with install hfsplus /bin/false in the
/etc/modprobe.d/ directory.
Example:

```text
# printf '%s\n' "" "install hfsplus /bin/false" >> /etc/modprobe.d/60-hfsplus.conf
```

Create a file ending in .conf with blacklist hfsplus in the /etc/modprobe.d/
directory.
Example:

```text
# printf '%s\n' "" "blacklist hfsplus" >> /etc/modprobe.d/60-hfsplus.conf
```

## 1.1.1.5 Ensure jffs2 kernel module is not available (Automated)

Level: L1

Unload and disable the jffs2 kernel module.
1. Run the following commands to unload the jffs2 kernel module:

```text
# modprobe -r jffs2 2>/dev/null
# rmmod jffs2 2>/dev/null
```

2. Perform the following to disable the jffs2 kernel module:
Create a file ending in .conf with install jffs2 /bin/false in the
/etc/modprobe.d/ directory.
Example:

```text
# printf '%s\n' "" "install jffs2 /bin/false" >> /etc/modprobe.d/60-jffs2.conf
```

Create a file ending in .conf with blacklist jffs2 in the /etc/modprobe.d/
directory.
Example:

```text
# printf '%s\n' "" "blacklist jffs2" >> /etc/modprobe.d/60-jffs2.conf
```

## 1.1.1.6 Ensure overlay kernel module is not available (Automated)

Level: L2

Unload and disable the overlay kernel module.
1. Run the following commands to unload the overlay kernel module:

```text
# modprobe -r overlay 2>/dev/null
# rmmod overlay 2>/dev/null
```

2. Perform the following to disable the overlay kernel module:
Create a file ending in .conf with install overlay /bin/false in the
/etc/modprobe.d/ directory
Example:

```text
# printf '%s\n' "" "install overlay /bin/false" >> /etc/modprobe.d/60-overlay.conf
```

Create a file ending in .conf with blacklist overlay in the /etc/modprobe.d/
directory
Example:

```text
# printf '%s\n' "" "blacklist overlay" >> /etc/modprobe.d/60-overlay.conf
```

## 1.1.1.7 Ensure squashfs kernel module is not available (Automated)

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

## 1.1.1.8 Ensure udf kernel module is not available (Automated)

Level: L2

Unload and disable the udf kernel module.
1. Run the following commands to unload the udf kernel module:

```text
# modprobe -r udf 2>/dev/null
# rmmod udf 2>/dev/null
```

2. Perform the following to disable the udf kernel module:
Create a file ending in .conf with install udf /bin/false in the /etc/modprobe.d/
directory
Example:

```text
# printf '%s\n' "" "install udf /bin/false" >> /etc/modprobe.d/60-udf.conf
```

Create a file ending in .conf with blacklist udf in the /etc/modprobe.d/ directory
Example:

```text
# printf '%s\n' "" "blacklist udf" >> /etc/modprobe.d/60-udf.conf
```

## 1.1.1.9 Ensure firewire-core kernel module is not available (Automated)

Level: L1 Server , L2 Workstation

Unload and disable the firewire-core kernel module.
1. Run the following commands to unload the firewire-core kernel module:

```text
# modprobe -r firewire-core 2>/dev/null
# rmmod firewire-core 2>/dev/null
```

2. Perform the following to disable the firewire-core kernel module:
Create a file ending in .conf with install firewire-core /bin/false in the
/etc/modprobe.d/ directory
Example:

```text
# printf '%s\n' "" "install firewire-core /bin/false" >> /etc/modprobe.d/60-firewire-core.conf
```

Create a file ending in .conf with blacklist firewire-core in the
/etc/modprobe.d/ directory
Example:

```text
# printf '%s\n' "" "blacklist firewire-core" >> /etc/modprobe.d/60-firewire-core.conf
```

## 1.1.1.10 Ensure usb-storage kernel module is not available (Automated)

Level: L1 Server , L2 Workstation

Unload and disable the usb-storage kernel module.
1. Run the following commands to unload the usb-storage kernel module:

```text
# modprobe -r usb-storage 2>/dev/null
# rmmod usb-storage 2>/dev/null
```

2. Perform the following to disable the usb-storage kernel module:
Create a file ending in .conf with install usb_storage /bin/false in the
/etc/modprobe.d/ directory
Example:

```text
# printf '%s\n' "" "install usb_storage /bin/false" >> /etc/modprobe.d/60-usb-storage.conf
```

Create a file ending in .conf with blacklist usb_storage in the /etc/modprobe.d/
directory
Example:

```text
# printf '%s\n' "" "blacklist usb_storage" >> /etc/modprobe.d/60-usb-storage.conf
```

## 1.1.1.11 Ensure unused filesystems kernel modules are not available (Manual)

Level: L1

- IF - the module is available in the running kernel:
• Unload the filesystem kernel module from the kernel
• Create a file ending in .conf with install filesystem kernel modules /bin/false
in the /etc/modprobe.d/ directory
• Create a file ending in .conf with deny list filesystem kernel modules in the
/etc/modprobe.d/ directory
WARNING: unloading, disabling or denylisting filesystem modules that are in use on the
system may be FATAL. It is extremely important to thoroughly review the filesystems
returned by the audit before following the remediation procedure.
Example of unloading the gfs2kernel module:

```text
# modprobe -r gfs2 2>/dev/null
# rmmod gfs2 2>/dev/null
```

Example of fully disabling the gfs2 kernel module:

```text
# printf '%s\n' "" "blacklist gfs2" "install gfs2 /bin/false" >> /etc/modprobe.d/gfs2.conf
```

Note:
• Disable a kernel module by modifying the command above for each unused
filesystem kernel module
• The example gfs2 must be updated with the appropriate module name for the
command or example script bellow to run correctly.
Below is an example script that can be modified to use on various filesystem
kernel modules manual remediation process:
Example Script

```text
#!/usr/bin/env bash
{
   a_output2=(); a_output3=(); l_dl="" # Initialize arrays and clear variables
   l_mod_name="gfs2" # set module name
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
         modprobe -r "$l_mod_name" 2>/dev/null; rmmod "$l_mod_name"
2>/dev/null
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
      if [ -d "$l_mod_base_directory/${l_mod_name/-/\/}" ] && [ -n "$(ls -A "$l_mod_base_directory/${l_mod_name/-/\/}")" ]; then
         a_output3+=("  - \"$l_mod_base_directory\"")
         [[ "$l_mod_name" =~ overlay ]] && l_mod_name="${l_mod_name::-2}"
         [ "$l_dl" != "y" ] && f_module_fix
      else
         echo -e " - kernel module: \"$l_mod_name\" doesn't exist in \"$l_mod_base_directory\""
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
tmpfs /tmp tmpfs     defaults,rw,nosuid,nodev,noexec,relatime,size=2G  0 0
```

Note: the size=2G is an example of setting a specific size for tmpfs.
Example of using a volume or disk with specific mount options. The source location of
the volume or disk will vary depending on your environment:

```text
<device> /tmp    <fstype>    defaults,nodev,nosuid,noexec   0 0
```

Note: Using Btrfs subvolumes instead of traditional disk partitions changes how disk
space is allocated and enforced, quotas may need to be configured to enforce storage
limits and prevent resource exhaustion.

## 1.1.2.1.2 Ensure nodev option set on /tmp partition (Automated)

Level: L1

- IF - a separate partition exists for /tmp.
Edit the /etc/fstab file and add nodev to the fourth field (mounting options) for the
/tmp partition.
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

- IF - a separate partition exists for /tmp.
Edit the /etc/fstab file and add nosuid to the fourth field (mounting options) for the
/tmp partition.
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

- IF - a separate partition exists for /tmp.
Edit the /etc/fstab file and add noexec to the fourth field (mounting options) for the
/tmp partition.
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
modify /etc/fstab.
Example:

```text
tmpfs /dev/shm tmpfs
defaults,rw,nosuid,nodev,noexec,relatime,size=2G  0 0
```

Note: Using Btrfs subvolumes instead of traditional disk partitions changes how disk
space is allocated and enforced, quotas may need to be configured to enforce storage
limits and prevent resource exhaustion.

## 1.1.2.2.2 Ensure nodev option set on /dev/shm partition (Automated)

Level: L1

- IF - a separate partition exists for /dev/shm.
Edit the /etc/fstab file and add nodev to the fourth field (mounting options) for the
/dev/shm partition. See the fstab(5) manual page for more information.
Example:

```text
tmpfs /dev/shm    tmpfs     defaults,rw,nosuid,nodev,noexec,relatime  0 0
```

Run the following command to remount /dev/shm with the configured options:

```text
# mount -o remount /dev/shm
```

Note: It is recommended to use tmpfs as the device/filesystem type as /dev/shm is
used as shared memory space by applications.

## 1.1.2.2.3 Ensure nosuid option set on /dev/shm partition (Automated)

Level: L1

- IF - a separate partition exists for /dev/shm.
Edit the /etc/fstab file and add nosuid to the fourth field (mounting options) for the
/dev/shm partition. See the fstab(5) manual page for more information.
Example:

```text
tmpfs /dev/shm    tmpfs     defaults,rw,nosuid,nodev,noexec,relatime  0 0
```

Run the following command to remount /dev/shm with the configured options:

```text
# mount -o remount /dev/shm
```

Note: It is recommended to use tmpfs as the device/filesystem type as /dev/shm is
used as shared memory space by applications.

## 1.1.2.2.4 Ensure noexec option set on /dev/shm partition (Automated)

Level: L1

- IF - a separate partition exists for /dev/shm.
Edit the /etc/fstab file and add noexec to the fourth field (mounting options) for the
/dev/shm partition.
Example:

```text
tmpfs /dev/shm    tmpfs     defaults,rw,nosuid,nodev,noexec,relatime  0 0
```

Run the following command to remount /dev/shm with the configured options:

```text
# mount -o remount /dev/shm
```

Note: It is recommended to use tmpfs as the device/filesystem type as /dev/shm is
used as shared memory space by applications.

## 1.1.2.3.1 Ensure separate partition exists for /home (Automated)

Level: L2

For new installations, during installation create a custom partition setup and specify a
separate partition for /home.
For systems that were previously installed, create a new partition and configure
/etc/fstab as appropriate.
Note: Using Btrfs subvolumes instead of traditional disk partitions changes how disk
space is allocated and enforced, quotas may need to be configured to enforce storage
limits and prevent resource exhaustion.

## 1.1.2.3.2 Ensure nodev option set on /home partition (Automated)

Level: L1

- IF - a separate partition exists for /home.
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

- IF - a separate partition exists for /home.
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

For new installations, during installation create a custom partition setup and specify a
separate partition for /var.
For systems that were previously installed, create a new partition and configure
/etc/fstab as appropriate.
Note: Using Btrfs subvolumes instead of traditional disk partitions changes how disk
space is allocated and enforced, quotas may need to be configured to enforce storage
limits and prevent resource exhaustion.

## 1.1.2.4.2 Ensure nodev option set on /var partition (Automated)

Level: L1

- IF - a separate partition exists for /var.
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

- IF - a separate partition exists for /var.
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

For new installations, during installation create a custom partition setup and specify a
separate partition for /var/tmp.
For systems that were previously installed, create a new partition and configure
/etc/fstab as appropriate.
Note: Using Btrfs subvolumes instead of traditional disk partitions changes how disk
space is allocated and enforced, quotas may need to be configured to enforce storage
limits and prevent resource exhaustion.

## 1.1.2.5.2 Ensure nodev option set on /var/tmp partition (Automated)

Level: L1

- IF - a separate partition exists for /var/tmp.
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

- IF - a separate partition exists for /var/tmp.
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

- IF - a separate partition exists for /var/tmp.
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

For new installations, during installation create a custom partition setup and specify a
separate partition for /var/log .
For systems that were previously installed, create a new partition and configure
/etc/fstab as appropriate.
Note: Using Btrfs subvolumes instead of traditional disk partitions changes how disk
space is allocated and enforced, quotas may need to be configured to enforce storage
limits and prevent resource exhaustion.

## 1.1.2.6.2 Ensure nodev option set on /var/log partition (Automated)

Level: L1

- IF - a separate partition exists for /var/log.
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

- IF - a separate partition exists for /var/log.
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

- IF - a separate partition exists for /var/log.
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

For new installations, during installation create a custom partition setup and specify a
separate partition for /var/log/audit.
For systems that were previously installed, create a new partition and configure
/etc/fstab as appropriate.
Note: Using Btrfs subvolumes instead of traditional disk partitions changes how disk
space is allocated and enforced, quotas may need to be configured to enforce storage
limits and prevent resource exhaustion.

## 1.1.2.7.2 Ensure nodev option set on /var/log/audit partition (Automated)

Level: L1

- IF - a separate partition exists for /var/log/audit.
Edit the /etc/fstab file and add nodev to the fourth field (mounting options) for the
/var/log/audit partition.
Example:

```text
<device> /var/log/audit    <fstype>
defaults,rw,nosuid,nodev,noexec,relatime  0 0
```

Run the following command to remount /var/log/audit with the configured options:

```text
# mount -o remount /var/log/audit
```

## 1.1.2.7.3 Ensure nosuid option set on /var/log/audit partition (Automated)

Level: L1

- IF - a separate partition exists for /var/log/audit.
Edit the /etc/fstab file and add nosuid to the fourth field (mounting options) for the
/var/log/audit partition.
Example:

```text
<device> /var/log/audit    <fstype>
defaults,rw,nosuid,nodev,noexec,relatime  0 0
```

Run the following command to remount /var/log/audit with the configured options:

```text
# mount -o remount /var/log/audit
```

## 1.1.2.7.4 Ensure noexec option set on /var/log/audit partition (Automated)

Level: L1

- IF - a separate partition exists for /var/log/audit.
Edit the /etc/fstab file and add noexec to the fourth field (mounting options) for the
/var/log/audit partition.
Example:

```text
<device> /var/log/audit    <fstype>
defaults,rw,nosuid,nodev,noexec,relatime  0 0
```

Run the following command to remount /var/log/audit with the configured options:

```text
# mount -o remount /var/log/audit
```

## 1.2.1.1 Ensure the source.list and .source files use the Signed-By option (Manual)

Level: L1

Update the file sources.list and any .sources files found in the
/etc/apt/sources.list.d/ directory in accordance with site policy.
Note:
• The suggested filename for new systems is
/etc/apt/sources.list.d/vendor.sources, where vendor is the result of
dpkg-vendor --query Vendor | tr A-Z a-z, in deb822-style format. For
example, Ubuntu uses /etc/apt/sources.list.d/ubuntu.sources.
• It is important to list sources in order of preference, with the most preferred
source listed first. Typically, this will result in sorting by speed from fastest to
slowest (CD-ROM followed by hosts on a local network, followed by distant
Internet hosts, for example).

## 1.2.1.2 Ensure weak dependencies are configured (Automated)

Level: L2

Create a file under /etc/apt/apt.conf.d/ to disable the installation of weak
dependencies:

```text
# printf '%s\n%s\n' "" 'APT::Install-Recommends "0";' 'APT::Install-Suggests "0";' > /etc/apt/apt.conf.d/60-no-weak-dependencies
```

Note: All configuration files under /etc/apt/apt.conf.d/ are sorted in lexicographic
order and where conflicting settings exist the last one will take precedence.

## 1.2.1.3 Ensure access to gpg key files are configured (Automated)

Level: L1

Run the following commands to update the access to any file(s) returned in the audit
steps above:

```text
# chown root:root "/absolute/path/to/file"
# chmod  u-x,go-wx "/absolute/path/to/file"
```

Example

```text
# chown root:root /usr/share/keyrings/debian-archive-trixie-security-automatic.gpg
# chmod  u-x,go-wx /usr/share/keyrings/debian-archive-trixie-security-automatic.gpg
```

Note: APT first checks keys specified with the signed-by option in a repository's
.sources or .list files. If no key is specified there, it falls back to administrator-
managed keyrings in /etc/apt/trusted.gpg.d, then system-wide keyrings in
/usr/share/keyrings.

## 1.2.1.4 Ensure access to /etc/apt/trusted.gpg.d directory is configured (Automated)

Level: L1

Run the following commands to set /etc/apt/trusted.gpg.d Uid and Gid to 0/root
and access to 0755 or more restrictive:

```text
# chown root:root /etc/apt/trusted.gpg.d
# chmod u=rwx,g=rx,o=rx /etc/apt/trusted.gpg.d
```

## 1.2.1.5 Ensure access to /etc/apt/auth.conf.d directory is configured (Automated)

Level: L1

Run the following commands to set permissions on /etc/apt/auth.conf.d/ Uid and
Gid are both 0/root and access is 0755 or more restrictive:

```text
# chown root:root /etc/apt/auth.conf.d
# chmod u=rwx,g=rx,o=rx /etc/apt/auth.conf.d
```

## 1.2.1.6 Ensure access to files in the /etc/apt/auth.conf.d/ directory is configured (Automated)

Level: L1

Run the following commands to set all .conf files in the /etc/apt/auth.conf.d/
directory Uid and Gid both to0/root and mode 0640:

```text
# chown root:root /etc/apt/auth.conf.d/*
# chmod u-x,g-wx,o-rwx /etc/apt/auth.conf.d/*
```

## 1.2.1.7 Ensure access to /usr/share/keyrings directory is configured (Automated)

Level: L1

Run the following commands to set permissions on /usr/share/keyrings Uid and
Gid both 0/root and access is 0755 or more restrictive:

```text
# chown root:root /usr/share/keyrings
# chmod u=rwx,g=rx,o=rx /usr/share/keyrings
```

## 1.2.1.8 Ensure access to /etc/apt/sources.list.d directory is configured (Automated)

Level: L1

Run the following command to set permissions to /etc/apt/sources.list.d Uid and
Gid to 0/root and access to 0755 or more restrictive:

```text
# chown root:root /etc/apt/sources.list.d
# chmod u=rwx,g=rx,o=rx /etc/apt/sources.list.d
```

## 1.2.1.9 Ensure access to files in /etc/apt/sources.list.d are configured (Automated)

Level: L1

Run the following command to set permissions to /etc/apt/sources.list.d directory
Uid and Gid to 0/root and access to 0644 or more restrictive:

```text
# chown root:root /etc/apt/sources.list.d/*
# chmod u-x,go-wx /etc/apt/sources.list.d/*
```

## 1.2.1.10 Ensure repositories are set to https in /etc/apt/sources.list (Automated)

Level: L1

Edit /etc/apt/sources.list and replace http:// with https:// for each repository
URI.
Example — legacy .list format:

```text
deb https://deb.debian.org/debian bookworm main
```

## 1.2.1.11 Ensure repositories are set to https in /etc/apt/sources.list.d directory (Automated)

Level: L1

Edit each file in /etc/apt/sources.list.d/ that contains HTTP repository URIs and
replace http:// with https://.
Example — legacy .list format:

```text
deb https://deb.debian.org/debian bookworm main
```

Example — deb822 .sources format:

```text
URIs: https://deb.debian.org/debian
```

## 1.2.1.12 Ensure AllowInsecureRepositories is configured (Automated)

Level: L1

Create a configuration file to explicitly disable insecure repository access:

```text
# printf '%s\n' "" 'Acquire::AllowInsecureRepositories "0";' >> /etc/apt/apt.conf.d/99-no-insecure-repositories
```

Verify the setting has taken effect:

```text
# apt-config dump | grep AllowInsecureRepositories
```

Note: All configuration files under /etc/apt/apt.conf.d/ are processed in
lexicographic order. Where conflicting settings exist, the last one takes precedence. The
99- prefix ensures this setting overrides any earlier configuration.

## 1.2.1.13 Ensure AllowWeakRepositories is configured (Automated)

Level: L1

Create or append to a configuration file to explicitly disable weak repository signatures:

```text
# printf '%s\n' "" 'Acquire::AllowWeakRepositories "0";' >> /etc/apt/apt.conf.d/99-no-insecure-repositories
```

Verify the setting has taken effect:

```text
# apt-config dump | grep AllowWeakRepositories
```

Note: All configuration files under /etc/apt/apt.conf.d/ are processed in
lexicographic order. Where conflicting settings exist, the last one takes precedence.

## 1.2.1.14 Ensure AllowDowngradeToInsecureRepositories is configured (Automated)

Level: L1

Create or append to a configuration file to explicitly disable insecure repository
downgrade:

```text
# echo 'Acquire::AllowDowngradeToInsecureRepositories "0";' >> /etc/apt/apt.conf.d/99-no-insecure-repositories
```

Verify the setting has taken effect:

```text
# apt-config dump | grep AllowDowngradeToInsecureRepositories
```

Note: All configuration files under /etc/apt/apt.conf.d/ are processed in
lexicographic order. Where conflicting settings exist, the last one takes precedence.

## 1.2.1.15 Ensure Acquire::Check-Date is configured (Automated)

Level: L1

Create or append to a configuration file to explicitly enable date checking:

```text
# printf '%s\n' "" 'Acquire::Check-Date "true";' >> /etc/apt/apt.conf.d/99-no-insecure-repositories
```

Verify the setting has taken effect:

```text
# apt-config dump | grep -Psi -- 'Acquire::Check-Date'
```

Note: All configuration files under /etc/apt/apt.conf.d/ are processed in
lexicographic order. Where conflicting settings exist, the last one takes precedence.

## 1.2.2.1 Ensure updates, patches, and additional security software are installed (Manual)

Level: L1

Run the following commands to update all packages following local site policy guidance
on applying updates and patches:
Run the following command to refresh the local package index from configured
repositories:

```text
# apt update
```

Run one of the following commands to download and install all available updates and
patches:

```text
# apt upgrade
```

- OR -

```text
# apt dist-upgrade
```

Note: When running the command apt dist-upgrade that apt has a "smart" conflict
resolution system, and it will attempt to upgrade the most important packages at the
expense of less important ones if necessary. So, dist-upgrade command may remove
some packages.
Once the update process is complete, verify if a reboot is required to load changes:

```text
# if [ -f /var/run/reboot-required ]; then
     cat /var/run/reboot-required
  fi
```

## 1.3.1.1 Ensure apparmor packages are installed (Automated)

Level: L1

Run the following command to install apparmor and apparmor-utils:

```text
# apt install apparmor apparmor-utils
```

## 1.3.1.2 Ensure AppArmor is enabled (Automated)

Level: L1

Edit /etc/default/grub or a file in /etc/default/grub.d and remove the
apparmor=0 parameter from the GRUB_CMDLINE_LINUX= line.
Run the following commands to update the grub configuration and reboot the system:

```text
# update-grub
# reboot
```

## 1.3.1.3 Ensure all AppArmor Profiles are enforcing (Automated)

Level: L2

First, identify any stub profiles present on the system:

```text
# grep -rl "This profile exist only to give a name" /etc/apparmor.d/
```

For each stub profile returned, either:
• Develop the profile by adding appropriate file, capability, and network rules for
the application, then enforce it individually:

```text
# /usr/sbin/aa-enforce /etc/apparmor.d/<profile-name>
```

• Or remove the stub if the application is not present or needed on the system:

```text
# apt remove <package-name>
```

Once all stub profiles have been developed and enforced, or removed, run the following
to enforce all remaining profiles:

```text
# /usr/sbin/aa-enforce /etc/apparmor.d/*
```

Note: The glob /etc/apparmor.d/* matches top-level profile files as well
as subdirectories (abstractions/, tunables/, abi/, local/). Passing a
subdirectory to aa-enforce may produce warnings but does not affect
profile enforcement. Any unconfined processes may need to have a profile
created or activated for them and then be restarted.

## 1.3.1.4 Ensure kernel.apparmor_restrict_unprivileged_unconfined is enabled (Automated)

Level: L1

1. Set the kernel.apparmor_restrict_unprivileged_unconfined = kernel
parameter to 1 in /etc/sysctl.conf or a file in /etc/sysctl.d/ ending in
.conf:
Example:

```text
# printf "\n%s\n" "kernel.apparmor_restrict_unprivileged_unconfined = 1" >> /etc/sysctl.d/60-kernel_sysctl.conf
```

2. Run the following command to set the active kernel parameter:

```text
# sysctl -w kernel.apparmor_restrict_unprivileged_unconfined=1
```

3. Run the following command to load all system configuration filles:

```text
# sysctl --system
```

Note: If these settings appear in a canonically later file, or later in the same file, these
settings will be overwritten

## 1.4.1 Ensure bootloader password is set (Automated)

Level: L1

Create an encrypted password with grub-mkpasswd-pbkdf2:

```text
# grub-mkpasswd-pbkdf2 --iteration-count=600000 --salt=64
Enter password: <password>
Reenter password: <password>
PBKDF2 hash of your password is <encrypted-password>
```

Add the following into a custom /etc/grub.d configuration file:

```text
set superusers="<username>"
password_pbkdf2 <username> <encrypted-password>
```

The superuser/user information and password should not be contained in the
/etc/grub.d/00_header file as this file could be overwritten in a package update.
If there is a requirement to be able to boot/reboot without entering the password, edit
/etc/grub.d/10_linux and add --unrestricted to the line CLASS=
Example:

```text
CLASS="--class gnu-linux --class gnu --class os --unrestricted"
```

Run the following command to update the grub2 configuration:

```text
# update-grub
```

## 1.4.2 Ensure access to bootloader config is configured (Automated)

Level: L1

Run the following commands to set permissions on your grub configuration:

```text
# chown root:root /boot/grub/grub.cfg
# chmod u-x,go-rwx /boot/grub/grub.cfg
```

## 1.5.1 Ensure fs.protected_hardlinks is configured (Automated)

Level: L1

1. Review all files being used by systemd-sysctl and comment out or remove all
fs.protected_hardlinks lines that are not fs.protected_hardlinks=1.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="fs.protected_hardlinks" l_value="1"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(0|[2-9]|1[0-9]+)/s/^/# /' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit or
add the following line:

```text
fs.protected_hardlinks = 1
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "fs.protected_hardlinks = 1" >> /etc/sysctl.d/60-fs_sysctl.conf
```

Note: If the UFW file was the first file listed in the audit, the entry will be
commented out as part of the first step, however updating Uncomplicated
Firewall (UFW) may update this change. In this case the updated entry will
supersede the entry being created as part of this step.
3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 1.5.2 Ensure fs.protected_symlinks is configured (Automated)

Level: L2

1. Review all files being used by systemd-sysctl and comment out or remove all
fs.protected_symlinks lines that are not fs.protected_symlinks=1.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="fs.protected_symlinks" l_value="1"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(0|[2-9]|1[0-9]+)/s/^/# /' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit or
add the following line:

```text
fs.protected_symlinks = 1
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "fs.protected_symlinks = 1" >> /etc/sysctl.d/60-fs_sysctl.conf
```

Note: If the UFW file was the first file listed in the audit, the entry will be
commented out as part of the first step, however updating Uncomplicated
Firewall (UFW) may update this change. In this case the updated entry will
supersede the entry being created as part of this step.
3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 1.5.3 Ensure kernel.yama.ptrace_scope is configured (Automated)

Level: L1

1. Run the following script to comment out any non-compliant
kernel.yama.ptrace_scope entries from all sysctl configuration files
enumerated by systemd-sysctl:
Example script:

```text
#!/usr/bin/env bash
{
   l_option="kernel.yama.ptrace_scope" l_value="(1|2|3)"
   l_grep="${l_option//./(\\.|\\/)}"; a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Pios '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Pivq '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(0|[4-9]|[1-9][0-9]+)/s/^/# /' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .confand edit or
add the following line:

```text
kernel.yama.ptrace_scope = 1
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "kernel.yama.ptrace_scope = 1" >> /etc/sysctl.d/60-kernel_sysctl.conf
```

Note:
• The example uses kernel.yama.ptrace_scope = 1
but value may be set to 1, 2, or 3
• A logic bug in the Linux kernel's
__ptrace_may_access() function (CVE-2026-46333)
allows an unprivileged local user to gain ptrace
access to processes they should not be able to reach.
Setting kernel.yama.ptrace_scope = 2 restricts
ptrace to processes holding CAP_SYS_PTRACE only,
cutting off the exploit path on unpatched systems.
3. Run the following command to load all system configuration files:

```text
# sysctl --system
```

Note: If the UFW file was the first file listed in the audit, the entry will be
commented out as part of the first step, however updating Uncomplicated
Firewall (UFW) may update this change. In this case the updated entry will
supersede the entry being created as part of this step.

## 1.5.4 Ensure fs.suid_dumpable is configured (Automated)

Level: L1

1. Review all files being used by systemd-sysctl and comment out or remove all
fs.suid_dumpable lines that are not fs.suid_dumpable=0.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="fs.suid_dumpable" l_value="0"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit or
add the following line:

```text
fs.suid_dumpable = 0
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "fs.suid_dumpable = 0" >> /etc/sysctl.d/60-fs_sysctl.conf
```

Note: If the UFW file was the first file listed in the audit, the entry will be
commented out as part of the first step, however updating Uncomplicated
Firewall (UFW) may update this change. In this case the updated entry will
supersede the entry being created as part of this step.
3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 1.5.5 Ensure kernel.dmesg_restrict is configured (Automated)

Level: L1

1. Review all files being used by systemd-sysctl and comment out or remove all
kernel.dmesg_restrict lines that are not kernel.dmesg_restrict=1.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="kernel.dmesg_restrict" l_value="1"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(0|[2-9]|1[0-9]+)/s/^/# /' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit or
add the following line:

```text
kernel.dmesg_restrict = 1
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "kernel.dmesg_restrict = 1" >> /etc/sysctl.d/60-kernel_sysctl.conf
```

Note: If the UFW file was the first file listed in the audit, the entry will be
commented out as part of the first step, however updating Uncomplicated
Firewall (UFW) may update this change. In this case the updated entry will
supersede the entry being created as part of this step.
3. Run the following command to load all system configuration files:

```text
# sysctl --system
```

## 1.5.6 Ensure prelink is not installed (Automated)

Level: L1

Run the following command to restore binaries to normal:

```text
# prelink -ua
```

Uninstall prelink using the appropriate package manager or manual installation:

```text
# apt purge prelink
```

## 1.5.7 Ensure Automatic Error Reporting is configured (Automated)

Level: L1

Edit /etc/default/apport and add or edit the enabled parameter to equal 0:

```text
enabled=0
```

Run the following commands to stop and mask the apport service

```text
# systemctl stop apport.service
# systemctl mask apport.service
```

- OR -
Run the following command to remove the apport package:

```text
# apt purge apport
```

## 1.5.8 Ensure kernel.kptr_restrict is configured (Automated)

Level: L1

1. Review all files being used by systemd-sysctl and comment out or remove all
kernel.kptr_restrict lines that are not kernel.kptr_restrict=1 or
kernel.kptr_restrict=2.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="kernel.kptr_restrict" l_value="(1|2)"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Pios '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Pios '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Pivq '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(0|[3-9]|[1-9][0-9]+)/s/^/# /' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit or
add the following line:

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
3. Run the following command to load all system configuration files:

```text
# sysctl --system
```

Note: If the UFW file was the first file listed in the audit, the entry will be
commented out as part of the first step, however updating Uncomplicated
Firewall (UFW) may update this change. In this case the updated entry will
supersede the entry being created as part of this step.

## 1.5.9 Ensure kernel.randomize_va_space is configured (Automated)

Level: L1

1. Review all files being used by systemd sysctl and comment out or remove all
kernel.randomize_va_space lines that are not
kernel.randomize_va_space=2.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="kernel.randomize_va_space" l_value="2"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*([01]|[3-9]|1[0-9]+)/s/^/# /' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit or
add the following line:

```text
kernel.randomize_va_space = 2
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "kernel.randomize_va_space = 2" >> /etc/sysctl.d/60-kernel_sysctl.conf
```

Note: If the UFW file was the first file listed in the audit, the entry will be
commented out as part of the first step, however updating Uncomplicated
Firewall (UFW) may update this change. In this case the updated entry will
supersede the entry being created as part of this step.
3. Run the following command to load all system configuration filles:

```text
# sysctl --system
```

## 1.5.10 Ensure core file size is configured (Automated)

Level: L1

1. Run the following command to comment out any entries that include a hard
value for core greater than 0 in /etc/security/limits.conf and any file(s) in
the /etc/security/limits.d/ directory.
Example:

```text
# sed -ri '/^\s*[^#\n\r]+\s+hard\s+core\s+([1-9][0-9]*)/s/^/# /' /etc/security/limits.conf  /etc/security/limits.d/*
```

2. Create or edit a file in /etc/security/limits.d/ and add the following line:

```text
* hard core 0
```

Example:

```text
# printf '%s\n' "" "* hard core 0" >> /etc/security/limits.d/60-limits.conf
```

## 1.5.11 Ensure systemd-coredump ProcessSizeMax is configured (Automated)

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

2. Create or edit a file in the /etc/systemd/coredump.conf.d directory ending in
.conf and edit or add the following line to the [Coredump] section:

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

## 1.5.12 Ensure systemd-coredump Storage is configured (Automated)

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

2. Create or edit a file in the /etc/systemd/coredump.conf.d directory ending in
.conf and edit or add the following line to the [Coredump] section:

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

## 1.6.1 Ensure /etc/motd is configured (Automated)

Level: L1

Edit the file found in /etc/motd.d/* with the appropriate contents according to your
site policy, remove any instances of \m , \r , \s , \v or references to the OS platform
Run the following command to identify files that still contain system information:

```text
# grep -Psi -- "(\\\v|\\\r|\\\m|\\\s|\b$(grep '^ID=' /etc/os-release | cut -d= -f2 | sed -e 's/"//g')\b)" /etc/motd /etc/motd.d/* 2>/dev/null
```

- OR -
- IF - the motd is not used, this file can be removed.
Run the following command to remove the motd file:

```text
# rm /etc/motd
```

## 1.6.2 Ensure /etc/issue is configured (Automated)

Level: L1

Edit the issue file with the appropriate contents according to your site policy, remove
any instances of \m , \r , \s , \v or references to the OS platform
Example:

```text
# echo "Authorized users only. All activity may be monitored and reported." > /etc/issue
```

Note:
• Files in /etc/issue.d override files with the same name in /usr/lib/issue.d
and /run/issue.d. Files in /run/issue.d override files with the same name in
/usr/lib/issue.d.
o Files in /etc/issue.d are reserved for the local administrator, who may
use this logic to override the files installed by vendor packages.
o All configuration files are sorted by their filename in lexicographic order,
regardless of which of the directories they reside in.

## 1.6.3 Ensure /etc/issue.net is configured (Automated)

Level: L1

Edit the /etc/issue.net file with the appropriate contents according to your site policy,
remove any instances of \m , \r , \s , \v or references to the OS platform
Example:

```text
# echo "Authorized users only. All activity may be monitored and reported." > /etc/issue.net
```

## 1.6.4 Ensure pam_motd is configured (Automated)

Level: L1

Edit the MOTD file with the appropriate contents according to your site policy, remove any
instances of \m , \r , \s , \v or references to the OS platform
Note: On systems where /etc/pam.d/sshd and /etc/pam.d/login
configure pam_motd.so with motd=/run/motd.dynamic, the login banner
is regenerated at each login by the scripts in /etc/update-motd.d/.
Review those scripts (e.g. 10-uname) and remove or edit any that
reintroduce OS/kernel/platform-identifying information, then confirm the
regenerated banner (run-parts /etc/update-motd.d/ | tee
/run/motd.dynamic, or a fresh login) complies with your site policy.

## 1.6.5 Ensure sshd warning Banner is configured (Automated)

Level: L1

Edit the file being called by the Banner argument with the appropriate contents
according to your site policy, remove any instances of \m , \r , \s , \v or references to
the OS platform
Example:

```text
# printf '%s\n' "Authorized users only. All activity may be monitored and reported." > "$(sshd -T | awk '$1 == "banner" {print $2}')"
```

## 1.6.6 Ensure access to /etc/motd is configured (Automated)

Level: L1

Run the following commands to set mode, owner, and group on the appropriate MOTD
file:

```text
# chown root:root </path/to/motd/file>
# chmod u-x,go-wx </path/to/motd/file>
```

Example

```text
# chown root:root $(readlink -e /etc/motd)
# chmod u-x,go-wx $(readlink -e /etc/motd)
```

- OR -
Run the following command to remove the /etc/motd file:

```text
# rm /etc/motd
```

## 1.6.7 Ensure access to /etc/issue is configured (Automated)

Level: L1

Run the following commands to set mode, owner, and group on the appropriate issue
file:

```text
# chown root:root <path/to/issue/file>
# chmod u-x,go-wx <path/to/issue/file>
```

Example

```text
# chown root:root $(readlink -e /etc/issue)
# chmod u-x,go-wx $(readlink -e /etc/issue)
```

## 1.6.8 Ensure access to /etc/issue.net is configured (Automated)

Level: L1

Run the following commands to set mode, owner, and group on /etc/issue.net:

```text
# chown root:root $(readlink -e /etc/issue.net)
# chmod u-x,go-wx $(readlink -e /etc/issue.net)
```

## 1.6.9 Ensure access to pam_motd file is configured (Automated)

Level: L1

Run the following commands to set mode, owner, and group to the pam_motd file:

```text
# chown root:root </path/to/motd/>
# chmod u-x,go-wx </path/to/motd/>
```

Note: The audit procedure command grep -hPo 'motd=\K\S+' /etc/pam.d/* |
sort | uniq output will provide the path to the pam_motd file.
Example

```text
# chown root:root /run/motd.dynamic
# chmod u-x,go-wx /run/motd.dynamic
```

## 1.6.10 Ensure access to sshd warning banner is configured (Automated)

Level: L1

Run the following commands to set the correct owner and permissions on the
configured banner file. Replace \</path/to/sshd_banner\> with the actual path
returned by sshd -T | grep banner:

```text
# chown root:root </path/to/sshd_banner>
# chmod u-x,go-wx </path/to/sshd_banner>
```

Example using the default banner path:

```text
# chown root:root /etc/issue.net
# chmod 644 /etc/issue.net
```

## 1.6.11 Ensure update-notifier-motd.service is not in use (Automated)

Level: L1

- IF - update-notifier-motd.service is installed (Ubuntu), run the following
commands to stop and mask the unit:

```text
# systemctl stop update-notifier-motd.service
# systemctl mask update-notifier-motd.service
```

Note:
• mask is preferred over disable because disable only removes enablement
symlinks; a transient activation (e.g., via the companion timer, or systemctl
start) will still run the unit. mask redirects the unit to /dev/null so it cannot be
started.
• This recommendation does not require removing the update-notifier-common
package. If the package is also undesired, it may be removed with apt purge
update-notifier-common, but that is out of scope for this rule.

## 1.6.12 Ensure update-notifier-motd.timer is not in use (Automated)

Level: L1

- IF - update-notifier-motd.timer is installed (Ubuntu), run the following commands
to stop and mask the unit:

```text
# systemctl stop update-notifier-motd.timer
# systemctl mask update-notifier-motd.timer
```

Note:
• mask is preferred over disable because disable only removes enablement
symlinks; the timer can still be reactivated transiently with systemctl start
update-notifier-motd.timer. mask redirects the unit to /dev/null so it
cannot be started.
• This recommendation does not require removing the update-notifier-common
package. If the package is also undesired, it may be removed with apt purge
update-notifier-common, but that is out of scope for this rule.
• The companion update-notifier-motd.service rule must also be addressed.
Masking only the timer leaves the service available for manual or pam_motd-
triggered execution.

## 1.7.1 Ensure GDM login banner is configured (Automated)

Level: L1

1. Create or edit the file /etc/dconf/profile/user and add the following lines if
they do not exist:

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

3. Create or edit a file in /etc/dconf/db/local.d/locks/ and add the following
lines to lock the login banner configuration:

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

5. Create or edit a local keyfile for machine-wide settings in '/etc/dconf/db/local.d/`
with the following lines to set the login banner configuration:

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
   l_banner="'Authorized uses only. All activity may be monitored and reported'"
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
• banner-message-text should be set in accordance with local site policy
• Users must log out and back in again before the system-wide settings take effect.
• There is no character limit for the banner message. gnome-shell autodetects
longer stretches of text and enters two column mode.
• The banner message cannot be read from an external file

## 1.7.2 Ensure GDM disable-user-list is configured (Automated)

Level: L1

1. Create or edit the file /etc/dconf/profile/user and add the following lines if
they do not exist:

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

3. Create or edit a file in /etc/dconf/db/local.d/locks/ and add the following
lines:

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

5. Create or edit a local keyfile for machine-wide settings in '/etc/dconf/db/local.d/`
with the following lines:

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

Note: Users must log out and back in again before the system-wide settings take effect.

## 1.7.3 Ensure GDM screen lock is configured (Automated)

Level: L1

1. Create or edit the file /etc/dconf/profile/user and add the following lines if
they do not exist:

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

3. Create or edit a file in /etc/dconf/db/local.d/locks/ and add the following
lines to lock the login banner configuration:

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
   l_parameter="idle-delay=uint32" l_value="(0|90[1-9]|9[1-9][0-9]|1[0-9]{3,})"; f_key_file_fix
   l_parameter="lock-delay=uint32" l_value="([6-9]|[1-9][0-9]+)"; f_key_file_fix
}
```

5. Create or edit a local keyfile for machine-wide settings in '/etc/dconf/db/local.d/`
with the following lines:

```text
[org/gnome/desktop/session]
idle-delay=uint32 900
[org/gnome/desktop/screensaver]
lock-delay=uint32 5
```

• idle-delay=uint32 {n} - Number of seconds of inactivity before the screen goes
blank. Should be '900' (15 minutes) or less, and not 0 (disabled)
• lock-delay=uint32 {n} - Number of seconds after the screen is blank before
locking the screen. Should be 5 or less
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

Note: Users must log out and back in again before the system-wide settings take effect.

## 1.7.4 Ensure GDM automount is configured (Automated)

Level: L1 Server , L2 Workstation

1. Create or edit the file /etc/dconf/profile/user and add the following lines if
they do not exist:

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

3. Create or edit a file in /etc/dconf/db/local.d/locks/ and add the following
lines:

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

5. Create or edit a local keyfile for machine-wide settings in '/etc/dconf/db/local.d/`
with the following lines:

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
   if grep -Psq -- '^\h*\[org\/gnome\/desktop\/media-handling\]' "$l_file";
then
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

Note: Users must log out and back in again before the system-wide settings take effect.

## 1.7.5 Ensure GDM autorun-never is configured (Automated)

Level: L1

1. Create or edit the file /etc/dconf/profile/user and add the following lines if
they do not exist:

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

3. Create or edit a file in /etc/dconf/db/local.d/locks/ and add the following
lines:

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

5. Create or edit a local keyfile for machine-wide settings in '/etc/dconf/db/local.d/`
with the following lines:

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
   if grep -Psq -- '^\h*\[org\/gnome\/desktop\/media-handling\]' "$l_file";
then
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

Note: Users must log out and back in again before the system-wide settings take effect.

## 1.7.6 Ensure XDMCP is not enabled (Automated)

Level: L1

Edit all files returned by the audit and remove or commend out the Enable=true line in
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

## 1.7.7 Ensure Xwayland is configured (Automated)

Level: L2

Edit the appropriate GDM configuration file and uncomment or add the following line in
the [daemon] block:
• /etc/gdm3/custom.conf — if the gdm3 package is installed
• /etc/gdm/custom.conf — if the gdm package is installed

```text
WaylandEnable=false
```

Example:

```text
# GDM configuration storage
[daemon]
WaylandEnable=false
[security]
[xdmcp]
[chooser]
[debug]
# Uncomment the line below to turn on debugging
#Enable=true
```

## 2.1.1 Ensure autofs services are not in use (Automated)

Level: L1 Server , L2 Workstation

Run the following commands to stop autofs.service and remove the autofs
package:

```text
# systemctl stop autofs.service
# apt purge autofs
```

- OR -
- IF - the autofs package is required as a dependency:
Run the following commands to stop and mask autofs.service:

```text
# systemctl stop autofs.service
# systemctl mask autofs.service
```

## 2.1.2 Ensure avahi daemon services are not in use (Automated)

Level: L1 Server , L2 Workstation

Run the following commands to stop avahi-daemon.socket and avahi-
daemon.service, and remove the avahi-daemon package:

```text
# systemctl stop avahi-daemon.socket avahi-daemon.service
# apt purge avahi-daemon
```

- OR -
- IF - the avahi-daemon package is required as a dependency:
Run the following commands to stop and mask the avahi-daemon.socket and avahi-
daemon.service:

```text
# systemctl stop avahi-daemon.socket avahi-daemon.service
# systemctl mask avahi-daemon.socket avahi-daemon.service
```

## 2.1.3 Ensure dhcp server services are not in use (Automated)

Level: L1

Run the following commands to stop kea-dhcp-ddns-server.service kea-dhcp4-
server.service kea-dhcp6-server.service and remove kea package:

```text
# systemctl stop kea-dhcp-ddns-server.service kea-dhcp4-server.service kea-dhcp6-server.service
# apt remove kea
```

- OR -
- IF - the kea package is required as a dependency:
Run the following commands to stop and mask dhcpd.service and dhcpd6.service:

```text
# systemctl stop kea-dhcp-ddns-server.service kea-dhcp4-server.service kea-dhcp6-server.service
# systemctl mask kea-dhcp-ddns-server.service kea-dhcp4-server.service kea-dhcp6-server.service
```

## 2.1.4 Ensure dns server services are not in use (Automated)

Level: L1

Run the following commands to stop named.service and remove the bind9 package:

```text
# systemctl stop named.service
# apt purge bind9
```

- OR -
- IF - the bind9 package is required as a dependency:
Run the following commands to stop and mask bind9.service:

```text
# systemctl stop named.service
# systemctl mask named.service
```

## 2.1.5 Ensure dnsmasq services are not in use (Automated)

Level: L1

Run the following commands to stop dnsmasq.service and remove dnsmasq package:

```text
# systemctl stop dnsmasq.service
# apt purge dnsmasq
```

- OR -
- IF - the dnsmasq package is required as a dependency:
Run the following commands to stop and mask the dnsmasq.service:

```text
# systemctl stop dnsmasq.service
# systemctl mask dnsmasq.service
```

## 2.1.6 Ensure ftp server services are not in use (Automated)

Level: L1

Run the following commands to stop vsftpd.service and remove the vsftpd
package:

```text
# systemctl stop vsftpd.service
# apt purge vsftpd
```

- OR -
- IF - the vsftpd package is required as a dependency:
Run the following commands to stop and mask the vsftpd.service:

```text
# systemctl stop vsftpd.service
# systemctl mask vsftpd.service
```

Note: Other ftp server packages may exist. If not required and authorized by local site
policy, they should also be removed. If the package is required for a dependency, the
service should be stopped and masked.

## 2.1.7 Ensure ldap server services are not in use (Automated)

Level: L1

Run the following commands to stop slapd.service and remove the slapd package:

```text
# systemctl stop slapd.service
# apt purge slapd
```

- OR -
- IF - the slapd package is required as a dependency:
Run the following commands to stop and mask slapd.service:

```text
# systemctl stop slapd.service
# systemctl mask slapd.service
```

## 2.1.8 Ensure message access server services are not in use (Automated)

Level: L1

Run one of the following commands to remove dovecot-imapd and dovecot-pop3d:
Run the following commands to stop dovecot.socket and dovecot.service, and
remove the dovecot-imapd and dovecot-pop3d packages:

```text
# systemctl stop dovecot.socket dovecot.service
# apt purge dovecot-imapd dovecot-pop3d
```

- OR -
- IF - a package is installed and is required for dependencies:
Run the following commands to stop and mask dovecot.socket and
dovecot.service:

```text
# systemctl stop dovecot.socket dovecot.service
# systemctl mask dovecot.socket dovecot.service
```

## 2.1.9 Ensure network file system services are not in use (Automated)

Level: L1

Run the following command to stop nfs-server.service and remove nfs-kernel-
server package:

```text
# systemctl stop nfs-server.service
# apt purge nfs-kernel-server
```

- OR -
- IF - the nfs-kernel-server package is required as a dependency:
Run the following commands to stop and mask the nfs-server.service:

```text
# systemctl stop nfs-server.service
# systemctl mask nfs-server.service
```

## 2.1.10 Ensure nis server services are not in use (Automated)

Level: L1

Run the following commands to stop ypserv.service and remove ypserv package:

```text
# systemctl stop ypserv.service
# apt purge ypserv
```

- OR -
- IF - the ypserv package is required as a dependency:
Run the following commands to stop and mask ypserv.service:

```text
# systemctl stop ypserv.service
# systemctl mask ypserv.service
```

## 2.1.11 Ensure print server services are not in use (Automated)

Level: L1 Server , L2 Workstation

Run the following commands to stop cups.socket and cups.service, and remove the
cups package:

```text
# systemctl stop cups.socket cups.service
# apt purge cups
```

- OR -
- IF - the cups package is required as a dependency:
Run the following commands to stop and mask the cups.socket and cups.service:

```text
# systemctl stop cups.socket cups.service
# systemctl mask cups.socket cups.service
```

## 2.1.12 Ensure rpcbind services are not in use (Automated)

Level: L1

Run the following commands to stop rpcbind.socket and rpcbind.service, and
remove the rpcbind package:

```text
# systemctl stop rpcbind.socket rpcbind.service
# apt purge rpcbind
```

- OR -
- IF - the rpcbind package is required as a dependency:
Run the following commands to stop and mask the rpcbind.socket and
rpcbind.service:

```text
# systemctl stop rpcbind.socket rpcbind.service
# systemctl mask rpcbind.socket rpcbind.service
```

## 2.1.13 Ensure rsync services are not in use (Automated)

Level: L1

Run the following commands to stop rsync.service, and remove the rsync package:

```text
# systemctl stop rsync.service
# apt purge rsync
```

- OR -
- IF - the rsync package is required as a dependency:
Run the following commands to stop and mask rsync.service:

```text
# systemctl stop rsync.service
# systemctl mask rsync.service
```

## 2.1.14 Ensure samba file server services are not in use (Automated)

Level: L1

Run the following commands to stop smbd.service and remove samba package:

```text
# systemctl stop smbd.service
# apt purge samba
```

- OR -
- IF - the samba package is required as a dependency:
Run the following commands to stop and mask the smbd.service:

```text
# systemctl stop smbd.service
# systemctl mask smbd.service
```

## 2.1.15 Ensure snmp services are not in use (Automated)

Level: L1

Run the following commands to stop snmpd.service and remove the snmpd package:

```text
# systemctl stop snmpd.service
# apt purge snmpd
```

- OR - If the package is required for dependencies:
Run the following commands to stop and mask the snmpd.service:

```text
# systemctl stop snmpd.service
# systemctl mask snmpd.service
```

## 2.1.16 Ensure telnet server services are not in use (Automated)

Level: L1

Run the following commands to stop inetutils-inetd.service, and remove the
telnetd package:

```text
# systemctl stop inetutils-inetd.service
# apt purge telnetd
```

- OR -
- IF - the telnetd package is required as a dependency:
Run the following commands to stop and mask inetutils-inetd.service:

```text
# systemctl stop inetutils-inetd.service
# systemctl mask inetutils-inetd.service
```

## 2.1.17 Ensure tftp server services are not in use (Automated)

Level: L1

Run the following commands to stop tftpd-hpa.service, and remove the tftpd-hpa
package:

```text
# systemctl stop tftpd-hpa.service
# apt purge tftpd-hpa
```

- OR -
- IF - the tftpd-hpa package is required as a dependency:
Run the following commands to stop and mask tftpd-hpa.service:

```text
# systemctl stop tftpd-hpa.service
# systemctl mask tftpd-hpa.service
```

## 2.1.18 Ensure web proxy server services are not in use (Automated)

Level: L1

Run the following commands to stop squid.service and remove the squid package:

```text
# systemctl stop squid.service
# apt purge squid
```

- OR - If the squid package is required as a dependency:
Run the following commands to stop and mask the squid.service:

```text
# systemctl stop squid.service
# systemctl mask squid.service
```

## 2.1.19 Ensure web server services are not in use (Automated)

Level: L1

Run the following commands to stop apache2.socket, apache2.service and remove
the apache2 package:

```text
# systemctl stop apache2.socket apache2.service
# apt purge apache2
```

Run the following commands to stop nginx.service and remove the nginx package:

```text
# systemctl stop nginx.service
# apt purge nginx
```

- OR -
- IF - a package is installed and is required for dependencies:
- IF - the apache2 package is required for dependencies:
Run the following commands to stop and mask apache2.socket and
apache2.service:

```text
# systemctl stop apache2.socket apache2.service
# systemctl mask apache2.socket apache2.service
```

- IF - the nginx package is required for dependencies:
Run the following commands to stop and mask nginx.service:

```text
# systemctl stop nginx.service
# systemctl mask nginx.service
```

Note: Other web server packages may exist. If not required and authorized by local site
policy, they should also be removed or masked.

## 2.1.20 Ensure xinetd services are not in use (Automated)

Level: L1

Run the following commands to stop xinetd.service, and remove the xinetd
package:

```text
# systemctl stop xinetd.service
# apt purge xinetd
```

-OR-
-IF- the xinetd package is required as a dependency:
Run the following commands to stop and mask the xinetd.service:

```text
# systemctl stop xinetd.service
# systemctl mask xinetd.service
```

## 2.1.21 Ensure X window server services are not in use (Automated)

Level: L2

- IF - a Graphical Desktop Manager or X-Windows server is not required and approved
by local site policy:
Run the following command to remove the X Windows Server package:

```text
# apt purge xserver-common
```

## 2.1.22 Ensure mail transfer agents are configured for local-only mode (Automated)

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
• This recommendation is designed around the postfix mail server.
• Depending on your environment you may have an alternative MTA installed such
as exim4 or sendmail. If this is the case consult the documentation for your
installed MTA to configure the recommended state.

## 2.1.23 Ensure only approved services are listening on a network interface (Manual)

Level: L1

Run the following commands to stop the service and remove the package containing
the service:

```text
# systemctl stop <service_name>.socket <service_name>.service
# apt purge <package_name>
```

- OR - If required packages have a dependency:
Run the following commands to stop and mask the service and socket:

```text
# systemctl stop <service_name>.socket <service_name>.service
# systemctl mask <service_name>.socket <service_name>.service
```

Note: replace \<service_name\> with the appropriate service name.

## 2.2.1 Ensure nis client is not installed (Automated)

Level: L1

Uninstall nis:

```text
# apt purge nis
```

## 2.2.2 Ensure rsh client is not installed (Automated)

Level: L1

Uninstall rsh:

```text
# apt purge rsh-client
```

## 2.2.3 Ensure talk client is not installed (Automated)

Level: L1

Uninstall talk:

```text
# apt purge talk
```

## 2.2.4 Ensure telnet client is not installed (Automated)

Level: L1

Run the following command to uninstall and purge the telnet client packages:

```text
# apt purge telnet inetutils-telnet telnet-ssl
```

## 2.2.5 Ensure ldap client is not installed (Automated)

Level: L1

Uninstall ldap-utils:

```text
# apt purge ldap-utils
```

## 2.2.6 Ensure ftp client is not installed (Automated)

Level: L1

Run the following command to uninstall and purge every FTP-family client package that
is installed:

```text
# apt purge ftp tnftp atftp inetutils-ftp ftp-ssl
```

## 2.3.1.1 Ensure a single time synchronization daemon is in use (Automated)

Level: L1

On physical systems, and virtual systems where host based time synchronization is not
available.
Select one of the two time synchronization daemons; chrony (1) or systemd-
timesyncd (2) and following the remediation procedure for the selected daemon.
Note: enabling more than one synchronization daemon could lead to unexpected or
unreliable results:
1. chrony
Run the following command to install chrony:

```text
# apt install chrony
```

Run the following commands to stop and mask the systemd-timesyncd daemon:

```text
# systemctl stop systemd-timesyncd.service
# systemctl mask systemd-timesyncd.service
```

Note:
• Subsection: Configure chrony should be followed
• Subsection: Configure systemd-timesyncd should be skipped
2. systemd-timesyncd
Run the following command to remove the chrony package:

```text
# apt purge chrony
# apt autoremove chrony
```

Note:
• Subsection: Configure systemd-timesyncd should be followed
• Subsection: Configure chrony should be skipped

## 2.3.2.1 Ensure systemd-timesyncd configured with authorized timeserver (Automated)

Level: L1

Set NTP and/or FallbackNTP parameters to local site approved authoritative time
server(s) in /etc/systemd/timesyncd.conf or a file in
/etc/systemd/timesyncd.conf.d/ ending in .conf in the [Time] section:
Example file:

```text
[Time]
NTP=time.nist.gov # Uses the generic name for NIST's time servers FallbackNTP=time-a-g.nist.gov time-b-g.nist.gov time-c-g.nist.gov # Space separated list of NIST time servers
```

Example script to create systemd drop-in configuration file:

```text
#!/usr/bin/env bash
{
   a_settings=("NTP=time.nist.gov" "FallbackNTP=time-a-g.nist.gov time-b-g.nist.gov time-c-g.nist.gov")
   [ ! -d /etc/systemd/timesyncd.conf.d/ ] && mkdir /etc/systemd/timesyncd.conf.d/
   if grep -Psq -- '^\h*\[Time\]' /etc/systemd/timesyncd.conf.d/60-timesyncd.conf; then
      printf '%s\n' "" "${a_settings[@]}" >> /etc/systemd/timesyncd.conf.d/60-timesyncd.conf
   else
      printf '%s\n' "" "[Time]" "${a_settings[@]}" >> /etc/systemd/timesyncd.conf.d/60-timesyncd.conf
   fi
}
```

Note: If this setting appears in a canonically later file, or later in the same file, the
setting will be overwritten
Run to following command to update the parameters in the service:

```text
# systemctl reload-or-restart systemd-timesyncd
```

## 2.3.2.2 Ensure systemd-timesyncd is enabled and running (Automated)

Level: L1

- IF - systemd-timesyncd is in use on the system, run the following commands:
Run the following command to unmask systemd-timesyncd.service:

```text
# systemctl unmask systemd-timesyncd.service
```

Run the following command to enable and start systemd-timesyncd.service:

```text
# systemctl --now enable systemd-timesyncd.service
```

- OR -
If another time synchronization service is in use on the system, run the following
command to stop and mask systemd-timesyncd:

```text
# systemctl --now mask systemd-timesyncd.service
```

## 2.3.3.1 Ensure chrony is configured (Automated)

Level: L1

Edit /etc/chrony/chrony.conf or a file ending in .sources in
/etc/chrony/sources.d/ and add or edit server or pool lines as appropriate
according to local site policy:
Edit the Chrony configuration and add or edit the server and/or pool lines returned by
the Audit Procedure as appropriate according to local site policy

```text
<[server|pool]> <[remote-server|remote-pool]>
```

Example script to add a drop-in configuration for the pool directive:

```text
#!/usr/bin/env bash
{
   [ ! -d "/etc/chrony/sources.d/" ] && mkdir /etc/chrony/sources.d/
   printf '%s\n' "" "#The maxsources option is unique to the pool directive" \
   "pool time.nist.gov iburst maxsources 4" >> /etc/chrony/sources.d/60-sources.sources
   chronyc reload sources &>/dev/null
}
```

Example script to add a drop-in configuration for the server directive:

```text
#!/usr/bin/env bash
{
   [ ! -d "/etc/chrony/sources.d/" ] && mkdir /etc/chrony/sources.d/
   printf '%s\n' "" "server time-a-g.nist.gov iburst" "server 132.163.97.3 iburst" \
   "server time-d-b.nist.gov iburst" >> /etc/chrony/sources.d/60-sources.sources
   chronyc reload sources &>/dev/null
}
```

Run the following command to reload the chronyd config:

```text
# systemctl reload-or-restart chronyd
```

## 2.3.3.2 Ensure chrony is running as user _chrony (Automated)

Level: L1

Add or edit the user line to /etc/chrony/chrony.conf or a file ending in .conf in
/etc/chrony/conf.d/:

```text
user _chrony
```

- OR -
If another time synchronization service is in use on the system, run the following
command to remove chrony from the system:

```text
# apt purge chrony
# apt autoremove chrony
```

## 2.3.3.3 Ensure chrony is enabled and running (Automated)

Level: L1

- IF - chrony is in use on the system, run the following commands:
Run the following command to unmask chrony.service:

```text
# systemctl unmask chrony.service
```

Run the following command to enable and start chrony.service:

```text
# systemctl --now enable chrony.service
```

- OR -
If another time synchronization service is in use on the system, run the following
command to remove chrony:

```text
# apt purge chrony
# apt autoremove chrony
```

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
• Create /etc/cron.allow if it doesn't exist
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
• When the /etc/cron.allow file exists, a user must be listed, one user per
line, in the /etc/cron.allow file in order to be allowed to use the crontab
command.
• If both /etc/cron.allow and /etc/cron.deny exist, /etc/cron.allow takes
precedence. Which means that /etc/cron.deny is not considered and users
must be listed in /etc/cron.allow in order to use the crontab.
• If the /etc/cron.allow file does not exist but the /etc/cron.deny file does
exist, then you must not be listed in the /etc/cron.deny file in order to use the
crontab command.
• Regardless of the existence of any of these files, the root administrative user is
always allowed to setup a crontab.
• On systems where cron is configured to use the group crontab, if the group
crontab is not set as the owner of /etc/cron.allow, then cron will deny access
to all users but root, and you will see an error similar to:

```text
You (<USERNAME>) are not allowed to use this program (crontab)
See crontab(1) for more information
```

## 2.4.2.1 Ensure access to at is configured (Automated)

Level: L1

- IF - at is installed on the system:
Run the following script to:
• /etc/at.allow:
o Create the file if it doesn't exist
o Change owner or user root
o If group daemon exists, change to group daemon, else change group to
root
o Change mode to 640 or more restrictive
• - IF - /etc/at.deny exists:
o Change owner or user root
o If group daemon exists, change to group daemon, else change group to
root
o Change mode to 640 or more restrictive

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

Enable or disable IPv6 in accordance with system requirements and local site policy

## 3.1.2 Ensure wireless interfaces are not available (Automated)

Level: L1

Run the following command to disable any wireless interfaces:

```text
# find /lib/modules/`uname -r`/kernel/drivers/net/wireless -name '*.ko' -printf 'install %f /bin/false\nblacklist %f\n\n' | sed 's/\.ko//1' >> /etc/modprobe.d/blacklist-wireless.conf
```

Note: the *.conf file in /etc/modprobe.d/ in the above command can renamed as
needed.
After running this command, reload module configurations and verify no wireless
modules remain loaded:

```text
# modprobe --showconfig | grep -E '(install|blacklist).*80211|wifi|wireless'
# lsmod | grep -E '80211|wifi|wireless'
```

Nothing should be returned by the lsmod command.

## 3.1.3 Ensure bluetooth services are not in use (Automated)

Level: L1 Server , L2 Workstation

Run the following commands to stop bluetooth.service, and remove the bluez
package:

```text
# systemctl stop bluetooth.service
# apt purge bluez
```

- OR -
- IF - the bluez package is required as a dependency:
Run the following commands to stop and mask bluetooth.service:

```text
# systemctl stop bluetooth.service
# systemctl mask bluetooth.service
```

Note: A reboot may be required

## 3.2.1 Ensure atm kernel module is not available (Automated)

Level: L1

Unload and disable the atm kernel module.
1. Run the following commands to unload the atm kernel module:

```text
# modprobe -r atm 2>/dev/null
# rmmod can 2>/dev/null
```

2. Perform the following to disable the atm kernel module:
Create a file ending in .conf with install can /bin/false in the /etc/modprobe.d/
directory
Example:

```text
# printf '\n%s\n' "install atm /bin/false" >> /etc/modprobe.d/60-atm.conf
```

Create a file ending in .conf with blacklist atm in the /etc/modprobe.d/ directory
Example:

```text
# printf '\n%s\n' "blacklist atm" >> /etc/modprobe.d/60-atm.conf
```

## 3.2.2 Ensure can kernel module is not available (Automated)

Level: L1

Unload and disable the can kernel module.
1. Run the following commands to unload the can kernel module:

```text
# modprobe -r can 2>/dev/null
# rmmod can 2>/dev/null
```

2. Perform the following to disable the can kernel module:
Create a file ending in .conf with install can /bin/false in the /etc/modprobe.d/
directory
Example:

```text
# printf '\n%s\n' "install can /bin/false" >> /etc/modprobe.d/60-can.conf
```

Create a file ending in .conf with blacklist can in the /etc/modprobe.d/ directory
Example:

```text
# printf '\n%s\n' "blacklist can" >> /etc/modprobe.d/60-can.conf
```

## 3.2.3 Ensure dccp kernel module is not available (Automated)

Level: L1

Unload and disable the dccp kernel module.
1. Run the following commands to unload the dccp kernel module:

```text
# modprobe -r dccp 2>/dev/null
# rmmod dccp 2>/dev/null
```

2. Perform the following to disable the dccp kernel module:
Create a file ending in .conf with install dccp /bin/false in the
/etc/modprobe.d/ directory
Example:

```text
# printf '\n%s\n' "install dccp /bin/false" >> /etc/modprobe.d/60-dccp.conf
```

Create a file ending in .conf with blacklist dccp in the /etc/modprobe.d/ directory
Example:

```text
# printf '\n%s\n' "blacklist dccp" >> /etc/modprobe.d/60-dccp.conf
```

## 3.2.4 Ensure rds kernel module is not available (Automated)

Level: L1

Unload and disable the rds kernel module.
1. Run the following commands to unload the rds kernel module:

```text
# modprobe -r rds 2>/dev/null
# rmmod rds 2>/dev/null
```

2. Perform the following to disable the rds kernel module:
Create a file ending in .conf with install rds /bin/false in the /etc/modprobe.d/
directory
Example:

```text
# printf '\n%s\n' "install rds /bin/false" >> /etc/modprobe.d/60-rds.conf
```

Create a file ending in .conf with blacklist rds in the /etc/modprobe.d/ directory
Example:

```text
# printf '\n%s\n' "blacklist rds" >> /etc/modprobe.d/60-rds.conf
```

## 3.2.5 Ensure sctp kernel module is not available (Automated)

Level: L1

Unload and disable the sctp kernel module.
1. Run the following commands to unload the sctp kernel module:

```text
# modprobe -r sctp 2>/dev/null
# rmmod sctp 2>/dev/null
```

2. Perform the following to disable the sctp kernel module:
Create a file ending in .conf with install sctp /bin/false in the
/etc/modprobe.d/ directory
Example:

```text
# printf '\n%s\n' "install sctp /bin/false" >> /etc/modprobe.d/60-sctp.conf
```

Create a file ending in .conf with blacklist sctp in the /etc/modprobe.d/ directory
Example:

```text
# printf '\n%s\n' "blacklist sctp" >> /etc/modprobe.d/60-sctp.conf
```

## 3.2.6 Ensure tipc kernel module is not available (Automated)

Level: L1

Unload and disable the tipc kernel module.
1. Run the following commands to unload the tipc kernel module:

```text
# modprobe -r tipc 2>/dev/null
# rmmod tipc 2>/dev/null
```

2. Perform the following to disable the tipc kernel module:
Create a file ending in .conf with install tipc /bin/false in the
/etc/modprobe.d/ directory
Example:

```text
# printf '\n%s\n' "install tipc /bin/false" >> /etc/modprobe.d/60-tipc.conf
```

Create a file ending in .conf with blacklist tipc in the /etc/modprobe.d/ directory
Example:

```text
# printf '\n%s\n' "blacklist tipc" >> /etc/modprobe.d/60-tipc.conf
```

## 3.2.7 Ensure unneeded network protocol kernel modules are not available (Manual)

Level: L1

1. Produce a site inventory of required network-protocol kernel modules. List each
kernel/net/* module currently shipped with the running kernel and tag each as
required, unneeded, or already covered by 3.2.1–3.2.6.
To enumerate the modules shipped with the running kernel:

```text
# find /lib/modules/"$(uname -r)"/kernel/net -type f -name '*.ko*' -printf '%f\n' | sed -E 's/\.ko(\.[xg]z|\.zst)?$//' | sort -u
```

2. For each module flagged unneeded, append both an install and a blacklist
directive to a single site-managed file under /etc/modprobe.d/. The
conventional filename used by the per-protocol recs in this section is 60-
\<module\>.conf; the catch-all may be consolidated into a single file (e.g., 60-
cis-network-disabled.conf) or split per-module.
Example, consolidating multiple modules into one file:

```text
# cat > /etc/modprobe.d/60-cis-network-disabled.conf << 'EOF'
# CIS 3.2.7 — site-maintained network-protocol module deny list
# Each entry must be reviewed against the site's required-protocol inventory. install esp4 /bin/false
blacklist esp4
install esp6 /bin/false
blacklist esp6
install rxrpc /bin/false
blacklist rxrpc
# Add additional unneeded network-protocol modules here.
EOF
```

3. Unload any of the listed modules that are currently loaded:

```text
# for m in esp4 esp6 rxrpc; do modprobe -r "$m" 2>/dev/null; rmmod "$m"
2>/dev/null; done
```

4. Regenerate the initramfs so the deny list applies at boot, before any subsystem
auto-loads a denied module:

```text
# update-initramfs -u
```

5. Confirm the configuration is in effect by re-running the Audit Procedure against
each module on the site list.
6. Record the site list in the configuration-management baseline (Ansible, Puppet,
Chef, Salt, or equivalent) so the deny-list file is reproduced on rebuild and so
additions are reviewed via the site's change-control process.
Note: install \<module\> /bin/false is preferred over blacklist alone. blacklist
only prevents autoload triggered by alias resolution; an explicit modprobe \<module\> still
succeeds. Pairing blacklist with install \<module\> /bin/false blocks both
autoload and manual load. The per-protocol recs 3.2.1–3.2.6 use the same pattern.

## 3.3.1.1 Ensure net.ipv4.ip_forward is configured (Automated)

Level: L1

1. Review all files being used by systemd-sysctl and comment out or remove all
net.ipv4.ip_forward lines that are not net.ipv4.ip_forward=0.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="net.ipv4.ip_forward" l_value="0"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .confand edit or
add the following line:

```text
net.ipv4.ip_forward = 0
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.ip_forward = 0" >> /etc/sysctl.d/60-ipv4_sysctl.conf
```

Note: See the Configure IPv4 parameters subsection overview for
important notes on UFW sysctl file interaction.
3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 3.3.1.2 Ensure net.ipv4.conf.all.forwarding is configured (Automated)

Level: L1

1. Review all files being used by systemd-sysctl and comment out or remove all
net.ipv4.conf.all.forwarding lines that are not
net.ipv4.conf.all.forwarding=0.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="net.ipv4.conf.all.forwarding" l_value="0"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .confand edit or
add the following line:

```text
net.ipv4.conf.all.forwarding = 0
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.conf.all.forwarding = 0" \
>> /etc/sysctl.d/60-ipv4_sysctl.conf
```

Note: See the Configure IPv4 parameters subsection overview for
important notes on UFW sysctl file interaction.
3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 3.3.1.3 Ensure net.ipv4.conf.default.forwarding is configured (Automated)

Level: L1

1. Review all files being used by systemd sysctl and comment out or remove all
net.ipv4.conf.default.forwarding lines that are not
net.ipv4.conf.default.forwarding=0.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="net.ipv4.conf.default.forwarding" l_value="0"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .confand edit or
add the following line:

```text
net.ipv4.conf.default.forwarding = 0
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.conf.default.forwarding = 0" \
>> /etc/sysctl.d/60-ipv4_sysctl.conf
```

Note: See the Configure IPv4 parameters subsection overview for
important notes on UFW sysctl file interaction.
3. Run the following command to load all sysctl configuration filles:

```text
# sysctl --system
```

## 3.3.1.4 Ensure net.ipv4.conf.all.send_redirects is configured (Automated)

Level: L1

1. Review all files being used by systemd sysctl and comment out or remove all
net.ipv4.conf.all.send_redirects lines that are not
net.ipv4.conf.all.send_redirects=0.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="net.ipv4.conf.all.send_redirects" l_value="0"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .confand edit or
add the following line:

```text
net.ipv4.conf.all.send_redirects = 0
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.conf.all.send_redirects = 0" \
>> /etc/sysctl.d/60-ipv4_sysctl.conf
```

Note: See the Configure IPv4 parameters subsection overview for
important notes on UFW sysctl file interaction.
3. Run the following command to load all sysctl configuration filles:

```text
# sysctl --system
```

## 3.3.1.5 Ensure net.ipv4.conf.default.send_redirects is configured (Automated)

Level: L1

1. Review all files being used by systemd sysctl and comment out or remove all
net.ipv4.conf.default.send_redirects lines that are not
net.ipv4.conf.default.send_redirects=0.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="net.ipv4.conf.default.send_redirects" l_value="0"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .confand edit or
add the following line:

```text
net.ipv4.conf.default.send_redirects = 0
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.conf.default.send_redirects = 0" \
>> /etc/sysctl.d/60-ipv4_sysctl.conf
```

Note: See the Configure IPv4 parameters subsection overview for
important notes on UFW sysctl file interaction.
3. Run the following command to load all sysctl configuration filles:

```text
# sysctl --system
```

## 3.3.1.6 Ensure net.ipv4.icmp_ignore_bogus_error_responses is configured (Automated)

Level: L1

1. Review all files being used by systemd sysctl and comment out or remove all
net.ipv4.icmp_ignore_bogus_error_responses lines that are not
net.ipv4.icmp_ignore_bogus_error_responses=1.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="net.ipv4.icmp_ignore_bogus_error_responses" l_value="1"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .confand edit or
add the following line:

```text
net.ipv4.icmp_ignore_bogus_error_responses = 1
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.icmp_ignore_bogus_error_responses = 1" \
>> /etc/sysctl.d/60-ipv4_sysctl.conf
```

Note: See the Configure IPv4 parameters subsection overview for
important notes on UFW sysctl file interaction.
3. Run the following command to load all sysctl configuration filles:

```text
# sysctl --system
```

## 3.3.1.7 Ensure net.ipv4.icmp_echo_ignore_broadcasts is configured (Automated)

Level: L1

1. Review all files being used by systemd sysctl and comment out or remove all
net.ipv4.icmp_echo_ignore_broadcasts lines that are not
net.ipv4.icmp_echo_ignore_broadcasts=1.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="net.ipv4.icmp_echo_ignore_broadcasts" l_value="1"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .confand edit or
add the following line:

```text
net.ipv4.icmp_echo_ignore_broadcasts = 1
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.icmp_echo_ignore_broadcasts = 1" \
>> /etc/sysctl.d/60-ipv4_sysctl.conf
```

Note: See the Configure IPv4 parameters subsection overview for
important notes on UFW sysctl file interaction.
3. Run the following command to load all sysctl configuration filles:

```text
# sysctl --system
```

## 3.3.1.8 Ensure net.ipv4.conf.all.accept_redirects is configured (Automated)

Level: L1

1. Review all files being used by systemd sysctl and comment out or remove all
net.ipv4.conf.all.accept_redirects lines that are not
net.ipv4.conf.all.accept_redirects=0.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="net.ipv4.conf.all.accept_redirects" l_value="0"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .confand edit or
add the following line:

```text
net.ipv4.conf.all.accept_redirects = 0
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.conf.all.accept_redirects = 0" \
>> /etc/sysctl.d/60-ipv4_sysctl.conf
```

Note: See the Configure IPv4 parameters subsection overview for
important notes on UFW sysctl file interaction.
3. Run the following command to load all sysctl configuration filles:

```text
# sysctl --system
```

## 3.3.1.9 Ensure net.ipv4.conf.default.accept_redirects is configured (Automated)

Level: L1

1. Review all files being used by systemd sysctl and comment out or remove all
net.ipv4.conf.default.accept_redirects lines that are not
net.ipv4.conf.default.accept_redirects=0.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="net.ipv4.conf.default.accept_redirects" l_value="0"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .confand edit or
add the following line:

```text
net.ipv4.conf.default.accept_redirects = 0
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.conf.default.accept_redirects = 0" \
>> /etc/sysctl.d/60-ipv4_sysctl.conf
```

Note: See the Configure IPv4 parameters subsection overview for
important notes on UFW sysctl file interaction.
3. Run the following command to load all sysctl configuration filles:

```text
# sysctl --system
```

## 3.3.1.10 Ensure net.ipv4.conf.all.secure_redirects is configured (Automated)

Level: L1

1. Review all files being used by systemd sysctl and comment out or remove all
net.ipv4.conf.all.secure_redirects lines that are not
net.ipv4.conf.all.secure_redirects=0.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="net.ipv4.conf.all.secure_redirects" l_value="0"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .confand edit or
add the following line:

```text
net.ipv4.conf.all.secure_redirects = 0
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.conf.all.secure_redirects = 0" \
>> /etc/sysctl.d/60-ipv4_sysctl.conf
```

Note: See the Configure IPv4 parameters subsection overview for
important notes on UFW sysctl file interaction.
3. Run the following command to load all sysctl configuration filles:

```text
# sysctl --system
```

## 3.3.1.11 Ensure net.ipv4.conf.default.secure_redirects is configured (Automated)

Level: L1

1. Review all files being used by systemd sysctl and comment out or remove all
net.ipv4.conf.default.secure_redirects lines that are not
net.ipv4.conf.default.secure_redirects=0.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="net.ipv4.conf.default.secure_redirects" l_value="0"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .confand edit or
add the following line:

```text
net.ipv4.conf.default.secure_redirects = 0
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.conf.default.secure_redirects = 0" \
>> /etc/sysctl.d/60-ipv4_sysctl.conf
```

Note: See the Configure IPv4 parameters subsection overview for
important notes on UFW sysctl file interaction.
3. Run the following command to load all sysctl configuration filles:

```text
# sysctl --system
```

## 3.3.1.12 Ensure net.ipv4.conf.all.rp_filter is configured (Automated)

Level: L1

1. Review all files being used by systemd sysctl and comment out or remove all
net.ipv4.conf.all.rp_filter lines that are not
net.ipv4.conf.all.rp_filter=1.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="net.ipv4.conf.all.rp_filter" l_value="1"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .confand edit or
add the following line:

```text
net.ipv4.conf.all.rp_filter = 1
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.conf.all.rp_filter = 1" \
>> /etc/sysctl.d/60-ipv4_sysctl.conf
```

Note: See the Configure IPv4 parameters subsection overview for
important notes on UFW sysctl file interaction.
3. Run the following command to load all sysctl configuration filles:

```text
# sysctl --system
```

## 3.3.1.13 Ensure net.ipv4.conf.default.rp_filter is configured (Automated)

Level: L1

1. Review all files being used by systemd sysctl and comment out or remove all
net.ipv4.conf.default.rp_filter lines that are not
net.ipv4.conf.default.rp_filter=1.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="net.ipv4.conf.default.rp_filter" l_value="1"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .confand edit or
add the following line:

```text
net.ipv4.conf.default.rp_filter = 1
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.conf.default.rp_filter = 1" \
>> /etc/sysctl.d/60-ipv4_sysctl.conf
```

Note: See the Configure IPv4 parameters subsection overview for
important notes on UFW sysctl file interaction.
3. Run the following command to load all sysctl configuration filles:

```text
# sysctl --system
```

## 3.3.1.14 Ensure net.ipv4.conf.all.accept_source_route is configured (Automated)

Level: L1

1. Review all files being used by systemd sysctl and comment out or remove all
net.ipv4.conf.all.accept_source_route lines that are not
net.ipv4.conf.all.accept_source_route=0.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="net.ipv4.conf.all.accept_source_route" l_value="0"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .confand edit or
add the following line:

```text
net.ipv4.conf.all.accept_source_route = 0
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.conf.all.accept_source_route = 0" \
>> /etc/sysctl.d/60-ipv4_sysctl.conf
```

Note: See the Configure IPv4 parameters subsection overview for
important notes on UFW sysctl file interaction.
3. Run the following command to load all sysctl configuration filles:

```text
# sysctl --system
```

## 3.3.1.15 Ensure net.ipv4.conf.default.accept_source_route is configured (Automated)

Level: L1

1. Review all files being used by systemd sysctl and comment out or remove all
net.ipv4.conf.default.accept_source_route lines that are not
net.ipv4.conf.default.accept_source_route=0.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="net.ipv4.conf.default.accept_source_route" l_value="0"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .confand edit or
add the following line:

```text
net.ipv4.conf.default.accept_source_route = 0
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.conf.default.accept_source_route = 0" \
>> /etc/sysctl.d/60-ipv4_sysctl.conf
```

Note: See the Configure IPv4 parameters subsection overview for
important notes on UFW sysctl file interaction.
3. Run the following command to load all sysctl configuration filles:

```text
# sysctl --system
```

## 3.3.1.16 Ensure net.ipv4.conf.all.log_martians is configured (Automated)

Level: L1

1. Review all files being used by systemd sysctl and comment out or remove all
net.ipv4.conf.all.log_martians lines that are not
net.ipv4.conf.all.log_martians=1.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="net.ipv4.conf.all.log_martians" l_value="1"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .confand edit or
add the following line:

```text
net.ipv4.conf.all.log_martians = 1
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.conf.all.log_martians = 1" \
>> /etc/sysctl.d/60-ipv4_sysctl.conf
```

Note: See the Configure IPv4 parameters subsection overview for
important notes on UFW sysctl file interaction.
3. Run the following command to load all sysctl configuration filles:

```text
# sysctl --system
```

## 3.3.1.17 Ensure net.ipv4.conf.default.log_martians is configured (Automated)

Level: L1

1. Review all files being used by systemd sysctl and comment out or remove all
net.ipv4.conf.default.log_martians lines that are not
net.ipv4.conf.default.log_martians=1.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="net.ipv4.conf.default.log_martians" l_value="1"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .confand edit or
add the following line:

```text
net.ipv4.conf.default.log_martians = 1
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.conf.default.log_martians = 1" \
>> /etc/sysctl.d/60-ipv4_sysctl.conf
```

Note: See the Configure IPv4 parameters subsection overview for
important notes on UFW sysctl file interaction.
3. Run the following command to load all sysctl configuration filles:

```text
# sysctl --system
```

## 3.3.1.18 Ensure net.ipv4.tcp_syncookies is configured (Automated)

Level: L1

1. Review all files being used by systemd sysctl and comment out or remove all
net.ipv4.tcp_syncookies lines that are not net.ipv4.tcp_syncookies=1.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="net.ipv4.tcp_syncookies" l_value="1"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .confand edit or
add the following line:

```text
net.ipv4.tcp_syncookies = 1
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.tcp_syncookies = 1" >> /etc/sysctl.d/60-ipv4_sysctl.conf
```

Note: See the Configure IPv4 parameters subsection overview for
important notes on UFW sysctl file interaction.
3. Run the following command to load all sysctl configuration filles:

```text
# sysctl --system
```

## 3.3.1.19 Ensure net.ipv4.conf.all.route_localnet is configured (Automated)

Level: L1

Review all files being used by systemd sysctl and comment out or remove all
net.ipv4.conf.all.route_localnet lines that are not
net.ipv4.conf.all.route_localnet = 0.
Example script

```text
#!/usr/bin/env bash
{
   l_option="net.ipv4.conf.all.route_localnet" l_value="0"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}
```

Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit or add
the following line: net.ipv4.conf.all.route_localnet = 0
Example

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.conf.all.route_localnet = 0" \
>> /etc/sysctl.d/60-ipv4_sysctl.conf
```

Note: See the Configure IPv4 parameters subsection overview for important notes on
UFW sysctl file interaction.
Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 3.3.2.1 Ensure net.ipv6.conf.all.forwarding is configured (Automated)

Level: L1

1. Review all files being used by systemd sysctl and comment out or remove all
net.ipv6.conf.all.forwarding lines that are not
net.ipv6.conf.all.forwarding=0.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="net.ipv6.conf.all.forwarding" l_value="0"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .confand edit or
add the following line:

```text
net.ipv6.conf.all.forwarding = 0
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv6.conf.all.forwarding = 0" >> /etc/sysctl.d/60-ipv6_sysctl.conf
```

Note: If the UFW file was the first file listed in the audit, the entry will be
commented out as part of the first step, however updating Uncomplicated
Firewall (UFW) may update this change. In this case the updated entry will
supersede the entry being created as part of this step.
3. Run the following command to load all sysctl configuration filles:

```text
# sysctl --system
```

## 3.3.2.2 Ensure net.ipv6.conf.default.forwarding is configured (Automated)

Level: L1

1. Review all files being used by systemd sysctl and comment out or remove all
net.ipv6.conf.default.forwarding lines that are not
net.ipv6.conf.default.forwarding=0.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="net.ipv6.conf.default.forwarding" l_value="0"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .confand edit or
add the following line:

```text
net.ipv6.conf.default.forwarding = 0
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv6.conf.default.forwarding = 0" >> /etc/sysctl.d/60-ipv6_sysctl.conf
```

Note: If the UFW file was the first file listed in the audit, the entry will be
commented out as part of the first step, however updating Uncomplicated
Firewall (UFW) may update this change. In this case the updated entry will
supersede the entry being created as part of this step.
3. Run the following command to load all sysctl configuration filles:

```text
# sysctl --system
```

## 3.3.2.3 Ensure net.ipv6.conf.all.accept_redirects is configured (Automated)

Level: L1

1. Review all files being used by systemd sysctl and comment out or remove all
net.ipv6.conf.all.accept_redirects lines that are not
net.ipv6.conf.all.accept_redirects=0.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="net.ipv6.conf.all.accept_redirects" l_value="0"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .confand edit or
add the following line:

```text
net.ipv6.conf.all.accept_redirects = 0
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv6.conf.all.accept_redirects = 0" \
>> /etc/sysctl.d/60-ipv6_sysctl.conf
```

Note: If the UFW file was the first file listed in the audit, the entry will be
commented out as part of the first step, however updating Uncomplicated
Firewall (UFW) may update this change. In this case the updated entry will
supersede the entry being created as part of this step.
3. Run the following command to load all sysctl configuration filles:

```text
# sysctl --system
```

## 3.3.2.4 Ensure net.ipv6.conf.default.accept_redirects is configured (Automated)

Level: L1

1. Review all files being used by systemd sysctl and comment out or remove all
net.ipv6.conf.default.accept_redirects lines that are not
net.ipv6.conf.default.accept_redirects=0.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="net.ipv6.conf.default.accept_redirects" l_value="0"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .confand edit or
add the following line:

```text
net.ipv6.conf.default.accept_redirects = 0
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv6.conf.default.accept_redirects = 0" \
>> /etc/sysctl.d/60-ipv6_sysctl.conf
```

Note: If the UFW file was the first file listed in the audit, the entry will be
commented out as part of the first step, however updating Uncomplicated
Firewall (UFW) may update this change. In this case the updated entry will
supersede the entry being created as part of this step.
3. Run the following command to load all sysctl configuration filles:

```text
# sysctl --system
```

## 3.3.2.5 Ensure net.ipv6.conf.all.accept_source_route is configured (Automated)

Level: L1

1. Review all files being used by systemd sysctl and comment out or remove all
net.ipv6.conf.all.accept_source_route lines that are not
net.ipv6.conf.all.accept_source_route=0.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="net.ipv6.conf.all.accept_source_route" l_value="0"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .confand edit or
add the following line:

```text
net.ipv6.conf.all.accept_source_route = 0
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv6.conf.all.accept_source_route = 0" \
>> /etc/sysctl.d/60-ipv6_sysctl.conf
```

Note: If the UFW file was the first file listed in the audit, the entry will be
commented out as part of the first step, however updating Uncomplicated
Firewall (UFW) may update this change. In this case the updated entry will
supersede the entry being created as part of this step.
3. Run the following command to load all sysctl configuration filles:

```text
# sysctl --system
```

## 3.3.2.6 Ensure net.ipv6.conf.default.accept_source_route is configured (Automated)

Level: L1

1. Review all files being used by systemd sysctl and comment out or remove all
net.ipv6.conf.default.accept_source_route lines that are not
net.ipv6.conf.default.accept_source_route=0.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="net.ipv6.conf.default.accept_source_route" l_value="0"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .confand edit or
add the following line:

```text
net.ipv6.conf.default.accept_source_route = 0
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv6.conf.default.accept_source_route = 0" \
>> /etc/sysctl.d/60-ipv6_sysctl.conf
```

Note: If the UFW file was the first file listed in the audit, the entry will be
commented out as part of the first step, however updating Uncomplicated
Firewall (UFW) may update this change. In this case the updated entry will
supersede the entry being created as part of this step.
3. Run the following command to load all sysctl configuration filles:

```text
# sysctl --system
```

## 3.3.2.7 Ensure net.ipv6.conf.all.accept_ra is configured (Automated)

Level: L1

1. Review all files being used by systemd sysctl and comment out or remove all
net.ipv6.conf.all.accept_ra lines that are not
net.ipv6.conf.all.accept_ra=0.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="net.ipv6.conf.all.accept_ra" l_value="0"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .confand edit or
add the following line:

```text
net.ipv6.conf.all.accept_ra = 0
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv6.conf.all.accept_ra = 0" >> /etc/sysctl.d/60-ipv6_sysctl.conf
```

Note: If the UFW file was the first file listed in the audit, the entry will be
commented out as part of the first step, however updating Uncomplicated
Firewall (UFW) may update this change. In this case the updated entry will
supersede the entry being created as part of this step.
3. Run the following command to load all sysctl configuration filles:

```text
# sysctl --system
```

## 3.3.2.8 Ensure net.ipv6.conf.default.accept_ra is configured (Automated)

Level: L1

1. Review all files being used by systemd sysctl and comment out or remove all
net.ipv6.conf.default.accept_ra lines that are not
net.ipv6.conf.default.accept_ra=0.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="net.ipv6.conf.default.accept_ra" l_value="0"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .confand edit or
add the following line:

```text
net.ipv6.conf.default.accept_ra = 0
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv6.conf.default.accept_ra = 0" >> /etc/sysctl.d/60-ipv6_sysctl.conf
```

Note: If the UFW file was the first file listed in the audit, the entry will be
commented out as part of the first step, however updating Uncomplicated
Firewall (UFW) may update this change. In this case the updated entry will
supersede the entry being created as part of this step.
3. Run the following command to load all sysctl configuration filles:

```text
# sysctl --system
```

## 4.1.1 Ensure ufw is installed (Automated)

Level: L1

Run the following command to install Uncomplicated Firewall (UFW):

```text
# apt install ufw
```

## 4.1.2 Ensure ufw service is configured (Automated)

Level: L1

Run the following command to unmask the ufw.service:

```text
# systemctl unmask ufw.service
```

Run the following command to enable and start the ufw.service:

```text
# systemctl --now enable ufw.service
active
```

Run the following command to enable ufw:

```text
# ufw enable
```

## 4.1.3 Ensure ufw incoming default is configured (Automated)

Level: L1

Run the following command to set the default for incoming to deny:

```text
# ufw default deny incoming
```

Warning: Any port or protocol without an explicit allow before the default deny will be
blocked.

## 4.1.4 Ensure ufw outgoing default is configured (Automated)

Level: L2

Run the following command to set the default for outgoing to deny:

```text
# ufw default deny outgoing
```

Warning: Any port or protocol without an explicit allow before the default deny will be
blocked.

## 4.1.5 Ensure ufw routed default is configured (Automated)

Level: L1

Run the following command to set the default for routed to deny:

```text
# ufw default deny routed
```

## 5.1.1 Ensure access to /etc/ssh/sshd_config is configured (Automated)

Level: L1

Run the following script to set ownership and permissions on /etc/ssh/sshd_config
and files ending in .conf in the /etc/ssh/sshd_config.d directory:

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

Note: If other locations are listed in an Include statement, *.conf files in
these locations access should also be modified.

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
No service reload is required — the directory mode does not affect the running sshd
process, only future reads of the directory.

## 5.1.3 Ensure access to SSH private host key files is configured (Automated)

Level: L1

Update the access to the private keys being used by the open SSH server.
• mode to 0600.
• owner to the user root.
• group owner to the group root.
Run the following script to update the access on the private keys used by the open SSH
server:

```text
#!/usr/bin/env bash
{
   l_sshd_cmd="$(readlink -e /usr/sbin/sshd || readlink -e /sbin/sshd)"
   l_keygen="$(readlink -e /usr/bin/ssh-keygen || readlink -e /bin/ssh-keygen)"
   while IFS= read -r l_file; do
      if "$l_keygen" -lf &>/dev/null "$l_file"; then
         chown root:root "$l_file"
         chmod 0600 "$l_file"
      fi
   done < <("$l_sshd_cmd" -T | awk '$1=="hostkey" {print $2".pub"}'
2>/dev/null)
}
```

## 5.1.4 Ensure access to SSH public host key files is configured (Automated)

Level: L1

Update the access to the public keys being used by the open SSH server.
• mode to 0644.
• owner to the user root.
• group owner to the group root.
Run the following script to update the access on the public keys used by the open SSH
server:

```text
#!/usr/bin/env bash
{
   l_sshd_cmd="$(readlink -e /usr/sbin/sshd || readlink -e /sbin/sshd)"
   l_keygen="$(readlink -e /usr/bin/ssh-keygen || readlink -e /bin/ssh-keygen)"
   while IFS= read -r l_file; do
      if "$l_keygen" -lf &>/dev/null "$l_file"; then
         chown root:root "$l_file"
         chmod 0644 "$l_file"
      fi
   done < <("$l_sshd_cmd" -T | awk '$1=="hostkey" {print $2".pub"}'
2>/dev/null)
}
```

## 5.1.5 Ensure sshd access is configured (Automated)

Level: L1

Create or edit a *.conf file in the /etc/ssh/sshd_config.d/ and set one or more of
the parameters above any Include and Match set statements as follows:

```text
AllowUsers <userlist>
 - AND/OR -
AllowGroups <grouplist>
```

Note: It is easier to manage an allow list than a deny list. In a deny list,
you could potentially add a user or group and forget to add it to the deny
list.
Run the following command to apply the configuration change to the running sshd
daemon without interrupting active sessions:

```text
# systemctl reload sshd
```

## 5.1.6 Ensure sshd Banner is configured (Automated)

Level: L1

Create or edit a *.conf file in the /etc/ssh/sshd_config.d/ and set the Banner
parameter above any Include and Match entries as follows:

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

Run the following command to apply the configuration change to the running sshd
daemon without interrupting active sessions:

```text
# systemctl reload sshd
```

## 5.1.7 Ensure sshd Ciphers are configured (Automated)

Level: L1

Edit or create a drop-in file under /etc/ssh/sshd_config.d/ to remove weak ciphers
using the subtractive form. The drop-in file should be named so that lexical order places
it before any other drop-in that sets Ciphers:

```text
Ciphers -3des-cbc,blowfish-cbc,cast128-cbc,aes128-cbc,aes192-cbc,aes256-cbc,arcfour,arcfour128,arcfour256,rijndael-cbc@lysator.liu.se
```

Example 10-cis-sshd.conf:

```text
# printf '%s\n' 'Ciphers -3des-cbc,blowfish-cbc,cast128-cbc,aes128-cbc,aes192-cbc,aes256-cbc,arcfour,arcfour128,arcfour256,rijndael-cbc@lysator.liu.se' >> /etc/ssh/sshd_config.d/10-cis-sshd.conf
```

Apply the change to the running daemon:

```text
# systemctl reload-or-restart sshd.service
```

Note:
• The list above contains the cipher algorithms that this
recommendation prohibits. If the site has additional
ciphers it wishes to disable (e.g., to align with a site-
specific crypto policy), append them to the Ciphers -
argument, comma-separated, with no spaces. The
subtractive form removes the listed algorithms from
OpenSSH's compiled-in default set, so future
additions to that default set are inherited rather than
frozen.
• Verify the effective post-include configuration with
sshd -T | grep -i ciphers. The sshd -T output
is the authoritative source for what the running
daemon will negotiate.

## 5.1.8 Ensure sshd ClientAliveInterval and ClientAliveCountMax are configured (Automated)

Level: L1

Create or edit a *.conf file in the /etc/ssh/sshd_config.d/ and set the
ClientAliveInterval and ClientAliveCountMax parameters above any Include
and Match entries according to site policy.
Example:

```text
ClientAliveInterval 15
ClientAliveCountMax 3
```

Run the following command to apply the configuration change to the running sshd
daemon without interrupting active sessions:

```text
# systemctl reload sshd
```

## 5.1.9 Ensure sshd DisableForwarding is enabled (Automated)

Level: L1

Create or edit a *.conf file in the /etc/ssh/sshd_config.d/ and set the
DisableForwarding parameter to yes above any Include entry as follows:

```text
DisableForwarding yes
```

Run the following command to apply the configuration change to the running sshd
daemon without interrupting active sessions:

```text
# systemctl reload sshd
```

## 5.1.10 Ensure sshd GSSAPIAuthentication is disabled (Automated)

Level: L1

Create or edit a *.conf file in the /etc/ssh/sshd_config.d/ and set the
GSSAPIAuthentication parameter to no above any Include and Match entries as
follows:

```text
GSSAPIAuthentication no
```

Run the following command to apply the configuration change to the running sshd
daemon without interrupting active sessions:

```text
# systemctl reload sshd
```

## 5.1.11 Ensure sshd HostbasedAuthentication is disabled (Automated)

Level: L1

Create or edit a *.conf file in the /etc/ssh/sshd_config.d/ and set the
HostbasedAuthentication parameter to no above any Include and Match entries as
follows:

```text
HostbasedAuthentication no
```

Run the following command to apply the configuration change to the running sshd
daemon without interrupting active sessions:

```text
# systemctl reload sshd
```

## 5.1.12 Ensure sshd IgnoreRhosts is enabled (Automated)

Level: L1

Create or edit a *.conf file in the /etc/ssh/sshd_config.d/ and set the
IgnoreRhosts parameter to yes above any Include entry as follows:

```text
IgnoreRhosts yes
```

Run the following command to apply the configuration change to the running sshd
daemon without interrupting active sessions:

```text
# systemctl reload sshd
```

## 5.1.13 Ensure sshd KexAlgorithms is configured (Automated)

Level: L1

Create or edit a *.conf file in the /etc/ssh/sshd_config.d/ and add/modify the
KexAlgorithms line to contain a comma separated list of the site unapproved (weak)
KexAlgorithms preceded with a - above any Include entries:
Example:

```text
KexAlgorithms -diffie-hellman-group1-sha1,diffie-hellman-group14-sha1,diffie-hellman-group-exchange-sha1
```

Note: First occurrence of an option takes precedence. If Include locations
are enabled, used, and order of precedence is understood in your
environment, the entry may be created in a file in Include location.
Run the following command to apply the configuration change to the running sshd
daemon without interrupting active sessions:

```text
# systemctl reload sshd
```

## 5.1.14 Ensure sshd post-quantum cryptography key exchange algorithms are configured (Manual)

Level: L1

Edit or create a drop-in file under /etc/ssh/sshd_config.d/ to enable the post-
quantum cryptography key exchange algorithm(s) using the additive form. The drop-in
file should be named so that lexical order places it before any other drop-in that sets
KexAlgorithms (for example 10-cis-sshd.conf), and the KexAlgorithms directive
must appear above any Include or Match statements.
- IF - openSSH-server version is 9.9 or greater, enable both sntrup761x25519-sha512
and mlkem768x25519-sha256:

```text
# printf '%s\n' 'KexAlgorithms +sntrup761x25519-sha512,mlkem768x25519-sha256' > /etc/ssh/sshd_config.d/10-cis-sshd.conf
```

- IF - openSSH-server version is less than 9.9, enable only sntrup761x25519-sha512:

```text
# printf '%s\n' 'KexAlgorithms +sntrup761x25519-sha512' > /etc/ssh/sshd_config.d/10-cis-sshd.conf
```

Then reload (or restart) the sshd service to apply the change:

```text
# systemctl reload-or-restart sshd.service
```

Verify the running configuration includes the required PQC key exchange algorithm(s):

```text
# sshd -T | grep -i '^kexalgorithms'
```

Note: If local site policy has stricter requirements, add any additional
KexAlgorithms that are required by local site policy to the additive list in
the example.
Run the following command to apply the configuration change to the running sshd
daemon without interrupting active sessions:

```text
# systemctl reload sshd
```

## 5.1.15 Ensure sshd LoginGraceTime is configured (Automated)

Level: L1

Create or edit a *.conf file in the /etc/ssh/sshd_config.d/ and set the
LoginGraceTime parameter to 60 seconds or less above any Include entry as follows:

```text
LoginGraceTime 60
```

Run the following command to apply the configuration change to the running sshd
daemon without interrupting active sessions:

```text
# systemctl reload sshd
```

## 5.1.16 Ensure sshd LogLevel is configured (Automated)

Level: L1

Create or edit a *.conf file in the /etc/ssh/sshd_config.d/ and set the LogLevel
parameter to VERBOSE or INFO above any Include and Match entries as follows:

```text
LogLevel VERBOSE
   - OR -
LogLevel INFO
```

Run the following command to apply the configuration change to the running sshd
daemon without interrupting active sessions:

```text
# systemctl reload sshd
```

## 5.1.17 Ensure sshd MACs are configured (Automated)

Level: L1

Create or edit a *.conf file in the /etc/ssh/sshd_config.d/ and add/modify the MACs
line to contain a comma separated list of the site unapproved (weak) MACs preceded
with a - above any Include entries:
Example:

```text
MACs -hmac-md5,hmac-md5-96,hmac-ripemd160,hmac-sha1-96,umac-64@openssh.com,hmac-md5-etm@openssh.com,hmac-md5-96-etm@openssh.com,hmac-ripemd160-etm@openssh.com,hmac-sha1-96-etm@openssh.com,umac-64-etm@openssh.com,umac-128-etm@openssh.com
```

- IF - CVE-2023-48795 has not been reviewed and addressed, the following etm MACs
should be added to the exclude list: hmac-sha1-etm@openssh.com,hmac-sha2-256-
etm@openssh.com,hmac-sha2-512-etm@openssh.com
Run the following command to apply the configuration change to the running sshd
daemon without interrupting active sessions:

```text
# systemctl reload sshd
```

## 5.1.18 Ensure sshd MaxAuthTries is configured (Automated)

Level: L1

Create or edit a *.conf file in the /etc/ssh/sshd_config.d/ and set the
MaxAuthTries parameter to 4 or less above any Include and Match entries as follows:

```text
MaxAuthTries 4
```

Run the following command to apply the configuration change to the running sshd
daemon without interrupting active sessions:

```text
# systemctl reload sshd
```

## 5.1.19 Ensure sshd MaxSessions is configured (Automated)

Level: L1

Create or edit a *.conf file in the /etc/ssh/sshd_config.d/ and set the
MaxSessions parameter to 10 or less above any Include and Match entries as follows:

```text
MaxSessions 10
```

Run the following command to apply the configuration change to the running sshd
daemon without interrupting active sessions:

```text
# systemctl reload sshd
```

## 5.1.20 Ensure sshd MaxStartups is configured (Automated)

Level: L1

Create or edit a *.conf file in the /etc/ssh/sshd_config.d/ and set the
MaxStartups parameter to 10:30:60 or more restrictive above any Include entries as
follows:

```text
MaxStartups 10:30:60
```

Run the following command to apply the configuration change to the running sshd
daemon without interrupting active sessions:

```text
# systemctl reload sshd
```

## 5.1.21 Ensure sshd PermitEmptyPasswords is disabled (Automated)

Level: L1

Create or edit a *.conf file in the /etc/ssh/sshd_config.d/ and set the
PermitEmptyPasswords parameter to no above any Include and Match entries as
follows:

```text
PermitEmptyPasswords no
```

Run the following command to apply the configuration change to the running sshd
daemon without interrupting active sessions:

```text
# systemctl reload sshd
```

## 5.1.22 Ensure sshd PermitRootLogin is disabled (Automated)

Level: L1

Create or edit a *.conf file in the /etc/ssh/sshd_config.d/ and set the
PermitRootLogin parameter to no above any Include and Match entries as follows:

```text
PermitRootLogin no
```

Run the following command to apply the configuration change to the running sshd
daemon without interrupting active sessions:

```text
# systemctl reload sshd
```

## 5.1.23 Ensure sshd PermitUserEnvironment is disabled (Automated)

Level: L1

Create or edit a *.conf file in the /etc/ssh/sshd_config.d/ and set the
PermitUserEnvironment parameter to no above any Include entries as follows:

```text
PermitUserEnvironment no
```

Run the following command to apply the configuration change to the running sshd
daemon without interrupting active sessions:

```text
# systemctl reload sshd
```

## 5.1.24 Ensure sshd UsePAM is enabled (Automated)

Level: L1

Create or edit a *.conf file in the /etc/ssh/sshd_config.d/ and set the UsePAM
parameter to yes above any Include entries as follows:

```text
UsePAM yes
```

Run the following command to apply the configuration change to the running sshd
daemon without interrupting active sessions:

```text
# systemctl reload sshd
```

## 5.2.1 Ensure sudo is installed (Automated)

Level: L1

Install the appropriate sudo implementation for your environment.
Preferred on Debian 13 / Ubuntu 26.04+ (sudo-rs is the default):

```text
# apt install sudo-rs
```

Classic sudo (if explicitly required for plugin support or non-standard Defaults
flags):

```text
# apt install sudo
```

Only if LDAP-backed sudoers via SSSD is required:

```text
# apt install libsss-sudo sssd
```

Note: sudo-ldap is deprecated and being phased out. Debian 13 ("trixie") is the last
Debian release to ship it; on Ubuntu 26.04 and later it is removed entirely and is not
installable. For LDAP-backed sudoers on either distribution, use libsss-sudo together
with sssd. The Debian sudo team recommends migrating existing sudo-ldap
installations to libsss-sudo and sssd. See /usr/share/doc/sudo-
ldap/NEWS.Debian.gz and Debian BTS #1033728 for more detail.

## 5.2.2 Ensure sudo commands use pty (Automated)

Level: L1

Edit the file /etc/sudoers with visudo or a file in /etc/sudoers.d/ with visudo -f
\<PATH TO FILE\> and add the following line:

```text
Defaults use_pty
```

Edit the file /etc/sudoers with visudo and any files in /etc/sudoers.d/ with visudo
-f \<PATH TO FILE\> and remove any occurrence of !use_pty
Note:
• sudo will read each file in /etc/sudoers.d, skipping file names that end in ~ or
contain a . character to avoid causing problems with package manager or editor
temporary/backup files.
• Files are parsed in sorted lexical order. That is, /etc/sudoers.d/01_first will
be parsed before /etc/sudoers.d/10_second.
• Be aware that because the sorting is lexical, not numeric,
/etc/sudoers.d/1_whoops would be loaded after
/etc/sudoers.d/10_second.
• Using a consistent number of leading zeroes in the file names can be used to
avoid such problems.

## 5.2.3 Ensure sudo log file exists (Automated)

Level: L1

Configure durable capture of sudo events using the method appropriate for the installed
implementation.
Method A — sudo-rs (Debian 13 default) and classic sudo via syslog:
Ensure rsyslog or systemd-journald is capturing authpriv.* events. To route sudo
events to a dedicated file via rsyslog:

```text
# printf '%s\n' '# CIS 5.2.3 — durable sudo event capture' \
  'authpriv.*    /var/log/sudo.log' \
  > /etc/rsyslog.d/30-sudo.conf
# systemctl restart rsyslog
```

Then ensure the resulting file has appropriate permissions:

```text
# touch /var/log/sudo.log
# chmod 0640 /var/log/sudo.log
# chown root:adm /var/log/sudo.log
```

Method B — classic sudo only (logfile= Defaults are supported and may be
preferred):
Edit the file /etc/sudoers or a file in /etc/sudoers.d/ with visudo -f \<PATH TO
FILE\> and add the following line:

```text
Defaults logfile="/var/log/sudo.log"
```

WARNING: Defaults logfile="..." is silently ignored by sudo-rs. Do not rely on
this method on a sudo-rs system — use Method A instead.
Notes:
• sudo will read each file in /etc/sudoers.d, skipping file names that end in ~ or
contain a . character to avoid causing problems with package manager or editor
temporary/backup files.
• Files are parsed in sorted lexical order. That is, /etc/sudoers.d/01_first will
be parsed before /etc/sudoers.d/10_second.
• Be aware that because the sorting is lexical, not numeric,
/etc/sudoers.d/1_whoops would be loaded after
/etc/sudoers.d/10_second.
• Using a consistent number of leading zeroes in the file names can be used to
avoid such problems.

## 5.2.4 Ensure users must provide password for escalation (Automated)

Level: L2

Based on the outcome of the audit procedure, use visudo -f \<PATH TO FILE\> to edit
the relevant sudoers file.
Remove any line with occurrences of NOPASSWD tags in the file.

## 5.2.5 Ensure re-authentication for privilege escalation is not disabled globally (Automated)

Level: L1

Configure the operating system to require users to reauthenticate for privilege
escalation.
Based on the outcome of the audit procedure, use visudo -f \<PATH TO FILE\> to edit
the relevant sudoers file.
Remove any occurrences of !authenticate tags in the file(s).

## 5.2.6 Ensure sudo timestamp_timeout is configured (Automated)

Level: L1

Edit /etc/sudoers or a file in /etc/sudoers.d/ with visudo -f \<PATH TO FILE\>
and set timestamp_timeout= to 15 minutes or less per your site policy. The value is in
minutes. This entry may appear on its own or on the same line as other Defaults such
as env_reset.
Example 1:

```text
Defaults env_reset, timestamp_timeout=15
```

Example 2:

```text
Defaults timestamp_timeout=15
Defaults env_reset
```

Note: On older sudo-rs releases the timestamp_timeout directive may be ignored.
After applying the remediation on a sudo-rs target, run sudo -V and confirm the
reported timeout matches expectations. If the value is not honored, upgrade sudo-rs to
a release that supports timestamp_timeout or apply a compensating control via site
policy.

## 5.2.7 Ensure access to the su command is restricted (Automated)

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

Run the following command to install the latest version of libpam-runtime:

```text
# apt install libpam-runtime
```

## 5.3.1.2 Ensure latest version of libpam-modules is installed (Automated)

Level: L1

Run the following command to install the latest version of libpam-modules:

```text
# apt install libpam-modules
```

## 5.3.1.3 Ensure latest version of libpam-pwquality is installed (Automated)

Level: L1

Run the following command to install the latest version of libpam-pwquality:

```text
# apt install libpam-pwquality
```

## 5.3.1.4 Ensure latest version of cracklib-runtime is installed (Automated)

Level: L1

Run the following command to install the latest version of cracklib-runtime:

```text
# apt install cracklib-runtime
```

## 5.3.2.1 Ensure pam_unix module is enabled (Automated)

Level: L1

Run the following command to enable the pam_unix module:

```text
# pam-auth-update --enable unix
```

Note: If a site specific custom profile is being used in your environment to configure
PAM that includes the configuration for the pam_unix module, enable that module
instead

## 5.3.2.2 Ensure pam_faillock module is enabled (Automated)

Level: L1

Create two pam-auth-update profiles in /usr/share/pam-configs/:
1. Create the faillock profile in /usr/share/pam-configs/ with the following
lines:

```text
Name: Enable pam_faillock to deny access
Default: yes
Priority: 0
Auth-Type: Primary
Auth:
        [default=die]                   pam_faillock.so authfail
```

Example Script:

```text
#!/usr/bin/env bash
{
   arr=('Name: Enable pam_faillock to deny access' 'Default: yes' 'Priority: 0' 'Auth-Type: Primary' 'Auth:' '        [default=die]
pam_faillock.so authfail')
   printf '%s\n' "${arr[@]}" > /usr/share/pam-configs/faillock
}
```

2. Create the faillock_notify profile in /usr/share/pam-configs/ with the
following lines:

```text
Name: Notify of failed login attempts and reset count upon success
Default: yes
Priority: 1024
Auth-Type: Primary
Auth:
        requisite                       pam_faillock.so preauth
Account-Type: Primary
Account:
        required                        pam_faillock.so
```

Example Script:

```text
#!/usr/bin/env bash
{
   arr=('Name: Notify of failed login attempts and reset count upon success' 'Default: yes' 'Priority: 1024' 'Auth-Type: Primary' 'Auth:' '
requisite                       pam_faillock.so preauth' 'Account-Type: Primary' 'Account:' '        required
pam_faillock.so')
   printf '%s\n' "${arr[@]}" > /usr/share/pam-configs/faillock_notify
}
```

Run the following command to update the common-auth and common-account PAM
files with the new profiles:

```text
# pam-auth-update --enable <profile_filename>
```

Example:

```text
# pam-auth-update --enable faillock
# pam-auth-update --enable faillock_notify
```

Note:
• The name used for the file must be used in the pam-auth-update --enable
command
• The Name: line should be easily recognizable and understood
• The Priority: Line is important as it effects the order of the lines in the
/etc/pam.d/ files
• If a site specific custom profile is being used in your environment to configure
PAM that includes the configuration for the pam_faillock module, enable that
module instead

## 5.3.2.3 Ensure pam_pwquality module is enabled (Automated)

Level: L1

Run the following script to verify the pam_pwquality.so line exists in a pam-auth-
update profile:

```text
# grep -P -- '\bpam_pwquality\.so\b' /usr/share/pam-configs/*
```

Output should be similar to:

```text
/usr/share/pam-configs/pwquality: requisite pam_pwquality.so retry=3 /usr/share/pam-configs/pwquality: requisite pam_pwquality.so retry=3
```

- IF - similar output is returned:
Run the following command to update /etc/pam.d/common-password with the
returned profile:

```text
# pam-auth-update --enable {PROFILE_NAME}
```

Example:

```text
# pam-auth-update --enable pwquality
```

- IF - similar output is NOT returned:
Create a pam-auth-update profile in /usr/share/pam-configs/ with the following
lines:

```text
Name: Pwquality password strength checking
Default: yes
Priority: 1024
Conflicts: cracklib
Password-Type: Primary
Password:
 requisite pam_pwquality.so retry=3
```

Example:

```text
#!/usr/bin/env bash
{
 arr=('Name: Pwquality password strength checking' 'Default: yes' 'Priority: 1024' 'Conflicts: cracklib' 'Password-Type: Primary' 'Password:' ' requisite pam_pwquality.so retry=3')
 printf '%s\n' "${arr[@]}" > /usr/share/pam-configs/pwquality
}
```

Run the following command to update /etc/pam.d/common-password with the
pwquality profile:

```text
# pam-auth-update --enable pwquality
```

Note:
• The name used for the file must be used in the pam-auth-update --enable
command
• The Name: line should be easily recognizable and understood
• The Priority: Line is important as it effects the order of the lines in the
/etc/pam.d/ files
• If a site specific custom profile is being used in your environment to configure
PAM that includes the configuration for the pam_pwquality module, enable that
module instead

## 5.3.2.4 Ensure pam_pwhistory module is enabled (Automated)

Level: L1

Run the following script to verify the pam_pwhistory.so line exists in a pam-auth-
update profile:

```text
# grep -P -- '\bpam_pwhistory\.so\b' /usr/share/pam-configs/*
```

Output should be similar to:

```text
/usr/share/pam-configs/pwhistory: requisite pam_pwhistory.so remember=24 enforce_for_root use_authtok
```

- IF - similar output is returned:
Run the following command to update /etc/pam.d/common-password with the
returned profile:

```text
# pam-auth-update --enable {PROFILE_NAME}
```

Example:

```text
# pam-auth-update --enable pwhistory
```

- IF - similar output is NOT returned:
Create a pwhistory profile in /usr/share/pam-configs/ with the following lines:

```text
Name: pwhistory password history checking
Default: yes
Priority: 1024
Password-Type: Primary
Password: requisite pam_pwhistory.so remember=24 enforce_for_root use_authtok
```

Example Script:

```text
#!/usr/bin/env bash
{
 arr=('Name: pwhistory password history checking' 'Default: yes' 'Priority: 1024' 'Password-Type: Primary' 'Password:' ' requisite pam_pwhistory.so remember=24 enforce_for_root use_authtok')
 printf '%s\n' "${arr[@]}" > /usr/share/pam-configs/pwhistory
}
```

Run the following command to update /etc/pam.d/common-password with the
pwhistory profile:

```text
# pam-auth-update --enable pwhistory
```

Note:
• The name used for the file must be used in the pam-auth-update --enable
command
• The Name: line should be easily recognizable and understood
• The Priority: Line is important as it effects the order of the lines in the
/etc/pam.d/ files
• If a site specific custom profile is being used in your environment to configure
PAM that includes the configuration for the pam_pwhistory module, enable that
module instead
If the audit identified a non-compliant or conflicting pam_pwhistory entry directly
in /etc/pam.d/common-password, run the following:
1. Check for a conflicting pam_pwhistory entry in common-password:

```text
# grep -P '^\s*password\s+' /etc/pam.d/common-password | grep pam_pwhistory
```

- IF - a non-compliant entry is found (e.g., missing use_authtok, incorrect remember
count, or wrong control flag), remove it and re-enable via pam-auth-update:

```text
# sed -i '/pam_pwhistory/d' /etc/pam.d/common-password
# pam-auth-update --enable pwhistory
```

- IF - no pam_pwhistory entry exists in common-password, no direct action is needed;
the pam-auth-update --enable step above will populate the entry correctly.

## 5.3.3.1.1 Ensure password failed attempts lockout is configured (Automated)

Level: L1

Create or edit the following line in /etc/security/faillock.conf setting the deny
option to 5 or less:

```text
deny = 5
```

Run the following command:

```text
# grep -Pl -- '\bpam_faillock\.so\h+([^#\n\r]+\h+)?deny\b' /usr/share/pam-configs/*
```

Edit any returned files and remove the deny=\<N\> arguments from the
pam_faillock.so line(s).

## 5.3.3.1.2 Ensure password unlock time is configured (Automated)

Level: L1

Set password unlock time to conform to site policy. unlock_time should be 0 (never),
or 900 seconds or greater.
Edit /etc/security/faillock.conf and update or add the following line:

```text
unlock_time = 900
```

Run the following command: remove the unlock_time argument from the
pam_faillock.so module in the PAM files:

```text
# grep -Pl -- '\bpam_faillock\.so\h+([^#\n\r]+\h+)?unlock_time\b' /usr/share/pam-configs/*
```

Edit any returned files and remove the unlock_time=\<N\> argument from the
pam_faillock.so line(s).

## 5.3.3.1.3 Ensure password failed attempts lockout includes root account (Automated)

Level: L2

Edit /etc/security/faillock.conf:
• Remove or update any line containing root_unlock_time, - OR - set it to a
value of 60 or more
• Update or add the following line

```text
even_deny_root
```

Run the following command:

```text
# grep -Pl --'\bpam_faillock\.so\h+([^#\n\r]+\h+)?(even_deny_root|root_unlock_time)' /usr/share/pam-configs/*
```

Edit any returned files and remove the even_deny_root and root_unlock_time
arguments from the pam_faillock.so line(s).
Note: It is recommended to remove any duplicate or contradictory entries of
even_deny_root and root_unlock_time found in /usr/share/pam-configs/ files
and only use the centralized /etc/security/faillock.conf to set even_deny_root.

## 5.3.3.2.1 Ensure password number of changed characters is configured (Automated)

Level: L1

Create or modify a file ending in .conf in the /etc/security/pwquality.conf.d/
directory or the file /etc/security/pwquality.conf and add or modify the following
line to set difok to 2 or more. Ensure setting conforms to local site policy:
Example:

```text
#!/usr/bin/env bash
{
   sed -ri 's/^\s*difok\s*=/# &/' /etc/security/pwquality.conf
   [ ! -d /etc/security/pwquality.conf.d/ ] && mkdir /etc/security/pwquality.conf.d/
   printf '\n%s' "difok = 2" > /etc/security/pwquality.conf.d/50-pwdifok.conf
}
```

Run the following command:

```text
# grep -Pl -- '\bpam_pwquality\.so\h+([^#\n\r]+\h+)?difok\b' /usr/share/pam-configs/*
```

Edit any returned files and remove the difok argument from the pam_pwquality.so
line(s):

## 5.3.3.2.2 Ensure password length is configured (Automated)

Level: L1

Create or modify a file ending in .conf in the /etc/security/pwquality.conf.d/
directory or the file /etc/security/pwquality.conf and add or modify the following
line to set password length of 14 or more characters. Ensure that password length
conforms to local site policy:
Example:

```text
#!/usr/bin/env bash
{
   sed -ri 's/^\s*minlen\s*=/# &/' /etc/security/pwquality.conf
   [ ! -d /etc/security/pwquality.conf.d/ ] && mkdir /etc/security/pwquality.conf.d/
   printf '\n%s' "minlen = 14" > /etc/security/pwquality.conf.d/50-pwlength.conf
}
```

Run the following command:

```text
# grep -Pl -- '\bpam_pwquality\.so\h+([^#\n\r]+\h+)?minlen\b' /usr/share/pam-configs/*
```

Edit any returned files and remove the minlen argument from the pam_pwquality.so
line(s):

## 5.3.3.2.3 Ensure password complexity is configured (Manual)

Level: L1

Note: CIS password complexity requirements may differ from other frameworks
or policies, adherence to site-specific policy is imperative.
Run the following command:

```text
# grep -Pl -- '\bpam_pwquality\.so\h+([^#\n\r]+\h+)?(minclass|[dulo]credit)\b' /usr/share/pam-configs/*
```

Edit any returned files and remove the minclass, dcredit, ucredit, lcredit, and
ocredit arguments from the pam_pwquality.so line(s)
Create or modify a file ending in .conf in the /etc/security/pwquality.conf.d/
directory or the file /etc/security/pwquality.conf and add or modify the following
line(s) to set complexity according to local site policy:
• minclass = _N_
• dcredit = _N_ # Value should be either 0 or a number proceeded by a minus (-
) symbol
• ucredit = -1 # Value should be either 0 or a number proceeded by a minus (-)
symbol
• ocredit = -1 # Value should be either 0 or a number proceeded by a minus (-)
symbol
• lcredit = -1 # Value should be either 0 or a number proceeded by a minus (-)
symbol
Example 1 - Set minclass = 3:

```text
#!/usr/bin/env bash
{
   sed -ri 's/^\s*minclass\s*=/# &/' /etc/security/pwquality.conf
   sed -ri 's/^\s*[dulo]credit\s*=/# &/' /etc/security/pwquality.conf
   [ ! -d /etc/security/pwquality.conf.d/ ] && mkdir /etc/security/pwquality.conf.d/
   printf '\n%s' "minclass = 3" > /etc/security/pwquality.conf.d/50-pwcomplexity.conf
}
```

Example 2 - set dcredit = -1, ucredit = -1, and lcredit = -1:

```text
#!/usr/bin/env bash
{
   sed -ri 's/^\s*minclass\s*=/# &/' /etc/security/pwquality.conf
   sed -ri 's/^\s*[dulo]credit\s*=/# &/' /etc/security/pwquality.conf
   [ ! -d /etc/security/pwquality.conf.d/ ] && mkdir /etc/security/pwquality.conf.d/
   printf '%s\n' "dcredit = -1" "ucredit = -1" "lcredit = -1" > /etc/security/pwquality.conf.d/50-pwcomplexity.conf
}
```

## 5.3.3.2.4 Ensure password same consecutive characters is configured (Automated)

Level: L1

Create or modify a file ending in .conf in the /etc/security/pwquality.conf.d/
directory or the file /etc/security/pwquality.conf and add or modify the following
line to set maxrepeat to 3 or less and not 0. Ensure setting conforms to local site policy:
Example:

```text
#!/usr/bin/env bash
{
 sed -ri 's/^\s*maxrepeat\s*=/# &/' /etc/security/pwquality.conf
 [ ! -d /etc/security/pwquality.conf.d/ ] && mkdir /etc/security/pwquality.conf.d/
 printf '\n%s' "maxrepeat = 3" > /etc/security/pwquality.conf.d/50-pwrepeat.conf
}
```

Run the following command to check if any pam-configs profile sets maxrepeat:

```text
# grep -Pl -- '\bpam_pwquality\.so\h+([^#\n\r]+\h+)?maxrepeat\b' /usr/share/pam-configs/*
```

Edit any returned files and remove the maxrepeat argument from the
pam_pwquality.so line(s).

## 5.3.3.2.5 Ensure password maximum sequential characters is configured (Automated)

Level: L1

Create or modify a file ending in .conf in the /etc/security/pwquality.conf.d/
directory or the file /etc/security/pwquality.conf and add or modify the following
line to set maxsequence to 3 or less and not 0. Ensure setting conforms to local site
policy:
Example:

```text
#!/usr/bin/env bash
{
   sed -ri 's/^\s*maxsequence\s*=/# &/' /etc/security/pwquality.conf
   [ ! -d /etc/security/pwquality.conf.d/ ] && mkdir /etc/security/pwquality.conf.d/
   printf '\n%s' "maxsequence = 3" > /etc/security/pwquality.conf.d/50-pwmaxsequence.conf
}
```

Run the following command:

```text
# grep -Pl -- '\bpam_pwquality\.so\h+([^#\n\r]+\h+)?maxsequence\b' /usr/share/pam-configs/*
```

Edit any returned files and remove the maxsequence argument from the
pam_pwquality.so line(s):

## 5.3.3.2.6 Ensure password dictionary check is enabled (Automated)

Level: L1

Edit any file ending in .conf in the /etc/security/pwquality.conf.d/ directory
and/or the file /etc/security/pwquality.conf and comment out or remove any
instance of dictcheck = 0:
Example:

```text
# sed -ri 's/^\s*dictcheck\s*=/# &/' /etc/security/pwquality.conf /etc/security/pwquality.conf.d/*.conf 2>/dev/null
```

Run the following command:

```text
# grep -Pl -- '\bpam_pwquality\.so\h+([^#\n\r]+\h+)?dictcheck\b' /usr/share/pam-configs/*
```

Edit any returned files and remove the dictcheck argument from the
pam_pwquality.so line(s)

## 5.3.3.2.7 Ensure password quality checking is enforced (Automated)

Level: L1

Run the following command:

```text
# grep -Pl -- '\bpam_pwquality\.so\h+([^#\n\r]+\h+)?enforcing=0\b' /usr/share/pam-configs/*
```

Edit any returned files and remove the enforcing=0 argument from the
pam_pwquality.so line(s)
Edit /etc/security/pwquality.conf and all files ending in .conf in the
/etc/security/pwquality.conf.d/ directory and remove or comment out any line
containing the enforcing = 0 argument:
Example:

```text
# sed -ri 's/^\s*enforcing\s*=\s*0/# &/' /etc/security/pwquality.conf /etc/security/pwquality.conf.d/*.conf
```

## 5.3.3.2.8 Ensure password quality is enforced for the root user (Automated)

Level: L1

Edit or add the following line in a *.conf file in /etc/security/pwquality.conf.d or
in /etc/security/pwquality.conf:
Example:

```text
#!/usr/bin/env bash
{
   [ ! -d /etc/security/pwquality.conf.d/ ] && mkdir /etc/security/pwquality.conf.d/
   printf '\n%s\n' "enforce_for_root" > /etc/security/pwquality.conf.d/50-pwroot.conf
}
```

## 5.3.3.3.1 Ensure password history remember is configured (Automated)

Level: L1

Note: The options specified on the pam_pwhistory.so module command
line override the values from the pwhistory.conf configuration file. The
pwhistory.conf file is the preferred method over configuring
pam_pwhistory directly. Only one method should be used; if
remember=\<N\> is set in both locations and the values differ, the per-
module argument wins and the pwhistory.conf value is silently ignored.
Step 1 - Set the value in pwhistory.conf (preferred method):
Edit /etc/security/pwhistory.conf and add or modify the remember option, setting
it to 24 or more depending on local site policy:

```text
remember = 24
```

Step 2 (conditional) - Reconcile any conflicting pam-configs profile:
If a profile under /usr/share/pam-configs/ sets remember=\<N\> on the
pam_pwhistory.so line and the value differs from what was set in Step 1, the per-
module argument will override pwhistory.conf. List the candidate profiles:

```text
# grep -RPl '\bpam_pwhistory\.so\b' /usr/share/pam-configs/
```

For each profile returned, open the file in a text editor and locate the Password: and
Password-Initial: blocks. Remove the remember=\<N\> argument from the
pam_pwhistory.so line in those blocks (leave any other arguments such as
enforce_for_root or use_authtok in place).
Re-render /etc/pam.d/common-password from the updated profile by running:

```text
# pam-auth-update --enable <profile-name>
```

where \<profile-name\> matches the filename in /usr/share/pam-configs/ (without
any path).
Verification:
Confirm that pwhistory.conf carries the intended value and that no conflicting per-
module argument remains:

```text
# grep -Pi -- '^\h*remember\h*=\h*\d+\b' /etc/security/pwhistory.conf
# grep -PHs -- '\bpam_pwhistory\.so\b[^#\n\r]*\bremember=' /etc/pam.d/common-password
```

The first command should return remember = 24 (or your site-policy value). The
second command should return no output.

## 5.3.3.3.2 Ensure password history is enforced for the root user (Automated)

Level: L1

Note: The options specified on the pam_pwhistory.so module command
line override the values from the pwhistory.conf configuration file. The
pwhistory.conf file is the preferred method over configuring
pam_pwhistory directly. Additionally, if both methods are used to set the
same option, pwhistory may silently ignore one — only one method
should be used.
Step 1 — Configure /etc/security/pwhistory.conf (preferred method):
Edit /etc/security/pwhistory.conf and add or set the enforce_for_root option:

```text
enforce_for_root
```

Step 2 — Reconcile the pam-configs profile (conditional cleanup):
- IF - the pam_pwhistory profile in /usr/share/pam-configs/ has been used to
configure pwhistory (i.e. an enforce_for_root argument is present on the
pam_pwhistory.so line), remove that argument so the value in pwhistory.conf is the
single source of truth. Run the following script:

```text
#!/usr/bin/env bash
{
profiles=$(grep -Rl "pam_pwhistory.so" /usr/share/pam-configs/ || true)
for profile in $profiles; do
 if grep -Pq '\h+pam_pwhistory\.so\h+([^#\n\r]+\h+)?enforce_for_root\b' "$profile"; then
 sed -Ei '/pam_pwhistory\.so/s/\benforce_for_root\b//g' "$profile"
 sed -Ei 's/[[:space:]]+/ /g' "$profile"
 echo "Updated pam profile: $profile"
 pam-auth-update --package < /dev/null
 fi
done
}
```

Verification:
After applying Step 1 (and Step 2 if applicable), confirm the setting is in effect:

```text
# grep -Pi -- '^\h*enforce_for_root\b' /etc/security/pwhistory.conf
# grep -P -- '\bpam_pwhistory\.so\b' /etc/pam.d/common-password
```

The first command should return enforce_for_root. The second command should
return the pam_pwhistory.so line without an enforce_for_root argument (so the
pwhistory.conf value applies).

## 5.3.3.3.3 Ensure pam_pwhistory includes use_authtok (Automated)

Level: L1

Note: The options specified on the pam_pwhistory.so module command
line override the values from the pwhistory.conf configuration file. The
pwhistory.conf file is the preferred method over configuring
pam_pwhistory directly. Additionally, if both methods are used to set the
same option, pwhistory may silently ignore one — only one method
should be used.
Step 1 — Configure /etc/security/pwhistory.conf (preferred method):
Edit /etc/security/pwhistory.conf and add or set the use_authtok option:

```text
use_authtok
```

Step 2 — Reconcile the pam-configs profile (conditional cleanup):
- IF - the pam_pwhistory profile in /usr/share/pam-configs/ has been used to
configure pwhistory (i.e. a use_authtok argument is present on the
pam_pwhistory.so line), remove that argument so the value in pwhistory.conf is the
single source of truth. Run the following script:

```text
#!/usr/bin/env bash
{
profiles=$(grep -Rl "pam_pwhistory.so" /usr/share/pam-configs/ || true)
for profile in $profiles; do
 if grep -Pq '\h+pam_pwhistory\.so\h+([^#\n\r]+\h+)?use_authtok\b' "$profile"; then
 sed -Ei '/pam_pwhistory\.so/s/\buse_authtok\b//g' "$profile"
 sed -Ei 's/[[:space:]]+/ /g' "$profile"
 echo "Updated pam profile: $profile"
 pam-auth-update --package < /dev/null
 fi
done
}
```

Verification:
After applying Step 1 (and Step 2 if applicable), confirm the setting is in effect:

```text
# grep -Pi -- '^\h*use_authtok\b' /etc/security/pwhistory.conf
# grep -P -- '\bpam_pwhistory\.so\b' /etc/pam.d/common-password
```

The first command should return use_authtok. The second command should return the
pam_pwhistory.so line without a use_authtok argument (so the pwhistory.conf
value applies).

## 5.3.3.4.1 Ensure pam_unix does not include nullok (Automated)

Level: L1

Run the following command:

```text
# grep -PH -- '^\h*([^#\n\r]+\h+)?pam_unix\.so\h+([^#\n\r]+\h+)?nullok\b' /usr/share/pam-configs/*
```

Edit any files returned and remove the nullok argument for the pam_unix lines
Example File:

```text
Name: Unix authentication
Default: yes
Priority: 256
Auth-Type: Primary
Auth:
        [success=end default=ignore]    pam_unix.so try_first_pass # <-**ensure line does not include nullok nullok**
Auth-Initial:
        [success=end default=ignore]    pam_unix.so # <- **ensure line does not include nullok nullok**
Account-Type: Primary
Account:
        [success=end new_authtok_reqd=done default=ignore]      pam_unix.so Account-Initial:
        [success=end new_authtok_reqd=done default=ignore]      pam_unix.so
Session-Type: Additional
Session:
        required        pam_unix.so
Session-Initial:
        required        pam_unix.so
Password-Type: Primary
Password:
        [success=end default=ignore]    pam_unix.so obscure use_authtok try_first_pass yescrypt
Password-Initial:
        [success=end default=ignore]    pam_unix.so obscure yescrypt
```

Run the following command to update the files in the /etc/pam.d/ directory:

```text
# pam-auth-update --enable <EDITED_PROFILE_NAME>
```

Example:

```text
# pam-auth-update --enable unix
```

Note: If custom files are being used, the corresponding files in /etc/pam.d/ would
need to be edited directly, and the pam-auth-update --enable
\<EDITED_PROFILE_NAME\> command skipped

## 5.3.3.4.2 Ensure pam_unix does not include remember (Automated)

Level: L1

Run the following command:

```text
# grep -PH -- '^\h*([^#\n\r]+\h+)?pam_unix\.so\h+([^#\n\r]+\h+)?remember\b' /usr/share/pam-configs/*
```

Edit any files returned and remove the remember=_\<N\>_ argument for the pam_unix
lines
Example output:

```text
[success=end default=ignore]   pam_unix.so obscure use_authtok try_first_pass yescrypt remember=5 # **<- remove remember=<N>**
[success=end default=ignore]   pam_unix.so obscure yescrypt remember=5 # **<-remove remember=<N>**
```

Run the following command to update the files in the /etc/pam.d/ directory:

```text
# pam-auth-update --enable <EDITED_PROFILE_NAME>
```

Example:

```text
# pam-auth-update --enable unix
```

Note: If custom files are being used, the corresponding files in /etc/pam.d/ would
need to be edited directly, and the pam-auth-update --enable
\<EDITED_PROFILE_NAME\> command skipped

## 5.3.3.4.3 Ensure pam_unix includes a strong password hashing algorithm (Automated)

Level: L1

Run the following command:

```text
# awk '/Password-Type:/{ f = 1;next } /-Type:/{ f = 0 } f {if (/pam_unix\.so/) print FILENAME}' /usr/share/pam-configs/*
```

Edit any returned files and edit or add a strong hashing algorithm, either sha512 or
yescrypt, that meets local site policy to the pam_unix lines in the Password section:
Example File:

```text
Name: Unix authentication
Default: yes
Priority: 256
Auth-Type: Primary # <- Start of "Auth" section
Auth:
        [success=end default=ignore]    pam_unix.so try_first_pass
Auth-Initial:
        [success=end default=ignore]    pam_unix.so
Account-Type: Primary # <- Start of "Account" section
Account:
        [success=end new_authtok_reqd=done default=ignore]      pam_unix.so Account-Initial:
        [success=end new_authtok_reqd=done default=ignore]      pam_unix.so
Session-Type: Additional  # <- Start of "Session" section
Session:
        required        pam_unix.so
Session-Initial:
        required        pam_unix.so
Password-Type: Primary # <- Start of "Password" section
Password:
        [success=end default=ignore]    pam_unix.so obscure use_authtok try_first_pass yescrypt # <- **ensure hashing algorithm is either sha512 or yescrypt**
Password-Initial:
        [success=end default=ignore]    pam_unix.so obscure yescrypt # <-**ensure hashing algorithm is either sha512 or yescrypt**
```

Run the following command to update the files in the /etc/pam.d/ directory:

```text
# pam-auth-update --enable <MODIFIED_PROFILE_NAME>
```

Example:

```text
# pam-auth-update --enable unix
```

## 5.3.3.4.4 Ensure pam_unix includes use_authtok (Automated)

Level: L1

Run the following command:

```text
# awk '/Password-Type:/{ f = 1;next } /-Type:/{ f = 0 } f {if (/pam_unix\.so/) print FILENAME}' /usr/share/pam-configs/*
```

Edit any returned files add use_authtok to the pam_unix line in the Password section
under Password: subsection:
Note: The if the file's Password section includes a Password-Initial: subsection,
use_authtok should not be added to the pam_unix line in the Password-Initial:
subsection
Example File:

```text
Name: Unix authentication
Default: yes
Priority: 256
Auth-Type: Primary # <- Start of "Auth" section
Auth:
        [success=end default=ignore]    pam_unix.so try_first_pass
Auth-Initial:
        [success=end default=ignore]    pam_unix.so
Account-Type: Primary # <- Start of "Account" section
Account:
        [success=end new_authtok_reqd=done default=ignore]      pam_unix.so Account-Initial:
        [success=end new_authtok_reqd=done default=ignore]      pam_unix.so
Session-Type: Additional  # <- Start of "Session" section
Session:
        required        pam_unix.so
Session-Initial:
        required        pam_unix.so
Password-Type: Primary # <- Start of "Password" section
Password:
        [success=end default=ignore]    pam_unix.so obscure use_authtok try_first_pass yescrypt # <- **ensure line includes use_authtok**
Password-Initial:
        [success=end default=ignore]    pam_unix.so obscure yescrypt # <-**Password-Initial: subsection does not include use_authtok
```

Run the following command to update the files in the /etc/pam.d/ directory:

```text
# pam-auth-update --enable <MODIFIED_PROFILE_NAME>
```

Example:

```text
# pam-auth-update --enable unix
```

## 5.4.1.1 Ensure password expiration is configured (Automated)

Level: L1

Edit /etc/login.defs and set PASS_MAX_DAYS to a value greater than 0 that follows
local site policy:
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

Warning: If a password has been set at system install or kickstart, the last change
date field is not set, In this case, setting PASS_MAX_DAYS will immediately expire the
password. One possible solution is to populate the last change date field through a
command like: chage -d "$(date +%Y-%m-%d)" root

## 5.4.1.2 Ensure minimum password days is configured (Manual)

Level: L2

Edit /etc/login.defs and set PASS_MIN_DAYS to a value greater than 0 that follows
local site policy:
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
ENCRYPT_METHOD YESCRYPT
```

Note:
• This only effects local groups' passwords created after updating the file to use
sha512 or yescrypt.
• If it is determined that the password algorithm being used is not sha512 or
yescrypt, once it is changed, it is recommended that all group passwords be
updated to use the stronger hashing algorithm.
• It is recommended that the chosen hashing algorithm is consistent across
/etc/login.defs and the PAM configuration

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
to a inactive age of 45 days or less that follows local site policy:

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
Examples
Reset last change date to today for a single user:

```text
# chage -d "$(date +%Y-%m-%d)" <user>
```

Force password change on next login (recommended companion):

```text
# chage -d 0 <user>
```

## 5.4.2.1 Ensure root is the only UID 0 account (Automated)

Level: L1

Run the following command to change the root account UID to 0:

```text
# usermod -u 0 root
```

Modify any users other than root with UID 0 and assign them a new UID.

## 5.4.2.2 Ensure root is the only GID 0 account (Automated)

Level: L1

Run the following command to set the root user's GID to 0:

```text
# usermod -g 0 root
```

Run the following command to set the root group's GID to 0:

```text
# groupmod -g 0 root
```

Remove any users other than the root user with GID 0 or assign them a new GID if
appropriate.

## 5.4.2.3 Ensure group root is the only GID 0 group (Automated)

Level: L1

Run the following command to set the root group's GID to 0:

```text
# groupmod -g 0 root
```

Remove any groups other than the root group with GID 0 or assign them a new GID if
appropriate.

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

Correct or justify any:
• Locations that are not directories
• Empty directories (::)
• Trailing (:)
• Current working directory (.)
• Non root owned directories
• Directories that less restrictive than mode 0755

## 5.4.2.6 Ensure root user umask is configured (Automated)

Level: L1

Edit /root/.profile and /root/.bashrc and either:
• remove, comment out, or update any line with umask.
- OR -
• update any line that includes umask to a value of 0027 or more restrictive.
Example:

```text
umask 027
```

Note: the Recommendation "Ensure default user umask is configured" includes
guidance to set the default umask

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
   l_valid_shells="^($( awk -F\/ '$NF != "nologin" {print}' /etc/shells | sed -rn '/^\//{s,/,\\\\/,g;p}' | paste -s -d '|' - ))$"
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

Example script::

```text
#!/usr/bin/env bash
{
   l_valid_shells="^($(awk -F\/ '$NF != "nologin" {print}' /etc/shells | sed -rn '/^\//{s,/,\\\\/,g;p}' | paste -s -d '|' - ))$"
   while IFS= read -r l_user; do
      passwd -S "$l_user" | awk '$2 !~ /^L/ {system ("usermod -L " $1)}'
   done < <(awk -v pat="$l_valid_shells" -F: '($1 != "root" && $(NF) !~ pat) {print $1}' /etc/passwd)
}
```

## 5.4.3.1 Ensure nologin is not listed in /etc/shells (Automated)

Level: L2

Edit /etc/shells and remove any lines that include nologin

## 5.4.3.2 Ensure default user shell timeout is configured (Automated)

Level: L1

Review /etc/bashrc, /etc/profile, and all files ending in *.sh in the
/etc/profile.d/ directory and remove or edit all TMOUT=_n_ entries to follow local site
policy. TMOUT should not exceed 900 or be equal to 0.
Configure TMOUT in one of the following files:
• A file in the /etc/profile.d/ directory ending in .sh
• /etc/profile
• /etc/bashrc
Example command to set TMOUT to 900 seconds in a file in /etc/profile.d/:

```text
# printf '%s\n' "# Set TMOUT to 900 seconds" "typeset -xr TMOUT=900" > /etc/profile.d/50-tmout.sh
```

TMOUT configuration examples:

```text
typeset -xr TMOUT=900
```

Deprecated methods:
• As multiple lines:

```text
TMOUT=900
readonly TMOUT
export TMOUT
```

• As a single line:

```text
readonly TMOUT=900 ; export TMOUT
```

## 5.4.3.3 Ensure default user umask is configured (Automated)

Level: L1

1. Run the following script to comment out all occurrences of umask that are less
restrictive than 027 in files ending in *.sh in the /etc/profile.d/ directory:

```text
#!/usr/bin/env bash
{
   while IFS= read -r -d $'\0' l_file; do
      sed -ri '/^\s*umask\s+0?(0[01][0-7]|0[0-7][^7]|[^0][0-7][0-7])(\s*|\s+.*)$/s/^/# /' "$l_file"
   done < <(find /etc/profile.d/ -type f -name '*.sh' -print0)
}
```

2. Create or edit a file in /etc/profile.d/ ending in *.sh and add or modify the
following line:

```text
umask 0027
```

Example:

```text
# printf '%s\n' "" "umask 027" >> /etc/profile.d/60-default_umask.sh
```

3. Edit /etc/login.defs and add or update the following line:

```text
UMASK 027
```

Notes:
• This method only applies to bash and shell. If other shells are supported on the
system, it is recommended that their configuration files also are checked
• If the pam_umask.so module is going to be used to set umask, ensure that it's not
being overridden by another setting. Refer to the PAM_UMASK(8) man page for
more information

## 6.1.1.1.1 Ensure journald service is active (Automated)

Level: L1

Run the following commands to unmask, enable, and start systemd-
journald.service

```text
# systemctl unmask systemd-journald.service
# systemctl --now enable systemd-journald.service
```

## 6.1.1.1.2 Ensure systemd-journal-remote service is not in use (Automated)

Level: L1

Run the following commands to stop and mask systemd-journal-remote.socket and
systemd-journal-remote.service:

```text
# systemctl stop systemd-journal-remote.socket systemd-journal-remote.service
# systemctl mask systemd-journal-remote.socket systemd-journal-remote.service
```

## 6.1.1.1.3 Ensure journald is configured to send logs to rsyslog (Automated)

Level: L1

- IF - Journald is the preferred method for capturing logs, this section and
Recommendation should be skipped and the "Configure Journald" section followed.
- IF - rsyslog is the preferred method for capturing logs:
Set the following parameter in the [Journal] section in
/etc/systemd/journald.conf or a file in /etc/systemd/journald.conf.d/ ending
in .conf:

```text
ForwardToSyslog=yes
```

Example:

```text
#!/usr/bin/env bash
{
 [ ! -d /etc/systemd/journald.conf.d/ ] && mkdir -p /etc/systemd/journald.conf.d/
 if grep -Psq -- '^\h*\[Journal\]' /etc/systemd/journald.conf.d/60-journald.conf; then
 printf '%s\n' "ForwardToSyslog=yes" >> /etc/systemd/journald.conf.d/60-journald.conf
 else
 printf '%s\n' "[Journal]" "ForwardToSyslog=yes" >> /etc/systemd/journald.conf.d/60-journald.conf
 fi
}
```

Note: Drop-in configuration files have higher precedence and override the
main configuration file. Files in the *.conf.d/ configuration subdirectories
are sorted by their filename in lexicographic order, regardless of in which
of the subdirectories they reside. When multiple files specify the same
option, for options which accept just a single value, the entry in the file
sorted last takes precedence, and for options which accept a list of values,
entries are collected as they occur in the sorted files.
Run to following command to update the parameters in the service:
Restart systemd-journald.service:

```text
# systemctl reload-or-restart systemd-journald.service
```

## 6.1.1.1.4 Ensure journald log file access is configured (Manual)

Level: L1

If the default configuration is not appropriate for the site specific requirements, copy
/usr/lib/tmpfiles.d/systemd.conf to /etc/tmpfiles.d/systemd.conf and
modify as required. Requirements is either 0640 or site policy if that is less restrictive.

## 6.1.1.1.5 Ensure journald log file rotation is configured (Manual)

Level: L1

Edit /etc/systemd/journald.conf or a file ending in .conf the
/etc/systemd/journald.conf.d/ directory. Set the following parameters in the
[Journal] section to ensure logs are rotated according to site policy. The settings
should be carefully understood as there are specific edge cases and prioritization of
parameters.
Example Configuration

```text
[Journal]
SystemMaxUse=1G
SystemKeepFree=500M
RuntimeMaxUse=200M
RuntimeKeepFree=50M
MaxFileSec=1month
```

Note: If these settings appear in a canonically later file, or later in the same file, the
setting will be overwritten
Run the following command to apply the configuration change:

```text
# systemctl reload-or-restart systemd-journald
```

## 6.1.1.1.6 Ensure journald Storage is configured (Automated)

Level: L1

Set the following parameter in the [Journal] section in
/etc/systemd/journald.conf or a file in /etc/systemd/journald.conf.d/ ending
in .conf:

```text
Storage=persistent
```

Example:

```text
#!/usr/bin/env bash
{
   [ ! -d /etc/systemd/journald.conf.d/ ] && mkdir -p /etc/systemd/journald.conf.d/
   if grep -Psq -- '^\h*\[Journal\]' /etc/systemd/journald.conf.d/60-journald.conf; then
      printf '%s\n' "Storage=persistent" >> /etc/systemd/journald.conf.d/60-journald.conf
   else
      printf '%s\n' "" "[Journal]" "Storage=persistent" >> /etc/systemd/journald.conf.d/60-journald.conf
   fi
}
```

Note: Drop-in configuration files have higher precedence and override the main
configuration file. Files in the *.conf.d/ configuration subdirectories are sorted by their
filename in lexicographic order, regardless of in which of the subdirectories they reside.
When multiple files specify the same option, for options which accept just a single value,
the entry in the file sorted last takes precedence, and for options which accept a list of
values, entries are collected as they occur in the sorted files.
Run to following command to update the parameters in the service:

```text
# systemctl reload-or-restart systemd-journald
```

## 6.1.1.1.7 Ensure journald Compress is configured (Automated)

Level: L1

Set the following parameter in the [Journal] section in
/etc/systemd/journald.conf or a file in /etc/systemd/journald.conf.d/ ending
in .conf:

```text
Compress=yes
```

Example:

```text
#!/usr/bin/env bash
{
   [ ! -d /etc/systemd/journald.conf.d/ ] && mkdir -p /etc/systemd/journald.conf.d/
   if grep -Psq -- '^\h*\[Journal\]' /etc/systemd/journald.conf.d/60-journald.conf; then
      printf '%s\n' "" "Compress=yes" >> /etc/systemd/journald.conf.d/60-journald.conf
   else
      printf '%s\n' "" "[Journal]" "Compress=yes" >> /etc/systemd/journald.conf.d/60-journald.conf
   fi
}
```

Note: Drop-in configuration files have higher precedence and override the main
configuration file. Files in the *.conf.d/ configuration subdirectories are sorted by their
filename in lexicographic order, regardless of in which of the subdirectories they reside.
When multiple files specify the same option, for options which accept just a single value,
the entry in the file sorted last takes precedence, and for options which accept a list of
values, entries are collected as they occur in the sorted files.
Run to following command to update the parameters in the service:

```text
# systemctl reload-or-restart systemd-journald
```

## 6.1.2.1 Ensure rsyslog is installed (Automated)

Level: L1

Run the following command to install rsyslog:

```text
# apt install rsyslog
```

## 6.1.2.2 Ensure rsyslog service is enabled and active (Automated)

Level: L1

- IF - rsyslog is being used for logging on the system:
Run the following commands to unmask, enable, and start rsyslog.service:

```text
# systemctl unmask rsyslog.service
# systemctl enable rsyslog.service
# systemctl start rsyslog.service
```

## 6.1.2.3 Ensure rsyslog log file creation mode is configured (Automated)

Level: L1

Edit either /etc/rsyslog.conf or a dedicated .conf file in /etc/rsyslog.d/ and set
$FileCreateMode to 0640 or more restrictive:

```text
$FileCreateMode 0640
```

Restart the service:

```text
# systemctl restart rsyslog
```

## 6.1.2.4 Ensure rsyslog logging is configured (Manual)

Level: L1

Edit the following lines in the /etc/rsyslog.conf and /etc/rsyslog.d/*.conf files
as appropriate for your environment.
Note: The below configuration is shown for example purposes only. Due
care should be given to how the organization wishes to store log data.

```text
*.emerg                                  :omusrmsg:*
auth,authpriv.*                          /var/log/auth.log
mail.*                                  -/var/log/mail
mail.info                               -/var/log/mail.info
mail.warning                            -/var/log/mail.warn
mail.err                                 /var/log/mail.err
cron.*                                   /var/log/cron
*.=warning;*.=err                       -/var/log/warn
*.crit                                   /var/log/warn *.*;mail.none;news.none                 -/var/log/messages
local0,local1.*                         -/var/log/localmessages local2,local3.*                         -/var/log/localmessages local4,local5.*                         -/var/log/localmessages local6,local7.*                         -/var/log/localmessages
```

Run the following command to reload the rsyslogd configuration:

```text
# systemctl restart rsyslog
```

## 6.1.2.5 Ensure rsyslog is configured to send logs to a remote log host (Manual)

Level: L1

Edit the /etc/rsyslog.conf and /etc/rsyslog.d/*.conf files and add the following
line (where loghost.example.com is the name of your central log host). The target
directive may either be a fully qualified domain name or an IP address.
Example:

```text
*.* action(type="omfwd" target="loghost.example.com" port="514" protocol="tcp"
           action.resumeRetryCount="100"
           queue.type="LinkedList" queue.size="1000")
```

Run the following command to reload rsyslog.service:

```text
# systemctl reload-or-restart rsyslog.service
```

## 6.1.2.6 Ensure rsyslog is not configured to receive logs from a remote client (Automated)

Level: L1

Should there be any active log server configuration found in the auditing section, modify
those files and remove the specific lines highlighted by the audit. Verify none of the
following entries are present in any of /etc/rsyslog.conf or
/etc/rsyslog.d/*.conf.
advanced format

```text
module(load="imtcp")
input(type="imtcp" port="514")
module(load="imudp")
input(type="imudp" port="514")
```

deprecated legacy format

```text
$ModLoad imtcp
$InputTCPServerRun
$ModLoad imudp
$UDPServerRun
```

Restart the service:

```text
# systemctl restart rsyslog
```

## 6.1.2.7 Ensure logrotate is configured (Manual)

Level: L1

Edit /etc/logrotate.conf and /etc/logrotate.d/* to ensure logs are rotated
according to site policy.

## 6.1.2.8 Ensure rsyslog-gnutls is installed (Automated)

Level: L2

Run the following command to install rsyslog-gnutls:

```text
# apt install rsyslog-gnutls
```

## 6.1.2.9 Ensure rsyslog forwarding uses gtls (Automated)

Level: L2

Edit rsyslog.conf or a .conf file in /etc/rsyslog.d/ to use gtls:
Example /etc/rsyslog.d/40-forward.conf

```text
# certificate files - just CA for a client global(DefaultNetstreamDriverCAFile="/path/to/contrib/gnutls/ca.pem")
# set up the action for all messages
action(type="omfwd" protocol="tcp" target="s.example.net" port="6514"
       StreamDriver="gtls" StreamDriverMode="1" StreamDriverAuthMode="anon")
```

## 6.1.2.10 Ensure rsyslog CA certificates are configured (Manual)

Level: L2

Edit /etc/rsyslog.conf or a .conf file in /etc/rsyslog.d/ to configure the correct
path to the CA certificate file. Choose one of the three forms below.
Example 1 — global form, system CA bundle:

```text
global(DefaultNetstreamDriverCAFile="/etc/ssl/certs/ca-certificates.crt")
```

Example 2 — global form, dedicated CA certificate:

```text
global(DefaultNetstreamDriverCAFile="/etc/rsyslog/tls/ca.pem")
```

Example 3 — per-target form (rsyslog 8.2108.0+, Debian 12+ / Ubuntu 22.04+):

```text
*.* action(type="omfwd" target="loghost.example.com" port="6514" protocol="tcp"
 StreamDriver="gtls" StreamDriverMode="1" StreamDriverAuthMode="anon"
 StreamDriver.CAFile="/etc/ssl/certs/ca-certificates.crt"
 action.resumeRetryCount="100"
 queue.type="LinkedList" queue.size="1000")
```

Note: Example 3 is preferred when forwarding to multiple targets with distinct CA
chains; each action(...) block can carry its own StreamDriver.CAFile=. This form
requires rsyslog 8.2108.0 or newer.
After editing, restart rsyslog to apply the change:

```text
# systemctl restart rsyslog
```

Note: Ensure the chosen CA path is readable under AppArmor. /etc/ssl/certs/ and
/etc/rsyslog.d/ are allowed by the default Debian rsyslog profile; a custom path (e.g.
/etc/rsyslog/tls/ca.pem) requires an AppArmor profile change (see Additional
Information).

## 6.1.3.1 Ensure access to all logfiles has been configured (Automated)

Level: L1

Run the following script to update permissions and ownership on files in /var/log.
Although the script is not destructive, ensure that the output is captured in the event that
the remediation causes issues.

```text
#!/usr/bin/env bash
{
 a_output2=()
 f_file_test_fix()
 {
 a_out2=()
 maxperm="$( printf '%o' $(( 0777 & ~$perm_mask)) )"
 if [ $(( $l_mode & $perm_mask )) -gt 0 ]; then
 a_out2+=(" o Mode: \"$l_mode\" should be \"$maxperm\" or more restrictive" " x Removing excess permissions")
 chmod "$l_rperms" "$l_fname"
 fi
 if [[ ! "$l_user" =~ $l_auser ]]; then
 a_out2+=(" o Owned by: \"$l_user\" and should be owned by \"${l_auser//|/ or }\"" " x Changing ownership to: \"$l_fix_account\"")
 chown "$l_fix_account" "$l_fname"
 fi
 if [[ ! "$l_group" =~ $l_agroup ]]; then
 a_out2+=(" o Group owned by: \"$l_group\" and should be group owned by \"${l_agroup//|/ or }\"" " x Changing group ownership to: \"$l_fix_account\"")
 chgrp "$l_fix_account" "$l_fname"
 fi
 [ "${#a_out2[@]}" -gt 0 ] && a_output2+=(" - File: \"$l_fname\" is:" "${a_out2[@]}")
 }
 l_fix_account='root'
 while IFS= read -r -d $'\0' l_file; do
 while IFS=: read -r l_fname l_mode l_user l_group; do
 if grep -Pq -- '\/(apt)\h*$' <<< "$(dirname "$l_fname")"; then
 perm_mask='0133' l_rperms="u-x,go-wx" l_auser="root" l_agroup="(root|adm)"; f_file_test_fix
 else
 case "$(basename "$l_fname")" in
 lastlog | lastlog.* | wtmp | wtmp.* | wtmp-* | btmp | btmp.* | btmp-* | README)
 perm_mask='0113' l_rperms="ug-x,o-wx" l_auser="root" l_agroup="(root|utmp)"
 f_file_test_fix ;;
 cloud-init.log* | localmessages* | waagent.log*)
 perm_mask='0133' l_rperms="u-x,go-wx" l_auser="(root|syslog)" l_agroup="(root|adm)"
 f_file_test_fix ;;
 secure | auth.log | syslog | messages)
 perm_mask='0137' l_rperms="u-x,g-wx,o-rwx" l_auser="(root|syslog)" l_agroup="(root|adm)"
 f_file_test_fix ;;
 SSSD | sssd)
 perm_mask='0117' l_rperms="ug-x,o-rwx" l_auser="(root|SSSD)" l_agroup="(root|SSSD)"
 f_file_test_fix ;;
 gdm | gdm3)
 perm_mask='0117' l_rperms="ug-x,o-rwx" l_auser="root" l_agroup="(root|gdm|gdm3)"
 f_file_test_fix ;;
 *.journal | *.journal~)
 perm_mask='0137' l_rperms="u-x,g-wx,o-rwx" l_auser="root" l_agroup="(root|systemd-journal)"
 f_file_test_fix ;;
 *)
 perm_mask='0137' l_rperms="u-x,g-wx,o-rwx" l_auser="(root|syslog)" l_agroup="(root|adm)"
 if [ "$l_user" = "root" ] || ! grep -Pq -- "^\h*$(awk -F: '$1=="'"$l_user"'" {print $7}' /etc/passwd)\b" /etc/shells; then
 ! grep -Pq -- "$l_auser" <<< "$l_user" && l_auser="(root|syslog|$l_user)"
 ! grep -Pq -- "$l_agroup" <<< "$l_group" && l_agroup="(root|adm|$l_group)"
 fi
 f_file_test_fix ;;
 esac
 fi
 done < <(stat -Lc '%n:%#a:%U:%G' "$l_file")
 done < <(find -L /var/log -type f \( -perm /0137 -o ! -user root -o ! -group root \) -print0)
 if [ "${#a_output2[@]}" -le 0 ]; then # If all files passed, then we report no changes
 a_output+=(" - All files in \"/var/log/\" have appropriate permissions and ownership")
 printf '\n%s' "- All files in \"/var/log/\" have appropriate permissions and ownership" " o No changes required" ""
 else
 printf '\n%s' "${a_output2[@]}" ""
 fi
}
```

Note: You may also need to change the configuration for your logging software or
services for any logs that had incorrect permissions.
If there are services that log to other locations, ensure that those log files have the
appropriate access configured.
Permanent fix — preventing re-flagging after log rotation The script above corrects
existing files, but log files re-created by their owning service or by log rotation are born
with the service's default mode (often 0644) and will flag again. Make the correct mode
durable:
1. logrotate create directive — for each affected file, edit
/etc/logrotate.d/\<service\> and set create \<mode\> \<user\> \<group\> so
rotated files are created compliant. Example for sysstat — in
/etc/logrotate.d/sysstat:

```text
create 0640 root adm
```

2. Application umask — for daemons that write logs outside the logrotate lifecycle,
tighten the application's own umask. Example — add near the top of
/usr/libexec/sysstat/sa1:

```text
umask 0027
```

so sa\<DD\> files are created 0640 rather than 0644.
Observed-in-practice on a minimal CIS-hardened Debian 13 install (each with the
/etc/logrotate.d/ file to edit):
• /var/log/sysstat/sa* → /etc/logrotate.d/sysstat (plus the sa1 umask
above)
• /var/log/usbguard/usbguard-audit.log* → /etc/logrotate.d/usbguard
• /var/log/alternatives.log* → /etc/logrotate.d/alternatives

## 6.2.1.1 Ensure auditd packages are installed (Automated)

Level: L2

Run the following command to Install auditd and audispd-plugins

```text
# apt install auditd audispd-plugins
```

## 6.2.1.2 Ensure auditd service is enabled and active (Automated)

Level: L2

Run the following commands to unmask, enable and start auditd:

```text
# systemctl unmask auditd
# systemctl enable auditd
# systemctl start auditd
```

## 6.2.1.3 Ensure auditing for processes that start prior to auditd is enabled (Automated)

Level: L2

Edit /etc/default/grub or a file in /etc/default/grub.d/ ending in .cfg and
append audit=1 to the existing GRUB_CMDLINE_LINUX value.
Note: Files in /etc/default/grub.d/ are sourced sequentially by
/etc/default/grub. A bare assignment like GRUB_CMDLINE_LINUX="audit=1" will
replace any existing value (silently dropping parameters such as quiet splash).
Always expand the existing variable when appending.
Example:

```text
# printf '\nGRUB_CMDLINE_LINUX="${GRUB_CMDLINE_LINUX} audit=1"\n' >> /etc/default/grub.d/40-custom.cfg
```

Run the following command to update the grub2 configuration:

```text
# update-grub
```

A reboot is required for the kernel command-line parameter to take effect.

## 6.2.1.4 Ensure audit_backlog_limit is configured (Automated)

Level: L2

Edit /etc/default/grub or a file in /etc/default/grub.d/ ending in .cfg and
append audit_backlog_limit=N to the existing GRUB_CMDLINE_LINUX value. The
recommended size for N is 8192 or larger.
Note: Files in /etc/default/grub.d/ are sourced sequentially by
/etc/default/grub. A bare assignment like
GRUB_CMDLINE_LINUX="audit_backlog_limit=8192" will replace any existing value
(silently dropping parameters such as audit=1, quiet, splash). Always expand the
existing variable when appending.
Example:

```text
# printf '\nGRUB_CMDLINE_LINUX="${GRUB_CMDLINE_LINUX} audit_backlog_limit=8192"\n' >> /etc/default/grub.d/40-custom.cfg
```

If you are applying both this recommendation and 6.2.1.3 (audit=1), combine both
parameters in a single assignment to avoid one overriding the other:

```text
# printf '\nGRUB_CMDLINE_LINUX="${GRUB_CMDLINE_LINUX} audit=1 audit_backlog_limit=8192"\n' >> /etc/default/grub.d/40-custom.cfg
```

Run the following command to update the grub2 configuration:

```text
# update-grub
```

A reboot is required for the kernel command-line parameter to take effect.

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

Set one of the following parameters in /etc/audit/auditd.conf depending on your
local security policies.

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

Set the space_left_action parameter in /etc/audit/auditd.conf to email, exec,
single, or halt:
Example:

```text
space_left_action = email
```

Set the admin_space_left_action parameter in /etc/audit/auditd.conf to
single or halt:
Example:

```text
admin_space_left_action = single
```

Note: A Mail Transfer Agent (MTA) must be installed and configured properly to set
space_left_action = email

## 6.2.3.1 Ensure modification of the /etc/sudoers file is collected (Automated)

Level: L2

Note:
• The -w option is deprecated and the rule should be updated in accordance with
the Remediation Procedure.
• For best performance, the arch field should be supplied in the rule. The
individual permissions will cause the selection of specific system calls that use
that kind of access. Not supplying the arch will cause the selection of all system
calls which will affect performance as all system calls will be evaluated.
1. Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor scope changes for system
administrators.
Example:

```text
# printf '%s\n' "
-a always,exit -F arch=b64 -F path=/etc/sudoers -F perm=wa -k scope
-a always,exit -F arch=b64 -F dir=/etc/sudoers.d -F perm=wa -k scope
" >> /etc/audit/rules.d/50-scope.rules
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

Note:
• The -w option is deprecated and the rule should be updated in accordance with
the Remediation Procedure.
• For best performance, the arch field should be supplied in the rule. The
individual permissions will cause the selection of specific system calls that use
that kind of access. Not supplying the arch will cause the selection of all system
calls which will affect performance as all system calls will be evaluated
1. Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor elevated privileges.
Example:

```text
# printf "
-a always,exit -F arch=b32 -C euid!=uid -F auid!=unset -S execve,execveat -k user_emulation
-a always,exit -F arch=b64 -C euid!=uid -F auid!=unset -S execve,execveat -k user_emulation
" >> /etc/audit/rules.d/50-user_emulation.rules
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

Note:
• This recommendation requires that the sudo logfile is configured. For additional
information see guidance provided in the recommendation "Ensure sudo log file
exists".
• The -w option is deprecated and the rule should be updated in accordance with
the Remediation Procedure.
• For best performance, the arch field should be supplied in the rule. The
individual permissions will cause the selection of specific system calls that use
that kind of access. Not supplying the arch will cause the selection of all system
calls which will affect performance as all system calls will be evaluated.
1. Edit the file /etc/sudoers or a file in /etc/sudoers.d/ with visudo -f \<PATH
TO FILE\> and add the following line:

```text
Defaults logfile="<PATH TO CUSTOM LOG FILE>"
```

Example:

```text
Defaults logfile="/var/log/sudo.log"
```

2. Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor events that modify the sudo log file.
Example:

```text
# printf "
-a always,exit -F arch=b64 -F path=/var/log/sudo.log -F perm=wa -k sudo_log_file
" >> /etc/audit/rules.d/50-sudo.rules
```

Note: path= should be set to the same sudo log file location as configured above in
step 1.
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

Note:
• The -w option is deprecated and the rule should be updated in accordance with
the Remediation Procedure.
• For best performance, the arch field should be supplied in the rule. The
individual permissions will cause the selection of specific system calls that use
that kind of access. Not supplying the arch will cause the selection of all system
calls which will affect performance as all system calls will be evaluated.
Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules extension,
with the relevant rules to monitor events that modify date and time information.
1a. Create a rule for adjtimex, settimeofday, clock_settime:
Example

```text
# printf "
-a always,exit -F arch=b64 -S adjtimex,settimeofday -k time-change
-a always,exit -F arch=b64 -S clock_settime -F a0=0x0 -k time-change
" >> /etc/audit/rules.d/50-time-change.rules
```

1b. Create a rule for /etc/localtime:
Example

```text
# printf "
-a always,exit -F arch=b64 -F path=/etc/localtime -F perm=wa -k localtime-change
" >> /etc/audit/rules.d/50-local-time-change.rules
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

Note:
• The -w option is deprecated and the rule should be updated in accordance with
the Remediation Procedure.
• For best performance, the arch field should be supplied in the rule. The
individual permissions will cause the selection of specific system calls that use
that kind of access. Not supplying the arch will cause the selection of all system
calls which will affect performance as all system calls will be evaluated.
1. Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor events that modify the system's
network environment.
Example:

```text
# printf "
-a always,exit -F arch=b32 -S sethostname,setdomainname -k system-locale
-a always,exit -F arch=b64 -S sethostname,setdomainname -k system-locale
" >> /etc/audit/rules.d/50-system_locale.rules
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

Note:
• The -w option is deprecated and the rule should be updated in accordance with
the Remediation Procedure.
• For best performance, the arch field should be supplied in the rule. The
individual permissions will cause the selection of specific system calls that use
that kind of access. Not supplying the arch will cause the selection of all system
calls which will affect performance as all system calls will be evaluated.
1. Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor events that modify the system's
network environment.
Example:

```text
# printf "
-a always,exit -F arch=b64 -F path=/etc/issue -F perm=wa -k system-locale
-a always,exit -F arch=b64 -F path=/etc/issue.net -F perm=wa -k system-locale " >> /etc/audit/rules.d/50-etc_issue_system_locale.rules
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

Note:
• The -w option is deprecated and the rule should be updated in accordance with
the Remediation Procedure.
• For best performance, the arch field should be supplied in the rule. The
individual permissions will cause the selection of specific system calls that use
that kind of access. Not supplying the arch will cause the selection of all system
calls which will affect performance as all system calls will be evaluated.
1. Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor events that modify the system's
network environment.
Example:

```text
# printf "
-a always,exit -F arch=b64 -F path=/etc/hosts -F perm=wa -k system-locale
-a always,exit -F arch=b64 -F path=/etc/hostname -F perm=wa -k system-locale " >> /etc/audit/rules.d/50-etc_host_system_locale.rules
```

2. Merge and load the rules into active configuration:

```text
# augenrules --load
```

3. Check if reboot is required:

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.2.3.8 Ensure events that modify the system's network environment are collected (Automated)

Level: L2

Note:
• The -w option is deprecated and the rule should be updated in accordance with
the Remediation Procedure.
• For best performance, the arch field should be supplied in the rule. The
individual permissions will cause the selection of specific system calls that use
that kind of access. Not supplying the arch will cause the selection of all system
calls which will affect performance as all system calls will be evaluated.
1. Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor events that modify the system's
network environment.
Example:

```text
# printf "
-a always,exit -F arch=b64 -F path=/etc/network/interfaces -F perm=wa -k system-locale
-a always,exit -F arch=b64 -F dir=/etc/network/interfaces.d -F perm=wa -k system-locale
-a always,exit -F arch=b64 -F dir=/etc/netplan/ -F perm=wa -k system-locale " >> /etc/audit/rules.d/50-etc_sysconfig_system_locale.rules
```

2. Merge and load the rules into active configuration:

```text
# augenrules --load
```

3. Check if reboot is required:

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.2.3.9 Ensure events that modify /etc/NetworkManager directory are collected (Automated)

Level: L2

Note:
• The -w option is deprecated and the rule should be updated in accordance with
the Remediation Procedure.
• For best performance, the arch field should be supplied in the rule. The
individual permissions will cause the selection of specific system calls that use
that kind of access. Not supplying the arch will cause the selection of all system
calls which will affect performance as all system calls will be evaluated.
1. Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor events that modify the system's
network environment.
Example:

```text
# printf "
-a always,exit -F arch=b64 -F dir=/etc/NetworkManager/ -F perm=wa -k system-locale
" >> /etc/audit/rules.d/50-etc_NetworkManager_system_locale.rules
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

Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules extension,
with the relevant rules to monitor the use of privileged commands.
Example script:

```text
#!/usr/bin/env bash
{
  UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
  AUDIT_RULE_FILE="/etc/audit/rules.d/50-privileged.rules"
  NEW_DATA=()
  for PARTITION in $(findmnt -n -l -k -it $(awk '/nodev/ { print $2 }' /proc/filesystems | paste -sd,) | grep -Pv "noexec|nosuid" | awk '{print $1}'); do
    readarray -t DATA < <(find "${PARTITION}" -xdev -perm /6000 -type f | awk -v UID_MIN=${UID_MIN} '{print "-a always,exit -F arch=b64 -S all -F path=" $1 " -F perm=x -F auid>="UID_MIN" -F auid!=unset -k privileged" }')
      for ENTRY in "${DATA[@]}"; do
        NEW_DATA+=("${ENTRY}")
      done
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

## 6.2.3.11 Ensure unsuccessful file access attempts are collected (Automated)

Level: L2

Note: The -w option is deprecated and the rule should be updated in accordance with
the Remediation Procedure.
1. Edit the /etc/login.defs file and create or add the UID_MIN setting.
Example

```text
UID_MIN 1000
```

2. Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor unsuccessful file access attempts.
Example:

```text
# printf "
/etc/audit/rules.d/50-access.rules:-a always,exit -F arch=b32 -S creat,open,openat,truncate,ftruncate -F exit=-EACCES -F auid>=1000 -F auid!=unset -k access
/etc/audit/rules.d/50-access.rules:-a always,exit -F arch=b32 -S creat,open,openat,truncate,ftruncate -F exit=-EPERM -F auid>=1000 -F auid!=unset -k access
-a always,exit -F arch=b64 -S creat,open,openat,truncate,ftruncate -F exit=-EACCES -F auid>=1000 -F auid!=unset -k access
-a always,exit -F arch=b64 -S creat,open,openat,truncate,ftruncate -F exit=-EPERM -F auid>=1000 -F auid!=unset -k access
" >> /etc/audit/rules.d/50-access.rules
```

Note: The auid\>= value should be set to the same value as UID_MIN value in
/etc/login.defs.
3. Merge and load the rules into active configuration:

```text
# augenrules --load
```

4. Check if reboot is required:

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.2.3.12 Ensure events that modify /etc/group information are collected (Automated)

Level: L2

Note:
• The -w option is deprecated and the rule should be updated in accordance with
the Remediation Procedure.
• For best performance, the arch field should be supplied in the rule. The
individual permissions will cause the selection of specific system calls that use
that kind of access. Not supplying the arch will cause the selection of all system
calls which will affect performance as all system calls will be evaluated.
1. Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor events that modify user/group
information.
Example:

```text
# printf "
-a always,exit -F arch=b64 -F path=/etc/group -F perm=wa -k identity
" >> /etc/audit/rules.d/50-identity.rules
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

Note:
• The -w option is deprecated and the rule should be updated in accordance with
the Remediation Procedure.
• For best performance, the arch field should be supplied in the rule. The
individual permissions will cause the selection of specific system calls that use
that kind of access. Not supplying the arch will cause the selection of all system
calls which will affect performance as all system calls will be evaluated.
1. Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor events that modify user/group
information.
Example:

```text
# printf "
-a always,exit -F arch=b64 -F path=/etc/passwd -F perm=wa -k identity
" >> /etc/audit/rules.d/50-identity.rules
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

Note:
• The -w option is deprecated and the rule should be updated in accordance with
the Remediation Procedure.
• For best performance, the arch field should be supplied in the rule. The
individual permissions will cause the selection of specific system calls that use
that kind of access. Not supplying the arch will cause the selection of all system
calls which will affect performance as all system calls will be evaluated.
1. Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor events that modify user/group
information.
Example:

```text
# printf "
-a always,exit -F arch=b64 -F path=/etc/gshadow -F perm=wa -k identity
-a always,exit -F arch=b64 -F path=/etc/shadow -F perm=wa -k identity
" >> /etc/audit/rules.d/50-identity.rules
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

Note:
• The -w option is deprecated and the rule should be updated in accordance with
the Remediation Procedure.
• For best performance, the arch field should be supplied in the rule. The
individual permissions will cause the selection of specific system calls that use
that kind of access. Not supplying the arch will cause the selection of all system
calls which will affect performance as all system calls will be evaluated.
1. Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor events that modify user/group
information.
Example:

```text
# printf "
-a always,exit -F arch=b64 -F path=/etc/security/opasswd -F perm=wa -k identity
" >> /etc/audit/rules.d/50-identity.rules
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

Note:
• The -w option is deprecated and the rule should be updated in accordance with
the Remediation Procedure.
• For best performance, the arch field should be supplied in the rule. The
individual permissions will cause the selection of specific system calls that use
that kind of access. Not supplying the arch will cause the selection of all system
calls which will affect performance as all system calls will be evaluated.
1. Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor events that modify user/group
information.
Example:

```text
# printf "
-a always,exit -F arch=b64 -F path=/etc/nsswitch.conf -F perm=wa -k identity " >> /etc/audit/rules.d/50-identity.rules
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

Note:
• The -w option is deprecated and the rule should be updated in accordance with
the Remediation Procedure.
• For best performance, the arch field should be supplied in the rule. The
individual permissions will cause the selection of specific system calls that use
that kind of access. Not supplying the arch will cause the selection of all system
calls which will affect performance as all system calls will be evaluated.
1. Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor events that modify user/group
information.
Example:

```text
# printf "
-a always,exit -F arch=b64 -F path=/etc/pam.conf -F perm=wa -k identity
-a always,exit -F arch=b64 -F dir=/etc/pam.d -F perm=wa -k identity
" >> /etc/audit/rules.d/50-identity.rules
```

2. Merge and load the rules into active configuration:

```text
# augenrules --load
```

3. Check if reboot is required:

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.2.3.18 Ensure discretionary access control permission modification events chmod,fchmod,fchmodat,fchmodat2 are collected (Automated)

Level: L2

Note: The -w option is deprecated and the rule should be updated in accordance with
the Remediation Procedure.
1. Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor discretionary access control
permission modification events.
Example:

```text
# printf "
-a always,exit -F arch=b32 -S chmod,fchmod,fchmodat,fchmodat2 -F auid>=1000 -F auid!=unset -k perm_mod
-a always,exit -F arch=b64 -S chmod,fchmod,fchmodat,fchmodat2 -F auid>=1000 -F auid!=unset -k perm_mod
" >> /etc/audit/rules.d/50-perm_mod.rules
```

Note: The auid\>= value should be set to the same value as UID_MIN value in
/etc/login.defs.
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

Note: The -w option is deprecated and the rule should be updated in accordance with
the Remediation Procedure.
1. Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor discretionary access control
permission modification events.
Example:

```text
# printf "
-a always,exit -F arch=b32 -S chown,fchown,lchown,fchownat -F auid>=1000 -F auid!=unset -k perm_mod
-a always,exit -F arch=b64 -S chown,fchown,lchown,fchownat -F auid>=1000 -F auid!=unset -k perm_mod
" >> /etc/audit/rules.d/50-perm_mod.rules
```

Note: The auid\>= value should be set to the same value as UID_MIN value in
/etc/login.defs.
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

Note: The -w option is deprecated and the rule should be updated in accordance with
the Remediation Procedure.
1. Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor discretionary access control
permission modification events.
Example:

```text
# printf "
-a always,exit -F arch=b32 -S setxattr,lsetxattr,fsetxattr,removexattr,lremovexattr,fremovexattr -F
auid>=1000 -F auid!=unset -k perm_mod
-a always,exit -F arch=b64 -S setxattr,lsetxattr,fsetxattr,removexattr,lremovexattr,fremovexattr -F
auid>=1000 -F auid!=unset -k perm_mod
" >> /etc/audit/rules.d/50-perm_mod.rules
```

Note: The auid\>= value should be set to the same value as UID_MIN value in
/etc/login.defs.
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

Note: The -w option is deprecated and the rule should be updated in accordance with
the Remediation Procedure.
1. Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor successful file system mounts.
Example:

```text
# printf "
-a always,exit -F arch=b32 -S mount -F auid>=1000 -F auid!=unset -k mounts -a always,exit -F arch=b64 -S mount -F auid>=1000 -F auid!=unset -k mounts
" >> /etc/audit/rules.d/50-mounts.rules
```

Note: The auid\>= value should be set to the same value as UID_MIN value in
/etc/login.defs.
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

Note:
• The -w option is deprecated and the rule should be updated in accordance with
the Remediation Procedure.
• For best performance, the arch field should be supplied in the rule. The
individual permissions will cause the selection of specific system calls that use
that kind of access. Not supplying the arch will cause the selection of all system
calls which will affect performance as all system calls will be evaluated.
1. Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor session initiation information.
Example:

```text
# printf "
-a always,exit -F arch=b64 -F path=/var/run/utmp -F perm=wa -k session
-a always,exit -F arch=b64 -F path=/var/log/wtmp -F perm=wa -k session
-a always,exit -F arch=b64 -F path=/var/log/btmp -F perm=wa -k session
" >> /etc/audit/rules.d/50-session.rules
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

Note:
• The -w option is deprecated and the rule should be updated in accordance with
the Remediation Procedure.
• For best performance, the arch field should be supplied in the rule. The
individual permissions will cause the selection of specific system calls that use
that kind of access. Not supplying the arch will cause the selection of all system
calls which will affect performance as all system calls will be evaluated.
1. Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor login and logout events.
Example:

```text
# printf "
-a always,exit -F arch=b64 -F path=/var/log/lastlog -F perm=wa -k logins
-a always,exit -F arch=b64 -F path=/var/run/faillock -F perm=wa -k logins
" >> /etc/audit/rules.d/50-login.rules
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

Note: The -w option is deprecated and the rule should be updated in
accordance with the Remediation Procedure. For best performance, the
arch field should be supplied in the rule. The individual permissions will
cause the selection of specific system calls that use that kind of access.
Not supplying the arch will cause the selection of all system calls which
will affect performance as all system calls will be evaluated.
Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules extension,
with the relevant rules to monitor file deletion events by users.
Example:

```text
# printf "
-a always,exit -F arch=b32 -S unlink,unlinkat -F auid>=1000 -F auid!=unset -k delete
-a always,exit -F arch=b64 -S unlink,unlinkat -F auid>=1000 -F auid!=unset -k delete
" >> /etc/audit/rules.d/50-delete.rules
```

Note: The auid\>= value should be set to the same value as UID_MIN
value in /etc/login.defs.
Merge and load the rules into active configuration:

```text
# augenrules --load
```

Check if reboot is required:

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.2.3.25 Ensure rename file deletion events by users are collected (Automated)

Level: L2

Note:
• The -w option is deprecated and the rule should be updated in accordance with
the Remediation Procedure.
• For best performance, the arch field should be supplied in the rule. The
individual permissions will cause the selection of specific system calls that use
that kind of access. Not supplying the arch will cause the selection of all system
calls which will affect performance as all system calls will be evaluated.
1. Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor file deletion events by users.
Example:

```text
# printf "
-a always,exit -F arch=b32 -S rename,renameat,renameat2 -F auid>=1000 -F auid!=unset -k delete
-a always,exit -F arch=b64 -S rename,renameat,renameat2 -F auid>=1000 -F auid!=unset -k delete
" >> /etc/audit/rules.d/50-delete.rules
```

Note: The auid\>= value should be set to the same value as UID_MIN value in
/etc/login.defs.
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

Note:
• The -w option is deprecated and the rule should be updated in accordance with
the Remediation Procedure.
• For best performance, the arch field should be supplied in the rule. The
individual permissions will cause the selection of specific system calls that use
that kind of access. Not supplying the arch will cause the selection of all system
calls which will affect performance as all system calls will be evaluated.
1. Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor events that modify the system's
Mandatory Access Controls.
Example:

```text
# printf "
-a always,exit -F arch=b64 -F dir=/etc/apparmor -F perm=wa -k MAC-policy
-a always,exit -F arch=b64 -F dir=/etc/apparmor.d -F perm=wa -k MAC-policy
" >> /etc/audit/rules.d/50-MAC-policy.rules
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

Note:
• The -w option is deprecated and the rule should be updated in accordance with
the Remediation Procedure.
• For best performance, the arch field should be supplied in the rule. The
individual permissions will cause the selection of specific system calls that use
that kind of access. Not supplying the arch will cause the selection of all system
calls which will affect performance as all system calls will be evaluated.
1. Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor successful and unsuccessful
attempts to use the chcon command.
Example:

```text
# printf "
-a always,exit -F arch=b64 -F path=/usr/bin/chcon -F perm=x -F auid>=1000 -F auid!=unset -k perm_chng
" >> /etc/audit/rules.d/50-perm_chng.rules
```

Note: The auid\>= value should be set to the same value as UID_MIN value in
/etc/login.defs.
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

Note:
• The -w option is deprecated and the rule should be updated in accordance with
the Remediation Procedure.
• For best performance, the arch field should be supplied in the rule. The
individual permissions will cause the selection of specific system calls that use
that kind of access. Not supplying the arch will cause the selection of all system
calls which will affect performance as all system calls will be evaluated.
1. Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor successful and unsuccessful
attempts to use the setfacl command.
Example:

```text
# printf "
-a always,exit -F arch=b64 -F path=/usr/bin/setfacl -F perm=x -F auid>=1000 -F auid!=unset -k perm_chng
" >> /etc/audit/rules.d/50-perm_chng.rules
```

Note: The auid\>= value should be set to the same value as UID_MIN value in
/etc/login.defs.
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

Note:
• The -w option is deprecated and the rule should be updated in accordance with
the Remediation Procedure.
• For best performance, the arch field should be supplied in the rule. The
individual permissions will cause the selection of specific system calls that use
that kind of access. Not supplying the arch will cause the selection of all system
calls which will affect performance as all system calls will be evaluated.
1. Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor successful and unsuccessful
attempts to use the chacl command.
Example:

```text
# printf "
-a always,exit -F arch=b64 -F path=/usr/bin/chacl -F perm=x -F auid>=1000 -F auid!=unset -k perm_chng
" >> /etc/audit/rules.d/50-perm_chng.rules
```

Note: The auid\>= value should be set to the same value as UID_MIN value in
/etc/login.defs.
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

Note:
• The -w option is deprecated and the rule should be updated in accordance with
the Remediation Procedure.
• For best performance, the arch field should be supplied in the rule. The
individual permissions will cause the selection of specific system calls that use
that kind of access. Not supplying the arch will cause the selection of all system
calls which will affect performance as all system calls will be evaluated.
1. Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor successful and unsuccessful
attempts to use the usermod command.
Example:

```text
# printf "
-a always,exit -F arch=b64 -F path=/usr/sbin/usermod -F perm=x -F auid>=1000 -F auid!=unset -k usermod
" >> /etc/audit/rules.d/50-usermod.rules
```

Note: The auid\>= value should be set to the same value as UID_MIN value in
/etc/login.defs.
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

Note:
• The -w option is deprecated and the rule should be updated in accordance with
the Remediation Procedure.
• For best performance, the arch field should be supplied in the rule. The
individual permissions will cause the selection of specific system calls that use
that kind of access. Not supplying the arch will cause the selection of all system
calls which will affect performance as all system calls will be evaluated.
1. Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor kernel module modification.
Example:

```text
# printf "
-a always,exit -F arch=b64 -F path=/usr/bin/kmod -F perm=x -F auid>=1000 -F auid!=unset -k kernel_modules
" >> /etc/audit/rules.d/50-kernel_modules.rules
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

Note:
• The -w option is deprecated and the rule should be updated in accordance with
the Remediation Procedure.
• For best performance, the arch field should be supplied in the rule. The
individual permissions will cause the selection of specific system calls that use
that kind of access. Not supplying the arch will cause the selection of all system
calls which will affect performance as all system calls will be evaluated.
1. Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor kernel module loading.
Example:

```text
# printf "
-a always,exit -F arch=b32 -S init_module,finit_module -F auid>=1000 -F auid!=unset -k kernel_modules
-a always,exit -F arch=b64 -S init_module,finit_module -F auid>=1000 -F auid!=unset -k kernel_modules
" >> /etc/audit/rules.d/50-kernel_modules.rules
```

Note: The auid\>= value should be set to the same value as UID_MIN value in
/etc/login.defs.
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

Note:
• The -w option is deprecated and the rule should be updated in accordance with
the Remediation Procedure.
• For best performance, the arch field should be supplied in the rule. The
individual permissions will cause the selection of specific system calls that use
that kind of access. Not supplying the arch will cause the selection of all system
calls which will affect performance as all system calls will be evaluated.
1. Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor kernel module modification.
Example:

```text
# printf "
-a always,exit -F arch=b32 -S delete_module -F auid>=1000 -F auid!=unset -k kernel_modules
-a always,exit -F arch=b64 -S delete_module -F auid>=1000 -F auid!=unset -k kernel_modules
" >> /etc/audit/rules.d/50-kernel_modules.rules
```

Note: The auid\>= value should be set to the same value as UID_MIN value in
/etc/login.defs.
2. Merge and load the rules into active configuration:

```text
# augenrules --load
```

3. Check if reboot is required:

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.2.3.34 Ensure the audit configuration is loaded regardless of errors (Automated)

Level: L2

Edit or create the file /etc/audit/rules.d/01-initialize.rules and add the line -
c at the end of the file:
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

## 6.2.3.35 Ensure the audit configuration is immutable (Automated)

Level: L2

Edit or create the file /etc/audit/rules.d/99-finalize.rules and add the line -e
2 at the end of the file:
Example:

```text
# printf '\n%s' "-e 2" >> /etc/audit/rules.d/99-finalize.rules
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

## 6.2.3.36 Ensure the running and on disk configuration is the same (Manual)

Level: L2

If the rules are not aligned across all three (running, on-disk, and merged) areas, run
the following command to merge and load all rules:

```text
# augenrules --load
```

Check if reboot is required.

```text
if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then echo "Reboot required to load rules"; fi
```

## 6.2.4.1 Ensure audit log files mode is configured (Automated)

Level: L2

Run the following command to remove more permissive mode than 0640 from audit log
files:

```text
# [ -f /etc/audit/auditd.conf ] && find "$(dirname $(awk -F "=" '/^\s*log_file/ {print $2}' /etc/audit/auditd.conf | xargs))" -type f -perm /0137 -exec chmod u-x,g-wx,o-rwx {} +
```

## 6.2.4.2 Ensure audit log files owner is configured (Automated)

Level: L2

Run the following command to configure the audit log files to be owned by the root
user:

```text
# [ -f /etc/audit/auditd.conf ] && find "$(dirname $(awk -F "=" '/^\s*log_file/ {print $2}' /etc/audit/auditd.conf | xargs))" -type f ! -user root -exec chown root {} +
```

## 6.2.4.3 Ensure audit log files group owner is configured (Automated)

Level: L2

Run the following command to configure the audit log files to be group owned by adm:

```text
# find $(dirname $(awk -F"=" '/^\s*log_file/ {print $2}' /etc/audit/auditd.conf | xargs)) -type f \( ! -group adm -a ! -group root \) -exec chgrp adm {} +
```

Run the following command to set the log_group parameter in the audit configuration
file to log_group = adm:

```text
# sed -ri 's/^\s*#?\s*log_group\s*=\s*\S+(\s*#.*)?.*$/log_group = adm\1/' /etc/audit/auditd.conf
```

Run the following command to restart the audit daemon to reload the configuration file:

```text
# systemctl restart auditd
```

## 6.2.4.4 Ensure the audit log file directory mode is configured (Automated)

Level: L2

Run the following command to configure the audit log directory to have a mode of
"0750" or less permissive:

```text
# chmod g-w,o-rwx "$(dirname "$(awk -F= '/^\s*log_file\s*/{print $2}' /etc/audit/auditd.conf | xargs)")"
```

## 6.2.4.5 Ensure audit configuration files mode is configured (Automated)

Level: L2

Run the following command to remove more permissive mode than 0640 from the audit
configuration files:

```text
# find /etc/audit/ -type f \( -name '*.conf' -o -name '*.rules' \) -exec chmod u-x,g-wx,o-rwx {} +
```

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
# chmod go-w /sbin/auditctl /sbin/aureport /sbin/ausearch /sbin/auditd /sbin/augenrules
```

## 6.2.4.9 Ensure audit tools owner is configured (Automated)

Level: L2

Run the following command to change the owner of the audit tools to the root user:

```text
# chown root /sbin/auditctl /sbin/aureport /sbin/ausearch /sbin/auditd /sbin/augenrules
```

## 6.2.4.10 Ensure audit tools group owner is configured (Automated)

Level: L2

Run the following command to change group ownership to the group root:

```text
# chgrp root /sbin/auditctl /sbin/aureport /sbin/ausearch /sbin/auditd /sbin/augenrules
```

## 6.3.1 Ensure AIDE is installed (Automated)

Level: L1

Install AIDE using the appropriate package manager or manual installation:

```text
# apt install aide aide-common
```

Configure AIDE as appropriate for your environment. Consult the AIDE documentation
for options.
Run the following commands to initialize AIDE:

```text
# aideinit
# mv /var/lib/aide/aide.db.new /var/lib/aide/aide.db
```

## 6.3.2 Ensure filesystem integrity is regularly checked (Automated)

Level: L1

Run the following command to unmask dailyaidecheck.timer and
dailyaidecheck.service:

```text
# systemctl unmask dailyaidecheck.timer dailyaidecheck.service
```

Run the following command to enable and start dailyaidecheck.timer:

```text
# systemctl --now enable dailyaidecheck.timer
```

## 6.3.3 Ensure cryptographic mechanisms are used to protect the integrity of audit tools (Automated)

Level: L2

Run the following command to determine the absolute path to the non-symlinked
version on the audit tools:

```text
# readlink -f /sbin
```

The output will be either /usr/sbin - OR - /sbin. Ensure the correct path is used.
Edit /etc/aide/aide.conf and add or update the following selection lines replacing
\<PATH\> with the correct path returned in the command above:

```text
# Audit Tools
<PATH>/auditctl p+i+n+u+g+s+b+acl+xattrs+sha512
<PATH>/auditd p+i+n+u+g+s+b+acl+xattrs+sha512
<PATH>/ausearch p+i+n+u+g+s+b+acl+xattrs+sha512
<PATH>/aureport p+i+n+u+g+s+b+acl+xattrs+sha512
<PATH>/augenrules p+i+n+u+g+s+b+acl+xattrs+sha512
```

Example

```text
# printf '%s\n' "" "# Audit Tools" "$(readlink -f /sbin/auditctl) p+i+n+u+g+s+b+acl+xattrs+sha512" "$(readlink -f /sbin/auditd) p+i+n+u+g+s+b+acl+xattrs+sha512" "$(readlink -f /sbin/ausearch) p+i+n+u+g+s+b+acl+xattrs+sha512" "$(readlink -f /sbin/aureport) p+i+n+u+g+s+b+acl+xattrs+sha512" "$(readlink -f /sbin/augenrules) p+i+n+u+g+s+b+acl+xattrs+sha512" >> /etc/aide/aide.conf
```

Note: - IF - /etc/aide/aide.conf includes a @@x_include statement:
• \<DIRECTORY\> and each executable config file must be owned by the current
user or root
• They must not be group or world-writable
Example:

```text
@@x_include /etc/aide.conf.d ^[a-zA-Z0-9_-]+$
```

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

Run one of the following commands to set ownership of /etc/shadow to root and
group to either root or shadow:

```text
# chown root:shadow /etc/shadow
  -OR-
# chown root:root /etc/shadow
```

Run the following command to remove excess permissions form /etc/shadow:

```text
# chmod u-x,g-wx,o-rwx /etc/shadow
```

## 7.1.6 Ensure access to /etc/shadow- is configured (Automated)

Level: L1

Run one of the following commands to set ownership of /etc/shadow- to root and
group to either root or shadow:

```text
# chown root:shadow /etc/shadow-
  -OR-
# chown root:root /etc/shadow-
```

Run the following command to remove excess permissions form /etc/shadow-:

```text
# chmod u-x,g-wx,o-rwx /etc/shadow-
```

## 7.1.7 Ensure access to /etc/gshadow is configured (Automated)

Level: L1

- IF - /etc/gshadow does not exist run the following command to convert group entries
and create /etc/gshadow if needed:

```text
# grpconv
```

Run one of the following commands to set ownership of /etc/gshadow to root and
group to either root or shadow:

```text
# chown root:shadow /etc/gshadow
  -OR-
# chown root:root /etc/gshadow
```

Run the following command to remove excess permissions form /etc/gshadow:

```text
# chmod u-x,g-wx,o-rwx /etc/gshadow
```

## 7.1.8 Ensure access to /etc/gshadow- is configured (Automated)

Level: L1

Run one of the following commands to set ownership of /etc/gshadow- to root and
group to either root or shadow:

```text
# chown root:shadow /etc/gshadow-
  -OR-
# chown root:root /etc/gshadow-
```

Run the following command to remove excess permissions form /etc/gshadow-:

```text
# chmod u-x,g-wx,o-rwx /etc/gshadow-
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
on /etc/security/opasswd and /etc/security/opasswd.old is they exist:

```text
# [ -e "/etc/security/opasswd" ] && chmod u-x,go-rwx /etc/security/opasswd
# [ -e "/etc/security/opasswd" ] && chown root:root /etc/security/opasswd
# [ -e "/etc/security/opasswd.old" ] && chmod u-x,go-rwx /etc/security/opasswd.old
# [ -e "/etc/security/opasswd.old" ] && chown root:root /etc/security/opasswd.old
```

## 7.1.11 Ensure world writable files and directories are secured (Automated)

Level: L1

• World Writable Files:
o It is recommended that write access is removed from other with the
command ( chmod o-w \<filename\> ), but always consult relevant vendor
documentation to avoid breaking any application dependencies on a given
file.
• World Writable Directories:
o Set the sticky bit on all world writable directories with the command (
chmod a+t \<directory_name\> )
Run the following script to:
• Remove other write permission from any world writable files
• Add the sticky bit to all world writable directories

```text
#!/usr/bin/env bash
{
   l_smask='01000' a_file=() a_dir=()
   a_path=(-path "*/containers/storage/*" -o -path "*/containerd/*" -o -path "*/kubelet/*" -o -path "/sys/*" -o -path "/snap/*" -o -path "/boot/efi/*")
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
   awk '($1 !~ /^\s*('"$l_exclude"')/ && $2 !~ /^('"$l_exclude2"')(\/|$)/){print $2}')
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

Investigate to determine if the account is logged in and what it is being used for, to
determine if it needs to be forced off.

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

Analyze the output of the Audit step above and perform the appropriate action to correct
any discrepancies found.

## 7.2.4 Ensure shadow group is empty (Automated)

Level: L1

Run the following command to remove all users from the shadow group

```text
# sed -ri 's/(^shadow:[^:]*:[^:]*:)([^:]+$)/\1/' /etc/group
```

Change the primary group of any users with shadow as their primary group.

```text
# usermod -g <primary group> <user>
```

## 7.2.5 Ensure no duplicate UIDs exist (Automated)

Level: L1

Based on the results of the audit script, establish unique UIDs and review all files owned
by the shared UIDs to determine which UID they are supposed to belong to.

## 7.2.6 Ensure no duplicate GIDs exist (Automated)

Level: L1

Based on the results of the audit script, establish unique GIDs and review all files
owned by the shared GID to determine which group they are supposed to belong to.

## 7.2.7 Ensure no duplicate user names exist (Automated)

Level: L1

Based on the results of the audit script, establish unique user names for the users. File
ownerships will automatically reflect the change as long as the users have unique UIDs.

## 7.2.8 Ensure no duplicate group names exist (Automated)

Level: L1

Based on the results of the audit script, establish unique names for the user groups. File
group ownerships will automatically reflect the change as long as the groups have
unique GIDs.

## 7.2.9 Ensure local interactive user home directories are configured (Automated)

Level: L1

If a local interactive users' home directory is undefined and/or doesn't exist, follow local
site policy and perform one of the following:
• Lock the user account
• Remove the user from the system
• Create a directory for the user. If undefined, edit /etc/passwd and add the
absolute path to the directory to the last field of the user.
Run the following script to:
• Remove excessive permissions from local interactive users home directories
• Update the home directory's owner

```text
#!/usr/bin/env bash
{
   a_output=() a_output2=() a_exists2=() a_mode2=() a_owner2=()
   l_valid_shells="^($( awk -F\/ '$NF != "nologin" {print}' /etc/shells | sed -rn '/^\//{s,/,\\\\/,g;p}' | paste -s -d '|' - ))$"
   l_mask='0027'; l_max="$( printf '%o' $(( 0777 & ~$l_mask)) )"
   l_users="$(awk -v pat="$l_valid_shells" -F: '$(NF) ~ pat { print $1 " " $(NF-1) }' /etc/passwd | wc -l)"
   [ "$l_users" -gt 10000 ] && printf '%s\n' "" "  ** INFO **" \
   "  $l_users Local interactive users found on the system" "  This may be a long running process" "  **********"
   while IFS=" " read -r l_user l_home; do
      if [ -d "$l_home" ]; then
         while IFS=: read -r l_own l_mode; do
            if [ "$l_user" != "$l_own" ]; then
               a_owner2+=("  - User: \"$l_user\" Home \"$l_home\" is owned by: \"$l_own\"" \
               "    changing owner to: \"$l_user\"") && chown "$l_user" "$l_home"
            fi
            if [ $(( $l_mode & $l_mask )) -gt 0 ]; then
               a_mode2+=("  - User: \"$l_user\" Home \"$l_home\" is mode: \"$l_mode\"" \
               "    changing to mode: \"$l_max\" or more restrictive")
               chmod g-w,o-rwx "$l_home"
            fi
         done <<< "$(stat -Lc '%U:%#a' "$l_home")"
      else
         a_exists2+=("  - User: \"$l_user\" Home Directory: \"$l_home\" Doesn't exist")
      fi
   done <<< "$(awk -v pat="$l_valid_shells" -F: '$(NF) ~ pat { print $1 " " $(NF-1) }' /etc/passwd)"
   [ "${#a_exists2[@]}" -gt 0 ] && a_output2+=("${a_exists2[@]}")
   [ "${#a_mode2[@]}" -gt 0 ] && a_output2+=("${a_mode2[@]}")
   [ "${#a_owner2[@]}" -gt 0 ] && a_output2+=("${a_owner2[@]}")
   if [ "${#a_output2[@]}" -gt 0 ]; then
      printf '%s\n' "" "${a_output2[@]}"
   else
      printf '%s\n' "" "- No changes required"
   fi
}
```

## 7.2.10 Ensure local interactive user dot files access is configured (Automated)

Level: L1

Making global modifications to users' files without alerting the user community can result
in unexpected outages and unhappy users. Therefore, it is recommended that a
monitoring policy be established to report user dot file permissions and determine the
action to be taken in accordance with site policy.
The following script will:
• remove excessive permissions on dot files within interactive users' home
directories
• change ownership of dot files within interactive users' home directories to the
user
• change group ownership of dot files within interactive users' home directories to
the user's primary group
• list .forward and .rhost files to be investigated and manually deleted

```text
#!/usr/bin/env bash
{
   a_output2=(); a_output3=()
   l_maxsize="1000" # Maximum number of local interactive users before warning (Default 1,000)
   l_valid_shells="^($( awk -F\/ '$NF != "nologin" {print}' /etc/shells | sed -rn '/^\//{s,/,\\\\/,g;p}' | paste -s -d '|' - ))$"
   a_user_and_home=() # Create array with local users and their home directories
   while read -r l_local_user l_local_user_home; do # Populate array with users and user home location
      [[ -n "$l_local_user" && -n "$l_local_user_home" ]] && a_user_and_home+=("$l_local_user:$l_local_user_home")
   done <<< "$(awk -v pat="$l_valid_shells" -F: '$(NF) ~ pat { print $1 " " $(NF-1) }' /etc/passwd)"
   l_asize="${#a_user_and_home[@]}" # Here if we want to look at number of users before proceeding
   [ "${#a_user_and_home[@]}" -gt "$l_maxsize" ] && printf '%s\n' "" "  ** INFO **" \
   "  - \"$l_asize\" Local interactive users found on the system" \
   "  - This may be a long running check" ""
   file_access_fix()
   {
      a_access_out=()
      l_max="$( printf '%o' $(( 0777 & ~$l_mask)) )"
      if [ $(( $l_mode & $l_mask )) -gt 0 ]; then
         printf '%s\n' "" "  - File: \"$l_hdfile\" is mode: \"$l_mode\" and should be mode: \"$l_max\" or more restrictive" \
         "     Updating file: \"$l_hdfile\" to be mode: \"$l_max\" or more restrictive"
         chmod "$l_change" "$l_hdfile"
      fi
      if [[ ! "$l_owner" =~ ($l_user) ]]; then
         printf '%s\n' "" "  - File: \"$l_hdfile\" owned by: \"$l_owner\" and should be owned by \"${l_user//|/ or }\"" \
         "     Updating file: \"$l_hdfile\" to be owned by \"${l_user//|/ or }\""
         chown "$l_user" "$l_hdfile"
      fi
      if [[ ! "$l_gowner" =~ ($l_group) ]]; then
         printf '%s\n' "" "  - File: \"$l_hdfile\" group owned by: \"$l_gowner\" and should be group owned by \"${l_group//|/ or }\"" \
         "     Updating file: \"$l_hdfile\" to be group owned by \"${l_group//|/ or }\""
         chgrp "$l_group" "$l_hdfile"
      fi
   }
   while IFS=: read -r l_user l_home; do
      a_dot_file=(); a_netrc=(); a_netrc_warn=(); a_bhout=(); a_hdirout=()
      # Skip home directories that reside on a network / remote filesystem
      l_fstype="$(findmnt -no FSTYPE --target "$l_home" 2>/dev/null)"
      case "$l_fstype" in
         nfs|nfs4|cifs|smbfs|smb3|fuse.sshfs|afs|ncpfs|glusterfs|ceph)
            a_output3+=("   - User: \"$l_user\" Home Directory: \"$l_home\" skipped (remote/network filesystem: $l_fstype)")
            continue ;;
      esac
      if [ -d "$l_home" ]; then
         l_group="$(id -gn "$l_user" | xargs)";l_group="${l_group// /|}"
         while IFS= read -r -d $'\0' l_hdfile; do
            while read -r l_mode l_owner l_gowner; do
               case "$(basename "$l_hdfile")" in
                  .forward | .rhost )
                     a_dot_file+=("  - File: \"$l_hdfile\" exists" "
Please review and manually delete this file") ;;
                  .netrc )
                     l_mask='0177'; l_change="u-x,go-rwx"; file_access_fix
                     a_netrc_warn+=("   - File: \"$l_hdfile\" exists") ;;
                  .bash_history )
                     l_mask='0177'; l_change="u-x,go-rwx"; file_access_fix ;;
                  * )
                     l_mask='0133'; l_change="u-x,go-wx"; file_access_fix ;;
               esac
            done < <(stat -Lc '%#a %U %G' "$l_hdfile")
         done < <(find "$l_home" -xdev -type f -name '.*' -print0)
      fi
      [ "${#a_dot_file[@]}" -gt 0 ] && a_output2+=(" - User: \"$l_user\" Home Directory: \"$l_home\"" "${a_dot_file[@]}")
      [ "${#a_netrc_warn[@]}" -gt 0 ] && a_output3+=(" - User: \"$l_user\" Home Directory: \"$l_home\"" "${a_netrc_warn[@]}")
   done <<< "$(printf '%s\n' "${a_user_and_home[@]}")"
   [ "${#a_output3[@]}" -gt 0 ] && printf '%s\n' "" "  ** WARNING **" "${a_output3[@]}" ""
   [ "${#a_output2[@]}" -gt 0 ] && printf '%s\n' "" "${a_output2[@]}"
}
```

## 7.2.11 Ensure local interactive user dot directories access is configured (Automated)

Level: L1

Making global modifications to users' directories without alerting the user community
can result in unexpected outages and unhappy users. Therefore, it is recommended
that a monitoring policy be established to report user dot directory permissions and
determine the action to be taken in accordance with site policy.
The following script will, within local interactive users' home directories:
• remove excessive permissions on dot directories (max 0750; .ssh max 0700)
• change ownership of dot directories to the user
• change group ownership of dot directories to the user's primary group
Note: Like the audit, this remediation scopes its action to local interactive
users' home directories only and does not traverse the entire filesystem.

```text
#!/usr/bin/env bash
{
   l_maxsize="1000" # Maximum number of local interactive users before warning (Default 1,000)
   l_valid_shells="^($( awk -F\/ '$NF != "nologin" {print}' /etc/shells | sed -rn '/^\//{s,/,\\\\/,g;p}' | paste -s -d '|' - ))$"
   a_user_and_home=() # Create array with local users and their home directories
   while read -r l_local_user l_local_user_home; do # Populate array with users and user home location
      [[ -n "$l_local_user" && -n "$l_local_user_home" ]] && a_user_and_home+=("$l_local_user:$l_local_user_home")
   done <<< "$(awk -v pat="$l_valid_shells" -F: '$(NF) ~ pat { print $1 " " $(NF-1) }' /etc/passwd)"
   l_asize="${#a_user_and_home[@]}" # Here if we want to look at number of users before proceeding
   [ "${#a_user_and_home[@]}" -gt "$l_maxsize" ] && printf '%s\n' "" "  ** INFO **" \
   "  - \"$l_asize\" Local interactive users found on the system" \
   "  - This may be a long running check" ""
   dir_access_fix()
   {
      l_max="$( printf '%o' $(( 0777 & ~$l_mask)) )"
      if [ $(( $l_mode & $l_mask )) -gt 0 ]; then
         printf '%s\n' "" "  - Directory: \"$l_hddir\" is mode: \"$l_mode\" and should be mode: \"$l_max\" or more restrictive" \
         "     Updating directory: \"$l_hddir\" to be mode: \"$l_max\" or more restrictive"
         chmod "$l_change" "$l_hddir"
      fi
      if [[ ! "$l_owner" =~ ($l_user) ]]; then
         printf '%s\n' "" "  - Directory: \"$l_hddir\" owned by: \"$l_owner\" and should be owned by \"${l_user//|/ or }\"" \
         "     Updating directory: \"$l_hddir\" to be owned by \"${l_user//|/ or }\""
         chown "$l_user" "$l_hddir"
      fi
      if [[ ! "$l_gowner" =~ ($l_group) ]]; then
         printf '%s\n' "" "  - Directory: \"$l_hddir\" group owned by: \"$l_gowner\" and should be group owned by \"${l_group//|/ or }\"" \
         "     Updating directory: \"$l_hddir\" to be group owned by \"${l_group//|/ or }\""
         chgrp "$l_group" "$l_hddir"
      fi
   }
   while IFS=: read -r l_user l_home; do
      # Skip home directories that reside on a network / remote filesystem
      l_fstype="$(findmnt -no FSTYPE --target "$l_home" 2>/dev/null)"
      case "$l_fstype" in
         nfs|nfs4|cifs|smbfs|smb3|fuse.sshfs|afs|ncpfs|glusterfs|ceph)
            printf '%s\n' "" "  - User: \"$l_user\" Home Directory: \"$l_home\" skipped (remote/network filesystem: $l_fstype)"
            continue ;;
      esac
      if [ -d "$l_home" ]; then
         l_group="$(id -gn "$l_user" | xargs)";l_group="${l_group// /|}"
         while IFS= read -r -d $'\0' l_hddir; do
            while read -r l_mode l_owner l_gowner; do
               case "$(basename "$l_hddir")" in
                  .ssh )
                     l_mask='0077'; l_change="g-rwx,o-rwx"; dir_access_fix ;;
                  * )
                     l_mask='0027'; l_change="g-w,o-rwx"; dir_access_fix ;;
               esac
            done < <(stat -Lc '%#a %U %G' "$l_hddir")
         done < <(find "$l_home" -xdev -type d -name '.*' -print0)
      fi
   done <<< "$(printf '%s\n' "${a_user_and_home[@]}")"
}
```

Note: This recommendation intentionally avoids a full-filesystem
traversal (find /) when locating dot directories. A system-wide search
for .-prefixed directories is expensive and can take a very long time on
hosts with large or networked filesystems, and it would repeatedly cross
into directory trees (caches, build artifacts, application data) that are not
user credential stores. Instead, the audit and remediation are scoped to
the home directories of local interactive users — users who have a
valid login shell as enumerated from /etc/passwd and /etc/shells —
and use find "$l_home" -xdev -type d -name '.*' (the -xdev
guard also keeps the scan on the home filesystem and prevents descent
into mounted filesystems). This mirrors the scope of recommendation
7.2.10.
Limitation of this scope: Dot directories that hold sensitive material but
reside outside local interactive users' home directories — for example,
credential or configuration directories created under /opt, /srv,
application working directories, or the home directories of service/system
accounts that use nologin/false shells — are not evaluated by this
automated check. Administrators should ensure, through separate review
or site-specific tooling, that no unexpected dot directories with weak
permissions (group- or world-writable, or readable by other where they
hold secrets) exist outside the audited scope. If your environment stores
per-user credentials outside standard interactive home directories, treat
those locations under a separate control.
