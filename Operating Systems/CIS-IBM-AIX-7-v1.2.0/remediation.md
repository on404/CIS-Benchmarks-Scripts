# Remediation steps - CIS IBM AIX 7 Benchmark v1.2.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.3.3.2 Ensure SSH client and server packages are installed on AIX 7.2

Level: L1

## 1.3.4.1 Ensure Secure by Default is selected during the installation

Level: L1

The Secure by Default option can be found under option 3 of the Installation and
Settings menu

```text
                Installation and Settings
Either type 0 and press Enter to install with current settings, or type the number of the setting you want to change and press Enter.
    1  System Settings:
         Method of Installation.............New and Complete Overwrite
         Disk Where You Want to Install.....hdisk0
    2  Primary Language Environment Settings (AFTER Install):
         Cultural Convention................English (United States)
         Language ..........................English (United States)
         Keyboard ..........................English (United States)
         Keyboard Type......................Default
    3  Security Model.......................Default
    4  More Options  (Software install options)
    5  Select Edition.......................standard
>>> 0  Install with the current settings listed above.
                       +-----------------------------------------------------
    88  Help ?         |    WARNING: Base Operating System Installation will
    99  Previous Menu  |    destroy or impair recovery of ALL data on the
                       |    destination disk hdisk0.
>>> Choice [0]:
```

## 2.1 Ensure system configuration is documented and verified regularly

Level: L1

• Below may be considered an example of how to setup a regular (daily)
verification of the system configuration. The actual frequency you use might
differ. The keyword in the recommendation is: regular.
• Further, the example also shows two syslog reporting lines: one to a system file,
the second to a centralized syslog service.
The second entry is added as a comment because the hostname is likely not
correct and/or there is not a centralized syslog server.
• The syslog facility local1 is used to keep these reports out of the standard
syslog facilities. There is not meant to establish a requirement to use facility
local1. An alternate facility can be used as per site policy.
Ensure that the log directory and file exist

```text
# /usr/bin/mkdir -p /var/log/syslog
# /usr/bin/touch /var/log/syslog/inventory.log
```

If logging for local1.info events is not already configured add this to the syslog
configuration:

```text
#!/usr/bin/ksh
/usr/bin/egrep "^local1.info /var/log/syslog/inventory.log" /etc/syslog.conf >/dev/null
if [ $? != 0 ]; then
  print "local1.info /var/log/syslog/inventory.log rotate time 1d files 30 compress" >> /etc/syslog.conf
  refresh -s syslogd || startsrc -s syslogd
fi
```

Add an entry to the root crontab if it is not already present

```text
#!/usr/bin/ksh
/usr/bin/crontab -l | /usr/bin/egrep "/usr/sbin/lsconf -v" >/dev/null
if [ $? != 0 ]; then
  print "0 0 * * * /usr/sbin/lsconf -v | /usr/bin/logger -p local1.info -t Inventory" >> /var/spool/cron/crontabs/root
  /usr/sbin/lsconf -v | /usr/bin/logger -p local1.info -t Inventory
fi
```

The scheduling is an example and should be configured according to site policy

## 2.2 Ensure Trusted Execution Path is enabled

Level: L2

NOTE: Your configuration of TE is dependent on the unique requirements of your
environment.
To configure TE to enforce a Trusted Execution Path (TEP) you need to know the
intended secure path. e.g., SecurePath="/usr/bin:/usr/sbin"
Perform the following:

```text
# First disable both TE and TEP
trustchk -p TE=OFF TEP=OFF
# Set the secure TEP variable
trustchk -p TEP=${SecurePath}
# Enable TE and TEP
trustchk -p TE=ON TEP=ON
```

Further details regarding planning and implementation of TE can be found within the
IBM AIX 7 Infocentre:
https://www.ibm.com/docs/en/aix/7.3?topic=configuration-trusted-execution

## 2.3 Ensure Trusted Execution (TE) policies are locked

Level: L2

Execute the following command

```text
trustchk –p LOCK_KERN_POLICIES=ON
```

## 2.4 Ensure Unauthorized Applications are reported

Level: L1

1. Run the following command:

```text
# /usr/sbin/trustchk -p TE=ON CHKEXEC=ON
```

2. If logging for kern.info events is not already configured:
Run the following commands:

```text
# /usr/bin/mkdir -p /var/log/syslog
# /usr/bin/touch /var/log/syslog/kernel.log
# print "kern.info /var/log/syslog/kernel.log rotate time 1d files 30 compress" >> /etc/syslog.conf
# /usr/bin/refresh -s syslogd || /usr/bin/startsrc -s syslogd
```

Note: Log retention periods should be configured as per site policy.

## 2.5 Ensure Allowlist violations are enabled

Level: L2

• Execute one of the following commands:

```text
trustchk -p stop_untrustd=on stop_on_chkfail=on te=on
```

or

```text
trustchk -p stop_untrustd=trojan stop_on_chkfail=on te=on
```

## 2.6 Ensure regular scans for unauthorized applications

Level: L2

This will be a manual process. The remediation is to find and remove the offending file
(currently the reported file might be the artifact of another error - most common is a
symbolic link that points at a non-existent object).
The starting point is running the same command from the AUDIT section:

```text
trustchk -i -n tree / 2>&1 >/dev/null | grep untrusted
```

Line by line, verify the root cause and act (one of):
• remove the offending object
• remove SUID/SGID settings
• remove privcmds setting
• add to TSD aka AllowList

## 2.7 Ensure unused symbolic links are removed

Level: L1

The following command will remove all symbolic links that lack a valid target object:

```text
find -L / \( -fstype jfs -o -fstype jfs2 \) -type l | xargs rm
```

## 3.1 Ensure default user umask is configured

Level: L1

Add the umask attribute to the default user stanza in /etc/security/user:

```text
chsec -f /etc/security/user -s default -a umask=027
```

## 3.2 Ensure world writable directories have the SVTX bit set

Level: L1

• Review the local mounted JFS/JFS2 filesystems using the following command to
find all world writable directories missing the SVTX bit:

```text
find / \( -fstype jfs -o -fstype jfs2 \) -type d -perm -o+w ! -perm -1000 -ls
```

• If a directory must retain world writable access, ensure that SVTX bit is set so
that users can only remove the filenames they own:

```text
chmod o+t ${dir}
```

NOTE: This will leave existing modes while adding the SVTX (also known as sticky
bit) to the directory. The documented meaning of the flag for directories is: Sets the
link permission to directories.
• Otherwise, remove world-write permission - without modifying the other mode
bits:

```text
chmod o-w ${dir}
```

## 3.3 Ensure there are no system 'default group' writable files (objects)

Level: L2

• Review the currently mounted local filesystems using the following to find all
world writable files on local JFS/JFS2 filesystems only:
• Note: the list generated by the command below is for all groups, not just the
default system groups.
• the command without the argument -ls will create a list than can be fed to
/usr/bin/xargs to blindly remove the group write permissions.

```text
find -L / \( -fstype jfs -o -fstype jfs2 \) -type f -perm -g+w -ls
```

• Remedy any files in the list, e.g., chmod g-w {filename}
• Document any files, and motivate why they are group writeable, and also add
documentation re: when/why this exception ceases.

## 3.4 Ensure world writable files are secured

Level: L1

Run the following command to remove the write bit from other:

```text
find / \( -fstype jfs -o -fstype jfs2 \) -type f -perm -o+w -exec chmod o-w {} +
```

## 3.5 Ensure there are no group staff writable files

Level: L1

Run the following command to remove the write bit for the group staff:

```text
find / \( -fstype jfs -o -fstype jfs2 \) -type f -perm -g+w -group staff -exec chmod g-w {} +
```

## 3.6 Ensure no files or directories without an owner and a group exist

Level: L1

Set ownership and group ownership of these files and/or directories to an active user on
the system:

```text
# /usr/bin/chown <owner> <file>
# /usr/bin/chgrp <group> <file>
```

• OR -
Remove the file/directory:

```text
# [[ -f <file> ]] && /usr/bin/rm -f <file>
# [[ -d <file> ]] && /usr/bin/rmdir <file>
```

## 4.1.1.1 Ensure access on root user smit.log is configured

Level: L1

Remove world read and write access to the root user's smit.log:

```text
HOME=~root
if (test ${HOME} != "/")
then
  HOME=${HOME}/
fi
chmod u=rw,g=r,o-rwx ${HOME}smit.log
chown root:system ${HOME}smit.log
```

## 4.1.1.2 Ensure access on /etc/group is configured

Level: L1

Ensure correct ownership and permissions are in place for /etc/group:

```text
chown root:security /etc/group
chmod u=rw,go=r /etc/group
```

## 4.1.1.3 Ensure access on /etc/inetd.conf is configured

Level: L1

Set the recommended permissions and ownership to /etc/inetd.conf:

```text
chmod u=rw,go=r /etc/inetd.conf
chown root:system /etc/inetd.conf
trustchk -u /etc/inetd.conf mode=644
```

## 4.1.1.4 Ensure access on /etc/motd is configured

Level: L1

Apply the appropriate permissions to /etc/motd:

```text
chown bin:bin /etc/motd
chmod u=rw,go=r /etc/motd
```

## 4.1.1.5 Ensure access on /etc/passwd is configured

Level: L1

Ensure correct ownership and permissions are in place for /etc/passwd:

```text
chown root:security /etc/passwd
chmod u=rw,go=r /etc/passwd
```

## 4.1.1.6 Ensure /etc/mail/submit.cf access is configured

Level: L1

chmod u=rw,g=r,o= /etc/mail/submit.cf

## 4.1.1.7 Ensure access to /etc/ssh/ssh_banner is configured

Level: L1

Run the following commands to set mode, owner, and group on
/etc/ssh/ssh_banner:

```text
# chown root:system /etc/ssh/ssh_banner
# chmod u=rw,go=r /etc/ssh/ssh_banner
```

## 4.1.1.8 Ensure access on /etc/ssh/ssh_config is configured

Level: L1

Run the following commands to set the mode, owner and group owner for
/etc/ssh/ssh_config:

```text
chmod u-x,go-wx /etc/ssh/ssh_config
chown root:system /etc/ssh/ssh_config
```

## 4.1.1.9 Ensure access on /etc/ssh/sshd_config is configured

Level: L1

Change the permissions of the /etc/ssh/sshd_config file to ensure all accounts can
read the file but only the owner (root) can modify it:

```text
chown root:system /etc/ssh/sshd_config
chmod u=rw,go=r /etc/ssh/sshd_config
```

## 4.1.1.10 Ensure access on /var/adm/cron/at.allow is configured

Level: L1

Apply the appropriate permissions to /var/adm/cron/at.allow:

```text
chown root:sys /var/adm/cron/at.allow
chmod u=r,go= /var/adm/cron/at.allow
```

## 4.1.1.11 Ensure access on /var/adm/cron/cron.allow is configured

Level: L1

Apply the appropriate permissions to /var/adm/cron/cron.allow:

```text
chown root:sys /var/adm/cron/cron.allow
chmod u=r,go= /var/adm/cron/cron.allow
```

## 4.1.1.12 Ensure access on /var/adm/cron/log is configured

Level: L1

Specify exact permissions and user.group ids to /var/adm/cron/log:

```text
chmod ug=rw,o= /var/adm/cron/log
chown bin:cron /var/adm/cron/log
```

## 4.1.1.13 Ensure access on /var/ct/RMstart.log is configured

Level: L1

Set ownership and permissions on /var/ct/RMstart.log:

```text
# /usr/bin/chown root:system /var/ct/RMstart.log
# /usr/bin/chmod u-x,g-wx,o-rwx /var/ct/RMstart.log
```

## 4.1.1.14 Ensure access on /var/tmp/dpid2.log is configured

Level: L1

Set ownership and permissions on /var/tmp/dpid2.log:

```text
# /usr/bin/chown root:system /var/tmp/dpid2.log
# /usr/bin/chmod u-x,g-wx,o-rwx /var/tmp/dpid2.log
```

## 4.1.1.15 Ensure access on /var/tmp/hostmibd.log is configured

Level: L1

Set ownership and permissions on /var/tmp/hostmibd.log:

```text
# /usr/bin/chown root:system /var/tmp/hostmibd.log
# /usr/bin/chmod u-x,g-wx,o-rwx /var/tmp/hostmibd.log
```

## 4.1.1.16 Ensure access on /var/tmp/snmpd.log is configured

Level: L1

Set ownership and permissions on /var/tmp/snmpd.log:

```text
# /usr/bin/chown root:system /var/tmp/snmpd.log
# /usr/bin/chmod u-x,g-wx,o-rwx /var/tmp/snmpd.log
```

## 4.1.1.17 Ensure access is configured for commands referenced by crontab entries

Level: L1

Ensure that all root crontab entries are owned and writable by root only.
The script below traverses up each individual directory path, ensuring that all directories
are not group/world writable and that they are owned by the root or bin user:

```text
crontab -l |egrep -v '^#' |awk '{print $6}' |grep "^/" |sort -u | while read CMD
do
CMD=${CMD:-$(pwd)}
while [[ -a ${CMD} ]]
do
[[ "$(ls -ld ${CMD})" = @([-d]???????w? *) ]] && print " WARNING ${CMD} is world writable"
[[ "$(ls -ld ${CMD})" = @([-d]????w???? *) ]] && print " WARNING ${CMD} is group writable"
[[ "$(ls -ld ${CMD} |awk '{print $3}')" != @(root|bin) ]] && print " WARNING ${CMD} is not owned by root or bin"
CMD=${CMD%/*}
done
done
```

