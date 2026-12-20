# Remediation steps - CIS Amazon Linux 2 Benchmark v4.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1.1.1 Ensure cramfs kernel module is not available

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

## 1.1.1.2 Ensure hfs kernel module is not available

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
# printf '%s\n' "" "blacklist hfs" >> /etc/modprobe.d/60-hfs.conf
```

## 1.1.1.3 Ensure hfsplus kernel module is not available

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

## 1.1.1.4 Ensure overlay kernel module is not available

Level: L1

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

## 1.1.1.5 Ensure squashfs kernel module is not available

Level: L1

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

## 1.1.1.6 Ensure udf kernel module is not available

Level: L1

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

## 1.1.1.7 Ensure unused filesystems kernel modules are not available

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

## 1.1.2.1.1 Ensure /tmp is tmpfs or a separate partition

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

## 1.1.2.1.2 Ensure nodev option set on /tmp partition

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

## 1.1.2.1.3 Ensure nosuid option set on /tmp partition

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

## 1.1.2.1.4 Ensure noexec option set on /tmp partition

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

## 1.1.2.2.1 Ensure /dev/shm is tmpfs

Level: L1

For specific configuration requirements of the /dev/shm mount for your environment,
modify /etc/fstab.
Example:

```text
tmpfs /dev/shm tmpfs
defaults,rw,nosuid,nodev,noexec,relatime,size=2G  0 0
```

## 1.1.2.2.2 Ensure nodev option set on /dev/shm partition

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

## 1.1.2.2.3 Ensure nosuid option set on /dev/shm partition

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

## 1.1.2.2.4 Ensure noexec option set on /dev/shm partition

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

## 1.1.2.3.1 Ensure separate partition exists for /home

Level: L2

For new installations, during installation create a custom partition setup and specify a
separate partition for /home.
For systems that were previously installed, create a new partition and configure
/etc/fstab as appropriate.

## 1.1.2.3.2 Ensure nodev option set on /home partition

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

## 1.1.2.3.3 Ensure nosuid option set on /home partition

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

## 1.1.2.4.1 Ensure separate partition exists for /var

Level: L2

For new installations, during installation create a custom partition setup and specify a
separate partition for /var.
For systems that were previously installed, create a new partition and configure
/etc/fstab as appropriate.

## 1.1.2.4.2 Ensure nodev option set on /var partition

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

## 1.1.2.4.3 Ensure nosuid option set on /var partition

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

## 1.1.2.5.1 Ensure separate partition exists for /var/tmp

Level: L2

For new installations, during installation create a custom partition setup and specify a
separate partition for /var/tmp.
For systems that were previously installed, create a new partition and configure
/etc/fstab as appropriate.

## 1.1.2.5.2 Ensure nodev option set on /var/tmp partition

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

## 1.1.2.5.3 Ensure nosuid option set on /var/tmp partition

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

## 1.1.2.5.4 Ensure noexec option set on /var/tmp partition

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

## 1.1.2.6.1 Ensure separate partition exists for /var/log

Level: L2

For new installations, during installation create a custom partition setup and specify a
separate partition for /var/log .
For systems that were previously installed, create a new partition and configure
/etc/fstab as appropriate.

## 1.1.2.6.2 Ensure nodev option set on /var/log partition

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

## 1.1.2.6.3 Ensure nosuid option set on /var/log partition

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

## 1.1.2.6.4 Ensure noexec option set on /var/log partition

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

## 1.1.2.7.1 Ensure separate partition exists for /var/log/audit

Level: L1

For new installations, during installation create a custom partition setup and specify a
separate partition for /var/log/audit.
For systems that were previously installed, create a new partition and configure
/etc/fstab as appropriate.

## 1.1.2.7.2 Ensure nodev option set on /var/log/audit partition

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

## 1.1.2.7.3 Ensure nosuid option set on /var/log/audit partition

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

## 1.1.2.7.4 Ensure noexec option set on /var/log/audit partition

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

## 1.2.1 Ensure GPG keys are configured

Level: L1

Update your package manager GPG keys in accordance with site policy.

## 1.2.2 Ensure gpgcheck is globally activated

Level: L1

Edit /etc/yum.conf and set gpgcheck=1 in the [main] section.
Example:

```text
# sed -i 's/^gpgcheck\s*=\s*.*/gpgcheck=1/' /etc/yum.conf
```

Edit any failing files in /etc/yum.repos.d/* and set all instances starting with
gpgcheck to 1.
Example:

```text
# find /etc/yum.repos.d/ -name "*.repo" -exec echo "Checking:" {} \; -exec sed -ri 's/^gpgcheck\s*=\s*.*/gpgcheck=1/' {} \;
```

## 1.2.3 Ensure repo_gpgcheck is globally activated

Level: L2

Global configuration
Edit /etc/yum.conf and set repo_gpgcheck=1 in the [main] section.
Example:

```text
[main]
repo_gpgcheck=1
```

Per repository configuration
First check that the particular repository support GPG checking on the repodata.
Edit any failing files in /etc/yum.repos.d/* and set all instances starting with
repo_gpgcheck to 1.

## 1.2.4 Ensure package manager repositories are configured

Level: L1

Configure your package manager repositories according to site policy.

## 1.2.5 Ensure updates, patches, and additional security software are installed

Level: L1

Use your package manager to update all packages on the system according to site
policy.
The following command will install all available updates:

```text
# yum update
```

Once the update process is complete, verify if reboot is required to load changes.

```text
needs-restarting -r
```

## 1.3.1 Ensure authentication required for single user mode

Level: L1

Edit /usr/lib/systemd/system/rescue.service and
/usr/lib/systemd/system/emergency.service and set ExecStart to use
/sbin/sulogin or /usr/sbin/sulogin:

```text
ExecStart=-/bin/sh -c "/sbin/sulogin; /usr/bin/systemctl --fail --no-block default"
```

## 1.4.1.1 Ensure SELinux is installed

Level: L1

Run the following command to install SELinux:

```text
# yum install libselinux
```

## 1.4.1.2 Ensure SELinux is not disabled in bootloader configuration

Level: L1

Run the following command to remove the selinux=0 and enforcing=0 parameters:

```text
grubby --update-kernel ALL --remove-args "selinux=0 enforcing=0"
```

Run the following command to remove the selinux=0 and enforcing=0 parameters if
they were created by the deprecated grub2-mkconfig command:

```text
# grep -Prsq -- '^\h*linux\d*\h+([^#\n\r]+\h+)?(selinux|enforcing)=0\b' \
/boot/grub2 /boot/efi && grub2-mkconfig -o \
"$(grep -Psrl -- '^\h*linux\d*\h+' /boot/grub2/grub* /boot/efi/**/grub*)"
```

## 1.4.1.3 Ensure SELinux policy is configured

Level: L1

Edit /etc/selinux/config and add set the SELINUXTYPE line to targeted or mls:
Example:

```text
SELINUXTYPE=targeted
```

## 1.4.1.4 Ensure the SELinux mode is not disabled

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

WARNING: The autorelabel may be a long running process and require
significant downtime. This should be planed for before executing the
reboot!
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

## 1.4.1.5 Ensure the SELinux mode is enforcing

Level: L2

1. Edit /etc/selinux/config and update the SELINUX parameter to
SELINUX=enforcing
Example:

```text
SELINUX=enforcing
```

2. Update the SELinux running state to enforcing:
If SELinux is currently disabled:
Run the following command to create /.autorelabel:

```text
# touch /.autorelabel
```

Run the following command to reboot the system:

```text
# reboot
```

WARNING: The autorelabel may be a long running process and require
significant downtime. This should be planed for before executing the
reboot!
If SELinux is not currently disabled:
Run the following commands to set SELinux's running mode to Enforcing:

```text
# setenforce 1
```

## 1.4.1.6 Ensure no unconfined services exist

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

## 1.4.1.7 Ensure the MCS Translation Service (mcstrans) is not installed

Level: L1

Run the following command to uninstall mcstrans:

```text
# yum remove mcstrans
```

## 1.5.1 Ensure core file size is configured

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

## 1.5.2 Ensure fs.protected_hardlinks is configured

Level: L1

1. Run the following command to comment out fs.protected_hardlinks lines
returned by the audit procedure that are not fs.protected_hardlinks = 1:

```text
# sed -ri '^\s*fs.protected_hardlinks\s*=\s*0/s/^/#/g' "path/to/file/in/audit/filename"
```

Example:

```text
# sed -ri '/^\s*fs.protected_hardlinks\s*=\s*0/s/^/#/g' /etc/sysctl.d/99-sysctl.conf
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

3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 1.5.3 Ensure fs.protected_symlinks is configured

Level: L1

1. Run the following command to comment out fs.protected_symlinks lines
returned by the audit procedure that are not fs.protected_symlinks = 1:

```text
# sed -ri '^\s*fs.protected_symlinks\s*=\s*0/s/^/#/g' "path/to/file/in/audit/filename"
```

Example:

```text
# sed -ri '/^\s*fs.protected_symlinks\s*=\s*0/s/^/#/g' /etc/sysctl.d/99-sysctl.conf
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

3. Run the following command to load all sysctl configuration filles:

```text
# sysctl --system
```

## 1.5.4 Ensure fs.suid_dumpable is configured

Level: L1

1. Run the following command to comment out fs.suid_dumpable lines returned
by the audit procedure that are not fs.suid_dumpable = 0:

```text
# sed -ri '^\s*fs.suid_dumpable\s*=\s*1/s/^/#/g' "path/to/file/in/audit/filename"
```

Example:

```text
# sed -ri '/^\s*fs.suid_dumpable\s*=\s*1/s/^/#/g' /etc/sysctl.d/99-sysctl.conf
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

3. Run the following command to load all sysctl configuration filles:

```text
# sysctl --system
```

## 1.5.5 Ensure kernel.dmesg_restrict is configured

Level: L1

1. Run the following command to comment out kernel.dmesg_restrict lines
returned by the audit procedure that are not kernel.dmesg_restrict = 1:

```text
# sed -ri '^\s*kernel.dmesg_restrict\s*=\s*0/s/^/#/g' "path/to/file/in/audit/filename"
```

Example:

```text
# sed -ri '/^\s*kernel.dmesg_restrict\s*=\s*0/s/^/#/g' /etc/sysctl.d/99-sysctl.conf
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

3. Run the following command to load all system configuration filles:

```text
# sysctl --system
```

## 1.5.6 Ensure kernel.kptr_restrict is configured

Level: L1

1. Run the following command to comment out kernel.kptr_restrict lines
returned by the audit procedure that are not kernel.kptr_restrict = 2 or
kernel.kptr_restrict = 1:

```text
# sed -ri '^\s*kernel.kptr_restrict\s*=\s*(0|[3-9])/s/^/#/g' "path/to/file/in/audit/filename"
```

Example:

```text
# sed -ri '/^\s*kernel.kptr_restrict\s*=\s*(0|[3-9])/s/^/#/g' /etc/sysctl.d/99-sysctl.conf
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
3. Run the following command to load all system configuration filles:

```text
# sysctl --system
```

## 1.5.7 Ensure kernel.yama.ptrace_scope is configured

Level: L1

1. Run the following command to comment out kernel.yama.ptrace_scope lines
returned by the audit procedure that are not kernel.yama.ptrace_scope = 1,
kernel.yama.ptrace_scope = 2, or kernel.yama.ptrace_scope = 3:

```text
# sed -ri '^\s*kernel.yama.ptrace_scope\s*=\s*0/s/^/#/g' "path/to/file/in/audit/filename"
```

Example:

```text
# sed -ri '/^\s*kernel.yama.ptrace_scope\s*=\s*0/s/^/#/g' /etc/sysctl.d/99-sysctl.conf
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

Note: The example uses kernel.yama.ptrace_scope = 1 but value
may be set to 1, 2, or 3
3. Run the following command to load all system configuration filles:

```text
# sysctl --system
```

## 1.5.8 Ensure kernel.randomize_va_space is configured

Level: L1

1. Run the following command to comment out kernel.randomize_va_space lines
returned by the audit procedure that are not kernel.randomize_va_space = 2:

```text
# sed -ri '^\s*kernel.randomize_va_space\s*=\s*[0,1]/s/^/#/g' "path/to/file/in/audit/filename"
```

Example:

```text
# sed -ri '/^\s*kernel.randomize_va_space\s*=\s*[0,1]/s/^/#/g' /etc/sysctl.d/99-sysctl.conf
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

3. Run the following command to load all system configuration filles:

```text
# sysctl --system
```

## 1.5.9 Ensure systemd-coredump ProcessSizeMax is configured

Level: L1

Create or edit the file /etc/systemd/coredump.conf and edit or add the following line:

```text
ProcessSizeMax=0
```

## 1.5.10 Ensure systemd-coredump Storage is configured

Level: L1

Create or edit the file /etc/systemd/coredump.conf and edit or add the following line:

```text
Storage=none
```

## 1.6.1 Ensure message of the day is configured properly

Level: L1

Edit the files in /etc/update-motd.d/ and remove any instances of \m , \r , \s , \v or
references to the OS platform
- IF - required by local site policy, add the site specific "Message Of The Day" to a file in
/etc/update-motd.d/:
Example:

```text
# printf '%s\n' "Authorized users only. All activity may be monitored and reported." > /etc/update-motd.d/30-banner
```

## 1.6.2 Ensure local login warning banner is configured properly

Level: L1

Edit the /etc/issue file with the appropriate contents according to your site policy,
remove any instances of \m , \r , \s , \v or references to the OS platform
Example:

```text
# echo "Authorized users only. All activity may be monitored and reported." > /etc/issue
```

## 1.6.3 Ensure remote login warning banner is configured properly

Level: L1

Edit the /etc/issue.net file with the appropriate contents according to your site policy,
remove any instances of \m , \r , \s , \v or references to the OS platform
Example:

```text
# echo "Authorized users only. All activity may be monitored and reported." > /etc/issue.net
```

## 1.6.4 Ensure access to /etc/motd is configured

Level: L1

Run the following commands to set mode, owner, and group on /etc/motd:

```text
# chown root:root $(readlink -e /etc/motd)
# chmod u-x,go-wx $(readlink -e /etc/motd)
```

-OR-
Run the following command to remove the /etc/motd file:

```text
# rm /etc/motd
```

## 1.6.5 Ensure access to /etc/issue is configured

Level: L1

Run the following commands to set mode, owner, and group on /etc/issue:

```text
# chown root:root $(readlink -e /etc/issue)
# chmod u-x,go-wx $(readlink -e /etc/issue)
```

## 1.6.6 Ensure access to /etc/issue.net is configured

Level: L1

Run the following commands to set mode, owner, and group on /etc/issue.net:

```text
# chown root:root $(readlink -e /etc/issue.net)
# chmod u-x,go-wx $(readlink -e /etc/issue.net)
```

## 2.1.1 Ensure time synchronization is in use

Level: L1

Run the following command to install chrony:

```text
# yum install chrony
```

## 2.1.2 Ensure chrony is configured

Level: L1

Add or edit server or pool lines to a file ending in .conf in the /etc/chrony.d/` directory
as appropriate:
Example:

```text
server <remote-server>
```

## 2.1.3 Ensure chrony is not run as the root user

Level: L1

Edit the file /etc/sysconfig/chronyd and add or modify the following line:

```text
OPTIONS="-u chrony"
```

Run the following command to reload the chronyd.service configuration:

```text
# systemctl try-reload-or-restart chronyd.service
```

## 2.2.1 Ensure autofs services are not in use

Level: L1

Run the following commands to stop autofs.service and remove autofs package:

```text
# systemctl stop autofs.service
# yum remove autofs
```

-OR-
-IF- the autofs package is required as a dependency:
Run the following commands to stop and mask autofs.service:

```text
# systemctl stop autofs.service
# systemctl mask autofs.service
```

## 2.2.2 Ensure avahi daemon services are not in use

Level: L1

Run the following commands to stop avahi-daemon.socket and avahi-
daemon.service, and remove the avahi package:

```text
# systemctl stop avahi-daemon.socket avahi-daemon.service
# yum remove avahi
```

-OR-
-IF- the avahi package is required as a dependency:
Run the following commands to stop and mask the avahi-daemon.socket and avahi-
daemon.service:

```text
# systemctl stop avahi-daemon.socket avahi-daemon.service
# systemctl mask avahi-daemon.socket avahi-daemon.service
```

## 2.2.3 Ensure dhcp server services are not in use

Level: L1

Run the following commands to stop dhcpd.service and dhcpd6.service and
remove dhcp package:

```text
# systemctl stop dhcpd.service dhcpd6.service
# yum remove dhcp
```

-OR-
-IF- the dhcp package is required as a dependency:
Run the following commands to stop and mask dhcpd.service and dhcpd6.service:

```text
# systemctl stop dhcpd.service dhcpd6.service
# systemctl mask dhcpd.service dhcpd6.service
```

## 2.2.4 Ensure dns server services are not in use

Level: L1

Run the following commands to stop named.service and remove bind package:

```text
# systemctl stop named.service
# yum remove bind
```

-OR-
-IF- the bind package is required as a dependency:
Run the following commands to stop and mask named.service:

```text
# systemctl stop named.service
# systemctl mask named.service
```

## 2.2.5 Ensure dnsmasq services are not in use

Level: L1

Run the following commands to stop dnsmasq.service and remove dnsmasq package:

```text
# systemctl stop dnsmasq.service
# yum remove dnsmasq
```

-OR-
-IF- the dnsmasq package is required as a dependency:
Run the following commands to stop and mask the dnsmasq.service:

```text
# systemctl stop dnsmasq.service
# systemctl mask dnsmasq.service
```

## 2.2.6 Ensure samba file server services are not in use

Level: L1

Run the following command to stop smb.service and remove samba package:

```text
# systemctl stop smb.service
# yum remove samba
```

-OR-
-IF- the samba package is required as a dependency:
Run the following commands to stop and mask the smb.service:

```text
# systemctl stop smb.service
# systemctl mask smb.service
```

## 2.2.7 Ensure ftp server services are not in use

Level: L1

Run the following commands to stop vsftpd.service and remove vsftpd package:

```text
# systemctl stop vsftpd.service
# yum remove vsftpd
```

-OR-
-IF- the vsftpd package is required as a dependency:
Run the following commands to stop and mask the vsftpd.service:

```text
# systemctl stop vsftpd.service
# systemctl mask vsftpd.service
```

Note: Other ftp server packages may exist. If not required and authorized by local site
policy, they should also be removed. If the package is required for a dependency, the
service should be stopped and masked.

## 2.2.8 Ensure message access server services are not in use

Level: L1

Run the following commands to stop dovecot.socket, dovecot.service, and cyrus-
imapd.service, and remove dovecot and cyrus-imapd packages:

```text
# systemctl stop dovecot.socket dovecot.service cyrus-imapd.service
# yum remove dovecot cyrus-imapd
```

-OR-
-IF- a package is installed and is required for dependencies:
Run the following commands to stop and mask dovecot.socket, dovecot.service,
and cyrus-imapd.service:

```text
# systemctl stop dovecot.socket dovecot.service cyrus-imapd.service
# systemctl mask dovecot.socket dovecot.service cyrus-imapd.service
```

## 2.2.9 Ensure network file system services are not in use

Level: L1

Run the following command to stop nfs-server.service and remove nfs-utils
package:

```text
# systemctl stop nfs-server.service
# yum remove nfs-utils
```

-OR-
-IF- the nfs-utils package is required as a dependency:
Run the following commands to stop and mask the nfs-server.service:

```text
# systemctl stop nfs-server.service
# systemctl mask nfs-server.service
```

## 2.2.10 Ensure nis server services are not in use

Level: L1

Run the following commands to stop ypserv.service and remove ypserv package:

```text
# systemctl stop ypserv.service
# yum remove ypserv
```

-OR-
-IF- the ypserv package is required as a dependency:
Run the following commands to stop and mask ypserv.service:

```text
# systemctl stop ypserv.service
# systemctl mask ypserv.service
```

## 2.2.11 Ensure print server services are not in use

Level: L1

Run the following commands to stop cups.socket and cups.service, and remove the
cups package:

```text
# systemctl stop cups.socket cups.service
# yum remove cups
```

-OR-
-IF- the cups package is required as a dependency:
Run the following commands to stop and mask the cups.socket and cups.service:

```text
# systemctl stop cups.socket cups.service
# systemctl mask cups.socket cups.service
```

## 2.2.12 Ensure rpcbind services are not in use

Level: L1

Run the following commands to stop rpcbind.socket and rpcbind.service, and
remove the rpcbind package:

```text
# systemctl stop rpcbind.socket rpcbind.service
# yum remove rpcbind
```

-OR-
-IF- the rpcbind package is required as a dependency:
Run the following commands to stop and mask the rpcbind.socket and
rpcbind.service:

```text
# systemctl stop rpcbind.socket rpcbind.service
# systemctl mask rpcbind.socket rpcbind.service
```

## 2.2.13 Ensure rsync services are not in use

Level: L1

Run the following commands to stop rsyncd.socket and rsyncd.service, and
remove the rsync package:

```text
# systemctl stop rsyncd.socket rsyncd.service
# yum remove rsync
```

-OR-
-IF- the rsync package is required as a dependency:
Run the following commands to stop and mask the rsyncd.socket and
rsyncd.service:

```text
# systemctl stop rsyncd.socket rsyncd.service
# systemctl mask rsyncd.socket rsyncd.service
```

## 2.2.14 Ensure snmp services are not in use

Level: L1

Run the following commands to stop snmpd.service and remove net-snmp package:

```text
# systemctl stop snmpd.service
# yum remove net-snmp
```

-OR- If the package is required for dependencies:
Run the following commands to stop and mask the snmpd.service:

```text
# systemctl stop snmpd.service
# systemctl mask snmpd.service
```

## 2.2.15 Ensure telnet server services are not in use

Level: L1

Run the following commands to stop telnet.socket and remove the telnet-server
package:

```text
# systemctl stop telnet.socket
# yum remove telnet-server
```

-OR-
-IF- a package is installed and is required for dependencies:
Run the following commands to stop and mask telnet.socket:

```text
# systemctl stop telnet.socket
# systemctl mask telnet.socket
```

## 2.2.16 Ensure tftp server services are not in use

Level: L1

Run the following commands to stop tftp.socket and tftp.service, and remove the
tftp-server package:

```text
# systemctl stop tftp.socket tftp.service
# yum remove tftp-server
```

-OR-
-IF- the tftp-server package is required as a dependency:
Run the following commands to stop and mask tftp.socket and tftp.service:

```text
# systemctl stop tftp.socket tftp.service
# systemctl mask tftp.socket tftp.service
```

## 2.2.17 Ensure web proxy server services are not in use

Level: L1

Run the following commands to stop squid.service and remove the squid package:

```text
# systemctl stop squid.service
# yum remove squid
```

-OR- If the squid package is required as a dependency:
Run the following commands to stop and mask the squid.service:

```text
# systemctl stop squid.service
# systemctl mask squid.service
```

## 2.2.18 Ensure web server services are not in use

Level: L1

Run the following commands to stop httpd.socket, httpd.service, and
nginx.service, and remove httpd and nginx packages:

```text
# systemctl stop httpd.socket httpd.service nginx.service
# yum remove httpd nginx
```

-OR-
-IF- a package is installed and is required for dependencies:
Run the following commands to stop and mask httpd.socket, httpd.service, and
nginx.service:

```text
# systemctl stop httpd.socket httpd.service nginx.service
# systemctl mask httpd.socket httpd.service nginx.service
```

Note: Other web server packages may exist. If not required and authorized by local site
policy, they should also be removed. If the package is required for a dependency, the
service and socket should be stopped and masked.

## 2.2.19 Ensure xinetd services are not in use

Level: L1

Run the following commands to stop xinetd.service, and remove the xinetd
package:

```text
# systemctl stop xinetd.service
# yum remove xinetd
```

-OR-
-IF- the xinetd package is required as a dependency:
Run the following commands to stop and mask the xinetd.service:

```text
# systemctl stop xinetd.service
# systemctl mask xinetd.service
```

## 2.2.20 Ensure X window server services are not in use

Level: L2

-IF- a Graphical Desktop Manager or X-Windows server is not required and approved
by local site policy:
Run the following command to remove the X Windows Server packages:

```text
# yum remove xorg-x11-server-common
```

## 2.2.21 Ensure mail transfer agents are configured for local-only mode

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
• This remediation is designed around the postfix mail server.
• Depending on your environment you may have an alternative MTA installed such
as sendmail. If this is the case consult the documentation for your installed MTA
to configure the recommended state.

## 2.2.22 Ensure only approved services are listening on a network interface

Level: L1

Run the following commands to stop the service and remove the package containing
the service:

```text
# systemctl stop <service_name>.socket <service_name>.service
# yum remove <package_name>
```

-OR- If required packages have a dependency:
Run the following commands to stop and mask the service and socket:

```text
# systemctl stop <service_name>.socket <service_name>.service
# systemctl mask <service_name>.socket <service_name>.service
```

Note: replace \<service_name\> with the appropriate service name.

## 2.3.1 Ensure ftp client is not installed

Level: L1

Run the following command to remove ftp:

```text
# yum remove ftp
```

## 2.3.2 Ensure ldap client is not installed

Level: L2

Run the following command to remove the openldap-clients package:

```text
# yum remove openldap-clients
```

## 2.3.3 Ensure nis client is not installed

Level: L1

Run the following command to remove the ypbind package:

```text
# yum remove ypbind
```

## 2.3.4 Ensure telnet client is not installed

Level: L1

Run the following command to remove the telnet package:

```text
# yum remove telnet
```

## 2.3.5 Ensure tftp client is not installed

Level: L1

Run the following command to remove tftp:

```text
# yum remove tftp
```

## 3.1.1 Ensure IPv6 status is identified

Level: L1

Enable or disable IPv6 in accordance with system requirements and local site policy

## 3.1.2 Ensure wireless interfaces are not available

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

## 3.1.3 Ensure bluetooth services are not in use

Level: L1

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

## 3.2.1 Ensure can kernel module is not available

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

## 3.2.2 Ensure sctp kernel module is not available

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

## 3.2.3 Ensure tipc kernel module is not available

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

## 3.3.1.1 Ensure net.ipv4.ip_forward is configured

Level: L1

1. Run the following command to comment out net.ipv4.ip_forward lines
returned by the audit procedure that are not net.ipv4.ip_forward = 0:

```text
# sed -ri '^\s*net.ipv4.ip_forward\s*=\s*1/s/^/#/g' "path/to/file/in/audit/filename"
```

Example:

```text
# sed -ri '/^\s*net.ipv4.ip_forward\s*=\s*1/s/^/#/g' /etc/sysctl.d/99-sysctl.conf
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit or
add the following line:

```text
net.ipv4.ip_forward = 0
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.ip_forward = 0" >> /etc/sysctl.d/60-ipv4_sysctl.conf
```

