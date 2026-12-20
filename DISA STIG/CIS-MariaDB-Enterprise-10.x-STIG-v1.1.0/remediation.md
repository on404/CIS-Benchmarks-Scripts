# Remediation steps - CIS MariaDB Enterprise 10.x STIG Benchmark v1.1.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 MADB-10-000100 MariaDB must limit the number of concurrent sessions to an organization-defined number per user for all accounts and/or account types. (Manual)

Level: CAT III

To limit the number of connections allowed by a specific user, as a user with
appropriate privileges, run the following SQL:

```text
MariaDB> GRANT USAGE ON *.* TO  'username'@'host'  WITH MAX_USER_CONNECTIONS number_of_connections;
```

## 1.2 MADB-10-000200 MariaDB must integrate with an organization-level authentication/access mechanism providing account management and automation for all users, groups, roles, and any other principals. (Manual)

Level: CAT I

Integrate MariaDB security with an organization-level authentication/access mechanism
providing account management for all users, groups, roles, and any other principals.
As the database administrator, install and configure the PAM authentication module:

```text
MariaDB> INSTALL SONAME 'auth_pam';
```

PAM supports many authentication methods including LDAP, Active Directory, and
Kerberos. Each method must be configured properly in the /etc/pam.conf file or the
/etc/pam.d directory.
To alter non-PAM authenticated users to using PAM:

```text
MariaDB> ALTER USER 'username'@'host' IDENTIFIED VIA pam USING mariadb_ldap;
```

## 1.3 MADB-10-000300 MariaDB must enforce approved authorizations for logical access to information and system resources in accordance with applicable access control policies. (Manual)

Level: CAT I

Create and/or maintain documentation on the appropriate permissions on database
objects for each kind (group role) of user.
Implement these permissions in the database and remove any permissions that exceed
those documented.
The following are examples of how to use role privileges in MariaDB to enforce access
controls. Run these as the database administrator. For a complete list of privileges,
refer to the official documentation: https://mariadb.com/kb/en/grant/
Roles Example 1
The following example demonstrates how to create an admin role with SHUTDOWN
privileges.
As the database administrator, run the following SQL:

```text
MariaDB> CREATE ROLE admin;
MariaDB> GRANT SHUTDOWN ON *.* TO admin;
```

External - General
Roles Example 2
The following example demonstrates how to create a user make the user a member of
the admin role.
As the database administrator, run the following SQL:

```text
MariaDB> CREATE USER 'admin_user'@'host' IDENTIFIED VIA PAM;
MariaDB> GRANT admin TO 'admin_user'@'%';
```

Roles Example 3
The following demonstrates how to revoke privileges from a role using REVOKE.
As the database administrator, run the following SQL:

```text
MariaDB> REVOKE admin FROM 'admin_user'@'host';
```

Roles Example 4
The following demonstrates how to modify privileges for a role using GRANT.
As the database administrator, run the following SQL:

```text
MariaDB> GRANT PROCESS ON *.* TO admin;
```

The following are examples of how to use grant privileges in MariaDB to enforce access
controls on objects.
Grant Example 1
The following example demonstrates how to grant INSERT on a table to a role.
As the database administrator, run the following SQL:

```text
MariaDB> GRANT INSERT ON test.t1 TO admin;
```

Grant Example 2
The following example demonstrates how to grant ALL PRIVILEGES on a table to a role.
As the database administrator, run the following SQL:

```text
MariaDB> GRANT ALL PRIVILEGES ON test.t1 TO admin;
```

Grant Example 3
The following example demonstrates how to grant a role to a role.
As the database administrator, run the following SQL:

```text
MariaDB> CREATE ROLE admin_master;
MariaDB> GRANT admin TO admin_master;
```

External - General
Revoke Example 1
The following example demonstrates how to revoke access from a role.
As the database administrator, run the following SQL:

```text
MariaDB> REVOKE PROCESS ON *.* FROM admin;
```

To change authentication requirements for the database, as the OS administrator,
review the configuration file(s) in /etc/pam.conf or /etc/pam.d directory.
After changes to the configuration file(s) /etc/pam.conf or /etc/pam.d, reload the
server:

```text
# SYSTEMD SERVER ONLY
$ sudo systemctl reload mariadb
# INITD SERVER ONLY
$ sudo service mariadb reload
```

## 1.4 MADB-10-000400 MariaDB must protect against a user falsely repudiating having performed organization-defined actions. (Manual)

Level: CAT II

Remove shared accounts which are not documented and have been determined to not
be necessary.

```text
MariaDB> DROP USER 'user'@'hostname';
```

## 1.5 MADB-10-000500 MariaDB must provide audit record generation capability for DoD-defined auditable events within all DBMS/database components. (Manual)

Level: CAT II

Configure MariaDB to generate audit records for at least the DoD minimum set of
events.
Edit the mariadb-enterprise.cnf configuration file located in /etc/my.cnf.d/.
Under [mariadb], add the following:

```text
server_audit_logging = ON
```

Save the configuration file. This change will not take effect until MariaDB Enterprise
Server is restarted.
Using the MariaDB Enterprise Audit plugin, MariaDB can be configured to audit these
requests.
The MariaDB Enterprise Audit plugin can be configured to audit these changes.
Update necessary audit filters. Ex:

```text
MariaDB> DELETE FROM mysql.server_audit_filters WHERE filtername = 'default';
MariaDB> INSERT INTO mysql.server_audit_filters (filtername, rule)
   VALUES ('default',
      JSON_COMPACT(
         '{
            "connect_event": [
               "CONNECT",
               "DISCONNECT"
            ],
            "query_event": [
                "ALL"
            ]
         }'
      ));
```

More information about MariaDB auditing can be found here:
https://mariadb.com/docs/security/mariadb-enterprise-audit/

## 1.6 MADB-10-000600 MariaDB must allow only the ISSM (or individuals or roles appointed by the ISSM) to select which auditable events are to be audited. (Manual)

Level: CAT II

Grant the necessary privileges to authorized users. Example:

```text
MariaDB> GRANT ALL PRIVILEGES ON mysql.server_audit_filters TO 'username'@'host';
MariaDB> GRANT ALL PRIVILEGES ON mysql.server_audit_users TO 'username'@'host';
```

For users found with access who are not authorized to modify audit filters, review the
user's privileges, and update accordingly.

## 1.7 MADB-10-000700 MariaDB must be able to generate audit records when privileges/permissions are retrieved. (Manual)

Level: CAT II

The MariaDB Enterprise Audit plugin can be configured to audit these changes.
Update necessary audit filters to include query_event ALL. Example:
External - General

```text
MariaDB> DELETE FROM mysql.server_audit_filters WHERE filtername = 'default';
MariaDB> INSERT INTO mysql.server_audit_filters (filtername, rule)
   VALUES ('default',
      JSON_COMPACT(
         '{
            "connect_event": [
               "CONNECT",
               "DISCONNECT"
            ],
            "query_event": [
                "ALL"
            ]
         }'
      ));
```

## 1.8 MADB-10-000800 MariaDB must be able to generate audit records when unsuccessful attempts to retrieve privileges/permissions occur. (Manual)

Level: CAT II

Verify the MariaDB Enterprise Audit plugin is loaded and actively logging:

```text
MariaDB> SHOW GLOBAL STATUS LIKE 'Server_audit_active';
```

Check what filters are in place by running the following as an administrative user:

```text
MariaDB> SELECT * FROM mysql.server_audit_filters;
```

Update the filters as necessary.

## 1.9 MADB-10-000900 MariaDB must initiate session auditing upon startup. (Manual)

Level: CAT II

If not already exists, create a named filter with the required auditing for the user in
question. Example:

```text
MariaDB> INSERT INTO mysql.server_audit_filters (filtername, rule)
   VALUES ('session_auditing',
      JSON_COMPACT(
         '{
            "connect_event": [
               "CONNECT",
               "DISCONNECT"
            ],
            "table_event":[
               "WRITE",
               "CREATE",
```

External - General

```text
         "DROP",
         "RENAME",
         "ALTER"
      ]
   }'
));
```

Then assign the named filter to the user. Example:

```text
MariaDB> INSERT INTO mysql.server_audit_users (host, user, filtername) VALUES ("%", "username", "session_auditing");
```

Reload filters.

```text
MariaDB> SET GLOBAL server_audit_reload_filters = ON;
```

## 1.10 MADB-10-001000 MariaDB must produce audit records containing sufficient information to establish what type of events occurred. (Manual)

Level: CAT II

Update necessary audit filters. For example:

```text
MariaDB> DELETE FROM mysql.server_audit_filters WHERE filtername = 'default';
MariaDB> INSERT INTO mysql.server_audit_filters (filtername, rule)
   VALUES ('default',
      JSON_COMPACT(
         '{
            "connect_event": [
               "CONNECT",
               "DISCONNECT"
            ],
            "query_event": [
                "ALL"
            ]
         }'
      ));
```

## 1.11 MADB-10-001600 MariaDB must include additional, more detailed, organization-defined information in the audit records for audit events identified by type, location, or subject. (Manual)

Level: CAT II

Update necessary audit filters. For example:

```text
MariaDB> DELETE FROM mysql.server_audit_filters WHERE filtername = 'default';
MariaDB> INSERT INTO mysql.server_audit_filters (filtername, rule)
   VALUES ('default',
      JSON_COMPACT(
         '{
            "connect_event": [
               "CONNECT",
               "DISCONNECT"
            ],
            "query_event": [
                "ALL"
            ]
         }'
      ));
```