NOTE: Review the output and manually change the directories, if possible. Directories
which are group and/or world writable or not owned by root are marked with
"WARNING"
To manually change permissions on the files or directories:
To remove group writable access:

```text
chmod g-w <name>
```

To remove world writable access:

```text
chmod o-w <name>
```

To remove both group and world writable access:

```text
chmod go-w <name>
```

To change the owner of a file or directory:

```text
chown <new user> <name>
```

## 4.1.1.18 Ensure local interactive user dot files access is configured

Level: L1

Search and remediate any user configuration files which have group or world writable
access:

```text
lsuser -a home ALL |cut -f2 -d= |egrep -v "^/$|/etc|/bin|/var|/usr|/usr/sys" |while read homedir;
do
if [[ -d ${homedir} ]];
then
echo "Removing 'go-w' from all user confguration files in '${homedir}'"
ls -a ${homedir} |egrep "^\.[a-z]" |while read file;
do
if [[ -f "${homedir}/${file}" ]];
then
echo "Running 'chmod go-w' on '${homedir}/${file}'"
chmod go-w "${homedir}/${file}"
fi
done
else
echo "ERROR - no home directory for '${homedir}'"
fi
done
```

NOTE: The permission change is automatically applied

## 4.1.1.19 Ensure SUID and SGID files are reviewed

Level: L1

Review the currently mounted filesystems:

```text
mount
```

Un-mount all non-local filesystems and cdrom media:

```text
unmount <mount point>
```

If there are non-local filesystems which cannot be un-mounted, use the following to find
all suid and sgid files on local JFS/JFS2 filesystems only:

```text
find / \( -fstype jfs -o -fstype jfs2 \) \( -perm -04000 -o -perm -02000 \) -type f -ls
```

If all non-local filesystems have been un-mounted:

```text
find / \( -perm -04000 -o -perm -02000 \) -type f -ls
```

Review the files and where possible, use the chmod command to remove the
appropriate suid or sgid bits:

```text
chmod u-s <file>
chmod g-s <file>
```

## 4.1.1.20 Ensure access on /var/tmp/snmpdv3.log is configured

Level: L1

Set ownership and permissions on /var/tmp/snmpdv3.log:

```text
# /usr/bin/chown root:system /var/tmp/snmpdv3.log
# /usr/bin/chmod u-x,g-wx,o-rwx /var/tmp/snmpdv3.log
```

## 4.1.2.1 Ensure local user Home directories exists

Level: L1

Lock local accounts with UID \>= 200 when HOME directory does not exist:

```text
#!/usr/bin/ksh -e
# Provided to CIS by AIXTools
# Copyright AIXTools, 2022
lsuser -R files -a id home account_locked ALL | while read name ids homes locks rest;
do
  uid=$(echo ${ids} | cut -f2 -d =)
  if [[ ${uid} -ge 200 ]]; then
    home=$(echo ${homes} | cut -f2 -d =)
    locked=$(echo ${locks} | cut -f2 -d =)
    if [[ ${locked} == "true" ]]; then
        continue
    elif [[ ! -d ${home} ]]; then
        /usr/bin/printf "Locked Account [%s]: Missing \${HOME} at: %-32s\n" ${name} ${home}
        /usr/bin/chuser -R files account_locked=true ${name}
    fi
  fi
done
```

## 4.1.2.2 Ensure HOME directories are owned by root or the UID specified in /etc/passwd

Level: L1

Review the file(s) returned by the audit procedure and perform one of the following:
• Change the ownership of the \<HOME_DIRECTORY\> to the appropriate user.
e.g. chown \<USER\> \<HOME_DIRECTORY\>.
• Lock the account incorrectly associated with the \<HOME_DIRECTORY\>.
• Delete the \<HOME_DIRECTORY\>. WARNING This will remove the directory
and all files contained in the directory from the system.
The following script may be used to lock the account referring to the
\<HOME_DIRECTORY\>:
For all local accounts with UID \>= 200:

```text
#!/usr/bin/ksh -e
# Provided to CIS by AIXTools
# Copyright AIXTools, 2022
lsuser -R files -a id home account_locked ALL | while read name ids homes locks rest;
do
    uid=$(echo ${ids} | cut -f2 -d =)
    if [[ ${uid} -ge 200 ]]; then
        home=$(echo ${homes} | cut -f2 -d =)
        locked=$(echo ${locks} | cut -f2 -d =)
        if [[ ${home} == "/dev/null" || ${locked} == "true" ]]; then
            continue
        elif [[ ! -d ${home} ]]; then
            /usr/bin/printf "%-32s does not exist; Run appropriate CIS remediation\n" ${home} ${name}
            continue
        else
            /usr/bin/perl -e '
                $user=$ARGV[0]; $hd=$ARGV[1]; $uid=$ARGV[2]; $huid=((stat $hd)[4]);
                if ($huid != $uid && $huid != 0) {
                    printf("Locked Account: %s does not own %s.\n", ${user},${hd});
                    exit(1); # triggers command after OR (||)
                }' ${name} ${home} ${uid} || \
                    /usr/bin/chuser -R files account_locked=true $name
        fi
    fi
done
```

## 4.1.2.3 Ensure Home directory write access is restricted to owner

Level: L1

For all local accounts with UID \>= 200:
• Remove write permission from home directories that have group or world write
access:

```text
#!/usr/bin/ksh -e
# home_mode_acl: 4.8.1.3
# Provided to CIS by AIXTools
# Copyright AIXTools, 2022
typeset -i UIDCK=$1
typeset -i ret=0
if test $UIDCK == 0; then
  UIDCK=200
fi
lsuser -R files -a id home account_locked ALL | while read name ids homes locks rest;
do
  uid_check=$(echo ${ids} | cut -f2 -d =)
  if [[ ${uid_check} -ge ${UIDCK} ]]; then
    home=$(echo ${homes} | cut -f2 -d =)
    locked=$(echo ${locks} | cut -f2 -d =)
    if [[ ${home} == "/dev/null" || ${locked} == "true" ]]; then
      continue
    elif [[ ! -d ${home} ]]; then
      /usr/bin/printf "%-32s does not exist; locking account named [%s]\n" ${home} ${name}
      chuser -R files account_locked=true $name
    else [[ ${home} != "/" && ${home} != "/dev/null" ]]
      perl -e '$f=$ARGV[0]; $m=(stat $f)[2];\
        exit (($m & 022) + 1) if ($m & 0200000000);\
        exit($m & 022);' $home
        # exit($m&022 +1) if ($m & 0200000000) else exit ($m &022); ' $home
      ret=$?
      [[ $ret == 0 ]] && continue
      if (( $ret & 022 )); then
        printf "%s: had group or world write mode\n" $home
        chmod og-w ${home}
      fi
      if (($ret & 1)); then
        printf "%s: had ACL defined and enabled\n" $home
        rm -rf /tmp/$$/${home}
        mkdir -p /tmp/$$/${home}
        aclget /tmp/$$/${home} | aclput ${home}
        rm -rf /tmp/$$/${home}
      fi
    fi
  fi
done
```

• NOTE: The permission change is automatically applied to all accounts with a
user ID (uid) greater or equal to 200. Also, if the HOME directory has already
been defined to something special (here, /dev/null) no change is made to the
account attributes.
• To automate the process for new users see Additional Information below.

## 4.1.2.4 Ensure access on /audit and /etc/security/audit is configured

Level: L1

Ensure correct ownership and permissions are in place for /etc/security/audit and
/audit.

```text
#!/usr/bin/ksh -e
# Provided to CIS by AIXTools
# Copyright AIXTools, 2022
AUDITDIRS="/etc/security/audit /audit"
find ${AUDITDIRS} | grep -v 'lost+found' | xargs chown root:audit
find ${AUDITDIRS} -type d | grep -v 'lost+found' | xargs chmod g-w,o-rwx find ${AUDITDIRS} ! -type d | grep -v 'lost+found' | xargs chmod -R u-x,g-wx,o-rwx
done
```

## 4.1.2.5 Ensure access to /etc/security is configured

Level: L1

Ensure correct access control settings for security subsystem configuration files
installed in /etc/security:

```text
#!/usr/bin/ksh -e
# Provided to CIS by AIXTools
# Copyright AIXTools, 2022, 2025
EXCLUDE="security/(aixpert|audit|ice)"
find /etc/security -type d | \
 /usr/bin/egrep -v ${EXCLUDE} | \
 /usr/bin/sort | xargs ls -led | \
 /usr/bin/awk '{print $1 " " $3 " " $4 " " $9}' | \
 /usr/bin/grep -v drwxr-s---- | \
 awk '{print $NF}' | while read SECDIR; do
  /usr/bin/find ${SECDIR} | /usr/bin/grep -v ${EXCLUDE} | /usr/bin/xargs chown root:security
  /usr/bin/find ${SECDIR} -type d | /usr/bin/grep -v ${EXCLUDE} | /usr/bin/xargs chmod g-w+s,o-rwx
  /usr/bin/find ${SECDIR} -type f | /usr/bin/grep -v ${EXCLUDE} | /usr/bin/xargs chmod u-x,g-wx,o-rwx
  done
```

## 4.1.2.6 Ensure access on /var/adm/ras is configured

Level: L1

Remove world read and write access from all files in /var/adm/ras:

```text
# /usr/bin/chmod o-rw /var/adm/ras/*
```

## 4.1.2.7 Ensure access on /var/adm/sa is configured

Level: L1

Set the recommended ownership and permissions on /var/adm/sa:

```text
chown adm:adm /var/adm/sa
chmod u=rwx,go=rx /var/adm/sa
```

## 4.1.2.8 Ensure access on /var/spool/cron/crontabs is configured

Level: L1

Use the following script to apply settings to /var/spool/cron/crontabs:

```text
#!/usr/bin/ksh -e
#; remove any extended ACL information
echo | aclput /var/spool/cron/crontabs
#; remove other access from all
chmod -R o= /var/spool/cron/crontabs
#; set UID:GID to bin:cron to `/var/spool/cron/crontabs` and correct modes on directory and files within directory
chown bin:cron /var/spool/cron/crontabs
chgrp -R cron /var/spool/cron/crontabs
#; set modes on directory and files within directory
chmod ug=rwx,o= /var/spool/cron/crontabs
chmod a-w /var/spool/cron/crontabs
#; add or update entry in TCB
trustchk -a /var/spool/cron/crontabs size=VOLATILE >/dev/null 2>&1 || trustchk -u /var/spool/cron/crontabs owner=bin group=cron mode=770
```

## 4.1.2.9 Ensure access on /var/spool/cron/atjobs is configured

Level: L1

Use the following script to apply settings to /var/spool/cron/atjobs:

```text
#!/usr/bin/ksh
#; remove any extended ACL information
echo | aclput /var/spool/cron/atjobs
#; remove other access from all
chmod -R o= /var/spool/cron/atjobs
#; set UID:GID to bin:cron to `/var/spool/cron/atjobs` and correct modes on directory
chown bin:cron /var/spool/cron/atjobs
#; remove world access on directory and files within directory
chmod -R o= /var/spool/cron/atjobs
#; add or update entry in TCB
trustchk -a /var/spool/cron/atjobs size=VOLATILE >/dev/null 2>&1 || trustchk -u /var/spool/cron/atjobs owner=bin group=cron mode=770
```

## 4.1.2.10 Ensure all directories in root PATH access are configured

Level: L1

Search and report on group or world writable directories in root's PATH. The command
must be run as the root user. The script below traverses up each individual directory
PATH, ensuring that all directories are not group/world writable and that they are owned
by root or the bin user:

```text
echo "/:${PATH}" | tr ':' '\n' | grep "^/" | sort -u | while read DIR
do
DIR=${DIR:-$(pwd)}
print "Checking ${DIR}"
while [[ -d ${DIR} ]]
do
[[ "$(ls -ld ${DIR})" = @(d???????w? *) ]] && print " WARNING ${DIR} is world writable" || print " ${DIR} is not world writable"
[[ "$(ls -ld ${DIR})" = @(d????w???? *) ]] && print " WARNING ${DIR} is group writable" || print " ${DIR} is not group writable"
[[ "$(ls -ld ${DIR} |awk '{print $3}')" != @(root|bin) ]] && print " WARNING ${DIR} is not owned by root or bin"
DIR=${DIR%/*}
done
done
```

NOTE: Review the output and manually change the directories, if possible. Directories
which are group and/or world writable are marked with "WARNING"
To manually change permissions on the directories:
To remove group writable access:

```text
chmod g-w <dir name>
```

To remove world writable access:

```text
chmod o-w <dir name>
```

To remove both group and world writable access:

```text
chmod go-w <dir name>
```

To change the owner of a directory:

```text
chown <owner> <dir name>
```

To fully automate the PATH directory permission changes execute the following code as
the root user:

```text
echo "/:${PATH}" | tr ':' '\n' | grep "^/" | sort -u | while read DIR
do
DIR=${DIR:-$(pwd)}
while [[ -d ${DIR} ]]
do
[[ "$(ls -ld ${DIR})" = @(d???????w? *) ]] && chmod o-w ${DIR} && print "Removing world write from ${DIR}"
[[ "$(ls -ld ${DIR})" = @(d????w???? *) ]] && chmod g-w ${DIR} && print "Removing group write from ${DIR}"
DIR=${DIR%/*}
done
done
```

