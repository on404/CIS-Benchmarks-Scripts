# Remediation steps - CIS Oracle Linux 7 Benchmark v4.0.0 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1.1.1 Ensure cramfs kernel module is not available (Automated)

Level: L1

Run the following script to disable the cramfs module:
-IF- the module is available in the running kernel:
• Create a file ending in .conf with install cramfs /bin/false in the
/etc/modprobe.d/ directory
• Create a file ending in .conf with blacklist cramfs in the /etc/modprobe.d/
directory
• Unload cramfs from the kernel
-IF- available in ANY installed kernel:
• Create a file ending in .conf with blacklist cramfs in the /etc/modprobe.d/
directory
-IF- the kernel module is not available on the system or pre-compiled into the kernel:
• No remediation is necessary

```text
#!/usr/bin/env bash
{
   l_mname="cramfs" # set module name
   l_mtype="fs" # set module type
   l_mpath="/lib/modules/**/kernel/$l_mtype"
   l_mpname="$(tr '-' '_' <<< "$l_mname")"
   l_mndir="$(tr '-' '/' <<< "$l_mname")"
   module_loadable_fix()
   {
      # If the module is currently loadable, add "install {MODULE_NAME} /bin/false" to a file in "/etc/modprobe.d"
      l_loadable="$(modprobe -n -v "$l_mname")"
      [ "$(wc -l <<< "$l_loadable")" -gt "1" ] && l_loadable="$(grep -P --"(^\h*install|\b$l_mname)\b" <<< "$l_loadable")"
      if ! grep -Pq -- '^\h*install \/bin\/(true|false)' <<< "$l_loadable"; then
         echo -e "\n - setting module: \"$l_mname\" to be not loadable"
         echo -e "install $l_mname /bin/false" >> /etc/modprobe.d/"$l_mpname".conf
      fi
   }
   module_loaded_fix()
   {
      # If the module is currently loaded, unload the module
      if lsmod | grep "$l_mname" > /dev/null 2>&1; then
         echo -e "\n - unloading module \"$l_mname\""
         modprobe -r "$l_mname"
      fi
   }
   module_deny_fix()
   {
      # If the module isn't deny listed, denylist the module
      if ! modprobe --showconfig | grep -Pq -- "^\h*blacklist\h+$l_mpname\b"; then
         echo -e "\n - deny listing \"$l_mname\""
         echo -e "blacklist $l_mname" >> /etc/modprobe.d/"$l_mpname".conf
      fi
   }
   # Check if the module exists on the system
   for l_mdir in $l_mpath; do
      if [ -d "$l_mdir/$l_mndir" ] && [ -n "$(ls -A $l_mdir/$l_mndir)" ]; then
         echo -e "\n - module: \"$l_mname\" exists in \"$l_mdir\"\n - checking if disabled..."
         module_deny_fix
         if [ "$l_mdir" = "/lib/modules/$(uname -r)/kernel/$l_mtype" ]; then
            module_loadable_fix
            module_loaded_fix
         fi
      else
         echo -e "\n - module: \"$l_mname\" doesn't exist in \"$l_mdir\"\n"
      fi
   done
   echo -e "\n - remediation of module: \"$l_mname\" complete\n"
}
```

## 1.1.1.2 Ensure freevxfs kernel module is not available (Automated)

Level: L1

Run the following script to disable the freevxfs module:
-IF- the module is available in the running kernel:
• Create a file ending in .conf with install freevxfs /bin/false in the
/etc/modprobe.d/ directory
• Create a file ending in .conf with blacklist freevxfs in the /etc/modprobe.d/
directory
• Unload freevxfs from the kernel
-IF- available in ANY installed kernel:
• Create a file ending in .conf with blacklist freevxfs in the /etc/modprobe.d/
directory
-IF- the kernel module is not available on the system or pre-compiled into the kernel:
• No remediation is necessary

```text
#!/usr/bin/env bash
{
   l_mname="freevxfs" # set module name
   l_mtype="fs" # set module type
   l_mpath="/lib/modules/**/kernel/$l_mtype"
   l_mpname="$(tr '-' '_' <<< "$l_mname")"
   l_mndir="$(tr '-' '/' <<< "$l_mname")"
   module_loadable_fix()
   {
      # If the module is currently loadable, add "install {MODULE_NAME} /bin/false" to a file in "/etc/modprobe.d"
      l_loadable="$(modprobe -n -v "$l_mname")"
      [ "$(wc -l <<< "$l_loadable")" -gt "1" ] && l_loadable="$(grep -P --"(^\h*install|\b$l_mname)\b" <<< "$l_loadable")"
      if ! grep -Pq -- '^\h*install \/bin\/(true|false)' <<< "$l_loadable"; then
         echo -e "\n - setting module: \"$l_mname\" to be not loadable"
         echo -e "install $l_mname /bin/false" >> /etc/modprobe.d/"$l_mpname".conf
      fi
   }
   module_loaded_fix()
   {
      # If the module is currently loaded, unload the module
      if lsmod | grep "$l_mname" > /dev/null 2>&1; then
         echo -e "\n - unloading module \"$l_mname\""
         modprobe -r "$l_mname"
      fi
   }
   module_deny_fix()
   {
      # If the module isn't deny listed, denylist the module
      if ! modprobe --showconfig | grep -Pq -- "^\h*blacklist\h+$l_mpname\b"; then
         echo -e "\n - deny listing \"$l_mname\""
         echo -e "blacklist $l_mname" >> /etc/modprobe.d/"$l_mpname".conf
      fi
   }
   # Check if the module exists on the system
   for l_mdir in $l_mpath; do
      if [ -d "$l_mdir/$l_mndir" ] && [ -n "$(ls -A $l_mdir/$l_mndir)" ]; then
         echo -e "\n - module: \"$l_mname\" exists in \"$l_mdir\"\n - checking if disabled..."
         module_deny_fix
         if [ "$l_mdir" = "/lib/modules/$(uname -r)/kernel/$l_mtype" ]; then
            module_loadable_fix
            module_loaded_fix
         fi
      else
         echo -e "\n - module: \"$l_mname\" doesn't exist in \"$l_mdir\"\n"
      fi
   done
   echo -e "\n - remediation of module: \"$l_mname\" complete\n"
}
```

## 1.1.1.3 Ensure hfs kernel module is not available (Automated)

Level: L1

Run the following script to disable the hfs module:
-IF- the module is available in the running kernel:
• Create a file ending in .conf with install hfs /bin/false in the
/etc/modprobe.d/ directory
• Create a file ending in .conf with blacklist hfs in the /etc/modprobe.d/
directory
• Unload hfs from the kernel
-IF- available in ANY installed kernel:
• Create a file ending in .conf with blacklist hfs in the /etc/modprobe.d/
directory
-IF- the kernel module is not available on the system or pre-compiled into the kernel:
• No remediation is necessary

```text
#!/usr/bin/env bash
{
   l_mname="hfs" # set module name
   l_mtype="fs" # set module type
   l_mpath="/lib/modules/**/kernel/$l_mtype"
   l_mpname="$(tr '-' '_' <<< "$l_mname")"
   l_mndir="$(tr '-' '/' <<< "$l_mname")"
   module_loadable_fix()
   {
      # If the module is currently loadable, add "install {MODULE_NAME} /bin/false" to a file in "/etc/modprobe.d"
      l_loadable="$(modprobe -n -v "$l_mname")"
      [ "$(wc -l <<< "$l_loadable")" -gt "1" ] && l_loadable="$(grep -P --"(^\h*install|\b$l_mname)\b" <<< "$l_loadable")"
      if ! grep -Pq -- '^\h*install \/bin\/(true|false)' <<< "$l_loadable"; then
         echo -e "\n - setting module: \"$l_mname\" to be not loadable"
         echo -e "install $l_mname /bin/false" >> /etc/modprobe.d/"$l_mpname".conf
      fi
   }
   module_loaded_fix()
   {
      # If the module is currently loaded, unload the module
      if lsmod | grep "$l_mname" > /dev/null 2>&1; then
         echo -e "\n - unloading module \"$l_mname\""
         modprobe -r "$l_mname"
      fi
   }
   module_deny_fix()
   {
      # If the module isn't deny listed, denylist the module
      if ! modprobe --showconfig | grep -Pq -- "^\h*blacklist\h+$l_mpname\b"; then
         echo -e "\n - deny listing \"$l_mname\""
         echo -e "blacklist $l_mname" >> /etc/modprobe.d/"$l_mpname".conf
      fi
   }
   # Check if the module exists on the system
   for l_mdir in $l_mpath; do
      if [ -d "$l_mdir/$l_mndir" ] && [ -n "$(ls -A $l_mdir/$l_mndir)" ]; then
         echo -e "\n - module: \"$l_mname\" exists in \"$l_mdir\"\n - checking if disabled..."
         module_deny_fix
         if [ "$l_mdir" = "/lib/modules/$(uname -r)/kernel/$l_mtype" ]; then
            module_loadable_fix
            module_loaded_fix
         fi
      else
         echo -e "\n - module: \"$l_mname\" doesn't exist in \"$l_mdir\"\n"
      fi
   done
   echo -e "\n - remediation of module: \"$l_mname\" complete\n"
}
```

## 1.1.1.4 Ensure hfsplus kernel module is not available (Automated)

Level: L1

Run the following script to disable the hfsplus module:
-IF- the module is available in the running kernel:
• Create a file ending in .conf with install hfsplus /bin/false in the
/etc/modprobe.d/ directory
• Create a file ending in .conf with blacklist hfsplus in the /etc/modprobe.d/
directory
• Unload hfsplus from the kernel
-IF- available in ANY installed kernel:
• Create a file ending in .conf with blacklist hfsplus in the /etc/modprobe.d/
directory
-IF- the kernel module is not available on the system or pre-compiled into the kernel:
• No remediation is necessary

```text
#!/usr/bin/env bash
{
   l_mname="hfsplus" # set module name
   l_mtype="fs" # set module type
   l_mpath="/lib/modules/**/kernel/$l_mtype"
   l_mpname="$(tr '-' '_' <<< "$l_mname")"
   l_mndir="$(tr '-' '/' <<< "$l_mname")"
   module_loadable_fix()
   {
      # If the module is currently loadable, add "install {MODULE_NAME} /bin/false" to a file in "/etc/modprobe.d"
      l_loadable="$(modprobe -n -v "$l_mname")"
      [ "$(wc -l <<< "$l_loadable")" -gt "1" ] && l_loadable="$(grep -P --"(^\h*install|\b$l_mname)\b" <<< "$l_loadable")"
      if ! grep -Pq -- '^\h*install \/bin\/(true|false)' <<< "$l_loadable"; then
         echo -e "\n - setting module: \"$l_mname\" to be not loadable"
         echo -e "install $l_mname /bin/false" >> /etc/modprobe.d/"$l_mpname".conf
      fi
   }
   module_loaded_fix()
   {
      # If the module is currently loaded, unload the module
      if lsmod | grep "$l_mname" > /dev/null 2>&1; then
         echo -e "\n - unloading module \"$l_mname\""
         modprobe -r "$l_mname"
      fi
   }
   module_deny_fix()
   {
      # If the module isn't deny listed, denylist the module
      if ! modprobe --showconfig | grep -Pq -- "^\h*blacklist\h+$l_mpname\b"; then
         echo -e "\n - deny listing \"$l_mname\""
         echo -e "blacklist $l_mname" >> /etc/modprobe.d/"$l_mpname".conf
      fi
   }
   # Check if the module exists on the system
   for l_mdir in $l_mpath; do
      if [ -d "$l_mdir/$l_mndir" ] && [ -n "$(ls -A $l_mdir/$l_mndir)" ]; then
         echo -e "\n - module: \"$l_mname\" exists in \"$l_mdir\"\n - checking if disabled..."
         module_deny_fix
         if [ "$l_mdir" = "/lib/modules/$(uname -r)/kernel/$l_mtype" ]; then
            module_loadable_fix
            module_loaded_fix
         fi
      else
         echo -e "\n - module: \"$l_mname\" doesn't exist in \"$l_mdir\"\n"
      fi
   done
   echo -e "\n - remediation of module: \"$l_mname\" complete\n"
}
```

## 1.1.1.5 Ensure jffs2 kernel module is not available (Automated)

Level: L1

Run the following script to disable the jffs2 module:
-IF- the module is available in the running kernel:
• Create a file ending in .conf with install jffs2 /bin/false in the
/etc/modprobe.d/ directory
• Create a file ending in .conf with blacklist jffs2 in the /etc/modprobe.d/
directory
• Unload jffs2 from the kernel
-IF- available in ANY installed kernel:
• Create a file ending in .conf with blacklist jffs2 in the /etc/modprobe.d/
directory
-IF- the kernel module is not available on the system or pre-compiled into the kernel:
• No remediation is necessary

```text
#!/usr/bin/env bash
{
   l_mname="jffs2" # set module name
   l_mtype="fs" # set module type
   l_mpath="/lib/modules/**/kernel/$l_mtype"
   l_mpname="$(tr '-' '_' <<< "$l_mname")"
   l_mndir="$(tr '-' '/' <<< "$l_mname")"
   module_loadable_fix()
   {
      # If the module is currently loadable, add "install {MODULE_NAME} /bin/false" to a file in "/etc/modprobe.d"
      l_loadable="$(modprobe -n -v "$l_mname")"
      [ "$(wc -l <<< "$l_loadable")" -gt "1" ] && l_loadable="$(grep -P --"(^\h*install|\b$l_mname)\b" <<< "$l_loadable")"
      if ! grep -Pq -- '^\h*install \/bin\/(true|false)' <<< "$l_loadable"; then
         echo -e "\n - setting module: \"$l_mname\" to be not loadable"
         echo -e "install $l_mname /bin/false" >> /etc/modprobe.d/"$l_mpname".conf
      fi
   }
   module_loaded_fix()
   {
      # If the module is currently loaded, unload the module
      if lsmod | grep "$l_mname" > /dev/null 2>&1; then
         echo -e "\n - unloading module \"$l_mname\""
         modprobe -r "$l_mname"
      fi
   }
   module_deny_fix()
   {
      # If the module isn't deny listed, denylist the module
      if ! modprobe --showconfig | grep -Pq -- "^\h*blacklist\h+$l_mpname\b"; then
         echo -e "\n - deny listing \"$l_mname\""
         echo -e "blacklist $l_mname" >> /etc/modprobe.d/"$l_mpname".conf
      fi
   }
   # Check if the module exists on the system
   for l_mdir in $l_mpath; do
      if [ -d "$l_mdir/$l_mndir" ] && [ -n "$(ls -A $l_mdir/$l_mndir)" ]; then
         echo -e "\n - module: \"$l_mname\" exists in \"$l_mdir\"\n - checking if disabled..."
         module_deny_fix
         if [ "$l_mdir" = "/lib/modules/$(uname -r)/kernel/$l_mtype" ]; then
            module_loadable_fix
            module_loaded_fix
         fi
      else
         echo -e "\n - module: \"$l_mname\" doesn't exist in \"$l_mdir\"\n"
      fi
   done
   echo -e "\n - remediation of module: \"$l_mname\" complete\n"
}
```

## 1.1.1.6 Ensure squashfs kernel module is not available (Automated)

Level: L2

Run the following script to disable the squashfs module:
-IF- the module is available in the running kernel:
• Create a file ending in .conf with install squashfs /bin/false in the
/etc/modprobe.d/ directory
• Create a file ending in .conf with blacklist squashfs in the /etc/modprobe.d/
directory
• Unload squashfs from the kernel
-IF- available in ANY installed kernel:
• Create a file ending in .conf with blacklist squashfs in the /etc/modprobe.d/
directory
-IF- the kernel module is not available on the system or pre-compiled into the kernel:
• No remediation is necessary

```text
#!/usr/bin/env bash
{
   l_mname="squashfs" # set module name
   l_mtype="fs" # set module type
   l_mpath="/lib/modules/**/kernel/$l_mtype"
   l_mpname="$(tr '-' '_' <<< "$l_mname")"
   l_mndir="$(tr '-' '/' <<< "$l_mname")"
   module_loadable_fix()
   {
      # If the module is currently loadable, add "install {MODULE_NAME} /bin/false" to a file in "/etc/modprobe.d"
      l_loadable="$(modprobe -n -v "$l_mname")"
      [ "$(wc -l <<< "$l_loadable")" -gt "1" ] && l_loadable="$(grep -P --"(^\h*install|\b$l_mname)\b" <<< "$l_loadable")"
      if ! grep -Pq -- '^\h*install \/bin\/(true|false)' <<< "$l_loadable"; then
         echo -e "\n - setting module: \"$l_mname\" to be not loadable"
         echo -e "install $l_mname /bin/false" >> /etc/modprobe.d/"$l_mpname".conf
      fi
   }
   module_loaded_fix()
   {
      # If the module is currently loaded, unload the module
      if lsmod | grep "$l_mname" > /dev/null 2>&1; then
         echo -e "\n - unloading module \"$l_mname\""
         modprobe -r "$l_mname"
      fi
   }
   module_deny_fix()
   {
      # If the module isn't deny listed, denylist the module
      if ! modprobe --showconfig | grep -Pq -- "^\h*blacklist\h+$l_mpname\b"; then
         echo -e "\n - deny listing \"$l_mname\""
         echo -e "blacklist $l_mname" >> /etc/modprobe.d/"$l_mpname".conf
      fi
   }
   # Check if the module exists on the system
   for l_mdir in $l_mpath; do
      if [ -d "$l_mdir/$l_mndir" ] && [ -n "$(ls -A $l_mdir/$l_mndir)" ]; then
         echo -e "\n - module: \"$l_mname\" exists in \"$l_mdir\"\n - checking if disabled..."
         module_deny_fix
         if [ "$l_mdir" = "/lib/modules/$(uname -r)/kernel/$l_mtype" ]; then
            module_loadable_fix
            module_loaded_fix
         fi
      else
         echo -e "\n - module: \"$l_mname\" doesn't exist in \"$l_mdir\"\n"
      fi
   done
   echo -e "\n - remediation of module: \"$l_mname\" complete\n"
}
```

## 1.1.1.7 Ensure udf kernel module is not available (Automated)

Level: L2

Run the following script to disable the udf module:
-IF- the module is available in the running kernel:
• Create a file ending in .conf with install udf /bin/false in the
/etc/modprobe.d/ directory
• Create a file ending in .conf with blacklist udf in the /etc/modprobe.d/
directory
• Unload udf from the kernel
-IF- available in ANY installed kernel:
• Create a file ending in .conf with blacklist udf in the /etc/modprobe.d/
directory
-IF- the kernel module is not available on the system or pre-compiled into the kernel:
• No remediation is necessary

```text
#!/usr/bin/env bash
{
   l_mname="udf" # set module name
   l_mtype="fs" # set module type
   l_mpath="/lib/modules/**/kernel/$l_mtype"
   l_mpname="$(tr '-' '_' <<< "$l_mname")"
   l_mndir="$(tr '-' '/' <<< "$l_mname")"
   module_loadable_fix()
   {
      # If the module is currently loadable, add "install {MODULE_NAME} /bin/false" to a file in "/etc/modprobe.d"
      l_loadable="$(modprobe -n -v "$l_mname")"
      [ "$(wc -l <<< "$l_loadable")" -gt "1" ] && l_loadable="$(grep -P --"(^\h*install|\b$l_mname)\b" <<< "$l_loadable")"
      if ! grep -Pq -- '^\h*install \/bin\/(true|false)' <<< "$l_loadable"; then
         echo -e "\n - setting module: \"$l_mname\" to be not loadable"
         echo -e "install $l_mname /bin/false" >> /etc/modprobe.d/"$l_mpname".conf
      fi
   }
   module_loaded_fix()
   {
      # If the module is currently loaded, unload the module
      if lsmod | grep "$l_mname" > /dev/null 2>&1; then
         echo -e "\n - unloading module \"$l_mname\""
         modprobe -r "$l_mname"
      fi
   }
   module_deny_fix()
   {
      # If the module isn't deny listed, denylist the module
      if ! modprobe --showconfig | grep -Pq -- "^\h*blacklist\h+$l_mpname\b"; then
         echo -e "\n - deny listing \"$l_mname\""
         echo -e "blacklist $l_mname" >> /etc/modprobe.d/"$l_mpname".conf
      fi
   }
   # Check if the module exists on the system
   for l_mdir in $l_mpath; do
      if [ -d "$l_mdir/$l_mndir" ] && [ -n "$(ls -A $l_mdir/$l_mndir)" ]; then
         echo -e "\n - module: \"$l_mname\" exists in \"$l_mdir\"\n - checking if disabled..."
         module_deny_fix
         if [ "$l_mdir" = "/lib/modules/$(uname -r)/kernel/$l_mtype" ]; then
            module_loadable_fix
            module_loaded_fix
         fi
      else
         echo -e "\n - module: \"$l_mname\" doesn't exist in \"$l_mdir\"\n"
      fi
   done
   echo -e "\n - remediation of module: \"$l_mname\" complete\n"
}
```

