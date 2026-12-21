# Remediation steps - CIS Debian Linux 11 STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1.1.1 Ensure cramfs kernel module is not available (Automated)

Level: L1

Run the following script to disable the cramfs module:
If the module is available in the running kernel:
• Create a file with install cramfs /bin/false in the /etc/modprobe.d/ directory
• Create a file with blacklist cramfs in the /etc/modprobe.d/ directory
• Unload cramfs from the kernel
If available in ANY installed kernel:
• Create a file with blacklist cramfs in the /etc/modprobe.d/ directory
If the kernel module is not available on the system or pre-compiled into the kernel:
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
If the module is available in the running kernel:
• Create a file with install freevxfs /bin/false in the /etc/modprobe.d/
directory
• Create a file with blacklist freevxfs in the /etc/modprobe.d/ directory
• Unload freevxfs from the kernel
If available in ANY installed kernel:
• Create a file with blacklist freevxfs in the /etc/modprobe.d/ directory
If the kernel module is not available on the system or pre-compiled into the kernel:
• No remediation is necessary

```text
#!/usr/bin/env bash
{
   l_mname=”freevxfs” # set module name
   l_mtype=”fs” # set module type
   l_mpath=”/lib/modules/**/kernel/$l_mtype”
   l_mpname=”$(tr ‘-‘ ‘_’ <<< “$l_mname”)”
   l_mndir=”$(tr ‘-‘ ‘/’ <<< “$l_mname”)”
   module_loadable_fix()
   {
      # If the module is currently loadable, add “install {MODULE_NAME} /bin/false” to a file in “/etc/modprobe.d”
      l_loadable=”$(modprobe -n -v “$l_mname”)”
      [ “$(wc -l <<< “$l_loadable”)” -gt “1” ] && l_loadable=”$(grep -P – “(^\h*install|\b$l_mname)\b” <<< “$l_loadable”)”
      if ! grep -Pq – ‘^\h*install \/bin\/(true|false)’ <<< “$l_loadable”;
then
         echo -e “\n – setting module: \”$l_mname\” to be not loadable”
         echo -e “install $l_mname /bin/false” >> /etc/modprobe.d/”$l_mpname”.conf
      fi
   }
   module_loaded_fix()
   {
      # If the module is currently loaded, unload the module
      if lsmod | grep “$l_mname” > /dev/null 2>&1; then
         echo -e “\n – unloading module \”$l_mname\””
         modprobe -r “$l_mname”
      fi
   }
   module_deny_fix()
   {
      # If the module isn’t deny listed, denylist the module
      if ! modprobe –showconfig | grep -Pq – “^\h*blacklist\h+$l_mpname\b”;
then
         echo -e “\n – deny listing \”$l_mname\””
         echo -e “blacklist $l_mname” >> /etc/modprobe.d/”$l_mpname”.conf
      fi
   }
   # Check if the module exists on the system
   for l_mdir in $l_mpath; do
      if [ -d “$l_mdir/$l_mndir” ] && [ -n “$(ls -A $l_mdir/$l_mndir)” ];
then
         echo -e “\n – module: \”$l_mname\” exists in \”$l_mdir\”\n – checking if disabled…”
         module_deny_fix
         if [ “$l_mdir” = “/lib/modules/$(uname -r)/kernel/$l_mtype” ]; then
            module_loadable_fix
            module_loaded_fix
         fi
      else
         echo -e “\n – module: \”$l_mname\” doesn’t exist in \”$l_mdir\”\n”
      fi
   done
   echo -e “\n – remediation of module: \”$l_mname\” complete\n”
}
```

## 1.1.1.3 Ensure hfs kernel module is not available (Automated)

Level: L1

Run the following script to disable the hfs module:
If the module is available in the running kernel:
• Create a file with install hfs /bin/false in the /etc/modprobe.d/ directory
• Create a file with blacklist hfs in the /etc/modprobe.d/ directory
• Unload hfs from the kernel
If available in ANY installed kernel:
• Create a file with blacklist hfs in the /etc/modprobe.d/ directory
If the kernel module is not available on the system or pre-compiled into the kernel:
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
If the module is available in the running kernel:
• Create a file with install hfsplus /bin/false in the /etc/modprobe.d/ directory
• Create a file with blacklist hfsplus in the /etc/modprobe.d/ directory
• Unload hfsplus from the kernel
If available in ANY installed kernel:
• Create a file with blacklist hfsplus in the /etc/modprobe.d/ directory
If the kernel module is not available on the system or pre-compiled into the kernel:
• No remediation is necessary

```text
#!/usr/bin/env bash
{
   l_mname=”hfsplus” # set module name
   l_mtype=”fs” # set module type
   l_mpath=”/lib/modules/**/kernel/$l_mtype”
   l_mpname=”$(tr ‘-‘ ‘_’ <<< “$l_mname”)”
   l_mndir=”$(tr ‘-‘ ‘/’ <<< “$l_mname”)”
   module_loadable_fix()
   {
      # If the module is currently loadable, add “install {MODULE_NAME} /bin/false” to a file in "/etc/modprobe.d"
      l_loadable=”$(modprobe -n -v “$l_mname”)”
      [ “$(wc -l <<< “$l_loadable”)” -gt “1” ] && l_loadable=”$(grep -P – “(^\h*install|\b$l_mname)\b” <<< “$l_loadable”)”
      if ! grep -Pq – ‘^\h*install \/bin\/(true|false)’ <<< “$l_loadable”; then
         echo -e “\n – setting module: \”$l_mname\” to be not loadable”
         echo -e “install $l_mname /bin/false” >> /etc/modprobe.d/”$l_mpname”.conf
      fi
   }
   module_loaded_fix()
   {
      # If the module is currently loaded, unload the module
      if lsmod | grep “$l_mname” > /dev/null 2>&1; then
         echo -e “\n – unloading module \”$l_mname\””
         modprobe -r “$l_mname”
      fi
   }
   module_deny_fix()
   {
      # If the module isn’t deny listed, denylist the module
      if ! modprobe –showconfig | grep -Pq – “^\h*blacklist\h+$l_mpname\b”; then
         echo -e “\n – deny listing \”$l_mname\””
         echo -e “blacklist $l_mname” >> /etc/modprobe.d/”$l_mpname”.conf
      fi
   }
   # Check if the module exists on the system
   for l_mdir in $l_mpath; do
      if [ -d “$l_mdir/$l_mndir” ] && [ -n “$(ls -A $l_mdir/$l_mndir)” ]; then
         echo -e “\n – module: \”$l_mname\” exists in \”$l_mdir\”\n – checking if disabled…”
         module_deny_fix
         if [ “$l_mdir” = “/lib/modules/$(uname -r)/kernel/$l_mtype” ]; then
            module_loadable_fix
            module_loaded_fix
         fi
      else
         echo -e “\n – module: \”$l_mname\” doesn’t exist in \”$l_mdir\”\n”
      fi
   done
   echo -e “\n – remediation of module: \”$l_mname\” complete\n”
}
```

## 1.1.1.5 Ensure jffs2 kernel module is not available (Automated)

Level: L1

Run the following script to disable the jffs2 module:
If the module is available in the running kernel:
• Create a file with install jffs2 /bin/false in the /etc/modprobe.d/ directory
• Create a file with blacklist jffs2 in the /etc/modprobe.d/ directory
• Unload jffs2 from the kernel
If available in ANY installed kernel:
• Create a file with blacklist jffs2 in the /etc/modprobe.d/ directory
If the kernel module is not available on the system or pre-compiled into the kernel:
• No remediation is necessary

```text
#!/usr/bin/env bash
{
   l_mname=”jffs2” # set module name
   l_mtype=”fs” # set module type
   l_mpath=”/lib/modules/**/kernel/$l_mtype”
   l_mpname=”$(tr ‘-‘ ‘_’ <<< “$l_mname”)”
   l_mndir=”$(tr ‘-‘ ‘/’ <<< “$l_mname”)”
   module_loadable_fix()
   {
      # If the module is currently loadable, add “install {MODULE_NAME} /bin/false” to a file in “/etc/modprobe.d”
      l_loadable=”$(modprobe -n -v “$l_mname”)”
      [ “$(wc -l <<< “$l_loadable”)” -gt “1” ] && l_loadable=”$(grep -P – “(^\h*install|\b$l_mname)\b” <<< “$l_loadable”)”
      if ! grep -Pq – ‘^\h*install \/bin\/(true|false)’ <<< “$l_loadable”;
then
         echo -e “\n – setting module: \”$l_mname\” to be not loadable”
         echo -e “install $l_mname /bin/false” >> /etc/modprobe.d/”$l_mpname”.conf
      fi
   }
   module_loaded_fix()
   {
      # If the module is currently loaded, unload the module
      if lsmod | grep “$l_mname” > /dev/null 2>&1; then
         echo -e “\n – unloading module \”$l_mname\””
         modprobe -r “$l_mname”
      fi
   }
   module_deny_fix()
   {
      # If the module isn’t deny listed, denylist the module
      if ! modprobe –showconfig | grep -Pq – “^\h*blacklist\h+$l_mpname\b”;
then
         echo -e “\n – deny listing \”$l_mname\””
         echo -e “blacklist $l_mname” >> /etc/modprobe.d/”$l_mpname”.conf
      fi
   }
   # Check if the module exists on the system
   for l_mdir in $l_mpath; do
      if [ -d “$l_mdir/$l_mndir” ] && [ -n “$(ls -A $l_mdir/$l_mndir)” ];
then
         echo -e “\n – module: \”$l_mname\” exists in \”$l_mdir\”\n – checking if disabled…”
         module_deny_fix
         if [ “$l_mdir” = “/lib/modules/$(uname -r)/kernel/$l_mtype” ]; then
            module_loadable_fix
            module_loaded_fix
         fi
      else
         echo -e “\n – module: \”$l_mname\” doesn’t exist in \”$l_mdir\”\n”
      fi
   done
   echo -e “\n – remediation of module: \”$l_mname\” complete\n”
 }
```

## 1.1.1.6 Ensure overlayfs kernel module is not available (Automated)

Level: L1

Run the following script to disable the overlayfs module:
If the module is available in the running kernel:
• Create a file with install overlayfs /bin/false in the /etc/modprobe.d/
directory
• Create a file with blacklist overlayfs in the /etc/modprobe.d/ directory
• Unload overlayfs from the kernel
If available in ANY installed kernel:
• Create a file with blacklist overlayfs in the /etc/modprobe.d/ directory
If the kernel module is not available on the system or pre-compiled into the kernel:
• No remediation is necessary

```text
#!/usr/bin/env bash
{
   l_mname=”overlayfs” # set module name
   l_mtype=”fs” # set module type
     l_mpath=”/lib/modules/**/kernel/$l_mtype”
     l_mpname=”$(tr ‘-‘ ‘_’ <<< “$l_mname”)”
     l_mndir=”$(tr ‘-‘ ‘/’ <<< “$l_mname”)”
   module_loadable_fix()
   {
      # If the module is currently loadable, add “install {MODULE_NAME} /bin/false” to
  a file in “/etc/modprobe.d”
        l_loadable=”$(modprobe -n -v “$l_mname”)”
        [ “$(wc -l <<< “$l_loadable”)” -gt “1” ] && l_loadable=”$(grep -P –
  “(^\h*install|\b$l_mname)\b” <<< “$l_loadable”)”
      if ! grep -Pq – ‘^\h*install \/bin\/(true|false)’ <<< “$l_loadable”; then
           echo -e “\n – setting module: \”$l_mname\” to be not loadable”
         echo -e “install $l_mname /bin/false” >> /etc/modprobe.d/”$l_mpname”.conf
      fi
   }
   module_loaded_fix()
   {
      # If the module is currently loaded, unload the module
      if lsmod | grep “$l_mname” > /dev/null 2>&1; then
           echo -e “\n – unloading module \”$l_mname\””
           modprobe -r “$l_mname”
      fi
   }
   module_deny_fix()
   {
      # If the module isn’t deny listed, denylist the module
      if ! modprobe –showconfig | grep -Pq – “^\h*blacklist\h+$l_mpname\b”; then
           echo -e “\n – deny listing \”$l_mname\””
         echo -e “blacklist $l_mname” >> /etc/modprobe.d/”$l_mpname”.conf
      fi
   }
   # Check if the module exists on the system
   for l_mdir in $l_mpath; do
      if [ -d “$l_mdir/$l_mndir” ] && [ -n “$(ls -A $l_mdir/$l_mndir)” ]; then
         echo -e “\n – module: \”$l_mname\” exists in \”$l_mdir\”\n – checking if
  disabled…”
         module_deny_fix
         if [ “$l_mdir” = “/lib/modules/$(uname -r)/kernel/$l_mtype” ]; then
            module_loadable_fix
            module_loaded_fix
         fi
      else
           echo -e “\n – module: \”$l_mname\” doesn’t exist in \”$l_mdir\”\n”
      fi
   done
     echo -e “\n – remediation of module: \”$l_mname\” complete\n”
}
```

## 1.1.1.7 Ensure squashfs kernel module is not available (Automated)

Level: L2

Run the following script to disable the squashfs module:
If the module is available in the running kernel:
• Create a file with install squashfs /bin/false in the /etc/modprobe.d/
directory
• Create a file with blacklist squashfs in the /etc/modprobe.d/ directory
• Unload squashfs from the kernel
If available in ANY installed kernel:
• Create a file with blacklist squashfs in the /etc/modprobe.d/ directory
If the kernel module is not available on the system or pre-compiled into the kernel:
• No remediation is necessary

```text
#!/usr/bin/env bash
{
   l_mname=”squashfs” # set module name
   l_mtype=”fs” # set module type
     l_mpath=”/lib/modules/**/kernel/$l_mtype”
     l_mpname=”$(tr ‘-‘ ‘_’ <<< “$l_mname”)”
     l_mndir=”$(tr ‘-‘ ‘/’ <<< “$l_mname”)”
   module_loadable_fix()
   {
      # If the module is currently loadable, add “install {MODULE_NAME} /bin/false” to
  a file in “/etc/modprobe.d”
        l_loadable=”$(modprobe -n -v “$l_mname”)”
        [ “$(wc -l <<< “$l_loadable”)” -gt “1” ] && l_loadable=”$(grep -P –
  “(^\h*install|\b$l_mname)\b” <<< “$l_loadable”)”
      if ! grep -Pq – ‘^\h*install \/bin\/(true|false)’ <<< “$l_loadable”; then
           echo -e “\n – setting module: \”$l_mname\” to be not loadable”
         echo -e “install $l_mname /bin/false” >> /etc/modprobe.d/”$l_mpname”.conf
      fi
   }
   module_loaded_fix()
   {
      # If the module is currently loaded, unload the module
      if lsmod | grep “$l_mname” > /dev/null 2>&1; then
           echo -e “\n – unloading module \”$l_mname\””
           modprobe -r “$l_mname”
      fi
   }
   module_deny_fix()
   {
      # If the module isn’t deny listed, denylist the module
      if ! modprobe –showconfig | grep -Pq – “^\h*blacklist\h+$l_mpname\b”; then
           echo -e “\n – deny listing \”$l_mname\””
         echo -e “blacklist $l_mname” >> /etc/modprobe.d/”$l_mpname”.conf
      fi
   }
   # Check if the module exists on the system
   for l_mdir in $l_mpath; do
      if [ -d “$l_mdir/$l_mndir” ] && [ -n “$(ls -A $l_mdir/$l_mndir)” ]; then
         echo -e “\n – module: \”$l_mname\” exists in \”$l_mdir\”\n – checking if
  disabled…”
         module_deny_fix
         if [ “$l_mdir” = “/lib/modules/$(uname -r)/kernel/$l_mtype” ]; then
            module_loadable_fix
            module_loaded_fix
         fi
      else
           echo -e “\n – module: \”$l_mname\” doesn’t exist in \”$l_mdir\”\n”
      fi
   done
     echo -e “\n – remediation of module: \”$l_mname\” complete\n”
}
```

## 1.1.1.8 Ensure udf kernel module is not available (Automated)

Level: L2

Run the following script to disable the udf module:
If the module is available in the running kernel:
• Create a file with install udf /bin/false in the /etc/modprobe.d/ directory
• Create a file with blacklist udf in the /etc/modprobe.d/ directory
• Unload udf from the kernel
If available in ANY installed kernel:
• Create a file with blacklist udf in the /etc/modprobe.d/ directory
If the kernel module is not available on the system or pre-compiled into the kernel:
• No remediation is necessary

```text
#!/usr/bin/env bash
{
   l_mname=”udf” # set module name
   l_mtype=”fs” # set module type
   l_mpath=”/lib/modules/**/kernel/$l_mtype”
   l_mpname=”$(tr ‘-‘ ‘_’ <<< “$l_mname”)”
   l_mndir=”$(tr ‘-‘ ‘/’ <<< “$l_mname”)”
   module_loadable_fix()
   {
      # If the module is currently loadable, add “install {MODULE_NAME} /bin/false” to a file in “/etc/modprobe.d”
      l_loadable=”$(modprobe -n -v “$l_mname”)”
      [ “$(wc -l <<< “$l_loadable”)” -gt “1” ] && l_loadable=”$(grep -P – “(^\h*install|\b$l_mname)\b” <<< “$l_loadable”)”
      if ! grep -Pq – ‘^\h*install \/bin\/(true|false)’ <<< “$l_loadable”; then
         echo -e “\n – setting module: \”$l_mname\” to be not loadable”
         echo -e “install $l_mname /bin/false” >> /etc/modprobe.d/”$l_mpname”.conf
      fi
   }
   module_loaded_fix()
   {
      # If the module is currently loaded, unload the module
      if lsmod | grep “$l_mname” > /dev/null 2>&1; then
         echo -e “\n – unloading module \”$l_mname\””
         modprobe -r “$l_mname”
      fi
   }
   module_deny_fix()
   {
      # If the module isn’t deny listed, denylist the module
      if ! modprobe –showconfig | grep -Pq – “^\h*blacklist\h+$l_mpname\b”; then
         echo -e “\n – deny listing \”$l_mname\””
         echo -e “blacklist $l_mname” >> /etc/modprobe.d/”$l_mpname”.conf
      fi
   }
   # Check if the module exists on the system
   for l_mdir in $l_mpath; do
      if [ -d “$l_mdir/$l_mndir” ] && [ -n “$(ls -A $l_mdir/$l_mndir)” ]; then
         echo -e “\n – module: \”$l_mname\” exists in \”$l_mdir\”\n – checking if disabled…”
         module_deny_fix
         if [ “$l_mdir” = “/lib/modules/$(uname -r)/kernel/$l_mtype” ]; then
            module_loadable_fix
            module_loaded_fix
         fi
      else
         echo -e “\n – module: \”$l_mname\” doesn’t exist in \”$l_mdir\”\n”
      fi
   done
   echo -e “\n – remediation of module: \”$l_mname\” complete\n”
}
```

## 1.1.1.9 Ensure usb-storage kernel module is not available (Automated)

Level: L1 Server , L2 Workstation , STIG