## 4.1.2.11 Ensure root user has a dedicated home directory

Level: L1

Create a new home directory for the root user

```text
mkdir /root
```

Set ownership and permissions on this directory

```text
chown root:system /root
chmod 0700 /root
```

Update the home directory for the root user

```text
chuser home=/root root
```

Move any necessary configuration files or directories to this new directory

## 4.2.1 Ensure NIS client is not installed

Level: L1

Ensure that all of the NIS daemons are inactive:

```text
stopsrc -g yp
```

De-install the NIS client software:

```text
installp -u bos.net.nis.client
```

## 4.2.2 Ensure NIS server services are not in use

Level: L1

Ensure that all of the NIS daemons are inactive:

```text
stopsrc -g yp
```

De-install the NIS server software:

```text
installp -u bos.net.nis.server
```

- OR -
- IF - the NIS server package is required as a dependency, or NIS must be used in the
environment, and is approved by local site policy:
Ensure that all of the NIS daemons are inactive:

```text
stopsrc -g yp
```

De-install the NIS server software:

```text
installp -u bos.net.nis.server
```

Create and secure the /var/yp/securenets file (if it does not already exist):

```text
touch /var/yp/securenets
chmod u=rw,go= /var/yp/securenets
chown root:system /var/yp/securenets
```

Edit the file:

```text
vi /var/yp/securenets
```

Add the allowed subnets:

```text
255.255.255.0 128.311.10.0
```

NOTE: The format of the file is netmask netaddr as shown in the example above.
Explicitly define all valid network subnets (one entry per line).
Stop and start NIS to implement the configuration changes:

```text
stopsrc -g yp
startsrc -g yp
```

## 4.2.3 Ensure legacy NIS markers are removed

Level: L1

Examine the /etc/passwd and /etc/group files:

```text
grep "^+" /etc/passwd /etc/group
```

If the above command yields output, delete the + line:

```text
vi /etc/passwd
vi /etc/group
```

## 4.2.4 Ensure all entries in /etc/hosts.equiv are removed

Level: L2

Remove all entries from the /etc/hosts.equiv file:

```text
sed '/^\s*$/d; s/^\(\s*[^#].*\)/#\1/' /etc/hosts.equiv > /etc/hosts.equiv.work
mv hosts.equiv.work hosts.equiv
chown root:system /etc/hosts.equiv
chmod 644 /etc/hosts.equiv
```

Note: the above command removes blank lines and comments out any non commented
entries.

## 4.2.5 Ensure that host based authentication files are not present

Level: L2

Remove the.rhosts and .netrc files from all user home directories:

```text
find / \( -fstype jfs -o -fstype jfs2 \) -name ".netrc" -exec rm {} \;
find / \( -fstype jfs -o -fstype jfs2 \) -name ".rhosts" -exec rm {} \;
find / \( -fstype jfs -o -fstype jfs2 \) -name ".shosts" -exec rm {} \;
```

## 4.2.6 Ensure legacy remote daemon support is not available

Level: L1

Use the following script to disable the files in these packages:
Note: In this script, disable means chmod 0 ...; Remove any ACL; and update any
entries in the TCB rather then remove entries.

```text
for fileset in bos.net.tcp.rcmd_server bos.net.tcp.rcmd
do
  lslpp -L ${fileset} >/dev/null 2>&1
  if [[ $? -eq 0 ]] then
    lslpp -f ${fileset} | /usr/bin/egrep "^ +\/" | while read command rest
    do
      # aclput will also do a classic chmod on the standard file mode bits
      /usr/bin/aclput </dev/null ${command}
      /usr/sbin/chtcb off ${command}
      # if in the TSD as a privileged command - make sure accessauths attribute is cleare
      lssecattr -c ${command} && setsecattr -c accessauths= ${command}
      # ignore errors, if any, when the file is not already in the TSD
      # Note: trustchk does not (always) update the attribute 'accessauths'. Ignore this if it occurs
      trustchk -u ${command} mode accessauths
    done
  # update the kernal security tables
  setkst
  fi
done
```

## 4.2.7 Ensure snmpd is not installed

Level: L1

Execute the following command:

```text
installp -ug bos.net.tcp.snmp bos.net.tcp.snmpd
```

## 4.3.1.1 Ensure writesrv service is not in use

Level: L1

Use the chitab command to disable the writesrv start-up script in /etc/inittab:
Note: Do not use the rmitab to remove the writesrv start-up script from /etc/inittab
as it may return during a update.

```text
/usr/sbin/chitab "writesrv:23456789:off:/usr/bin/startsrc -swritesrv"
```

Use stopsrc to ensure that writesrv is not running

```text
/usr/bin/stopsrc -s writesrv
```

## 4.3.1.2 Ensure dt service is not in use

Level: L1

In /etc/inittab, remove the dt and dt_nogb entries:

```text
rmitab dt
rmitab dt_nogb
```

## 4.3.1.3 Ensure piobe service is not in use

Level: L1

In /etc/inittab, remove the piobe entry:

```text
rmitab piobe
```

## 4.3.1.4 Ensure qdaemon service is not in use

Level: L1

In /etc/inittab, remove the qdaemon entry:

```text
rmitab qdaemon
```

## 4.3.1.5 Ensure rcnfs service is not in use

Level: L1

Use the chitab command to disable the NFS start-up script in /etc/inittab:
Note: Do not use the rmitab to remove the NFS start-up script from /etc/inittab as
it may return during a update.

```text
chitab "rcnfs:23456789:off:/etc/rc.nfs > /dev/console 2>&1 # Start NFS Daemons"
```

Also, to be certain NFS and NIS related services have been stopped - execute the
following script:

```text
/etc/nfs.clean
```

## 4.3.1.6 Ensure snapp is not installed

Level: L1

Remove the software

```text
installp -u bos.net.snapp
```

## 4.3.1.7 Ensure NIM master is not installed

Level: L1

Remove the software

```text
installp -u bos.sysmgt.nim.master bos.sysmgt.nim.spot
```

## 4.3.2.1 Ensure inetd daemon is disabled when no additional services are required

Level: L1

Review any active inetd services:

```text
refresh -s inetd
lssrc -ls inetd
```

NOTE: If there are active services and the services are required, do not disable inetd.
Skip to the next section and consider the implementation of TCP Wrappers to secure
access to these active services. If the active services are not required disable them via
the chsubserver command.
Disable inetd if there are no active services:

```text
chrctcp -d inetd
stopsrc -s inetd
```

## 4.3.2.2 Ensure dhcp client services are not in use

Level: L1

Run the following command to remove the software:

```text
# /usr/sbin/installp -u bos.net.tcp.dhcp bos.net.tcp.client
```

- OR -
- IF - the bos.net.tcp.dhcp fileset is required as a dependency:
Run the following script to stop and disable dhcpcd and dhcpcd6

```text
#!/usr/bin/ksh
DAEMONS="dhcpcd dhcpcd6"
for l_daemon in $DAEMONS;
do
  /usr/sbin/chrctcp -d $l_daemon
  /usr/bin/stopsrc -s $l_daemon
done
```

## 4.3.2.3 Ensure dhcp relay services are not in use

Level: L1

Run the following command to remove the software:

```text
# /usr/sbin/installp -u bos.net.tcp.dhcpd bos.net.tcp.server
```

- OR -
- IF - the bos.net.tcp.dhcpd fileset is required as a dependency:
Run the following script to stop and disable dhcprd

```text
#!/usr/bin/ksh
DAEMONS="dhcprd"
for l_daemon in $DAEMONS;
do
  /usr/sbin/chrctcp -d $l_daemon
  /usr/bin/stopsrc -s $l_daemon
done
```

## 4.3.2.4 Ensure dhcp server services are not in use

Level: L1

Run the following command to remove the software:

```text
# /usr/sbin/installp -u bos.net.tcp.dhcpd bos.net.tcp.server
```

- OR -
- IF - the bos.net.tcp.dhcpd fileset is required as a dependency:
Run the following script to stop and disable dhcpsd

```text
#!/usr/bin/ksh
DAEMONS="dhcpsd"
for l_daemon in $DAEMONS;
do
  /usr/sbin/chrctcp -d $l_daemon
  /usr/bin/stopsrc -s $l_daemon
done
```

## 4.3.2.5 Ensure gated is not in use

Level: L1

Run the following command to remove the software:

```text
# /usr/sbin/installp -u bos.net.tcp.gated bos.net.tcp.server
```

- OR -
- IF - the bos.net.tcp.gated fileset is required as a dependency:
Run the following script to stop and disable gated

```text
#!/usr/bin/ksh
DAEMONS="gated"
for l_daemon in $DAEMONS;
do
  /usr/sbin/chrctcp -d $l_daemon
  /usr/bin/stopsrc -s $l_daemon
done
```

## 4.3.2.6 Ensure hostmibd is not in use

Level: L1

Run the following command to remove the software:

```text
# /usr/sbin/installp -u bos.net.tcp.snmpd bos.net.tcp.server
```

- OR -
- IF - the bos.net.tcp.snmpd fileset is required as a dependency:
Run the following script to stop and disable hostmibd

```text
#!/usr/bin/ksh
DAEMONS="hostmibd"
for l_daemon in $DAEMONS;
do
  /usr/sbin/chrctcp -d $l_daemon
  /usr/bin/stopsrc -s $l_daemon
done
```

## 4.3.2.7 Ensure multicast routing is not in use

Level: L2

Run the following script to stop and disable mrouted

```text
#!/usr/bin/ksh
DAEMONS="mrouted"
for l_daemon in $DAEMONS;
do
  /usr/sbin/chrctcp -d $l_daemon
  /usr/bin/stopsrc -s $l_daemon
done
```

NOTE: mrouted is provided by bos.net.tcp.server_core so it is not possible to
remove this fileset.

## 4.3.2.8 Ensure dns server services are not in use

Level: L1

Run the following command to remove the software:

```text
# /usr/sbin/installp -u bos.net.tcp.bind bos.net.tcp.server bind.rte
```

- OR -
- IF - the bos.net.tcp.bind or bind.rte filesets are required as a dependency:
Run the following script to stop and disable named

```text
#!/usr/bin/ksh
DAEMONS="named"
for l_daemon in $DAEMONS;
do
  /usr/sbin/chrctcp -d $l_daemon
  /usr/bin/stopsrc -s $l_daemon
done
```

## 4.3.2.9 Ensure portmap is not in use

Level: L1

• Review any active RPC services:

```text
rpcinfo -p localhost
```

• Run the program above (in Audit) with the argument fix
• check exit status (should be 0)

## 4.3.2.10 Ensure routed is not in use

Level: L1

Run the following script to stop and disable routed

```text
#!/usr/bin/ksh
DAEMONS="routed"
for l_daemon in $DAEMONS;
do
  /usr/sbin/chrctcp -d $l_daemon
  /usr/bin/stopsrc -s $l_daemon
done
```

NOTE: routed is provided by bos.net.tcp.server_core so it is not possible to
remove this fileset.

## 4.3.2.11 Ensure rwhod is not in use

Level: L1

Run the following command to remove the software:

```text
# /usr/sbin/installp -u bos.net.tcp.rcmd_server bos.net.tcp.server
```

- OR -
- IF - the bos.net.tcp.rcmd_server fileset is required as a dependency:
Run the following script to stop and disable rwhod

```text
#!/usr/bin/ksh
DAEMONS="rwhod"
for l_daemon in $DAEMONS;
do
  /usr/sbin/chrctcp -d $l_daemon
  /usr/bin/stopsrc -s $l_daemon
done
```

## 4.3.2.12 Ensure sendmail is not in use

Level: L1

Run the following command to remove the software:

```text
# /usr/sbin/installp -u bos.net.tcp.sendmail bos.net.tcp.server
```

- OR -
- IF - the bos.net.tcp.sendmail fileset is required as a dependency:
Run the following script to stop and disable sendmail

```text
#!/usr/bin/ksh
DAEMONS="sendmail"
for l_daemon in $DAEMONS;
do
  /usr/sbin/chrctcp -d $l_daemon
  /usr/bin/stopsrc -s $l_daemon
done
```

## 4.3.2.13 Ensure timed is not in use

Level: L1

Run the following command to remove the software:

```text
# /usr/sbin/installp -u bos.net.tcp.timed bos.net.tcp.server
```

- OR -
- IF - the bos.net.tcp.timed fileset is required as a dependency:
Run the following script to stop and disable timed

```text
#!/usr/bin/ksh
DAEMONS="timed"
for l_daemon in $DAEMONS;
do
  /usr/sbin/chrctcp -d $l_daemon
  /usr/bin/stopsrc -s $l_daemon
done
```

## 4.3.3.1 Ensure autoconf6 is not in use

Level: L1

In /etc/rc.tcpip, comment out the autoconf6 entry:

```text
chrctcp -d autoconf6
```

## 4.3.3.2 Ensure ndpd-host is not in use

Level: L1

In /etc/rc.tcpip, comment out the ndpd-host entry:

```text
chrctcp -d ndpd-host
```

## 4.3.3.3 Ensure ndpd-router is not in use

Level: L1

In /etc/rc.tcpip, comment out the ndpd-router entry:

```text
chrctcp -d ndpd-router
```

## 4.3.4.1 Ensure bootps daemon is not in use

Level: L1

