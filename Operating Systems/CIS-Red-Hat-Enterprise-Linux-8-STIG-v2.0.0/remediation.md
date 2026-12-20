# Remediation steps - CIS Red Hat Enterprise Linux 8 STIG Benchmark v2.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1.1.1 Ensure cramfs kernel module is not available (Automated)

Level: L1 Server , L1 Workstation , STIG

Run the following script to unload and disable the cramfs module:
- IF - the cramfs kernel module is available in ANY installed kernel:
• Create a file ending in .conf with install cramfs /bin/false in the
/etc/modprobe.d/ directory
• Create a file ending in .conf with blacklist cramfs in the /etc/modprobe.d/
directory
• Run modprobe -r cramfs 2\>/dev/null; rmmod cramfs 2\>/dev/null to
remove cramfs from the kernel
- IF - the cramfs kernel module is not available on the system, or pre-compiled into the
kernel, no remediation is necessary

```text
#!/usr/bin/env bash
{
   a_output2=() a_output3=() l_dl="" l_mod_name="cramfs" l_mod_type="fs"
   l_mod_path="$(readlink -f /lib/modules/**/kernel/$l_mod_type | sort -u)"
   f_module_fix()
   {
      l_dl="y" a_showconfig=()
      while IFS= read -r l_showconfig; do
         a_showconfig+=("$l_showconfig")
      done < <(modprobe --showconfig | grep -P --'\b(install|blacklist)\h+'"${l_mod_chk_name//-/_}"'\b')
      if  lsmod | grep "$l_mod_chk_name" &> /dev/null; then
         a_output2+=(" - unloading kernel module: \"$l_mod_name\"")
         modprobe -r "$l_mod_chk_name" 2>/dev/null; rmmod "$l_mod_name"
2>/dev/null
      fi
      if ! grep -Pq -- '\binstall\h+'"${l_mod_chk_name//-/_}"'\h+(\/usr)?\/bin\/(true|false)\b' <<< "${a_showconfig[*]}"; then
         a_output2+=(" - setting kernel  module: \"$l_mod_name\" to \"$(readlink -f /bin/false)\"")
         printf '%s\n' "install $l_mod_chk_name $(readlink -f /bin/false)" >> /etc/modprobe.d/"$l_mod_name".conf
      fi
      if ! grep -Pq -- '\bblacklist\h+'"${l_mod_chk_name//-/_}"'\b' <<< "${a_showconfig[*]}"; then
         a_output2+=(" - denylisting kernel module: \"$l_mod_name\"")
         printf '%s\n' "blacklist $l_mod_chk_name" >> /etc/modprobe.d/"$l_mod_name".conf
      fi
   }
   for l_mod_base_directory in $l_mod_path; do # Check if the module exists on the system
      if [ -d "$l_mod_base_directory/${l_mod_name/-/\/}" ] && [ -n "$(ls -A "$l_mod_base_directory/${l_mod_name/-/\/}")" ]; then
         a_output3+=("  - \"$l_mod_base_directory\"")
         l_mod_chk_name="$l_mod_name"
         [[ "$l_mod_name" =~ overlay ]] && l_mod_chk_name="${l_mod_name::-2}"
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

## 1.1.1.2 Ensure freevxfs kernel module is not available (Automated)

Level: L1

Run the following script to unload and disable the freevxfs module:
- IF - the freevxfs kernel module is available in ANY installed kernel:
• Create a file ending in .conf with install freevxfs /bin/false in the
/etc/modprobe.d/ directory
• Create a file ending in .conf with blacklist freevxfs in the
/etc/modprobe.d/ directory
• Run modprobe -r freevxfs 2\>/dev/null; rmmod freevxfs 2\>/dev/null
to remove freevxfs from the kernel
- IF - the freevxfs kernel module is not available on the system, or pre-compiled into
the kernel, no remediation is necessary

```text
#!/usr/bin/env bash
{
   a_output2=() a_output3=() l_dl="" l_mod_name="freevxfs" l_mod_type="fs"
   l_mod_path="$(readlink -f /lib/modules/**/kernel/$l_mod_type | sort -u)"
   f_module_fix()
   {
      l_dl="y" a_showconfig=()
      while IFS= read -r l_showconfig; do
         a_showconfig+=("$l_showconfig")
      done < <(modprobe --showconfig | grep -P --'\b(install|blacklist)\h+'"${l_mod_chk_name//-/_}"'\b')
      if  lsmod | grep "$l_mod_chk_name" &> /dev/null; then
         a_output2+=(" - unloading kernel module: \"$l_mod_name\"")
         modprobe -r "$l_mod_chk_name" 2>/dev/null; rmmod "$l_mod_name"
2>/dev/null
      fi
      if ! grep -Pq -- '\binstall\h+'"${l_mod_chk_name//-/_}"'\h+(\/usr)?\/bin\/(true|false)\b' <<< "${a_showconfig[*]}"; then
         a_output2+=(" - setting kernel  module: \"$l_mod_name\" to \"$(readlink -f /bin/false)\"")
         printf '%s\n' "install $l_mod_chk_name $(readlink -f /bin/false)" >> /etc/modprobe.d/"$l_mod_name".conf
      fi
      if ! grep -Pq -- '\bblacklist\h+'"${l_mod_chk_name//-/_}"'\b' <<< "${a_showconfig[*]}"; then
         a_output2+=(" - denylisting kernel module: \"$l_mod_name\"")
         printf '%s\n' "blacklist $l_mod_chk_name" >> /etc/modprobe.d/"$l_mod_name".conf
      fi
   }
   for l_mod_base_directory in $l_mod_path; do # Check if the module exists on the system
      if [ -d "$l_mod_base_directory/${l_mod_name/-/\/}" ] && [ -n "$(ls -A "$l_mod_base_directory/${l_mod_name/-/\/}")" ]; then
         a_output3+=("  - \"$l_mod_base_directory\"")
         l_mod_chk_name="$l_mod_name"
         [[ "$l_mod_name" =~ overlay ]] && l_mod_chk_name="${l_mod_name::-2}"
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

## 1.1.1.3 Ensure hfs kernel module is not available (Automated)

Level: L1

Run the following script to unload and disable the hfs module:
- IF - the hfs kernel module is available in ANY installed kernel:
• Create a file ending in .conf with install hfs /bin/false in the
/etc/modprobe.d/ directory
• Create a file ending in .conf with blacklist hfs in the /etc/modprobe.d/
directory
• Run modprobe -r hfs 2\>/dev/null; rmmod hfs 2\>/dev/null to remove
hfs from the kernel
- IF - the hfs kernel module is not available on the system, or pre-compiled into the
kernel, no remediation is necessary

```text
#!/usr/bin/env bash
{
   a_output2=() a_output3=() l_dl="" l_mod_name="hfs" l_mod_type="fs"
   l_mod_path="$(readlink -f /lib/modules/**/kernel/$l_mod_type | sort -u)"
   f_module_fix()
   {
      l_dl="y" a_showconfig=()
      while IFS= read -r l_showconfig; do
         a_showconfig+=("$l_showconfig")
      done < <(modprobe --showconfig | grep -P --'\b(install|blacklist)\h+'"${l_mod_chk_name//-/_}"'\b')
      if  lsmod | grep "$l_mod_chk_name" &> /dev/null; then
         a_output2+=(" - unloading kernel module: \"$l_mod_name\"")
         modprobe -r "$l_mod_chk_name" 2>/dev/null; rmmod "$l_mod_name"
2>/dev/null
      fi
      if ! grep -Pq -- '\binstall\h+'"${l_mod_chk_name//-/_}"'\h+(\/usr)?\/bin\/(true|false)\b' <<< "${a_showconfig[*]}"; then
         a_output2+=(" - setting kernel  module: \"$l_mod_name\" to \"$(readlink -f /bin/false)\"")
         printf '%s\n' "install $l_mod_chk_name $(readlink -f /bin/false)" >> /etc/modprobe.d/"$l_mod_name".conf
      fi
      if ! grep -Pq -- '\bblacklist\h+'"${l_mod_chk_name//-/_}"'\b' <<< "${a_showconfig[*]}"; then
         a_output2+=(" - denylisting kernel module: \"$l_mod_name\"")
         printf '%s\n' "blacklist $l_mod_chk_name" >> /etc/modprobe.d/"$l_mod_name".conf
      fi
   }
   for l_mod_base_directory in $l_mod_path; do # Check if the module exists on the system
      if [ -d "$l_mod_base_directory/${l_mod_name/-/\/}" ] && [ -n "$(ls -A "$l_mod_base_directory/${l_mod_name/-/\/}")" ]; then
         a_output3+=("  - \"$l_mod_base_directory\"")
         l_mod_chk_name="$l_mod_name"
         [[ "$l_mod_name" =~ overlay ]] && l_mod_chk_name="${l_mod_name::-2}"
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

## 1.1.1.4 Ensure hfsplus kernel module is not available (Automated)

Level: L1

Run the following script to unload and disable the hfsplus module:
- IF - the hfsplus kernel module is available in ANY installed kernel:
• Create a file ending in .conf with install hfsplus /bin/false in the
/etc/modprobe.d/ directory
• Create a file ending in .conf with blacklist hfsplus in the
/etc/modprobe.d/ directory
• Run modprobe -r hfsplus 2\>/dev/null; rmmod hfsplus 2\>/dev/null to
remove hfsplus from the kernel
- IF - the hfsplus kernel module is not available on the system, or pre-compiled into the
kernel, no remediation is necessary

```text
#!/usr/bin/env bash
{
   a_output2=() a_output3=() l_dl="" l_mod_name="hfsplus" l_mod_type="fs"
   l_mod_path="$(readlink -f /lib/modules/**/kernel/$l_mod_type | sort -u)"
   f_module_fix()
   {
      l_dl="y" a_showconfig=()
      while IFS= read -r l_showconfig; do
         a_showconfig+=("$l_showconfig")
      done < <(modprobe --showconfig | grep -P --'\b(install|blacklist)\h+'"${l_mod_chk_name//-/_}"'\b')
      if  lsmod | grep "$l_mod_chk_name" &> /dev/null; then
         a_output2+=(" - unloading kernel module: \"$l_mod_name\"")
         modprobe -r "$l_mod_chk_name" 2>/dev/null; rmmod "$l_mod_name"
2>/dev/null
      fi
      if ! grep -Pq -- '\binstall\h+'"${l_mod_chk_name//-/_}"'\h+(\/usr)?\/bin\/(true|false)\b' <<< "${a_showconfig[*]}"; then
         a_output2+=(" - setting kernel  module: \"$l_mod_name\" to \"$(readlink -f /bin/false)\"")
         printf '%s\n' "install $l_mod_chk_name $(readlink -f /bin/false)" >> /etc/modprobe.d/"$l_mod_name".conf
      fi
      if ! grep -Pq -- '\bblacklist\h+'"${l_mod_chk_name//-/_}"'\b' <<< "${a_showconfig[*]}"; then
         a_output2+=(" - denylisting kernel module: \"$l_mod_name\"")
         printf '%s\n' "blacklist $l_mod_chk_name" >> /etc/modprobe.d/"$l_mod_name".conf
      fi
   }
   for l_mod_base_directory in $l_mod_path; do # Check if the module exists on the system
      if [ -d "$l_mod_base_directory/${l_mod_name/-/\/}" ] && [ -n "$(ls -A "$l_mod_base_directory/${l_mod_name/-/\/}")" ]; then
         a_output3+=("  - \"$l_mod_base_directory\"")
         l_mod_chk_name="$l_mod_name"
         [[ "$l_mod_name" =~ overlay ]] && l_mod_chk_name="${l_mod_name::-2}"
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

## 1.1.1.5 Ensure jffs2 kernel module is not available (Automated)

Level: L1

Run the following script to unload and disable the jffs2 module:
- IF - the jffs2 kernel module is available in ANY installed kernel:
• Create a file ending in .conf with install jffs2 /bin/false in the
/etc/modprobe.d/ directory
• Create a file ending in .conf with blacklist jffs2 in the /etc/modprobe.d/
directory
• Run modprobe -r jffs2 2\>/dev/null; rmmod jffs2 2\>/dev/null to
remove jffs2 from the kernel
- IF - the jffs2 kernel module is not available on the system, or pre-compiled into the
kernel, no remediation is necessary

```text
#!/usr/bin/env bash
{
   a_output2=() a_output3=() l_dl="" l_mod_name="jffs2" l_mod_type="fs"
   l_mod_path="$(readlink -f /lib/modules/**/kernel/$l_mod_type | sort -u)"
   f_module_fix()
   {
      l_dl="y" a_showconfig=()
      while IFS= read -r l_showconfig; do
         a_showconfig+=("$l_showconfig")
      done < <(modprobe --showconfig | grep -P --'\b(install|blacklist)\h+'"${l_mod_chk_name//-/_}"'\b')
      if  lsmod | grep "$l_mod_chk_name" &> /dev/null; then
         a_output2+=(" - unloading kernel module: \"$l_mod_name\"")
         modprobe -r "$l_mod_chk_name" 2>/dev/null; rmmod "$l_mod_name"
2>/dev/null
      fi
      if ! grep -Pq -- '\binstall\h+'"${l_mod_chk_name//-/_}"'\h+(\/usr)?\/bin\/(true|false)\b' <<< "${a_showconfig[*]}"; then
         a_output2+=(" - setting kernel  module: \"$l_mod_name\" to \"$(readlink -f /bin/false)\"")
         printf '%s\n' "install $l_mod_chk_name $(readlink -f /bin/false)" >> /etc/modprobe.d/"$l_mod_name".conf
      fi
      if ! grep -Pq -- '\bblacklist\h+'"${l_mod_chk_name//-/_}"'\b' <<< "${a_showconfig[*]}"; then
         a_output2+=(" - denylisting kernel module: \"$l_mod_name\"")
         printf '%s\n' "blacklist $l_mod_chk_name" >> /etc/modprobe.d/"$l_mod_name".conf
      fi
   }
   for l_mod_base_directory in $l_mod_path; do # Check if the module exists on the system
      if [ -d "$l_mod_base_directory/${l_mod_name/-/\/}" ] && [ -n "$(ls -A "$l_mod_base_directory/${l_mod_name/-/\/}")" ]; then
         a_output3+=("  - \"$l_mod_base_directory\"")
         l_mod_chk_name="$l_mod_name"
         [[ "$l_mod_name" =~ overlay ]] && l_mod_chk_name="${l_mod_name::-2}"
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

## 1.1.1.6 Ensure overlayfs kernel module is not available (Automated)

Level: L2

Run the following script to unload and disable the overlayfs module:
- IF - the overlayfs kernel module is available in ANY installed kernel:
• Create a file ending in .conf with install overlayfs /bin/false in the
/etc/modprobe.d/ directory
• Create a file ending in .conf with blacklist overlayfs in the
/etc/modprobe.d/ directory
• Run modprobe -r overlay 2\>/dev/null; rmmod overlay 2\>/dev/null to
remove overlayfs from the kernel
- IF - the overlayfs kernel module is not available on the system, or pre-compiled into
the kernel, no remediation is necessary

```text
#!/usr/bin/env bash
{
   a_output2=() a_output3=() l_dl="" l_mod_name="overlayfs" l_mod_type="fs"
   l_mod_path="$(readlink -f /lib/modules/**/kernel/$l_mod_type | sort -u)"
   f_module_fix()
   {
      l_dl="y" a_showconfig=()
      while IFS= read -r l_showconfig; do
         a_showconfig+=("$l_showconfig")
      done < <(modprobe --showconfig | grep -P --'\b(install|blacklist)\h+'"${l_mod_chk_name//-/_}"'\b')
      if  lsmod | grep "$l_mod_chk_name" &> /dev/null; then
         a_output2+=(" - unloading kernel module: \"$l_mod_name\"")
         modprobe -r "$l_mod_chk_name" 2>/dev/null; rmmod "$l_mod_name"
2>/dev/null
      fi
      if ! grep -Pq -- '\binstall\h+'"${l_mod_chk_name//-/_}"'\h+(\/usr)?\/bin\/(true|false)\b' <<< "${a_showconfig[*]}"; then
         a_output2+=(" - setting kernel  module: \"$l_mod_name\" to \"$(readlink -f /bin/false)\"")
         printf '%s\n' "install $l_mod_chk_name $(readlink -f /bin/false)" >> /etc/modprobe.d/"$l_mod_name".conf
      fi
      if ! grep -Pq -- '\bblacklist\h+'"${l_mod_chk_name//-/_}"'\b' <<< "${a_showconfig[*]}"; then
         a_output2+=(" - denylisting kernel module: \"$l_mod_name\"")
         printf '%s\n' "blacklist $l_mod_chk_name" >> /etc/modprobe.d/"$l_mod_name".conf
      fi
   }
   for l_mod_base_directory in $l_mod_path; do # Check if the module exists on the system
      if [ -d "$l_mod_base_directory/${l_mod_name/-/\/}" ] && [ -n "$(ls -A "$l_mod_base_directory/${l_mod_name/-/\/}")" ]; then
         a_output3+=("  - \"$l_mod_base_directory\"")
         l_mod_chk_name="$l_mod_name"
         [[ "$l_mod_name" =~ overlay ]] && l_mod_chk_name="${l_mod_name::-2}"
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

## 1.1.1.7 Ensure squashfs kernel module is not available (Automated)

Level: L2

Run the following script to unload and disable the udf module:
- IF - the squashfs kernel module is available in ANY installed kernel:
• Create a file ending in .conf with install squashfs /bin/false in the
/etc/modprobe.d/ directory
• Create a file ending in .conf with blacklist squashfs in the
/etc/modprobe.d/ directory
• Run modprobe -r squashfs 2\>/dev/null; rmmod squashfs 2\>/dev/null
to remove squashfs from the kernel
- IF - the squashfs kernel module is not available on the system, or pre-compiled into
the kernel, no remediation is necessary

```text
#!/usr/bin/env bash
{
   a_output2=() a_output3=() l_dl="" l_mod_name="squashfs" l_mod_type="fs"
   l_mod_path="$(readlink -f /lib/modules/**/kernel/$l_mod_type | sort -u)"
   f_module_fix()
   {
      l_dl="y" a_showconfig=()
      while IFS= read -r l_showconfig; do
         a_showconfig+=("$l_showconfig")
      done < <(modprobe --showconfig | grep -P --'\b(install|blacklist)\h+'"${l_mod_chk_name//-/_}"'\b')
      if  lsmod | grep "$l_mod_chk_name" &> /dev/null; then
         a_output2+=(" - unloading kernel module: \"$l_mod_name\"")
         modprobe -r "$l_mod_chk_name" 2>/dev/null; rmmod "$l_mod_name"
2>/dev/null
      fi
      if ! grep -Pq -- '\binstall\h+'"${l_mod_chk_name//-/_}"'\h+(\/usr)?\/bin\/(true|false)\b' <<< "${a_showconfig[*]}"; then
         a_output2+=(" - setting kernel  module: \"$l_mod_name\" to \"$(readlink -f /bin/false)\"")
         printf '%s\n' "install $l_mod_chk_name $(readlink -f /bin/false)" >> /etc/modprobe.d/"$l_mod_name".conf
      fi
      if ! grep -Pq -- '\bblacklist\h+'"${l_mod_chk_name//-/_}"'\b' <<< "${a_showconfig[*]}"; then
         a_output2+=(" - denylisting kernel module: \"$l_mod_name\"")
         printf '%s\n' "blacklist $l_mod_chk_name" >> /etc/modprobe.d/"$l_mod_name".conf
      fi
   }
   for l_mod_base_directory in $l_mod_path; do # Check if the module exists on the system
      if [ -d "$l_mod_base_directory/${l_mod_name/-/\/}" ] && [ -n "$(ls -A "$l_mod_base_directory/${l_mod_name/-/\/}")" ]; then
         a_output3+=("  - \"$l_mod_base_directory\"")
         l_mod_chk_name="$l_mod_name"
         [[ "$l_mod_name" =~ overlay ]] && l_mod_chk_name="${l_mod_name::-2}"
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

## 1.1.1.8 Ensure udf kernel module is not available (Automated)

Level: L2

Run the following script to unload and disable the udf module:
- IF - the udf kernel module is available in ANY installed kernel:
• Create a file ending in .conf with install udf /bin/false in the
/etc/modprobe.d/ directory
• Create a file ending in .conf with blacklist udf in the /etc/modprobe.d/
directory
• Run modprobe -r udf 2\>/dev/null; rmmod udf 2\>/dev/null to remove
udf from the kernel
- IF - the udf kernel module is not available on the system, or pre-compiled into the
kernel, no remediation is necessary

```text
#!/usr/bin/env bash
{
   a_output2=() a_output3=() l_dl="" l_mod_name="udf" l_mod_type="fs"
   l_mod_path="$(readlink -f /lib/modules/**/kernel/$l_mod_type | sort -u)"
   f_module_fix()
   {
      l_dl="y" a_showconfig=()
      while IFS= read -r l_showconfig; do
         a_showconfig+=("$l_showconfig")
      done < <(modprobe --showconfig | grep -P --'\b(install|blacklist)\h+'"${l_mod_chk_name//-/_}"'\b')
      if  lsmod | grep "$l_mod_chk_name" &> /dev/null; then
         a_output2+=(" - unloading kernel module: \"$l_mod_name\"")
         modprobe -r "$l_mod_chk_name" 2>/dev/null; rmmod "$l_mod_name"
2>/dev/null
      fi
      if ! grep -Pq -- '\binstall\h+'"${l_mod_chk_name//-/_}"'\h+(\/usr)?\/bin\/(true|false)\b' <<< "${a_showconfig[*]}"; then
         a_output2+=(" - setting kernel  module: \"$l_mod_name\" to \"$(readlink -f /bin/false)\"")
         printf '%s\n' "install $l_mod_chk_name $(readlink -f /bin/false)" >> /etc/modprobe.d/"$l_mod_name".conf
      fi
      if ! grep -Pq -- '\bblacklist\h+'"${l_mod_chk_name//-/_}"'\b' <<< "${a_showconfig[*]}"; then
         a_output2+=(" - denylisting kernel module: \"$l_mod_name\"")
         printf '%s\n' "blacklist $l_mod_chk_name" >> /etc/modprobe.d/"$l_mod_name".conf
      fi
   }
   for l_mod_base_directory in $l_mod_path; do # Check if the module exists on the system
      if [ -d "$l_mod_base_directory/${l_mod_name/-/\/}" ] && [ -n "$(ls -A "$l_mod_base_directory/${l_mod_name/-/\/}")" ]; then
         a_output3+=("  - \"$l_mod_base_directory\"")
         l_mod_chk_name="$l_mod_name"
         [[ "$l_mod_name" =~ overlay ]] && l_mod_chk_name="${l_mod_name::-2}"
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

## 1.1.1.9 Ensure usb-storage kernel module is not available (Automated)

Level: L1 Server , L2 Workstation , STIG

Run the following script to unload and disable the usb-storage module:
- IF - the usb-storage kernel module is available in ANY installed kernel:
• Create a file ending in .conf with install usb-storage /bin/false in the
/etc/modprobe.d/ directory
• Create a file ending in .conf with blacklist usb-storage in the
/etc/modprobe.d/ directory
• Run modprobe -r usb-storage 2\>/dev/null; rmmod usb-storage
2\>/dev/null to remove usb-storage from the kernel
- IF - the usb-storage kernel module is not available on the system, or pre-compiled
into the kernel, no remediation is necessary

```text
#!/usr/bin/env bash
{
   a_output2=() a_output3=() l_dl="" l_mod_name="usb-storage" l_mod_type="drivers"
   l_mod_path="$(readlink -f /lib/modules/**/kernel/$l_mod_type | sort -u)"
   f_module_fix()
   {
      l_dl="y" a_showconfig=()
      while IFS= read -r l_showconfig; do
         a_showconfig+=("$l_showconfig")
      done < <(modprobe --showconfig | grep -P --'\b(install|blacklist)\h+'"${l_mod_chk_name//-/_}"'\b')
      if  lsmod | grep "$l_mod_chk_name" &> /dev/null; then
         a_output2+=(" - unloading kernel module: \"$l_mod_name\"")
         modprobe -r "$l_mod_chk_name" 2>/dev/null; rmmod "$l_mod_name"
2>/dev/null
      fi
      if ! grep -Pq -- '\binstall\h+'"${l_mod_chk_name//-/_}"'\h+(\/usr)?\/bin\/(true|false)\b' <<< "${a_showconfig[*]}"; then
         a_output2+=(" - setting kernel  module: \"$l_mod_name\" to \"$(readlink -f /bin/false)\"")
         printf '%s\n' "install $l_mod_chk_name $(readlink -f /bin/false)" >> /etc/modprobe.d/"$l_mod_name".conf
      fi
      if ! grep -Pq -- '\bblacklist\h+'"${l_mod_chk_name//-/_}"'\b' <<< "${a_showconfig[*]}"; then
         a_output2+=(" - denylisting kernel module: \"$l_mod_name\"")
         printf '%s\n' "blacklist $l_mod_chk_name" >> /etc/modprobe.d/"$l_mod_name".conf
      fi
   }
   for l_mod_base_directory in $l_mod_path; do # Check if the module exists on the system
      if [ -d "$l_mod_base_directory/${l_mod_name/-/\/}" ] && [ -n "$(ls -A "$l_mod_base_directory/${l_mod_name/-/\/}")" ]; then
         a_output3+=("  - \"$l_mod_base_directory\"")
         l_mod_chk_name="$l_mod_name"
         [[ "$l_mod_name" =~ overlay ]] && l_mod_chk_name="${l_mod_name::-2}"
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

## 1.1.1.10 Ensure unused filesystems kernel modules are not available (Manual)

Level: L1

- IF - the module is available in the running kernel:
• Unload the filesystem kernel module from the kernel
• Create a file ending in .conf with install filesystem kernel modules /bin/false
in the /etc/modprobe.d/ directory
• Create a file ending in .conf with deny list filesystem kernel modules in the
/etc/modprobe.d/ directory
WARNING: unloading, disabling or denylisting filesystem modules that are in use on the
system maybe FATAL. It is extremely important to thoroughly review the filesystems
returned by the audit before following the remediation procedure.
Example of unloading the gfs2kernel module:

```text
# modprobe -r gfs2 2>/dev/null
# rmmod gfs2 2>/dev/null
```

Example of fully disabling the gfs2 kernel module:

```text
# printf '%s\n' "blacklist gfs2" "install gfs2 /bin/false" >> /etc/modprobe.d/gfs2.conf
```

Note:
• Disabling a kernel module by modifying the command above for each unused
filesystem kernel module
• The example gfs2 must be updated with the appropriate module name for the
command or example script bellow to run correctly.
Below is an example Script that can be modified to use on various filesystem
kernel modules manual remediation process:
Example Script

```text
#!/usr/bin/env bash
{
   a_output2=(); a_output3=(); l_dl="" # Initialize arrays and clear variables
   l_mod_name="gfs2" # set module name
   l_mod_type="fs" # set module type
   l_mod_path="$(readlink -f /lib/modules/**/kernel/$l_mod_type | sort -u)"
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

## 1.1.1.11 Ensure the operating system disables the ability to load the firewire-core kernel module (Automated)

Level: STIG

Configure the operating system to disable the ability to use the firewire-core kernel
module.
Add or update the following lines in the file "/etc/modprobe.d/blacklist.conf":

```text
install firewire-core /bin/false
blacklist firewire-core
```

Reboot the system for the settings to take effect.

## 1.1.1.12 Ensure a camera is not installed (Automated)

Level: STIG

Configure the operating system to disable the built-in or attached camera when not in
use
Build or modify the "/etc/modprobe.d/blacklist.conf" file by using the following example:

```text
##Disable WebCam
install uvcvideo /bin/false
blacklist uvcvideo
```

Reboot the system for the settings to take effect.

## 1.1.2.1.1 Ensure /tmp is a separate partition (Automated)

Level: L1 Server , L1 Workstation , STIG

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

Level: L1 Server , L1 Workstation , STIG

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

Level: L1 Server , L1 Workstation , STIG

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

Level: L1 Server , L1 Workstation , STIG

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

Level: L1 Server , L1 Workstation , STIG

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

Level: L1 Server , L1 Workstation , STIG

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

Level: L1 Server , L1 Workstation , STIG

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

## 1.1.2.3.4 Ensure a separate file system/partition has been created for non-privileged local interactive user home directories (Automated)

Level: STIG

Migrate the "/home" directory onto a separate file system/partition.

## 1.1.2.3.5 Ensure file systems that contain user home directories are mounted with the nosuid option (Automated)

Level: STIG

Configure "/etc/fstab" to use the "nosuid" option on file systems that contain user home
directories for interactive users.

## 1.1.2.3.6 Ensure file systems that contain user home directories are mounted with the "noexec" option (Automated)

Level: STIG

Configure the "/etc/fstab" to use the "noexec" option on file systems that contain user
home directories for interactive users.

## 1.1.2.4.1 Ensure separate partition exists for /var (Automated)

Level: L2 Server , L2 Workstation , STIG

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

Level: L2 Server , L2 Workstation , STIG

For new installations, during installation create a custom partition setup and specify a
separate partition for /var/tmp.
For systems that were previously installed, create a new partition and configure
/etc/fstab as appropriate.

## 1.1.2.5.2 Ensure nodev option set on /var/tmp partition (Automated)

Level: L1 Server , L1 Workstation , STIG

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

Level: L1 Server , L1 Workstation , STIG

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

Level: L1 Server , L1 Workstation , STIG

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

Level: L2 Server , L2 Workstation , STIG

For new installations, during installation create a custom partition setup and specify a
separate partition for /var/log .
For systems that were previously installed, create a new partition and configure
/etc/fstab as appropriate.

## 1.1.2.6.2 Ensure nodev option set on /var/log partition (Automated)

Level: L1 Server , L1 Workstation , STIG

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

Level: L1 Server , L1 Workstation , STIG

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

Level: L1 Server , L1 Workstation , STIG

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

Level: L2 Server , L2 Workstation , STIG

For new installations, during installation create a custom partition setup and specify a
separate partition for /var/log/audit.
For systems that were previously installed, create a new partition and configure
/etc/fstab as appropriate.

## 1.1.2.7.2 Ensure nodev option set on /var/log/audit partition (Automated)

Level: L1 Server , L1 Workstation , STIG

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

Level: L1 Server , L1 Workstation , STIG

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

Level: L1 Server , L1 Workstation , STIG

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

## 1.1.2.8.1 Ensure the "/boot" directory is mounted with the "nosuid" option (Automated)

Level: STIG

Configure the "/etc/fstab" to use the "nosuid" option on the /boot directory.

## 1.1.2.9.1 Ensure the "/boot/efi" directory is mounted with the "nosuid" option (Automated)

Level: STIG

Configure the "/etc/fstab" to use the "nosuid" option on the "/boot/efi" directory.

## 1.1.2.10.1 Ensure file systems that are being NFS-imported are mounted with the "nodev" option (Automated)

Level: STIG

Configure the "/etc/fstab" to use the "nodev" option on file systems that are being
imported via NFS.

## 1.1.2.10.2 Ensure file systems being imported via NFS are mounted with the "nosuid" option (Automated)

Level: STIG

Configure the "/etc/fstab" to use the "nosuid" option on file systems that are being
imported via NFS.

## 1.1.2.10.3 Ensure file systems being imported via NFS are mounted with the "noexec" option (Automated)

Level: STIG

Configure the "/etc/fstab" to use the "noexec" option on file systems that are being
imported via NFS.

## 1.1.2.11.1 Ensure nodev option set on removable media partitions (Manual)

Level: L1 Server , L1 Workstation , STIG

Edit the /etc/fstab file and add nodev to the fourth field (mounting options) of all
removable media partitions. Look for entries that have mount points that contain words
such as floppy or cdrom. See the fstab(5) manual page for more information.

## 1.1.2.11.2 Ensure nosuid option set on removable media partitions (Manual)

Level: L1 Server , L1 Workstation , STIG

Edit the /etc/fstab file and add nosuid to the fourth field (mounting options) of all
removable media partitions. Look for entries that have mount points that contain words
such as floppy or cdrom. See the fstab(5) manual page for more information.

## 1.1.2.11.3 Ensure noexec option set on removable media partitions (Manual)

Level: L1 Server , L1 Workstation , STIG

Edit the /etc/fstab file and add noexec to the fourth field (mounting options) of all
removable media partitions. Look for entries that have mount points that contain words
such as floppy or cdrom. See the fstab(5) manual page for more information.

## 1.1.2.12 Ensure all non-root local partitions are mounted with the "nodev" option (Automated)

Level: STIG

Configure the "/etc/fstab" to use the "nodev" option on all non-root local partitions.

## 1.1.3.1 Ensure all information at rest is encrypted (Manual)

Level: STIG

Configure the operating system to prevent unauthorized modification of all information
at rest by using disk encryption.
Encrypting a partition in an already installed system is more difficult, because existing
partitions will need to be resized and changed. To encrypt an entire partition, dedicate a
partition for encryption in the partition layout.

## 1.2.1.1 Ensure GPG keys are configured (Manual)

Level: L1

Update your package manager GPG keys in accordance with site policy.

## 1.2.1.2 Ensure gpgcheck is globally activated (Automated)

Level: L1 Server , L1 Workstation , STIG

Edit /etc/dnf/dnf.conf and set gpgcheck=1:
Example

```text
# sed -i 's/^gpgcheck\s*=\s*.*/gpgcheck=1/' /etc/dnf/dnf.conf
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

## 1.2.1.5 Ensure DNF is configured to perform a signature check on local packages (Automated)

Level: STIG

Configure the operating system to remove all software components after updated
versions have been installed.
Set the "localpkg_gpgcheck" option to "True" in the "/etc/dnf/dnf.conf" file:

```text
localpkg_gpgcheck=True
```

## 1.2.1.6 Ensure cryptographic verification of vendor software packages (Manual)

Level: STIG

Install Red Hat package-signing keys on the system and verify their fingerprints match
vendor values.
Insert RHEL 8 installation disc or attach RHEL 8 installation image to the system. Mount
the disc or image to make the contents accessible inside the system.
Assuming the mounted location is /media/cdrom, use the following command to copy
Red Hat GPG key file onto the system:

```text
# cp /media/cdrom/RPM-GPG-KEY-redhat-release /etc/pki/rpm-gpg/
```

Import Red Hat GPG keys from key file into system keyring:

```text
# rpm --import /etc/pki/rpm-gpg/RPM-GPG-KEY-redhat-release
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

## 1.2.2.2 Ensure vendor packaged system security patches and updates are installed (Manual)

Level: STIG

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

## 1.2.2.3 Ensure Operating System is a vendor-supported release (Manual)

Level: STIG

Upgrade to a supported version of the Operating System (OS)
Run the following command to install the latest patches:

```text
# dnf update
```

## 1.2.2.4 Ensure the operating system removes all software components after updated versions have been installed (Automated)

Level: STIG

Configure the operating system to remove all software components after updated
versions have been installed.
Set the "clean_requirements_on_remove" option to "True" in the "/etc/dnf/dnf.conf" file:

```text
clean_requirements_on_remove=True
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
# grep -Prsq --'\h*([^#\n\r]+\h+)?kernelopts=([^#\n\r]+\h+)?(selinux|enforcing)=0\b' /boot/grub2 /boot/efi && grub2-mkconfig -o "$(grep -Prl --'\h*([^#\n\r]+\h+)?kernelopts=([^#\n\r]+\h+)?(selinux|enforcing)=0\b' /boot/grub2 /boot/efi)"
```

## 1.3.1.3 Ensure SELinux policy is configured (Automated)

Level: L1

Edit the /etc/selinux/config file to set the SELINUXTYPE parameter:

```text
SELINUXTYPE=targeted
```

## 1.3.1.4 Ensure the SELinux mode is not disabled (Automated)

Level: L1

Run one of the following commands to set SELinux's running mode:
To set SELinux mode to Enforcing:

```text
# setenforce 1
```

- OR -
To set SELinux mode to Permissive:

```text
# setenforce 0
```

Edit the /etc/selinux/config file to set the SELINUX parameter:
For Enforcing mode:

```text
SELINUX=enforcing
```

- OR -
For Permissive mode:

```text
SELINUX=permissive
```

## 1.3.1.5 Ensure the SELinux mode is enforcing (Automated)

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

## 1.3.1.6 Ensure no unconfined services exist (Manual)

Level: L2

Investigate any unconfined processes found during the audit action. If necessary, create
a customized SELinux policy to allow necessary actions for the service.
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

## 1.3.1.8 Ensure the operating system has the policycoreutils package installed (Automated)

Level: STIG

Configure the operating system to have the policycoreutils package installed with the
following command:

```text
# dnf install policycoreutils
```

## 1.3.1.9 Ensure SETroubleshoot is not installed (Automated)

Level: L1

Run the following command to uninstall setroubleshoot:

```text
# dnf remove setroubleshoot
```

## 1.3.1.10 Ensure SELinux prevents nonprivileged users from executing privileged functions (Manual)

Level: STIG

Run the following commands to prevent nonprivileged users from executing privileged
functions, including disabling, circumventing, or altering implemented security
safeguards/countermeasures:
Use the following command to map a new user to the sysadm_u role:

```text
# semanage login -a -s sysadm_u <username>
```

Use the following command to map an existing user to the sysadm_u role:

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

Note: SELinux confined users mapped to sysadm_u are not allowed to log in to the
system over SSH, by default. If this is a required function, it can be configured by setting
the ssh_sysadm_login SELinux boolean to on with the following command:

```text
# sudo setsebool -P ssh_sysadm_login on
```

## 1.3.1.11 Ensure SELinux targeted policy is configured (Manual)

Level: STIG

Configure the operating system to verify correct operation of all security functions.
Set the SELinuxtype to the targeted policy by modifying the /etc/selinux/config
file to have the following line:

```text
SELINUXTYPE=targeted
```

A reboot is required for the changes to take effect.

## 1.4.1 Ensure bootloader password is set (Automated)

Level: L1 Server , L1 Workstation , STIG

Create an encrypted password with grub2-setpassword:

```text
# grub2-setpassword
Enter password: <password>
Confirm password: <password>
```

## 1.4.2 Ensure access to bootloader config is configured (Automated)

Level: L1

Run the following to update the mode, ownership, and group ownership of the grub
configuration files:
- IF - the system uses UEFI (Files located in /boot/efi/EFI/*)
Edit /etc/fstab and add the fmask=0077, uid=0, and gid=0 options:
Example:

```text
<device> /boot/efi vfat defaults,umask=0027,fmask=0077,uid=0,gid=0 0 0
```

Note: This may require a re-boot to enable the change
- OR -
- IF - the system uses BIOS (Files located in /boot/grub2/*)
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

## 1.4.3 Ensure the operating system requires authentication for rescue mode (Automated)

Level: STIG

Update /usr/lib/systemd/system/rescue.service and add or modify the following
line:

```text
ExecStart=-/usr/lib/systemd/systemd-sulogin-shell rescue
```

## 1.4.4 Ensure the operating system requires authentication upon booting into emergency mode (Automated)

Level: STIG

Configure the system to require authentication upon booting into emergency mode by
adding the following line to the "/usr/lib/systemd/system/emergency.service" file.

```text
ExecStart=-/usr/lib/systemd/systemd-sulogin-shell emergency
```

## 1.4.5 Ensure a unique name is set as the superusers account (BIOS) (Automated)

Level: STIG

Configure the system to have a unique name for the grub superusers account.
Edit the /etc/grub.d/01_users file and add or modify the following lines:

```text
set superusers="[someuniquestringhere]"
export superusers
password_pbkdf2 [someuniquestringhere] ${GRUB2_PASSWORD}
```

Generate a new grub.cfg file with the following command:

```text
# grub2-mkconfig -o /boot/grub2/grub.cfg
```

## 1.4.6 Ensure a unique name is set as the superusers account (UEFI) (Automated)

Level: STIG

Configure the system to have a unique name for the grub superusers account.
Edit the /etc/grub.d/01_users file and add or modify the following lines:

```text
set superusers="[someuniquestringhere]"
export superusers
password_pbkdf2 [someuniquestringhere] ${GRUB2_PASSWORD}
```

Generate a new grub.cfg file with the following command:

```text
# grub2-mkconfig -o /boot/efi/EFI/redhat/grub.cfg
```

## 1.4.7 Ensure the operating system is not configured to reboot the system when Ctrl-Alt-Delete is pressed seven times within two seconds (Automated)

Level: STIG

Configure the system to disable the CtrlAltDelBurstAction by added or modifying the
following line in the "/etc/systemd/system.conf" configuration file:

```text
CtrlAltDelBurstAction=none
```

Reload the daemon for this change to take effect.

```text
# systemctl daemon-reload
```

## 1.4.8 Ensure GRUB 2 is configured to enable page poisoning to mitigate use-after-free vulnerabilities (Automated)

Level: STIG

Configure the operating system to enable page poisoning with the following commands:

```text
# grubby --update-kernel=ALL --args="page_poison=1"
```

Add or modify the following line in "/etc/default/grub" to ensure the configuration
survives kernel updates:

```text
GRUB_CMDLINE_LINUX="page_poison=1"
```

## 1.4.9 Ensure GRUB 2 is configured to enable poisoning of SLUB/SLAB objects to mitigate use-after-free vulnerabilities (Automated)

Level: STIG

Configure the operating system to enable poisoning of SLUB/SLAB objects with the
following commands:

```text
# grubby --update-kernel=ALL --args="slub_debug=P"
```

Add or modify the following line in "/etc/default/grub" to ensure the configuration
survives kernel updates:

```text
GRUB_CMDLINE_LINUX="slub_debug=P"
```

## 1.4.10 Ensure GRUB 2 is configured to disable vsyscalls (Automated)

Level: STIG

Document the use of vsyscalls with the ISSO as an operational requirement or disable
them with the following command:

```text
# grubby --update-kernel=ALL --args="vsyscall=none"
```

Add or modify the following line in "/etc/default/grub" to ensure the configuration
survives kernel updates:

```text
GRUB_CMDLINE_LINUX="vsyscall=none"
```

## 1.5.1 Ensure address space layout randomization is enabled (Automated)

Level: L1 Server , L1 Workstation , STIG

Set the following parameter in /etc/sysctl.conf or a file in /etc/sysctl.d/ ending
in .conf:
• kernel.randomize_va_space = 2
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

Note: If these settings appear in a canonically later file, or later in the same file, these
settings will be overwritten

## 1.5.2 Ensure ptrace_scope is restricted (Automated)

Level: L1

Set the kernel.yama.ptrace_scope parameter in /etc/sysctl.conf or a file in
/etc/sysctl.d/ ending in .conf to a value of 1, 2, or 3:

```text
kernel.yama.ptrace_scope = 1
    - OR -
kernel.yama.ptrace_scope = 2
    - OR -
kernel.yama.ptrace_scope = 3
```

Example:

```text
# printf "%s\n" "kernel.yama.ptrace_scope = 1" >> /etc/sysctl.d/60-kernel_sysctl.conf
```

Run the following command to set the active kernel parameter:

```text
# sysctl -w kernel.yama.ptrace_scope=1
```

Note:
• If a value of 2 or 3 is preferred, or required by local site policy, replace the 1 with
the desired value of 2 or 3 in the example above
• If this setting appears in a canonically later file, or later in the same file, the
setting will be overwritten

## 1.5.3 Ensure core dump backtraces are disabled (Automated)

Level: L1

Create or edit the file /etc/systemd/coredump.conf, or a file in the
/etc/systemd/coredump.conf.d directory ending in .conf.
Edit or add the following line in the [Coredump] section:

```text
ProcessSizeMax=0
```

Example:

```text
#!/usr/bin/env bash
{
   [ ! -d /etc/systemd/coredump.conf.d/ ] && mkdir /etc/systemd/coredump.conf.d/
   if grep -Psq -- '^\h*\[Coredump\]' /etc/systemd/coredump.conf.d/60-coredump.conf; then
      printf '%s\n' "ProcessSizeMax=0" >> /etc/systemd/coredump.conf.d/60-coredump.conf
   else
      printf '%s\n' "[Coredump]" "ProcessSizeMax=0" >> /etc/systemd/coredump.conf.d/60-coredump.conf
   fi
}
```

## 1.5.4 Ensure core dump storage is disabled (Automated)

Level: L1

Create or edit the file /etc/systemd/coredump.conf, or a file in the
/etc/systemd/coredump.conf.d directory ending in .conf.
Edit or add the following line in the [Coredump] section:

```text
Storage=none
```

Example:

```text
#!/usr/bin/env bash
{
   [ ! -d /etc/systemd/coredump.conf.d/ ] && mkdir /etc/systemd/coredump.conf.d/
   if grep -Psq -- '^\h*\[Coredump\]' /etc/systemd/coredump.conf.d/60-coredump.conf; then
      printf '%s\n' "Storage=none" >> /etc/systemd/coredump.conf.d/60-coredump.conf
   else
      printf '%s\n' "[Coredump]" "Storage=none" >> /etc/systemd/coredump.conf.d/60-coredump.conf
   fi
}
```

## 1.5.5 Ensure the storing of core dumps is disabled (Automated)

Level: STIG

Configure the operating system to disable the storing core dumps by adding the
following line to a file in the "/etc/sysctl.d" directory:

```text
kernel.core_pattern = |/bin/false
```

Remove any configurations that conflict with the above from the following locations:
/run/sysctl.d/.conf
/usr/local/lib/sysctl.d/.conf
/usr/lib/sysctl.d/.conf
/lib/sysctl.d/.conf
/etc/sysctl.conf
/etc/sysctl.d/*.conf
The system configuration files need to be reloaded for the changes to take effect. To
reload the contents of the files, run the following command:

```text
# sysctl --system
```

## 1.5.6 Ensure the operating system is not configured to acquire save or process core dumps (Automated)

Level: STIG

Configure the system to disable "systemd-coredump.socket" with the following
command:

```text
# systemctl disable --now systemd-coredump.socket
# systemctl mask systemd-coredump.socket
Created symlink /etc/systemd/system/systemd-coredump.socket -> /dev/null
```

Reload the daemon for this change to take effect.

```text
# systemctl daemon-reload
```

## 1.5.7 Ensure kernel core dumps are disabled unless needed (Automated)

Level: STIG

If kernel core dumps are not required, disable the "kdump" service with the following
command:

```text
# systemctl disable kdump.service
```

If kernel core dumps are required, document the need with the ISSO.

## 1.5.8 Ensure the operating system enables hardening for the BPF JIT (Automated)

Level: STIG

Set the following parameter in /etc/sysctl.conf or a file in /etc/sysctl.d/ ending
in .conf:
• net.core.bpf_jit_harden = 2
Example:

```text
# printf "%s\n" "net.core.bpf_jit_harden = 2" >> /etc/sysctl.d/60-net_core_sysctl.conf
```

Run the following command to set the active kernel parameter:

```text
# sysctl -w net.core.bpf_jit_harden=2
```

Note: If these settings appear in a canonically later file, or later in the same file, these
settings will be overwritten

## 1.5.9 Ensure kernel page-table isolation is enabled (Automated)

Level: STIG

Configure the operating system to enable kernel page-table isolation with the following
command:

```text
# grubby --update-kernel=ALL --args="pti=on"
```

Add or modify the following line in "/etc/default/grub" to ensure the configuration
survives kernel updates:

```text
GRUB_CMDLINE_LINUX="pti=on"
```

## 1.5.10 Ensure the NX (no-execution) bit flag is set on the system (Automated)

Level: STIG

The NX bit execute protection must be enabled in the system BIOS.

## 1.5.11 Ensure the operating system disables the use of user namespaces (Automated)

Level: STIG

Set the following parameter in /etc/sysctl.conf or a file in /etc/sysctl.d/ ending
in .conf:
• user.max_user_namespaces = 0
Example:

```text
# printf "%s\n" "user.max_user_namespaces = 0" >> /etc/sysctl.d/60-user_sysctl.conf
```

Run the following command to set the active kernel parameter:

```text
# sysctl -w user.max_user_namespaces=0
```

Note: If these settings appear in a canonically later file, or later in the same file, these
settings will be overwritten

## 1.5.12 Ensure kernel image loading is disabled (Automated)

Level: STIG

Set the following parameter in /etc/sysctl.conf or a file in /etc/sysctl.d/ ending
in .conf:
• kernel.kexec_load_disabled = 1
Example:

```text
# printf '\n%s' "kernel.kexec_load_disabled = 1" >> /etc/sysctl.d/60-kernel_sysctl.conf
```

Run the following command to set the active kernel parameter:

```text
# sysctl -w kernel.kexec_load_disabled=1
```

Note: If these settings appear in a canonically later file, or later in the same file, these
settings will be overwritten

## 1.5.13 Ensure the operating system is configured to enable DAC on symlinks (Automated)

Level: STIG

Set the following parameter in /etc/sysctl.conf or a file in /etc/sysctl.d/ ending
in .conf:
• fs.protected_symlinks = 1
Example:

```text
# printf "%s\n" "fs.protected_symlinks = 1" >> /etc/sysctl.d/60-fs_sysctl.conf
```

Run the following command to set the active kernel parameter:

```text
# sysctl -w fs.protected_symlinks=1
```

Note: If these settings appear in a canonically later file, or later in the same file, these
settings will be overwritten

## 1.5.14 Ensure the operating system is configured to boot to the command line (Manual)

Level: STIG

Document the requirement for a graphical user interface with the ISSO or reinstall the
operating system without the graphical user interface.
If reinstallation is not feasible, open an SSH session and run the following commands:

```text
# systemctl set-default multi-user.target
```

A reboot is required for the changes to take effect.

## 1.5.15 Ensure the operating system is configured to enable DAC on hardlinks (Automated)

Level: STIG

Set the following parameter in /etc/sysctl.conf or a file in /etc/sysctl.d/ ending
in .conf:
• fs.protected_hardlinks = 1
Example:

```text
# printf '\n%s' "fs.protected_hardlinks = 1" >> /etc/sysctl.d/60-fs_sysctl.conf
```

Run the following command to set the active kernel parameter:

```text
# sysctl -w fs.protected_hardlinks=1
```

Note: If these settings appear in a canonically later file, or later in the same file, these
settings will be overwritten

## 1.5.16 Ensure the operating system restricts exposed kernel pointer addresses access (Automated)

Level: STIG

Configure the operating system to restrict exposed kernel pointer addresses access by
adding the following line to a file in the "/etc/sysctl.d" directory:

```text
kernel.kptr_restrict = 1
```

Remove any configurations that conflict with the above from the following locations:

```text
/run/sysctl.d/*.conf
/usr/local/lib/sysctl.d/*.conf
/usr/lib/sysctl.d/*.conf
/lib/sysctl.d/*.conf
/etc/sysctl.conf
/etc/sysctl.d/*.conf
```

The system configuration files need to be reloaded for the changes to take effect. To
reload the contents of the files, run the following command:

```text
# sysctl --system
```

## 1.5.17 Ensure the operating system is configured to restrict access to the kernel message buffer (Automated)

Level: STIG

Set the following parameter in /etc/sysctl.conf or a file in /etc/sysctl.d/ ending
in .conf:
• kernel.dmesg_restrict = 1
Example:

```text
# printf '\n%s' "kernel.dmesg_restrict = 1" >> /etc/sysctl.d/60-kernel_sysctl.conf
```

Run the following command to set the active kernel parameter:

```text
# sysctl -w kernel.dmesg_restrict=1
```

Note: If these settings appear in a canonically later file, or later in the same file, these
settings will be overwritten

## 1.5.18 Ensure the operating system disables core dumps for all users (Automated)

Level: STIG

Configure the operating system to disable core dumps for all users.
Add the following line to the top of the "/etc/security/limits.conf" file or in a ".conf" file
defined in "/etc/security/limits.d/":

```text
* hard core 0
```

## 1.5.19 Ensure the operating system is configured to prevent kernel profiling by unprivileged users (Automated)

Level: STIG

Set the following parameter in /etc/sysctl.conf or a file in /etc/sysctl.d/ ending
in .conf:
• kernel.perf_event_paranoid = 2
Example:

```text
# printf '\n%s' "kernel.perf_event_paranoid = 2" >> /etc/sysctl.d/60-kernel_sysctl.conf
```

Run the following command to set the active kernel parameter:

```text
# sysctl -w kernel.perf_event_paranoid=2
```

Note: If these settings appear in a canonically later file, or later in the same file, these
settings will be overwritten

## 1.5.20 Ensure the operating system restricts usage of ptrace to descendant processes (Automated)

Level: STIG

Set the kernel.yama.ptrace_scope parameter in /etc/sysctl.conf or a file in
/etc/sysctl.d/ ending in .conf to a value of 1:

```text
kernel.yama.ptrace_scope = 1
```

Example:

```text
# printf "%s\n" "kernel.yama.ptrace_scope = 1" >> /etc/sysctl.d/60-kernel_sysctl.conf
```

Run the following command to set the active kernel parameter:

```text
# sysctl -w kernel.yama.ptrace_scope=1
```

Note: If this setting appears in a canonically later file, or later in the same file, the
setting will be overwritten

## 1.5.21 Ensure the operating system prevents privilege escalation through the kernel by disabling access to the bpf syscall (Automated)

Level: STIG

Set the following parameter in /etc/sysctl.conf or a file in /etc/sysctl.d/ ending
in .conf:
• kernel.unprivileged_bpf_disabled = 1
Example:

```text
# printf '\n%s' "kernel.unprivileged_bpf_disabled = 1" >> /etc/sysctl.d/60-kernel_sysctl.conf
```

Run the following command to set the active kernel parameter:

```text
# sysctl -w kernel.unprivileged_bpf_disabled=1
```

Note: If these settings appear in a canonically later file, or later in the same file, these
settings will be overwritten

## 1.5.22 Ensure the operating system is not configured to reboot the system when Ctrl-Alt-Delete is pressed (Automated)

Level: STIG

Configure the system to disable the Ctrl-Alt-Delete sequence for the command line with
the following command:

```text
# systemctl disable ctrl-alt-del.target
# systemctl mask ctrl-alt-del.target
```

Created symlink /etc/systemd/system/ctrl-alt-del.target -\> /dev/null
Reload the daemon for this change to take effect.

```text
# systemctl daemon-reload
```

## 1.5.23 Ensure the operating system implements the Endpoint Security for Linux Threat Prevention tool (Automated)

Level: STIG

Install and enable the latest McAfee ENSLTP package.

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

## 1.6.2 Ensure system wide crypto policy is not set in sshd configuration (Automated)

Level: L1

Run the following commands:

```text
# sed -ri "s/^\s*(CRYPTO_POLICY\s*=.*)$/# \1/" /etc/sysconfig/sshd
# systemctl reload sshd
```

## 1.6.3 Ensure system wide crypto policy disables sha1 hash and signature support (Automated)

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

```text
o
```

must exist before they can be applied to the system wide crypto policy.

```text
o
```

.pmod file filenames must be in all upper case, upper case, e.g. NO-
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

## 1.6.4 Ensure system wide crypto policy disables macs less than 128 bits (Automated)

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

```text
o
```

must exist before they can be applied to the system wide crypto policy.

```text
o
```

.pmod file filenames must be in all upper case, upper case, e.g. NO-
WEAKMAC.pmod, or they will not be read by the update-crypto-policies
--set command.
Create or edit a file in /etc/crypto-policies/policies/modules/ ending in .pmod
and add or modify one of the following lines:

```text
mac = -*-64* # Disables weak macs
```

Example:

```text
# printf '%s\n' "# This is a subpolicy to disable weak macs" "mac = -*-64" >> /etc/crypto-policies/policies/modules/NO-WEAKMAC.pmod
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

## 1.6.5 Ensure system wide crypto policy disables cbc for ssh (Automated)

Level: L1

Note:
• The commands below are written for the included DEFAULT system-wide crypto
policy. If another policy is in use and follows local site policy, replace DEFAULT
with the name of your system-wide crypto policy.
•
CBC can be turned off globally by using the argument cipher opposed to
cipher@SSH
• Multiple subpolicies may be assigned to a policy as a colon separated list. e.g.
DEFAULT:NO-SHA1:NO-SSHCBC
• Subpolicies:
o Not included in the update-crypto-policies --set command will not
be applied to the system wide crypto policy.
o must exist before they can be applied to the system wide crypto policy.
o .pmod file filenames must be in all upper case, upper case, e.g. NO-
SSHCBC.pmod, or they will not be read by the update-crypto-policies
--set command.
Create or edit a file in /etc/crypto-policies/policies/modules/
ending in .pmod and add or modify one of the the following lines:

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
update-crypto-policies --set DEFAULT:NO-SHA1:NO-WEAKMAC:NO-SSHCBC
```

Run the following command to reboot the system to make your cryptographic settings
effective for already running services and applications:

```text
# reboot
```

## 1.6.6 Ensure system wide crypto policy disables chacha20- poly1305 for ssh (Manual)

Level: L1

Note:
• The commands below are written for the included DEFAULT system-wide crypto
policy. If another policy is in use and follows local site policy, replace DEFAULT
with the name of your system-wide crypto policy.
•
chacha20-poly1305 can be turned off globally by using the argument cipher
opposed to cipher@SSH
• Multiple subpolicies may be assigned to a policy as a colon separated list. e.g.
DEFAULT:NO-SHA1:NO-SSHCBC
• Subpolicies:
o Not included in the update-crypto-policies --set command will not
be applied to the system wide crypto policy.
o must exist before they can be applied to the system wide crypto policy.
o .pmod file filenames must be in all upper case, upper case, e.g. NO-
SSHCHACHA20.pmod, or they will not be read by the update-crypto-
policies --set command.
- IF - CVE-2023-48795 has been addressed, and it meets local site policy, this
recommendation may be skipped.
Create or edit a file in /etc/crypto-policies/policies/modules/ ending in .pmod
and add or modify one of the the following lines:

```text
cipher@SSH = -CHACHA20-POLY1305 # Disables the chacha20-poly1305 cipher for SSH
```

Example:

```text
# printf '%s\n' "# This is a subpolicy to disable the chacha20-poly1305 ciphers" "# for the SSH protocol (libssh and OpenSSH)" "cipher@SSH = -CHACHA20-POLY1305" >> /etc/crypto-policies/policies/modules/NO-SSHCHACHA20.pmod
```

Run the following command to update the system-wide cryptographic policy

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

## 1.6.7 Ensure system wide crypto policy disables EtM for ssh (Manual)

Level: L1

Note:
• The commands below are written for the included DEFAULT system-wide crypto
policy. If another policy is in use and follows local site policy, replace DEFAULT
with the name of your system-wide crypto policy.
•
EtM can be turned off globally by using the argument etm opposed to etm@SSH
• Multiple subpolicies may be assigned to a policy as a colon separated list. e.g.
DEFAULT:NO-SHA1:NO-SSHCBC
• Subpolicies:
o Not included in the update-crypto-policies --set command will not
be applied to the system wide crypto policy.

```text
o
```

must exist before they can be applied to the system wide crypto policy.

```text
o
```

.pmod file filenames must be in all upper case, upper case, e.g. NO-
SSHCHACHA20.pmod, or they will not be read by the update-crypto-
policies --set command.
- IF - CVE-2023-48795 has been addressed, and it meets local site policy, this
recommendation may be skipped.
Create or edit a file in /etc/crypto-policies/policies/modules/ ending in .pmod
and add or modify the following line:

```text
etm@SSH = DISABLE_ETM # This disables EtM for openSSH and libssh
```

Example:

```text
# printf '%s\n' "# This is a subpolicy to disable Encrypt then MAC" "# for the SSH protocol (libssh and OpenSSH)" "etm@SSH = DISABLE_ETM" >> /etc/crypto-policies/policies/modules/NO-SSHETM.pmod
```

Run the following command to update the system-wide cryptographic policy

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

## 1.6.8 Ensure system-wide crypto policy is FIPS (Automated)

Level: STIG

Run the following command to switch the system to FIPS mode:

```text
# fips-mode-setup --enable
```

Output will include:

```text
FIPS mode will be enabled.
Please reboot the system for the setting to take effect
```

Run the following command to restart the system:

```text
# reboot
```

After the reboot has completed, re-run the Audit Procedure to verify FIPS mode
Note:
• To enable strict FIPS compliance, the fips=1 kernel option needs to be added to
the kernel boot parameters during system installation so key generation is done
with FIPS-approved algorithms and continuous monitoring tests in place. Users
must also ensure the system has plenty of entropy during the installation process
by moving the mouse around, or if no mouse is available, ensuring that many
keystrokes are typed. The recommended amount of keystrokes is 256 and more.
Less than 256 keystrokes may generate a nonunique key.
• RHEL 8 utilizes GRUB 2 as the default bootloader. Note that GRUB 2 command-
line parameters are defined in the kernelopts variable of the
/boot/grub2/grubenv file for all kernel boot entries. The command fips-mode-
setup modifies the "kernelopts" variable, which in turn updates all kernel boot
entries.
•
kernelopts variables can be viewed with the grubby --info=all all command

## 1.6.9 Ensure PKI-based authentication has valid certificates (Manual)

Level: STIG

Configure PKI-based authentication to validate certificates by constructing a certification
path (which includes status information) to an accepted trust anchor.
Obtain a valid copy of the DoD root CA file from the PKI CA certificate bundle from
cyber.mil and copy the "DoD_PKE_CA_chain.pem" into the following file:

```text
/etc/sssd/pki/sssd_auth_ca_db.pem
```

## 1.6.10 Ensure system-wide crypto policies are in effect (Automated)

Level: STIG

Configure the SSH daemon to use system-wide crypto policies by adding the following
line to /etc/sysconfig/sshd:

```text
# crypto_policy=
```

A reboot is required for the changes to take effect.

## 1.6.11 Ensure the operating system implements certificate status checking for multifactor authentication (Automated)

Level: STIG

Configure the operating system to implement certificate status checking for multifactor
authentication.
Review the "/etc/sssd/sssd.conf" file to determine if the system is configured to prevent
OCSP or certificate verification.
Add the following line to the "/etc/sssd/sssd.conf" file:

```text
certificate_verification = ocsp_dgst=sha1
```

The "sssd" service must be restarted for the changes to take effect. To restart the "sssd"
service, run the following command:

```text
# systemctl restart sssd.service
```

## 1.6.12 Ensure the OpenSSL library is configured to use only ciphers employing FIPS 140-2-approved algorithms (Automated)

Level: STIG

Configure the OpenSSL library to use only ciphers employing FIPS 140-2-approved
algorithms with the following command:

```text
# fips-mode-setup --enable
```

A reboot is required for the changes to take effect.

## 1.6.13 Ensure the OpenSSL library is configured to use only DoD- approved TLS encryption (Automated)

Level: STIG

Configure the OpenSSL library to use only DoD-approved TLS encryption by editing the
following line in the "/etc/crypto-policies/back-ends/opensslcnf.config" file:

```text
MinProtocol = TLSv1.2
```

Note: For version crypto-policies-20210617-1.gitc776d3e.el8.noarch and newer:

```text
TLS.MinProtocol = TLSv1.2
DTLS.MinProtocol = DTLSv1.2
```

A reboot is required for the changes to take effect.

## 1.6.14 Ensure the GnuTLS library is configured to only allow DoD- approved SSL/TLS Versions (Automated)

Level: STIG

Configure the operating system's GnuTLS library to use only DoD-approved encryption
by adding the following line to "/etc/crypto-policies/back-ends/gnutls.config":

```text
+VERS-ALL:-VERS-DTLS0.9:-VERS-SSL3.0:-VERS-TLS1.0:-VERS-TLS1.1:-VERS-DTLS1.0
```

A reboot is required for the changes to take effect.

## 1.7.1 Ensure message of the day is configured properly (Automated)

Level: L1

Edit the /etc/motd file with the appropriate contents according to your site policy,
remove any instances of \m , \r , \s , \v or references to the OS platform
- OR -
- IF - the motd is not used, this file can be removed.
Run the following command to remove the motd file:

```text
# rm /etc/motd
```

## 1.7.2 Ensure local login warning banner is configured properly (Automated)

Level: L1

Edit the /etc/issue file with the appropriate contents according to your site policy,
remove any instances of \m , \r , \s , \v or references to the OS platform
Example:

```text
# echo "Authorized users only. All activity may be monitored and reported." > /etc/issue
```

## 1.7.3 Ensure remote login warning banner is configured properly (Automated)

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

## 1.7.7 Ensure the operating system displays the Standard Mandatory DoD Notice and Consent Banner before granting access to the operating system via a command line user logon (Manual)

Level: STIG

Configure the operating system to display the Standard Mandatory DoD Notice and
Consent Banner before granting access to the system via command line logon.
Edit the "/etc/issue" file to replace the default text with the Standard Mandatory DoD
Notice and Consent Banner. The DoD-required text is:

```text
"You are accessing a U.S. Government (USG) Information System (IS) that is provided for USG-authorized use only.
By using this IS (which includes any device attached to this IS), you consent to the following conditions:
-The USG routinely intercepts and monitors communications on this IS for purposes including, but not limited to, penetration testing, COMSEC monitoring, network operations and defense, personnel misconduct (PM), law enforcement (LE), and counterintelligence (CI) investigations.
-At any time, the USG may inspect and seize data stored on this IS. -Communications using, or data stored on, this IS are not private, are subject to routine monitoring, interception, and search, and may be disclosed or used for any USG-authorized purpose.
-This IS includes security measures (e.g., authentication and access controls) to protect USG interests -- not for your personal benefit or privacy.
-Notwithstanding the above, using this IS does not constitute consent to PM, LE or CI investigative searching or monitoring of the content of privileged communications, or work product, related to personal representation or services by attorneys, psychotherapists, or clergy, and their assistants. Such communications and work product are private and confidential. See User Agreement for details."
```

## 1.8.1 Ensure GNOME Display Manager is removed (Automated)

Level: L2

Run the following command to remove the gdm package

```text
# dnf remove gdm
```

## 1.8.2 Ensure GDM login banner is configured (Automated)

Level: L1 Server , L1 Workstation , STIG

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
- OR -
Run the following command to remove the gdm package:

```text
# dnf remove gdm
```

## 1.8.3 Ensure GDM disable-user-list option is enabled (Automated)

Level: L1

Run the following script to enable the disable-user-list option:
Note: the l_gdm_profile variable in the script can be changed if a different profile
name is desired in accordance with local site policy.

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
- OR -
Run the following command to remove the GNOME package:

```text
# dnf remove gdm
```

## 1.8.4 Ensure GDM screen locks when the user is idle (Automated)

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

Create the directory /etc/dconf/db/{NAME_OF_DCONF_DATABASE}.d/ if it doesn't
already exist:
Example:

```text
# mkdir /etc/dconf/db/local.d
```

Create the key file /etc/dconf/db/{NAME_OF_DCONF_DATABASE}.d/{FILE_NAME} to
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

## 1.8.5 Ensure GDM screen locks cannot be overridden (Automated)

Level: L1 Server , L1 Workstation , STIG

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
      $l_pq "$l_pn" > /dev/null 2>&1 && l_pkgoutput="y" && echo -e "\n -Package: \"$l_pn\" exists on the system\n - remediating configuration if needed"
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
         echo -e " - \"idle-delay\" is not set so it can not be locked\n -Please follow Recommendation \"Ensure GDM screen locks when the user is idle\" and follow this Recommendation again"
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
         echo -e " - \"lock-delay\" is not set so it can not be locked\n -Please follow Recommendation \"Ensure GDM screen locks when the user is idle\" and follow this Recommendation again"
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

## 1.8.6 Ensure GDM automatic mounting of removable media is disabled (Automated)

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

- OR -
Run the following command to uninstall the GNOME desktop Manager package:

```text
# dnf remove gdm
```

## 1.8.7 Ensure GDM disabling automatic mounting of removable media is not overridden (Automated)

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
      $l_pq "$l_pn" > /dev/null 2>&1 && l_pkgoutput="y" && echo -e "\n -Package: \"$l_pn\" exists on the system\n - remediating configuration if needed"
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
         echo -e " - \"automount\" is not set so it can not be locked\n -Please follow Recommendation \"Ensure GDM automatic mounting of removable media is disabled\" and follow this Recommendation again"
      fi
      if [ -d "$l_kfd2" ]; then # If key file directory doesn't exist, options can't be locked
         if grep -Priq '^\h*\/org/gnome\/desktop\/media-handling\/automount-open\b' "$l_kfd2"; then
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

## 1.8.8 Ensure the operating system does not allow an unattended or automatic logon to the system via a graphical user interface (Automated)

Level: STIG

Configure the operating system to not allow an unattended or automatic logon to the
system via a graphical user interface.
Add or edit the line for the "AutomaticLoginEnable" parameter in the [daemon] section
of the "/etc/gdm/custom.conf" file to "false":

```text
[daemon]
AutomaticLoginEnable=false
```

## 1.8.9 Ensure GDM autorun-never is enabled (Automated)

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

## 1.8.10 Ensure the operating system is not configured to reboot the system when Ctrl-Alt-Delete is pressed when using a graphical user interface (Automated)

Level: STIG

Configure the system to disable the Ctrl-Alt-Delete sequence when using a graphical
user interface by creating or editing the /etc/dconf/db/local.d/00-disable-CAD file.
Add the setting to disable the Ctrl-Alt-Delete sequence for a graphical user interface:

```text
[org/gnome/settings-daemon/plugins/media-keys]
logout=''
```

Note: The value above is set to two single quotations.
Then update the dconf settings:

```text
# dconf update
```

## 1.8.11 Ensure GDM autorun-never is not overridden (Automated)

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
      $l_pq "$l_pn" > /dev/null 2>&1 && l_pkgoutput="y" && echo -e "\n -Package: \"$l_pn\" exists on the system\n - remediating configuration if needed"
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
         echo -e " - \"autorun-never\" is not set so it can not be locked\n -Please follow Recommendation \"Ensure GDM autorun-never is enabled\" and follow this Recommendation again"
      fi
      # update dconf database
      dconf update
   else
      echo -e " - GNOME Desktop Manager package is not installed on the system\n  - Recommendation is not applicable"
   fi
}
```

## 1.8.12 Ensure the operating system initiates a session lock a for graphical user interfaces when the screensaver is activated (Automated)

Level: STIG

Configure the operating system to initiate a session lock for graphical user interfaces
when a screensaver is activated.
Create a database to contain the system-wide screensaver settings (if it does not
already exist) with the following command:
Note: The example below is using the database "local" for the system, so if the system
is using another database in "/etc/dconf/profile/user", the file should be created under
the appropriate subdirectory.

```text
# touch /etc/dconf/db/local.d/00-screensaver
[org/gnome/desktop/screensaver]
lock-delay=uint32 5
```

The "uint32" must be included along with the integer key values as shown.
Update the system databases:

```text
# dconf update
```

## 1.8.13 Ensure XDMCP is not enabled (Automated)

Level: L1

Edit the file /etc/gdm/custom.conf and remove the line:

```text
Enable=true
```

## 1.8.14 Ensure the operating system disables the user logon list for graphical user interfaces (Automated)

Level: STIG

Configure the operating system to disable the user list at logon for graphical user
interfaces.
Create a database to contain the system-wide screensaver settings (if it does not
already exist) with the following command:
Note: The example below is using the database "gdm" for the system, so if the system
is using another database in "/etc/dconf/profile/user", the file should be created under
the appropriate subdirectory.

```text
#!/usr/bin/env bash
{
   if ! grep -P -- '^\h*\[org/gnome/login-screen\]\h*$', then
      printf '\n%s' "[org/gnome/login-screen]" "disable-user-list=true" >> /etc/dconf/db/gdm.d/00-login-screen
   else
      printf '\n%s\n' "disable-user-list=true" >> /etc/dconf/db/gdm.d/00-login-screen
   fi
}
```

Update the system databases:

```text
# dconf update
```

## 1.8.15 Ensure GDM login banner displays the Mandatory DoD Notice and Consent Banner (Manual)

Level: STIG

Edit the "/etc/gdm3/greeter.dconf-defaults" file.
Edit the file /etc/dconf/db/local.d/01-banner-message and add of modify the
banner-message-text parameter in the [org/gnome/login-screen] section as
follows:

```text
banner-message-text='You are accessing a U.S. Government (USG) Information System (IS) that is provided for USG-authorized use only.\n\nBy using this IS (which includes any device attached to this IS), you consent to the following conditions:\n\n-The USG routinely intercepts and monitors communications on this IS for purposes including, but not limited to, penetration testing, COMSEC monitoring, network operations and defense, personnel misconduct (PM), law enforcement (LE), and counterintelligence (CI) investigations.\n\n-At any time, the USG may inspect and seize data stored on this IS.\n\n-Communications using, or data stored on, this IS are not private, are subject to routine monitoring, interception, and search, and may be disclosed or used for any USG-authorized purpose.\n\n-This IS includes security measures (e.g., authentication and access controls) to protect USG interests--not for your personal benefit or privacy.\n\n-Notwithstanding the above, using this IS does not constitute consent to PM, LE or CI investigative searching or monitoring of the content of privileged communications, or work product, related to personal representation or services by attorneys, psychotherapists, or clergy, and their assistants. Such communications and work product are private and confidential. See User Agreement for details.'
```

Note: the \n characters are for formatting only and will not be displayed on the
graphical interface.
Run the following commands to update the GDM with the new configuration:

```text
# dconf update
# systemctl reload-or-restart gdm
```

## 1.8.16 Ensure the operating system prevents users from overriding the session idle-delay setting for the graphical user interface (Automated)

Level: STIG

Configure the operating system to prevent a user from overriding settings for graphical
user interfaces.
Create a database to contain the system-wide screensaver settings (if it does not
already exist) with the following command:
Note: The example below is using the database "local" for the system, so if the system
is using another database in "/etc/dconf/profile/user", the file should be created under
the appropriate subdirectory.

```text
# touch /etc/dconf/db/local.d/locks/session
```

Add the following setting to prevent non-privileged users from modifying it:

```text
/org/gnome/desktop/session/idle-delay
```

## 1.8.17 Ensure the operating system prevents users from overriding the screensaver lock-enabled setting for the graphical user interface (Automated)

Level: STIG

Configure the operating system to prevent a user from overriding settings for graphical
user interfaces.
Create a database to contain the system-wide screensaver settings (if it does not
already exist) with the following command:
Note: The example below is using the database "local" for the system, so if the system
is using another database in "/etc/dconf/profile/user", the file should be created under
the appropriate subdirectory.

```text
# touch /etc/dconf/db/local.d/locks/session
```

Add the following setting to prevent non-privileged users from modifying it:

```text
/org/gnome/desktop/screensaver/lock-enabled
```

## 1.8.18 Ensure the operating system initiates a session lock for all connection types using smartcard when the smartcard is removed (Manual)

Level: L1 Server , L1 Workstation , STIG

Configure the operating system to enable a user's session lock until that user re-
establishes access using established identification and authentication procedures.
Select/Create an authselect profile and incorporate the "with-smartcard-lock-on-
removal" feature with the following example:

```text
# authselect select sssd with-smartcard with-smartcard-lock-on-removal
```

- OR -
Alternatively, the dconf settings can be edited in the /etc/dconf/db/* location:
Edit or add the [org/gnome/settings-daemon/peripherals/smartcard] section of
the database file and add or update the following lines:
removal-action='lock-screen'
Update the system databases:

```text
# dconf update
```

## 1.8.19 Ensure the operating system enables a user's session lock until that user re-establishes access (Automated)

Level: STIG

Configure the operating system to enable a user's session lock until that user re-
establishes access using established identification and authentication procedures.
Create a database to contain the system-wide screensaver settings (if it does not
already exist) with the following example:

```text
# vi /etc/dconf/db/local.d/00-screensaver
```

Edit the "[org/gnome/desktop/screensaver]" section of the database file and add or
update the following lines:

```text
# Set this to true to lock the screen when the screensaver activates
lock-enabled=true
```

Update the system databases:

```text
# dconf update
```

## 1.9 Ensure the "tmux" package installed (Automated)

Level: STIG

Configure the operating system to enable a user to initiate a session lock via tmux.
Install the "tmux" package, if it is not already installed, by running the following
command:

```text
# dnf install tmux
```

## 1.10 Ensure the system has the packages required to enable the hardware random number generator entropy gatherer service (Automated)

Level: STIG

Install the packages required to enabled the hardware random number generator
entropy gatherer service with the following command:

```text
# dnf install rng-tools
```

## 1.11 Ensure the mailx package is installed (Automated)

Level: STIG

Run the following command to install the mailx package on the system:

```text
# dnf install mailx
```

## 1.12 Ensure the operating system accepts PIV credentials (Automated)

Level: STIG

Configure the operating system to accept PIV credentials.
Install the "opensc" package using the following command:

```text
# dnf install opensc
```

## 1.13 Ensure the operating system has the packages required for multifactor authentication (Automated)

Level: STIG

Configure the operating system to implement multifactor authentication by installing the
required package with the following command:

```text
# dnf install openssl-pkcs11
```

## 2.1.1 Ensure autofs services are not in use (Automated)

Level: L1 Server , L2 Workstation , STIG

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

## 2.1.3 Ensure dhcp server services are not in use (Automated)

Level: L1

Run the following commands to stop dhcpd.service and dhcpd6.service and
remove dhcp-server package:

```text
# systemctl stop dhcpd.service dhcpd6.service
# dnf remove dhcp-server
```

- OR -
- IF - the dhcp-server package is required as a dependency:
Run the following commands to stop and mask dhcpd.service and dhcpd6.service:

```text
# systemctl stop dhcpd.service dhcpd6.service
# systemctl mask dhcpd.service dhcpd6.service
```

## 2.1.4 Ensure dns server services are not in use (Automated)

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

## 2.1.5 Ensure dnsmasq services are not in use (Automated)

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

## 2.1.6 Ensure ftp server services are not in use (Automated)

Level: L1 Server , L1 Workstation , STIG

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

## 2.1.7 Ensure message access server services are not in use (Automated)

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

## 2.1.9 Ensure nis server services are not in use (Automated)

Level: L1

Run the following commands to stop ypserv.service and remove ypserv package:

```text
# systemctl stop ypserv.service
# dnf remove ypserv
```

- OR -
- IF - the ypserv package is required as a dependency:
Run the following commands to stop and mask ypserv.service:

```text
# systemctl stop ypserv.service
# systemctl mask ypserv.service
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

Level: L1 Server , L1 Workstation , STIG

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

Run the following commands to stop httpd.socket, httpd.service, and
nginx.service, and remove httpd and nginx packages:

```text
# systemctl stop httpd.socket httpd.service nginx.service
# dnf remove httpd nginx
```

- OR -
- IF - a package is installed and is required for dependencies:
Run the following commands to stop and mask httpd.socket, httpd.service, and
nginx.service:

```text
# systemctl stop httpd.socket httpd.service nginx.service
# systemctl mask httpd.socket httpd.service nginx.service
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
# dnf remove xinetd
```

- OR -
- IF - the xinetd package is required as a dependency:
Run the following commands to stop and mask the xinetd.service:

```text
# systemctl stop xinetd.service
# systemctl mask xinetd.service
```

## 2.1.20 Ensure X window server services are not in use (Automated)

Level: L2 Server , STIG

- IF - a Graphical Desktop Manager or X-Windows server is not required and approved
by local site policy:
Run the following command to remove the X Windows Server packages:

```text
# dnf remove xorg-x11-server-common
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

Note: replace \<service_name\> with the appropriate service name.

## 2.1.22 Ensure automated bug reporting tools are not installed (Automated)

Level: STIG

Configure the operating system to disable non-essential capabilities by removing
automated bug reporting packages from the system with the following command:

```text
# dnf remove abrt*
```

## 2.1.23 Ensure mail transfer agents are configured for local-only mode (Automated)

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

## 2.1.24 Ensure the sendmail package is not installed (Automated)

Level: STIG

Configure the operating system to disable non-essential capabilities by removing the
sendmail package from the system with the following command:

```text
# dnf remove sendmail
```

## 2.1.25 Ensure the rsh-server package is not installed (Automated)

Level: STIG

Configure the operating system to disable non-essential capabilities by removing the
rsh-server package from the system with the following command:

```text
# dnf remove rsh-server
```

## 2.1.26 Ensure system daemons are prevented from using Kerberos for authentication (Automated)

Level: STIG

Configure the operating system to prevent system daemons from using Kerberos for
authentication.
Run the following command to remove any files with the .keytab extension from the
operating system:

```text
# find /etc -mount -maxdepth 1 -type f -name '*.keytab' -exec rm -f {} +
```

## 2.1.27 Ensure the operating system is configured to mask the debug-shell systemd service (Automated)

Level: STIG

Configure the system to mask the debug-shell systemd service with the following
command:

```text
# systemctl mask debug-shell.service
Created symlink /etc/systemd/system/debug-shell.service -> /dev/null
```

Reload the daemon to take effect.

```text
# systemctl daemon-reload
```

## 2.1.28 Ensure the gssproxy package has not been installed on the system (Automated)

Level: STIG

Document the gssproxy package with the ISSO as an operational requirement or
remove it from the system with the following command:

```text
# dnf remove gssproxy
```

## 2.1.29 Ensure the iprutils package has not been installed on the system (Automated)

Level: STIG

Document the iprutils package with the ISSO as an operational requirement or remove it
from the system with the following command:

```text
# dnf remove iprutils
```

## 2.1.30 Ensure the krb5-server package has not been installed on the system (Automated)

Level: STIG

Document the krb5-server package with the ISSO as an operational requirement or
remove it from the system with the following command:

```text
# dnf remove krb5-server
```

## 2.1.31 Ensure a TFTP server has not been installed on the system (Automated)

Level: STIG

Remove the TFTP package from the system with the following command:

```text
# dnf remove tftp-server
```

## 2.1.32 Ensure the tuned package has not been installed on the system (Automated)

Level: STIG

Document the tuned package with the ISSO as an operational requirement or remove it
from the system with the following command:

```text
# dnf remove tuned
```

## 2.1.33 Ensure the operating system has enabled the hardware random number generator entropy gatherer service (Automated)

Level: STIG

Start the rngd service, and enable the rngd service with the following commands:

```text
# systemctl start rngd.service
# systemctl enable rngd.service
```

## 2.1.34 Ensure the operating system is configured to prevent unrestricted mail relaying (Automated)

Level: STIG

If "postfix" is installed, modify the "/etc/postfix/main.cf" file to restrict client connections
to the local network with the following command:

```text
# postconf -e 'smtpd_client_restrictions = permit_mynetworks,reject'
```

## 2.1.35 Ensure the TFTP daemon is configured to operate in secure mode (Automated)

Level: STIG

Configure the TFTP daemon to operate in secure mode by adding the following line to
"/etc/xinetd.d/tftp" (or modify the line to have the required value):

```text
server_args = -s /var/lib/tftpboot
```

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

## 2.2.3 Ensure nis client is not installed (Automated)

Level: L1

Run the following command to remove the ypbind package:

```text
# dnf remove ypbind
```

## 2.2.4 Ensure telnet client is not installed (Automated)

Level: L1

Run the following command to remove the telnet package:

```text
# dnf remove telnet
```

## 2.2.5 Ensure tftp client is not installed (Automated)

Level: L1

Run the following command to remove tftp:

```text
# dnf remove tftp
```

## 2.2.6 Ensure krb5-workstation is not installed (Automated)

Level: STIG

Document the krb5-workstation package with the ISSO as an operational requirement
or remove it from the system with the following command:
Run the following command to remove the krb5-workstation package:

```text
# dnf remove krb5-workstation
```

- OR -
Run the following command to update the krb5-workstation package if it is required
and approved by local site policy:

```text
# dnf update krb5-workstation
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

## 2.3.4 Ensure the operating system is securely comparing internal information system clocks at least every 24 hours with an NTP server (Automated)

Level: STIG

Configure the operating system to securely compare internal information system clocks
at least every 24 hours with an NTP server by adding/modifying the following line in the
/etc/chrony.conf file.

```text
server [ntp.server.name] iburst maxpoll 16
```

## 2.3.5 Ensure the operating system disables network management of the chrony daemon (Automated)

Level: STIG

Configure the operating system disable network management of the chrony daemon by
adding/modifying the following line in the /etc/chrony.conf file.

```text
cmdport 0
```

## 2.3.6 Ensure the operating system disables the chrony daemon from acting as a server (Automated)

Level: STIG

Configure the operating system to disable the chrony daemon from acting as a server
by adding/modifying the following line in the "/etc/chrony.conf" file.

```text
port 0
```

## 2.4.1.1 Ensure cron daemon is enabled and active (Automated)

Level: L1

- IF - cron is installed on the system:
Run the following commands to unmask, enable, and start cron:

```text
# systemctl unmask "$(systemctl list-unit-files | awk '$1~/^crond?\.service/{print $1}')"
# systemctl --now enable "$(systemctl list-unit-files | awk '$1~/^crond?\.service/{print $1}')"
```

## 2.4.1.2 Ensure permissions on /etc/crontab are configured (Automated)

Level: L1

- IF - cron is installed on the system:
Run the following commands to set ownership and permissions on /etc/crontab:

```text
# chown root:root /etc/crontab
# chmod og-rwx /etc/crontab
```

## 2.4.1.3 Ensure permissions on /etc/cron.hourly are configured (Automated)

Level: L1

- IF - cron is installed on the system:
Run the following commands to set ownership and permissions on the
/etc/cron.hourly directory:

```text
# chown root:root /etc/cron.hourly/
# chmod og-rwx /etc/cron.hourly/
```

## 2.4.1.4 Ensure permissions on /etc/cron.daily are configured (Automated)

Level: L1

- IF - cron is installed on the system:
Run the following commands to set ownership and permissions on the
/etc/cron.daily directory:

```text
# chown root:root /etc/cron.daily/
# chmod og-rwx /etc/cron.daily/
```

## 2.4.1.5 Ensure permissions on /etc/cron.weekly are configured (Automated)

Level: L1

- IF - cron is installed on the system:
Run the following commands to set ownership and permissions on the
/etc/cron.weekly directory:

```text
# chown root:root /etc/cron.weekly/
# chmod og-rwx /etc/cron.weekly/
```

## 2.4.1.6 Ensure permissions on /etc/cron.monthly are configured (Automated)

Level: L1

- IF - cron is installed on the system:
Run the following commands to set ownership and permissions on the
/etc/cron.monthly directory:

```text
# chown root:root /etc/cron.monthly/
# chmod og-rwx /etc/cron.monthly/
```

## 2.4.1.7 Ensure permissions on /etc/cron.d are configured (Automated)

Level: L1

- IF - cron is installed on the system:
Run the following commands to set ownership and permissions on the /etc/cron.d
directory:

```text
# chown root:root /etc/cron.d/
# chmod og-rwx /etc/cron.d/
```

## 2.4.1.8 Ensure crontab is restricted to authorized users (Automated)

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
   [ ! -e "/etc/cron.deny" ] && touch /etc/cron.allow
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

## 2.4.2.1 Ensure at is restricted to authorized users (Automated)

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

## 2.5.1 Ensure USBGuard is installed on the operating system (Automated)

Level: STIG

Install the USBGuard package with the following command:

```text
# dnf install usbguard.x86_64
```

## 2.5.2 Ensure USBGuard has a policy configured (Manual)

Level: STIG

Configure the operating system to enable the blocking of unauthorized peripherals with
the following command:
This command must be run from a root shell and will create an allow list for any USB
devices currently connect to the system.

```text
# usbguard generate-policy > /etc/usbguard/rules.conf
```

Note: Enabling and starting USBguard without properly configuring it for an individual
system will immediately prevent any access over a USB device such as a keyboard or
mouse

## 2.5.3 Ensure the operating system enables Linux audit logging of the USBGuard daemon (Automated)

Level: STIG

Configure the operating system to enable Linux audit logging of the USBGuard daemon
by adding or modifying the following line in "/etc/usbguard/usbguard-daemon.conf":

```text
AuditBackend=LinuxAudit
```

## 2.5.4 Ensure the usbguard service is enabled and active (Automated)

Level: STIG

Configure the operating system to enable the blocking of unauthorized peripherals with
the following commands:

```text
# systemctl enable usbguard.service
# systemctl start usbguard.service
```

Note: Enabling and starting USBGuard without properly configuring it for an individual
system will immediately prevent any access over a USB device such as a keyboard or
mouse.

## 2.6.1 Ensure fapolicyd is installed (Automated)

Level: STIG

Install "fapolicyd" with the following command:

```text
# dnf install fapolicyd.x86_64
```

## 2.6.2 Ensure fapolicyd employs a deny-all, permit-by-exception policy (Automated)

Level: STIG

Configure the operating system to employ a deny-all, permit-by-exception application
whitelisting policy with "fapolicyd" using the following command:
Note: Running this command requires a root shell

```text
# mount | egrep '^tmpfs| ext4| ext3| xfs' | awk '{ printf "%s\n", $3 }' >> /etc/fapolicyd/fapolicyd.mounts
```

With the "fapolicyd" installed and enabled, configure the daemon to function in
permissive mode until the whitelist is built correctly to avoid system lockout. Do this by
editing the "/etc/fapolicyd/fapolicyd.conf" file with the following line:

```text
permissive = 1
```

Build the whitelist in the "/etc/fapolicyd/fapolicyd.rules" file ensuring the last rule is "deny
perm=any all : all".
Once it is determined the whitelist is built correctly, set fapolicyd to enforcing mode by
editing the "permissive" line in the "/etc/fapolicyd/fapolicyd.conf" file.

```text
permissive = 0
```

## 2.6.3 Ensure fapolicyd is enabled and running (Automated)

Level: STIG

Enable "fapolicyd" using the following command:

```text
# systemctl enable --now fapolicyd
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

## 3.1.4 Ensure network interfaces are not in promiscuous mode (Manual)

Level: STIG

Configure network interfaces to turn off promiscuous mode unless approved by the
ISSO and documented.
Set the promiscuous mode of an interface to off with the following command:

```text
# ip link set dev <devicename> multicast off promisc off
```

## 3.2.1 Ensure dccp kernel module is not available (Automated)

Level: L2

Run the following script to unload and disable the dccp module:
- IF - the dccp kernel module is available in ANY installed kernel:
• Create a file ending in .conf with install dccp /bin/false in the
/etc/modprobe.d/ directory
• Create a file ending in .conf with blacklist dccp in the /etc/modprobe.d/
directory
• Run modprobe -r dccp 2\>/dev/null; rmmod dccp 2\>/dev/null to remove
dccp from the kernel
- IF - the dccp kernel module is not available on the system, or pre-compiled into the
kernel, no remediation is necessary

```text
#!/usr/bin/env bash
{
   a_output2=() a_output3=() l_dl="" l_mod_name="dccp" l_mod_type="net"
   l_mod_path="$(readlink -f /lib/modules/**/kernel/$l_mod_type | sort -u)"
   f_module_fix()
   {
      l_dl="y" a_showconfig=()
      while IFS= read -r l_showconfig; do
         a_showconfig+=("$l_showconfig")
      done < <(modprobe --showconfig | grep -P --'\b(install|blacklist)\h+'"${l_mod_chk_name//-/_}"'\b')
      if  lsmod | grep "$l_mod_chk_name" &> /dev/null; then
         a_output2+=(" - unloading kernel module: \"$l_mod_name\"")
         modprobe -r "$l_mod_chk_name" 2>/dev/null; rmmod "$l_mod_name"
2>/dev/null
      fi
      if ! grep -Pq -- '\binstall\h+'"${l_mod_chk_name//-/_}"'\h+(\/usr)?\/bin\/(true|false)\b' <<< "${a_showconfig[*]}"; then
         a_output2+=(" - setting kernel  module: \"$l_mod_name\" to \"$(readlink -f /bin/false)\"")
         printf '%s\n' "install $l_mod_chk_name $(readlink -f /bin/false)" >> /etc/modprobe.d/"$l_mod_name".conf
      fi
      if ! grep -Pq -- '\bblacklist\h+'"${l_mod_chk_name//-/_}"'\b' <<< "${a_showconfig[*]}"; then
         a_output2+=(" - denylisting kernel module: \"$l_mod_name\"")
         printf '%s\n' "blacklist $l_mod_chk_name" >> /etc/modprobe.d/"$l_mod_name".conf
      fi
   }
   for l_mod_base_directory in $l_mod_path; do # Check if the module exists on the system
      if [ -d "$l_mod_base_directory/${l_mod_name/-/\/}" ] && [ -n "$(ls -A "$l_mod_base_directory/${l_mod_name/-/\/}")" ]; then
         a_output3+=("  - \"$l_mod_base_directory\"")
         l_mod_chk_name="$l_mod_name"
         [[ "$l_mod_name" =~ overlay ]] && l_mod_chk_name="${l_mod_name::-2}"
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

## 3.2.2 Ensure tipc kernel module is not available (Automated)

Level: L2

Run the following script to unload and disable the tipc module:
- IF - the tipc kernel module is available in ANY installed kernel:
• Create a file ending in .conf with install tipc /bin/false in the
/etc/modprobe.d/ directory
• Create a file ending in .conf with blacklist tipc in the /etc/modprobe.d/
directory
• Run modprobe -r tipc 2\>/dev/null; rmmod tipc 2\>/dev/null to remove
tipc from the kernel
- IF - the tipc kernel module is not available on the system, or pre-compiled into the
kernel, no remediation is necessary

```text
#!/usr/bin/env bash
{
   a_output2=() a_output3=() l_dl="" l_mod_name="tipc" l_mod_type="net"
   l_mod_path="$(readlink -f /lib/modules/**/kernel/$l_mod_type | sort -u)"
   f_module_fix()
   {
      l_dl="y" a_showconfig=()
      while IFS= read -r l_showconfig; do
         a_showconfig+=("$l_showconfig")
      done < <(modprobe --showconfig | grep -P --'\b(install|blacklist)\h+'"${l_mod_chk_name//-/_}"'\b')
      if  lsmod | grep "$l_mod_chk_name" &> /dev/null; then
         a_output2+=(" - unloading kernel module: \"$l_mod_name\"")
         modprobe -r "$l_mod_chk_name" 2>/dev/null; rmmod "$l_mod_name"
2>/dev/null
      fi
      if ! grep -Pq -- '\binstall\h+'"${l_mod_chk_name//-/_}"'\h+(\/usr)?\/bin\/(true|false)\b' <<< "${a_showconfig[*]}"; then
         a_output2+=(" - setting kernel  module: \"$l_mod_name\" to \"$(readlink -f /bin/false)\"")
         printf '%s\n' "install $l_mod_chk_name $(readlink -f /bin/false)" >> /etc/modprobe.d/"$l_mod_name".conf
      fi
      if ! grep -Pq -- '\bblacklist\h+'"${l_mod_chk_name//-/_}"'\b' <<< "${a_showconfig[*]}"; then
         a_output2+=(" - denylisting kernel module: \"$l_mod_name\"")
         printf '%s\n' "blacklist $l_mod_chk_name" >> /etc/modprobe.d/"$l_mod_name".conf
      fi
   }
   for l_mod_base_directory in $l_mod_path; do # Check if the module exists on the system
      if [ -d "$l_mod_base_directory/${l_mod_name/-/\/}" ] && [ -n "$(ls -A "$l_mod_base_directory/${l_mod_name/-/\/}")" ]; then
         a_output3+=("  - \"$l_mod_base_directory\"")
         l_mod_chk_name="$l_mod_name"
         [[ "$l_mod_name" =~ overlay ]] && l_mod_chk_name="${l_mod_name::-2}"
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

## 3.2.3 Ensure rds kernel module is not available (Automated)

Level: L2

Run the following script to unload and disable the rds module:
- IF - the rds kernel module is available in ANY installed kernel:
• Create a file ending in .conf with install rds /bin/false in the
/etc/modprobe.d/ directory
• Create a file ending in .conf with blacklist rds in the /etc/modprobe.d/
directory
• Run modprobe -r rds 2\>/dev/null; rmmod rds 2\>/dev/null to remove
rds from the kernel
- IF - the rds kernel module is not available on the system, or pre-compiled into the
kernel, no remediation is necessary

```text
#!/usr/bin/env bash
{
   a_output2=() a_output3=() l_dl="" l_mod_name="rds" l_mod_type="net"
   l_mod_path="$(readlink -f /lib/modules/**/kernel/$l_mod_type | sort -u)"
   f_module_fix()
   {
      l_dl="y" a_showconfig=()
      while IFS= read -r l_showconfig; do
         a_showconfig+=("$l_showconfig")
      done < <(modprobe --showconfig | grep -P --'\b(install|blacklist)\h+'"${l_mod_chk_name//-/_}"'\b')
      if  lsmod | grep "$l_mod_chk_name" &> /dev/null; then
         a_output2+=(" - unloading kernel module: \"$l_mod_name\"")
         modprobe -r "$l_mod_chk_name" 2>/dev/null; rmmod "$l_mod_name"
2>/dev/null
      fi
      if ! grep -Pq -- '\binstall\h+'"${l_mod_chk_name//-/_}"'\h+(\/usr)?\/bin\/(true|false)\b' <<< "${a_showconfig[*]}"; then
         a_output2+=(" - setting kernel  module: \"$l_mod_name\" to \"$(readlink -f /bin/false)\"")
         printf '%s\n' "install $l_mod_chk_name $(readlink -f /bin/false)" >> /etc/modprobe.d/"$l_mod_name".conf
      fi
      if ! grep -Pq -- '\bblacklist\h+'"${l_mod_chk_name//-/_}"'\b' <<< "${a_showconfig[*]}"; then
         a_output2+=(" - denylisting kernel module: \"$l_mod_name\"")
         printf '%s\n' "blacklist $l_mod_chk_name" >> /etc/modprobe.d/"$l_mod_name".conf
      fi
   }
   for l_mod_base_directory in $l_mod_path; do # Check if the module exists on the system
      if [ -d "$l_mod_base_directory/${l_mod_name/-/\/}" ] && [ -n "$(ls -A "$l_mod_base_directory/${l_mod_name/-/\/}")" ]; then
         a_output3+=("  - \"$l_mod_base_directory\"")
         l_mod_chk_name="$l_mod_name"
         [[ "$l_mod_name" =~ overlay ]] && l_mod_chk_name="${l_mod_name::-2}"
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

## 3.2.4 Ensure sctp kernel module is not available (Automated)

Level: L2 Server , L2 Workstation , STIG

Run the following script to unload and disable the sctp module:
- IF - the sctp kernel module is available in ANY installed kernel:
• Create a file ending in .conf with install sctp /bin/false in the
/etc/modprobe.d/ directory
• Create a file ending in .conf with blacklist sctp in the /etc/modprobe.d/
directory
• Run modprobe -r sctp 2\>/dev/null; rmmod sctp 2\>/dev/null to remove
sctp from the kernel
- IF - the sctp kernel module is not available on the system, or pre-compiled into the
kernel, no remediation is necessary

```text
#!/usr/bin/env bash
{
   a_output2=() a_output3=() l_dl="" l_mod_name="sctp" l_mod_type="net"
   l_mod_path="$(readlink -f /lib/modules/**/kernel/$l_mod_type | sort -u)"
   f_module_fix()
   {
      l_dl="y" a_showconfig=()
      while IFS= read -r l_showconfig; do
         a_showconfig+=("$l_showconfig")
      done < <(modprobe --showconfig | grep -P --'\b(install|blacklist)\h+'"${l_mod_chk_name//-/_}"'\b')
      if  lsmod | grep "$l_mod_chk_name" &> /dev/null; then
         a_output2+=(" - unloading kernel module: \"$l_mod_name\"")
         modprobe -r "$l_mod_chk_name" 2>/dev/null; rmmod "$l_mod_name"
2>/dev/null
      fi
      if ! grep -Pq -- '\binstall\h+'"${l_mod_chk_name//-/_}"'\h+(\/usr)?\/bin\/(true|false)\b' <<< "${a_showconfig[*]}"; then
         a_output2+=(" - setting kernel  module: \"$l_mod_name\" to \"$(readlink -f /bin/false)\"")
         printf '%s\n' "install $l_mod_chk_name $(readlink -f /bin/false)" >> /etc/modprobe.d/"$l_mod_name".conf
      fi
      if ! grep -Pq -- '\bblacklist\h+'"${l_mod_chk_name//-/_}"'\b' <<< "${a_showconfig[*]}"; then
         a_output2+=(" - denylisting kernel module: \"$l_mod_name\"")
         printf '%s\n' "blacklist $l_mod_chk_name" >> /etc/modprobe.d/"$l_mod_name".conf
      fi
   }
   for l_mod_base_directory in $l_mod_path; do # Check if the module exists on the system
      if [ -d "$l_mod_base_directory/${l_mod_name/-/\/}" ] && [ -n "$(ls -A "$l_mod_base_directory/${l_mod_name/-/\/}")" ]; then
         a_output3+=("  - \"$l_mod_base_directory\"")
         l_mod_chk_name="$l_mod_name"
         [[ "$l_mod_name" =~ overlay ]] && l_mod_chk_name="${l_mod_name::-2}"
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

## 3.2.5 Ensure atm kernel module is not available (Automated)

Level: STIG

Run the following script to unload and disable the atm module:
- IF - the atm kernel module is available in ANY installed kernel:
• Create a file ending in .conf with install atm /bin/false in the
/etc/modprobe.d/ directory
• Create a file ending in .conf with blacklist atm in the /etc/modprobe.d/
directory
• Run modprobe -r atm 2\>/dev/null; rmmod atm 2\>/dev/null to remove
atm from the kernel
- IF - the atm kernel module is not available on the system, or pre-compiled into the
kernel, no remediation is necessary

```text
#!/usr/bin/env bash
{
   a_output2=() a_output3=() l_dl="" l_mod_name="atm" l_mod_type="net"
   l_mod_path="$(readlink -f /lib/modules/**/kernel/$l_mod_type | sort -u)"
   f_module_fix()
   {
      l_dl="y" a_showconfig=()
      while IFS= read -r l_showconfig; do
         a_showconfig+=("$l_showconfig")
      done < <(modprobe --showconfig | grep -P --'\b(install|blacklist)\h+'"${l_mod_chk_name//-/_}"'\b')
      if  lsmod | grep "$l_mod_chk_name" &> /dev/null; then
         a_output2+=(" - unloading kernel module: \"$l_mod_name\"")
         modprobe -r "$l_mod_chk_name" 2>/dev/null; rmmod "$l_mod_name"
2>/dev/null
      fi
      if ! grep -Pq -- '\binstall\h+'"${l_mod_chk_name//-/_}"'\h+(\/usr)?\/bin\/(true|false)\b' <<< "${a_showconfig[*]}"; then
         a_output2+=(" - setting kernel  module: \"$l_mod_name\" to \"$(readlink -f /bin/false)\"")
         printf '%s\n' "install $l_mod_chk_name $(readlink -f /bin/false)" >> /etc/modprobe.d/"$l_mod_name".conf
      fi
      if ! grep -Pq -- '\bblacklist\h+'"${l_mod_chk_name//-/_}"'\b' <<< "${a_showconfig[*]}"; then
         a_output2+=(" - denylisting kernel module: \"$l_mod_name\"")
         printf '%s\n' "blacklist $l_mod_chk_name" >> /etc/modprobe.d/"$l_mod_name".conf
      fi
   }
   for l_mod_base_directory in $l_mod_path; do # Check if the module exists on the system
      if [ -d "$l_mod_base_directory/${l_mod_name/-/\/}" ] && [ -n "$(ls -A "$l_mod_base_directory/${l_mod_name/-/\/}")" ]; then
         a_output3+=("  - \"$l_mod_base_directory\"")
         l_mod_chk_name="$l_mod_name"
         [[ "$l_mod_name" =~ overlay ]] && l_mod_chk_name="${l_mod_name::-2}"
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

Reboot the system for the settings to take effect.

## 3.2.6 Ensure bluetooth kernel module is not available (Automated)

Level: STIG

Configure the operating system to disable the Bluetooth adapter when not in use.
Build or modify the "/etc/modprobe.d/bluetooth.conf" file with the following line:

```text
install bluetooth /bin/true
```

Run the following script to unload and disable the bluetooth module:
- IF - the bluetooth kernel module is available in ANY installed kernel:
• Create a file ending in .conf with install bluetooth /bin/false in the
/etc/modprobe.d/ directory
• Create a file ending in .conf with blacklist bluetooth in the
/etc/modprobe.d/ directory
• Run modprobe -r bluetooth 2\>/dev/null; rmmod bluetooth
2\>/dev/null to remove bluetooth from the kernel
- IF - the bluetooth kernel module is not available on the system, or pre-compiled into
the kernel, no remediation is necessary

```text
#!/usr/bin/env bash
{
   a_output2=() a_output3=() l_dl="" l_mod_name="bluetooth" l_mod_type="net"
   l_mod_path="$(readlink -f /lib/modules/**/kernel/$l_mod_type | sort -u)"
   f_module_fix()
   {
      l_dl="y" a_showconfig=()
      while IFS= read -r l_showconfig; do
         a_showconfig+=("$l_showconfig")
      done < <(modprobe --showconfig | grep -P --'\b(install|blacklist)\h+'"${l_mod_chk_name//-/_}"'\b')
      if  lsmod | grep "$l_mod_chk_name" &> /dev/null; then
         a_output2+=(" - unloading kernel module: \"$l_mod_name\"")
         modprobe -r "$l_mod_chk_name" 2>/dev/null; rmmod "$l_mod_name"
2>/dev/null
      fi
      if ! grep -Pq -- '\binstall\h+'"${l_mod_chk_name//-/_}"'\h+(\/usr)?\/bin\/(true|false)\b' <<< "${a_showconfig[*]}"; then
         a_output2+=(" - setting kernel  module: \"$l_mod_name\" to \"$(readlink -f /bin/false)\"")
         printf '%s\n' "install $l_mod_chk_name $(readlink -f /bin/false)" >> /etc/modprobe.d/"$l_mod_name".conf
      fi
      if ! grep -Pq -- '\bblacklist\h+'"${l_mod_chk_name//-/_}"'\b' <<< "${a_showconfig[*]}"; then
         a_output2+=(" - denylisting kernel module: \"$l_mod_name\"")
         printf '%s\n' "blacklist $l_mod_chk_name" >> /etc/modprobe.d/"$l_mod_name".conf
      fi
   }
   for l_mod_base_directory in $l_mod_path; do # Check if the module exists on the system
      if [ -d "$l_mod_base_directory/${l_mod_name/-/\/}" ] && [ -n "$(ls -A "$l_mod_base_directory/${l_mod_name/-/\/}")" ]; then
         a_output3+=("  - \"$l_mod_base_directory\"")
         l_mod_chk_name="$l_mod_name"
         [[ "$l_mod_name" =~ overlay ]] && l_mod_chk_name="${l_mod_name::-2}"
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

Reboot the system for the settings to take effect.

## 3.2.7 Ensure can kernel module is not available (Automated)

Level: STIG

Configure the operating system to disable the ability to use the CAN protocol kernel
module.
Add or update the following lines in the file "/etc/modprobe.d/blacklist.conf":

```text
install can /bin/false
blacklist can
```

Run the following script to unload and disable the can module:
- IF - the can kernel module is available in ANY installed kernel:
• Create a file ending in .conf with install can /bin/false in the
/etc/modprobe.d/ directory
• Create a file ending in .conf with blacklist can in the /etc/modprobe.d/
directory
• Run modprobe -r can 2\>/dev/null; rmmod can 2\>/dev/null to remove
can from the kernel
- IF - the can kernel module is not available on the system, or pre-compiled into the
kernel, no remediation is necessary

```text
#!/usr/bin/env bash
{
   a_output2=() a_output3=() l_dl="" l_mod_name="can" l_mod_type="net"
   l_mod_path="$(readlink -f /lib/modules/**/kernel/$l_mod_type | sort -u)"
   f_module_fix()
   {
      l_dl="y" a_showconfig=()
      while IFS= read -r l_showconfig; do
         a_showconfig+=("$l_showconfig")
      done < <(modprobe --showconfig | grep -P --'\b(install|blacklist)\h+'"${l_mod_chk_name//-/_}"'\b')
      if  lsmod | grep "$l_mod_chk_name" &> /dev/null; then
         a_output2+=(" - unloading kernel module: \"$l_mod_name\"")
         modprobe -r "$l_mod_chk_name" 2>/dev/null; rmmod "$l_mod_name"
2>/dev/null
      fi
      if ! grep -Pq -- '\binstall\h+'"${l_mod_chk_name//-/_}"'\h+(\/usr)?\/bin\/(true|false)\b' <<< "${a_showconfig[*]}"; then
         a_output2+=(" - setting kernel  module: \"$l_mod_name\" to \"$(readlink -f /bin/false)\"")
         printf '%s\n' "install $l_mod_chk_name $(readlink -f /bin/false)" >> /etc/modprobe.d/"$l_mod_name".conf
      fi
      if ! grep -Pq -- '\bblacklist\h+'"${l_mod_chk_name//-/_}"'\b' <<< "${a_showconfig[*]}"; then
         a_output2+=(" - denylisting kernel module: \"$l_mod_name\"")
         printf '%s\n' "blacklist $l_mod_chk_name" >> /etc/modprobe.d/"$l_mod_name".conf
      fi
   }
   for l_mod_base_directory in $l_mod_path; do # Check if the module exists on the system
      if [ -d "$l_mod_base_directory/${l_mod_name/-/\/}" ] && [ -n "$(ls -A "$l_mod_base_directory/${l_mod_name/-/\/}")" ]; then
         a_output3+=("  - \"$l_mod_base_directory\"")
         l_mod_chk_name="$l_mod_name"
         [[ "$l_mod_name" =~ overlay ]] && l_mod_chk_name="${l_mod_name::-2}"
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

Reboot the system for the settings to take effect.

## 3.3.1 Ensure ip forwarding is disabled (Automated)

Level: L1 Server , L1 Workstation , STIG

Set the following parameter in /etc/sysctl.conf or a file in /etc/sysctl.d/ ending
in .conf:
• net.ipv4.ip_forward = 0
Example:

```text
# printf '%s\n' "net.ipv4.ip_forward = 0" >> /etc/sysctl.d/60-netipv4_sysctl.conf
```

Run the following script to set the active kernel parameters:

```text
#!/usr/bin/env bash
{
   sysctl -w net.ipv4.ip_forward=0
   sysctl -w net.ipv4.route.flush=1
}
```

- IF - IPv6 is enabled on the system:
Set the following parameter in /etc/sysctl.conf or a file in /etc/sysctl.d/ ending
in .conf:
• net.ipv6.conf.all.forwarding = 0
Example:

```text
# printf '%s\n' "net.ipv6.conf.all.forwarding = 0" >> /etc/sysctl.d/60-netipv6_sysctl.conf
```

Run the following script to set the active kernel parameters:

```text
#!/usr/bin/env bash
{
   sysctl -w net.ipv6.conf.all.forwarding=0
   sysctl -w net.ipv6.route.flush=1
}
```

Note: If these settings appear in a canonically later file, or later in the same file, these
settings will be overwritten

## 3.3.2 Ensure packet redirect sending is disabled (Automated)

Level: L1 Server , L1 Workstation , STIG

Set the following parameters in /etc/sysctl.conf or a file in /etc/sysctl.d/ ending
in .conf:
• net.ipv4.conf.all.send_redirects = 0
• net.ipv4.conf.default.send_redirects = 0
Example:

```text
# printf '%s\n' "net.ipv4.conf.all.send_redirects = 0" "net.ipv4.conf.default.send_redirects = 0" >> /etc/sysctl.d/60-netipv4_sysctl.conf
```

Run the following script to set the active kernel parameters:

```text
#!/usr/bin/env bash
{
   sysctl -w net.ipv4.conf.all.send_redirects=0
   sysctl -w net.ipv4.conf.default.send_redirects=0
   sysctl -w net.ipv4.route.flush=1
}
```

Note: If these settings appear in a canonically later file, or later in the same file, these
settings will be overwritten

## 3.3.3 Ensure bogus icmp responses are ignored (Automated)

Level: L1

Set the following parameter in /etc/sysctl.conf or a file in /etc/sysctl.d/ ending
in .conf:
• net.ipv4.icmp_ignore_bogus_error_responses = 1
Example:

```text
# printf '%s\n' "net.ipv4.icmp_ignore_bogus_error_responses = 1" >> /etc/sysctl.d/60-netipv4_sysctl.conf
```

Run the following script to set the active kernel parameters:

```text
#!/usr/bin/env bash
{
   sysctl -w net.ipv4.icmp_ignore_bogus_error_responses=1
   sysctl -w net.ipv4.route.flush=1
}
```

Note: If these settings appear in a canonically later file, or later in the same file, these
settings will be overwritten

## 3.3.4 Ensure broadcast icmp requests are ignored (Automated)

Level: L1 Server , L1 Workstation , STIG

Set the following parameter in /etc/sysctl.conf or a file in /etc/sysctl.d/ ending
in .conf:
• net.ipv4.icmp_echo_ignore_broadcasts = 1
Example:

```text
# printf '%s\n' "net.ipv4.icmp_echo_ignore_broadcasts = 1" >> /etc/sysctl.d/60-netipv4_sysctl.conf
```

Run the following script to set the active kernel parameters:

```text
#!/usr/bin/env bash
{
   sysctl -w net.ipv4.icmp_echo_ignore_broadcasts=1
   sysctl -w net.ipv4.route.flush=1
}
```

Note: If these settings appear in a canonically later file, or later in the same file, these
settings will be overwritten

## 3.3.5 Ensure icmp redirects are not accepted (Automated)

Level: L1 Server , L1 Workstation , STIG

Set the following parameters in /etc/sysctl.conf or a file in /etc/sysctl.d/ ending
in .conf:
• net.ipv4.conf.all.accept_redirects = 0
• net.ipv4.conf.default.accept_redirects = 0
Example:

```text
# printf '%s\n' "net.ipv4.conf.all.accept_redirects = 0" "net.ipv4.conf.default.accept_redirects = 0" >> /etc/sysctl.d/60-netipv4_sysctl.conf
```

Run the following script to set the active kernel parameters:

```text
#!/usr/bin/env bash
{
   sysctl -w net.ipv4.conf.all.accept_redirects=0
   sysctl -w net.ipv4.conf.default.accept_redirects=0
   sysctl -w net.ipv4.route.flush=1
}
```

- IF - IPv6 is enabled on the system:
Set the following parameters in /etc/sysctl.conf or a file in /etc/sysctl.d/ ending
in .conf:
• net.ipv6.conf.all.accept_redirects = 0
• net.ipv6.conf.default.accept_redirects = 0
Example:

```text
# printf '%s\n' "net.ipv6.conf.all.accept_redirects = 0" "net.ipv6.conf.default.accept_redirects = 0" >> /etc/sysctl.d/60-netipv6_sysctl.conf
```

Run the following script to set the active kernel parameters:

```text
#!/usr/bin/env bash
{
   sysctl -w net.ipv6.conf.all.accept_redirects=0
   sysctl -w net.ipv6.conf.default.accept_redirects=0
   sysctl -w net.ipv6.route.flush=1
}
```

Note: If these settings appear in a canonically later file, or later in the same file, these
settings will be overwritten

## 3.3.6 Ensure secure icmp redirects are not accepted (Automated)

Level: L1

Set the following parameters in /etc/sysctl.conf or a file in /etc/sysctl.d/ ending
in .conf:
• net.ipv4.conf.all.secure_redirects = 0
• net.ipv4.conf.default.secure_redirects = 0
Example:

```text
# printf '%s\n' "net.ipv4.conf.all.secure_redirects = 0" "net.ipv4.conf.default.secure_redirects = 0" >> /etc/sysctl.d/60-netipv4_sysctl.conf
```

Run the following script to set the active kernel parameters:

```text
#!/usr/bin/env bash
{
   sysctl -w net.ipv4.conf.all.secure_redirects=0
   sysctl -w net.ipv4.conf.default.secure_redirects=0
   sysctl -w net.ipv4.route.flush=1
}
```

Note: If these settings appear in a canonically later file, or later in the same file, these
settings will be overwritten

## 3.3.7 Ensure reverse path filtering is enabled (Automated)

Level: L1 Server , L1 Workstation , STIG

Set the following parameters in /etc/sysctl.conf or a file in /etc/sysctl.d/ ending
in .conf:
• net.ipv4.conf.all.rp_filter = 1
• net.ipv4.conf.default.rp_filter = 1
Example:

```text
# printf '%s\n' "net.ipv4.conf.all.rp_filter = 1" "net.ipv4.conf.default.rp_filter = 1" >> /etc/sysctl.d/60-netipv4_sysctl.conf
```

Run the following script to set the active kernel parameters:

```text
#!/usr/bin/env bash
{
   sysctl -w net.ipv4.conf.all.rp_filter=1
   sysctl -w net.ipv4.conf.default.rp_filter=1
   sysctl -w net.ipv4.route.flush=1
}
```

Note: If these settings appear in a canonically later file, or later in the same file, these
settings will be overwritten

## 3.3.8 Ensure source routed packets are not accepted (Automated)

Level: L1 Server , L1 Workstation , STIG

Set the following parameters in /etc/sysctl.conf or a file in /etc/sysctl.d/ ending
in .conf:
• net.ipv4.conf.all.accept_source_route = 0
• net.ipv4.conf.default.accept_source_route = 0
Example:

```text
# printf '%s\n' "net.ipv4.conf.all.accept_source_route = 0" "net.ipv4.conf.default.accept_source_route = 0" >> /etc/sysctl.d/60-netipv4_sysctl.conf
```

Run the following script to set the active kernel parameters:

```text
#!/usr/bin/env bash
{
   sysctl -w net.ipv4.conf.all.accept_source_route=0
   sysctl -w net.ipv4.conf.default.accept_source_route=0
   sysctl -w net.ipv4.route.flush=1
}
```

- IF - IPv6 is enabled on the system:
Set the following parameters in /etc/sysctl.conf or a file in /etc/sysctl.d/ ending
in .conf:
• net.ipv6.conf.all.accept_source_route = 0
• net.ipv6.conf.default.accept_source_route = 0
Example:

```text
# printf '%s\n' "net.ipv6.conf.all.accept_source_route = 0" "net.ipv6.conf.default.accept_source_route = 0" >> /etc/sysctl.d/60-netipv6_sysctl.conf
```

Run the following command to set the active kernel parameters:

```text
#!/usr/bin/env bash
{
   sysctl -w net.ipv6.conf.all.accept_source_route=0
   sysctl -w net.ipv6.conf.default.accept_source_route=0
   sysctl -w net.ipv6.route.flush=1
}
```

Note: If these settings appear in a canonically later file, or later in the same file, these
settings will be overwritten

## 3.3.9 Ensure suspicious packets are logged (Automated)

Level: L1

Set the following parameters in /etc/sysctl.conf or a file in /etc/sysctl.d/ ending
in .conf:
• net.ipv4.conf.all.log_martians = 1
• net.ipv4.conf.default.log_martians = 1
Example:

```text
# printf '%s\n' "net.ipv4.conf.all.log_martians = 1" "net.ipv4.conf.default.log_martians = 1" >> /etc/sysctl.d/60-netipv4_sysctl.conf
```

Run the following script to set the active kernel parameters:

```text
#!/usr/bin/env bash
{
   sysctl -w net.ipv4.conf.all.log_martians=1
   sysctl -w net.ipv4.conf.default.log_martians=1
   sysctl -w net.ipv4.route.flush=1
}
```

Note: If these settings appear in a canonically later file, or later in the same file, these
settings will be overwritten

## 3.3.10 Ensure tcp syn cookies is enabled (Automated)

Level: L1

Set the following parameter in /etc/sysctl.conf or a file in /etc/sysctl.d/ ending
in .conf:
• net.ipv4.tcp_syncookies = 1
Example:

```text
# printf '%s\n' "net.ipv4.tcp_syncookies = 1" >> /etc/sysctl.d/60-netipv4_sysctl.conf
```

Run the following script to set the active kernel parameters:

```text
#!/usr/bin/env bash
{
   sysctl -w net.ipv4.tcp_syncookies=1
   sysctl -w net.ipv4.route.flush=1
}
```

Note: If these settings appear in a canonically later file, or later in the same file, these
settings will be overwritten

## 3.3.11 Ensure ipv6 router advertisements are not accepted (Automated)

Level: L1 Server , L1 Workstation , STIG

- IF - IPv6 is enabled on the system:
Set the following parameters in /etc/sysctl.conf or a file in /etc/sysctl.d/ ending
in .conf:
• net.ipv6.conf.all.accept_ra = 0
• net.ipv6.conf.default.accept_ra = 0
Example:

```text
# printf '%s\n' "net.ipv6.conf.all.accept_ra = 0" "net.ipv6.conf.default.accept_ra = 0" >> /etc/sysctl.d/60-netipv6_sysctl.conf
```

Run the following script to set the active kernel parameters:

```text
#!/usr/bin/env bash
{
   sysctl -w net.ipv6.conf.all.accept_ra=0
   sysctl -w net.ipv6.conf.default.accept_ra=0
   sysctl -w net.ipv6.route.flush=1
}
```

Note: If these settings appear in a canonically later file, or later in the same file, these
settings will be overwritten

## 3.3.12 Ensure net.ipv4.conf.all.forwarding is disabled (Automated)

Level: STIG

Configure the OS to not allow IPv4 packet forwarding, unless the system is a router.
Add or edit the following line in a system configuration file, in the "/etc/sysctl.d/"
directory:

```text
net.ipv4.conf.all.forwarding=0
```

Remove any configurations that conflict with the above from the following locations:

```text
/run/sysctl.d/*.conf
/usr/local/lib/sysctl.d/*.conf
/usr/lib/sysctl.d/*.conf
/lib/sysctl.d/*.conf
/etc/sysctl.conf
/etc/sysctl.d/*.conf
```

Load settings from all system configuration files with the following command:

```text
# sysctl --system
```

## 3.4 Ensure at least two name servers are configured if using DNS resolution (Automated)

Level: STIG

Configure the operating system to use two or more name servers for DNS resolution.
By default, "NetworkManager" on RHEL 8 operating systems dynamically updates the
/etc/resolv.conf file with the DNS settings from active "NetworkManager" connection
profiles. However, this feature can be disabled to allow manual configurations.
If manually configuring DNS, edit the "/etc/resolv.conf" file to uncomment or add the two
or more "nameserver" option lines with the IP address of local authoritative name
servers. If local host resolution is being performed, the "/etc/resolv.conf" file must be
empty. An empty "/etc/resolv.conf" file can be created as follows:

```text
# echo -n > /etc/resolv.conf
```

## 4.1.1.1 Ensure nftables base chains exist (Automated)

Level: L1

- IF not using FirewallD -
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

## 4.1.1.2 Ensure host based firewall loopback traffic is configured (Automated)

Level: L1

Run the following script to implement the loopback rules:

```text
#!/usr/bin/env bash
{
   l_hbfw=""
   if systemctl is-enabled firewalld.service | grep -q 'enabled' && systemctl is-enabled nftables.service | grep -q 'enabled'; then
      echo -e "\n - Error - Both FirewallD and NFTables are enabled\n -Please follow recommendation: \"Ensure a single firewall configuration utility is in use\""
   elif ! systemctl is-enabled firewalld.service | grep -q 'enabled' && ! systemctl is-enabled nftables.service | grep -q 'enabled'; then
      echo -e "\n - Error - Neither FirewallD or NFTables is enabled\n -Please follow recommendation: \"Ensure a single firewall configuration utility is in use\""
   else
      if systemctl is-enabled firewalld.service | grep -q 'enabled' && ! systemctl is-enabled nftables.service | grep -q 'enabled'; then
         echo -e "\n - FirewallD is in use on the system" && l_hbfw="fwd"
      elif ! systemctl is-enabled firewalld.service | grep -q 'enabled' && systemctl is-enabled nftables.service | grep -q 'enabled'; then
         echo -e "\n - NFTables is in use on the system" && l_hbfw="nft"
      fi
      l_ipsaddr="$(nft list ruleset | awk '/filter_IN_public_deny|hook\s+input\s+/,/\}\s*(#.*)?$/' | grep -P --'ip\h+saddr')"
      if ! nft list ruleset | awk '/hook\s+input\s+/,/\}\s*(#.*)?$/' | grep -Pq -- '\H+\h+"lo"\h+accept'; then
         echo -e "\n - Enabling input to accept for loopback address"
         if [ "$l_hbfw" = "fwd" ]; then
            firewall-cmd --permanent --zone=trusted --add-interface=lo
            firewall-cmd --reload
         elif [ "$l_hbfw" = "nft" ]; then
            nft add rule inet filter input iif lo accept
         fi
      fi
      if ! grep -Pq --'ip\h+saddr\h+127\.0\.0\.0\/8\h+(counter\h+packets\h+\d+\h+bytes\h+\d+\h+)?drop' <<< "$l_ipsaddr" && ! grep -Pq --'ip\h+daddr\h+\!\=\h+127\.0\.0\.1\h+ip\h+saddr\h+127\.0\.0\.1\h+drop' <<< "$l_ipsaddr"; then
         echo -e "\n - Setting IPv4 network traffic from loopback address to drop"
         if [ "$l_hbfw" = "fwd" ]; then
            firewall-cmd --permanent --add-rich-rule='rule family=ipv4 source address="127.0.0.1" destination not address="127.0.0.1" drop'
            firewall-cmd --permanent --zone=trusted --add-rich-rule='rule family=ipv4 source address="127.0.0.1" destination not address="127.0.0.1" drop'
            firewall-cmd --reload
         elif [ "$l_hbfw" = "nft" ]; then
            nft add rule inet filter input ip saddr 127.0.0.0/8 counter drop
         fi
      fi
      if grep -Pq -- '^\h*0\h*$' /sys/module/ipv6/parameters/disable; then
         l_ip6saddr="$(nft list ruleset | awk '/filter_IN_public_deny|hook input/,/}/' | grep 'ip6 saddr')"
         if ! grep -Pq 'ip6\h+saddr\h+::1\h+(counter\h+packets\h+\d+\h+bytes\h+\d+\h+)?drop' <<< "$l_ip6saddr" && ! grep -Pq --'ip6\h+daddr\h+\!=\h+::1\h+ip6\h+saddr\h+::1\h+drop' <<< "$l_ip6saddr"; then
            echo -e "\n - Setting IPv6 network traffic from loopback address to drop"
            if [ "$l_hbfw" = "fwd" ]; then
               firewall-cmd --permanent --add-rich-rule='rule family=ipv6 source address="::1" destination not address="::1" drop'
               firewall-cmd --permanent --zone=trusted --add-rich-rule='rule family=ipv6 source address="::1" destination not address="::1" drop'
               firewall-cmd --reload
            elif [ "$l_hbfw" = "nft" ]; then
               nft add rule inet filter input ip6 saddr ::1 counter drop
            fi
         fi
      fi
   fi
}
```

## 4.1.1.3 Ensure firewalld drops unnecessary services and ports (Manual)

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

## 4.1.1.4 Ensure nftables established connections are configured (Manual)

Level: L1

If NFTables utility is in use on your system:
Configure nftables in accordance with site policy. The following commands will
implement a policy to allow all established connections:

```text
# systemctl is-enabled nftables.service | grep -q 'enabled' && nft add rule inet filter input ip protocol tcp ct state established accept
# systemctl is-enabled nftables.service | grep -q 'enabled' && nft add rule inet filter input ip protocol udp ct state established accept
# systemctl is-enabled nftables.service | grep -q 'enabled' && nft add rule inet filter input ip protocol icmp ct state established accept
```

## 4.1.1.5 Ensure nftables default deny firewall policy (Automated)

Level: L1

If NFTables utility is in use on your system:
Run the following command for the base chains with the input, forward, and output
hooks to implement a default DROP policy:

```text
# nft chain <table family> <table name> <chain name> { policy drop \; }
```

Example:

```text
# nft chain inet filter input { policy drop \; }
# nft chain inet filter forward { policy drop \; }
```

## 4.1.2 Ensure the firewall is configured to remove unnecessary use of functions, ports, protocols, and/or services (Manual)

Level: STIG

Update the host's firewall settings and/or running services to comply with the PPSM
Component Local Service Assessment (CLSA) for the site or program and the PPSM
CAL.

## 4.1.3 Ensure firewalld service is enabled and running (Automated)

Level: STIG

Run the following command to enable and start firewalld

```text
# systemctl --now enable firewalld
```

## 4.1.4 Ensure nftables is installed (Automated)

Level: L1

Run the following command to install nftables

```text
# dnf install nftables
```

## 4.1.5 Ensure a single firewall configuration utility is in use (Automated)

Level: L1

Run the following script to ensure that a single firewall utility is in use on the system:

```text
#!/usr/bin/env bash
{
   l_output="" l_output2="" l_fwd_status="" l_nft_status="" l_fwutil_status=""
   # Determine FirewallD utility Status
   rpm -q firewalld > /dev/null 2>&1 && l_fwd_status="$(systemctl is-enabled firewalld.service):$(systemctl is-active firewalld.service)"
   # Determine NFTables utility Status
   rpm -q nftables > /dev/null 2>&1 && l_nft_status="$(systemctl is-enabled nftables.service):$(systemctl is-active nftables.service)"
   l_fwutil_status="$l_fwd_status:$l_nft_status"
   case $l_fwutil_status in
      enabled:active:masked:inactive|enabled:active:disabled:inactive)
         echo -e "\n - FirewallD utility is in use, enabled and active\n -NFTables utility is correctly disabled or masked and inactive\n - no remediation required" ;;
      masked:inactive:enabled:active|disabled:inactive:enabled:active)
         echo -e "\n - NFTables utility is in use, enabled and active\n -FirewallD utility is correctly disabled or masked and inactive\n - no remediation required" ;;
      enabled:active:enabled:active)
         echo -e "\n - Both FirewallD and NFTables utilities are enabled and active\n - stopping and masking NFTables utility"
         systemctl stop nftables && systemctl --now mask nftables ;;
      enabled:*:enabled:*)
         echo -e "\n - Both FirewallD and NFTables utilities are enabled\n -remediating"
         if [ "$(awk -F: '{print $2}' <<< "$l_fwutil_status")" = "active" ] && [ "$(awk -F: '{print $4}' <<< "$l_fwutil_status")" = "inactive" ]; then
            echo " - masking NFTables utility"
            systemctl stop nftables && systemctl --now mask nftables
         elif [ "$(awk -F: '{print $4}' <<< "$l_fwutil_status")" = "active" ] && [ "$(awk -F: '{print $2}' <<< "$l_fwutil_status")" = "inactive" ]; then
            echo " - masking FirewallD utility"
            systemctl stop firewalld && systemctl --now mask firewalld
         fi ;;
      *:active:*:active)
         echo -e "\n - Both FirewallD and NFTables utilities are active\n -remediating"
         if [ "$(awk -F: '{print $1}' <<< "$l_fwutil_status")" = "enabled" ] && [ "$(awk -F: '{print $3}' <<< "$l_fwutil_status")" != "enabled" ]; then
            echo " - stopping and masking NFTables utility"
            systemctl stop nftables && systemctl --now mask nftables
         elif [ "$(awk -F: '{print $3}' <<< "$l_fwutil_status")" = "enabled" ] && [ "$(awk -F: '{print $1}' <<< "$l_fwutil_status")" != "enabled" ]; then
            echo " - stopping and masking FirewallD utility"
            systemctl stop firewalld && systemctl --now mask firewalld
         fi ;;
      :enabled:active)
         echo -e "\n - NFTables utility is in use, enabled, and active\n -FirewallD package is not installed\n - no remediation required" ;;
      :)
         echo -e "\n - Neither FirewallD or NFTables is installed.\n -remediating\n - installing NFTables"
         dnf -q install nftables ;;
      *:*:)
         echo -e "\n - NFTables package is not installed on the system\n -remediating\n - installing NFTables"
         dnf -q install nftables ;;
      *)
         echo -e "\n - Unable to determine firewall state" ;;
   esac
}
```

## 4.1.6 Ensure "nftables" is configured to allow rate limits on any connection to the system (Automated)

Level: STIG

Configure "nftables" to be the default "firewallbackend" for "firewalld" by adding or
editing the following line in "etc/firewalld/firewalld.conf":

```text
FirewallBackend=nftables
```

Establish rate-limiting rules based on organization-defined types of DoS attacks on
impacted network interfaces.

## 4.1.7 Ensure "firewalld" is installed (Automated)

Level: STIG

Install "firewalld" with the following command:

```text
# dnf install firewalld.noarch
```

## 4.1.8 Ensure "firewalld" is configured to employ a deny-all, allow- by-exception policy for allowing connections to other systems (Manual)

Level: STIG

Configure the "firewalld" daemon to employ a deny-all, allow-by-exception with the
following commands:

```text
# firewall-cmd --permanent --new-zone=[custom]
# cp /usr/lib/firewalld/zones/drop.xml /etc/firewalld/zones/[custom].xml
```

This will provide a clean configuration file to work with that employs a deny-all
approach. Next, add the exceptions that are required for mission functionality.
Note: Add the exceptions that are required for mission functionality and update the
short title in the xml file to match the [custom] zone name.
Reload the firewall rules to make the new [custom] zone available to load:

```text
# firewall-cmd --reload
```

Set the default zone to the new [custom] zone:

```text
# firewall-cmd --set-default-zone=[custom]
```

Note: This is a runtime and permanent change.

## 5.1.1 Ensure openssh-server is installed (Automated)

Level: STIG

Install SSH packages onto the host with the following command:

```text
# dnf install openssh-server.x86_64
```

## 5.1.2 Ensure permissions on /etc/ssh/sshd_config are configured (Automated)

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

## 5.1.3 Ensure permissions on SSH private host key files are configured (Automated)

Level: L1 Server , L1 Workstation , STIG

Run the following script to set mode, ownership, and group on the private SSH host key
files:

```text
#!/usr/bin/env bash
{
   a_output=(); a_output2=(); l_ssh_group_name="$(awk -F: '($1 ~ /^(ssh_keys|_?ssh)$/) {print $1}' /etc/group)"
   f_file_access_fix()
   {
      while IFS=: read -r l_file_mode l_file_owner l_file_group; do
         a_out2=()
         [ "$l_file_group" = "$l_ssh_group_name" ] && l_pmask="0137" || l_pmask="0177"
         l_maxperm="$( printf '%o' $(( 0777 & ~$l_pmask )) )"
         if [ $(( $l_file_mode & $l_pmask )) -gt 0 ]; then
            a_out2+=("    Mode: \"$l_file_mode\" should be mode: \"$l_maxperm\" or more restrictive" \
            "    updating to mode: \:$l_maxperm\"")
            if [ "l_file_group" = "$l_ssh_group_name" ]; then
               chmod u-x,g-wx,o-rwx "$l_file"
            else
               chmod u-x,go-rwx "$l_file"
            fi
         fi
         if [ "$l_file_owner" != "root" ]; then
            a_out2+=("    Owned by: \"$l_file_owner\" should be owned by \"root\"" \
            "    Changing ownership to \"root\"")
            chown root "$l_file"
         fi
         if [[ ! "$l_file_group" =~ ($l_ssh_group_name|root) ]]; then
            [ -n "$l_ssh_group_name" ] && l_new_group="$l_ssh_group_name" || l_new_group="root"
            a_out2+=("    Owned by group \"$l_file_group\" should be group owned by: \"$l_ssh_group_name\" or \"root\"" \
            "    Changing group ownership to \"$l_new_group\"")
            chgrp "$l_new_group" "$l_file"
         fi
         if [ "${#a_out2[@]}" -gt "0" ]; then
            a_output2+=("  - File: \"$l_file\"" "${a_out2[@]}")
         else
            a_output+=("  - File: \"$l_file\"" \
            "Correct: mode: \"$l_file_mode\", owner: \"$l_file_owner\", and group owner: \"$l_file_group\" configured")
         fi
      done < <(stat -Lc '%#a:%U:%G' "$l_file")
   }
   while IFS= read -r -d $'\0' l_file; do
      if ssh-keygen -lf &>/dev/null "$l_file"; then
         file "$l_file" | grep -Piq -- '\bopenssh\h+([^#\n\r]+\h+)?private\h+key\b' && f_file_access_fix
      fi
   done < <(find -L /etc/ssh -xdev -type f -print0 2>/dev/null)
   if [ "${#a_output2[@]}" -le "0" ]; then
      printf '%s\n' "" " - No access changes required" ""
   else
      printf '%s\n' "" " - Remediation results:" "${a_output2[@]}" ""
   fi
}
```

## 5.1.4 Ensure permissions on SSH public host key files are configured (Automated)

Level: L1 Server , L1 Workstation , STIG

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

## 5.1.5 Ensure sshd access is configured (Automated)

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
•
Be advised that these options are "ANDed" together. If both AllowUsers and
AllowGroups are set, connections will be limited to the list of users that are also
a member of an allowed group. It is recommended that only one be set for clarity
and ease of administration.
• It is easier to manage an allow list than a deny list. In a deny list, you could
potentially add a user or group and forget to add it to the deny list.

## 5.1.6 Ensure sshd Banner is configured (Automated)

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

## 5.1.7 Ensure sshd Ciphers are configured (Automated)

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
- IF - CVE-2023-48795 has been addressed, and it meets local site policy, chacha20-
poly1305 may be removed from the list of excluded ciphers.
Create or edit a file in /etc/crypto-policies/policies/modules/ ending in .pmod
and add or modify the the following line:

```text
cipher@SSH = -3DES-CBC -AES-128-CBC -AES-192-CBC -AES-256-CBC -CHACHA20-POLY1305
```

Example:

```text
# printf '%s\n' "# This is a subpolicy to disable weak ciphers" "# for the SSH protocol (libssh and OpenSSH)" "cipher@SSH = -3DES-CBC -AES-128-CBC -AES-192-CBC -AES-256-CBC -CHACHA20-POLY1305" >> /etc/crypto-policies/policies/modules/NO-SSHWEAKCIPHERS.pmod
```

Run the following command to update the system-wide cryptographic policy

```text
# update-crypto-policies --set <CRYPTO_POLICY>:<CRYPTO_SUBPOLICY1>:<CRYPTO_SUBPOLICY2>:<CRYPTO_SUBPOLICY3>
```

Example:

```text
# update-crypto-policies --set DEFAULT:NO-SHA1:NO-WEAKMAC:NO-SSHCBC:NO-SSHCHACHA20:NO-SSHWEAKCIPHERS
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
Ciphers -3des-cbc,aes128-cbc,aes192-cbc,aes256-cbc,chacha20-poly1305@openssh.com
```

## 5.1.8 Ensure sshd ClientAliveInterval and ClientAliveCountMax are configured (Automated)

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

## 5.1.9 Ensure sshd DisableForwarding is enabled (Automated)

Level: L1 Workstation , L2 Server

Edit the /etc/ssh/sshd_config file to set the DisableForwarding parameter to yes
above any Include entry as follows:

```text
DisableForwarding yes
```

Note: First occurrence of a option takes precedence. If Include locations are enabled,
used, and order of precedence is understood in your environment, the entry may be
created in a file in Include location.

## 5.1.10 Ensure sshd GSSAPIAuthentication is disabled (Automated)

Level: L1 Workstation , L2 Server , STIG

Edit the /etc/ssh/sshd_config file to set the GSSAPIAuthentication parameter to
no above any Include and Match entries as follows:

```text
GSSAPIAuthentication no
```

Note: First occurrence of an option takes precedence, Match set statements
withstanding. If Include locations are enabled, used, and order of precedence is
understood in your environment, the entry may be created in a file in Include location.

## 5.1.11 Ensure sshd HostbasedAuthentication is disabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the HostbasedAuthentication parameter
to no above any Include and Match entries as follows:

```text
HostbasedAuthentication no
```

Note: First occurrence of a option takes precedence, Match set statements
withstanding. If Include locations are enabled, used, and order of precedence is
understood in your environment, the entry may be created in a file in Include location.

## 5.1.12 Ensure sshd IgnoreRhosts is enabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the IgnoreRhosts parameter to yes above
any Include and Match entries as follows:

```text
IgnoreRhosts yes
```

Note: First occurrence of a option takes precedence, Match set statements
withstanding. If Include locations are enabled, used, and order of precedence is
understood in your environment, the entry may be created in a file in Include location.

## 5.1.13 Ensure sshd KexAlgorithms is configured (Automated)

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

## 5.1.14 Ensure sshd LoginGraceTime is configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the LoginGraceTime parameter to 60
seconds or less above any Include entry as follows:

```text
LoginGraceTime 60
```

Note: First occurrence of a option takes precedence. If Include locations are enabled,
used, and order of precedence is understood in your environment, the entry may be
created in a file in Include location.

## 5.1.15 Ensure sshd LogLevel is configured (Automated)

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

## 5.1.16 Ensure sshd MACs are configured (Automated)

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
- IF - CVE-2023-48795 has not been reviewed and addressed, Recommendation
"Ensure system wide crypto policy disables EtM for ssh" should be followed.
Create or edit a file in /etc/crypto-policies/policies/modules/ ending in .pmod
and add or modify the the following line:

```text
mac@SSH = -HMAC-MD5* -UMAC-64* -UMAC-128*
```

Example:

```text
# printf '%s\n' "# This is a subpolicy to disable weak MACs" "# for the SSH protocol (libssh and OpenSSH)" "mac@SSH = -HMAC-MD5* -UMAC-64* -UMAC-128*" >> /etc/crypto-policies/policies/modules/NO-SSHWEAKMACS.pmod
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

- IF - CVE-2023-48795 has not been reviewed and addressed, the following etm MACs
should be added to the exclude list: hmac-sha1-etm@openssh.com,hmac-sha2-256-
etm@openssh.com,hmac-sha2-512-etm@openssh.com

## 5.1.17 Ensure sshd MaxAuthTries is configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the MaxAuthTries parameter to 4 or less
above any Include and Match entries as follows:

```text
MaxAuthTries 4
```

Note: First occurrence of an option takes precedence, Match set statements
withstanding. If Include locations are enabled, used, and order of precedence is
understood in your environment, the entry may be created in a file in Include location.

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

## 5.1.19 Ensure sshd MaxStartups is configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the MaxStartups parameter to 10:30:60 or
more restrictive above any Include entries as follows:

```text
MaxStartups 10:30:60
```

Note: First occurrence of a option takes precedence. If Include locations are enabled,
used, and order of precedence is understood in your environment, the entry may be
created in a file in Include location.

## 5.1.20 Ensure sshd PermitEmptyPasswords is disabled (Automated)

Level: L1 Server , L1 Workstation , STIG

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

## 5.1.21 Ensure sshd PermitRootLogin is disabled (Automated)

Level: L1 Server , L1 Workstation , STIG

Edit the /etc/ssh/sshd_config file to set the PermitRootLogin parameter to no
above any Include and Match entries as follows:

```text
PermitRootLogin no
```

Note: First occurrence of an option takes precedence, Match set statements
withstanding. If Include locations are enabled, used, and order of precedence is
understood in your environment, the entry may be created in a file in Include location.

## 5.1.22 Ensure sshd PermitUserEnvironment is disabled (Automated)

Level: L1 Server , L1 Workstation , STIG

Edit the /etc/ssh/sshd_config file to set the PermitUserEnvironment parameter to
no above any Include entries as follows:

```text
PermitUserEnvironment no
```

Note: First occurrence of an option takes precedence. If Include locations are enabled,
used, and order of precedence is understood in your environment, the entry may be
created in a file in Include location.

## 5.1.23 Ensure sshd UsePAM is enabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the UsePAM parameter to yes above any
Include entries as follows:

```text
UsePAM yes
```

Note: First occurrence of an option takes precedence. If Include locations are enabled,
used, and order of precedence is understood in your environment, the entry may be
created in a file in Include location.

## 5.1.24 Ensure sshd private key files have a passcode (Manual)

Level: STIG

Run the following command to create a new private and public key pair that utilizes a
passcode:

```text
# ssh-keygen -n <passphrase>
```

## 5.1.25 Ensure sshd X11Forwarding is disabled (Automated)

Level: STIG

Edit the /etc/ssh/sshd_config file to set the X11Forwarding parameter to no above
any Include and Match entries as follows:

```text
X11Forwarding no
```

Note: First occurrence of a option takes precedence, Match set statements
withstanding. If Include locations are enabled, used, and order of precedence is
understood in your environment, the entry may be created in a file in Include location.

## 5.1.26 Ensure sshd ClientAliveInterval is configured (Automated)

Level: STIG

Edit the /etc/ssh/sshd_config file to set the ClientAliveInterval parameter to a
value of 600 or less above any Include and Match entries as follows:

```text
ClientAliveInterval 600
```

Note: First occurrence of a option takes precedence, Match set statements
withstanding. If Include locations are enabled, used, and order of precedence is
understood in your environment, the entry may be created in a file in Include location.
In order for the changes to take effect, the SSH daemon must be restarted.

```text
# systemctl reload-or-restart sshd.service
```

## 5.1.27 Ensure sshd ClientAliveCountMax is configured (Automated)

Level: STIG

Edit the /etc/ssh/sshd_config file to set the ClientAliveCountMax parameter to 1
above any Include and Match entries as follows:

```text
ClientAliveCountMax 1
```

Note: First occurrence of a option takes precedence, Match set statements
withstanding. If Include locations are enabled, used, and order of precedence is
understood in your environment, the entry may be created in a file in Include location.
For the changes to take effect, the SSH daemon must be restarted:

```text
# systemctl reload-or-restart sshd.service
```

## 5.1.28 Ensure the SSH server is configured to use only MACs employing FIPS 140-2-approved algorithms (Automated)

Level: STIG

Configure the SSH server to use only MACs employing FIPS 140-2-approved
algorithms by updating the "/etc/crypto-policies/back-ends/opensshserver.config" file
with the following line:

```text
-oMACS=hmac-sha2-512,hmac-sha2-256,hmac-sha2-512-etm@openssh.com,hmac-sha2-256-etm@openssh.com
```

A reboot is required for the changes to take effect.

## 5.1.29 Ensure the SSH server is configured to use only ciphers employing FIPS 140-2-approved algorithms (Automated)

Level: STIG

Configure the RHEL 8 SSH server to use only ciphers employing FIPS 140-2-approved
algorithms by updating the "/etc/crypto-policies/back-ends/opensshserver.config" file
with the following line:

```text
-oCiphers=aes256-ctr,aes192-ctr,aes128-ctr,aes256-gcm@openssh.com,aes128-gcm@openssh.com
```

A reboot is required for the changes to take effect.

## 5.1.30 Ensure sshd is configured to use only FIPS-validated key exchange algorithms (Automated)

Level: STIG

Edit the /etc/crypto-policies/back-ends/opensshserver.config file and
add/modify the KexAlgorithms to use only FIPS-validated key exchange algorithms:

```text
-oKexAlgorithms=ecdh-sha2-nistp256,ecdh-sha2-nistp384,ecdh-sha2-nistp521,diffie-hellman-group-exchange-sha256,diffie-hellman-group14-sha256,diffie-hellman-group16-sha512,diffie-hellman-group18-sha512
```

A reboot is required for the changes to take effect.

## 5.1.31 Ensure the SSH server uses strong entropy (Automated)

Level: STIG

Configure the operating system SSH server to use strong entropy.
Add or modify the following line in the "/etc/sysconfig/sshd" file.

```text
SSH_USE_STRONG_RNG=32
```

The SSH service must be restarted for changes to take effect.

## 5.1.32 Ensure sshd StrictModes is enabled (Automated)

Level: STIG

Configure SSH to perform strict mode checking of home directory configuration files.
Edit the /etc/ssh/sshd_config file to set the StrictModes parameter to yes above
any Include entry as follows:

```text
StrictModes yes
```

Note: First occurrence of a option takes precedence. If Include locations are enabled,
used, and order of precedence is understood in your environment, the entry may be
created in a file in Include location.
The SSH daemon must be restarted for the changes to take effect. To restart the SSH
daemon, run the following command:

```text
# systemctl reload-or-restart sshd.service
```

## 5.1.33 Ensure sshd Banner is configured to display the Standard Mandatory DoD Notice and Consent Banner (Manual)

Level: STIG

Edit the /etc/ssh/sshd_config file to set the Banner parameter above any Include
and Match entries as follows:

```text
Banner /etc/issue.net
```

Note: First occurrence of a option takes precedence, Match set statements
withstanding. If Include locations are enabled, used, and order of precedence is
understood in your environment, the entry may be created in a file in Include location.
Edit the file being called by the Banner argument with the appropriate contents
according to your site policy:
Example:

```text
# a_dod_banner=("You are accessing a U.S. Government (USG) Information System (IS) that is provided for USG-authorized use only." "" "By using this IS (which includes any device attached to this IS), you consent to the following conditions:" "" "-The USG routinely intercepts and monitors communications on this IS for purposes including, but not limited to, penetration" "testing, COMSEC monitoring, network operations and defense, personnel misconduct (PM), law enforcement (LE), and" "counterintelligence (CI) investigations." "" "-At any time, the USG may inspect and seize data stored on this IS." "" "-Communications using, or data stored on, this IS are not private, are subject to routine monitoring, interception, and search," "and may be disclosed or used for any USG-authorized purpose." "" "-This IS includes security measures (e.g., authentication and access controls) to protect USG interests--not for your personal" "benefit or privacy." "" "-Notwithstanding the above, using this IS does not constitute consent to PM, LE or CI investigative searching or monitoring of" "the content of privileged communications, or work product, related to personal representation or services by attorneys," "psychotherapists, or clergy, and their assistants. Such communications and work product are private and confidential. See User" "Agreement for details.")
# printf '%s\n' "${a_dod_banner[@]}" > "$(sshd -T | awk '$1 == "banner" {print $2}')"
```

## 5.1.34 Ensure sshd IgnoreUserKnownHosts is enabled (Automated)

Level: STIG

Configure the SSH daemon to not allow authentication using known host’s
authentication.
Edit the /etc/ssh/sshd_config file to set the IgnoreUserKnownHosts parameter to
yes above any Include entry as follows:

```text
IgnoreUserKnownHosts yes
```

Note: First occurrence of a option takes precedence. If Include locations are enabled,
used, and order of precedence is understood in your environment, the entry may be
created in a file in Include location.
The SSH daemon must be restarted for the changes to take effect. To restart the SSH
daemon, run the following command:

```text
# systemctl reload-or-restart sshd.service
```

## 5.1.35 Ensure sshd X11UseLocalhost is enabled (Automated)

Level: STIG

Configure the SSH daemon to prevent remote hosts from connecting to the proxy
display.
Edit the /etc/ssh/sshd_config file to set the X11UseLocalhost parameter to yes
above any Include and Match entries as follows:

```text
X11UseLocalhost yes
```

Note: First occurrence of a option takes precedence, Match set statements
withstanding. If Include locations are enabled, used, and order of precedence is
understood in your environment, the entry may be created in a file in Include location.

## 5.1.36 Ensure sshd KerberosAuthentication is disabled (Automated)

Level: STIG

Configure the SSH daemon to not allow Kerberos authentication.
Edit the /etc/ssh/sshd_config file to set the KerberosAuthentication parameter to
no above any Include and Match entries as follows:

```text
KerberosAuthentication no
```

Note: First occurrence of a option takes precedence, Match set statements
withstanding. If Include locations are enabled, used, and order of precedence is
understood in your environment, the entry may be created in a file in Include location.
The SSH daemon must be restarted for the changes to take effect. To restart the SSH
daemon, run the following command:

```text
# systemctl reload-or-restart sshd.service
```

## 5.1.37 Ensure sshd RekeyLimit is configured (Automated)

Level: STIG

Configure the system to force a frequent session key renegotiation for SSH connections
to the server.
Edit the /etc/ssh/sshd_config file to set the RekeyLimit parameter to 1G 1h above
any Include and Match entries as follows:

```text
RekeyLimit 1G 1h
```

Note: First occurrence of a option takes precedence, Match set statements
withstanding. If Include locations are enabled, used, and order of precedence is
understood in your environment, the entry may be created in a file in Include location.
Restart the SSH daemon for the settings to take effect.

```text
# systemctl reload-or-restart sshd.service
```

## 5.1.38 Ensure sshd PrintLastLog is enabled (Automated)

Level: STIG

Configure SSH to provide users with feedback on when account accesses last occurred
by setting the required configuration options in "/etc/pam.d/sshd" or in the "sshd_config"
file used by the system ("/etc/ssh/sshd_config" will be used in the example) (this file
may be named differently or be in a different location if using a version of SSH that is
provided by a third-party vendor).
Modify the "PrintLastLog" line in "/etc/ssh/sshd_config" to match the following:

```text
PrintLastLog yes
```

Edit the /etc/ssh/sshd_config file to set the PrintLastLog parameter to yes above
any Include entry as follows:

```text
PrintLastLog yes
```

Note: First occurrence of a option takes precedence. If Include locations are enabled,
used, and order of precedence is understood in your environment, the entry may be
created in a file in Include location.
The SSH service must be restarted for changes to "sshd_config" to take effect.
Run the following command to restart the ssh daemon service:

```text
# systemctl reload-or-restart sshd.service
```

## 5.1.39 Ensure SSH is loaded and active (Automated)

Level: STIG

Run the following commands to unmask, enable, and start sshd.service:

```text
# systemctl unmask sshd.service
# systemctl --now enable sshd.service
```

## 5.2.1 Ensure sudo is installed (Automated)

Level: L1

Run the following command to install sudo

```text
# dnf install sudo
```

## 5.2.2 Ensure the sudoers file has the default include directory (Automated)

Level: STIG

Edit the /etc/sudoers file to only include the /etc/sudoers.d directory with visudo -
f \<PATH TO FILE\> and add or modify the following line:

```text
#includedir /etc/sudoers.d
```

## 5.2.3 Ensure sudo commands use pty (Automated)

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

## 5.2.4 Ensure sudo log file exists (Automated)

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

## 5.2.5 Ensure users must provide password for escalation (Automated)

Level: L2 Server , L2 Workstation , STIG

Based on the outcome of the audit procedure, use visudo -f \<PATH TO FILE\> to edit
the relevant sudoers file.
Remove any line with occurrences of NOPASSWD tags in the file.

## 5.2.6 Ensure the sudoers file restricts sudo access to authorized personnel (Automated)

Level: STIG

Remove the following entries from the sudoers file:

```text
ALL ALL=(ALL) ALL
ALL ALL=(ALL:ALL) ALL
```

## 5.2.7 Ensure re-authentication for privilege escalation is not disabled globally (Automated)

Level: L1 Server , L1 Workstation , STIG

Configure the operating system to require users to reauthenticate for privilege
escalation.
Based on the outcome of the audit procedure, use visudo -f \<PATH TO FILE\> to edit
the relevant sudoers file.
Remove any occurrences of !authenticate tags in the file(s).

## 5.2.8 Ensure the sudoers security policy is configured to use the invoking user's password for privilege escalation (Automated)

Level: STIG

Define the following in the Defaults section of the /etc/sudoers file or a configuration
file in the /etc/sudoers.d/ directory:

```text
Defaults !targetpw
Defaults !rootpw
Defaults !runaspw
```

Remove any configurations that conflict with the above from the following locations:
/etc/sudoers
/etc/sudoers.d/

## 5.2.9 Ensure sudo timestamp_timeout is configured (Automated)

Level: L1 Server , L1 Workstation , STIG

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

## 5.2.10 Ensure access to the su command is restricted (Automated)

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

## 5.2.11 Ensure pam_succeed_if does not exist in /etc/pam.d/sudo (Automated)

Level: STIG

Configure the operating system to require users to supply a password for privilege
escalation.
Check the configuration of the "/etc/ pam.d/sudo" file with the following command:

```text
# vi /etc/pam.d/sudo
```

Remove any occurrences of "pam_succeed_if" in the file.

## 5.3.1.1 Ensure latest version of pam is installed (Automated)

Level: L1

- IF - the version of PAM on the system is less that version pam-1.3.1-25:
Run the following command to update to the latest version of PAM:

```text
# dnf upgrade pam
```

## 5.3.1.2 Ensure latest version of authselect is installed (Automated)

Level: L1

Run the following command to install authselect:

```text
# dnf install authselect
```

- IF - the version of authselect on the system is less that version authselect-1.2.6-
1:
Run the following command to update to the latest version of authselect:

```text
# dnf upgrade authselect
```

5.3.2 Configure authselect
Authselect is a utility that simplifies the configuration of user authentication. Authselect
offers ready-made profiles that can be universally used with all modern identity
management systems
Authselect makes testing and troubleshooting easy because it only modifies files in
these directories:
• /etc/nsswitch.conf
• /etc/pam.d/* files
• /etc/dconf/db/distro.d/* files
You can create and deploy a custom profile by customizing one of the default profiles,
the sssd, winbind, or the nis profile. This is particularly useful if Modifying a ready-made
authselect profile is not enough for your needs. When you deploy a custom profile, the
profile is applied to every user logging into the given host. This would be the
recommended method, so that the existing profiles can remain unmodified.
Profile Directories - Profiles can be found in one of three directories:
• /usr/share/authselect/default - Read-only directory containing profiles
shipped together with authselect.
• /usr/share/authselect/vendor - Read-only directory for vendor-specific
profiles that can override the ones in default directory.
• /etc/authselect/custom - Place for administrator-defined profiles.
Profile Files - Each profile consists of one or more of these files which provide a
mandatory profile description and describe the changes that are done to the system:
• README - Description of the profile. The first line must be a name of the profile.
• system-auth - PAM stack that is included from nearly all individual service
configuration files.
• password-auth, smartcard-auth, fingerprint-auth - These PAM stacks are
for applications which handle authentication from different types of devices via
simultaneously running individual conversations instead of one aggregate
conversation.
• postlogin - The purpose of this PAM stack is to provide a common place for all
PAM modules which should be called after the stack configured in system-auth
or the other common PAM configuration files. It is included from all individual
service configuration files that provide login service with shell or file access.
Note: the modules in the postlogin configuration file are executed regardless of
the success or failure of the modules in the system-auth configuration file.
• nsswitch.conf - Name Service Switch configuration file. Only maps relevant to
the profile must be set. Maps that are not specified by the profile are included
from /etc/authselect/user-nsswitch.conf.
• dconf-db - Changes to dconf database. The main uses case of this file is to set
changes for gnome login screen in order to enable or disable smartcard and
fingerprint authentication.
• dconf-locks - This file define locks on values set in dconf database.
Conditional lines - Each of these files serves as a template. A template is a plain text file
with optional usage of several operators that can be used to provide some optional
profile features.
• {continue if "feature"} - Immediately stop processing of the file unless
"feature" is defined (the rest of the file content will be removed). If "feature" is
defined, the whole line with this operator will be removed and the rest of the
template will be processed.
• {stop if "feature"} - Opposite of "continue if". Immediately stop processing
of the file if "feature" is defined (the rest of the file content will be removed). If
"feature" is not defined, the whole line with this operator will be removed and the
rest of the template will be processed.
• {include if "feature"} - Include the line where this operator is placed only if
"feature" is defined.
• {exclude if "feature"} - Opposite to "include-if". Include the line where this
operator is placed only if "feature" is not defined.
• {imply "implied-feature" if "feature"} - Enable feature "implied-feature"
if feature "feature" is enabled. The whole line with this operator is removed, thus
it is not possible to add anything else around this operator at the same line.
• {if "feature":true|false} - If "feature" is defined, replace this operator with
string "true", otherwise with string "false".
• {if "feature":true} - If "feature" is defined, replace this operator with string
"true", otherwise with an empty string.
Example of creating a custom authselect profile called custom-profile

```text
# authselect create-profile custom-profile -b sssd
```

WARNING:
Do not use authselect if:
• Your host is part of Linux Identity Management. Joining your host to an IdM
domain with the ipa-client-install command automatically configures SSSD
authentication on your host.
• Your host is part of Active Directory via SSSD. Calling the realm join command to
join your host to an Active Directory domain automatically configures SSSD
authentication on your host.
• It is not recommended to change the authselect profiles configured by ipa-client-
install or realm join. If you need to modify them, display the current settings
before making any modifications, so you can revert back to them if necessary

## 5.3.2.1 Ensure active authselect profile includes pam modules (Automated)

Level: L1

Perform the following to create a custom authselect profile, with the modules covered in
this Benchmark correctly included in the custom profile template files
Run the following command to create a custom authselect profile:

```text
# authselect create-profile <custom-profile name> <options>
```

Example:

```text
# authselect create-profile custom-profile -b sssd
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
• The example is based on a custom profile built (copied) from the the SSSD default
authselect profile.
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

## 5.3.2.2 Ensure pam_faillock module is enabled (Automated)

Level: L1 Server , L1 Workstation , STIG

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

## 5.3.2.3 Ensure pam_pwquality module is enabled (Automated)

Level: L1 Server , L1 Workstation , STIG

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

## 5.3.2.4 Ensure pam_pwhistory module is enabled (Automated)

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

## 5.3.2.5 Ensure pam_unix module is enabled (Automated)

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
``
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
``
```

## 5.3.3.1.4 Ensure deny is configured on the pam_faillock module (Automated)

Level: STIG

Configure the operating system to lock an account when three unsuccessful logon
attempts occur.
Add/Modify the appropriate sections of the "/etc/pam.d/system-auth" and
"/etc/pam.d/password-auth" files to match the following lines:

```text
auth required pam_faillock.so preauth dir=/var/log/faillock silent audit deny=3 even_deny_root fail_interval=900 unlock_time=0
auth required pam_faillock.so authfail dir=/var/log/faillock unlock_time=0 account required pam_faillock.so
```

The "sssd" service must be restarted for the changes to take effect. To restart the "sssd"
service, run the following command:

```text
# systemctl restart sssd.service
```

## 5.3.3.1.5 Ensure deny is configured in /etc/security/faillock.conf (Automated)

Level: STIG

Configure the operating system to lock an account when three unsuccessful logon
attempts occur.
Add/Modify the "/etc/security/faillock.conf" file to match the following line:

```text
deny = 3
```

## 5.3.3.1.6 Ensure fail_interval is configured on the pam_faillock module (Automated)

Level: STIG

Configure the operating system to lock an account until released by an administrator
when three unsuccessful logon attempts occur in 15 minutes.
Add/Modify the appropriate sections of the "/etc/pam.d/system-auth" and
"/etc/pam.d/password-auth" files to match the following lines:

```text
auth required pam_faillock.so preauth dir=/var/log/faillock silent audit deny=3 even_deny_root fail_interval=900 unlock_time=0
auth required pam_faillock.so authfail dir=/var/log/faillock unlock_time=0 account required pam_faillock.so
```

The "sssd" service must be restarted for the changes to take effect. To restart the "sssd"
service, run the following command:

```text
# systemctl restart sssd.service
```

## 5.3.3.1.7 Ensure fail_interval is configured in /etc/security/faillock.conf (Automated)

Level: STIG

Configure the operating system to lock an account when three unsuccessful logon
attempts occur in 15 minutes.
Add/Modify the "/etc/security/faillock.conf" file to match the following line:

```text
fail_interval = 900
```

## 5.3.3.1.8 Ensure unlock_time is configured on the pam_faillock module (Automated)

Level: STIG

Configure the operating system to lock an account until released by an administrator
when three unsuccessful logon attempts occur in 15 minutes.
Add/Modify the appropriate sections of the "/etc/pam.d/system-auth" and
"/etc/pam.d/password-auth" files to match the following lines:

```text
auth required pam_faillock.so preauth dir=/var/log/faillock silent audit deny=3 even_deny_root fail_interval=900 unlock_time=0
auth required pam_faillock.so authfail dir=/var/log/faillock unlock_time=0 account required pam_faillock.so
```

The "sssd" service must be restarted for the changes to take effect. To restart the "sssd"
service, run the following command:

```text
# systemctl restart sssd.service
```

## 5.3.3.1.9 Ensure unlock_time is configured in /etc/security/faillock.conf (Automated)

Level: STIG

Configure the operating system to lock an account until released by an administrator
when three unsuccessful logon attempts occur in 15 minutes.
Add/Modify the "/etc/security/faillock.conf" file to match the following line:

```text
unlock_time = 0
```

## 5.3.3.1.10 Ensure dir is configured on the pam_faillock module (Automated)

Level: STIG

Configure the operating system maintain the contents of the faillock directory after a
reboot.
Add/Modify the appropriate sections of the "/etc/pam.d/system-auth" and
"/etc/pam.d/password-auth" files to match the following lines:
Note: Using the default faillock directory of /var/run/faillock will result in the contents
being cleared in the event of a reboot.

```text
auth required pam_faillock.so preauth dir=/var/log/faillock silent audit deny=3 even_deny_root fail_interval=900 unlock_time=0
auth required pam_faillock.so authfail dir=/var/log/faillock unlock_time=0 account required pam_faillock.so
```

The "sssd" service must be restarted for the changes to take effect. To restart the "sssd"
service, run the following command:

```text
# systemctl restart sssd.service
```

## 5.3.3.1.11 Ensure dir is configured in /etc/security/faillock.conf (Automated)

Level: STIG

Configure the operating system maintains the contents of the faillock directory after a
reboot.
Add/Modify the "/etc/security/faillock.conf" file to match the following line:

```text
dir = /var/log/faillock
```

## 5.3.3.1.12 Ensure silent is set on the pam_faillock module (Automated)

Level: STIG

Configure the operating system to prevent informative messages from being presented
at logon attempts.
Add/Modify the appropriate sections of the "/etc/pam.d/system-auth" and
"/etc/pam.d/password-auth" files to match the following lines:

```text
auth required pam_faillock.so preauth dir=/var/log/faillock silent audit deny=3 even_deny_root fail_interval=900 unlock_time=0
auth required pam_faillock.so authfail dir=/var/log/faillock unlock_time=0 account required pam_faillock.so
```

The "sssd" service must be restarted for the changes to take effect. To restart the "sssd"
service, run the following command:

```text
# systemctl restart sssd.service
```

## 5.3.3.1.13 Ensure silent is set in /etc/security/faillock.conf (Automated)

Level: STIG

Configure the operating system to prevent informative messages from being presented
at logon attempts.
Add/Modify the "/etc/security/faillock.conf" file to match the following line:

```text
silent
```

## 5.3.3.1.14 Ensure audit is set on the pam_faillock module (Automated)

Level: STIG

Configure the operating system to log user name information when unsuccessful logon
attempts occur.
Add/Modify the appropriate sections of the "/etc/pam.d/system-auth" and
"/etc/pam.d/password-auth" files to match the following lines:

```text
auth required pam_faillock.so preauth dir=/var/log/faillock silent audit deny=3 even_deny_root fail_interval=900 unlock_time=0
auth required pam_faillock.so authfail dir=/var/log/faillock unlock_time=0 account required pam_faillock.so
```

The "sssd" service must be restarted for the changes to take effect. To restart the "sssd"
service, run the following command:

```text
# systemctl restart sssd.service
```

## 5.3.3.1.15 Ensure audit is set in /etc/security/faillock.conf (Automated)

Level: STIG

Configure the operating system to log user name information when unsuccessful logon
attempts occur.
Add/Modify the "/etc/security/faillock.conf" file to match the following line:

```text
audit
```

## 5.3.3.1.16 Ensure even_deny_root is set on the pam_faillock module (Automated)

Level: STIG

Configure the operating system to include root when locking an account after three
unsuccessful logon attempts occur in 15 minutes.
Add/Modify the appropriate sections of the "/etc/pam.d/system-auth" and
"/etc/pam.d/password-auth" files to match the following lines:

```text
auth required pam_faillock.so preauth dir=/var/log/faillock silent audit deny=3 even_deny_root fail_interval=900 unlock_time=0
auth required pam_faillock.so authfail dir=/var/log/faillock unlock_time=0 account required pam_faillock.so
```

The "sssd" service must be restarted for the changes to take effect. To restart the "sssd"
service, run the following command:

```text
# systemctl restart sssd.service
```

## 5.3.3.1.17 Ensure even_deny_root is set in /etc/security/faillock.conf (Automated)

Level: STIG

Configure the operating system to include root when locking an account after three
unsuccessful logon attempts occur in 15 minutes.
Add/Modify the "/etc/security/faillock.conf" file to match the following line:

```text
even_deny_root
```

## 5.3.3.1.18 Ensure the use of a non-default faillock tally directory while SELinux enforces a targeted policy (Manual)

Level: STIG

Configure RHEL 8 to allow the use of a non-default faillock tally directory while SELinux
enforces a targeted policy.
Create a non-default faillock tally directory (if it does not already exist) with the following
example:

```text
# mkdir /var/log/faillock
```

Update the /etc/selinux/targeted/contexts/files/file_contexts.local with
faillog_t context type for the non-default faillock tally directory with the following
command:

```text
# semanage fcontext -a -t faillog_t "/var/log/faillock(/.*)?"
```

Next, update the context type of the non-default faillock directory/subdirectories and
files with the following command:

```text
# restorecon -R -v /var/log/faillock
```

## 5.3.3.1.19 Ensure the use of a non-default faillock tally directory on the pam_faillock module while SELinux enforces a targeted policy (Manual)

Level: STIG

Configure the OS to allow the use of a non-default faillock tally directory while SELinux
enforces a targeted policy.
Update the /etc/selinux/targeted/contexts/files/file_contexts.local with "faillog_t" context
type for the non-default faillock tally directory with the following command:

```text
# semanage fcontext -a -t faillog_t "/var/log/faillock(/.*)?"
```

Next, update the context type of the non-default faillock directory/subdirectories and
files with the following command:

```text
# restorecon -R -v /var/log/faillock
```

## 5.3.3.2.1 Ensure password number of changed characters is configured (Automated)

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
# printf '\n%s' "difok = 2" >> /etc/security/pwquality.conf.d/50-pwdifok.conf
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

## 5.3.3.2.2 Ensure password length is configured (Automated)

Level: L1

Create or modify a file ending in .conf in the /etc/security/pwquality.conf.d/
directory or the file /etc/security/pwquality.conf and add or modify the following
line to set password length of 14 or more characters. Ensure that password length
conforms to local site policy:
Example:

```text
# sed -ri 's/^\s*minlen\s*=/# &/' /etc/security/pwquality.conf
# printf '\n%s' "minlen = 14" >> /etc/security/pwquality.conf.d/50-pwlength.conf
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

## 5.3.3.2.3 Ensure password complexity is configured (Manual)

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
# printf '%s\n' "dcredit = -1" "ucredit = -1" "ocredit = -1" "lcredit = -1" > /etc/security/pwquality.conf.d/50-pwcomplexity.conf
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

## 5.3.3.2.4 Ensure password same consecutive characters is configured (Automated)

Level: L1 Server , L1 Workstation , STIG

Create or modify a file ending in .conf in the /etc/security/pwquality.conf.d/
directory or the file /etc/security/pwquality.conf and add or modify the following
line to set maxrepeat to 3 or less and not 0. Ensure setting conforms to local site policy:
Example:

```text
# sed -ri 's/^\s*maxrepeat\s*=/# &/' /etc/security/pwquality.conf
# printf '\n%s' "maxrepeat = 3" >> /etc/security/pwquality.conf.d/50-pwrepeat.conf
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

Create or modify a file ending in .conf in the /etc/security/pwquality.conf.d/
directory or the file /etc/security/pwquality.conf and add or modify the following
line to set maxsequence to 3 or less and not 0. Ensure setting conforms to local site
policy:
Example:

```text
# sed -ri 's/^\s*maxsequence\s*=/# &/' /etc/security/pwquality.conf
# printf '\n%s' "maxsequence = 3" >> /etc/security/pwquality.conf.d/50-pwmaxsequence.conf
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

Edit or add the following line in a *.conf file in /etc/security/pwquality.conf.d or
in /etc/security/pwquality.conf:
Example:

```text
printf '\n%s\n' "enforce_for_root" >> /etc/security/pwquality.conf.d/50-pwroot.conf
```

## 5.3.3.2.8 Ensure the operating system enforces a minimum 15- character password length (Automated)

Level: STIG

Configure operating system to enforce a minimum 15-character password length.
Add the following line to "/etc/security/pwquality.conf" (or modify the line to have the
required value):

```text
minlen = 15
```

## 5.3.3.2.9 Ensure ucredit is configured in /etc/security/pwquality.conf (Automated)

Level: STIG

Configure the operating system to enforce password complexity by requiring that at
least one uppercase character be used by setting the "ucredit" option.
Add the following line to /etc/security/pwquality.conf (or modify the line to have the
required value):

```text
ucredit = -1
```

## 5.3.3.2.10 Ensure lcredit is configured in /etc/security/pwquality.conf (Automated)

Level: STIG

Configure the operating system to enforce password complexity by requiring that at
least one lower-case character be used by setting the "lcredit" option.
Add the following line to /etc/security/pwquality.conf (or modify the line to have the
required value):

```text
lcredit = -1
```

## 5.3.3.2.11 Ensure dcredit is configured in /etc/security/pwquality.conf (Automated)

Level: STIG

Configure the operating system to enforce password complexity by requiring that at
least one numeric character be used by setting the "dcredit" option.
Add the following line to /etc/security/pwquality.conf (or modify the line to have the
required value):

```text
dcredit = -1
```

## 5.3.3.2.12 Ensure ocredit is configured in /etc/security/pwquality.conf (Automated)

Level: STIG

Configure the operating system to enforce password complexity by requiring that at
least one special character be used by setting the "ocredit" option.
Add the following line to /etc/security/pwquality.conf (or modify the line to have the
required value):

```text
ocredit = -1
```

## 5.3.3.2.13 Ensure maxclassrepeat is configured in /etc/security/pwquality.conf (Automated)

Level: STIG

Configure the operating system to require the change of the number of repeating
characters of the same character class when passwords are changed by setting the
"maxclassrepeat" option.
Add the following line to "/etc/security/pwquality.conf" conf (or modify the line to have
the required value):

```text
maxclassrepeat = 4
```

## 5.3.3.2.14 Ensure minclass is configured in /etc/security/pwquality.conf (Automated)

Level: STIG

Configure the operating system to require the change of at least four character classes
when passwords are changed by setting the "minclass" option.
Add the following line to "/etc/security/pwquality.conf conf" (or modify the line to have
the required value):

```text
minclass = 4
```

## 5.3.3.2.15 Ensure difok is configured in /etc/security/pwquality.conf (Automated)

Level: STIG

Configure the operating system to require the change of at least eight of the total
number of characters when passwords are changed by setting the "difok" option.
Add the following line to "/etc/security/pwquality.conf" (or modify the line to have the
required value):

```text
difok = 8
```

## 5.3.3.2.16 Ensure dictcheck is configured (Automated)

Level: STIG

Configure the operating system to prevent the use of dictionary words for passwords.
Add or update the following line in the "/etc/security/pwquality.conf" file or a
configuration file in the /etc/pwquality.conf.d/ directory to contain the "dictcheck"
parameter:

```text
dictcheck=1
```

## 5.3.3.2.17 Ensure retry is configured on the pam_pwquality module in /etc/pam.d/system-auth (Automated)

Level: STIG

Configure the operating system to limit the "pwquality" retry option to 3.
Add the following line to the "/etc/pam.d/system-auth" file (or modify the line to have the
required value):

```text
password requisite pam_pwquality.so retry=3
```

## 5.3.3.2.18 Ensure retry is configured on the pam_pwquality module in /etc/pam.d/password-auth (Automated)

Level: STIG

Configure the operating system to limit the "pwquality" retry option to 3.
Add the following line to the "/etc/pam.d/password-auth" file (or modify the line to have
the required value):

```text
password requisite pam_pwquality.so retry=3
```

## 5.3.3.2.19 Ensure retry is configured in /etc/security/pwquality.conf (Automated)

Level: STIG

Configure the operating system to limit the "pwquality" retry option to 3.
Add the following line to the "/etc/security/pwquality.conf" file(or modify the line to have
the required value):

```text
retry = 3
```

Remove any configurations that conflict with the above value.

## 5.3.3.3.1 Ensure password history remember is configured (Automated)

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

## 5.3.3.3.2 Ensure password history is enforced for the root user (Automated)

Level: L1

Edit or add the following line in /etc/security/pwhistory.conf:

```text
enforce_for_root
```

## 5.3.3.3.3 Ensure pam_pwhistory includes use_authtok (Automated)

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

## 5.3.3.3.4 Ensure remember is configured on the pam_pwhistory module in /etc/pam.d/password-auth (Automated)

Level: STIG

Configure the operating system in the password-auth file to prohibit password reuse for
a minimum of five generations.
Add the following line in "/etc/pam.d/password-auth" (or modify the line to have the
required value):

```text
password requisite pam_pwhistory.so use_authtok remember=5 retry=3
```

## 5.3.3.3.5 Ensure remember is configured on the pam_pwhistory module in /etc/pam.d/system-auth (Automated)

Level: STIG

Configure the operating system in the system-auth file to prohibit password reuse for a
minimum of five generations.
Add the following line in "/etc/pam.d/system-auth" (or modify the line to have the
required value):

```text
password requisite pam_pwhistory.so use_authtok remember=5 retry=3
```

## 5.3.3.4.1 Ensure pam_unix does not include nullok (Automated)

Level: L1 Server , L1 Workstation , STIG

Run the following script to verify that the active authselect profile's system-auth and
password-auth files include {if not "without-nullok":nullok} - OR - don't
include the nullok option on the pam_unix.so module:

```text
{
   l_module_name="unix"
   l_profile_name="$(head -1 /etc/authselect/authselect.conf)"
   if [[ ! "$l_profile_name" =~ ^custom\/ ]]; then
      echo " - Follow Recommendation \"Ensure custom authselect profile is used\" and then return to this Recommendation"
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
      sed -ri 's/(^\s*password\s+(requisite|required|sufficient)\s+pam_unix\.so\s+.*)(nullok)(\s*.*)$/\1\2\4/g' $l_file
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

## 5.3.3.4.2 Ensure pam_unix does not include remember (Automated)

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
from the pam_unix.so lines in the active authselect profile password-auth and system-
auth` templates:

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

Run the following command to update the password-auth and system-authfiles
in/etc/pam.d to include pam_unix.so without the remember argument:

```text
# authselect apply-changes
```

## 5.3.3.4.3 Ensure pam_unix includes a strong password hashing algorithm (Automated)

Level: L1

Notes:
• If yescrypt becomes available in a future release, this would also be acceptable.
It is highly recommended that the chosen hashing algorithm is consistent across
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

## 5.3.3.4.4 Ensure pam_unix includes use_authtok (Automated)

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

## 5.3.3.4.5 Ensure pam_unix includes a FIPS 140-2 approved hashing algorithm (Automated)

Level: STIG

Note: This only effects local users and passwords created after updating the files to use
sha512. If it is determined that the password algorithm being used is not sha512, once it
is changed, it is recommended that all user ID's be immediately expired and forced to
change their passwords on next login.
Run the following script to verify the active authselect profile includes the sha512
password hashing algorithm on the password stack's pam_unix.so module lines:

```text
#!/usr/bin/env bash
{
   l_pam_profile="$(head -1 /etc/authselect/authselect.conf)"
   if grep -Pq -- '^custom\/' <<< "$l_pam_profile"; then
      l_pam_profile_path="/etc/authselect/$l_pam_profile"
   else
      l_pam_profile_path="/usr/share/authselect/default/$l_pam_profile"
   fi
   grep -P --'^\h*password\h+(requisite|required|sufficient)\h+pam_unix\.so\h+([^#\n\r]+\h+)?sha512\b' "$l_pam_profile_path"/{password,system}-auth
}
```

Example output:

```text
/etc/authselect/custom/custom-profile/password-auth:password   sufficient pam_unix.so sha512 shadow {if not "without-nullok":nullok} use_authtok /etc/authselect/custom/custom-profile/system-auth:password   sufficient pam_unix.so sha512 shadow {if not "without-nullok":nullok} use_authtok
```

- IF - the output does not include sha512, or includes a different hashing algorithm, run
the following script:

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
      if grep -Pq '^\h*password\h+()\h+pam_unix\.so\h+([^#\n\r]+\h+)?sha512\b' "$l_authselect_file"; then
         echo "- The sha512 password hashing algorithm is correctly set"
      elif grep -Pq '^\h*password\h+()\h+pam_unix\.so\h+([^#\n\r]+\h+)?(md5|bigcrypt|sha256|blowfish|yescrypt)\b' "$l_authselect_file"; then
         echo "- An incorrect password hashing algorithm is set, updating to \"sha512\""
         sed -ri 's/(^\s*password\s+(requisite|required|sufficient)\s+pam_unix\.so\s+.*)(md5|bigcrypt|sha256|blowfish|yescrypt)(\s*.*)$/\1\4 sha512/g' "$l_authselect_file"
      else
         echo "No password hashing algorithm is set, updating to \"sha512\""
         sed -ri 's/(^\s*password\s+(requisite|required|sufficient)\s+pam_unix\.so\s+.*)$/& sha512/g' "$l_authselect_file"
      fi
   done
}
```

Run the following command to update the password-auth and system-auth files in
/etc/pam.d to include pam_unix.so with the sha512 password hashing algorithm
argument:

```text
# authselect apply-changes
```

## 5.3.3.5.1 Ensure the date and time of the last successful account logon upon logon is displayed (Automated)

Level: STIG

Configure the operating system to provide users with feedback on when account
accesses last occurred by setting the required configuration options in
"/etc/pam.d/postlogin".
Add the following line to the top of "/etc/pam.d/postlogin":

```text
session required pam_lastlog.so showfailed
```

## 5.3.3.6.1 Ensure the operating system uses multifactor authentication for local access to accounts (Automated)

Level: STIG

Configure the operating system to use multifactor authentication for local access to
accounts.
Add or update the "pam_cert_auth" setting in the "/etc/sssd/sssd.conf" file to match the
following line:

```text
[pam]
pam_cert_auth = True
```

Add or update "pam_sss.so" with "try_cert_auth" or "require_cert_auth" in the
"/etc/pam.d/system-auth" and "/etc/pam.d/smartcard-auth" files based on the following
examples:

```text
/etc/pam.d/smartcard-auth:auth sufficient pam_sss.so try_cert_auth /etc/pam.d/system-auth:auth [success=done authinfo_unavail=ignore ignore=ignore default=die] pam_sss.so try_cert_auth
```

The "sssd" service must be restarted for the changes to take effect. To restart the "sssd"
service, run the following command:

```text
# systemctl restart sssd.service
```

## 5.3.3.6.2 Ensure SSSD prohibits the use of cached authentications after one day (Automated)

Level: STIG

Configure the SSSD to prohibit the use of cached authentications after one day.
Add or change the following line in "/etc/sssd/sssd.conf" just below the line "[pam]".

```text
offline_credentials_expiration = 1
```

## 5.3.3.6.3 Ensure the certificate of the user or group is mapped to the corresponding user or group in the "sssd.conf" file (Manual)

Level: STIG

Configure the operating system to map the authenticated identity to the user or group
account by adding or modifying the certmap section of the "/etc/sssd/sssd.conf" file
based on the following example:

```text
[certmap/testing.test/rule_name]
matchrule =<SAN>.*EDIPI@mil
maprule = (userCertificate;binary={cert!bin})
dmains = testing.test
```

The "sssd" service must be restarted for the changes to take effect. To restart the "sssd"
service, run the following command:

```text
# systemctl restart sssd.service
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

## 5.4.1.2 Ensure minimum password days is configured (Automated)

Level: L2 Server , L2 Workstation , STIG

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

## 5.4.1.7 Ensure passwords use FIPS 140-2 approved cryptographic hashing algorithm (Automated)

Level: STIG

Edit /etc/login.defs and set the ENCRYPT_METHOD to SHA512:

```text
ENCRYPT_METHOD SHA512
```

Note:
• This only effects local groups' passwords created after updating the file to use
sha512.
• If it is determined that the password algorithm being used is not sha512, once it
is changed, it is recommended that all group passwords be updated to use the
stronger hashing algorithm.
• It is recommended that the chosen hashing algorithm is consistent across
/etc/login.defs and the PAM configuration

## 5.4.1.8 Ensure minimum number of hashing rounds is configured (Automated)

Level: STIG

Edit /etc/login.defs and add of modify the line containing SHA_CRYPT_MIN_ROUNDS:
Example:

```text
SHA_CRYPT_MIN_ROUNDS 5000
```

## 5.4.1.9 Ensure existing passwords use FIPS 140-2 approved cryptographic hashing algorithm (Automated)

Level: STIG

Run the following script to lock all local interactive user accounts with a password that is
not using the sha512 hashing algorithm until the passwords can be regenerated using
sha512:

```text
#!/usr/bin/env bash
{
   a_output2=()
   l_valid_shells="^($(awk -F\/ '$NF != "nologin" {print}' /etc/shells | sed -rn '/^\//{s,/,\\\\/,g;p}' | paste -s -d '|' - ))$"
   while IFS= read -r l_user; do
      while IFS= read -r l_fuser; do
         a_output2+=("  - User: \"$l_fuser\" password was not hashed using the sha512 hashing algorithm")
         if [ "$l_fuser" = "root" ]; then
            a_output2+=("    The root user needs a new password" \
            "    Either create a new password or lock the root account")
         else
            a_output2+=("    * Locking user: \"$l_fuser\"")
            passwd -l "$l_fuser"
         fi
      done < <(awk -F: '($1=="'"$l_user"'" && $2 !~ /^\!/ && $2 !~ /^!?\$6\$/) {print $1}' /etc/shadow)
   done < <(awk -v pat="$l_valid_shells" -F: '($(NF) ~ pat) {print $1}' /etc/passwd)
   if [ "${#a_output2[@]}" -le 0 ]; then
      printf '%s\n' "" "  - Remediation complete" "     No remediation required" ""
   else
      printf '%s\n' "" "${a_output2[@]}" ""
   fi
}
```

Ensure all accounts that are locked either have a new password generated using the
SHA512 hashing algorithm
- OR -
Ensure the account(s) are removed in accordance with local site account deletion policy
Important: The root account will not be locked by the remediator script. If the Audit
returned the root account as requiring an update to it's password hash, please manually
update the root account password or lock the root account in accordance with local site
policy

## 5.4.1.10 Ensure temporary accounts have been provisioned with an expiration date of 72 hours (Manual)

Level: STIG

If a temporary account must be created configure the system to terminate the account
after a 72 hour time period with the following command to set an expiration date on it.
Substitute "system_account_name" with the account to be created.

```text
# chage -E `date -d "+3 days" +%Y-%m-%d` system_account_name
```

## 5.4.1.11 Ensure fail_delay is configured (Automated)

Level: STIG

Configure the operating system to enforce a delay of at least four seconds between
logon prompts following a failed console logon attempt.
Modify the "/etc/login.defs" file to set the "FAIL_DELAY" parameter to "4" or greater:

```text
FAIL_DELAY 4
```

## 5.4.1.12 Ensure pass_min_len is configured (Automated)

Level: STIG

Configure operating system to enforce a minimum 15-character password length for
new user accounts.
Add, or modify the following line in the "/etc/login.defs" file:

```text
PASS_MIN_LEN 15
```

## 5.4.1.13 Ensure the maximum time period for existing passwords is restricted to 60 days (Automated)

Level: STIG

Configure non-compliant accounts to enforce a 60-day maximum password lifetime
restriction.

```text
# chage -M 60 [user]
```

## 5.4.2.1 Ensure root is the only UID 0 account (Automated)

Level: L1 Server , L1 Workstation , STIG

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

Edit /root/.bash_profile and /root/.bashrc and remove, comment out, or update
any line with umask to be 0027 or more restrictive.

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

Example script:

```text
#!/usr/bin/env bash
{
   l_valid_shells="^($(awk -F\/ '$NF != "nologin" {print}' /etc/shells | sed -rn '/^\//{s,/,\\\\/,g;p}' | paste -s -d '|' - ))$"
   while IFS= read -r l_user; do
      passwd -S "$l_user" | awk '$2 !~ /^L/ {system ("usermod -L " $1)}'
   done < <(awk -v pat="$l_valid_shells" -F: '($1 != "root" && $(NF) !~ pat) {print $1}' /etc/passwd)
}
```

## 5.4.2.9 Ensure all accounts on the system are assigned to an active system, application, or user account (Manual)

Level: STIG

Configure the system so all accounts on the system are assigned to an active system,
application, or user account.
Remove accounts that do not support approved system activities or that allow for a
normal user to perform administrative-level actions.
Document all authorized accounts on the system.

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

## 5.4.3.3 Ensure default user umask is configured (Automated)

Level: L1

Run the following script and perform the instructions in the output to set the default
umask to 027 or more restrictive:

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

Notes:
• This method only applies to bash and shell. If other shells are supported on the
system, it is recommended that their configuration files also are checked
• If the pam_umask.so module is going to be used to set umask, ensure that it's not
being overridden by another setting. Refer to the PAM_UMASK(8) man page for
more information

## 5.4.3.4 Ensure emergency accounts have been provisioned with an expiration date of 72 hours (Manual)

Level: STIG

If an emergency account must be created, configure the system to terminate the
account after 72 hours with the following command to set an expiration date for the
account. Substitute \<temporary_account_name\> with the account to be created.

```text
# chage -E $(date -d +3days +%Y-%m-%d) <temporary_account_name>
```

The automatic expiration or disabling time period may be extended as needed until the
crisis is resolved.

## 5.4.3.5 Ensure the account identifiers (individuals, groups, roles, and devices) are disabled after 35 days of inactivity (Automated)

Level: STIG

Configure the operating system to disable account identifiers after 35 days of inactivity
after the password expiration.
Run the following command to change the configuration for useradd:

```text
# useradd -D -f 35
```

DoD recommendation is 35 days, but a lower value is acceptable. The value "-1" will
disable this feature, and "0" will disable the account immediately after the password
expires.

## 5.4.3.6 Ensure the operating system defines default permissions for all authenticated users in such a way that the user can only read and modify their own files (Automated)

Level: STIG

Configure the operating system to define default permissions for all authenticated users
in such a way that the user can only read and modify their own files.
Add or edit the line for the "UMASK" parameter in "/etc/login.defs" file to "077":

```text
UMASK 077
```

## 5.4.3.7 Ensure the operating system enforces a 60-day maximum password lifetime for new user accounts (Automated)

Level: STIG

Configure the operating system to enforce a 60-day maximum password lifetime.
Add, or modify the following line in the "/etc/login.defs" file:

```text
PASS_MAX_DAYS 60
```

## 5.4.3.8 Ensure the umask default for installed shells is "077" (Automated)

Level: STIG

Configure the operating system to define default permissions for all authenticated users
in such a way that the user can only read and modify their own files.
Add or edit the lines for the "UMASK" parameter in the "/etc/bashrc" and "/etc/csh.cshrc"
and "/etc/profile" files to "077":

```text
UMASK 077
```

## 5.4.3.9 Ensure the default umask for all local interactive users is "077" (Manual)

Level: STIG

Remove the umask statement from all local interactive user's initialization files.
If the account is for an application, the requirement for a umask less restrictive than
"077" can be documented with the Information System Security Officer, but the user
agreement for access to the account must specify that the local interactive user must
log on to their account first and then switch the user to the application account with the
correct option to gain the account's environment variables.

## 5.4.3.10 Ensure the operating system initiates a session lock after 15 minutes of inactivity (Automated)

Level: STIG

Configure the operating system to enforce session lock after a period of 15 minutes of
inactivity by adding the following line to the "/etc/tmux.conf" global configuration file:

```text
set -g lock-after-time 900
```

## 5.4.3.11 Ensure the operating system prevents users from disabling the tmux terminal multiplexer (Automated)

Level: STIG

Configure the operating system to prevent users from disabling the tmux terminal
multiplexer by editing the "/etc/shells" configuration file to remove any instances of
tmux.

## 5.4.3.12 Ensure the operating system's shell initialization file is configured to start each shell with the tmux terminal multiplexer (Automated)

Level: STIG

Configure the operating system to initialize the tmux terminal multiplexer as each shell
is called by adding the following line to the end of the "/etc/bashrc" configuration file:

```text
if [ "$PS1" ]; then
parent=$(ps -o ppid= -p $$)
name=$(ps -o comm= -p $parent)
case "$name" in (sshd|login) tmux ;; esac
fi
```

This setting will take effect at next logon.

## 5.4.3.13 Ensure the operating system enables the user to initiate a session lock (Automated)

Level: STIG

Configure the operating system to enable a user to initiate a session lock via tmux.
Create a global configuration file "/etc/tmux.conf" and add the following line:

```text
set -g lock-command vlock
```

Reload tmux configuration to take effect. This can be performed in tmux while it is
running:

```text
# tmux source-file /etc/tmux.conf
```

## 5.4.3.14 Ensure the number of concurrent sessions is configured (Automated)

Level: STIG

Configure the operating system to limit the number of concurrent sessions to "10" for all
accounts and/or account types.
Add the following line to the top of the "/etc/security/limits.conf" or in a ".conf" file
defined in "/etc/security/limits.d/":

```text
* hard maxlogins 10
```

## 5.4.3.15 Ensure all local interactive users are assigned a home directory upon creation (Automated)

Level: STIG

Configure the operating system to assign home directories to all new local interactive
users by setting the "CREATE_HOME" parameter in "/etc/login.defs" to "yes" as follows.

```text
CREATE_HOME yes
```

## 5.4.3.16 Ensure StopIdleSessionSec is configured (Automated)

Level: STIG

Configure RHEL 8 to log out idle sessions by editing the /etc/systemd/logind.conf file
with the following line:

```text
StopIdleSessionSec=900
```

The "logind" service must be restarted for the changes to take effect. To restart the
"logind" service, run the following command:

```text
# systemctl restart systemd-logind
```

Note: To preserve running user programs such as tmux, uncomment and/or edit
"KillUserProccesses=no" in "/etc/systemd/logind.conf".

## 6.1.1 Ensure AIDE is installed (Automated)

Level: L1 Server , L1 Workstation , STIG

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

Level: L1 Server , L1 Workstation , STIG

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
executable, it is run and the output is used as config.
o If the executable file exits with status greater than zero or writes to stderr
aide stops with an error.
o For security reasons DIRECTORY and each executable config file must
be owned by the current user and must not be group or world-writable.

## 6.1.4 Ensure AIDE is configured to use cryptographic mechanisms to protect the integrity of audit tools (Automated)

Level: STIG

Add or update the following lines to "/etc/aide.conf", to protect the integrity of the audit
tools.

```text
# Audit Tools
/usr/sbin/auditctl p+i+n+u+g+s+b+acl+xattrs+sha512
/usr/sbin/auditd p+i+n+u+g+s+b+acl+xattrs+sha512
/usr/sbin/ausearch p+i+n+u+g+s+b+acl+xattrs+sha512
/usr/sbin/aureport p+i+n+u+g+s+b+acl+xattrs+sha512
/usr/sbin/autrace p+i+n+u+g+s+b+acl+xattrs+sha512
/usr/sbin/rsyslogd p+i+n+u+g+s+b+acl+xattrs+sha512
/usr/sbin/augenrules p+i+n+u+g+s+b+acl+xattrs+sha512
```

## 6.1.5 Ensure the file integrity tool is configured to verify ACLs (Manual)

Level: STIG

Configure the file integrity tool to check file and directory ACLs.
If AIDE is installed, ensure the "acl" rule is present on all file and directory selection
lists.

## 6.1.6 Ensure the file integrity tool is configured to verify extended attributes (Manual)

Level: STIG

Configure the file integrity tool to check file and directory extended attributes.
If AIDE is installed, ensure the "xattrs" rule is present on all uncommented file and
directory selection lists.

## 6.2.1.1.1 Ensure journald service is enabled and active (Automated)

Level: L1

Run the following commands to unmask and start systemd-journald.service

```text
# systemctl unmask systemd-journald.service
# systemctl start systemd-journald.service
```

## 6.2.1.1.2 Ensure journald log file access is configured (Manual)

Level: L1

If the default configuration is not appropriate for the site specific requirements, copy
/usr/lib/tmpfiles.d/systemd.conf to /etc/tmpfiles.d/systemd.conf and
modify as required. Requirements is either 0640 or site policy if that is less restrictive.

## 6.2.1.1.3 Ensure journald log file rotation is configured (Manual)

Level: L1

Edit /etc/systemd/journald.conf or a file ending in .conf the
/etc/systemd/journald.conf.d/ directory. Set the following parameters in the
[Journal] section to ensure logs are rotated according to site policy. The settings
should be carefully understood as there are specific edge cases and prioritization of
parameters.
The specific parameters for log rotation are:

```text
SystemMaxUse=
SystemKeepFree=
RuntimeMaxUse=
RuntimeKeepFree=
MaxFileSec=
```

Note: If these settings appear in a canonically later file, or later in the same file, the
setting will be overwritten

## 6.2.1.1.4 Ensure journald ForwardToSyslog is disabled (Automated)

Level: L1

- IF - rsyslog is the preferred method for capturing logs, this section and
Recommendation should be skipped and the "Configure rsyslog" section followed.
- IF - journald is the preferred method for capturing logs:
Set the following parameter in the [Journal] section in
/etc/systemd/journald.conf or a file in /etc/systemd/journald.conf.d/ ending in
.conf:

```text
ForwardToSyslog=no
```

Example:

```text
#!/usr/bin/env bash
{
   [ ! -d /etc/systemd/journald.conf.d/ ] && mkdir /etc/systemd/journald.conf.d/
   if grep -Psq -- '^\h*\[Journal\] /etc/systemd/journald.conf.d/60-journald.conf; then
      printf '%s\n' "ForwardToSyslog=no" >> /etc/systemd/journald.conf.d/60-journald.conf
   else
      printf '%s\n' "[Journal]" "ForwardToSyslog=no" >> /etc/systemd/journald.conf.d/60-journald.conf
   fi
}
```

Note: If this setting appears in a canonically later file, or later in the same file, the
setting will be overwritten
Run to following command to update the parameters in the service:

```text
# systemctl reload-or-restart systemd-journald
```

## 6.2.1.1.5 Ensure journald Storage is configured (Automated)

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
   [ ! -d /etc/systemd/journald.conf.d/ ] && mkdir /etc/systemd/journald.conf.d/
   if grep -Psq -- '^\h*\[Journal\]' /etc/systemd/journald.conf.d/60-journald.conf; then
      printf '%s\n' "Storage=persistent" >> /etc/systemd/journald.conf.d/60-journald.conf
   else
      printf '%s\n' "[Journal]" "Storage=persistent" >> /etc/systemd/journald.conf.d/60-journald.conf
   fi
}
```

Note: If this setting appears in a canonically later file, or later in the same file, the
setting will be overwritten
Run to following command to update the parameters in the service:

```text
# systemctl reload-or-restart systemd-journald
```

## 6.2.1.1.6 Ensure journald Compress is configured (Automated)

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
   [ ! -d /etc/systemd/journald.conf.d/ ] && mkdir /etc/systemd/journald.conf.d/
   if grep -Psq -- '^\h*\[Journal\]' /etc/systemd/journald.conf.d/60-journald.conf; then
      printf '%s\n' "Compress=yes" >> /etc/systemd/journald.conf.d/60-journald.conf
   else
      printf '%s\n' "[Journal]" "Compress=yes" >> /etc/systemd/journald.conf.d/60-journald.conf
   fi
}
```

Note: If this setting appears in a canonically later file, or later in the same file, the
setting will be overwritten
Run to following command to update the parameters in the service:

```text
# systemctl reload-or-restart systemd-journald
```

## 6.2.1.2.1 Ensure systemd-journal-remote is installed (Automated)

Level: L1

Run the following command to install systemd-journal-remote:

```text
# dnf install systemd-journal-remote
```

## 6.2.1.2.2 Ensure systemd-journal-remote authentication is configured (Manual)

Level: L1

Edit the /etc/systemd/journal-upload.conf file or a file in
/etc/systemd/journal-upload.conf.d ending in .conf and ensure the following
lines are set in the [Upload] section per your environment:

```text
[Upload]
URL=192.168.50.42
ServerKeyFile=/etc/ssl/private/journal-upload.pem ServerCertificateFile=/etc/ssl/certs/journal-upload.pem TrustedCertificateFile=/etc/ssl/ca/trusted.pem
```

Restart the service:

```text
# systemctl restart systemd-journal-upload
```

## 6.2.1.2.3 Ensure systemd-journal-upload is enabled and active (Automated)

Level: L1

Run the following commands to unmask, enable and start systemd-journal-upload:

```text
# systemctl unmask systemd-journal-upload.service
# systemctl --now enable systemd-journal-upload.service
```

## 6.2.1.2.4 Ensure systemd-journal-remote service is not in use (Automated)

Level: L1

Run the following commands to stop and mask systemd-journal-remote.socket and
systemd-journal-remote.service:

```text
# systemctl stop systemd-journal-remote.socket systemd-journal-remote.service
# systemctl mask systemd-journal-remote.socket systemd-journal-remote.service
```

## 6.2.2.1 Ensure rsyslog is installed (Automated)

Level: L1 Server , L1 Workstation , STIG

Run the following command to install rsyslog:

```text
# dnf install rsyslog
```

## 6.2.2.2 Ensure rsyslog service is enabled and active (Automated)

Level: L1

- IF - rsyslog is being used for logging on the system:
Run the following commands to unmask, enable, and start rsyslog.service:

```text
# systemctl unmask rsyslog.service
# systemctl enable rsyslog.service
# systemctl start rsyslog.service
```

## 6.2.2.3 Ensure all remote access methods are monitored (Automated)

Level: STIG

Run the following command to install rsyslog:

```text
# ! rpm -q rsyslog &>/dev/null && dnf install rsyslog
```

Add or update the following lines to the /etc/rsyslog.conf file:

```text
auth.*;authpriv.*;daemon.* /var/log/secure
```

Run the following command to load the changes to rsyslog.service

```text
# systemctl reload-or-restart rsyslog.service
```

## 6.2.2.4 Ensure journald is configured to send logs to rsyslog (Automated)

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
   [ ! -d /etc/systemd/journald.conf.d/ ] && mkdir /etc/systemd/journald.conf.d/
   if grep -Psq -- '^\h*\[Journal\] /etc/systemd/journald.conf.d/60-journald.conf; then
      printf '%s\n' "ForwardToSyslog=yes" >> /etc/systemd/journald.conf.d/60-journald.conf
   else
      printf '%s\n' "[Journal]" "ForwardToSyslog=yes" >> /etc/systemd/journald.conf.d/60-journald.conf
   fi
}
```

Note: If this setting appears in a canonically later file, or later in the same file, the
setting will be overwritten
Run to following command to update the parameters in the service:
Restart systemd-journald.service:

```text
# systemctl reload-or-restart systemd-journald.service
```

## 6.2.2.5 Ensure rsyslog log file creation mode is configured (Automated)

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

## 6.2.2.6 Ensure rsyslog logging is configured (Manual)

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

## 6.2.2.7 Ensure rsyslog is configured to send logs to a remote log host (Manual)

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

## 6.2.2.8 Ensure rsyslog is not configured to receive logs from a remote client (Automated)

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

## 6.2.2.9 Ensure logrotate is configured (Manual)

Level: L1

Edit /etc/logrotate.conf and /etc/logrotate.d/* to ensure logs are rotated
according to site policy.

## 6.2.2.10 Ensure rsyslog is configured to log cron events (Automated)

Level: STIG

Configure "rsyslog" to log all cron messages by adding or updating the following line to
"/etc/rsyslog.conf" or a configuration file in the /etc/rsyslog.d/ directory:

```text
cron.* /var/log/cron
```

The rsyslog daemon must be restarted for the changes to take effect:

```text
# systemctl restart rsyslog.service
```

## 6.2.2.11 Ensure the rsyslog service is enabled and active (Automated)

Level: STIG

Start the auditd service, and enable the rsyslog service with the following commands:

```text
# systemctl start rsyslog.service
# systemctl enable rsyslog.service
```

## 6.2.2.12 Ensure the operating system has the packages required for encrypting offloaded audit logs (Automated)

Level: STIG

Configure the operating system to encrypt offloaded audit logs by installing the required
packages with the following command:

```text
# yum install rsyslog-gnutls
```

## 6.2.2.13 Ensure the operating system authenticates the remote logging server for off-loading audit logs (Automated)

Level: STIG

Configure the operating system to authenticate the remote logging server for off-loading
audit logs by setting the following option in "/etc/rsyslog.conf" or
"/etc/rsyslog.d/[customfile].conf":

```text
$ActionSendStreamDriverAuthMode x509/name
```

## 6.2.2.14 Ensure the operating system encrypts audit records off- loaded onto a different system or media from the system being audited (Automated)

Level: STIG

Configure the operating system to encrypt off-loaded audit records by setting the
following options in "/etc/rsyslog.conf" or "/etc/rsyslog.d/[customfile].conf":

```text
$DefaultNetstreamDriver gtls
$ActionSendStreamDriverMode 1
```

## 6.2.2.15 Ensure the audit system off-loads audit records onto a different system or media from the system being audited (Automated)

Level: STIG

Configure the operating system to off-load audit records onto a different system or
media from the system being audited by specifying the remote logging server in
"/etc/rsyslog.conf" or "/etc/rsyslog.d/[customfile].conf" with the name or IP address of the
log aggregation server.

```text
*.* @@[remoteloggingserver]:[port]
```

## 6.2.3.1 Ensure access to all logfiles has been configured (Automated)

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

## 6.2.3.2 Ensure /var/log/messages mode is configured (Automated)

Level: STIG

Change the permissions of the file "/var/log/messages" to "0640" by running the
following command:

```text
# chmod 0640 /var/log/messages
```

## 6.2.3.3 Ensure /var/log/messages owner is configured (Automated)

Level: STIG

Change the owner of the file /var/log/messages to root by running the following
command:

```text
# chown root /var/log/messages
```

## 6.2.3.4 Ensure /var/log/messages group owner is configured (Automated)

Level: STIG

Change the group of the file "/var/log/messages" to "root" by running the following
command:

```text
# chgrp root /var/log/messages
```

## 6.2.3.5 Ensure /var/log is mode is configured (Automated)

Level: STIG

Change the permissions of the directory "/var/log" to "0755" by running the following
command:

```text
# chmod 0755 /var/log
```

## 6.2.3.6 Ensure /var/log owner is configured (Automated)

Level: STIG

Change the owner of the directory "/var/log" to root by running the following command:

```text
# chown root /var/log
```

## 6.2.3.7 Ensure /var/log group owner is configured (Automated)

Level: STIG

Change the group of the directory "/var/log" to "root" by running the following command:

```text
# chgrp root /var/log
```

## 6.2.3.8 Ensure administrators are notified if an audit processing failure occurs by modifying /etc/aliases (Automated)

Level: STIG

Configure the operating system to notify administrators in the event of an audit
processing failure.
Add/update the following line in "/etc/aliases":

```text
postmaster: root
```

## 6.3.1.1 Ensure auditd packages are installed (Automated)

Level: L2 Server , L2 Workstation , STIG

Run the following command to install audit and audit-libs:

```text
# dnf install audit audit-libs
```

## 6.3.1.2 Ensure auditing for processes that start prior to auditd is enabled (Automated)

Level: L2 Server , L2 Workstation , STIG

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

## 6.3.1.3 Ensure audit_backlog_limit is sufficient (Automated)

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

Level: L2 Server , L2 Workstation , STIG

Run the following commands to unmask, enable and start auditd:

```text
# systemctl unmask auditd
# systemctl enable auditd
# systemctl start auditd
```

## 6.3.1.5 Ensure the operating system allocates a sufficient audit_backlog_limit to capture processes that start prior to the audit daemon (Automated)

Level: STIG

Configure the operating system to allocate sufficient audit_backlog_limit to capture
processes that start prior to the audit daemon with the following command:

```text
# grubby --update-kernel=ALL --args="audit_backlog_limit=8192"
```

Add or modify the following line in "/etc/default/grub" to ensure the configuration
survives kernel updates:

```text
GRUB_CMDLINE_LINUX="audit_backlog_limit=8192"
```

## 6.3.1.6 Ensure the operating system's audit daemon is configured to include local events (Automated)

Level: STIG

Configure the operating system to audit local events on the system.
Add or update the following line in "/etc/audit/auditd.conf" file:

```text
local_events = yes
```

## 6.3.1.7 Ensure the operating system's audit daemon is configured to label all off-loaded audit logs (Automated)

Level: STIG

Edit the /etc/audit/auditd.conf file and add or update the "name_format" option:

```text
name_format = hostname
```

The audit daemon must be restarted for changes to take effect.

## 6.3.1.8 Ensure the operating system's audit daemon is configured to resolve audit information before writing to disk (Automated)

Level: STIG

Edit the /etc/audit/auditd.conf file and add or update the "log_format" option:

```text
log_format = ENRICHED
```

The audit daemon must be restarted for changes to take effect.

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

Level: L2 Server , L2 Workstation , STIG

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

## 6.3.2.5 Ensure the operating system allocates audit record storage capacity (Manual)

Level: STIG

Allocate enough storage capacity for at least one week of audit records when audit
records are not immediately sent to a central audit record storage facility.
If audit records are stored on a partition made specifically for audit records, resize the
partition with sufficient space to contain one week of audit records.
If audit records are not stored on a partition made specifically for audit records, a new
partition with sufficient space will need be to be created.

## 6.3.2.6 Ensure the SA and ISSO are notified in the event of an audit processing failure (Automated)

Level: STIG

Configure "auditd" service to notify the SA and ISSO in the event of an audit processing
failure.
Edit the following line in "/etc/audit/auditd.conf" to ensure that administrators are notified
via email for those situations:

```text
action_mail_acct = root
```

## 6.3.2.7 Ensure the operating system notifies the SA and ISSO when allocated audit record storage volume reaches 75 percent (Automated)

Level: STIG

Configure the operating system to initiate an action to notify the SA and ISSO (at a
minimum) when allocated audit record storage volume reaches 75 percent of the
repository maximum audit record storage capacity by adding/modifying the following line
in the "/etc/audit/auditd.conf" file.

```text
space_left_action = email
```

Note: Option names and values in the auditd.conf file are case insensitive.

## 6.3.2.8 Ensure the operating system takes action when allocated audit record storage volume reaches 75 percent of the repository maximum audit record storage capacity (Automated)

Level: STIG

Configure the operating system to initiate an action to notify the SA and ISSO (at a
minimum) when allocated audit record storage volume reaches 75 percent of the
repository maximum audit record storage capacity by adding/modifying the following line
in the /etc/audit/auditd.conf file.

```text
space_left = 25%
```

Note: Option names and values in the auditd.conf file are case insensitive.

## 6.3.2.9 Ensure the audit system is configured to take an appropriate action when the internal event queue is full (Automated)

Level: STIG

Edit the /etc/audit/auditd.conf file and add or update the "overflow_action" option:

```text
overflow_action = syslog
```

The audit daemon must be restarted for changes to take effect.

## 6.3.3.1 Ensure changes to system administration scope (sudoers) is collected (Automated)

Level: L2 Server , L2 Workstation , STIG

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

## 6.3.3.2 Ensure actions as another user are always logged (Automated)

Level: L2 Server , L2 Workstation , STIG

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

## 6.3.3.3 Ensure events that modify the sudo log file are collected (Automated)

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

## 6.3.3.4 Ensure events that modify date and time information are collected (Automated)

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

## 6.3.3.5 Ensure events that modify the system's network environment are collected (Automated)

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

## 6.3.3.6 Ensure use of privileged commands are collected (Automated)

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

## 6.3.3.7 Ensure unsuccessful file access attempts are collected (Automated)

Level: L2 Server , L2 Workstation , STIG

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

## 6.3.3.8 Ensure events that modify user/group information are collected (Automated)

Level: L2 Server , L2 Workstation , STIG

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

## 6.3.3.9 Ensure discretionary access control permission modification events are collected (Automated)

Level: L2 Server , L2 Workstation , STIG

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

## 6.3.3.10 Ensure successful file system mounts are collected (Automated)

Level: L2 Server , L2 Workstation , STIG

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

## 6.3.3.11 Ensure session initiation information is collected (Automated)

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

## 6.3.3.12 Ensure login and logout events are collected (Automated)

Level: L2 Server , L2 Workstation , STIG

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

## 6.3.3.13 Ensure file deletion events by users are collected (Automated)

Level: L2 Server , L2 Workstation , STIG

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

## 6.3.3.14 Ensure events that modify the system's Mandatory Access Controls are collected (Automated)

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

## 6.3.3.15 Ensure successful and unsuccessful attempts to use the chcon command are collected (Automated)

Level: L2 Server , L2 Workstation , STIG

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

## 6.3.3.16 Ensure successful and unsuccessful attempts to use the setfacl command are collected (Automated)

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

## 6.3.3.17 Ensure successful and unsuccessful attempts to use the chacl command are collected (Automated)

Level: L2 Server , L2 Workstation , STIG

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

## 6.3.3.18 Ensure successful and unsuccessful attempts to use the usermod command are collected (Automated)

Level: L2 Server , L2 Workstation , STIG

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

## 6.3.3.19 Ensure kernel module loading unloading and modification is collected (Automated)

Level: L2 Server , L2 Workstation , STIG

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

## 6.3.3.20 Ensure the audit configuration is immutable (Automated)

Level: L2 Server , L2 Workstation , STIG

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

## 6.3.3.21 Ensure the running and on disk configuration is the same (Manual)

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

## 6.3.3.22 Ensure successful and unsuccessful attempts to use the su command are collected (Automated)

Level: STIG

Configure the audit system to generate an audit event for any successful/unsuccessful
use of the su command by adding or updating the following rule in a .rules file in the
/etc/audit/rules.d/ directory:

```text
-a always,exit -F path=/usr/bin/su -F perm=x -F auid>=1000 -F auid!=unset -k privileged-priv_change
```

Example:

```text
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/bin/su -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k privileged-priv_change" \
   >> /etc/audit/rules.d/50-privileged-priv_change.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}
```

Run the following command to merge and load the rules into active configuration:

```text
# augenrules --load
```

Run the following command to check if reboot is required.

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.3.3.23 Ensure successful and unsuccessful attempts to use the sudo command are collected (Automated)

Level: STIG

Configure the audit system to generate an audit event for any successful/unsuccessful
use of the sudo command by adding or updating the following rule in a .rules file in the
/etc/audit/rules.d/ directory:

```text
-a always,exit -F path=/usr/bin/sudo -F perm=x -F auid>=1000 -F auid!=unset -k priv_cmd
```

Example:

```text
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/bin/sudo -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k priv_cmd" \
   >> /etc/audit/rules.d/50-priv_cmd.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}
```

Run the following command to merge and load the rules into active configuration:

```text
# augenrules --load
```

Run the following command to check if reboot is required.

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.3.3.24 Ensure successful and unsuccessful attempts to use the chsh command are collected (Automated)

Level: STIG

Configure the audit system to generate an audit event for any successful/unsuccessful
use of the "chsh" command by adding or updating the following rule in the
"/etc/audit/rules.d/audit.rules" file:

```text
-a always,exit -F path=/usr/bin/chsh -F perm=x -F auid>=1000 -F auid!=unset -k priv_cmd
```

The audit daemon must be restarted for the changes to take effect.
Configure the audit system to generate an audit event for any successful/unsuccessful
use of the chsh command by adding or updating the following rule in a .rules file in the
/etc/audit/rules.d/ directory:

```text
-a always,exit -F path=/usr/bin/chsh -F perm=x -F auid>=1000 -F auid!=unset -k priv_cmd
```

Example:

```text
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/bin/chsh -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k priv_cmd" \
   >> /etc/audit/rules.d/50-priv_cmd.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}
```

Run the following command to merge and load the rules into active configuration:

```text
# augenrules --load
```

Run the following command to check if reboot is required.

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.3.3.25 Ensure successful and unsuccessful attempts to use the crontab command are collected (Automated)

Level: STIG

Configure the audit system to generate an audit event for any successful/unsuccessful
use of the crontab command by adding or updating the following rule in a .rules file in
the /etc/audit/rules.d/ directory:

```text
-a always,exit -F path=/usr/bin/crontab -F perm=x -F auid>=1000 -F auid!=unset -k privileged-crontab
```

Example:

```text
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/bin/crontab -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k privileged-crontab" \
   >> /etc/audit/rules.d/50-privileged-crontab.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}
```

Run the following command to merge and load the rules into active configuration:

```text
# augenrules --load
```

Run the following command to check if reboot is required.

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.3.3.26 Ensure successful and unsuccessful attempts to use the gpasswd command are collected (Automated)

Level: STIG

Configure the audit system to generate an audit event for any successful/unsuccessful
use of the gpasswd command by adding or updating the following rule in a .rules file in
the /etc/audit/rules.d/ directory:

```text
-a always,exit -F path=/usr/bin/gpasswd -F perm=x -F auid>=1000 -F auid!=unset -k privileged-gpasswd
```

Example:

```text
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/bin/gpasswd -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k privileged-gpasswd" \
   >> /etc/audit/rules.d/50-privileged-gpasswd.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}
```

Run the following command to merge and load the rules into active configuration:

```text
# augenrules --load
```

Run the following command to check if reboot is required.

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.3.3.27 Ensure successful and unsuccessful attempts to use the newgrp command are collected (Automated)

Level: STIG

Configure the audit system to generate an audit event for any successful/unsuccessful
use of the newgrp command by adding or updating the following rule in a .rules file in
the /etc/audit/rules.d/ directory:

```text
-a always,exit -F path=/usr/bin/newgrp -F perm=x -F auid>=1000 -F auid!=unset -k priv_cmd
```

Example:

```text
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/bin/newgrp -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k priv_cmd" \
   >> /etc/audit/rules.d/50-priv_cmd.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}
```

Run the following command to merge and load the rules into active configuration:

```text
# augenrules --load
```

Run the following command to check if reboot is required.

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.3.3.28 Ensure successful and unsuccessful attempts to use the pam_timestamp_check command are collected (Automated)

Level: STIG

Configure the audit system to generate an audit event for any successful/unsuccessful
use of the pam_timestamp_check command by adding or updating the following rule in
a .rules file in the /etc/audit/rules.d/ directory:

```text
-a always,exit -F path=/usr/sbin/pam_timestamp_check -F perm=x -F auid>=1000 -F auid!=unset -k privileged-pam_timestamp_check
```

Example:

```text
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/sbin/pam_timestamp_check -F perm=x -F
auid>=${UID_MIN} -F auid!=unset -k privileged-pam_timestamp_check" \
   >> /etc/audit/rules.d/50-privileged-pam_timestamp_check || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}
```

Run the following command to merge and load the rules into active configuration:

```text
# augenrules --load
```

Run the following command to check if reboot is required.

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.3.3.29 Ensure successful and unsuccessful attempts to use the ssh-keysign command are collected (Automated)

Level: STIG

Configure the audit system to generate an audit event for any successful/unsuccessful
use of the ssh-keysign command by adding or updating the following rule in a .rules
file in the /etc/audit/rules.d/ directory:

```text
-a always,exit -F path=/usr/libexec/openssh/ssh-keysign -F perm=x -F
auid>=1000 -F auid!=unset -k privileged-ssh
```

Example:

```text
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/libexec/openssh/ssh-keysign -F perm=x -F
auid>=${UID_MIN} -F auid!=unset -k privileged-ssh" \
   >> /etc/audit/rules.d/50-privileged-ssh.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}
```

Run the following command to merge and load the rules into active configuration:

```text
# augenrules --load
```

Run the following command to check if reboot is required.

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.3.3.30 Ensure successful and unsuccessful attempts to use the unix_chkpwd command are collected (Automated)

Level: STIG

Configure the audit system to generate an audit event for any successful/unsuccessful
use of the unix_chkpwd command by adding or updating the following rule in a .rules
file in the /etc/audit/rules.d/ directory:

```text
-a always,exit -F path=/usr/sbin/unix_chkpwd -F perm=x -F auid>=1000 -F auid!=unset -k privileged-unix-update
```

Example:

```text
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/sbin/unix_chkpwd -F perm=x -F
auid>=${UID_MIN} -F auid!=unset -k privileged-unix-update" \
   >> /etc/audit/rules.d/50-privileged-unix-update.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}
```

Run the following command to merge and load the rules into active configuration:

```text
# augenrules --load
```

Run the following command to check if reboot is required.

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.3.3.31 Ensure successful and unsuccessful attempts to use the setsebool command are collected (Automated)

Level: STIG

Configure the audit system to generate an audit event for any successful/unsuccessful
use of the setsebool command by adding or updating the following rule in a .rules file
in the /etc/audit/rules.d/ directory:

```text
-a always,exit -F path=/usr/sbin/setsebool -F perm=x -F auid>=1000 -F auid!=unset -k privileged-unix-update
```

Example:

```text
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/sbin/setsebool -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k privileged-unix-update" \
   >> /etc/audit/rules.d/50-privileged-unix-update.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}
```

Run the following command to merge and load the rules into active configuration:

```text
# augenrules --load
```

Run the following command to check if reboot is required.

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.3.3.32 Ensure successful and unsuccessful attempts to use the userhelper command are collected (Automated)

Level: STIG

Configure the audit system to generate an audit event for any successful/unsuccessful
use of the userhelper command by adding or updating the following rule in a .rules
file in the /etc/audit/rules.d/ directory:

```text
-a always,exit -F path=/usr/sbin/userhelper -F perm=x -F auid>=1000 -F auid!=unset -k privileged-unix-update
```

Example:

```text
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/sbin/userhelper -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k privileged-unix-update" \
   >> /etc/audit/rules.d/50-privileged-unix-update.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}
```

Run the following command to merge and load the rules into active configuration:

```text
# augenrules --load
```

Run the following command to check if reboot is required.

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.3.3.33 Ensure successful and unsuccessful attempts to use the setfiles command are collected (Automated)

Level: STIG

Configure the audit system to generate an audit event for any successful/unsuccessful
use of the setfiles command by adding or updating the following rule in a .rules file
in the /etc/audit/rules.d/ directory:

```text
-a always,exit -F path=/usr/sbin/setfiles -F perm=x -F auid>=1000 -F auid!=unset -k privileged-unix-update
```

Example:

```text
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/sbin/setfiles -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k privileged-unix-update" \
   >> /etc/audit/rules.d/50-privileged-unix-update.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}
```

Run the following command to merge and load the rules into active configuration:

```text
# augenrules --load
```

Run the following command to check if reboot is required.

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.3.3.34 Ensure successful and unsuccessful attempts to use the semanage command are collected (Automated)

Level: STIG

Configure the audit system to generate an audit event for any successful/unsuccessful
use of the semanage command by adding or updating the following rule in a .rules file
in the /etc/audit/rules.d/ directory:

```text
-a always,exit -F path=/usr/sbin/semanage -F perm=x -F auid>=1000 -F auid!=unset -k privileged-unix-update
```

Example:

```text
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/sbin/semanage -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k privileged-unix-update" \
   >> /etc/audit/rules.d/50-privileged-unix-update.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}
```

Run the following command to merge and load the rules into active configuration:

```text
# augenrules --load
```

Run the following command to check if reboot is required.

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.3.3.35 Ensure successful and unsuccessful attempts to use the postqueue command are collected (Automated)

Level: STIG

Configure the audit system to generate an audit event for any successful/unsuccessful
use of the postqueue command by adding or updating the following rule in a .rules file
in the /etc/audit/rules.d/ directory:

```text
-a always,exit -F path=/usr/sbin/postqueue -F perm=x -F auid>=1000 -F auid!=unset -k privileged-unix-update
```

Example:

```text
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/sbin/postqueue -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k privileged-unix-update" \
   >> /etc/audit/rules.d/50-privileged-unix-update.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}
```

Run the following command to merge and load the rules into active configuration:

```text
# augenrules --load
```

Run the following command to check if reboot is required.

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.3.3.36 Ensure successful and unsuccessful attempts to use the postdrop command are collected (Automated)

Level: STIG

Configure the audit system to generate an audit event for any successful/unsuccessful
uses of the "postdrop" by adding or updating the following rule in the
"/etc/audit/rules.d/audit.rules" file:

```text
-a always,exit -F path=/usr/sbin/postdrop -F perm=x -F auid>=1000 -F auid!=unset -k privileged-unix-update
```

The audit daemon must be restarted for the changes to take effect.
Configure the audit system to generate an audit event for any successful/unsuccessful
use of the postdrop command by adding or updating the following rule in a .rules file
in the /etc/audit/rules.d/ directory:

```text
-a always,exit -F path=/usr/sbin/postdrop -F perm=x -F auid>=1000 -F auid!=unset -k privileged-unix-update
```

Example:

```text
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/sbin/postdrop -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k privileged-unix-update" \
   >> /etc/audit/rules.d/50-privileged-unix-update.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}
```

Run the following command to merge and load the rules into active configuration:

```text
# augenrules --load
```

Run the following command to check if reboot is required.

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.3.3.37 Ensure successful and unsuccessful attempts to use the unix_update command are collected (Automated)

Level: STIG

Configure the audit system to generate an audit event for any successful/unsuccessful
use of the unix_update command by adding or updating the following rule in a .rules
file in the /etc/audit/rules.d/ directory:

```text
-a always,exit -F path=/usr/sbin/unix_update -F perm=x -F auid>=1000 -F auid!=unset -k privileged-unix-update
```

Example:

```text
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/sbin/unix_update -F perm=x -F
auid>=${UID_MIN} -F auid!=unset -k privileged-unix-update" \
   >> /etc/audit/rules.d/50-privileged-unix-update.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}
```

Run the following command to merge and load the rules into active configuration:

```text
# augenrules --load
```

Run the following command to check if reboot is required.

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.3.3.38 Ensure successful and unsuccessful attempts to use the umount command are collected (Automated)

Level: STIG

Configure the audit system to generate an audit event for any successful/unsuccessful
use of the umount command by adding or updating the following rule in a .rules file in
the /etc/audit/rules.d/ directory:

```text
-a always,exit -F path=/usr/bin/umount -F perm=x -F auid>=1000 -F auid!=unset -k privileged-mount
```

Example:

```text
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/bin/umount -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k privileged-mount" \
   >> /etc/audit/rules.d/50-privileged-mount.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}
```

Run the following command to merge and load the rules into active configuration:

```text
# augenrules --load
```

Run the following command to check if reboot is required.

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.3.3.39 Ensure successful and unsuccessful attempts to use the mount command are collected (Automated)

Level: STIG

Configure the audit system to generate an audit event for any successful/unsuccessful
use of the mount command by adding or updating the following rule in a .rules file in
the /etc/audit/rules.d/ directory:

```text
-a always,exit -F path=/usr/bin/mount -F perm=x -F auid>=1000 -F auid!=unset -k privileged-mount
```

Example:

```text
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/bin/mount -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k privileged-mount" \
   >> /etc/audit/rules.d/50-privileged-mount.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}
```

Run the following command to merge and load the rules into active configuration:

```text
# augenrules --load
```

Run the following command to check if reboot is required.

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.3.3.40 Ensure successful and unsuccessful attempts to use the ssh-agent command are collected (Automated)

Level: STIG

Configure the audit system to generate an audit event for any successful/unsuccessful
use of the ssh-agent command by adding or updating the following rule in a .rules file
in the /etc/audit/rules.d/ directory:

```text
-a always,exit -F path=/usr/bin/ssh-agent -F perm=x -F auid>=1000 -F auid!=unset -k privileged-ssh
```

Example:

```text
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/bin/ssh-agent -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k privileged-ssh" \
   >> /etc/audit/rules.d/50-privileged-ssh.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}
```

Run the following command to merge and load the rules into active configuration:

```text
# augenrules --load
```

Run the following command to check if reboot is required.

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.3.3.41 Ensure successful and unsuccessful attempts to use the passwd command are collected (Automated)

Level: STIG

Configure the audit system to generate an audit event for any successful/unsuccessful
use of the passwd command by adding or updating the following rule in a .rules file in
the /etc/audit/rules.d/ directory:

```text
-a always,exit -F path=/usr/bin/passwd -F perm=x -F auid>=1000 -F auid!=unset -k privileged-passwd
```

Example:

```text
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/bin/passwd -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k privileged-passwd" \
   >> /etc/audit/rules.d/50-privileged-passwd.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}
```

Run the following command to merge and load the rules into active configuration:

```text
# augenrules --load
```

Run the following command to check if reboot is required.

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.3.3.42 Ensure successful and unsuccessful attempts to use the chage command are collected (Automated)

Level: STIG

Configure the audit system to generate an audit event for any successful/unsuccessful
use of the chage command by adding or updating the following rule in a .rules file in
the /etc/audit/rules.d/ directory:

```text
-a always,exit -F path=/usr/bin/chage -F perm=x -F auid>=1000 -F auid!=unset -k privileged-chage
```

Example:

```text
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/bin/chage -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k privileged-chage" \
   >> /etc/audit/rules.d/50-privileged-chage.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}
```

Run the following command to merge and load the rules into active configuration:

```text
# augenrules --load
```

Run the following command to check if reboot is required.

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.3.3.43 Ensure the audit system prevents unauthorized changes to logon UIDs (Automated)

Level: STIG

Configure the audit system to set the logon UIDs to be immutable by adding the
following line to a .rules file in the /etc/audit/rules.d/ directory

```text
--loginuid-immutable
```

Example:

```text
# printf '\n%s\n' "--loginuid-immutable" >> /etc/audit/rules.d/98-oginuid-immutable.rules
```

Run the following command to merge and load the rule into active configuration:

```text
# augenrules --load
```

Run the following command to check if reboot is required.

```text
# if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
```

## 6.3.3.44 Ensure successful and unsuccessful modifications to the faillock file are collected (Automated)

Level: STIG

Configure the audit system to generate an audit event for any successful/unsuccessful
modifications to the "faillock" file by adding or updating the following rules in the
"/etc/audit/rules.d/audit.rules" file:

```text
-w /var/log/faillock -p wa -k logins
```

The audit daemon must be restarted for the changes to take effect.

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

Level: L2 Server , L2 Workstation , STIG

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

Level: L2 Server , L2 Workstation , STIG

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

Run the following command to change group ownership to the groop root:

```text
# chgrp root /sbin/auditctl /sbin/aureport /sbin/ausearch /sbin/autrace /sbin/auditd /sbin/augenrules
```

## 6.3.4.11 Ensure the audit logs are group-owned by root (Automated)

Level: STIG

Configure the audit log to be owned by root by configuring the log group in the
/etc/audit/auditd.conf file:

```text
log_group = root
```

## 6.3.4.12 Ensure audit tools are mode 0755 or more restrictive (Automated)

Level: STIG

Configure the audit tools to be protected from unauthorized access by setting the
correct permissive mode using the following command:

```text
# chmod 0755 [audit_tool]
```

Replace "[audit_tool]" with the audit tool that does not have the correct permissive
mode.

## 6.3.4.13 Ensure the audit tools are owned by root (Automated)

Level: STIG

Configure the audit tools to be owned by "root", by running the following command:

```text
# chown root [audit_tool]
```

Replace "[audit_tool]" with each audit tool not owned by "root".

## 6.3.4.14 Ensure audit tools are group owned by root (Automated)

Level: STIG

Configure the audit tools to be group-owned by "root", by running the following
command:

```text
# chgrp root [audit_tool]
```

Replace "[audit_tool]" with each audit tool not group-owned by "root".

## 6.3.4.15 Ensure the audit log file directories are mode 0700 or more restrictive (Automated)

Level: STIG

Configure the audit log directory to be protected from unauthorized read access by
setting the correct permissive mode with the following command:

```text
# chmod 0700 [audit_log_directory]
```

Replace "[audit_log_directory]" to the correct audit log directory path, by default this
location is "/var/log/audit".

## 6.3.4.16 Ensure the audit log file directory is owned by root (Automated)

Level: STIG

Configure the audit log to be protected from unauthorized read access, by setting the
correct owner as "root" with the following command:

```text
# chown root [audit_log_directory]
```

Replace "[audit_log_directory]" with the correct audit log directory path, by default this
location is usually "/var/log/audit".

## 6.3.4.17 Ensure audit log files group owner is root (Automated)

Level: STIG

Configure the audit log to be protected from unauthorized read access by setting the
correct group-owner as "root" with the following command:

```text
# chgrp root [audit_log_directory]
```

Replace "[audit_log_directory]" with the correct audit log directory path, by default this
location is usually "/var/log/audit".

## 6.3.4.18 Ensure audit log files are mode 0600 or more restrictive (Automated)

Level: STIG

Configure the audit log to be protected from unauthorized read access by configuring
the log group in the /etc/audit/auditd.conf file:

```text
# chmod 0600 /var/log/audit/audit.log
```

## 7.1.1 Ensure permissions on /etc/passwd are configured (Automated)

Level: L1

Run the following commands to remove excess permissions, set owner, and set group
on /etc/passwd:

```text
# chmod u-x,go-wx /etc/passwd
# chown root:root /etc/passwd
```

## 7.1.2 Ensure permissions on /etc/passwd- are configured (Automated)

Level: L1

Run the following commands to remove excess permissions, set owner, and set group
on /etc/passwd-:

```text
# chmod u-x,go-wx /etc/passwd-
# chown root:root /etc/passwd-
```

## 7.1.3 Ensure permissions on /etc/group are configured (Automated)

Level: L1

Run the following commands to remove excess permissions, set owner, and set group
on /etc/group:

```text
# chmod u-x,go-wx /etc/group
# chown root:root /etc/group
```

## 7.1.4 Ensure permissions on /etc/group- are configured (Automated)

Level: L1

Run the following commands to remove excess permissions, set owner, and set group
on /etc/group-:

```text
# chmod u-x,go-wx /etc/group-
# chown root:root /etc/group-
```

## 7.1.5 Ensure permissions on /etc/shadow are configured (Automated)

Level: L1

Run the following commands to set mode, owner, and group on /etc/shadow:

```text
# chown root:root /etc/shadow
# chmod 0000 /etc/shadow
```

## 7.1.6 Ensure permissions on /etc/shadow- are configured (Automated)

Level: L1

Run the following commands to set mode, owner, and group on /etc/shadow-:

```text
# chown root:root /etc/shadow-
# chmod 0000 /etc/shadow-
```

## 7.1.7 Ensure permissions on /etc/gshadow are configured (Automated)

Level: L1

Run the following commands to set mode, owner, and group on /etc/gshadow:

```text
# chown root:root /etc/gshadow
# chmod 0000 /etc/gshadow
```

## 7.1.8 Ensure permissions on /etc/gshadow- are configured (Automated)

Level: L1

Run the following commands to set mode, owner, and group on /etc/gshadow-:

```text
# chown root:root /etc/gshadow-
# chmod 0000 /etc/gshadow-
```

## 7.1.9 Ensure permissions on /etc/shells are configured (Automated)

Level: L1

Run the following commands to remove excess permissions, set owner, and set group
on /etc/shells:

```text
# chmod u-x,go-wx /etc/shells
# chown root:root /etc/shells
```

## 7.1.10 Ensure permissions on /etc/security/opasswd are configured (Automated)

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

Level: L1 Server , L1 Workstation , STIG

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
   a_file=(); a_dir=() # Initialize arrays
   a_path=(! -path "/run/user/*" -a ! -path "/proc/*" -a ! -path "*/containerd/*" -a ! -path "*/kubelet/pods/*" -a ! -path "*/kubelet/plugins/*" -a ! -path "/sys/*" -a ! -path "/snap/*")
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
      done < <(find "$l_mount" -xdev \( "${a_path[@]}" \) \( -type f -o -type d \) -perm -0002 -print0 2> /dev/null)
   done < <(findmnt -Dkerno fstype,target | awk '($1 !~ /^\s*(nfs|proc|smb|vfat|iso9660|efivarfs|selinuxfs)/ && $2 !~ /^(\/run\/user\/|\/tmp|\/var\/tmp)/){print $2}')
}
```

## 7.1.12 Ensure no files or directories without an owner and a group exist (Automated)

Level: L1 Server , L1 Workstation , STIG

Remove or set ownership and group ownership of these files and/or directories to an
active user on the system as appropriate.

## 7.1.13 Ensure SUID and SGID files are reviewed (Manual)

Level: L1

Ensure that no rogue SUID or SGID programs have been introduced into the system.
Review the files returned by the action in the Audit section and confirm the integrity of
these binaries.

## 7.1.14 Ensure there are no ".shosts" files on the operating system (Automated)

Level: STIG

Remove any found ".shosts" files from the system.

```text
# rm /[path]/[to]/[file]/.shosts
```

## 7.1.15 Ensure there are no "shosts.equiv" files on the operating system (Automated)

Level: STIG

Remove any found "shosts.equiv" files from the system.

```text
# rm /etc/ssh/shosts.equiv
```

## 7.1.16 Ensure system-wide shared library directories have mode 755 or less permissive (Automated)

Level: STIG

Configure the library directories to be protected from unauthorized access. Run the
following command, replacing "[DIRECTORY]" with any library directory with a mode
more permissive than 755.

```text
# chmod 755 [DIRECTORY]
```

## 7.1.17 Ensure system-wide shared library directories must be owned by root (Automated)

Level: STIG

Configure the system-wide shared library directories within (/lib, /lib64, /usr/lib and
/usr/lib64) to be protected from unauthorized access.
Run the following command, replacing "[DIRECTORY]" with any library directory not
owned by root:

```text
# chown root [DIRECTORY]
```

## 7.1.18 Ensure the system-wide shared library directories are group-owned by root or a system account (Automated)

Level: STIG

Configure the system-wide shared library directories (/lib, /lib64, /usr/lib and /usr/lib64)
to be protected from unauthorized access.
Run the following command, replacing "[DIRECTORY]" with any library directory not
group-owned by root:

```text
# chgrp root [DIRECTORY}
```

## 7.1.19 Ensure world-writable directories owner is configured (Manual)

Level: STIG

All directories in local partitions which are world-writable should be owned by root or
another system account. If any world-writable directories are not owned by a system
account, this should be investigated. Following this, the files should be deleted or
assigned to an appropriate group.

## 7.1.20 Ensure world-writable directories group-owner is configured (Manual)

Level: STIG

All directories in local partitions which are world-writable must be group-owned by root
or another system account. If any world-writable directories are not group-owned by a
system account, this must be investigated. Following this, the directories must be
deleted or assigned to an appropriate group.

## 7.1.21 Ensure local initialization files do not execute world- writable programs (Manual)

Level: STIG

Set the mode on files being executed by the local initialization files with the following
command:

```text
# chmod 0755 <file>
```

## 7.1.22 Ensure the /bin /sbin /usr/bin /usr/sbin /usr/local/bin and /usr/local/sbin directories are mode 0755 or more restrictive (Automated)

Level: STIG

Configure the system commands to be protected from unauthorized access.
Run the following command, replacing "[FILE]" with any system command with a mode
more permissive than "0755".

```text
# chmod 0755 [FILE]
```

## 7.1.23 Ensure the /bin /sbin /usr/bin /usr/sbin /usr/local/bin and /usr/local/sbin directories are owned by root (Automated)

Level: STIG

Configure the system commands to be protected from unauthorized access.
Run the following command, replacing "[FILE]" with any system command file not
owned by "root".

```text
# chown root [FILE]
```

## 7.1.24 Ensure the /bin /sbin /usr/bin /usr/sbin /usr/local/bin and /usr/local/sbin directories are group-owned by root (Automated)

Level: STIG

Configure the system commands to be protected from unauthorized access.
Run the following command, replacing "[FILE]" with any system command file not
group-owned by "root" or a required system account.

```text
# chgrp root [FILE]
```

## 7.1.25 Ensure the system-wide shared library files are mode 0755 or more restrictive (Automated)

Level: STIG

Configure the library files to be protected from unauthorized access. Run the following
command, replacing "[FILE]" with any library file with a mode more permissive than
0755.

```text
# chmod 0755 [FILE]
```

## 7.1.26 Ensure the system-wide shared library files are owned by root (Automated)

Level: STIG

Configure the system-wide shared library files (/lib, /lib64, /usr/lib and /usr/lib64) to be
protected from unauthorized access.
Run the following command, replacing "[FILE]" with any library file not owned by "root".

```text
# chown root [FILE]
```

## 7.1.27 Ensure the system-wide shared library files are group- owned by root (Automated)

Level: STIG

Configure the system-wide shared library files (/lib, /lib64, /usr/lib and /usr/lib64) to be
protected from unauthorized access.
Run the following command, replacing "[FILE]" with any library file not group-owned by
"root".

```text
# chgrp root [FILE]
```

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

Level: L1 Server , L1 Workstation , STIG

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

Level: L1 Server , L1 Workstation , STIG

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

Level: L1 Server , L1 Workstation , STIG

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
               l_output2="$l_output2\n  - User: \"$l_user\" Home \"$l_home\" is mode: \"$l_mode\" should be mode: \"$l_max\" or more restrictive\n  -removing excess permissions\n"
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

## 7.2.11 Ensure all files and directories in the local interactive user home directory are group-owned by a group that the user is a member of (Automated)

Level: STIG

Change the group of a local interactive user's files and directories to a group that the
interactive user is a member. To change the group owner of a local interactive user's
files and directories, use the following command:
Note: The example will be for the user smithj, who has a home directory of
"/home/smithj" and is a member of the users group.

```text
# chgrp smithj /home/smithj/<file or directory>
```

## 7.2.12 Ensure all files and directories in a local interactive user home directory are mode 0750 or more restrictive (Automated)

Level: STIG

Set the mode on files and directories in the local interactive user home directory with the
following command:
Note: The example will be for the user smithj, who has a home directory of
"/home/smithj" and is a member of the users group.

```text
# chmod 0750 /home/smithj/<file or directory>
```

## 7.2.13 Ensure all local initialization files are mode 0740 or more restrictive (Automated)

Level: STIG

Set the mode of the local initialization files to "0740" with the following command:
Note: The example will be for the smithj user, who has a home directory of
"/home/smithj".

```text
# chmod g-wx,o-rwx /home/smithj/.<INIT_FILE>
```

## 7.2.14 Ensure local interactive user home directories group-owner is their primary GID (Automated)

Level: STIG

Change the group owner of a local interactive user’s home directory to the group found
in "/etc/passwd". To change the group owner of a local interactive user’s home
directory, use the following command:
Note: The example will be for the user "smithj", who has a home directory of
"/home/smithj", and has a primary group of users.

```text
# chgrp users /home/smithj
```

## 7.2.15 Ensure file executable search path statements do not share sensitive home directory information (Manual)

Level: STIG

Edit the local interactive user initialization files to change any PATH variable statements
that reference directories other than their home directory.
If a local interactive user requires path variables to reference a directory owned by the
application, it must be documented with the ISSO.