Run the following script to disable the usb-storage module:
If the module is available in the running kernel:
• Create a file with install usb-storage /bin/false in the /etc/modprobe.d/
directory
• Create a file with blacklist usb-storage in the /etc/modprobe.d/ directory
• Unload usb-storage from the kernel
If available in ANY installed kernel:
• Create a file with blacklist usb-storage in the /etc/modprobe.d/ directory
If the kernel module is not available on the system or pre-compiled into the kernel:
• No remediation is necessary

```text
#!/usr/bin/env bash
{
   l_mname=”usb-storage” # set module name
   l_mtype=”drivers” # set module type
   l_mpath=”/lib/modules/**/kernel/$l_mtype”
   l_mpname=”$(tr ‘-‘ ‘_’ <<< “$l_mname”)”
   l_mndir=”$(tr ‘-‘ ‘/’ <<< “$l_mname”)”
   module_loadable_fix()
   {
      # If the module is currently loadable, add “install {MODULE_NAME} /bin/false” to a file in "/etc/modprobe.d"
      l_loadable=”$(modprobe -n -v “$l_mname”)”
      [ “$(wc -l <<< “$l_loadable”)” -gt “1” ] && l_loadable=”$(grep -P – “(^\h*install|\b$l_mname)\b” <<< “$l_loadable”)”
      if ! grep -Pq – ‘^\h*install \/bin\/(true|false)’ <<< “$l_loadable”; then
         echo -e “\n – setting module: \”$l_mname\” to be not loadable”
         echo -e “install $l_mname /bin/false” >> /etc/modprobe.d/”$l_mpname”.conf
      fi
   }
   module_loaded_fix()
   {
      # If the module is currently loaded, unload the module
      if lsmod | grep “$l_mname” > /dev/null 2>&1; then
         echo -e “\n – unloading module \”$l_mname\””
         modprobe -r “$l_mname”
      fi
   }
   module_deny_fix()
   {
      # If the module isn’t deny listed, denylist the module
      if ! modprobe –showconfig | grep -Pq – “^\h*blacklist\h+$l_mpname\b”; then
         echo -e “\n – deny listing \”$l_mname\””
         echo -e “blacklist $l_mname” >> /etc/modprobe.d/”$l_mpname”.conf
      fi
   }
   # Check if the module exists on the system
   for l_mdir in $l_mpath; do
      if [ -d “$l_mdir/$l_mndir” ] && [ -n “$(ls -A $l_mdir/$l_mndir)” ]; then
         echo -e “\n – module: \”$l_mname\” exists in \”$l_mdir\”\n – checking if disabled…”
         module_deny_fix
         if [ “$l_mdir” = “/lib/modules/$(uname -r)/kernel/$l_mtype” ]; then
            module_loadable_fix
            module_loaded_fix
         fi
      else
         echo -e “\n – module: \”$l_mname\” doesn’t exist in \”$l_mdir\”\n”
      fi
   done
   echo -e “\n – remediation of module: \”$l_mname\” complete\n”
}
```

## 1.1.1.10 Ensure data-at-rest encryption is enabled (Manual)

Level: STIG

To encrypt an entire partition, dedicate a partition for encryption in the partition layout.
Note: Encrypting a partition in an already-installed system is more difficult because it
will need to be resized and existing partitions changed.

## 1.1.1.11 Ensure data-at-rest employs cryptographic mechanisms to prevent unauthorized modification (Manual)

Level: STIG

To encrypt an entire partition, dedicate a partition for encryption in the partition layout.
Note: Encrypting a partition in an already-installed system is more difficult because it
will need to be resized and existing partitions changed.

## 1.1.1.12 Ensure sticky bit is set on all world-writable directories (Automated)

Level: L1 Server , L1 Workstation , STIG

Run the following command to set the sticky bit on all world writable directories:

```text
# df --local -P | awk '{if (NR!=1) print $6}' | xargs -I '{}' find '{}' -xdev -type d \( -perm -0002 -a ! -perm -1000 \) 2>/dev/null | xargs -I '{}' chmod a+t '{}'
```

## 1.1.2.1.1 Ensure /tmp is a separate partition (Automated)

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

## 1.2.1 Ensure updates, patches, and additional security software are installed (Manual)

Level: L1

Run the following command to update all packages following local site policy guidance
on applying updates and patches:

```text
# apt upgrade
```

OR

```text
# apt dist-upgrade
```

## 1.2.2 Ensure package manager repositories are configured (Manual)

Level: L1

Configure your package manager repositories according to site policy.

## 1.2.3 Ensure GPG keys are configured (Manual)

Level: L1

Update your package manager GPG keys in accordance with site policy.

## 1.2.4 Ensure apt is configured to prevent installation without verification of a recognized and approved digital signature (Automated)

Level: STIG

Configure APT to prevent the installation of patches, service packs, device drivers, or
operating system components without verification they have been digitally signed using
a certificate that is recognized and approved by the organization.
Remove/update any APT configuration files that contain the variable
"AllowUnauthenticated" to "false", or remove "AllowUnauthenticated" entirely from each
file. Below is an example of setting the "AllowUnauthenticated" variable to "false":

```text
APT::Get::AllowUnauthenticated "false";
```

## 1.2.5 Ensure the Advance Package Tool removes all software components after updated versions have been installed (Automated)

Level: STIG

Configure APT to remove all software components after updated versions have been
installed.
Add or updated the following options to the "/etc/apt/apt.conf.d/50unattended-upgrades"
file:

```text
Unattended-Upgrade::Remove-Unused-Dependencies "true";
Unattended-Upgrade::Remove-Unused-Kernel-Packages "true";
```

## 1.3.1 Ensure bootloader password is set (Automated)

Level: L1

Create an encrypted password with grub-mkpasswd-pbkdf2:

```text
# grub-mkpasswd-pbkdf2
Enter password: <password>
Reenter password: <password>
PBKDF2 hash of your password is <encrypted-password>
```

Add the following into a custom /etc/grub.d configuration file:

```text
cat <<EOF
set superusers="<username>"
password_pbkdf2 <username> <encrypted-password>
EOF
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

## 1.3.2 Ensure permissions on bootloader config are configured (Automated)

Level: L1

Run the following commands to set permissions on your grub configuration:

```text
# chown root:root /boot/grub/grub.cfg
# chmod u-x,go-rwx /boot/grub/grub.cfg
```

## 1.3.3 Ensure authentication required for single user mode (Automated)

Level: L1

Run the following command and follow the prompts to set a password for the root user:

```text
# passwd root
```

## 1.4.1 Ensure XD/NX support is enabled (Manual)

Level: L1 Server , L1 Workstation , STIG

On 32 bit systems install a kernel with PAE support, no installation is required on 64 bit
systems:
If necessary configure your bootloader to load the new kernel and reboot the system.
You may need to enable NX or XD support in your bios.

## 1.4.2 Ensure address space layout randomization (ASLR) is enabled (Automated)

Level: L1

Set the following parameter in /etc/sysctl.conf or a file in /etc/sysctl.d/ ending in
.conf:
•

```text
kernel.randomize_va_space = 2
```

Example:

```text
# printf "
kernel.randomize_va_space = 2
" >> /etc/sysctl.d/60-kernel_sysctl.conf
```

Run the following command to set the active kernel parameter:

```text
# sysctl -w kernel.randomize_va_space=2
```

Note: If these settings appear in a conically later file, or later in the same file, these
settings will be overwritten

## 1.4.3 Ensure ptrace_scope is restricted (Automated)

Level: L1

Set the following parameter in /etc/sysctl.conf or a file in /etc/sysctl.d/ ending in
.conf:
•

```text
kernel.yama.ptrace_scope = 1
```

Example:

```text
# printf "
kernel.yama.ptrace_scope = 1
" >> /etc/sysctl.d/60-kernel_sysctl.conf
```

Run the following command to set the active kernel parameter:

```text
# sysctl -w kernel.yama.ptrace_scope=1
```

Note: If these settings appear in a conically later file, or later in the same file, these
settings will be overwritten

## 1.4.4 Ensure prelink is not installed (Automated)

Level: L1

Run the following command to restore binaries to normal:

```text
# prelink -ua
```

Uninstall prelink using the appropriate package manager or manual installation:

```text
# apt purge prelink
```

## 1.4.5 Ensure maxlogins is 10 or less (Automated)

Level: STIG

Configure the operating system to limit the number of concurrent sessions to 10 for all
accounts and/or account types.
Add the following line to the top of the /etc/security/limits.conf file:

```text
* hard maxlogins 10
```

## 1.4.6 Ensure Automatic Error Reporting is not enabled (Automated)

Level: L1

Edit /etc/default/apport and add or edit the enabled parameter to equal 0:

```text
enabled=0
```

Run the following commands to stop and disable the apport service

```text
# systemctl stop apport.service
# systemctl --now disable apport.service
```

-- OR --
Run the following command to remove the apport package:

```text
# apt purge apport
```

## 1.4.7 Ensure kdump service is not enabled (Automated)

Level: STIG

If kernel core dumps are not required, disable the "kdump" service with the following
command:

```text
# systemctl disable kdump.service
```

If kernel core dumps are required, document the need with the ISSO.

## 1.4.8 Ensure core dumps are restricted (Automated)

Level: L1

Add the following line to /etc/security/limits.conf or a /etc/security/limits.d/*
file:

```text
* hard core 0
```

Set the following parameter in /etc/sysctl.conf or a file in /etc/sysctl.d/ ending in
.conf:
•

```text
fs.suid_dumpable = 0
```

Example:

```text
# printf "
fs.suid_dumpable = 0
" >> /etc/sysctl.d/60-fs_sysctl.conf
```

Run the following command to set the active kernel parameter:

```text
# sysctl -w fs.suid_dumpable=0
```

Note: If these settings appear in a conically later file, or later in the same file, these
settings will be overwritten
-IF- systemd-coredump is installed:
edit /etc/systemd/coredump.conf and add/modify the following lines:

```text
Storage=none
ProcessSizeMax=0
```

Run the command:

```text
systemctl daemon-reload
```

## 1.4.9 Ensure the Ctrl-Alt-Delete key sequence is disabled (Automated)

Level: STIG

Configure the system to disable the Ctrl-Alt-Delete sequence for the command line with
the following command:

```text
# sudo systemctl mask ctrl-alt-del.target
```

Reload the daemon to take effect:

```text
# sudo systemctl daemon-reload
```

## 1.4.10 Ensure dmesg_restrict is enabled (Automated)

Level: STIG

Set the following parameter in /etc/sysctl.conf or a file in /etc/sysctl.d/ ending in
.conf:
•

```text
kernel.dmesg_restrict = 1
```

Example:

```text
# printf '\n%s' "kernel.dmesg_restrict = 1" >> /etc/sysctl.d/60-kernel_sysctl.conf
```

Run the following command to set the active kernel parameter:

```text
# sysctl -w  kernel.dmesg_restrict=1
```

Note: If these settings appear in a conically later file, or later in the same file, these
settings will be overwritten

## 1.5.1.1 Ensure AppArmor is installed (Automated)

Level: L1

Install AppArmor.

```text
# apt install apparmor apparmor-utils
```

## 1.5.1.2 Ensure AppArmor is enabled in the bootloader configuration (Automated)

Level: L1

Edit /etc/default/grub and add the apparmor=1 and security=apparmor parameters to
the GRUB_CMDLINE_LINUX= line

```text
GRUB_CMDLINE_LINUX="apparmor=1 security=apparmor"
```

Run the following command to update the grub2 configuration:

```text
# update-grub
```

## 1.5.1.3 Ensure AppArmor is installed, enabled, and active (Automated)

Level: STIG

Install "AppArmor" (if it is not installed) with the following command:

```text
# apt-get install apparmor
# systemctl enable apparmor.service
```

Start "apparmor" with the following command:

```text
# systemctl start apparmor.service
```

Note: AppArmor must have properly configured profiles for applications and home
directories. All configurations will be based on the actual system setup and organization
and normally are on a per role basis. See the AppArmor documentation for more
information on configuring profiles.

## 1.5.1.4 Ensure all AppArmor Profiles are in enforce or complain mode (Automated)

Level: L1

Run the following command to set all profiles to enforce mode:

```text
# aa-enforce /etc/apparmor.d/*
```

-- OR --
Run the following command to set all profiles to complain mode:

```text
# aa-complain /etc/apparmor.d/*
```

Note: Any unconfined processes may need to have a profile created or activated for
them and then be restarted

## 1.5.1.5 Ensure all AppArmor Profiles are enforcing (Automated)

Level: L2

Run the following command to set all profiles to enforce mode:

```text
# aa-enforce /etc/apparmor.d/*
```

Note: Any unconfined processes may need to have a profile created or activated for
them and then be restarted

## 1.6.1 Ensure message of the day is configured properly (Automated)

Level: L1

Edit the /etc/motd file with the appropriate contents according to your site policy,
remove any instances of \m , \r , \s , \v or references to the OS platform. Add or
update the message text to follow local site policy.
Example Text:

```text
# echo "Authorized use only. All activity may be monitored and reported." > /etc/issue.net
```

-- OR --
If the motd is not used, this file can be removed.
Run the following command to remove the motd file:

```text
# rm /etc/motd
```

## 1.6.2 Ensure local login warning banner is configured properly (Automated)

Level: L1

Edit the /etc/issue file with the appropriate contents according to your site policy,
remove any instances of \m , \r , \s , \v or references to the OS platform. Add or
update the message text to follow local site policy.
Example Text:

```text
# echo "Authorized use only. All activity may be monitored and reported." > /etc/issue.net
```

## 1.6.3 Ensure remote login warning banner is configured properly (Automated)

Level: L1

Edit the /etc/issue.net file with the appropriate contents according to your site policy,
remove any instances of \m , \r , \s , \v or references to the OS platform. Add or
update the message text to follow local site policy.
Example Text:

```text
# echo "Authorized use only. All activity may be monitored and reported." > /etc/issue.net
```

## 1.6.4 Ensure permissions on /etc/motd are configured (Automated)

Level: L1

Run the following commands to set permissions on /etc/motd :

```text
# chown root:root $(readlink -e /etc/motd)
# chmod u-x,go-wx $(readlink -e /etc/motd)
```

-- OR --
Run the following command to remove the /etc/motd file:

```text
# rm /etc/motd
```

## 1.6.5 Ensure permissions on /etc/issue are configured (Automated)

Level: L1

Run the following commands to set permissions on /etc/issue:

```text
# chown root:root $(readlink -e /etc/issue)
# chmod u-x,go-wx $(readlink -e /etc/issue)
```

## 1.6.6 Ensure permissions on /etc/issue.net are configured (Automated)

Level: L1

Run the following commands to set permissions on /etc/issue.net :

```text
# chown root:root $(readlink -e /etc/issue.net)
# chmod u-x,go-wx $(readlink -e /etc/issue.net)
```

## 1.7.1 Ensure GNOME Display Manager is removed (Automated)

Level: L2

Run the following command to uninstall gdm3:

```text
# apt purge gdm3
```

## 1.7.2 Ensure GDM login banner is configured (Automated)

Level: L1

Run the following script to verify that the banner message is enabled and set:

```text
#!/usr/bin/env bash
{
   l_pkgoutput=””
   if command -v dpkg-query > /dev/null 2>&1; then
      l_pq=”dpkg-query -W”
   elif command -v rpm > /dev/null 2>&1; then
      l_pq=”rpm -q”
   fi
   l_pcl=”gdm gdm3” # Space 215eparated list of packages to check
   for l_pn in $l_pcl; do
      $l_pq “$l_pn” > /dev/null 2>&1 && l_pkgoutput=”$l_pkgoutput\n – Package: \”$l_pn\” exists on the system\n – checking configuration”
   done
   if [ -n “$l_pkgoutput” ]; then
      l_gdmprofile=”gdm” # Set this to desired profile name IaW Local site policy
      l_bmessage=”’Authorized uses only. All activity may be monitored and reported’”
# Set to desired banner message
      if [ ! -f “/etc/dconf/profile/$l_gdmprofile” ]; then
         echo “Creating profile \”$l_gdmprofile\””
         echo -e “user-db:user\nsystem-db:$l_gdmprofile\nfile-db:/usr/share/$l_gdmprofile/greeter-dconf-defaults” > /etc/dconf/profile/$l_gdmprofile
      fi
      if [ ! -d “/etc/dconf/db/$l_gdmprofile.d/” ]; then
         echo “Creating dconf database directory \”/etc/dconf/db/$l_gdmprofile.d/\””
         mkdir /etc/dconf/db/$l_gdmprofile.d/
      fi
      if ! grep -Piq ‘^\h*banner-message-enable\h*=\h*true\b’ /etc/dconf/db/$l_gdmprofile.d/*; then
         echo “creating gdm keyfile for machine-wide settings”
         if ! grep -Piq – ‘^\h*banner-message-enable\h*=\h*’ /etc/dconf/db/$l_gdmprofile.d/*; then
            l_kfile=”/etc/dconf/db/$l_gdmprofile.d/01-banner-message”
            echo -e “\n[org/gnome/login-screen]\nbanner-message-enable=true” >> “$l_kfile”
         else
            l_kfile=”$(grep -Pil – ‘^\h*banner-message-enable\h*=\h*’ /etc/dconf/db/$l_gdmprofile.d/*)”
            ! grep -Pq ‘^\h*\[org\/gnome\/login-screen\]’ “$l_kfile” && sed -ri ‘/^\s*banner-message-enable/ i\[org/gnome/login-screen]’ “$l_kfile”
            ! grep -Pq ‘^\h*banner-message-enable\h*=\h*true\b’ “$l_kfile” && sed -ri ‘s/^\s*(banner-message-enable\s*=\s*)(\S+)(\s*.*$)/\1true \3//’ “$l_kfile”
 #           sed -ri ‘/^\s*\[org\/gnome\/login-screen\]/ a\\nbanner-message-enable=true’ “$l_kfile”
         fi
      fi
      if ! grep -Piq “^\h*banner-message-text=[\’\”]+\S+” “$l_kfile”; then
         sed -ri “/^\s*banner-message-enable/ a\banner-message-text=$l_bmessage” “$l_kfile”
      fi
      dconf update
   else
      echo -e “\n\n – GNOME Desktop Manager isn’t installed\n – Recommendation is Not Applicable\n – No remediation required\n”
   fi
}
```

Note:
• There is no character limit for the banner message. gnome-shell autodetects
longer stretches of text and enters two column mode.
• The banner message cannot be read from an external file.
-- OR --
Run the following command to remove the gdm3 package:

```text
# apt purge gdm3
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
# apt purge gdm3
```

## 1.7.4 Ensure GDM screen locks when the user is idle (Automated)

Level: L1 Server , L1 Workstation , STIG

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
      # Check if GNMOE Desktop Manager is installed.  If package isn't installed, recommendation is
   Not Applicable\n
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
         $l_pq "$l_pn" > /dev/null 2>&1 && l_pkgoutput="y" && echo -e "\n - Package: \"$l_pn\"
   exists on the system\n - remediating configuration if needed"
      done
      # Check configuration (If applicable)
      if [ -n "$l_pkgoutput" ]; then
         # Look for idle-delay to determine profile in use, needed for remaining tests
         l_kfd="/etc/dconf/db/$(grep -Psril '^\h*idle-delay\h*=\h*uint32\h+\d+\b' /etc/dconf/db/*/ |
   awk -F'/' '{split($(NF-1),a,".");print a[1]}').d" #set directory of key file to be locked
         # Look for lock-delay to determine profile in use, needed for remaining tests
         l_kfd2="/etc/dconf/db/$(grep -Psril '^\h*lock-delay\h*=\h*uint32\h+\d+\b' /etc/dconf/db/*/
   | awk -F'/' '{split($(NF-1),a,".");print a[1]}').d" #set directory of key file to be locked
         if [ -d "$l_kfd" ]; then # If key file directory doesn't exist, options can't be locked
            if grep -Prilq '^\h*\/org\/gnome\/desktop\/session\/idle-delay\b' "$l_kfd"; then
               echo " - \"idle-delay\" is locked in \"$(grep -Pril
   '^\h*\/org\/gnome\/desktop\/session\/idle-delay\b' "$l_kfd")\""
            else
               echo "creating entry to lock \"idle-delay\""
               [ ! -d "$l_kfd"/locks ] && echo "creating directory $l_kfd/locks" && mkdir
   "$l_kfd"/locks
               {
                  echo -e '\n# Lock desktop screensaver idle-delay setting'
                  echo '/org/gnome/desktop/session/idle-delay'
               } >> "$l_kfd"/locks/00-screensaver
            fi
         else
            echo -e " - \"idle-delay\" is not set so it can not be locked\n - Please follow
   Recommendation \"Ensure GDM screen locks when the user is idle\" and follow this Recommendation
   again"
         fi
         if [ -d "$l_kfd2" ]; then # If key file directory doesn't exist, options can't be locked
            if grep -Prilq '^\h*\/org\/gnome\/desktop\/screensaver\/lock-delay\b' "$l_kfd2"; then
               echo " - \"lock-delay\" is locked in \"$(grep -Pril
   '^\h*\/org\/gnome\/desktop\/screensaver\/lock-delay\b' "$l_kfd2")\""
            else
               echo "creating entry to lock \"lock-delay\""
               [ ! -d "$l_kfd2"/locks ] && echo "creating directory $l_kfd2/locks" && mkdir
   "$l_kfd2"/locks
               {
                  echo -e '\n# Lock desktop screensaver lock-delay setting'
                  echo '/org/gnome/desktop/screensaver/lock-delay'
               } >> "$l_kfd2"/locks/00-screensaver
            fi
         else
            echo -e " - \"lock-delay\" is not set so it can not be locked\n - Please follow
   Recommendation \"Ensure GDM screen locks when the user is idle\" and follow this Recommendation
   again"
         fi
      else
         echo -e " - GNOME Desktop Manager package is not installed on the system\n  -
   Recommendation is not applicable"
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
   l_pkgoutput="" l_output="" l_output2=""
   l_gpname="local" # Set to desired dconf profile name (defaule is local)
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
      $l_pq "$l_pn" > /dev/null 2>&1 && l_pkgoutput="$l_pkgoutput\n - Package: \"$l_pn\" exists on the system\n - checking configuration"
   done
   echo -e "$l_packageout"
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
         echo -e "\n - dconf database profile exists in: \"$(grep -Pl -- "^\h*system-db:$l_gpname\b" /etc/dconf/profile/*)\""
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
   else
      echo -e "\n - GNOME Desktop Manager package is not installed on the system\n  -Recommendation is not applicable"
   fi
   # update dconf database
   dconf update
}
```

OR
Run the following command to uninstall the GNOME desktop Manager package:

```text
# apt purge gdm3
```

## 1.7.7 Ensure user's session lock is enabled (Automated)

Level: STIG

Configure the Ubuntu operating system to allow a user to lock the current graphical user
interface session.
Note: If the Ubuntu operating system does not have a graphical user interface installed,
this requirement is Not Applicable.
Set the "lock-enabled" setting to allow graphical user interface session locks with the
following command:

```text
# gsettings set org.gnome.desktop.screensaver lock-enabled true
```

## 1.7.8 Ensure GDM disabling automatic mounting of removable media is not overridden (Automated)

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

## 1.7.9 Ensure GDM autorun-never is enabled (Automated)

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
      $l_pq "$l_pn" > /dev/null 2>&1 && l_pkgoutput="$l_pkgoutput\n - Package: \"$l_pn\" exists on the system\n - checking configuration"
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
         echo -e "\n - dconf database profile exists in: \"$(grep -Pl -- "^\h*system-db:$l_gpname\b" /etc/dconf/profile/*)\""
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
      echo -e "\n - GNOME Desktop Manager package is not installed on the system\n  -Recommendation is not applicable"
   fi
   # update dconf database
   dconf update
}
```

