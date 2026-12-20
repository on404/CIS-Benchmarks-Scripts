# Remediation steps - CIS Red Hat Enterprise Linux 10 Benchmark v1.0.1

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
modprobe -r hfs 2>/dev/null
rmmod hfs 2>/dev/null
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
printf '%s\n' "" "blacklist hfs" >> /etc/modprobe.d/60-hfs.conf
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
modprobe -r gfs2 2>/dev/null
rmmod gfs2 2>/dev/null
```

Example of fully disabling the gfs2 kernel module:

```text
printf '%s\n' "" "blacklist gfs2" "install gfs2 /bin/false" >> /etc/modprobe.d/gfs2.conf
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

## 1.2.1.1 Ensure GPG keys are configured (Manual)

Level: L1

Update your package manager GPG keys in accordance with site policy.

## 1.2.1.2 Ensure gpgcheck is configured (Automated)

Level: L1

Edit /etc/dnf/dnf.conf and set gpgcheck=1 in the [main] section. Example

```text
[main]
gpgcheck=1
```

Edit any failing files in /etc/yum.repos.d/* and set all instances starting with
gpgcheck to 1.
Example:

```text
# find /etc/yum.repos.d/ -name "*.repo" -exec echo "Checking:" {} \; -exec sed -i 's/^gpgcheck\s*=\s*.*/gpgcheck=1/' {} \;
```

## 1.2.1.3 Ensure repo_gpgcheck is globally activated (Manual)

Level: L2

Global configuration
Edit /etc/dnf/dnf.conf and set repo_gpgcheck=1 in the [main] section.
Example:

```text
[main]
repo_gpgcheck=1
```

Per repository configuration
First check that the particular repository support GPG checking on the repodata.
Edit any failing files in /etc/yum.repos.d/* and set all instances starting with
repo_gpgcheck to 1.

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
The following command will install all available updates:

```text
# dnf update
```

Once the update process is complete, verify if reboot is required to load changes.

```text
dnf needs-restarting -r
```

## 1.3.1.1 Ensure SELinux is installed (Automated)

Level: L1

Run the following command to install SELinux:

```text
# dnf install libselinux
```

## 1.3.1.2 Ensure SELinux is not disabled in bootloader configuration (Automated)

Level: L1

Run the following command to remove the selinux=0 and enforcing=0 parameters:

```text
grubby --update-kernel ALL --remove-args "selinux=0 enforcing=0"
```

Run the following command to remove the selinux=0 and enforcing=0 parameters if
they were created by the deprecated grub2-mkconfig command:

```text
# grep -Prsq --'^\h*([^#\n\r]+\h+)?kernelopts=([^#\n\r]+\h+)?(selinux|enforcing)=0\b' /boot/grub2 /boot/efi && grub2-mkconfig -o "$(grep -Prl --'\h*([^#\n\r]+\h+)?kernelopts=([^#\n\r]+\h+)?(selinux|enforcing)=0\b' /boot/grub2 /boot/efi)"
```

## 1.3.1.3 Ensure SELinux policy is configured (Automated)

Level: L1

Edit /etc/selinux/config and add set the SELINUXTYPE line to targeted or mls:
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
Run the following command to create /.autorelabel:

```text
# touch /.autorelabel
```

Run the following command to reboot the system:

```text
# reboot
```

WARNING: The autorelabel may be a long running process and require significant
downtime. This should be planed for before executing the reboot!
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
SELINUX=enforcing
Example:

```text
SELINUX=enforcing
```

2. Update the SELinux running state to enforcing:
• If SELinux is currently disabled:
Run the following command to create /.autorelabel:

```text
# touch /.autorelabel
```

Run the following command to reboot the system:

```text
# reboot
```

WARNING: The autorelabel may be a long running process and require significant
downtime. This should be planed for before executing the reboot!
• If SELinux is not currently disabled:
Run the following commands to set SELinux's running mode to Enforcing:

```text
# setenforce 1
```

## 1.3.1.6 Ensure no unconfined services exist (Manual)

Level: L2

Investigate any unconfined processes found during the audit action. If necessary create
a customize SELinux policy to allow necessary actions for the service.
Warning: Knowledge about creating and configuring SELinux policies is needed. A
Basic example on how to create a policy is included below.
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
allow my_service_t system_resource_t:file { read write execute }; # Allow my_service_t to read, write, and execute files with the system_resource_t context
allow my_service_t system_resource_t:dir { read write add_name }; # Allow my_service_t to read and write to directories with the system_resource_t context
allow my_service_t system_resource_t:tcp_socket name_connect; # Allow my_service_t to establish TCP connections
```

4. Compile the policy

```text
# checkmodule -M -, -o service_allowlist_policy.mod service_allowlist_policy.te
```

5. Create the package

```text
# semodule_package -o service_allowlist_policy.pp -m service_allowlist_policy.mod
```

6. Load the policy

```text
# semodule -i service_allowlist_policy.pp
```

7. Apply the policy to the service

```text
# chcon -t se service_allowlist_policy /path/to/service_binary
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

Level: L1

Create an encrypted password with grub2-setpassword:

```text
# grub2-setpassword
Enter password: <password>
Confirm password: <password>
```

## 1.4.2 Ensure access to bootloader config is configured (Automated)

Level: L1

Run the following command to set owner and group owner on the grub configuration
files:

```text
# find -L /boot/grub2/ -mindepth 1 -maxdepth 1 \
-type f \( ! -user root -o ! -group root \) -exec chown root:root {} +
```

Run the following command to set mode on the grub configuration files to 0600 or more
restrictive:

```text
# find -L /boot/grub2/ -mindepth 1 -maxdepth 1 -type f \
-perm /0177 -exec chmod u-x,go-rwx {} +
```

## 1.5.1 Ensure core file size is configured (Automated)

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

## 1.5.2 Ensure fs.protected_hardlinks is configured (Automated)

Level: L1

1. Review all files being used by systemd sysctl and comment out or remove all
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
   grep -Pio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Poi -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Pivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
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

Note: If the UFW file was the first file listed in the audit, the entry will be commented out
as part of the first step, however updating Uncomplicated Firewall (UFW) may update
this change. In this case the updated entry will supersede the entry being created as
part of this step.
3. Run the following command to load all sysctl configuration filles:

```text
# sysctl --system
```

## 1.5.3 Ensure fs.protected_symlinks is configured (Automated)

Level: L2

1. Review all files being used by systemd sysctl and comment out or remove all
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
   grep -Pio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Poi -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Pivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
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

Note: If the UFW file was the first file listed in the audit, the entry will be commented out
as part of the first step, however updating Uncomplicated Firewall (UFW) may update
this change. In this case the updated entry will supersede the entry being created as
part of this step.
3. Run the following command to load all sysctl configuration filles:

```text
# sysctl --system
```

## 1.5.4 Ensure fs.suid_dumpable is configured (Automated)

Level: L1

1. Review all files being used by systemd sysctl and comment out or remove all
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
   grep -Pio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Poi -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Pivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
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

Note: If the UFW file was the first file listed in the audit, the entry will be commented out
as part of the first step, however updating Uncomplicated Firewall (UFW) may update
this change. In this case the updated entry will supersede the entry being created as
part of this step.
3. Run the following command to load all sysctl configuration filles:

```text
# sysctl --system
```

## 1.5.5 Ensure kernel.dmesg_restrict is configured (Automated)

Level: L1

1. Review all files being used by systemd sysctl and comment out or remove all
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
   grep -Pio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Poi -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Pivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*([01]|[3-9]|1[0-9]+)/s/^/# /' "$l_file"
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

Note: If the UFW file was the first file listed in the audit, the entry will be commented out
as part of the first step, however updating Uncomplicated Firewall (UFW) may update
this change. In this case the updated entry will supersede the entry being created as
part of this step.
3. Run the following command to load all system configuration filles:

```text
# sysctl --system
```

## 1.5.6 Ensure kernel.kptr_restrict is configured (Automated)

Level: L1

1. Review all files being used by systemd sysctl and comment out or remove all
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
   grep -Pio '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Poi '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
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

Note: The example uses kernel.kptr_restrict = 2 but value may be set to 1 or 2
3. Run the following command to load all system configuration filles:

```text
# sysctl --system
```

## 1.5.7 Ensure kernel.yama.ptrace_scope is configured (Automated)

Level: L1

1. Review all files being used by systemd sysctl and comment out or remove all
kernel.yama.ptrace_scope lines that are not kernel.yama.ptrace_scope=1,
kernel.yama.ptrace_scope=2, or kernel.yama.ptrace_scope=3.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="kernel.yama.ptrace_scope" l_value="(1|2|3)"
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
   grep -Pio '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Poi '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Pivq '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(0|4-9|1[0-9]+)/s/^/# /' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit or
add the following line:

```text
kernel.yama.ptrace_scope = {N}
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "kernel.yama.ptrace_scope = 1" >> /etc/sysctl.d/60-kernel_sysctl.conf
```

Note: The example uses kernel.yama.ptrace_scope = 1 but value may be set to 1,
2, or 3
3. Run the following command to load all system configuration filles:

```text
# sysctl --system
```

## 1.5.8 Ensure kernel.randomize_va_space is configured (Automated)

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
   grep -Pio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Poi -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Pivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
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

Note: If the UFW file was the first file listed in the audit, the entry will be commented out
as part of the first step, however updating Uncomplicated Firewall (UFW) may update
this change. In this case the updated entry will supersede the entry being created as
part of this step.
3. Run the following command to load all system configuration filles:

```text
# sysctl --system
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

## 1.6.1 Ensure system wide crypto policy is not set to legacy (Automated)

Level: L1

Run the following command to change the system-wide crypto policy

```text
# update-crypto-policies --set <CRYPTO POLICY>
```

Example:

```text
# update-crypto-policies --set DEFAULT
```

Run the following to make the updated system-wide crypto policy active

```text
# update-crypto-policies
```

## 1.6.2 Ensure system wide crypto policy disables sha1 hash and signature support (Automated)

Level: L1

Note:
• The commands below are written for the included DEFAULT system-wide crypto
policy. If another policy is in use and follows local site policy, replace DEFAULT
with the name of your system-wide crypto policy.
• Multiple subpolicies may be assigned to a policy as a colon separated list. e.g.
DEFAULT:NO-SHA1:NO-SSHCBC
• Subpolicies:
o Not included in the update-crypto-policies --set command will not
be applied to the system wide crypto policy.
o must exist before they can be applied to the system wide crypto policy.
o .pmod file filenames must be in all upper case, upper case, e.g. NO-
SHA1.pmod, or they will not be read by the update-crypto-policies --
set command.
Create or edit a file in /etc/crypto-policies/policies/modules/ ending in .pmod
and add or modify the following lines:

```text
hash = -SHA1
sign = -*-SHA1
sha1_in_certs = 0
```

Example:

```text
# printf '%s\n' "# This is a subpolicy dropping the SHA1 hash and signature support" "hash = -SHA1" "sign = -*-SHA1" "sha1_in_certs = 0" >> /etc/crypto-policies/policies/modules/NO-SHA1.pmod
```

Run the following command to update the system-wide cryptographic policy

```text
# update-crypto-policies --set <CRYPTO_POLICY>:<CRYPTO_SUBPOLICY1>:<CRYPTO_SUBPOLICY2>:<CRYPTO_SUBPOLICY3>
```

Example:

```text
update-crypto-policies --set DEFAULT:NO-SHA1
```

Run the following command to reboot the system to make your cryptographic settings
effective for already running services and applications:

```text
# reboot
```

## 1.6.3 Ensure system wide crypto policy macs are configured (Automated)

Level: L1

Note:
• The commands below are written for the included DEFAULT system-wide crypto
policy. If another policy is in use and follows local site policy, replace DEFAULT
with the name of your system-wide crypto policy.
• Multiple subpolicies may be assigned to a policy as a colon separated list. e.g.
DEFAULT:NO-SHA1:NO-SSHCBC
• Subpolicies:
o Not included in the update-crypto-policies --set command will not
be applied to the system wide crypto policy.
o must exist before they can be applied to the system wide crypto policy.
o .pmod file filenames must be in all upper case, upper case, e.g. NO-
WEAKMAC.pmod, or they will not be read by the update-crypto-policies
--set command.
Create or edit a file in /etc/crypto-policies/policies/modules/ ending in .pmod
and add or modify one of the following lines:

```text
mac = -*-128* # Disables weak macs
```

Example:

```text
# printf '%s\n' "# This is a subpolicy to disable weak macs" "mac = -*-128" >> /etc/crypto-policies/policies/modules/NO-WEAKMAC.pmod
```

Run the following command to update the system-wide cryptographic policy

```text
# update-crypto-policies --set <CRYPTO_POLICY>:<CRYPTO_SUBPOLICY1>:<CRYPTO_SUBPOLICY2>:<CRYPTO_SUBPOLICY3>
```

Example:

```text
update-crypto-policies --set DEFAULT:NO-SHA1:NO-WEAKMAC
```

Run the following command to reboot the system to make your cryptographic settings
effective for already running services and applications:

```text
# reboot
```

## 1.6.4 Ensure system wide crypto policy disables cbc for ssh (Automated)

Level: L1

Note:
• The commands below are written for the included DEFAULT system-wide crypto
policy. If another policy is in use and follows local site policy, replace DEFAULT
with the name of your system-wide crypto policy.
• CBC can be turned off globally by using the argument cipher opposed to
cipher@SSH
• Multiple subpolicies may be assigned to a policy as a colon separated list. e.g.
DEFAULT:NO-SHA1:NO-SSHCBC
• Subpolicies:
o Not included in the update-crypto-policies --set command will not
be applied to the system wide crypto policy.
o must exist before they can be applied to the system wide crypto policy.
o .pmod file filenames must be in all upper case, upper case, e.g. NO-
SSHCBC.pmod, or they will not be read by the update-crypto-policies
--set command. Create or edit a file in /etc/crypto-
policies/policies/modules/ ending in .pmod and add or modify one
of the the following lines:

```text
cipher@SSH = -*-CBC # Disables the CBC cipher for SSH
```

Example:

```text
# printf '%s\n' "# This is a subpolicy to disable all CBC mode ciphers" "# for the SSH protocol (libssh and OpenSSH)" "cipher@SSH = -*-CBC" >> /etc/crypto-policies/policies/modules/NO-SSHCBC.pmod
```

Run the following command to update the system-wide cryptographic policy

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

## 1.7.1 Ensure /etc/motd is configured (Automated)

Level: L1