In /etc/inetd.conf, comment out the bootps entry and refresh the inetd process:

```text
chsubserver -r inetd -C /etc/inetd.conf -d  -v 'bootps' -p udp
lssrc -s inetd && refresh -s inetd
```

## 4.3.4.2 Ensure chargen daemon is not in use

Level: L1

In /etc/inetd.conf, comment out the chargen entry and refresh the inetd process:

```text
chsubserver -r inetd -C /etc/inetd.conf -d  -v 'chargen' -p udp
lssrc -s inetd && refresh -s inetd
```

## 4.3.4.3 Ensure comsat daemon is not in use

Level: L1

In /etc/inetd.conf, comment out the comsat entry and refresh the inetd process:

```text
chsubserver -r inetd -C /etc/inetd.conf -d  -v 'comsat' -p udp
lssrc -s inetd && refresh -s inetd
```

## 4.3.4.4 Ensure daytime daemon is not in use

Level: L1

In /etc/inetd.conf, comment out the daytime entry and refresh the inetd process:

```text
chsubserver -r inetd -C /etc/inetd.conf -d  -v 'daytime' -p tcp
chsubserver -r inetd -C /etc/inetd.conf -d  -v 'daytime' -p udp
lssrc -s inetd && refresh -s inetd
```

## 4.3.4.5 Ensure discard daemon is not in use

Level: L1

In /etc/inetd.conf, comment out the discard entry and refresh the inetd process:

```text
chsubserver -r inetd -C /etc/inetd.conf -d  -v 'discard' -p udp
lssrc -s inetd && refresh -s inetd
```

## 4.3.4.6 Ensure echo daemon is not in use

Level: L1

In /etc/inetd.conf, comment out the echo entry and refresh the inetd process:

```text
chsubserver -r inetd -C /etc/inetd.conf -d  -v 'echo' -p tcp
chsubserver -r inetd -C /etc/inetd.conf -d  -v 'echo' -p udp
lssrc -s inetd && refresh -s inetd
```

## 4.3.4.7 Ensure exec daemon is not in use

Level: L1

In /etc/inetd.conf, comment out the exec entry:

```text
chsubserver -r inetd -C /etc/inetd.conf -d  -v 'exec' -p 'tcp6'
refresh -s inetd
```

## 4.3.4.8 Ensure finger daemon is not in use

Level: L1

In /etc/inetd.conf, comment out the finger entry and refresh the inetd process:

```text
chsubserver -r inetd -C /etc/inetd.conf -d  -v 'finger' -p tcp
lssrc -s inetd && refresh -s inetd
```

## 4.3.4.9 Ensure ftpd daemon is not in use

Level: L1

In /etc/inetd.conf, comment out the ftp entry:

```text
chsubserver -r inetd -C /etc/inetd.conf -d  -v 'ftp' -p 'tcp6'
refresh -s inetd
```

## 4.3.4.10 Ensure imap2 daemon is not in use

Level: L1

In /etc/inetd.conf, comment out the imap2 entry and refresh the inetd process:

```text
chsubserver -r inetd -C /etc/inetd.conf -d  -v 'imap2' -p tcp
lssrc -s inetd && refresh -s inetd
```

## 4.3.4.11 Ensure instsrv daemon is not in use

Level: L1

In /etc/inetd.conf, comment out the instsrv entry:

```text
chsubserver -r inetd -C /etc/inetd.conf -d  -v 'instsrv' -p 'tcp'
refresh -s inetd
```

## 4.3.4.12 Ensure klogin daemon is not in use

Level: L1

In /etc/inetd.conf, comment out the klogin entry and refresh the inetd process:

```text
chsubserver -r inetd -C /etc/inetd.conf -d  -v 'klogin' -p tcp
lssrc -s inetd && refresh -s inetd
```

## 4.3.4.13 Ensure kshell daemon is not in use

Level: L1

In /etc/inetd.conf, comment out the kshell entry and refresh the inetd process:

```text
chsubserver -r inetd -C /etc/inetd.conf -d  -v 'kshell' -p tcp
lssrc -s inetd && refresh -s inetd
```

## 4.3.4.14 Ensure netstat daemon is not in use

Level: L1

In /etc/inetd.conf, comment out the netstat entry:

```text
chsubserver -r inetd -C /etc/inetd.conf -d  -v 'netstat' -p 'tcp'
refresh -s inetd
```

## 4.3.4.15 Ensure ntalk daemon is not in use

Level: L1

In /etc/inetd.conf, comment out the ntalk entry and refresh the inetd process:

```text
chsubserver -r inetd -C /etc/inetd.conf -d  -v 'ntalk' -p udp
lssrc -s inetd && refresh -s inetd
```

## 4.3.4.16 Ensure pcnfsd daemon is not in use

Level: L1

In /etc/inetd.conf, comment out the pcnfsd entry and refresh the inetd process:

```text
chsubserver -r inetd -C /etc/inetd.conf -d  -v 'pcnfsd' -p udp
lssrc -s inetd && refresh -s inetd
```

## 4.3.4.17 Ensure pop3 daemon is not in use

Level: L1

In /etc/inetd.conf, comment out the pop3 entry and refresh the inetd process:

```text
chsubserver -r inetd -C /etc/inetd.conf -d  -v 'pop3' -p tcp
lssrc -s inetd && refresh -s inetd
```

## 4.3.4.18 Ensure rexd daemon is not in use

Level: L1

Use chsubserver to disable this service in /etc/inetd.conf:

```text
chsubserver -r inetd -C /etc/inetd.conf -d -v 'rexd' -p 'tcp'
refresh -s inetd
```

## 4.3.4.19 Ensure rlogin daemon is not in use

Level: L1

In /etc/inetd.conf, comment out the rlogin entry and refresh the inetd process:

```text
# /usr/sbin/chsubserver -r inetd -C /etc/inetd.conf -d  -v 'login' -p tcp6
# /usr/bin/lssrc -s inetd && refresh -s inetd
```

## 4.3.4.20 Ensure rquotad daemon is not in use

Level: L1

Use chsubserver to disable this service in /etc/inetd.conf and if running, refresh inetd:

```text
chsubserver -r inetd -C /etc/inetd.conf -d -v 'rquotad' -p 'udp'
refresh -s inetd
```

## 4.3.4.21 Ensure rstatd daemon is not in use

Level: L1

In /etc/inetd.conf, comment out the rstatd entry and refresh the inetd process:

```text
chsubserver -r inetd -C /etc/inetd.conf -d  -v 'rstatd' -p udp
lssrc -s inetd && refresh -s inetd
```

## 4.3.4.22 Ensure rsync daemon is not in use

Level: L1

Run the following command to remove the software:

```text
# /usr/sbin/installp -u rsync.rte
```

- OR -
- IF - the rsync.rte fileset is required as a dependency, or the rsync client is required:
In /etc/inetd.conf, comment out the rsync entry:

```text
chsubserver -r inetd -C /etc/inetd.conf -d  -v 'rsync' -p 'tcp'
refresh -s inetd
```

## 4.3.4.23 Ensure rusersd daemon is not in use

Level: L1

Use chsubserver to disable this service in /etc/inetd.conf:

```text
chsubserver -r inetd -C /etc/inetd.conf -d -v 'rusersd' -p 'udp'
refresh -s inetd
```

## 4.3.4.24 Ensure rwalld daemon is not in use

Level: L1

Use chsubserver to disable this service in /etc/inetd.conf:

```text
chsubserver -r inetd -C /etc/inetd.conf -d -v 'rwalld' -p 'udp'
refresh -s inetd
```

## 4.3.4.25 Ensure shell daemon is not in use

Level: L1

Use chsubserver to disable this service in /etc/inetd.conf:

```text
chsubserver -r inetd -C /etc/inetd.conf -d -v 'shell' -p 'tcp6'
refresh -s inetd
```

## 4.3.4.26 Ensure sprayd daemon is not in use

Level: L1

In /etc/inetd.conf, comment out the sprayd entry and refresh the inetd process:

```text
chsubserver -r inetd -C /etc/inetd.conf -d  -v 'sprayd' -p udp
lssrc -s inetd && refresh -s inetd
```

## 4.3.4.27 Ensure talk daemon is not in use

Level: L1

Use chsubserver to disable this service in /etc/inetd.conf:

```text
chsubserver -r inetd -C /etc/inetd.conf -d -v 'talk' -p 'udp'
refresh -s inetd
```

## 4.3.4.28 Ensure telnetd daemon is not in use

Level: L1

In /etc/inetd.conf, comment out the telnet entry:

```text
chsubserver -r inetd -C /etc/inetd.conf -d  -v 'telnet' -p 'tcp6'
refresh -s inetd
```

## 4.3.4.29 Ensure tftpd daemon is not in use

Level: L1

Use chsubserver to disable this service in /etc/inetd.conf:

```text
chsubserver -r inetd -C /etc/inetd.conf -d -v 'tftp' -p 'udp6'
refresh -s inetd
```

## 4.3.4.30 Ensure time daemon is not in use

Level: L1

Use chsubserver to disable this service in /etc/inetd.conf:

```text
chsubserver -r inetd -C /etc/inetd.conf -d -v 'time' -p 'tcp'
chsubserver -r inetd -C /etc/inetd.conf -d -v 'time' -p 'udp'
refresh -s inetd
```

## 4.3.4.31 Ensure uucp daemon is not in use

Level: L1

Use chsubserver to disable this service in /etc/inetd.conf:

```text
chsubserver -r inetd -C /etc/inetd.conf -d -v 'uucp' -p 'tcp'
refresh -s inetd
```

## 4.3.4.32 Ensure xmquery daemon is not in use

Level: L1

Use chsubserver to disable this service in /etc/inetd.conf:

```text
chsubserver -r inetd -C /etc/inetd.conf -d -v 'xmquery' -p 'udp'
refresh -s inetd
```

## 4.4.1.1 Ensure NFS client mounts are disabled in /etc/filesystems

Level: L1

Ensure that there are no current NFS client mounts:

```text
mount |grep "nfs"
cat /etc/filesystems |grep "nfs"
```

The above commands should yield no output.
Stop NFS services:

```text
stopsrc -g nfs
```

## 4.4.1.2 Ensure NFS server services are not in use

Level: L1

Ensure that there are no current NFS exports:

```text
cat /etc/exports
```

The above command should yield no output. Or the file should not exist.
De-install the NFS sever software:

```text
installp -u bos.net.nfs.server
```

If there was an empty /etc/exports file, remove it:

```text
rm /etc/exports
```

## 4.4.1.3 Ensure NFS client mounts include nosuid and nodev options

Level: L1

For each NFS mount, disable suid programs and device access. List the current NFS
mounts:

```text
lsnfsmnt -l | /usr/bin/egrep -v "^Name" | /usr/bin/grep -v "nosuid" | while read remote server mntpnt rest; do
 chnfsmnt -d ${remote} -f ${mntpnt} -h ${server} -y -z
done
lsnfsmnt -l | /usr/bin/egrep -v "^Name" | /usr/bin/grep -v "nodev" | while read remote server mntpnt rest; do
 chnfsmnt -d ${remote} -f ${mntpnt} -h ${server} -y -z
done
```

NOTE: The NFS mount needs is re-mounted automatically by chnfsmnt. NOTE: The
second loop might not do anything as both loops set both nosuid (-y) and nodev (-z)

## 4.4.1.4 Ensure localhost aliases do not exist in /etc/exports

Level: L1

Remove any reference to localhost or localhost aliases in /etc/exports: Review the
content of /etc/exports and check for localhost or localhost aliases:

```text
cat /etc/exports
```

NOTE: If instances of localhost or localhost aliases are found, edit the file and remove
them. Create a copy of /etc/exports:

```text
cp -p /etc/exports /etc/exports.pre_cis
```

Edit the file:

```text
vi /etc/exports
```

Edit the relevant NFS exports to remove the localhost access, for example:

```text
/nfsexport sec=sys,rw,access=localhost:testserver
```

If /etc/exports is updated, as localhost references have been removed, update the
current NFS export options:

```text
exportfs -a
```

## 4.4.1.5 Ensure NFS exports use allow lists

Level: L2

Ensure that all exports defined in /etc/exports have explicit client access options
which clearly define the host or hosts allowed access: Review the content of
/etc/exports and that all exports have explicit access lists:

```text
showmount -e | grep "(everyone)"
```

Ensure that each NFS export has an explicit access line, for example, modify:

```text
/export/repo             (everyone)
```

to:

```text
/export/repo             x071
```

• The option -c is used to specify clients permitted access:

```text
chnfsexp -d /export/repo -c x071
```

## 4.4.1.6 Ensure access by root over nfs is disabled or blocked

Level: L1

To change this value for all failing NFS exported filesystems:

```text
lsnfsexp | grep -v 'anon=-1' | grep anon= | while read fs rest; do
 chnfsexp -d ${fs} -a -2
done
```

• The command chnfsexp re-exports the file or directory with the new settings
active.

## 4.4.1.7 Ensure secure RPC authentication is enabled

Level: L2

Use chnfsexp to change/validate this value for all NFS exported filesystems:

```text
chnfsexp -d <fs> -S <sec>
```

The available security method options are:
• sys - UNIX authentication
• dh - DES authentication
• none - Use the anonymous ID if it has a value other than -1
• krb5 - Kerberos. Authentication only
• krb5i - Kerberos. Authentication and integrity
• krb5p - Authentication, integrity, and privacy
Once all exported filesystems have been successfully validated or changed, re-export
the filesystems and directories to activate the new options:

```text
exportfs -a
```

## 4.4.2.1 Ensure File System Level encryption is enabled

Level: L2

There are two pre-requisite requirements for EFS, it requires RBAC and the installation
of the CLiC cryptographic fileset. The fileset is located on the expansion pack, shipped
with the AIX media.
Place the CLiC software into a convenient location, such as /tmp and install via:

```text
/usr/lib/instl/sm_inst installp_cmd -a -Q -d /tmp -f clic.rte -c -N -g -X -G -Y
```

NOTE: If the software is not located in /tmp, reflect the actual location in the command
above.
Load the CLiC kernel extension:

```text
/usr/lib/methods/loadkclic
```

As the EFS administrator, create the initial keystore. This is typically the root user:

```text
efsenable -a
```

An EFS enabled filesystem can be created with the following command:

```text
chfs -v jfs2 -g <vg_name> -m <filesystem> -a size=<size> -a efs=yes
```

To enable EFS for an existing filesystem:

```text
chfs -a efs=yes <filesystem>
```

To encrypt a file, load your keystore via:

```text
efskeymgr -o ksh
```

Then encrypt via:

```text
efsmgr -c AES_192_ECB -e <filename>
```

To decrypt:

```text
efsmgr -d <filename>
```

Further details regarding planning and implementation of EFS can be found within the
IBM AIX 7.1 Infocentre:
https://www.ibm.com/docs/en/aix/7.1?topic=system-efs-encrypted-file
NOTE: The configuration of EFS is completely dependent on the unique requirements
of a given environment.

## 4.4.3.1 Ensure only / permits device files.

Level: L1

• The following command remounts filesystems with 'nodev' added:

```text
mount | grep jfs | /usr/bin/egrep -v "/dev/hd4|nodev" | while read lv fs jfs m d t options
do
mount -o remount,${options},nodev $fs
done
```

• The following command updates the stanza in /etc/filesystems

```text
lsfs | grep jfs | /usr/bin/egrep -v "/dev/hd4|nodev" | while read lv node fs jfs size options rest
do
if [ ${options} == "--" ];  then
  chfs -a options=nodev $fs
else
  chfs -a options=${options},nodev $fs
fi
done
```

## 4.5.1 Ensure sockthresh is configured

Level: L1

Run the following command to set the sockthresh entry:

```text
no -p -o sockthresh=60
```

## 4.5.2 Ensure bcastping is disabled

Level: L1

Run the following command to set the bcastping entry:

```text
no -p -o bcastping=0
```

## 4.5.3 Ensure clean_partial_conns is enabled

Level: L1

Run the following command to set the clean_partial_conns entry:

```text
no -p -o clean_partial_conns=1
```

## 4.5.4 Ensure directed_broadcast is disabled

Level: L1

Run the following command to set the directed_broadcast entry:

```text
no -p -o directed_broadcast=0
```

## 4.5.5 Ensure icmpaddressmask is disabled

Level: L1

Run the following command to set the icmpaddressmask entry:

```text
no -p -o icmpaddressmask=0
```

## 4.5.6 Ensure ipforwarding is disabled

Level: L1

Run the following command to set the ipforwarding entry:

```text
no -p -o ipforwarding=0
```

## 4.5.7 Ensure ip6forwarding is disabled

Level: L1

Run the following command to set the ip6forwarding entry:

```text
no -p -o ip6forwarding=0
```

## 4.5.8 Ensure ipignoreredirects is enabled

Level: L1

Run the following command to set the ipignoreredirects entry:

```text
no -p -o ipignoreredirects=1
```

## 4.5.9 Ensure ipsendredirects is disabled

Level: L1

Run the following command to set the ipsendredirects entry:

```text
no -p -o ipsendredirects=0
```

## 4.5.10 Ensure ipsrcrouteforward is disabled

Level: L1

Run the following command to set the ipsrcrouteforward entry:

```text
no -p -o ipsrcrouteforward=0
```

## 4.5.11 Ensure ipsrcrouterecv is disabled

Level: L1

Run the following command to set the ipsrcrouterecv entry:

```text
no -p -o ipsrcrouterecv=0
```

## 4.5.12 Ensure ipsrcroutesend is disabled

Level: L1

Run the following command to set the ipsrcroutesend entry:

```text
no -p -o ipsrcroutesend=0
```

## 4.5.13 Ensure ip6srcrouteforward is disabled

Level: L1

Run the following command to set the ip6srcrouteforward entry:

```text
no -p -o ip6srcrouteforward=0
```

## 4.5.14 Ensure nfs_use_reserved_ports is enabled

Level: L1

Run the following commands to set the portcheck and nfs_use_reserved_ports
entries:

```text
nfso -p -o portcheck=1
nfso -p -o nfs_use_reserved_ports=1
```

## 4.5.15 Ensure nonlocsrcroute is disabled

Level: L1

Run the following command to set the nonlocsrcroute entry:

```text
no -p -o nonlocsrcroute=0
```

## 4.5.16 Ensure tcp_pmtu_discover is disabled

Level: L1

Run the following command to set the tcp_pmtu_discover entry:

```text
no -p -o tcp_pmtu_discover=0
```

## 4.5.17 Ensure tcp_tcpsecure is configured

Level: L1

Run the following command to set the tcp_tcpsecure entry:

```text
no -p -o tcp_tcpsecure=7
```

## 4.5.18 Ensure udp_pmtu_discover is disabled

Level: L1

Run the following command to set the udp_pmtu_discover entry:

```text
no -p -o udp_pmtu_discover=0
```

## 4.5.19 Ensure icmptimestamp is disabled

Level: L1

Run the following command to set the icmptimestamp entry:

```text
no -p -o icmptimestamp=0
```

## 4.6.1.1 Ensure CDE is not installed

Level: L1

Identity if CDE is already installed:

```text
lslpp -L |grep -i X11.Dt
```

If there are CDE filesets installed - de-install them if CDE is not required. For each
fileset preview the de-installation:

```text
installp -up <fileset name>
```

Review the fileset removal preview output, paying particular attention to the other pre-
requisites that will also be removed. Typically only X11.Dt filesets should be de-
installed as pre-requisites. Once reviewed, de-install the fileset and pre-requisites:

```text
installp -ug <fileset name>
```

NOTE: Repeat until all CDE related filesets are de-installed

## 4.6.1.2 Ensure the cmsd service is not available

Level: L1

In /etc/inetd.conf, comment out the cmsd entry:

```text
chsubserver -r inetd -C /etc/inetd.conf -d  -v 'cmsd' -p 'sunrpc_udp' refresh -s inetd
```

## 4.6.1.3 Ensure dtlogin service is not available

Level: L1

Disable CDE start up:

```text
/usr/dt/bin/dtconfig -d
```

End any current instances:

```text
/usr/dt/bin/dtconfig -kill
```

NOTE: If CDE is not installed the command will not be found

## 4.6.1.4 Ensure dtspc is not available

Level: L1

In /etc/inetd.conf, comment out the dtspc entry:

```text
chsubserver -r inetd -C /etc/inetd.conf -d  -v 'dtspc' -p 'tcp'
```

## 4.6.1.5 Ensure CDE daemons have sgid and suid mode disabled

Level: L1

Remove the suid/sgid from the following CDE binaries:

```text
chmod ug-s /usr/dt/bin/dtaction
chmod ug-s /usr/dt/bin/dtappgather
chmod ug-s /usr/dt/bin/dtprintinfo
chmod ug-s /usr/dt/bin/dtsession
```

## 4.6.1.6 Ensure CDE remote GUI login is disabled

Level: L1

Copy /usr/dt/config/Xconfig to /etc/dt/config if it does not already exist:

```text
ls -l /etc/dt/config/Xconfig
```

If the file does not exist, create it:

```text
mkdir -p /etc/dt/config
cp /usr/dt/config/Xconfig /etc/dt/config
```

Disable remote X sessions from being started:

```text
vi /etc/dt/config/Xconfig
```

Replace:

```text
#  Dtlogin.requestPort:       0
```

With:

```text
Dtlogin.requestPort:       0
```

## 4.6.1.7 Ensure CDE screensaver lock is enabled

Level: L1

Set the default timeout parameters dtsession*saverTimeout: and
dtsession*lockTimeout:

```text
for file in /usr/dt/config/*/sys.resources; do
  etc_file=`echo $file | sed -e s/usr/etc/`
  echo "\nupdating config file "$etc_file"..."
  if [[ ! -f $etc_file ]]; then
    dir=`dirname $file | sed -e s/usr/etc/`
    mkdir -p $dir
    cp $file $etc_file
  fi
  cp $etc_file $etc_file.bak
  grep -v 'dtsession\*saverTimeout:' $etc_file > $etc_file.sav
  grep -v 'dtsession\*lockTimeout:' $etc_file.sav > $etc_file
  echo 'dtsession*saverTimeout: 15' >> $etc_file
  echo 'dtsession*lockTimeout: 15' >> $etc_file
  rm $etc_file.sav
done
```

## 4.6.1.8 Ensure CDE login screen hostname is masked

Level: L1

Copy the files from /usr/dt/config/*/Xresources to
/etc/dt/config/*/Xresources and add the Dtlogin*greeting.labelString and
Dtlogin*greeting.persLabelString parameters to all copied Xresources files:

```text
for file in /usr/dt/config/*/Xesources; do
  etc_file=`echo $file | sed -e s/usr/etc/`
  echo "\nupdating config file "$etc_file"..."
  if [[ ! -f $etc_file ]]; then
    dir=`dirname $file | sed -e s/usr/etc/`
    mkdir -p $dir
    cp $file $etc_file
  fi
  WARN="Authorized uses only. All activity may be monitored and reported."
  cp $etc_file $etc_file.bak
  grep -v 'Dtlogin\*greeting.labelString:' $etc_file > $etc_file.sav
  grep -v 'Dtlogin\*greeting.persLabelString:' $etc_file.sav > $etc_file
  echo "Dtlogin*greeting.labelString: $WARN" >> $etc_file
  echo "Dtlogin*greeting.persLabelString: $WARN" >> $etc_file
  rm $etc_file.sav
done
  WARN="Authorized uses only. All activity may be monitored and reported."
  echo "Dtlogin*greeting.labelString: $WARN" >> $dir/Xresources
  echo "Dtlogin*greeting.persLabelString: $WARN" >> $dir/Xresources
done
```

## 4.6.1.9 Ensure access to /etc/dt/config/Xconfig is configured

Level: L1

Check to see if the /etc/dt/config/Xconfig exists:

```text
ls -l /etc/dt/config/Xconfig
```

Apply the appropriate ownership and permissions to /etc/dt/config/Xconfig:

```text
chown root:bin /etc/dt/config/Xconfig
chmod go-w /etc/dt/config/Xconfig
```

## 4.6.1.10 Ensure the file /etc/dt/config/Xservers is configured

Level: L1

Check to see if the /etc/dt/config/Xservers exists:

```text
ls -l /etc/dt/config/Xservers
```

If it exists ensure that it is explicitly defined in /etc/dt/config/Xconfig:

```text
vi /etc/dt/config/Xconfig
```

Replace:

```text
Dtlogin*servers:               Xservers
```

With:

```text
Dtlogin*servers: /etc/dt/config/Xservers
```

Apply the appropriate ownership and permissions to /etc/dt/config/Xservers:

```text
chown root:bin /etc/dt/config/Xservers
chmod go-w /etc/dt/config/Xservers
```

## 4.6.1.11 Ensure access to Xresources is configured

Level: L1

Set the appropriate permissions and ownership on all Xresources files:

```text
chown root:sys /etc/dt/config/*/Xresources
chmod u-x,go-wx /etc/dt/config/*/Xresources
```

## 4.6.2.1 Ensure root access to ftpd is disabled

Level: L1

Add root to the /etc/ftpusers file:

```text
echo "root" >> /etc/ftpusers
```

## 4.6.2.2 Ensure ftpd login banner is configured

Level: L1

Ensure that the bos.msg.en_US.net.tcp.client fileset is installed:

```text
lslpp -L "bos.msg.en_US.net.tcp.client"
```

NOTE: If the fileset is not installed, install it from the AIX media or another software
repository. The fileset should reflect the language used on the server.
Once installed set the ftp AUP banner:

```text
dspcat -g /usr/lib/nls/msg/en_US/ftpd.cat > /tmp/ftpd.tmp
sed "s/\"\%s FTP server (\%s) ready.\"/\"\%s Authorized uses only. All activity may be monitored and reported\"/" /tmp/ftpd.tmp > /tmp/ftpd.msg gencat /usr/lib/nls/msg/en_US/ftpd.cat /tmp/ftpd.msg
rm /tmp/ftpd.tmp /tmp/ftpd.msg
```

## 4.6.2.3 Ensure ftpd umask is configured

Level: L1

Set the default umask of the ftp daemon:

```text
[[ $(grep -c "^ftp[[:blank:]]" /etc/inetd.conf) -gt 0 ]] && chsubserver -c -v ftp -p tcp "ftpd -l -u 027" && refresh -s inetd || RC=0
```

NOTE: The umask above restricts write permissions for both group and other. All
access for other is removed.

## 4.6.3.1 Ensure latest version of openssh is installed

Level: L1

Install OpenSSH version 9.9 (or later), depending on package source.
The current version available from IBM via AIX Web Download Pack Programs is
9.9.3015.1000.

