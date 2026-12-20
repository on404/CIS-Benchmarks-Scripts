# Remediation steps - CIS VMware vSphere 7.0 vCenter Appliance PostgreSQL STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 VCPG-70-000001 VMware Postgres must limit the number of connections. (Manual)

Level: CAT II

At the command prompt, run the following command:

```text
# vmon-cli --restart vmware-vpostgres
```

Note: Restarting the service runs the "pg_tuning" script that will configure
"max_connections" to the appropriate value based on the allocated memory for
vCenter.

## 1.2 VCPG-70-000002 VMware Postgres log files must contain required fields. (Manual)

Level: CAT II

At the command prompt, run the following commands:

```text
# /opt/vmware/vpostgres/current/bin/psql -U postgres -c "ALTER SYSTEM SET log_line_prefix TO '%m %c %x %d %u %r %p %l ';"
# /opt/vmware/vpostgres/current/bin/psql -U postgres -c "SELECT pg_reload_conf();"
```

## 1.3 VCPG-70-000003 VMware Postgres configuration files must not be accessible by unauthorized users. (Manual)

Level: CAT II

At the command prompt, run the following commands:

```text
# chmod 600 <file>
# chown vpostgres:vpgmongrp <file>
```

Note: Replace with the file that has incorrect permissions.

## 1.4 VCPG-70-000004 VMware Postgres must be configured to overwrite older logs when necessary. (Manual)

Level: CAT II

At the command prompt, run the following commands:

```text
# /opt/vmware/vpostgres/current/bin/psql -U postgres -c "ALTER SYSTEM SET log_truncate_on_rotation TO 'on';"
# /opt/vmware/vpostgres/current/bin/psql -U postgres -c "SELECT pg_reload_conf();"
```

## 1.5 VCPG-70-000005 The VMware Postgres database must protect log files from unauthorized access and modification. (Manual)

Level: CAT II

At the command prompt, run the following commands:

```text
# chmod 600 <file>
# chown vpostgres:vpgmongrp <file>
```

Note: Replace \<file\> with the file that has incorrect permissions.
At the command prompt, run the following commands:

```text
# /opt/vmware/vpostgres/current/bin/psql -U postgres -c "ALTER SYSTEM SET log_file_mode TO '0600';"
# /opt/vmware/vpostgres/current/bin/psql -U postgres -c "SELECT pg_reload_conf();"
```

## 1.6 VCPG-70-000006 All vCenter database (VCDB) tables must be owned by the "vc" user account. (Manual)

Level: CAT II

At the command prompt, run the following command:

```text
# /opt/vmware/vpostgres/current/bin/psql -d VCDB -U postgres -c "ALTER TABLE <tablename> OWNER TO vc;"
```

Replace \<tablename\> with the name of the table discovered during the check.

## 1.7 VCPG-70-000007 VMware Postgres must limit modify privileges to authorized accounts. (Manual)

Level: CAT II

At the command prompt, run the following command:

```text
# /opt/vmware/vpostgres/current/bin/psql -U postgres -c "REVOKE ALL PRIVILEGES FROM <user>;"
```

Replace \<user\> with the account discovered during the check.

## 1.8 VCPG-70-000008 VMware Postgres must be configured to use the correct port. (Manual)

Level: CAT II

At the command prompt, run the following commands:

```text
# /opt/vmware/vpostgres/current/bin/psql -U postgres -c "ALTER SYSTEM SET port TO '5432';"
# /opt/vmware/vpostgres/current/bin/psql -U postgres -c "SELECT pg_reload_conf();"
```

## 1.9 VCPG-70-000009 VMware Postgres must require authentication on all connections. (Manual)

Level: CAT III

Navigate to and open /storage/db/pgdata/pg_hba.conf.
Find and remove the line that has a method of "trust" in the far-right column.
A correct, typical line will look like the following:

```text
# TYPE  DATABASE        USER            ADDRESS                 METHOD
host       all          all                 127.0.0.1/32           md5
```

## 1.10 VCPG-70-000010 The vPostgres database must use "md5" for authentication. (Manual)

Level: CAT II

At the command prompt, run the following commands:

```text
# /opt/vmware/vpostgres/current/bin/psql -U postgres -c "ALTER SYSTEM SET password_encryption TO 'md5';"
# /opt/vmware/vpostgres/current/bin/psql -U postgres -c "SELECT pg_reload_conf();"
```

## 1.11 VCPG-70-000011 VMware Postgres must be configured to use Transport Layer Security (TLS). (Manual)

Level: CAT I

At the command prompt, run the following commands:

```text
# /opt/vmware/vpostgres/current/bin/psql -U postgres -c "ALTER SYSTEM SET ssl TO 'on';"
# /opt/vmware/vpostgres/current/bin/psql -U postgres -c "SELECT pg_reload_conf();"
```