## 1.1.1.8 Ensure usb-storage kernel module is not available (Automated)

Level: L1 Server , L2 Workstation

Run the following script to disable the usb-storage module:
-IF- the module is available in the running kernel:
• Create a file ending in .conf with install usb-storage /bin/false in the
/etc/modprobe.d/ directory
• Create a file ending in .conf with blacklist usb-storage in the
/etc/modprobe.d/ directory
• Unload usb-storage from the kernel
-IF- available in ANY installed kernel:
• Create a file ending in .conf with blacklist usb-storage in the
/etc/modprobe.d/ directory
-IF- the kernel module is not available on the system or pre-compiled into the kernel:
• No remediation is necessary

```text
#!/usr/bin/env bash
{
   l_mname="usb-storage" # set module name
   l_mtype="drivers" # set module type
   l_mpath="/lib/modules/**/kernel/$l_mtype"
   l_mpname="$(tr '-' '_' <<< "$l_mname")"
   l_mndir="$(tr '-' '/' <<< "$l_mname")"
   module_loadable_fix()
   {
      # If the module is currently loadable, add "install {MODULE_NAME} /bin/false" to a file in "/etc/modprobe.d"
      l_loadable="$(modprobe -n -v "$l_mname")"
      [ "$(wc -l <<< "$l_loadable")" -gt "1" ] && l_loadable="$(grep -P --"(^\h*install|\b$l_mname)\b" <<< "$l_loadable")"
      if ! grep -Pq -- '^\h*install \/bin\/(true|false)' <<< "$l_loadable"; then
         echo -e "\n - setting module: \"$l_mname\" to be not loadable"
         echo -e "install $l_mname /bin/false" >> /etc/modprobe.d/"$l_mpname".conf
      fi
   }
   module_loaded_fix()
   {
      # If the module is currently loaded, unload the module
      if lsmod | grep "$l_mname" > /dev/null 2>&1; then
         echo -e "\n - unloading module \"$l_mname\""
         modprobe -r "$l_mname"
      fi
   }
   module_deny_fix()
   {
      # If the module isn't deny listed, denylist the module
      if ! modprobe --showconfig | grep -Pq -- "^\h*blacklist\h+$l_mpname\b"; then
         echo -e "\n - deny listing \"$l_mname\""
         echo -e "blacklist $l_mname" >> /etc/modprobe.d/"$l_mpname".conf
      fi
   }
   # Check if the module exists on the system
   for l_mdir in $l_mpath; do
      if [ -d "$l_mdir/$l_mndir" ] && [ -n "$(ls -A $l_mdir/$l_mndir)" ]; then
         echo -e "\n - module: \"$l_mname\" exists in \"$l_mdir\"\n - checking if disabled..."
         module_deny_fix
         if [ "$l_mdir" = "/lib/modules/$(uname -r)/kernel/$l_mtype" ]; then
            module_loadable_fix
            module_loaded_fix
         fi
      else
         echo -e "\n - module: \"$l_mname\" doesn't exist in \"$l_mdir\"\n"
      fi
   done
   echo -e "\n - remediation of module: \"$l_mname\" complete\n"
}
```

## 1.1.2.1.1 Ensure /tmp is a separate partition (Automated)

Level: L1

Create or update an entry for /tmp in /etc/fstab:
_ Example:_

```text
tmpfs /tmp tmpfs     defaults,rw,nosuid,nodev,noexec,relatime  0 0
```

Run the following command to remount /tmp

```text
# mount -o remount,noexec,nodev,nosuid /tmp
```

- OR - if /tmp is not already mounted, run the following command to mount /tmp:

```text
# mount /tmp
```

## 1.1.2.1.2 Ensure nodev option set on /tmp partition (Automated)

Level: L1

- IF - a separate partition exists for /tmp.
Edit the /etc/fstab file and add nodev to the fourth field (mounting options) for the /tmp
partition.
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

## 1.1.2.2.1 Ensure /dev/shm is a separate partition (Automated)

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

Note: It is recommended to use tmpfs as the device/filesystem type as /dev/shm is used
as shared memory space by applications.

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

Note: It is recommended to use tmpfs as the device/filesystem type as /dev/shm is used
as shared memory space by applications.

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

Note: It is recommended to use tmpfs as the device/filesystem type as /dev/shm is used
as shared memory space by applications.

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
<device> /home    <fstype>     defaults,rw,nosuid,nodev,noexec,relatime  0 0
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
<device> /home    <fstype>     defaults,rw,nosuid,nodev,noexec,relatime  0 0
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
Edit the /etc/fstab file and add nodev to the fourth field (mounting options) for the /var
partition.
Example:

```text
<device> /var    <fstype>     defaults,rw,nosuid,nodev,noexec,relatime  0 0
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
<device> /var    <fstype>     defaults,rw,nosuid,nodev,noexec,relatime  0 0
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

## 1.2.1 Ensure GPG keys are configured (Manual)

Level: L1

Update your package manager GPG keys in accordance with site policy.

## 1.2.2 Ensure gpgcheck is globally activated (Automated)

Level: L1

Edit /etc/yum.conf and set gpgcheck=1 in the [main] section.
Example:

```text
# sed -i 's/^gpgcheck\s*=\s*.*/gpgcheck=1/' /etc/yum.conf
```

Edit any failing files in /etc/yum.repos.d/* and set all instances starting with gpgcheck
to 1.
Example:

```text
# find /etc/yum.repos.d/ -name "*.repo" -exec echo "Checking:" {} \; -exec sed -ri 's/^gpgcheck\s*=\s*.*/gpgcheck=1/' {} \;
```

## 1.2.3 Ensure repo_gpgcheck is globally activated (Manual)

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

## 1.2.4 Ensure package manager repositories are configured (Manual)

Level: L1

Configure your package manager repositories according to site policy.

## 1.2.5 Ensure updates, patches, and additional security software are installed (Manual)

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

## 1.3.1 Ensure bootloader password is set (Automated)

Level: L1

Create an encrypted password with grub2-setpassword:

```text
# grub2-setpassword
Enter password: <password>
Confirm password: <password>
```

Note: Requires version 7.2 or later

## 1.3.2 Ensure permissions on bootloader config are configured (Automated)

Level: L1

Run the following to update the mode, ownership, and group ownership of the grub
configuration files:
-IF- the system uses UEFI (Files located in /boot/efi/EFI/*)
Edit /etc/fstab and add the fmask=0077, uid=0, and gid=0 options:
Example:

```text
<device> /boot/efi vfat defaults,umask=0027,fmask=0077,uid=0,gid=0 0 0
```

Note: This may require a re-boot to enable the change
-OR-
-IF- the system uses BIOS (Files located in /boot/grub2/*)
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

## 1.3.3 Ensure authentication required for single user mode (Automated)

Level: L1

Edit /usr/lib/systemd/system/rescue.service and
/usr/lib/systemd/system/emergency.service and set ExecStart to use /sbin/sulogin
or /usr/sbin/sulogin:

```text
ExecStart=-/bin/sh -c "/sbin/sulogin; /usr/bin/systemctl --fail --no-block default"
```

## 1.4.1 Ensure address space layout randomization (ASLR) is enabled (Automated)

Level: L1

Set the following parameter in /etc/sysctl.conf or a file in /etc/sysctl.d/ ending in
.conf:
• kernel.randomize_va_space = 2
Example:

```text
# printf '%s\n' "kernel.randomize_va_space = 2" >> /etc/sysctl.d/60-kernel_sysctl.conf
```

Run the following command to set the active kernel parameter:

```text
# sysctl -w kernel.randomize_va_space=2
```

Note: If these settings appear in a canonically later file, or later in the same file, these
settings will be overwritten

## 1.4.2 Ensure ptrace_scope is restricted (Automated)

Level: L1

Set the following parameter in /etc/sysctl.conf or a file in /etc/sysctl.d/ ending in
.conf:
• kernel.yama.ptrace_scope = 1
Example:

```text
# printf '%s\n' "kernel.yama.ptrace_scope = 1" >> /etc/sysctl.d/60-kernel_sysctl.conf
```

Run the following command to set the active kernel parameter:

```text
# sysctl -w kernel.yama.ptrace_scope=1
```

Note: If these settings appear in a canonically later file, or later in the same file, these
settings will be overwritten

## 1.4.3 Ensure core dump backtraces are disabled (Automated)

Level: L1

Create or edit the file /etc/systemd/coredump.conf and edit or add the following line:

```text
ProcessSizeMax=0
```

## 1.4.4 Ensure core dump storage is disabled (Automated)

Level: L1

Create or edit the file /etc/systemd/coredump.conf and edit or add the following line:

```text
Storage=none
```

## 1.5.1.1 Ensure SELinux is installed (Automated)

Level: L1

Run the following command to install SELinux:

```text
# yum install libselinux
```

## 1.5.1.2 Ensure SELinux is not disabled in bootloader configuration (Automated)

Level: L1

Run the following command to remove the selinux=0 and enforcing=0 parameters:

```text
grubby --update-kernel ALL --remove-args "selinux=0 enforcing=0"
```

Edit /etc/default/grub and remove selinux=0 and enforcing=0 from all lines
beginning with GRUB_CMDLINE_LINUX= or GRUB_CMDLINE_LINUX_DEFAULT=:
Example:

```text
# sed -ri 's/\s*(selinux|enforcing)=0\s*//g' /etc/default/grub
```

## 1.5.1.3 Ensure SELinux policy is configured (Automated)

Level: L1

Edit the /etc/selinux/config file to set the SELINUXTYPE parameter:

```text
SELINUXTYPE=targeted
```

## 1.5.1.4 Ensure the SELinux mode is not disabled (Automated)

Level: L1

Run one of the following commands to set SELinux's running mode:
To set SELinux mode to Enforcing:

```text
# setenforce 1
```

-OR-
To set SELinux mode to Permissive:

```text
# setenforce 0
```

Edit the /etc/selinux/config file to set the SELINUX parameter:
For Enforcing mode:

```text
SELINUX=enforcing
```

-OR-
For Permissive mode:

```text
SELINUX=permissive
```

## 1.5.1.5 Ensure the SELinux mode is enforcing (Automated)

Level: L2

Run the following command to set SELinux's running mode:

```text
# setenforce 1
```

Edit the /etc/selinux/config file to set the SELINUX parameter:
For Enforcing mode:

```text
SELINUX=enforcing
```

## 1.5.1.6 Ensure no unconfined services exist (Automated)

Level: L1

Investigate any unconfined processes found during the audit action. They may need to
have an existing security context assigned to them or a policy built for them.

## 1.5.1.7 Ensure the MCS Translation Service (mcstrans) is not installed (Automated)

Level: L1

Run the following command to uninstall mcstrans:

```text
# yum remove mcstrans
```

## 1.5.1.8 Ensure SETroubleshoot is not installed (Automated)

Level: L1

Run the following command to uninstall setroubleshoot:

```text
# yum remove setroubleshoot
```

## 1.6.1 Ensure message of the day is configured properly (Automated)

Level: L1

Edit the /etc/motd file with the appropriate contents according to your site policy,
remove any instances of \m , \r , \s , \v or references to the OS platform
-OR-
-IF- the motd is not used, this file can be removed.
Run the following command to remove the motd file:

```text
# rm /etc/motd
```

## 1.6.2 Ensure local login warning banner is configured properly (Automated)

Level: L1

Edit the /etc/issue file with the appropriate contents according to your site policy,
remove any instances of \m , \r , \s , \v or references to the OS platform
Example:

```text
# echo "Authorized users only. All activity may be monitored and reported." > /etc/issue
```

## 1.6.3 Ensure remote login warning banner is configured properly (Automated)

Level: L1

Edit the /etc/issue.net file with the appropriate contents according to your site policy,
remove any instances of \m , \r , \s , \v or references to the OS platform
Example:

```text
# echo "Authorized users only. All activity may be monitored and reported." > /etc/issue.net
```

## 1.6.4 Ensure access to /etc/motd is configured (Automated)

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

## 1.6.5 Ensure access to /etc/issue is configured (Automated)

Level: L1

Run the following commands to set mode, owner, and group on /etc/issue:

```text
# chown root:root $(readlink -e /etc/issue)
# chmod u-x,go-wx $(readlink -e /etc/issue)
```

## 1.6.6 Ensure access to /etc/issue.net is configured (Automated)

Level: L1

Run the following commands to set mode, owner, and group on /etc/issue.net:

```text
# chown root:root $(readlink -e /etc/issue.net)
# chmod u-x,go-wx $(readlink -e /etc/issue.net)
```

## 1.7.1 Ensure GNOME Display Manager is removed (Automated)

Level: L2

Run the following command to remove the gdm package

```text
# yum remove gdm
```

## 1.7.2 Ensure GDM login banner is configured (Automated)

Level: L1

Run the following script to verify that the banner message is enabled and set:

```text
#!/usr/bin/env bash
{
   l_pkgoutput=""
   if command -v dpkg-query > /dev/null 2>&1; then
      l_pq="dpkg-query -W"
   elif command -v rpm > /dev/null 2>&1; then
      l_pq="rpm -q"
   fi
   l_pcl="gdm gdm3" # Space seporated list of packages to check
   for l_pn in $l_pcl; do
      $l_pq "$l_pn" > /dev/null 2>&1 && l_pkgoutput="$l_pkgoutput\n - Package: \"$l_pn\" exists on the system\n - checking configuration"
   done
   if [ -n "$l_pkgoutput" ]; then
      l_gdmprofile="gdm" # Set this to desired profile name IaW Local site policy
      l_bmessage="'Authorized uses only. All activity may be monitored and reported'" # Set to desired banner message
      if [ ! -f "/etc/dconf/profile/$l_gdmprofile" ]; then
         echo "Creating profile \"$l_gdmprofile\""
         echo -e "user-db:user\nsystem-db:$l_gdmprofile\nfile-db:/usr/share/$l_gdmprofile/greeter-dconf-defaults" > /etc/dconf/profile/$l_gdmprofile
      fi
      if [ ! -d "/etc/dconf/db/$l_gdmprofile.d/" ]; then
         echo "Creating dconf database directory \"/etc/dconf/db/$l_gdmprofile.d/\""
         mkdir /etc/dconf/db/$l_gdmprofile.d/
      fi
      if ! grep -Piq '^\h*banner-message-enable\h*=\h*true\b' /etc/dconf/db/$l_gdmprofile.d/*;
then
         echo "creating gdm keyfile for machine-wide settings"
         if ! grep -Piq -- '^\h*banner-message-enable\h*=\h*' /etc/dconf/db/$l_gdmprofile.d/*;
then
            l_kfile="/etc/dconf/db/$l_gdmprofile.d/01-banner-message"
            echo -e "\n[org/gnome/login-screen]\nbanner-message-enable=true" >> "$l_kfile"
         else
            l_kfile="$(grep -Pil -- '^\h*banner-message-enable\h*=\h*' /etc/dconf/db/$l_gdmprofile.d/*)"
            ! grep -Pq '^\h*\[org\/gnome\/login-screen\]' "$l_kfile" && sed -ri '/^\s*banner-message-enable/ i\[org/gnome/login-screen]' "$l_kfile"
            ! grep -Pq '^\h*banner-message-enable\h*=\h*true\b' "$l_kfile" && sed -ri 's/^\s*(banner-message-enable\s*=\s*)(\S+)(\s*.*$)/\1true \3//' "$l_kfile"
 #           sed -ri '/^\s*\[org\/gnome\/login-screen\]/ a\\nbanner-message-enable=true' "$l_kfile"
         fi
      fi
      if ! grep -Piq "^\h*banner-message-text=[\'\"]+\S+" "$l_kfile"; then
         sed -ri "/^\s*banner-message-enable/ a\banner-message-text=$l_bmessage" "$l_kfile"
      fi
      dconf update
   else
      echo -e "\n\n - GNOME Desktop Manager isn't installed\n - Recommendation is Not Applicable\n - No remediation required\n"
   fi
}
```

Note:
• There is no character limit for the banner message. gnome-shell autodetects
longer stretches of text and enters two column mode.
• The banner message cannot be read from an external file.
OR
Run the following command to remove the gdm package:

```text
# yum remove gdm
```

## 1.7.3 Ensure GDM disable-user-list option is enabled (Automated)

Level: L1

Run the following script to enable the disable-user-list option:
Note: the l_gdm_profile variable in the script can be changed if a different profile name
is desired in accordance with local site policy.

```text
#!/usr/bin/env bash
{
   l_gdmprofile="gdm"
   if [ ! -f "/etc/dconf/profile/$l_gdmprofile" ]; then
      echo "Creating profile \"$l_gdmprofile\""
      echo -e "user-db:user\nsystem-db:$l_gdmprofile\nfile-db:/usr/share/$l_gdmprofile/greeter-dconf-defaults" > /etc/dconf/profile/$l_gdmprofile
   fi
   if [ ! -d "/etc/dconf/db/$l_gdmprofile.d/" ]; then
      echo "Creating dconf database directory \"/etc/dconf/db/$l_gdmprofile.d/\""
      mkdir /etc/dconf/db/$l_gdmprofile.d/
   fi
   if ! grep -Piq '^\h*disable-user-list\h*=\h*true\b' /etc/dconf/db/$l_gdmprofile.d/*; then
      echo "creating gdm keyfile for machine-wide settings"
      if ! grep -Piq -- '^\h*\[org\/gnome\/login-screen\]' /etc/dconf/db/$l_gdmprofile.d/*; then
         echo -e "\n[org/gnome/login-screen]\n# Do not show the user list\ndisable-user-list=true" >> /etc/dconf/db/$l_gdmprofile.d/00-login-screen
      else
         sed -ri '/^\s*\[org\/gnome\/login-screen\]/ a\# Do not show the user list\ndisable-user-list=true' $(grep -Pil -- '^\h*\[org\/gnome\/login-screen\]' /etc/dconf/db/$l_gdmprofile.d/*)
      fi
   fi
   dconf update
}
```

Note: When the user profile is created or changed, the user will need to log out and log
in again before the changes will be applied.
OR
Run the following command to remove the GNOME package:

```text
# yum remove gdm
```

## 1.7.4 Ensure GDM screen locks when the user is idle (Automated)

Level: L1

Create or edit a file in the /etc/dconf/profile/ and verify it includes the following:

```text
user-db:user
system-db:{NAME_OF_DCONF_DATABASE}
```

Note: local is the name of a dconf database used in the examples.
Example:

```text
# echo -e '\nuser-db:user\nsystem-db:local' >> /etc/dconf/profile/user
```

Create the directory /etc/dconf/db/{NAME_OF_DCONF_DATABASE}.d/ if it doesn't already
exist:
Example:

```text
# mkdir /etc/dconf/db/local.d
```

Create the key file `/etc/dconf/db/{NAME_OF_DCONF_DATABASE}.d/{FILE_NAME} to
provide information for the {NAME_OF_DCONF_DATABASE} database:
Example script:

```text
#!/usr/bin/env bash
{
   l_key_file="/etc/dconf/db/local.d/00-screensaver"
   l_idmv="900" # Set max value for idle-delay in seconds (between 1 and 900)
   l_ldmv="5" # Set max value for lock-delay in seconds (between 0 and 5)
   {
      echo '# Specify the dconf path'
      echo '[org/gnome/desktop/session]'
      echo ''
      echo '# Number of seconds of inactivity before the screen goes blank'
      echo '# Set to 0 seconds if you want to deactivate the screensaver.'
      echo "idle-delay=uint32 $l_idmv"
      echo ''
      echo '# Specify the dconf path'
      echo '[org/gnome/desktop/screensaver]'
      echo ''
      echo '# Number of seconds after the screen is blank before locking the screen'
      echo "lock-delay=uint32 $l_ldmv"
   } > "$l_key_file"
}
```

Note: You must include the uint32 along with the integer key values as shown.
Run the following command to update the system databases:

```text
# dconf update
```

Note: Users must log out and back in again before the system-wide settings take effect.

## 1.7.5 Ensure GDM screen locks cannot be overridden (Automated)

Level: L1

Run the following script to ensure screen locks cannot be overridden:

```text
#!/usr/bin/env bash
{
   # Check if GNMOE Desktop Manager is installed.  If package isn't installed, recommendation is Not Applicable\n
   # determine system's package manager
   l_pkgoutput=""
   if command -v dpkg-query > /dev/null 2>&1; then
      l_pq="dpkg-query -W"
   elif command -v rpm > /dev/null 2>&1; then
      l_pq="rpm -q"
   fi
   # Check if GDM is installed
   l_pcl="gdm gdm3" # Space seporated list of packages to check
   for l_pn in $l_pcl; do
      $l_pq "$l_pn" > /dev/null 2>&1 && l_pkgoutput="y" && echo -e "\n - Package: \"$l_pn\" exists on the system\n - remediating configuration if needed"
   done
   # Check configuration (If applicable)
   if [ -n "$l_pkgoutput" ]; then
      # Look for idle-delay to determine profile in use, needed for remaining tests
      l_kfd="/etc/dconf/db/$(grep -Psril '^\h*idle-delay\h*=\h*uint32\h+\d+\b' /etc/dconf/db/*/ | awk -F'/' '{split($(NF-1),a,".");print a[1]}').d" #set directory of key file to be locked
      # Look for lock-delay to determine profile in use, needed for remaining tests
      l_kfd2="/etc/dconf/db/$(grep -Psril '^\h*lock-delay\h*=\h*uint32\h+\d+\b' /etc/dconf/db/*/ | awk -F'/' '{split($(NF-1),a,".");print a[1]}').d" #set directory of key file to be locked
      if [ -d "$l_kfd" ]; then # If key file directory doesn't exist, options can't be locked
         if grep -Prilq '^\h*\/org\/gnome\/desktop\/session\/idle-delay\b' "$l_kfd"; then
            echo " - \"idle-delay\" is locked in \"$(grep -Pril '^\h*\/org\/gnome\/desktop\/session\/idle-delay\b' "$l_kfd")\""
         else
            echo "creating entry to lock \"idle-delay\""
            [ ! -d "$l_kfd"/locks ] && echo "creating directory $l_kfd/locks" && mkdir "$l_kfd"/locks
            {
               echo -e '\n# Lock desktop screensaver idle-delay setting'
               echo '/org/gnome/desktop/session/idle-delay'
            } >> "$l_kfd"/locks/00-screensaver
         fi
      else
         echo -e " - \"idle-delay\" is not set so it can not be locked\n - Please follow Recommendation \"Ensure GDM screen locks when the user is idle\" and follow this Recommendation again"
      fi
      if [ -d "$l_kfd2" ]; then # If key file directory doesn't exist, options can't be locked
         if grep -Prilq '^\h*\/org\/gnome\/desktop\/screensaver\/lock-delay\b' "$l_kfd2"; then
            echo " - \"lock-delay\" is locked in \"$(grep -Pril '^\h*\/org\/gnome\/desktop\/screensaver\/lock-delay\b' "$l_kfd2")\""
         else
            echo "creating entry to lock \"lock-delay\""
            [ ! -d "$l_kfd2"/locks ] && echo "creating directory $l_kfd2/locks" && mkdir "$l_kfd2"/locks
            {
               echo -e '\n# Lock desktop screensaver lock-delay setting'
               echo '/org/gnome/desktop/screensaver/lock-delay'
            } >> "$l_kfd2"/locks/00-screensaver
         fi
      else
         echo -e " - \"lock-delay\" is not set so it can not be locked\n - Please follow Recommendation \"Ensure GDM screen locks when the user is idle\" and follow this Recommendation again"
      fi
   else
      echo -e " - GNOME Desktop Manager package is not installed on the system\n  - Recommendation is not applicable"
   fi
}
```

Run the following command to update the system databases:

```text
# dconf update
```

Note: Users must log out and back in again before the system-wide settings take effect.

## 1.7.6 Ensure GDM automatic mounting of removable media is disabled (Automated)

Level: L1 Server , L2 Workstation

Run the following script to disable automatic mounting of media for all GNOME users:

```text
#!/usr/bin/env bash
{
   l_pkgoutput=""
   l_gpname="local" # Set to desired dconf profile name (default is local)
   # Check if GNOME Desktop Manager is installed.  If package isn't installed, recommendation is Not Applicable\n
   # determine system's package manager
   if command -v dpkg-query > /dev/null 2>&1; then
      l_pq="dpkg-query -W"
   elif command -v rpm > /dev/null 2>&1; then
      l_pq="rpm -q"
   fi
   # Check if GDM is installed
   l_pcl="gdm gdm3" # Space seporated list of packages to check
   for l_pn in $l_pcl; do
      $l_pq "$l_pn" > /dev/null 2>&1 && l_pkgoutput="$l_pkgoutput\n -Package: \"$l_pn\" exists on the system\n - checking configuration"
   done
   # Check configuration (If applicable)
   if [ -n "$l_pkgoutput" ]; then
      echo -e "$l_pkgoutput"
      # Look for existing settings and set variables if they exist
      l_kfile="$(grep -Prils -- '^\h*automount\b' /etc/dconf/db/*.d)"
      l_kfile2="$(grep -Prils -- '^\h*automount-open\b' /etc/dconf/db/*.d)"
      # Set profile name based on dconf db directory ({PROFILE_NAME}.d)
      if [ -f "$l_kfile" ]; then
         l_gpname="$(awk -F\/ '{split($(NF-1),a,".");print a[1]}' <<< "$l_kfile")"
         echo " - updating dconf profile name to \"$l_gpname\""
      elif [ -f "$l_kfile2" ]; then
         l_gpname="$(awk -F\/ '{split($(NF-1),a,".");print a[1]}' <<< "$l_kfile2")"
         echo " - updating dconf profile name to \"$l_gpname\""
      fi
      # check for consistency (Clean up configuration if needed)
      if [ -f "$l_kfile" ] && [ "$(awk -F\/ '{split($(NF-1),a,".");print a[1]}' <<< "$l_kfile")" != "$l_gpname" ]; then
         sed -ri "/^\s*automount\s*=/s/^/# /" "$l_kfile"
         l_kfile="/etc/dconf/db/$l_gpname.d/00-media-automount"
      fi
      if [ -f "$l_kfile2" ] && [ "$(awk -F\/ '{split($(NF-1),a,".");print a[1]}' <<< "$l_kfile2")" != "$l_gpname" ]; then
         sed -ri "/^\s*automount-open\s*=/s/^/# /" "$l_kfile2"
      fi
      [ -z "$l_kfile" ] && l_kfile="/etc/dconf/db/$l_gpname.d/00-media-automount"
      # Check if profile file exists
      if grep -Pq -- "^\h*system-db:$l_gpname\b" /etc/dconf/profile/*; then
         echo -e "\n - dconf database profile exists in: \"$(grep -Pl --"^\h*system-db:$l_gpname\b" /etc/dconf/profile/*)\""
      else
         if [ ! -f "/etc/dconf/profile/user" ]; then
            l_gpfile="/etc/dconf/profile/user"
         else
            l_gpfile="/etc/dconf/profile/user2"
         fi
         echo -e " - creating dconf database profile"
         {
            echo -e "\nuser-db:user"
            echo "system-db:$l_gpname"
         } >> "$l_gpfile"
      fi
      # create dconf directory if it doesn't exists
      l_gpdir="/etc/dconf/db/$l_gpname.d"
      if [ -d "$l_gpdir" ]; then
         echo " - The dconf database directory \"$l_gpdir\" exists"
      else
         echo " - creating dconf database directory \"$l_gpdir\""
         mkdir "$l_gpdir"
      fi
      # check automount-open setting
      if grep -Pqs -- '^\h*automount-open\h*=\h*false\b' "$l_kfile"; then
         echo " - \"automount-open\" is set to false in: \"$l_kfile\""
      else
         echo " - creating \"automount-open\" entry in \"$l_kfile\""
         ! grep -Psq -- '\^\h*\[org\/gnome\/desktop\/media-handling\]\b' "$l_kfile" && echo '[org/gnome/desktop/media-handling]' >> "$l_kfile"
         sed -ri '/^\s*\[org\/gnome\/desktop\/media-handling\]/a \\nautomount-open=false' "$l_kfile"
      fi
      # check automount setting
      if grep -Pqs -- '^\h*automount\h*=\h*false\b' "$l_kfile"; then
         echo " - \"automount\" is set to false in: \"$l_kfile\""
      else
         echo " - creating \"automount\" entry in \"$l_kfile\""
         ! grep -Psq -- '\^\h*\[org\/gnome\/desktop\/media-handling\]\b' "$l_kfile" && echo '[org/gnome/desktop/media-handling]' >> "$l_kfile"
         sed -ri '/^\s*\[org\/gnome\/desktop\/media-handling\]/a \\nautomount=false' "$l_kfile"
      fi
      # update dconf database
      dconf update
   else
      echo -e "\n - GNOME Desktop Manager package is not installed on the system\n  - Recommendation is not applicable"
   fi
}
```

OR
Run the following command to uninstall the GNOME desktop Manager package:

```text
# yum remove gdm
```

## 1.7.7 Ensure GDM disabling automatic mounting of removable media is not overridden (Automated)

Level: L1 Server , L2 Workstation

Run the following script to lock disable automatic mounting of media for all GNOME
users:

```text
#!/usr/bin/env bash
{
   # Check if GNMOE Desktop Manager is installed.  If package isn't installed, recommendation is Not Applicable\n
   # determine system's package manager
   l_pkgoutput=""
   if command -v dpkg-query > /dev/null 2>&1; then
      l_pq="dpkg-query -W"
   elif command -v rpm > /dev/null 2>&1; then
      l_pq="rpm -q"
   fi
   # Check if GDM is installed
   l_pcl="gdm gdm3" # Space seporated list of packages to check
   for l_pn in $l_pcl; do
      $l_pq "$l_pn" > /dev/null 2>&1 && l_pkgoutput="y" && echo -e "\n - Package: \"$l_pn\" exists on the system\n - remediating configuration if needed"
   done
   # Check configuration (If applicable)
   if [ -n "$l_pkgoutput" ]; then
      # Look for automount to determine profile in use, needed for remaining tests
      l_kfd="/etc/dconf/db/$(grep -Psril '^\h*automount\b' /etc/dconf/db/*/ | awk -F'/' '{split($(NF-1),a,".");print a[1]}').d" #set directory of key file to be locked
      # Look for automount-open to determine profile in use, needed for remaining tests
      l_kfd2="/etc/dconf/db/$(grep -Psril '^\h*automount-open\b' /etc/dconf/db/*/ | awk -F'/' '{split($(NF-1),a,".");print a[1]}').d" #set directory of key file to be locked
      if [ -d "$l_kfd" ]; then # If key file directory doesn't exist, options can't be locked
         if grep -Priq '^\h*\/org/gnome\/desktop\/media-handling\/automount\b' "$l_kfd"; then
            echo " - \"automount\" is locked in \"$(grep -Pril '^\h*\/org/gnome\/desktop\/media-handling\/automount\b' "$l_kfd")\""
         else
            echo " - creating entry to lock \"automount\""
            [ ! -d "$l_kfd"/locks ] && echo "creating directory $l_kfd/locks" && mkdir "$l_kfd"/locks
            {
               echo -e '\n# Lock desktop media-handling automount setting'
               echo '/org/gnome/desktop/media-handling/automount'
            } >> "$l_kfd"/locks/00-media-automount
         fi
      else
         echo -e " - \"automount\" is not set so it can not be locked\n - Please follow Recommendation \"Ensure GDM automatic mounting of removable media is disabled\" and follow this Recommendation again"
      fi
      if [ -d "$l_kfd2" ]; then # If key file directory doesn't exist, options can't be locked
         if grep -Priq '^\h*\/org/gnome\/desktop\/media-handling\/automount-open\b' "$l_kfd2";