## 1.7.10 Ensure GDM autorun-never is not overridden (Automated)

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
         if grep -Prisq '^\h*\/org/gnome\/desktop\/media-handling\/autorun-never\b' "$l_kfd";
then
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

## 1.7.11 Ensure XDCMP is not enabled (Automated)

Level: L1

Edit the file /etc/gdm3/custom.conf and remove the line:

```text
Enable=true
```

## 1.7.12 Ensure Standard Mandatory DoD Notice and Consent Banner displayed via a graphical user logon (Manual)

Level: STIG

Edit the "/etc/gdm3/greeter.dconf-defaults" file.
Set the "banner-message-text" line to contain the appropriate banner message text as
shown below:

```text
banner-message-text='You are accessing a U.S. Government (USG) Information System (IS) that is provided for USG-authorized use only.\n\nBy using this IS (which includes any device attached to this IS), you consent to the following conditions:\n\n-The USG routinely intercepts and monitors communications on this IS for purposes including, but not limited to, penetration testing, COMSEC monitoring, network operations and defense, personnel misconduct (PM), law enforcement (LE), and counterintelligence (CI) investigations.\n\n-At any time, the USG may inspect and seize data stored on this IS.\n\n-Communications using, or data stored on, this IS are not private, are subject to routine monitoring, interception, and search, and may be disclosed or used for any USG-authorized purpose.\n\n-This IS includes security measures (e.g., authentication and access controls) to protect USG interests--not for your personal benefit or privacy.\n\n-Notwithstanding the above, using this IS does not constitute consent to PM, LE or CI investigative searching or monitoring of the content of privileged communications, or work product, related to personal representation or services by attorneys, psychotherapists, or clergy, and their assistants. Such communications and work product are private and confidential. See User Agreement for details.'
```

Update the GDM with the new configuration:

```text
# dconf update
# systemctl restart gdm3
```

## 1.7.13 Ensure the graphical user Ctrl-Alt-Delete key sequence is disabled (Automated)

Level: STIG

Configure the system to disable the Ctrl-Alt-Delete sequence when using a graphical
user interface by creating or editing the /etc/dconf/db/local.d/00-disable-CAD file.
Add the setting to disable the Ctrl-Alt-Delete sequence for the graphical user interface:

```text
[org/gnome/settings-daemon/plugins/media-keys]
logout=''
```

Update the dconf settings:

```text
# dconf update
```

## 1.8.1 Ensure vlock is installed (Automated)

Level: STIG

Install the "vlock" package (if it is not already installed) by running the following
command:

```text
# apt install vlock
```

## 1.8.2 Ensure Endpoint Security for Linux Threat Prevention is installed (Automated)

Level: STIG

The operating system is not compliant with this requirement; however, the severity level
can be mitigated to a CAT III if the ENSLTP module is installed and running.
Configure the Ubuntu operating system to use ENSLTP.
Install the "mfetp" package:

```text
# apt-get install mcafeetp
```

## 2.1.1.1 Ensure a single time synchronization daemon is in use (Automated)

Level: L1

On physical systems, and virtual systems where host based time synchronization is not
available.
Select one of the three time synchronization daemons; chrony (1), systemd-timesyncd
(2), or ntp (3), and following the remediation procedure for the selected daemon.
Note: enabling more than one synchronization daemon could lead to unexpected or
unreliable results:
1.

```text
chrony
```

Run the following command to install chrony:

```text
# apt install chrony
```

Run the following commands to stop and mask the systemd-timesyncd daemon:

```text
# systemctl stop systemd-timesyncd.service
# systemctl --now mask systemd-timesyncd.service
```

Run the following command to remove the ntp package:

```text
# apt purge ntp
```

NOTE:
• Subsection: Configure chrony should be followed
• Subsections: Configure systemd-timesyncd and Configure ntp should be
skipped
2.

```text
systemd-timesyncd
```

Run the following command to remove the chrony package:

```text
# apt purge chrony
```

Run the following command to remove the ntp package:

```text
# apt purge ntp
```

NOTE:
• Subsection: Configure systemd-timesyncd should be followed
• Subsections: Configure chrony and Configure ntp should be skipped
3.

```text
ntp
```

Run the following command to install ntp:

```text
# apt install ntp
```

Run the following commands to stop and mask the systemd-timesyncd daemon:

```text
# systemctl stop systemd-timesyncd.service
# systemctl --now mask systemd-timesyncd.service
```

Run the following command to remove the chrony package:

```text
# apt purge chrony
```

NOTE:
• Subsection: Configure ntp should be followed
• Subsections: Configure chrony and Configure systemd-timesyncd should be
skipped

## 2.1.2.1 Ensure chrony is configured with authorized timeserver (Manual)

Level: L1

Edit /etc/chrony/chrony.conf or a file ending in .sources in /etc/chrony/sources.d/
and add or edit server or pool lines as appropriate according to local site policy:

```text
<[server|pool]> <[remote-server|remote-pool]>
```

Examples:
pool directive:

```text
pool time.nist.gov iburst maxsources 4 #The maxsources option is unique to the pool directive
```

server directive:

```text
server time-a-g.nist.gov iburst
server 132.163.97.3 iburst
server time-d-b.nist.gov iburst
```

Run one of the following commands to load the updated time sources into chronyd
running config:

```text
# systemctl restart chronyd
- OR if sources are in a .sources file -
# chronyc reload sources
```

OR
If another time synchronization service is in use on the system, run the following
command to remove chrony from the system:

```text
# apt purge chrony
```

## 2.1.2.2 Ensure chrony is running as user _chrony (Automated)

Level: L1

Add or edit the user line to /etc/chrony/chrony.conf or a file ending in .conf in
/etc/chrony/conf.d/:

```text
user _chrony
```

OR
If another time synchronization service is in use on the system, run the following
command to remove chrony from the system:

```text
# apt purge chrony
```

## 2.1.2.3 Ensure chrony is enabled and running (Automated)

Level: L1

IF chrony is in use on the system, run the following commands:
Run the following command to unmask chrony.service:

```text
# systemctl unmask chrony.service
```

Run the following command to enable and start chrony.service:

```text
# systemctl --now enable chrony.service
```

OR
If another time synchronization service is in use on the system, run the following
command to remove chrony:

```text
# apt purge chrony
```

## 2.1.3.1 Ensure systemd-timesyncd configured with authorized timeserver (Automated)

Level: L1

Edit /etc/systemd/timesyncd.conf and add the NTP= and/or FallbackNTP= lines to the
[Time] section:
Example:

```text
[Time]
NTP=time.nist.gov # Uses the generic name for NIST's time servers
-AND/OR-
FallbackNTP=time-a-g.nist.gov time-b-g.nist.gov time-c-g.nist.gov # Space separated list of NIST time servers
```

Note: Servers added to these line(s) should follow local site policy. NIST servers are for
example.
Example script:
The following example script will add the example NIST time servers to

```text
/etc/systemd/timesyncd.conf
#!/usr/bin/env bash
{
   l_ntp_ts="time.nist.gov"
   l_ntp_fb="time-a-g.nist.gov time-b-g.nist.gov time-c-g.nist.gov"
   l_conf_file="/etc/systemd/timesyncd.conf"
   if ! grep -Ph '^\h*NTP=\H+' "$l_conf_file"; then
      ! grep -Pqs '^\h*\[Time\]' "$l_conf_file" && echo "[Time]" >> "$l_conf_file"
      echo "NTP=$l_ntp_ts" >> "$l_conf_file"
   fi
   if ! grep -Ph '^\h*FallbackNTP=\H+' "$l_conf_file"; then
      ! grep -Pqs '^\h*\[Time\]' "$l_conf_file" && echo "[Time]" >> "$l_conf_file"
      echo "FallbackNTP=$l_ntp_fb" >> "$l_conf_file"
   fi
}
```

Run the following command to reload the systemd-timesyncd configuration:

```text
# systemctl try-reload-or-restart systemd-timesyncd
```

-OR-
If another time synchronization service is in use on the system, run the following
command to stop and mask systemd-timesyncd:

```text
# systemctl --now mask systemd-timesyncd
```

## 2.1.3.2 Ensure systemd-timesyncd is enabled and running (Manual)

Level: L1

IF systemd-timesyncd is in use on the system, run the following commands:
Run the following command to unmask systemd-timesyncd.service:

```text
# systemctl unmask systemd-timesyncd.service
```

Run the following command to enable and start systemd-timesyncd.service:

```text
# systemctl --now enable systemd-timesyncd.service
```

OR
If another time synchronization service is in use on the system, run the following
command to stop and mask systemd-timesyncd:

```text
# systemctl --now mask systemd-timesyncd.service
```

## 2.1.4.1 Ensure ntp access control is configured (Automated)

Level: L1

Add or edit restrict lines in /etc/ntp.conf to match the following:

```text
restrict -4 default kod nomodify notrap nopeer noquery
restrict -6 default kod nomodify notrap nopeer noquery
```

OR
If another time synchronization service is in use on the system, run the following
command to remove ntp from the system:

```text
# apt purge ntp
```

## 2.1.4.2 Ensure ntp is configured with authorized timeserver (Manual)

Level: L1

Edit /etc/ntp.conf and add or edit server or pool lines as appropriate according to local
site policy:

```text
<[server|pool]> <[remote-server|remote-pool]>
```

Examples:
pool mode:

```text
pool time.nist.gov iburst
```

server mode:

```text
server time-a-g.nist.gov iburst
server 132.163.97.3 iburst
server time-d-b.nist.gov iburst
```

Run the following command to load the updated time sources into ntp running config:

```text
# systemctl restart ntp
```

OR
If another time synchronization service is in use on the system, run the following
command to remove ntp from the system:

```text
# apt purge ntp
```

## 2.1.4.3 Ensure ntp is running as user ntp (Automated)

Level: L1

Add or edit the following line in /usr/lib/ntp/ntp-systemd-wrapper:

```text
RUNASUSER=ntp
```

Run the following command to restart ntp.servocee:

```text
# systemctl restart ntp.service
```

OR
If another time synchronization service is in use on the system, run the following
command to remove ntp from the system:

```text
# apt purge ntp
```

## 2.1.4.4 Ensure ntp is enabled and running (Automated)

Level: L1

IF ntp is in use on the system, run the following commands:
Run the following command to unmask ntp.service:

```text
# systemctl unmask ntp.service
```

Run the following command to enable and start ntp.service:

```text
# systemctl --now enable ntp.service
```

OR
If another time synchronization service is in use on the system, run the following
command to remove ntp:

```text
# apt purge ntp
```

## 2.1.5 Ensure system clocks are synchronize to the authoritative time source when the time difference is greater than one second (Automated)

Level: STIG

Configure chrony to synchronize the internal system clocks to the authoritative source
when the time difference is greater than one second by doing the following:
Edit the "/etc/chrony/chrony.conf" file and add:

```text
makestep 1 -1
```

Restart the chrony service:

```text
# systemctl restart chrony.service
```

## 2.1.6 Ensure system clocks are synchronized with a time server designated for the appropriate DoD network (Automated)

Level: STIG

If the system is not networked, this requirement is Not Applicable.
To configure the system clock to compare the system clock at least every 24 hours to
the authoritative time source, edit the "/etc/chrony/chrony.conf" file. Add or correct the
following lines, by replacing "[source]" in the following line with an authoritative DoD
time source:

```text
server [source] iburst maxpoll = 17
```

If the "chrony" service was running and the value of "maxpoll" or "server" was updated,
the service must be restarted using the following command:

```text
# systemctl restart chrony.service
```

## 2.1.7 Ensure system timezone is set to UTC or GMT (Automated)

Level: STIG

To configure the system time zone to use UTC or GMT, run the following command,
replacing [ZONE] with UTC or GMT:

```text
# timedatectl set-timezone [ZONE]
```

## 2.2.1 Ensure X Window System is not installed (Automated)

Level: L2

Remove the X Windows System packages:

```text
apt purge xserver-xorg*
```

## 2.2.2 Ensure Avahi Server is not installed (Automated)

Level: L1

Run the following commands to remove avahi-daemon:

```text
# systemctl stop avahi-daaemon.service
# systemctl stop avahi-daemon.socket
# apt purge avahi-daemon
```

## 2.2.3 Ensure CUPS is not installed (Automated)

Level: L1 Server , L2 Workstation

Run one of the following commands to remove cups :

```text
# apt purge cups
```

## 2.2.4 Ensure DHCP Server is not installed (Automated)

Level: L1

Run the following command to remove isc-dhcp-server:

```text
# apt purge isc-dhcp-server
```

## 2.2.5 Ensure LDAP server is not installed (Automated)

Level: L1

Run one of the following commands to remove slapd:

```text
# apt purge slapd
```

## 2.2.6 Ensure NFS is not installed (Automated)

Level: L1

Run the following command to remove nfs:

```text
# apt purge nfs-kernel-server
```

## 2.2.7 Ensure DNS Server is not installed (Automated)

Level: L1

Run the following commands to disable DNS server:

```text
# apt purge bind9
```

## 2.2.8 Ensure FTP Server is not installed (Automated)

Level: L1

Run the following command to remove vsftpd:

```text
# apt purge vsftpd
```

## 2.2.9 Ensure HTTP server is not installed (Automated)

Level: L1

Run the following command to remove apache2:

```text
# apt purge apache2
```

## 2.2.10 Ensure IMAP and POP3 server are not installed (Automated)

Level: L1

Run one of the following commands to remove dovecot-imapd and dovecot-pop3d:

```text
# apt purge dovecot-imapd dovecot-pop3d
```

## 2.2.11 Ensure Samba is not installed (Automated)

Level: L1

Run the following command to remove samba:

```text
# apt purge samba
```

## 2.2.12 Ensure HTTP Proxy Server is not installed (Automated)

Level: L1

Run the following command to remove squid:

```text
# apt purge squid
```

## 2.2.13 Ensure SNMP Server is not installed (Automated)

Level: L1

Run the following command to remove snmpd:

```text
# apt purge snmpd
```

## 2.2.14 Ensure NIS Server is not installed (Automated)

Level: L1

Run the following command to remove nis:

```text
# apt purge nis
```

## 2.2.15 Ensure dnsmasq is not installed (Automated)

Level: L1

Run the following command to remove dnsmasq:

```text
# apt purge dnsmasq
```

## 2.2.16 Ensure mail transfer agent is configured for local-only mode (Automated)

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

## 2.2.17 Ensure telnetd is not installed (Automated)

Level: STIG

Remove the telnet package from the Ubuntu operating system by running the following
command:

```text
# apt-get remove telnetd
```

## 2.2.18 Ensure rsync service is either not installed or is masked (Automated)

Level: L1

Run the following command to remove rsync:

```text
# apt purge rsync
```

-- OR --
Run the following commands to stop and mask rsync:

```text
# systemctl stop rsync
# systemctl mask rsync
```

## 2.2.19 Ensure rsh-server is not installed (Automated)

