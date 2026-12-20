# Remediation steps - CIS ISC BIND DNS Server 9.11 Benchmark v1.0.0 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Use a Split-Horizon Architecture (Manual)

Level: L1

Perform the following for remediation:
Implement Split-Horizon Architecture to separate external and internal DNS services. The
external DNS servers should respond only to names of approved external services, such as
web, email and VPN services.

## 1.2 Do Not Install a Multi-Use System (Manual)

Level: L1

Disable all unnecessary services or move necessary primary services other than DNS to
another server. Leverage the package or services manager for your OS to uninstall or
disable unneeded services. On Red Hat systems, the following commands may be used to
uninstall a package or disable a service:

```text
# yum erase <package name>
# systemctl disable <service name>
```

## 1.3 Dedicated Name Server Role (Automated)

Level: L1

Authoritative-Only Name Server:
For the authoritative-only name server add or modify the allow-recursion statement to
only include the localhost to as shown below, or add a recursion statement with a value of
no as shown below.

```text
options {
. . .
allow-rescursion { local; };
```

or

```text
recursion no;
```

Caching-Only Name Server:
For the caching-only name server remove the non-local zone statements from the
configuration file and restart the server.

## 1.4 Use Secure Upstream Caching DNS Servers (Manual)

Level: L2

Perform the following for remediation:
• Select an external DNS provider that sufficiently mitigates malicious DNS traffic to
meet your organizational requirements.
• Review network architectural, approved internal DNS servers, and prepare to block
outbound DNS traffic, except to the approved DNS servers from the internal caching
name servers.
• Review, test and document the approved external DNS servers.
• Configure the internal caching-only DNS servers to forward queries to the approved
external caching DNS server. The forwarders directive similar to the example below
may be placed in the server options directive.

```text
forwarders { acl_of_approved_servers; };
```

• Block outbound DNS traffic, except to the approved external DNS servers from the
internal caching name servers.

## 1.5 Installing ISC BIND 9 (Automated)

Level: L1

Installation depends on the operating system platform. The following commands were
tested on RHEL7 and RHEL8. On RHEL8 the yum command redirects to the newer dfm
command.

```text
# yum install bind
. . .
# yum install bind-chroot
. . .
```

## 2.1 Run BIND as a non-root User (Automated)

Level: L1

Create the named user and group if it does not already exist. Using a shell of /dev/null is
best practice.

```text
if ! id named; then
 groupadd -g 53 named
 useradd -m -u 53 -g 53 -c "BIND named" -d /var/named -s /dev/null named
fi 2>/dev/null
```

Add the -u named to the OPTIONS parameters in the /etc/sysconfig/named if not already
present.

## 2.2 Give the BIND User Account an Invalid Shell (Automated)

Level: L1

Change the named account to use the nologin shell as shown:

```text
# chsh -s /sbin/nologin named
```

## 2.3 Lock the BIND User Account (Automated)

Level: L1

To remediate, lock the named account using the password command with the lock option
as shown below.

```text
# passwd -l named
Locking password for user named.
passwd: Success
```

## 2.4 Set root Ownership of BIND Directories (Automated)

Level: L1

To correct the directory ownership, perform the following:

```text
find $BIND_HOME $RUNDIR -type d \! -user root | xargs chown root
```

Note: it is important to remember that the run time files will need to be in a directory
writable by the named group. Changing the directory ownership to root might cause
permissions issues, if the group permissions are not writable.

## 2.5 Set root Ownership of BIND Configuration Files (Automated)

Level: L1

Perform the following:
• Capture the output of the previous audit command to a file named nonroot-
files.txt and review any files not owned by root to ensure the files are necessary
and are not expected run-time files. Delete any unnecessary files, and ensure any
run-time files are being created in the appropriate run-time directory.

```text
# find $BIND_HOME -type f \! -user root | egrep -v \
\^$DYNDIR\|\^$SLAVEDIR\|\^$DATADIR\|\^$RUNDIR\|\^$LOGDIR\|\^$TMPDIR > \
$TMPDIR/nonroot-files.txt
```

• The remaining non-run-time files should be changed to be owned by root, with a
command like the following:

```text
\# cat $TMPDIR/nonroot-files.txt | xargs chown root
\# rm $TMPDIR/nonroot-files.txt
```

## 2.6 Set Group named or root for BIND Directories and Files (Automated)

Level: L1