## 1.12 MADB-10-001700 MariaDB must by default shut down upon audit failure, to include the unavailability of space for more audit log records; or must be configurable to shut down upon audit failure. (Manual)

Level: CAT II

Modify DBMS, OS, or third-party logging application settings to alert appropriate
personnel when a specific percentage of log storage capacity is reached.

## 1.13 MADB-10-001800 MariaDB must be configurable to overwrite audit log records, oldest first (First-In-First-Out - FIFO), in the event of unavailability of space for more audit log records. (Manual)

Level: CAT II

Establish a process with accompanying tools for monitoring available disk space and
ensuring that sufficient disk space is maintained to continue generating audit logs,
overwriting the oldest existing records if necessary.
To set up the audit logs to write to sylog:
Edit the mariadb-enterprise.cnf file. Add the following under the [mariadb] section:
server_audit_output_type = 'syslog' After the .cnf file is updated and saved,
the mariadb database service must be restarted.
If not writing to syslog, log rotation and purging should be configured.

## 1.14 MADB-10-002000 The audit information produced by MariaDB must be protected from unauthorized read access. (Manual)

Level: CAT II

If the audit.log file permissions do not comply with organization's standards, change
the permissions. Example:

```text
$ chown user:group /path/to/audit.log
$ chmod 660 /path/to/audit.log
```

If the MariaDB server is configured to use syslog for logging, consult the organization's
syslog setting for permissions and ownership of logs with respect to who can modify
them.

## 1.15 MADB-10-002100 The audit information produced by MariaDB must be protected from unauthorized modification. (Manual)

Level: CAT II

If the audit.log file permissions do not comply with organization's standards, change the
permissions. Example:

```text
$ chown user:group /path/to/audit.log
$ chmod 660 /path/to/audit.log
```

If the MariaDB server is configured to use syslog for logging, consult the organization's
syslog setting for permissions and ownership of logs with respect to who can modify
them.

## 1.16 MADB-10-002200 The audit information produced by MariaDB must be protected from unauthorized deletion. (Manual)

Level: CAT II

If the audit.log file permissions do not comply with organization's standards, change the
permissions. Example:

```text
$ chown user:group /path/to/audit.log
$ chmod 660 /path/to/audit.log
```

If the MariaDB server is configured to use syslog for logging, consult the organization's
syslog setting for permissions and ownership of logs with respect to who can modify
them.

## 1.17 MADB-10-002300 MariaDB must protect its audit features from unauthorized access. (Manual)

Level: CAT II

If the audit.log file permissions do not comply with organization's standards, change the
permissions. Example:

```text
$ chown user:group /path/to/audit.log
$ chmod 660 /path/to/audit.log
```

If the MariaDB server is configured to use syslog for logging, consult the organization's
syslog setting for permissions and ownership of logs with respect to who can modify
them.

## 1.18 MADB-10-002400 MariaDB must protect its audit configuration from unauthorized modification. (Manual)

Level: CAT II

If the audit.log file permissions do not comply with organization's standards, change the
permissions. Example:

```text
$ chown user:group /path/to/audit.log
$ chmod 660 /path/to/audit.log
```

If the MariaDB server is configured to use syslog for logging, consult the organization's
syslog setting for permissions and ownership of logs with respect to who can modify
them.

## 1.19 MADB-10-002500 MariaDB must protect its audit features from unauthorized removal. (Manual)

Level: CAT II

If the audit.log file permissions do not comply with organization's standards, change the
permissions. Example:

```text
$ chown user:group /path/to/audit.log
$ chmod 660 /path/to/audit.log
```

If the MariaDB server is configured to use syslog for logging, consult the organization's
syslog setting for permissions and ownership of logs with respect to who can modify
them.

## 1.20 MADB-10-002600 MariaDB must limit privileges to change software modules, to include stored procedures, functions and triggers, and links to software external to the DBMS. (Manual)

Level: CAT II

Remove privileges from users identified as not authorized to install/uninstall MariaDB
Enterprise Server plugins.
Implement procedures to monitor for unauthorized changes to DBMS software libraries,
related software application libraries, and configuration files. If a third-party automated
tool is not employed, an automated job that reports file information on the directories
and files of interest and compares them to the baseline report for the same will meet the
requirement.

## 1.21 MADB-10-002700 The MariaDB software installation account must be restricted to authorized users. (Manual)

Level: CAT I

Develop, document, and implement procedures to restrict and track use of the MariaDB
software installation account.

## 1.22 MADB-10-002800 Database software, including MariaDB configuration files, must be stored in dedicated directories, separate from the host OS and other applications. (Manual)

Level: CAT II

Install all applications on directories separate from the MariaDB software library
directory. Relocate any directories or reinstall other application software that currently
shares the MariaDB software library directory.
External - General

## 1.23 MADB-10-002900 Database objects (including but not limited to tables, indexes, storage, stored procedures, functions, triggers, links to software external to MariaDB, etc.) must be owned by database/MariaDB principals authorized for ownership. (Manual)

Level: CAT II

Assign ownership of authorized objects to authorized object owner accounts.

## 1.24 MADB-10-003000 The role(s)/group(s) used to modify database structure (including but not necessarily limited to tables, indexes, storage, etc.) and logic modules (stored procedures, functions, triggers, links to software external to the MariaDB, etc.) must be restricted to authorized users. (Manual)

Level: CAT II

As the database administrator, revoke any permissions from a role that are deemed
unnecessary by running the following SQL:
External - General

```text
MariaDB> REVOKE  PERMISSION FROM ROLE_NAME ;
```

Revoke any roles from a user if they are deemed unnecessary by running the following
SQL:

```text
MariaDB> REVOKE  ROLE_NAME  FROM  test_user ;
```

If the revoked role is the default role for the user, the REVOKE command should be
followed by a command to set a new default role that has appropriate permissions, or
no default role:

```text
MariaDB> SET DEFAULT ROLE NONE FOR  test_user ;
MariaDB> SET DEFAULT ROLE  ROLE_NAME  for  test_user ;
```

## 1.25 MADB-10-003100 Default demonstration and sample databases, database objects, and applications must be removed. (Automated)

Level: CAT II

If a test database is found, this is a sign that the mysql_secure_installation script was
not ran when the database software was installed. It is recommended to do so. This
script will prompt the user to set the MariaDB root user's password, remove all
anonymous users, disallow the root user from logging in remotely to the database,
remove the test database and access to it, and then reload the privilege tables.

```text
$ mariadb-secure-installation
```

reply Y to setting a root password if one is not already set.
External - General
reply Y to Remove anonymous users
reply Y to disallow root login remotely
reply Y to Remove test database and access to it
reply Y to Reload privilege tables now (this ensures that all changes made so far will
take effect immediately)
Note: For this request only the "reply Y to Remove" test database and access to it is
necessary, but "Y" to all the questions is recommended.
Alternatively, simply dropping the test database will remedy the finding.

```text
MariaDB> DROP DATABASE test;
```

## 1.26 MADB-10-003200 Unused database components, DBMS software, and database objects must be removed. (Manual)

Level: CAT II

To uninstall the plugin but leave the libraries in place:

```text
MariaDB> UNINSTALL PLUGIN plugin_name;
```

To uninstall the plugin and the associated libraries:

```text
MariaDB> UNINSTALL SONAME plugin_name;
```

## 1.27 MADB-10-003400 Access to external executables must be disabled or restricted. (Manual)

Level: CAT II

To disable LOAD DATA LOCAL INFILE make the following update as the database
administrator:
Edit the mariadb-enterprise.cnf configuration file located in /etc/my.cnf.d/.
Under [mariadb], add the following:

```text
local_infile = 0
```

Save the configuration file. This change will not take effect until MariaDB Enterprise
Server is restarted.
To remove FILE and GRANT OPTION privileges use the right combination of the following
commands:
1. revoke FILE privilege from a user

```text
MariaDB> REVOKE FILE FROM 'user'@'host';
```

2. revoke FILE privilege from a role
External - General

```text
MariaDB>  REVOKE FILE FROM role;
```

3. revoke GRANT OPTION privilege from a user

```text
MariaDB> REVOKE GRANT OPTION FROM 'user'@'host';
```

4. revoke a role grant from a user

```text
MariaDB>  REVOKE ROLE FROM grantee;
```

## 1.28 MADB-10-003500 MariaDB must be configured to prohibit or restrict the use of organization-defined functions, ports, protocols, and/or services, as defined in the PPSM CAL and vulnerability assessments. (Manual)

Level: CAT II

Modify the MariaDB configuration file located within /etc/my.cnf.d/ and update the
variable port to an acceptable port. Restart MariaDB Enterprise Server.
Example:

```text
[server]
port = 4008
```

## 1.29 MADB-10-003600 MariaDB must uniquely identify and authenticate organizational users (or processes acting on behalf of organizational users). (Manual)

Level: CAT II

Remove shared accounts which are not documented and have been determined to not
be necessary.

```text
MariaDB> DROP USER 'user'@'hostname';
```

## 1.30 MADB-10-003700 If MariaDB authentication, using passwords, is employed, then MariaDB must enforce the DOD standards for password complexity. (Manual)

Level: CAT I

Locate the MariaDB Enterprise Server configuration file (mariadb-enterprise.cnf)
which contains the simple_password_check plugin variables within /etc/my.cnf.d/.
Edit the variables.
Example:

```text
simple_password_check_digits = 2
simple_password_check_letters_same_case = 2 simple_password_check_minimal_length = 15 simple_password_check_other_characters = 2
```