Level: STIG

Configure the Ubuntu operating system to disable non-essential capabilities by
removing the rsh-server package from the system with the following command:

```text
# apt-get remove rsh-server
```

## 2.3.1 Ensure NIS Client is not installed (Automated)

Level: L1

Uninstall nis:

```text
# apt purge nis
```

## 2.3.2 Ensure rsh client is not installed (Automated)

Level: L1

Uninstall rsh:

```text
# apt purge rsh-client
```

## 2.3.3 Ensure talk client is not installed (Automated)

Level: L1

Uninstall talk:

```text
# apt purge talk
```

## 2.3.4 Ensure telnet client is not installed (Automated)

Level: L1

Uninstall telnet:

```text
# apt purge telnet
```

## 2.3.5 Ensure LDAP client is not installed (Automated)

Level: L1

Uninstall ldap-utils:

```text
# apt purge ldap-utils
```

## 2.3.6 Ensure RPC is not installed (Automated)

Level: L1

Run the following command to remove rpcbind:

```text
# apt purge rpcbind
```

## 2.4 Ensure nonessential services are removed or masked (Manual)

Level: L1

Run the following command to remove the package containing the service:

```text
# apt purge <package_name>
```

OR If required packages have a dependency:
Run the following commands to stop and mask the service:

```text
# systemctl stop <service_name>.socket
# systemctl stop <service_name>.service
# systemctl mask <service_name>.socket
# systemctl mask <service_name>.service
```

## 3.1.1 Ensure IPv6 status is identified (Manual)

Level: L1

Enable or disable IPv6 in accordance with system requirements and local site policy

## 3.1.2 Ensure wireless interfaces are disabled (Automated)

Level: L1 Server , STIG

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
# apt purge bluez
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
If the module is available in the running kernel:
• Create a file with install dccp /bin/false in the /etc/modprobe.d/ directory
• Create a file with blacklist dccp in the /etc/modprobe.d/ directory
• Unload dccp from the kernel
If available in ANY installed kernel:
• Create a file with blacklist dccp in the /etc/modprobe.d/ directory
If the kernel module is not available on the system or pre-compiled into the kernel:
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

## 3.2.2 Ensure sctp kernel module is not available (Automated)

Level: L2

Run the following script to disable the sctp module:
If the module is available in the running kernel:
• Create a file with install sctp /bin/false in the /etc/modprobe.d/ directory
• Create a file with blacklist sctp in the /etc/modprobe.d/ directory
• Unload sctp from the kernel
If available in ANY installed kernel:
• Create a file with blacklist sctp in the /etc/modprobe.d/ directory
If the kernel module is not available on the system or pre-compiled into the kernel:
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

## 3.2.3 Ensure rds kernel module is not available (Automated)

Level: L2

Run the following script to disable the rds module:
If the module is available in the running kernel:
• Create a file with install rds /bin/false in the /etc/modprobe.d/ directory
• Create a file with blacklist rds in the /etc/modprobe.d/ directory
• Unload rds from the kernel
If available in ANY installed kernel:
• Create a file with blacklist rds in the /etc/modprobe.d/ directory
If the kernel module is not available on the system or pre-compiled into the kernel:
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

## 3.2.4 Ensure tipc kernel module is not available (Automated)

Level: L2

Run the following script to disable the tipc module:
If the module is available in the running kernel:
• Create a file with install tipc /bin/false in the /etc/modprobe.d/ directory
• Create a file with blacklist tipc in the /etc/modprobe.d/ directory
• Unload tipc from the kernel
If available in ANY installed kernel:
• Create a file with blacklist tipc in the /etc/modprobe.d/ directory
If the kernel module is not available on the system or pre-compiled into the kernel:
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

## 3.3.1 Ensure ip forwarding is disabled (Automated)

Level: L1

Set the following parameter in /etc/sysctl.conf or a file in /etc/sysctl.d/ ending in
.conf:
•

```text
net.ipv4.ip_forward = 0
```

Example:

```text
# printf "
net.ipv4.ip_forward = 0
" >> /etc/sysctl.d/60-netipv4_sysctl.conf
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
•

```text
net.ipv6.conf.all.forwarding = 0
```

Example:

```text
# printf "
net.ipv6.conf.all.forwarding = 0
" >> /etc/sysctl.d/60-netipv6_sysctl.conf
```

Run the following command to set the active kernel parameters:

```text
# {
   sysctl -w net.ipv6.conf.all.forwarding=0
   sysctl -w net.ipv6.route.flush=1
}
```

Note: If these settings appear in a conically later file, or later in the same file, these
settings will be overwritten

## 3.3.2 Ensure packet redirect sending is disabled (Automated)

Level: L1

Set the following parameters in /etc/sysctl.conf or a file in /etc/sysctl.d/ ending in
.conf:
•

```text
net.ipv4.conf.all.send_redirects = 0
```

•

```text
net.ipv4.conf.default.send_redirects = 0
```

Example:

```text
# printf "
net.ipv4.conf.all.send_redirects = 0
net.ipv4.conf.default.send_redirects = 0
" >> /etc/sysctl.d/60-netipv4_sysctl.conf
```

Run the following command to set the active kernel parameters:

```text
# {
   sysctl -w net.ipv4.conf.all.send_redirects=0
   sysctl -w net.ipv4.conf.default.send_redirects=0
   sysctl -w net.ipv4.route.flush=1
}
```

Note: If these settings appear in a conically later file, or later in the same file, these
settings will be overwritten

## 3.3.3 Ensure bogus icmp responses are ignored (Automated)

Level: L1

Set the following parameter in /etc/sysctl.conf or a file in /etc/sysctl.d/ ending in
.conf:
•

```text
net.ipv4.icmp_ignore_bogus_error_responses = 1
```

Example:

```text
# printf "
net.ipv4.icmp_ignore_bogus_error_responses = 1
" >> /etc/sysctl.d/60-netipv4_sysctl.conf
```

Run the following command to set the active kernel parameters:

```text
# {
   sysctl -w net.ipv4.icmp_ignore_bogus_error_responses=1
   sysctl -w net.ipv4.route.flush=1
}
```

Note: If these settings appear in a conically later file, or later in the same file, these
settings will be overwritten

## 3.3.4 Ensure broadcast icmp requests are ignored (Automated)

Level: L1

Set the following parameter in /etc/sysctl.conf or a file in /etc/sysctl.d/ ending in
.conf:
•

```text
net.ipv4.icmp_echo_ignore_broadcasts = 1
```

Example:

```text
# printf "
net.ipv4.icmp_echo_ignore_broadcasts = 1
" >> /etc/sysctl.d/60-netipv4_sysctl.conf
```

Run the following command to set the active kernel parameters:

```text
# {
   sysctl -w net.ipv4.icmp_echo_ignore_broadcasts=1
   sysctl -w net.ipv4.route.flush=1
}
```

Note: If these settings appear in a conically later file, or later in the same file, these
settings will be overwritten

## 3.3.5 Ensure icmp redirects are not accepted (Automated)

Level: L1

Set the following parameters in /etc/sysctl.conf or a file in /etc/sysctl.d/ ending in
.conf:
•

```text
net.ipv4.conf.all.accept_redirects = 0
```

•

```text
net.ipv4.conf.default.accept_redirects = 0
```

Example:

```text
# printf "
net.ipv4.conf.all.accept_redirects = 0 net.ipv4.conf.default.accept_redirects = 0
" >> /etc/sysctl.d/60-netipv4_sysctl.conf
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
•

```text
net.ipv6.conf.all.accept_redirects = 0
```

•

```text
net.ipv6.conf.default.accept_redirects = 0
```

Example:

```text
# printf "
net.ipv6.conf.all.accept_redirects = 0 net.ipv6.conf.default.accept_redirects = 0
" >> /etc/sysctl.d/60-netipv6_sysctl.conf
```

Run the following command to set the active kernel parameters:

```text
# {
   sysctl -w net.ipv6.conf.all.accept_redirects=0
   sysctl -w net.ipv6.conf.default.accept_redirects=0
   sysctl -w net.ipv6.route.flush=1
}
```

Note: If these settings appear in a conically later file, or later in the same file, these
settings will be overwritten

## 3.3.6 Ensure secure icmp redirects are not accepted (Automated)

Level: L1

Set the following parameters in /etc/sysctl.conf or a file in /etc/sysctl.d/ ending in
.conf:
•

```text
net.ipv4.conf.all.secure_redirects = 0
```

•

```text
net.ipv4.conf.default.secure_redirects = 0
```

Example:

```text
# printf "
net.ipv4.conf.all.secure_redirects = 0 net.ipv4.conf.default.secure_redirects = 0
" >> /etc/sysctl.d/60-netipv4_sysctl.conf
```

Run the following commands to set the active kernel parameters:

```text
# {
   sysctl -w net.ipv4.conf.all.secure_redirects=0
   sysctl -w net.ipv4.conf.default.secure_redirects=0
   sysctl -w net.ipv4.route.flush=1
}
```

Note: If these settings appear in a conically later file, or later in the same file, these
settings will be overwritten

## 3.3.7 Ensure reverse path filtering is enabled (Automated)

Level: L1

Set the following parameters in /etc/sysctl.conf or a file in /etc/sysctl.d/ ending in
.conf:
•

```text
net.ipv4.conf.all.rp_filter = 1
```

•

```text
net.ipv4.conf.default.rp_filter = 1
```

Example:

```text
# printf "
net.ipv4.conf.all.rp_filter = 1
net.ipv4.conf.default.rp_filter = 1
" >> /etc/sysctl.d/60-netipv4_sysctl.conf
```

Run the following commands to set the active kernel parameters:

```text
# {
   sysctl -w net.ipv4.conf.all.rp_filter=1
   sysctl -w net.ipv4.conf.default.rp_filter=1
   sysctl -w net.ipv4.route.flush=1
}
```

Note: If these settings appear in a conically later file, or later in the same file, these
settings will be overwritten

## 3.3.8 Ensure tcp syn Cookies is enabled (Automated)

Level: L1 Server , L1 Workstation , STIG

Set the following parameter in /etc/sysctl.conf or a file in /etc/sysctl.d/ ending in
.conf:
•

```text
net.ipv4.tcp_syncookies = 1
```

Example:

```text
# printf '\n%s' "net.ipv4.tcp_syncookies = 1" >> /etc/sysctl.d/60-netipv4_sysctl.conf
```

Run the following command to set the active kernel parameters:

```text
# {
   sysctl -w net.ipv4.ip_forward=0
   sysctl -w net.ipv4.route.flush=1
}
```

Note: If these settings appear in a conically later file, or later in the same file, these
settings will be overwritten

## 3.3.9 Ensure source routed packets are not accepted (Automated)

Level: L1

Set the following parameters in /etc/sysctl.conf or a file in /etc/sysctl.d/ ending in
.conf:
•

```text
net.ipv4.conf.all.accept_source_route = 0
```

•

```text
net.ipv4.conf.default.accept_source_route = 0
```

Example:

```text
# printf "
net.ipv4.conf.all.accept_source_route = 0 net.ipv4.conf.default.accept_source_route = 0
" >> /etc/sysctl.d/60-netipv4_sysctl.conf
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
•

```text
net.ipv6.conf.all.accept_source_route = 0
```

•

```text
net.ipv6.conf.default.accept_source_route = 0
```

Example:

```text
# printf "
net.ipv6.conf.all.accept_source_route = 0 net.ipv6.conf.default.accept_source_route = 0
" >> /etc/sysctl.d/60-netipv6_sysctl.conf
```

Run the following command to set the active kernel parameters:

```text
# {
   sysctl -w net.ipv6.conf.all.accept_source_route=0
   sysctl -w net.ipv6.conf.default.accept_source_route=0
   sysctl -w net.ipv6.route.flush=1
}
```

Note: If these settings appear in a conically later file, or later in the same file, these
settings will be overwritten

## 3.3.10 Ensure suspicious packets are logged (Automated)

Level: L1

Set the following parameters in /etc/sysctl.conf or a file in /etc/sysctl.d/ ending in
.conf:
•

```text
net.ipv4.conf.all.log_martians = 1
```

•

```text
net.ipv4.conf.default.log_martians = 1
```

Example:

```text
# printf "
net.ipv4.conf.all.log_martians = 1
net.ipv4.conf.default.log_martians = 1
" >> /etc/sysctl.d/60-netipv4_sysctl.conf
```

Run the following command to set the active kernel parameters:

```text
# {
   sysctl -w net.ipv4.conf.all.log_martians=1
   sysctl -w net.ipv4.conf.default.log_martians=1
   sysctl -w net.ipv4.route.flush=1
}
```

Note: If these settings appear in a conically later file, or later in the same file, these
settings will be overwritten

## 3.3.11 Ensure ipv6 router advertisements are not accepted (Automated)

Level: L1

-IF- IPv6 is enabled on the system:
Set the following parameters in /etc/sysctl.conf or a file in /etc/sysctl.d/ ending in
.conf:
•

```text
net.ipv6.conf.all.accept_ra = 0
```

•

```text
net.ipv6.conf.default.accept_ra = 0
```

Example:

```text
# printf "
net.ipv6.conf.all.accept_ra = 0
net.ipv6.conf.default.accept_ra = 0
" >> /etc/sysctl.d/60-netipv6_sysctl.conf
```

Run the following command to set the active kernel parameters:

```text
# {
   sysctl -w net.ipv6.conf.all.accept_ra=0
   sysctl -w net.ipv6.conf.default.accept_ra=0
   sysctl -w net.ipv6.route.flush=1
}
```

Note: If these settings appear in a conically later file, or later in the same file, these
settings will be overwritten

## 3.4.1.1 Ensure ufw is installed (Automated)

Level: L1 Server , L1 Workstation , STIG

Run the following command to install Uncomplicated Firewall (UFW):

```text
apt install ufw
```

## 3.4.1.2 Ensure iptables-persistent is not installed with ufw (Automated)

Level: L1

Run the following command to remove the iptables-persistent package:

```text
# apt purge iptables-persistent
```

## 3.4.1.3 Ensure ufw service is enabled (Automated)

Level: L1 Server , L1 Workstation , STIG

Run the following command to enable ufw:

```text
# ufw enable
```

## 3.4.1.4 Ensure ufw loopback traffic is configured (Automated)

Level: L1

Run the following commands to implement the loopback rules:

```text
# ufw allow in on lo
# ufw allow out on lo
# ufw deny in from 127.0.0.0/8
# ufw deny in from ::1
```

## 3.4.1.5 Ensure ufw outbound connections are configured (Manual)

Level: L1

Configure ufw in accordance with site policy. The following commands will implement a
policy to allow all outbound connections on all interfaces:

```text
# ufw allow out on all
```

## 3.4.1.6 Ensure ufw firewall rules exist for all open ports (Automated)

Level: L1

For each port identified in the audit which does not have a firewall rule, evaluate the
service listening on the port and add a rule for accepting or denying inbound
connections in accordance with local site policy:
Examples:

```text
# ufw allow in <port>/<tcp or udp protocol>
# ufw deny in <port>/<tcp or udp protocol>
```

Note: Examples create rules for from any, to any. More specific rules should be
concentered when allowing inbound traffic e.g only traffic from this network.
Example to allow traffic on port 443 using the tcp protocol from the 192.168.1.0 network:

```text
ufw allow from 192.168.1.0/24 to any proto tcp port 443
```

## 3.4.1.7 Ensure ufw default deny firewall policy (Automated)

Level: L1

Run the following commands to implement a default deny policy:

```text
# ufw default deny incoming
# ufw default deny outgoing
# ufw default deny routed
```

## 3.4.1.8 Ensure UFW rate-limits impacted network interfaces (Manual)

Level: STIG

Configure the application firewall to protect against or limit the effects of DoS attacks by
ensuring the Ubuntu operating system is implementing rate-limiting measures on
impacted network interfaces.
Check all the services listening to the ports with the following command:

```text
# ss -l46ut
Netid State Recv-Q Send-Q Local Address:Port Peer Address:Port Process
tcp LISTEN 0 128 [::]:ssh [::]:*
```

For each service with a port listening to connections, run the following command,
replacing "[service]" with the service that needs to be rate limited.

```text
# ufw limit [service]
```

Rate-limiting can also be done on an interface. An example of adding a rate-limit on the
eth0 interface follows:

```text
# ufw limit in on eth0
```

## 3.4.2.1 Ensure nftables is installed (Automated)

Level: L1

Run the following command to install nftables:

```text
# apt install nftables
```

## 3.4.2.2 Ensure ufw is uninstalled or disabled with nftables (Automated)

Level: L1

Run one of the following to either remove ufw or disable ufw and mask ufw.service:
Run the following command to remove ufw:

```text
# apt purge ufw
```

-OR-
Run the following commands to disable ufw and mask ufw.service:

```text
# ufw disable
# systemctl stop ufw.service
# systemctl mask ufw.service
```

Note: ufw disable needs to be run before systemctl mask ufw.service in order to
correctly disable UFW

## 3.4.2.3 Ensure iptables are flushed with nftables (Manual)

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

## 3.4.2.4 Ensure a nftables table exists (Automated)

Level: L1

Run the following command to create a table in nftables

```text
# nft create table inet <table name>
```

Example:

```text
# nft create table inet filter
```

## 3.4.2.5 Ensure nftables base chains exist (Automated)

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

## 3.4.2.6 Ensure nftables loopback traffic is configured (Automated)

Level: L1

Run the following commands to implement the loopback rules:

```text
# nft add rule inet filter input iif lo accept
# nft create rule inet filter input ip saddr 127.0.0.0/8 counter drop
```

-IF- IPv6 is enabled on the system:
Run the following command to implement the IPv6 loopback rule:

```text
# nft add rule inet filter input ip6 saddr ::1 counter drop
```

## 3.4.2.7 Ensure nftables outbound and established connections are configured (Manual)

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

## 3.4.2.8 Ensure nftables default deny firewall policy (Automated)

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

## 3.4.2.9 Ensure nftables service is enabled (Automated)

Level: L1

Run the following command to enable the nftables service:

```text
# systemctl enable nftables
```

## 3.4.2.10 Ensure nftables rules are permanent (Automated)

Level: L1

Edit the /etc/nftables.conf file and un-comment or add a line with include \<Absolute
path to nftables rules file\> for each nftables file you want included in the nftables
ruleset on boot
Example:

```text
# vi /etc/nftables.conf
```

Add the line:

```text
include "/etc/nftables.rules"
```

## 3.4.3.1.1 Ensure iptables packages are installed (Automated)

Level: L1

Run the following command to install iptables and iptables-persistent

```text
# apt install iptables iptables-persistent
```

## 3.4.3.1.2 Ensure nftables is not installed with iptables (Automated)

Level: L1

Run the following command to remove nftables:

```text
# apt purge nftables
```

## 3.4.3.1.3 Ensure ufw is uninstalled or disabled with iptables (Automated)

Level: L1

Run one of the following commands to either remove ufw or stop and mask ufw
Run the following command to remove ufw:

```text
# apt purge ufw
```

-OR-
Run the following commands to disable ufw:

```text
# ufw disable
# systemctl stop ufw
# systemctl mask ufw
```

Note: ufw disable needs to be run before systemctl mask ufw in order to correctly
disable UFW

## 3.4.3.2.1 Ensure iptables default deny firewall policy (Automated)

Level: L1

Run the following commands to implement a default DROP policy:

```text
# iptables -P INPUT DROP
# iptables -P OUTPUT DROP
# iptables -P FORWARD DROP
```

## 3.4.3.2.2 Ensure iptables loopback traffic is configured (Automated)

Level: L1

Run the following commands to implement the loopback rules:

```text
# iptables -A INPUT -i lo -j ACCEPT
# iptables -A OUTPUT -o lo -j ACCEPT
# iptables -A INPUT -s 127.0.0.0/8 -j DROP
```

## 3.4.3.2.3 Ensure iptables outbound and established connections are configured (Manual)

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

## 3.4.3.2.4 Ensure iptables firewall rules exist for all open ports (Automated)

Level: L1

For each port identified in the audit which does not have a firewall rule establish a
proper rule for accepting inbound connections:

```text
# iptables -A INPUT -p <protocol> --dport <port> -m state --state NEW -j ACCEPT
```

## 3.4.3.3.1 Ensure ip6tables default deny firewall policy (Automated)

Level: L1

IF IPv6 is enabled on your system:
Run the following commands to implement a default DROP policy:

```text
# ip6tables -P INPUT DROP
# ip6tables -P OUTPUT DROP
# ip6tables -P FORWARD DROP
```

## 3.4.3.3.2 Ensure ip6tables loopback traffic is configured (Automated)

Level: L1

Run the following commands to implement the loopback rules:

```text
# ip6tables -A INPUT -i lo -j ACCEPT
# ip6tables -A OUTPUT -o lo -j ACCEPT
# ip6tables -A INPUT -s ::1 -j DROP
```

## 3.4.3.3.3 Ensure ip6tables outbound and established connections are configured (Manual)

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

## 3.4.3.3.4 Ensure ip6tables firewall rules exist for all open ports (Automated)

Level: L1

For each port identified in the audit which does not have a firewall rule establish a
proper rule for accepting inbound connections:

```text
# ip6tables -A INPUT -p <protocol> --dport <port> -m state --state NEW -j ACCEPT
```

## 4.1.1.1 Ensure cron daemon is enabled and active (Automated)

Level: L1

Run the following commands to unmask, enable, and start cron:

```text
# systemctl unmask cron
# systemctl --now enable cron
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
• Change group owner to group crontab
• Change mode to 640 or more restrictive