then
            echo " - \"automount-open\" is locked in \"$(grep -Pril '^\h*\/org/gnome\/desktop\/media-handling\/automount-open\b' "$l_kfd2")\""
         else
            echo " - creating entry to lock \"automount-open\""
            [ ! -d "$l_kfd2"/locks ] && echo "creating directory $l_kfd2/locks" && mkdir "$l_kfd2"/locks
            {
               echo -e '\n# Lock desktop media-handling automount-open setting'
               echo '/org/gnome/desktop/media-handling/automount-open'
            } >> "$l_kfd2"/locks/00-media-automount
         fi
      else
         echo -e " - \"automount-open\" is not set so it can not be locked\n - Please follow Recommendation \"Ensure GDM automatic mounting of removable media is disabled\" and follow this Recommendation again"
      fi
      # update dconf database
      dconf update
   else
      echo -e " - GNOME Desktop Manager package is not installed on the system\n  - Recommendation is not applicable"
   fi
}
```

## 1.7.8 Ensure GDM autorun-never is enabled (Automated)

Level: L1

Run the following script to set autorun-never to true for GDM users:

```text
#!/usr/bin/env bash
{
   l_pkgoutput="" l_output="" l_output2=""
   l_gpname="local" # Set to desired dconf profile name (default is local)
   # Check if GNOME Desktop Manager is installed.  If package isn't installed, recommendation is Not Applicable\n
   # determine system's package manager
   if command -v dpkg-query > /dev/null 2>&1; then
      l_pq="dpkg-query -W"
   elif command -v rpm > /dev/null 2>&1; then
      l_pq="rpm -q"
   fi
   # Check if GDM is installed
   l_pcl="gdm gdm3" # Space separated list of packages to check
   for l_pn in $l_pcl; do
      $l_pq "$l_pn" > /dev/null 2>&1 && l_pkgoutput="$l_pkgoutput\n -Package: \"$l_pn\" exists on the system\n - checking configuration"
   done
   echo -e "$l_pkgoutput"
   # Check configuration (If applicable)
   if [ -n "$l_pkgoutput" ]; then
      echo -e "$l_pkgoutput"
      # Look for existing settings and set variables if they exist
      l_kfile="$(grep -Prils -- '^\h*autorun-never\b' /etc/dconf/db/*.d)"
      # Set profile name based on dconf db directory ({PROFILE_NAME}.d)
      if [ -f "$l_kfile" ]; then
         l_gpname="$(awk -F\/ '{split($(NF-1),a,".");print a[1]}' <<< "$l_kfile")"
         echo " - updating dconf profile name to \"$l_gpname\""
      fi
      [ ! -f "$l_kfile" ] && l_kfile="/etc/dconf/db/$l_gpname.d/00-media-autorun"
      # Check if profile file exists
      if grep -Pq -- "^\h*system-db:$l_gpname\b" /etc/dconf/profile/*; then
         echo -e "\n - dconf database profile exists in: \"$(grep -Pl --"^\h*system-db:$l_gpname\b" /etc/dconf/profile/*)\""
      else
         [ ! -f "/etc/dconf/profile/user" ] && l_gpfile="/etc/dconf/profile/user" || l_gpfile="/etc/dconf/profile/user2"
         echo -e " - creating dconf database profile"
         {
            echo -e "\nuser-db:user"
            echo "system-db:$l_gpname"
         } >> "$l_gpfile"
      fi
      # create dconf directory if it doesn't exists
      l_gpdir="/etc/dconf/db/$l_gpname.d"
      if [ -d "$l_gpdir" ]; then
         echo " - The dconf database directory \"$l_gpdir\" exists"
      else
         echo " - creating dconf database directory \"$l_gpdir\""
         mkdir "$l_gpdir"
      fi
      # check autorun-never setting
      if grep -Pqs -- '^\h*autorun-never\h*=\h*true\b' "$l_kfile"; then
         echo " - \"autorun-never\" is set to true in: \"$l_kfile\""
      else
         echo " - creating or updating \"autorun-never\" entry in \"$l_kfile\""
         if grep -Psq -- '^\h*autorun-never' "$l_kfile"; then
            sed -ri 's/(^\s*autorun-never\s*=\s*)(\S+)(\s*.*)$/\1true \3/' "$l_kfile"
         else
            ! grep -Psq -- '\^\h*\[org\/gnome\/desktop\/media-handling\]\b' "$l_kfile" && echo '[org/gnome/desktop/media-handling]' >> "$l_kfile"
            sed -ri '/^\s*\[org\/gnome\/desktop\/media-handling\]/a \\nautorun-never=true' "$l_kfile"
         fi
      fi
   else
      echo -e "\n - GNOME Desktop Manager package is not installed on the system\n  - Recommendation is not applicable"
   fi
   # update dconf database
   dconf update
}
```

## 1.7.9 Ensure GDM autorun-never is not overridden (Automated)

Level: L1

Run the following script to ensure that autorun-never=true cannot be overridden:

```text
#!/usr/bin/env bash
{
   # Check if GNOME Desktop Manager is installed.  If package isn't installed, recommendation is Not Applicable\n
   # determine system's package manager
   l_pkgoutput=""
   if command -v dpkg-query > /dev/null 2>&1; then
      l_pq="dpkg-query -W"
   elif command -v rpm > /dev/null 2>&1; then
      l_pq="rpm -q"
   fi
   # Check if GDM is installed
   l_pcl="gdm gdm3" # Space separated list of packages to check
   for l_pn in $l_pcl; do
      $l_pq "$l_pn" > /dev/null 2>&1 && l_pkgoutput="y" && echo -e "\n - Package: \"$l_pn\" exists on the system\n - remediating configuration if needed"
   done
   # Check configuration (If applicable)
   if [ -n "$l_pkgoutput" ]; then
      # Look for autorun to determine profile in use, needed for remaining tests
      l_kfd="/etc/dconf/db/$(grep -Psril '^\h*autorun-never\b' /etc/dconf/db/*/ | awk -F'/' '{split($(NF-1),a,".");print a[1]}').d" #set directory of key file to be locked
      if [ -d "$l_kfd" ]; then # If key file directory doesn't exist, options can't be locked
         if grep -Priq '^\h*\/org/gnome\/desktop\/media-handling\/autorun-never\b' "$l_kfd"; then
            echo " - \"autorun-never\" is locked in \"$(grep -Pril '^\h*\/org/gnome\/desktop\/media-handling\/autorun-never\b' "$l_kfd")\""
         else
            echo " - creating entry to lock \"autorun-never\""
            [ ! -d "$l_kfd"/locks ] && echo "creating directory $l_kfd/locks" && mkdir "$l_kfd"/locks
            {
               echo -e '\n# Lock desktop media-handling autorun-never setting'
               echo '/org/gnome/desktop/media-handling/autorun-never'
            } >> "$l_kfd"/locks/00-media-autorun
         fi
      else
         echo -e " - \"autorun-never\" is not set so it can not be locked\n - Please follow Recommendation \"Ensure GDM autorun-never is enabled\" and follow this Recommendation again"
      fi
      # update dconf database
      dconf update
   else
      echo -e " - GNOME Desktop Manager package is not installed on the system\n  - Recommendation is not applicable"
   fi
}
```

## 1.7.10 Ensure XDMCP is not enabled (Automated)

Level: L1

Edit the file /etc/gdm/custom.conf and remove the line:

```text
Enable=true
```

## 2.1.1 Ensure time synchronization is in use (Automated)

Level: L1

Run the following command to install chrony:

```text
# yum install chrony
```

## 2.1.2 Ensure chrony is configured (Automated)

Level: L1

Add or edit server or pool lines to /etc/chrony.conf as appropriate:
Example:

```text
server <remote-server>
```

## 2.1.3 Ensure chrony is not run as the root user (Automated)

Level: L1

Edit the file /etc/sysconfig/chronyd and add or modify the following line:

```text
OPTIONS="-u chrony"
```

Run the following command to reload the chronyd.service configuration:

```text
# systemctl try-reload-or-restart chronyd.service
```

## 2.2.1 Ensure autofs services are not in use (Automated)

Level: L1 Server , L2 Workstation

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

## 2.2.2 Ensure avahi daemon services are not in use (Automated)

Level: L1 Server , L2 Workstation

Run the following commands to stop avahi-daemon.socket and avahi-daemon.service,
and remove the avahi package:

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

## 2.2.3 Ensure dhcp server services are not in use (Automated)

Level: L1

Run the following commands to stop dhcpd.service and dhcpd6.service and remove
dhcp package:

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

## 2.2.4 Ensure dns server services are not in use (Automated)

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

## 2.2.5 Ensure dnsmasq services are not in use (Automated)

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

## 2.2.6 Ensure samba file server services are not in use (Automated)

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

## 2.2.7 Ensure ftp server services are not in use (Automated)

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

## 2.2.8 Ensure message access server services are not in use (Automated)

Level: L1

Run the following commands to stop dovecot.socket, dovecot.service, and cyrus-
imapd.service, and remove dovecot and cyrus-imapd packages:

```text
# systemctl stop dovecot.socket dovecot.service cyrus-imapd.service
# yum remove dovecot cyrus-imapd
```

-OR-
-IF- a package is installed and is required for dependencies:
Run the following commands to stop and mask dovecot.socket, dovecot.service, and
cyrus-imapd.service:

```text
# systemctl stop dovecot.socket dovecot.service cyrus-imapd.service
# systemctl mask dovecot.socket dovecot.service cyrus-imapd.service
```

## 2.2.9 Ensure network file system services are not in use (Automated)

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

## 2.2.10 Ensure nis server services are not in use (Automated)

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

## 2.2.11 Ensure print server services are not in use (Automated)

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

## 2.2.12 Ensure rpcbind services are not in use (Automated)

Level: L1

Run the following commands to stop rpcbind.socket and rpcbind.service, and remove
the rpcbind package:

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

## 2.2.13 Ensure rsync services are not in use (Automated)

Level: L1

Run the following commands to stop rsyncd.socket and rsyncd.service, and remove
the rsync package:

```text
# systemctl stop rsyncd.socket rsyncd.service
# yum remove rsync
```

-OR-
-IF- the rsync package is required as a dependency:
Run the following commands to stop and mask the rsyncd.socket and rsyncd.service:

```text
# systemctl stop rsyncd.socket rsyncd.service
# systemctl mask rsyncd.socket rsyncd.service
```

## 2.2.14 Ensure snmp services are not in use (Automated)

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

## 2.2.15 Ensure telnet server services are not in use (Automated)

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

## 2.2.16 Ensure tftp server services are not in use (Automated)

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

## 2.2.17 Ensure web proxy server services are not in use (Automated)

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

## 2.2.18 Ensure web server services are not in use (Automated)

Level: L1

Run the following commands to stop httpd.socket, httpd.service, and nginx.service,
and remove httpd and nginx packages:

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

## 2.2.19 Ensure xinetd services are not in use (Automated)

Level: L1

Run the following commands to stop xinetd.service, and remove the xinetd package:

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

## 2.2.20 Ensure X window server services are not in use (Automated)

Level: L2

-IF- a Graphical Desktop Manager or X-Windows server is not required and approved
by local site policy:
Run the following command to remove the X Windows Server packages:

```text
# yum remove xorg-x11-server-common
```

## 2.2.21 Ensure mail transfer agents are configured for local-only mode (Automated)

Level: L1

Edit /etc/postfix/main.cf and add the following line to the RECEIVING MAIL section.
If the line already exists, change it to look like the line below:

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

## 2.2.22 Ensure only approved services are listening on a network interface (Manual)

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

## 2.3.1 Ensure ftp client is not installed (Automated)

Level: L1

Run the following command to remove ftp:

```text
# yum remove ftp
```

## 2.3.2 Ensure ldap client is not installed (Automated)

Level: L2

Run the following command to remove the openldap-clients package:

```text
# yum remove openldap-clients
```

## 2.3.3 Ensure nis client is not installed (Automated)

Level: L1

Run the following command to remove the ypbind package:

```text
# yum remove ypbind
```

## 2.3.4 Ensure telnet client is not installed (Automated)

Level: L1

Run the following command to remove the telnet package:

```text
# yum remove telnet
```

## 2.3.5 Ensure tftp client is not installed (Automated)

Level: L1

Run the following command to remove tftp:

```text
# yum remove tftp
```

## 3.1.1 Ensure IPv6 status is identified (Manual)

Level: L1

Enable or disable IPv6 in accordance with system requirements and local site policy

## 3.1.2 Ensure wireless interfaces are disabled (Automated)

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
# yum remove bluez
```