## 1.31 MADB-10-003750 If MariaDB authentication using passwords is employed, MariaDB must enforce the DOD standards for password lifetime. (Automated)

Level: CAT II

Locate the MariaDB Enterprise Server configuration file (mariadb-enterprise.cnf)
that contains the password variables within /etc/my.cnf.d/. Edit the variables.
Example:

```text
default_password_lifetime = 60
```

## 1.32 MADB-10-003800 If passwords are used for authentication, MariaDB must store only hashed, salted representations of passwords. (Manual)

Level: CAT I

Document all applications, scripts, etc., which connect to the database server. Ensure
passwords, if stored, are encrypted and secure.

## 1.33 MADB-10-003900 If passwords are used for authentication, MariaDB must transmit only encrypted representations of passwords. (Automated)

Level: CAT I

As the administrator locate the MariaDB configuration file to change. This varies
depending on setup and how configuration files are managed but should be in
/etc/my.cnf.d/. It is recommended to have a separate configuration file within this
directory for SSL connection information.
In the [server] section add the lines for SSL:
External - General

```text
ssl
ssl-ca=/path/to/ssl/ca-cert.pem
ssl-cert=/path/to/ssl/server-cert.pem
ssl-key=/path/to/ssl/server-key.pem
```

Restart of the MariaDB Server and verify SSL is being used.

```text
MariaDB> STATUS;
```

Verify line beginning with "SSL:".

## 1.34 MADB-10-004000 MariaDB, when utilizing PKI-based authentication, must validate certificates by performing RFC 5280-compliant certification path validation. (Automated)

Level: CAT II

As the administrator locate the MariaDB configuration file to change. This varies
depending on setup and how configuration files are managed but should be in
/etc/my.cnf.d/. It is recommended to have a separate configuration file within this
directory for SSL connection information.
In the [server] section add the lines for SSL:

```text
ssl-ca=/path/to/ssl/ca-cert.pem
ssl-cert=/path/to/ssl/server-cert.pem
ssl-key=/path/to/ssl/server-key.pem
```

To fully implement SSL for MariaDB, the client settings and user accounts need to be
set up as well. More information can be found here:
https://mariadb.com/kb/en/securing-connections-for-client-and-server/

## 1.35 MADB-10-004100 MariaDB must enforce authorized access to all PKI private keys stored/used by the DBMS. (Automated)

Level: CAT I

If the SSL files are not secured properly in the file system, change the ownership and
permissions with operating system operations.
Example:

```text
chown mysql:mysql /path/to/file
chmod 440 /path/to/file
```

## 1.36 MADB-10-004200 MariaDB must map PKI ID to an associated user account. (Manual)

Level: CAT II

Example command to create users with proper X509 certificate subject and issuer:

```text
MariaDB>CREATE USER 'janedoe'@'%' IDENTIFIED BY 'Some_Password_Here_$9' REQUIRE SUBJECT '/C=US/ST=Ohio/L=Columbus/O=MariaDB Corporation/CN=Jane Doe' AND ISSUER '/C=US/ST=Ohio/L=Columbus/O=MariaDB Corporation/CN=MariaDB CA';
```

## 1.37 MADB-10-004300 MariaDB must obscure feedback of authentication information during the authentication process to protect the information from possible exploitation/use by unauthorized individuals. (Manual)

Level: CAT I

When connecting to the database, the username and password are sent to the server
via the command line interface or other connector interface. Using the command line
interface, passing the -p or --password flags but not including the password in the
command will prompt for the password and not display it on the screen as typed.
Example:

```text
mariadb -u username -p
```

## 1.38 MADB-10-004400 MariaDB must use NIST FIPS 140-2/140-3 validated cryptographic modules for cryptographic operations. (Manual)

Level: CAT I

If crypto.fips_enabled = 0, for Red Hat Linux, configure the operating system to
implement DOD-approved encryption by following the steps below:
To enable strict FIPS compliance, the fips=1 kernel option must be added to the kernel
command line during system installation so key generation is done with FIPS-approved
algorithms and continuous monitoring tests in place.
Enable FIPS mode with the following command:
sudo fips-mode-setup --enable
Modify the kernel command line of the current kernel in the "grub.cfg" file by adding the
following option to the GRUB_CMDLINE_LINUX key in the "/etc/default/grub" file and
then rebuild the "grub.cfg" file:

```text
fips=1
```

Changes to "/etc/default/grub" require rebuilding the "grub.cfg" file as follows: On
BIOS-based machines, use the following command:

```text
# sudo grub2-mkconfig -o /boot/grub2/grub.cfg
```

On UEFI-based machines, use the following command:

```text
# sudo grub2-mkconfig -o /boot/efi/EFI/redhat/grub.cfg
```

If /boot or /boot/efi reside on separate partitions, the kernel parameter
"boot=\<partition of /boot or /boot/efi\>" must be added to the kernel command
line. Identify a partition by running the df /boot or df /boot/efi command:
External - General

```text
# sudo df /boot
```

Filesystem 1K-blocks Used Available Use% Mounted on

```text
/dev/sda1 495844 53780 416464 12% /boot
```

To ensure the "boot=" configuration option will work even if device naming changes
occur between boots, identify the universally unique identifier (UUID) of the partition
with the following command:

```text
# sudo blkid /dev/sda1
/dev/sda1: UUID="05c000f1-a213-759e-c7a2-f11b7424c797" TYPE="ext4"
```

For the example above, append the following string to the kernel command line:

```text
boot=UUID=05c000f1-a213-759e-c7a2-f11b7424c797
```

Reboot the system for the changes to take effect.
More information can be found here: RedHat:
https://access.redhat.com/documentation/en-
us/red_hat_enterprise_linux/7/html/security_guide/chap-
federal_standards_and_regulations Ubuntu: https://security-
certs.docs.ubuntu.com/en/fips

## 1.39 MADB-10-004500 The MariaDB must uniquely identify and authenticate nonorganizational users (or processes acting on behalf of nonorganizational users). (Manual)

Level: CAT II

Remove shared accounts which are not documented and have been determined to not
be necessary.

```text
MariaDB> DROP USER 'user'@'hostname';
```

## 1.40 MADB-10-004600 MariaDB must separate user functionality (including user interface services) from database management functionality. (Automated)

Level: CAT II

Configure MariaDB Enterprise Server to separate database administration and general
user functionality.
Do not grant Create user, Event, Process, Proxy, Reload, Replication client, Replication
slave, Show databases, Shutdown, Super, Create tablespace privileges to users and
roles that do not require it.
To remove privileges, refer to the following examples:
1. Revoke privileges from a specific user:

```text
MariaDB> REVOKE SUPER, PROCESS ON *.* FROM 'user'@'host';
```

2. Revoke privileges from a role:

```text
MariaDB> REVOKE 'role' FROM 'user'@'host';
```

## 1.41 MADB-10-004700 MariaDB must invalidate session identifiers upon user logout or other session termination. (Automated)

Level: CAT II

As the administrator locate the my.cnf file to change. For Centos, RedHat, and similar
distributions this will be in /etc/my.cnf.d/.
In the [mariadb] section add the lines:
tcp_keepalive_interval == seconds
https://mariadb.com/docs/reference/mdb/system-variables/tcp_keepalive_interval/
tcp_keepalive_probes == number of probes
https://mariadb.com/docs/reference/mdb/system-variables/tcp_keepalive_probes/
tcp_keepalive_time == seconds https://mariadb.com/docs/reference/mdb/system-
variables/tcp_keepalive_time/
tcp_nodelay == boolean (off or on)
https://mariadb.com/docs/reference/mdb/system-variables/tcp_nodelay/
max_statement_time == seconds https://mariadb.com/docs/reference/mdb/system-
variables/max_statement_time/

## 1.42 MADB-10-004900 MariaDB must maintain the authenticity of communications sessions by guarding against man-in-the-middle attacks that guess at Session ID values. (Automated)

Level: CAT II

Modify the MariaDB configuration file located within /etc/my.cnf.d/ and set the
variable require_secure_transport to "ON" under the server section. Restart
MariaDB Enterprise Server.
Example:

```text
[server]
require_secure_transport = ON
```

## 1.43 MADB-10-005000 MariaDB must fail to a secure state if system initialization fails, shutdown fails, or aborts fail. (Automated)

Level: CAT II

If value of log_bin is "OFF", modify the MariaDB configuration file. This can be found in
/etc/my.cnf.d/.
Optionally specify the location of the binary logs by specifying the full path for the binary
logs.

```text
[mariadb]
log_bin=mariadb_bin
```

## 1.44 MADB-10-005100 In the event of a system failure, MariaDB must preserve any information necessary to determine cause of failure and any information necessary to return to operations with least disruption to mission processes. (Automated)

Level: CAT II

If value of log_bin is "OFF", modify the MariaDB configuration file. This can be found in
/etc/my.cnf.d/.
Optionally specify the location of the binary logs by specifying the full path for the binary
logs.

```text
[mariadb]
log_bin=mariadb_bin
```

## 1.45 MADB-10-005200 MariaDB must protect the confidentiality and integrity of all information at rest. (Manual)

Level: CAT I