```text
# [ ! -e "/etc/cron.allow" ] && touch /etc/cron.allow
# chown root:crontab /etc/cron.allow
# chmod u-x,g-wx,o-rwx /etc/cron.allow
```

Run the following commands to:
-IF- /etc/cron.deny exists:
• Change owner or user root
• Change group owner to group crontab
• Change mode to 640 or more restrictive

```text
# [ -e "/etc/cron.deny" ] && chown root:crontab /etc/cron.deny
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
   [ -e "/etc/at.deny" ] && chown root:"$l_group" /etc/cron.deny
   [ -e "/etc/at.deny" ] && chmod u-x,g-wx,o-rwx /etc/cron.deny
}
```

## 4.2.1 Ensure SSH is installed and active (Automated)

Level: STIG

Install the "ssh" meta-package on the system with the following command:

```text
# apt install ssh
```

Enable the "ssh" service to start automatically on reboot with the following command:

```text
# systemctl enable sshd.service
```

ensure the "ssh" service is running

```text
# systemctl start sshd.service
```

## 4.2.2 Ensure permissions on /etc/ssh/sshd_config are configured (Automated)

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

## 4.2.3 Ensure permissions on SSH private host key files are configured (Automated)

Level: L1

Run the following script to set mode, ownership, and group on the private SSH host key
files:

```text
#!/usr/bin/env bash
{
   l_output="" l_output2=""
   l_skgn="ssh_keys" # Group designated to own openSSH keys
   l_skgid="$(awk -F: '($1 == "'"$l_skgn"'"){print $3}' /etc/group)" # Get gid of group
   if [ -n "$l_skgid" ]; then
      l_agroup="(root|$l_skgn)" && l_sgroup="$l_skgn" && l_mfix="u-x,g-wx,o-rwx"
   else
      l_agroup="root" && l_sgroup="root" && l_mfix="u-x,go-rwx"
   fi
   unset a_skarr && a_skarr=() # Clear and initialize array
   while IFS= read -r -d $'\0' l_file; do # Loop to populate array
      if grep -Pq ':\h+OpenSSH\h+private\h+key\b' <<< "$(file "$l_file")"; then
         a_skarr+=("$(stat -Lc '%n^%#a^%U^%G^%g' "$l_file")")
      fi
   done < <(find -L /etc/ssh -xdev -type f -print0)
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
   unset a_skarr
   if [ -z "$l_output2" ]; then
      echo -e "\n- No access changes required\n"
   else
      echo -e "\n- Remediation results:\n$l_output2\n"
   fi
}
```

## 4.2.4 Ensure permissions on SSH public host key files are configured (Automated)

Level: L1

Run the following script to set mode, ownership, and group on the public SSH host key
files:

```text
#!/usr/bin/env bash
{
   l_pmask="0133"
   l_maxperm="$( printf '%o' $(( 0777 & ~$l_pmask )) )"
   awk '{print}' <<< "$(find -L /etc/ssh -xdev -type f -exec stat -Lc "%n %#a %U %G" {} +)" | (while read -r  l_file l_mode l_owner l_group; do
      if file "$l_file" | grep -Pq ':\h+OpenSSH\h+(\H+\h+)?public\h+key\b';
then
         echo -e " - Checking private key file: \"$l_file\""
         if [ $(( $l_mode & $l_pmask )) -gt 0 ]; then
            echo -e " - File: \"$l_file\" is mode \"$l_mode\" changing to mode: \"$l_maxperm\""
            chmod u-x,go-wx "$l_file"
         fi
         if [ "$l_owner" != "root" ]; then
            echo -e " - File: \"$l_file\" is owned by: \"$l_owner\" changing owner to \"root\""
            chown root "$l_file"
         fi
         if [ "$l_group" != "root" ]; then
            echo -e " - File: \"$l_file\" is owned by group \"$l_group\" changing to group \"root\""
            chgrp "root" "$l_file"
         fi
      fi
   done
   )
}
```

## 4.2.5 Ensure SSH access is limited (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set one or more of the parameter above any
Include entries as follows:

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