-OR-
-IF- the bluez package is required as a dependency:
Run the following commands to stop and mask bluetooth.service:

```text
# systemctl stop bluetooth.service
# systemctl mask bluetooth.service
```

Note: A reboot may be required

## 3.2.1 Ensure dccp kernel module is not available (Automated)

Level: L2

Run the following script to disable the dccp module:
-IF- the module is available in the running kernel:
• Create a file with install dccp /bin/false in the /etc/modprobe.d/ directory
• Create a file with blacklist dccp in the /etc/modprobe.d/ directory
• Unload dccp from the kernel
-IF- available in ANY installed kernel:
• Create a file with blacklist dccp in the /etc/modprobe.d/ directory
-IF- the kernel module is not available on the system or pre-compiled into the kernel:
• No remediation is necessary

```text
#!/usr/bin/env bash
{
   l_mname="dccp" # set module name
   l_mtype="net" # set module type
   l_mpath="/lib/modules/**/kernel/$l_mtype"
   l_mpname="$(tr '-' '_' <<< "$l_mname")"
   l_mndir="$(tr '-' '/' <<< "$l_mname")"
   module_loadable_fix()
   {
      # If the module is currently loadable, add "install {MODULE_NAME} /bin/false" to a file in "/etc/modprobe.d"
      l_loadable="$(modprobe -n -v "$l_mname")"
      [ "$(wc -l <<< "$l_loadable")" -gt "1" ] && l_loadable="$(grep -P --"(^\h*install|\b$l_mname)\b" <<< "$l_loadable")"
      if ! grep -Pq -- '^\h*install \/bin\/(true|false)' <<< "$l_loadable"; then
         echo -e "\n - setting module: \"$l_mname\" to be not loadable"
         echo -e "install $l_mname /bin/false" >> /etc/modprobe.d/"$l_mpname".conf
      fi
   }
   module_loaded_fix()
   {
      # If the module is currently loaded, unload the module
      if lsmod | grep "$l_mname" > /dev/null 2>&1; then
         echo -e "\n - unloading module \"$l_mname\""
         modprobe -r "$l_mname"
      fi
   }
   module_deny_fix()
   {
      # If the module isn't deny listed, denylist the module
      if ! modprobe --showconfig | grep -Pq -- "^\h*blacklist\h+$l_mpname\b"; then
         echo -e "\n - deny listing \"$l_mname\""
         echo -e "blacklist $l_mname" >> /etc/modprobe.d/"$l_mpname".conf
      fi
   }
   # Check if the module exists on the system
   for l_mdir in $l_mpath; do
      if [ -d "$l_mdir/$l_mndir" ] && [ -n "$(ls -A $l_mdir/$l_mndir)" ]; then
         echo -e "\n - module: \"$l_mname\" exists in \"$l_mdir\"\n - checking if disabled..."
         module_deny_fix
         if [ "$l_mdir" = "/lib/modules/$(uname -r)/kernel/$l_mtype" ]; then
            module_loadable_fix
            module_loaded_fix
         fi
      else
         echo -e "\n - module: \"$l_mname\" doesn't exist in \"$l_mdir\"\n"
      fi
   done
   echo -e "\n - remediation of module: \"$l_mname\" complete\n"
}
```

## 3.2.2 Ensure tipc kernel module is not available (Automated)

Level: L2

Run the following script to disable the tipc module:
-IF- the module is available in the running kernel:
• Create a file with install tipc /bin/false in the /etc/modprobe.d/ directory
• Create a file with blacklist tipc in the /etc/modprobe.d/ directory
• Unload tipc from the kernel
-IF- available in ANY installed kernel:
• Create a file with blacklist tipc in the /etc/modprobe.d/ directory
-IF- the kernel module is not available on the system or pre-compiled into the kernel:
• No remediation is necessary

```text
#!/usr/bin/env bash
{
   l_mname="tipc" # set module name
   l_mtype="net" # set module type
   l_mpath="/lib/modules/**/kernel/$l_mtype"
   l_mpname="$(tr '-' '_' <<< "$l_mname")"
   l_mndir="$(tr '-' '/' <<< "$l_mname")"
   module_loadable_fix()
   {
      # If the module is currently loadable, add "install {MODULE_NAME} /bin/false" to a file in "/etc/modprobe.d"
      l_loadable="$(modprobe -n -v "$l_mname")"
      [ "$(wc -l <<< "$l_loadable")" -gt "1" ] && l_loadable="$(grep -P --"(^\h*install|\b$l_mname)\b" <<< "$l_loadable")"
      if ! grep -Pq -- '^\h*install \/bin\/(true|false)' <<< "$l_loadable"; then
         echo -e "\n - setting module: \"$l_mname\" to be not loadable"
         echo -e "install $l_mname /bin/false" >> /etc/modprobe.d/"$l_mpname".conf
      fi
   }
   module_loaded_fix()
   {
      # If the module is currently loaded, unload the module
      if lsmod | grep "$l_mname" > /dev/null 2>&1; then
         echo -e "\n - unloading module \"$l_mname\""
         modprobe -r "$l_mname"
      fi
   }
   module_deny_fix()
   {
      # If the module isn't deny listed, denylist the module
      if ! modprobe --showconfig | grep -Pq -- "^\h*blacklist\h+$l_mpname\b"; then
         echo -e "\n - deny listing \"$l_mname\""
         echo -e "blacklist $l_mname" >> /etc/modprobe.d/"$l_mpname".conf
      fi
   }
   # Check if the module exists on the system
   for l_mdir in $l_mpath; do
      if [ -d "$l_mdir/$l_mndir" ] && [ -n "$(ls -A $l_mdir/$l_mndir)" ]; then
         echo -e "\n - module: \"$l_mname\" exists in \"$l_mdir\"\n - checking if disabled..."
         module_deny_fix
         if [ "$l_mdir" = "/lib/modules/$(uname -r)/kernel/$l_mtype" ]; then
            module_loadable_fix
            module_loaded_fix
         fi
      else
         echo -e "\n - module: \"$l_mname\" doesn't exist in \"$l_mdir\"\n"
      fi
   done
   echo -e "\n - remediation of module: \"$l_mname\" complete\n"
}
```

## 3.2.3 Ensure rds kernel module is not available (Automated)

Level: L2

Run the following script to disable the rds module:
-IF- the module is available in the running kernel:
• Create a file with install rds /bin/false in the /etc/modprobe.d/ directory
• Create a file with blacklist rds in the /etc/modprobe.d/ directory
• Unload rds from the kernel
-IF- available in ANY installed kernel:
• Create a file with blacklist rds in the /etc/modprobe.d/ directory
-IF- the kernel module is not available on the system or pre-compiled into the kernel:
• No remediation is necessary

```text
#!/usr/bin/env bash
{
   l_mname="rds" # set module name
   l_mtype="net" # set module type
   l_mpath="/lib/modules/**/kernel/$l_mtype"
   l_mpname="$(tr '-' '_' <<< "$l_mname")"
   l_mndir="$(tr '-' '/' <<< "$l_mname")"
   module_loadable_fix()
   {
      # If the module is currently loadable, add "install {MODULE_NAME} /bin/false" to a file in "/etc/modprobe.d"
      l_loadable="$(modprobe -n -v "$l_mname")"
      [ "$(wc -l <<< "$l_loadable")" -gt "1" ] && l_loadable="$(grep -P --"(^\h*install|\b$l_mname)\b" <<< "$l_loadable")"
      if ! grep -Pq -- '^\h*install \/bin\/(true|false)' <<< "$l_loadable"; then
         echo -e "\n - setting module: \"$l_mname\" to be not loadable"
         echo -e "install $l_mname /bin/false" >> /etc/modprobe.d/"$l_mpname".conf
      fi
   }
   module_loaded_fix()
   {
      # If the module is currently loaded, unload the module
      if lsmod | grep "$l_mname" > /dev/null 2>&1; then
         echo -e "\n - unloading module \"$l_mname\""
         modprobe -r "$l_mname"
      fi
   }
   module_deny_fix()
   {
      # If the module isn't deny listed, denylist the module
      if ! modprobe --showconfig | grep -Pq -- "^\h*blacklist\h+$l_mpname\b"; then
         echo -e "\n - deny listing \"$l_mname\""
         echo -e "blacklist $l_mname" >> /etc/modprobe.d/"$l_mpname".conf
      fi
   }
   # Check if the module exists on the system
   for l_mdir in $l_mpath; do
      if [ -d "$l_mdir/$l_mndir" ] && [ -n "$(ls -A $l_mdir/$l_mndir)" ]; then
         echo -e "\n - module: \"$l_mname\" exists in \"$l_mdir\"\n - checking if disabled..."
         module_deny_fix
         if [ "$l_mdir" = "/lib/modules/$(uname -r)/kernel/$l_mtype" ]; then
            module_loadable_fix
            module_loaded_fix
         fi
      else
         echo -e "\n - module: \"$l_mname\" doesn't exist in \"$l_mdir\"\n"
      fi
   done
   echo -e "\n - remediation of module: \"$l_mname\" complete\n"
}
```

## 3.2.4 Ensure sctp kernel module is not available (Automated)

Level: L2

Run the following script to disable the sctp module:
-IF- the module is available in the running kernel:
• Create a file with install sctp /bin/false in the /etc/modprobe.d/ directory
• Create a file with blacklist sctp in the /etc/modprobe.d/ directory
• Unload sctp from the kernel
-IF- available in ANY installed kernel:
• Create a file with blacklist sctp in the /etc/modprobe.d/ directory
-IF- the kernel module is not available on the system or pre-compiled into the kernel:
• No remediation is necessary

```text
#!/usr/bin/env bash
{
   l_mname="sctp" # set module name
   l_mtype="net" # set module type
   l_mpath="/lib/modules/**/kernel/$l_mtype"
   l_mpname="$(tr '-' '_' <<< "$l_mname")"
   l_mndir="$(tr '-' '/' <<< "$l_mname")"
   module_loadable_fix()
   {
      # If the module is currently loadable, add "install {MODULE_NAME} /bin/false" to a file in "/etc/modprobe.d"
      l_loadable="$(modprobe -n -v "$l_mname")"
      [ "$(wc -l <<< "$l_loadable")" -gt "1" ] && l_loadable="$(grep -P --"(^\h*install|\b$l_mname)\b" <<< "$l_loadable")"
      if ! grep -Pq -- '^\h*install \/bin\/(true|false)' <<< "$l_loadable"; then
         echo -e "\n - setting module: \"$l_mname\" to be not loadable"
         echo -e "install $l_mname /bin/false" >> /etc/modprobe.d/"$l_mpname".conf
      fi
   }
   module_loaded_fix()
   {
      # If the module is currently loaded, unload the module
      if lsmod | grep "$l_mname" > /dev/null 2>&1; then
         echo -e "\n - unloading module \"$l_mname\""
         modprobe -r "$l_mname"
      fi
   }
   module_deny_fix()
   {
      # If the module isn't deny listed, denylist the module
      if ! modprobe --showconfig | grep -Pq -- "^\h*blacklist\h+$l_mpname\b"; then
         echo -e "\n - deny listing \"$l_mname\""
         echo -e "blacklist $l_mname" >> /etc/modprobe.d/"$l_mpname".conf
      fi
   }
   # Check if the module exists on the system
   for l_mdir in $l_mpath; do
      if [ -d "$l_mdir/$l_mndir" ] && [ -n "$(ls -A $l_mdir/$l_mndir)" ]; then
         echo -e "\n - module: \"$l_mname\" exists in \"$l_mdir\"\n - checking if disabled..."
         module_deny_fix
         if [ "$l_mdir" = "/lib/modules/$(uname -r)/kernel/$l_mtype" ]; then
            module_loadable_fix
            module_loaded_fix
         fi
      else
         echo -e "\n - module: \"$l_mname\" doesn't exist in \"$l_mdir\"\n"
      fi
   done
   echo -e "\n - remediation of module: \"$l_mname\" complete\n"
}
```

## 3.3.1 Ensure ip forwarding is disabled (Automated)

Level: L1

Set the following parameter in /etc/sysctl.conf or a file in /etc/sysctl.d/ ending in
.conf:
• net.ipv4.ip_forward = 0
Example:

```text
# printf '%s\n' "net.ipv4.ip_forward = 0" >> /etc/sysctl.d/60-netipv4_sysctl.conf
```

Run the following command to set the active kernel parameters:

```text
# {
   sysctl -w net.ipv4.ip_forward=0
   sysctl -w net.ipv4.route.flush=1
}
```

-IF- IPv6 is enabled on the system:
Set the following parameter in /etc/sysctl.conf or a file in /etc/sysctl.d/ ending in
.conf:
• net.ipv6.conf.all.forwarding = 0
Example:

```text
# printf '%s\n' "net.ipv6.conf.all.forwarding = 0" >> /etc/sysctl.d/60-netipv6_sysctl.conf
```

Run the following command to set the active kernel parameters:

```text
# {
   sysctl -w net.ipv6.conf.all.forwarding=0
   sysctl -w net.ipv6.route.flush=1
}
```

Note: If these settings appear in a canonically later file, or later in the same file, these
settings will be overwritten

## 3.3.2 Ensure packet redirect sending is disabled (Automated)

Level: L1

Set the following parameters in /etc/sysctl.conf or a file in /etc/sysctl.d/ ending in
.conf:
• net.ipv4.conf.all.send_redirects = 0
• net.ipv4.conf.default.send_redirects = 0
Example:

```text
# printf '%s\n' "net.ipv4.conf.all.send_redirects = 0" "net.ipv4.conf.default.send_redirects = 0" >> /etc/sysctl.d/60-netipv4_sysctl.conf
```

Run the following command to set the active kernel parameters:

```text
# {
   sysctl -w net.ipv4.conf.all.send_redirects=0
   sysctl -w net.ipv4.conf.default.send_redirects=0
   sysctl -w net.ipv4.route.flush=1
}
```

Note: If these settings appear in a canonically later file, or later in the same file, these
settings will be overwritten

## 3.3.3 Ensure bogus icmp responses are ignored (Automated)

Level: L1

Set the following parameter in /etc/sysctl.conf or a file in /etc/sysctl.d/ ending in
.conf:
• net.ipv4.icmp_ignore_bogus_error_responses = 1
Example:

```text
# printf '%s\n' "net.ipv4.icmp_ignore_bogus_error_responses = 1" >> /etc/sysctl.d/60-netipv4_sysctl.conf
```

Run the following command to set the active kernel parameters:

```text
# {
   sysctl -w net.ipv4.icmp_ignore_bogus_error_responses=1
   sysctl -w net.ipv4.route.flush=1
}
```

Note: If these settings appear in a canonically later file, or later in the same file, these
settings will be overwritten

## 3.3.4 Ensure broadcast icmp requests are ignored (Automated)

Level: L1

Set the following parameter in /etc/sysctl.conf or a file in /etc/sysctl.d/ ending in
.conf:
• net.ipv4.icmp_echo_ignore_broadcasts = 1
Example:

```text
# printf '%s\n' "net.ipv4.icmp_echo_ignore_broadcasts = 1" >> /etc/sysctl.d/60-netipv4_sysctl.conf
```

Run the following command to set the active kernel parameters:

```text
# {
   sysctl -w net.ipv4.icmp_echo_ignore_broadcasts=1
   sysctl -w net.ipv4.route.flush=1
}
```

Note: If these settings appear in a canonically later file, or later in the same file, these
settings will be overwritten

## 3.3.5 Ensure icmp redirects are not accepted (Automated)

Level: L1

Set the following parameters in /etc/sysctl.conf or a file in /etc/sysctl.d/ ending in
.conf:
• net.ipv4.conf.all.accept_redirects = 0
• net.ipv4.conf.default.accept_redirects = 0
Example:

```text
# printf '%s\n' "net.ipv4.conf.all.accept_redirects = 0" "net.ipv4.conf.default.accept_redirects = 0" >> /etc/sysctl.d/60-netipv4_sysctl.conf
```

Run the following command to set the active kernel parameters:

```text
# {
   sysctl -w net.ipv4.conf.all.accept_redirects=0
   sysctl -w net.ipv4.conf.default.accept_redirects=0
   sysctl -w net.ipv4.route.flush=1
}
```

-IF- IPv6 is enabled on the system:
Set the following parameters in /etc/sysctl.conf or a file in /etc/sysctl.d/ ending in
.conf:
• net.ipv6.conf.all.accept_redirects = 0
• net.ipv6.conf.default.accept_redirects = 0
Example:

```text
# printf '%s\n' "net.ipv6.conf.all.accept_redirects = 0" "net.ipv6.conf.default.accept_redirects = 0" >> /etc/sysctl.d/60-netipv6_sysctl.conf
```

Run the following command to set the active kernel parameters:

```text
# {
   sysctl -w net.ipv6.conf.all.accept_redirects=0
   sysctl -w net.ipv6.conf.default.accept_redirects=0
   sysctl -w net.ipv6.route.flush=1
}
```

Note: If these settings appear in a canonically later file, or later in the same file, these
settings will be overwritten

## 3.3.6 Ensure secure icmp redirects are not accepted (Automated)

Level: L1

Set the following parameters in /etc/sysctl.conf or a file in /etc/sysctl.d/ ending in
.conf:
• net.ipv4.conf.all.secure_redirects = 0
• net.ipv4.conf.default.secure_redirects = 0
Example:

```text
# printf '%s\n' "net.ipv4.conf.all.secure_redirects = 0" "net.ipv4.conf.default.secure_redirects = 0" >> /etc/sysctl.d/60-netipv4_sysctl.conf
```

Run the following commands to set the active kernel parameters:

```text
# {
   sysctl -w net.ipv4.conf.all.secure_redirects=0
   sysctl -w net.ipv4.conf.default.secure_redirects=0
   sysctl -w net.ipv4.route.flush=1
}
```

Note: If these settings appear in a canonically later file, or later in the same file, these
settings will be overwritten

## 3.3.7 Ensure reverse path filtering is enabled (Automated)

Level: L1