MariaDB's data-at-rest encryption requires the use of a key management and
encryption plugin. These plugins are responsible both for the management of encryption
keys and for the actual encryption and decryption of data. MariaDB supports the use of
multiple encryption keys. Each encryption key uses a 32-bit integer as a key identifier. If
the specific plugin supports key rotation, then encryption keys can also be rotated,
which creates a new version of the encryption key.
The File Key Management plugin that ships with MariaDB is a key management and
encryption plugin that reads encryption keys from a plain-text file. Although the plugin's
shared library is distributed with MariaDB by default, the plugin is not installed by
MariaDB by default. The plugin can be installed by providing the --plugin-load or the
--plugin-load-add options. This can be specified as a command-line argument to
mysqld or it can be specified in a relevant server option group in an option file. For
example:

```text
[mariadb]
...
plugin_load_add = file_key_management
```

Creating the Key File: To encrypt tables with encryption keys using the File Key
Management plugin, first create the file that contains the encryption keys. The file must
contain two pieces of information for each encryption key. First, each encryption key
must be identified with a 32-bit integer as the key identifier. Second, the encryption key
itself must be provided in hex-encoded form. These two pieces of information must be
separated by a semicolon.
For example, the file is formatted in the following way:

```text
<encryption_key_id1>;<hex-encoded_encryption_key1> <encryption_key_id2>;<hex-encoded_encryption_key2>
```

The key file can also be optionally encrypted to make it less accessible from the file
system. That is explained further in the section below.
The File Key Management plugin uses Advanced Encryption Standard (AES) to encrypt
data, which supports 128-bit, 192-bit, and 256-bit encryption keys. Therefore, the plugin
also supports 128-bit, 192-bit, and 256-bit encryption keys.
Random encryption keys can be generated using the openssl rand command. For
example, to create a random 256-bit (32-byte) encryption key, run the following
command:

```text
$ openssl rand -hex 32 a7addd9adea9978fda19f21e6be987880e68ac92632ca052e5bb42b1a506939a
```

External - General
Copy this encryption key to the key file using a text editor, or append a series of keys to
a new key file. For example, to append three new encryption keys to a new key file,
execute the following:

```text
$ sudo openssl rand -hex 32 >> /etc/mysql/encryption/keyfile
$ sudo openssl rand -hex 32 >> /etc/mysql/encryption/keyfile
$ sudo openssl rand -hex 32 >> /etc/mysql/encryption/keyfile
```

The new key file would look something like the following after this step:

```text
a7addd9adea9978fda19f21e6be987880e68ac92632ca052e5bb42b1a506939a 49c16acc2dffe616710c9ba9a10b94944a737de1beccb52dc1560abfdd67388b 8db1ee74580e7e93ab8cf157f02656d356c2f437d548d5bf16bf2a56932954a3
```

The key file still needs to have a key identifier for each encryption key added to the
beginning of each line. Key identifiers do not need to be contiguous. Open the new key
file in the preferred text editor and add the key identifiers. For example, the key file
would look something like the following after this step:

```text
1;a7addd9adea9978fda19f21e6be987880e68ac92632ca052e5bb42b1a506939a 2;49c16acc2dffe616710c9ba9a10b94944a737de1beccb52dc1560abfdd67388b 100;8db1ee74580e7e93ab8cf157f02656d356c2f437d548d5bf16bf2a56932954a3
```

The key identifiers give the user a way to reference the encryption keys from MariaDB.
In the example above, encryption keys can be referenced using the key identifiers 1, 2,
or 100 with the ENCRYPTION_KEY_ID table option or with system variables such as
innodb_default_encryption_key_id. Multiple encryption keys are not always
necessary; the encryption key with the key identifier "1" is the only mandatory
encryption key.
Once the File Key Management Plugin is enabled, use it by creating an encrypted table:

```text
CREATE TABLE t (i int) ENGINE=InnoDB ENCRYPTED=YES
```

Now, table t will be encrypted using the encryption key from the key file.

## 1.46 MADB-10-005400 Database contents must be protected from unauthorized and unintended information transfer by enforcement of a data-transfer policy. (Manual)

Level: CAT II

Modify any code used for moving data from production to development/test systems to
comply with the organization-defined data transfer policy, and to ensure copies of
production data are not left in unsecured locations.

## 1.47 MADB-10-005500 MariaDB must prevent unauthorized and unintended information transfer via shared system resources. (Manual)

Level: CAT II

Modify any code used for moving data from production to development/test systems to
comply with the organization-defined data transfer policy, and to ensure copies of
production data are not left in unsecured locations.

## 1.48 MADB-10-005600 Access to database files must be limited to relevant processes and to authorized, administrative users. (Manual)

Level: CAT II

By default all of the MariaDB database files, log files, and backup files are located in the
/var/lib/mysql.
To find the location of the datadir run this command:

```text
Mariadb > SHOW GLOBAL VARIABLES LIKE 'datadir';
```

Check the /etc/my.cnf file for the following variables to determine if any of these files
have a nondefault location configured. Only variables that specify a directory different
from datadir will be in a different directory. If the variable only specifies a file name
that file will still be in the datadir directory.

```text
error_log
innodb_log_group_home_dir
innodb_temp_data_file_path
innodb_tmpdir
innodb_undo_directory
innodb_temp_data_file_path
innodb_tmpdir
log_bin_basename
log_error
relay_log_basename
relay_log_file_info
sql_error_log_filename
tmpdir
```

Configure the permissions granted by the operating system/file system on the database
files, database log files, and database backup files so that only relevant system
accounts and authorized system administrators and database administrators with a
need to know are permitted to read/view these files.
Any files (e.g., extra configuration files) created in datadir, or a nondefault directory
defined by a variable above, must be owned by the database administrator, with only
owner permissions to read, write, and execute.
External - General

## 1.49 MADB-10-005700 MariaDB must check the validity of all data inputs except those specifically identified by the organization. (Manual)

Level: CAT II

Modify database code to properly validate data before it is put into the database or
acted upon by the database.
Modify the database to contain constraints and validity checking on database columns
and tables that require them for data integrity.
Use prepared statements when taking user input.
Do not allow general users direct console access to MariaDB.

## 1.50 MADB-10-005800 MariaDB and associated applications must reserve the use of dynamic code execution for situations that require it. (Manual)

Level: CAT II

Where dynamic code execution is employed in circumstances where the objective could
practically be satisfied by static execution with strongly typed parameters, modify the
code to do so.

## 1.51 MADB-10-005900 MariaDB and associated applications, when making use of dynamic code execution, must scan input data for invalid values that may indicate a code injection attack. (Manual)

Level: CAT II

Where dynamic code execution is used, modify the code to implement protections
against code injection.

## 1.52 MADB-10-006200 MariaDB must automatically terminate a user's session after organization-defined conditions or trigger events requiring session disconnect. (Manual)

Level: CAT II

Configure MariaDB to automatically terminate a user's session based on security
procedures requirements regarding conditions or trigger events that require session
termination.
To change the values of the following timeout variables to conform to organization-
defined values for triggering conditions or events requiring session termination select
the appropriate variable to change and as the database administrator.
As the administrator locate the MariaDB Enterprise Server configuration file to change.
For Centos, RedHat, and similar distributions this will be in /etc/my.cnf.d/.
In the [mariadb] section add the lines:

```text
interactive_timeout = value
wait_timeout = value
idle_transaction_timeout = value
idle_write_transaction_timeout = value
idle_readonly_transaction_timeout = value
```

Where value is in seconds and corresponds to the company defined value. Restart
MariaDB Enterprise Server for these changes to take effect.

## 1.53 MADB-10-006300 MariaDB must provide logout functionality to allow the user to manually terminate a session initiated by that user. (Manual)

Level: CAT II

As an authorized user locate the session to be terminated and terminate that session.
To locate a session and terminate the session follow the following steps:
1. Connect to the MariaDB database using an authorized user:

```text
mariadb -u admin_user -p
```

2. At the MariaDB prompt run either of the following commands:

```text
MariaDB> SHOW PROCESSLIST;
MariaDB> SELECT id, user, host, db, command, time, state, info, progress FROM information_schema.processlist;
```

3. Identify the session to be terminated and issue kill process number from display.
(This will kill the session.) Example:

```text
MariaDB> KILL 192;
```

4. A kill query process number can be issued from display. (**This will kill the active
query but leave the session active for run-away queries. **)
Configure MariaDB to automatically terminate a user session based on security
procedures requirements regarding conditions or trigger events that require session
termination.
External - General
To change the values of the following timeout variables to conform to organization-
defined values for triggering conditions or events requiring session termination, select
the appropriate variable to change as the database administrator.
As the administrator locate the MariaDB Enterprise Server configuration file to change.
For Centos, RedHat, and similar distributions this will be in /etc/my.cnf.d/.
In the [mariadb] section add the lines:

```text
interactive_timeout = value
wait_timeout = value
idle_transaction_timeout = value
idle_write_transaction_timeout = value
idle_readonly_transaction_timeout = value
```

Where value is in seconds and corresponds to the company defined value. Restart
MariaDB Enterprise Server for these changes to take effect.

## 1.54 MADB-10-006400 MariaDB must associate organization-defined types of security labels having organization-defined security label values with information in storage. (Manual)

Level: CAT II

Add custom data structures, data elements and application code, to provide reliable
security labeling of information in transmission. Write Custom Code:
https://mariadb.com/resources/blog/protect-your-data-row-level-security-in-mariadb-10-
0/
External - General

## 1.55 MADB-10-006500 MariaDB must associate organization-defined types of security labels having organization-defined security label values with information in process. (Manual)

Level: CAT II

Add custom data structures, data elements and application code, to provide reliable
security labeling of information in transmission. Write Custom Code:
https://mariadb.com/resources/blog/protect-your-data-row-level-security-in-mariadb-10-
0/
External - General