## 4.6.3.2 Ensure /etc/shosts.equiv and /etc/rhosts.equiv are removed

Level: L1

Print (for review) and then remove the content of the /etc/[rs]hosts.equiv files:

```text
for file in /etc/[rs]hosts.equiv; do
  print "+++ ${file} +++"
  /usr/bin/cat -n ${file}
  /usr/bin/rm -f ${file}
done
```

## 4.6.3.3 Ensure sftp-server arguments are configured

Level: L1

Edit the /etc/ssh/sshd_config and set the sftp arguments to one of the following:

```text
Subsystem sftp /usr/sbin/sftp-server -u 027 -f AUTH -l INFO
   - OR -
Subsystem sftp /usr/sbin/sftp-server -u 027 -f AUTH -l VERBOSE
   - OR -
Subsystem sftp internal-sftp -u 027 -f AUTH -l INFO
   - OR -
Subsystem sftp internal-sftp -u 027 -f AUTH -l VERBOSE
```

• Re-cycle the sshd daemon to pick up the configuration changes:

```text
# /usr/bin/stopsrc -s sshd; /usr/bin/sleep 5; /usr/bin/startsrc -s sshd
```

## 4.6.3.4 Ensure sshd access is configured

Level: L1

Edit the /etc/ssh/sshd_config file to set one or more of the parameter above any
Match set entries as follows:

```text
AllowUsers <userlist>
-OR-
AllowGroups <grouplist>
-OR-
DenyUsers <userlist>
-OR-
DenyGroups <grouplist>
```

Re-cycle the sshd daemon to pick up the configuration changes:

```text
stopsrc -s sshd
startsrc -s sshd
```

Note: First occurrence of a option takes precedence, Match set statements
withstanding.

## 4.6.3.5 Ensure sshd Banner is configured

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter above any Match set entries as
follows:

```text
Banner /etc/ssh/ssh_banner
```

Re-cycle the sshd daemon to pick up the configuration changes:

```text
stopsrc -s sshd
startsrc -s sshd
```

Note: First occurrence of a option takes precedence, Match set statements
withstanding.
Edit the file being called by the Banner argument with the appropriate contents
according to your site policy.

## 4.6.3.6 Ensure sshd Ciphers are configured

Level: L1

Edit the /etc/ssh/sshd_config file and add/modify the Ciphers line to contain a
comma separated list of the site unapproved (weak) Ciphers preceded with a -:
Example:

```text
Ciphers -3des-cbc,aes128-cbc,aes192-cbc,aes256-cbc,chacha20-poly1305@openssh.com
```

Re-cycle the sshd daemon to pick up the configuration changes:

```text
stopsrc -s sshd
startsrc -s sshd
```

## 4.6.3.7 Ensure sshd HostbasedAuthentication is disabled

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter above any Match entries as
follows:

```text
HostbasedAuthentication no
```

Re-cycle the sshd daemon to pick up the configuration changes:

```text
stopsrc -s sshd
startsrc -s sshd
```

Note: First occurrence of a option takes precedence, Match set statements
withstanding.

## 4.6.3.8 Ensure sshd IgnoreRhosts is enabled

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter above any Match set entries as
follows:

```text
IgnoreRhosts yes
```

Re-cycle the sshd daemon to pick up the configuration changes:

```text
stopsrc -s sshd
startsrc -s sshd
```

Note: First occurrence of a option takes precedence, Match set statements
withstanding.

## 4.6.3.9 Ensure sshd KexAlgorithms is configured

Level: L1

Edit the /etc/ssh/sshd_config file add/modify the KexAlgorithms line to contain a
comma separated list of the site approved key exchange algorithms
Example:

```text
KexAlgorithms curve25519-sha256,curve25519-sha256@libssh.org,diffie-hellman-group14-sha256,diffie-hellman-group16-sha512,diffie-hellman-group18-sha512,ecdh-sha2-nistp521,ecdh-sha2-nistp384,ecdh-sha2-nistp256,diffie-hellman-group-exchange-sha256
```

## 4.6.3.10 Ensure sshd LogLevel is configured

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter above any Match set entries as
follows:

```text
LogLevel VERBOSE
   - OR -
LogLevel INFO
```

Re-cycle the sshd daemon to pick up the configuration changes:

```text
stopsrc -s sshd
startsrc -s sshd
```

Note: First occurrence of a option takes precedence, Match set statements
withstanding.

## 4.6.3.11 Ensure sshd MACs are configured

Level: L1

Edit the /etc/ssh/sshd_config file and add/modify the MACs line to contain a comma
separated list of the site unapproved (weak) MACs preceded with a -:
Example:

```text
MACs -hmac-md5,hmac-md5-96,hmac-ripemd160,hmac-sha1-96,umac-64@openssh.com,hmac-md5-etm@openssh.com,hmac-md5-96-etm@openssh.com,hmac-ripemd160-etm@openssh.com,hmac-sha1-96-etm@openssh.com,umac-64-etm@openssh.com,umac-128-etm@openssh.com
```

- IF - CVE-2023-48795 has not been reviewed and addressed, the following etm MACs
should be added to the exclude list: hmac-sha1-etm@openssh.com,hmac-sha2-256-
etm@openssh.com,hmac-sha2-512-etm@openssh.com
Re-cycle the sshd daemon to pick up the configuration changes:

```text
stopsrc -s sshd
startsrc -s sshd
```

## 4.6.3.12 Ensure sshd MaxAuthTries is configured

Level: L1

Edit the/etc/ssh/sshd_config file to set the parameter as follows::

```text
MaxAuthTries 4
```

Re-cycle the sshd daemon to pick up the configuration changes:

```text
stopsrc -s sshd
startsrc -s sshd
```

## 4.6.3.13 Ensure sshd PermitEmptyPasswords is disabled

Level: L1

Edit the /etc/ssh/sshd_config file to disable the acceptance null passwords:

```text
vi /etc/ssh/sshd_config
```

Replace:

```text
#PermitEmptyPasswords no
```

With:

```text
PermitEmptyPasswords no
```

Re-cycle the sshd daemon to pick up the configuration changes:

```text
stopsrc -s sshd
startsrc -s sshd
```

## 4.6.3.14 Ensure sshd PermitRootLogin is configured

Level: L1

```text
#!/usr/bin/ksh
PREFERRED_SETTING="prohibit-password"
umask 077
set $(/usr/bin/egrep "^PermitRootLogin" /etc/ssh/sshd_config)
echo $?
if [[ ! -z $1 ]]; then
  #  Look for a setting and change to no if anything else
  if [[ $2 != ${PREFERRED_SETTING} ]]; then
    sed "s/^PermitRootLogin \{1\}[^ ]\{1,\}/PermitRootLogin ${PREFERRED_SETTING}/" /etc/ssh/sshd_config >/tmp/sshd_config.$$
  fi
else
  #  Look for a comment and append
  sed "/^# \{0,\}PermitRootLogin/ a\^JPermitRootLogin ${PREFERRED_SETTING}/" /etc/ssh/sshd_config  >/tmp/sshd_config.$$
fi
if [[ -e /tmp/sshd_config.$$ ]]; then
  diff -u /tmp/sshd_config.$$  /etc/ssh/sshd_config
  rm /tmp/sshd_config.$$
elif
  # Verify setting is specified
  /usr/bin/egrep "^PermitRootLogin" /etc/ssh/sshd_config >>/dev/null
  if [[ $? -ne 0 ]]; then
    print "PermitRootLogin ${PREFERRED_SETTING}" >> /etc/ssh/sshd_config
  fi
fi
```

Re-cycle the sshd daemon to pick up the configuration changes:

```text
stopsrc -s sshd
sleep 5
startsrc -s sshd
```

## 4.6.3.15 Ensure sshd PermitRootLogin is disabled

Level: L2

```text
#!/usr/bin/ksh
PREFERRED_SETTING="no"
umask 077
set $(/usr/bin/egrep "^PermitRootLogin" /etc/ssh/sshd_config)
echo $?
if [[ ! -z $1 ]]; then
  #  Look for a setting and change to no if anything else
  if [[ $2 != ${PREFERRED_SETTING} ]]; then
    sed "s/^PermitRootLogin \{1\}[^ ]\{1,\}/PermitRootLogin ${PREFERRED_SETTING}/" /etc/ssh/sshd_config >/tmp/sshd_config.$$
  fi
else
  #  Look for a comment and append
  sed "/^# \{0,\}PermitRootLogin/ a\^JPermitRootLogin ${PREFERRED_SETTING}/" /etc/ssh/sshd_config  >/tmp/sshd_config.$$
fi
if [[ -e /tmp/sshd_config.$$ ]]; then
  diff -u /tmp/sshd_config.$$  /etc/ssh/sshd_config
  rm /tmp/sshd_config.$$
elif
  # Verify setting is specified
  /usr/bin/egrep "^PermitRootLogin" /etc/ssh/sshd_config >>/dev/null
  if [[ $? -ne 0 ]]; then
    print "PermitRootLogin ${PREFERRED_SETTING}" >> /etc/ssh/sshd_config
  fi
fi
```

Re-cycle the sshd daemon to pick up the configuration changes:

```text
stopsrc -s sshd
sleep 5
startsrc -s sshd
```

## 4.6.3.16 Ensure sshd PermitUserEnvironment is disabled

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter:

```text
PermitUserEnvironment no
```

Re-cycle the sshd daemon to pick up the configuration changes:

```text
stopsrc -s sshd
startsrc -s sshd
```

## 4.6.3.17 Ensure sshd ReKeyLimit is configured

Level: L1

Edit the /etc/ssh/sshd_config file to set the parameter as follows:

```text
RekeyLimit 1G 3600
```

## 4.6.3.18 Ensure sshd ClientAliveInterval and ClientAliveCountMax are configured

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

## 4.6.4.1 Ensure sendmail version information is hidden

Level: L1

Create a backup copy of /etc/mail/sendmail.cf:

```text
cp -p /etc/mail/sendmail.cf /etc/mail/sendmail.cf.pre_cis
```

Edit:

```text
vi /etc/mail/sendmail.cf
```

Replace:

```text
O SmtpGreetingMessage=$j Sendmail $b
```

With:

```text
O SmtpGreetingMessage=mailerready
```

• Ensure Sendmail helpfile exists

```text
test -e /etc/mail/helpfile || touch /etc/mail/helpfile
```

## 4.6.4.2 Ensure sendmail PrivacyOptions is configured

Level: L1

Edit the /etc/mail/sendmail.cf file and add any missing options to the O
PrivacyOptions directive.
Example

```text
O PrivacyOptions=authwarnings noexpn novrfy
```

NOTE: sendmail.cf supports the use of both the comma and space characters to
separate the options.

## 4.6.4.3 Ensure access to /etc/mail/sendmail.cf is configured

Level: L1

Set the recommended permissions and ownership on /etc/mail/sendmail.cf:

```text
chmod u=rw,g=r,o= /etc/mail/sendmail.cf
chown root.system /etc/mail/sendmail.cf
trustchk -u /etc/mail/sendmail.cf mode owner group
```

## 4.6.4.4 Ensure access to /var/spool/clientmqueue is configured

Level: L1

Set the recommended permissions and ownership on /var/spool/mqueue:

```text
chmod ug=rwx,o=   /var/spool/clientmqueue
chown smmsp.smmsp /var/spool/clientmqueue
```

## 4.6.4.5 Ensure access to /var/spool/mqueue is configured

Level: L1

Set the recommended permissions and ownership on /var/spool/mqueue:

```text
chmod u=rwx,go= /var/spool/mqueue
chown root /var/spool/mqueue
```

## 4.7.1 Ensure herald is configured

Level: L1

Add a default login herald to /etc/security/login.cfg with the appropriate contents
according to your site policy:

```text
chsec -f /etc/security/login.cfg -s default -a herald="Authorized users only. All activity may be monitored and reported.\\nlogin: "
```

## 4.7.2 Ensure logindelay is configured

Level: L1

In /etc/security/login.cfg, set the default stanza logindelay attribute to 10 or
greater:

```text
chsec -f /etc/security/login.cfg -s default -a logindelay=10
```

This means that a user will have to wait 10 seconds before being able to re-enter their
password. During subsequent attempts this delay will increase as a multiplier of (the
number of failed login attempts * logindelay)

## 4.7.3 Ensure loginretries is configured

Level: L1

In /etc/security/user, set the default stanza loginretries attribute to 5:

```text
chsec -f /etc/security/user -s default -a loginretries=5
```

This means that a user will have 5 attempts to enter the correct password. This does
not apply to the root user, which has its own stanza entry disabling this feature.

## 4.7.4 Ensure logintimeout is configured

Level: L1

In /etc/security/login.cfg, set the usw stanza logintimeout attribute to 30 or
less:

```text
chsec -f /etc/security/login.cfg -s usw -a logintimeout=30
```

This means that a user will have 30 seconds, from prompting, in which to type in their
password.

## 4.7.5 Ensure TMOUT is configured

Level: L1

Review /etc/profile to verify that TMOUT is configured to:
• include a timeout of no more than 900 seconds
• verify export statement is the last statement

```text
/usr/bin/egrep -e "TMOUT|TIMEOUT" /etc/profile
```

This should return something similar to:

```text
TMOUT=900
TIMEOUT=900
export TMOUT TIMEOUT
```

If either setting is missing, and/or the export statement, add these to /etc/profile.