3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 3.3.1.2 Ensure net.ipv4.conf.all.forwarding is configured

Level: L1

1. Run the following command to comment out net.ipv4.conf.all.forwarding
lines returned by the audit procedure that are not
net.ipv4.conf.all.forwarding=0:

```text
# sed -ri '^\s*net.ipv4.conf.all.forwarding\s*=\s*1/s/^/#/g' "path/to/file/in/audit/filename"
```

Example:

```text
# sed -ri '/^\s*net.ipv4.conf.all.forwarding\s*=\s*1/s/^/#/g' /etc/sysctl.d/99-sysctl.conf
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit or
add the following line:

```text
net.ipv4.conf.all.forwarding = 0
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.conf.all.forwarding = 0" >> /etc/sysctl.d/60-ipv4_sysctl.conf
```

3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 3.3.1.3 Ensure net.ipv4.conf.default.forwarding is configured

Level: L1

1. Run the following command to comment out
net.ipv4.conf.default.forwarding lines returned by the audit procedure
that are not net.ipv4.conf.default.forwarding = 0:

```text
# sed -ri '^\s*net.ipv4.conf.default.forwarding\s*=\s*1/s/^/#/g' "path/to/file/in/audit/filename"
```

Example:

```text
# sed -ri '/^\s*net.ipv4.conf.default.forwarding\s*=\s*1/s/^/#/g' /etc/sysctl.d/99-sysctl.conf
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit or
add the following line:

```text
net.ipv4.conf.default.forwarding = 0
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.conf.default.forwarding = 0" >> /etc/sysctl.d/60-ipv4_sysctl.conf
```

3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 3.3.1.4 Ensure net.ipv4.conf.all.send_redirects is configured

Level: L1

1. Run the following command to comment out
net.ipv4.conf.all.send_redirects lines returned by the audit procedure
that are not net.ipv4.conf.all.send_redirects = 0:

```text
# sed -ri '^\s*net.ipv4.conf.all.send_redirects\s*=\s*1/s/^/#/g' "path/to/file/in/audit/filename"
```

Example:

```text
# sed -ri '/^\s*net.ipv4.conf.all.send_redirects\s*=\s*1/s/^/#/g' /etc/sysctl.d/99-sysctl.conf
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit or
add the following line:

```text
net.ipv4.conf.all.send_redirects = 0
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.conf.all.send_redirects = 0" >> /etc/sysctl.d/60-ipv4_sysctl.conf
```

3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 3.3.1.5 Ensure net.ipv4.conf.default.send_redirects is configured

Level: L1

1. Run the following command to comment out
net.ipv4.conf.default.send_redirects lines returned by the audit
procedure that are not net.ipv4.conf.default.send_redirects = 0:

```text
# sed -ri '^\s*net.ipv4.conf.default.send_redirects\s*=\s*1/s/^/#/g' "path/to/file/in/audit/filename"
```

Example:

```text
# sed -ri '/^\s*net.ipv4.conf.default.send_redirects\s*=\s*1/s/^/#/g' /etc/sysctl.d/99-sysctl.conf
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit or
add the following line:

```text
net.ipv4.conf.default.send_redirects = 0
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.conf.default.send_redirects = 0" >> /etc/sysctl.d/60-ipv4_sysctl.conf
```

3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 3.3.1.6 Ensure net.ipv4.icmp_ignore_bogus_error_responses is configured

Level: L1

1. Run the following command to comment out
net.ipv4.icmp_ignore_bogus_error_responses lines returned by the audit
procedure that are not net.ipv4.icmp_ignore_bogus_error_responses = 1:

```text
# sed -ri '/^\s*net.ipv4.icmp_ignore_bogus_error_responses\s*=\s*0/s/^/#/g' \
"path/to/file/in/audit/filename"
```

Example:

```text
# sed -ri '/^\s*net.ipv4.icmp_ignore_bogus_error_responses\s*=\s*0/s/^/#/g' \
/etc/sysctl.d/99-sysctl.conf
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit or
add the following line:

```text
net.ipv4.icmp_ignore_bogus_error_responses = 1
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.icmp_ignore_bogus_error_responses = 1" >> /etc/sysctl.d/60-ipv4_sysctl.conf
```

3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 3.3.1.7 Ensure net.ipv4.icmp_echo_ignore_broadcasts is configured

Level: L1

1. Run the following command to comment out
net.ipv4.icmp_echo_ignore_broadcasts lines returned by the audit
procedure that are not net.ipv4.icmp_echo_ignore_broadcasts = 1:

```text
# sed -ri '^\s*net.ipv4.icmp_echo_ignore_broadcasts\s*=\s*0/s/^/#/g' \
"path/to/file/in/audit/filename"
```

Example:

```text
# sed -ri '/^\s*net.ipv4.icmp_echo_ignore_broadcasts\s*=\s*0/s/^/#/g' \
/etc/sysctl.d/99-sysctl.conf
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit or
add the following line:

```text
net.ipv4.icmp_echo_ignore_broadcasts = 1
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.icmp_echo_ignore_broadcasts = 1" >> /etc/sysctl.d/60-ipv4_sysctl.conf
```

3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 3.3.1.8 Ensure net.ipv4.conf.all.accept_redirects is configured

Level: L1

1. Run the following command to comment out
net.ipv4.conf.all.accept_redirects lines returned by the audit procedure
that are not net.ipv4.conf.all.accept_redirects = 0:

```text
# sed -ri '^\s*net.ipv4.conf.all.accept_redirects\s*=\s*1/s/^/#/g' "path/to/file/in/audit/filename"
```

Example:

```text
# sed -ri '/^\s*net.ipv4.conf.all.accept_redirects\s*=\s*1/s/^/#/g' /etc/sysctl.d/99-sysctl.conf
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit or
add the following line:

```text
net.ipv4.conf.all.accept_redirects = 0
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.conf.all.accept_redirects = 0" >> /etc/sysctl.d/60-ipv4_sysctl.conf
```

3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 3.3.1.9 Ensure net.ipv4.conf.default.accept_redirects is configured

Level: L1

1. Run the following command to comment out
net.ipv4.conf.default.accept_redirects lines returned by the audit
procedure that are not net.ipv4.conf.default.accept_redirects = 0:

```text
# sed -ri '^\s*net.ipv4.conf.default.accept_redirects\s*=\s*1/s/^/#/g' "path/to/file/in/audit/filename"
```

Example:

```text
# sed -ri '/^\s*net.ipv4.conf.default.accept_redirects\s*=\s*1/s/^/#/g' /etc/sysctl.d/99-sysctl.conf
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit or
add the following line:

```text
net.ipv4.conf.default.accept_redirects = 0
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.conf.default.accept_redirects = 0" >> /etc/sysctl.d/60-ipv4_sysctl.conf
```

3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 3.3.1.10 Ensure net.ipv4.conf.all.secure_redirects is configured

Level: L1

1. Run the following command to comment out
net.ipv4.conf.all.secure_redirects lines returned by the audit procedure
that are not net.ipv4.conf.all.secure_redirects = 0:

```text
# sed -ri '^\s*net.ipv4.conf.all.secure_redirects\s*=\s*1/s/^/#/g' "path/to/file/in/audit/filename"
```

Example:

```text
# sed -ri '/^\s*net.ipv4.conf.all.secure_redirects\s*=\s*1/s/^/#/g' /etc/sysctl.d/99-sysctl.conf
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit or
add the following line:

```text
net.ipv4.conf.all.secure_redirects = 0
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.conf.all.secure_redirects = 0" >> /etc/sysctl.d/60-ipv4_sysctl.conf
```

3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 3.3.1.11 Ensure net.ipv4.conf.default.secure_redirects is configured

Level: L1

1. Run the following command to comment out
net.ipv4.conf.default.secure_redirects lines returned by the audit
procedure that are not net.ipv4.conf.default.secure_redirects = 0:

```text
# sed -ri '^\s*net.ipv4.conf.default.secure_redirects\s*=\s*1/s/^/#/g' "path/to/file/in/audit/filename"
```

Example:

```text
# sed -ri '/^\s*net.ipv4.conf.default.secure_redirects\s*=\s*1/s/^/#/g' /etc/sysctl.d/99-sysctl.conf
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit or
add the following line:

```text
net.ipv4.conf.default.secure_redirects = 0
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.conf.default.secure_redirects = 0" >> /etc/sysctl.d/60-ipv4_sysctl.conf
```

3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 3.3.1.12 Ensure net.ipv4.conf.all.rp_filter is configured

Level: L1

1. Run the following command to comment out net.ipv4.conf.all.rp_filter
lines returned by the audit procedure that are not
net.ipv4.conf.all.rp_filter = 1:

```text
# sed -ri '^\s*net.ipv4.conf.all.rp_filter\s*=\s*[0,2,3]/s/^/#/g' "path/to/file/in/audit/filename"
```

Example:

```text
# sed -ri '/^\s*net.ipv4.conf.all.rp_filter\s*=\s*[0,2,3]/s/^/#/g' /etc/sysctl.d/99-sysctl.conf
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit or
add the following line:

```text
net.ipv4.conf.all.rp_filter = 1
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.conf.all.rp_filter = 1" >> /etc/sysctl.d/60-ipv4_sysctl.conf
```

3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 3.3.1.13 Ensure net.ipv4.conf.default.rp_filter is configured

Level: L1

1. Run the following command to comment out
net.ipv4.conf.default.rp_filter lines returned by the audit procedure that
are not net.ipv4.conf.default.rp_filter = 1:

```text
# sed -ri '^\s*net.ipv4.conf.default.rp_filter\s*=\s*[0,2,3]/s/^/#/g' "path/to/file/in/audit/filename"
```

Example:

```text
# sed -ri '/^\s*net.ipv4.conf.default.rp_filter\s*=\s*[0,2,3]/s/^/#/g' /etc/sysctl.d/99-sysctl.conf
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit or
add the following line:

```text
net.ipv4.conf.default.rp_filter = 1
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.conf.default.rp_filter = 1" >> /etc/sysctl.d/60-ipv4_sysctl.conf
```

3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 3.3.1.14 Ensure net.ipv4.conf.all.accept_source_route is configured

Level: L1

1. Run the following command to comment out
net.ipv4.conf.all.accept_source_route lines returned by the audit
procedure that are not net.ipv4.conf.all.accept_source_route = 0:

```text
# sed -ri '^\s*net.ipv4.conf.all.accept_source_route\s*=\s*1/s/^/#/g' "path/to/file/in/audit/filename"
```

Example:

```text
# sed -ri '/^\s*net.ipv4.conf.all.accept_source_route\s*=\s*1/s/^/#/g' /etc/sysctl.d/99-sysctl.conf
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit or
add the following line:

```text
net.ipv4.conf.all.accept_source_route = 0
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.conf.all.accept_source_route = 0" >> /etc/sysctl.d/60-ipv4_sysctl.conf
```

3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 3.3.1.15 Ensure net.ipv4.conf.default.accept_source_route is configured

Level: L1

1. Run the following command to comment out
net.ipv4.conf.default.accept_source_route lines returned by the audit
procedure that are not net.ipv4.conf.default.accept_source_route = 0:

```text
# sed -ri '^\s*net.ipv4.conf.default.accept_source_route\s*=\s*1/s/^/#/g' "path/to/file/in/audit/filename"
```

Example:

```text
# sed -ri '/^\s*net.ipv4.conf.default.accept_source_route\s*=\s*1/s/^/#/g' /etc/sysctl.d/99-sysctl.conf
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit or
add the following line:

```text
net.ipv4.conf.default.accept_source_route = 0
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.conf.default.accept_source_route = 0" >> /etc/sysctl.d/60-ipv4_sysctl.conf
```

3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 3.3.1.16 Ensure net.ipv4.conf.all.log_martians is configured

Level: L1

1. Run the following command to comment out
net.ipv4.conf.all.log_martians lines returned by the audit procedure that
are not net.ipv4.conf.all.log_martians = 1:

```text
# sed -ri '^\s*net.ipv4.conf.all.log_martians\s*=\s*0/s/^/#/g' "path/to/file/in/audit/filename"
```

Example:

```text
# sed -ri '/^\s*net.ipv4.conf.all.log_martians\s*=\s*0/s/^/#/g' /etc/sysctl.d/99-sysctl.conf
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit or
add the following line:

```text
net.ipv4.conf.all.log_martians = 1
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.conf.all.log_martians = 1" >> /etc/sysctl.d/60-ipv4_sysctl.conf
```

3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 3.3.1.17 Ensure net.ipv4.conf.default.log_martians is configured

Level: L1

1. Run the following command to comment out
net.ipv4.conf.default.log_martians lines returned by the audit procedure
that are not net.ipv4.conf.default.log_martians = 1:

```text
# sed -ri '^\s*net.ipv4.conf.default.log_martians\s*=\s*0/s/^/#/g' "path/to/file/in/audit/filename"
```

Example:

```text
# sed -ri '/^\s*net.ipv4.conf.default.log_martians\s*=\s*0/s/^/#/g' /etc/sysctl.d/99-sysctl.conf
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit or
add the following line:

```text
net.ipv4.conf.default.log_martians = 1
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.conf.default.log_martians = 1" >> /etc/sysctl.d/60-ipv4_sysctl.conf
```

3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 3.3.1.18 Ensure net.ipv4.tcp_syncookies is configured

Level: L1

1. Run the following command to comment out net.ipv4.tcp_syncookies lines
returned by the audit procedure that are not net.ipv4.tcp_syncookies = 1:

```text
# sed -ri '^\s*net.ipv4.tcp_syncookies\s*=\s*0/s/^/#/g' "path/to/file/in/audit/filename"
```

Example:

```text
# sed -ri '/^\s*net.ipv4.tcp_syncookies\s*=\s*0/s/^/#/g' /etc/sysctl.d/99-sysctl.conf
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit or
add the following line:

```text
net.ipv4.tcp_syncookies = 1
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "net.ipv4.tcp_syncookies = 1" >> /etc/sysctl.d/60-ipv4_sysctl.conf
```

3. Run the following command to load all sysctl configuration files:

```text
# sysctl --system
```

## 3.3.2.1 Ensure net.ipv6.conf.all.forwarding is configured

Level: L1

1. Run the following command to comment out net.ipv6.conf.all.forwarding
lines returned by the audit procedure that are not
net.ipv6.conf.all.forwarding = 0:

```text
# sed -ri '^\s*net.ipv6.conf.all.forwarding\s*=\s*1/s/^/#/g' "path/to/file/in/audit/filename"
```

Example:

```text
# sed -ri '/^\s*net.ipv6.conf.all.forwarding\s*=\s*1/s/^/#/g' /etc/sysctl.d/99-sysctl.conf
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit or
add the following line:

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

## 3.3.2.2 Ensure net.ipv6.conf.default.forwarding is configured

Level: L1

1. Run the following command to comment out
net.ipv6.conf.default.forwarding lines returned by the audit procedure
that are not net.ipv6.conf.default.forwarding = 0:

```text
# sed -ri '^\s*net.ipv6.conf.default.forwarding\s*=\s*1/s/^/#/g' "path/to/file/in/audit/filename"
```

Example:

```text
# sed -ri '/^\s*net.ipv6.conf.default.forwarding\s*=\s*1/s/^/#/g' /etc/sysctl.d/99-sysctl.conf
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit or
add the following line:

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

## 3.3.2.3 Ensure net.ipv6.conf.all.accept_redirects is configured

Level: L1

1. Run the following command to comment out
net.ipv6.conf.all.accept_redirects lines returned by the audit procedure
that are not net.ipv6.conf.all.accept_redirects = 0:

```text
# sed -ri '^\s*net.ipv6.conf.all.accept_redirects\s*=\s*1/s/^/#/g' "path/to/file/in/audit/filename"
```

Example:

```text
# sed -ri '/^\s*net.ipv6.conf.all.accept_redirects\s*=\s*1/s/^/#/g' /etc/sysctl.d/99-sysctl.conf
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit or
add the following line:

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

## 3.3.2.4 Ensure net.ipv6.conf.default.accept_redirects is configured

Level: L1

1. Run the following command to comment out
net.ipv6.conf.default.accept_redirects lines returned by the audit
procedure that are not net.ipv6.conf.default.accept_redirects = 0:

```text
# sed -ri '^\s*net.ipv6.conf.default.accept_redirects\s*=\s*1/s/^/#/g' "path/to/file/in/audit/filename"
```

Example:

```text
# sed -ri '/^\s*net.ipv6.conf.default.accept_redirects\s*=\s*1/s/^/#/g' /etc/sysctl.d/99-sysctl.conf
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit or
add the following line:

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

## 3.3.2.5 Ensure net.ipv6.conf.all.accept_source_route is configured

Level: L1

1. Run the following command to comment out
net.ipv6.conf.all.accept_source_route lines returned by the audit
procedure that are not net.ipv6.conf.all.accept_source_route = 0:

```text
# sed -ri '^\s*net.ipv6.conf.all.accept_source_route\s*=\s*1/s/^/#/g' "path/to/file/in/audit/filename"
```

Example:

```text
# sed -ri '/^\s*net.ipv6.conf.all.accept_source_route\s*=\s*1/s/^/#/g' /etc/sysctl.d/99-sysctl.conf
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit or
add the following line:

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

## 3.3.2.6 Ensure net.ipv6.conf.default.accept_source_route is configured

Level: L1

1. Run the following command to comment out
net.ipv6.conf.default.accept_source_route lines returned by the audit
procedure that are not net.ipv6.conf.default.accept_source_route = 0:

```text
# sed -ri '^\s*net.ipv6.conf.default.accept_source_route\s*=\s*1/s/^/#/g' \
"path/to/file/in/audit/filename"
```

Example:

```text
# sed -ri '/^\s*net.ipv6.conf.default.accept_source_route\s*=\s*1/s/^/#/g' \
/etc/sysctl.d/99-sysctl.conf
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit or
add the following line:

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

## 3.3.2.7 Ensure net.ipv6.conf.all.accept_ra is configured

Level: L1

1. Run the following command to comment out net.ipv6.conf.all.accept_ra
lines returned by the audit procedure that are not
net.ipv6.conf.all.accept_ra = 0:

```text
# sed -ri '^\s*net.ipv6.conf.all.accept_ra\s*=\s*1/s/^/#/g' "path/to/file/in/audit/filename"
```

Example:

```text
# sed -ri '/^\s*net.ipv6.conf.all.accept_ra\s*=\s*1/s/^/#/g' /etc/sysctl.d/99-sysctl.conf
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit or
add the following line:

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

## 3.3.2.8 Ensure net.ipv6.conf.default.accept_ra is configured

Level: L1

1. Run the following command to comment out
net.ipv6.conf.default.accept_ra lines returned by the audit procedure that
are not net.ipv6.conf.default.accept_ra = 0:

```text
# sed -ri '^\s*net.ipv6.conf.default.accept_ra\s*=\s*1/s/^/#/g' "path/to/file/in/audit/filename"
```

Example:

```text
# sed -ri '/^\s*net.ipv6.conf.default.accept_ra\s*=\s*1/s/^/#/g' /etc/sysctl.d/99-sysctl.conf
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .conf and edit or
add the following line:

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

## 4.1.1 Ensure firewalld is installed

Level: L2

Run the following command to install firewalld

```text
# yum install firewalld
```

## 4.1.2 Ensure firewalld.service state is configured

Level: L2

Run the following commands to unmask, enable, and start firewalld.service:

```text
# systemctl unmask firewalld.service
# systemctl --now enable firewalld.service
```

Note: On some systems SELinux may need to be placed into permissive
mode to start firewalld.service. On these systems, SELinux should be
placed in permissive mode, start firewalld.service and then put
SELinux back into enforcing more.

## 4.1.3 Ensure network interface zone is configured

Level: L2

Run the following command to add the network interface(s) to a firewalld zone:

```text
# firewall-cmd --permanent --zone={ZONE_NAME} --add-interface={INTERFACE}
```

Example:

```text
# firewall-cmd --zone=public --add-interface=eth0 --permanent
```

Note: The zone assignment in the example is the zone public. Interfaces should be
assigned to the appropriate zone following local site policy.

## 4.1.4 Ensure firewalld active zone target is configured

Level: L2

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

## 4.1.5 Ensure firewalld loopback traffic is configured

Level: L2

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

## 4.1.6 Ensure firewalld loopback source address traffic is configured

Level: L2

Add the appropriate rich rules by running the following commands:

```text
# firewall-cmd --permanent --zone={ZONE_NAME} --add-rich-rule='rule family=ipv4 source address="127.0.0.1" destination not address="127.0.0.1" drop'
# firewall-cmd --permanent --zone={ZONE_NAME} --add-rich-rule='rule family=ipv6 source address="::1" destination not address="::1" drop'
```

Example script:

```text
#!/usr/bin/env bash
{
  while IFS= read -r l_int;do
    while IFS= read -r l_zone; do
      firewall-cmd --permanent --zone="${l_zone// /}" --add-rich-rule='rule family=ipv4 source address="127.0.0.1" destination not address="127.0.0.1" drop'
      firewall-cmd --permanent --zone="${l_zone// /}" --add-rich-rule='rule family=ipv6 source address="::1" destination not address="::1" drop'
    done < <(firewall-cmd --get-zone-of-interface="${l_int// /}")
  done < <(ip a|awk -F: '($1~/[1-9][0-9]*$/ && $2!~/lo$/ && $2~/^.+$/){print $2}')
}
```

Run the following command to load the updated firewalld rules:

```text
# firewall-cmd --reload
```

## 4.1.7 Ensure firewalld services and ports are configured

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

## 4.1.8 Configure firewall to drop all traffic

Level: L2

Run the following to set the drop zone as the default.

```text
# firewall-cmd --set-default-zone=drop
```

Reload firewalld for changes to take effect

```text
# firewall-cmd --reload
```

## 5.1.1.1 Ensure cron daemon is enabled and active

Level: L1

Run the following commands to unmask, enable, and start crond:

```text
# systemctl unmask crond
# systemctl --now enable crond
```

## 5.1.1.2 Ensure access to /etc/crontab is configured

Level: L1

Run the following commands to set ownership and permissions on /etc/crontab:

```text
# chown root:root /etc/crontab
# chmod og-rwx /etc/crontab
```

## 5.1.1.3 Ensure access to /etc/cron.hourly is configured

Level: L1

Run the following commands to set ownership and permissions on the
/etc/cron.hourly directory:

```text
# chown root:root /etc/cron.hourly/
# chmod og-rwx /etc/cron.hourly/
```

## 5.1.1.4 Ensure access to /etc/cron.daily is configured

Level: L1

Run the following commands to set ownership and permissions on the
/etc/cron.daily directory:

```text
# chown root:root /etc/cron.daily/
# chmod og-rwx /etc/cron.daily/
```

## 5.1.1.5 Ensure access to /etc/cron.weekly is configured

Level: L1

Run the following commands to set ownership and permissions on the
/etc/cron.weekly directory:

```text
# chown root:root /etc/cron.weekly/
# chmod og-rwx /etc/cron.weekly/
```

## 5.1.1.6 Ensure access to /etc/cron.monthly is configured

Level: L1

Run the following commands to set ownership and permissions on the
/etc/cron.monthly directory:

```text
# chown root:root /etc/cron.monthly/
# chmod og-rwx /etc/cron.monthly/
```

## 5.1.1.7 Ensure access to /etc/cron.d is configured

Level: L1

Run the following commands to set ownership and permissions on the /etc/cron.d
directory:

```text
# chown root:root /etc/cron.d/
# chmod og-rwx /etc/cron.d/
```

## 5.1.1.8 Ensure access to crontab is configured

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

## 5.1.2.1 Ensure access to at is configured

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

## 5.2.1 Ensure access to /etc/ssh/sshd_config is configured

Level: L1

Run the following commeand to update access to /etc/ssh/sshd_config as mode
0600 or more restrictive, owner as the user root and the group owner as the group
root:

```text
# chown root:root /etc/ssh/sshd_config
# chmod u-x,go-rwx /etc/ssh/sshd_config
```

## 5.2.2 Ensure access to SSH private host key files is configured

Level: L1

Update the access to the private keys being used by the open SSH server.
• Mode 0640, owned by the user root and group owned by the
group ssh_keys.
- OR -
• Mode 0600, owned by the user root and group owned by the
group root.
Run the following script to update the access on the private keys used by the open SSH
server:

```text
#!/usr/bin/env bash
{
   l_sshd_cmd="$(readlink -e /usr/sbin/sshd || readlink -e /sbin/sshd)"
   l_keygen="$(readlink -e /usr/bin/ssh-keygen || readlink -e /bin/ssh-keygen)"
   if grep -Psoq -- '^ssh_keys\b' /etc/group; then
      l_group="ssh_keys";l_mode="u-x,g-wx,o-rwx"
   else
      l_group="root";l_mode="u-x,go-rwx"
   fi
   while IFS= read -r l_file; do
      if "$l_keygen" -lf &>/dev/null "$l_file"; then
         chown root:"$l_group" "$l_file"
         chmod "$l_mode" "$l_file"
   done < <("$l_sshd_cmd" -T | awk '$1=="hostkey" {print $2".pub"}'
2>/dev/null)
}
```

## 5.2.3 Ensure access to SSH public host key files is configured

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

## 5.2.4 Ensure sshd access is configured

Level: L1

Edit the /etc/ssh/sshd_config file to set one or more of the parameters above any
Match set statements as follows:

```text
AllowUsers <userlist>
 - AND/OR -