Note: First occurrence of a option takes precedence, Match set statements
withstanding. If Include locations are enabled, used, and order of precedence is
understood in your environment, the entry may be created in a file in Include location. If
the Include location is not the default, /etc/ssh/sshd_config.d/*.conf, the audit will
need to be modified to account for the Include location used.

## 4.2.6 Ensure SSH LogLevel is appropriate (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter above any Include entries as
follows:

```text
LogLevel VERBOSE
```

OR

```text
LogLevel INFO
```

Note: First occurrence of a option takes precedence, Match set statements
withstanding. If Include locations are enabled, used, and order of precedence is
understood in your environment, the entry may be created in a file in Include location.

## 4.2.7 Ensure SSH PAM is enabled (Automated)

Level: L1 Server , L1 Workstation , STIG

Edit the /etc/ssh/sshd_config file to set the parameter above any Include entries as
follows:

```text
UsePAM yes
```

Note: First occurrence of a option takes precedence. If Include locations are enabled,
used, and order of precedence is understood in your environment, the entry may be
created in a file in Include location.

## 4.2.8 Ensure SSH root login is disabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter above any Include entries as
follows:

```text
PermitRootLogin no
```

Note: First occurrence of a option takes precedence, Match set statements
withstanding. If Include locations are enabled, used, and order of precedence is
understood in your environment, the entry may be created in a file in Include location.

## 4.2.9 Ensure SSH HostbasedAuthentication is disabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter above any Include entries as
follows:

```text
HostbasedAuthentication no
```

Note: First occurrence of a option takes precedence, Match set statements
withstanding. If Include locations are enabled, used, and order of precedence is
understood in your environment, the entry may be created in a file in Include location.

## 4.2.10 Ensure SSH PermitEmptyPasswords is disabled (Automated)

Level: L1 Server , L1 Workstation , STIG

Edit the /etc/ssh/sshd_config file to set the parameter above any Include entries as
follows:

```text
PermitEmptyPasswords no
```

Note: First occurrence of a option takes precedence, Match set statements
withstanding. If Include locations are enabled, used, and order of precedence is
understood in your environment, the entry may be created in a file in Include location.

## 4.2.11 Ensure SSH PermitUserEnvironment is disabled (Automated)

Level: L1 Server , L1 Workstation , STIG

Edit the /etc/ssh/sshd_config file to set the parameter above any Include entries as
follows:

```text
PermitUserEnvironment no
```

Note: First occurrence of a option takes precedence. If Include locations are enabled,
used, and order of precedence is understood in your environment, the entry may be
created in a file in Include location.

## 4.2.12 Ensure SSH IgnoreRhosts is enabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter above any Include entries as
follows:

```text
IgnoreRhosts yes
```

Note: First occurrence of a option takes precedence, Match set statements
withstanding. If Include locations are enabled, used, and order of precedence is
understood in your environment, the entry may be created in a file in Include location.

## 4.2.13 Ensure SSH X11 forwarding is disabled (Automated)

Level: L1 Workstation , L2 Server , STIG

Edit the /etc/ssh/sshd_config file to set the parameter above any Include entries as
follows:

```text
X11Forwarding no
```

Note: First occurrence of a option takes precedence, Match set statements
withstanding. If Include locations are enabled, used, and order of precedence is
understood in your environment, the entry may be created in a file in Include location.

## 4.2.14 Ensure only strong Ciphers are used (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file add/modify the Ciphers line to contain a comma
separated list of the site approved ciphers above any Include entries:
Example:

```text
Ciphers chacha20-poly1305@openssh.com,aes256-gcm@openssh.com,aes128-gcm@openssh.com,aes256-ctr,aes192-ctr,aes128-ctr
```

Note: First occurrence of a option takes precedence. If Include locations are enabled,
used, and order of precedence is understood in your environment, the entry may be
created in a file in Include location.

## 4.2.15 Ensure only strong MAC algorithms are used (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file and add/modify the MACs line to contain a comma
separated list of the site approved MACs above any Include entries:
Example:

```text
MACs hmac-sha2-512-etm@openssh.com,hmac-sha2-256-etm@openssh.com,hmac-sha2-512,hmac-sha2-256,umac-128-etm@openssh.com,umac-128@openssh.com
```

Note: First occurrence of a option takes precedence. If Include locations are enabled,
used, and order of precedence is understood in your environment, the entry may be
created in a file in Include location.

## 4.2.16 Ensure only strong Key Exchange algorithms are used (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file add/modify the KexAlgorithms line to contain a comma
separated list of the site approved key exchange algorithms above any Include entries:
Example:

```text
KexAlgorithms curve25519-sha256,curve25519-sha256@libssh.org,diffie-hellman-group14-sha256,diffie-hellman-group16-sha512,diffie-hellman-group18-sha512,ecdh-sha2-nistp521,ecdh-sha2-nistp384,ecdh-sha2-nistp256,diffie-hellman-group-exchange-sha256
```

Note: First occurrence of a option takes precedence. If Include locations are enabled,
used, and order of precedence is understood in your environment, the entry may be
created in a file in Include location.

## 4.2.17 Ensure SSH AllowTcpForwarding is disabled (Automated)

Level: L2

Edit the /etc/ssh/sshd_config file to set the parameter above any Include entries as
follows:

```text
AllowTcpForwarding no
```

Note: First occurrence of a option takes precedence, Match set statements
withstanding. If Include locations are enabled, used, and order of precedence is
understood in your environment, the entry may be created in a file in Include location.

## 4.2.18 Ensure SSH warning banner is configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter above any Include entries as
follows:

```text
Banner /etc/issue.net
```

Note: First occurrence of a option takes precedence, Match set statements
withstanding. If Include locations are enabled, used, and order of precedence is
understood in your environment, the entry may be created in a file in Include location.

## 4.2.19 Ensure SSH MaxAuthTries is set to 4 or less (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter above any Include entries as
follows:

```text
MaxAuthTries 4
```

Note: First occurrence of a option takes precedence, Match set statements
withstanding. If Include locations are enabled, used, and order of precedence is
understood in your environment, the entry may be created in a file in Include location.

## 4.2.20 Ensure SSH MaxStartups is configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter above any Include entries as
follows:

```text
MaxStartups 10:30:60
```

Note: First occurrence of a option takes precedence. If Include locations are enabled,
used, and order of precedence is understood in your environment, the entry may be
created in a file in Include location.

## 4.2.21 Ensure SSH LoginGraceTime is set to one minute or less (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter above any Include entries as
follows:

```text
LoginGraceTime 60
```

Note: First occurrence of a option takes precedence, Match set statements
withstanding. If Include locations are enabled, used, and order of precedence is
understood in your environment, the entry may be created in a file in Include location.

## 4.2.22 Ensure SSH MaxSessions is set to 10 or less (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter above any Include entries as
follows:

```text
MaxSessions 10
```

Note: First occurrence of a option takes precedence, Match set statements
withstanding. If Include locations are enabled, used, and order of precedence is
understood in your environment, the entry may be created in a file in Include location.

## 4.2.23 Ensure SSH Idle Timeout Interval is configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameters above any Include entries
according to site policy.
Example:

```text
ClientAliveInterval 15
ClientAliveCountMax 3
```

Note: First occurrence of a option takes precedence, Match set statements
withstanding. If Include locations are enabled, used, and order of precedence is
understood in your environment, the entry may be created in a file in Include location.

## 4.2.24 Ensure network connections associated with SSH traffic are terminated after a period of inactivity (Automated)

Level: STIG

Configure the Ubuntu operating system to automatically terminate inactive SSH
sessions after a period of inactivity.
Modify or append the following line in the "/etc/ssh/sshd_config" file, replacing "[Count]"
with a value of 1:

```text
ClientAliveCountMax 1
```

Restart the SSH daemon for the changes to take effect:

```text
# systemctl restart sshd.service
```

## 4.2.25 Ensure network connections associated with SSH traffic are terminated at the end of the session or 10 minutes of inactivity (Automated)

Level: STIG

Configure the Ubuntu operating system to automatically terminate all network
connections associated with SSH traffic at the end of a session or after a 10-minute
period of inactivity.
Modify or append the following line in the "/etc/ssh/sshd_config" file replacing "[Interval]"
with a value of "600" or less:

```text
ClientAliveInterval 600
```

Restart the SSH daemon for the changes to take effect:

```text
# systemctl restart sshd.service
```

## 4.2.26 Ensure Standard Mandatory DoD Notice and Consent Banner displayed before granting any local or remote connection to the system (Manual)

Level: STIG

Set the parameter Banner in "/etc/ssh/sshd_config" to point to the "/etc/issue.net" file:

```text
# sed -i '/^Banner/d' /etc/ssh/sshd_config
# sed -i '$aBanner /etc/issue.net' /etc/ssh/sshd_config
```

Either create the file containing the banner or replace the text in the file with the
Standard Mandatory DoD Notice and Consent Banner. The DoD required text is:

```text
"You are accessing a U.S. Government (USG) Information System (IS) that is provided for USG-authorized use only.
By using this IS (which includes any device attached to this IS), you consent to the following conditions:
-The USG routinely intercepts and monitors communications on this IS for purposes including, but not limited to, penetration testing, COMSEC monitoring, network operations and defense, personnel misconduct (PM), law enforcement (LE), and counterintelligence (CI) investigations.
-At any time, the USG may inspect and seize data stored on this IS. -Communications using, or data stored on, this IS are not private, are subject to routine monitoring, interception, and search, and may be disclosed or used for any USG-authorized purpose.
-This IS includes security measures (e.g., authentication and access controls) to protect USG interests--not for your personal benefit or privacy. -Notwithstanding the above, using this IS does not constitute consent to PM, LE or CI investigative searching or monitoring of the content of privileged communications, or work product, related to personal representation or services by attorneys, psychotherapists, or clergy, and their assistants. Such communications and work product are private and confidential. See User Agreement for details."
```

Restart the SSH daemon for the changes to take effect and then signal the SSH server
to reload the configuration file:

```text
# systemctl -s SIGHUP kill sshd
```

## 4.2.27 Ensure only FIPS validated MAC algorithms are used (Automated)

Level: STIG

Configure the Ubuntu operating system to allow the SSH daemon to only use MACs
that employ FIPS 140-2 approved ciphers.
Add the following line (or modify the line to have the required value) to the
"/etc/ssh/sshd_config" file (this file may be named differently or be in a different location
if using a version of SSH that is provided by a third-party vendor):

```text
MACs hmac-sha2-512,hmac-sha2-256
```

Restart the SSH daemon for the changes to take effect:

```text
# systemctl reload sshd.service
```

## 4.2.28 Ensure only FIPS validated Ciphers are used (Automated)

Level: STIG

Configure the Ubuntu operating system to allow the SSH daemon to only implement
FIPS-approved algorithms.
Add the following line (or modify the line to have the required value) to the
"/etc/ssh/sshd_config" file (this file may be named differently or be in a different location
if using a version of SSH that is provided by a third-party vendor):

```text
Ciphers aes256-ctr,aes192-ctr,aes128-ctr
```

Restart the SSH daemon for the changes to take effect:

```text
# systemctl restart sshd.service
```

## 4.2.29 Ensure only FIPS validated Key Exchange algorithms are used (Automated)

Level: STIG

Edit the /etc/ssh/sshd_config file add/modify the KexAlgorithms line to contain a comma
separated list of FIPS validated key exchange algorithms above any Include entries:

```text
KexAlgorithms ecdh-sha2-nistp256,ecdh-sha2-nistp384,ecdh-sha2-nistp521,diffie-hellman-group-exchange-sha256
```

Note: First occurrence of a option takes precedence. If Include locations are enabled,
used, and order of precedence is understood in your environment, the entry may be
created in a file in Include location.

## 4.2.30 Ensure X11UseLocalhost is enabled (Automated)

Level: STIG

Configure the SSH daemon to prevent remote hosts from connecting to the proxy
display.
Edit the "/etc/ssh/sshd_config" file to uncomment or add the line for the
"X11UseLocalhost" keyword and set its value to "yes" (this file may be named differently
or be in a different location if using a version of SSH that is provided by a third-party
vendor):

```text
X11UseLocalhost yes
```

Restart the SSH daemon for the changes to take effect:

```text
# systemctl restart sshd.service
```

## 4.3.1 Ensure sudo is installed (Automated)

Level: L1

First determine is LDAP functionality is required. If so, then install sudo-ldap, else install
sudo.
Example:

```text
# apt install sudo
```

## 4.3.2 Ensure sudo commands use pty (Automated)

Level: L1

Edit the file /etc/sudoers with visudo or a file in /etc/sudoers.d/ with visudo -f \<PATH
TO FILE\> and add the following line:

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

Level: L1 Server , L1 Workstation , STIG

Edit the file /etc/sudoers or a file in /etc/sudoers.d/ with visudo or visudo -f \<PATH
TO FILE\> and add the following line:
Example:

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

## 4.3.4 Ensure only users who need access to security functions are part of sudo group (Manual)

Level: STIG

Configure the sudo group with only members requiring access to security functions.
To remove a user from the sudo group, run:

```text
# sudo gpasswd -d <username> sudo
```

## 4.3.5 Ensure users must provide password for privilege escalation (Automated)

Level: L2 Server , L2 Workstation , STIG

Based on the outcome of the audit procedure, use visudo -f \<PATH TO FILE\> to edit
the relevant sudoers file.
Remove any line with occurrences of NOPASSWD tags in the file.

## 4.3.6 Ensure re-authentication for privilege escalation is not disabled globally (Automated)

Level: L1 Server , L1 Workstation , STIG

Configure the operating system to require users to reauthenticate for privilege
escalation.
Based on the outcome of the audit procedure, use visudo -f \<PATH TO FILE\> to edit
the relevant sudoers file.
Remove any occurrences of !authenticate tags in the file(s).

## 4.3.7 Ensure sudo authentication timeout is configured correctly (Automated)

Level: L1

If the currently configured timeout is larger than 15 minutes, edit the file listed in the
audit section with visudo -f \<PATH TO FILE\> and modify the entry timestamp_timeout=
to 15 minutes or less as per your site policy. The value is in minutes. This particular
entry may appear on it's own, or on the same line as env_reset. See the following two
examples:

```text
Defaults    env_reset, timestamp_timeout=15
Defaults    timestamp_timeout=15
Defaults    env_reset
```

## 4.3.8 Ensure access to the su command is restricted (Automated)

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

## 4.4.1.1 Ensure new and changed passwords use pwquality (Automated)

Level: STIG

Configure the operating system to use "pwquality" to enforce password complexity
rules.
Install the "pam_pwquality" package by using the following command:

```text
# apt-get install libpam-pwquality -y
```

Add the following line to "/etc/security/pwquality.conf" (or modify the line to have the
required value):

```text
enforcing = 1
```

Add the following line to "/etc/pam.d/common-password" (or modify the line to have the
required value):

```text
password requisite pam_pwquality.so retry=3
```

Note: The value of "retry" should be between "1" and "3".

## 4.4.1.2 Ensure password creation requirements are configured (Automated)

Level: L1

The following setting is a recommend example policy. Alter these values to conform to
your own organization's password policies.
Run the following command to install the pam_pwquality module:

```text
# apt install libpam-pwquality
```

Edit the file /etc/security/pwquality.conf and add or modify the following line for
password length to conform to site policy:

```text
minlen = 14
```

Edit the file /etc/security/pwquality.conf and add or modify the following line for
password complexity to conform to site policy:
Option 1

```text
minclass = 4
```

Option 2

```text
dcredit = -1
ucredit = -1
ocredit = -1
lcredit = -1
```

Edit the /etc/pam.d/common-password file to include pam_pwquality.so and to conform
to site policy:

```text
password requisite pam_pwquality.so retry=3
```

## 4.4.1.3 Ensure maximum number of same consecutive characters in a password is configured (Automated)

Level: L1

Edit or add the following line in /etc/security/pwquality.conf to a value of 3 or less
and not 0:

```text
maxrepeat = 3
```

## 4.4.1.4 Ensure the number of changed characters in a new password is configured (Automated)

Level: L1

Edit or add the following line in /etc/security/pwquality.conf to a value of 2 or more:

```text
difok = 2
```

## 4.4.1.5 Ensure preventing the use of dictionary words for passwords is configured (Automated)

Level: L1 Server , L1 Workstation , STIG

Edit or add the following line in /etc/security/pwquality.conf to a value of 1:

```text
dictcheck = 1
```

## 4.4.1.6 Ensure password includes at least one upper-case character (Automated)

Level: STIG

Add or update the "/etc/security/pwquality.conf" file to contain the "ucredit" parameter:

```text
ucredit=-1
```

## 4.4.1.7 Ensure password includes at least one lower-case character (Automated)

Level: STIG

Add or update the "/etc/security/pwquality.conf" file to contain the "lcredit" parameter:

```text
lcredit=-1
```

## 4.4.1.8 Ensure password includes at least one numeric character (Automated)

Level: STIG

Configure the Ubuntu operating system to enforce password complexity by requiring
that at least one numeric character be used.
Add or update the "/etc/security/pwquality.conf" file to contain the "dcredit" parameter:

```text
dcredit=-1
```

## 4.4.1.9 Ensure password includes at least one special character (Automated)

Level: STIG

Configure the Ubuntu operating system to enforce password complexity by requiring
that at least one special character be used.
Add or update the following line in the "/etc/security/pwquality.conf" file to include the
"ocredit=-1" parameter:

```text
ocredit=-1
```

## 4.4.1.10 Ensure change of at least 8 characters when passwords are changed (Automated)

Level: STIG

Configure the Ubuntu operating system to require the change of at least eight
characters when passwords are changed.
Add or update the "/etc/security/pwquality.conf" file to include the "difok=8" parameter:

```text
difok=8
```

## 4.4.1.11 Ensure password is at least 15 characters (Automated)

Level: STIG

Configure the Ubuntu operating system to enforce a minimum 15-character password
length.
Add or modify the "minlen" parameter value to the "/etc/security/pwquality.conf" file:

```text
minlen=15
```

## 4.4.2.1 Ensure password reuse is limited (Automated)

Level: L1 Server , L1 Workstation , STIG

NOTE: Pay special attention to the configuration. Incorrect configuration can cause
system lock outs or unexpected behavior. This is example configuration. You
configuration may differ based on previous changes to the files.
Edit the /etc/pam.d/common-password file to include:
•

```text
password required pam_pwhistory.so remember=5 use_authtok
```

•
use_authtok on the pam_unix.so line
Example:

```text
password     requisite                        pam_pwquality.so
password     required                         pam_pwhistory.so   remember=5 use_authtok
password     [success=1 default=ignore]       pam_unix.so        obscure sha512  use_authtok
```

## 4.4.3.1 Ensure lockout for failed password attempts is configured (Automated)

Level: L1

NOTE: Pay special attention to the configuration. Incorrect configuration can cause
system lock outs. This is example configuration. You configuration may differ based on
previous changes to the files.
Common auth
Edit /etc/pam.d/common-auth and ensure that faillock is configured.
Note: It is critical to understand each line and the relevant arguments for successful
implementation. The order of these entries is very specific. The pam_faillock.so lines
surround the pam_unix.so line. The comment "Added to enable faillock" is shown to
highlight the additional lines and their order in the file.

```text
# here are the per-package modules (the "Primary" block)
auth    required                        pam_faillock.so preauth # Added to enable faillock
auth    [success=1 default=ignore]      pam_unix.so
auth    [default=die]                   pam_faillock.so authfail # Added to enable faillock
auth    sufficient                      pam_faillock.so authsucc # Added to enable faillock
# here's the fallback if no module succeeds
auth    requisite                       pam_deny.so
# prime the stack with a positive return value if there isn't one already;
# this avoids us returning an error just because nothing sets a success code
# since the modules above will each just jump around
auth    required                        pam_permit.so
```

Common account
Edit /etc/pam.d/common-account and ensure that the following stanza is at the end
of the file.

```text
account     required      pam_faillock.so
```

Fail lock configuration
Edit /etc/security/faillock.conf and configure it per your site policy.
Example:

```text
deny = 4
fail_interval = 900
unlock_time = 600
```

## 4.4.3.2 Ensure lockout for three or more failed password attempts is configured (Automated)

Level: STIG

Note: Pay special attention to the configuration. Incorrect configuration can cause
system lock outs. This is example configuration. You configuration may differ based on
previous changes to the files.
Common auth
Edit /etc/pam.d/common-auth and ensure that faillock is configured.
Note: It is critical to understand each line and the relevant arguments for successful
implementation. The order of these entries is very specific. The pam_faillock.so lines
surround the pam_unix.so line. The comment "Added to enable faillock" is shown to
highlight the additional lines and their order in the file.

```text
# here are the per-package modules (the "Primary" block)
auth    required                        pam_faillock.so preauth # Added to enable faillock
auth    [success=1 default=ignore]      pam_unix.so
auth    [default=die]                   pam_faillock.so authfail # Added to enable faillock
auth    sufficient                      pam_faillock.so authsucc # Added to enable faillock
# here's the fallback if no module succeeds
auth    requisite                       pam_deny.so
# prime the stack with a positive return value if there isn't one already;
# this avoids us returning an error just because nothing sets a success code
# since the modules above will each just jump around
auth    required                        pam_permit.so
```

Common account
Edit /etc/pam.d/common-account and ensure that the following stanza is at the end
of the file.

```text
account     required      pam_faillock.so
```

Faillock configuration
Edit /etc/security/faillock.conf and edit or add the following lines:

```text
audit
silent
deny = 3
fail_interval = 900
unlock_time = 0
```

## 4.4.4.1 Ensure strong password hashing algorithm is configured (Automated)

Level: L1

Note:
• Pay special attention to the configuration. Incorrect configuration can cause
system lock outs.
• This is an example configuration. Your configuration may differ based on
previous changes to the files.
• The encryption method on the password success line for pam_unix.so and the
ENCRYPT_METHOD line in /etc/login.defs should match.
Edit the /etc/pam.d/common-password file and ensure that sha512 is included and the
pam_unix.so success line:
Example:

```text
password   [success=1 default=ignore]   pam_unix.so obscure sha512 use_authtok
```

Edit /etc/login.defs and ensure that ENCRYPT_METHOD is set to SHA512.

```text
ENCRYPT_METHOD SHA512
```

## 4.4.4.2 Ensure pam modules do not include nullok (Automated)

Level: STIG

Edit the /etc/pam.d/common-password file and ensure any occurrence of nullok is
removed from the pam modules listed:
Example /etc/pam.d/common-password file

```text
password    requisite                       pam_pwquality.so
password    requisite                       pam_pwhistory.so use_authtok password    [success=1 default=ignore]      pam_unix.so obscure  sha512 use_authtok
password    requisite                       pam_deny.so
password    required                        pam_permit.so
```

## 4.4.5.1 Ensure PAM prohibits the use of cached authentications after one day (Automated)

Level: STIG

Configure PAM to prohibit the use of cached authentications after one day. Add or
change the following line in "/etc/sssd/sssd.conf" just below the line "[pam]":

```text
offline_credentials_expiration = 1
```

Note: It is valid for this configuration to be in a file with a name that ends with ".conf"
and does not begin with a "." in the "/etc/sssd/conf.d/" directory instead of the
"/etc/sssd/sssd.conf" file.

## 4.4.6.1 Ensure the libpam-pkcs11 package is installed (Automated)

Level: STIG

Configure the Ubuntu operating system to implement multifactor authentication by
installing the required packages.
Install the "libpam-pkcs11" package on the system with the following command:

```text
# apt install libpam-pkcs11
```

## 4.4.6.2 Ensure the opensc-pcks11 is installed (Automated)

Level: STIG

Configure the Ubuntu operating system to accept PIV credentials.
Install the "opensc-pkcs11" package using the following command:

```text
# apt-get install opensc-pkcs11
```

## 4.4.6.3 Ensure authenticated identity is mapped to the user or group account for PKI-based authentication (Automated)

Level: STIG

Set "use_mappers=pwent" in "/etc/pam_pkcs11/pam_pkcs11.conf" or, if there is already
a comma-separated list of mappers, add it to the list, separated by comma, and before
the null mapper.
If the system is missing an "/etc/pam_pkcs11/" directory and an
"/etc/pam_pkcs11/pam_pkcs11.conf", find an example to copy into place and modify
accordingly at "/usr/share/doc/libpam-pkcs11/examples/pam_pkcs11.conf.example.gz".

## 4.4.6.4 Ensure smart card logins for multifactor authentication for local and network access (Automated)

Level: STIG

Configure the Ubuntu operating system to use multifactor authentication for network
access to accounts.
Add or update "pam_pkcs11.so" in "/etc/pam.d/common-auth" to match the following
line:

```text
auth [success=2 default=ignore] pam_pkcs11.so
```

Set the sshd option "PubkeyAuthentication yes" in the "/etc/ssh/sshd_config" file.

## 4.4.6.5 Ensure certificates are validated by constructing a certification path to an accepted trust anchor (Automated)

Level: STIG

Configure the Ubuntu operating system, for PKI-based authentication, to validate
certificates by constructing a certification path to an accepted trust anchor.
Determine which pkcs11 module is being used via the "use_pkcs11_module" in
"/etc/pam_pkcs11/pam_pkcs11.conf" and ensure "ca" is enabled in "cert_policy".
Add or update the "cert_policy" to ensure "ca" is enabled:
cert_policy = ca,signature,ocsp_on;
If the system is missing an "/etc/pam_pkcs11/" directory and an
"/etc/pam_pkcs11/pam_pkcs11.conf", find an example to copy into place and modify
accordingly at "/usr/share/doc/libpam-pkcs11/examples/pam_pkcs11.conf.example.gz".

## 4.4.6.6 Ensure Personal Identity Verification credentials are electronically verified (Automated)

Level: STIG

Configure the Ubuntu operating system to do certificate status checking for multifactor
authentication.
Modify all of the cert_policy lines in /etc/pam_pkcs11/pam_pkcs11.conf to include
ocsp_on.

## 4.4.6.7 Ensure PKI local cache of revocation data (Automated)

Level: STIG

Configure the Ubuntu operating system, for PKI-based authentication, to use local
revocation data when unable to access the network to obtain it remotely.
Add or update the "cert_policy" option in /etc/pam/_pkcs11/pam_pkcs11.conf to include
crl_auto or crl_offline.

```text
cert_policy = ca,signature,ocsp_on, crl_auto;
```

If the system is missing an "/etc/pam_pkcs11/" directory and an
"/etc/pam_pkcs11/pam_pkcs11.conf", find an example to copy into place and modify
accordingly at "/usr/share/doc/libpam-pkcs11/examples/pam_pkcs11.conf.example.gz".

## 4.4.7.1 Ensure last successful account logon is displayed upon logon (Automated)

Level: STIG

Configure the Ubuntu operating system to provide users with feedback on when
account accesses last occurred by setting the required configuration options in
"/etc/pam.d/login".
Add the following line to the top of "/etc/pam.d/login":

```text
session required pam_lastlog.so showfailed
```

## 4.4.8.1 Ensure login delay after failed logon attempt (Automated)

Level: STIG

Configure the Ubuntu operating system to enforce a delay of at least 4 seconds
between logon prompts following a failed logon attempt.
Edit the file "/etc/pam.d/common-auth" and set the parameter pam_faildelay to a value
of 4000000 or greater:

```text
auth required pam_faildelay.so delay=4000000
```

## 4.4.9 Ensure all current passwords uses the configured hashing algorithm (Manual)

Level: L1

If the administrator wish to force an immediate change on all users as per the output of
the audit, execute:

```text
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   awk -F: -v UID_MIN="${UID_MIN}" '( $3 >= UID_MIN && $1 != "nfsnobody" ) { print $1 }' /etc/passwd | xargs -n 1 chage -d 0
}
```

Note: This could cause significant temporary CPU load on the system if a large number
of users reset their passwords at the same time.

## 4.5.1.1 Ensure minimum days between password changes is configured (Automated)

Level: L1 Server , L1 Workstation , STIG

Set the PASS_MIN_DAYS parameter to 1 in /etc/login.defs:

```text
PASS_MIN_DAYS 1
```

Modify user parameters for all users with a password set to match:

```text
# chage --mindays 1 <user>
```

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

Set the PASS_WARN_AGE parameter to 7 in /etc/login.defs:

```text
PASS_WARN_AGE 7
```

Modify user parameters for all users with a password set to match:

```text
# chage --warndays 7 <user>
```

## 4.5.1.4 Ensure inactive password lock is 30 days or less (Automated)

Level: L1 Server , L1 Workstation , STIG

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

## 4.5.1.6 Ensure ENCRYPT_METHOD is SHA512 (Automated)

Level: STIG

Configure the Ubuntu operating system to encrypt all stored passwords.
Edit/modify the following line in the "/etc/login.defs" file and set "ENCRYPT_METHOD"
to SHA512:

```text
ENCRYPT_METHOD SHA512
```

## 4.5.1.7 Ensure temporary accounts expiration time of 72 hours or less (Manual)

Level: STIG

If a temporary account must be created, configure the system to terminate the account
after a 72-hour time period with the following command to set an expiration date on it.
Substitute "system_account_name" with the account to be created.

```text
# chage -E $(date -d "+3 days" +%F) system_account_name
```

## 4.5.1.8 Ensure root account is locked (Automated)

Level: STIG

Configure the Ubuntu operating system to prevent direct logins to the root account by
performing the following operations:

```text
# passwd -l root
```

## 4.5.1.9 Ensure password expiration is 60 days or less (Automated)

Level: STIG

Set the PASS_MAX_DAYS parameter to conform to site policy in /etc/login.defs :

```text
PASS_MAX_DAYS 60
```

Modify user parameters for all users with a password set to match:

```text
# chage --maxdays 60 <user>
```

## 4.5.1.10 Ensure emergency accounts are removed or disabled after 72 hours (Manual)

Level: STIG

If an emergency account must be created, configure the system to terminate the
account after a 72-hour time period with the following command to set an expiration
date on it. Substitute "account_name" with the account to be created.

```text
# chage -E $(date -d "+3 days" +%F) account_name
```

## 4.5.1.11 Ensure immediate change to a permanent password (Manual)

Level: STIG

Create a policy that ensures when a user is created, it is created using a method that
forces a user to change their password upon their next login.
Below are two examples of how to create a user account that requires the user to
change their password upon their next login.

```text
$ sudo chage -d 0 [UserName]
```

OR

```text
$ sudo passwd -e [UserName]
```

## 4.5.2 Ensure system accounts are secured (Automated)

Level: L1

Set the shell for any accounts returned by the audit to nologin:

```text
# usermod -s $(which nologin) <user>
```

Lock any non root accounts returned by the audit:

```text
# usermod -L <user>
```

The following script will:
• Set the shell for any accounts returned by the audit to nologin
• Lock any non root system accounts returned by the audit:

```text
#!/usr/bin/env bash
{
   l_output="" l_output2=""
   l_valid_shells="^($( awk -F\/ '$NF != "nologin" {print}' /etc/shells | sed -rn '/^\//{s,/,\\\\/,g;p}' | paste -s -d '|' - ))$"
   a_users=(); a_ulock=() # initialize arrays
   while read -r l_user; do # change system accounts that have a valid login shell to nolog shell
      echo -e " - System account \"$l_user\" has a valid logon shell, changing shell to \"$(which nologin)\""
      usermod -s "$(which nologin)" "$l_user"
   done < <(awk -v pat="$l_valid_shells" -F: '($1!~/(root|sync|shutdown|halt|^\+)/ && $3<'"$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)"' && $(NF) ~ pat) { print $1 }' /etc/passwd)
   while read -r l_ulock; do # Lock system accounts that aren't locked
      echo -e " - System account \"$l_ulock\" is not locked, locking account"
      usermod -L "$l_ulock"
   done < <(awk -v pat="$l_valid_shells" -F: '($1!~/(root|^\+)/ && $2!~/LK?/ && $3<'"$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)"' && $(NF) ~ pat) { print $1 }' /etc/passwd)
}
```

## 4.5.3 Ensure default group for the root account is GID 0 (Automated)

Level: L1

Run the following command to set the root user default group to GID 0 :

```text
# usermod -g 0 root
```

## 4.5.4 Ensure default user umask is 027 or more restrictive (Automated)

Level: L1

Run the following command and remove or modify the umask of any returned files:

```text
# grep -RPi '(^|^[^#]*)\s*umask\s+([0-7][0-7][01][0-7]\b|[0-7][0-7][0-7][0-6]\b|[0-7][01][0-7]\b|[0-7][0-7][0-6]\b|(u=[rwx]{0,3},)?(g=[rwx]{0,3},)?o=[rwx]+\b|(u=[rwx]{1,3},)?g=[^rx]{1,3}(,o=[rwx]{0,3})?\b)' /etc/login.defs /etc/profile* /etc/bash.bashrc*
```

Follow one of the following methods to set the default user umask:
Edit /etc/login.defs and edit the UMASK and USERGROUPS_ENAB lines as follows:

```text
UMASK 027
USERGROUPS_ENAB no
```

Edit /etc/pam.d/common-session and add or edit the following:

```text
session optional                        pam_umask.so
```

OR
Configure umask in one of the following files:
• A file in the /etc/profile.d/ directory ending in .sh
•

```text
/etc/profile
```

•

```text
/etc/bash.bashrc
```

Example: /etc/profile.d/set_umask.sh

```text
umask 027
```

Note: this method only applies to bash and shell. If other shells are supported on the
system, it is recommended that their configuration files also are checked.

## 4.5.5 Ensure default user shell timeout is configured (Automated)

Level: L1

Review /etc/bash.bashrc, /etc/profile, and all files ending in *.sh in the
/etc/profile.d/ directory and remove or edit all TMOUT=_n_ entries to follow local site
policy.
TMOUT should:
• Be configured once, as multiple lines, or a single line, in one and only one of the
following locations:
o A file in the /etc/profile.d/ directory ending in .sh

```text
o
   /etc/profile
o
   /etc/bash.bashrc
```

• Not exceed 900
• Not be equal to 0
Multiple line example:

```text
TMOUT=900
readonly TMOUT
export TMOUT
```

Single line example:

```text
readonly TMOUT=900 ; export TMOUT
```

## 4.5.6 Ensure default user umask is 077 or more restrictive (Automated)

Level: STIG

Configure the operating system to define default permissions for all authenticated users
in such a way that the user can only read and modify their own files.
Add or edit the line for the UMASK parameter in /etc/login.defs file to 077:
Add, uncomment or update the following line:

```text
UMASK 077
```

## 4.5.7 Ensure nologin is not listed in /etc/shells (Automated)

Level: L2

Edit /etc/shells and remove any lines that include nologin

## 4.5.8 Ensure default user shell timeout is 600 seconds or less (Automated)

Level: STIG

Review /etc/bash.bashrc, /etc/profile, and all files ending in *.sh in the
/etc/profile.d/ directory and remove or edit all TMOUT=_n_ entries to follow local site
policy. TMOUT should not exceed 900 or be equal to 0.
Configure TMOUT in one of the following files:
• A file in the /etc/profile.d/ directory ending in .sh
•

```text
/etc/profile
```

•

```text
/etc/bash.bashrc
```

TMOUT configuration examples:
• As multiple lines:
•

```text
TMOUT=600
readonly TMOUT
export TMOUT
```

• As a single line:

```text
readonly TMOUT=600 ; export TMOUT
```

## 4.6 Ensure /etc/ssl/certs only contains certificate files whose sha256 fingerprint match the fingerprint of DoD PKI-established certificate authorities (Automated)

Level: STIG

Configure the Ubuntu operating system to only allow the use of DoD PKI-established
certificate authorities for verification of the establishment of protected sessions.
Edit the "/etc/ca-certificates.conf" file, adding the character "!" to the beginning of all
uncommented lines that do not start with the "!" character with the following command:

```text
# sed -iE 's/^([^!#]+)/!\1/' /etc/ca-certificates.conf
```

Add at least one DoD certificate authority to the "/usr/local/share/ca-certificates"
directory in the PEM format.
Update the "/etc/ssl/certs" directory with the following command:

```text
# update-ca-certificates
```

## 5.1.1.1.1 Ensure systemd-journal-remote is installed (Automated)

Level: L1

Run the following command to install systemd-journal-remote:

```text
# apt install systemd-journal-remote
```

## 5.1.1.1.2 Ensure systemd-journal-remote is configured (Manual)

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

## 5.1.1.1.3 Ensure systemd-journal-remote is enabled (Manual)

Level: L1

Run the following command to enable systemd-journal-remote:

```text
# systemctl --now enable systemd-journal-upload.service
```

## 5.1.1.1.4 Ensure journald is not configured to receive logs from a remote client (Automated)

Level: L1

Run the following command to disable systemd-journal-remote.socket:

```text
# systemctl --now disable systemd-journal-remote.socket
```

## 5.1.1.2 Ensure journald service is enabled (Automated)

Level: L1

By default the systemd-journald service does not have an [Install] section and thus
cannot be enabled / disabled. It is meant to be referenced as Requires or Wants by other
unit files. As such, if the status of systemd-journald is not static, investigate why.

## 5.1.1.3 Ensure journald is configured to compress large log files (Automated)

Level: L1

Edit the /etc/systemd/journald.conf file or a file ending in .conf in
/etc/systemd/journald.conf.d/ and add the following line:

```text
Compress=yes
```

Restart the service:

```text
# systemctl restart systemd-journald
```

## 5.1.1.4 Ensure journald is configured to write logfiles to persistent disk (Automated)

Level: L1

Edit the /etc/systemd/journald.conf file or a file ending in .conf in
/etc/systemd/journald.conf.d/ and add the following line:

```text
Storage=persistent
```

Restart the service:

```text
# systemctl restart systemd-journald
```

## 5.1.1.5 Ensure journald is not configured to send logs to rsyslog (Manual)

Level: L1

Edit the /etc/systemd/journald.conf file and files in /etc/systemd/journald.conf.d/
and ensure that ForwardToSyslog=yes is removed.
Restart the service:

```text
# systemctl restart systemd-journald
```

## 5.1.1.6 Ensure journald log rotation is configured per site policy (Manual)

Level: L1

Review /etc/systemd/journald.conf and verify logs are rotated according to site
policy. The settings should be carefully understood as there are specific edge cases
and prioritisation of parameters.
The specific parameters for log rotation are:

```text
SystemMaxUse=
SystemKeepFree=
RuntimeMaxUse=
RuntimeKeepFree=
MaxFileSec=
```

## 5.1.1.7 Ensure journald default file permissions configured (Manual)

Level: L1

If the default configuration is not appropriate for the site specific requirements, copy
/usr/lib/tmpfiles.d/systemd.conf to /etc/tmpfiles.d/systemd.conf and modify as
required. Requirements is either 0640 or site policy if that is less restrictive.

## 5.1.2.1 Ensure rsyslog is installed (Automated)

Level: L1 Server , L1 Workstation , STIG

Install rsyslog:

```text
# apt install rsyslog
```

## 5.1.2.2 Ensure rsyslog service is enabled (Automated)

Level: L1

Run the following command to enable rsyslog:

```text
# systemctl --now enable rsyslog
```

## 5.1.2.3 Ensure journald is configured to send logs to rsyslog (Manual)

Level: L1

Edit the /etc/systemd/journald.conf file and add the following line:

```text
ForwardToSyslog=yes
```

Restart the service:

```text
# systemctl restart rsyslog
```

## 5.1.2.4 Ensure rsyslog default file permissions are configured (Automated)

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

## 5.1.2.5 Ensure logging is configured (Manual)

Level: L1

Edit the following lines in the /etc/rsyslog.conf and /etc/rsyslog.d/*.conf files as
appropriate for your environment.
NOTE: The below configuration is shown for example purposes only. Due care should
be given to how the organization wish to store log data.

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

## 5.1.2.6 Ensure rsyslog is configured to send logs to a remote log host (Manual)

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

## 5.1.2.7 Ensure remote access methods are monitored (Automated)

Level: STIG

Configure the Ubuntu operating system to monitor all remote access methods by adding
the following lines to the "/etc/rsyslog.d/50-default.conf" file:

```text
auth.*,authpriv.* /var/log/secure
daemon.notice /var/log/messages
```

For the changes to take effect, restart the "rsyslog" service with the following command:

```text
# systemctl restart rsyslog.service
```

## 5.1.2.8 Ensure rsyslog is not configured to receive logs from a remote client (Automated)

Level: L1

Should there be any active log server configuration found in the auditing section, modify
those file and remove the specific lines highlighted by the audit. Ensure none of the
following entries are present in any of /etc/rsyslog.conf or /etc/rsyslog.d/*.conf.
Old format

```text
$ModLoad imtcp
$InputTCPServerRun
```

New format

```text
module(load="imtcp")
input(type="imtcp" port="514")
```

Restart the service:

```text
# systemctl restart rsyslog
```

## 5.1.3.1 Ensure /var/log is owned by root (Automated)

Level: STIG

Configure the Ubuntu operating system to have root own the "/var/log" directory by
running the following command:

```text
# chown root /var/log
```

## 5.1.3.2 Ensure /var/log is group-owned by syslog (Automated)

Level: STIG

Configure the Ubuntu operating system to have syslog group-own the "/var/log"
directory by running the following command:

```text
# chgrp syslog /var/log
```

## 5.1.3.3 Ensure /var/log is mode 0755 or more restrictive (Automated)

Level: L1 Server , L1 Workstation , STIG

Run the following command to remove additional assess on /var/log/:

```text
chmod go-w /var/log/
```

## 5.1.3.4 Ensure all logfiles have appropriate access configured (Automated)

Level: L1 Server , L1 Workstation , STIG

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

## 5.1.3.5 Ensure /var/log/syslog is owned by syslog (Automated)

Level: STIG

Configure the Ubuntu operating system to have syslog own the "/var/log/syslog" file by
running the following command:

```text
# chown syslog /var/log/syslog
```

## 5.1.3.6 Ensure /var/log/syslog is group-owned by adm (Automated)

Level: STIG

Configure the Ubuntu operating system to have adm group-own the "/var/log/syslog" file
by running the following command:

```text
# chgrp adm /var/log/syslog
```

## 5.1.3.7 Ensure /var/log/syslog is 0640 or more restrictive (Automated)

Level: STIG

Configure the Ubuntu operating system to have permissions of 0640 for the
"/var/log/syslog" file by running the following command:

```text
# chmod 0640 /var/log/syslog
```

## 5.2.1.1 Ensure auditd is installed (Automated)

Level: L2

Run the following command to Install auditd

```text
# apt install auditd
```

## 5.2.1.2 Ensure auditd service is enabled and active (Automated)

Level: L2

Run the following command to enable and start auditd:

```text
# systemctl --now enable auditd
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

## 5.2.1.4 Ensure audit_backlog_limit is sufficient (Automated)

Level: L2

Edit /etc/default/grub and add audit_backlog_limit=N to GRUB_CMDLINE_LINUX.
The recommended size for N is 8192 or larger.
Example:

```text
GRUB_CMDLINE_LINUX="audit_backlog_limit=8192"
```

Run the following command to update the grub2 configuration:

```text
# update-grub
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

Set the following parameters in /etc/audit/auditd.conf:

```text
space_left_action = email
action_mail_acct = root
```

set admin_space_left_action to either halt or single in /etc/audit/auditd.conf.
Example:

```text
admin_space_left_action = halt
```

## 5.2.2.4 Ensure crontab scrip running to offload audit events of standalone systems (Manual)

Level: STIG

Create a script that offloads audit logs to external media and runs weekly.
The script must be located in the "/etc/cron.weekly" directory.

## 5.2.2.5 Ensure shut down by default upon audit failure (Automated)

Level: STIG

Configure the Ubuntu operating system to shut down by default upon audit failure
(unless availability is an overriding concern).
Add or update the following line (depending on configuration, "disk_full_action" can be
set to "SYSLOG", "HALT" or "SINGLE") in "/etc/audit/auditd.conf" file:

```text
disk_full_action = HALT
```

Restart the "auditd" service so the changes take effect:

```text
# systemctl restart auditd.service
```

## 5.2.2.6 Ensure security personnel are notified when storage volume reaches 75 percent utilization (Manual)

Level: STIG

Edit "/etc/audit/auditd.conf" and set the "space_left_action" parameter to "exec" or
"email".
If the "space_left_action" parameter is set to "email", set the "action_mail_acct"
parameter to an email address for the SA and ISSO.
If the "space_left_action" parameter is set to "exec", ensure the command being
executed notifies the SA and ISSO.
Edit "/etc/audit/auditd.conf" and set the "space_left" parameter to be at least 25% of the
repository maximum audit record storage capacity.

## 5.2.2.7 Ensure sufficient storage capacity to store at least one week worth of audit records (Manual)

Level: STIG

Allocate enough storage capacity for at least one week's worth of audit records when
audit records are not immediately sent to a central audit record storage facility.
If audit records are stored on a partition made specifically for audit records, use the
"parted" program to resize the partition with sufficient space to contain one week's worth
of audit records.
If audit records are not stored on a partition made specifically for audit records, a new
partition with sufficient amount of space will need be to be created.
Set the auditd server to point to the mount point where the audit records must be
located:

```text
# sed -i -E 's@^(log_file\s*=\s*).*@\1 <log mountpoint>/audit.log@' /etc/audit/auditd.conf
```

where is the aforementioned mount point.

## 5.2.2.8 Ensure audit event multiplexor is configured to off-load audit logs onto a different system or storage media from the system being audited (Automated)

Level: STIG

Configure the audit event multiplexor to offload audit records to a different system or
storage media from the system being audited.
Install the audisp-remote plugin:

```text
# apt-get install audispd-plugins -y
```

Set the audisp-remote plugin as active by editing the "/etc/audisp/plugins.d/au-
remote.conf" file:

```text
# sed -i -E 's/active\s*=\s*no/active = yes/' /etc/audisp/plugins.d/au-remote.conf
```

Set the address of the remote machine by editing the "/etc/audisp/audisp-remote.conf"
file:

```text
# sed -i -E 's/(remote_server\s*=).*/\1 <remote addr>/' /etc/audisp/audisp-remote.conf
```

where must be substituted by the address of the remote server receiving the audit log.
Make the audit service reload its configuration files:

```text
# systemctl restart auditd.service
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

