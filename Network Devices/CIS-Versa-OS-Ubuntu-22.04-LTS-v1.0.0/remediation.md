# Remediation steps - CIS Versa OS Ubuntu 22.04 LTS Benchmark v1.0.0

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
Create a file ending in .conf with install hfs /bin/false in the
/etc/modprobe.d/ directory.
Example:

```text
# printf '%s\n' "" "install hfs /bin/false" >> /etc/modprobe.d/60-hfs.conf
```

Create a file ending in .conf with blacklist hfs in the /etc/modprobe.d/
directory.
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

## 1.1.1.6 Ensure udf kernel module is not available (Automated)

Level: L2

Unload and disable the udf kernel module.
1. Run the following commands to unload the udf kernel module:

```text
# modprobe -r udf 2>/dev/null
# rmmod udf 2>/dev/null
```

2. Perform the following to disable the udf kernel module:
Create a file ending in .conf with install udf /bin/false in the
/etc/modprobe.d/ directory
Example:

```text
# printf '%s\n' "" "install udf /bin/false" >> /etc/modprobe.d/60-udf.conf
```

Create a file ending in .conf with blacklist udf in the /etc/modprobe.d/
directory
Example:

```text
# printf '%s\n' "" "blacklist udf" >> /etc/modprobe.d/60-udf.conf
```

## 1.1.1.7 Ensure unused filesystems kernel modules are not available (Manual)

Level: L1

- IF - the module is available in the running kernel:
Unload the filesystem kernel module from the kernel
Create a file ending in .conf with install filesystem kernel modules /bin/false
in the /etc/modprobe.d/ directory
Create a file ending in .conf with deny list filesystem kernel modules in the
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
Disable a kernel module by modifying the command above for each unused
filesystem kernel module
The example gfs2 must be updated with the appropriate module name for the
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
         modprobe -r "$l_mod_name" 2>/dev/null; rmmod "$l_mod_name" 2>/dev/null
      fi
      if ! grep -Pq -- '\binstall\h+'"${l_mod_name//-/_}"'\h+(\/usr)? \/bin\/(true|false)\b' <<< "${a_showconfig[*]}"; then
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

## 1.1.2.1.1 Ensure /dev/shm is tmpfs or a separate partition (Automated)

Level: L1

For specific configuration requirements of the /dev/shm mount for your environment,
modify /etc/fstab.
Example:

```text
tmpfs /dev/shm tmpfs     defaults,rw,nosuid,nodev,noexec,relatime,size=2G 0 0
```

## 1.1.2.1.2 Ensure nodev option set on /dev/shm partition (Automated)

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

## 1.1.2.1.3 Ensure nosuid option set on /dev/shm partition (Automated)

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

## 1.1.2.1.4 Ensure noexec option set on /dev/shm partition (Automated)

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

## 1.2.1.1 Ensure GPG keys are configured (Manual)

Level: L1

Update your package manager GPG keys in accordance with site policy.

## 1.2.1.2 Ensure package manager repositories are configured (Manual)

Level: L1

Configure your package manager repositories according to site policy.

## 1.2.2.1 Ensure updates, patches, and additional security software are installed (Manual)

Level: L1

Run the following commands to update all packages following local site policy guidance
on applying updates and patches:
Run the following command to update the system with the available patches and
updates:

```text
# apt update
```

Run one of the following commands to apply the updates and patches:

```text
# apt upgrade
```

- OR -

```text
# apt dist-upgrade
```

Note: When running the command apt dist-upgrade that apt has a "smart" conflict
resolution system, and it will attempt to upgrade the most important packages at the
expense of less important ones if necessary. So, dist-upgrade command may
remove some packages.

## 1.3.1.1 Ensure the apparmor packages are installed (Automated)

Level: L1

Run the following command to install apparmor and apparmor-utils:

```text
# apt install apparmor apparmor-utils
```

## 1.3.1.2 Ensure all AppArmor Profiles are not disabled (Automated)

Level: L1

Run the following command to set all profiles to enforce mode:

```text
# aa-enforce /etc/apparmor.d/*
```

- OR -
Run the following command to set all profiles to complain mode:

```text
# aa-complain /etc/apparmor.d/*
```

Note: Any unconfined processes may need to have a profile created or activated for
them and then be restarted

## 1.3.1.3 Ensure all AppArmor Profiles are enforcing (Automated)

Level: L2

Run the following command to set all profiles to enforce mode:

```text
# aa-enforce /etc/apparmor.d/*
```

Note: Any unconfined processes may need to have a profile created or activated for
them and then be restarted

## 1.4.1 Ensure access to bootloader config is configured (Automated)

Level: L1

Run the following commands to set permissions on your grub configuration:

```text
# chown root:root /boot/grub/grub.cfg
# chmod u-x,go-rwx /boot/grub/grub.cfg
```

## 1.5.1 Ensure randomize_va_space is configured (Automated)

Level: L1

1. Review all files ending in .conf in the /etc/sysctl.d directory and comment
out or remove all kernel.randomize_va_space lines that are not
kernel.randomize_va_spacee=2.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="kernel.randomize_va_space" l_grep="${l_option//./\\.}" l_value="2"
   while IFS= read -r -d $'\0' l_file; do
      grep -Poi '\h*'"$l_option"'\h*=\h*\H+\b' "$l_file" \
      | grep -Pivq '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*kernel.yama.ptrace_scope\s*=/s/^/# /' "$l_file"
   done < <(find /etc/sysctl.d/ -type f -name '*.conf' -print0)
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .confand edit
or add the following line:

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

## 1.5.2 Ensure ptrace_scope is configured (Automated)

Level: L1

1. Review all files ending in .conf in the /etc/sysctl.d directory and comment
out or remove all kernel.yama.ptrace_scope lines that are not
kernel.yama.ptrace_scope=1, kernel.yama.ptrace_scope=2, or
kernel.yama.ptrace_scope=3.
Example script:

```text
#!/usr/bin/env bash
{
   l_option="kernel.yama.ptrace_scope" l_grep="${l_option//./\\.}" l_value=" (1|2|3)"
   while IFS= read -r -d $'\0' l_file; do
      grep -Poi '\h*'"$l_option"'\h*=\h*\H+\b' "$l_file" \
      | grep -Pivq '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*kernel.yama.ptrace_scope\s*=/s/^/# /' "$l_file"
   done < <(find /etc/sysctl.d/ -type f -name '*.conf' -print0)
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .confand edit
or add the following line:

```text
kernel.yama.ptrace_scope = 1
```

Example:

```text
# [ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
# printf '%s\n' "" "kernel.yama.ptrace_scope = 1" >> /etc/sysctl.d/60-kernel_sysctl.conf
```

Note: The example uses kernel.yama.ptrace_scope = 1 but value may be set to
1, 2, or 3
3. Run the following command to load all system configuration filles:

```text
# sysctl --system
```

## 1.5.3 Ensure prelink is not installed (Automated)

Level: L1

Run the following command to restore binaries to normal:

```text
# prelink -ua
```

Uninstall prelink using the appropriate package manager or manual installation:

```text
# apt purge prelink
```

## 1.5.4 Ensure Automatic Error Reporting is configured (Automated)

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

## 1.6.1 Ensure GDM is removed (Automated)

Level: L2

Run the following commands to uninstall gdm3 and remove unused dependencies:

```text
# apt purge gdm3
# apt autoremove gdm3
```

## 1.6.2 Ensure GDM login banner is configured (Automated)

Level: L1

- IF - A user profile is already created run the following commands to set and enable the
text banner message on the login screen:

```text
# gsettings set org.gnome.login-screen banner-message-text 'Authorized uses only. All activity may be monitored and reported'
# gsettings set org.gnome.login-screen banner-message-enable true
```

Note:
banner-message-text may be set in accordance with local site policy
gsettings commands in this section MUST be done from a command window
on a graphical desktop or an error will be returned.
The system must be restarted after all gsettings configurations have been set
in order for CIS-CAT Assessor to appropriately assess.
- OR/IF - A user profile does not exist:
1. Create or edit the gdm profile in the /etc/dconf/profile/gdm with the
following lines:

```text
user-db:user
system-db:gdm
file-db:/usr/share/gdm/greeter-dconf-defaults
```

Note: gdm is the name of a dconf database.
2. Create a gdm keyfile for machine-wide settings in /etc/dconf/db/gdm.d/01-
banner-message:

```text
[org/gnome/login-screen]
banner-message-enable=true
banner-message-text='Type the banner message here.'
```

3. Update the system databases

```text
# dconf update
```

Note:
Users must log out and back in again before the system-wide settings take effect.
There is no character limit for the banner message. gnome-shell autodetects
longer stretches of text and enters two column mode.
The banner message cannot be read from an external file.

## 1.6.3 Ensure GDM disable-user-list option is enabled (Automated)

Level: L1

- IF - A user profile exists run the following command to enable the disable-user-
list:

```text
# gsettings set org.gnome.login-screen disable-user-list true
```

Note:
gsettings commands in this section MUST be done from a command window
on a graphical desktop or an error will be returned.
The system must be restarted after all gsettings configurations have been set
in order for CIS-CAT Assessor to appropriately assess.
- OR/IF - A user profile does not exist:
1. Create or edit the gdm profile in /etc/dconf/profile/gdm with the following
lines:

```text
user-db:user
system-db:gdm
file-db:/usr/share/gdm/greeter-dconf-defaults
```

Note: gdm is the name of a dconf database.
2. Create a gdm keyfile for machine-wide settings in /etc/dconf/db/gdm.d/00-
login-screen:

```text
[org/gnome/login-screen]
# Do not show the user list
disable-user-list=true
```

3. Update the system databases:

```text
# dconf update
```

Note: When the user profile is created or changed, the user will need to log out and log
in again before the changes will be applied.

## 1.6.4 Ensure GDM screen locks when the user is idle (Automated)

Level: L1

- IF - A user profile is already created run the following commands to enable screen
locks when the user is idle:

```text
# gsettings set org.gnome.desktop.screensaver lock-delay 5
# gsettings set org.gnome.desktop.session idle-delay 900
# gsettings set org.gnome.desktop.screensaver lock-enabled true
```

Note:
gsettings commands in this section MUST be done from a command window
on a graphical desktop or an error will be returned.
The system must be restarted after all gsettings configurations have been set
in order for CIS-CAT Assessor to appropriately assess.
- OR/IF- A user profile does not exist:
1. Create or edit the user profile in the /etc/dconf/profile/ and verify it
includes the following:

```text
user-db:user
system-db:{NAME_OF_DCONF_DATABASE}
```

Note: local is the name of a dconf database used in the examples.
2. Create the directory /etc/dconf/db/local.d/ if it doesn't already exist:
3. Create the key file /etc/dconf/db/local.d/00-screensaver to provide
information for the local database:
Example key file:

```text
# Specify the dconf path
[org/gnome/desktop/session]
# Number of seconds of inactivity before the screen goes blank
# Set to 0 seconds if you want to deactivate the screensaver.
idle-delay=uint32 180
# Specify the dconf path
[org/gnome/desktop/screensaver]
# Number of seconds after the screen is blank before locking the screen
lock-delay=uint32 0
# Ensure screen locks after inactivity
lock-enabled=true
```

Note: You must include the uint32 along with the integer key values as shown.
4. Run the following command to update the system databases:

```text
# dconf update
```

5. Users must log out and back in again before the system-wide settings take effect.

## 1.6.5 Ensure GDM screen locks cannot be overridden (Automated)

Level: L1

1. To prevent the user from overriding these settings, create the file
/etc/dconf/db/local.d/locks/00-screensaver with the following
content:

```text
# Lock desktop screensaver settings
/org/gnome/desktop/session/idle-delay
/org/gnome/desktop/screensaver/lock-delay
/org/gnome/desktop/screensaver/lock-enabled
```

2. Update the system databases:

```text
# dconf update
```

Note:
A user profile must exist in order to apply locks. If a user profile does not exist
review the remediation steps in the previous recommendation.
Users must log out and back in again before the system-wide settings take effect.

## 1.6.6 Ensure GDM automatic mounting of removable media is disabled (Automated)

Level: L1 Server , L2 Workstation

- IF - A user profile exists run the following commands to ensure automatic mounting is
disabled:

```text
# gsettings set org.gnome.desktop.media-handling automount false
# gsettings set org.gnome.desktop.media-handling automount-open false
```

Note:
gsettings commands in this section MUST be done from a command window
on a graphical desktop or an error will be returned.
The system must be restarted after all gsettings configurations have been set
in order for CIS-CAT Assessor to appropriately assess.
- OR/IF - A user profile does not exist:
1. Create a file /etc/dconf/db/local.d/00-media-automount with following
content:

```text
[org/gnome/desktop/media-handling]
automount=false
automount-open=false
```

2. After creating the file, apply the changes using below command :

```text
# dconf update
```

Note: Users must log out and back in again before the system-wide settings take effect.

## 1.6.7 Ensure GDM disabling automatic mounting of removable media is not overridden (Automated)

Level: L1 Server , L2 Workstation

1. To prevent the user from overriding these settings, create the file
/etc/dconf/db/local.d/locks/00-media-automount with the following
content:

```text
[org/gnome/desktop/media-handling]
automount=false
automount-open=false
```

2. Update the systems databases:

```text
# dconf update
```

Note:
A user profile must exist in order to apply locks. If a user profile does not exist
review the remediation steps in the previous recommendation.
Users must log out and back in again before the system-wide settings take effect.

## 1.6.8 Ensure GDM autorun-never is enabled (Automated)

Level: L1

- IF - A user profile exist run the following command to set autorun-never to true for
GDM users:

```text
# gsettings set org.gnome.desktop.media-handling autorun-never true
```

Note:
gsettings commands in this section MUST be done from a command window
on a graphical desktop or an error will be returned.
The system must be restarted after all gsettings configurations have been set
in order for CIS-CAT Assessor to appropriately assess.
- OR/IF - A user profile does not exist:
1. create the file /etc/dconf/db/local.d/locks/00-media-autorun with
the following content:

```text
[org/gnome/desktop/media-handling]
autorun-never=true
```

2. Update the systems databases:

```text
# dconf update
```

Note: Users must log out and back in again before the system-wide settings take effect.

## 1.6.9 Ensure GDM autorun-never is not overridden (Automated)

Level: L1

1. To prevent the user from overriding these settings, create the file
/etc/dconf/db/local.d/locks/00-media-autorun with the following
content:

```text
[org/gnome/desktop/media-handling]
autorun-never=true
```

2. Update the systems databases:

```text
# dconf update
```

Note:
A user profile must exist in order to apply locks. If a user profile does not exist
review the remediation steps in the previous recommendation.
Users must log out and back in again before the system-wide settings take effect.

## 1.6.10 Ensure XDMCP is not enabled (Automated)

Level: L1

Edit all files returned by the audit and remove or comment out the Enable=true line in
the [xdmcp] block:
Example file:

```text
# GDM configuration storage
#
# See /usr/share/gdm/gdm.schemas for a list of available options.
[daemon]
# Uncomment the line below to force the login screen to use Xorg
#WaylandEnable=false
#  Enabling automatic login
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
# Enable=true
```

## 1.6.11 Ensure Xwayland is configured (Automated)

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
Run the following commands to stop and mask the avahi-daemon.socket and
avahi-daemon.service:

```text
# systemctl stop avahi-daemon.socket avahi-daemon.service
# systemctl mask avahi-daemon.socket avahi-daemon.service
```

## 2.1.3 Ensure dhcp server services are not in use (Automated)

Level: L1

Run the following commands to stop isc-dhcp-server.service and isc-dhcp-
server6.service and remove the isc-dhcp-server package:

```text
# systemctl stop isc-dhcp-server.service isc-dhcp-server6.service
# apt purge isc-dhcp-server
```

- OR -
- IF - the isc-dhcp-server package is required as a dependency:
Run the following commands to stop and mask isc-dhcp-server.service and
isc-dhcp-server6.service:

```text
# systemctl stop isc-dhcp-server.service isc-dhcp-server6.service
# systemctl mask isc-dhcp-server isc-dhcp-server6.service
```

## 2.1.4 Ensure dns server services are not in use (Automated)

Level: L1

Run the following commands to stop named.service and remove the bind9
package:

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

Run the following commands to stop dnsmasq.service and remove dnsmasq
package:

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

Run the following commands to stop slapd.service and remove the slapd
package:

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

Run one of the following commands to remove dovecot-imapd and dovecot-
pop3d:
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

Run the following command to stop nfs-server.service and remove nfs-
kernel-server package:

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

Run the following commands to stop cups.socket and cups.service, and remove
the cups package:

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

Run the following commands to stop rsync.service, and remove the rsync
package:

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

Run the following commands to stop snmpd.service and remove the snmpd
package:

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

## 2.1.16 Ensure tftp server services are not in use (Automated)

Level: L1

Run the following commands to stop tftpd-hpa.service, and remove the tftpd-
hpa package:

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

## 2.1.17 Ensure web proxy server services are not in use (Automated)

Level: L1

Run the following commands to stop squid.service and remove the squid
package:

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

## 2.1.18 Ensure web server services are not in use (Automated)

Level: L1

Run the following commands to stop httpd.socket, httpd.service and remove
the apache2 package:

```text
# systemctl stop apache2.socket apache2.service
# apt purge apache2
```

Run the following commands to stop nginx.service and remove the nginx
package:

```text
# systemctl stop nginx.service
# apt purge nginx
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