Edit the file found in /etc/motd.d/* with the appropriate contents according to your
site policy, remove any instances of \m , \r , \s , \v or references to the OS platform
- OR -
- IF - the motd is not used, this file can be removed.
Run the following command to remove the motd file:

```text
# rm /etc/motd
```

Run the following script and review and/or update all returned files' contents to:
• Remove all system information (\v, \r; \m, \s)
• Remove any refence to the operating system
• Ensure contents follow local site policy

```text
#!/usr/bin/env bash
{
   a_files=()
   for l_file in /etc/motd{,.d/*}; do
      if grep -Psqi -- "(\\\v|\\\r|\\\m|\\\s|\b$(grep ^ID= /etc/os-release | cut -d= -f2 | sed -e 's/"//g')\b)" "$l_file"; then
         echo -e "\n - File: \"$l_file\" includes system information. Edit this file to remove these entries"
      else
      a_files+=("$l_file")
      fi
   done
   if [ "${#a_files[@]}" -gt 0 ]; then
      echo -e "\n-  ** Please review the following files and verify their contents follow local site policy **\n"
      printf '%s\n' "${a_files[@]}"
   fi
}
```

## 1.7.2 Ensure /etc/issue is configured (Automated)

Level: L1

Edit the /etc/issue file with the appropriate contents according to your site policy,
remove any instances of \m , \r , \s , \v or references to the OS platform
Example:

```text
# echo "Authorized users only. All activity may be monitored and reported." > /etc/issue
```

## 1.7.3 Ensure /etc/issue.net is configured (Automated)

Level: L1

Edit the /etc/issue.net file with the appropriate contents according to your site policy,
remove any instances of \m , \r , \s , \v or references to the OS platform
Example:

```text
# echo "Authorized users only. All activity may be monitored and reported." > /etc/issue.net
```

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

## 1.8.2 Ensure GDM disable-user-list is configured (Automated)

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

## 1.8.3 Ensure GDM screen lock is configured (Automated)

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

## 1.8.4 Ensure GDM automount is configured (Automated)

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
      sed -ri 's/^\s*(automount=)(true).*$/\1fales/' "$l_file"
      grep -Psiq -- '^\h*automount-open=true\b' "$l_file" && \
      sed -ri 's/^\s*(automount-open=)(true).*$/\1fales/' "$l_file"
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

## 1.8.5 Ensure GDM autorun-never is configured (Automated)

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

## 1.8.6 Ensure Xwayland is configured (Automated)

Level: L2

Edit the file /etc/gdm/custom.conf and uncomment or add the following line in the
[daemon] block:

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

Level: L1 Server , L2 Workstation

Run the following commands to stop avahi-daemon.socket and avahi-
daemon.service, and remove the avahi package:

```text
# systemctl stop avahi-daemon.socket avahi-daemon.service
# dnf remove avahi
```

- OR -
- IF - the avahi package is required as a dependency:
Run the following commands to stop and mask the avahi-daemon.socket and avahi-
daemon.service:

```text
# systemctl stop avahi-daemon.socket avahi-daemon.service
# systemctl mask avahi-daemon.socket avahi-daemon.service
```

## 2.1.3 Ensure cockpit web services are not in use (Automated)

Level: L2

Run the following commands to stop cockpit.socket, and cockpit.service, and
remove the cockpit-ws package:

```text
# systemctl stop cockpit.socket cockpit.service
# dnf remove cockpit-ws
```

- OR -
- IF - a package is installed and is required for dependencies:
Run the following commands to stop and mask cockpit.socket, and
cockpit.service:

```text
# systemctl stop cockpit.socket cockpit.service
# systemctl mask cockpit.socket cockpit.service
```

## 2.1.4 Ensure dhcp server services are not in use (Automated)

Level: L1

Run the following commands to stop kea-dhcp-ddns.service, kea-dhcp4.service,
and kea-dhcp6.service and remove the kea package:

```text
# systemctl stop kea-dhcp-ddns.service kea-dhcp4.service kea-dhcp6.service
# dnf remove kea
```

- OR -
- IF - the kea package is required as a dependency:
Run the following commands to stop and mask kea-dhcp-ddns.service, kea-
dhcp4.service, and kea-dhcp6.service:

```text
# systemctl stop kea-dhcp-ddns.service kea-dhcp4.service kea-dhcp6.service
# systemctl mask kea-dhcp-ddns.service kea-dhcp4.service kea-dhcp6.service
```

## 2.1.5 Ensure dns server services are not in use (Automated)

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

## 2.1.6 Ensure dnsmasq services are not in use (Automated)

Level: L1

Run the following commands to stop dnsmasq.service and remove dnsmasq package:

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

## 2.1.7 Ensure ftp server services are not in use (Automated)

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

Note: Other ftp server packages may exist. If not required and authorized by local site
policy, they should also be removed. If the package is required for a dependency, the
service should be stopped and masked.

## 2.1.8 Ensure message access server services are not in use (Automated)

Level: L1

Run the following commands to stop dovecot.socket, dovecot.service, and cyrus-
imapd.service, and remove dovecot and cyrus-imapd packages:

```text
# systemctl stop dovecot.socket dovecot.service cyrus-imapd.service
# dnf remove dovecot cyrus-imapd
```

- OR -
- IF - a package is installed and is required for dependencies:
Run the following commands to stop and mask dovecot.socket, dovecot.service,
and cyrus-imapd.service:

```text
# systemctl stop dovecot.socket dovecot.service cyrus-imapd.service
# systemctl mask dovecot.socket dovecot.service cyrus-imapd.service
```

## 2.1.9 Ensure network file system services are not in use (Automated)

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

## 2.1.10 Ensure print server services are not in use (Automated)

Level: L1

Run the following commands to stop cups.socket and cups.service, and remove the
cups package:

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

## 2.1.11 Ensure rpcbind services are not in use (Automated)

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

## 2.1.12 Ensure rsync services are not in use (Automated)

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

## 2.1.13 Ensure samba file server services are not in use (Automated)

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

## 2.1.14 Ensure snmp services are not in use (Automated)

Level: L1

Run the following commands to stop snmpd.service and remove net-snmp package:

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

## 2.1.15 Ensure telnet server services are not in use (Automated)

Level: L1

Run the following commands to stop telnet.socket and remove the telnet-server
package:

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

## 2.1.16 Ensure tftp server services are not in use (Automated)

Level: L1

Run the following commands to stop tftp.socket and tftp.service, and remove the
tftp-server package:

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

## 2.1.17 Ensure web proxy server services are not in use (Automated)

Level: L1

Run the following commands to stop squid.service and remove the squid package:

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

## 2.1.18 Ensure web server services are not in use (Automated)

Level: L1

Run the following commands to stop httpd.socket and httpd.service and remove
the httpd package:

```text
# systemctl stop httpd.socket httpd.service
# dnf remove httpd
```

Run the following commands to stop nginx.service and remove the nginx package:

```text
# systemctl stop nginx.service
# dnf remove httpd nginx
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

Note: Other web server packages may exist. If not required and authorized by local site
policy, they should also be removed. If the package is required for a dependency, the
service and socket should be stopped and masked.

## 2.1.19 Ensure GNOME Display Manager is removed (Automated)

Level: L2

Run the following to remove the Server with GUI group:
1. Run the following command to install the Minimal Install group:

```text
# dnf groupinstall -y "Minimal Install"
```

Note: This is important to update dependencies to allow the removal of the Server
with GUI group with minimal impact to the system functionality.
2. Run the following command to remove the Server with GUI group:

```text
# dnf groupremove -y "Server with GUI"
```

3. Run the following command to install the Server group:

```text
# dnf groupinstall -y "Server"
```

4. Run the following command to reboot the system:

```text
# reboot
```

## 2.1.20 Ensure X window server services are not in use (Automated)

Level: L2

- IF - a Graphical Desktop Manager or X-Windows server is not required and approved
by local site policy:
Run the following command to remove the X Windows Server packages:

```text
# dnf remove xorg-x11-server-Xwayland
```

## 2.1.21 Ensure mail transfer agents are configured for local-only mode (Automated)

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

## 2.1.22 Ensure only approved services are listening on a network interface (Manual)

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

Note: replace \<service_name\> with the appropriate service name.

## 2.2.1 Ensure ftp client is not installed (Automated)

Level: L1

Run the following command to remove ftp:

```text
# dnf remove ftp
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

Edit /etc/chrony.conf or a file ending in .sources in /etc/sources.d/ and add or
edit server or pool lines as appropriate according to local site policy:
Edit the Chrony configuration and add or edit the server and/or pool lines returned by
the Audit Procedure as appropriate according to local site policy

```text
<[server|pool]> <[remote-server|remote-pool]>
```

Example script to add a drop-in configuration for the pool directive:

```text
#!/usr/bin/env bash
{
   [ ! -d "/etc/sources.d/" ] && mkdir /etc/sources.d/
   printf '%s\n' "" "#The maxsources option is unique to the pool directive" \
   "pool time.nist.gov iburst maxsources 4" >> /etc/sources.d/60-sources.sources
   chronyc reload sources &>/dev/null
}
```

Example script to add a drop-in configuration for the server directive:

```text
#!/usr/bin/env bash
{
   [ ! -d "/etc/sources.d/" ] && mkdir /etc/sources.d/
   printf '%s\n' "" "server time-a-g.nist.gov iburst" "server 132.163.97.3 iburst" \
   "server time-d-b.nist.gov iburst" >> /etc/sources.d/60-sources.sources
   chronyc reload sources &>/dev/null
}
```

Run the following command to reload the chronyd config:

```text
# systemctl reload-or-restart chronyd
```

## 2.3.3 Ensure chrony is not run as the root user (Automated)

Level: L1

Edit the file /etc/sysconfig/chronyd and add or modify the following line to remove
"-u root" from any OPTIONS= argument:
Example:

```text
OPTIONS="-F 2"
```

Run the following command to reload the chronyd.service configuration:

```text
# systemctl reload-or-restart chronyd.service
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

Note: On systems where cron is configured to use the group crontab, if the group
crontab is not set as the owner of cron.allow, then cron will deny access to all users
and you will see an error similar to:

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

Run the following script to disable any wireless interfaces:

```text
#!/usr/bin/env bash
{
   module_fix()
   {
      if ! modprobe -n -v "$l_mname" | grep -P -- '^\h*install \/bin\/(true|false)'; then
         echo -e " - setting module: \"$l_mname\" to be un-loadable"
         echo -e "install $l_mname /bin/false" >> /etc/modprobe.d/"$l_mname".conf
      fi
      if lsmod | grep "$l_mname" > /dev/null 2>&1; then
         echo -e " - unloading module \"$l_mname\""
         modprobe -r "$l_mname"
      fi
      if ! grep -Pq -- "^\h*blacklist\h+$l_mname\b" /etc/modprobe.d/*; then
         echo -e " - deny listing \"$l_mname\""
         echo -e "blacklist $l_mname" >> /etc/modprobe.d/"$l_mname".conf
      fi
   }
   if [ -n "$(find /sys/class/net/*/ -type d -name wireless)" ]; then
      l_dname=$(for driverdir in $(find /sys/class/net/*/ -type d -name wireless | xargs -0 dirname); do basename "$(readlink -f "$driverdir"/device/driver/module)";done | sort -u)
      for l_mname in $l_dname; do
         module_fix
      done
   fi
}
```

## 3.1.3 Ensure bluetooth services are not in use (Automated)

Level: L1 Server , L2 Workstation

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

## 3.2.4 Ensure tipc kernel module is not available (Automated)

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

## 3.2.5 Ensure rds kernel module is not available (Automated)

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

## 3.2.6 Ensure sctp kernel module is not available (Automated)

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

## 3.3.1.1 Ensure net.ipv4.ip_forward is configured (Automated)

Level: L1 Workstation , L2 Server

1. Review all files being used by systemd sysctl and comment out or remove all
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
   grep -Pio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Poi -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Pivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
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

Note: If the UFW file was the first file listed in the audit, the entry will be commented out
as part of the first step, however updating Uncomplicated Firewall (UFW) may update
this change. In this case the updated entry will supersede the entry being created as
part of this step.
3. Run the following command to load all sysctl configuration filles:

```text
# sysctl --system
```

## 3.3.1.2 Ensure net.ipv4.conf.all.forwarding is configured (Automated)

Level: L1

1. Review all files being used by systemd sysctl and comment out or remove all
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
   grep -Pio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Poi -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Pivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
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

Note: If the UFW file was the first file listed in the audit, the entry will be commented out
as part of the first step, however updating Uncomplicated Firewall (UFW) may update
this change. In this case the updated entry will supersede the entry being created as
part of this step.
3. Run the following command to load all sysctl configuration filles:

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
   grep -Pio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Poi -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Pivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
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

Note: If the UFW file was the first file listed in the audit, the entry will be commented out
as part of the first step, however updating Uncomplicated Firewall (UFW) may update
this change. In this case the updated entry will supersede the entry being created as
part of this step.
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
   grep -Pio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Poi -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Pivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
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

Note: If the UFW file was the first file listed in the audit, the entry will be commented out
as part of the first step, however updating Uncomplicated Firewall (UFW) may update
this change. In this case the updated entry will supersede the entry being created as
part of this step.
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
   grep -Pio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Poi -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Pivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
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

Note: If the UFW file was the first file listed in the audit, the entry will be commented out
as part of the first step, however updating Uncomplicated Firewall (UFW) may update
this change. In this case the updated entry will supersede the entry being created as
part of this step.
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
   grep -Pio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Poi -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Pivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(0|[2-9]|1[0-9]+)/s/^/# /' "$l_file"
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

Note: If the UFW file was the first file listed in the audit, the entry will be commented out
as part of the first step, however updating Uncomplicated Firewall (UFW) may update
this change. In this case the updated entry will supersede the entry being created as
part of this step.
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
   grep -Pio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Poi -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Pivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(0|[2-9]|1[0-9]+)/s/^/# /' "$l_file"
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

Note: If the UFW file was the first file listed in the audit, the entry will be commented out
as part of the first step, however updating Uncomplicated Firewall (UFW) may update
this change. In this case the updated entry will supersede the entry being created as
part of this step.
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
   grep -Pio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Poi -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Pivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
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

Note: If the UFW file was the first file listed in the audit, the entry will be commented out
as part of the first step, however updating Uncomplicated Firewall (UFW) may update
this change. In this case the updated entry will supersede the entry being created as
part of this step.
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
   grep -Pio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Poi -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Pivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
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

Note: If the UFW file was the first file listed in the audit, the entry will be commented out
as part of the first step, however updating Uncomplicated Firewall (UFW) may update
this change. In this case the updated entry will supersede the entry being created as
part of this step.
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
   grep -Pio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Poi -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Pivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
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

Note: If the UFW file was the first file listed in the audit, the entry will be commented out
as part of the first step, however updating Uncomplicated Firewall (UFW) may update
this change. In this case the updated entry will supersede the entry being created as
part of this step.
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
   grep -Pio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Poi -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Pivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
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

Note: If the UFW file was the first file listed in the audit, the entry will be commented out
as part of the first step, however updating Uncomplicated Firewall (UFW) may update
this change. In this case the updated entry will supersede the entry being created as
part of this step.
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
   grep -Pio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Poi -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Pivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(0|[2-9]|1[0-9]+)/s/^/# /' "$l_file"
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

Note: If the UFW file was the first file listed in the audit, the entry will be commented out
as part of the first step, however updating Uncomplicated Firewall (UFW) may update
this change. In this case the updated entry will supersede the entry being created as
part of this step.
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
   grep -Pio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Poi -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Pivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(0|[2-9]|1[0-9]+)/s/^/# /' "$l_file"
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

Note: If the UFW file was the first file listed in the audit, the entry will be commented out
as part of the first step, however updating Uncomplicated Firewall (UFW) may update
this change. In this case the updated entry will supersede the entry being created as
part of this step.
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
   grep -Pio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Poi -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Pivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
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

Note: If the UFW file was the first file listed in the audit, the entry will be commented out
as part of the first step, however updating Uncomplicated Firewall (UFW) may update
this change. In this case the updated entry will supersede the entry being created as
part of this step.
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
   grep -Pio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Poi -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Pivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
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

Note: If the UFW file was the first file listed in the audit, the entry will be commented out
as part of the first step, however updating Uncomplicated Firewall (UFW) may update
this change. In this case the updated entry will supersede the entry being created as
part of this step.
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
   grep -Pio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Poi -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Pivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(0|[2-9]|1[0-9]+)/s/^/# /' "$l_file"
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

Note: If the UFW file was the first file listed in the audit, the entry will be commented out
as part of the first step, however updating Uncomplicated Firewall (UFW) may update
this change. In this case the updated entry will supersede the entry being created as
part of this step.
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
   grep -Pio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Poi -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Pivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(0|[2-9]|1[0-9]+)/s/^/# /' "$l_file"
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

Note: If the UFW file was the first file listed in the audit, the entry will be commented out
as part of the first step, however updating Uncomplicated Firewall (UFW) may update
this change. In this case the updated entry will supersede the entry being created as
part of this step.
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
   grep -Pio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Poi -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Pivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(0|[2-9]|1[0-9]+)/s/^/# /' "$l_file"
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

Note: If the UFW file was the first file listed in the audit, the entry will be commented out
as part of the first step, however updating Uncomplicated Firewall (UFW) may update
this change. In this case the updated entry will supersede the entry being created as
part of this step.
3. Run the following command to load all sysctl configuration filles:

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
   grep -Pio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Poi -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Pivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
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

Note: If the UFW file was the first file listed in the audit, the entry will be commented out
as part of the first step, however updating Uncomplicated Firewall (UFW) may update
this change. In this case the updated entry will supersede the entry being created as
part of this step.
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
   grep -Pio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Poi -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Pivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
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

Note: If the UFW file was the first file listed in the audit, the entry will be commented out
as part of the first step, however updating Uncomplicated Firewall (UFW) may update
this change. In this case the updated entry will supersede the entry being created as
part of this step.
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
   grep -Pio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Poi -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Pivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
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

Note: If the UFW file was the first file listed in the audit, the entry will be commented out
as part of the first step, however updating Uncomplicated Firewall (UFW) may update
this change. In this case the updated entry will supersede the entry being created as
part of this step.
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
   grep -Pio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Poi -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Pivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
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

Note: If the UFW file was the first file listed in the audit, the entry will be commented out
as part of the first step, however updating Uncomplicated Firewall (UFW) may update
this change. In this case the updated entry will supersede the entry being created as
part of this step.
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
   grep -Pio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Poi -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Pivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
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

Note: If the UFW file was the first file listed in the audit, the entry will be commented out
as part of the first step, however updating Uncomplicated Firewall (UFW) may update
this change. In this case the updated entry will supersede the entry being created as
part of this step.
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
   grep -Pio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Poi -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Pivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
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

Note: If the UFW file was the first file listed in the audit, the entry will be commented out
as part of the first step, however updating Uncomplicated Firewall (UFW) may update
this change. In this case the updated entry will supersede the entry being created as
part of this step.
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
   grep -Pio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Poi -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Pivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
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

Note: If the UFW file was the first file listed in the audit, the entry will be commented out
as part of the first step, however updating Uncomplicated Firewall (UFW) may update
this change. In this case the updated entry will supersede the entry being created as
part of this step.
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
   grep -Pio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Poi -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Pivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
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

Note: If the UFW file was the first file listed in the audit, the entry will be commented out
as part of the first step, however updating Uncomplicated Firewall (UFW) may update
this change. In this case the updated entry will supersede the entry being created as
part of this step.
3. Run the following command to load all sysctl configuration filles:

```text
# sysctl --system
```

## 4.1.1 Ensure firewalld is installed (Automated)

Level: L1

Run the following command to install firewalld

```text
# dnf install firewalld
```

## 4.1.2 Ensure firewalld backend is configured (Automated)

Level: L1

Edit the file /etc/firewalld/firewalld.conf and add or modify the following line:

```text
FirewallBackend=nftables
```

## 4.1.3 Ensure firewalld.service is configured (Automated)

Level: L1

Run the following commands to unmask, enable, and start firewalld.service:

```text
# systemctl unmask firewalld.service
# systemctl --now enable firewalld.service
```

## 4.1.4 Ensure firewalld active zone target is configured (Automated)

Level: L1

Run the following command to update an active zone target and write a permanent
firewalld rule:

```text
# firewall-cmd --zone={ACTIVE_ZONE} --set-target={TARGET} --permanent
```

Example:

```text
# firewall-cmd --zone=public --set-target=DROP --permanent
```

Note: --set-target=default is also acceptable.

## 4.1.5 Ensure firewalld loopback traffic is configured (Manual)

Level: L1

1. Run one of the following commands to add the lo interface to the trusted zone.
If the lo interface is not currently assigned to a zone:

```text
# firewall-cmd --permanent --zone=trusted --add-interface=lo
```

- OR - if the lo interface is currently assigned to a zone:

```text
# firewall-cmd --zone=public --change-interface=lo
```

2. Run the following command to reload firewalld:

```text
# firewall-cmd --reload
```

## 4.1.6 Ensure firewalld loopback source address traffic is configured (Manual)

Level: L1

Add the appropriate rich rules by running the following commands:

```text
# firewall-cmd --permanent --zone={ZONE_NAME} --add-rich-rule='rule family=ipv4 source address="127.0.0.1" destination not address="127.0.0.1" drop'
# firewall-cmd --permanent --zone={ZONE_NAME} --add-rich-rule='rule family=ipv6 source address="::1" destination not address="::1" drop'
```

Example script:

```text
#!/usr/bin/env bash
{
   while IFS= read -r l_zone; do
      firewall-cmd --permanent --zone="$l_zone" --add-rich-rule='rule family=ipv4 source address="127.0.0.1" destination not address="127.0.0.1" drop'
      firewall-cmd --permanent --zone="$l_zone" --add-rich-rule='rule family=ipv6 source address="::1" destination not address="::1" drop'
   done < <(firewall-cmd --get-zone-of-interface=lo | xargs)
}
```

Run the following command to load the updated firewalld rules:

```text
# firewall-cmd --reload
```

## 4.1.7 Ensure firewalld services and ports are configured (Manual)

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

- IF - other locations are listed in an Include statement, *.conf files in these locations
access should also be modified.

## 5.1.2 Ensure access to SSH private host key files is configured (Automated)

Level: L1

Run the following script to set mode, ownership, and group on the private SSH host key
files:

```text
#!/usr/bin/env bash
{
   a_output2=() l_ssh_group="" l_out="root" l_new_group="root"
   if grep -Psiq -- '^\h*ID_LIKE=\"?([^#\n\r]+)?\bfedora\b' /etc/os-release && \
   grep -Psoq -- '^ssh_keys\b' /etc/group; then
      l_ssh_group="ssh_keys" l_out="$l_ssh_group or root"
      l_new_group="$l_ssh_group"
   fi
   f_file_access_fix()
   {
      while IFS=: read -r l_file_mode l_file_owner l_file_group; do
         a_out2=()
         if [ "$l_file_owner" != "root" ]; then
            a_out2+=("" "    Owned by: \"$l_file_owner\"" \
            "    should be owned by \"root\"" \
            "    Changing ownership to \"root\"")
            chown root "$l_file"
         fi
         if [ "$l_file_group" != "$l_ssh_group" ] && \
         [ "$l_file_group" != "root" ]; then
            a_out2+=("" "    Owned by group \"$l_file_group\"" \
            "    should be group owned by: \"$l_out\"" \
            "    Changing group ownership to \"$l_new_group\"")
            chgrp "$l_new_group" "$l_file"
         fi
         if [ "$(stat -Lc '%G' "$l_file")" = "$l_ssh_group" ]; then
            l_pmask="0137" l_change="u-x,g-wx,o-rwx"
         else
            l_pmask="0177" l_change="u-x,go-rwx"
         fi
         l_maxperm="$( printf '%o' $(( 0777 & ~$l_pmask )) )"
         if [ $(( $l_file_mode & $l_pmask )) -gt 0 ]; then
            a_out2+=("" "    Mode: \"$l_file_mode\"" \
            "    should be mode: \"$l_maxperm\" or more restrictive" \
            "    updating to mode: \"$l_maxperm\"")
            chmod "$l_change" "$l_file"
         fi
         if [ "${#a_out2[@]}" -gt "0" ]; then
            a_output2+=("" "  - File: \"$l_file\"" "${a_out2[@]}")
         fi
      done < <(stat -Lc '%#a:%U:%G' "$l_file")
   }
   while IFS= read -r -d $'\0' l_file; do
      if ssh-keygen -lf &>/dev/null "$l_file"; then
         file "$l_file" | grep -Piq -- \
         '\bopenssh\h+([^#\n\r]+\h+)?private\h+key\b' && f_file_access_fix
      fi
   done < <(find -L /etc/ssh -xdev -type f -print0 2>/dev/null)
   if [ "${#a_output2[@]}" -le "0" ]; then
      printf '%s\n' "" " - No access changes required" ""
   else
      printf '%s\n' "" " - Remediation results:" "${a_output2[@]}" ""
   fi
}
```

## 5.1.3 Ensure access to SSH public host key files is configured (Automated)

Level: L1

Run the following script to set mode, ownership, and group on the public SSH host key
files:

```text
#!/usr/bin/env bash
{
   a_output=(); a_output2=()
   l_pmask="0133"; l_maxperm="$( printf '%o' $(( 0777 & ~$l_pmask )) )"
   f_file_access_fix()
   {
      while IFS=: read -r l_file_mode l_file_owner l_file_group; do
         a_out2=()
         [ $(( $l_file_mode & $l_pmask )) -gt 0 ] && \
            a_out2+=("    Mode: \"$l_file_mode\" should be mode: \"$l_maxperm\" or more restrictive" \
            "    updating to mode: \"$l_maxperm\"") && chmod u-x,go-wx "$l_file"
         [ "$l_file_owner" != "root" ] && \
            a_out2+=("    Owned by: \"$l_file_owner\" should be owned by \"root\"" \
            "    Changing ownership to \"root\"") && chown root "$l_file"
         [ "$l_file_group" != "root" ] && \
            a_out2+=("    Owned by group \"$l_file_group\" should be group owned by: \"root\"" \
            "    Changing group ownership to \"root\"") && chgrp root "$l_file"
         if [ "${#a_out2[@]}" -gt "0" ]; then
            a_output2+=("  - File: \"$l_file\"" "${a_out2[@]}")
         else
            a_output+=("  - File: \"$l_file\"" \
            "    Correct: mode: \"$l_file_mode\", owner: \"$l_file_owner\", and group owner: \"$l_file_group\" configured")
         fi
      done < <(stat -Lc '%#a:%U:%G' "$l_file")
   }
   while IFS= read -r -d $'\0' l_file; do
      if ssh-keygen -lf &>/dev/null "$l_file"; then
         file "$l_file" | grep -Piq --'\bopenssh\h+([^#\n\r]+\h+)?public\h+key\b' && f_file_access_fix
      fi
   done < <(find -L /etc/ssh -xdev -type f -print0 2>/dev/null)
   if [ "${#a_output2[@]}" -le "0" ]; then
      printf '%s\n' "" " - No access changes required" ""
   else
      printf '%s\n' " - Remediation results:" "${a_output2[@]}" ""
   fi
}
```

## 5.1.4 Ensure sshd access is configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set one or more of the parameters above any
Include and Match set statements as follows:

```text
AllowUsers <userlist>
 - AND/OR -
AllowGroups <grouplist>
```

Note:
• First occurrence of a option takes precedence, Match set statements
withstanding. If Include locations are enabled, used, and order of precedence is
understood in your environment, the entry may be created in a .conf file in a
Include directory.
• Be advised that these options are "ANDed" together. If both AllowUsers and
AllowGroups are set, connections will be limited to the list of users that are also
a member of an allowed group. It is recommended that only one be set for clarity
and ease of administration.
• It is easier to manage an allow list than a deny list. In a deny list, you could
potentially add a user or group and forget to add it to the deny list.

## 5.1.5 Ensure sshd Banner is configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the Banner parameter above any Include
and Match entries as follows:

```text
Banner /etc/issue.net
```

Note: First occurrence of a option takes precedence, Match set statements
withstanding. If Include locations are enabled, used, and order of precedence is
understood in your environment, the entry may be created in a file in Include location.
Edit the file being called by the Banner argument with the appropriate contents
according to your site policy, remove any instances of \m , \r , \s , \v or references to
the OS platform
Example:

```text
# printf '%s\n' "Authorized users only. All activity may be monitored and reported." > "$(sshd -T | awk '$1 == "banner" {print $2}')"
```

## 5.1.6 Ensure sshd Ciphers are configured (Automated)

Level: L1

Note:
• First occurrence of an option takes precedence.
• Though ciphers may be configured through the Ciphers option in the
/etc/ssh/sshd_config file, it is recommended that the ciphers available to
openSSH server are configured through system-wide-crypto-policy
• If the recommendations in the subsection "Configure system wide crypto policy"
have been followed, this Audit should be in a passing state. Please review that
section before following this Remediation Procedure
• By default, system-wide-crypto-policy is applied to the openSSH server. If the
following defaults don't exist due to modifications or upgrade from a earlier
release, the system-wide-crypto-policy may not be included by the openSSH
server. It is recommended that these defaults be restored, created, or the line
Include /etc/crypto-policies/back-ends/opensshserver.config be
added before any lines containing the Cipher argument.
• Defaults:
o The file /etc/ssh/sshd_config includes the line: Include
/etc/ssh/sshd_config.d/*.conf. This line must appear before any
lines containing the Cipher argument
o This directory /etc/ssh/sshd_config.d/ includes a file
/etc/ssh/sshd_config.d/50-redhat.conf
o The file /etc/ssh/sshd_config.d/50-redhat.conf includes the line
Include /etc/crypto-policies/back-ends/opensshserver.config
o The file /etc/crypto-policies/back-ends/opensshserver.config is
generated by system-wide-crypto-policy
Create or edit a file in /etc/crypto-policies/policies/modules/ ending in .pmod
and add or modify the the following line:

```text
cipher@SSH = -3DES-CBC -AES-128-CBC -AES-192-CBC -AES-256-CBC
```

Example:

```text
# printf '%s\n' "# This is a subpolicy to disable weak ciphers" "# for the SSH protocol (libssh and OpenSSH)" "cipher@SSH = -3DES-CBC -AES-128-CBC -AES-192-CBC -AES-256-CBC" >> /etc/crypto-policies/policies/modules/NO-SSHWEAKCIPHERS.pmod
```

Run the following command to update the system-wide cryptographic policy

```text
# update-crypto-policies --set <CRYPTO_POLICY>:<CRYPTO_SUBPOLICY1>:<CRYPTO_SUBPOLICY2>:<CRYPTO_SUBPOLICY3>
```

Example:

```text
# update-crypto-policies --set DEFAULT:NO-SHA1:NO-WEAKMAC:NO-SSHCBC:NO-SSHWEAKCIPHERS
```

Run the following command to reload the openSSH server to make your cryptographic
settings effective:

```text
# systemctl reload-or-restart sshd
```

- OR - If system-wide-crypto-policy is not being used to configure available ciphers
(This is not recommended)
Edit the /etc/ssh/sshd_config file and add/modify the Ciphers line to contain a comma
separated list of the site unapproved (weak) Ciphers preceded with a - above any
Include entries:
Example:

```text
Ciphers -3des-cbc,aes128-cbc,aes192-cbc,aes256-cbc
```

## 5.1.7 Ensure sshd ClientAliveInterval and ClientAliveCountMax are configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the ClientAliveInterval and
ClientAliveCountMax parameters above any Include and Match entries according to
site policy.
Example:

```text
ClientAliveInterval 15
ClientAliveCountMax 3
```

Note: First occurrence of a option takes precedence, Match set statements
withstanding. If Include locations are enabled, used, and order of precedence is
understood in your environment, the entry may be created in a file in Include location.

## 5.1.8 Ensure sshd DisableForwarding is enabled (Automated)

Level: L1 Workstation , L2 Server

Edit the /etc/ssh/sshd_config file to set the DisableForwarding parameter to yes
above any Include entry as follows:

```text
DisableForwarding yes
```

Note: First occurrence of an option takes precedence, Match set statements
withstanding. If Include locations are enabled, used, and order of precedence is
understood in your environment, the entry may be created in a file in Include location.

## 5.1.9 Ensure sshd GSSAPIAuthentication is disabled (Automated)

Level: L1 Workstation , L2 Server

Edit the /etc/ssh/sshd_config file to set the GSSAPIAuthentication parameter to
no above any Include and Match entries as follows:

```text
GSSAPIAuthentication no
```

Note: First occurrence of an option takes precedence, Match set statements
withstanding. If Include locations are enabled, used, and order of precedence is
understood in your environment, the entry may be created in a file in Include location.

## 5.1.10 Ensure sshd HostbasedAuthentication is disabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the HostbasedAuthentication parameter
to no above any Include and Match entries as follows:

```text
HostbasedAuthentication no
```

Note: First occurrence of a option takes precedence, Match set statements
withstanding. If Include locations are enabled, used, and order of precedence is
understood in your environment, the entry may be created in a file in Include location.

## 5.1.11 Ensure sshd IgnoreRhosts is enabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the IgnoreRhosts parameter to yes above
any Include entry as follows:

```text
IgnoreRhosts yes
```

Note: First occurrence of a option takes precedence. If Include locations are enabled,
used, and order of precedence is understood in your environment, the entry may be
created in a file in Include location.

## 5.1.12 Ensure sshd KexAlgorithms is configured (Automated)

Level: L1

Note:
• First occurrence of an option takes precedence.
• Though key_exchange may be configured through the KexAlgorithms option in
the /etc/ssh/sshd_config file, it is recommended that the key_exchange
available to openSSH server are configured through system-wide-crypto-policy
• If the recommendations in the subsection "Configure system wide crypto policy"
have been followed, this Audit should be in a passing state. Please review that
section before following this Remediation Procedure
• By default, system-wide-crypto-policy is applied to the openSSH server. If the
following defaults don't exist due to modifications or upgrade from a earlier
release, the system-wide-crypto-policy may not be included by the openSSH
server. It is recommended that these defaults be restored, created, or the line
Include /etc/crypto-policies/back-ends/opensshserver.config be
added before any lines containing the KexAlgorithms argument.
• Defaults:
o The file /etc/ssh/sshd_config includes the line: Include
/etc/ssh/sshd_config.d/*.conf. This line must appear before any
lines containing the KexAlgorithms argument
o This directory /etc/ssh/sshd_config.d/ includes a file
/etc/ssh/sshd_config.d/50-redhat.conf
o The file /etc/ssh/sshd_config.d/50-redhat.conf includes the line
Include /etc/crypto-policies/back-ends/opensshserver.config
o The file /etc/crypto-policies/back-ends/opensshserver.config is
generated by system-wide-crypto-policy
Follow the Remediation Procedure in "Ensure system wide crypto policy disables sha1
hash and signature support"
This is and excerpt of the Remediation Procedure from "Ensure system wide
crypto policy disables sha1 hash and signature support":
Create or edit a file in /etc/crypto-policies/policies/modules/ ending in .pmod
and add or modify the following lines:

```text
hash = -SHA1
sign = -*-SHA1
sha1_in_certs = 0
```

Example:

```text
# printf '%s\n' "# This is a subpolicy dropping the SHA1 hash and signature support" "hash = -SHA1" "sign = -*-SHA1" "sha1_in_certs = 0" >> /etc/crypto-policies/policies/modules/NO-SHA1.pmod
```

Run the following command to update the system-wide cryptographic policy

```text
# update-crypto-policies --set <CRYPTO_POLICY>:<CRYPTO_SUBPOLICY1>:<CRYPTO_SUBPOLICY2>:<CRYPTO_SUBPOLICY3>
```

Example:

```text
# update-crypto-policies --set DEFAULT:NO-SHA1:NO-WEAKMAC:NO-SSHCBC:NO-SSHCHACHA20:NO-SSHETM:NO-SSHWEAKCIPHERS
```

Run the following command to reload the openSSH server to make your cryptographic
settings effective:

```text
# systemctl reload-or-restart sshd
```

- OR - If system-wide-crypto-policy is not being used to configure available
KexAlgorithms (This is not recommended)
Edit the /etc/ssh/sshd_config file and add/modify the KexAlgorithms line to contain
a comma separated list of the site unapproved (weak) KexAlgorithms preceded with a -
above any Include entries:
Example:

```text
KexAlgorithms -diffie-hellman-group1-sha1,diffie-hellman-group14-sha1,diffie-hellman-group-exchange-sha1
```

## 5.1.13 Ensure sshd LoginGraceTime is configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the LoginGraceTime parameter to 60
seconds or less above any Include entry as follows:

```text
LoginGraceTime 60
```

Note: First occurrence of a option takes precedence. If Include locations are enabled,
used, and order of precedence is understood in your environment, the entry may be
created in a file in Include location.

## 5.1.14 Ensure sshd LogLevel is configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the LogLevel parameter to VERBOSE or
INFO above any Include and Match entries as follows:

```text
LogLevel VERBOSE
   - OR -
LogLevel INFO
```

Note: First occurrence of an option takes precedence, Match set statements
withstanding. If Include locations are enabled, used, and order of precedence is
understood in your environment, the entry may be created in a file in Include location.

## 5.1.15 Ensure sshd MACs are configured (Automated)

Level: L1

Note:
• First occurrence of an option takes precedence.
• Though MACs may be configured through the MACs option in the
/etc/ssh/sshd_config file, it is recommended that the MACs available to
openSSH server are configured through system-wide-crypto-policy
• If the recommendations in the subsection "Configure system wide crypto policy"
have been followed, this Audit should be in a passing state. Please review that
section before following this Remediation Procedure
• By default, system-wide-crypto-policy is applied to the openSSH server. If the
following defaults don't exist due to modifications or upgrade from a earlier
release, the system-wide-crypto-policy may not be included by the openSSH
server. It is recommended that these defaults be restored, created, or the line
Include /etc/crypto-policies/back-ends/opensshserver.config be
added before any lines containing the MACs argument.
• Defaults:
o The file /etc/ssh/sshd_config includes the line: Include
/etc/ssh/sshd_config.d/*.conf. This line must appear before any
lines containing the MACs argument
o This directory /etc/ssh/sshd_config.d/ includes a file
/etc/ssh/sshd_config.d/50-redhat.conf
o The file /etc/ssh/sshd_config.d/50-redhat.conf includes the line
Include /etc/crypto-policies/back-ends/opensshserver.config
o The file /etc/crypto-policies/back-ends/opensshserver.config is
generated by system-wide-crypto-policy
Create or edit a file in /etc/crypto-policies/policies/modules/ ending in .pmod
and add or modify the the following line:

```text
mac@SSH = -HMAC-MD5* -UMAC-64* -UMAC-128* -HMAC-SHA1*
```

Example:

```text
# printf '%s\n' "# This is a subpolicy to disable weak MACs" "# for the SSH protocol (libssh and OpenSSH)" "mac@SSH = -HMAC-MD5* -UMAC-64* -UMAC-128* -HMAC-SHA1*" >> /etc/crypto-policies/policies/modules/NO-SSHWEAKMACS.pmod
```

Run the following command to update the system-wide cryptographic policy

```text
# update-crypto-policies --set <CRYPTO_POLICY>:<CRYPTO_SUBPOLICY1>:<CRYPTO_SUBPOLICY2>:<CRYPTO_SUBPOLICY3>
```

Example:

```text
# update-crypto-policies --set DEFAULT:NO-SHA1:NO-WEAKMAC:NO-SSHCBC:NO-SSHCHACHA20:NO-SSHETM:NO-SSHWEAKCIPHERS:NO-SSHWEAKMACS
```

Run the following command to reload the openSSH server to make your cryptographic
settings effective:

```text
# systemctl reload-or-restart sshd
```

- OR - If system-wide-crypto-policy is not being used to configure available ciphers
(This is not recommended)
Edit the /etc/ssh/sshd_config file and add/modify the MACs line to contain a comma
separated list of the site unapproved (weak) MACs preceded with a - above any
Include entries:
Example:

```text
MACs -hmac-md5,hmac-md5-96,hmac-ripemd160,hmac-sha1-96,umac-64@openssh.com,hmac-md5-etm@openssh.com,hmac-md5-96-etm@openssh.com,hmac-ripemd160-etm@openssh.com,hmac-sha1-96-etm@openssh.com,umac-64-etm@openssh.com,umac-128-etm@openssh.com
```

## 5.1.16 Ensure sshd MaxAuthTries is configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the MaxAuthTries parameter to 4 or less
above any Include and Match entries as follows:

```text
MaxAuthTries 4
```

Note: First occurrence of an option takes precedence, Match set statements
withstanding. If Include locations are enabled, used, and order of precedence is
understood in your environment, the entry may be created in a file in Include location.

## 5.1.17 Ensure sshd MaxStartups is configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the MaxStartups parameter to 10:30:60 or
more restrictive above any Include entries as follows:

```text
MaxStartups 10:30:60
```

Note: First occurrence of a option takes precedence. If Include locations are enabled,
used, and order of precedence is understood in your environment, the entry may be
created in a file in Include location.

## 5.1.18 Ensure sshd MaxSessions is configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the MaxSessions parameter to 10 or less
above any Include and Match entries as follows:

```text
MaxSessions 10
```

Note: First occurrence of an option takes precedence, Match set statements
withstanding. If Include locations are enabled, used, and order of precedence is
understood in your environment, the entry may be created in a file in Include location.

## 5.1.19 Ensure sshd PermitEmptyPasswords is disabled (Automated)

Level: L1

Edit /etc/ssh/sshd_config and set the PermitEmptyPasswords parameter to no
above any Include and Match entries as follows:

```text
PermitEmptyPasswords no
```

Note: First occurrence of an option takes precedence, Match set statements
withstanding. If Include locations are enabled, used, and order of precedence is
understood in your environment, the entry may be created in a file in Include location.
The SSH daemon must be restarted for the changes to take effect. To restart the SSH
daemon, run the following command:

```text
# systemctl reload-or-restart sshd.service
```

## 5.1.20 Ensure sshd PermitRootLogin is disabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the PermitRootLogin parameter to no
above any Include and Match entries as follows:

```text
PermitRootLogin no
```

Note: First occurrence of an option takes precedence, Match set statements
withstanding. If Include locations are enabled, used, and order of precedence is
understood in your environment, the entry may be created in a file in Include location.

## 5.1.21 Ensure sshd PermitUserEnvironment is disabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the PermitUserEnvironment parameter to
no above any Include entries as follows:

```text
PermitUserEnvironment no
```

Note: First occurrence of an option takes precedence. If Include locations are enabled,
used, and order of precedence is understood in your environment, the entry may be
created in a file in Include location.

## 5.1.22 Ensure sshd UsePAM is enabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the UsePAM parameter to yes above any
Include entries as follows:

```text
UsePAM yes
```

Note: First occurrence of an option takes precedence. If Include locations are enabled,
used, and order of precedence is understood in your environment, the entry may be
created in a file in Include location.

## 5.2.1 Ensure sudo is installed (Automated)

Level: L1

Run the following command to install sudo

```text
# dnf install sudo
```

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

Edit the file /etc/sudoers or a file in /etc/sudoers.d/ with visudo -f \<PATH TO
FILE\> and add the following line:

```text
Defaults  logfile="<PATH TO CUSTOM LOG FILE>"
```

Example

```text
Defaults logfile="/var/log/sudo.log"
```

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

If the currently configured timeout is larger than 15 minutes, edit the file listed in the
audit section with visudo -f \<PATH TO FILE\> and modify the entry
timestamp_timeout= to 15 minutes or less as per your site policy. The value is in
minutes. This particular entry may appear on its own, or on the same line as
env_reset. See the following two examples:

```text
Defaults    env_reset, timestamp_timeout=15
Defaults    timestamp_timeout=15
Defaults    env_reset
```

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

## 5.3.1.1 Ensure active authselect profile includes pam modules (Automated)

Level: L1

Perform the following to create a custom authselect profile, with the modules covered in
this Benchmark correctly included in the custom profile template files
Run the following command to create a custom authselect profile:

```text
# authselect create-profile <custom-profile name> <options>
```

Example:

```text
# authselect create-profile custom-profile -b local
```

Run the following command to select a custom authselect profile:

```text
# authselect select custom/<CUSTOM PROFILE NAME> {with-<OPTIONS>} {--force}
```

Example:

```text
# authselect select custom/custom-profile --backup=PAM_CONFIG_BACKUP --force
```

Notes:
• The PAM and authselect packages must be versions pam-1.3.1-25 and
authselect-1.2.6-1 or newer
• The example is based on a custom profile built (copied) from the the local
default authselect profile found in /usr/share/authselect/default.
• The example does not include the symlink option for the PAM or Metadata files.
This is due to the fact that by linking the PAM files future updates to authselect
may overwrite local site customizations to the custom profile
• The --backup=PAM_CONFIG_BACKUP option will create a backup of the current
config. The backup will be stored at
/var/lib/authselect/backups/PAM_CONFIG_BACKUP
• The --force option will force the overwrite of the existing files and automatically
backup system files before writing any change unless the --nobackup option is
set.
o On a new system where authselect has not been configured. In this case,
the --force option will force the selected authselect profile to be active
and overwrite the existing files with files generated from the selected
authselect profile's templates
o On an existing system with a custom configuration. The --force option
may be used, but ensure that you note the backup location included
as your custom files will be overwritten. This will allow you to review
the changes and add any necessary customizations to the template files
for the authselect profile. After updating the templates, run the command
authselect apply-changes to add these custom entries to the files in
/etc/pam.d/
- IF - you receive an error ending with a message similar to:

```text
[error] Refusing to activate profile unless those changes are removed or overwrite is requested.
Some unexpected changes to the configuration were detected. Use 'select' command instead.
```

This error is caused when the previous configuration was not created by authselect but
by other tool or by manual changes and the --force option will be required to enable
the authselect profile.

## 5.3.1.2 Ensure pam_faillock module is enabled (Automated)

Level: L1

Run the following script to verify the pam_faillock.so lines exist in the profile
templates:

```text
#!/usr/bin/env bash
{
   l_module_name="faillock"
   l_pam_profile="$(head -1 /etc/authselect/authselect.conf)"
   if grep -Pq -- '^custom\/' <<< "$l_pam_profile"; then
      l_pam_profile_path="/etc/authselect/$l_pam_profile"
   else
      l_pam_profile_path="/usr/share/authselect/default/$l_pam_profile"
   fi
   grep -P -- "\bpam_$l_module_name\.so\b" "$l_pam_profile_path"/{password,system}-auth
}
```

Example Output with a custom profile named "custom-profile":

```text
/etc/authselect/custom/custom-profile/password-auth:auth   required pam_faillock.so preauth silent {include if "with-faillock"} /etc/authselect/custom/custom-profile/password-auth:auth   required pam_faillock.so authfail {include if "with-faillock"} /etc/authselect/custom/custom-profile/password-auth:account   required pam_faillock.so {include if "with-faillock"}
/etc/authselect/custom/custom-profile/system-auth:auth   required pam_faillock.so preauth silent {include if "with-faillock"} /etc/authselect/custom/custom-profile/system-auth:auth   required pam_faillock.so authfail {include if "with-faillock"} /etc/authselect/custom/custom-profile/system-auth:account   required pam_faillock.so  {include if "with-faillock"}
```

Note: The lines may not include {include if "with-faillock"}
- IF - the lines shown above are not returned, refer to the Recommendation "Ensure
active authselect profile includes pam modules" to update the authselect profile
template files to include the pam_faillock entries before continuing this remediation.
- IF - the lines include {include if "with-faillock"}, run the following command to
enable the authselect with-faillock feature and update the files in /etc/pam.d to
include pam_faillock.so:

```text
# authselect enable-feature with-faillock
```

- IF - any of the pam_faillock lines exist without {include if "with-faillock"},
run the following command to update the files in /etc/pam.d to include
pam_faillock.so:

```text
# authselect apply-changes
```

## 5.3.1.3 Ensure pam_pwquality module is enabled (Automated)

Level: L1

Review the authselect profile templates:
Run the following script to verify the pam_pwquality.so lines exist in the active profile
templates:

```text
#!/usr/bin/env bash
{
   l_module_name="pwquality"
   l_pam_profile="$(head -1 /etc/authselect/authselect.conf)"
   if grep -Pq -- '^custom\/' <<< "$l_pam_profile"; then
      l_pam_profile_path="/etc/authselect/$l_pam_profile"
   else
      l_pam_profile_path="/usr/share/authselect/default/$l_pam_profile"
   fi
   grep -P -- "\bpam_$l_module_name\.so\b" "$l_pam_profile_path"/{password,system}-auth
}
```

Example Output with a custom profile named "custom-profile":

```text
/etc/authselect/custom/custom-profile/password-auth:password   requisite pam_pwquality.so local_users_only {include if "with-pwquality"} /etc/authselect/custom/custom-profile/system-auth:password   requisite pam_pwquality.so local_users_only {include if "with-pwquality"}
```

Note: The lines may not include {include if "with-pwquality"}
- IF - the lines shown above are not returned, refer to the Recommendation "Ensure
active authselect profile includes pam modules" to update the authselect profile
template files to include the pam_pwquality entries before continuing this remediation.
- IF - any of the pam_pwquality lines include {include if "with-pwquality"}, run
the following command to enable the authselect with-pwquality feature and update
the files in /etc/pam.d to include `pam_pwquality:

```text
# authselect enable-feature with-pwquality
```

- IF - any of the pam_pwquality lines exist without {include if "with-pwquality"},
run the following command to update the files in /etc/pam.d to include
pam_pwquality.so:

```text
# authselect apply-changes
```

## 5.3.1.4 Ensure pam_pwhistory module is enabled (Automated)

Level: L1

Run the following script to verify the pam_pwhistory.so lines exist in the profile
templates:

```text
#!/usr/bin/env bash
{
   l_module_name="pwhistory"
   l_pam_profile="$(head -1 /etc/authselect/authselect.conf)"
   if grep -Pq -- '^custom\/' <<< "$l_pam_profile"; then
      l_pam_profile_path="/etc/authselect/$l_pam_profile"
   else
      l_pam_profile_path="/usr/share/authselect/default/$l_pam_profile"
   fi
   grep -P -- "\bpam_$l_module_name\.so\b" "$l_pam_profile_path"/{password,system}-auth
}
```

Example Output with a custom profile named "custom-profile":

```text
/etc/authselect/custom/custom-profile/password-auth:password   required pam_pwhistory.so use_authtok {include if "with-pwhistory"} /etc/authselect/custom/custom-profile/system-auth:password   required pam_pwhistory.so use_authtok {include if "with-pwhistory"}
```

Note: The lines may not include {include if "with-pwhistory"}
- IF - the lines shown above are not returned, refer to the Recommendation "Ensure
active authselect profile includes pam modules" to update the authselect profile
template files to include the pam_pwhistory entries before continuing this remediation.
- IF - the lines include {include if "with-pwhistory"}, run the following command
to enable the authselect with-pwhistory feature and update the files in /etc/pam.d to
include pam_faillock.so:

```text
# authselect enable-feature with-pwhistory
```

- IF - any of the pam_pwhistory lines exist without {include if "with-pwhistory"},
run the following command to update the files in /etc/pam.d to include
pam_pwhistory.so:

```text
# authselect apply-changes
```

## 5.3.1.5 Ensure pam_unix module is enabled (Automated)

Level: L1

Run the following script to verify the pam_unix.so lines exist in the profile templates:

```text
#!/usr/bin/env bash
{
   l_module_name="unix"
   l_pam_profile="$(head -1 /etc/authselect/authselect.conf)"
   if grep -Pq -- '^custom\/' <<< "$l_pam_profile"; then
      l_pam_profile_path="/etc/authselect/$l_pam_profile"
   else
      l_pam_profile_path="/usr/share/authselect/default/$l_pam_profile"
   fi
   grep -P -- "\bpam_$l_module_name\.so\b" "$l_pam_profile_path"/{password,system}-auth
}
```

Example Output with a custom profile named "custom-profile":

```text
/etc/authselect/custom/custom-profile/password-auth:auth   sufficient pam_unix.so {if not "without-nullok":nullok}
/etc/authselect/custom/custom-profile/password-auth:account   required pam_unix.so
/etc/authselect/custom/custom-profile/password-auth:password   sufficient pam_unix.so sha512 shadow {if not "without-nullok":nullok} use_authtok remember=5
/etc/authselect/custom/custom-profile/password-auth:session   required pam_unix.so
/etc/authselect/custom/custom-profile/system-auth:auth   sufficient pam_unix.so {if not "without-nullok":nullok}
/etc/authselect/custom/custom-profile/system-auth:account   required pam_unix.so
/etc/authselect/custom/custom-profile/system-auth:password   sufficient pam_unix.so sha512 shadow {if not "without-nullok":nullok} use_authtok /etc/authselect/custom/custom-profile/system-auth:session   required pam_unix.so
```

- IF - the lines shown above are not returned, refer to the Recommendation "Ensure
active authselect profile includes pam modules" to update the authselect profile
template files to include the pam_unix entries before continuing this remediation.
Note: Arguments following pam_unix.so may be different than the example output

## 5.3.2.1.1 Ensure password failed attempts lockout is configured (Automated)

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

## 5.3.2.1.2 Ensure password unlock time is configured (Automated)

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

## 5.3.2.1.3 Ensure password failed attempts lockout includes root account (Automated)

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

## 5.3.2.2.1 Ensure password number of changed characters is configured (Automated)

Level: L1

Create or modify a file ending in .conf in the /etc/security/pwquality.conf.d/
directory or the file /etc/security/pwquality.conf and add or modify the following
line to set difok to 2 or more. Ensure setting conforms to local site policy:

```text
difok = 2
```

Example:

```text
# sed -ri 's/^\s*difok\s*=/# &/' /etc/security/pwquality.conf
# printf '%s\n' "" "difok = 2" >> /etc/security/pwquality.conf.d/50-pwdifok.conf
```

Run the following script to remove setting difok on the pam_pwquality.so module in
the PAM files:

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

## 5.3.2.2.2 Ensure password length is configured (Automated)

Level: L1

Create or modify a file ending in .conf in the /etc/security/pwquality.conf.d/
directory or the file /etc/security/pwquality.conf and add or modify the following
line to set password length of 14 or more characters. Ensure that password length
conforms to local site policy:
Example:

```text
# sed -ri 's/^\s*minlen\s*=/# &/' /etc/security/pwquality.conf
# printf '%s\n' "" "minlen = 14" >> /etc/security/pwquality.conf.d/50-pwlength.conf
```

Run the following script to remove setting minlen on the pam_pwquality.so module in
the PAM files:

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

## 5.3.2.2.3 Ensure password complexity is configured (Manual)

Level: L1

Create or modify a file ending in .conf in the /etc/security/pwquality.conf.d/
directory or the file /etc/security/pwquality.conf and add or modify the following
line to set:
• minclass = 4
--AND/OR--
• dcredit = -_N_
• ucredit = -_N_
• ocredit = -_N_
• lcredit = -_N_
Example:

```text
# sed -ri 's/^\s*minclass\s*=/# &/' /etc/security/pwquality.conf
# printf '\n%s' "minclass = 4" >> /etc/security/pwquality.conf.d/50-pwcomplexity.conf
```

--AND/OR--

```text
# sed -ri 's/^\s*[dulo]credit\s*=/# &/' /etc/security/pwquality.conf
# printf '%s\n' "" "dcredit = -1" "ucredit = -1" "ocredit = -1" "lcredit = -1" > /etc/security/pwquality.conf.d/50-pwcomplexity.conf
```

Run the following script to remove setting minclass, dcredit, ucredit, lcredit, and
ocredit on the pam_pwquality.so module in the PAM files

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

## 5.3.2.2.4 Ensure password same consecutive characters is configured (Automated)

Level: L1

Create or modify a file ending in .conf in the /etc/security/pwquality.conf.d/
directory or the file /etc/security/pwquality.conf and add or modify the following
line to set maxrepeat to 3 or less and not 0. Ensure setting conforms to local site policy:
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

## 5.3.2.2.5 Ensure password maximum sequential characters is configured (Automated)

Level: L1

Create or modify a file ending in .conf in the /etc/security/pwquality.conf.d/
directory or the file /etc/security/pwquality.conf and add or modify the following
line to set maxsequence to 3 or less and not 0. Ensure setting conforms to local site
policy:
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

## 5.3.2.2.6 Ensure password dictionary check is enabled (Automated)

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

## 5.3.2.2.7 Ensure password quality is enforced for the root user (Automated)

Level: L1

Edit or add the following line in a *.conf file in /etc/security/pwquality.conf.d or
in /etc/security/pwquality.conf:
Example:

```text
# printf '%s\n' "" "enforce_for_root" >> /etc/security/pwquality.conf.d/50-pwroot.conf
```

## 5.3.2.3.1 Ensure password history remember is configured (Automated)

Level: L1

Edit or add the following line in /etc/security/pwhistory.conf:

```text
remember = 24
```

Run the following script to remove the remember argument from the pam_pwhistory.so
module in /etc/pam.d/system-auth and /etc/pam.d/password-auth:

```text
#!/usr/bin/env bash
{
   for l_pam_file in system-auth password-auth; do
     l_authselect_file="/etc/authselect/$(head -1 /etc/authselect/authselect.conf | grep 'custom/')/$l_pam_file"
     sed -ri 's/(^\s*password\s+(requisite|required|sufficient)\s+pam_pwhistory\.so.*)(\s+remember\s*=\s*\S+)(.*$)/\1\4/' "$l_authselect_file"
   done
   authselect apply-changes
}
```

## 5.3.2.3.2 Ensure password history is enforced for the root user (Automated)

Level: L1

Edit or add the following line in /etc/security/pwhistory.conf:

```text
enforce_for_root
```

## 5.3.2.3.3 Ensure pam_pwhistory includes use_authtok (Automated)

Level: L1

Run the following script to verify the active authselect profile includes use_authtok on
the password stack's pam_pwhistory.so module lines:

```text
#!/usr/bin/env bash
{
   l_pam_profile="$(head -1 /etc/authselect/authselect.conf)"
   if grep -Pq -- '^custom\/' <<< "$l_pam_profile"; then
      l_pam_profile_path="/etc/authselect/$l_pam_profile"
   else
      l_pam_profile_path="/usr/share/authselect/default/$l_pam_profile"
   fi
   grep -P --'^\h*password\h+(requisite|required|sufficient)\h+pam_pwhistory\.so\h+([^#\n\r]+\h+)?use_authtok\b' "$l_pam_profile_path"/{password,system}-auth
}
```

Example output:

```text
/etc/authselect/custom/custom-profile/password-auth:password   required pam_pwhistory.so use_authtok
/etc/authselect/custom/custom-profile/system-auth:password   required pam_pwhistory.so use_authtok
```

- IF - the output does not include use_authtok, run the following script:

```text
#!/usr/bin/env bash
{
   l_pam_profile="$(head -1 /etc/authselect/authselect.conf)"
   if grep -Pq -- '^custom\/' <<< "$l_pam_profile"; then
      l_pam_profile_path="/etc/authselect/$l_pam_profile"
   else
      l_pam_profile_path="/usr/share/authselect/default/$l_pam_profile"
   fi
   for l_authselect_file in "$l_pam_profile_path"/password-auth "$l_pam_profile_path"/system-auth; do
      if  grep -Pq '^\h*password\h+([^#\n\r]+)\h+pam_pwhistory\.so\h+([^#\n\r]+\h+)?use_authtok\b' "$l_authselect_file"; then
         echo "- \"use_authtok\" is already set"
      else
         echo "- \"use_authtok\" is not set. Updating template"
         sed -ri 's/(^\s*password\s+(requisite|required|sufficient)\s+pam_pwhistory\.so\s+.*)$/& use_authtok/g' "$l_authselect_file"
      fi
   done
}
```

Run the following command to update the password-auth and system-auth files in
/etc/pam.d to include the use_authtok argument on the password stack's
pam_pwhistory.so lines:

```text
# authselect apply-changes
```

## 5.3.2.4.1 Ensure pam_unix does not include nullok (Automated)

Level: L1

Run the following script to verify that the active authselect profile's system-auth and
password-auth files include {if not "without-nullok":nullok} - OR - don't
include the nullok option on the pam_unix.so module:

```text
{
   l_module_name="unix"
   l_profile_name="$(head -1 /etc/authselect/authselect.conf)"
   if [[ ! "$l_profile_name" =~ ^custom\/ ]]; then
      printf '%s\n' " - Follow Recommendation \"Ensure pam_unix module is enabled\"" \
      "    and then return to this Recommendation"
   else
      grep -P -- "\bpam_$l_module_name\.so\b" /etc/authselect/$l_profile_name/{password,system}-auth
   fi
}
```

Example output with a custom profile named "custom-profile":

```text
/etc/authselect/custom/custom-profile/password-auth:auth   sufficient pam_unix.so {if not "without-nullok":nullok}
/etc/authselect/custom/custom-profile/password-auth:account   required pam_unix.so
/etc/authselect/custom/custom-profile/password-auth:password   sufficient pam_unix.so sha512 shadow {if not "without-nullok":nullok} use_authtok /etc/authselect/custom/custom-profile/password-auth:session   required pam_unix.so
/etc/authselect/custom/custom-profile/system-auth:auth   sufficient pam_unix.so {if not "without-nullok":nullok}
/etc/authselect/custom/custom-profile/system-auth:account   required pam_unix.so
/etc/authselect/custom/custom-profile/system-auth:password   sufficient pam_unix.so sha512 shadow {if not "without-nullok":nullok} use_authtok /etc/authselect/custom/custom-profile/system-auth:session   required pam_unix.so
```

- IF - any line is returned with nullok that doesn't also include {if not "without-
nullok":nullok}, run the following script:

```text
#!/usr/bin/env bash
{
   for l_pam_file in system-auth password-auth; do
      l_file="/etc/authselect/$(head -1 /etc/authselect/authselect.conf | grep 'custom/')/$l_pam_file"
      sed -ri 's/(^\s*(auth|account|password|session)\s+(requisite|required|sufficient)\s+pam_unix\.so\s+.*)(nullok)(\s*.*)$/\1\2\4/g' $l_file
   done
}
```

- IF - any line is returned with {if not "without-nullok":nullok}, run the following
command to enable the authselect without-nullok feature:

```text
# authselect enable-feature without-nullok
```

Run the following command to update the files in /etc/pam.d to include pam_unix.so
without the nullok argument:

```text
# authselect apply-changes
```

## 5.3.2.4.2 Ensure pam_unix does not include remember (Automated)

Level: L1

Run the following script to verify the active authselect profile doesn't include the
remember argument on the pam_unix.so module lines:

```text
#!/usr/bin/env bash
{
   l_pam_profile="$(head -1 /etc/authselect/authselect.conf)"
   if grep -Pq -- '^custom\/' <<< "$l_pam_profile"; then
      l_pam_profile_path="/etc/authselect/$l_pam_profile"
   else
      l_pam_profile_path="/usr/share/authselect/default/$l_pam_profile"
   fi
   grep -P -- '^\h*password\h+([^#\n\r]+\h+)pam_unix\.so\b' "$l_pam_profile_path"/{password,system}-auth
}
```

Output should be similar to:

```text
/etc/authselect/custom/custom-profile/password-auth:password   sufficient pam_unix.so sha512 shadow {if not "without-nullok":nullok} use_authtok /etc/authselect/custom/custom-profile/system-auth:password   sufficient pam_unix.so sha512 shadow {if not "without-nullok":nullok} use_authtok
```

- IF - any line includes remember=, run the following script to remove the remember=
from the pam_unix.so lines in the active authselect profile password-auth and
system-auth` templates:

```text
#!/usr/bin/env bash
{
   l_pam_profile="$(head -1 /etc/authselect/authselect.conf)"
   if grep -Pq -- '^custom\/' <<< "$l_pam_profile"; then
      l_pam_profile_path="/etc/authselect/$l_pam_profile"
   else
      l_pam_profile_path="/usr/share/authselect/default/$l_pam_profile"
   fi
   for l_authselect_file in "$l_pam_profile_path"/password-auth "$l_pam_profile_path"/system-auth; do
      sed -ri 's/(^\s*password\s+(requisite|required|sufficient)\s+pam_unix\.so\s+.*)(remember=[1-9][0-9]*)(\s*.*)$/\1\4/g' "$l_authselect_file"
   done
}
```

Run the following command to update the password-auth and system-auth files
in/etc/pam.d to include pam_unix.so without the remember argument:

```text
# authselect apply-changes
```

## 5.3.2.4.3 Ensure pam_unix includes a strong password hashing algorithm (Automated)

Level: L1

Note:
• It is highly recommended that the chosen hashing algorithm is consistent across
/etc/libuser.conf, /etc/login.defs, /etc/pam.d/password-auth, and
/etc/pam.d/system-auth.
• This only effects local users and passwords created after updating the files to
use sha512 or yescrypt. If it is determined that the password algorithm being
used is not sha512 or yescrypt, once it is changed, it is recommended that all
user ID's be immediately expired and forced to change their passwords on next
login.
Run the following script to verify the active authselect profile includes a strong password
hashing algorithm on the password stack's pam_unix.so module lines:

```text
#!/usr/bin/env bash
{
   l_pam_profile="$(head -1 /etc/authselect/authselect.conf)"
   if grep -Pq -- '^custom\/' <<< "$l_pam_profile"; then
      l_pam_profile_path="/etc/authselect/$l_pam_profile"
   else
      l_pam_profile_path="/usr/share/authselect/default/$l_pam_profile"
   fi
   grep -P --'^\h*password\h+(requisite|required|sufficient)\h+pam_unix\.so\h+([^#\n\r]+\h+)?(sha512|yescrypt)\b' "$l_pam_profile_path"/{password,system}-auth
}
```

Example output:

```text
/etc/authselect/custom/custom-profile/password-auth:password   sufficient pam_unix.so sha512 shadow {if not "without-nullok":nullok} use_authtok /etc/authselect/custom/custom-profile/system-auth:password   sufficient pam_unix.so sha512 shadow {if not "without-nullok":nullok} use_authtok
```

- IF - the output does not include either sha512 - OR - yescrypt, or includes a different
hashing algorithm, run the following script:

```text
#!/usr/bin/env bash
{
   l_pam_profile="$(head -1 /etc/authselect/authselect.conf)"
   if grep -Pq -- '^custom\/' <<< "$l_pam_profile"; then
      l_pam_profile_path="/etc/authselect/$l_pam_profile"
   else
      l_pam_profile_path="/usr/share/authselect/default/$l_pam_profile"
   fi
   for l_authselect_file in "$l_pam_profile_path"/password-auth "$l_pam_profile_path"/system-auth; do
      if grep -Pq '^\h*password\h+()\h+pam_unix\.so\h+([^#\n\r]+\h+)?(sha512|yescrypt)\b' "$l_authselect_file"; then
         echo "- A strong password hashing algorithm is correctly set"
      elif grep -Pq '^\h*password\h+()\h+pam_unix\.so\h+([^#\n\r]+\h+)?(md5|bigcrypt|sha256|blowfish)\b' "$l_authselect_file"; then
         echo "- A weak password hashing algorithm is set, updating to \"sha512\""
         sed -ri 's/(^\s*password\s+(requisite|required|sufficient)\s+pam_unix\.so\s+.*)(md5|bigcrypt|sha256|blowfish)(\s*.*)$/\1\4 sha512/g' "$l_authselect_file"
      else
         echo "No password hashing algorithm is set, updating to \"sha512\""
         sed -ri 's/(^\s*password\s+(requisite|required|sufficient)\s+pam_unix\.so\s+.*)$/& sha512/g' "$l_authselect_file"
      fi
   done
}
```

Run the following command to update the password-auth and system-auth files in
/etc/pam.d to include pam_unix.so with a strong password hashing algorithm
argument:

```text
# authselect apply-changes
```

## 5.3.2.4.4 Ensure pam_unix includes use_authtok (Automated)

Level: L1

Run the following script to verify the active authselect profile includes use_authtok on
the password stack's pam_unix.so module lines:

```text
#!/usr/bin/env bash
{
   l_pam_profile="$(head -1 /etc/authselect/authselect.conf)"
   if grep -Pq -- '^custom\/' <<< "$l_pam_profile"; then
      l_pam_profile_path="/etc/authselect/$l_pam_profile"
   else
      l_pam_profile_path="/usr/share/authselect/default/$l_pam_profile"
   fi
   grep -P --'^\h*password\h+(requisite|required|sufficient)\h+pam_unix\.so\h+([^#\n\r]+\h+)?use_authtok\b' "$l_pam_profile_path"/{password,system}-auth
}
```

Example output:

```text
/etc/authselect/custom/custom-profile/password-auth:password   sufficient pam_unix.so sha512 shadow {if not "without-nullok":nullok} use_authtok /etc/authselect/custom/custom-profile/system-auth:password   sufficient pam_unix.so sha512 shadow {if not "without-nullok":nullok} use_authtok
```

- IF - the output does not include use_authtok, run the following script:

```text
#!/usr/bin/env bash
{
   l_pam_profile="$(head -1 /etc/authselect/authselect.conf)"
   if grep -Pq -- '^custom\/' <<< "$l_pam_profile"; then
      l_pam_profile_path="/etc/authselect/$l_pam_profile"
   else
      l_pam_profile_path="/usr/share/authselect/default/$l_pam_profile"
   fi
   for l_authselect_file in "$l_pam_profile_path"/password-auth "$l_pam_profile_path"/system-auth; do
      if  grep -Pq '^\h*password\h+([^#\n\r]+)\h+pam_unix\.so\h+([^#\n\r]+\h+)?use_authtok\b' "$l_authselect_file"; then
         echo "- \"use_authtok\" is already set"
      else
         echo "- \"use_authtok\" is not set. Updating template"
         sed -ri 's/(^\s*password\s+(requisite|required|sufficient)\s+pam_unix\.so\s+.*)$/& use_authtok/g' "$l_authselect_file"
      fi
   done
}
```

Run the following command to update the password-auth and system-auth files in
/etc/pam.d to include the use_authtok argument on the password stack's
pam_unix.so lines:

```text
# authselect apply-changes
```

## 5.4.1.1 Ensure password expiration is configured (Automated)

Level: L1

Set the PASS_MAX_DAYS parameter to conform to site policy in /etc/login.defs :

```text
PASS_MAX_DAYS 365
```

Modify user parameters for all users with a password set to match:

```text
# chage --maxdays 365 <user>
```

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

Edit /root/.bash_profile and /root/.bashrc and either:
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

## 6.1.1 Ensure AIDE is installed (Automated)

Level: L1

Run the following command to install aide:

```text
# dnf install aide
```

Configure aide as appropriate for your environment. Consult the aide documentation
for options.
Initialize aide:
Run the following commands:

```text
# aide --init
# mv /var/lib/aide/aide.db.new.gz /var/lib/aide/aide.db.gz
```

## 6.1.2 Ensure filesystem integrity is regularly checked (Automated)

Level: L1

- IF - cron will be used to schedule and run aide check
Run the following command:

```text
# crontab -u root -e
```

Add the following line to the crontab:

```text
0 5 * * * /usr/sbin/aide --check
```

- OR -
- IF - aidecheck.service and aidecheck.timer will be used to schedule and run aide
check:
Create or edit the file /etc/systemd/system/aidecheck.service and add the
following lines:

```text
[Unit]
Description=Aide Check
[Service]
Type=simple
ExecStart=/usr/sbin/aide --check
[Install]
WantedBy=multi-user.target
```

Create or edit the file /etc/systemd/system/aidecheck.timer and add the following
lines:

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

## 6.1.3 Ensure cryptographic mechanisms are used to protect the integrity of audit tools (Automated)

Level: L1

Run the following command to determine the absolute path to the non-symlinked
version on the audit tools:

```text
# readlink -f /sbin
```

The output will be either /usr/sbin - OR - /sbin. Ensure the correct path is used.
Edit /etc/aide.conf and add or update the following selection lines replacing \<PATH\>
with the correct path returned in the command above:

```text
# Audit Tools
<PATH>/auditctl p+i+n+u+g+s+b+acl+xattrs+sha512
<PATH>/auditd p+i+n+u+g+s+b+acl+xattrs+sha512
<PATH>/ausearch p+i+n+u+g+s+b+acl+xattrs+sha512
<PATH>/aureport p+i+n+u+g+s+b+acl+xattrs+sha512
<PATH>/autrace p+i+n+u+g+s+b+acl+xattrs+sha512
<PATH>/augenrules p+i+n+u+g+s+b+acl+xattrs+sha512
```

Example

```text
# printf '\n%s' "# Audit Tools" "$(readlink -f /sbin/auditctl) p+i+n+u+g+s+b+acl+xattrs+sha512" "$(readlink -f /sbin/auditd) p+i+n+u+g+s+b+acl+xattrs+sha512" "$(readlink -f /sbin/ausearch) p+i+n+u+g+s+b+acl+xattrs+sha512" "$(readlink -f /sbin/aureport) p+i+n+u+g+s+b+acl+xattrs+sha512" "$(readlink -f /sbin/autrace) p+i+n+u+g+s+b+acl+xattrs+sha512" "$(readlink -f /sbin/augenrules) p+i+n+u+g+s+b+acl+xattrs+sha512" >> /etc/aide.conf
```

Note: - IF - /etc/aide.conf includes a @@x_include statement:
Example:

```text
@@x_include /etc/aide.conf.d ^[a-zA-Z0-9_-]+$
```

• @@x_include FILE
• @@x_include DIRECTORY REGEX
o @x_include is identical to @@include, except that if a config file is
executable it is run and the output is used as config.
o If the executable file exits with status greater than zero or writes to stderr
aide stops with an error.
o For security reasons DIRECTORY and each executable config file must
be owned by the current user and must not be group or world-writable.

## 6.2.1.1 Ensure journald service is active (Automated)

Level: L1

Run the following commands to unmask, enable, and start systemd-
journald.service

```text
# systemctl unmask systemd-journald.service
# systemctl --now enable systemd-journald.service
```

## 6.2.1.2 Ensure journald log file access is configured (Manual)

Level: L1

If the default configuration is not appropriate for the site specific requirements, copy
/usr/lib/tmpfiles.d/systemd.conf to /etc/tmpfiles.d/systemd.conf and
modify as required. Requirements is either 0640 or site policy if that is less restrictive.

## 6.2.1.3 Ensure journald log file rotation is configured (Manual)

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

## 6.2.1.4 Ensure only one logging system is in use (Automated)

Level: L1

1. Determine whether to use journald - OR - rsyslog depending on site needs
2. Configure systemd-jounald.service
3. Configure only ONE either journald - OR - rsyslog and complete the
recommendations in that subsection
4. Return to this recommendation to ensure only one logging system is in use
6.2.2 Configure journald
Included in the systemd suite is a journaling service called systemd-journald.service for
the collection and storage of logging data. It creates and maintains structured, indexed
journals based on logging information that is received from a variety of sources such as:
Classic RFC3164 BSD syslog via the /dev/log socket STDOUT/STDERR of programs
via StandardOutput=journal + StandardError=journal in service files (both of which are
default settings) Kernel log messages via the /dev/kmsg device node Audit records via
the kernel’s audit subsystem Structured log messages via journald’s native protocol Any
changes made to the systemd-journald configuration will require a re-start of systemd-
journald
Note:
- IF - rsyslog will be used for remote logging on the system this subsection can be
skipped
6.2.2.1 Configure systemd-journal-remote
The systemd-journal-remote package includes systemd-journal-upload.
systemd-journal-upload will upload journal entries to the URL specified with --url=.
This program reads journal entries from one or more journal files, similarly to journalctl.
systemd-journal-upload transfers the raw content of journal file and uses HTTP as a
transport protocol.
systemd-journal-upload.service is a system service that uses systemd-journal-
upload to upload journal entries to a server. It uses the configuration in journal-
upload.conf.
Note: - IF - rsyslog is in use this subsection can be skipped.

## 6.2.2.1.1 Ensure systemd-journal-remote is installed (Automated)

Level: L1

Run the following command to install systemd-journal-remote:

```text
# dnf install systemd-journal-remote
```

## 6.2.2.1.2 Ensure systemd-journal-upload authentication is configured (Manual)

Level: L1

Edit the /etc/systemd/journal-upload.conf file or a file in
/etc/systemd/journal-upload.conf.d ending in .conf and ensure the following
lines are set in the [Upload] section per your environment:

```text
[Upload]
URL=192.168.50.42
ServerKeyFile=/etc/ssl/private/journal-upload.pem ServerCertificateFile=/etc/ssl/certs/journal-upload.pem TrustedCertificateFile=/etc/ssl/ca/trusted.pem
```

Example script:

```text
#!/usr/bin/env bash
{
   [ ! -d "/etc/systemd/journal-upload.conf.d" ] && \
   mkdir -p /etc/systemd/journal-upload.conf.d
   printf '%s\n' "" "[Upload]" "URL=192.168.50.42" \
   "ServerKeyFile=/etc/ssl/private/journal-upload.pem" \
   "ServerCertificateFile=/etc/ssl/certs/journal-upload.pem" \
   "TrustedCertificateFile=/etc/ssl/ca/trusted.pem" \
   >> /etc/systemd/journal-upload.conf.d/60-journal-upload.conf
}
```

Restart the service:

```text
# systemctl reload-or-restart systemd-journal-upload
```

## 6.2.2.1.3 Ensure systemd-journal-upload is enabled and active (Automated)

Level: L1

Run the following commands to unmask, enable and start systemd-journal-upload:

```text
# systemctl unmask systemd-journal-upload.service
# systemctl --now enable systemd-journal-upload.service
```

## 6.2.2.1.4 Ensure systemd-journal-remote service is not in use (Automated)

Level: L1

Run the following commands to stop and mask systemd-journal-remote.socket and
systemd-journal-remote.service:

```text
# systemctl stop systemd-journal-remote.socket systemd-journal-remote.service
# systemctl mask systemd-journal-remote.socket systemd-journal-remote.service
```

## 6.2.2.2 Ensure journald ForwardToSyslog is disabled (Automated)

Level: L1

- IF - rsyslog is the preferred method for capturing logs, this section and
Recommendation should be skipped and the "Configure rsyslog" section followed.
- IF - journald is the preferred method for capturing logs:
Set the following parameter in the [Journal] section in
/etc/systemd/journald.conf or a file in /etc/systemd/journald.conf.d/ ending
in .conf:

```text
ForwardToSyslog=no
```

Example:

```text
#!/usr/bin/env bash
{
   [ ! -d /etc/systemd/journald.conf.d/ ] && mkdir -p /etc/systemd/journald.conf.d/
   if grep -Psq -- '^\h*\[Journal\]' /etc/systemd/journald.conf.d/60-journald.conf; then
      printf '%s\n' "" "ForwardToSyslog=no" >> /etc/systemd/journald.conf.d/60-journald.conf
   else
      printf '%s\n' "" "[Journal]" "ForwardToSyslog=no" >> /etc/systemd/journald.conf.d/60-journald.conf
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

## 6.2.2.3 Ensure journald Compress is configured (Automated)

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

## 6.2.2.4 Ensure journald Storage is configured (Automated)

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

## 6.2.3.1 Ensure rsyslog is installed (Automated)

Level: L1

Run the following command to install rsyslog:

```text
# dnf install rsyslog
```

## 6.2.3.2 Ensure rsyslog service is enabled and active (Automated)

Level: L1

- IF - rsyslog is being used for logging on the system:
Run the following commands to unmask, enable, and start rsyslog.service:

```text
# systemctl unmask rsyslog.service
# systemctl enable rsyslog.service
# systemctl start rsyslog.service
```

## 6.2.3.3 Ensure journald is configured to send logs to rsyslog (Automated)

Level: L1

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
      printf '%s\n' "" "ForwardToSyslog=yes" >> /etc/systemd/journald.conf.d/60-journald.conf
   else
      printf '%s\n' "" "[Journal]" "ForwardToSyslog=yes" >> /etc/systemd/journald.conf.d/60-journald.conf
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
Restart systemd-journald.service:

```text
# systemctl reload-or-restart systemd-journald.service
```

## 6.2.3.4 Ensure rsyslog log file creation mode is configured (Automated)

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

## 6.2.3.5 Ensure rsyslog logging is configured (Manual)

Level: L1

Edit the following lines in the /etc/rsyslog.conf and /etc/rsyslog.d/*.conf files
as appropriate for your environment.
Note: The below configuration is shown for example purposes only. Due care should be
given to how the organization wishes to store log data.

```text
*.emerg                                  :omusrmsg:*
auth,authpriv.*                          /var/log/secure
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

## 6.2.3.6 Ensure rsyslog is configured to send logs to a remote log host (Manual)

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

## 6.2.3.7 Ensure rsyslog is not configured to receive logs from a remote client (Automated)

Level: L1

Should there be any active log server configuration found in the auditing section, modify
those files and remove the specific lines highlighted by the audit. Verify none of the
following entries are present in any of /etc/rsyslog.conf or
/etc/rsyslog.d/*.conf.
advanced format

```text
module(load="imtcp")
input(type="imtcp" port="514")
```

deprecated legacy format

```text
$ModLoad imtcp
$InputTCPServerRun
```

Restart the service:

```text
# systemctl restart rsyslog
```

## 6.2.3.8 Ensure rsyslog logrotate is configured (Manual)

Level: L1

Edit /etc/logrotate.conf and /etc/logrotate.d/* to ensure logs are rotated
according to site policy.
Example logrotate configuration that specifies log files be rotated weekly, keep 4
backlogs, compress old log files, ignores missing and empty log files, postrotate to
reload rsyslog service after logs are rotated

```text
/var/log/rsyslog/*.log {
    weekly
    rotate 4
    compress
    missingok
    notifempty
    postrotate
            /usr/bin/systemctl reload rsyslog.service >/dev/null || true
   endscript
}
```

## 6.2.4.1 Ensure access to all logfiles has been configured (Automated)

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
         a_out2+=("   o Mode: \"$l_mode\" should be \"$maxperm\" or more restrictive" "     x Removing excess permissions")
         chmod "$l_rperms" "$l_fname"
      fi
      if [[ ! "$l_user" =~ $l_auser ]]; then
         a_out2+=("   o Owned by: \"$l_user\" and should be owned by \"${l_auser//|/ or }\"" "     x Changing ownership to: \"$l_fix_account\"")
         chown "$l_fix_account" "$l_fname"
      fi
      if [[ ! "$l_group" =~ $l_agroup ]]; then
         a_out2+=("   o Group owned by: \"$l_group\" and should be group owned by \"${l_agroup//|/ or }\"" "     x Changing group ownership to: \"$l_fix_account\"")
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
                  file_test_fix ;;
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
      a_output+=("  - All files in \"/var/log/\" have appropriate permissions and ownership")
      printf '\n%s' "- All files in \"/var/log/\" have appropriate permissions and ownership" "  o No changes required" ""
   else
      printf '\n%s' "${a_output2[@]}" ""
   fi
}
```

Note: You may also need to change the configuration for your logging software or
services for any logs that had incorrect permissions.
If there are services that log to other locations, ensure that those log files have the
appropriate access configured.

## 6.3.1.1 Ensure auditd packages are installed (Automated)

Level: L2

Run the following command to install audit and audit-libs:

```text
# dnf install audit audit-libs
```

## 6.3.1.2 Ensure auditing for processes that start prior to auditd is enabled (Automated)

Level: L2

Run the following command to update the grub2 configuration with audit=1:

```text
# grubby --update-kernel ALL --args 'audit=1'
```

Edit /etc/default/grub and add audit=1 to the GRUB_CMDLINE_LINUX= line between
the opening and closing double quotes:
Example:

```text
GRUB_CMDLINE_LINUX="quiet audit=1"
```

Note: Other parameters may also be listed

## 6.3.1.3 Ensure audit_backlog_limit is configured (Automated)

Level: L2

Run the following command to add audit_backlog_limit=\<BACKLOG SIZE\> to
GRUB_CMDLINE_LINUX:

```text
# grubby --update-kernel ALL --args 'audit_backlog_limit=<BACKLOG SIZE>'
```

Example:

```text
# grubby --update-kernel ALL --args 'audit_backlog_limit=8192'
```

Edit /etc/default/grub and add audit_backlog_limit=\<BACKLOG SIZE\> to the
GRUB_CMDLINE_LINUX= line between the opening and closing double quotes:
Example:

```text
GRUB_CMDLINE_LINUX="quiet audit_backlog_limit=8192"
```

Note: Other parameters may also be listed

## 6.3.1.4 Ensure auditd service is enabled and active (Automated)

Level: L2

Run the following commands to unmask, enable and start auditd:

```text
# systemctl unmask auditd
# systemctl enable auditd
# systemctl start auditd
```

## 6.3.2.1 Ensure audit log storage size is configured (Automated)

Level: L2

Set the following parameter in /etc/audit/auditd.conf in accordance with site
policy:

```text
max_log_file = <MB>
```

## 6.3.2.2 Ensure audit logs are not automatically deleted (Automated)

Level: L2

Set the following parameter in /etc/audit/auditd.conf:

```text
max_log_file_action = keep_logs
```

## 6.3.2.3 Ensure system is disabled when audit logs are full (Automated)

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

## 6.3.2.4 Ensure system warns when audit logs are low on space (Automated)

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

## 6.3.3.1 Ensure modification of the /etc/sudoers file is collected (Automated)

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
-a always,exit -F arch=b64 -S all -F path=/etc/sudoers -F perm=wa -F key=scope
-a always,exit -F arch=b64 -S all -F dir=/etc/sudoers.d -F perm=wa -F key=scope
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

## 6.3.3.2 Ensure actions as another user are always logged (Automated)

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
-a always,exit -F arch=b64 -C euid!=uid -F auid!=unset -S execve -k user_emulation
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

## 6.3.3.3 Ensure events that modify the sudo log file are collected (Automated)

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
-a always,exit -F arch=b64 -S all -F path=/var/log/sudo.log -F perm=wa -F key=sudo_log_file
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

## 6.3.3.4 Ensure events that modify date and time information are collected (Automated)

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
-a always,exit -F arch=b64 -S all -F path=/etc/localtime -F perm=wa -F key=time-change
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

## 6.3.3.5 Ensure events that modify sethostname and setdomainname are collected (Automated)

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

## 6.3.3.6 Ensure events that modify /etc/issue and /etc/issue.net are collected (Automated)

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
-a always,exit -F arch=b64 -S all -F path=/etc/issue -F perm=wa -F key=system-locale
-a always,exit -F arch=b64 -S all -F path=/etc/issue.net -F perm=wa -F key=system-locale
" >> /etc/audit/rules.d/50-etc_issue_system_locale.rules
```

2. Merge and load the rules into active configuration:

```text
# augenrules --load
```

3. Check if reboot is required:

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.3.3.7 Ensure events that modify /etc/hosts and /etc/hostname are collected (Automated)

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
-a always,exit -F arch=b64 -S all -F path=/etc/hosts -F perm=wa -F key=system-locale
-a always,exit -F arch=b64 -S all -F path=/etc/hostname -F perm=wa -F key=system-locale
" >> /etc/audit/rules.d/50-etc_host_system_locale.rules
```

2. Merge and load the rules into active configuration:

```text
# augenrules --load
```

3. Check if reboot is required:

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.3.3.8 Ensure events that modify /etc/sysconfig/network and /etc/NetworkManager/system-connections/ are collected (Automated)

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
-a always,exit -F arch=b64 -S all -F path=/etc/sysconfig/network -F perm=wa -F key=system-locale
-a always,exit -F arch=b64 -S all -F dir=/etc/NetworkManager/system-connections/ -F perm=wa -F key=system-locale
" >> /etc/audit/rules.d/50-etc_sysconfig_system_locale.rules
```

2. Merge and load the rules into active configuration:

```text
# augenrules --load
```

3. Check if reboot is required:

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.3.3.9 Ensure events that modify /etc/NetworkManager directory are collected (Automated)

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
-a always,exit -F arch=b64 -S all -F dir=/etc/NetworkManager/ -F perm=wa -F key=system-locale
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

## 6.3.3.10 Ensure use of privileged commands are collected (Automated)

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

## 6.3.3.11 Ensure unsuccessful file access attempts are collected (Automated)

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

## 6.3.3.12 Ensure events that modify /etc/group information are collected (Automated)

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
-a always,exit -F arch=b64 -S all -F path=/etc/group -F perm=wa -F key=identity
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

## 6.3.3.13 Ensure events that modify /etc/passwd information are collected (Automated)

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
-a always,exit -F arch=b64 -S all -F path=/etc/passwd -F perm=wa -F key=identity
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

## 6.3.3.14 Ensure events that modify /etc/shadow and /etc/gshadow are collected (Automated)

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
-a always,exit -F arch=b64 -S all -F path=/etc/gshadow -F perm=wa -F key=identity
-a always,exit -F arch=b64 -S all -F path=/etc/shadow -F perm=wa -F key=identity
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

## 6.3.3.15 Ensure events that modify /etc/security/opasswd are collected (Automated)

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
-a always,exit -F arch=b64 -S all -F path=/etc/security/opasswd -F perm=wa -F key=identity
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

## 6.3.3.16 Ensure events that modify /etc/nsswitch.conf file are collected (Automated)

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
-a always,exit -F arch=b64 -S all -F path=/etc/nsswitch.conf -F perm=wa -F key=identity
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

## 6.3.3.17 Ensure events that modify /etc/pam.conf and /etc/pam.d/ information are collected (Automated)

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
-a always,exit -F arch=b64 -S all -F path=/etc/pam.conf -F perm=wa -F key=identity
-a always,exit -F arch=b64 -S all -F dir=/etc/pam.d -F perm=wa -F key=identity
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

## 6.3.3.18 Ensure discretionary access control permission modification events chmod,fchmod,fchmodat,fchmodat2 are collected (Automated)

Level: L2

Note: The -w option is deprecated and the rule should be updated in accordance with
the Remediation Procedure.
1. Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor discretionary access control
permission modification events.
Example:

```text
# printf "
-a always,exit -F arch=b64 -S chmod,fchmod,fchmodat,fchmodat2 -F auid>=1000 -F auid!=unset -F key=perm_mod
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

## 6.3.3.19 Ensure discretionary access control permission modification events chown,fchown,lchown,fchownat are collected (Automated)

Level: L2

Note: The -w option is deprecated and the rule should be updated in accordance with
the Remediation Procedure.
1. Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor discretionary access control
permission modification events.
Example:

```text
# printf "
-a always,exit -F arch=b64 -S chown,fchown,lchown,fchownat -F auid>=1000 -F auid!=unset -F key=perm_mod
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

## 6.3.3.20 Ensure discretionary access control permission modification events setxattr,lsetxattr,fsetxattr,removexattr,lremovexattr,fremovexattr collected (Automated)

Level: L2

Note: The -w option is deprecated and the rule should be updated in accordance with
the Remediation Procedure.
1. Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor discretionary access control
permission modification events.
Example:

```text
# printf "
-a always,exit -F arch=b64 -S setxattr,lsetxattr,fsetxattr,removexattr,lremovexattr,fremovexattr -F
auid>=1000 -F auid!=unset -F key=perm_mod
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

## 6.3.3.21 Ensure successful file system mounts are collected (Automated)

Level: L2

Note:
• The -w option is deprecated and the rule should be updated in accordance with
the Remediation Procedure.
• For best performance, the arch field should be supplied in the rule. The
individual permissions will cause the selection of specific system calls that use
that kind of access. Not supplying the arch will cause the selection of all system
calls which will affect performance as all system calls will be evaluated.
1.Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor successful file system mounts.
Example:

```text
# printf "
-a always,exit -F arch=b64 -S mount -F auid>=1000 -F auid!=unset -k mounts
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

## 6.3.3.22 Ensure session initiation information is collected (Automated)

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
-a always,exit -F arch=b64 -S all -F path=/var/run/utmp -F perm=wa -F key=session
-a always,exit -F arch=b64 -S all -F path=/var/log/wtmp -F perm=wa -F key=session
-a always,exit -F arch=b64 -S all -F path=/var/log/btmp -F perm=wa -F key=session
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

## 6.3.3.23 Ensure login and logout events are collected (Automated)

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
-a always,exit -F arch=b64 -S all -F path=/var/log/lastlog -F perm=wa -F key=logins
-a always,exit -F arch=b64 -S all -F path=/var/run/faillock -F perm=wa -F key=logins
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

## 6.3.3.24 Ensure unlink file deletion events by users are collected (Automated)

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
-a always,exit -F arch=b64 -S unlink,unlinkat -F auid>=1000 -F auid!=unset -F key=delete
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

## 6.3.3.25 Ensure rename file deletion events by users are collected (Automated)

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
-a always,exit -F arch=b64 -S rename,renameat,renameat2 -F auid>=1000 -F auid!=unset -F key=delete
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

## 6.3.3.26 Ensure events that modify the system's Mandatory Access Controls are collected (Automated)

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
-a always,exit -F arch=b64 -S all -F path=/etc/selinux -F perm=wa -F key=MAC-policy
-a always,exit -F arch=b64 -S all -F path=/usr/share/selinux -F perm=wa -F key=MAC-policy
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

## 6.3.3.27 Ensure successful and unsuccessful attempts to use the chcon command are collected (Automated)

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
-a always,exit -F arch=b64 -S all -F path=/usr/bin/chcon -F perm=x -F
auid>=1000 -F auid!=unset -k perm_chng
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

## 6.3.3.28 Ensure successful and unsuccessful attempts to use the setfacl command are collected (Automated)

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
-a always,exit -F arch=b64 -S all -F path=/usr/bin/setfacl -F perm=x -F
auid>=1000 -F auid!=unset -k perm_chng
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

## 6.3.3.29 Ensure successful and unsuccessful attempts to use the chacl command are collected (Automated)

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
-a always,exit -F arch=b64 -S all -F path=/usr/bin/chacl -F perm=x -F
auid>=1000 -F auid!=unset -k perm_chng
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

## 6.3.3.30 Ensure successful and unsuccessful attempts to use the usermod command are collected (Automated)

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
-a always,exit -F arch=b64 -S all -F path=/usr/sbin/usermod -F perm=x -F
auid>=1000 -F auid!=unset -k usermod
" >> /etc/audit/rules.d/50-usermod.rules unset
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

## 6.3.3.31 Ensure kernel module loading unloading and modification is collected (Automated)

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
-a always,exit -F arch=b64 -S all -F path=/usr/bin/kmod -F perm=x -F
auid>=1000 -F auid!=unset -k kernel_modules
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

## 6.3.3.32 Ensure kernel "init_module" and "finit_module" loading unloading and modification is collected (Automated)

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

## 6.3.3.33 Ensure kernel "delete_module" loading unloading and modification is collected (Automated)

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
-a always,exit -F arch=b64 -S delete_module -F auid>=1000 -F auid!=unset -k kernel_modules
" >> /etc/audit/rules.d/50-kernel_modules.rules
```

Note: The auid\>= value should be set to the same value as UID_MIN value in
/etc/login.defs.
2.Merge and load the rules into active configuration:

```text
# augenrules --load
```

3. Check if reboot is required:

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.3.3.34 Ensure kernel query_module loading unloading and modification is collected (Automated)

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
-a always,exit -F arch=b64 -S query_module -F auid>=1000 -F auid!=unset -k kernel_modules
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

## 6.3.3.35 Ensure the audit configuration is loaded regardless of errors (Automated)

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

## 6.3.3.36 Ensure the audit configuration is immutable (Automated)

Level: L2

Edit or create the file /etc/audit/rules.d/99-finalize.rules and add the line -e
2 at the end of the file:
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

## 6.3.3.37 Ensure the running and on disk configuration is the same (Manual)

Level: L2

If the rules are not aligned across all three () areas, run the following command to
merge and load all rules:

```text
# augenrules --load
```

Check if reboot is required.

```text
if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then echo "Reboot required to load rules"; fi
```

## 6.3.4.1 Ensure the audit log file directory mode is configured (Automated)

Level: L2

Run the following command to configure the audit log directory to have a mode of
"0750" or less permissive:

```text
# chmod g-w,o-rwx "$(dirname "$(awk -F= '/^\s*log_file\s*/{print $2}' /etc/audit/auditd.conf | xargs)")"
```

## 6.3.4.2 Ensure audit log files mode is configured (Automated)

Level: L2

Run the following command to remove more permissive mode than 0640 from audit log
files:

```text
# [ -f /etc/audit/auditd.conf ] && find "$(dirname $(awk -F "=" '/^\s*log_file/ {print $2}' /etc/audit/auditd.conf | xargs))" -type f -perm /0137 -exec chmod u-x,g-wx,o-rwx {} +
```

## 6.3.4.3 Ensure audit log files owner is configured (Automated)

Level: L2

Run the following command to configure the audit log files to be owned by the root
user:

```text
# [ -f /etc/audit/auditd.conf ] && find "$(dirname $(awk -F "=" '/^\s*log_file/ {print $2}' /etc/audit/auditd.conf | xargs))" -type f ! -user root -exec chown root {} +
```

## 6.3.4.4 Ensure audit log files group owner is configured (Automated)

Level: L2

Run the following command to configure the audit log files to be owned by adm group:

```text
# find $(dirname $(awk -F"=" '/^\s*log_file\s*=\s*/ {print $2}' /etc/audit/auditd.conf | xargs)) -type f \( ! -group adm -a ! -group root \) -exec chgrp adm {} +
```

Run the following command to configure the audit log files to be owned by the adm
group:

```text
# chgrp adm /var/log/audit/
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

## 6.3.4.5 Ensure audit configuration files mode is configured (Automated)

Level: L2

Run the following command to remove more permissive mode than 0640 from the audit
configuration files:

```text
# find /etc/audit/ -type f \( -name '*.conf' -o -name '*.rules' \) -exec chmod u-x,g-wx,o-rwx {} +
```

## 6.3.4.6 Ensure audit configuration files owner is configured (Automated)

Level: L2

Run the following command to change ownership to root user:

```text
# find /etc/audit/ -type f \( -name '*.conf' -o -name '*.rules' \) ! -user root -exec chown root {} +
```

## 6.3.4.7 Ensure audit configuration files group owner is configured (Automated)

Level: L2

Run the following command to change group to root:

```text
# find /etc/audit/ -type f \( -name '*.conf' -o -name '*.rules' \) ! -group root -exec chgrp root {} +
```

## 6.3.4.8 Ensure audit tools mode is configured (Automated)

Level: L2

Run the following command to remove more permissive mode from the audit tools:

```text
# chmod go-w /sbin/auditctl /sbin/aureport /sbin/ausearch /sbin/autrace /sbin/auditd /sbin/augenrules
```

## 6.3.4.9 Ensure audit tools owner is configured (Automated)

Level: L2

Run the following command to change the owner of the audit tools to the root user:

```text
# chown root /sbin/auditctl /sbin/aureport /sbin/ausearch /sbin/autrace /sbin/auditd /sbin/augenrules
```

## 6.3.4.10 Ensure audit tools group owner is configured (Automated)

Level: L2

Run the following command to change group ownership to the group root:

```text
# chgrp root /sbin/auditctl /sbin/aureport /sbin/ausearch /sbin/autrace /sbin/auditd /sbin/augenrules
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
   while IFS= read -r l_mount; do
      while IFS= read -r -d $'\0' l_file; do
         if [ -e "$l_file" ]; then
            l_mode="$(stat -Lc '%#a' "$l_file")"
            if [ -f "$l_file" ]; then # Remove excess permissions from WW files
               echo -e " - File: \"$l_file\" is mode: \"$l_mode\"\n  -removing write permission on \"$l_file\" from \"other\""
               chmod o-w "$l_file"
            fi
            if [ -d "$l_file" ]; then # Add sticky bit
               if [ ! $(( $l_mode & $l_smask )) -gt 0 ]; then
                  echo -e " - Directory: \"$l_file\" is mode: \"$l_mode\" and doesn't have the sticky bit set\n  - Adding the sticky bit"
                  chmod a+t "$l_file"
               fi
            fi
         fi
      done < <(find "$l_mount" -mount -xdev \( "${a_path[@]}" \) \( -type f -o -type d \) -perm -0002 -print0 2> /dev/null)
   done < <(findmnt -Dkerno fstype,target | awk '($1 !~ /^\s*(nfs|proc|cifs|smb|vfat|iso9660|efivarfs|selinuxfs|ncpfs)/ && $2 !~ /^(\/run|\/tmp|\/var\/tmp)(\/|$)/){print $2}')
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

## 7.2.4 Ensure no duplicate UIDs exist (Automated)

Level: L1

Based on the results of the audit script, establish unique UIDs and review all files owned
by the shared UIDs to determine which UID they are supposed to belong to.

## 7.2.5 Ensure no duplicate GIDs exist (Automated)

Level: L1

Based on the results of the audit script, establish unique GIDs and review all files
owned by the shared GID to determine which group they are supposed to belong to.

## 7.2.6 Ensure no duplicate user names exist (Automated)

Level: L1

Based on the results of the audit script, establish unique user names for the users. File
ownerships will automatically reflect the change as long as the users have unique UIDs.

## 7.2.7 Ensure no duplicate group names exist (Automated)

Level: L1

Based on the results of the audit script, establish unique names for the user groups. File
group ownerships will automatically reflect the change as long as the groups have
unique GIDs.

## 7.2.8 Ensure local interactive user home directories are configured (Automated)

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

## 7.2.9 Ensure local interactive user dot files access is configured (Automated)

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