## 4.7.6 Unattended terminal session timeout is 900 seconds (or less) - readonly

Level: L2

Review /etc/profile to verify that TMOUT and TIMEOUT are configured to:
• include a timeout of no more than 900 seconds
• to be readonly
• verify readonly statement is the last statement

```text
/usr/bin/egrep -e "TMOUT|TIMEOUT" /etc/profile
```

This should return something similar to:

```text
# TMOUT=120
TMOUT=900
TIMEOUT=900
readonly TMOUT TIMEOUT
```

If either setting is missing, and/or the readonly statement, add these to /etc/profile.

## 4.8.1 Ensure root access is controlled

Level: L1

In /etc/security/user, set the root stanza sugroups attribute to SUADMIN and ensure
the login and rlogin attributes are set to false:

```text
lsgroup SUADMIN >/dev/null || mkgroup -a SUADMIN
chuser login=false rlogin=false sugroups=SUADMIN root
```

• NOTE: For the remediation the setting of su is irrelevant.

## 4.8.2 Ensure root user default shell is ksh

Level: L1

Execute the following command

```text
chuser shell=/usr/bin/ksh root
```

## 4.8.3 Ensure core dumps are disabled

Level: L1

Change the default user stanza attributes core and core_hard in
/etc/security/limits and then set the fullcore kernel parameter to false:

```text
chsec -f /etc/security/limits -s default -a core=0 -a core_hard=0
chdev -l sys0 -a fullcore=false
```

## 4.8.4 Ensure default path does not include current working directory

Level: L1

Examine PATH in /etc/environment to see if it contains any "." or "::" entries:

```text
grep "^PATH=" /etc/environment |awk '/((:[ \t]*:)|(:[ \t]*$)|(^[\t]*:)|(^.:)|(:.$)|(:.:))/'
```

If the command above yields output, remove the "." and "::" entries from:

```text
vi /etc/environment
```

## 4.8.5 Ensure root user path does not include current working directory

Level: L1

Examine root's PATH to see if it contains any "." or "::" entries:

```text
su - root -c 'echo ${PATH}' |awk '/((:[ \t]*:)|(:[ \t]*$)|(^[ \t]*:)|(^.:)|(:.$)|(:.:))/'
```

If the command above yields output, remove the "." and "::" entries from the relevant
initialization files. The files to examine are dependant on the root users shell definition in
/etc/passwd. Once the file or files have been identified remove the "." and "::" from the
PATH variable

```text
vi <filename>
```

## 4.8.6 Ensure motd is configured

Level: L1

Create a /etc/motd file:

```text
touch /etc/motd
chmod u=rw,go=r /etc/motd
chown bin:bin /etc/motd
```

Below is a sample banner:

```text
*************************************************************************** ` NOTICE TO USERS
This computer system is the private property of its owner, whether individual, corporate or government. It is for authorized use only. Users (authorized or unauthorized) have no explicit or implicit expectation of privacy. Any or all uses of this system and all files on this system may be intercepted, monitored, recorded, copied, audited, inspected, and disclosed to your employer, to authorized site, government, and law enforcement personnel, as well as authorized officials of government agencies, both domestic and foreign. By using this system, the user consents to such interception, monitoring,recording, copying, auditing, inspection, and disclosure at the discretion of such personnel or officials. Unauthorized or improper use of this system may result in civil and criminal penalties and administrative or disciplinary action, as appropriate. By continuing to use this system you indicate your awareness of and consent to these terms and conditions of use. LOG OFF IMMEDIATELY if you do not agree to the conditions stated in this warning. ****************************************************************************
```

NOTE: Replace "its owner" with the relevant company name

## 4.9.1 Ensure Address space layout randomization is enabled

Level: L1

Run the following command to enable ASLR for all programs:

```text
# /usr/sbin/vmo -r -o aslr=2 -o aslr32=0 -o aslr32r=333 -o aslr64=0 -o aslr64r=33333 -o alsr_r=0
```

A reboot is required before this change takes effect.

## 5.1.1 Ensure all local user accounts have a hashed password

Level: L1

Check for accounts with an empty password field. If any, lock the account and assign an
impossible password hash, as well as flag admin change (ADMCHG) to the password
record.

```text
for user in  $(/usr/bin/egrep -p "password = +$" /etc/security/passwd | awk '/:/ {print $1;}')
do
  print "Locking account ${user} due to missing password"
  chuser account_locked='true' expires=0101000070 ${user}
  echo "$user:*" | chpasswd -e -f ADMCHG
done
```

## 5.1.2 Ensure usernames and UIDs are unique

Level: L1

• Examine the user IDs of all configured accounts:

```text
cut -d: -f 3 /etc/passwd | sort -n | uniq -d
```

If a number, or numbers are returned from the command above, these are UID values
which are not unique within the /etc/passwd file. Determine the effected accounts/s:

```text
cut -d: -f 1 /etc/passwd | sort -n | uniq -d | while read UID; do
 cut -f "1 3" -d : /etc/passwd |grep ":${UID}"
done
```

• Examine the usernames IDs of all configured accounts:

```text
cut -d: -f 1 /etc/passwd | sort -n | uniq -d
```

If a username, or usernames are returned from the command above, these are
username values which are not unique within the /etc/passwd file. Determine the
effected accounts/s:

```text
cut -d: -f 1 /etc/passwd | sort -n | uniq -d | while read username; do
 cut -f "1 3" -d : /etc/passwd |grep "${username}:"
done
```

NOTE: Any account names returned should either be deleted or have the UID changed
To remove:

```text
rmuser <username>
```

To change the UID:

```text
chuser id=<id> <username>
```

## 5.1.3 Ensure group names and GIDs are unique

Level: L1

• Examine the group IDs (GID) of all locally configured accounts:

```text
cut -d: -f "1 3" /etc/group | sort -u | cut -d: -f 2 | sort -n | uniq -d
```

If the command has output there is at least one duplicate GID number. Determine any
duplicates within the /etc/group file:

```text
cut -d: -f "1 3" /etc/group | sort -u | cut -d: -f 2 | sort -n | uniq -d | while read GID; do
 cut -f "1 3 4" -d : /etc/group | /usr/bin/sort -t: -k2n | grep ":${GID}:"
done
```

• Examine the names of all locally configured groups:

```text
cut -d: -f "1 3" /etc/group | sort -u | cut -d: -f 1 | sort    | uniq -d
```

If the command has output there is at least one duplicate group name. Determine any
duplicates within the /etc/group file:

```text
cut -d: -f "1 3" /etc/group | sort -u | cut -d: -f 1 | sort | uniq -d | while read groupname; do
 cut -f "1 3 4" -d : /etc/group | /usr/bin/sort -t: -k2n | grep "${groupname}:"
done
```

NOTE: Any duplicates returned should either be deleted or have the GID changed. Be
careful. We recommend you examine any accounts assigned to a duplicate and ensure
the account is neither losing nor gaining authorized group access through any remedial
action.
To remove:

```text
rmgroup <groupname>
```

To change the GID:

```text
chgroup id=<id> <groupname>
```

## 5.1.4 Ensure an Inventory of Administrator accounts is established and maintained

Level: L1

A printable report can be prepared using the following example:

```text
cnt=0
printf "%4s%68s\n" "AIX" "Administator Accounts"
lsuser -R files -a admin ALL | while read usr adm; do
if [[ ${adm} = "admin=true" ]] ; then
  printf "%12s" ${usr}
  let cnt=cnt+1
  [[ $(expr ${cnt} % 6) == 0 ]] && print
fi
done
[[ $(expr ${cnt} % 6) != 0 ]] && print
```

## 5.1.5 Ensure an Inventory of user accounts is established and maintained

Level: L1

A printable report can be prepared using the following example:

```text
cnt=0
printf "%4s%68s\n" "AIX" "User Accounts"
lsuser -R files -a admin ALL | while read usr adm; do
if [[ ${adm} = "admin=false" ]] ; then
  printf "%12s" ${usr}
  let cnt=cnt+1
  [[ $(expr ${cnt} % 6) == 0 ]] && print
fi
done
[[ $(expr ${cnt} % 6) != 0 ]] && print
```

## 5.1.6 Ensure all local user accounts have valid stanzas in /etc/security/passwd

Level: L1

Run the one of the following commands to remediate the identified issues:

```text
pwdck -t ALL
```

-- OR --

```text
pwdck -y ALL
```

Note: Running the command with the -t flag will provide information about each action
and prompt you to approve, whilst running it with the -y flag will automatically fix all
errors and report the changes.

## 5.2.1 Ensure histsize is configured

Level: L1

In /etc/security/user, set the default user stanza histsize attribute to be 0:

```text
chsec -f /etc/security/user -s default -a histsize=0
```

This means that this setting is not being used for password management.

## 5.2.2 Ensure minimum password age is configured

Level: L2

In/etc/security/user, set the default user stanza minage attribute to 1:

```text
chsec -f /etc/security/user -s default -a minage=1
```

This means that a user can only change their password after one week.

## 5.2.3 Ensure password history expiry is configured

Level: L1

In /etc/security/user, set the default user stanza histexpire attribute to be greater
than or equal to 52:

```text
chsec -f /etc/security/user -s default -a histexpire=52
```

This means that a user will not be able to reuse any password set in the last 52 weeks
(one year).

## 5.2.4 Ensure passwords are controlled by password attributes

Level: L1

In the file /etc/security/passwd clear the NOCHECK attribute from all users:

```text
#!/usr/bin/ksh -e
# Copyright AIXTools, 2022
/usr/bin/grep -p NOCHECK /etc/security/passwd | /usr/bin/egrep ":$" | sed -e 's/://' | while read USER; do
  /usr/bin/pwdadm -c $USER
  /usr/bin/pwdadm -f ADMCHG $USER