## 2.1.19 Ensure xinetd services are not in use (Automated)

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

## 2.1.20 Ensure X window server services are not in use (Automated)

Level: L2

- IF - a Graphical Desktop Manager or X-Windows server is not required and approved
by local site policy:
Run the following command to remove the X Windows Server package:

```text
# apt purge xserver-common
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
This recommendation is designed around the postfix mail server.
Depending on your environment you may have an alternative MTA installed such
as exim4 or sendmail. If this is the case consult the documentation for your
installed MTA to configure the recommended state.

## 2.1.22 Ensure only approved services are listening on a network interface (Manual)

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

## 2.2.4 Ensure ldap client is not installed (Automated)

Level: L1

Uninstall ldap-utils:

```text
# apt purge ldap-utils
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
Subsection: Configure chrony should be followed
Subsection: Configure systemd-timesyncd should be skipped
2. systemd-timesyncd
Run the following command to remove the chrony package:

```text
# apt purge chrony
# apt autoremove chrony
```

Note:
Subsection: Configure systemd-timesyncd should be followed
Subsection: Configure chrony should be skipped

## 2.3.2.1 Ensure systemd-timesyncd is enabled and running (Automated)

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

## 2.3.3.1 Ensure chrony is configured with authorized timeserver (Automated)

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

## 3.2.1 Ensure dccp kernel module is not available (Automated)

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

Create a file ending in .conf with blacklist dccp in the /etc/modprobe.d/
directory
Example:

```text
# printf '\n%s\n' "blacklist dccp" >> /etc/modprobe.d/60-dccp.conf
```

## 3.2.2 Ensure tipc kernel module is not available (Automated)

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

Create a file ending in .conf with blacklist tipc in the /etc/modprobe.d/
directory
Example:

```text
# printf '\n%s\n' "blacklist tipc" >> /etc/modprobe.d/60-tipc.conf
```

## 3.2.3 Ensure rds kernel module is not available (Automated)

Level: L1

Unload and disable the rds kernel module.
1. Run the following commands to unload the rds kernel module:

```text
# modprobe -r rds 2>/dev/null
# rmmod rds 2>/dev/null
```

2. Perform the following to disable the rds kernel module:
Create a file ending in .conf with install rds /bin/false in the
/etc/modprobe.d/ directory
Example:

```text
# printf '\n%s\n' "install rds /bin/false" >> /etc/modprobe.d/60-rds.conf
```

Create a file ending in .conf with blacklist rds in the /etc/modprobe.d/
directory
Example:

```text
# printf '\n%s\n' "blacklist rds" >> /etc/modprobe.d/60-rds.conf
```

## 3.2.4 Ensure sctp kernel module is not available (Automated)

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

Create a file ending in .conf with blacklist sctp in the /etc/modprobe.d/
directory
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

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .confand edit
or add the following line:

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

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .confand edit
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

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .confand edit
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

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .confand edit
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

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .confand edit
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

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .confand edit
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

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .confand edit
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

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .confand edit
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

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .confand edit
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

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .confand edit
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

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .confand edit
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

Note: If the UFW file was the first file listed in the audit, the entry will be commented out
as part of the first step, however updating Uncomplicated Firewall (UFW) may update
this change. In this case the updated entry will supersede the entry being created as
part of this step.
3. Run the following command to load all sysctl configuration filles:

```text
# sysctl --system
```

## 3.3.1.12 Ensure net.ipv4.conf.all.accept_source_route is configured (Automated)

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

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .confand edit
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

Note: If the UFW file was the first file listed in the audit, the entry will be commented out
as part of the first step, however updating Uncomplicated Firewall (UFW) may update
this change. In this case the updated entry will supersede the entry being created as
part of this step.
3. Run the following command to load all sysctl configuration filles:

```text
# sysctl --system
```

## 3.3.1.13 Ensure net.ipv4.conf.default.accept_source_route is configured (Automated)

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

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .confand edit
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

Note: If the UFW file was the first file listed in the audit, the entry will be commented out
as part of the first step, however updating Uncomplicated Firewall (UFW) may update
this change. In this case the updated entry will supersede the entry being created as
part of this step.
3. Run the following command to load all sysctl configuration filles:

```text
# sysctl --system
```

## 3.3.1.14 Ensure net.ipv4.conf.all.log_martians is configured (Automated)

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

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .confand edit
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

Note: If the UFW file was the first file listed in the audit, the entry will be commented out
as part of the first step, however updating Uncomplicated Firewall (UFW) may update
this change. In this case the updated entry will supersede the entry being created as
part of this step.
3. Run the following command to load all sysctl configuration filles:

```text
# sysctl --system
```

## 3.3.1.15 Ensure net.ipv4.conf.default.log_martians is configured (Automated)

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

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .confand edit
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

Note: If the UFW file was the first file listed in the audit, the entry will be commented out
as part of the first step, however updating Uncomplicated Firewall (UFW) may update
this change. In this case the updated entry will supersede the entry being created as
part of this step.
3. Run the following command to load all sysctl configuration filles:

```text
# sysctl --system
```

## 3.3.1.16 Ensure net.ipv4.tcp_syncookies is configured (Automated)

Level: L1

1. Review all files being used by systemd sysctl and comment out or remove all
net.ipv4.tcp_syncookies lines that are not
net.ipv4.tcp_syncookies=1.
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

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .confand edit
or add the following line:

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

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .confand edit
or add the following line:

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
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .confand edit
or add the following line:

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
   grep -Pio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Poi -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Pivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}
