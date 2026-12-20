# Remediation steps - CIS Oracle Solaris 11 Benchmark v1.1.0 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Use the Latest Package Updates (Not Scored)

Level: L1

Run the following command to refresh the package catalog, download and apply any
available updates:

```text
# pkg update
```

2 Disable Unnecessary Services
While using the most up to date software packages will help to correct any known
vulnerabilities, one of the best ways to protect the system against as yet unreported
vulnerabilities is to disable services that are not required for that particular system's
intended operation or management. This helps to prevent the exploitation of
vulnerabilities that may be discovered at a later date. The actions in this section of the
document provide guidance on what services can be safely disabled and under which
circumstances.
The Solaris 11 OS has implemented a "Secure by Default" (SBD) posture whereby many
services that were once automatically enabled are now either disabled or configured to
listen only for connections originating from the system itself. This default software
configuration greatly simplifies many of the security hardening steps typically undertaken
in previous versions of the operating system. As a result, this section will build upon this
default configuration and focus specifically on those services that are enabled (local-only or
otherwise) that organizations may want to disable.
As noted above, several services are not disabled, but rather are placed into a "local only" mode
where they will accept connections originating only from the local system itself. This was done
to strike a balance between security and out-of-the-box usability. If these services are not
required, it is recommended that they be disabled to guard against potential future vulnerabilities
that can be exploited by users and/or services that are operating locally on the system.

## 2.1 Disable Local-only Graphical Login Environment (Scored)

Level: L1

To disable this service, run the following command:

```text
# svcadm disable svc:/application/graphical-login/gdm:default
```

## 2.2 Configure sendmail Service for Local-Only Mode (Scored)

Level: L1

Run the following to set sendmail to listen only local interfaces:

```text
# svccfg -v -s svc:/network/smtp:sendmail setprop config/local_only=false
# svcadm refresh sendmail
# svcadm restart sendmail
```

## 2.3 Disable RPC Encryption Key (Scored)

Level: L1

To disable this service, run the following command:

```text
# svcadm disable svc:/network/rpc/keyserv
```

## 2.4 Disable NIS Server Services (Scored)

Level: L1

To disable this service, run the following commands:

```text
# svcadm disable svc:/network/nis/server
# svcadm disable svc:/network/nis/domain
```

## 2.5 Disable NIS Client Services (Scored)

Level: L1

To disable this service, run the following commands:

```text
# svcadm disable svc:/network/nis/client
# svcadm disable svc:/network/nis/domain
```

## 2.6 Disable Kerberos TGT Expiration Warning (Scored)

Level: L1

To disable this service, run the following command:

```text
# svcadm disable svc:/network/security/ktkt_warn
```

## 2.7 Disable Generic Security Services (GSS) (Scored)

Level: L1

To disable this service, run the following command:

```text
# svcadm disable svc:/network/rpc/gss
```

## 2.8 Disable Removable Volume Manager (Scored)

Level: L1

To disable this service, run the following commands:

```text
# svcadm disable svc:/system/filesystem/rmvolmgr
# svcadm disable svc:/network/rpc/smserver
```

## 2.9 Disable automount Service (Scored)

Level: L1

To disable this service, run the following command:

```text
# svcadm disable svc:/system/filesystem/autofs
```

## 2.10 Disable Apache Service (Scored)

Level: L1

To disable this service, run the following command:

```text
# svcadm disable svc:/network/http:apache22
```

## 2.11 Disable Local-only RPC Port Mapping Service (Scored)

Level: L1

To disable this service, run the following command:

```text
# svcadm disable svc:/network/rpc/bind
```

If the goal is to restrict access to this service, but not disable it completely, consider using a
host-based firewall such as ipfilter(5) to control what hosts are allowed to access this
service. Alternatively, TCP Wrappers support, which controls host access and connection
auditing, can be enabled. TCP Wrappers is discussed in the next section.

## 2.12 Configure TCP Wrappers (Not Scored)

Level: L1

To enable TCP Wrappers, run the following commands:
1. Create and customize your policy in /etc/hosts.allow:

```text
# echo "ALL: <net>/<mask>, <net/<mask>, …" > /etc/hosts.allow
```