Set the following parameters in /etc/sysctl.conf or a file in /etc/sysctl.d/ ending in
.conf:
• net.ipv4.conf.all.rp_filter = 1
• net.ipv4.conf.default.rp_filter = 1
Example:

```text
# printf '%s\n' "net.ipv4.conf.all.rp_filter = 1" "net.ipv4.conf.default.rp_filter = 1" >> /etc/sysctl.d/60-netipv4_sysctl.conf
```

Run the following commands to set the active kernel parameters:

```text
# {
   sysctl -w net.ipv4.conf.all.rp_filter=1
   sysctl -w net.ipv4.conf.default.rp_filter=1
   sysctl -w net.ipv4.route.flush=1
}
```

Note: If these settings appear in a canonically later file, or later in the same file, these
settings will be overwritten

## 3.3.8 Ensure source routed packets are not accepted (Automated)

Level: L1

Set the following parameters in /etc/sysctl.conf or a file in /etc/sysctl.d/ ending in
.conf:
• net.ipv4.conf.all.accept_source_route = 0
• net.ipv4.conf.default.accept_source_route = 0
Example:

```text
# printf '%s\n' "net.ipv4.conf.all.accept_source_route = 0" "net.ipv4.conf.default.accept_source_route = 0" >> /etc/sysctl.d/60-netipv4_sysctl.conf
```

Run the following command to set the active kernel parameters:

```text
# {
   sysctl -w net.ipv4.conf.all.accept_source_route=0
   sysctl -w net.ipv4.conf.default.accept_source_route=0
   sysctl -w net.ipv4.route.flush=1
}
```

-IF- IPv6 is enabled on the system:
Set the following parameters in /etc/sysctl.conf or a file in /etc/sysctl.d/ ending in
.conf:
• net.ipv6.conf.all.accept_source_route = 0
• net.ipv6.conf.default.accept_source_route = 0
Example:

```text
# printf '%s\n' "net.ipv6.conf.all.accept_source_route = 0" "net.ipv6.conf.default.accept_source_route = 0" >> /etc/sysctl.d/60-netipv6_sysctl.conf
```

Run the following command to set the active kernel parameters:

```text
# {
   sysctl -w net.ipv6.conf.all.accept_source_route=0
   sysctl -w net.ipv6.conf.default.accept_source_route=0
   sysctl -w net.ipv6.route.flush=1
}
```

Note: If these settings appear in a canonically later file, or later in the same file, these
settings will be overwritten

## 3.3.9 Ensure suspicious packets are logged (Automated)

Level: L1

Set the following parameters in /etc/sysctl.conf or a file in /etc/sysctl.d/ ending in
.conf:
• net.ipv4.conf.all.log_martians = 1
• net.ipv4.conf.default.log_martians = 1
Example:

```text
# printf '%s\n' "net.ipv4.conf.all.log_martians = 1" "net.ipv4.conf.default.log_martians = 1" >> /etc/sysctl.d/60-netipv4_sysctl.conf
```

Run the following command to set the active kernel parameters:

```text
# {
   sysctl -w net.ipv4.conf.all.log_martians=1
   sysctl -w net.ipv4.conf.default.log_martians=1
   sysctl -w net.ipv4.route.flush=1
}
```

Note: If these settings appear in a canonically later file, or later in the same file, these
settings will be overwritten

## 3.3.10 Ensure tcp syn cookies is enabled (Automated)

Level: L1

Set the following parameter in /etc/sysctl.conf or a file in /etc/sysctl.d/ ending in
.conf:
• net.ipv4.tcp_syncookies = 1
Example:

```text
# printf '%s\n' "net.ipv4.tcp_syncookies = 1" >> /etc/sysctl.d/60-netipv4_sysctl.conf
```

Run the following command to set the active kernel parameters:

```text
# {
   sysctl -w net.ipv4.tcp_syncookies=1
   sysctl -w net.ipv4.route.flush=1
}
```

Note: If these settings appear in a canonically later file, or later in the same file, these
settings will be overwritten

## 3.3.11 Ensure ipv6 router advertisements are not accepted (Automated)

Level: L1

-IF- IPv6 is enabled on the system:
Set the following parameters in /etc/sysctl.conf or a file in /etc/sysctl.d/ ending in
.conf:
• net.ipv6.conf.all.accept_ra = 0
• net.ipv6.conf.default.accept_ra = 0
Example:

```text
# printf '%s\n' "net.ipv6.conf.all.accept_ra = 0" "net.ipv6.conf.default.accept_ra = 0" >> /etc/sysctl.d/60-netipv6_sysctl.conf
```

Run the following command to set the active kernel parameters:

```text
# {
   sysctl -w net.ipv6.conf.all.accept_ra=0
   sysctl -w net.ipv6.conf.default.accept_ra=0
   sysctl -w net.ipv6.route.flush=1
}
```

Note: If these settings appear in a canonically later file, or later in the same file, these
settings will be overwritten

## 3.4.1.1 Ensure iptables is installed (Automated)

Level: L1

Run the following command to install nftables

```text
# yum install nftables
```

## 3.4.1.2 Ensure a single firewall configuration utility is in use (Automated)

Level: L1

Determine which firewall utility to use in your environment. Ensure it also follows local
site policy, and follow the guidance for that option:
OPTION 1 - FirewallD:
Run the following command to uninstall nftables and iptables-services

```text
# yum remove nftables iptables-services
```

- OR - If the package is required for a dependency and is authorized by local sight
policy, run the following commands to stop and mask nftables.service,
iptables.service, and ip6tables.service:

```text
# systemctl stop nftables.service iptables.service ip6tables.service
# systemctl mask nftables.service iptables.service ip6tables.service
```

Follow the guidance in subsection "Configure firewalld. Skip sections "Configure
nftables" and "Configure iptables"
OPTION 2 - NFTables:
Run the following command to uninstall firewalld and iptables-services

```text
# yum remove firewalld iptables-services
```

- OR - If the package is required for a dependency and is authorized by local sight
policy, run the following commands to stop and mask firewalld.service,
iptables.service, and ip6tables.service:

```text
# systemctl stop firewalld.service iptables.service ip6tables.service
# systemctl mask firewalld.service iptables.service ip6tables.service
```

Follow the guidance in subsection "Configure nftables". Skip sections "Configure
firewalld" and "Configure iptables"
OPTION 3 - IPTables:
Run the following command to uninstall nftables and iptables-services

```text
# yum remove firewalld nftables
```

- OR - If the package is required for a dependency and is authorized by local sight
policy, run the following commands to stop and mask firewalld.service and
nftables.service:

```text
# systemctl stop firewalld.service nftables.service
# systemctl mask firewalld.service nftables.service
```

Follow the guidance in subsection "Configure iptables" skip sections "Configure
firewalld" and "Configure nftables"

## 3.4.2.1 Ensure firewalld is installed (Automated)

Level: L1

Run the following command to install FirewallD and iptables:

```text
# yum install firewalld iptables
```

## 3.4.2.2 Ensure firewalld service enabled and running (Automated)

Level: L1

Run the following command to unmask firewalld

```text
# systemctl unmask firewalld
```

Run the following command to enable and start firewalld

```text
# systemctl --now enable firewalld
```

## 3.4.2.3 Ensure firewalld drops unnecessary services and ports (Manual)

Level: L1

If Firewalld is in use on the system:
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

## 3.4.2.4 Ensure network interfaces are assigned to appropriate zone (Manual)

Level: L1

Run the following command to assign an interface to the approprate zone.

```text
# firewall-cmd --zone=<Zone NAME> --change-interface=<INTERFACE NAME>
```

Example:

```text
# firewall-cmd --zone=customezone --change-interface=eth0
```

## 3.4.3.1 Ensure nftables is installed (Automated)

Level: L1

Run the following command to install nftables

```text
# yum install nftables
```

## 3.4.3.2 Ensure iptables are flushed with nftables (Manual)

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

## 3.4.3.3 Ensure an nftables table exists (Automated)

Level: L1

Run the following command to create a table in nftables

```text
# nft create table inet <table name>
```

Example:

```text
# nft create table inet filter
```

## 3.4.3.4 Ensure nftables base chains exist (Automated)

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

## 3.4.3.5 Ensure nftables loopback traffic is configured (Automated)

Level: L1

Run the following commands to implement the loopback rules:

```text
# nft add rule inet filter input iif lo accept
# nft create rule inet filter input ip saddr 127.0.0.0/8 counter drop
```

- IF - IPv6 is enabled:
Run the following command to implement the IPv6 loopback rules:

```text
# nft add rule inet filter input ip6 saddr ::1 counter drop
```

## 3.4.3.6 Ensure nftables outbound and established connections are configured (Manual)

Level: L1

Configure nftables in accordance with site policy. The following commands will
implement a policy to allow all outbound connections and all established connections:

```text
# nft add rule inet filter input ip protocol tcp ct state established accept
# nft add rule inet filter input ip protocol udp ct state established accept
# nft add rule inet filter input ip protocol icmp ct state established accept
# nft add rule inet filter output ip protocol tcp ct state new,related,established accept
# nft add rule inet filter output ip protocol udp ct state new,related,established accept
# nft add rule inet filter output ip protocol icmp ct state new,related,established accept
```

## 3.4.3.7 Ensure nftables default deny firewall policy (Automated)

Level: L1

Run the following command for the base chains with the input, forward, and output
hooks to implement a default DROP policy:

```text
# nft chain <table family> <table name> <chain name> { policy drop \; }
```

Example:

```text
# nft chain inet filter input { policy drop \; }
# nft chain inet filter forward { policy drop \; }
# nft chain inet filter output { policy drop \; }
```

## 3.4.3.8 Ensure nftables service is enabled and active (Automated)

Level: L1

Run the following commands to unmask, enable and start nftables.service:

```text
# systemctl unmask nftables.service
# systemctl --now enable nftables.service
```

## 3.4.3.9 Ensure nftables rules are permanent (Automated)

Level: L1

Edit the /etc/sysconfig/nftables.conf file and un-comment or add a line with include
\<Absolute path to nftables rules file\> for each nftables file you want included in
the nftables ruleset on boot:
Example:

```text
include "/etc/nftables/nftables.rules"
```

## 3.4.4.1.1 Ensure iptables packages are installed (Automated)

Level: L1

Run the following command to install iptables and iptables-services

```text
# yum install iptables iptables-services
```

## 3.4.4.2.1 Ensure iptables loopback traffic is configured (Automated)

Level: L1

Run the following commands to implement the loopback rules:

```text
# iptables -A INPUT -i lo -j ACCEPT
# iptables -A OUTPUT -o lo -j ACCEPT
# iptables -A INPUT -s 127.0.0.0/8 -j DROP
```

## 3.4.4.2.2 Ensure iptables outbound and established connections are configured (Manual)

Level: L1

Configure iptables in accordance with site policy. The following commands will
implement a policy to allow all outbound connections and all established connections:

```text
# iptables -A OUTPUT -p tcp -m state --state NEW,ESTABLISHED -j ACCEPT
# iptables -A OUTPUT -p udp -m state --state NEW,ESTABLISHED -j ACCEPT
# iptables -A OUTPUT -p icmp -m state --state NEW,ESTABLISHED -j ACCEPT
# iptables -A INPUT -p tcp -m state --state ESTABLISHED -j ACCEPT
# iptables -A INPUT -p udp -m state --state ESTABLISHED -j ACCEPT
# iptables -A INPUT -p icmp -m state --state ESTABLISHED -j ACCEPT
```

## 3.4.4.2.3 Ensure iptables rules exist for all open ports (Automated)

Level: L1

For each port identified in the audit which does not have a firewall rule establish a
proper rule for accepting inbound connections:

```text
# iptables -A INPUT -p <protocol> --dport <port> -m state --state NEW -j ACCEPT
```

## 3.4.4.2.4 Ensure iptables default deny firewall policy (Automated)

Level: L1

Run the following commands to implement a default DROP policy:

```text
# iptables -P INPUT DROP
# iptables -P OUTPUT DROP
# iptables -P FORWARD DROP
```

## 3.4.4.2.5 Ensure iptables rules are saved (Automated)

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

## 3.4.4.2.6 Ensure iptables service is enabled and active (Automated)

Level: L1

Run the following command to enable and start iptables:

```text
# systemctl unmask iptables.service
# systemctl --now enable iptables.service
```

## 3.4.4.3.1 Ensure ip6tables loopback traffic is configured (Automated)

Level: L1

Run the following commands to implement the loopback rules:

```text
# ip6tables -A INPUT -i lo -j ACCEPT
# ip6tables -A OUTPUT -o lo -j ACCEPT
# ip6tables -A INPUT -s ::1 -j DROP
```

## 3.4.4.3.2 Ensure ip6tables outbound and established connections are configured (Manual)

Level: L1

Configure iptables in accordance with site policy. The following commands will
implement a policy to allow all outbound connections and all established connections:

```text
# ip6tables -A OUTPUT -p tcp -m state --state NEW,ESTABLISHED -j ACCEPT
# ip6tables -A OUTPUT -p udp -m state --state NEW,ESTABLISHED -j ACCEPT
# ip6tables -A OUTPUT -p icmp -m state --state NEW,ESTABLISHED -j ACCEPT
# ip6tables -A INPUT -p tcp -m state --state ESTABLISHED -j ACCEPT
# ip6tables -A INPUT -p udp -m state --state ESTABLISHED -j ACCEPT
# ip6tables -A INPUT -p icmp -m state --state ESTABLISHED -j ACCEPT
```

## 3.4.4.3.3 Ensure ip6tables firewall rules exist for all open ports (Automated)

Level: L1

For each port identified in the audit which does not have a firewall rule establish a
proper rule for accepting inbound connections:

```text
# ip6tables -A INPUT -p <protocol> --dport <port> -m state --state NEW -j ACCEPT
```

## 3.4.4.3.4 Ensure ip6tables default deny firewall policy (Automated)

Level: L1

Run the following commands to implement a default DROP policy:

```text
# ip6tables -P INPUT DROP
# ip6tables -P OUTPUT DROP
# ip6tables -P FORWARD DROP
```

## 3.4.4.3.5 Ensure ip6tables rules are saved (Automated)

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

## 3.4.4.3.6 Ensure ip6tables is enabled and active (Automated)

Level: L1

Run the following commands to unmask, enable and start ip6tables.service:

```text
# systemctl unmask ip6tables.service
# systemctl --now start ip6tables.service
```

## 4.1.1.1 Ensure cron daemon is enabled and active (Automated)

Level: L1

Run the following commands to unmask, enable, and start crond:

```text
# systemctl unmask crond
# systemctl --now enable crond
```

## 4.1.1.2 Ensure permissions on /etc/crontab are configured (Automated)

Level: L1

Run the following commands to set ownership and permissions on /etc/crontab:

```text
# chown root:root /etc/crontab
# chmod og-rwx /etc/crontab
```

## 4.1.1.3 Ensure permissions on /etc/cron.hourly are configured (Automated)

Level: L1

Run the following commands to set ownership and permissions on the
/etc/cron.hourly directory:

```text
# chown root:root /etc/cron.hourly/
# chmod og-rwx /etc/cron.hourly/
```

## 4.1.1.4 Ensure permissions on /etc/cron.daily are configured (Automated)

Level: L1

Run the following commands to set ownership and permissions on the /etc/cron.daily
directory:

```text
# chown root:root /etc/cron.daily/
# chmod og-rwx /etc/cron.daily/
```

## 4.1.1.5 Ensure permissions on /etc/cron.weekly are configured (Automated)

Level: L1

Run the following commands to set ownership and permissions on the
/etc/cron.weekly directory:

```text
# chown root:root /etc/cron.weekly/
# chmod og-rwx /etc/cron.weekly/
```

## 4.1.1.6 Ensure permissions on /etc/cron.monthly are configured (Automated)

Level: L1

Run the following commands to set ownership and permissions on the
/etc/cron.monthly directory:

```text
# chown root:root /etc/cron.monthly/
# chmod og-rwx /etc/cron.monthly/
```

## 4.1.1.7 Ensure permissions on /etc/cron.d are configured (Automated)

Level: L1

Run the following commands to set ownership and permissions on the /etc/cron.d
directory:

```text
# chown root:root /etc/cron.d/
# chmod og-rwx /etc/cron.d/
```

## 4.1.1.8 Ensure crontab is restricted to authorized users (Automated)

Level: L1

-IF- cron is installed on the system:
Run the following commands to:
• Create /etc/cron.allow if it doesn't exist
• Change owner or user root
• Change group owner to group root
• Change mode to 640 or more restrictive

```text
# [ ! -e "/etc/cron.allow" ] && touch /etc/cron.allow
# chown root:root /etc/cron.allow
# chmod u-x,g-wx,o-rwx /etc/cron.allow
```

Run the following commands to:
-IF- /etc/cron.deny exists:
• Change owner or user root
• Change group owner to group root
• Change mode to 640 or more restrictive

```text
# [ -e "/etc/cron.deny" ] && chown root:root /etc/cron.deny
# [ -e "/etc/cron.deny" ] && chmod u-x,g-wx,o-rwx /etc/cron.deny
```

## 4.1.2.1 Ensure at is restricted to authorized users (Automated)

Level: L1

-IF- at is installed on the system:
Run the following script to:
•
/etc/at.allow:
o Create the file if it doesn't exist
o Change owner or user root
o If group daemon exists, change to group daemon, else change group to root
o Change mode to 640 or more restrictive
•
-IF- /etc/at.deny exists:
o Change owner or user root
o If group daemon exists, change to group daemon, else change group to root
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

