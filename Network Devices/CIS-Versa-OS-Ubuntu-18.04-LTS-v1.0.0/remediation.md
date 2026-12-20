# Remediation steps - CIS Versa OS Ubuntu 18.04 LTS Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1.1 Ensure AIDE is installed (Automated)

Level: L1

Run the following command to install aide and aide-common:

```text
# apt install aide aide-common
```

Run the following commands to initialize AIDE:

```text
# aideinit
# mv /var/lib/aide/aide.db.new /var/lib/aide/aide.db
```

## 1.1.2 Ensure filesystem integrity is regularly checked (Automated)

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
Create or edit the file /etc/systemd/system/aidecheck.service and add the
following lines:

```text
[Unit]
Description=Aide Check
[Service]
Type=simple
ExecStart=/usr/bin/aide.wrapper --config /etc/aide/aide.conf --check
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

## 1.2.2 Ensure GPG keys are configured (Manual)

Level: L1

Update your package manager GPG keys in accordance with site policy.

## 1.3.1 Ensure permissions on bootloader config are configured (Automated)

Level: L1

Run the following commands to set permissions on your grub configuration:

```text
# chown root:root /boot/grub/grub.cfg
# chmod u-x,go-rwx /boot/grub/grub.cfg
```

## 1.3.2 Ensure authentication required for single user mode (Automated)

Level: L1

Run the following command and follow the prompts to set a password for the root
user:

```text
# passwd root
```

## 1.4.1 Ensure ptrace_scope is restricted (Automated)

Level: L1

Set the following parameter in /etc/sysctl.conf or a file in /etc/sysctl.d/
ending in .conf:
kernel.yama.ptrace_scope = 1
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

## 1.4.2 Ensure address space layout randomization (ASLR) is enabled (Automated)

Level: L1

Set the following parameter in /etc/sysctl.conf or a file in /etc/sysctl.d/
ending in .conf:
kernel.randomize_va_space = 2
Example:

```text
# printf '%s\n' "kernel.randomize_va_space = 2" >> /etc/sysctl.d/60-kernel_sysctl.conf
```

Run the following command to set the active kernel parameter:

```text
# sysctl -w kernel.randomize_va_space=2
```

Note: If these settings appear in a conically later file, or later in the same file, these
settings will be overwritten

## 1.4.3 Ensure prelink is not installed (Automated)

Level: L1

Run the following command to restore binaries to normal:

```text
# prelink -ua
```

Uninstall prelink using the appropriate package manager or manual installation:

```text
# apt purge prelink
```

## 1.4.4 Ensure Automatic Error Reporting is not enabled (Automated)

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

## 1.5.1.1 Ensure AppArmor is installed (Automated)

Level: L1

Install apparmor

```text
# apt install apparmor apparmor-utils
```

## 1.5.1.2 Ensure all AppArmor Profiles are in enforce or complain mode (Automated)

Level: L1

Run the following command to set all profiles to enforce mode:

```text
# aa-enforce /etc/apparmor.d/*
```

OR
Run the following command to set all profiles to complain mode:

```text
# aa-complain /etc/apparmor.d/*
```

Note: Any unconfined processes may need to have a profile created or activated for
them and then be restarted

## 1.5.1.3 Ensure all AppArmor Profiles are enforcing (Automated)

Level: L2

Run the following command to set all profiles to enforce mode:

```text
# aa-enforce /etc/apparmor.d/*
```

Note: Any unconfined processes may need to have a profile created or activated for
them and then be restarted

## 2.1.1.1 Ensure a single time synchronization daemon is in use (Automated)

Level: L1

On physical systems, and virtual systems where host based time synchronization is not
available.
Select one of the three time synchronization daemons; chrony (1), systemd-
timesyncd (2), or ntp (3), and following the remediation procedure for the
selected daemon.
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
# systemctl --now mask systemd-timesyncd.service
```

Run the following command to remove the ntp package:

```text
# apt purge ntp
```

Note:
Subsection: Configure chrony should be followed
Subsections: Configure systemd-timesyncd and Configure ntp should be
skipped
2. systemd-timesyncd
Run the following command to remove the chrony package:

```text
# apt purge chrony
```

Run the following command to remove the ntp package:

```text
# apt purge ntp
```

Note:
Subsection: Configure systemd-timesyncd should be followed
Subsections: Configure chrony and Configure ntp should be skipped
3. ntp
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

Note:
Subsection: Configure ntp should be followed
Subsections: Configure chrony and Configure systemd-timesyncd should be
skipped

## 2.1.2.1 Ensure chrony is configured with authorized timeserver (Manual)

Level: L1

Edit /etc/chrony/chrony.conf or a file ending in .sources in
/etc/chrony/sources.d/ and add or edit server or pool lines as appropriate
according to local site policy:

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

## 2.1.3.1 Ensure systemd-timesyncd is enabled and running (Manual)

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

Run one of the following commands to remove dovecot-imapd and dovecot-
pop3d:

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
as exim4. If this is the case consult the documentation for your installed MTA to
configure the recommended state.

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

## 2.3.4 Ensure LDAP client is not installed (Automated)

Level: L1

Uninstall ldap-utils:

```text
# apt purge ldap-utils
```

## 2.3.5 Ensure RPC is not installed (Automated)

Level: L1

Run the following command to remove rpcbind:

```text
# apt purge rpcbind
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
# apt purge bluez
# apt autoremove bluez
```

-OR-
-IF- the bluez package is required as a dependency:
Run the following commands to stop and mask bluetooth.service:

```text
# systemctl stop bluetooth.service
# systemctl mask bluetooth.service
```

Note: A reboot will be required

## 3.2.1 Ensure dccp kernel module is not available (Automated)

Level: L2

Run the following script to disable the dccp module:
-IF- the module is available in the running kernel:
Create a file with install dccp /bin/false in the /etc/modprobe.d/
directory
Create a file with blacklist dccp in the /etc/modprobe.d/ directory
Unload dccp from the kernel
-IF- available in ANY installed kernel:
Create a file with blacklist dccp in the /etc/modprobe.d/ directory
-IF- the kernel module is not available on the system or pre-compiled into the kernel:
No remediation is necessary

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
      [ "$(wc -l <<< "$l_loadable")" -gt "1" ] && l_loadable="$(grep -P -- " (^\h*install|\b$l_mname)\b" <<< "$l_loadable")"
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
Create a file with install tipc /bin/false in the /etc/modprobe.d/
directory
Create a file with blacklist tipc in the /etc/modprobe.d/ directory
Unload tipc from the kernel
-IF- available in ANY installed kernel:
Create a file with blacklist tipc in the /etc/modprobe.d/ directory
-IF- the kernel module is not available on the system or pre-compiled into the kernel:
No remediation is necessary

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
      [ "$(wc -l <<< "$l_loadable")" -gt "1" ] && l_loadable="$(grep -P -- " (^\h*install|\b$l_mname)\b" <<< "$l_loadable")"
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
Create a file with install rds /bin/false in the /etc/modprobe.d/
directory
Create a file with blacklist rds in the /etc/modprobe.d/ directory
Unload rds from the kernel
-IF- available in ANY installed kernel:
Create a file with blacklist rds in the /etc/modprobe.d/ directory
-IF- the kernel module is not available on the system or pre-compiled into the kernel:
No remediation is necessary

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
      [ "$(wc -l <<< "$l_loadable")" -gt "1" ] && l_loadable="$(grep -P -- " (^\h*install|\b$l_mname)\b" <<< "$l_loadable")"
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
Create a file with install sctp /bin/false in the /etc/modprobe.d/
directory
Create a file with blacklist sctp in the /etc/modprobe.d/ directory
Unload sctp from the kernel
-IF- available in ANY installed kernel:
Create a file with blacklist sctp in the /etc/modprobe.d/ directory
-IF- the kernel module is not available on the system or pre-compiled into the kernel:
No remediation is necessary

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
      [ "$(wc -l <<< "$l_loadable")" -gt "1" ] && l_loadable="$(grep -P -- " (^\h*install|\b$l_mname)\b" <<< "$l_loadable")"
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

