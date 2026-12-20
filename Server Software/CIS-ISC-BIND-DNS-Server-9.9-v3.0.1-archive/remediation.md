# Remediation steps - CIS ISC BIND DNS Server 9.9 Benchmark v3.0.1 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Use a Split-Horizon Architecture (Not Scored)

Level: Authoritative Name Server Caching Only Name Server

Implement Split-Horizon Architecture to separate external and internal DNS services. The
external DNS servers should respond only to names of approved external services, such as
web, email and VPN services.

## 1.2 Do Not Install a Multi-Use System (Not Scored)

Level: Authoritative Name Server Caching Only Name Server

Disable all unnecessary services or move necessary primary services other than DNS to
another server. Leverage the package or services manager for your OS to uninstall or
disable unneeded services. On Red Hat systems, the following commands may be used to
uninstall a package or disable a service:

```text
# yum erase
# systemctl disable .service
```

## 1.3 Dedicated Name Server Role (Scored)

Level: Authoritative Name Server Caching Only Name Server

Authoritative-Only Name Server: For the authoritative-only name server add or modify
the allow-recursion statement to only include the localhost to as shown below.

```text
options {
. . .
allow-rescursion { local; };
```

Caching-Only Name Server: For the caching-only name server remove the non-local zone
statements from the configuration file and restart the server.

## 1.4 Use Secure Upstream Caching DNS Servers (Not Scored)

Level: Caching Only Name Server

Perform the following for remediation:
• Review network architectural, approved internal DNS servers, and block outbound
DNS traffic, except for the approved DNS servers.
• Select an external DNS provider that sufficiently mitigates malicious DNS traffic to
meet your organizational requirements
• Review, test and document the approved external DNS servers, and configure the
internal caching-only DNS servers to use the approved external caching DNS server.

## 1.5 Installing ISC BIND 9 (Scored)

Level: Authoritative Name Server Caching Only Name Server

Installation depends on the operating system platform. The following commands were
tested on RHEL7.

```text
# yum install bind
. . .
# yum install bind-chroot
. . .
```

## 2.1 Run BIND as a non-root User (Scored)

Level: Authoritative Name Server Caching Only Name Server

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

## 2.2 Give the BIND User Account an Invalid Shell (Scored)

Level: Authoritative Name Server Caching Only Name Server

Change the named account to use the nologin shell as shown:

```text
# chsh -s /sbin/nologin named
```

## 2.3 Lock the BIND User Account (Scored)

Level: Authoritative Name Server Caching Only Name Server

## 2.4 Set root Ownership of BIND Directories (Scored)

Level: Authoritative Name Server Caching Only Name Server

To correct the directory ownership, perform the following:

```text
chown -R root $BIND_HOME $RUNDIR
```

## 2.5 Set root Ownership of BIND Configuration Files (Scored)

Level: Authoritative Name Server Caching Only Name Server

Perform the following:
• Capture the output of the previous audit command to a file named nonroot-
files.txt and review any files not owned by root to ensure the files are necessary
and are not expected run-time files. Delete any unnecessary files, and ensure any
run-time files are being created in the appropriate run-time directory.

```text
# find $BIND_HOME -type f \! -user root | egrep -v \
\^$DYNDIR\|\^$SLAVEDIR\^$DATADIR\|\^$RUNDIR\|\^$LOGDIR\|\^$TMPDIR > \
$TMPDIR/nonroot-files.txt
```

• The remaining non-run-time files should be changed to be owned by root, with a
command like the following:

```text
# cat $TMPDIR/nonroot-files.txt | xargs chown root
# rm $TMPDIR/nonroot-files.txt
```

## 2.6 Set Group named or root for BIND Directories and Files (Scored)

Level: Authoritative Name Server Caching Only Name Server

Run the command below to change all BIND directories and files to the group named.

```text
chgrp -R named $BIND_HOME $RUNDIR
```

## 2.7 Set Group and Other Permissions Read-Only for BIND Non-Runtime Directories (Scored)

Level: Authoritative Name Server Caching Only Name Server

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
xargs -a write-dirs.txt chmod go-w
```

## 2.8 Set Group and Other Permissions Read-Only for All BIND Files (Scored)

Level: Authoritative Name Server Caching Only Name Server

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

## 2.9 Isolate BIND with chroot'ed Subdirectory (Scored)

Level: Authoritative Name Server Caching Only Name Server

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
/etc/named.conf and /etc/rndc.key to the real files in the chroot’ed subdirectory,
so that utilities like rndc will work as expected. Do not create symbolic links or
hard links from inside the chroot to external resources! Instead use symbolic
links to point from the outside resources into the chroot.
• Restart the named service and test the configuration.

```text
# systemctl start named.service
```

## 3.1 Ignore Erroneous or Unwanted Queries (Scored)

Level: Authoritative Name Server Caching Only Name Server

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

## 3.2 Restrict Recursive Queries (Scored)

Level: Authoritative Name Server Caching Only Name Server

Authoritative Name Server:
For an authoritative name, insert the following either into the global options or into every
zone section.

```text
allow-recursion { localhost; };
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