AllowGroups <grouplist>
```

Note: It is easier to manage an allow list than a deny list. In a deny list,
you could potentially add a user or group and forget to add it to the deny
list.

## 5.2.5 Ensure sshd Banner is configured

Level: L1

1. Edit the /etc/ssh/sshd_config file to set the Banner parameter above any
Match entries as follows:

```text
Banner /etc/issue.net
```

2. Edit the file being called by the Banner argument with the appropriate contents
according to your site policy, remove any instances of \m , \r , \s , \v or
references to the OS platform
Example:

```text
# printf '%s\n' "Authorized users only. All activity may be monitored and reported." > "$(sshd -T | awk '$1 == "banner" {print $2}')"
```

## 5.2.6 Ensure sshd Ciphers are configured

Level: L1

1. Edit the /etc/ssh/sshd_config file and add/modify the Ciphers line to contain a
comma separated allow list of the site approved (strong) Ciphers.
Example:

```text
Ciphers chacha20-poly1305@openssh.com,aes128-ctr,aes192-ctr,aes256-ctr,aes128-gcm@openssh.com,aes256-gcm@openssh.com
```

2. If CVE-2023-48795 has not been reviewed and addressed, also remove
chacha20-poly1305@openssh.com from the comma separated allow list.

## 5.2.7 Ensure sshd ClientAliveInterval and ClientAliveCountMax are configured

Level: L1

Edit the /etc/ssh/sshd_config file to set the ClientAliveInterval and
ClientAliveCountMax parameters to a value greater than 0, and follows local site
policy above any Match entries.
Example:

```text
ClientAliveInterval 15
ClientAliveCountMax 3
```

## 5.2.8 Ensure sshd DisableForwarding is enabled

Level: L2

Edit the /etc/ssh/sshd_config file to set the DisableForwarding parameter to yes
as follows:

```text
DisableForwarding yes
```

## 5.2.9 Ensure sshd GSSAPIAuthentication is disabled

Level: L2

Edit the /etc/ssh/sshd_config file to set the GSSAPIAuthentication parameter to
no above any Match entries as follows:

```text
GSSAPIAuthentication no
```

## 5.2.10 Ensure sshd HostbasedAuthentication is disabled

Level: L1

Edit the /etc/ssh/sshd_config file to set the HostbasedAuthentication parameter
to no above any Match entries as follows:

```text
HostbasedAuthentication no
```

## 5.2.11 Ensure sshd IgnoreRhosts is enabled

Level: L1

Edit the /etc/ssh/sshd_config file to set the IgnoreRhosts parameter to yes as
follows:

```text
IgnoreRhosts yes
```

## 5.2.12 Ensure sshd KexAlgorithms is configured

Level: L1

Edit the /etc/ssh/sshd_config file and add/modify the KexAlgorithms line to contain
a comma separated allow list of the site approved (strong) KexAlgorithms:
Example:

```text
KexAlgorithms curve25519-sha256,curve25519-sha256@libssh.org,ecdh-sha2-nistp256,ecdh-sha2-nistp384,ecdh-sha2-nistp521,diffie-hellman-group-exchange-sha256,diffie-hellman-group16-sha512,diffie-hellman-group18-sha512,diffie-hellman-group14-sha256
```

## 5.2.13 Ensure sshd LoginGraceTime is configured

Level: L1

Edit the /etc/ssh/sshd_config file to set the LoginGraceTime parameter to 60
seconds or less as follows:

```text
LoginGraceTime 60
```

## 5.2.14 Ensure sshd LogLevel is configured

Level: L1

Edit the /etc/ssh/sshd_config file to set the LogLevel parameter to VERBOSE or
INFO above any Match entries as follows:

```text
LogLevel VERBOSE
   - OR -
LogLevel INFO
```

## 5.2.15 Ensure sshd MACs are configured

Level: L1

1. Edit the /etc/ssh/sshd_config file and add/modify the MACs line to contain a
comma separated allow list of the site unapproved (strong) MACs:
Example:

```text
MACs hmac-sha2-256-etm@openssh.com,hmac-sha2-512-etm@openssh.com,hmac-sha1-etm@openssh.com,hmac-sha2-256,hmac-sha2-512,hmac-sha1
```

2. - IF - CVE-2023-48795 has not been reviewed and addressed, the following etm
MACs should be added to the exclude list: hmac-sha1-etm@openssh.com,hmac-
sha2-256-etm@openssh.com,hmac-sha2-512-etm@openssh.com

## 5.2.16 Ensure sshd MaxAuthTries is configured

Level: L1

Edit the /etc/ssh/sshd_config file to set the MaxAuthTries parameter to 4 or less
above any Match entries as follows:

```text
MaxAuthTries 4
```

## 5.2.17 Ensure sshd MaxSessions is configured

Level: L1

Edit the /etc/ssh/sshd_config file to set the MaxSessions parameter to 10 or less
above any Match entries as follows:

```text
MaxSessions 10
```

## 5.2.18 Ensure sshd MaxStartups is configured

Level: L1

Edit the /etc/ssh/sshd_config file to set the MaxStartups parameter to 10:30:60 or
more restrictive as follows:

```text
MaxStartups 10:30:60
```

## 5.2.19 Ensure sshd PermitEmptyPasswords is disabled

Level: L1

Edit /etc/ssh/sshd_config and set the PermitEmptyPasswords parameter to no
above any Match entries as follows:

```text
PermitEmptyPasswords no
```

## 5.2.20 Ensure sshd PermitRootLogin is disabled

Level: L1

Edit the /etc/ssh/sshd_config file to set the PermitRootLogin parameter to no
above any Match entries as follows:

```text
PermitRootLogin no
```

## 5.2.21 Ensure sshd PermitUserEnvironment is disabled

Level: L1

Edit the /etc/ssh/sshd_config file to set the PermitUserEnvironment parameter to
no as follows:

```text
PermitUserEnvironment no
```

## 5.2.22 Ensure sshd UsePAM is enabled

Level: L1

Edit the /etc/ssh/sshd_config file to set the UsePAM parameter to yes as follows:

```text
UsePAM yes
```

## 5.3.1 Ensure sudo is installed

Level: L1

Run the following command to install sudo

```text
# yum install sudo
```

## 5.3.2 Ensure sudo commands use pty

Level: L1

Edit the file /etc/sudoers with visudo or a file in /etc/sudoers.d/ with visudo -f
\<PATH_TO_FILE\> and add the following line:

```text
Defaults use_pty
```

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

## 5.3.3 Ensure sudo log file exists

Level: L1

Edit the file /etc/sudoers or a file in /etc/sudoers.d/ with visudo or visudo -f \<PATH
TO FILE\> and add the following line:

```text
Defaults  logfile="<PATH TO CUSTOM LOG FILE>"
```

Example

```text
Defaults logfile="/var/log/sudo.log"
```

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

## 5.3.4 Ensure users must provide password for escalation

Level: L2

Based on the outcome of the audit procedure, use visudo -f \<PATH TO FILE\> to edit
the relevant sudoers file.
Remove any line with occurrences of NOPASSWD tags in the file.

## 5.3.5 Ensure re-authentication for privilege escalation is not disabled globally

Level: L1

Configure the operating system to require users to reauthenticate for privilege
escalation.
Based on the outcome of the audit procedure, use visudo -f \<PATH TO FILE\> to edit
the relevant sudoers file.
Remove any occurrences of !authenticate tags in the file(s).

## 5.3.6 Ensure sudo authentication timeout is configured correctly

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

## 5.3.7 Ensure access to the su command is restricted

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

## 5.4.1.1 Ensure latest version of pam is installed

Level: L1

- IF - the version of PAM on the system is less that version pam-1.1.8-23.:
Run the following command to update to the latest version of PAM:

```text
# yum upgrade pam
```

## 5.4.1.2 Ensure libpwquality is installed

Level: L1

Run the following command to install libpwquality:

```text
# yum install libpwquality
```

## 5.4.2.1.1 Ensure pam_faillock module is enabled

Level: L1

Edit the files /etc/pam.d/system-auth and /etc/pam.d/password-auth:
Add the following lines to the auth section:

```text
auth        required      pam_faillock.so preauth silent audit deny=5 unlock_time=900 even_deny_root
auth        [default=die] pam_faillock.so authfail audit deny=5 unlock_time=900 even_deny_root
```

The auth sections should look similar to the following example:
WARNING: The ordering on the lines in the auth section is important. The preauth line
needs to below the line auth required pam_env.so and above all password validation
lines. The authfail line needs to be after all password validation lines such as
pam_sss.so. Incorrect order can cause you to be locked out of the system.
Example:

```text
auth        required      pam_env.so
auth        required      pam_faillock.so preauth silent audit deny=5 unlock_time=900 even_deny_root # <- Under "auth required pam_env.so"
auth        sufficient    pam_unix.so try_first_pass
auth        required      pam_faillock.so authfail audit deny=5 unlock_time=900 even_deny_root # <- Last auth line before "auth requisite pam_succeed_if.so"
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

## 5.4.2.1.2 Ensure password failed attempts lockout is configured

Level: L1

Edit the files /etc/pam.d/system-auth and /etc/pam.d/password-auth:
Add the following lines to the auth section:

```text
auth        required      pam_faillock.so preauth silent audit deny=5 unlock_time=900 even_deny_root
auth        required      pam_faillock.so authfail audit deny=5 unlock_time=900 even_deny_root
```

The auth sections should look similar to the following example:
Example:

```text
auth        required      pam_env.so
auth        required      pam_faillock.so preauth silent audit deny=5 unlock_time=900 even_deny_root # <- Under "auth required pam_env.so"
auth        sufficient    pam_unix.so try_first_pass
auth        required      pam_faillock.so authfail audit deny=5 unlock_time=900 even_deny_root # <- Last auth line before "auth requisite pam_succeed_if.so"
auth        requisite     pam_succeed_if.so uid >= 1000 quiet_success
auth        required      pam_deny.so
```

Warning: The ordering on the lines in the auth section is important. The
preauth line needs to below the line auth required pam_env.so and
above all password validation lines. The authfail line needs to be after
all password validation lines such as pam_sss.so. Incorrect order can
cause you to be locked out of the system.

## 5.4.2.1.3 Ensure password unlock time is configured

Level: L1

Edit the files /etc/pam.d/system-auth and /etc/pam.d/password-auth:
Edit the files /etc/pam.d/system-auth and /etc/pam.d/password-auth:
Add the following lines to the auth section:

```text
auth        required      pam_faillock.so preauth silent audit deny=5 unlock_time=900 even_deny_root
auth        required      pam_faillock.so authfail audit deny=5 unlock_time=900 even_deny_root
```

The auth sections should look similar to the following example:
Example:

```text
auth        required      pam_env.so
auth        required      pam_faillock.so preauth silent audit deny=5 unlock_time=900 even_deny_root # <- Under "auth required pam_env.so"
auth        sufficient    pam_unix.so try_first_pass
auth        required      pam_faillock.so authfail audit deny=5 unlock_time=900 even_deny_root # <- Last auth line before "auth requisite pam_succeed_if.so"
auth        requisite     pam_succeed_if.so uid >= 1000 quiet_success
auth        required      pam_deny.so
```

WARNING: The ordering on the lines in the auth section is important. The
preauth line needs to below the line auth required pam_env.so and
above all password validation lines. The authfail line needs to be after
all password validation lines such as pam_sss.so. Incorrect order can
cause you to be locked out of the system.

## 5.4.2.1.4 Ensure password failed attempts lockout includes root account

Level: L2

Edit the files /etc/pam.d/system-auth and /etc/pam.d/password-auth:
Add the following lines to the auth section:

```text
auth        required      pam_faillock.so preauth silent audit deny=5 unlock_time=900 even_deny_root
auth        required      pam_faillock.so authfail audit deny=5 unlock_time=900 even_deny_root
```

The auth sections should look similar to the following example:
Example:

```text
auth        required      pam_env.so
auth        required      pam_faillock.so preauth silent audit deny=5 unlock_time=900 even_deny_root # <- Under "auth required pam_env.so"
auth        sufficient    pam_unix.so try_first_pass
auth        required      pam_faillock.so authfail audit deny=5 unlock_time=900 even_deny_root # <- Last auth line before "auth requisite pam_succeed_if.so"
auth        requisite     pam_succeed_if.so uid >= 1000 quiet_success
auth        required      pam_deny.so
```

WARNING: The ordering on the lines in the auth section is important. The
preauth line needs to below the line auth required pam_env.so and
above all password validation lines. The authfail line needs to be after
all password validation lines such as pam_sss.so. Incorrect order can
cause you to be locked out of the system.

## 5.4.2.2.1 Ensure pam_pwquality module is enabled

Level: L1

Edit the files /etc/pam.d/system-auth and /etc/pam.d/password-auth:
Add the following line to the password section:

```text
password   requisite   pam_pwquality.so try_first_pass local_users_only
```

Example password section:

```text
password    requisite     pam_pwquality.so try_first_pass local_users_only retry=3 #<- added pam_pwquality.so line
password    required      pam_pwhistory.so remember=24 enforce_for_root try_first_pass use_authtok
password    sufficient    pam_unix.so sha512 shadow try_first_pass use_authtok
password    required      pam_deny.so
```

Note: the use_authtok option should exist on all password lines except the first entry
and the pam_deny.so line

## 5.4.2.2.2 Ensure password number of changed characters is configured

Level: L1

Edit or add the following line in /etc/security/pwquality.conf to a value of 2 or
more and meets local site policy:

```text
difok = 2
```

Example:

```text
# sed -ri 's/^\s*difok\s*=/# &/' /etc/security/pwquality.conf
# printf '\n%s' "difok = 2" >> /etc/security/pwquality.conf
```

Run the following script to remove setting difok on the pam_pwquality.so module in
the PAM files:

```text
#!/usr/bin/env bash
{
   for l_pam_file in system-auth password-auth; do
     sed -ri 's/(^\s*password\s+(requisite|required|sufficient)\s+pam_pwquality\.so.*)(\s+difok\s*=\s*\S+)(.*$)/\1\4/' /etc/pam.d/"$l_pam_file"
   done
}
```

## 5.4.2.2.3 Ensure password length is configured

Level: L1

Edit the file /etc/security/pwquality.conf and add or modify the following line to
set password length of 14 or more characters. Ensure that password length conforms to
local site policy:

```text
minlen = 14
```

Run the following script to remove setting minlen on the pam_pwquality.so module in
the PAM files:

```text
#!/usr/bin/env bash
{
   for l_pam_file in system-auth password-auth; do
     sed -ri 's/(^\s*password\s+(requisite|required|sufficient)\s+pam_pwquality\.so.*)(\s+minlen\s*=\s*[0-9]+)(.*$)/\1\4/' /etc/pam.d/"$l_pam_file"
   done
}
```

