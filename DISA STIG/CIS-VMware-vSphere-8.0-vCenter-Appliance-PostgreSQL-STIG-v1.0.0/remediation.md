# Remediation steps - CIS VMware vSphere 8.0 vCenter Appliance PostgreSQL STIG Benchmark v1.0.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 VCPG-80-000001 The vCenter PostgreSQL service must limit the number of concurrent sessions. (Manual)

Level: CAT II

At the command prompt, run the following command:
vmon-cli --restart vmware-vpostgres
Note: Restarting the service runs the "pg_tuning" script that will configure
"max_connections" to the appropriate value based on the allocated memory for
vCenter.

## 1.2 VCPG-80-000005 The vCenter PostgreSQL service must enable "pgaudit" to provide audit record generation capabilities. (Manual)

Level: CAT II

A script is included with vCenter to generate a PostgreSQL STIG configuration.
At the command prompt, run the following commands:
chmod +x /opt/vmware/vpostgres/current/bin/vmw_vpg_config/vmw_vpg_config.py
/opt/vmware/vpostgres/current/bin/vmw_vpg_config/vmw_vpg_config.py --action
stig_enable --pg-data-dir /storage/db/vpostgres chmod -x
/opt/vmware/vpostgres/current/bin/vmw_vpg_config/vmw_vpg_config.py
Restart the PostgreSQL service by running the following command:
vmon-cli --restart vmware-vpostgres

## 1.3 VCPG-80-000006 The vCenter PostgreSQL service configuration files must not be accessible by unauthorized users. (Manual)

Level: CAT II

At the command prompt, run the following commands:
chmod 600 chown vpostgres:vpgmongrp
Note: Replace with the file that has incorrect permissions.

## 1.4 VCPG-80-000010 The vCenter PostgreSQL service must produce logs containing sufficient information to establish what type of events occurred. (Manual)

Level: CAT II

A script is included with vCenter to generate a PostgreSQL STIG configuration.
At the command prompt, run the following commands:
chmod +x /opt/vmware/vpostgres/current/bin/vmw_vpg_config/vmw_vpg_config.py
/opt/vmware/vpostgres/current/bin/vmw_vpg_config/vmw_vpg_config.py --action
stig_enable --pg-data-dir /storage/db/vpostgres chmod -x
/opt/vmware/vpostgres/current/bin/vmw_vpg_config/vmw_vpg_config.py
Restart the PostgreSQL service by running the following command:
vmon-cli --restart vmware-vpostgres

## 1.5 VCPG-80-000007 The vCenter PostgreSQL service must generate audit records. (Manual)

Level: CAT II

A script is included with vCenter to generate a PostgreSQL STIG configuration.
At the command prompt, run the following commands:
chmod +x /opt/vmware/vpostgres/current/bin/vmw_vpg_config/vmw_vpg_config.py
/opt/vmware/vpostgres/current/bin/vmw_vpg_config/vmw_vpg_config.py --action
stig_enable --pg-data-dir /storage/db/vpostgres chmod -x
/opt/vmware/vpostgres/current/bin/vmw_vpg_config/vmw_vpg_config.py
Note: If this has already been run previously it does not need to be run again.
Navigate to and edit the /storage/db/vpostgres/stig.conf file.
Add or update the following settings:
pgaudit.log = 'all, -misc, -read' pgaudit.log_catalog = off pgaudit.log_parameter = off
pgaudit.log_relation = off pgaudit.log_statement = off
Remove the following settings:
pgaudit.log_level = log
Restart the PostgreSQL service by running the following command:
vmon-cli --restart vmware-vpostgres

## 1.6 VCPG-80-000009 The vCenter PostgreSQL service must initiate session auditing upon startup. (Manual)

Level: CAT II

A script is included with vCenter to generate a PostgreSQL STIG configuration.
At the command prompt, run the following commands:
chmod +x /opt/vmware/vpostgres/current/bin/vmw_vpg_config/vmw_vpg_config.py
/opt/vmware/vpostgres/current/bin/vmw_vpg_config/vmw_vpg_config.py --action
stig_enable --pg-data-dir /storage/db/vpostgres chmod -x
/opt/vmware/vpostgres/current/bin/vmw_vpg_config/vmw_vpg_config.py
Restart the PostgreSQL service by running the following command:
vmon-cli --restart vmware-vpostgres

## 1.7 VCPG-80-000020 The vCenter PostgreSQL service must be configured to protect log files from unauthorized access. (Manual)

Level: CAT II