```

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .confand edit
or add the following line:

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

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .confand edit
or add the following line:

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

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .confand edit
or add the following line:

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

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .confand edit
or add the following line:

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

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .confand edit
or add the following line:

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

2. Create or edit a file in the /etc/sysctl.d/ directory ending in .confand edit
or add the following line:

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

## 4.1.1 Ensure access to SSH private host key files is configured (Automated)

Level: L1

Run the following script to set mode, ownership, and group on the private SSH host key
files:

```text
#!/usr/bin/env bash
{
   a_output2=() l_pmask="0177"
   l_maxperm="$( printf '%o' $(( 0777 & ~$l_pmask )) )"
   f_file_access_fix()
   {
      while IFS=: read -r l_file_mode l_file_owner l_file_group; do
         a_out2=()
         if [ $(( $l_file_mode & $l_pmask )) -gt 0 ]; then
            a_out2+=("" "    Mode: \"$l_file_mode\"" \
            "    should be mode: \"$l_maxperm\" or more restrictive" \
            "    updating to mode: \"$l_maxperm\"")
            chmod u-x,go-rwx "$l_file"
         fi
         if [ "$l_file_owner" != "root" ]; then
            a_out2+=("" "    Owned by: \"$l_file_owner\"" \
            "    should be owned by \"root\"" \
            "    Changing ownership to \"root\"")
            chown root "$l_file"
         fi
         if [ "$l_file_group" != "root" ]; then
            a_out2+=("" "    Owned by group \"$l_file_group\"" \
            "    should be group owned by: \"root\"" \
            "    Changing group ownership to group: \"root\"")
            chgrp root "$l_file"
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

## 4.1.2 Ensure access to SSH public host key files is configured (Automated)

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
         file "$l_file" | grep -Piq -- '\bopenssh\h+([^#\n\r]+\h+)?public\h+key\b' && f_file_access_fix
      fi
   done < <(find -L /etc/ssh -xdev -type f -print0 2>/dev/null)
   if [ "${#a_output2[@]}" -le "0" ]; then
      printf '%s\n' "" " - No access changes required" ""
   else
      printf '%s\n' " - Remediation results:" "${a_output2[@]}" ""
   fi
}
```

## 4.1.3 Ensure sshd access is configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set one or more of the parameters above any
Include and Match set statements as follows:

```text
AllowUsers <userlist>
 - AND/OR -
AllowGroups <grouplist>
```

Note:
First occurrence of a option takes precedence, Match set statements
withstanding. If Include locations are enabled, used, and order of precedence
is understood in your environment, the entry may be created in a .conf file in a
Include directory.
Be advised that these options are "ANDed" together. If both AllowUsers and
AllowGroups are set, connections will be limited to the list of users that are also
a member of an allowed group. It is recommended that only one be set for clarity
and ease of administration.
It is easier to manage an allow list than a deny list. In a deny list, you could
potentially add a user or group and forget to add it to the deny list.

## 4.1.4 Ensure sshd Banner is configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the Banner parameter above any
Include and Match entries as follows:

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

## 4.1.5 Ensure sshd Ciphers are configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file and add/modify the Ciphers line to contain a comma
separated list of the site unapproved (weak) Ciphers preceded with a - above any
Include entries:
Example:

```text
Ciphers -3des-cbc,aes128-cbc,aes192-cbc,aes256-cbc,chacha20-poly1305@openssh.com
```

- IF - CVE-2023-48795 has been addressed, and it meets local site policy,
chacha20-poly1305@openssh.com may be removed from the list of excluded
ciphers.
Note: First occurrence of an option takes precedence. If Include locations are enabled,
used, and order of precedence is understood in your environment, the entry may be
created in a file in Include location.

## 4.1.6 Ensure sshd ClientAliveInterval and ClientAliveCountMax are configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the ClientAliveInterval and
ClientAliveCountMax parameters above any Include and Match entries
according to site policy.
Example:

```text
ClientAliveInterval 15
ClientAliveCountMax 3
```

Note: First occurrence of a option takes precedence, Match set statements
withstanding. If Include locations are enabled, used, and order of precedence is
understood in your environment, the entry may be created in a file in Include location.

## 4.1.7 Ensure sshd GSSAPIAuthentication is disabled (Automated)

Level: L1 Workstation , L2 Server

Edit the /etc/ssh/sshd_config file to set the GSSAPIAuthentication parameter
to no above any Include and Match entries as follows:

```text
GSSAPIAuthentication no
```

Note: First occurrence of an option takes precedence, Match set statements
withstanding. If Include locations are enabled, used, and order of precedence is
understood in your environment, the entry may be created in a file in Include location.

## 4.1.8 Ensure sshd HostbasedAuthentication is disabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the HostbasedAuthentication
parameter to no above any Include and Match entries as follows:

```text
HostbasedAuthentication no
```

Note: First occurrence of a option takes precedence, Match set statements
withstanding. If Include locations are enabled, used, and order of precedence is
understood in your environment, the entry may be created in a file in Include location.

## 4.1.9 Ensure sshd IgnoreRhosts is enabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the IgnoreRhosts parameter to yes
above any Include entry as follows:

```text
IgnoreRhosts yes
```

Note: First occurrence of a option takes precedence. If Include locations are enabled,
used, and order of precedence is understood in your environment, the entry may be
created in a file in Include location.

## 4.1.10 Ensure sshd KexAlgorithms is configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file and add/modify the KexAlgorithms line to
contain a comma separated list of the site unapproved (weak) KexAlgorithms preceded
with a - above any Include entries:
Example:

```text
KexAlgorithms -diffie-hellman-group1-sha1,diffie-hellman-group14-sha1,diffie-hellman-group-exchange-sha1
```

Note: First occurrence of an option takes precedence. If Include locations are enabled,
used, and order of precedence is understood in your environment, the entry may be
created in a file in Include location.

## 4.1.11 Ensure sshd LogLevel is configured (Automated)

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

## 4.1.12 Ensure sshd MACs are configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file and add/modify the MACs line to contain a
comma separated list of the site unapproved (weak) MACs preceded with a - above
any Include entries:
Example:

```text
MACs -hmac-md5,hmac-md5-96,hmac-ripemd160,hmac-sha1-96,umac-64@openssh.com,hmac-md5-etm@openssh.com,hmac-md5-96-etm@openssh.com,hmac-ripemd160-etm@openssh.com,hmac-sha1-96-etm@openssh.com,umac-64-etm@openssh.com,umac-128-etm@openssh.com
```

- IF - CVE-2023-48795 has not been reviewed and addressed, the following etm
MACs should be added to the exclude list: hmac-sha1-etm@openssh.com,hmac-sha2-
256-etm@openssh.com,hmac-sha2-512-etm@openssh.com
Note: First occurrence of an option takes precedence. If Include locations are enabled,
used, and order of precedence is understood in your environment, the entry may be
created in a file in Include location.

## 4.1.13 Ensure sshd MaxAuthTries is configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the MaxAuthTries parameter to 4 or
less above any Include and Match entries as follows:

```text
MaxAuthTries 4
```

Note: First occurrence of an option takes precedence, Match set statements
withstanding. If Include locations are enabled, used, and order of precedence is
understood in your environment, the entry may be created in a file in Include location.

## 4.1.14 Ensure sshd MaxSessions is configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the MaxSessions parameter to 10 or
less above any Include and Match entries as follows:

```text
MaxSessions 10
```

Note: First occurrence of an option takes precedence, Match set statements
withstanding. If Include locations are enabled, used, and order of precedence is
understood in your environment, the entry may be created in a file in Include location.

## 4.1.15 Ensure sshd MaxStartups is configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the MaxStartups parameter to
10:30:60 or more restrictive above any Include entries as follows:

```text
MaxStartups 10:30:60
```

Note: First occurrence of a option takes precedence. If Include locations are enabled,
used, and order of precedence is understood in your environment, the entry may be
created in a file in Include location.

## 4.1.16 Ensure sshd PermitEmptyPasswords is disabled (Automated)

Level: L1

Edit /etc/ssh/sshd_config and set the PermitEmptyPasswords parameter to no
above any Include and Match entries as follows:

```text
PermitEmptyPasswords no
```

Note: First occurrence of an option takes precedence, Match set statements
withstanding. If Include locations are enabled, used, and order of precedence is
understood in your environment, the entry may be created in a file in Include location.

## 4.1.17 Ensure sshd PermitRootLogin is disabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the PermitRootLogin parameter to no
above any Include and Match entries as follows:

```text
PermitRootLogin no
```

Note: First occurrence of an option takes precedence, Match set statements
withstanding. If Include locations are enabled, used, and order of precedence is
understood in your environment, the entry may be created in a file in Include location.

## 4.1.18 Ensure sshd PermitUserEnvironment is disabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the PermitUserEnvironment
parameter to no above any Include entries as follows:

```text
PermitUserEnvironment no
```

Note: First occurrence of an option takes precedence. If Include locations are enabled,
used, and order of precedence is understood in your environment, the entry may be
created in a file in Include location.

## 4.1.19 Ensure sshd UsePAM is enabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the UsePAM parameter to yes above any
Include entries as follows:

```text
UsePAM yes
```

Note: First occurrence of an option takes precedence. If Include locations are enabled,
used, and order of precedence is understood in your environment, the entry may be
created in a file in Include location.

## 4.2.1 Ensure sudo is installed (Automated)

Level: L1

First determine is LDAP functionality is required. If so, then install sudo-ldap, else
install sudo.
Example:

```text
# apt install sudo
```

## 4.2.2 Ensure sudo commands use pty (Automated)

Level: L1

Edit the file /etc/sudoers with visudo or a file in /etc/sudoers.d/ with visudo
-f \<PATH TO FILE\> and add the following line:

```text
Defaults use_pty
```

Edit the file /etc/sudoers with visudo and any files in /etc/sudoers.d/ with
visudo -f \<PATH TO FILE\> and remove any occurrence of !use_pty
Note:
sudo will read each file in /etc/sudoers.d, skipping file names that end in ~ or
contain a . character to avoid causing problems with package manager or editor
temporary/backup files.
Files are parsed in sorted lexical order. That is, /etc/sudoers.d/01_first
will be parsed before /etc/sudoers.d/10_second.
Be aware that because the sorting is lexical, not numeric,
/etc/sudoers.d/1_whoops would be loaded after
/etc/sudoers.d/10_second.
Using a consistent number of leading zeroes in the file names can be used to
avoid such problems.

## 4.2.3 Ensure users must provide password for escalation (Automated)

Level: L2

Based on the outcome of the audit procedure, use visudo -f \<PATH TO FILE\> to
edit the relevant sudoers file.
Remove any line with occurrences of NOPASSWD tags in the file.

## 4.2.4 Ensure re-authentication for privilege escalation is not disabled globally (Automated)

Level: L1

Configure the operating system to require users to reauthenticate for privilege
escalation.
Based on the outcome of the audit procedure, use visudo -f \<PATH TO FILE\> to
edit the relevant sudoers file.
Remove any occurrences of !authenticate tags in the file(s).

## 4.2.5 Ensure sudo timestamp_timeout is configured (Automated)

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

## 4.2.6 Ensure access to the su command is restricted (Automated)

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

## 4.3.1.1 Ensure minimum password days is configured (Manual)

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

## 4.3.1.2 Ensure password expiration warning days is configured (Automated)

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

## 4.3.1.3 Ensure strong password hashing algorithm is configured (Automated)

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
This only effects local groups' passwords created after updating the file to use
sha512 or yescrypt.
If it is determined that the password algorithm being used is not sha512 or
yescrypt, once it is changed, it is recommended that all group passwords be
updated to use the stronger hashing algorithm.
It is recommended that the chosen hashing algorithm is consistent across
/etc/login.defs and the PAM configuration

## 4.3.1.4 Ensure all users last password change date is in the past (Automated)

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

## 4.3.2.1 Ensure root is the only UID 0 account (Automated)

Level: L1

Run the following command to change the root account UID to 0:

```text
# usermod -u 0 root
```

Modify any users other than root with UID 0 and assign them a new UID.

## 4.3.2.2 Ensure root is the only GID 0 account (Automated)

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

## 4.3.2.3 Ensure group root is the only GID 0 group (Automated)

Level: L1

Run the following command to set the root group's GID to 0:

```text
# groupmod -g 0 root
```

Remove any groups other than the root group with GID 0 or assign them a new GID if
appropriate.

## 4.3.2.4 Ensure root account access is controlled (Automated)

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

## 4.3.2.5 Ensure root path integrity (Automated)

Level: L1

Correct or justify any:
Locations that are not directories
Empty directories (::)
Trailing (:)
Current working directory (.)
Non root owned directories
Directories that less restrictive than mode 0755

## 4.3.2.6 Ensure system accounts do not have a valid login shell (Automated)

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

## 4.3.3.1 Ensure nologin is not listed in /etc/shells (Automated)

Level: L2

Edit /etc/shells and remove any lines that include nologin

## 4.3.3.2 Ensure default user umask is configured (Automated)

Level: L1

1. Run the following script to comment out all occurrences of umask that are less
restrictive than 027 in files ending in *.sh in the /etc/profile.d/ directory:

```text
#!/usr/bin/env bash
{
   while IFS= read -r -d $'\0' l_file; do
      sed -ri '/^\s*umask\s+0?(0[01][0-7]|0[0-7][^7]|[^0][0-7][0-7]) (\s*|\s+.*)$/s/^/# /' "$l_file"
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
This method only applies to bash and shell. If other shells are supported on the
system, it is recommended that their configuration files also are checked
If the pam_umask.so module is going to be used to set umask, ensure that it's
not being overridden by another setting. Refer to the PAM_UMASK(8) man page
for more information

## 5.1.1.1.1 Ensure journald service is active (Automated)

Level: L1

Run the following commands to unmask, enable, and start systemd-
journald.service

```text
# systemctl unmask systemd-journald.service
# systemctl --now enable systemd-journald.service
```

## 5.1.1.1.2 Ensure journald log file access is configured (Manual)

Level: L1

If the default configuration is not appropriate for the site specific requirements, copy
/usr/lib/tmpfiles.d/systemd.conf to /etc/tmpfiles.d/systemd.conf
and modify as required. Requirements is either 0640 or site policy if that is less
restrictive.

## 5.1.1.1.3 Ensure journald log file rotation is configured (Manual)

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

## 5.1.1.1.4 Ensure journald Storage is configured (Automated)

Level: L1

Set the following parameter in the [Journal] section in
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

Note: Drop-in configuration files have higher precedence and override the main
configuration file. Files in the *.conf.d/ configuration subdirectories are sorted by
their filename in lexicographic order, regardless of in which of the subdirectories they
reside. When multiple files specify the same option, for options which accept just a
single value, the entry in the file sorted last takes precedence, and for options which
accept a list of values, entries are collected as they occur in the sorted files.
Run to following command to update the parameters in the service:

```text
# systemctl reload-or-restart systemd-journald
```

## 5.1.1.1.5 Ensure journald Compress is configured (Automated)

Level: L1

Set the following parameter in the [Journal] section in
/etc/systemd/journald.conf or a file in /etc/systemd/journald.conf.d/
ending in .conf:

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
configuration file. Files in the *.conf.d/ configuration subdirectories are sorted by
their filename in lexicographic order, regardless of in which of the subdirectories they
reside. When multiple files specify the same option, for options which accept just a
single value, the entry in the file sorted last takes precedence, and for options which
accept a list of values, entries are collected as they occur in the sorted files.
Run to following command to update the parameters in the service:

```text
# systemctl reload-or-restart systemd-journald
```

## 5.1.1.2.1 Ensure systemd-journal-upload authentication is configured (Manual)

Level: L1

Edit the /etc/systemd/journal-upload.conf file or a file in
/etc/systemd/journal-upload.conf.d ending in .conf and ensure the
following lines are set in the [Upload] section per your environment:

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

## 5.1.1.2.2 Ensure systemd-journal-remote service is not in use (Automated)

Level: L1

Run the following commands to stop and mask systemd-journal-remote.socket
and systemd-journal-remote.service:

```text
# systemctl stop systemd-journal-remote.socket systemd-journal-remote.service
# systemctl mask systemd-journal-remote.socket systemd-journal-remote.service
```

## 5.1.2.1 Ensure rsyslog is installed (Automated)

Level: L1

Run the following command to install rsyslog:

```text
# apt install rsyslog
```

## 5.1.2.2 Ensure rsyslog service is enabled and active (Automated)

Level: L1

- IF - rsyslog is being used for logging on the system:
Run the following commands to unmask, enable, and start rsyslog.service:

```text
# systemctl unmask rsyslog.service
# systemctl enable rsyslog.service
# systemctl start rsyslog.service
```

## 5.1.2.3 Ensure journald is configured to send logs to rsyslog (Automated)

Level: L1

- IF - Journald is the preferred method for capturing logs, this section and
Recommendation should be skipped and the "Configure Journald" section followed.
- IF - rsyslog is the preferred method for capturing logs:
Set the following parameter in the [Journal] section in
/etc/systemd/journald.conf or a file in /etc/systemd/journald.conf.d/
ending in .conf:

```text
ForwardToSyslog=yes
```

Example:

```text
#!/usr/bin/env bash
{
   [ ! -d /etc/systemd/journald.conf.d/ ] && mkdir /etc/systemd/journald.conf.d/
   if grep -Psq -- '^\h*\[Journal\] /etc/systemd/journald.conf.d/60-journald.conf;
then
      printf '%s\n' "ForwardToSyslog=yes" >> /etc/systemd/journald.conf.d/60-journald.conf
   else
      printf '%s\n' "[Journal]" "ForwardToSyslog=yes" >> /etc/systemd/journald.conf.d/60-journald.conf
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

## 5.1.2.4 Ensure rsyslog log file creation mode is configured (Automated)

Level: L1

Edit either /etc/rsyslog.conf or a dedicated .conf file in /etc/rsyslog.d/ and
set $FileCreateMode to 0640 or more restrictive:

```text
$FileCreateMode 0640
```

Restart the service:

```text
# systemctl restart rsyslog
```

## 5.1.2.5 Ensure rsyslog logging is configured (Manual)

Level: L1

Edit the following lines in the /etc/rsyslog.conf and /etc/rsyslog.d/*.conf
files as appropriate for your environment.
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
*.crit                                   /var/log/warn
*.*;mail.none;news.none                 -/var/log/messages
local0,local1.*                         -/var/log/localmessages
local2,local3.*                         -/var/log/localmessages
local4,local5.*                         -/var/log/localmessages
local6,local7.*                         -/var/log/localmessages
```

Run the following command to reload the rsyslogd configuration:

```text
# systemctl restart rsyslog
```

## 5.1.2.6 Ensure rsyslog is configured to send logs to a remote log host (Manual)

Level: L1

Edit the /etc/rsyslog.conf and /etc/rsyslog.d/*.conf files and add the
following line (where loghost.example.com is the name of your central log host).
The target directive may either be a fully qualified domain name or an IP address.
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

## 5.1.2.7 Ensure rsyslog is not configured to receive logs from a remote client (Automated)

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

## 5.1.2.8 Ensure logrotate is configured (Manual)

Level: L1

Edit /etc/logrotate.conf and /etc/logrotate.d/* to ensure logs are rotated
according to site policy.

## 5.2.1.1 Ensure auditd packages are installed (Automated)

Level: L2

Run the following command to Install auditd and audispd-plugins

```text
# apt install auditd audispd-plugins
```

## 5.2.1.2 Ensure auditd service is enabled and active (Automated)

Level: L2

Run the following commands to unmask, enable and start auditd:

```text
# systemctl unmask auditd
# systemctl enable auditd
# systemctl start auditd
```

## 5.2.1.3 Ensure auditing for processes that start prior to auditd is enabled (Automated)

Level: L2

Edit /etc/default/grub and add audit=1 to GRUB_CMDLINE_LINUX:
Example:

```text
GRUB_CMDLINE_LINUX="audit=1"
```

Run the following command to update the grub2 configuration:

```text
# update-grub
```

## 5.2.2.1 Ensure audit log storage size is configured (Automated)

Level: L2

Set the following parameter in /etc/audit/auditd.conf in accordance with site
policy:

```text
max_log_file = <MB>
```

## 5.2.2.2 Ensure system warns when audit logs are low on space (Automated)

Level: L2

Set the space_left_action parameter in /etc/audit/auditd.conf to email,
exec, single, or halt:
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

## 5.2.3.1 Ensure changes to system administration scope (sudoers) is collected (Automated)

Level: L2

Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor scope changes for system administrators.
Example:

```text
# printf "
-w /etc/sudoers -p wa -k scope
-w /etc/sudoers.d -p wa -k scope
" >> /etc/audit/rules.d/50-scope.rules
```

Merge and load the rules into active configuration:

```text
# augenrules --load
```

Check if reboot is required.

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 5.2.3.2 Ensure events that modify the sudo log file are collected (Automated)

Level: L2

Note: This recommendation requires that the sudo logfile is configured. See guidance
provided in the recommendation "Ensure sudo log file exists"
Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor events that modify the sudo log file.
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

## 5.2.3.3 Ensure events that modify date and time information are collected (Automated)

Level: L2

Create audit rules
Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor events that modify date and time
information.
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

## 5.2.3.4 Ensure events that modify the system's network environment are collected (Automated)

Level: L2

Create audit rules
Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor events that modify the system's network
environment.
Example:

```text
# printf "
-a always,exit -F arch=b64 -S sethostname,setdomainname -k system-locale
-a always,exit -F arch=b32 -S sethostname,setdomainname -k system-locale
-w /etc/issue -p wa -k system-locale
-w /etc/issue.net -p wa -k system-locale
-w /etc/hosts -p wa -k system-locale
-w /etc/networks -p wa -k system-locale
-w /etc/network -p wa -k system-locale
-w /etc/netplan -p wa -k system-locale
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

## 5.2.3.5 Ensure use of privileged commands are collected (Automated)

Level: L2

Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor the use of privileged commands.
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

## 5.2.3.6 Ensure unsuccessful file access attempts are collected (Automated)

Level: L2

Create audit rules
Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor unsuccessful file access attempts.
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

## 5.2.3.7 Ensure events that modify user/group information are collected (Automated)

Level: L2

Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor events that modify user/group information.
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

## 5.2.3.8 Ensure discretionary access control permission modification events are collected (Automated)

Level: L2

Create audit rules
Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor discretionary access control permission
modification events.
Example:

```text
# {
UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
[ -n "${UID_MIN}" ] && printf "
-a always,exit -F arch=b64 -S chmod,fchmod,fchmodat -F auid>=${UID_MIN} -F auid!=unset -F key=perm_mod
-a always,exit -F arch=b64 -S chown,fchown,lchown,fchownat -F auid>=${UID_MIN} -F auid!=unset -F key=perm_mod
-a always,exit -F arch=b32 -S chmod,fchmod,fchmodat -F auid>=${UID_MIN} -F auid!=unset -F key=perm_mod
-a always,exit -F arch=b32 -S lchown,fchown,chown,fchownat -F auid>=${UID_MIN} -F auid!=unset -F key=perm_mod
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

## 5.2.3.9 Ensure successful file system mounts are collected (Automated)

Level: L2

Create audit rules
Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor successful file system mounts.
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

## 5.2.3.10 Ensure session initiation information is collected (Automated)

Level: L2

Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor session initiation information.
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

## 5.2.3.11 Ensure login and logout events are collected (Automated)

Level: L2

Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor login and logout events.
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

## 5.2.3.12 Ensure file deletion events by users are collected (Automated)

Level: L2

Create audit rules
Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor file deletion events by users.
Example:

```text
# {
UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
[ -n "${UID_MIN}" ] && printf "
-a always,exit -F arch=b64 -S rename,unlink,unlinkat,renameat -F auid>=${UID_MIN} -F auid!=unset -F key=delete
-a always,exit -F arch=b32 -S rename,unlink,unlinkat,renameat -F auid>=${UID_MIN} -F auid!=unset -F key=delete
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

## 5.2.3.13 Ensure events that modify the system's Mandatory Access Controls are collected (Automated)

Level: L2

Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor events that modify the system's Mandatory
Access Controls.
Example:

```text
# printf "
-w /etc/apparmor/ -p wa -k MAC-policy
-w /etc/apparmor.d/ -p wa -k MAC-policy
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

## 5.2.3.14 Ensure successful and unsuccessful attempts to use the chcon command are collected (Automated)

Level: L2

Create audit rules
Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor successful and unsuccessful attempts to
use the chcon command.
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

## 5.2.3.15 Ensure successful and unsuccessful attempts to use the setfacl command are collected (Automated)

Level: L2

Create audit rules
Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor successful and unsuccessful attempts to
use the setfacl command.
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

## 5.2.3.16 Ensure successful and unsuccessful attempts to use the chacl command are collected (Automated)

Level: L2

Create audit rules
Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor successful and unsuccessful attempts to
use the chacl command.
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

## 5.2.3.17 Ensure successful and unsuccessful attempts to use the usermod command are collected (Automated)

Level: L2

Create audit rules
Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor successful and unsuccessful attempts to
use the usermod command.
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

## 5.2.3.18 Ensure kernel module loading unloading and modification is collected (Automated)

Level: L2

Create audit rules
Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor kernel module modification.
Example:

```text
#!/usr/bin/env bash
{
  UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
  [ -n "${UID_MIN}" ] && printf "
  -a always,exit -F arch=b64 -S init_module,finit_module,delete_module,query_module -F auid>=${UID_MIN} -F auid!=unset -k kernel_modules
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

## 5.2.3.19 Ensure the running and on disk configuration is the same (Manual)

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

## 5.2.4.1 Ensure audit log files mode is configured (Automated)

Level: L2

Run the following command to remove more permissive mode than 0640 from audit log
files:

```text
# [ -f /etc/audit/auditd.conf ] && find "$(dirname $(awk -F "=" '/^\s*log_file/ {print $2}' /etc/audit/auditd.conf | xargs))" -type f -perm /0137 -exec chmod u-x,g-wx,o-rwx {} +
```

## 5.2.4.2 Ensure audit log files owner is configured (Automated)

Level: L2

Run the following command to configure the audit log files to be owned by the root
user:

```text
# [ -f /etc/audit/auditd.conf ] && find "$(dirname $(awk -F "=" '/^\s*log_file/ {print $2}' /etc/audit/auditd.conf | xargs))" -type f ! -user root -exec chown root {} +
```

## 5.2.4.3 Ensure audit log files group owner is configured (Automated)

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

## 5.2.4.4 Ensure the audit log file directory mode is configured (Automated)

Level: L2

Run the following command to configure the audit log directory to have a mode of
"0750" or less permissive:

```text
# chmod g-w,o-rwx "$(dirname "$(awk -F= '/^\s*log_file\s*/{print $2}' /etc/audit/auditd.conf | xargs)")"
```

## 5.2.4.5 Ensure audit configuration files mode is configured (Automated)

Level: L2

Run the following command to remove more permissive mode than 0640 from the audit
configuration files:

```text
# find /etc/audit/ -type f \( -name '*.conf' -o -name '*.rules' \) -exec chmod u-x,g-wx,o-rwx {} +
```

## 5.2.4.6 Ensure audit configuration files owner is configured (Automated)

Level: L2

Run the following command to change ownership to root user:

```text
# find /etc/audit/ -type f \( -name '*.conf' -o -name '*.rules' \) ! -user root -exec chown root {} +
```

## 5.2.4.7 Ensure audit configuration files group owner is configured (Automated)

Level: L2

Run the following command to change group to root:

```text
# find /etc/audit/ -type f \( -name '*.conf' -o -name '*.rules' \) ! -group root -exec chgrp root {} +
```

## 5.2.4.8 Ensure audit tools mode is configured (Automated)

Level: L2

Run the following command to remove more permissive mode from the audit tools:

```text
# chmod go-w /sbin/auditctl /sbin/aureport /sbin/ausearch /sbin/autrace /sbin/auditd /sbin/augenrules
```

## 5.2.4.9 Ensure audit tools owner is configured (Automated)

Level: L2

Run the following command to change the owner of the audit tools to the root user:

```text
# chown root /sbin/auditctl /sbin/aureport /sbin/ausearch /sbin/autrace /sbin/auditd /sbin/augenrules
```

## 5.2.4.10 Ensure audit tools group owner is configured (Automated)

Level: L2

Run the following command to change group ownership to the group root:

```text
# chgrp root /sbin/auditctl /sbin/aureport /sbin/ausearch /sbin/autrace /sbin/auditd /sbin/augenrules
```

## 5.3.1 Ensure AIDE is installed (Automated)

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

## 5.3.2 Ensure filesystem integrity is regularly checked (Automated)

Level: L1

If cron will be used to schedule and run aide check:
Run the following command:

```text
# crontab -u root -e
```

Add the following line to the crontab:

```text
0 5 * * * /usr/bin/aide.wrapper --config /etc/aide/aide.conf --update
```

- OR - If aidecheck.service and aidecheck.timer will be used to schedule and run aide
check:
Create or edit the file /etc/systemd/system/aidecheck.service and add the
following lines:

```text
[Unit]
Description=Aide Check
[Service]
Type=simple
ExecStart=/usr/bin/aide.wrapper --config /etc/aide/aide.conf --update
[Install]
WantedBy=multi-user.target
```

Create or edit the file /etc/systemd/system/aidecheck.timer and add the
following lines:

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

## 5.3.3 Ensure cryptographic mechanisms are used to protect the integrity of audit tools (Automated)

Level: L2

Run the following command to determine the absolute path to the non-symlinked
version on the audit tools:

```text
# readlink -e /sbin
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
<PATH>/autrace p+i+n+u+g+s+b+acl+xattrs+sha512
<PATH>/augenrules p+i+n+u+g+s+b+acl+xattrs+sha512
```

Example

```text
# printf '%s\n' "" "# Audit Tools" "$(readlink -e /sbin/auditctl) p+i+n+u+g+s+b+acl+xattrs+sha512" "$(readlink -e /sbin/auditd) p+i+n+u+g+s+b+acl+xattrs+sha512" "$(readlink -e /sbin/ausearch) p+i+n+u+g+s+b+acl+xattrs+sha512" "$(readlink -e /sbin/aureport) p+i+n+u+g+s+b+acl+xattrs+sha512" "$(readlink -e /sbin/autrace) p+i+n+u+g+s+b+acl+xattrs+sha512" "$(readlink -e /sbin/augenrules) p+i+n+u+g+s+b+acl+xattrs+sha512" >> "$(readlink -e /etc/aide/aide.conf || readlink -e /etc/aide.conf)"
```

Note: - IF - /etc/aide/aide.conf includes a @@x_include statement:
Example:

```text
@@x_include /etc/aide/aide.conf.d ^[a-zA-Z0-9_-]+$
```

@@x_include FILE
@@x_include DIRECTORY REGEX
@x_include is identical to @@include, except that if a config file is
executable it is run and the output is used as config.
If the executable file exits with status greater than zero or writes to stderr
aide stops with an error.
For security reasons DIRECTORY and each executable config file must be
owned by the current user and must not be group or world-writable.

## 6.1.1 Ensure access to /etc/passwd is configured (Automated)

Level: L1

Run the following commands to remove excess permissions, set owner, and set group
on /etc/passwd:

```text
# chmod u-x,go-wx /etc/passwd
# chown root:root /etc/passwd
```

## 6.1.2 Ensure access to /etc/passwd- is configured (Automated)

Level: L1

Run the following commands to remove excess permissions, set owner, and set group
on /etc/passwd-:

```text
# chmod u-x,go-wx /etc/passwd-
# chown root:root /etc/passwd-
```

## 6.1.3 Ensure access to /etc/group is configured (Automated)

Level: L1

Run the following commands to remove excess permissions, set owner, and set group
on /etc/group:

```text
# chmod u-x,go-wx /etc/group
# chown root:root /etc/group
```

## 6.1.4 Ensure access to /etc/group- is configured (Automated)

Level: L1

Run the following commands to remove excess permissions, set owner, and set group
on /etc/group-:

```text
# chmod u-x,go-wx /etc/group-
# chown root:root /etc/group-
```

## 6.1.5 Ensure access to /etc/shadow is configured (Automated)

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

## 6.1.6 Ensure access to /etc/shadow- is configured (Automated)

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

## 6.1.7 Ensure access to /etc/gshadow is configured (Automated)

Level: L1

- IF - /etc/gshadow does not exist run the following command to convert group
entries and create /etc/gshadow if needed:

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

## 6.1.8 Ensure access to /etc/gshadow- is configured (Automated)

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

## 6.1.9 Ensure access to /etc/shells is configured (Automated)

Level: L1

Run the following commands to remove excess permissions, set owner, and set group
on /etc/shells:

```text
# chmod u-x,go-wx /etc/shells
# chown root:root /etc/shells
```

## 6.1.10 Ensure access to /etc/security/opasswd is configured (Automated)

Level: L1

Run the following commands to remove excess permissions, set owner, and set group
on /etc/security/opasswd and /etc/security/opasswd.old is they exist:

```text
# [ -e "/etc/security/opasswd" ] && chmod u-x,go-rwx /etc/security/opasswd
# [ -e "/etc/security/opasswd" ] && chown root:root /etc/security/opasswd
# [ -e "/etc/security/opasswd.old" ] && chmod u-x,go-rwx /etc/security/opasswd.old
# [ -e "/etc/security/opasswd.old" ] && chown root:root /etc/security/opasswd.old
```

## 6.1.11 Ensure no files or directories without an owner and a group exist (Automated)

Level: L1

Remove or set ownership and group ownership of these files and/or directories to an
active user on the system as appropriate.

## 6.1.12 Ensure SUID and SGID files are reviewed (Manual)

Level: L1

Ensure that no rogue SUID or SGID programs have been introduced into the system.
Review the files returned by the action in the Audit section and confirm the integrity of
these binaries.

## 6.2.1 Ensure accounts in /etc/passwd use shadowed passwords (Automated)

Level: L1

Run the following command to set accounts to use shadowed passwords and migrate
passwords in /etc/passwd to /etc/shadow:

```text
# pwconv
```

Investigate to determine if the account is logged in and what it is being used for, to
determine if it needs to be forced off.

## 6.2.2 Ensure /etc/shadow password fields are not empty (Automated)

Level: L1

If any accounts in the /etc/shadow file do not have a password, run the following
command to lock the account until it can be determined why it does not have a
password:

```text
# passwd -l <username>
```

Also, check to see if the account is logged in and investigate what it is being used for to
determine if it needs to be forced off.

## 6.2.3 Ensure shadow group is empty (Automated)

Level: L1

Run the following command to remove all users from the shadow group

```text
# sed -ri 's/(^shadow:[^:]*:[^:]*:)([^:]+$)/\1/' /etc/group
```

Change the primary group of any users with shadow as their primary group.

```text
# usermod -g <primary group> <user>
```

## 6.2.4 Ensure no duplicate UIDs exist (Automated)

Level: L1

Based on the results of the audit script, establish unique UIDs and review all files owned
by the shared UIDs to determine which UID they are supposed to belong to.

## 6.2.5 Ensure no duplicate GIDs exist (Automated)

Level: L1

Based on the results of the audit script, establish unique GIDs and review all files
owned by the shared GID to determine which group they are supposed to belong to.

## 6.2.6 Ensure no duplicate user names exist (Automated)

Level: L1

Based on the results of the audit script, establish unique user names for the users. File
ownerships will automatically reflect the change as long as the users have unique UIDs.

## 6.2.7 Ensure no duplicate group names exist (Automated)

Level: L1

Based on the results of the audit script, establish unique names for the user groups. File
group ownerships will automatically reflect the change as long as the groups have
unique GIDs.

## 6.2.8 Ensure local interactive user home directories are configured (Automated)

Level: L1

If a local interactive users' home directory is undefined and/or doesn't exist, follow local
site policy and perform one of the following:
Lock the user account
Remove the user from the system
create a directory for the user. If undefined, edit /etc/passwd and add the
absolute path to the directory to the last field of the user.
Run the following script to:
Remove excessive permissions from local interactive users home directories
Update the home directory's owner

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

## 6.2.9 Ensure local interactive user dot files access is configured (Automated)

Level: L1

Making global modifications to users' files without alerting the user community can result
in unexpected outages and unhappy users. Therefore, it is recommended that a
monitoring policy be established to report user dot file permissions and determine the
action to be taken in accordance with site policy.
The following script will:
remove excessive permissions on dot files within interactive users' home
directories
change ownership of dot files within interactive users' home directories to the
user
change group ownership of dot files within interactive users' home directories to
the user's primary group
list .forward and .rhost files to be investigated and manually deleted

```text
#!/usr/bin/env bash
{
   a_output2=(); a_output3=()
   l_maxsize="1000" # Maximum number of local interactive users before warning (Default 1,000)
   l_valid_shells="^($( awk -F\/ '$NF != "nologin" {print}' /etc/shells | sed -rn '/^\//{s,/,\\\\/,g;p}' | paste -s -d '|' - ))$"
   a_user_and_home=() # Create array with local users and their home directories
   while read -r l_local_user l_local_user_home; do # Populate array with users and user home location
      [[ -n "$l_local_user" && -n "$l_local_user_home" ]] && a_user_and_home+= ("$l_local_user:$l_local_user_home")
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
                     a_dot_file+=("  - File: \"$l_hdfile\" exists" "    Please review and manually delete this file") ;;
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

## 7.1.1.1 Ensure Software Package Metadata Matches the Approved Release (Manual)

Level: L1

Remove or quarantine any package that does not match the approved release. Obtain
the correct FlexVNF image from the approved Versa source, select Product Type:
FlexVNF for a FlexVNF device, select the correct platform options, and update the
change record before installation.

## 7.1.1.2 Ensure the Installed FlexVNF Package Version Is Verified (Automated)

Level: L1

For a mismatch, stop further rollout, review the upgrade logs, verify the correct signed
package, and redeploy using the approved Versa procedure. Escalate recovery failures
to Versa Support.

## 7.1.1.3 Ensure Required FlexVNF Services Are Running After Installation (Automated)

Level: L1

Investigate stopped or failed services and review upgrade logs. Start services only
using the supported Versa procedure, correct the underlying failure, or roll back
according to the approved recovery plan. Contact Versa Support when package
recovery is required.

## 7.1.1.4 Ensure the Installed OS Security Package Is Verified (Automated)

Level: L1

Download the correct FlexVNF OS SPack through Administration \> Inventory \>
Software Images \> OS Security (OS SPack), select the affected appliances, install the
approved Full or Incremental package as supported, and confirm the task and CLI
output succeed.

## 7.1.1.5 Ensure Release Notes and Upgrade Compatibility Are Reviewed (Manual)

Level: L1

Update the installation plan using the target Versa release notes. Obtain and install
prerequisites, schedule components in the documented order, validate backups and
rollback, and test the exact path before production rollout.

## 7.1.2.1 Ensure Secure Upload Signature Verification Is Enabled (Manual)

Level: L1

Edit Secure Upload and enable secure upload, then click OK. Obtain the official
matching signature file for every package and test a valid package upload before the
maintenance window.

## 7.1.2.2 Ensure a Matching Signature File Is Uploaded for Every Software Package (Automated)

Level: L1

Select Add Software Package, enter the package metadata and correct product type,
upload the official signature under Signature Upload, confirm successful signature
upload, and only then upload the corresponding software package.

## 7.1.2.3 Ensure Packages with Failed Signature Validation Are Not Retained (Automated)

Level: L1

Do not override the failure. Remove any manually retained copy, investigate its origin,
reacquire the package and signature from an approved Versa source, and repeat the
secure upload. Escalate unexpected failures as potential integrity incidents.

## 7.1.2.4 Ensure Manual Package Placement Does Not Bypass Signature Validation (Manual)

Level: L1

Remove unverified packages and restage them through Director secure upload. Restrict
shell/SCP access and filesystem write permissions to authorized support personnel.
Document and monitor any required emergency bypass procedure.

## 7.1.2.5 Ensure Access to Secure Upload Settings Is Restricted (Manual)

Level: L1

Remove unnecessary privileges, assign least-privilege roles, require change approval
for secure-upload modifications, and alert on disablement or package-upload activity.
Periodically recertify access.

## 7.1.2.6 Ensure Signature Validation Failure Is Periodically Tested (Manual)

Level: L1

Enable secure upload, perform the negative test using approved non-production
artifacts, verify rejection and deletion, preserve non-sensitive evidence, and correct any
enforcement or monitoring failure before production use.

## 7.1.3.1 Ensure VOS Software Images Are Obtained from Versa- Approved Sources (Manual)

Level: L1

Delete or quarantine packages of uncertain origin. An authorized administrator must
download the exact image from the Versa Customer Support portal, retain provenance,
upload it through secure upload with the official signature, and update the change
record.

## 7.1.3.2 Ensure OS SPacks Are Obtained from Versa-Approved Sources (Manual)

Level: L1

Replace unapproved URLs with a current Versa-published OS SPack location.
Reacquire manually transferred SPacks from the official Versa location, use SCP or the
Director upload workflow, and select the correct product, OS, and Full/Incremental type.

## 7.1.3.3 Ensure Package Downloads Use Authenticated and Encrypted Transfer (Manual)

Level: L1

Replace HTTP or unauthenticated transfer paths with HTTPS from an approved
repository or SCP using managed SSH host keys. Correct certificate trust instead of
bypassing validation. Continue to require package signature verification.

## 7.1.3.4 Ensure Package Fetch URLs Are Restricted to an Approved Allowlist (Manual)

Level: L1

Define approved source hostnames, enforce them at the proxy/firewall and operational
process, restrict package-fetch privileges, and alert on attempts to use an unapproved
URI. Remove packages fetched outside the allowlist.

## 7.1.3.5 Ensure Unapproved and Obsolete Packages Are Removed from the Repository (Manual)

Level: L1

Delete packages that are unauthorized, failed, superseded, or no longer required.
Retain only approved current, rollback, and required intermediate versions. Configure
an appropriate OS SPack file limit based on capacity and recovery needs.

## 7.1.3.6 Ensure Software Repository and Upload Privileges Are Restricted (Manual)

Level: L1

Remove unnecessary permissions and accounts, restrict shell and SCP access, protect
service credentials, require change approval, and alert on repository modifications and
package installation events.

## 7.1.3.7 Ensure Internal Software Mirrors Preserve Provenance and Immutability (Manual)

Level: L1

Restrict mirror publishing to an approved service and administrators, require
independent approval, retain original signatures and source metadata, enable
versioning or immutability, prevent overwrite, monitor changes, and periodically test
retrieval and validation.

## 7.2.1 Ensure iptables FORWARD Default Policy Is Configured (Automated)

Level: L1

After creating rules for all required forwarding traffic, run:

```text
sudo iptables -P FORWARD DROP
```

Verify:

```text
sudo iptables -S FORWARD
```

Expected result:

```text
-P FORWARD DROP
```

For IPv6, run:

```text
sudo ip6tables -P FORWARD DROP
sudo ip6tables -S FORWARD
```

## 7.2.2 Ensure iptables OUTPUT Default Policy Is Configured (Automated)

Level: L2

Configure all required outbound allow rules first. Then run:

```text
sudo iptables -P OUTPUT DROP
```

Verify:

```text
sudo iptables -S OUTPUT | head -n 1
```

## 7.2.3 Ensure iptables INPUT Default Policy Is Configured (Automated)

Level: L1

First, configure rules for required management traffic. For example:

```text
sudo iptables -A INPUT -i lo -j ACCEPT
sudo iptables -A INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT
sudo iptables -A INPUT -p tcp -s <management-subnet> --dport 22 -j ACCEPT
sudo iptables -A INPUT -p udp -s <snmp-manager-ip> --dport 161 -j ACCEPT
```

Then configure the default policy:

```text
sudo iptables -P INPUT DROP
```

Verify:

```text
sudo iptables -S INPUT | head -n 1
```

## 7.2.4 Ensure iptables Is Installed (Automated)

Level: L1

Do not install iptables manually on Versa VOS using apt.
If it is missing or damaged, update or repair the device using the approved Versa VOS
image or OS Security Package process. Verify the installed OS SPack:

```text
admin@versa-flexvnf-cli> show security osspack info
```

Contact Versa Support if the expected firewall package is unavailable.

## 7.3.1.1 Ensure SNMPv1 Is Disabled (Automated)

Level: L1

Edit the SNMP Agent and clear V1. Delete or convert every V1 Trap Profile to V3 using
an approved USM user and privacy security level. Deploy and confirm the monitoring
platform uses SNMPv3.

## 7.3.1.2 Ensure SNMPv2c Is Disabled (Automated)

Level: L1

Edit the SNMP Agent and clear V2C. Convert V2C Trap Profiles to V3, configure USM
authentication and AES privacy, deploy, and verify monitoring before removing legacy
access.

## 7.3.1.3 Ensure SNMP Community Entries Are Removed (Automated)

Level: L1

After validating SNMPv3, delete all entries from SNMP \> Communities, remove
community references from notification profiles, deploy, and test that legacy community-
based requests fail.

## 7.3.1.4 Ensure SNMPv1 and SNMPv2c Trap Profiles Are Removed (Automated)

Level: L1

Create a V3 notification profile with an approved local or remote USM user and privacy
security level, validate reception, then delete the corresponding V1/V2C profiles.

## 7.3.2.1 Ensure SNMPv3 Is the Only Enabled Agent Version (Automated)

Level: L1

In Objects & Connectors \> Connectors \> SNMP \> Agent, enable the agent only if
required, select V3, clear V1 and V2C, deploy, and validate an authenticated and
encrypted V3 query.

## 7.3.2.2 Ensure SNMPv3 Local USM Users Are Configured (Automated)

Level: L1

In Director, open Objects & Connectors \> Connectors \> SNMP \> USM \> Local, add
the user and security name, configure SHA authentication and AES privacy with
approved secrets, deploy, and test from the manager.

## 7.3.3.1 Ensure SHA Authentication Is Used for SNMPv3 USM Users (Automated)

Level: L1

Edit each USM user, select Authentication, set the protocol to SHA or the strongest
documented supported SHA variant, update the manager, deploy, and validate an
authenticated query or notification.

## 7.3.3.2 Ensure Authentication Is Required for All SNMPv3 Access (Automated)

Level: L1

Configure SHA authentication for every local and remote USM user. Set VACM Security
Level to Auth Priv and V3 notification Sec Level to privacy. Deploy and retest all
integrations.

## 7.3.4.1 Ensure Auth Priv Is Required for SNMPv3 Access (Automated)

Level: L1

First, configure the SNMPv3 local USM user with SHA authentication and AES privacy:

```text
admin@versa-flexvnf-cli> configure
admin@versa-flexvnf-cli(config)% set snmp usm local user <snmpv3-user> security-name <security-name>
admin@versa-flexvnf-cli(config)% set snmp usm local user <snmpv3-user> authentication protocol sha
admin@versa-flexvnf-cli(config)% set snmp usm local user <snmpv3-user> authentication password <unique-authentication-secret>
admin@versa-flexvnf-cli(config)% set snmp usm local user <snmpv3-user> privacy protocol aes
admin@versa-flexvnf-cli(config)% set snmp usm local user <snmpv3-user> privacy password <different-unique-privacy-secret>
admin@versa-flexvnf-cli(config)% commit
```

In Versa Director:
1. Select Configuration \> Templates \> Device Templates.
2. Select the applicable organization and template.
3. Select Objects & Connectors \> Connectors \> SNMP \> VACM.
4. Select Group.
5. Edit the applicable VACM group.
6. Select the Access tab.
7. Edit every SNMPv3 access entry.
8. Set Security Model to the SNMPv3 USM security model.
9. Set Security Level to Auth Priv.
10. Assign the approved least-privilege Read View.
11. Assign the approved least-privilege Notify View.
12. Remove or replace entries using Auth No Priv or No Auth No Priv.
13. Deploy the device template.
Where the deployed VOS release exposes VACM configuration through CLI, use
command completion to identify the exact hierarchy:

```text
admin@versa-flexvnf-cli> configure
admin@versa-flexvnf-cli(config)% set snmp vacm ?
admin@versa-flexvnf-cli(config)% set snmp vacm group ?
```

The resulting configuration must represent:

```text
Security Model: V3/USM
Security Level: Auth Priv
Read View: <approved-read-view>
Notify View: <approved-notify-view>
```

Do not enter an unverified one-line VACM command because the VACM hierarchy and
enumeration spelling can vary between VOS releases. Use ? or Tab completion and
confirm the candidate configuration before committing.
Update the SNMP manager to use:

```text
Version: SNMPv3
Security Level: authPriv
Authentication Protocol: SHA
Privacy Protocol: AES
```

After deployment, verify from VOS:

```text
admin@versa-flexvnf-cli> show configuration | display set | match "snmp.*vacm" admin@versa-flexvnf-cli> show configuration | display set | match "snmp.*usm"
```

Perform the following functional tests:
1. An approved authPriv query must succeed.
2. An authNoPriv query must fail.
3. A noAuthNoPriv query must fail.
4. A query for an OID included in the assigned Read View must succeed.
5. A query for an OID outside the assigned Read View must fail.
6. An approved encrypted notification must be received and decrypted successfully.

## 7.3.4.2 Ensure AES Privacy Is Used for SNMPv3 (Automated)

Level: L1

For a local SNMPv3 USM user, enter configuration mode and configure AES privacy:

```text
admin@versa-flexvnf-cli> configure
admin@versa-flexvnf-cli(config)% set snmp usm local user <snmpv3-user> security-name <security-name>
admin@versa-flexvnf-cli(config)% set snmp usm local user <snmpv3-user> authentication protocol sha
admin@versa-flexvnf-cli(config)% set snmp usm local user <snmpv3-user> authentication password <unique-authentication-secret>
admin@versa-flexvnf-cli(config)% set snmp usm local user <snmpv3-user> privacy protocol aes
admin@versa-flexvnf-cli(config)% set snmp usm local user <snmpv3-user> privacy password <different-unique-privacy-secret>
admin@versa-flexvnf-cli(config)% commit
```

For a remote SNMPv3 USM user used with informs:

```text
admin@versa-flexvnf-cli> configure
admin@versa-flexvnf-cli(config)% set snmp usm remote <engine-id> user <snmpv3-
user> security-name <security-name>
admin@versa-flexvnf-cli(config)% set snmp usm remote <engine-id> user <snmpv3-
user> authentication protocol sha
admin@versa-flexvnf-cli(config)% set snmp usm remote <engine-id> user <snmpv3-
user> authentication password <unique-authentication-secret>
admin@versa-flexvnf-cli(config)% set snmp usm remote <engine-id> user <snmpv3-
user> privacy protocol aes
admin@versa-flexvnf-cli(config)% set snmp usm remote <engine-id> user <snmpv3-
user> privacy password <different-unique-privacy-secret>
admin@versa-flexvnf-cli(config)% commit
```

If an existing user is configured for DES, change the privacy protocol to AES and
replace the privacy credential. If the CLI does not permit changing the protocol directly,
create a replacement AES-enabled user, update the SNMP manager and notification
profiles, validate communication, and then remove the DES user.
Verify the exact syntax available in the deployed VOS release before entering
credentials:

```text
admin@versa-flexvnf-cli(config)% set snmp usm local user <snmpv3-user> privacy ? admin@versa-flexvnf-cli(config)% set snmp usm remote <engine-id> user <snmpv3-
user> privacy ?
```

Update the SNMP manager to use the same username, engine information,
authentication settings, AES privacy mode, and credentials.
Deploy the configuration and verify:

```text
admin@versa-flexvnf-cli> show configuration | display set | match "snmp.*usm"
```

Perform an authorized SNMPv3 authPriv polling test and confirm that encrypted
polling succeeds. Confirm that a test using DES or authNoPriv is rejected.

## 7.3.4.3 Ensure SNMPv3 Notifications Use Privacy Security Level (Automated)

Level: L1

In Versa Director:
1. Select Configuration \> Templates \> Device Templates.
2. Select the applicable organization and device template.
3. Select Objects & Connectors \> Connectors \> SNMP \> Trap Profiles.
4. Edit each notification profile.
5. Set Version to V3.
For an SNMPv3 trap:
1. Select Trap.
2. Set Sec Level to privacy.
3. Select an approved local USM user.
4. Confirm that the user uses SHA authentication and AES privacy.
For an SNMPv3 inform:
1. Select Inform.
2. Select the correct remote Engine ID.
3. Select the approved Remote User.
4. Confirm that the remote user uses SHA authentication and AES privacy.
5. Configure approved timeout and retry values.
If the required local USM user does not exist, configure it from VOS CLI:

```text
admin@versa-flexvnf-cli> configure
admin@versa-flexvnf-cli(config)% set snmp usm local user <snmpv3-user> security-name <security-name>
admin@versa-flexvnf-cli(config)% set snmp usm local user <snmpv3-user> authentication protocol sha
admin@versa-flexvnf-cli(config)% set snmp usm local user <snmpv3-user> authentication password <unique-authentication-secret>
admin@versa-flexvnf-cli(config)% set snmp usm local user <snmpv3-user> privacy protocol aes
admin@versa-flexvnf-cli(config)% set snmp usm local user <snmpv3-user> privacy password <different-unique-privacy-secret>
admin@versa-flexvnf-cli(config)% commit
```

If the required remote USM user does not exist, configure it under the SNMP manager's
engine ID:

```text
admin@versa-flexvnf-cli> configure
admin@versa-flexvnf-cli(config)% set snmp usm remote <engine-id> user <snmpv3-
user> security-name <security-name>
admin@versa-flexvnf-cli(config)% set snmp usm remote <engine-id> user <snmpv3-
user> authentication protocol sha
admin@versa-flexvnf-cli(config)% set snmp usm remote <engine-id> user <snmpv3-
user> authentication password <unique-authentication-secret>
admin@versa-flexvnf-cli(config)% set snmp usm remote <engine-id> user <snmpv3-
user> privacy protocol aes
admin@versa-flexvnf-cli(config)% set snmp usm remote <engine-id> user <snmpv3-
user> privacy password <different-unique-privacy-secret>
admin@versa-flexvnf-cli(config)% commit
```

Verify the exact CLI hierarchy supported by the deployed release before entering
credentials:

```text
admin@versa-flexvnf-cli(config)% set snmp usm local user <snmpv3-user> ? admin@versa-flexvnf-cli(config)% set snmp usm remote <engine-id> user <snmpv3-
user> ?
```

Deploy the updated template and verify:

```text
admin@versa-flexvnf-cli> show configuration | display set | match "snmp" admin@versa-flexvnf-cli> show configuration snmp-notification-receiver
```

Send an approved test trap or inform and confirm that the SNMP manager:
Receives the notification
Authenticates the configured user
Successfully decrypts the notification
Rejects notification attempts using authNoPriv or noAuthNoPriv

## 7.3.4.4 Ensure SNMPv3 Privacy Secrets Are Strong, Unique, and Separate (Manual)

Level: L1

Generate two separate secrets in the approved secrets manager:
One unique authentication secret
One different unique privacy secret
For a local SNMPv3 USM user, enter configuration mode and configure SHA
authentication with AES privacy:

```text
admin@versa-flexvnf-cli> configure
admin@versa-flexvnf-cli(config)% set snmp usm local user <snmpv3-user> security-name <security-name>
admin@versa-flexvnf-cli(config)% set snmp usm local user <snmpv3-user> authentication protocol sha
admin@versa-flexvnf-cli(config)% set snmp usm local user <snmpv3-user> authentication password <unique-authentication-secret>
admin@versa-flexvnf-cli(config)% set snmp usm local user <snmpv3-user> privacy protocol aes
admin@versa-flexvnf-cli(config)% set snmp usm local user <snmpv3-user> privacy password <different-unique-privacy-secret>
admin@versa-flexvnf-cli(config)% commit
```

For a remote SNMPv3 USM user used for informs, configure the user under the
appropriate remote engine ID:

```text
admin@versa-flexvnf-cli> configure
admin@versa-flexvnf-cli(config)% set snmp usm remote <engine-id> user <snmpv3-
user> security-name <security-name>
admin@versa-flexvnf-cli(config)% set snmp usm remote <engine-id> user <snmpv3-
user> authentication protocol sha
admin@versa-flexvnf-cli(config)% set snmp usm remote <engine-id> user <snmpv3-
user> authentication password <unique-authentication-secret>
admin@versa-flexvnf-cli(config)% set snmp usm remote <engine-id> user <snmpv3-
user> privacy protocol aes
admin@versa-flexvnf-cli(config)% set snmp usm remote <engine-id> user <snmpv3-
user> privacy password <different-unique-privacy-secret>
admin@versa-flexvnf-cli(config)% commit
```

Verify the available syntax on the deployed VOS release before entering the secret:

```text
admin@versa-flexvnf-cli(config)% set snmp usm local user <snmpv3-user> privacy ?
```

Update the SNMP manager with matching credentials and test an encrypted SNMPv3
request using the authPriv security level. Retire the previous credential after
successful validation.

## 7.4.1.1 Ensure NTP Is Used for System Time Synchronization (Automated)

Level: L1

In Director, navigate to Configuration \> Templates \> Device Templates \> Others \>
System \> Time & Date \> Time Settings. Select NTP, add the approved servers,
enable them, deploy the template, and verify operational synchronization.

## 7.4.1.2 Ensure Multiple NTP Servers Are Configured (Automated)

Level: L1

In Time Settings \> NTP Servers, add independent approved NTP servers using Add,
assign the correct authentication key and reachability settings to each, enable each
server, deploy, and confirm synchronization and failover.

## 7.4.1.3 Ensure NTP Version 4 Is Configured (Automated)

Level: L1

Edit each NTP server under Others \> System \> Time & Date \> Time Settings and set
Version to 4. Deploy the configuration and verify synchronization.

## 7.4.1.4 Ensure All Approved NTP Server Entries Are Enabled (Automated)

Level: L1

In Time Settings \> NTP Servers, enable every approved source, delete obsolete
entries, deploy the template, and validate with:

```text
cli
show system status versa-ntpd
show ntp ntp
```

## 7.4.1.5 Ensure NTP Synchronization and Service Health Are Monitored (Automated)

Level: L1

Correct server, routing, DNS, key, or firewall failures; restore versa-ntpd using
supported Versa procedures; configure monitoring for synchronization loss and
unreachable servers; and verify alert delivery to operations.

## 7.4.1.6 Ensure NTP iburst Is Enabled for Approved Servers (Automated)

Level: L1

Edit each server under Time Settings \> NTP Servers, enable Iburst, deploy the
configuration, and confirm synchronization using show ntp ntp and show ntp
statistics.

## 7.4.2.1 Ensure NTP Authentication Is Configured for Every Server (Automated)

Level: L1

In Director, configure the authentication key under Others \> System \> Time & Date \>
Key ID. Then edit each NTP server under Time Settings, select the matching Key ID,
deploy, and coordinate the same key settings on the server.

## 7.4.2.2 Ensure NTP Authentication Keys Are Marked as Trusted (Automated)

Level: L1

Edit each approved Key ID, enable Trusted, and remove trust from obsolete or
unauthorized keys. Deploy the configuration and verify authenticated synchronization.

## 7.4.2.3 Ensure NTP Authentication Keys Are Strong and Unique (Manual)

Level: L1

Generate a new high-entropy key in the approved secrets manager, configure the
matching value on the NTP server and VOS devices during a controlled change, verify
synchronization, then retire the old key.

## 7.4.3.1 Ensure Only Approved Authoritative NTP Sources Are Configured (Manual)

Level: L1

Delete unapproved server entries. Add only sources listed in the approved inventory,
configure NTPv4 and authentication, deploy, and verify healthy synchronization.

## 7.4.3.2 Ensure NTP Uses an Approved Routing Instance or Management Network (Manual)

Level: L1

Edit the NTP server entry and select the approved Routing Instance, Source Network,
or Source Interface. Update routing as needed, deploy, and verify source address and
synchronization from the intended path.

## 7.4.3.3 Ensure Network Policy Permits NTP Only to Approved Servers (Manual)

Level: L1

Create narrowly scoped rules for the VOS source addresses and approved NTP
destination addresses on UDP/123. Deny and log other NTP traffic at the appropriate
boundary, then test synchronization and failover.

## 7.5.1.1 Ensure BGP Peer Authentication Is Configured Using MD5 (Automated)

Level: L1

Enter configuration mode and configure the password at the most appropriate level:

```text
configure
set routing-instances <routing-instance> protocols bgp <instance-id> password " <strong-shared-password>"
set routing-instances <routing-instance> protocols bgp <instance-id> group <group-
name> password "<strong-shared-password>"
set routing-instances <routing-instance> protocols bgp <instance-id> group <group-
name> neighbor <neighbor-ip> password "<strong-shared-password>"
commit
```

Only one of the three set commands is required for a given design. Coordinate the
matching key with the peer administrator.

## 7.5.1.2 Ensure OSPFv2 Interfaces Use MD5 Authentication (Automated)

Level: L1

In Versa Director, open the applicable appliance or device template, then select
Networking \> Virtual Routers \> OSPF \> Area/Network. For each adjacency-forming
OSPFv2 network, set Authentication Type to MD5, enter a key ID from 0 through 255,
and enter the matching MD5 authentication key. Deploy or commit the configuration,
then verify with:

```text
cli
show ospf neighbor brief
```

## 7.5.1.3 Ensure OSPFv2 Simple Password Authentication Is Not Used (Automated)

Level: L1

In Versa Director, navigate to Networking \> Virtual Routers \> OSPF \> Area/Network.
Change Authentication Type from Simple Password or None to MD5, configure a key
ID and matching MD5 key, deploy the configuration, and confirm the adjacency state.

## 7.5.1.4 Ensure Non-Peering OSPF Interfaces Are Configured as Passive (Manual)

Level: L1

In Versa Director, navigate to the OSPFv2 or OSPFv3 network configuration and enable
Passive for every interface that should advertise its prefix without forming a neighbor
relationship. Deploy and verify that all required adjacencies remain established.

## 7.5.1.5 Ensure RIPv2 Interfaces Use MD5 Authentication (Automated)

Level: L1

Configure RIPv2 MD5 authentication for the applicable routing instance:

```text
configure
set routing-instances <routing-instance> protocols rip <instance-id> authentication-type md5
set routing-instances <routing-instance> protocols rip <instance-id> md5-authentication-key "<shared-key>"
commit
```

Confirm the exact hierarchy with CLI completion on the deployed VOS release, and
coordinate the same key with neighboring routers.

## 7.5.1.6 Ensure Unused Dynamic Routing Protocols Are Disabled (Automated)

Level: L1

Remove unauthorized protocol instances from the relevant routing instance using Versa
Director or the CLI. Example pattern:

```text
configure
delete routing-instances <routing-instance> protocols <unused-protocol> <instance-
id>
commit
```

Use CLI completion and a configuration comparison before committing.

## 7.5.2.1 Ensure BGP Import Policies Are Configured for External Peers (Automated)

Level: L1

Create a BGP peer policy with explicit match conditions and accept/reject actions, then
associate it as the import policy for the external peer or group. In Director use
Networking \> Virtual Routers \> BGP \> Peer/Group Policy, and assign it in the peer
or group advanced settings. Commit and validate received routes.

## 7.5.2.2 Ensure BGP Export Policies Are Configured for External Peers (Automated)

Level: L1

Create an explicit BGP export policy using authorized prefix lists and a final reject
behavior. Associate it with each external peer or group in Networking \> Virtual
Routers \> BGP. Deploy and verify advertised routes with the appropriate BGP
advertised-route operational view for the VOS release.

## 7.5.2.3 Ensure BGP Prefix Limits Are Configured (Automated)

Level: L1

In Director, edit the BGP instance, group, or neighbor and configure Prefix Limit with
an approved maximum, warning threshold, restart interval where applicable, and action.
Versa supports Drop and Warn; use the organization-approved enforcement behavior.
Commit and monitor the session.

## 7.5.2.4 Ensure Route Redistribution Is Restricted by Explicit Policies (Automated)

Level: L1

Disable unnecessary redistribution. For required redistribution, create a policy that
explicitly matches approved routes, applies required tags or metrics, rejects all other
routes, and then attach it to the redistribution configuration. Deploy and inspect resulting
routing tables.

## 7.5.2.5 Ensure Default Routes Are Advertised Only Where Authorized (Manual)

Level: L1

Remove unauthorized default-route origination or restrict it with a policy or route-
existence condition. Use explicit export policies so default routes reach only approved
peers or sites. Validate forwarding after deployment.

## 7.5.3.1 Ensure IKEv2 Is Used for IPsec VPN Profiles (Automated)

Level: L1

Set the IKE Version to v2 for every applicable VPN profile. In Versa Director, navigate
to Services \> IPsec \> VPN Profiles, edit every applicable profile, deploy the
configuration, and verify that the tunnel re-establishes successfully. Use show
configuration orgs org-services | display set | match "ipsec
vpn-profile" to confirm the resulting CLI hierarchy.

## 7.5.3.2 Ensure Certificate-Based Authentication Is Used for IPsec VPNs (Automated)

Level: L1

Set Local Authentication and Peer Authentication to Certificate, select the
appropriate certificate and CA chain, and configure the expected identity. In Versa
Director, navigate to Services \> IPsec \> VPN Profiles, edit every applicable profile,
deploy the configuration, and verify that the tunnel re-establishes successfully. Use
show configuration orgs org-services | display set | match
"ipsec vpn-profile" to confirm the resulting CLI hierarchy.

## 7.5.3.3 Ensure Certificate Revocation Checking Is Enabled (Automated)

Level: L1

Set IKE \> Revocation Check to OCSP and ensure the responder and certificate chain
are reachable and trusted. In Versa Director, navigate to Services \> IPsec \> VPN
Profiles, edit every applicable profile, deploy the configuration, and verify that the
tunnel re-establishes successfully. Use show configuration orgs org-
services | display set | match "ipsec vpn-profile" to confirm the
resulting CLI hierarchy.

## 7.5.3.4 Ensure Weak IKE Hash Algorithms Are Not Configured (Automated)

Level: L1

Remove MD5 and SHA-1 from IKE \> Transform & DH Group and configure SHA-256,
SHA-384, or SHA-512 as supported by the peer. In Versa Director, navigate to Services
\> IPsec \> VPN Profiles, edit every applicable profile, deploy the configuration, and
verify that the tunnel re-establishes successfully. Use show configuration orgs
org-services | display set | match "ipsec vpn-profile" to confirm the
resulting CLI hierarchy.

## 7.5.3.5 Ensure Weak IKE Encryption Algorithms Are Not Configured (Automated)

Level: L1

Remove 3DES from IKE transforms and configure AES-128-GCM or AES-256-GCM
where supported; otherwise use an approved AES-CBC proposal with SHA-256 or
stronger integrity. In Versa Director, navigate to Services \> IPsec \> VPN Profiles, edit
every applicable profile, deploy the configuration, and verify that the tunnel re-
establishes successfully. Use show configuration orgs org-services |
display set | match "ipsec vpn-profile" to confirm the resulting CLI
hierarchy.

## 7.5.3.6 Ensure Strong Diffie-Hellman Groups Are Configured for IKE (Automated)

Level: L1

In IKE \> Transform & DH Group, remove groups 1, 2, 5, 25, and 26. Configure group
14 or stronger, preferably an approved elliptic-curve group such as 19 or 20 where
interoperable. In Versa Director, navigate to Services \> IPsec \> VPN Profiles, edit
every applicable profile, deploy the configuration, and verify that the tunnel re-
establishes successfully. Use show configuration orgs org-services |
display set | match "ipsec vpn-profile" to confirm the resulting CLI
hierarchy.

## 7.5.3.7 Ensure Weak IPsec ESP Transforms Are Not Configured (Automated)

Level: L1

Configure ESP-AES128-GCM or ESP-AES256-GCM where supported. Otherwise use
approved AES encryption with SHA-256, SHA-384, or SHA-512. Remove every 3DES,
NULL, MD5, and SHA-1 proposal. In Versa Director, navigate to Services \> IPsec \>
VPN Profiles, edit every applicable profile, deploy the configuration, and verify that the
tunnel re-establishes successfully. Use show configuration orgs org-
services | display set | match "ipsec vpn-profile" to confirm the
resulting CLI hierarchy.

## 7.5.3.8 Ensure Perfect Forward Secrecy Is Enabled for IPsec (Automated)

Level: L1

Set IPsec \> Perfect Forward Secrecy Group to an approved group such as 14, 15,
16, 19, 20, or 21. Configure the same PFS group on the peer. In Versa Director,
navigate to Services \> IPsec \> VPN Profiles, edit every applicable profile, deploy the
configuration, and verify that the tunnel re-establishes successfully. Use show
configuration orgs org-services | display set | match "ipsec
vpn-profile" to confirm the resulting CLI hierarchy.

## 7.5.3.9 Ensure IPsec Anti-Replay Protection Is Enabled (Automated)

Level: L1

Set IPsec \> Anti-replay to Enable for every applicable VPN profile. In Versa Director,
navigate to Services \> IPsec \> VPN Profiles, edit every applicable profile, deploy the
configuration, and verify that the tunnel re-establishes successfully. Use show
configuration orgs org-services | display set | match "ipsec
vpn-profile" to confirm the resulting CLI hierarchy.

## 7.5.3.10 Ensure IPsec and IKE Rekey Timers Are Configured (Automated)

Level: L1

Configure an approved IKE Rekey Time, IPsec Rekey Time, and, where required,
IPsec Rekey Volume. Use values supported by both peers and monitor rekey success.
In Versa Director, navigate to Services \> IPsec \> VPN Profiles, edit every applicable
profile, deploy the configuration, and verify that the tunnel re-establishes successfully.
Use show configuration orgs org-services | display set | match
"ipsec vpn-profile" to confirm the resulting CLI hierarchy.

## 7.5.3.11 Ensure IKE Authentication and IPsec State-Change Alarms Are Enabled (Automated)

Level: L1

Enable IKE Authentication Failure, IKE State Change, and IPsec State Change
under the VPN profile alarm settings. Ensure generated alarms reach the approved
monitoring platform. In Versa Director, navigate to Services \> IPsec \> VPN Profiles,
edit every applicable profile, deploy the configuration, and verify that the tunnel re-
establishes successfully. Use show configuration orgs org-services |
display set | match "ipsec vpn-profile" to confirm the resulting CLI
hierarchy.

## 7.5.3.12 Ensure IPsec Peer Identity Validation Is Configured (Automated)

Level: L1

Under IKE \> Peer Authentication, select Certificate, configure the expected identity
type and exact identity, and select the appropriate trusted CA chain. Verify the peer
certificate contains the matching identity. In Versa Director, navigate to Services \>
IPsec \> VPN Profiles, edit every applicable profile, deploy the configuration, and verify
that the tunnel re-establishes successfully. Use show configuration orgs org-
services | display set | match "ipsec vpn-profile" to confirm the
resulting CLI hierarchy.

## 7.6.1.1 Ensure Each Administrator Uses a Unique Local Account (Manual)

Level: L1

Create one System User or Organization User for each authorized administrator. In
Director, navigate to Configuration \> Others \> System \> Appliance User
Management, add the user, assign the minimum required role and login type, and
remove routine reliance on shared accounts. Prefer an Organization User when shell
access is not required.

## 7.6.1.2 Ensure Default Local Accounts Are Secured (Manual)

Level: L1

Change the built-in account credentials using the approved Versa Director or VOS
account-management workflow. Store emergency credentials in an approved secrets
manager, restrict retrieval, monitor use, and update any authorized automation securely.

## 7.6.1.3 Ensure Unnecessary Local User Accounts Are Removed or Set to No Login (Manual)

Level: L1

In Director, navigate to Configuration \> Others \> System \> Appliance User
Management \> System Users. Delete unauthorized accounts. For an account that
must remain but must not authenticate, edit Login and select No Login. Commit or
deploy the configuration.

## 7.6.1.4 Ensure Shell Login Is Restricted to Authorized System Administrators (Manual)

Level: L1

In Director, open Appliance User Management \> System Users. Change Login from
Shell to CLI for users who do not require operating-system access, assign Operator
where read-only access is sufficient, or use No Login when interactive access is
unnecessary.

## 7.6.1.5 Ensure a Local Password Policy Is Configured (Automated)

Level: L1

In appliance configuration, navigate to the VOS system password-policy settings and
configure the organization-approved values. Use CLI completion on the deployed
release to identify supported leaves:

```text
configure
set system password-policy ?
# Configure the approved supported values, then:
commit
```

Re-run the audit command and test the policy with a non-production account.

## 7.6.1.6 Ensure Login Lockout and Brute-Force Protection Are Enabled (Automated)

Level: L1

Configure the supported login and user-lockout settings for the deployed release. Use
CLI completion to verify the exact leaves before committing:

```text
configure
set system login ?
set system user-lockout ?
# Configure ban/lockout and the approved failed-attempt threshold.
commit
```

Test with a non-production account and confirm that legitimate administrator recovery
remains available.

## 7.6.2.1 Ensure Least-Privilege Roles Are Assigned to All Users (Manual)

Level: L1

Change each local user's role in Appliance User Management. For external users,
change the RADIUS or TACACS+ versa-user-group returned for the user or group.
Deploy changes and test authorized and prohibited operations.

## 7.6.2.2 Ensure the Admin Role Is Restricted to Authorized Administrators (Manual)

Level: L1

Change users who do not require configuration access to Operator or an appropriate
tenant-scoped role. Remove admin AV-pair mappings from broad identity groups and
require explicit membership in a controlled administrator group.

## 7.6.2.3 Ensure Read-Only Personnel Use the Operator Role (Manual)

Level: L1

Assign Operator to local read-only System Users. On RADIUS or TACACS+, return
versa-user-group = oper for read-only users. Test that the user can view but
cannot modify configuration.

## 7.6.3.1 Ensure Centralized TACACS+ or RADIUS Authentication Is Configured (Automated)

Level: L1

In the applicable Director template, open Management Servers, configure the
approved TACACS+ or RADIUS server IP address, Reachability via, authentication
key, and select Authentication as an action. Deploy the template and perform a
controlled login test before ending the existing session.

## 7.6.3.2 Ensure Redundant External AAA Servers Are Configured (Automated)

Level: L1

Add the secondary TACACS+ or RADIUS server in Management Servers, configure
the same approved authentication and authorization policy, deploy it, and test both
normal operation and failure of the preferred server.

## 7.6.3.3 Ensure External AAA Accounting Is Enabled (Automated)

Level: L1

Edit the approved management server in the Director template and select Accounting
under Actions in addition to Authentication. Deploy the change, validate record delivery,
synchronize time, and configure retention and alerting on the logging platform.

## 7.6.3.4 Ensure AAA Server Reachability Uses an Approved Management Path (Manual)

Level: L1

Edit each management server and select the approved Reachability via network.
Update routing and firewall policy to restrict traffic to authorized AAA server addresses
and required ports. Test authentication and accounting before closing the existing
session.