## 4.2.1 Ensure permissions on /etc/ssh/sshd_config are configured (Automated)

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
   done < <(find /etc/ssh/sshd_config.d -type f -print0)
}
```

## 4.2.2 Ensure permissions on SSH private host key files are configured (Automated)

Level: L1

Run the following script to set mode, ownership, and group on the private SSH host key
files:

```text
#!/usr/bin/env bash
{
   l_output="" l_output2=""
   l_skgn="$(grep -Po -- '^(ssh_keys|_?ssh)\b' /etc/group)" # Group designated to own openSSH keys
   l_skgid="$(awk -F: '($1 == "'"$l_skgn"'"){print $3}' /etc/group)" # Get gid of group
   if [ -n "$l_skgid" ]; then
      l_agroup="(root|$l_skgn)" && l_sgroup="$l_skgn" && l_mfix="u-x,g-wx,o-rwx"
   else
      l_agroup="root" && l_sgroup="root" && l_mfix="u-x,go-rwx"
   fi
   if command -v ssh-keygen &>/dev/null; then
      unset a_skarr && a_skarr=() # Clear and initialize array
      if [ -d /etc/ssh ]; then
         while IFS= read -r -d $'\0' l_file; do # Loop to populate array
            l_var="$(ssh-keygen -l -f 2>/dev/null "$l_file")"
            if [ -n "$l_var" ] && ! grep -Pq -- '\h+no\h+comment\b' <<< "$l_var"; then
               a_skarr+=("$(stat -Lc '%n^%#a^%U^%G^%g' "$l_file")")
            fi
         done < <(find -L /etc/ssh -xdev -type f -print0)
         if (( ${#a_skarr[@]} > 0 )); then
            while IFS="^" read -r l_file l_mode l_owner l_group l_gid; do
               l_out2=""
               [ "$l_gid" = "$l_skgid" ] && l_pmask="0137" || l_pmask="0177"
               l_maxperm="$( printf '%o' $(( 0777 & ~$l_pmask )) )"
               if [ $(( $l_mode & $l_pmask )) -gt 0 ]; then
                  l_out2="$l_out2\n  - Mode: \"$l_mode\" should be mode: \"$l_maxperm\" or more restrictive\n   - Revoking excess permissions"
                  chmod "$l_mfix" "$l_file"
               fi
               if [ "$l_owner" != "root" ]; then
                  l_out2="$l_out2\n  - Owned by: \"$l_owner\" should be owned by \"root\"\n   -Changing ownership to \"root\""
                  chown root "$l_file"
               fi
               if [[ ! "$l_group" =~ $l_agroup ]]; then
                  l_out2="$l_out2\n  - Owned by group \"$l_group\" should be group owned by: \"${l_agroup//|/ or }\"\n   - Changing group ownership to \"$l_sgroup\""
                  chgrp "$l_sgroup" "$l_file"
               fi
               [ -n "$l_out2" ] && l_output2="$l_output2\n - File: \"$l_file\"$l_out2"
            done <<< "$(printf '%s\n' "${a_skarr[@]}")"
         else
            l_output="  - No private keys found in \"/etc/ssh\""
         fi
      else
         l_output="- ssh directory not found on the system"
      fi
      unset a_skarr
   else
      l_output2="  - ssh-keygen command not found\n  - manual remediation may be required"
   fi
   if [ -z "$l_output2" ]; then
      echo -e "\n- No access changes required\n"
   else
      echo -e "\n- Remediation results:\n$l_output2\n"
   fi
}
```

## 4.2.3 Ensure permissions on SSH public host key files are configured (Automated)

Level: L1

Run the following script to set mode, ownership, and group on the public SSH host key
files:

```text
#!/usr/bin/env bash
{
   l_output="" l_output2=""
   l_skgn="$(grep -Po -- '^(ssh_keys|_?ssh)\b' /etc/group)" # Group designated to own openSSH keys
   l_skgid="$(awk -F: '($1 == "'"$l_skgn"'"){print $3}' /etc/group)" # Get gid of group
   l_mfix="u-x,go-wx"
   if command -v ssh-keygen &>/dev/null; then
      unset a_skarr && a_skarr=() # Clear and initialize array
      if [ -d /etc/ssh ]; then
         while IFS= read -r -d $'\0' l_file; do # Loop to populate array
            if grep -Pq -- '\h+no\h+comment\b' <<< "$(ssh-keygen -l -f 2>/dev/null "$l_file")";
then
               a_skarr+=("$(stat -Lc '%n^%#a^%U^%G^%g' "$l_file")")
            fi
         done < <(find -L /etc/ssh -xdev -type f -print0)
         if (( ${#a_skarr[@]} > 0 )); then
            while IFS="^" read -r l_file l_mode l_owner l_group l_gid; do
               l_out2=""
               l_pmask="0133"
               l_maxperm="$( printf '%o' $(( 0777 & ~$l_pmask )) )"
               if [ $(( $l_mode & $l_pmask )) -gt 0 ]; then
                  l_out2="$l_out2\n  - Mode: \"$l_mode\" should be mode: \"$l_maxperm\" or more restrictive\n   - Revoking excess permissions"
                  chmod "$l_mfix" "$l_file"
               fi
               if [ "$l_owner" != "root" ]; then
                  l_out2="$l_out2\n  - Owned by: \"$l_owner\" should be owned by \"root\"\n   -Changing ownership to \"root\""
                  chown root "$l_file"
               fi
               if [[ ! "$l_group" =~ $l_agroup ]]; then
                  l_out2="$l_out2\n  - Owned by group \"$l_group\" should be group owned by: \"${l_agroup//|/ or }\"\n   - Changing group ownership to \"$l_sgroup\""
                  chgrp "$l_sgroup" "$l_file"
               fi
               [ -n "$l_out2" ] && l_output2="$l_output2\n - File: \"$l_file\"$l_out2"
            done <<< "$(printf '%s\n' "${a_skarr[@]}")"
         else
            l_output="  - No public keys found in \"/etc/ssh\""
         fi
      else
         l_output="- ssh directory not found on the system"
      fi
      unset a_skarr
   else
      l_output2="  - ssh-keygen command not found\n  - manual remediation may be required"
   fi
   if [ -z "$l_output2" ]; then
      echo -e "\n- No access changes required\n"
   else
      echo -e "\n- Remediation results:\n$l_output2\n"
   fi
}
```

## 4.2.4 Ensure sshd access is configured (Automated)

Level: L1

Edit /etc/ssh/sshd_config and set one or more of the parameters above any Match set
statements as follows:

```text
AllowUsers <userlist>
-OR-
AllowGroups <grouplist>
-OR-
DenyUsers <userlist>
-OR-
DenyGroups <grouplist>
```

Note: First occurrence of a option takes precedence, Match set statements
withstanding.
Run the following command to reload the openSSH server daemon configuration:

```text
# systemctl reload-or-try-restart sshd.service
```

## 4.2.5 Ensure sshd Banner is configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter above any Match entries as
follows:

```text
Banner /etc/issue.net
```

Note: First occurrence of a option takes precedence, Match set statements
withstanding.

## 4.2.6 Ensure sshd Ciphers are configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file and add or modify the Ciphers line to contain a comma
separated list of the site approved (Strong) Ciphers:
Example:

```text
Ciphers chacha20-poly1305@openssh.com,aes256-gcm@openssh.com,aes128-gcm@openssh.com,aes256-ctr,aes192-ctr,aes128-ctr
```

Note: First occurrence of an option takes precedence.

## 4.2.7 Ensure sshd ClientAliveInterval and ClientAliveCountMax are configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameters above any Match entries
according to site policy.
Example:

```text
ClientAliveInterval 15
ClientAliveCountMax 3
```

Note: First occurrence of a option takes precedence, Match set statements
withstanding.

## 4.2.8 Ensure sshd DisableForwarding is enabled (Automated)

Level: L1 Workstation , L2 Server

Edit the /etc/ssh/sshd_config file to set the DisableForwarding parameter to yes:

```text
DisableForwarding yes
```

Note: First occurrence of a option takes precedence.

## 4.2.9 Ensure sshd GSSAPIAuthentication is disabled (Automated)

Level: L1 Workstation , L2 Server

Edit the /etc/ssh/sshd_config file to set the GSSAPIAuthentication parameter to no
above any Match statement:

```text
GSSAPIAuthentication no
```

Note: First occurrence of a option takes precedence, Match set statements
withstanding.

## 4.2.10 Ensure sshd HostbasedAuthentication is disabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the HostbasedAuthentication parameter to no:

```text
HostbasedAuthentication no
```

Note: First occurrence of a option takes precedence, Match set statements
withstanding.

## 4.2.11 Ensure sshd IgnoreRhosts is enabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the IgnoreRhosts parameter to yes:

```text
IgnoreRhosts yes
```

Note: First occurrence of a option takes precedence.

## 4.2.12 Ensure sshd KexAlgorithms is configured (Automated)

Level: L1

Edit /etc/ssh/sshd_config and add/modify the KexAlgorithms line to contain a comma
separated list of the site approved, supported "strong" KexAlgorithms:
Example:

```text
KexAlgorithms curve25519-sha256,curve25519-sha256@libssh.org,ecdh-sha2-nistp256,ecdh-sha2-nistp384,ecdh-sha2-nistp521,diffie-hellman-group-exchange-sha256
```

Note: First occurrence of an option takes precedence.

## 4.2.13 Ensure sshd LoginGraceTime is configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the LoginGraceTime parameter is 60 or 1m:

```text
LoginGraceTime 60
```

Note: First occurrence of a option takes precedence.

## 4.2.14 Ensure sshd LogLevel is configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the LogLevel parameter as follows:

```text
LogLevel VERBOSE
   - OR -
LogLevel INFO
```

Note: First occurrence of a option takes precedence.

## 4.2.15 Ensure sshd MACs are configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file and add/modify the MACs line to contain a comma
separated list of the site approved, supported "strong" MACs:
Example:

```text
MACs hmac-sha2-512-etm@openssh.com,hmac-sha2-256-etm@openssh.com,hmac-sha2-512,hmac-sha2-256
```

Note: The first occurrence of an option takes precedence.

## 4.2.16 Ensure sshd MaxAuthTries is configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the MaxAuthTries parameter to 4 or less above
any Match entries as follows:

```text
MaxAuthTries 4
```

Note: First occurrence of a option takes precedence, Match set statements
withstanding.

## 4.2.17 Ensure sshd MaxSessions is configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the MaxSessions parameter to 10 or less above
any Match entries as follows:

```text
MaxSessions 10
```

Note: First occurrence of a option takes precedence, Match set statements
withstanding.

## 4.2.18 Ensure sshd MaxStartups is configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the MaxStartups parameter to 10:30:60 or
more restrictive:

```text
MaxStartups 10:30:60
```

Note: First occurrence of a option takes precedence.

## 4.2.19 Ensure sshd PermitEmptyPasswords is disabled (Automated)

Level: L1

Edit /etc/ssh/sshd_config and set the PermitEmptyPasswords parameter to no above
any Match entries:

```text
PermitEmptyPasswords no
```

Note: First occurrence of a option takes precedence, Match set statements
withstanding.

## 4.2.20 Ensure sshd PermitRootLogin is disabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the PermitRootLogin parameter to no above
any Match entries as follows:

```text
PermitRootLogin no
```

Note: First occurrence of a option takes precedence, Match set statements
withstanding.

## 4.2.21 Ensure sshd PermitUserEnvironment is disabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter PermitUserEnvironment to no:

```text
PermitUserEnvironment no
```

Note: First occurrence of a option takes precedence.

## 4.2.22 Ensure sshd UsePAM is enabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the UsePAM parameter to yes:

```text
UsePAM yes
```

Note: First occurrence of a option takes precedence.

## 4.3.1 Ensure sudo is installed (Automated)

Level: L1

Run the following command to install sudo

```text
# yum install sudo
```

## 4.3.2 Ensure sudo commands use pty (Automated)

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
• Files are parsed in sorted lexical order. That is, /etc/sudoers.d/01_first will be
parsed before /etc/sudoers.d/10_second.
• Be aware that because the sorting is lexical, not numeric,
/etc/sudoers.d/1_whoops would be loaded after /etc/sudoers.d/10_second.
• Using a consistent number of leading zeroes in the file names can be used to
avoid such problems.

## 4.3.3 Ensure sudo log file exists (Automated)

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
• Files are parsed in sorted lexical order. That is, /etc/sudoers.d/01_first will be
parsed before /etc/sudoers.d/10_second.
• Be aware that because the sorting is lexical, not numeric,
/etc/sudoers.d/1_whoops would be loaded after /etc/sudoers.d/10_second.
• Using a consistent number of leading zeroes in the file names can be used to
avoid such problems.

## 4.3.4 Ensure users must provide password for escalation (Automated)

Level: L2

Based on the outcome of the audit procedure, use visudo -f \<PATH TO FILE\> to edit
the relevant sudoers file.
Remove any line with occurrences of NOPASSWD tags in the file.

## 4.3.5 Ensure re-authentication for privilege escalation is not disabled globally (Automated)

Level: L1

Configure the operating system to require users to reauthenticate for privilege
escalation.
Based on the outcome of the audit procedure, use visudo -f \<PATH TO FILE\> to edit
the relevant sudoers file.
Remove any occurrences of !authenticate tags in the file(s).

## 4.3.6 Ensure sudo authentication timeout is configured correctly (Automated)

Level: L1

If the currently configured timeout is larger than 15 minutes, edit the file listed in the
audit section with visudo -f \<PATH TO FILE\> and modify the entry timestamp_timeout=
to 15 minutes or less as per your site policy. The value is in minutes. This particular
entry may appear on its own, or on the same line as env_reset. See the following two
examples:

```text
Defaults    env_reset, timestamp_timeout=15
Defaults    timestamp_timeout=15
Defaults    env_reset
```

## 4.3.7 Ensure access to the su command is restricted (Automated)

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

## 4.4.1.1 Ensure latest version of pam is installed (Automated)

Level: L1

- IF - the version of PAM on the system is less that version pam-1.1.8-23.:
Run the following command to update to the latest version of PAM:

```text
# yum upgrade pam
```

## 4.4.1.2 Ensure libpwquality is installed (Automated)

Level: L1

Run the following command to install libpwquality:

```text
# yum install libpwquality
```

## 4.4.2.1.1 Ensure pam_faillock module is enabled (Automated)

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
auth        [default=die] pam_faillock.so authfail audit deny=5 unlock_time=900 even_deny_root # <- Last auth line before "auth requisite pam_succeed_if.so"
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

## 4.4.2.1.2 Ensure password failed attempts lockout is configured (Automated)

Level: L1

Edit the files /etc/pam.d/system-auth and /etc/pam.d/password-auth:
Add the following lines to the auth section:

```text
auth        required      pam_faillock.so preauth silent audit deny=5 unlock_time=900 even_deny_root
auth        [default=die] pam_faillock.so authfail audit deny=5 unlock_time=900 even_deny_root
```

The auth sections should look similar to the following example:
Example:

```text
auth        required      pam_env.so
auth        required      pam_faillock.so preauth silent audit deny=5 unlock_time=900 even_deny_root # <- Under "auth required pam_env.so"
auth        sufficient    pam_unix.so try_first_pass
auth        [default=die] pam_faillock.so authfail audit deny=5 unlock_time=900 even_deny_root # <- Last auth line before "auth requisite pam_succeed_if.so"
auth        requisite     pam_succeed_if.so uid >= 1000 quiet_success
auth        required      pam_deny.so
```

WARNING: The ordering on the lines in the auth section is important. The preauth line
needs to below the line auth required pam_env.so and above all password validation
lines. The authfail line needs to be after all password validation lines such as
pam_sss.so. Incorrect order can cause you to be locked out of the system.

## 4.4.2.1.3 Ensure password unlock time is configured (Automated)

Level: L1

Edit the files /etc/pam.d/system-auth and /etc/pam.d/password-auth:
Edit the files /etc/pam.d/system-auth and /etc/pam.d/password-auth:
Add the following lines to the auth section:

```text
auth        required      pam_faillock.so preauth silent audit deny=5 unlock_time=900 even_deny_root
auth        [default=die] pam_faillock.so authfail audit deny=5 unlock_time=900 even_deny_root
```

The auth sections should look similar to the following example:
Example:

```text
auth        required      pam_env.so
auth        required      pam_faillock.so preauth silent audit deny=5 unlock_time=900 even_deny_root # <- Under "auth required pam_env.so"
auth        sufficient    pam_unix.so try_first_pass
auth        [default=die] pam_faillock.so authfail audit deny=5 unlock_time=900 even_deny_root # <- Last auth line before "auth requisite pam_succeed_if.so"
auth        requisite     pam_succeed_if.so uid >= 1000 quiet_success
auth        required      pam_deny.so
```

WARNING: The ordering on the lines in the auth section is important. The preauth line
needs to below the line auth required pam_env.so and above all password validation
lines. The authfail line needs to be after all password validation lines such as
pam_sss.so. Incorrect order can cause you to be locked out of the system.

## 4.4.2.1.4 Ensure password failed attempts lockout includes root account (Automated)

Level: L2

Edit the files /etc/pam.d/system-auth and /etc/pam.d/password-auth:
Add the following lines to the auth section:

```text
auth        required      pam_faillock.so preauth silent audit deny=5 unlock_time=900 even_deny_root
auth        [default=die] pam_faillock.so authfail audit deny=5 unlock_time=900 even_deny_root
```

The auth sections should look similar to the following example:
Example:

```text
auth        required      pam_env.so
auth        required      pam_faillock.so preauth silent audit deny=5 unlock_time=900 even_deny_root # <- Under "auth required pam_env.so"
auth        sufficient    pam_unix.so try_first_pass
auth        [default=die] pam_faillock.so authfail audit deny=5 unlock_time=900 even_deny_root # <- Last auth line before "auth requisite pam_succeed_if.so"
auth        requisite     pam_succeed_if.so uid >= 1000 quiet_success
auth        required      pam_deny.so
```

WARNING: The ordering on the lines in the auth section is important. The preauth line
needs to below the line auth required pam_env.so and above all password validation
lines. The authfail line needs to be after all password validation lines such as
pam_sss.so. Incorrect order can cause you to be locked out of the system.

## 4.4.2.2.1 Ensure pam_pwquality module is enabled (Automated)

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

## 4.4.2.2.2 Ensure password number of changed characters is configured (Automated)

Level: L1

Edit or add the following line in /etc/security/pwquality.conf to a value of 2 or more
and meets local site policy:

```text
difok = 2
```

Example:

```text
# sed -ri 's/^\s*difok\s*=/# &/' /etc/security/pwquality.conf
# printf '\n%s' "difok = 2" >> /etc/security/pwquality.conf
```

Run the following script to remove setting difok on the pam_pwquality.so module in the
PAM files:

```text
#!/usr/bin/env bash
{
   for l_pam_file in system-auth password-auth; do
     sed -ri 's/(^\s*password\s+(requisite|required|sufficient)\s+pam_pwquality\.so.*)(\s+difok\s*=\s*\S+)(.*$)/\1\4/' /etc/pam.d/"$l_pam_file"
   done
}
```

## 4.4.2.2.3 Ensure password length is configured (Automated)

Level: L1

Edit the file /etc/security/pwquality.conf and add or modify the following line to set
password length of 14 or more characters. Ensure that password length conforms to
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

## 4.4.2.2.4 Ensure password complexity is configured (Manual)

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

## 4.4.2.2.5 Ensure password same consecutive characters is configured (Automated)

Level: L1

Edit /etc/security/pwquality.conf and add or modify the following line to set
maxrepeat to 3 or less and not 0. Ensure setting conforms to local site policy:

```text
maxrepeat = 3
```

Run the following script to remove setting maxrepeat on the pam_pwquality.so module
in the PAM files:

```text
#!/usr/bin/env bash
{
   for l_pam_file in system-auth password-auth; do
     sed -ri 's/(^\s*password\s+(requisite|required|sufficient)\s+pam_pwquality\.so.*)(\s+maxrepeat\s*=\s*\S+)(.*$)/\1\4/' /etc/pam.d/"$l_pam_file"
   done
}
```

## 4.4.2.2.6 Ensure password maximum sequential characters is configured (Automated)

Level: L1

Edit /etc/security/pwquality.conf and add or modify the following line to set
maxsequence to 3 or less and not 0. Ensure setting conforms to local site policy:

```text
maxsequence = 3
```

Run the following script to remove setting maxsequence on the pam_pwquality.so module
in the PAM files:

```text
#!/usr/bin/env bash
{
   for l_pam_file in system-auth password-auth; do
     sed -ri 's/(^\s*password\s+(requisite|required|sufficient)\s+pam_pwquality\.so.*)(\s+maxsequence\s*=\s*\S+)(.*$)/\1\4/' /etc/pam.d/"$l_pam_file"
   done
}
```

## 4.4.2.2.7 Ensure password dictionary check is enabled (Automated)

Level: L1

Edit /etc/security/pwquality.conf and comment out or remove any instance of
dictcheck = 0:
Example:

```text
# sed -ri 's/^\s*dictcheck\s*=/# &/' /etc/security/pwquality.conf
```

Run the following script to remove setting dictcheck on the pam_pwquality.so module
in the PAM files:

```text
#!/usr/bin/env bash
{
   for l_pam_file in system-auth password-auth; do
     sed -ri 's/(^\s*password\s+(requisite|required|sufficient)\s+pam_pwquality\.so.*)(\s+dictcheck\s*=\s*\S+)(.*$)/\1\4/' /etc/pam.d/"$l_pam_file"
   done
}
```

## 4.4.2.3.1 Ensure pam_pwhistory module is enabled (Automated)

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

## 4.4.2.3.2 Ensure password history remember is configured (Automated)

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

## 4.4.2.3.3 Ensure password history is enforced for the root user (Automated)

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

## 4.4.2.3.4 Ensure pam_pwhistory includes use_authtok (Automated)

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

## 4.4.2.4.1 Ensure pam_unix does not include nullok (Automated)

Level: L1

Edit the files /etc/pam.d/system-auth and /etc/pam.d/password-auth:
Edit the following lines and remove the nullok option:

```text
auth        sufficient   pam_unix.so try_first_pass
account     required     pam_unix.so
password    sufficient   pam_unix.so sha512 shadow try_first_pass use_authtok session     required     pam_unix.so
```

## 4.4.2.4.2 Ensure pam_unix does not include remember (Automated)

Level: L1

Edit the files /etc/pam.d/system-auth and /etc/pam.d/password-auth:
Edit the following lines and remove the remember= option:

```text
auth        sufficient   pam_unix.so try_first_pass
account     required     pam_unix.so
password    sufficient   pam_unix.so sha512 shadow try_first_pass use_authtok session     required     pam_unix.so
```

## 4.4.2.4.3 Ensure pam_unix includes a strong password hashing algorithm (Automated)

Level: L1

Note: This only effects local users and passwords created after updating the files to use
sha512. If it is determined that the password algorithm being used is not sha512, once it
is changed, it is recommended that all user ID's be immediately expired and forced to
change their passwords on next login.
Edit the files /etc/pam.d/system-auth and /etc/pam.d/password-auth:
Edit the following lines and:
• Add the sha512 argument
• Remove all md5, bigcrypt, sha256, and blowfish arguments

```text
auth        sufficient   pam_unix.so try_first_pass
account     required     pam_unix.so
password    sufficient   pam_unix.so sha512 shadow try_first_pass use_authtok session     required     pam_unix.so
```

## 4.4.2.4.4 Ensure pam_unix includes use_authtok (Automated)

Level: L1

Edit the files /etc/pam.d/system-auth and /etc/pam.d/password-auth:
Edit the following line and add the use_authtok argument:

```text
password   sufficient   pam_unix.so sha512 shadow try_first_pass use_authtok
```

## 4.5.1.1 Ensure strong password hashing algorithm is configured (Automated)

Level: L1

Note: If yescrypt becomes available in a future release, this would also be acceptable.
It is highly recommended that the chosen hashing algorithm is consistent across
/etc/libuser.conf, /etc/login.defs, /etc/pam.d/password-auth, and
/etc/pam.d/system-auth.
Set password hashing algorithm to sha512.
Edit /etc/libuser.conf and edit or add the following line:

```text
crypt_style = sha512
```

Edit /etc/login.defs and edit or add the following line:

```text
ENCRYPT_METHOD SHA512
```

Note: This only effects local users and passwords created after updating the files to use
sha512 or yescrypt. If it is determined that the password algorithm being used is not
sha512 or yescrypt, once it is changed, it is recommended that all group passwords be
updated to use the stronger hashing algorithm.

## 4.5.1.2 Ensure password expiration is 365 days or less (Automated)

Level: L1

Set the PASS_MAX_DAYS parameter to conform to site policy in /etc/login.defs :

```text
PASS_MAX_DAYS 365
```

Modify user parameters for all users with a password set to match:

```text
# chage --maxdays 365 <user>
```

## 4.5.1.3 Ensure password expiration warning days is 7 or more (Automated)

Level: L1

Set the PASS_WARN_AGE parameter to 7 in /etc/login.defs :

```text
PASS_WARN_AGE 7
```

Modify user parameters for all users with a password set to match:

```text
# chage --warndays 7 <user>
```

## 4.5.1.4 Ensure inactive password lock is 30 days or less (Automated)

Level: L1

Run the following command to set the default password inactivity period to 30 days:

```text
# useradd -D -f 30
```

Modify user parameters for all users with a password set to match:

```text
# chage --inactive 30 <user>
```

## 4.5.1.5 Ensure all users last password change date is in the past (Automated)

Level: L1

Investigate any users with a password change date in the future and correct them.
Locking the account, expiring the password, or resetting the password manually may be
appropriate.

## 4.5.2.1 Ensure default group for the root account is GID 0 (Automated)

Level: L1

Run the following command to set the root user's default group ID to 0:

```text
# usermod -g 0 root
```

## 4.5.2.2 Ensure root user umask is configured (Automated)

Level: L1

Edit /root/.bash_profile and /root/.bashrc and remove, comment out, or update any
line with umask to be 0027 or more restrictive.

## 4.5.2.3 Ensure system accounts are secured (Automated)

Level: L1

System accounts
Set the shell for any accounts returned by the audit to nologin:

```text
# usermod -s $(command -v nologin) <user>
```

Disabled accounts
Lock any non root accounts returned by the audit:

```text
# usermod -L <user>
```

Large scale changes
The following command will set all system accounts to nologin:

```text
# awk -F: '($1!~/^(root|halt|sync|shutdown|nfsnobody)$/ && ($3<'"$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)"' || $3 == 65534)) { print $1 }' /etc/passwd | while read user; do usermod -s $(command -v nologin) $user >/dev/null; done
```

The following command will automatically lock all accounts that have their shell set to
nologin:

```text
# awk -F: '/nologin/ {print $1}' /etc/passwd | while read user; do usermod -L $user; done
```

## 4.5.2.4 Ensure root password is set (Automated)

Level: L1

Set the root password with:

```text
# passwd root
```

## 4.5.3.1 Ensure nologin is not listed in /etc/shells (Automated)

Level: L2

Edit /etc/shells and remove any lines that include nologin

## 4.5.3.2 Ensure default user shell timeout is configured (Automated)

Level: L1

Review /etc/bashrc, /etc/profile, and all files ending in *.sh in the /etc/profile.d/
directory and remove or edit all TMOUT=_n_ entries to follow local site policy. TMOUT
should not exceed 900 or be equal to 0.
Configure TMOUT in one of the following files:
• A file in the /etc/profile.d/ directory ending in .sh
•

```text
/etc/profile
```

•

```text
/etc/bashrc
```

TMOUT configuration examples:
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

## 4.5.3.3 Ensure default user umask is configured (Automated)

Level: L1

Run the following script and perform the instructions in the output:

```text
#!/usr/bin/env bash
{
   l_output="" l_output2="" l_out=""
   file_umask_chk()
   {
      if grep -Psiq -- '^\h*umask\h+(0?[0-7][2-7]7|u(=[rwx]{0,3}),g=([rx]{0,2}),o=)(\h*#.*)?$' "$l_file"; then
         l_out="$l_out\n - umask is set correctly in \"$l_file\""
      elif grep -Psiq -- '^\h*umask\h+(([0-7][0-7][01][0-7]\b|[0-7][0-7][0-7][0-6]\b)|([0-7][01][0-7]\b|[0-7][0-7][0-6]\b)|(u=[rwx]{1,3},)?(((g=[rx]?[rx]?w[rx]?[rx]?\b)(,o=[rwx]{1,3})?)|((g=[wrx]{1,3},)?o=[wrx]{1,3}\b)))' "$l_file"; then
         l_output2="$l_output2\n   - \"$l_file\""
      fi
   }
   while IFS= read -r -d $'\0' l_file; do
      file_umask_chk
   done < <(find /etc/profile.d/ -type f -name '*.sh' -print0)
   [ -n "$l_out" ] && l_output="$l_out"
   l_file="/etc/profile" && file_umask_chk
   l_file="/etc/bashrc" && file_umask_chk
   l_file="/etc/bash.bashrc" && file_umask_chk
   l_file="/etc/pam.d/postlogin"
   if grep -Psiq '^\h*session\h+[^#\n\r]+\h+pam_umask\.so\h+([^#\n\r]+\h+)?umask=(([0-7][0-7][01][0-7]\b|[0-7][0-7][0-7][0-6]\b)|([0-7][01][0-7]\b))' "$l_file"; then
      l_output2="$l_output2\n   - \"$l_file\""
   fi
   l_file="/etc/login.defs" && file_umask_chk
   l_file="/etc/default/login" && file_umask_chk
   if [ -z "$l_output2" ]; then
      echo -e " - No files contain a UMASK that is not restrictive enough\n No UMASK updates required to existing files"
   else
      echo -e "\n - UMASK is not restrictive enough in the following file(s):$l_output2\n\n- Remediation Procedure:\n - Update these files and comment out the UMASK line\n   or update umask to be \"0027\" or more restrictive"
   fi
   if [ -n "$l_output" ]; then
      echo -e "$l_output"
   else
      echo -e " - Configure UMASK in a file in the \"/etc/profile.d/\" directory ending in \".sh\"\n\n   Example Command (Hash to represent being run at a root prompt):\n\n# printf '%s\\\n' \"umask 027\" > /etc/profile.d/50-systemwide_umask.sh\n"
   fi
}
```

Note:
• This method only applies to bash and shell. If other shells are supported on the
system, it is recommended that their configuration files also are checked
• If the pam_umask.so module is going to be used to set umask, ensure that it's not
being overridden by another setting. Refer to the PAM_UMASK(8) man page for
more information

## 5.1.1.1 Ensure rsyslog is installed (Automated)

Level: L1

Run the following command to install rsyslog:

```text
# yum install rsyslog
```

## 5.1.1.2 Ensure rsyslog service is enabled (Manual)

Level: L1

Run the following command to enable rsyslog:

```text
# systemctl --now enable rsyslog
```

## 5.1.1.3 Ensure journald is configured to send logs to rsyslog (Manual)

Level: L1

Create or edit the file /etc/systemd/journald.conf and add or edit the following line:

```text
ForwardToSyslog=yes
```

Reload the systemd-journald service:

```text
# systemctl systemctl reload-or-try-restart systemd-journald.service
```

## 5.1.1.4 Ensure rsyslog default file permissions are configured (Automated)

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

## 5.1.1.5 Ensure logging is configured (Manual)

Level: L1

Edit the following lines in the /etc/rsyslog.conf and /etc/rsyslog.d/*.conf files as
appropriate for your environment.
Note: The below configuration is shown for example purposes only. Due care should be
given to how the organization wish to store log data.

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

## 5.1.1.6 Ensure rsyslog is configured to send logs to a remote log host (Manual)

Level: L1

Edit the /etc/rsyslog.conf and /etc/rsyslog.d/*.conf files and add the following line
(where loghost.example.com is the name of your central log host). The target directive
may either be a fully qualified domain name or an IP address.

```text
*.* action(type="omfwd" target="192.168.2.100" port="514" protocol="tcp"
           action.resumeRetryCount="100"
           queue.type="LinkedList" queue.size="1000")
```

Run the following command to reload the rsyslogd configuration:

```text
# systemctl restart rsyslog
```

## 5.1.1.7 Ensure rsyslog is not configured to receive logs from a remote client (Automated)

Level: L1

Should there be any active log server configuration found in the auditing section, modify
those files and remove the specific lines highlighted by the audit. Ensure none of the
following entries are present in any of /etc/rsyslog.conf or /etc/rsyslog.d/*.conf.
New format

```text
module(load="imtcp")
input(type="imtcp" port="514")
```

-OR-
Old format

```text
$ModLoad imtcp
$InputTCPServerRun
```

Restart the service:

```text
# systemctl restart rsyslog
```

## 5.1.2.1.1 Ensure systemd-journal-remote is installed (Manual)

Level: L1

Run the following command to install system-journal-gateway:

```text
# yum install system-journal-gateway
```

## 5.1.2.1.2 Ensure systemd-journal-remote is configured (Manual)

Level: L1

Edit the /etc/systemd/journal-upload.conf file and ensure the following lines are set
per your environment:

```text
URL=192.168.50.42
ServerKeyFile=/etc/ssl/private/journal-upload.pem ServerCertificateFile=/etc/ssl/certs/journal-upload.pem TrustedCertificateFile=/etc/ssl/ca/trusted.pem
```

Restart the service:

```text
# systemctl restart systemd-journal-upload
```

## 5.1.2.1.3 Ensure systemd-journal-remote is enabled (Manual)

Level: L1

Run the following command to enable systemd-journal-remote:

```text
# systemctl --now enable systemd-journal-upload.service
```

## 5.1.2.1.4 Ensure journald is not configured to receive logs from a remote client (Automated)

Level: L1

Run the following command to disable systemd-journal-remote.socket:

```text
# systemctl --now mask systemd-journal-remote.socket
```

## 5.1.2.2 Ensure journald service is enabled (Automated)

Level: L1

By default the systemd-journald service does not have an [Install] section and thus
cannot be enabled / disabled. It is meant to be referenced as Requires or Wants by other
unit files. As such, if the status of systemd-journald is not static, investigate why.

## 5.1.2.3 Ensure journald is configured to compress large log files (Automated)

Level: L1

Edit the /etc/systemd/journald.conf file and add the following line:

```text
Compress=yes
```

Restart the service:

```text
# systemctl restart systemd-journald.service
```

## 5.1.2.4 Ensure journald is configured to write logfiles to persistent disk (Automated)

Level: L1

Edit the /etc/systemd/journald.conf file and add the following line:

```text
Storage=persistent
```

Restart the service:

```text
# systemctl restart systemd-journald.service
```

## 5.1.2.5 Ensure journald is not configured to send logs to rsyslog (Manual)

Level: L1

Edit the /etc/systemd/journald.conf file and ensure that ForwardToSyslog=yes is
removed.
Restart the service:

```text
# systemctl systemctl reload-or-try-restart systemd-journald.service
```

## 5.1.2.6 Ensure journald log rotation is configured per site policy (Manual)

Level: L1

Review /etc/systemd/journald.conf and verify logs are rotated according to site
policy. The settings should be carefully understood as there are specific edge cases
and prioritization of parameters.
The specific parameters for log rotation are:

```text
SystemMaxUse=
SystemKeepFree=
RuntimeMaxUse=
RuntimeKeepFree=
MaxFileSec=
```

## 5.1.3 Ensure logrotate is configured (Manual)

Level: L1

Edit /etc/logrotate.conf and /etc/logrotate.d/* to ensure logs are rotated
according to site policy.

## 5.1.4 Ensure all logfiles have appropriate access configured (Automated)

Level: L1

Run the following script to update permissions and ownership on files in /var/log.
Although the script is not destructive, ensure that the output is captured in the event that
the remediation causes issues.

```text
#!/usr/bin/env bash
{
   l_op2="" l_output2=""
   l_uidmin="$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)"
   file_test_fix()
   {
      l_op2=""
      l_fuser="root"
      l_fgroup="root"
      if [ $(( $l_mode & $perm_mask )) -gt 0 ]; then
         l_op2="$l_op2\n  - Mode: \"$l_mode\" should be \"$maxperm\" or more restrictive\n   -Removing excess permissions"
         chmod "$l_rperms" "$l_fname"
      fi
      if [[ ! "$l_user" =~ $l_auser ]]; then
         l_op2="$l_op2\n  - Owned by: \"$l_user\" and should be owned by \"${l_auser//|/ or }\"\n - Changing ownership to: \"$l_fuser\""
         chown "$l_fuser" "$l_fname"
      fi
      if [[ ! "$l_group" =~ $l_agroup ]]; then
         l_op2="$l_op2\n  - Group owned by: \"$l_group\" and should be group owned by \"${l_agroup//|/ or }\"\n   - Changing group ownership to: \"$l_fgroup\""
         chgrp "$l_fgroup" "$l_fname"
      fi
      [ -n "$l_op2" ] && l_output2="$l_output2\n - File: \"$l_fname\" is:$l_op2\n"
   }
   unset a_file && a_file=() # clear and initialize array
   # Loop to create array with stat of files that could possibly fail one of the audits
   while IFS= read -r -d $'\0' l_file; do
      [ -e "$l_file" ] && a_file+=("$(stat -Lc '%n^%#a^%U^%u^%G^%g' "$l_file")")
   done < <(find -L /var/log -type f \( -perm /0137 -o ! -user root -o ! -group root \) -print0)
   while IFS="^" read -r l_fname l_mode l_user l_uid l_group l_gid; do
      l_bname="$(basename "$l_fname")"
      case "$l_bname" in
         lastlog | lastlog.* | wtmp | wtmp.* | wtmp-* | btmp | btmp.* | btmp-* | README)
            perm_mask='0113'
            maxperm="$( printf '%o' $(( 0777 & ~$perm_mask)) )"
            l_rperms="ug-x,o-wx"
            l_auser="root"
            l_agroup="(root|utmp)"
            file_test_fix
            ;;
         secure | auth.log | syslog | messages)
            perm_mask='0137'
            maxperm="$( printf '%o' $(( 0777 & ~$perm_mask)) )"
            l_rperms="u-x,g-wx,o-rwx"
            l_auser="(root|syslog)"
            l_agroup="(root|adm)"
            file_test_fix
            ;;
         SSSD | sssd)
            perm_mask='0117'
            maxperm="$( printf '%o' $(( 0777 & ~$perm_mask)) )"
            l_rperms="ug-x,o-rwx"
            l_auser="(root|SSSD)"
            l_agroup="(root|SSSD)"
            file_test_fix
            ;;
         gdm | gdm3)
            perm_mask='0117'
            l_rperms="ug-x,o-rwx"
            maxperm="$( printf '%o' $(( 0777 & ~$perm_mask)) )"
            l_auser="root"
            l_agroup="(root|gdm|gdm3)"
            file_test_fix
            ;;
         *.journal | *.journal~)
            perm_mask='0137'
            maxperm="$( printf '%o' $(( 0777 & ~$perm_mask)) )"
            l_rperms="u-x,g-wx,o-rwx"
            l_auser="root"
            l_agroup="(root|systemd-journal)"
            file_test_fix
            ;;
         *)
            perm_mask='0137'
            maxperm="$( printf '%o' $(( 0777 & ~$perm_mask)) )"
            l_rperms="u-x,g-wx,o-rwx"
            l_auser="(root|syslog)"
            l_agroup="(root|adm)"
            if [ "$l_uid" -lt "$l_uidmin" ] && [ -z "$(awk -v grp="$l_group" -F: '$1==grp {print $4}' /etc/group)" ]; then
               if [[ ! "$l_user" =~ $l_auser ]]; then
                  l_auser="(root|syslog|$l_user)"
               fi
               if [[ ! "$l_group" =~ $l_agroup ]]; then
                  l_tst=""
                  while l_out3="" read -r l_duid; do
                     [ "$l_duid" -ge "$l_uidmin" ] && l_tst=failed
                  done <<< "$(awk -F: '$4=='"$l_gid"' {print $3}' /etc/passwd)"
                  [ "$l_tst" != "failed" ] && l_agroup="(root|adm|$l_group)"
               fi
            fi
            file_test_fix
            ;;
      esac
   done <<< "$(printf '%s\n' "${a_file[@]}")"
   unset a_file # Clear array
   # If all files passed, then we report no changes
   if [ -z "$l_output2" ]; then
      echo -e "- All files in \"/var/log/\" have appropriate permissions and ownership\n  - No changes required\n"
   else
      # print report of changes
      echo -e "\n$l_output2"
   fi
}
```

Note: You may also need to change the configuration for your logging software or
services for any logs that had incorrect permissions.
If there are services that log to other locations, ensure that those log files have the
appropriate access configured.

## 5.2.1.1 Ensure audit is installed (Automated)

Level: L2

Run the following command to install audit and audit-libs:

```text
# yum install audit audit-libs
```

## 5.2.1.2 Ensure auditing for processes that start prior to auditd is enabled (Automated)

Level: L2

Run the following command to update the grub2 configuration with audit=1:

```text
# grubby --update-kernel ALL --args 'audit=1'
```

Edit /etc/default/grub and add audit=1 to the GRUB_CMDLINE_LINUX= line between the
opening and closing double quotes:
Example:

```text
GRUB_CMDLINE_LINUX="quiet audit=1"
```

Note: Other parameters may also be listed

## 5.2.1.3 Ensure audit_backlog_limit is sufficient (Automated)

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

## 5.2.1.4 Ensure auditd service is enabled (Automated)

Level: L2

Run the following command to enable auditd:

```text
# systemctl --now enable auditd
```

## 5.2.2.1 Ensure audit log storage size is configured (Automated)

Level: L2

Set the following parameter in /etc/audit/auditd.conf in accordance with site policy:

```text
max_log_file = <MB>
```

## 5.2.2.2 Ensure audit logs are not automatically deleted (Automated)

Level: L2

Set the following parameter in /etc/audit/auditd.conf:

```text
max_log_file_action = keep_logs
```

## 5.2.2.3 Ensure system is disabled when audit logs are full (Automated)

Level: L2

Set one of the following parameters in /etc/audit/auditd.conf depending on your local
security policies.

```text
disk_full_action = <halt|single>
disk_error_action = <syslog|single|halt>
```

Example:

```text
disk_full_action = halt
disk_error_action = halt
```

## 5.2.2.4 Ensure system warns when audit logs are low on space (Automated)

Level: L2

Set the space_left_action parameter in /etc/audit/auditd.conf to email, exec,
single, or halt:
Example:

```text
space_left_action = email
```

Set the admin_space_left_action parameter in /etc/audit/auditd.conf to single or
halt:
Example:

```text
admin_space_left_action = single
```

Note: A Mail Transfer Agent (MTA) must be installed and configured properly to set

```text
space_left_action = email
```

## 5.2.3.1 Ensure changes to system administration scope (sudoers) is collected (Automated)

Level: L2

Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules extension,
with the relevant rules to monitor scope changes for system administrators.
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

## 5.2.3.2 Ensure actions as another user are always logged (Automated)

Level: L2

Create audit rules
Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules extension,
with the relevant rules to monitor elevated privileges.
64 Bit systems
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

32 Bit systems
Follow the same procedures as for 64 bit systems and ignore any entries with b64.

## 5.2.3.3 Ensure events that modify the sudo log file are collected (Automated)

Level: L2

Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules extension,
with the relevant rules to monitor events that modify the sudo log file.
Example:

```text
# {
SUDO_LOG_FILE=$(grep -r logfile /etc/sudoers* | sed -e 's/.*logfile=//;s/,? .*//' -e 's/"//g')
[ -n "${SUDO_LOG_FILE}" ] && printf "
-w ${SUDO_LOG_FILE} -p wa -k sudo_log_file
" >> /etc/audit/rules.d/50-sudo.rules || printf "ERROR: Variable 'SUDO_LOG_FILE_ESCAPED' is unset.\n"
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