where each \<net\>/\<mask\> combination (for example, the Class C address block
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

To enable TCP Wrappers for the RPC port mapping service, use the commands:

```text
# svccfg -s rpc/bind setprop config/enable_tcpwrappers=true
# svcadm refresh rpc/bind
```

The versions of SSH and sendmail that ship with Solaris 11 will automatically use
TCP Wrappers to filter access if a hosts.allow or hosts.deny file exists. To protect
UDP and RPC-based services that are spawned from inetd, consider implementing a
host-based firewall such as Solaris IP Filter. See ipfilter(5) for more information.

## 2.13 Disable Telnet Service (Scored)

Level: L1

Disable telnet server if enabled:

```text
# svcadm disable svc:/network/telnet
```

3 Kernel Tuning
This section describes additional measures that may be taken to provide protection on the kernel
level.

## 3.1 Restrict Core Dumps to Protected Directory (Scored)

Level: L1

To implement the recommendation, run the commands:

```text
# chmod 700 /var/cores
# coreadm -g /var/cores/core_%n_%f_%u_%g_%t_%p \
        -e log -e global -e global-setid \
        -d process -d proc-setid
```

If the local site chooses, dumping of core files can be completely disabled with the following
command:

```text
# coreadm -d global -d global-setid -d process -d proc-setid
```

## 3.2 Enable Stack Protection (Scored)

Level: L1

To enable stack protection and block stack-smashing attacks, run the following to edit the
/etc/system file:

```text
# if [ ! "`grep noexec_user_stack= /etc/system`" ]; then
    cat <<END_CFG >>/etc/system
set noexec_user_stack=1
set noexec_user_stack_log=1
END_CFG
fi
```

## 3.3 Enable Strong TCP Sequence Number Generation (Scored)

Level: L1

Run the following commands to set the TCP_STRONG_ISS parameter to use RFC 1948
sequence number generation in the /etc/default/inetinit file:

```text
# cd /etc/default
# awk '/TCP_STRONG_ISS=/ { $1 = "TCP_STRONG_ISS=2" }; \
 { print }' inetinit > inetinit.CIS
# mv inetinit.CIS inetinit
```

To set the TCP_STRONG_ISS parameter on a running system, use the command:

```text
# ipadm set-prop -p _strong_iss=2 tcp
```

## 3.4 Disable Source Packet Forwarding (Scored)

Level: L1

To enforce this setting for IPv4 packets, use the command:

```text
# ipadm set-prop -p _forward_src_routed=0 ipv4
```

To enforce this setting for IPv6 packets, use the command:

```text
# ipadm set-prop -p _forward_src_routed=0 ipv6
```

## 3.5 Disable Directed Broadcast Packet Forwarding (Scored)

Level: L1

To enforce this setting, use the command:

```text
# ipadm set-prop -p _forward_directed_broadcasts=0 ip
```

## 3.6 Disable Response to ICMP Timestamp Requests (Scored)

Level: L1

To enforce this setting, use the command:

```text
# ipadm set-prop -p _respond_to_timestamp=0 ip
```

## 3.7 Disable Response to ICMP Broadcast Timestamp Requests (Scored)

Level: L1

To enforce this setting, use the command:

```text
# ipadm set-prop -p _respond_to_timestamp_broadcast=0 ip
```

## 3.8 Disable Response to ICMP Broadcast Netmask Requests (Scored)

Level: L1

To enforce this setting, use the command:

```text
# ipadm set-prop -p _respond_to_address_mask_broadcast=0 ip
```

## 3.9 Disable Response to Broadcast ICMPv4 Echo Request (Scored)

Level: L1

To enforce this setting, use the command:

```text
# ipadm set-prop -p _respond_to_echo_broadcast=0 ip
```

## 3.10 Disable Response to Multicast Echo Request (Scored)

Level: L1

To enforce this setting for IPv4 packets, use the command:

```text
# ipadm set-prop -p _respond_to_echo_multicast=0 ipv4
```

To enforce this setting for IPv6 packets, use the command:

```text
# ipadm set-prop -p _respond_to_echo_multicast=0 ipv6
```

## 3.11 Ignore ICMP Redirect Messages (Scored)

Level: L1

To enforce this setting for IPv4 packets, use the command:

```text
# ipadm set-prop -p _ignore_redirect=1 ipv4
```

To enforce this setting for IPv6 packets, use the command:

```text
# ipadm set-prop -p _ignore_redirect=1 ipv6
```

## 3.12 Set Strict Multihoming (Scored)

Level: L1

To enforce this setting for IPv4 packets, use the command:

```text
# ipadm set-prop -p _strict_dst_multihoming=1 ipv4
```

To enforce this setting for IPv6 packets, use the command:

```text
# ipadm set-prop -p _strict_dst_multihoming=1 ipv6
```

## 3.13 Disable ICMP Redirect Messages (Scored)

Level: L1

To enforce this setting for IPv4 packets, use the command:

```text
# ipadm set-prop -p _send_redirects=0 ipv4
```

To enforce this setting for IPv6 packets, use the command:

```text
# ipadm set-prop -p _send_redirects=0 ipv6
```

## 3.14 Disable TCP Reverse IP Source Routing (Scored)

Level: L1

To enforce this setting, use the command:

```text
# ipadm set-prop -p _rev_src_routes=0 tcp
```

## 3.15 Set Maximum Number of Half-open TCP Connections (Scored)

Level: L1

To enforce this setting, use the command:

```text
# ipadm set-prop -p _conn_req_max_q0=4096 tcp
```

## 3.16 Set Maximum Number of Incoming Connections (Scored)

Level: L1

To enforce this setting, use the command:

```text
# ipadm set-prop -p _conn_req_max_q=1024 tcp
```

## 3.17 Disable Network Routing (Scored)

Level: L1

To enforce this setting and disable IPv4 routing, use the command:

```text
# routeadm -d ipv4-forwarding -d ipv4-routing
```

To enforce this setting and disable IPv6 routing, use the command:

```text
# routeadm -d ipv6-forwarding -d ipv6-routing
```

To apply these changes to the running system, use the command:

```text
# routeadm -u
```

4 Auditing and Logging
With the release of the Solaris 11 OS, the Solaris Audit service is enabled by default. As a
result, recommendations where audit and log information was typically configured and
sent to the system log (syslog) facility have been modified to use the Solaris Audit service
instead. Note that for sites that still require such information to be delivered over syslog,
the Solaris Audit facility can be configured to deliver audit records to that service as well.
Because it is often necessary to correlate log information from many different systems
(particularly after a security incident), it is recommended that the time be synchronized
among systems and devices connected to the local network. The standard Internet protocol
for time synchronization is the Network Time Protocol (NTP), which is supported by most
network-ready devices including Oracle Solaris 11. More information on NTP can be found
at http://www.ntp.org.

## 4.1 Create CIS Audit Class (Scored)

Level: L1

To create the CIS audit class, edit the /etc/security/audit_class file and add the
following entry before the last line of the file:

```text
0x0100000000000000:cis:CIS Solaris Benchmark
```

## 4.2 Enable Auditing of Incoming Network Connections (Scored)

Level: L1

To enforce this setting, edit the /etc/security/audit_event file and add the cis audit
class to the following audit events:

```text
AUE_ACCEPT
AUE_CONNECT
AUE_SOCKACCEPT
AUE_SOCKCONNECT
AUE_inetd_connect
```

## 4.3 Enable Auditing of File Metadata Modification Events (Scored)

Level: L1

To enforce this setting, edit the /etc/security/audit_event file and add the cis audit class to
the following audit events:

```text
AUE_CHMOD
AUE_CHOWN
AUE_FCHOWN
AUE_FCHMOD
AUE_LCHOWN
AUE_ACLSET
AUE_FACLSET
```

## 4.4 Enable Auditing of Process and Privilege Events (Scored)

Level: L1

To enforce this setting, edit the /etc/security/audit_event file and add the cis audit
class to the following audit events:

```text
AUE_CHROOT
AUE_SETREUID
AUE_SETREGID
AUE_FCHROOT
AUE_PFEXEC
AUE_SETUID
AUE_NICE
AUE_SETGID
AUE_PRIOCNTLSYS
AUE_SETEGID
AUE_SETEUID
AUE_SETPPRIV
AUE_SETSID
AUE_SETPGID
```

## 4.5 Configure Solaris Auditing (Scored)

Level: L1

To enforce this setting, use the command:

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
0 * * * * /usr/sbin/audit -n
.
w
q
END_CRON
# chown root:root /var/audit
# chmod 750 /var/audit
```

5 File/Directory Permissions/Access
File and directory permission control is one of the greatest challenges of secure system
administration. This section provides guidance on how to secure system files and
directories and set secure defaults for users. Guidance for monitoring user and system files
on an on-going basis is provided in the System Maintenance section of this document.

## 5.1 Default Service File Creation Mask (Scored)

Level: L1

Perform the following to implement the recommended state:

```text
# svccfg -s svc:/system/environment:init \
 setprop umask/umask = astring: "022"
```

## 5.2 Set Sticky Bit on World Writable Directories (Not Scored)

Level: L1

To set the sticky bit on a directory, run the following command:

```text
# chmod +t [directory name]
```

6 System Access, Authentication, and Authorization
The actions described in this section are just a few measures that can be taken at a system
level to control access to the system and its services. It is strongly advised that
organizations have a process in place to document, authorize, and validate access privileges
and to revoke authorizations when they are no longer required.

## 6.1 Disable login: Services on Serial Ports (Scored)

Level: L1

Perform the following to implement the recommended state:

```text
# svcadm disable svc:/system/console-login:terma
# svcadm disable svc:/system/console-login:termb
```

## 6.2 Disable "nobody" Access for RPC Encryption Key Storage Service (Scored)

Level: L1

Perform the following to implement the recommended state:

```text
# cd /etc/default
# awk '/ENABLE_NOBODY_KEYS=/ \
 { $1 = "ENABLE_NOBODY_KEYS=NO" }
 { print }' keyserv > keyserv.CIS
# mv keyserv.CIS keyserv
```

## 6.3 Disable X11 Forwarding for SSH (Scored)

Level: L1

Perform the following to implement the recommended state:

```text
# awk '/^X11Forwarding / { $2 = "no" } \
 { print }' /etc/ssh/sshd_config > /etc/ssh/sshd_config.CIS
# mv /etc/ssh/sshd_config.CIS /etc/ssh/sshd_config
# svcadm restart svc:/network/ssh
```

## 6.4 Limit Consecutive Login Attempts for SSH (Scored)

Level: L1

Perform the following to implement the recommended state:

```text
# awk '/^MaxAuthTries/ { $2 = "3" } \
 { print }' /etc/ssh/sshd_config > /etc/ssh/sshd_config.CIS
# mv /etc/ssh/sshd_config.CIS /etc/ssh/sshd_config
# svcadm restart svc:/network/ssh
```

## 6.5 Disable Rhost-based Authentication for SSH (Scored)

Level: L1

Perform the following to implement the recommended state:

```text
# awk '/^IgnoreRhosts/ { $2 = "yes" } \
 { print }' /etc/ssh/sshd_config > /etc/ssh/sshd_config.CIS
# mv /etc/ssh/sshd_config.CIS /etc/ssh/sshd_config
# svcadm restart svc:/network/ssh
```

This action will only set the IgnoreRhosts line if it already exists in the file to ensure that it
is set to the proper value. If the IgnoreRhosts line does not exist in the file, the default
setting of Yes is automatically used, so no additional changes are needed.

## 6.6 Disable root login for SSH (Scored)

Level: L1

Perform the following to implement the recommended state:

```text
# awk '/^PermitRootLogin/ { $2 = "no" } \
 { print }' /etc/ssh/sshd_config > /etc/ssh/sshd_config.CIS
# mv /etc/ssh/sshd_config.CIS /etc/ssh/sshd_config
# svcadm restart svc:/network/ssh
```

## 6.7 Blocking Authentication Using Empty/Null Passwords for SSH (Scored)

Level: L1

Perform the following to implement the recommended state:

```text
# awk '/^PermitEmptyPasswords/ { $2 = "no" } \
 { print }' /etc/ssh/sshd_config > /etc/ssh/sshd_config.CIS
# mv /etc/ssh/sshd_config.CIS /etc/ssh/sshd_config
# svcadm restart svc:/network/ssh
```

## 6.8 Disable Host-based Authentication for Login-based Services (Scored)

Level: L1

Perform the following to implement the recommended state:

```text
# cd /etc
# cp pam.conf pam.conf.pre-CIS
# sed -e 's/^.*pam_rhosts_auth/#&/' < /etc/pam.conf \
 > pam.conf.CIS
# mv pam.conf.CIS pam.conf
```

## 6.9 Restrict FTP Use (Scored)

Level: L1

Perform the following to implement the recommended state:

```text
# cd /etc/ftpd
# for user in `logins -s | awk '{ print $1 }'` \
 aiuser noaccess nobody nobody4; do
 $(echo $user >> ftpusers)
done
# sort -u ftpusers > ftpusers.CIS
# mv ftpusers.CIS ftpusers
```

If your site policy states that users have to be authorized to use FTP, consider placing all
users in the /etc/ftpd/ftpusers file and then explicitly removing those who are
permitted to use the service. To accomplish this, use the command:

```text
# getent passwd | cut -f1 -d":" > /etc/ftpd/ftpusers
```

This prohibits any user on the system from using ftp unless they are explicitly removed
from the file. Note that this file will need to be updated as users are added to or removed
from the system.

## 6.10 Set Delay between Failed Login Attempts to 4 (Scored)

Level: L1

Perform the following to implement the recommended state:

```text
# cd /etc/default
# awk '/SLEEPTIME=/ { $1 = "SLEEPTIME=4" }
 { print }' login > login.CIS
# mv login.CIS login
```

## 6.11 Remove Autologin Capabilities from the GNOME desktop (Scored)

Level: L1

Perform the following to implement the recommended state:

```text
# cd /etc
# awk '/^gdm-autologin/ { $1="#gdm-autologin" } { print }' \
 /etc/pam.conf > /etc/pam.conf.CIS
# mv pam.conf.CIS pam.conf
```

## 6.12 Set Default Screen Lock for GNOME Users (Scored)

Level: L1

Perform the following to implement the recommended state:

```text
# cd /usr/share/X11/app-defaults
# cp XScreenSaver XScreenSaver.orig
# awk '/^\*timeout:/ { $2 = "0:10:00" }
 /^\*lockTimeout:/ { $2 = "0:00:00" }
 /^\*lock:/ { $2 = "True" }
 { print }' xScreenSaver > xScreenSaver.CIS
# mv xScreenSaver.CIS xScreenSaver
```

## 6.13 Restrict at/cron to Authorized Users (Scored)

Level: L1

Perform the following to implement the recommended state:

```text
# cd /etc/cron.d
# mv cron.deny cron.deny.cis
# mv at.deny at.deny.cis
# echo root > cron.allow
# cp /dev/null at.allow
# chown root:root cron.allow at.allow
# chmod 400 cron.allow at.allow
```

## 6.14 Restrict root Login to System Console (Scored)

Level: L1

Perform the following to implement the recommended state:

```text
# cd /etc/default
# awk '/CONSOLE=/ { print "CONSOLE=/dev/console"; next }; \
 { print }' login > login.CIS
# mv login.CIS login
```

## 6.15 Set Retry Limit for Account Lockout (Scored)

Level: L1

Perform the following to implement the recommended state:

```text
# cd /etc/default
# awk '/RETRIES=/ { $1 = "RETRIES=3" }
 { print }' login >login.CIS
# mv login.CIS login
# cd /etc/security
# awk '/LOCK_AFTER_RETRIES=/ \
 { $1 = "LOCK_AFTER_RETRIES=YES" }
 { print }' policy.conf > policy.conf.CIS
# mv policy.conf.CIS policy.conf
# svcadm restart svc:/system/name-service/cache
```

Be careful when enabling these settings as they can create a denial-of-service situation for
legitimate users and applications. Account lockout can be disabled for specific users via the
usermod command. For example, the following command disables account lock specifically
for the oracle account:

```text
# usermod -K lock_after_retries=no oracle
```

Note: The root role is configured in this manner by default to prevent accidental lock out.

## 6.16 Set EEPROM Security Mode and Log Failed Access (SPARC) (Not Scored)

Level: L1

Perform the following to implement the recommended state:

```text
# eeprom security-mode=command
# eeprom security-#badlogins=0
```

After entering the last command above, the administrator will be prompted for a password.
This password will be required to authorize any future command issued at boot-level on
the system (the ok or \> prompt) except for the normal multi-user boot command (i.e., the
system will be able to reboot unattended).
Write down the password and store it in a sealed envelope in a secure location (note that
locked desk drawers are typically not secure). If the password is lost or forgotten, simply
log into the system and run the command:

```text
# eeprom security-mode=none
```

This will erase the forgotten password. If the password is lost or forgotten and this action
cannot be completed, then the EEPROM must be replaced to gain access to the system. To
set a new password, run the command:

```text
# eeprom security-mode=command
```

## 6.17 Secure the GRUB Menu (Intel) (Scored)

Level: L1

Perform the following to implement the recommended state:

```text
# /boot/grub/bin/grub
grub> md5crypt
Password: [enter desired boot loader password]
Encrypted: [enter md5 password string]
grub> [enter control-C (^C)]
```

The actual menu.lst file for Solaris 11 x64 is the /rpool/boot/grub/menu.lst. First, ensure
the menu.lst file can only be read by the root user:

```text
# chmod 600 /rpool/boot/grub/menu.lst
```

Next, add the following line to the menu.lst file above the entries added by bootadm:

```text
password --md5 [enter md5 password string generated above]
```

Finally, add the keyword lock to the Solaris failsafe boot entry as in the following example
(as well as to any other entries that you want to protect):

```text
title Solaris failsafe
lock
```

7 User Accounts and Environment
This section provides guidance on setting up secure defaults for system and user accounts
and their environment. Guidance for monitoring these settings and others that may change
over time is provided in the System Maintenance section of this document.

## 7.1 Set Password Expiration Parameters on Active Accounts (Scored)

Level: L1

Perform the following to implement the recommended state:

```text
# logins -ox |\
 awk -F: '($1 == "root" || $8 == "LK" || $8 == "NL") \
 { next } ; \
 { $cmd = "passwd" } ;\
 ($11 91) { $cmd = $cmd " -x 91" } \
 ($10 < 7) { $cmd = $cmd " -n 7" } \
 ($12 < 28) { $cmd = $cmd " -w 28" } \
 ($cmd != "passwd") { print $cmd " " $1 }' \
 > /etc/CISupd_accounts
# /sbin/sh /etc/CISupd_accounts
# rm -f /etc/CISupd_accounts
# cd /etc/default
# grep -v WEEKS passwd > passwd.CIS
# cat <<EODefaults >> passwd.CIS
MAXWEEKS=13
MINWEEKS=1
WARNWEEKS=4
EODefaults
# mv passwd.CIS passwd
```

## 7.2 Set Strong Password Creation Policies (Scored)

Level: L1

Perform the following to implement the recommended state:

```text
# cd /etc/default
# awk '/PASSLENGTH=/ { $1 = "PASSLENGTH=8" };
 /NAMECHECK=/ { $1 = "NAMECHECK=YES" };
 /HISTORY=/ { $1 = "HISTORY=10" };
 /MINDIFF=/ { $1 = "MINDIFF=3" };
 /MINALPHA=/ { $1 = "MINALPHA=2" };
 /MINUPPER=/ { $1 = "MINUPPER=1" };
 /MINLOWER=/ { $1 = "MINLOWER=1" };
 /MINNONALPHA=/ { $1 = "MINNONALPHA=1" };
 /MAXREPEATS=/ { $1 = "MAXREPEATS=0" };
 /WHITESPACE=/ { $1 = "WHITESPACE=YES" };
 /DICTIONDBDIR=/ { $1 = "DICTIONDBDIR=/var/passwd" };
 /DICTIONLIST=/ \
 { $1 = "DICTIONLIST=/usr/share/lib/dict/words" };
 { print }' passwd > passwd.CIS
# mv passwd.CIS passwd
```

## 7.3 Set Default umask for users (Scored)

Level: L1

Perform the following to implement the recommended state:

```text
# cd /etc/default
# awk '/#UMASK=/ { $1 = "UMASK=027" }
 { print }' login > login.CIS
# mv login.CIS login
```

## 7.4 Set Default File Creation Mask for FTP Users (Scored)

Level: L1

Perform the following to implement the recommended state:

```text
# cd /etc
# if [ "`grep '^Umask' proftpd.conf`" ]; then
 awk '/^Umask/ { $2 = "027" }
 { print }' proftpd.conf > proftpd.conf.CIS
 mv proftpd.conf.CIS proftpd.conf
else
 echo "Umask 027" >> proftpd.conf
fi
```

## 7.5 Set "mesg n" as Default for All Users (Scored)

Level: L1

Perform the following to implement the recommended state:

```text
# cd /etc
# for file in profile .login ; do
   if [ "`grep mesg $file`" ]; then
      awk '$1 == "mesg" { $2 = "n" }
         { print }' $file > $file.CIS
      mv $file.CIS $file
   else
      echo mesg n >> $file
   fi
done
```

## 7.6 Lock Inactive User Accounts (Scored)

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

8 Warning Banners
Presenting a warning message prior to the normal user login may assist the prosecution of
trespassers on the computer system. Changing some of these login banners also has the
side effect of hiding OS version information and other detailed system information from
attackers attempting to target specific exploits at a system.
Guidelines published by the US Department of Defense require that warning messages
include at least the name of the organization that owns the system, the fact that the system
is subject to monitoring and that such monitoring is in compliance with local statutes, and
that use of the system implies consent to such monitoring. It is important that the
organization's legal counsel review the content of all messages before any system
modifications are made, as these warning messages are inherently site-specific. More
information (including citations of relevant case law) can be found at
http://www.justice.gov/criminal/cybercrime/
Note: The text provided in the remediation actions for these items is intended as an
example ONLY. Please edit to include the specific text for your organization as approved by
your legal department.

## 8.1 Create Warnings for Standard Login Services (Scored)

Level: L1

Perform the following to implement the recommended state:

```text
# echo "Authorized users only. All activity may be monitored and reported." >
/etc/motd
# echo "Authorized users only. All activity may be monitored and reported." >
/etc/issue
# chown root:root /etc/issue
# chmod 644 /etc/issue
```

## 8.2 Enable a Warning Banner for the SSH Service (Scored)

Level: L1

Perform the following to implement the recommended state:

```text
# awk '/^#Banner/ { $1 = "Banner" } \
 { print }' /etc/ssh/sshd_config > /etc/ssh/sshd_config.CIS
# mv /etc/ssh/sshd_config.CIS /etc/ssh/sshd_config
# svcadm restart svc:/network/ssh
```

## 8.3 Enable a Warning Banner for the GNOME Service (Scored)

Level: L1

Perform the following to implement the recommended state:
Edit the /etc/gdm/Init/Default file to add the following content before the last line of the
file.

```text
/usr/bin/zenity --text-info --width=800 --height=300 \
 --title="Security Message" --filename=/etc/issue
```

## 8.4 Enable a Warning Banner for the FTP service (Scored)

Level: L1

Perform the following to implement the recommended state:

```text
# echo "DisplayConnect /etc/issue" >> /etc/proftpd.conf
# svcadm restart ftp
```

## 8.5 Check that the Banner Setting for telnet is Null (Scored)

Level: L1

Perform the following to implement the recommended state:

```text
# cd /etc/default
# awk '/^BANNER=/ { $1 = "BANNER=" }; { print }' \
 telnetd > telnetd.CIS
# mv telnetd.CIS telnetd
```

9 System Maintenance
No matter how securely a system has been installed and hardened, administrator and user
activity over time can introduce security exposures. This section describes tasks to be
performed on a regular, ongoing basis—perhaps in an automated fashion via the cron
utility. The automated host-based scanning tools provided from the Center for Internet
Security can be used for this purpose. These scanning tools are typically provided with this
document, but are also available for free from http://www.CISecurity.org/.
Note that, unlike other sections, the items in this section specify an Audit action followed by
a Remediation action, since it is necessary to determine what the current setting is before
determining remediation measures, which will vary depending on the site's policy.

## 9.1 Check for Remote Consoles (Scored)

Level: L1

Perform the following to implement the recommended state:

```text
# /usr/sbin/consadm [-d device...]
```

## 9.2 Verify System File Permissions (Not Scored)

Level: L1

Correct or justify any items discovered in the Audit step. Perform the following to set
correct any identified package errors:

```text
# pkg fix
```

Exercise caution in running this command as it may reverse modifications implemented
previously including some of those recommended by this document. Rather than use this
command broadly, it is recommended that it be used more tactically to correct specific
package problems when possible.

## 9.3 Verify System Account Default Passwords (Scored)

Level: L1

To lock a single account, use the command:

```text
# passwd -d [username]
# passwd -l [username]
```

To configure a single account to be non-login, use the command:

```text
# passwd -d [username]
# passwd -N [username]
```

## 9.4 Ensure Password Fields are Not Empty (Scored)

Level: L1

Use the passwd -l command to lock accounts that are not permitted to execute commands
. Use the passwd -N command to set accounts to be non-login.

## 9.5 Verify No UID 0 Accounts Exist Other than root (Scored)

Level: L1

Disable or delete any other 0 UID entries that are displayed; there should be only one root
account. Finer granularity access control for administrative access can be obtained by using
the Solaris Role-Based Access Control (RBAC) mechanism. RBAC configurations should be
monitored via user_attr(4) to make sure that privileges are managed appropriately.

## 9.6 Ensure root PATH Integrity (Scored)

Level: L1

Correct or justify any items discovered in the Audit step.

## 9.7 Check Permissions on User Home Directories (Scored)

Level: L1

Correct or justify any items discovered in the Audit step. Determine if any user directory
permissions are world-readable, writable, or executable, and work with those users to
determine the best course of action in accordance with site policy.

## 9.8 Check Permissions on User "." (Hidden) Files (Scored)

Level: L1

Correct or justify any items discovered in the Audit step. Determine if any user hidden files
are world-readable or writable, and work with those users to determine the best course of
action in accordance with site policy.

## 9.9 Check Permissions on User .netrc Files (Scored)

Level: L1

Correct or justify any items discovered in the Audit step. Determine if any user .netrc files
are group- or world-readable or writable, and work with those users to determine the best
course of action in accordance with site policy.

## 9.10 Check for Presence of User .rhosts Files (Scored)

Level: L1

Correct or justify any items discovered in the Audit step. Determine if any user .rhosts
files are present in user directories and work with those users to determine the best course
of action in accordance with site policy.

## 9.11 Check Groups in passwd(4) (Scored)

Level: L1

Correct or justify any items discovered in the Audit step. Determine if any groups are in
passwd(4)but not in group(4), and work with those users or group owners to determine the
best course of action in accordance with site policy.

## 9.12 Check That Users Are Assigned Home Directories (Scored)

Level: L1

Correct or justify any items discovered in the Audit step. Determine if there exists any users
who are in passwd(4) but do not have a home directory, and work with those users to
determine the best course of action in accordance with site policy.

## 9.13 Check That Defined Home Directories Exist (Scored)

Level: L1

Correct or justify any items discovered in the Audit step. Determine if there exists any users
whose home directories do not exist, and work with those users to determine the best
course of action in accordance with site policy.

## 9.14 Check User Home Directory Ownership (Scored)

Level: L1

Correct or justify any items discovered in the Audit step. Determine if there exists any users
whose home directory is not properly owned, and work with those users to determine the
best course of action in accordance with site policy.

## 9.15 Check for Duplicate UIDs (Scored)

Level: L1

Correct or justify any items discovered in the Audit step. Determine if there exists any users
who share a common UID, and work with those users to determine the best course of
action in accordance with site policy.

## 9.16 Check for Duplicate GIDs (Scored)

Level: L1

Correct or justify any items discovered in the Audit step. Determine if there exists any
duplicate group identifiers, and work with each respective group owner to remediate this
issue and ensure that the group ownership of their files are set to an appropriate value.

## 9.17 Check That Reserved UIDs Are Assigned to System Accounts (Scored)

Level: L1

Correct or justify any items discovered in the Audit step. Determine if there are any
accounts using these reserved UIDs, and work with their owner to determine the best
course of action in accordance with site policy.

## 9.18 Check for Duplicate User Names (Scored)

Level: L1

Correct or justify any items discovered in the Audit step. Determine if there are any
duplicate user names, and work with their respective owners to determine the best course
of action in accordance with site policy.

## 9.19 Check for Duplicate Group Names (Scored)

Level: L1

Correct or justify any items discovered in the Audit step. Determine if there are any
duplicate group names, and work with their respective owners to determine the best
course of action in accordance with site policy.

## 9.20 Check for Presence of User .netrc Files (Scored)

Level: L1

Correct or justify any items discovered in the Audit step. Determine if any .netrc files
exist, and work with the owner to determine the best course of action in accordance with
site policy.

## 9.21 Check for Presence of User .forward Files (Scored)

Level: L1

Correct or justify any items discovered in the Audit step. Determine if any .forward files
exist, and work with the owner to determine the best course of action in accordance with
site policy.

## 9.22 Find World Writable Files (Not Scored)

Level: L1

Correct or justify any items discovered in the Audit step. Determine the existence of any
"write access" given for the "other" category (chmod o-w \<filename\>), and work with the
owner to determine the best course of action in accordance with site policy.

## 9.23 Find SUID/SGID System Executables (Not Scored)

Level: L1

Correct or justify any items discovered in the Audit step. Determine the existence of any
set-UID programs that do not belong on the system, and work with the owner (or system
administrator) to determine the best course of action in accordance with site policy. Digital
signatures on the Solaris Set-UID binaries can be verified with the elfsign utility, such as
this example:

```text
# elfsign verify -e /usr/bin/su
elfsign: verification of /usr/bin/su passed.
```

## 9.24 Find Un-owned Files and Directories (Scored)

Level: L1

Correct or justify any items discovered in the Audit step. Determine the existence of any
files that are not attributed to current users or groups on the system, and determine the
best course of action in accordance with site policy. Note that the Solaris OS is shipped with
all files appropriately owned.

## 9.25 Find Files and Directories with Extended Attributes (Scored)

Level: L1

Correct or justify any items discovered in the Audit step. Determine the existence of any
files having extended file attributes, and determine the best course of action in accordance
with site policy. Note that the Solaris OS does not ship with files that have extended
attributes.
10 Appendix A:  Additional Security Notes
The items in this section are security configuration settings that have been suggested by
several other resources and system hardening tools. However, compared to the other
settings in this document, the settings presented here provide relatively little incremental
security benefit. Nevertheless, none of these settings should have a significant impact on
the functionality of the system, and some sites may feel that the slight security
enhancement of these settings outweighs the (sometimes minimal) administrative cost of
performing them.
None of these settings will be checked by the automated scoring tool provided with the
benchmark document. They are purely optional and may be applied or not at the discretion
of local site administrators.

## 10.1 SN.1 Restrict access to suspend feature (Not Scored)

Level: L2

Perform the following to implement the recommended state:

```text
# poweradm set suspend-enable=false
# poweradm update
```

## 10.2 SN.2 Remove Support for Internet Services (inetd) (Not Scored)

Level: L2

Perform the following to implement the recommended state:

```text
# svcadm disable svc:/network/inetd
```

Appendix: Change History
Date Version Changes for this version
06-11-2012  1.0.0 Initial Public Release
09-30-2013  1.1.0 Added recommendation 2.13 (Ticket #87)
09-30-2013  1.1.0 Removed Solaris11_scripts.tar References
(Ticket #64)
09-30-2013  1.1.0 Altered recommendation 2.2 to recommend
setting local only mode (Ticket #56)
09-30-2013  1.1.0 Updated 2.1 audit to clarify passing
conditions (Ticket #54)