Level: L2 Server , L2 Workstation , STIG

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

Level: L2 Server , L2 Workstation , STIG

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
-w /etc/networks -p wa -k system-locale
-w /etc/network/ -p wa -k system-locale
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

Level: L2 Server , L2 Workstation , STIG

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

Level: L2 Server , L2 Workstation , STIG

Create audit rules
Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules extension,
with the relevant rules to monitor kernel module modification.
64 Bit systems
Example:

```text
# {
UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
[ -n "${UID_MIN}" ] && printf "
-a always,exit -F arch=b64 -S init_module,finit_module,delete_module,create_module,query_module -F auid>=${UID_MIN} -F auid!=unset -k kernel_modules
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
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n";
fi
```

## 5.2.3.20 Ensure successful and unsuccessful uses of the su command are collected (Automated)

Level: STIG

Configure the Ubuntu operating system to generate audit records when
successful/unsuccessful attempts to use the "su" command occur.
Add or update the following rules in the "/etc/audit/rules.d/50-stig.rules" file:
Example:

```text
# printf '\n%s' "-a always,exit -F path=/bin/su -F perm=x -F auid>=1000 -F auid!=4294967295 -k privileged-priv_change" >> "/etc/audit/rules.d/50-stig.rules"
```

To reload the rules file, issue the following command:

```text
# augenrules --load
```

## 5.2.3.21 Ensure successful and unsuccessful uses of the chfn command are collected (Automated)

Level: STIG

Configure the audit system to generate an audit event for any successful/unsuccessful
uses of the "chfn" command.
Add or update the following rules in the "/etc/audit/rules.d/50-stig.rules" file:
Example:

```text
# printf '\n%s' "-a always,exit -F path=/usr/bin/chfn -F perm=x -F auid>=1000 -F auid!=4294967295 -k privileged-chfn" >> /etc/audit/rules.d/50-stig.rules
```

To reload the rules file, issue the following command:

```text
# augenrules --load
```

## 5.2.3.22 Ensure successful and unsuccessful uses of the ssh- agent command are collected (Automated)

Level: STIG

Configure the audit system to generate an audit event for any successful/unsuccessful
use of the "ssh-agent" command.
Add or update the following rules in the "/etc/audit/rules.d/50-stig.rules" file:
Example:

```text
# printf '\n%s' "-a always,exit -F path=/usr/bin/ssh-agent -F perm=x -F
auid>=1000 -F auid!=4294967295 -k privileged-ssh" >> /etc/audit/rules.d/50-stig.rules
```

To reload the rules file, issue the following command:

```text
# augenrules --load
```

## 5.2.3.23 Ensure successful and unsuccessful uses of the ssh- keysign command are collected (Automated)

Level: STIG

Configure the audit system to generate an audit event for any successful/unsuccessful
use of the "ssh-keysign" command.
Add or update the following rules in the "/etc/audit/rules.d/50-stig.rules" file:
Example:

```text
# printf '\n%s' "-a always,exit -F path=/usr/lib/openssh/ssh-keysign -F perm=x -F auid>=1000 -F auid!=4294967295 -k privileged-ssh" >> /etc/audit/rules.d/50-stig.rules
```

To reload the rules file, issue the following command:

```text
# augenrules --load
```

## 5.2.3.24 Ensure successful and unsuccessful attempts to use the fdisk command are recorded (Automated)

Level: STIG

Configure the Ubuntu operating system to audit the execution of the partition
management program "fdisk".
Add or update the following rule in the "/etc/audit/rules.d/50-stig.rules" file:
Example:

```text
# printf '\n%s' "-w /bin/fdisk -p x -k fdisk" >> /etc/audit/rules.d/50-stig.rules
```

To reload the rules file, issue the following command:

```text
# augenrules --load
```

## 5.2.3.25 Ensure successful and unsuccessful uses of the sudo command are recorded (Automated)

Level: STIG

Configure the audit system to generate an audit event for any successful/unsuccessful
use of the "sudo" command.
Add or update the following rules in the "/etc/audit/rules.d/50-stig.rules" file:
Example:

```text
# printf '\n%s' "-a always,exit -F path=/usr/bin/sudo -F perm=x -F auid>=1000 -F auid!=4294967295 -k priv_cmd" >> /etc/audit/rules.d/50-stig.rules
```

To reload the rules file, issue the following command:

```text
# augenrules --load
```

## 5.2.3.26 Ensure successful and unsuccessful attempts to use the pam_timestamp_check command are recorded (Automated)

Level: STIG

Configure the audit system to generate an audit event for any successful/unsuccessful
uses of the "pam_timestamp_check" command.
Add or update the following rules in the "/etc/audit/rules.d/50-stig.rules" file:
Example:

```text
# printf '\n%s' "-a always,exit -F path=/usr/sbin/pam_timestamp_check -F perm=x -F auid>=1000 -F auid!=4294967295 -k privileged-pam_timestamp_check" >> /etc/audit/rules.d/50-stig.rules
```