done
```

## 5.2.5 Ensure maxexpired is configured

Level: L1

In /etc/security/user, set the default user stanza maxexpired attribute to 4:

```text
chsec -f /etc/security/user -s default -a maxexpired=4
```

This means that a user can reset their password up to 4 weeks after it has expired. After
this an administrative user would need to reset the password.

## 5.2.6 Ensure password expiration is configured

Level: L1

In /etc/security/user, set the default user stanza maxage attribute to a number
greater than 0 but less than or equal to 52 that follows local site policy:

```text
chsec -f /etc/security/user -s default -a maxage=52
```

This means that a user password must be changed 52 weeks after being set. If 0 is set
then this effectively disables password ageing.

## 5.2.7 Ensure pwd_algorithm is configured

Level: L1

In the file /etc/security/login.cfg set the usw stanza attribute pwd_algorithm to
ssha512:

```text
#!/usr/bin/ksh -e
# chk_algorithm:5.2.1
# Provided to CIS by AIXTools
# Copyright AIXTools, 2022
EXPECT="usw pwd_algorithm=ssha512"
CMD="lssec -f /etc/security/login.cfg -s usw -a pwd_algorithm"
TST=$(${CMD})
[[ ${TST} == ${EXPECT} ]] && exit 0
chsec -f /etc/security/login.cfg -s usw -a pwd_algorithm=ssha512
exit $?
```

## 5.2.8 Ensure a strong password hashing algorithm is configured

Level: L1

Execute the following command to enable an administrative requirement to update
password on next login - when current password is still hashed using the crypt
algorithm.

```text
#!/usr/bin/ksh -e
# hash_chk:5.2.12
# Provided to CIS by AIXTools
# Copyright AIXTools, 2022
#SystemAccounts are skipped, root is treated a regular account
#pconsole is no longer a system account - being deprecated/removed SACTS1="(adm|bin|daemon|invscout|ipsec|lp|lpd|nobody|nuucp|sshd|sys|uucp)" SACTS2="(esa|srvproxy|imnadm|anonymou|ftp)"
grep 'password[[:blank:]]= .............$' /etc/security/passwd | \
  while read pass equals cryptedhash; do
    user=$(/usr/bin/grep -p $cryptedhash /etc/security/passwd |\
      /usr/bin/egrep -vp "${SACTS1}:$" |\
      /usr/bin/egrep -vp "${SACTS2}:$" |\
      /usr/bin/egrep '[a-zA-z0-9]+:$' | sed -e s/:$//)
    print ${user}: needs to update passwd
    set -x
    /usr/bin/pwdadm -c ${user}
    /usr/bin/pwdadm -f ADMCHG ${user}
    set +x
  done
```

## 5.2.9 Ensure minimum password length is configured

Level: L1

In /etc/security/user, set the default user stanza minlen attribute to be greater than
or equal to 14:

```text
chsec -f /etc/security/user -s default -a minlen=14
```

This means that all user passwords must be at least 14 characters in length.
NOTE: To support a password length greater than 8 characters the default algorithm
must be changed. If the command above returns an error (3004-692 Error changing
"minlen" to "14" : Value is invalid.) the recommendation 3.1.15
/etc/security/login.cfg - pwd_algorithm needs to be completed first.

## 5.2.10 Ensure number of characters changed in new password is configured

Level: L1

In /etc/security/user, set the default user stanza mindiff attribute to be greater
than or equal to 6:

```text
chsec -f /etc/security/user -s default -a mindiff=6
```

## 5.2.11 Ensure minalpha is configured

Level: L1

In /etc/security/user, set the default user stanza minalpha attribute to be greater
than or equal to 3:

```text
chsec -f /etc/security/user -s default -a minalpha=3
```

This means that there must be at least 3 alphabetic characters (upper or lowercase)
within a password.

## 5.2.12 Ensure minother is configured

Level: L1

In /etc/security/user, set the default user stanza minother attribute to be greater
than or equal to 3:

```text
chsec -f /etc/security/user -s default -a minother=3
```

This means that there must be at least 3 non-alphabetic characters within a password.

## 5.2.13 Ensure password maximum repeated characters is configured

Level: L1

In/etc/security/user, set the default user stanza maxrepeats attribute to 4:

```text
chsec -f /etc/security/user -s default -a maxrepeats=4
```

This means that a user may not use the same character more than four (4) times in a
password.

## 5.2.14 Ensure mindigit is configured

Level: L1

In /etc/security/user, set the default user stanza mindigit attribute to 1:

```text
chsec -f /etc/security/user -s default -a mindigit=1
```

This means that there must be at least 1 digit within a password.

## 5.2.15 Ensure minloweralpha is configured

Level: L1

In /etc/security/user, set the default user stanza minloweralpha attribute to 1:

```text
chsec -f /etc/security/user -s default -a minloweralpha=1
```

This means that there must be at least 1 lower case alphabetic character within a
password.

## 5.2.16 Ensure minupperalpha is configured

Level: L1

In /etc/security/user, set the default user stanza minupperalpha attribute to 1:

```text
chsec -f /etc/security/user -s default -a minupperalpha=1
```

This means that there must be at least 1 upper case alphabetic character within a
password.

## 5.2.17 Ensure minspecialchar is configured

Level: L1

In /etc/security/user, set the default user stanza minspecialchar attribute to 1:

```text
chsec -f /etc/security/user -s default -a minspecialchar=1
```

This means that there must be at least 1 special character within a password.

## 5.3.1 Ensure user adm is secured

Level: L1

Change the following user attributes to adm user:

```text
chuser account_locked=true login=false rlogin=false adm
```

## 5.3.2 Ensure user bin is secured

Level: L1

Change the login and remote login user flags to disable bin user access:

```text
chuser account_locked=true login=false rlogin=false bin
```

## 5.3.3 Ensure user daemon is secured

Level: L1

Change the login and remote login user flags to disable daemon user access:

```text
chuser account_locked=true login=false rlogin=false daemon
```

## 5.3.4 Ensure user guest is secured

Level: L1

Change the following user attributes to guest user:

```text
chuser account_locked=true login=false rlogin=false guest
```

## 5.3.5 Ensure user lpd is secured

Level: L1

Change the following user attributes to lpd user:

```text
chuser account_locked=true login=false rlogin=false lpd
```

## 5.3.6 Ensure user nobody is secured

Level: L1

Change the login and remote login user flags to disable nobody user access:

```text
chuser account_locked=true login=false rlogin=false nobody
```

## 5.3.7 Ensure user nuucp is secured

Level: L1

Change the following user attributes to nuucp user::

```text
chuser account_locked=true login=false rlogin=false nuucp
```

## 5.3.8 Ensure user sys is secured

Level: L1

Change the following user attributes to sys user:

```text
chuser account_locked=true login=false rlogin=false sys
```

## 5.3.9 Ensure user uucp is secured

Level: L1

Change the following user attributes to uucp user:

```text
chuser account_locked=true login=false rlogin=false uucp
```

## 5.3.10 Ensure System Accounts cannot access system using ftp.

Level: L1

List all users with a UID less than 200 to the /etc/ftpusers file:

```text
lsuser -c ALL | grep -v ^#name |grep -v root | cut -f1 -d: | while read NAME;
do
if [ `lsuser -f $NAME | grep id | cut -f2 -d=` -lt 200 ] > /dev/null 2>&1;
then
echo "Would add $NAME to /etc/ftpusers"
fi
done
```

NOTE: Review the list of users
Add all relevant users with a UID of less that 200 to the /etc/ftpusers file:

```text
lsuser -c ALL | grep -v ^#name |grep -v root | cut -f1 -d: | while read NAME;
do
if [ `lsuser -f $NAME | grep id | cut -f2 -d=` -lt 200 ] > /dev/null 2>&1;
then
echo $NAME >> /etc/ftpusers
fi
done
```

## 6.1.1 Ensure sudo is installed

Level: L2

Install the latest available version for the sudo distribution installed on your system. This
version should be 1.9.17p1 or later.

## 6.1.2 Ensure sudo logging is active

Level: L2

Edit the file /etc/sudoers or a file in /etc/sudoers.d/ with /usr/sbin/visudo -f
\<PATH TO FILE\>
Remove any lines which are found containing:

```text
Defaults syslog_badpri=none
  -OR-
Defaults syslog_goodpri=none
```

-OR-
If you do not want to log sudo commands to syslog, to use as sudo specific log file, edit
the file /etc/sudoers or a file in /etc/sudoers.d/ with /usr/sbin/visudo -f
\<PATH TO FILE\>:

```text
Defaults  logfile="<PATH TO CUSTOM LOG FILE>"
```

Example:

```text
Defaults  logfile="/var/log/sudo.log"
```

## 6.1.3 Ensure sudo commands use pty

Level: L2

Edit the file /etc/sudoers with visudo or a file in /etc/sudoers.d/ with
/usr/sbin/visudo -f \<PATH TO FILE\> and add the following line:

```text
Defaults use_pty
```

Edit the file /etc/sudoers with visudo and any files in /etc/sudoers.d/ with
/usr/sbin/visudo -f \<PATH TO FILE\> and and remove any occurrence of
!use_pty

## 6.2.1 Ensure at is restricted to authorized users

Level: L1

Remove /var/adm/cron/at.deny if it exists:

```text
# /usr/bin/rm /var/adm/cron/at.deny
```

IF /var/adm/cron/at.allow does not exist, create the file:

```text
# print "root\nadm" > /var/adm/cron/at.allow
```

IF /var/adm/cron/at.allow already exists, ensure that it contains at least the root
and adm users.

## 6.2.2 Ensure access to crontab is configured

Level: L1

Remove /var/adm/cron/cron.deny if it exists:

```text
# /usr/bin/rm /var/adm/cron/cron.deny
```

IF /var/adm/cron/cron.allow does not exist, create the file:

```text
# print "root\nadm" > /var/adm/cron/cron.allow
```

IF /var/adm/cron/cron.allow already exists, ensure that it contains at least the root
and adm users.

## 7.1 Ensure Fix Level Recommendation Tool Vulnerability Checker Script (FLRTVC) is regularly checked

Level: L1

If any vulnerabilities are reported above, you should review the details from the URL
provided in the output before obtaining the fix from IBM support to install on the system.

## 7.2 Ensure system firmware updates are installed

Level: L1

Download the latest available from IBM FixCentral for the identified hardware model and
follow the provided instructions to apply to the system/adapter

## 8.1.1 Ensure /audit filesystem has been created and configured

Level: L2

Configure AIX auditing in-line with the High Level AIX Security Expert policy.
Create a /audit filesystem, at least 100 MB in size:

```text
mklv -y <LV name> -t jfs2 -u 1 -c 1 rootvg 1 hdisk0
crfs -v jfs2 -d <LV name> -m /audit -A yes -t no
mount /audit
```

Reflect the following configuration in the /etc/security/audit/config file:

```text
vi /etc/security/audit/config
```

Add in:

```text
start:
            binmode = on
            streammode = off
bin:
           trail = /audit/trail
            bin1 = /audit/bin1
            bin2 = /audit/bin2
            binsize = 10240
            cmds = /etc/security/audit/bincmds
```

Add the auditing entries for root and all other users below the pre-defined audit classes:

```text
users:
        root = general,SRC,mail,cron,tcpip,ipsec,lvm
        <user 1> = general,SRC,cron,tcpip
        <user 2> = general,SRC,cron,tcpip
        etc.
```

Update the /usr/lib/security/mkuser.default auditclasses entry to ensure that
auditing is set up for any newly created users:

```text
chsec -f /usr/lib/security/mkuser.default -s user -a auditclasses=general,SRC,cron,tcpip
```

A cron job is implemented to monitor the free space in /audit, running hourly, to
ensure that /audit does not fill up. If /audit is greater than 90% used, /audit/trail
is moved to /audit/trailOneLevelBack:

```text
crontab -e
```

Add in:

```text
0 * * * * /etc/security/aixpert/bin/cronaudit
```

NOTE: The implementation of a script to suit internal security policy is recommended to
further enhance the log rotation process.
Add the audit startup command into /etc/inittab:

```text
mkitab "audit:2:boot:audit start > /dev/console 2>&1 # Start audit"
```

## 8.1.2 Ensure Audit bin(ary) audit event collection is configured

Level: L2

Configure AIX auditing in-line with the High Level AIX Security Expert policy.
Create a /audit filesystem, at least 100 MB in size:

```text
mklv -y <LV name> -t jfs2 -u 1 -c 1 rootvg 1 hdisk0
crfs -v jfs2 -d auditlv -m /audit -A yes -t no
mount /audit
```

Reflect the following configuration in the /etc/security/audit/config file:

```text
vi /etc/security/audit/config
```

Add in:

```text
start:
            binmode = on
            streammode = off
bin:
           trail = /audit/trail
            bin1 = /audit/bin1
            bin2 = /audit/bin2
            binsize = 10240
            cmds = /etc/security/audit/bincmds
```

Add the auditing entries for root and all other users below the pre-defined audit classes:

```text
users:
        root = general,SRC,mail,cron,tcpip,ipsec,lvm
        <user 1> = general,SRC,cron,tcpip
        <user 2> = general,SRC,cron,tcpip
        etc.
```

Update the /usr/lib/security/mkuser.default auditclasses entry to ensure that
auditing is set up for any newly created users:

```text
chsec -f /usr/lib/security/mkuser.default -s user -a auditclasses=general,SRC,cron,tcpip
```

A cron job is implemented to monitor the free space in /audit, running hourly, to
ensure that /audit does not fill up. If /audit is greater than 90% used, /audit/trail
is moved to /audit/trailOneLevelBack:

```text
crontab -e
```

Add in:

```text
0 * * * * /etc/security/aixpert/bin/cronaudit
```

NOTE: The implementation of a script to suit internal security policy is recommended to
further enhance the log rotation process.
Add the audit startup command into /etc/inittab:

```text
mkitab "audit:2:boot:audit start > /dev/console 2>&1 # Start audit"
```

## 8.1.3 Ensure modification to TE system is audited

Level: L1

• Ensure AUDIT Trusted Execution events are in the class default.
1. Edit the file /etc/security/audit/config
2. Find the stanza named classes:
3. If the class default does not exist add a line with:

```text
        default = TE_Untrusted,TE_FileWrite,TE_Policies,TEAdd_Stnz,TEDel_Stnz,TESwitch_algo,TEQuery_Stnz
```

4. If the class default already exists ensure the following audit events are included
in the class definition

```text
TE_Untrusted,TE_FileWrite,TE_Policies,TEAdd_Stnz,TEDel_Stnz,TESwitch_algo,TEQuery_Stnz
```

## 8.2.1 Ensure syslog local logging is configured

Level: L1

If not already present, explicitly define a log file for the auth.info output in
/etc/syslog.conf:

```text
printf "auth.info\t\t/var/log/syslog/auth.log rotate time 1d files 30 compress\n" >> /etc/syslog.conf
```

NOTE: This ensures that remote login, sudo or su attempts are logged separately
Create the authlog file and make it readable by root only:

```text
# /usr/bin/touch /var/log/syslog/auth.log
# /usr/bin/chown root:system /var/log/syslog/auth.log
# /usr/bin/chmod u=rw,go= /var/log/syslog/auth.log
```

If not already present, create an entry in /etc/syslog.conf to capture all other output
of level info or higher, excluding authentication information, as this is to be captured
within /var/log/syslog/info.log:

```text
printf "*.info;auth.none\t/var/log/syslog/info.log rotate time 1d files 30 compress\n" >> /etc/syslog.conf
```

Create the syslog file:

```text
# /usr/bin/touch /var/log/syslog/info.log
# /usr/bin/chown root:system /var/log/syslog/info.log
# /usr/bin/chmod u=rw,g=r,o= /var/log/syslog/info.log
```

Refresh syslogd to force the daemon to read the edited /etc/syslog.conf:

```text
# refresh -s syslogd
```

## 8.2.2 Ensure syslog is configured to send logs to a remote log host

Level: L2

Explicitly define a remote host for auth.info data in /etc/syslog.conf (enter the
remote host IP address in the example below):

```text
printf "auth.info\t\t@<IP address of remote syslog server>" >> /etc/syslog.conf
```

NOTE: This ensures that remote login, sudo or su attempts are logged separately
Create a remote host entry in /etc/syslog.conf to capture all other output of level info
or higher (enter the remote host IP address in the example below):

```text
printf "*.info;auth.none\t@<IP address of remote syslog server>\n" >> /etc/syslog.conf
```

Refresh syslogd to force the daemon to read the edited /etc/syslog.conf:

```text
refresh -s syslogd
```

## 8.2.3 Ensure syslog is not configured to receive logs from a remote client

Level: L1

If the server does not act as a central syslog server, suppress the logging of messages
originating from remote servers:

```text
# /usr/bin/chssys -s syslogd -a "-r"
```

Re-cycle syslogd to activate the configuration change:

```text
# /usr/bin/stopsrc -s syslogd
# /usr/bin/startsrc -s syslogd
```