A script is included with vCenter to generate a PostgreSQL STIG configuration.
At the command prompt, run the following commands:
chmod +x /opt/vmware/vpostgres/current/bin/vmw_vpg_config/vmw_vpg_config.py
/opt/vmware/vpostgres/current/bin/vmw_vpg_config/vmw_vpg_config.py --action
stig_enable --pg-data-dir /storage/db/vpostgres chmod -x
/opt/vmware/vpostgres/current/bin/vmw_vpg_config/vmw_vpg_config.py
Restart the PostgreSQL service by running the following command:
vmon-cli --restart vmware-vpostgres
At the command prompt, run the following commands:
chmod 600 chown vpostgres:vpgmongrp
Note: Replace with the file that has incorrect permissions.

## 1.8 VCPG-80-000032 The vCenter PostgreSQL service must not load unused database components, software, and database objects. (Manual)

Level: CAT II

At the command prompt, run the following command:

```text
$ /opt/vmware/vpostgres/current/bin/psql -U postgres -c  "DROP EXTENSION <extension name>"
```

Note: It is recommended that plpgsql not be removed.

## 1.9 VCPG-80-000035 The vCenter PostgreSQL service must be configured to use an authorized port. (Manual)

Level: CAT II

A script is included with vCenter to generate a PostgreSQL STIG configuration.
At the command prompt, run the following commands:
chmod +x /opt/vmware/vpostgres/current/bin/vmw_vpg_config/vmw_vpg_config.py
/opt/vmware/vpostgres/current/bin/vmw_vpg_config/vmw_vpg_config.py --action
stig_enable --pg-data-dir /storage/db/vpostgres chmod -x
/opt/vmware/vpostgres/current/bin/vmw_vpg_config/vmw_vpg_config.py
Restart the PostgreSQL service by running the following command:
vmon-cli --restart vmware-vpostgres

## 1.10 VCPG-80-000036 The vCenter PostgreSQL service must require authentication on all connections. (Manual)

Level: CAT II

Navigate to and open:
/storage/db/vpostgres/pg_hba.conf
Find and update any line that has a method of "trust" or "password" in the far-right
column.
A correct, typical line will look like the below:
TYPE DATABASE USER ADDRESS METHOD local VCDB vpxd peer map=vcdb
Restart the PostgreSQL service by running the following command:
vmon-cli --restart vmware-vpostgres

## 1.11 VCPG-80-000038 The vCenter PostgreSQL service must encrypt passwords for user authentication. (Manual)

Level: CAT I

A script is included with vCenter to generate a PostgreSQL STIG configuration.
At the command prompt, run the following commands:
chmod +x /opt/vmware/vpostgres/current/bin/vmw_vpg_config/vmw_vpg_config.py
/opt/vmware/vpostgres/current/bin/vmw_vpg_config/vmw_vpg_config.py --action
stig_enable --pg-data-dir /storage/db/vpostgres chmod -x
/opt/vmware/vpostgres/current/bin/vmw_vpg_config/vmw_vpg_config.py
Restart the PostgreSQL service by running the following command:
vmon-cli --restart vmware-vpostgres

## 1.12 VCPG-80-000051 The vCenter PostgreSQL service must write log entries to disk prior to returning operation success or failure. (Manual)

Level: CAT II

A script is included with vCenter to generate a PostgreSQL STIG configuration.
At the command prompt, run the following commands:
chmod +x /opt/vmware/vpostgres/current/bin/vmw_vpg_config/vmw_vpg_config.py
/opt/vmware/vpostgres/current/bin/vmw_vpg_config/vmw_vpg_config.py --action
stig_enable --pg-data-dir /storage/db/vpostgres chmod -x
/opt/vmware/vpostgres/current/bin/vmw_vpg_config/vmw_vpg_config.py
Restart the PostgreSQL service by running the following command:
vmon-cli --restart vmware-vpostgres

## 1.13 VCPG-80-000060 The vCenter PostgreSQL service must provide nonprivileged users with minimal error information. (Manual)

Level: CAT II

A script is included with vCenter to generate a PostgreSQL STIG configuration.
At the command prompt, run the following commands:
chmod +x /opt/vmware/vpostgres/current/bin/vmw_vpg_config/vmw_vpg_config.py
/opt/vmware/vpostgres/current/bin/vmw_vpg_config/vmw_vpg_config.py --action
stig_enable --pg-data-dir /storage/db/vpostgres chmod -x
/opt/vmware/vpostgres/current/bin/vmw_vpg_config/vmw_vpg_config.py
Restart the PostgreSQL service by running the following command:
vmon-cli --restart vmware-vpostgres