Set the following parameter in /etc/sysctl.conf or a file in /etc/sysctl.d/
ending in .conf:
net.ipv4.ip_forward = 0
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
Set the following parameter in /etc/sysctl.conf or a file in /etc/sysctl.d/
ending in .conf:
net.ipv6.conf.all.forwarding = 0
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

Set the following parameters in /etc/sysctl.conf or a file in /etc/sysctl.d/
ending in .conf:
net.ipv4.conf.all.send_redirects = 0
net.ipv4.conf.default.send_redirects = 0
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

Set the following parameter in /etc/sysctl.conf or a file in /etc/sysctl.d/
ending in .conf:
net.ipv4.icmp_ignore_bogus_error_responses = 1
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

Set the following parameter in /etc/sysctl.conf or a file in /etc/sysctl.d/
ending in .conf:
net.ipv4.icmp_echo_ignore_broadcasts = 1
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

Set the following parameters in /etc/sysctl.conf or a file in /etc/sysctl.d/
ending in .conf:
net.ipv4.conf.all.accept_redirects = 0
net.ipv4.conf.default.accept_redirects = 0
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
Set the following parameters in /etc/sysctl.conf or a file in /etc/sysctl.d/
ending in .conf:
net.ipv6.conf.all.accept_redirects = 0
net.ipv6.conf.default.accept_redirects = 0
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

Set the following parameters in /etc/sysctl.conf or a file in /etc/sysctl.d/
ending in .conf:
net.ipv4.conf.all.secure_redirects = 0
net.ipv4.conf.default.secure_redirects = 0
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

## 3.3.7 Ensure source routed packets are not accepted (Automated)

Level: L1

Set the following parameters in /etc/sysctl.conf or a file in /etc/sysctl.d/
ending in .conf:
net.ipv4.conf.all.accept_source_route = 0
net.ipv4.conf.default.accept_source_route = 0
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
Set the following parameters in /etc/sysctl.conf or a file in /etc/sysctl.d/
ending in .conf:
net.ipv6.conf.all.accept_source_route = 0
net.ipv6.conf.default.accept_source_route = 0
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

## 3.3.8 Ensure suspicious packets are logged (Automated)

Level: L1

Set the following parameters in /etc/sysctl.conf or a file in /etc/sysctl.d/
ending in .conf:
net.ipv4.conf.all.log_martians = 1
net.ipv4.conf.default.log_martians = 1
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

## 3.3.9 Ensure tcp syn cookies is enabled (Automated)

Level: L1

Set the following parameter in /etc/sysctl.conf or a file in /etc/sysctl.d/
ending in .conf:
net.ipv4.tcp_syncookies = 1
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

## 3.3.10 Ensure ipv6 router advertisements are not accepted (Automated)

Level: L1

-IF- IPv6 is enabled on the system:
Set the following parameters in /etc/sysctl.conf or a file in /etc/sysctl.d/
ending in .conf:
net.ipv6.conf.all.accept_ra = 0
net.ipv6.conf.default.accept_ra = 0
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

## 3.4.1.1 Ensure ufw is installed (Automated)

Level: L1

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

## 3.4.2.1.1 Ensure iptables packages are installed (Automated)

Level: L1

Run the following command to install iptables and iptables-persistent

```text
# apt install iptables iptables-persistent
```

## 3.4.2.1.2 Ensure nftables is not installed with iptables (Automated)

Level: L1

Run the following command to remove nftables:

```text
# apt purge nftables
```

## 4.1.1 Ensure cron daemon is enabled and active (Automated)

Level: L1

Run the following command to enable and start cron:

```text
# systemctl unmask cron
# systemctl --now enable cron
```

## 4.1.2 Ensure permissions on /etc/crontab are configured (Automated)

Level: L1

Run the following commands to set ownership and permissions on /etc/crontab :

```text
# chown root:root /etc/crontab
# chmod og-rwx /etc/crontab
```

## 4.1.3 Ensure permissions on /etc/cron.hourly are configured (Automated)

Level: L1

Run the following commands to set ownership and permissions on the
/etc/cron.hourly directory:

```text
# chown root:root /etc/cron.hourly/
# chmod og-rwx /etc/cron.hourly/
```

## 4.1.4 Ensure permissions on /etc/cron.daily are configured (Automated)

Level: L1

Run the following commands to set ownership and permissions on the
/etc/cron.daily directory:

```text
# chown root:root /etc/cron.daily/
# chmod og-rwx /etc/cron.daily/
```

## 4.1.5 Ensure permissions on /etc/cron.weekly are configured (Automated)

Level: L1

Run the following commands to set ownership and permissions on the
/etc/cron.weekly directory:

```text
# chown root:root /etc/cron.weekly/
# chmod og-rwx /etc/cron.weekly/
```

## 4.1.6 Ensure permissions on /etc/cron.monthly are configured (Automated)

Level: L1

Run the following commands to set ownership and permissions on the
/etc/cron.monthly directory:

```text
# chown root:root /etc/cron.monthly/
# chmod og-rwx /etc/cron.monthly/
```

## 4.1.7 Ensure permissions on /etc/cron.d are configured (Automated)

Level: L1

Run the following commands to set ownership and permissions on the /etc/cron.d
directory:

```text
# chown root:root /etc/cron.d/
# chmod og-rwx /etc/cron.d/
```

## 4.2.1 Ensure access to SSH key files is configured (Automated)

Level: L1

Run the following script to set mode, ownership, and group on the SSH key files:

```text
#!/usr/bin/env bash
{
   l_output="" l_output2="" l_count="0"
   if command -v ssh-keygen &>/dev/null; then
      if [ -d /etc/ssh ]; then
         l_ssh_key_group_name="$(grep -Po -- '^(ssh_keys|_?ssh)\b' /etc/group)" # Group designated to own openSSH keys
         f_key_fix()
         {
            while IFS=: read -r l_mode l_owner l_group; do
               if [ "$l_key_type" = "public" ]; then
                  l_pmask="0133" && l_mode_fix="u-x,go-wx"
                  l_auth_group="root" && l_group_fix="root"
               else
                  if [ "$l_ssh_key_group_name" = "$l_group" ]; then
                     l_pmask="0137" && l_mode_fix="u-x,g-wx,o-rwx"
                  else
                     l_pmask="0177" && l_mode_fix="u-x,go-rwx"
                  fi
                  if [ -n "$l_ssh_key_group_name" ]; then
                     l_auth_group="(root|$l_ssh_key_group_name)" && l_group_fix="$l_ssh_key_group_name"
                  else
                     l_auth_group="root" && l_group_fix="root"
                  fi
               fi
               if [ "$l_owner" != "root" ]; then
                  echo -e "\n - $l_key_type key file: \"$l_file\"  - Owned by: \"$l_owner\" changing owner to: \"root\""
                  chown root "$l_file"
               fi
               if [[ ! "$l_group" =~ $l_auth_group ]]; then
                  echo -e "\n - $l_key_type key file: \"$l_file\"\n  - Owned by group \"$l_group\" changing group owner to: \"$l_group_fix\""
                  chgrp "$l_group_fix" "$l_file"
               fi
               l_maxperm="$( printf '%o' $(( 0777 & ~$l_pmask )) )"
               if [ $(( $l_mode & $l_pmask )) -gt 0 ]; then
                  echo -e "\n - $l_key_type key file: \"$l_file\"\n  - Mode: \"$l_mode\" removing excessive permissions"
                  chmod "$l_mode_fix" "$l_file"
               fi
            done < <(stat -Lc '%#a:%U:%G' "$l_file")
         }
         while IFS= read -r -d $'\0' l_file; do # Loop to populate array
            if ssh-keygen -l -f "$l_file" &>/dev/null; then
               (( l_count++ ))
               if grep -Pq -- '\.pub$' <<< "$l_file"; then
                  l_key_type="public"
               else
                  l_key_type="private"
               fi
               f_key_fix
            fi
         done < <(find /etc/ssh -xdev -type f -print0)
         [ "$l_count" = "0" ] && echo "  - No ssh keys found in \"/etc/ssh\""
      else
         echo "  - ssh directory: \"/etc/ssh\" not found on the system"
      fi
   else
      echo -e "  - ssh-keygen command not found\n  - manual remediation may be required"
   fi
}
```