## 1.56 MADB-10-006600 MariaDB must associate organization-defined types of security labels having organization-defined security label values with information in transmission. (Manual)

Level: CAT II

Add custom data structures, data elements and application code, to provide reliable
security labeling of information in transmission. Write Custom Code:
https://mariadb.com/resources/blog/protect-your-data-row-level-security-in-mariadb-10-
0/
External - General

## 1.57 MADB-10-006700 MariaDB must enforce discretionary access control policies, as defined by the data owner, over defined subjects, and objects. (Manual)

Level: CAT II

Implement the organization's DAC policy in the security configuration of the database
and DBMS, and, if applicable, the security configuration of the application(s) using the
database.
To grant and revoke privileges, as the database administrator, use the following SQL
syntax:
**To Grant User and Role privileges:

```text
MariaDB> GRANT  privilege  ON  database . table  TO  user|role ;
```

**To Revoke User and Role privileges:

```text
MariaDB> REVOKE  privilege_type  ON   database . table  FROM  user|role ;
```

## 1.58 MADB-10-006800 MariaDB must prevent nonprivileged users from executing privileged functions, to include disabling, circumventing, or altering implemented security safeguards/countermeasures. (Manual)

Level: CAT II

Configure MariaDB security to protect all privileged functionality.

## 1.59 MADB-10-006900 Execution of software modules (to include stored procedures, functions, and triggers) with elevated privileges must be restricted to necessary cases only. (Manual)

Level: CAT II

Determine where, when, how, and by what principals/subjects elevated privilege is
needed.
To change the values of the SECURITY_TYPE for functions and procedures:

```text
MariaDB> USE <database>;
MariaDB> ALTER FUNCTION  procedure_name | function_name  sql security INVOKER | DEFINER ;
```

To change the values of the DEFINER for functions, procedures, and triggers, run the
following SQL as the database administrator:

```text
MariaDB> SHOW CREATE  function | procedure ;
MariaDB> DROP  function | procedure ;
```

Recreate the function or procedure using the results of the create statement (from the
SHOW CREATE results above), with the definer set to the desired user.

## 1.60 MADB-10-007300 MariaDB must allocate audit record storage capacity in accordance with organization-defined audit record storage requirements. (Manual)

Level: CAT II

MariaDB audit log file location either goes to the syslog directory (if logging is set to
SYSLOG) or is controlled by the server_audit_file_path in the MariaDB my.cnf
configuration file.
If the audit log file directory does not have enough disk space available, then increase
the diskspace available for the audit log file directory or move the audit log file directory
to another location that has more disk space available.
Allocate sufficient audit file space to support peak demand.
If server_audit_output_type=FILE set the directory in /etc/my.cnf to one that is
managed by the centralized management system.

```text
[mariadb]
server_audit_file_path=  mydir / mylogfilename .log
```

Now, as the system administrator, restart the server with the new configuration: $
systemctl restart mysqld Allocate sufficient audit file space to support peak
demand for the log files.

## 1.61 MADB-10-007400 MariaDB must provide a warning to appropriate support staff when allocated audit record storage volume reaches 75 percent of maximum audit record storage capacity. (Manual)

Level: CAT II

Configure the system to notify appropriate support staff immediately upon storage
volume utilization reaching 75 percent.
MariaDB does not monitor storage, however, it is possible to monitor storage with a
script.

```text
##### Example Monitoring Script
#!/bin/bash
DATADIR=/var/lib/psql/mysql
CURRENT=$(df ${DATADIR?} | grep / | awk '{ print $5}' | sed 's/%//g') THRESHOLD=75
if [ "$CURRENT" -gt "$THRESHOLD" ] ; then
mail -s 'Disk Space Alert' mail@support.com << EOF
The data directory volume is almost full. Used: $CURRENT
```

External - General

```text
%EOF
fi
```

Schedule this script in cron to run around the clock.

## 1.62 MADB-10-007500 MariaDB must provide an immediate real-time alert to appropriate support staff of all audit failure events requiring real-time alerts. (Manual)

Level: CAT II

Configure the system to provide an immediate real-time alert to appropriate support
staff when a specified audit failure occurs.
It is possible to create scripts or implement third-party tools to enable real-time alerting
for audit failures in MariaDB.

## 1.63 MADB-10-007600 MariaDB must record time stamps, in audit records and application data, that can be mapped to Coordinated Universal Time (UTC, formerly GMT). (Manual)

Level: CAT II

On the OS command line run the following command to get the time zone the system is
in:

```text
date | awk '{print $5;}'
```

If the system is in UTC, to set the time zone for timestamps to UTC, modify the MariaDB
configuration file located within /etc/my.cnf.d/ and set the variable time_zone to
SYSTEM under the server section. Restart MariaDB Enterprise Server.
Example:

```text
[server]
```

External - General

```text
Timezone  = SYSTEM
```

If the OS system timezone is not set to UTC, to set the time zone for timestamps to
UTC, modify the MariaDB configuration file located within /etc/my.cnf.d/ and set the
variable time_zone to UTC under the server section. Restart MariaDB Enterprise
Server.
Example:

```text
[server]
Timezone  = UTC
```

## 1.64 MADB-10-007800 MariaDB must prohibit user installation of logic modules (stored procedures, functions, triggers, views, etc.) without explicit privileged status. (Manual)

Level: CAT II

Document and obtain approval for any nonadministrative users who require the ability to
create, alter, or replace logic modules.
Check the security guide to implement the approved permissions. Revoke any
unapproved permissions.

## 1.65 MADB-10-007900 MariaDB must enforce access restrictions associated with changes to the configuration of MariaDB or database(s). (Manual)

Level: CAT II

Configure MariaDB to enforce access restrictions associated with changes to the
configuration of MariaDB or database(s).
1. Use REVOKE to revoke privileges or roles on objects from users.

```text
MariaDB>  REVOKE  privileges  ON  object  FROM  user ;
```

2. Use REVOKE to remove a role from a user or another role that it was previously
assigned to.

```text
MariaDB>  REVOKE  role  FROM  grantee or role ;
```

## 1.66 MADB-10-008000 MariaDB must produce audit records of its enforcement of access restrictions associated with changes to the configuration of the DBMS or database(s). (Manual)

Level: CAT II

The MariaDB Enterprise Audit plugin can be configured to audit these changes.
Update necessary audit filters to include query_event ALL. Example:

```text
MariaDB> DELETE FROM mysql.server_audit_filters WHERE filtername = 'default';
MariaDB> INSERT INTO mysql.server_audit_filters (filtername, rule)
   VALUES ('default',
      JSON_COMPACT(
         '{
            "connect_event": [
               "CONNECT",
               "DISCONNECT"
            ],
            "query_event": [
                "ALL"
            ]
         }'
      ));
```

If the config files are not secured properly in the file system, change the ownership and
permissions with operating system operations.
Example:

```text
chown root:root /etc/my.cnf.d
chmod 644 /etc/my.cnf.d
```

## 1.67 MADB-10-008100 MariaDB must disable network functions, ports, protocols, and services deemed by the organization to be nonsecure, in accord with the Ports, Protocols, and Services Management (PPSM) guidance. (Manual)

Level: CAT II

To verify that mariadb system denies specific network functions, locate cnf file and
specifically bind ip address to deny (or port):

```text
$ ls -la /etc | grep my.cnf
-rw-r--r--.   1 root root      301 Aug 25 12:45 my.cnf
bind-address = 127.0.0.1 #just an example
```

To specifically change default port (3306) is something different:

```text
port = 1234
bind = 10.10.10.10      #as an example
```

After making changes to the .cnf file, stop and restart the database service.

## 1.68 MADB-10-008200 MariaDB must require users to reauthenticate when organization-defined circumstances or situations require reauthentication. (Manual)

Level: CAT II

To force a single user reauthenticate, the user must be currently authenticated to the
database server.
Find the process ID of the user in question:

```text
MariaDB> SELECT id FROM information_schema.processlist WHERE user = 'username';
```

Use the id to kill the process, which kills the connection and forces the user to
reauthenticate:

```text
MariaDB> KILL id;
```

To force all users to reauthenticate, run the following as the database administrator:

```text
MariaDB> SELECT concat( KILL  ,id, ; ) FROM information_schema.processlist INTO OUTFILE /tmp/x.txt;
MariaDB> SOURCE /tmp/x.txt;
```

## 1.69 MADB-10-008300 MariaDB must prohibit the use of cached authenticators after an organization-defined time period. (Automated)

Level: CAT II

Verify that the idle_transaction_wait is set to a value greater than 0 or is set to the value
needed by the administrator. The value of idle_transaction_wait can be validated by
issuing SHOW VARIABLES. Example:
Locate the MariaDB Enterprise Server configuration files in /etc/my.cnf.d/. Add the
following:
Under the [mariadb] section:

```text
idle_transaction_timeout = 60
```

After making changes to the .cnf file, stop and restart the database service.
External - General

## 1.70 MADB-10-008400 MariaDB must use NSA-approved cryptography to protect classified information in accordance with the data owner's requirements. (Manual)

Level: CAT I

Configure the DBMS and related system components to use NSA-approved
cryptography to protect classified information in accordance with applicable federal
laws, Executive Orders, directives, policies, regulations, and standards.
Configure MariaDB to use TLS.
External - General
Details for this procedure can be found here:
https://mariadb.com/docs/security/encryption/in-transit/enable-tls-server/

