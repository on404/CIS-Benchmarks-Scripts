# Remediation steps - CIS Oracle Solaris 11.4 Benchmark v1.1.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Use the Latest Package Updates (Manual)

Level: L1

Run the following command to refresh the package catalog, download and apply any
available updates:

```text
# pkg update
```

## 2.1 Configure TCP Wrappers (Manual)

Level: L1

To enable TCP Wrappers, run the following commands:
1. Create and customize your policy in /etc/hosts.allow:

```text
# echo "ALL: <net>/<mask>, <net/<mask>, …" > /etc/hosts.allow
```

where each / combination (for example, the Class C address block
"192.168.1.0/255.255.255.0") can represent one network block in use by your
organization that requires access to this system.
2. Create a default deny policy in /etc/hosts.deny:

```text
# echo "ALL: ALL" >/etc/hosts.deny
```

3. Enable TCP Wrappers for all services started by inetd:

```text
# inetadm -M tcp_wrappers=TRUE
```

To protect only specific inetd services, use the command:

```text
# inetadm -m [FMRI] tcp_wrappers=TRUE
```

where [FMRI] is the service to protect.
To enable TCP Wrappers for the RPC port mapping service, use the commands:

```text
# svccfg -s rpc/bind setprop config/enable_tcpwrappers=true
# svcadm refresh rpc/bind
```

To protect UDP and RPC-based services that are spawned from inetd, consider
implementing a host-based firewall. Oracle Solaris PF firewall (a.k.a. PF) has replaced
Solaris IP Filter (IPF) in Solaris 11.4. See firewall(5) for more information.

## 2.2 Disable Local-only Graphical Login Environment (Automated)

Level: L1

To disable this service, run the following command:

```text
# svcadm disable svc:/application/graphical-login/gdm:default
```

## 2.3 Configure sendmail Service for Local-Only Mode (Automated)

Level: L1

Run the following to set sendmail to listen only local interfaces:

```text
# svccfg -v -s svc:/network/smtp:sendmail setprop config/local_only=true
# svcadm refresh sendmail
# svcadm restart sendmail
```

## 2.4 Disable RPC Encryption Key (Automated)

Level: L1

To disable this service, run the following command:

```text
# svcadm disable svc:/network/rpc/keyserv
```

## 2.5 Disable Generic Security Services (GSS) (Automated)

Level: L1

To disable this service, run the following command:

```text
# svcadm disable svc:/network/rpc/gss
```

## 2.6 Disable Apache Service (Automated)

Level: L1

To disable this service, run the following command:

```text
# svcadm disable svc:/network/http:apache24
```

## 2.7 Disable Kerberos TGT Expiration Warning (Automated)

Level: L1

To disable this service, run the following command:

```text
# svcadm disable svc:/network/security/ktkt_warn
```

## 2.8 Disable NIS Client Services (Automated)

Level: L1

To disable this service, run the following commands:

```text
# svcadm disable svc:/network/nis/client
```

Check to see if LDAP Client is in use:

```text
# svcs -a | grep ldap | awk -F" " '{if ($1 ~ /disabled/ && $3 ~ /client/) print "LDAP Client is disabled - svc:/network/nfs/domain can be disabled.";}'
```

If LDAP is not in use also disable nis/domain:

```text
# svcadm disable svc:/network/nis/domain
```

## 2.9 Disable NIS Server Services (Automated)

Level: L1

To disable this service, run the following commands:

```text
# svcadm disable svc:/network/nis/server
```

Check to see if LDAP Client is in use:

```text
# svcs -a | grep ldap | awk -F" " '{if ($1 ~ /disabled/ && $3 ~ /client/) print "LDAP Client is disabled - svc:/network/nfs/domain can be disabled.";}'
```

If LDAP is not in use also disable nis/domain:

```text
# svcadm disable svc:/network/nis/domain
```

## 2.10 Disable Removable Volume Manager (Automated)

Level: L1

To disable this service, run the following commands:

```text
# svcadm disable svc:/system/filesystem/rmvolmgr
# svcadm disable svc:/network/rpc/smserver
```

## 2.11 Disable automount Service (Automated)

Level: L1

To disable this service, run the following command:

```text
# svcadm disable svc:/system/filesystem/autofs
```

## 2.12 Disable Telnet Service (Automated)