## 4.2.2 Ensure sshd access is configured (Automated)

Level: L1

Edit /etc/ssh/sshd_config and set one or more of the parameters above any
Match set statements as follows:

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

## 4.2.3 Ensure sshd Banner is configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter above any Match entries
as follows:

```text
Banner /etc/issue.net
```

Note: First occurrence of a option takes precedence, Match set statements
withstanding.

## 4.2.4 Ensure sshd Ciphers are configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file and add/modify the Ciphers line to contain a comma
separated list of the site unapproved (weak) Ciphers preceded with a -:
Example:

```text
Ciphers -3des-cbc,aes128-cbc,aes192-cbc,aes256-cbc,chacha20-poly1305@openssh.com
```

- IF - CVE-2023-48795 has been addressed, and it meets local site policy, chacha20-
poly1305@openssh.com may be removed from the list of excluded ciphers.
Note: First occurrence of an option takes precedence.

## 4.2.5 Ensure sshd ClientAliveInterval and ClientAliveCountMax are configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the ClientAliveInterval and
ClientAliveCountMax parameters above any Match entries according to site policy.
Example:

```text
ClientAliveInterval 15
ClientAliveCountMax 3
```

Note: First occurrence of a option takes precedence, Match set statements
withstanding.

## 4.2.6 Ensure sshd GSSAPIAuthentication is disabled (Automated)

Level: L1 Workstation , L2 Server

Edit the /etc/ssh/sshd_config file to set the GSSAPIAuthentication parameter
to no above any Match entries as follows:

```text
GSSAPIAuthentication no
```

Note: First occurrence of an option takes precedence, Match set statements
withstanding.

## 4.2.7 Ensure sshd HostbasedAuthentication is disabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the HostbasedAuthentication
parameter to no above any Match entries as follows:

```text
HostbasedAuthentication no
```

Note: First occurrence of a option takes precedence, Match set statements
withstanding.

## 4.2.8 Ensure sshd IgnoreRhosts is enabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the IgnoreRhosts parameter to yes as
follows:

```text
IgnoreRhosts yes
```

## 4.2.9 Ensure sshd KexAlgorithms is configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file and add/modify the KexAlgorithms line to contain a
comma separated list of the site unapproved (weak) Ciphers preceded with a -
Example:

```text
KexAlgorithms -diffie-hellman-group1-sha1,diffie-hellman-group14-sha1,diffie-hellman-group-exchange-sha1
```

Note: First occurrence of an option takes precedence.

## 4.2.10 Ensure sshd LogLevel is configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the LogLevel parameter above any
Match entries as follows:

```text
LogLevel VERBOSE
   - OR -
LogLevel INFO
```

Note: First occurrence of a option takes precedence, Match set statements
withstanding.

## 4.2.11 Ensure sshd MACs are configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file and add/modify the MACs line to contain a
comma separated list of the site unapproved (weak) MACs preceded with a - above
any Include entries:
Example:

```text
MACs -hmac-md5,hmac-md5-96,hmac-ripemd160,hmac-sha1-96,umac-64@openssh.com,hmac-md5-etm@openssh.com,hmac-md5-96-etm@openssh.com,hmac-ripemd160-etm@openssh.com,hmac-sha1-96-etm@openssh.com,umac-64-etm@openssh.com,umac-128-etm@openssh.com,hmac-sha1-etm@openssh.com,hmac-sha2-256-etm@openssh.com,hmac-sha2-512-etm@openssh.com
```

- IF - CVE-2023-48795 has been reviewed and addressed, the following etm MACs
may be dropped from the exclude list: hmac-sha1-etm@openssh.com,hmac-sha2-256-
etm@openssh.com,hmac-sha2-512-etm@openssh.com
Note: First occurrence of an option takes precedence.

## 4.2.12 Ensure sshd MaxAuthTries is configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the MaxAuthTries parameter to 4 or
less above any Match entries as follows:

```text
MaxAuthTries 4
```

Note: First occurrence of a option takes precedence, Match set statements
withstanding.

## 4.2.13 Ensure sshd MaxSessions is configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the MaxSessions parameter to 10 or
less above any Match entries as follows:

```text
MaxSessions 10
```

Note: First occurrence of a option takes precedence, Match set statements
withstanding.

## 4.2.14 Ensure sshd MaxStartups is configured (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the MaxStartups parameter to
10:30:60 or more restrictive:

```text
MaxStartups 10:30:60
```

Note: First occurrence of a option takes precedence.

## 4.2.15 Ensure sshd PermitEmptyPasswords is disabled (Automated)

Level: L1

Edit /etc/ssh/sshd_config and set the PermitEmptyPasswords parameter to no
above any Match entries:

```text
PermitEmptyPasswords no
```

Note: First occurrence of a option takes precedence, Match set statements
withstanding.

## 4.2.16 Ensure sshd PermitRootLogin is disabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the PermitRootLogin parameter to no
above any Match entries as follows:

```text
PermitRootLogin no
```

Note: First occurrence of a option takes precedence, Match set statements
withstanding.

## 4.2.17 Ensure sshd PermitUserEnvironment is disabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter
PermitUserEnvironment to no:

```text
PermitUserEnvironment no
```

Note: First occurrence of a option takes precedence.

## 4.2.18 Ensure sshd UsePAM is enabled (Automated)

Level: L1

Edit the /etc/ssh/sshd_config file to set the UsePAM parameter to yes:

```text
UsePAM yes
```

Note: First occurrence of a option takes precedence.

## 4.3.1 Ensure sudo is installed (Automated)

Level: L1

First determine is LDAP functionality is required. If so, then install sudo-ldap, else
install sudo.
Example:

```text
# apt install sudo
```

## 4.3.2 Ensure users must provide password for privilege escalation (Automated)

Level: L2

Based on the outcome of the audit procedure, use visudo -f \<PATH TO FILE\> to
edit the relevant sudoers file.
Remove any line with occurrences of NOPASSWD tags in the file.

## 4.3.3 Ensure re-authentication for privilege escalation is not disabled globally (Automated)

Level: L1

Configure the operating system to require users to reauthenticate for privilege
escalation.
Based on the outcome of the audit procedure, use visudo -f \<PATH TO FILE\> to
edit the relevant sudoers file.
Remove any occurrences of !authenticate tags in the file(s).

## 4.3.4 Ensure sudo authentication timeout is configured correctly (Automated)

Level: L1

If the currently configured timeout is larger than 15 minutes, edit the file listed in the
audit section with visudo -f \<PATH TO FILE\> and modify the entry
timestamp_timeout= to 15 minutes or less as per your site policy. The value is in
minutes. This particular entry may appear on it's own, or on the same line as
env_reset. See the following two examples:

```text
Defaults    env_reset, timestamp_timeout=15
Defaults    timestamp_timeout=15
Defaults    env_reset
```

## 4.3.5 Ensure access to the su command is restricted (Automated)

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

## 4.4.1 Ensure system accounts are secured (Automated)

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
Set the shell for any accounts returned by the audit to nologin
Lock any non root system accounts returned by the audit:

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

## 4.4.2 Ensure default group for the root account is GID 0 (Automated)

Level: L1

Run the following command to set the root user default group to GID 0 :

```text
# usermod -g 0 root
```

## 4.4.3 Ensure default user umask is 027 or more restrictive (Automated)

Level: L1

Run the following command and remove or modify the umask of any returned files:

```text
# grep -RPi '(^|^[^#]*)\s*umask\s+([0-7][0-7][01][0-7]\b|[0-7][0-7][0-7][0-6]\b| [0-7][01][0-7]\b|[0-7][0-7][0-6]\b|(u=[rwx]{0,3},)?(g=[rwx]{0,3},)?o=[rwx]+\b|(u=[rwx]{1,3},)?g=[^rx]{1,3}(,o=[rwx]{0,3})?\b)' /etc/login.defs /etc/profile* /etc/bash.bashrc*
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
A file in the /etc/profile.d/ directory ending in .sh
/etc/profile
/etc/bash.bashrc
Example: /etc/profile.d/set_umask.sh

```text
umask 027
```

Note: this method only applies to bash and shell. If other shells are supported on the
system, it is recommended that their configuration files also are checked.

## 4.4.4 Ensure nologin is not listed in /etc/shells (Automated)

Level: L2

Edit /etc/shells and remove any lines that include nologin

## 5.1.1.1.1 Ensure journald is not configured to receive logs from a remote client (Automated)

Level: L1

Run the following command to disable systemd-journal-remote.socket:

```text
# systemctl --now disable systemd-journal-remote.socket
```

## 5.1.1.2 Ensure journald service is enabled (Automated)

Level: L1

By default the systemd-journald service does not have an [Install] section and
thus cannot be enabled / disabled. It is meant to be referenced as Requires or Wants
by other unit files. As such, if the status of systemd-journald is not static,
investigate why.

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

## 5.1.1.5 Ensure journald log rotation is configured per site policy (Manual)

Level: L1

Review /etc/systemd/journald.conf and verify logs are rotated according to site
policy. The settings should be carefully understood as there are specific edge cases and
prioritisation of parameters.
The specific parameters for log rotation are:

```text
SystemMaxUse=
SystemKeepFree=
RuntimeMaxUse=
RuntimeKeepFree=
MaxFileSec=
```

## 5.1.1.6 Ensure journald default file permissions configured (Manual)

Level: L1

If the default configuration is not appropriate for the site specific requirements, copy
/usr/lib/tmpfiles.d/systemd.conf to /etc/tmpfiles.d/systemd.conf
and modify as required. Requirements is either 0640 or site policy if that is less
restrictive.

## 5.1.2.1 Ensure rsyslog is installed (Automated)

Level: L1

Run the following command to install rsyslog:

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

Edit either /etc/rsyslog.conf or a dedicated .conf file in /etc/rsyslog.d/ and
set $FileCreateMode to 0640 or more restrictive:

```text
$FileCreateMode 0640
```

Restart the service:

```text
# systemctl restart rsyslog
```

## 5.1.2.5 Ensure logging is configured (Manual)

Level: L1

Edit the following lines in the /etc/rsyslog.conf and /etc/rsyslog.d/*.conf
files as appropriate for your environment.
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

## 5.1.2.6 Ensure rsyslog is not configured to receive logs from a remote client (Automated)

Level: L1

Should there be any active log server configuration found in the auditing section, modify
those file and remove the specific lines highlighted by the audit. Ensure none of the
following entries are present in any of /etc/rsyslog.conf or
/etc/rsyslog.d/*.conf.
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

## 5.2.2.1 Ensure audit log storage size is configured (Automated)

Level: L2

Set the following parameter in /etc/audit/auditd.conf in accordance with site
policy:

```text
max_log_file = <MB>
```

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

Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor events that modify the sudo log file.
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

## 5.2.3.3 Ensure events that modify date and time information are collected (Automated)

Level: L2

Create audit rules
Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor events that modify date and time
information.
64 Bit systems
Example:

```text
# printf "
-a always,exit -F arch=b64 -S adjtimex,settimeofday,clock_settime -k time-change -a always,exit -F arch=b32 -S adjtimex,settimeofday,clock_settime -k time-change -w /etc/localtime -p wa -k time-change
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

## 5.2.3.4 Ensure events that modify the system's network environment are collected (Automated)

Level: L2

Create audit rules
Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor events that modify the system's network
environment.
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

## 5.2.3.5 Ensure use of privileged commands are collected (Automated)

Level: L2

Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor the use of privileged commands.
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

## 5.2.3.6 Ensure unsuccessful file access attempts are collected (Automated)

Level: L2

Create audit rules
Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor unsuccessful file access attempts.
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
64 Bit systems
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

32 Bit systems
Follow the same procedures as for 64 bit systems and ignore any entries with b64.

## 5.2.3.9 Ensure successful file system mounts are collected (Automated)

Level: L2