Run the command below to change all BIND directories and files to the group named.

```text
chgrp -R named $BIND_HOME $RUNDIR
```

## 2.7 Set Group Read-Only for BIND Files and Non-Runtime Directories (Automated)

Level: L1

Perform the following:
• Capture the output from the audit commands above into a file named write-

```text
dirs.txt
```

• Review the purpose for the identified directories and either delete them if the
directory is not needed, or change the permissions of the directory to not be
writable by group or other.
• The following command can be used to change the permissions of the directories
that are appropriate.

```text
xargs -a write-dirs.txt chmod g-w
```

## 2.8 Set Other Permissions Read-Only for All BIND Directories and Files (Automated)

Level: L1

Perform the following:
• Capture the output from the audit commands above into a file with the name

```text
$TMPDIR/write-files.txt
```

• Review the purpose for the identified files and either delete them if the file is not
needed, or change the permissions of the file to not be writable by group or other.
• The following commands can be used to change the permissions of the appropriate
files.

```text
# find $BIND_HOME $RUNDIR -type f -perm /022 > $TMPDIR/write-files.txt
# xargs -a $TMPDIR/write-files.txt chmod go-w
# rm $TMPDIR/write-files.txt
```

## 2.9 Isolate BIND with chroot'ed Subdirectory (Automated)

Level: L2

Perform the following:
• Stop the named service and install the bind-chroot package to provide the chroot
directories.

```text
# systemctl stop named.service
# yum install bind-chroot
```

• Edit the /etc/sysconfig/named configuration file to have a line similar to the one
shown below that sets the ROOTDIR environment variable.

```text
ROOTDIR="/var/named/chroot"
```

• Move all the configuration files and any master zone files into their respective
directions under the subdirectory /var/named/chroot/
• It may be helpful to create symbolic links from a couple of system /etc files such as
/etc/named.conf and /etc/rndc.key to the real files in the chroot'ed subdirectory,
so that utilities like rndc will work as expected. Do not create symbolic links or
hard links from inside the chroot to external resources! Instead use symbolic
links to point from the outside resources into the chroot.
• Restart the named service and test the configuration.

```text
# systemctl start named.service
```

## 3.1 Ignore Erroneous or Unwanted Queries (Automated)

Level: L1

Add a blackhole option for multicast and link local addresses, and all private RFC 1918
addresses that are not being used.

```text
blackhole {
    // Private RFC 1918 addresses
    10/8; 192.168/16; 172.16/12;
    // Multicast
    224/8;
    // Link Local
    169.254/16;
};
```

## 3.2 Restrict Recursive Queries (Automated)

Level: L1

Authoritative Name Server:
For an authoritative name server, insert one of the following either into the global options
or into every zone section.

```text
allow-recursion { localhost; };
recursion no;
```

Caching Name Server:
• Define an ACL named trusted_clients which will identify the networks which are
expected to use the DNS caching server, and will be allowed to send recursive DNS
queries.

```text
acl trusted_clients { 10.19.4.0/28; . . . }
```

• Insert the following into the global options.

```text
allow-recursion { localhost; trusted_clients };
```

## 3.3 Restrict Query Origins (Manual)

Level: L1

For remediation:
• Create an ACL for the authorized trusted networks in the named.conf file.

```text
acl authorized_networks { 10.10.32.0/24; 10.10.34.0/24; . . .  };
```

• Add the allow-query statement to the global options of the named.conf file with the
localhost ACL and the authorized trusted networks ACL.

```text
allow-query   { localhost; authorized_networks };
```

## 3.4 Restrict Queries of the Cache (Automated)

Level: L1

Authoritative Only Name Server:
For an authoritative name, insert the following either into the global options or into every
zone section.

```text
allow-query-cache { localhost; };
```

Caching Only Name Server:
Use the previously defined an ACL named trusted_clients which will identify the
networks which are expected to use the DNS caching server, and will be allowed to send
DNS cache queries.

```text
allow-query-cache { localhost; trusted_clients };
```

## 4.1 Use TSIG Keys 256 Bits in Length (Automated)

Level: L1

For remediation, replace any keys which are too short with a securely generated key with a
length of 256 or 512. The tsig-keygen command below can be used to generate a key.