## 5.2.3.4 Ensure events that modify date and time information are collected (Automated)

Level: L2

Create audit rules
Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules extension,
with the relevant rules to monitor events that modify date and time information.
64 Bit systems
Example:

```text
# printf "
-a always,exit -F arch=b64 -S adjtimex,settimeofday,clock_settime -k time-change
-a always,exit -F arch=b32 -S adjtimex,settimeofday,clock_settime -k time-change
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

32 Bit systems
Follow the same procedures as for 64 bit systems and ignore any entries with b64. In
addition, add stime to the system call audit. Example:

```text
-a always,exit -F arch=b32 -S adjtimex,settimeofday,clock_settime,stime -k time-change
```

## 5.2.3.5 Ensure events that modify the system's network environment are collected (Automated)

Level: L2

Create audit rules
Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules extension,
with the relevant rules to monitor events that modify the system's network environment.
64 Bit systems
Example:

```text
# printf "
-a always,exit -F arch=b64 -S sethostname,setdomainname -k system-locale
-a always,exit -F arch=b32 -S sethostname,setdomainname -k system-locale
-w /etc/issue -p wa -k system-locale
-w /etc/issue.net -p wa -k system-locale
-w /etc/hosts -p wa -k system-locale
-w /etc/sysconfig/network -p wa -k system-locale
-w /etc/sysconfig/network-scripts/ -p wa -k system-locale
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