## 1.12 VCPG-70-000012 VMware Postgres must enforce authorized access to all public key infrastructure (PKI) private keys. (Manual)

Level: CAT I

At the command prompt, run the following commands:

```text
# chmod 600 /storage/db/vpostgres_ssl/server.key
# chown vpostgres:vpgmongrp /storage/db/vpostgres_ssl/server.key
```

## 1.13 VCPG-70-000013 VMware Postgres must use FIPS 140-2 approved Transport Layer Security (TLS) ciphers. (Manual)

Level: CAT I

At the command prompt, run the following commands:

```text
# /opt/vmware/vpostgres/current/bin/psql -U postgres -c "ALTER SYSTEM SET ssl_ciphers TO '!aNULL:kECDH+AES:ECDH+AES:RSA+AES:@STRENGTH';"
# /opt/vmware/vpostgres/current/bin/psql -U postgres -c "SELECT pg_reload_conf();"
```

## 1.14 VCPG-70-000014 VMware Postgres must write log entries to disk prior to returning operation success or failure. (Manual)

Level: CAT II

At the command prompt, run the following commands for each setting returned as "off"
in the check:

```text
# /opt/vmware/vpostgres/current/bin/psql -U postgres -c "ALTER SYSTEM SET <name> TO 'on';"
# /opt/vmware/vpostgres/current/bin/psql -U postgres -c "SELECT pg_reload_conf();"
```

Note: Substitute with the incorrectly set parameter (fsync, full_page_writes,
synchronous_commit).

## 1.15 VCPG-70-000015 VMware Postgres must not allow schema access to unauthorized accounts. (Manual)

Level: CAT II

At the command prompt, run the following command:

```text
# /opt/vmware/vpostgres/current/bin/psql -U postgres -c "REVOKE ALL PRIVILEGES ON <name> FROM <user>;"
```

Replace \<name\> and \<user\> with the Access Privilege name and account, respectively,
discovered during the check.

## 1.16 VCPG-70-000016 VMware Postgres must provide nonprivileged users with minimal error information. (Manual)

Level: CAT II

At the command prompt, run the following commands:

```text
# /opt/vmware/vpostgres/current/bin/psql -U postgres -c "ALTER SYSTEM SET client_min_messages TO 'notice';"
# /opt/vmware/vpostgres/current/bin/psql -U postgres -c "SELECT pg_reload_conf();"
```

## 1.17 VCPG-70-000017 VMware Postgres must have log collection enabled. (Manual)

Level: CAT II

At the command prompt, run the following commands:

```text
# /opt/vmware/vpostgres/current/bin/psql -U postgres -c "ALTER SYSTEM SET logging_collector TO 'on';"
# /opt/vmware/vpostgres/current/bin/psql -U postgres -c "SELECT pg_reload_conf();"
```

## 1.18 VCPG-70-000018 VMware Postgres must be configured to log to "stderr". (Manual)

Level: CAT II

At the command prompt, run the following commands:

```text
# /opt/vmware/vpostgres/current/bin/psql -U postgres -c "ALTER SYSTEM SET log_destination TO 'stderr';"
# /opt/vmware/vpostgres/current/bin/psql -U postgres -c "SELECT pg_reload_conf();"
```

## 1.19 VCPG-70-000019 "Rsyslog" must be configured to monitor VMware Postgres logs. (Manual)

Level: CAT II

Navigate to and open:
/etc/vmware-syslog/vmware-services-vmware-vpostgres.conf
Create the file if it does not exist.
Set the contents of the file as follows:

```text
# vmware-vpostgres first logs, before loading configuration input(type="imfile"
      File="/var/log/vmware/vpostgres/serverlog.std*"
      Tag="vpostgres-first"
      Severity="info"
      Facility="local0")
# vmware-vpostgres logs
input(type="imfile"
      File="/var/log/vmware/vpostgres/postgresql-*.log"
      Tag="vpostgres"
      Severity="info"
      Facility="local0")
```

Navigate to and open:
/etc/vmware-syslog/vmware-services-vmware-postgres-archiver.conf
Create the file if it does not exist.
Set the contents of the file as follows:

```text
# vmware-postgres-archiver logs
input(type="imfile"
      File="/var/log/vmware/vpostgres/pg_archiver.log.std*"
      Tag="postgres-archiver"
      Severity="info"
      Facility="local0")
```

## 1.20 VCPG-70-000020 VMware Postgres must use Coordinated Universal Time (UTC) for log timestamps. (Manual)

Level: CAT II

At the command prompt, run the following commands:

```text
# /opt/vmware/vpostgres/current/bin/psql -U postgres -c "ALTER SYSTEM SET log_timezone TO 'Etc/UTC';"
# /opt/vmware/vpostgres/current/bin/psql -U postgres -c "SELECT pg_reload_conf();"
```