```text
# tsig-keygen -a sha256 ns1-ns4.example.net > ns1-ns4.example.net.key
# cat ns1-ns4.example.net.key
key "ns1-ns4.example.net" {
        algorithm hmac-sha256;
        secret "ezoZopbE4Q73HShuFYlf3FRvLWjtNXI5fd0TeQAYOug=";
};
```

Ensure the key file has the appropriate file permissions, and include the file in the named
configuration file.

## 4.2 Include Cryptographic Key Files (Automated)

Level: L1

Move each key definition statement from the named.conf file into its own key file. It is
recommended to name both the key and the key file after the two hosts that will be sharing
the secret key, in order to avoid confusion. Then include the key files with include
statements in the named.conf. An example is shown below with the key definition
statement moved to a separate key file, however it is also accepted for only the secret
statement to be moved to another file.

```text
# grep -C 1 include /etc/named.conf
// Include the key file used for the host1 and host2 TSIG comms
include "/etc/private/host1-host2.cisecurity.org.key";
# cat /var/named/chroot/etc/private/host1-host2.cisecurity.org.key
key host1-host2.cisecurity.org {
 algorithm hmac-sha256;
 secret "1R3DP9D81/yWXjqf3hlg2beRpti1883JnZ3s7RVb1HU=";
};
```

## 4.3 Use Unique Keys for Each Pair of Hosts (Automated)

Level: L1

Generate unique keys for host to host communication. The command below can be used to
generate 2 files, a \<name\>.key file and a \<name\>.private file with secret keys of suitable
length with base64 encoding. The files themselves are not needed, and should be securely
deleted once the values are copied into a key file for including in the named configuration.

```text
$ dnssec-keygen -a HMAC-SHA256 –b 256 -n HOST ns1-ns2.cisecurity.org
Kns1-ns2.cisecurity.org.+163+13013
$ cat Kns1-ns2.cisecurity.org.+163+13013.key
ns1-ns2.cisecurity.org. IN KEY 512 3 163 9FQ2dYCQ17HJwDi/uHgANh2dlb8M7eb+F4AjML8tTdA=
```

## 4.4 Restrict Access to All Key Files (Automated)

Level: L1

Perform the following for remediation:
• Use the command below to find secret key files. Review the list of key files, and
delete any unused or unnecessary key files. Recreate the file list, after deleting any
unused files.

```text
# find $BIND_HOME $RUNDIR -type f | xargs fgrep -l secret | sort -u > $TMPDIR/key_files.txt
```

• Change the ownership, group and permissions on the key files.

```text
# xargs -a $TMPDIR/key_files.txt chown -R root
# xargs -a $TMPDIR/key_files.txt chgrp -R named
# xargs -a $TMPDIR/key_files.txt chmod o-r
```

• Remove the temporary file,

```text
rm $TMPDIR/key_files.txt
```

## 4.5 Protect TSIG Key Files During Deployment (Manual)

Level: L1

Perform the following:
• Correct the deployment procedure to ensure secure transmission and intermediate
storage protection of keys during deployment.
• Regenerate new keys via the corrected procedure and replace all previous TSIG
keys.

## 5.1 Securely Authenticate Zone Transfers (Automated)

Level: L2

Generate TSIG keys 256 bits in length, unique for each host-to-host communication.
Securely Transfer the keys and configure the keys to be required in all allow-transfer
statements.

## 5.2 Securely Authenticate Dynamic Updates (Automated)

Level: L1

Perform the following steps for remediation:
• Remove any allow-update options from the global options configuration.
• Replace or add allow-update options to the zone files to specify a securely
generated TSIG or SIG(0) key identifier, along with the appropriate domain or sub-
domain, and the appropriate resource record type.

## 5.3 Securely Authenticate Update Forwarding (Automated)

Level: L1

Modify any allow-update-forwarding options to specify a securely generated TSIG or
SIG(0) key identifier used by the DHCP server.

## 6.1 Hide BIND Version String (Automated)

Level: L1

Add or modify the version option to have a value of none in the BIND global options, as
shown below.

```text
options {
version "none";
. . .
}
```

## 6.2 Hide Nameserver ID (Automated)

Level: L1

To explicitly disable NSID support, add or modify the server-id option in the global BIND
options with a value of none as shown below.

```text
server-id none;
```

## 7.1 Do Not Define a Static Source Port (Automated)

Level: L1

Either remove the port specification from the query-source or the query-source-v6
option or use an * for the port number.

## 7.2 Enable DNSSEC Validation (Automated)