32 Bit systems
Follow the same procedures as for 64 bit systems and ignore any entries with b64.

## 5.2.3.6 Ensure use of privileged commands are collected (Automated)

Level: L2

Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules extension,
with the relevant rules to monitor the use of privileged commands.
Example:

```text
# {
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

## 5.2.3.7 Ensure unsuccessful file access attempts are collected (Automated)

Level: L2

Create audit rules
Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules extension,
with the relevant rules to monitor unsuccessful file access attempts.
64 Bit systems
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

32 Bit systems
Follow the same procedures as for 64 bit systems and ignore any entries with b64.

## 5.2.3.8 Ensure events that modify user/group information are collected (Automated)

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

## 5.2.3.9 Ensure discretionary access control permission modification events are collected (Automated)

Level: L2

Create audit rules
Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules extension,
with the relevant rules to monitor discretionary access control permission modification
events.
64 Bit systems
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

32 Bit systems
Follow the same procedures as for 64 bit systems and ignore any entries with b64.

## 5.2.3.10 Ensure successful file system mounts are collected (Automated)

Level: L2

Create audit rules
Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules extension,
with the relevant rules to monitor successful file system mounts.
64 Bit systems
Example:

```text
# {
UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
[ -n "${UID_MIN}" ] && printf "
-a always,exit -F arch=b32 -S mount -F auid>=1000 -F auid!=unset -k mounts -a always,exit -F arch=b64 -S mount -F auid>=1000 -F auid!=unset -k mounts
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

32 Bit systems
Follow the same procedures as for 64 bit systems and ignore any entries with b64.

## 5.2.3.11 Ensure session initiation information is collected (Automated)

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

## 5.2.3.12 Ensure login and logout events are collected (Automated)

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

## 5.2.3.13 Ensure file deletion events by users are collected (Automated)

Level: L2

Create audit rules
Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules extension,
with the relevant rules to monitor file deletion events by users.
64 Bit systems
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

32 Bit systems
Follow the same procedures as for 64 bit systems and ignore any entries with b64.

## 5.2.3.14 Ensure events that modify the system's Mandatory Access Controls are collected (Automated)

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

## 5.2.3.15 Ensure successful and unsuccessful attempts to use the chcon command are recorded (Automated)

Level: L2

Create audit rules
Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules extension,
with the relevant rules to monitor successful and unsuccessful attempts to use the chcon
command.
64 Bit systems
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

32 Bit systems
Follow the same procedures as for 64 bit systems and ignore any entries with b64.

## 5.2.3.16 Ensure successful and unsuccessful attempts to use the setfacl command are recorded (Automated)

Level: L2

Create audit rules
Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules extension,
with the relevant rules to monitor successful and unsuccessful attempts to use the
setfacl command.
64 Bit systems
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

32 Bit systems
Follow the same procedures as for 64 bit systems and ignore any entries with b64.

## 5.2.3.17 Ensure successful and unsuccessful attempts to use the chacl command are recorded (Automated)

Level: L2

Create audit rules
Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules extension,
with the relevant rules to monitor successful and unsuccessful attempts to use the chacl
command.
64 Bit systems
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

32 Bit systems
Follow the same procedures as for 64 bit systems and ignore any entries with b64.

## 5.2.3.18 Ensure successful and unsuccessful attempts to use the usermod command are recorded (Automated)

Level: L2

Create audit rules
Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules extension,
with the relevant rules to monitor successful and unsuccessful attempts to use the
usermod command.
64 Bit systems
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

32 Bit systems
Follow the same procedures as for 64 bit systems and ignore any entries with b64.

## 5.2.3.19 Ensure kernel module loading unloading and modification is collected (Automated)

Level: L2

Create audit rules
Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules extension,
with the relevant rules to monitor kernel module modification.
64 Bit systems
Example:

```text
# {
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

## 5.2.3.20 Ensure the audit configuration is immutable (Automated)

Level: L2

Edit or create the file /etc/audit/rules.d/99-finalize.rules and add the line -e 2 at
the end of the file:
Example:

```text
# printf '%s\n' "-e 2" > /etc/audit/rules.d/99-finalize.rules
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

## 5.2.3.21 Ensure the running and on disk configuration is the same (Manual)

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

## 5.2.4.1 Ensure the audit log directory is 0750 or more restrictive (Automated)

Level: L2

Run the following command to configure the audit log directory to have a mode of
"0750" or less permissive:

```text
# chmod g-w,o-rwx "$(dirname $( awk -F"=" '/^\s*log_file\s*=\s*/ {print $2}' /etc/audit/auditd.conf))"
```

## 5.2.4.2 Ensure audit log files are mode 0640 or less permissive (Automated)

Level: L2

Run the following command to remove more permissive mode than 0640 from audit log
files:

```text
# [ -f /etc/audit/auditd.conf ] && find "$(dirname $(awk -F "=" '/^\s*log_file/ {print $2}' /etc/audit/auditd.conf | xargs))" -type f \( ! -perm 600 -a ! -perm 0400 -a ! -perm 0200 -a ! -perm 0000 -a ! -perm 0640 -a ! -perm 0440 -a ! -perm 0040 \) -exec chmod u-x,g-wx,o-rwx {} +
```

## 5.2.4.3 Ensure only authorized users own audit log files (Automated)

Level: L2

Run the following command to configure the audit log files to be owned by the root
user:

```text
# [ -f /etc/audit/auditd.conf ] && find "$(dirname $(awk -F "=" '/^\s*log_file/ {print $2}' /etc/audit/auditd.conf | xargs))" -type f ! -user root -exec chown root {} +
```

## 5.2.4.4 Ensure only authorized groups are assigned ownership of audit log files (Automated)

Level: L2

Run the following command to configure the audit log files to be owned by root group:

```text
# find $(dirname $(awk -F"=" '/^\s*log_file\s*=\s*/ {print $2}' /etc/audit/auditd.conf | xargs)) -type f \( ! -group adm -a ! -group root \) -exec chgrp root {} +
```

Run the following command to configure the audit log files to be owned by the root
group:

```text
# chgrp root /var/log/audit/
```

Run the following command to set the log_group parameter in the audit configuration
file to log_group = root:

```text
# sed -ri 's/^\s*#?\s*log_group\s*=\s*\S+(\s*#.*)?.*$/log_group = root\1/' /etc/audit/auditd.conf
```

Run the following command to restart the audit daemon to reload the configuration file:

```text
# systemctl restart auditd
```

## 5.2.4.5 Ensure audit configuration files are 640 or more restrictive (Automated)

Level: L2

Run the following command to remove more permissive mode than 0640 from the audit
configuration files:

```text
# find /etc/audit/ -type f \( -name '*.conf' -o -name '*.rules' \) -exec chmod u-x,g-wx,o-rwx {} +
```

## 5.2.4.6 Ensure audit configuration files are owned by root (Automated)

Level: L2

Run the following command to change ownership to root user:

```text
# find /etc/audit/ -type f \( -name '*.conf' -o -name '*.rules' \) ! -user root -exec chown root {} +
```

## 5.2.4.7 Ensure audit configuration files belong to group root (Automated)

Level: L2

Run the following command to change group to root:

```text
# find /etc/audit/ -type f \( -name '*.conf' -o -name '*.rules' \) ! -group root -exec chgrp root {} +
```

## 5.2.4.8 Ensure audit tools are 755 or more restrictive (Automated)

Level: L2

Run the following command to remove more permissive mode from the audit tools:

```text
# chmod go-w /sbin/auditctl /sbin/aureport /sbin/ausearch /sbin/autrace /sbin/auditd /sbin/augenrules
```

## 5.2.4.9 Ensure audit tools are owned by root (Automated)

Level: L2

Run the following command to change the owner of the audit tools to the root user:

```text
# chown root /sbin/auditctl /sbin/aureport /sbin/ausearch /sbin/autrace /sbin/auditd /sbin/augenrules
```

## 5.2.4.10 Ensure audit tools belong to group root (Automated)

Level: L2

Run the following command to remove more permissive mode from the audit tools:

```text
# chmod go-w /sbin/auditctl /sbin/aureport /sbin/ausearch /sbin/autrace /sbin/auditd /sbin/augenrules
```

Run the following command to change owner and group of the audit tools to root user
and group:

```text
# chown root:root /sbin/auditctl /sbin/aureport /sbin/ausearch /sbin/autrace /sbin/auditd /sbin/augenrules
```

## 5.3.1 Ensure AIDE is installed (Automated)

Level: L1

Run the following command to install aide:

```text
# yum install aide
```

Configure aide as appropriate for your environment. Consult the aide documentation for
options.
Initialize aide:
Run the following commands:

```text
# aide --init
# mv /var/lib/aide/aide.db.new.gz /var/lib/aide/aide.db.gz
```

## 5.3.2 Ensure filesystem integrity is regularly checked (Automated)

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

## 6.1.1 Ensure permissions on /etc/passwd are configured (Automated)

Level: L1

Run the following commands to remove excess permissions, set owner, and set group
on /etc/passwd:

```text
# chmod u-x,go-wx /etc/passwd
# chown root:root /etc/passwd
```

## 6.1.2 Ensure permissions on /etc/passwd- are configured (Automated)

Level: L1

Run the following commands to remove excess permissions, set owner, and set group
on /etc/passwd-:

```text
# chmod u-x,go-wx /etc/passwd-
# chown root:root /etc/passwd-
```

## 6.1.3 Ensure permissions on /etc/group are configured (Automated)

Level: L1

Run the following commands to remove excess permissions, set owner, and set group
on /etc/group:

```text
# chmod u-x,go-wx /etc/group
# chown root:root /etc/group
```

## 6.1.4 Ensure permissions on /etc/group- are configured (Automated)

Level: L1

Run the following commands to remove excess permissions, set owner, and set group
on /etc/group-:

```text
# chmod u-x,go-wx /etc/group-
# chown root:root /etc/group-
```

## 6.1.5 Ensure permissions on /etc/shadow are configured (Automated)

Level: L1

Run the following commands to set mode, owner, and group on /etc/shadow:

```text
# chown root:root /etc/shadow
# chmod 0000 /etc/shadow
```

## 6.1.6 Ensure permissions on /etc/shadow- are configured (Automated)

Level: L1

Run the following commands to set mode, owner, and group on /etc/shadow-:

```text
# chown root:root /etc/shadow-
# chmod 0000 /etc/shadow-
```

## 6.1.7 Ensure permissions on /etc/gshadow are configured (Automated)

Level: L1

Run the following commands to set mode, owner, and group on /etc/gshadow:

```text
# chown root:root /etc/gshadow
# chmod 0000 /etc/gshadow
```

## 6.1.8 Ensure permissions on /etc/gshadow- are configured (Automated)

Level: L1

Run the following commands to set mode, owner, and group on /etc/gshadow-:

```text
# chown root:root /etc/gshadow-
# chmod 0000 /etc/gshadow-
```

## 6.1.9 Ensure permissions on /etc/shells are configured (Automated)

Level: L1

Run the following commands to remove excess permissions, set owner, and set group
on /etc/shells:

```text
# chmod u-x,go-wx /etc/shells
# chown root:root /etc/shells
```

## 6.1.10 Ensure permissions on /etc/security/opasswd are configured (Automated)

Level: L1

Run the following commands to remove excess permissions, set owner, and set group
on /etc/security/opasswd and /etc/security/opasswd.old is they exist:

```text
# [ -e "/etc/security/opasswd" ] && chmod u-x,go-rwx /etc/security/opasswd
# [ -e "/etc/security/opasswd" ] && chown root:root /etc/security/opasswd
# [ -e "/etc/security/opasswd.old" ] && chmod u-x,go-rwx /etc/security/opasswd.old
# [ -e "/etc/security/opasswd.old" ] && chown root:root /etc/security/opasswd.old
```

## 6.1.11 Ensure world writable files and directories are secured (Automated)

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
   l_smask='01000'
   a_path=(); a_arr=() # Initialize array
   a_path=(! -path "/run/user/*" -a ! -path "/proc/*" -a ! -path "*/containerd/*" -a ! -path "*/kubelet/pods/*" -a ! -path "/sys/kernel/security/apparmor/*" -a ! -path "/snap/*" -a ! -path "/sys/fs/cgroup/memory/*" -a ! -path "/sys/fs/selinux/*")
   while read -r l_bfs; do
      a_path+=( -a ! -path ""$l_bfs"/*")
   done < <(findmnt -Dkerno fstype,target | awk '$1 ~ /^\s*(nfs|proc|smb)/ {print $2}')
   # Populate array with files
   while IFS= read -r -d $'\0' l_file; do
      [ -e "$l_file" ] && a_arr+=("$(stat -Lc '%n^%#a' "$l_file")")
   done < <(find / \( "${a_path[@]}" \) \( -type f -o -type d \) -perm -0002 -print0 2>/dev/null)
   while IFS="^" read -r l_fname l_mode; do # Test files in the array
      if [ -f "$l_fname" ]; then # Remove excess permissions from WW files
         echo -e " - File: \"$l_fname\" is mode: \"$l_mode\"\n  - removing write permission on \"$l_fname\" from \"other\""
         chmod o-w "$l_fname"
      fi
      if [ -d "$l_fname" ]; then
         if [ ! $(( $l_mode & $l_smask )) -gt 0 ]; then # Add sticky bit
            echo -e " - Directory: \"$l_fname\" is mode: \"$l_mode\" and doesn't have the sticky bit set\n  - Adding the sticky bit"
            chmod a+t "$l_fname"
         fi
      fi
   done < <(printf '%s\n' "${a_arr[@]}")
   unset a_path; unset a_arr # Remove array
}
```

## 6.1.12 Ensure no unowned or ungrouped files or directories exist (Automated)

Level: L1

Remove or set ownership and group ownership of these files and/or directories to an
active user on the system as appropriate.

## 6.1.13 Ensure SUID and SGID files are reviewed (Manual)

Level: L1

Ensure that no rogue SUID or SGID programs have been introduced into the system.
Review the files returned by the action in the Audit section and confirm the integrity of
these binaries.

## 6.1.14 Audit system file permissions (Manual)

Level: L2

Correct any discrepancies found and rerun the audit until output is clean or risk is
mitigated or accepted.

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

## 6.2.3 Ensure all groups in /etc/passwd exist in /etc/group (Automated)

Level: L1

Analyze the output of the Audit step above and perform the appropriate action to correct
any discrepancies found.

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

## 6.2.8 Ensure root path integrity (Automated)

Level: L1

Correct or justify any:
• Locations that are not directories
• Empty directories (::)
• Trailing (:)
• Current working directory (.)
• Non root owned directories
• Directories that less restrictive than mode 0755

## 6.2.9 Ensure root is the only UID 0 account (Automated)

Level: L1

Remove any users other than root with UID 0 or assign them a new UID if appropriate.

## 6.2.10 Ensure local interactive user home directories are configured (Automated)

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
   l_output2=""
   l_valid_shells="^($( awk -F\/ '$NF != "nologin" {print}' /etc/shells | sed -rn '/^\//{s,/,\\\\/,g;p}' | paste -s -d '|' - ))$"
   unset a_uarr && a_uarr=() # Clear and initialize array
   while read -r l_epu l_eph; do # Populate array with users and user home location
      a_uarr+=("$l_epu $l_eph")
   done <<< "$(awk -v pat="$l_valid_shells" -F: '$(NF) ~ pat { print $1 " " $(NF-1) }' /etc/passwd)"
   l_asize="${#a_uarr[@]}" # Here if we want to look at number of users before proceeding
   [ "$l_asize " -gt "10000" ] && echo -e "\n  ** INFO **\n  - \"$l_asize\" Local interactive users found on the system\n  - This may be a long running process\n"
   while read -r l_user l_home; do
      if [ -d "$l_home" ]; then
         l_mask='0027'
         l_max="$( printf '%o' $(( 0777 & ~$l_mask)) )"
         while read -r l_own l_mode; do
            if [ "$l_user" != "$l_own" ]; then
               l_output2="$l_output2\n  - User: \"$l_user\" Home \"$l_home\" is owned by: \"$l_own\"\n  -  changing ownership to: \"$l_user\"\n"
               chown "$l_user" "$l_home"
            fi
            if [ $(( $l_mode & $l_mask )) -gt 0 ]; then
               l_output2="$l_output2\n  - User: \"$l_user\" Home \"$l_home\" is mode: \"$l_mode\" should be mode: \"$l_max\" or more restrictive\n  -  removing excess permissions\n"
               chmod g-w,o-rwx "$l_home"
            fi
         done <<< "$(stat -Lc '%U %#a' "$l_home")"
      else
         l_output2="$l_output2\n  - User: \"$l_user\" Home \"$l_home\" Doesn't exist\n  -  Please create a home in accordance with local site policy"
      fi
   done <<< "$(printf '%s\n' "${a_uarr[@]}")"
   if [ -z "$l_output2" ]; then # If l_output2 is empty, we pass
      echo -e " - No modification needed to local interactive users home directories"
   else
      echo -e "\n$l_output2"
   fi
}
```

## 6.2.11 Ensure local interactive user dot files access is configured (Automated)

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
   l_valid_shells="^($( awk -F\/ '$NF != "nologin" {print}' /etc/shells | sed -rn '/^\//{s,/,\\\\/,g;p}' | paste -s -d '|' - ))$"
   unset a_uarr && a_uarr=() # Clear and initialize array
   while read -r l_epu l_eph; do # Populate array with users and user home location
      [[ -n "$l_epu" && -n "$l_eph" ]] && a_uarr+=("$l_epu $l_eph")
   done <<< "$(awk -v pat="$l_valid_shells" -F: '$(NF) ~ pat { print $1 " " $(NF-1) }' /etc/passwd)"
   l_asize="${#a_uarr[@]}" # Here if we want to look at number of users before proceeding
   l_maxsize="1000" # Maximum number of local interactive users before warning (Default 1,000)
   [ "$l_asize " -gt "$l_maxsize" ] && echo -e "\n  ** INFO **\n  - \"$l_asize\" Local interactive users found on the system\n  - This may be a long running check\n"
   file_access_fix()
   {
      l_facout2=""
      l_max="$( printf '%o' $(( 0777 & ~$l_mask)) )"
      if [ $(( $l_mode & $l_mask )) -gt 0 ]; then
         echo -e "  - File: \"$l_hdfile\" is mode: \"$l_mode\" and should be mode: \"$l_max\" or more restrictive\n   - Changing to mode \"$l_max\""
         chmod "$l_chp" "$l_hdfile"
      fi
      if [[ ! "$l_owner" =~ ($l_user) ]]; then
         echo -e "  - File: \"$l_hdfile\" owned by: \"$l_owner\" and should be owned by \"${l_user//|/ or }\"\n   - Changing ownership to \"$l_user\""
         chown "$l_user" "$l_hdfile"
      fi
      if [[ ! "$l_gowner" =~ ($l_group) ]]; then
         echo -e "  - File: \"$l_hdfile\" group owned by: \"$l_gowner\" and should be group owned by \"${l_group//|/ or }\"\n   - Changing group ownership to \"$l_group\""
         chgrp "$l_group" "$l_hdfile"
      fi
   }
   while read -r l_user l_home; do
      if [ -d "$l_home" ]; then
         echo -e "\n - Checking user: \"$l_user\" home directory: \"$l_home\""
         l_group="$(id -gn "$l_user" | xargs)"
         l_group="${l_group// /|}"
         while IFS= read -r -d $'\0' l_hdfile; do
            while read -r l_mode l_owner l_gowner; do
               case "$(basename "$l_hdfile")" in
                  .forward | .rhost )
                     echo -e "  - File: \"$l_hdfile\" exists\n   - Please investigate and manually delete \"$l_hdfile\""
                  ;;
                  .netrc )
                     l_mask='0177'
                     l_chp="u-x,go-rwx"
                     file_access_fix ;;
                  .bash_history )
                     l_mask='0177'
                     l_chp="u-x,go-rwx"
                     file_access_fix ;;
                  * )
                     l_mask='0133'
                     l_chp="u-x,go-wx"
                     file_access_fix ;;
                  esac
            done <<< "$(stat -Lc '%#a %U %G' "$l_hdfile")"
         done < <(find "$l_home" -xdev -type f -name '.*' -print0)
      fi
   done <<< "$(printf '%s\n' "${a_uarr[@]}")"
   unset a_uarr # Remove array
}
```