Level: L1

To disable this service, run the following command:

```text
# svcadm disable svc:/network/telnet
```

## 3.1 Disable Response to Broadcast ICMPv4 Echo Request (Automated)

Level: L1

To enforce this setting, run the following command:

```text
# ipadm set-prop -p _respond_to_echo_broadcast=0 ip
```

## 3.2 Disable Response to ICMP Broadcast Netmask Requests (Automated)

Level: L1

To enforce this setting, run the following command:

```text
# ipadm set-prop -p _respond_to_address_mask_broadcast=0 ip
```

## 3.3 Enable Strong TCP Sequence Number Generation (Automated)

Level: L1

Run the following commands to set the TCP_STRONG_ISS parameter to use RFC 1948
sequence number generation in the /etc/default/inetinit file:

```text
# cd /etc/default
# awk '/TCP_STRONG_ISS=/ { $1 = "TCP_STRONG_ISS=2" }; { print }' inetinit > inetinit.CIS
# mv inetinit.CIS inetinit
```

To set the TCP_STRONG_ISS parameter on a running system, run the following command:

```text
# ipadm set-prop -p _strong_iss=2 tcp
```

## 3.4 Disable Response to ICMP Broadcast Timestamp Requests (Automated)

Level: L1

To enforce this setting, run the following command:

```text
# ipadm set-prop -p _respond_to_timestamp_broadcast=0 ip
```

## 3.5 Disable Source Packet Forwarding (Automated)

Level: L1

To enforce this setting for IPv4 packets, run the following command:

```text
# ipadm set-prop -p _forward_src_routed=0 ipv4
```

To enforce this setting for IPv6 packets, run the following command:

```text
# ipadm set-prop -p _forward_src_routed=0 ipv6
```

## 3.6 Disable Directed Broadcast Packet Forwarding (Automated)

Level: L1

To enforce this setting, run the following command:

```text
# ipadm set-prop -p _forward_directed_broadcasts=0 ip
```

## 3.7 Enable Stack Protection (Automated)

Level: L1

To enable stack protection and block stack-smashing attacks, run the following:

```text
# sxadm delcust nxheap
# sxadm delcust nxstack
```

## 3.8 Restrict Core Dumps to Protected Directory (Automated)

Level: L1

To implement the recommendation, run the following commands:

```text
# chmod 700 /var/share/cores
# coreadm -g /var/share/cores/core_%n_%f_%u_%g_%t_%p \
        -e log -e global -e global-setid \
        -d process -d proc-setid
```

If the local site chooses, dumping of core files can be completely disabled with the
following command:

```text
# coreadm -d global -d global-setid -d process -d proc-setid
```

## 3.9 Disable Response to ICMP Timestamp Requests (Automated)

Level: L1

To enforce this setting, run the following command:

```text
# ipadm set-prop -p _respond_to_timestamp=0 ip
```

## 3.10 Disable Response to Multicast Echo Request (Automated)

Level: L1

To enforce this setting for IPv4 packets, run the following command:

```text
# ipadm set-prop -p _respond_to_echo_multicast=0 ipv4
```

To enforce this setting for IPv6 packets, run the following command:

```text
# ipadm set-prop -p _respond_to_echo_multicast=0 ipv6
```

## 3.11 Ignore ICMP Redirect Messages (Automated)

Level: L1

To enforce this setting for IPv4 packets, run the following command:

```text
# ipadm set-prop -p _ignore_redirect=1 ipv4
```

To enforce this setting for IPv6 packets, run the following command:

```text
# ipadm set-prop -p _ignore_redirect=1 ipv6
```

## 3.12 Set Strict Multihoming (Automated)

Level: L1

To enforce this setting for IPv4 packets, run the following command:

```text
# ipadm set-prop -p _strict_dst_multihoming=1 ipv4
```

To enforce this setting for IPv6 packets, run the following command:

```text
# ipadm set-prop -p _strict_dst_multihoming=1 ipv6
```

## 3.13 Disable ICMP Redirect Messages (Automated)

Level: L1

To enforce this setting for IPv4 packets, run the following command:

```text
# ipadm set-prop -p send_redirects=off ipv4
```

To enforce this setting for IPv6 packets, run the following command:

```text
# ipadm set-prop -p send_redirects=off ipv6
```