## 5.4.2.2.4 Ensure password complexity is configured

Level: L1

Edit /etc/security/pwquality.conf and add or modify the following line to set:

```text
minclass = 4
```

--AND/OR--

```text
dcredit = -_N>
ucredit = <N>
ocredit = <N>
lcredit = <N>
```

Example:

```text
# printf '\n%s' "minclass = 4" >> /etc/security/pwquality.conf
```

--AND/OR--

```text
# printf '%s\n' "dcredit = -1" "ucredit = -1" "ocredit = -1" "lcredit = -1" >> /etc/security/pwquality.conf
```

Run the following script to remove setting minclass, dcredit, ucredit, lcredit, and
ocredit on the pam_pwquality.so module in the PAM files

```text
#!/usr/bin/env bash
{
   for l_pam_file in system-auth password-auth; do
     sed -ri 's/(^\s*password\s+(requisite|required|sufficient)\s+pam_pwquality\.so.*)(\s+minclass\s*=\s*\S+)(.*$)/\1\4/' /etc/pam.d/"$l_pam_file"
     sed -ri 's/(^\s*password\s+(requisite|required|sufficient)\s+pam_pwquality\.so.*)(\s+dcredit\s*=\s*\S+)(.*$)/\1\4/' /etc/pam.d/"$l_pam_file"
     sed -ri 's/(^\s*password\s+(requisite|required|sufficient)\s+pam_pwquality\.so.*)(\s+ucredit\s*=\s*\S+)(.*$)/\1\4/' /etc/pam.d/"$l_pam_file"
     sed -ri 's/(^\s*password\s+(requisite|required|sufficient)\s+pam_pwquality\.so.*)(\s+lcredit\s*=\s*\S+)(.*$)/\1\4/' /etc/pam.d/"$l_pam_file"
     sed -ri 's/(^\s*password\s+(requisite|required|sufficient)\s+pam_pwquality\.so.*)(\s+ocredit\s*=\s*\S+)(.*$)/\1\4/' /etc/pam.d/"$l_pam_file"
   done
}
```

## 5.4.2.2.5 Ensure password same consecutive characters is configured

Level: L1

Edit /etc/security/pwquality.conf and add or modify the following line to set
maxrepeat to 3 or less and not 0. Ensure setting conforms to local site policy:

```text
maxrepeat = 3
```

Run the following script to remove setting maxrepeat on the pam_pwquality.so
module in the PAM files:

```text
#!/usr/bin/env bash
{
   for l_pam_file in system-auth password-auth; do
     sed -ri 's/(^\s*password\s+(requisite|required|sufficient)\s+pam_pwquality\.so.*)(\s+maxrepeat\s*=\s*\S+)(.*$)/\1\4/' /etc/pam.d/"$l_pam_file"
   done
}
```

## 5.4.2.2.6 Ensure password dictionary check is enabled

Level: L1

Edit /etc/security/pwquality.conf and comment out or remove any instance of
dictcheck = 0:
Example:

```text
# sed -ri 's/^\s*dictcheck\s*=/# &/' /etc/security/pwquality.conf
```

Run the following script to remove setting dictcheck on the pam_pwquality.so
module in the PAM files:

```text
#!/usr/bin/env bash
{
   for l_pam_file in system-auth password-auth; do
     sed -ri 's/(^\s*password\s+(requisite|required|sufficient)\s+pam_pwquality\.so.*)(\s+dictcheck\s*=\s*\S+)(.*$)/\1\4/' /etc/pam.d/"$l_pam_file"
   done
}
```

## 5.4.2.3.1 Ensure pam_pwhistory module is enabled

Level: L1

Edit the files /etc/pam.d/system-auth and /etc/pam.d/password-auth:
Add the following line to the password section:

```text
password   required   pam_pwhistory.so remember=24 enforce_for_root try_first_pass use_authtok
```

Example password section:

```text
password    requisite     pam_pwquality.so try_first_pass local_users_only retry=3
password    required      pam_pwhistory.so remember=24 enforce_for_root try_first_pass use_authtok
password    sufficient    pam_unix.so sha512 shadow try_first_pass use_authtok
password    required      pam_deny.so
```

Note: the use_authtok option should exist on all password lines except the first entry
and the pam_deny.so line

## 5.4.2.3.2 Ensure password history remember is configured

Level: L1

Edit the files /etc/pam.d/system-auth and /etc/pam.d/password-auth:
Add the following line to the password section:

```text
password    required      pam_pwhistory.so remember=24 enforce_for_root try_first_pass use_authtok
```

Example password section:

```text
password    requisite     pam_pwquality.so try_first_pass local_users_only retry=3
password    required      pam_pwhistory.so remember=24 enforce_for_root try_first_pass use_authtok
password    sufficient    pam_unix.so sha512 shadow try_first_pass use_authtok
password    required      pam_deny.so
```

Note: the use_authtok option should exist on all password lines except the first entry
and the pam_deny.so line

## 5.4.2.3.3 Ensure password history is enforced for the root user

Level: L1

Edit the files /etc/pam.d/system-auth and /etc/pam.d/password-auth:
Add the following line to the password section:

```text
password    required      pam_pwhistory.so remember=24 enforce_for_root try_first_pass use_authtok
```

Example password section:

```text
password    requisite     pam_pwquality.so try_first_pass local_users_only retry=3 #<- added pam_pwquality.so line
password    required      pam_pwhistory.so remember=24 enforce_for_root try_first_pass use_authtok
password    sufficient    pam_unix.so sha512 shadow try_first_pass use_authtok
password    required      pam_deny.so
```

Note: the use_authtok option should exist on all password lines except the first entry
and the pam_deny.so line

## 5.4.2.3.4 Ensure pam_pwhistory includes use_authtok

Level: L1

Edit the files /etc/pam.d/system-auth and /etc/pam.d/password-auth:
Add the following line to the password section:

```text
password    required      pam_pwhistory.so remember=24 enforce_for_root try_first_pass use_authtok
```

Example password section:

```text
password    requisite     pam_pwquality.so try_first_pass local_users_only retry=3 #<- added pam_pwquality.so line
password    required      pam_pwhistory.so remember=24 enforce_for_root try_first_pass use_authtok
password    sufficient    pam_unix.so sha512 shadow try_first_pass use_authtok
password    required      pam_deny.so
```

Note: the use_authtok option should exist on all password lines except the first entry
and the pam_deny.so line

## 5.4.2.4.1 Ensure pam_unix does not include nullok

Level: L1

Run the following command to remove the nullok option from all lines in the
/ect/pam.d/password-auth and /etc/pam.d/system-auth files:

```text
# sed -ri 's/^(.*)(\s+nullok\s*)(.*$)/\1 \3/' /etc/pam.d/{password,system}-auth
```

## 5.4.2.4.2 Ensure pam_unix does not include remember

Level: L1

Edit the files /etc/pam.d/system-auth and /etc/pam.d/password-auth:
Edit the following lines and remove the remember= option:

```text
auth        sufficient   pam_unix.so try_first_pass
account     required     pam_unix.so
password    sufficient   pam_unix.so sha512 shadow try_first_pass use_authtok session     required     pam_unix.so
```

## 5.4.2.4.3 Ensure pam_unix includes a strong password hashing algorithm

Level: L1

Note: This only effects local users and passwords created after updating
the files to use sha512. If it is determined that the password algorithm
being used is not sha512, once it is changed, it is recommended that all
user ID's be immediately expired and forced to change their passwords on
next login.
Edit the files /etc/pam.d/system-auth and /etc/pam.d/password-auth:
Edit the following lines and:
• Add the sha512 argument
• Remove all md5, bigcrypt, sha256, and blowfish arguments

```text
auth        sufficient   pam_unix.so try_first_pass
account     required     pam_unix.so
password    sufficient   pam_unix.so sha512 shadow try_first_pass use_authtok session     required     pam_unix.so
```

## 5.4.2.4.4 Ensure pam_unix includes use_authtok

Level: L1

Edit the files /etc/pam.d/system-auth and /etc/pam.d/password-auth:
Edit the following line and add the use_authtok argument:

```text
password   sufficient   pam_unix.so sha512 shadow try_first_pass use_authtok
```

## 5.5.1.1 Ensure password expiration is configured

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

## 5.5.1.2 Ensure minimum password days is configured

Level: L1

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

## 5.5.1.3 Ensure password expiration warning days is configured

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

## 5.5.1.4 Ensure strong password hashing algorithm is configured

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

## 5.5.1.5 Ensure inactive password lock is configured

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

## 5.5.1.6 Ensure all users last password change date is in the past

Level: L1

Investigate any users with a password change date in the future and correct them.
Locking the account, expiring the password, or resetting the password manually may be
appropriate.

## 5.5.2.1 Ensure root is the only UID 0 account

Level: L1

Run the following command to change the root account UID to 0:

```text
# usermod -u 0 root
```

Modify any users other than root with UID 0 and assign them a new UID.

## 5.5.2.2 Ensure root is the only GID 0 account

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

## 5.5.2.3 Ensure group root is the only GID 0 group

Level: L1

Run the following command to set the root group's GID to 0:

```text
# groupmod -g 0 root
```

Remove any groups other than the root group with GID 0 or assign them a new GID if
appropriate.

## 5.5.2.4 Ensure root account access is controlled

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

## 5.5.2.5 Ensure root path integrity

Level: L1

Correct or justify any:
• Locations that are not directories
• Empty directories (::)
• Trailing (:)
• Current working directory (.)
• Non root owned directories
• Directories that less restrictive than mode 0755

## 5.5.2.6 Ensure root user umask is configured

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

## 5.5.2.7 Ensure system accounts do not have a valid login shell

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
   l_valid_shells="^($(awk -F\/ '($NF != "nologin" && $NF != "false") {print}' /etc/shells | sed -rn '/^\//{s,/,\\\\/,g;p}' | paste -s -d '|' -))$"
   awk -v pat="$l_valid_shells" -F: '($1!~/^(root|halt|sync|shutdown|nfsnobody)$/ && ($3<'"$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)"' || $3 == 65534) && $(NF) ~ pat) {system ("usermod -s '"$(command -v nologin)"' " $1)}' /etc/passwd
}
```

## 5.5.2.8 Ensure accounts without a valid login shell are locked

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
   l_valid_shells="^($(awk -F\/ '($NF != "nologin" && $NF != "false") {print}' /etc/shells | sed -rn '/^\//{s,/,\\\\/,g;p}' | paste -s -d '|' -))$"
   while IFS= read -r l_user; do
      passwd -S "$l_user" | awk '$2 !~ /^L/ {system ("usermod -L " $1)}'
   done < <(awk -v pat="$l_valid_shells" -F: '($1 != "root" && $(NF) !~ pat) {print $1}' /etc/passwd)
}
```

## 5.5.3.1 Ensure nologin is not listed in /etc/shells

Level: L2

Edit /etc/shells and remove any lines that include nologin

## 5.5.3.2 Ensure default user shell timeout is configured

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

## 5.5.3.3 Ensure default user umask is configured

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

## 6.1.1.1 Ensure journald service is active

Level: L1

Run the following commands to unmask, enable, and start systemd-
journald.service

```text
# systemctl unmask systemd-journald.service
# systemctl --now enable systemd-journald.service
```

## 6.1.1.2 Ensure systemd-journal-remote service is not in use

Level: L1

Run the following commands to stop and mask systemd-journal-remote.socket and
systemd-journal-remote.service:

```text
# systemctl stop systemd-journal-remote.socket systemd-journal-remote.service
# systemctl mask systemd-journal-remote.socket systemd-journal-remote.service
```

## 6.1.1.3 Ensure journald Compress is configured

Level: L1

Note: Drop-in configuration files have higher precedence and override the main
configuration file. Files in the *.conf.d/ configuration subdirectories are sorted by their
filename in lexicographic order, regardless of in which of the subdirectories they reside.
When multiple files specify the same option, for options which accept just a single value,
the entry in the file sorted last takes precedence, and for options which accept a list of
values, entries are collected as they occur in the sorted files.
1. Set the following parameter in the [Journal] section in
/etc/systemd/journald.conf or a file in /etc/systemd/journald.conf.d/
ending in .conf:

```text
Compresse=yes
```

Example:

```text
#!/usr/bin/env bash
{
   [ ! -d /etc/systemd/journald.conf.d/ ] && mkdir -p /etc/systemd/journald.conf.d/
   if grep -Psq -- '^\h*\[Journal\]' /etc/systemd/journald.conf.d/60-journald.conf; then
      printf '%s\n' "Compresse=yes" >> /etc/systemd/journald.conf.d/60-journald.conf
   else
      printf '%s\n' "" "[Journal]" "Compresse=yes" >> /etc/systemd/journald.conf.d/60-journald.conf
   fi
}
```

2. - IF - The Compress option was returned by the audit procedure in more than one
file, edit the file or files returned by the audit script as needed to ensure only one
file contains the option in the [Journal] block.
3. Run to following command to update the parameters in the service:

```text
# systemctl reload-or-restart systemd-journald
```

## 6.1.1.4 Ensure journald Storage is configured

Level: L1

Note: Drop-in configuration files have higher precedence and override the main
configuration file. Files in the *.conf.d/ configuration subdirectories are sorted by their
filename in lexicographic order, regardless of in which of the subdirectories they reside.
When multiple files specify the same option, for options which accept just a single value,
the entry in the file sorted last takes precedence, and for options which accept a list of
values, entries are collected as they occur in the sorted files.
1. Set the following parameter in the [Journal] section in
/etc/systemd/journald.conf or a file in /etc/systemd/journald.conf.d/
ending in .conf:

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