## 3.3 Restrict Query Origins (Not Scored)

Level: Authoritative Name Server Caching Only Name Server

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

## 3.4 Restrict Queries of the Cache (Scored)

Level: Authoritative Name Server Caching Only Name Server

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

## 4.1 Use TSIG Keys 256 Bits in Length (Scored)

Level: Authoritative Name Server Caching Only Name Server

For remediation, replace any keys which are too short with a securely generated key with a
length of 256 or 512. The dnssec-keygen command below can be used to generate a key.

```text
$ dnssec-keygen -a HMAC-SHA256 –b 256 -n HOST ns1-ns2.cisecurity.org.
$ cat Kns1-ns2.cisecurity.org.+163+21730.key
ns1-ns2.cisecurity.org. IN KEY 512 3 163 ezoZopbE4Q73HShuFYlf3FRvLWjtNXI5fd0TeQAYOug=
```

## 4.2 Include Cryptographic Key Files (Scored)

Level: Authoritative Name Server Caching Only Name Server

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

## 4.3 Use Unique Keys for Each Pair of Hosts (Scored)

Level: Authoritative Name Server Caching Only Name Server

Generate unique keys for host to host communication. The command below can be used to
generate 2 files, and \<name\>.key file and a \<name\>.private file with secret keys of suitable
length with base64 encoding. The files themselves are not needed, and should be securely
deleted once the values are copied into a key file for including in the named configuration.

```text
$ dnssec-keygen -a HMAC-SHA256 –b 256 -n HOST ns1-ns2.cisecurity.org
Kns1-ns2.cisecurity.org.+163+13013
$ cat Kns1-ns2.cisecurity.org.+163+13013.key
ns1-ns2.cisecurity.org. IN KEY 512 3 163 9FQ2dYCQ17HJwDi/uHgANh2dlb8M7eb+F4AjML8tTdA=
```

## 4.4 Restrict Access to All Key Files (Scored)

Level: Authoritative Name Server Caching Only Name Server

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

## 4.5 Protect TSIG Key Files During Deployment (Not Scored)

Level: Authoritative Name Server

Perform the following:
• Correct the deployment procedure to ensure secure transmission and intermediate
storage protection of keys during deployment.
• Regenerate new keys via the corrected procedure and replace all previous TSIG
keys.

## 5.1 Securely Authenticate Zone Transfers (Scored)

Level: Authoritative Name Server

Generate TSIG keys 256 bits in length, unique for each host-to-host communication.
Securely Transfer the keys and configure the keys to be required in all allow-transfer
statements.

## 5.2 Securely Authenticate Dynamic Updates (Scored)

Level: Authoritative Name Server

Perform the following steps for remediation:
• Remove any allow-update options from the global options configuration.
• Replace or add allow-update options to the zone files to specify a securely
generated TSIG or SIG(0) key identifier, along with the appropriate domain or sub-
domain, and the appropriate resource record type.

## 5.3 Securely Authenticate Update Forwarding (Scored)

Level: Authoritative Name Server

Modify any allow-update-forwarding options to specify a securely generated TSIG or
SIG(0) key identifier used by the DHCP server.

## 6.1 Hide BIND Version String (Scored)

Level: Authoritative Name Server Caching Only Name Server

Add or modify the version option to have a value of none in the BIND global options, as
shown below.

```text
options {
version none;
. . .
}
```

## 6.2 Hide Nameserver ID (Scored)

Level: Authoritative Name Server Caching Only Name Server

To explicitly disable NSID support, add or modify the server-id option in the global BIND
options with a value of none as shown below.

```text
server-id none;
```

## 7.1 Do Not Define a Static Source Port (Scored)

Level: Authoritative Name Server Caching Only Name Server

Either remove the port specification from the query-source or the query-source-v6
option or use an * for the port number.

## 7.2 Enable DNSSEC Validation (Scored)

Level: Caching Only Name Server

Perform the following for remediation:
• Check the BIND configuration files, and in the global options set the two options
dnssec-enable and dnssec-validation to yes as shown below:

```text
dnssec-enable yes
dnssec-validation yes
```

• Restart the named server.

## 7.3 Disable the dnssec-accept-expired Option (Scored)

Level: Caching Only Name Server

Change the dnssec-accept-expired option to have a value of no, or remove the option
from the configuration files.

## 8.1 Apply Applicable Updates (Scored)

Level: Authoritative Name Server Caching Only Name Server

Update BIND to the most current revision available. Institute a patch process that aims to
apply security updates within 30 days of their release. Subscribe to bind-
announce@lists.isc.org on the https://www.isc.org web site to receive notifications of
available BIND updates.

## 8.2 Configure a Logging File Channel (Scored)

Level: Authoritative Name Server Caching Only Name Server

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

## 8.3 Configure a Logging Syslog Channel (Scored)

Level: Authoritative Name Server Caching Only Name Server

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

## 8.4 Disable the HTTP Statistics Server (Scored)

Level: Authoritative Name Server Caching Only Name Server

Remove the statistics-channel option from the configuration file.