## 3.14 Disable TCP Reverse IP Source Routing (Automated)

Level: L1

To enforce this setting, run the following command:

```text
# ipadm set-prop -p _rev_src_routes=0 tcp
```

## 3.15 Set Maximum Number of Half-open TCP Connections (Automated)

Level: L1

To enforce this setting, run the following command:

```text
# ipadm set-prop -p _conn_req_max_q0=4096 tcp
```

## 3.16 Set Maximum Number of Incoming Connections (Automated)

Level: L1

To enforce this setting, run the following command:

```text
# ipadm set-prop -p _conn_req_max_q=1024 tcp
```

## 3.17 Disable Network Routing (Automated)

Level: L1

To enforce this setting and disable IPv4 routing, run the following command:

```text
# routeadm -d ipv4-forwarding -d ipv4-routing
```

To enforce this setting and disable IPv6 routing, run the following command:

```text
# routeadm -d ipv6-forwarding -d ipv6-routing
```

To apply these changes to the running system, run the following command:

```text
# routeadm -u
```

## 4.1 Create CIS Audit Class (Automated)

Level: L1

To create the CIS audit class, edit the /etc/security/audit_class file and add the
following entry before the last line of the file:

```text
0x0100000000000000:cis:CIS Solaris Benchmark
```

## 4.2 Enable Auditing of Incoming Network Connections (Automated)

Level: L1

To enforce this setting, run the following commands to modify the
/etc/security/audit_event file and add the cis audit class to the following audit
events:

```text
# cp /etc/security/audit_event /etc/security/audit_event.orig
# awk 'BEGIN{FS=":"; OFS=":"} {if ($2 ~ /AUE_ACCEPT|AUE_CONNECT|AUE_SOCKACCEPT|AUE_SOCKCONNECT|AUE_inetd_connect/) $4=$4",cis";} {print} ' /etc/security/audit_event > /etc/security/audit_event.out
# cp /etc/security/audit_event.out /etc/security/audit_event
```

## 4.3 Enable Auditing of File Metadata Modification Events (Automated)

Level: L1

To enforce this setting, run the following commands to modify the
/etc/security/audit_event file and add the cis audit class to the following audit
events:

```text
# awk 'BEGIN{FS=":"; OFS=":"} {if ($2 ~ /AUE_CHMOD|AUE_CHOWN|AUE_FCHOWN|AUE_FCHMOD|AUE_LCHOWN|AUE_ACLSET|AUE_FACLSET/) $4=$4",cis";} {print} ' /etc/security/audit_event > /etc/security/audit_event.CIS
# cp /etc/security/audit_event.CIS /etc/security/audit_event
```

## 4.4 Enable Auditing of Process and Privilege Events (Automated)

Level: L1

To enforce this setting, run the following commands to modify the
/etc/security/audit_event file and add the cis audit class to the following audit
events:

```text
# awk 'BEGIN{FS=":"; OFS=":"} {if ($2 ~ /AUE_CHROOT|AUE_SETREUID|AUE_SETREGID|AUE_FCHROOT|AUE_PFEXEC|AUE_SETUID|AUE_NICE|AUE_SETGID|AUE_PRIOCNTLSYS|AUE_SETEGID|AUE_SETEUID|AUE_SETPPRIV|AUE_SETSID|AUE_SETPGID/) $4=$4",cis";} {print} ' /etc/security/audit_event > /etc/security/audit_event.CIS
# cp /etc/security/audit_event.CIS /etc/security/audit_event
```

## 4.5 Configure Solaris Auditing (Automated)

Level: L1

To enforce this setting, run the following commands:

```text
# auditconfig -conf
# auditconfig -setflags lo,ad,ft,ex,cis
# auditconfig -setnaflags lo
# auditconfig -setpolicy cnt,argv,zonename
# auditconfig -setplugin audit_binfile active p_minfree=1
# audit -s
# rolemod -K audit_flags=lo,ad,ft,ex,cis:no root
# EDITOR=ed crontab -e root << END_CRON
$
a
0 0 * * * /usr/sbin/audit -n
.
w
q
END_CRON
# chown root:root /var/share/audit
# chmod 750 /var/share/audit
```

## 5.1 Set Sticky Bit on World Writable Directories (Manual)

Level: L1