2. - IF - The Storage option was returned by the audit procedure in more than one
file, edit the file or files returned by the audit script as needed to ensure only one
file contains the option in the [Journal] block.
3. Run to following command to update the parameters in the service:

```text
# systemctl reload-or-restart systemd-journald
```

## 6.1.1.5 Ensure journald ForwardToSyslog is configured

Level: L1

Note: Drop-in configuration files have higher precedence and override the main
configuration file. Files in the *.conf.d/ configuration subdirectories are sorted by their
filename in lexicographic order, regardless of in which of the subdirectories they reside.
When multiple files specify the same option, for options which accept just a single value,
the entry in the file sorted last takes precedence, and for options which accept a list of
values, entries are collected as they occur in the sorted files.
1. Set the following parameter in the [Journal] section in
/etc/systemd/journald.conf or a file in /etc/systemd/journald.conf.d/
ending in .conf:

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
      printf '%s\n' "" "[Journal]" "ForwardToSyslog=yes" >> /etc/systemd/journald.conf.d/60-journald.conf
   fi
}
```

2. - IF - The ForwardToSyslog option was returned by the audit procedure in more
than one file, edit the file or files returned by the audit script as needed to ensure
only one file contains the option in the [Journal] block.
3. Run to following command to update the parameters in the service:

```text
# systemctl reload-or-restart systemd-journald
```

## 6.1.1.6 Ensure journald log file rotation is configured

Level: L1

1. Edit /etc/systemd/journald.conf or a file ending in .conf the
/etc/systemd/journald.conf.d/ directory. Set the following parameters in
the [Journal] section to ensure logs are rotated according to site policy. The
settings should be carefully understood as there are specific edge cases and
prioritization of parameters.
Example Configuration:

```text
[Journal]
SystemMaxUse=1G
SystemKeepFree=500M
RuntimeMaxUse=200M
RuntimeKeepFree=50M
MaxFileSec=1month
```

2. - IF - The same option was returned in more than one file, edit the file or files
returned by the audit script as needed to ensure only one file contains the option
in the [Journal] block.
3. Run to following command to update the parameters in the service:

```text
# systemctl reload-or-restart systemd-journald
```

## 6.1.1.7 Ensure journald log file access is configured

Level: L1

If the default configuration is not appropriate for the site specific requirements, copy
/usr/lib/tmpfiles.d/systemd.conf to /etc/tmpfiles.d/systemd.conf and
modify as required. Requirements is either 0640 or site policy if that is less restrictive.

## 6.1.2.1 Ensure rsyslog is installed

Level: L1

Run the following command to install rsyslog:

```text
# yum install rsyslog
```

## 6.1.2.2 Ensure rsyslog service is enabled and active

Level: L1

- IF - rsyslog is being used for logging on the system:
Run the following commands to unmask, enable, and start rsyslog.service:

```text
# systemctl unmask rsyslog.service
# systemctl enable rsyslog.service
# systemctl start rsyslog.service
```

## 6.1.2.3 Ensure rsyslog log file creation mode is configured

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

## 6.1.2.4 Ensure rsyslog logging is configured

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

## 6.1.2.5 Ensure rsyslog is configured to send logs to a remote log host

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

## 6.1.2.6 Ensure rsyslog is not configured to receive logs from a remote client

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

## 6.1.2.7 Ensure logrotate is configured

Level: L1

Edit /etc/logrotate.conf and /etc/logrotate.d/* to ensure logs are rotated
according to site policy.

## 6.1.3.1 Ensure access to all logfiles has been configured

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
               *.journal | *.journal~)
                  perm_mask='0137' l_rperms="u-x,g-wx,o-rwx" l_auser="root" l_agroup="(root|systemd-journal)"
                  f_file_test_fix ;;
               *)
                  perm_mask='0133' l_rperms="u-x,g-wx,o-rwx" l_auser="(root|syslog)" l_agroup="(root|adm)"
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

Note: You may also need to change the configuration for your logging
software or services for any logs that had incorrect permissions. If there
are services that log to other locations, ensure that those log files have the
appropriate access configured.

## 6.2.1.1 Ensure auditd packages are installed

Level: L2

Run the following command to install audit and audit-libs:

```text
# yum install audit audit-libs
```

## 6.2.1.2 Ensure auditing for processes that start prior to auditd is enabled

Level: L2

1. Run the following command to update the grub2 configuration with audit=1:

```text
# grubby --update-kernel ALL --args 'audit=1'
```

2. Edit /etc/default/grub and add audit=1 to the
GRUB_CMDLINE_LINUX_DEFAULT= line between the opening and closing double
quotes:
Example:

```text
GRUB_CMDLINE_LINUX_DEFAULT="quiet audit=1"
```

Note: Other parameters may also be listed

## 6.2.1.3 Ensure audit_backlog_limit is sufficient

Level: L2

1. Run the following command to add audit_backlog_limit=\<BACKLOG SIZE\> to
GRUB_CMDLINE_LINUX:

```text
# grubby --update-kernel ALL --args 'audit_backlog_limit=<BACKLOG SIZE>'
```

Example:

```text
# grubby --update-kernel ALL --args 'audit_backlog_limit=8192'
```

2. Edit /etc/default/grub and add audit_backlog_limit=\<BACKLOG SIZE\> to
the GRUB_CMDLINE_LINUX_DEFAULT= line between the opening and closing
double quotes:
Example:

```text
GRUB_CMDLINE_LINUX_DEFAULT="quiet audit_backlog_limit=8192"
```

Note: Other parameters may also be listed

## 6.2.1.4 Ensure auditd service is enabled and active

Level: L2

Run the following commands to unmask, enable and start auditd:

```text
# systemctl unmask auditd
# systemctl enable auditd
# systemctl start auditd
```

## 6.2.2.1 Ensure audit log storage size is configured

Level: L2

Set the following parameter in /etc/audit/auditd.conf in accordance with site
policy:

```text
max_log_file = <MB>
```

## 6.2.2.2 Ensure audit logs are not automatically deleted

Level: L2

Set the following parameter in /etc/audit/auditd.conf:

```text
max_log_file_action = keep_logs
```

## 6.2.2.3 Ensure system is disabled when audit logs are full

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

## 6.2.2.4 Ensure system warns when audit logs are low on space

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

## 6.2.3.1 Ensure changes to system administration scope (sudoers) is collected

Level: L2

Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules extension,
with the relevant rules to monitor scope changes for system administrators.
Example:

```text
# printf '%s\n' "-w /etc/sudoers -p wa -k scope" "-w /etc/sudoers.d -p wa -k scope" >> /etc/audit/rules.d/50-scope.rules
```

Merge and load the rules into active configuration:

```text
# augenrules --load
```

Check if reboot is required.

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.2.3.2 Ensure actions as another user are always logged

Level: L2

Create audit rules
Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules extension,
with the relevant rules to monitor elevated privileges.
Example:

```text
# printf "
-a always,exit -F arch=b64 -C euid!=uid -F auid!=unset -S execve -k user_emulation
-a always,exit -F arch=b32 -C euid!=uid -F auid!=unset -S execve -k user_emulation
" >> /etc/audit/rules.d/50-user_emulation.rules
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

## 6.2.3.3 Ensure events that modify the sudo log file are collected

Level: L2

Note: This recommendation requires that the sudo logfile is configured. See guidance
provided in the recommendation "Ensure sudo log file exists"
Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules extension,
with the relevant rules to monitor events that modify the sudo log file.
Example:

```text
# {
SUDO_LOG_FILE=$(grep -r logfile /etc/sudoers* | sed -e 's/.*logfile=//;s/,? .*//' -e 's/"//g')
[ -n "${SUDO_LOG_FILE}" ] && printf "
-w ${SUDO_LOG_FILE} -p wa -k sudo_log_file
" >> /etc/audit/rules.d/50-sudo.rules || printf "ERROR: Variable 'SUDO_LOG_FILE' is unset.\n"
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

## 6.2.3.4 Ensure events that modify date and time information are collected

Level: L2

Create audit rules
Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules extension,
with the relevant rules to monitor events that modify date and time information.
Example:

```text
# printf "
-a always,exit -F arch=b64 -S adjtimex,settimeofday -k time-change
-a always,exit -F arch=b32 -S adjtimex,settimeofday -k time-change
-a always,exit -F arch=b64 -S clock_settime -F a0=0x0 -k time-change
-a always,exit -F arch=b32 -S clock_settime -F a0=0x0 -k time-change
-w /etc/localtime -p wa -k time-change
" >> /etc/audit/rules.d/50-time-change.rules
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

## 6.2.3.5 Ensure events that modify the system's network environment are collected

Level: L2

Create audit rules
Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules extension,
with the relevant rules to monitor events that modify the system's network environment.
Example:

```text
# printf "
-a always,exit -F arch=b64 -S sethostname,setdomainname -k system-locale
-a always,exit -F arch=b32 -S sethostname,setdomainname -k system-locale
-w /etc/issue -p wa -k system-locale
-w /etc/issue.net -p wa -k system-locale
-w /etc/hosts -p wa -k system-locale
-w /etc/hostname -p wa -k system-locale
-w /etc/sysconfig/network -p wa -k system-locale
-w /etc/sysconfig/network-scripts/ -p wa -k system-locale
-w /etc/NetworkManager -p wa -k system-locale
" >> /etc/audit/rules.d/50-system_locale.rules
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

## 6.2.3.6 Ensure use of privileged commands are collected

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
    readarray -t DATA < <(find "${PARTITION}" -xdev -perm /6000 -type f | awk -v UID_MIN=${UID_MIN} '{print "-a always,exit -F path=" $1 " -F perm=x -F
auid>="UID_MIN" -F auid!=unset -k privileged" }')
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

## 6.2.3.7 Ensure unsuccessful file access attempts are collected

Level: L2

Create audit rules
Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules extension,
with the relevant rules to monitor unsuccessful file access attempts.
Example:

```text
# {
UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
[ -n "${UID_MIN}" ] && printf "
-a always,exit -F arch=b64 -S creat,open,openat,truncate,ftruncate -F exit=-EACCES -F auid>=${UID_MIN} -F auid!=unset -k access
-a always,exit -F arch=b64 -S creat,open,openat,truncate,ftruncate -F exit=-EPERM -F auid>=${UID_MIN} -F auid!=unset -k access
-a always,exit -F arch=b32 -S creat,open,openat,truncate,ftruncate -F exit=-EACCES -F auid>=${UID_MIN} -F auid!=unset -k access
-a always,exit -F arch=b32 -S creat,open,openat,truncate,ftruncate -F exit=-EPERM -F auid>=${UID_MIN} -F auid!=unset -k access
" >> /etc/audit/rules.d/50-access.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}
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

## 6.2.3.8 Ensure events that modify user/group information are collected

Level: L2

Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules extension,
with the relevant rules to monitor events that modify user/group information.
Example:

```text
# printf "
-w /etc/group -p wa -k identity
-w /etc/passwd -p wa -k identity
-w /etc/gshadow -p wa -k identity
-w /etc/shadow -p wa -k identity
-w /etc/security/opasswd -p wa -k identity
-w /etc/nsswitch.conf -p wa -k identity
-w /etc/pam.conf -p wa -k identity
-w /etc/pam.d -p wa -k identity
" >> /etc/audit/rules.d/50-identity.rules
```

Merge and load the rules into active configuration:

```text
# augenrules --load
```

Check if reboot is required.

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.2.3.9 Ensure discretionary access control permission modification events are collected

Level: L2

Create audit rules
Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules extension,
with the relevant rules to monitor discretionary access control permission modification
events.
Example:

```text
# {
UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
[ -n "${UID_MIN}" ] && printf "
-a always,exit -F arch=b64 -S chmod,fchmod,fchmodat -F auid>=${UID_MIN} -F auid!=unset -F key=perm_mod
-a always,exit -F arch=b64 -S chown,fchown,lchown,fchownat -F
auid>=${UID_MIN} -F auid!=unset -F key=perm_mod
-a always,exit -F arch=b32 -S chmod,fchmod,fchmodat -F auid>=${UID_MIN} -F auid!=unset -F key=perm_mod
-a always,exit -F arch=b32 -S lchown,fchown,chown,fchownat -F
auid>=${UID_MIN} -F auid!=unset -F key=perm_mod
-a always,exit -F arch=b64 -S setxattr,lsetxattr,fsetxattr,removexattr,lremovexattr,fremovexattr -F
auid>=${UID_MIN} -F auid!=unset -F key=perm_mod
-a always,exit -F arch=b32 -S setxattr,lsetxattr,fsetxattr,removexattr,lremovexattr,fremovexattr -F
auid>=${UID_MIN} -F auid!=unset -F key=perm_mod
" >> /etc/audit/rules.d/50-perm_mod.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}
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

## 6.2.3.10 Ensure successful file system mounts are collected

Level: L2

Create audit rules
Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules extension,
with the relevant rules to monitor successful file system mounts.
Example:

```text
# {
UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
[ -n "${UID_MIN}" ] && printf "
-a always,exit -F arch=b32 -S mount -F auid>=$UID_MIN -F auid!=unset -k mounts
-a always,exit -F arch=b64 -S mount -F auid>=$UID_MIN -F auid!=unset -k mounts
" >> /etc/audit/rules.d/50-mounts.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}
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

## 6.2.3.11 Ensure session initiation information is collected

Level: L2

Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules extension,
with the relevant rules to monitor session initiation information.
Example:

```text
# printf "
-w /var/run/utmp -p wa -k session
-w /var/log/wtmp -p wa -k session
-w /var/log/btmp -p wa -k session
" >> /etc/audit/rules.d/50-session.rules
```

Merge and load the rules into active configuration:

```text
# augenrules --load
```

Check if reboot is required.

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.2.3.12 Ensure login and logout events are collected

Level: L2

Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules extension,
with the relevant rules to monitor login and logout events.
Example:

```text
# printf "
-w /var/log/lastlog -p wa -k logins
-w /var/run/faillock -p wa -k logins
" >> /etc/audit/rules.d/50-login.rules
```

Merge and load the rules into active configuration:

```text
# augenrules --load
```

Check if reboot is required.

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.2.3.13 Ensure file deletion events by users are collected

Level: L2

Create audit rules
Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules extension,
with the relevant rules to monitor file deletion events by users.
Example:

```text
# {
UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
[ -n "${UID_MIN}" ] && printf "
-a always,exit -F arch=b64 -S rename,unlink,unlinkat,renameat -F
auid>=${UID_MIN} -F auid!=unset -F key=delete
-a always,exit -F arch=b32 -S rename,unlink,unlinkat,renameat -F
auid>=${UID_MIN} -F auid!=unset -F key=delete
" >> /etc/audit/rules.d/50-delete.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}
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

## 6.2.3.14 Ensure events that modify the system's Mandatory Access Controls are collected

Level: L2

Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules extension,
with the relevant rules to monitor events that modify the system's Mandatory Access
Controls.
Example:

```text
# printf "
-w /etc/selinux -p wa -k MAC-policy
-w /usr/share/selinux -p wa -k MAC-policy
" >> /etc/audit/rules.d/50-MAC-policy.rules
```

Merge and load the rules into active configuration:

```text
# augenrules --load
```

Check if reboot is required.

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.2.3.15 Ensure successful and unsuccessful attempts to use the chcon command are collected

Level: L2

Create audit rules
Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules extension,
with the relevant rules to monitor successful and unsuccessful attempts to use the
chcon command.
Example:

```text
# {
 UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
 [ -n "${UID_MIN}" ] && printf "
-a always,exit -F path=/usr/bin/chcon -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k perm_chng
" >> /etc/audit/rules.d/50-perm_chng.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}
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

## 6.2.3.16 Ensure successful and unsuccessful attempts to use the setfacl command are collected

Level: L2

Create audit rules
Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules extension,
with the relevant rules to monitor successful and unsuccessful attempts to use the
setfacl command.
Example:

```text
# {
 UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
 [ -n "${UID_MIN}" ] && printf "
-a always,exit -F path=/usr/bin/setfacl -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k perm_chng
" >> /etc/audit/rules.d/50-perm_chng.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}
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

## 6.2.3.17 Ensure successful and unsuccessful attempts to use the chacl command are collected

Level: L2

Create audit rules
Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules extension,
with the relevant rules to monitor successful and unsuccessful attempts to use the
chacl command.
Example:

```text
# {
 UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
 [ -n "${UID_MIN}" ] && printf "
-a always,exit -F path=/usr/bin/chacl -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k perm_chng
" >> /etc/audit/rules.d/50-perm_chng.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}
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

## 6.2.3.18 Ensure successful and unsuccessful attempts to use the usermod command are collected

Level: L2

Create audit rules
Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules extension,
with the relevant rules to monitor successful and unsuccessful attempts to use the
usermod command.
Example:

```text
# {
 UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
 [ -n "${UID_MIN}" ] && printf "
-a always,exit -F path=/usr/sbin/usermod -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k usermod
" >> /etc/audit/rules.d/50-usermod.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}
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

## 6.2.3.19 Ensure kernel module loading unloading and modification is collected

Level: L2

Create audit rules
Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules extension,
with the relevant rules to monitor kernel module modification.
Example:

```text
#!/usr/bin/env bash
{
  UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
  [ -n "${UID_MIN}" ] && printf "
  -a always,exit -F arch=b64 -S init_module,finit_module,delete_module,create_module,query_module -F
auid>=${UID_MIN} -F auid!=unset -k kernel_modules
  -a always,exit -F path=/usr/bin/kmod -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k kernel_modules
  " >> /etc/audit/rules.d/50-kernel_modules.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}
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

## 6.2.3.20 Ensure the audit configuration is loaded regardless of errors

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

## 6.2.3.21 Ensure the audit configuration is immutable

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

## 6.2.3.22 Ensure the running and on disk configuration is the same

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

## 6.2.4.1 Ensure the audit log file directory mode is configured

Level: L2

Run the following command to configure the audit log directory to have a mode of
"0750" or less permissive:

```text
# chmod g-w,o-rwx "$(dirname "$(awk -F= '/^\s*log_file\s*/{print $2}' /etc/audit/auditd.conf | xargs)")"
```

## 6.2.4.2 Ensure audit log files mode is configured

Level: L2

Run the following command to remove more permissive mode than 0640 from audit log
files:

```text
# [ -f /etc/audit/auditd.conf ] && find "$(dirname $(awk -F "=" '/^\s*log_file/ {print $2}' /etc/audit/auditd.conf | xargs))" -type f -perm /0137 -exec chmod u-x,g-wx,o-rwx {} +
```

## 6.2.4.3 Ensure audit log files owner is configured

Level: L2

Run the following command to configure the audit log files to be owned by the root
user:

```text
# [ -f /etc/audit/auditd.conf ] && find "$(dirname $(awk -F "=" '/^\s*log_file/ {print $2}' /etc/audit/auditd.conf | xargs))" -type f ! -user root -exec chown root {} +
```

## 6.2.4.4 Ensure audit log files group owner is configured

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

## 6.2.4.5 Ensure audit configuration files mode is configured

Level: L2

Run the following command to remove more permissive mode than 0640 from the audit
configuration files:

```text
# find /etc/audit/ -type f \( -name '*.conf' -o -name '*.rules' \) -exec chmod u-x,g-wx,o-rwx {} +
```

## 6.2.4.6 Ensure audit configuration files owner is configured

Level: L2

Run the following command to change ownership to root user:

```text
# find /etc/audit/ -type f \( -name '*.conf' -o -name '*.rules' \) ! -user root -exec chown root {} +
```

## 6.2.4.7 Ensure audit configuration files group owner is configured

Level: L2

Run the following command to change group to root:

```text
# find /etc/audit/ -type f \( -name '*.conf' -o -name '*.rules' \) ! -group root -exec chgrp root {} +
```

## 6.2.4.8 Ensure audit tools mode is configured

Level: L2

Run the following command to remove more permissive mode from the audit tools:

```text
# chmod go-w /sbin/auditctl /sbin/aureport /sbin/ausearch /sbin/autrace /sbin/auditd /sbin/augenrules
```

## 6.2.4.9 Ensure audit tools owner is configured

Level: L2

Run the following command to change the owner of the audit tools to the root user:

```text
# chown root /sbin/auditctl /sbin/aureport /sbin/ausearch /sbin/autrace /sbin/auditd /sbin/augenrules
```

## 6.2.4.10 Ensure audit tools group owner is configured

Level: L2

Run the following command to change group ownership to the group root:

```text
# chgrp root /sbin/auditctl /sbin/aureport /sbin/ausearch /sbin/autrace /sbin/auditd /sbin/augenrules
```

## 6.3.1 Ensure AIDE is installed

Level: L1

Run the following command to install aide:

```text
# yum install aide
```

Configure aide as appropriate for your environment. Consult the aide documentation
for options.
Initialize aide:
Run the following commands:

```text
# aide --init
# mv /var/lib/aide/aide.db.new.gz /var/lib/aide/aide.db.gz
```

## 6.3.2 Ensure filesystem integrity is regularly checked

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

## 6.3.3 Ensure cryptographic mechanisms are used to protect the integrity of audit tools

Level: L1

Run the following command to determine the absolute path to the non-symlinked
version on the audit tools:

```text
# readlink -e /sbin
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

Example script

```text
#! /usr/bin/env bash
{
   a_files=("auditctl" "auditd" "ausearch" "aureport" "autrace" "augenrules")
   l_dir="$(readlink -e /sbin || readlink -e /usr/sbin)" a_out=()
   for l_file in "${a_files[@]}"; do
      [ -f "$l_dir/$l_file" ] && a_out+=("$l_dir/$l_file p+i+n+u+g+s+b+acl+xattrs+sha512")
   done
   [ "${#a_out[@]}" -gt 0 ] && printf '%s\n' "" "# Audit Tools" "${a_out[@]}" >> /etc/aide.conf
}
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

## 7.1.1 Ensure access to /etc/passwd is configured

Level: L1

Run the following commands to remove excess permissions, set owner, and set group
on /etc/passwd:

```text
# chmod u-x,go-wx /etc/passwd
# chown root:root /etc/passwd
```

## 7.1.2 Ensure access to /etc/passwd- is configured

Level: L1

Run the following commands to remove excess permissions, set owner, and set group
on /etc/passwd-:

```text
# chmod u-x,go-wx /etc/passwd-
# chown root:root /etc/passwd-
```

## 7.1.3 Ensure access to /etc/group is configured

Level: L1

Run the following commands to remove excess permissions, set owner, and set group
on /etc/group:

```text
# chmod u-x,go-wx /etc/group
# chown root:root /etc/group
```

## 7.1.4 Ensure access to /etc/group- is configured

Level: L1

Run the following commands to remove excess permissions, set owner, and set group
on /etc/group-:

```text
# chmod u-x,go-wx /etc/group-
# chown root:root /etc/group-
```

## 7.1.5 Ensure access to /etc/shadow is configured

Level: L1

Run the following commands to set mode, owner, and group on /etc/shadow:

```text
# chown root:root /etc/shadow
# chmod 0000 /etc/shadow
```

## 7.1.6 Ensure access to /etc/shadow- is configured

Level: L1

Run the following commands to set mode, owner, and group on /etc/shadow-:

```text
# chown root:root /etc/shadow-
# chmod 0000 /etc/shadow-
```

## 7.1.7 Ensure access to /etc/gshadow is configured

Level: L1

Run the following commands to set mode, owner, and group on /etc/gshadow:

```text
# chown root:root /etc/gshadow
# chmod 0000 /etc/gshadow
```

## 7.1.8 Ensure access to /etc/gshadow- is configured

Level: L1

Run the following commands to set mode, owner, and group on /etc/gshadow-:

```text
# chown root:root /etc/gshadow-
# chmod 0000 /etc/gshadow-
```

## 7.1.9 Ensure access to /etc/shells is configured

Level: L1

Run the following commands to remove excess permissions, set owner, and set group
on /etc/shells:

```text
# chmod u-x,go-wx /etc/shells
# chown root:root /etc/shells
```

## 7.1.10 Ensure access to /etc/security/opasswd is configured

Level: L1

Run the following commands to remove excess permissions, set owner, and set group
on /etc/security/opasswd and /etc/security/opasswd.old is they exist:

```text
# [ -e "/etc/security/opasswd" ] && chmod u-x,go-rwx /etc/security/opasswd
# [ -e "/etc/security/opasswd" ] && chown root:root /etc/security/opasswd
# [ -e "/etc/security/opasswd.old" ] && chmod u-x,go-rwx /etc/security/opasswd.old
# [ -e "/etc/security/opasswd.old" ] && chown root:root /etc/security/opasswd.old
```

## 7.1.11 Ensure world writable files and directories are secured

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

## 7.1.12 Ensure no files or directories without an owner and a group exist

Level: L1

Remove or set ownership and group ownership of these files and/or directories to an
active user on the system as appropriate.

## 7.1.13 Ensure SUID and SGID files are reviewed

Level: L1

Ensure that no rogue SUID or SGID programs have been introduced into the system.
Review the files returned by the action in the Audit section and confirm the integrity of
these binaries.

## 7.2.1 Ensure accounts in /etc/passwd use shadowed passwords

Level: L1

Run the following command to set accounts to use shadowed passwords and migrate
passwords in /etc/passwd to /etc/shadow:

```text
# pwconv
```

Investigate to determine if the account is logged in and what it is being used for, to
determine if it needs to be forced off.

## 7.2.2 Ensure /etc/shadow password fields are not empty

Level: L1

If any accounts in the /etc/shadow file do not have a password, run the following
command to lock the account until it can be determined why it does not have a
password:

```text
# passwd -l <username>
```

Also, check to see if the account is logged in and investigate what it is being used for to
determine if it needs to be forced off.

## 7.2.3 Ensure all groups in /etc/passwd exist in /etc/group

Level: L1

Analyze the output of the Audit step above and perform the appropriate action to correct
any discrepancies found.

## 7.2.4 Ensure no duplicate UIDs exist

Level: L1

Based on the results of the audit script, establish unique UIDs and review all files owned
by the shared UIDs to determine which UID they are supposed to belong to.

## 7.2.5 Ensure no duplicate GIDs exist

Level: L1

Based on the results of the audit script, establish unique GIDs and review all files
owned by the shared GID to determine which group they are supposed to belong to.

## 7.2.6 Ensure no duplicate user names exist

Level: L1

Based on the results of the audit script, establish unique user names for the users. File
ownerships will automatically reflect the change as long as the users have unique UIDs.

## 7.2.7 Ensure no duplicate group names exist

Level: L1

Based on the results of the audit script, establish unique names for the user groups. File
group ownerships will automatically reflect the change as long as the groups have
unique GIDs.

## 7.2.8 Ensure local interactive user home directories are configured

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

## 7.2.9 Ensure local interactive user dot files access is configured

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