Level: L1

Perform the following for remediation:
• Check the BIND configuration files, and in the global options set the option dnssec-
enable to yes, and option dnssec-validation to either yes or auto as shown below.
The auto setting is generally preferred as the trust anchor will not need to be
manually configured.

```text
dnssec-enable yes
dnssec-validation auto
```

• Restart the named server.

## 7.3 Disable the dnssec-accept-expired Option (Automated)

Level: L1

Change the dnssec-accept-expired option to have a value of no, or remove the option
from the configuration files.

## 7.4 Ensure Either SPF or DKIM DNS Records are Configured (Automated)

Level: L2

Add either an SPF TXT record and/or a default DKIM TXT record to the domains with the
appropriate values. The SPF record should have a soft fail policy of ~all or a strict policy of
-all There are on-line resources and tools such as MX toolbox that will help in generating
and testing SPF, DKIM and DMARC records as shown in the references.

## 8.1 Install the Haveged Package for Enhanced Entropy (Automated)

Level: L2

Install the haveged package with the appropriate package manager and configure it to start,
as shown below.

```text
# yum install haveged
# systemctl enable haveged
# systemctl start haveged
```

## 8.2 Ensure Signing Keys are Generated with a Secure Algorithm (Automated)

Level: L2

To remediate a weak key, perform the following:
• Generate a new key to replace the weak key using dnssec-keygen and one of the
recommended algorithms. Examples commands are shown below.

```text
# dnssec-keygen -a RSASHA256 -b 2048 example.com
# dnssec-keygen -a ECDSAP384SHA384 cisecurity.org
```

• Implement a rollover period to phase out the weak key and replace it with the newly
generated key.
• Once the key is fully deleted from active use, remove the file.

## 8.3 Ensure Any Signing Keys using RSA Have a Length of 2048 or Greater (Automated)

Level: L2

To remediate a weak RSA key, perform the following:
• Generate a new key to replace the weak key using dnssec-keygen and one of the
recommended algorithms and key lengths. Examples commands are shown below.

```text
# dnssec-keygen -a RSASHA256 -b 2048 example.com
# dnssec-keygen -a ECDSAP384SHA384 cisecurity.org
```

• Implement a rollover period to phase out the weak key and replace it with the the
newly generated key.
• Once the key is fully deleted from the active use, remove the file.

## 8.4 Restrict Access to Zone and Key Signing Keys (Automated)

Level: L2

Perform the following:

```text
chmod  -R g-w,o-rwX $KEYDIR
```

## 8.5 Ensure each Zone has a Valid Digital Signature (Manual)

Level: L2

Perform either of the following:
• Enable in-line signing in each zone configuration by setting inline-signing to yes
value. For example:

```text
zone "cisecurity.org" {
     type master;
     file "/etc/named/masters/cisecurity.org";
     key-directory "/etc/named/keys";
     inline-signing yes;
     auto-dnssec maintain;
};
```

• Reload the server configuration and zones.

```text
rndc reload
```

Or if using manual or scripted zone signing instead of inline-signing, then perform the
following.
• Include the signing keys at the end of the zone file to be signed. Such as:

```text
$include Kcisecurity.com.+013+09768.key
$include Kcisecurity.com.+013+45248.key
```

• Then sign each zone file with the dnssec-signzone command such as:

```text
dnssec-signzone -o cisecurity.com ../masters/cisecurity.com Kcisecurity.com.+013+09768.key Kcisecurity.com.+013+45248.key
```

• Reload the configuration and zones.

```text
rndc reload
```

## 8.6 Ensure Full Digital Chain of Trust can be Validated (Automated)

Level: L2

If the zone has a valid signature but the signature is not trusted, the delegation from the
parent zone, or the registrar may not be properly configured. Check with your parent zone
administrator or with your name registrar's process to be sure the required information
has been provided and that sufficient time has been allowed for new DS record to
propagate. Each registrar may have slightly different processes. Generating a DS record
from the KSK will likley provide some of the required information.

```text
# dnssec-dsfromkey -a SHA-256 Kexample.com.+013+09798.key
example.com. IN DS 9798 13 2 D9AA106E44 . . .
```

## 8.7 Ensure Signing Keys are Unique (Automated)

Level: L2

To remediate a duplicate key, perform the following:
• Generate a new key to replace the duplicate key using dnssec-keygen and one of the
recommended algorithms. An example command is shown below:

```text
# dnssec-keygen -a ECDSAP256SHA256 example.org
```

• Implement a rollover period to phase out the duplicate key and replace it with the
the newly generated key.
• Once the key is fully deleted from the active use, remove the file.

## 8.8 Ensure Zones are Signed with NSEC or NSEC3 (Automated)

Level: L2

An NSEC record and NSEC signatures are generated automatically by BIND for DNSSEC
signed zones. If the audit fails, then verify that the zone has a valid signature and has
delegated trust from the parent domain as in the previous recommendations “8.5 Ensure
each Zone has a Valid Digital Signature” and “8.6 Ensure Full Digital Chain of Trust can be
Validated” The signed zone file, or a zone transfer can also be checked for NSEC signatures.
With a command such as:

```text
$ dig @127.0.0.1 example.org AXFR | grep -w 'NSEC'
example.org. 86400 IN NSEC www.example.org. A NS SOA RRSIG NSEC DNSKEY TYPE65534
example.org. 86400 IN RRSIG  NSEC 8 2 86400 20200325222408 20200224212408 4236
. . .
```

Converting NSEC signing to NSEC3 signing is helpful to prevent zone walking of the linked
NSEC records which easily reveal all of the names in a zone. The NSEC3 algorithm creates a
linked list of signed hash values, instead of names, to prevent the simple disclosure of all
names. The rndc signing command can be used to convert NSEC signing to NSEC3 signing.
For example:

```text
#  rndc signing -nsec3param 1 0 10  auto example.org
nsec3param request queued
<wait, check the named logs to ensure the zone has been re-signed>
. . .
zone example.org/IN (signed): sending notifies (serial 2020031005)
. . .
# dig @127.0.0.1 example.org AXFR +onesoa | grep NSEC
example.org. 0 IN RRSIG  NSEC3PARAM 8 2 0 20200422125535 20200323125407 42363 example.org. CCHlbQud0W2XrNlmYHO. . . Kg7ltg== example.org. 0 IN NSEC3PARAM 1 0 10 74139101AD2E623E
. . .
```

## 9.1 Apply Applicable Updates (Automated)

Level: L1

Update BIND to the most current revision available. Institute a patch process that aims to
apply security updates within 30 days of their release. Subscribe to bind-
announce@lists.isc.org on the https://www.isc.org web site to receive notifications of
available BIND updates.

## 9.2 Configure a Logging File Channel (Automated)

Level: L1

In named.conf, configure a channel for a local security log file with the categories config,
dnssec, network, security, updates, xfer-in and xfer-out. The local log file will be within
the chroot directory.

```text
logging {
. . .
    channel local_security_log {
        file "/var/run/named/secure.log" versions 10 size 20m;
        severity debug;
        print-time yes;
    };
    // Config file processing
    category config { local_security_log; };
    // Processing signed responses
    category dnssec { local_security_log; };
    // Network Operations
    category network { local_security_log; };
    // Approved or unapproved requests
    category security { local_security_log; };
    // dynamic updates
    category update { local_security_log; };
    // transfers to the name server
    category xfer-in { local_security_log; };
    // transfers from the name server
    category xfer-out { local_security_log; };
    // Optional debug log file, may be enabled dynamically.
    channel local_debug_log {
        file "/var/run/named/debug.log";
        severity dynamic;
        print-time yes;
    };
    category default { local_debug_log; };
    category general { local_debug_log; };
};
```

## 9.3 Configure a Logging Syslog Channel (Automated)

Level: L1

Configure a syslog channel to capture at least the default and general categories of log
events. For external authoritative name servers, the category lame-servers may be
redirect to null, so that it is not logged. Using lame name servers is common for the
domains used for SPAM and may overload the log with information that is not very useful.

```text
logging {
. . .
        // Syslog
        channel default_syslog {
                syslog daemon;       # send to syslog's daemon facility
                severity info;       # only send priority info and higher
        };
        category default { default_syslog; };
        category general { default_syslog; };
        // Too many lame servers, especially from SPAM
        category lame-servers { null; };
```

## 9.4 Disable the HTTP Statistics Server (Automated)

Level: L1

Remove the statistics-channel option from the configuration file.

## 9.5 Response Rate Limiting and DDOS Mitigation (Automated)

Level: L1

To implement the recommended state, add or update a rate-limit clause in the server’s
options statement. Add a responses-per-second value of 5 or less, similar to the example
below.