To set the sticky bit on a directory, run the following command:

```text
# chmod +t [directory name]
```

## 6.1 Disable login: Services on Serial Ports (Automated)

Level: L1

Perform the following to implement the recommended state:

```text
# svcadm disable svc:/system/console-login:terma
# svcadm disable svc:/system/console-login:termb
```

## 6.2 Set EEPROM Security Mode and Log Failed Access (SPARC) (Manual)

Level: L1

Perform the following to implement the recommended state:

```text
# eeprom security-mode=command
# eeprom security-#badlogins=0
```

After entering the last command above, the administrator will be prompted for a
password. This password will be required to authorize any future command issued at
boot-level on the system (the ok or \> prompt) except for the normal multi-user boot
command (i.e., the system will be able to reboot unattended).
Write down the password and store it in a sealed envelope in a secure location (note
that locked desk drawers are typically not secure). If the password is lost or forgotten,
simply log into the system and run the following command:

```text
# eeprom security-mode=none
```

This will erase the forgotten password. If the password is lost or forgotten and this
action cannot be completed, then the EEPROM must be replaced to gain access to the
system.
To set a new password, run the following command:

```text
# eeprom security-mode=command
```

## 6.3 Restrict at/cron to Authorized Users (Automated)

Level: L1

Perform the following to implement the recommended state:

```text
# mv /etc/cron.deny /etc/cron.deny.cis
# mv /etc/at.deny /etc/at.deny.cis
# echo root > /etc/cron.allow
# cp /dev/null at.allow
# chown root:root cron.allow at.allow
# chmod 400 cron.allow at.allow
```

Note that the root/superuser is always allowed to use the at command and is not
required to be specifically listed in at.allow.

## 6.4 Set Default Screen Lock for GNOME Users (Automated)

Level: L1

Perform the following to implement the recommended state:

```text
# cd /usr/share/X11/app-defaults
# cp XScreenSaver XScreenSaver.orig
# awk '/^\*timeout:/ { $2 = "0:10:00" } /^\*lockTimeout:/ { $2 = "0:00:00" } /^\*lock:/ { $2 = "True" } { print }' xScreenSaver > xScreenSaver.CIS
# mv xScreenSaver.CIS xScreenSaver
```

## 6.5 Remove Autologin Capabilities from the GNOME desktop (Automated)

Level: L1

Comment out or remove all lines from /etc/pam.d/gdm-autologin:

```text
# cp /etc/pam.d/gdm-autologin /etc/pam.d/gdm-autologin.orig
# awk '{ if ( $1 ~ /auth/ || $1 ~ /account/) $1 = "#"$1 } { print };' /etc/pam.d/gdm-autologin > /etc/pam.d/gdm-autologin.CIS
# cp /etc/pam.d/gdm-autologin.CIS /etc/pam.d/gdm-autologin
```

## 6.6 Set Delay between Failed Login Attempts to 4 (Automated)

Level: L1

Perform the following to implement the recommended state:

```text
# cd /etc/default
# cp login login.orig
# awk '/SLEEPTIME=/ { $1 = "SLEEPTIME=4" } { print }' login > login.CIS
# mv login.CIS login
```

## 6.7 Disable Rhost-based Authentication for SSH (Automated)

Level: L1

Perform the following to implement the recommended state:

```text
# awk '/^IgnoreRhosts/ { $2 = "yes" } { print }' /etc/ssh/sshd_config > /etc/ssh/sshd_config.CIS
# mv /etc/ssh/sshd_config.CIS /etc/ssh/sshd_config
# svcadm restart svc:/network/ssh
```

This action will only set the IgnoreRhosts line if it already exists in the file to ensure that
it is set to the proper value. If the IgnoreRhosts line does not exist in the file, the default
setting of Yes is automatically used, so no additional changes are needed.

## 6.8 Restrict FTP Use (Automated)

Level: L1

Perform the following to implement the recommended state:

```text
# cd /etc/ftpd
# cp ftpusers ftpusers.orig
# for user in `logins -s | awk '{ print $1 }'` aiuser noaccess nobody nobody4; do
$(echo $user >> ftpusers)
done
# sort -u ftpusers > ftpusers.CIS
# mv ftpusers.CIS ftpusers
```