To reload the rules file, issue the following command:

```text
# augenrules --load
```

## 5.2.3.27 Ensure successful and unsuccessful attempts to use the sudoedit command are recorded (Automated)

Level: STIG

Configure the audit system to generate an audit event for any successful/unsuccessful
use of the "sudoedit" command.
Add or update the following rules in the "/etc/audit/rules.d/50-stig.rules":
Example:

```text
# printf '\n%s' "-a always,exit -F path=/usr/bin/sudoedit -F perm=x -F
auid>=1000 -F auid!=4294967295 -k priv_cmd" >> /etc/audit/rules.d/50-stig.rules
```

To reload the rules file, issue the following command:

```text
# augenrules --load
```

## 5.2.3.28 Ensure successful and unsuccessful attempts to use the crontab command are recorded (Automated)

Level: STIG

Configure the audit system to generate an audit event for any successful/unsuccessful
uses of the "crontab" command.
Add or update the following rules in the "/etc/audit/rules.d/50-stig.rules" file:
Example:

```text
# printf '\n%s' "-a always,exit -F path=/usr/bin/crontab -F perm=x -F
auid>=1000 -F auid!=4294967295 -k privileged-crontab" >> /etc/audit/rules.d/50-stig.rules
```

To reload the rules file, issue the following command:

```text
# augenrules --load
```

## 5.2.3.29 Ensure successful and unsuccessful attempts to use the chsh command are recorded (Automated)

Level: STIG

Configure the audit system to generate an audit event for any successful/unsuccessful
use of the "chsh" command.
Add or update the following rules in the "/etc/audit/rules.d/50-stig.rules" file:
Example:

```text
# printf '\n%s' "-a always,exit -F path=/usr/bin/chsh -F perm=x -F auid>=1000 -F auid!=4294967295 -k priv_cmd" >> /etc/audit/rules.d/50-stig.rules
```

To reload the rules file, issue the following command:

```text
# augenrules --load
```

## 5.2.3.30 Ensure successful and unsuccessful attempts to use the chage command are recorded (Automated)

Level: STIG

Configure the audit system to generate an audit event for any successful/unsuccessful
uses of the "chage" command.
Add or update the following rules in the "/etc/audit/rules.d/50-stig.rules" file:
Example:

```text
# printf '\n%s' "-a always,exit -F path=/usr/bin/chage -F perm=x -F
auid>=1000 -F auid!=4294967295 -k privileged-chage" >> /etc/audit/rules.d/50-stig.rules
```

To reload the rules file, issue the following command:

```text
# augenrules --load
```

## 5.2.3.31 Ensure successful and unsuccessful attempts to use the newgrp command are recorded (Automated)

Level: STIG

Configure the audit system to generate an audit event for any successful/unsuccessful
use of the "newgrp" command.
Add or update the following rules in the "/etc/audit/rules.d/50-stig.rules" file:
Example:

```text
# printf '\n%s' "-a always,exit -F path=/usr/bin/newgrp -F perm=x -F
auid>=1000 -F auid!=4294967295 -k priv_cmd" >> /etc/audit/rules.d/50-stig.rules
```

To reload the rules file, issue the following command:

```text
# augenrules --load
```

## 5.2.3.32 Ensure successful and unsuccessful attempts to use the gpasswd command are recorded (Automated)

Level: STIG

Configure the audit system to generate an audit event for any successful/unsuccessful
uses of the "gpasswd" command.
Add or update the following rules in the "/etc/audit/rules.d/50-stig.rules" file:
Example:

```text
# printf '\n%s' "-a always,exit -F path=/usr/bin/gpasswd -F perm=x -F
auid>=1000 -F auid!=4294967295 -k privileged-gpasswd" >> /etc/audit/rules.d/50-stig.rules
```

To reload the rules file, issue the following command:

```text
# augenrules --load
```

## 5.2.3.33 Ensure successful and unsuccessful attempts to use the unix_update command are recorded (Automated)

Level: STIG

Configure the audit system to generate an audit event for any successful/unsuccessful
uses of the "unix_update" command.
Add or update the following rules in the "/etc/audit/rules.d/50-stig.rules" file:
Example:

```text
# printf '\n%s' "-a always,exit -F path=/sbin/unix_update -F perm=x -F
auid>=1000 -F auid!=4294967295 -k privileged-unix-update" >> /etc/audit/rules.d/50-stig.rules
```

To reload the rules file, issue the following command:

```text
# augenrules --load
```

## 5.2.3.34 Ensure successful and unsuccessful attempts to use the apparmor_parser command are recorded (Automated)

Level: STIG

Configure the audit system to generate an audit event for any successful/unsuccessful
use of the "apparmor_parser" command.
Add or update the following rules in the "/etc/audit/rules.d/50-stig.rules" file:
Example:

```text
# printf '\n%s' "-a always,exit -F path=/sbin/apparmor_parser -F perm=x -F
auid>=1000 -F auid!=4294967295 -k perm_chng" >> /etc/audit/rules.d/50-stig.rules
```

To reload the rules file, issue the following command:

```text
# augenrules --load
```

## 5.2.3.35 Ensure successful and unsuccessful attempts to use the passwd command are recorded (Automated)

Level: STIG

Configure the audit system to generate an audit event for any successful/unsuccessful
uses of the "passwd" command.
Add or update the following rule in the "/etc/audit/rules.d/50-stig.rules" file:
Example:

```text
# printf '\n%s' "-a always,exit -F path=/usr/bin/passwd -F perm=x -F
auid>=1000 -F auid!=4294967295 -k privileged-passwd" >> /etc/audit/rules.d/50-stig.rules
```

To reload the rules file, issue the following command:

```text
# augenrules --load
```

## 5.2.3.36 Ensure the running and on disk configuration is the same (Manual)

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

## 5.2.3.37 Ensure the audit configuration is immutable (Automated)

Level: L2

Edit or create the file /etc/audit/rules.d/99-finalize.rules and add the line -e 2 at
the end of the file:
Example:

```text
# printf -- "-e 2
" >> /etc/audit/rules.d/99-finalize.rules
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

## 5.2.4.1 Ensure the audit log directory is 0750 or more restrictive (Automated)

Level: L2

Run the following command to configure the audit log directory to have a mode of
"0750" or less permissive:

```text
# chmod g-w,o-rwx "$(dirname $(awk -F"=" '/^\s*log_file/ {print $2}' /etc/audit/auditd.conf))"
```

## 5.2.4.2 Ensure audit log files are mode 0640 or more restrictive (Automated)

Level: L2

Run the following command to remove more permissive mode than 0640 from audit log
files:

```text
# [ -f /etc/audit/auditd.conf ] && find "$(dirname $(awk -F "=" '/^\s*log_file/ {print $2}' /etc/audit/auditd.conf | xargs))" -type f -perm /0137 -exec chmod u-x,g-wx,o-rwx {} +
```

## 5.2.4.3 Ensure audit log files are mode 0600 or more restrictive (Automated)

Level: STIG

Configure the audit log files to have a mode of "0600" or less permissive.
Determine where the audit logs are stored with the following command:

```text
# grep -iw log_file /etc/audit/auditd.conf
log_file = /var/log/audit/audit.log
```

Using the path of the directory containing the audit logs, configure the audit log files to
have a mode of "0600" or less permissive by using the following command:

```text
# chmod 0600 /var/log/audit/*
```

## 5.2.4.4 Ensure only authorized users own audit log files (Automated)

Level: L2 Server , L2 Workstation , STIG

Run the following command to configure the audit log files to be owned by the root
user:

```text
# [ -f /etc/audit/auditd.conf ] && find "$(dirname "$(awk -F "=" '/^\s*log_file\s*/ {print $2}' /etc/audit/auditd.conf | xargs)")" -type f ! -user root -exec chown root {} +
```

## 5.2.4.5 Ensure only authorized groups own audit log files (Automated)

Level: L2 Server , L2 Workstation , STIG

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

## 5.2.4.6 Ensure audit configuration files are 640 or more restrictive (Automated)

Level: L2

Run the following command to remove more permissive mode than 0640 from the audit
configuration files:

```text
# find /etc/audit/ -type f \( -name '*.conf' -o -name '*.rules' \) -exec chmod u-x,g-wx,o-rwx {} +
```

## 5.2.4.7 Ensure only authorized users own audit configuration files (Automated)

Level: L2 Server , L2 Workstation , STIG

Run the following command to change ownership to root user:

```text
# find /etc/audit/ -type f \( -name '*.conf' -o -name '*.rules' \) ! -user root -exec chown root {} +
find /etc/audit/rules.d/ -type f ! -user root -exec chown root {} +
```

## 5.2.4.8 Ensure only authorized groups own audit configuration files (Automated)

Level: L2 Server , L2 Workstation , STIG

Run the following commands to change group to root:

```text
# find /etc/audit/ -type f \( -name '*.conf' -o -name '*.rules' \) ! -group root -exec chgrp root {} +
# find /etc/audit/rules.d -type f ! -group root -exec chgrp root {} +
```

## 5.2.4.9 Ensure audit tools are 755 or more restrictive (Automated)

Level: L2

Run the following command to remove more permissive mode from the audit tools:

```text
# chmod go-w /sbin/auditctl /sbin/aureport /sbin/ausearch /sbin/autrace /sbin/auditd /sbin/augenrules
```

## 5.2.4.10 Ensure only authorized users own audit tools (Automated)

Level: L2

Run the following command to change the owner of the audit tools to the root user:

```text
# chown root /sbin/auditctl /sbin/aureport /sbin/ausearch /sbin/autrace /sbin/auditd /sbin/augenrules
```

## 5.2.4.11 Ensure only authorized groups own audit tools (Automated)

Level: L2 Server , L2 Workstation , STIG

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

Level: L1 Server , L1 Workstation , STIG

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

## 5.3.2 Ensure aide script to check file integrity is the default (Manual)

Level: STIG

The cron file for AIDE is fairly complex as it creates the report. This file is installed with
the "aide-common" package, and the default can be restored by copying it from the
package:
Download the original package to the /tmp dir:

```text
# cd /tmp; apt download aide-common
```

Extract the aide script to its original place:

```text
# dpkg-deb --fsys-tarfile /tmp/aide-common_*.deb | sudo tar -x ./usr/share/aide/config/cron.daily/aide -C /
```

Copy it to the cron.daily directory:

```text
# cp -f /usr/share/aide/config/cron.daily/aide /etc/cron.daily/aide
```

## 5.3.3 Ensure filesystem integrity is regularly checked (Automated)

Level: L1

If cron will be used to schedule and run aide check:
Run the following command:

```text
# crontab -u root -e
```

Add the following line to the crontab:

```text
0 5 * * * /usr/bin/aide.wrapper --config /etc/aide/aide.conf --check
```

OR If aidecheck.service and aidecheck.timer will be used to schedule and run aide
check:
Create or edit the file /etc/systemd/system/aidecheck.service and add the following
lines:

```text
[Unit]
Description=Aide Check
[Service]
Type=simple
ExecStart=/usr/bin/aide.wrapper --config /etc/aide/aide.conf --check [Install]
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

## 5.3.4 Ensure System Administrator are notified of changes to the baseline configuration or anomalies (Automated)

Level: STIG

Configure the operating system to notify designated personnel if baseline configurations
are changed in an unauthorized manner.
Modify the "SILENTREPORTS" parameter in the "/etc/default/aide" file with a value of
"no" if it does not already exist.

## 5.3.5 Ensure cryptographic mechanisms are used to protect the integrity of audit tools (Automated)

Level: L1

Add or update the following selection lines for to a file ending in .conf in the
/etc/aide/aide.conf.d/ or to /etc/aide/aide.conf to protect the integrity of the audit
tools:

```text
# Audit Tools
/sbin/auditctl p+i+n+u+g+s+b+acl+xattrs+sha512
/sbin/auditd p+i+n+u+g+s+b+acl+xattrs+sha512
/sbin/ausearch p+i+n+u+g+s+b+acl+xattrs+sha512
/sbin/aureport p+i+n+u+g+s+b+acl+xattrs+sha512
/sbin/autrace p+i+n+u+g+s+b+acl+xattrs+sha512
/sbin/augenrules p+i+n+u+g+s+b+acl+xattrs+sha512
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

Run one of the following commands to set ownership of /etc/shadow to root and group
to either root or shadow:

```text
# chown root:shadow /etc/shadow
  -OR-
# chown root:root /etc/shadow
```

Run the following command to remove excess permissions form /etc/shadow:

```text
# chmod u-x,g-wx,o-rwx /etc/shadow
```

## 6.1.6 Ensure permissions on /etc/shadow- are configured (Automated)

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

## 6.1.7 Ensure permissions on /etc/gshadow are configured (Automated)

Level: L1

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

## 6.1.8 Ensure permissions on /etc/gshadow- are configured (Automated)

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

## 6.1.9 Ensure permissions on /etc/shells are configured (Automated)

Level: L1

Run the following commands to remove excess permissions, set owner, and set group
on /etc/shells:

```text
# chmod u-x,go-wx /etc/shells
# chown root:root /etc/shells
```

## 6.1.10 Ensure permissions on /etc/opasswd are configured (Automated)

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
   a_path=(! -path "/run/user/*" -a ! -path "/proc/*" -a ! -path "*/containerd/*" -a ! -path "*/kubelet/pods/*" -a ! -path "/sys/kernel/security/apparmor/*" -a ! -path "/snap/*" -a ! -path "/sys/fs/cgroup/memory/*")
   while read -r l_bfs; do
      a_path+=( -a ! -path ""$l_bfs"/*")
   done < <(findmnt -Dkerno fstype,target | awk '$1 ~ /^\s*(nfs|proc|smb)/ {print $2}')
   # Populate array with files
   while IFS= read -r -d $'\0' l_file; do
      [ -e "$l_file" ] && a_arr+=("$(stat -Lc '%n^%#a' "$l_file")")
   done < <(find / \( "${a_path[@]}" \) \( -type f -o -type d \) -perm -0002 -print0
2>/dev/null)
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

## 6.1.14 Ensure system command files are group-owned by root (Automated)

Level: STIG

Configure the system commands to be protected from unauthorized access. Run the
following command:

```text
# find /bin /sbin /usr/bin /usr/sbin /usr/local/bin /usr/local/sbin ! -group root -type f ! -perm /2000 -exec chgrp root '{}' \;
```

## 6.1.15 Ensure system command files are owned by root (Automated)

Level: STIG

Configure the system commands and their respective parent directories to be protected
from unauthorized access. Run the following command:

```text
# find /bin /sbin /usr/bin /usr/sbin /usr/local/bin /usr/local/sbin ! -user root -type f -exec chown root '{}' \;
```

## 6.1.16 Ensure directories that contain system commands set to 0755 or more restrictive (Automated)

Level: STIG

Configure the system commands directories to be protected from unauthorized access.
Run the following command:

```text
# find /bin /sbin /usr/bin /usr/sbin /usr/local/bin /usr/local/sbin -perm /022 -type d -exec chmod -R 755 '{}' \;
```

## 6.1.17 Ensure system library directories are group-owned by root (Automated)

Level: STIG

Configure the system library directories to be protected from unauthorized access. Run
the following command:

```text
# find /lib /usr/lib /lib64 ! -group root -type d -exec chgrp root '{}' \;
```

## 6.1.18 Ensure system library files are group-owned by root (Automated)

Level: STIG

Configure the system library files to be protected from unauthorized access. Run the
following command:

```text
# find /lib /usr/lib /lib64 ! -group root -type f -exec chgrp root '{}' \;
```

## 6.1.19 Ensure system library directories are owned by root (Automated)

Level: STIG

Configure the library files and their respective parent directories to be protected from
unauthorized access. Run the following command:

```text
# find /lib /usr/lib /lib64 ! -user root -type d -exec chown root '{}' \;
```

## 6.1.20 Ensure directories that contain system commands are owned by root (Automated)

Level: STIG

Configure the system commands directories to be protected from unauthorized access.
Run the following command:

```text
# find /bin /sbin /usr/bin /usr/sbin /usr/local/bin /usr/local/sbin ! -user root -type d -exec chown root '{}' \;
```

## 6.1.21 Ensure system library files are owned by root (Automated)

Level: STIG

Configure the system library files to be protected from unauthorized access. Run the
following command:

```text
# find /lib /usr/lib /lib64 ! -user root -type f -exec chown root '{}' \;
```

## 6.1.22 Ensure directories that contain system commands are group-owned by root (Automated)

Level: STIG

Configure the system commands directories to be protected from unauthorized access.
Run the following command:

```text
# find /bin /sbin /usr/bin /usr/sbin /usr/local/bin /usr/local/sbin ! -group root -type d -exec chgrp root '{}' \;
```

## 6.1.23 Ensure system library directories are 0755 or more restrictive (Automated)

Level: STIG

Configure the shared library directories to be protected from unauthorized access. Run
the following command:

```text
# find /lib /lib64 /usr/lib -perm /022 -type d -exec chmod 755 '{}' \;
```

## 6.1.24 Ensure system library files are 0755 or more restrictive (Automated)

Level: STIG

Configure the library files to be protected from unauthorized access. Run the following
command:

```text
# find /lib /lib64 /usr/lib -perm /022 -type f -exec chmod 755 '{}' \;
```

## 6.2.1 Ensure accounts in /etc/passwd use shadowed passwords (Automated)

Level: L1

Run the following command to set accounts to use shadowed passwords:

```text
# sed -e 's/^\([a-zA-Z0-9_]*\):[^:]*:/\1:x:/' -i /etc/passwd
```

Investigate to determine if the account is logged in and what it is being used for, to
determine if it needs to be forced off.

## 6.2.2 Ensure /etc/shadow password fields are not empty (Automated)

Level: L1 Server , L1 Workstation , STIG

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

## 6.2.5 Ensure no duplicate UIDs exist (Automated)

Level: L1 Server , L1 Workstation , STIG

Based on the results of the audit script, establish unique UIDs and review all files owned
by the shared UIDs to determine which UID they are supposed to belong to.

## 6.2.6 Ensure no duplicate GIDs exist (Automated)

Level: L1

Based on the results of the audit script, establish unique GIDs and review all files
owned by the shared GID to determine which group they are supposed to belong to.

## 6.2.7 Ensure no duplicate user names exist (Automated)

Level: L1

Based on the results of the audit script, establish unique user names for the users. File
ownerships will automatically reflect the change as long as the users have unique UIDs.

## 6.2.8 Ensure no duplicate group names exist (Automated)

Level: L1

Based on the results of the audit script, establish unique names for the user groups. File
group ownerships will automatically reflect the change as long as the groups have
unique GIDs.

## 6.2.9 Ensure root PATH Integrity (Automated)

Level: L1

Correct or justify any items discovered in the Audit step.

## 6.2.10 Ensure root is the only UID 0 account (Automated)

Level: L1

Remove any users other than root with UID 0 or assign them a new UID if appropriate.

## 6.2.11 Ensure local interactive user home directories are configured (Automated)

Level: L1

If a local interactive users' home directory is undefined and/or doesn't exist, follow local
site policy and perform one of the following:
• Lock the user account
• Remove the user from the system
• create a directory for the user. If undefined, edit /etc/passwd and add the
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

## 6.2.12 Ensure local interactive user dot files access is configured (Automated)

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