Create audit rules
Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor successful file system mounts.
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
64 Bit systems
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

32 Bit systems
Follow the same procedures as for 64 bit systems and ignore any entries with b64.

## 5.2.3.13 Ensure successful and unsuccessful attempts to use the chcon command are recorded (Automated)

Level: L2

Create audit rules
Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor successful and unsuccessful attempts to
use the chcon command.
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

## 5.2.3.14 Ensure successful and unsuccessful attempts to use the setfacl command are recorded (Automated)

Level: L2

Create audit rules
Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor successful and unsuccessful attempts to
use the setfacl command.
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

## 5.2.3.15 Ensure successful and unsuccessful attempts to use the chacl command are recorded (Automated)

Level: L2

Create audit rules
Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor successful and unsuccessful attempts to
use the chacl command.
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

## 5.2.3.16 Ensure successful and unsuccessful attempts to use the usermod command are recorded (Automated)

Level: L2

Create audit rules
Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor successful and unsuccessful attempts to
use the usermod command.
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

## 5.2.3.17 Ensure kernel module loading unloading and modification is collected (Automated)

Level: L2

Create audit rules
Edit or create a file in the /etc/audit/rules.d/ directory, ending in .rules
extension, with the relevant rules to monitor kernel module modification.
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

## 5.2.3.18 Ensure the running and on disk configuration is the same (Manual)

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

## 5.2.4.1 Ensure audit log files are mode 0640 or less permissive (Automated)

Level: L2

Run the following command to remove more permissive mode than 0640 from audit log
files:

```text
# [ -f /etc/audit/auditd.conf ] && find "$(dirname $(awk -F "=" '/^\s*log_file/ {print $2}' /etc/audit/auditd.conf | xargs))" -type f -perm /0137 -exec chmod u-x,g-wx,o-rwx {} +
```

## 5.2.4.2 Ensure only authorized users own audit log files (Automated)

Level: L2

Run the following command to configure the audit log files to be owned by the root
user:

```text
# [ -f /etc/audit/auditd.conf ] && find "$(dirname $(awk -F "=" '/^\s*log_file/ {print $2}' /etc/audit/auditd.conf | xargs))" -type f ! -user root -exec chown root {} +
```

## 5.2.4.3 Ensure only authorized groups are assigned ownership of audit log files (Automated)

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

## 5.2.4.4 Ensure the audit log directory is 0750 or more restrictive (Automated)

Level: L2

Run the following command to configure the audit log directory to have a mode of
"0750" or less permissive:

```text
# chmod g-w,o-rwx "$(dirname $(awk -F"=" '/^\s*log_file/ {print $2}' /etc/audit/auditd.conf))"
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

## 5.2.4.11 Ensure cryptographic mechanisms are used to protect the integrity of audit tools (Automated)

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

## 6.1.5 Ensure access to /etc/gshadow is configured (Automated)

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

## 6.1.6 Ensure permissions on /etc/gshadow- are configured (Automated)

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

## 6.1.7 Ensure permissions on /etc/security/opasswd are configured (Automated)

Level: L1

Run the following commands to remove excess permissions, set owner, and set group
on /etc/security/opasswd and /etc/security/opasswd.old is they exist:

```text
# [ -e "/etc/security/opasswd" ] && chmod u-x,go-rwx /etc/security/opasswd
# [ -e "/etc/security/opasswd" ] && chown root:root /etc/security/opasswd
# [ -e "/etc/security/opasswd.old" ] && chmod u-x,go-rwx /etc/security/opasswd.old
# [ -e "/etc/security/opasswd.old" ] && chown root:root /etc/security/opasswd.old
```

## 6.1.8 Ensure SUID and SGID files are reviewed (Manual)

Level: L1

Ensure that no rogue SUID or SGID programs have been introduced into the system.
Review the files returned by the action in the Audit section and confirm the integrity of
these binaries.

## 6.1.9 Ensure permissions on /etc/shells are configured (Automated)

Level: L1

Run the following commands to remove excess permissions, set owner, and set group
on /etc/shells:

```text
# chmod u-x,go-wx /etc/shells
# chown root:root /etc/shells
```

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