```text
options {
 . . .
   rate-limit {
      // Limit Response to Rapid Identical Queries for DDOS mitigation
      responses-per-second 5;
   . . .
};
```

## 9.6 Ensure Signing Keys are Scheduled to be Replaced Periodically (Automated)

Level: L2

To replace an aged key, perform the following:
• Generate a new key to replace the old key using dnssec-keygen and one of the
recommended algorithms. An example command is shown below:

```text
# dnssec-keygen -a ED25519 example.org
# dnssec-keygen -a ED25519 -f KSK example.org
```

• Implement a rollover period to phase out the old key and replace it with the newly
generated key. The older key should have dates set for the keys to be inactive and
then deleted.

```text
# dnssec-settime -I +30d -D +60d  Kexample.org.+013+46651.key
```

• Once the date for key deletion has passed, and the key is no longer included in the
zone, then remove the key files.

## 10.1 Ensure SELinux Is Enabled in Enforcing Mode (Automated)

Level: L2

Perform the following to implement the recommended state:
If SELinux is not enabled in the configuration file, edit the file /etc/selinux/config and set
the value of SELINUX as enforcing and reboot the system for the new configuration to be
effective.

```text
SELINUX=enforcing
```

If the current mode is not enforcing, and an immediate reboot is not possible, the current
mode can be set to enforcing with the setenable command shown below.

```text
# setenforce 1
```

## 10.2 Ensure BIND Processes Run in the named_t Confined Context Type (Automated)

Level: L2

If the running named process is not confined to the named_t SELinux context. Then check
the labeled context for the named binaries and set the binary files to have a context of
named_exec_t as shown below. The named-checkconf executable should have
named_checkconf_exec_t type.

```text
# ls -Z  /usr/sbin/named /usr/sbin/named-checkconf /usr/sbin/unbound-anchor
          system_u:object_r:named_exec_t:s0 /usr/sbin/named system_u:object_r:named_checkconf_exec_t:s0 /usr/sbin/named-checkconf
          system_u:object_r:named_exec_t:s0 /usr/sbin/unbound-anchor
```

If the executable files are not labeled correctly, they may be relabeled with the chcon
command, as shown, however the file system labeling is based on the SELinux file context
mapping polices and the file systems will on some occasions be relabeled according to the
policy.

```text
# chcon -t named_exec_t /usr/sbin/named /usr/sbin/unbound-anchor
# chcon -t named_checkconf_exec_t /usr/sbin/named-checkconf
```

Since the file system may be relabeled based on SELinux policy, it's best to check the
SELinux policy with semanage fcontext -l option. If the policy is not present, then add the
pattern to the policy using the --add option. The restorecon command shown below will
restore the file context label according to the current policy, which is required if a pattern
was added.

```text
# ### Check the Policy
# semanage fcontext -l | grep '/usr/sbin/named*'
/usr/sbin/named            regular file system_u:object_r:named_exec_t:s0 /usr/sbin/named-checkconf  regular file system_u:object_r:named_checkconf_exec_t:
s0
# semanage fcontext -l | grep /usr/sbin/unbound-anchor
/usr/sbin/unbound-anchor   regular file system_u:object_r:named_exec_t:s0
# ### Add to the policy, if not present
# semanage fcontext --add -f f -t named_exec_t /usr/sbin/named
# semanage fcontext --add -f f -t named_exec_t /usr/sbin/unbound-anchor
# semanage fcontext --add -f f -t named_checkconf_exec_t /usr/sbin/named-checkconf
# ### Restore the file labeling accord to the SELinux policy
# restorecon -v /usr/sbin/named /usr/sbin/named-checkconf /usr/sbin/unbound-anchor
```

Restarting the BIND named service will also be required.

## 10.3 Ensure the named_t Process Type is Not in Permissive Mode (Automated)

Level: L2

Perform the following to implement the recommended state:
If the named_t type is in permissive mode; the customized permissive mode should be
deleted with the following semanage command.

```text
# semanage permissive -d named_t
```

## 10.4 Ensure Only the Necessary SELinux Booleans are Enabled (Automated)

Level: L2

Perform the following to implement the recommended state:
Disable the SELinux boolean using the setsebool command as shown below with the -P
option to make the change persistent.

```text
# setsebool -P named_tcp_bind_http_port off
```