## 1.14 VCPG-80-000070 The vCenter PostgreSQL service must have log collection enabled. (Manual)

Level: CAT II

A script is included with vCenter to generate a PostgreSQL STIG configuration.
At the command prompt, run the following commands:
chmod +x /opt/vmware/vpostgres/current/bin/vmw_vpg_config/vmw_vpg_config.py
/opt/vmware/vpostgres/current/bin/vmw_vpg_config/vmw_vpg_config.py --action
stig_enable --pg-data-dir /storage/db/vpostgres chmod -x
/opt/vmware/vpostgres/current/bin/vmw_vpg_config/vmw_vpg_config.py
Restart the PostgreSQL service by running the following command:
vmon-cli --restart vmware-vpostgres

## 1.15 VCPG-80-000075 The vCenter PostgreSQL service must use Coordinated Universal Time (UTC) for log timestamps. (Manual)

Level: CAT II

A script is included with vCenter to generate a PostgreSQL STIG configuration.
At the command prompt, run the following commands:
chmod +x /opt/vmware/vpostgres/current/bin/vmw_vpg_config/vmw_vpg_config.py
/opt/vmware/vpostgres/current/bin/vmw_vpg_config/vmw_vpg_config.py --action
stig_enable --pg-data-dir /storage/db/vpostgres chmod -x
/opt/vmware/vpostgres/current/bin/vmw_vpg_config/vmw_vpg_config.py
Restart the PostgreSQL service by running the following command:
vmon-cli --restart vmware-vpostgres

## 1.16 VCPG-80-000110 The vCenter PostgreSQL service must log all connection attempts. (Manual)

Level: CAT II

A script is included with vCenter to generate a PostgreSQL STIG configuration.
At the command prompt, run the following commands:
chmod +x /opt/vmware/vpostgres/current/bin/vmw_vpg_config/vmw_vpg_config.py
/opt/vmware/vpostgres/current/bin/vmw_vpg_config/vmw_vpg_config.py --action
stig_enable --pg-data-dir /storage/db/vpostgres chmod -x
/opt/vmware/vpostgres/current/bin/vmw_vpg_config/vmw_vpg_config.py
Restart the PostgreSQL service by running the following command:
vmon-cli --restart vmware-vpostgres

## 1.17 VCPG-80-000114 The vCenter PostgreSQL service must log all client disconnections. (Manual)

Level: CAT II

A script is included with vCenter to generate a PostgreSQL STIG configuration.
At the command prompt, run the following commands:
chmod +x /opt/vmware/vpostgres/current/bin/vmw_vpg_config/vmw_vpg_config.py
/opt/vmware/vpostgres/current/bin/vmw_vpg_config/vmw_vpg_config.py --action
stig_enable --pg-data-dir /storage/db/vpostgres chmod -x
/opt/vmware/vpostgres/current/bin/vmw_vpg_config/vmw_vpg_config.py
Restart the PostgreSQL service by running the following command:
vmon-cli --restart vmware-vpostgres

## 1.18 VCPG-80-000122 The vCenter PostgreSQL service must off-load audit data to a separate log management facility. (Manual)

Level: CAT II

Navigate to and open:
/etc/vmware-syslog/vmware-services-vmware-vpostgres.conf
Create the file if it does not exist.
Set the contents of the file as follows:
vmware-vpostgres first logs stdout, before loading configuration input(type="imfile"
File="/var/log/vmware/vpostgres/serverlog.stdout" Tag="vpostgres-first" Severity="info"
Facility="local0") vmware-vpostgres first logs stderr, before loading configuration
input(type="imfile" File="/var/log/vmware/vpostgres/serverlog.stderr" Tag="vpostgres-
first" Severity="info" Facility="local0") vmware-vpostgres logs input(type="imfile"
File="/var/log/vmware/vpostgres/postgresql-*.log" Tag="vpostgres" Severity="info"
Facility="local0")
Navigate to and open:
/etc/vmware-syslog/vmware-services-vmware-postgres-archiver.conf
Create the file if it does not exist.
Set the contents of the file as follows:
vmware-postgres-archiver stdout log input(type="imfile"
File="/var/log/vmware/vpostgres/pg_archiver.log.stdout" Tag="postgres-archiver"
Severity="info" Facility="local0") vmware-postgres-archiver stderr log input(type="imfile"
File="/var/log/vmware/vpostgres/pg_archiver.log.stderr" Tag="postgres-archiver"
Severity="info" Facility="local0")