## 1.71 MADB-10-008500 MariaDB must only accept end entity certificates issued by DoD PKI or DoD-approved PKI Certification Authorities (CAs) for the establishment of all encrypted sessions. (Manual)

Level: CAT II

Revoke trust in any certificates not issued by a DoD-approved certificate authority.
Configure MariaDB to accept only DoD and DoD-approved PKI end-entity certificates.
External - General

## 1.72 MADB-10-008600 MariaDB must implement cryptographic mechanisms to prevent unauthorized modification of organization-defined information at rest (to include, at a minimum, PII and classified information) on organization-defined information system components. (Manual)

Level: CAT I

Configure MariaDB, operating system/file system, and additional software as relevant,
to provide the required level of cryptographic protection.
Once the File Key Management Plugin is enabled, use it by creating an encrypted table:

```text
MariaDB> CREATE TABLE t (i int) ENGINE=InnoDB ENCRYPTED=YES;
```

Now, table t will be encrypted using the encryption key from the key file.

## 1.73 MADB-10-008700 MariaDB must implement cryptographic mechanisms preventing the unauthorized disclosure of organization-defined information at rest on organization-defined information system components. (Manual)

Level: CAT I

Configure MariaDB, operating system/file system, and additional software as relevant,
to provide the required level of cryptographic protection for information requiring
cryptographic protection against disclosure.
Secure the premises, equipment, and media to provide the required level of physical
protection.
One possible way to encrypt data within MariaDB is:
• How to Set Up and Configure MariaDB for Data-at-Rest Encryption
o Generate random encryption keys using openssl rand command.

```text
$ mkdir -p /etc/mysql/encryption
$ for i in {1..5}; do openssl rand -hex 32 >> /etc/mysql/encryption/keyfile;  done;
```

Open and edit the file /etc/mysql/encryption/keyfile and add the
key IDs that will be referenced when creating encrypted tables as the
encryption key id. See ENCRYPTION_KEY_ID for more details. The format
will be as follows:

```text
<encryption_key_id1>;<hex-encoded_encryption_key1> <encryption_key_id2>;<hex-encoded_encryption_key2>
```

In the example keyfile, this looks similar to the following:

```text
$ cat keyfile 1;687a90b4423c10417f2483726a5901007571c16331d2ee9534333fef4e323075 2;e7bf20f1cbde9632587c2996871cff74871890d19b49e273d13def123d781e17 3;9284c9c80da9a323b3ac2c82427942dfbf1718b57255cc0bc0e2c3d6f15ac3ac 4;abf80c3a8b10643ef53a43c759227304bcffa263700a94a996810b0f0459a580 5;bdbc5f67d34a4904c4adc9771420ac2ab2bd9c6af1ec532e960335e831f02933
```

Create or generate a random password using the similar command from step 1:

```text
$ openssl rand -hex 128 > /etc/mysql/encryption/keyfile.key
```

Before proceeding to the next step, it is important to take note of the following details
about encrypting the key file:
External - General
• The only algorithm that MariaDB currently supports to encrypt the key file is
Cipher Block Chaining (CBC) mode of Advanced Encryption Standard (AES).
• The encryption key size can be 128-bits, 192-bits, or 256-bits.
• The encryption key is created from the SHA-1 hash of the encryption password.
• The encryption password has a max length of 256 characters.
To encrypt the key file using openssl enc command, run the following command:

```text
$ openssl enc -aes-256-cbc -md sha1 -pass file:/etc/mysql/encryption/keyfile.key -in /etc/mysql/encryption/keyfile    -out /etc/mysql/encryption/keyfile.enc
```

Add the following variables in the MySQL configuration file (i.e., /etc/my.cnf on
RHEL-based Linux OS or /etc/mysql/my.cnf in Debian/Ubuntu Linux based OS)

```text
[mysqld]
…
#################### DATABASE ENCRYPTION ############################## plugin_load_add = file_key_management
file_key_management_filename = /etc/mysql/encryption/keyfile.enc file_key_management_filekey = FILE:/etc/mysql/encryption/keyfile.key file_key_management_encryption_algorithm = aes_cbc
encrypt_binlog = 1
innodb_encrypt_tables = ON
innodb_encrypt_log = ON
innodb_encryption_threads = 4
innodb_encryption_rotate_key_age = 0 # Do not rotate key
```

Restart MariaDB Server now

```text
$ systemctl start mariadb
```

Once the File Key Management Plugin is enabled, use it by creating an encrypted table:

```text
CREATE TABLE t (i int) ENGINE=InnoDB ENCRYPTED=YES
```

Table t will be encrypted using the encryption key from the key file.

## 1.74 MADB-10-008900 MariaDB must maintain the confidentiality and integrity of information during preparation for transmission. (Manual)

Level: CAT II

Configure the DBMS and related system components to use NSA-approved
cryptography to protect classified information in accordance with applicable federal
laws, Executive Orders, directives, policies, regulations, and standards.
Configure MariaDB to use TLS.
External - General
Details for this procedure can be found here:
https://mariadb.com/docs/security/encryption/in-transit/enable-tls-server/

## 1.75 MADB-10-009000 MariaDB must maintain the confidentiality and integrity of information during reception. (Manual)

Level: CAT II

Configure the DBMS and related system components to use NSA-approved
cryptography to protect classified information in accordance with applicable federal
laws, Executive Orders, directives, policies, regulations, and standards.
Configure MariaDB to use TLS.
External - General
Details for this procedure can be found here:
https://mariadb.com/docs/security/encryption/in-transit/enable-tls-server/

## 1.76 MADB-10-009100 When invalid inputs are received, MariaDB must behave in a predictable and documented manner that reflects organizational and system objectives. (Manual)

Level: CAT II

All errors and denials are logged to the sql errorlog. If the sql error log does not exist,
install the sql error log plugin as follows:

```text
MariaDB> INSTALL SONAME 'sql_errlog';
```

The error log should by default be located as sql_errors.log within the data directory
(/var/lib/mysql by default).

## 1.77 MADB-10-009200 When updates are applied to the MariaDB software, any software components that have been replaced or made unnecessary must be removed. (Manual)

Level: CAT II

If after the upgrade outdated packages remain, update them if needed or remove.
Example:

```text
$ sudo yum remove package_name
```

## 1.78 MADB-10-009300 Security-relevant software updates to MariaDB must be installed within the time period directed by an authoritative source (e.g., IAVM, CTOs, DTMs, and STIGs). (Manual)

Level: CAT II

Institute and adhere to policies and procedures to ensure that patches are consistently
applied to MariaDB within the time allowed.

## 1.79 MADB-10-009400 MariaDB must be able to generate audit records when security objects are accessed. (Automated)

Level: CAT II

The MariaDB Enterprise Audit plugin can be configured to audit these changes.
Update necessary audit filters to include query_event ALL. Example:

```text
MariaDB> DELETE FROM mysql.server_audit_filters WHERE filtername = 'default';
MariaDB> INSERT INTO mysql.server_audit_filters (filtername, rule)
   VALUES ('default',
      JSON_COMPACT(
```

External - General

```text
   '{
      "connect_event": [
         "CONNECT",
         "DISCONNECT"
      ],
      "query_event": [
          "ALL"
      ]
   }'
));
```

## 1.80 MADB-10-009500 MariaDB must generate audit records when unsuccessful attempts to access security objects occur. (Automated)

Level: CAT II

The MariaDB Enterprise Audit plugin can be configured to audit these changes.
Update necessary audit filters to include query_event ALL. Example:

```text
MariaDB> DELETE FROM mysql.server_audit_filters WHERE filtername = 'default';
```

External - General

```text
MariaDB> INSERT INTO mysql.server_audit_filters (filtername, rule)
   VALUES ('default',
      JSON_COMPACT(
         '{
            "connect_event": [
               "CONNECT",
               "DISCONNECT"
            ],
            "query_event": [
                "ALL"
            ]
         }'
      ));
```

## 1.81 MADB-10-009600 MariaDB must generate audit records when categories of information (e.g., classification levels/security levels) are accessed. (Automated)

Level: CAT II

The MariaDB Enterprise Audit plugin can be configured to audit these changes.
Update necessary audit filters to include query_event ALL. Example:

```text
MariaDB> DELETE FROM mysql.server_audit_filters WHERE filtername = 'default';
MariaDB> INSERT INTO mysql.server_audit_filters (filtername, rule)
   VALUES ('default',
      JSON_COMPACT(
         '{
            "connect_event": [
               "CONNECT",
               "DISCONNECT"
            ],
            "query_event": [
```

External - General

```text
          "ALL"
      ]
   }'
));
```

## 1.82 MADB-10-009700 MariaDB must generate audit records when unsuccessful attempts to access categories of information (e.g., classification levels/security levels) occur. (Manual)

Level: CAT II

The MariaDB Enterprise Audit plugin can be configured to audit these changes.
Update necessary audit filters to include query_event ALL. Example:

```text
MariaDB> DELETE FROM mysql.server_audit_filters WHERE filtername = 'default';
MariaDB> INSERT INTO mysql.server_audit_filters (filtername, rule)
   VALUES ('default',
      JSON_COMPACT(
         '{
```

External - General

```text
      "connect_event": [
         "CONNECT",
         "DISCONNECT"
      ],
      "query_event": [
          "ALL"
      ]
   }'
));
```

## 1.83 MADB-10-009800 MariaDB must generate audit records when privileges/permissions are added. (Manual)

Level: CAT II