If your site policy states that users have to be authorized to use FTP, consider placing
all users in the /etc/ftpd/ftpusers file and then explicitly removing those who are
permitted to use the service. To accomplish this, use the command:

```text
# getent passwd | cut -f1 -d":" > /etc/ftpd/ftpusers
```

This prohibits any user on the system from using ftp unless they are explicitly removed
from the file. Note that this file will need to be updated as users are added to or
removed from the system.

## 6.9 Disable root login for SSH (Automated)

Level: L1

Perform the following to implement the recommended state:

```text
# awk '/^PermitRootLogin/ { $2 = "no" } { print }' /etc/ssh/sshd_config > /etc/ssh/sshd_config.CIS
# mv /etc/ssh/sshd_config.CIS /etc/ssh/sshd_config
# svcadm restart svc:/network/ssh
```

## 6.10 Disable Host-based Authentication for Login-based Services (Automated)

Level: L1

Edit /etc/pam.conf and any /etc/pam.d/* results from audit procedure and comment
out or remove any pam_rhosts_auth lines:

```text
#rlogin auth sufficient pam_rhosts_auth.so.1
#rsh auth sufficient pam_rhosts_auth.so.1
```

## 6.11 Blocking Authentication Using Empty/Null Passwords for SSH (Automated)

Level: L1

Perform the following to implement the recommended state:

```text
# awk '/^.PermitEmptyPasswords/ { $1 = “PermitEmptyPasswords” ; $2 = "no" } { print }' /etc/ssh/sshd_config > /etc/ssh/sshd_config.CIS
# mv /etc/ssh/sshd_config.CIS /etc/ssh/sshd_config
# svcadm restart svc:/network/ssh
```

## 6.12 Limit Consecutive Login Attempts for SSH (Automated)

Level: L1

Perform the following to implement the recommended state:

```text
# awk '/MaxAuthTries/ { $1 = "MaxAuthTries"; $2 = "6" } { print }' /etc/ssh/sshd_config > /etc/ssh/sshd_config.CIS
# mv /etc/ssh/sshd_config.CIS /etc/ssh/sshd_config
# svcadm restart svc:/network/ssh
```

## 6.13 Disable X11 Forwarding for SSH (Automated)

Level: L1

Perform the following to implement the recommended state:

```text
# cp /etc/ssh/sshd_config /etc/ssh/sshd_config.orig
# awk '/^X11Forwarding / { $2 = "no" } { print }' /etc/ssh/sshd_config > /etc/ssh/sshd_config.CIS
# mv /etc/ssh/sshd_config.CIS /etc/ssh/sshd_config
# svcadm restart svc:/network/ssh
```

## 6.14 Disable "nobody" Access for RPC Encryption Key Storage Service (Automated)

Level: L1

Perform the following to implement the recommended state:

```text
# cd /etc/default
# cp keyserv keyserv.orig
# awk '/ENABLE_NOBODY_KEYS=/ { $1 = "ENABLE_NOBODY_KEYS=NO" } { print }' keyserv > keyserv.CIS
# mv keyserv.CIS keyserv
```

## 6.15 Secure the GRUB Menu (Intel) (Automated)

Level: L1

Run the following command to generate your password hash:

```text
# /usr/lib/grub2/bios/bin/grub-mkpasswd-pbkdf2
Enter password:
Reenter password:
PBKDF2 hash of your password is <em><password_hash></em>
```

Create the file /usr/lib/grub2/bios/etc/grub.d/01\_password:

```text
#!/bin/sh
/usr/bin/cat > /rpool/boot/grub/password.cfg<<EOF
#
# GRUB password
#
set superusers="root"
password_pbkdf2 root <em><password_hash></em>
EOF
/usr/bin/chmod 600 /rpool/boot/grub/password.cfg
/usr/bin/echo 'source /@/boot/grub/password.cfg'
```

Run the following to finalize the password configuration and set menu timeout:

```text
# /usr/bin/chmod 700 /usr/lib/grub2/bios/etc/grub.d/01_password
# /usr/sbin/bootadm set-menu timeout=30
```

Changes will take effect on the next reboot.

## 6.16 Restrict root Login to System Console (Automated)

Level: L1

Perform the following to implement the recommended state:

```text
# cd /etc/default
# awk '/CONSOLE=/ { print "CONSOLE=/dev/console"; next }; { print }' login > login.CIS
# mv login.CIS login
```

## 6.17 Set Retry Limit for Account Lockout (Automated)

Level: L1

Perform the following to implement the recommended state:

```text
# cd /etc/default
# awk '/RETRIES=/ { $1 = "RETRIES=3" } { print }' login >login.CIS
# mv login.CIS login
# cd /etc/security
# awk '/LOCK_AFTER_RETRIES=/ { $1 = "LOCK_AFTER_RETRIES=YES" } { print }' policy.conf > policy.conf.CIS
# mv policy.conf.CIS policy.conf
# svcadm restart svc:/system/name-service/cache
```

Be careful when enabling these settings as they can create a denial-of-service situation
for legitimate users and applications. Account lockout can be disabled for specific users
via the usermod command. For example, the following command disables account lock
specifically for the oracle account:

```text
# usermod -K lock_after_retries=no oracle
```

Note: The root role is configured in this manner by default to prevent accidental lock
out.

## 7.1 Set Password Expiration Parameters on Active Accounts (Automated)

Level: L1

Perform the following to implement the recommended state:

```text
# logins -ox | awk -F: '($1 == "root" || $8 == "LK" || $8 == "NL") { next } ; { cmd = "passwd" } ; ($11 < 91) { cmd = cmd " -x 91" } ($10 < 7) { cmd = cmd " -n 7" } ($12 < 28) { cmd = cmd " -w 28" } (cmd != "passwd") { print cmd " " $1 }' > /etc/CISupd_accounts
# /sbin/sh /etc/CISupd_accounts
# rm -f /etc/CISupd_accounts
# cd /etc/default
# cp passwd passwd.orig
# grep -v WEEKS passwd > passwd.CIS
# cat <<EODefaults >> passwd.CIS
MAXWEEKS=13
MINWEEKS=1
WARNWEEKS=1
EODefaults
# mv passwd.CIS passwd
```

## 7.2 Set Strong Password Creation Policies (Automated)

Level: L1

Perform the following to implement the recommended state:

```text
# cd /etc/default
# awk '/PASSLENGTH=/ { $1 = "PASSLENGTH=14" };
/NAMECHECK=/ { $1 = "NAMECHECK=YES" };
/HISTORY=/ { $1 = "HISTORY=10" };
/MINDIFF=/ { $1 = "MINDIFF=3" };
/MINUPPER=/ { $1 = "MINUPPER=1" };
/MINLOWER=/ { $1 = "MINLOWER=1" };
/MINSPECIAL=/ { $1 = "MINSPECIAL=1" };
/MINDIGIT=/ { $1 = "MINDIGIT=1" };
/MAXREPEATS=/ { $1 = "MAXREPEATS=1" };
/WHITESPACE=/ { $1 = "WHITESPACE=YES" };
/DICTIONDBDIR=/ { $1 = "DICTIONDBDIR=/var/passwd" };
/DICTIONLIST=/ { $1 = "DICTIONLIST=/usr/share/lib/dict/words" };
{ print }' passwd > passwd.CIS
# mv passwd.CIS passwd
```

## 7.3 Set Default umask for users (Automated)

Level: L1

Perform the following to implement the recommended state:

```text
# cd /etc/default
# awk '/#UMASK=/ { $1 = "UMASK=027" } { print }' login > login.CIS
# mv login.CIS login
```

## 7.4 Set Default File Creation Mask for FTP Users (Automated)

Level: L1

Perform the following to implement the recommended state:

```text
# cd /etc
# if [ "`grep '^Umask' proftpd.conf`" ]; then
     awk '/^Umask/ { $2 = "027" } { print }' proftpd.conf > proftpd.conf.CIS
     mv proftpd.conf.CIS proftpd.conf
  else
     echo "Umask 027" >> proftpd.conf
  fi
```

## 7.5 Set "mesg n" as Default for All Users (Automated)

Level: L1

Perform the following to implement the recommended state:

```text
# cd /etc
# for file in profile .login ; do
     if [ "`grep mesg $file`" ]; then
        awk '$1 == "mesg" { $2 = "n" } { print }' $file > $file.CIS
        mv $file.CIS $file
     else
        echo mesg n >> $file
     fi
   done
```

## 7.6 Lock Inactive User Accounts (Automated)

Level: L1

Perform the following to implement the recommended state:

```text
# useradd -D -f 35
```

To set this policy on a user account, use the command(s):

```text
# usermod -f 35 [name]
```

To set this policy on a role account, use the command(s):

```text
# rolemod -f 35 [name]
```

## 8.1 Create Warnings for Standard Login Services (Automated)

Level: L1

Perform the following to implement the recommended state:

```text
# echo "Authorized users only. All activity may be monitored and reported." > /etc/motd
# echo "Authorized users only. All activity may be monitored and reported." > /etc/issue
# chown root:root /etc/issue
# chmod 644 /etc/issue
```

## 8.2 Enable a Warning Banner for the FTP service (Automated)

Level: L1

Perform the following to implement the recommended state:

```text
# echo "DisplayConnect /etc/issue" >> /etc/proftpd.conf
# svcadm restart ftp
```

## 8.3 Enable a Warning Banner for the SSH Service (Automated)

Level: L1

Perform the following to implement the recommended state:

```text
# awk '/^#Banner/ { $1 = "Banner" } { print }' /etc/ssh/sshd_config > /etc/ssh/sshd_config.CIS
# mv /etc/ssh/sshd_config.CIS /etc/ssh/sshd_config
# svcadm restart svc:/network/ssh
```

## 8.4 Enable a Warning Banner for the GNOME Service (Automated)

Level: L1

Perform the following to implement the recommended state:
Edit the /etc/gdm/Init/Default file to add the following content before the last line of
the file.

```text
/usr/bin/zenity --text-info --width=800 --height=300 --title="Security Message" --filename=/etc/issue
```

## 8.5 Check that the Banner Setting for telnet is Null (Automated)

Level: L1

Perform the following to implement the recommended state:

```text
# cd /etc/default
# awk '/^BANNER=/ { $1 = "BANNER=" }; { print }' telnetd > telnetd.CIS
# mv telnetd.CIS telnetd
```

## 9.1 Check for Remote Consoles (Automated)

Level: L1

Perform the following to implement the recommended state:

```text
# /usr/sbin/consadm [-d device...]
```

## 9.2 Check for Duplicate User Names (Automated)

Level: L1

Correct or justify any items discovered in the Audit step. Determine if there are any
duplicate user names, and work with their respective owners to determine the best
course of action in accordance with site policy.

## 9.3 Check That Defined Home Directories Exist (Automated)

Level: L1

Correct or justify any items discovered in the Audit step. Determine if there exists any
users whose home directories do not exist, and work with those users to determine the
best course of action in accordance with site policy.

## 9.4 Verify System Account Default Passwords (Automated)

Level: L1

To lock a single account, use the command:

```text
# passwd -d [username]
# passwd -l <em>[username]
```

To configure a single account to be non-login, use the command:

```text
# passwd -d [username]
# passwd -N <em>[username]
```

## 9.5 Verify System File Permissions (Manual)

Level: L1

Correct or justify any items discovered in the Audit step. Perform the following to set
correct any identified package errors:

```text
# pkg fix
```

Exercise caution in running this command as it may reverse modifications implemented
previously including some of those recommended by this document. Rather than use
this command broadly, it is recommended that it be used more tactically to correct
specific package problems when possible.

## 9.6 Ensure Password Fields are Not Empty (Automated)

Level: L1

Use the passwd -l command to lock accounts that are not permitted to execute
commands . Use the passwd -N command to set accounts to be non-login.

## 9.7 Verify No UID 0 Accounts Exist Other than root (Automated)

Level: L1

Disable or delete any other 0 UID entries that are displayed; there should be only one
root account. Finer granularity access control for administrative access can be obtained
by using the Solaris Role-Based Access Control (RBAC) mechanism. RBAC
configurations should be monitored via user_attr(4) to make sure that privileges are
managed appropriately.

## 9.8 Ensure root PATH Integrity (Automated)

Level: L1

Correct or justify any items discovered in the Audit step.

## 9.9 Check Permissions on User Home Directories (Automated)

Level: L1

Correct or justify any items discovered in the Audit step. Determine if any user directory
permissions are world-readable, writable, or executable, and work with those users to
determine the best course of action in accordance with site policy.

## 9.10 Check Permissions on User "." (Hidden) Files (Automated)

Level: L1

Correct or justify any items discovered in the Audit step. Determine if any user hidden
files are world-readable or writable, and work with those users to determine the best
course of action in accordance with site policy.

## 9.11 Check Permissions on User .netrc Files (Automated)

Level: L1

Correct or justify any items discovered in the Audit step. Determine if any user .netrc
files are group- or world-readable or writable, and work with those users to determine
the best course of action in accordance with site policy.

## 9.12 Check for Presence of User .rhosts Files (Automated)

Level: L1

Correct or justify any items discovered in the Audit step. Determine if any user .rhosts
files are present in user directories and work with those users to determine the best
course of action in accordance with site policy.

## 9.13 Check Groups in passwd (Automated)

Level: L1

Correct or justify any items discovered in the Audit step. Determine if any groups are in
passwd but not in group, and work with those users or group owners to determine the
best course of action in accordance with site policy.

## 9.14 Check That Users Are Assigned Home Directories (Automated)

Level: L1

Correct or justify any items discovered in the Audit step. Determine if there exists any
users who are in passwd but do not have a home directory, and work with those users to
determine the best course of action in accordance with site policy.

## 9.15 Check User Home Directory Ownership (Automated)

Level: L1

Correct or justify any items discovered in the Audit step. Determine if there exists any
users whose home directory is not properly owned, and work with those users to
determine the best course of action in accordance with site policy.

## 9.16 Check for Duplicate UIDs (Automated)

Level: L1

Correct or justify any items discovered in the Audit step. Determine if there exists any
users who share a common UID, and work with those users to determine the best
course of action in accordance with site policy.

## 9.17 Check for Duplicate GIDs (Automated)

Level: L1

Correct or justify any items discovered in the Audit step. Determine if there exists any
duplicate group identifiers, and work with each respective group owner to remediate this
issue and ensure that the group ownership of their files are set to an appropriate value.

## 9.18 Check for Duplicate Group Names (Automated)

Level: L1

Correct or justify any items discovered in the Audit step. Determine if there are any
duplicate group names, and work with their respective owners to determine the best
course of action in accordance with site policy.

## 9.19 Check for Presence of User .netrc Files (Automated)

Level: L1

Correct or justify any items discovered in the Audit step. Determine if any .netrc files
exist, and work with the owner to determine the best course of action in accordance with
site policy.

## 9.20 Check for Presence of User .forward Files (Automated)

Level: L1

Correct or justify any items discovered in the Audit step. Determine if any .forward files
exist, and work with the owner to determine the best course of action in accordance with
site policy.

## 9.21 Find World Writable Files (Manual)

Level: L1

Correct or justify any items discovered in the Audit step. Determine the existence of any
"write access" given for the "other" category (chmod o-w \<filename\>), and work with the
owner to determine the best course of action in accordance with site policy.

## 9.22 Find SUID/SGID System Executables (Manual)

Level: L1

Correct or justify any items discovered in the Audit step. Determine the existence of any
set-UID programs that do not belong on the system, and work with the owner (or system
administrator) to determine the best course of action in accordance with site policy.
Digital signatures on the Solaris Set-UID binaries can be verified with the elfsign utility,
such as this example:

```text
# elfsign verify -e /usr/bin/su
elfsign: verification of /usr/bin/su passed.
```

## 9.23 Find Un-owned Files and Directories (Automated)

Level: L1

Correct or justify any items discovered in the Audit step. Determine the existence of any
files that are not attributed to current users or groups on the system, and determine the
best course of action in accordance with site policy. Note that the Solaris OS is shipped
with all files appropriately owned.

## 9.24 Find Files and Directories with Extended Attributes (Automated)

Level: L1

Correct or justify any items discovered in the Audit step. Determine the existence of any
files having extended file attributes, and determine the best course of action in
accordance with site policy. Note that the Solaris OS does not ship with files that have
extended attributes.

## 10.1 SN.1 Restrict access to suspend feature (Manual)

Level: L2

Perform the following to implement the recommended state:

```text
# poweradm set suspend-enable=false
# poweradm update
```

## 10.2 SN.2 Remove Support for Internet Services (inetd) (Manual)

Level: L2

Perform the following to implement the recommended state:

```text
# svcadm disable svc:/network/inetd
```