The MariaDB Enterprise Audit plugin can be configured to audit these changes.
Update necessary audit filters to include query_event ALL. Example:

```text
MariaDB> DELETE FROM mysql.server_audit_filters WHERE filtername = 'default';
MariaDB> INSERT INTO mysql.server_audit_filters (filtername, rule)
   VALUES ('default',
      JSON_COMPACT(
         '{
            "connect_event": [
               "CONNECT",
               "DISCONNECT"
            ],
            "query_event": [
                "ALL"
            ]
         }'
      ));
```

## 1.84 MADB-10-009900 MariaDB must generate audit records when unsuccessful attempts to add privileges/permissions occur. (Manual)

Level: CAT II

The MariaDB Enterprise Audit plugin can be configured to audit these changes.
Update necessary audit filters to include query_event ALL. Example:

```text
MariaDB> DELETE FROM mysql.server_audit_filters WHERE filtername = 'default';
MariaDB> INSERT INTO mysql.server_audit_filters (filtername, rule)
   VALUES ('default',
      JSON_COMPACT(
         '{
            "connect_event": [
               "CONNECT",
               "DISCONNECT"
            ],
            "query_event": [
                "ALL"
            ]
         }'
      ));
```

## 1.85 MADB-10-010000 MariaDB must generate audit records when privileges/permissions are modified. (Manual)

Level: CAT II

The MariaDB Enterprise Audit plugin can be configured to audit these changes.
Update necessary audit filters to include query_event ALL. Example:

```text
MariaDB> DELETE FROM mysql.server_audit_filters WHERE filtername = 'default';
MariaDB> INSERT INTO mysql.server_audit_filters (filtername, rule)
   VALUES ('default',
      JSON_COMPACT(
         '{
            "connect_event": [
               "CONNECT",
               "DISCONNECT"
            ],
            "query_event": [
                "ALL"
            ]
         }'
      ));
```

## 1.86 MADB-10-010100 MariaDB must generate audit records when unsuccessful attempts to modify privileges/permissions occur. (Manual)

Level: CAT II

The MariaDB Enterprise Audit plugin can be configured to audit these changes.
Update necessary audit filters to include query_event ALL. Example:

```text
MariaDB> DELETE FROM mysql.server_audit_filters WHERE filtername = 'default';
MariaDB> INSERT INTO mysql.server_audit_filters (filtername, rule)
   VALUES ('default',
      JSON_COMPACT(
         '{
            "connect_event": [
               "CONNECT",
               "DISCONNECT"
            ],
            "query_event": [
                "ALL"
            ]
         }'
      ));
```

## 1.87 MADB-10-010200 MariaDB must generate audit records when security objects are modified. (Automated)

Level: CAT II

The MariaDB Enterprise Audit plugin can be configured to audit these changes.
Update necessary audit filters to include query_event ALL. Example:

```text
MariaDB> DELETE FROM mysql.server_audit_filters WHERE filtername = 'default';
MariaDB> INSERT INTO mysql.server_audit_filters (filtername, rule)
   VALUES ('default',
      JSON_COMPACT(
         '{
            "connect_event": [
               "CONNECT",
               "DISCONNECT"
            ],
            "query_event": [
                "ALL"
            ]
         }'
```

External - General

```text
));
```

## 1.88 MADB-10-010300 MariaDB must generate audit records when unsuccessful attempts to modify security objects occur. (Automated)

Level: CAT II

The MariaDB Enterprise Audit plugin can be configured to audit these changes.
Update necessary audit filters to include query_event ALL. Example:

```text
MariaDB> DELETE FROM mysql.server_audit_filters WHERE filtername = 'default';
MariaDB> INSERT INTO mysql.server_audit_filters (filtername, rule)
   VALUES ('default',
      JSON_COMPACT(
         '{
            "connect_event": [
               "CONNECT",
               "DISCONNECT"
            ],
```

External - General

```text
      "query_event": [
          "ALL"
      ]
   }'
));
```

## 1.89 MADB-10-010400 MariaDB must generate audit records when categories of information (e.g., classification levels/security levels) are modified. (Manual)

Level: CAT II

The MariaDB Enterprise Audit plugin can be configured to audit these changes.
Update necessary audit filters to include query_event ALL. Example:

```text
MariaDB> DELETE FROM mysql.server_audit_filters WHERE filtername = 'default';
MariaDB> INSERT INTO mysql.server_audit_filters (filtername, rule)
   VALUES ('default',
      JSON_COMPACT(
         '{
            "connect_event": [
               "CONNECT",
```

External - General

```text
         "DISCONNECT"
      ],
      "query_event": [
          "ALL"
      ]
   }'
));
```

## 1.90 MADB-10-010500 MariaDB must generate audit records when unsuccessful attempts to modify categories of information (e.g., classification levels/security levels) occur. (Manual)

Level: CAT II

The MariaDB Enterprise Audit plugin can be configured to audit these changes.
Update necessary audit filters to include query_event ALL. Example:

```text
MariaDB> DELETE FROM mysql.server_audit_filters WHERE filtername = 'default';
MariaDB> INSERT INTO mysql.server_audit_filters (filtername, rule)
   VALUES ('default',
      JSON_COMPACT(
```

External - General

```text
   '{
      "connect_event": [
         "CONNECT",
         "DISCONNECT"
      ],
      "query_event": [
          "ALL"
      ]
   }'
));
```

## 1.91 MADB-10-010600 MariaDB must generate audit records when privileges/permissions are deleted. (Manual)

Level: CAT II

No super/administrative users should not have access to modify tables within the mysql
database. Verify users do not have access and revoke as necessary. Example:
View user grants:

```text
MariaDB> SHOW GRANTS FOR 'username'@'host';
```

If user has INSERT, UPDATE, and/or DELETE on the mysql database or all databases,
modify the user privileges as necessary.
The MariaDB Enterprise Audit plugin can be configured to audit these changes.
Update necessary audit filters to include query_event ALL. Example:

```text
MariaDB> DELETE FROM mysql.server_audit_filters WHERE filtername = 'default';
MariaDB> INSERT INTO mysql.server_audit_filters (filtername, rule)
   VALUES ('default',
      JSON_COMPACT(
         '{
            "connect_event": [
               "CONNECT",
               "DISCONNECT"
            ],
            "query_event": [
                "ALL"
            ]
         }'
      ));
```

## 1.92 MADB-10-010700 MariaDB must generate audit records when unsuccessful attempts to delete privileges/permissions occur. (Manual)

Level: CAT II

No super/administrative users should not have access to modify tables within the mysql
database. Verify users do not have access and revoke as necessary. Example:
View user grants:

```text
MariaDB> SHOW GRANTS FOR 'username'@'host';
```

If user has INSERT, UPDATE, and/or DELETE on the mysql database or all databases,
modify the user privileges as necessary.
The MariaDB Enterprise Audit plugin can be configured to audit these changes.
Update necessary audit filters to include query_event ALL. Example:

```text
MariaDB> DELETE FROM mysql.server_audit_filters WHERE filtername = 'default';
MariaDB> INSERT INTO mysql.server_audit_filters (filtername, rule)
   VALUES ('default',
      JSON_COMPACT(
         '{
            "connect_event": [
               "CONNECT",
               "DISCONNECT"
            ],
            "query_event": [
                "ALL"
            ]
         }'
      ));
```

## 1.93 MADB-10-010800 MariaDB must generate audit records when security objects are deleted. (Manual)

Level: CAT II

Super/administrative users must not have access to modify tables within the mysql
database. Verify users do not have access and revoke as necessary. Example:
View user grants:

```text
MariaDB> SHOW GRANTS FOR 'username'@'host';
```

If user has INSERT, UPDATE, and/or DELETE on the mysql database or all databases,
modify the user privileges as necessary.
The MariaDB Enterprise Audit plugin can be configured to audit these changes.
Update necessary audit filters to include query_event ALL. Example:

```text
MariaDB> DELETE FROM mysql.server_audit_filters WHERE filtername = 'default';
```

External - General

```text
MariaDB> INSERT INTO mysql.server_audit_filters (filtername, rule)
   VALUES ('default',
      JSON_COMPACT(
         '{
            "connect_event": [
               "CONNECT",
               "DISCONNECT"
            ],
            "query_event": [
                "ALL"
            ]
         }'
      ));
```

## 1.94 MADB-10-010900 MariaDB must generate audit records when unsuccessful attempts to delete security objects occur. (Manual)

Level: CAT II

Super/administrative users must not have access to modify tables within the mysql
database. Verify users do not have access and revoke as necessary. Example:
View user grants:

```text
MariaDB> SHOW GRANTS FOR 'username'@'host';
```

If user has INSERT, UPDATE, and/or DELETE on the mysql database or all databases,
modify the user privileges as necessary.
The MariaDB Enterprise Audit plugin can be configured to audit these changes.
Update necessary audit filters to include query_event ALL. Example:

```text
MariaDB> DELETE FROM mysql.server_audit_filters WHERE filtername = 'default';
MariaDB> INSERT INTO mysql.server_audit_filters (filtername, rule)
   VALUES ('default',
      JSON_COMPACT(
         '{
            "connect_event": [
               "CONNECT",
               "DISCONNECT"
            ],
            "query_event": [
                "ALL"
            ]
         }'
      ));
```

## 1.95 MADB-10-011000 MariaDB must generate audit records when categories of information (e.g., classification levels/security levels) are deleted. (Manual)

Level: CAT II

Update necessary audit filters to include query_event ALL. Example:

```text
MariaDB> DELETE FROM mysql.server_audit_filters WHERE filtername = 'default';
MariaDB> INSERT INTO mysql.server_audit_filters (filtername, rule)
   VALUES ('default',
      JSON_COMPACT(
         '{
            "connect_event": [
               "CONNECT",
               "DISCONNECT"
            ],
            "query_event": [
                "ALL"
            ]
         }'
      ));
```

External - General

## 1.96 MADB-10-011100 MariaDB must generate audit records when unsuccessful attempts to delete categories of information (e.g., classification levels/security levels) occur. (Manual)

Level: CAT II

Update necessary audit filters to include query_event ALL. Example:

```text
MariaDB> DELETE FROM mysql.server_audit_filters WHERE filtername = 'default';
MariaDB> INSERT INTO mysql.server_audit_filters (filtername, rule)
   VALUES ('default',
      JSON_COMPACT(
         '{
            "connect_event": [
```

External - General

```text
         "CONNECT",
         "DISCONNECT"
      ],
      "query_event": [
          "ALL"
      ]
   }'
));
```

## 1.97 MADB-10-011200 MariaDB must generate audit records when successful logons or connections occur. (Manual)

Level: CAT II

Edit the necessary filters to include connect_events connect. Example:

```text
MariaDB> DELETE FROM mysql.server_audit_filters WHERE filtername = 'default';
MariaDB> INSERT INTO mysql.server_audit_filters (filtername, rule)
   VALUES ('default',
      JSON_COMPACT(
         '{
            "connect_event": [
               "CONNECT",
               "DISCONNECT"
            ]
         }'
      ));
```

## 1.98 MADB-10-011300 MariaDB must generate audit records when unsuccessful logons or connection attempts occur. (Manual)

Level: CAT II

Edit the necessary filters to include connect_events connect. Example:

```text
MariaDB> DELETE FROM mysql.server_audit_filters WHERE filtername = 'default';
MariaDB> INSERT INTO mysql.server_audit_filters (filtername, rule)
   VALUES ('default',
      JSON_COMPACT(
         '{
            "connect_event": [
               "CONNECT",
               "DISCONNECT"
            ]
         }'
      ));
```

## 1.99 MADB-10-011400 MariaDB must generate audit records for all privileged activities or other system-level access. (Manual)

Level: CAT II

Edit the necessary filters to include the desired logging actions. Exact steps vary
depending on desired logging.
Example named audit filter assigned to specific user:

```text
MariaDB> INSERT INTO mysql.server_audit_users (host, user, filtername)
   VALUES ("%", "user1", "filter_example");
MariaDB> SET GLOBAL server_audit_reload_filters=ON;
```

## 1.100 MADB-10-011500 MariaDB must generate audit records when unsuccessful attempts to execute privileged activities or other system-level access occur. (Manual)

Level: CAT II

Edit the necessary filters to include the desired logging actions. Exact steps vary
depending on desired logging.
External - General
Example named audit filter assigned to specific user:

```text
MariaDB> INSERT INTO mysql.server_audit_users (host, user, filtername)
   VALUES ("%", "user1", "filter_example");
MariaDB> SET GLOBAL server_audit_reload_filters=ON;
```

## 1.101 MADB-10-011600 MariaDB must generate audit records showing starting and ending time for user access to the database(s). (Manual)

Level: CAT II

Edit the necessary filters to include connect_events connect. Example:

```text
MariaDB> DELETE FROM mysql.server_audit_filters WHERE filtername = 'default';
MariaDB> INSERT INTO mysql.server_audit_filters (filtername, rule)
   VALUES ('default',
      JSON_COMPACT(
         '{
            "connect_event": [
               "CONNECT",
               "DISCONNECT"
            ]
         }'
      ));
```

## 1.102 MADB-10-011700 MariaDB must generate audit records when concurrent logons/connections by the same user from different workstations occur. (Automated)

Level: CAT II

Edit the necessary filters to include connect_events connect. Example:

```text
MariaDB> DELETE FROM mysql.server_audit_filters WHERE filtername = 'default';
MariaDB> INSERT INTO mysql.server_audit_filters (filtername, rule)
   VALUES ('default',
      JSON_COMPACT(
         '{
            "connect_event":"CONNECT"
         }'
      ));
```

## 1.103 MADB-10-011800 MariaDB must be able to generate audit records when successful accesses to objects occur. (Manual)

Level: CAT II

If the MariaDB Enterprise Audit plugin is not active, enable it in one of the two following
ways.
1. Config file (requires restart):

```text
[mariadb]
server_audit_logging = ON
```

2. SQL (does not require restart):

```text
MariaDB> SET GLOBAL server_audit_logging=ON;
```

Once the MariaDB Enterprise Audit plugin is loaded, verify the MariaDB Enterprise
Audit plugin is loaded and actively logging:

```text
MariaDB> SHOW GLOBAL STATUS LIKE 'Server_audit_active';
```

If the necessary auditing is not in place for all or specific users, modify the filters.
To modify the default filter, delete, and recreate:

```text
MariaDB> DELETE FROM mysql.server_audit_filters WHERE filtername = 'default';
MariaDB> INSERT INTO mysql.server_audit_filters (filtername, rule)
   VALUES ('default',
      JSON_COMPACT(
         '{
            "logging":"ON",
            "connect_event":"ALL",
            "query_event":"ALL",
            "table_event":"ALL"
         }'
      ));
```

Specific objects can be added to filters with inclusion or exclusion.

```text
ignore_databases: Do not log actions on these databases.
ignore_tables: Do not log actions on these tables.
databases: Log actions on these databases.
tables: Log actions on these tables.
```

Example:

```text
MariaDB> INSERT INTO mysql.server_audit_filters (filtername, rule)
   VALUES (
       'reporting',
       JSON_COMPACT(
          '{
              "tables": [
                  "production.*",
                  "reporting.*",
                  {
                     "table_event": [
                         "WRITE",
```

External - General

```text
                     "CREATE",
                     "DROP",
                     "RENAME",
                     "ALTER"
                 ],
                 "query_event": [
                     "DML",
                     "DDL",
                     {
                         "ignore_tables": [
                             "production.customer_profiles",
                             "production.customer_addresses"
                         ]
                     }
                 ]
              }
          ]
      }'
   )
);
```

## 1.104 MADB-10-011900 MariaDB must generate audit records when unsuccessful accesses to objects occur. (Manual)

Level: CAT II

If the MariaDB Enterprise Audit plugin is not active, enable it in one of the two following
ways.
1. Config file (requires restart):

```text
[mariadb]
server_audit_logging = ON
```

2. SQL (does not require restart):

```text
MariaDB> SET GLOBAL server_audit_logging=ON;
```

Once the MariaDB Enterprise Audit plugin is loaded, verify the MariaDB Enterprise
Audit plugin is loaded and actively logging:

```text
MariaDB> SHOW GLOBAL STATUS LIKE 'Server_audit_active';
```

If the necessary auditing is not in place for all or specific users, modify the filters.
To modify the default filter, delete and recreate:

```text
MariaDB> DELETE FROM mysql.server_audit_filters WHERE filtername = 'default';
MariaDB> INSERT INTO mysql.server_audit_filters (filtername, rule)
   VALUES ('default',
      JSON_COMPACT(
         '{
            "logging":"ON",
            "connect_event":"ALL",
            "query_event":"ALL",
            "table_event":"ALL"
         }'
      ));
```

Specific objects can be added to filters with inclusion or exclusion.

```text
ignore_databases: Do not log actions on these databases.
ignore_tables: Do not log actions on these tables.
databases: Log actions on these databases.
tables: Log actions on these tables.
```

Example:

```text
MariaDB> INSERT INTO mysql.server_audit_filters (filtername, rule)
   VALUES (
       'reporting',
       JSON_COMPACT(
          '{
              "tables": [
                  "production.*",
                  "reporting.*",
                  {
                     "table_event": [
                         "WRITE",
```

External - General

```text
                     "CREATE",
                     "DROP",
                     "RENAME",
                     "ALTER"
                 ],
                 "query_event": [
                     "DML",
                     "DDL",
                     {
                         "ignore_tables": [
                             "production.customer_profiles",
                             "production.customer_addresses"
                         ]
                     }
                 ]
              }
          ]
      }'
   )
);
```

## 1.105 MADB-10-012000 MariaDB must generate audit records for all direct access to the database(s). (Automated)

Level: CAT II

Edit the necessary filters to include connect_events connect. Example:

```text
MariaDB> DELETE FROM mysql.server_audit_filters WHERE filtername = 'default';
MariaDB> INSERT INTO mysql.server_audit_filters (filtername, rule)
   VALUES ('default',
      JSON_COMPACT(
         '{
            "connect_event":"CONNECT"
         }'
      ));
```

## 1.106 MADB-10-012400 MariaDB must off-load audit data to a separate log management facility; this must be continuous and in near real time for systems with a network connection to the storage facility and weekly or more often for stand-alone systems. (Manual)

Level: CAT II

To set up the audit logs to write to sylog:
Edit the mariadb-enterprise.cnf file. Add the following under the [mariadb] section:

```text
server_audit_output_type = 'syslog'
```

After the .cnf file is updated and saved, the mariadb database service must be
restarted.

## 1.107 MADB-10-012600 MariaDB products must be an enterprise version supported by the vendor. (Manual)

Level: CAT I

Remove or decommission all unsupported software products.
Upgrade unsupported DBMS or unsupported components to a supported version of the
product.
