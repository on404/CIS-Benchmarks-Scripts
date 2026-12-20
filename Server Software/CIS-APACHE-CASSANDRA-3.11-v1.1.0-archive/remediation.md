# Remediation steps - CIS APACHE CASSANDRA 3.11 Benchmark v1.1.0 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Ensure a separate user and group exist for Cassandra (Manual)

Level: L1 Cassandra on Linux , L2 Cassandra on Linux

Create a group for cassandra(if it does not already exist)

```text
sudo groupadd cassandra
```

Create a user which is only used for running Cassandra and its related processes.

```text
sudo useradd -m -d /home/cassandra -s /bin/bash -g cassandra -u <USERID_NUMBER> cassandra
```

Replacing \<USERID_NUMBER\> with a number not already used on the server

## 1.2 Ensure the latest version of Java is installed (Automated)

Level: L1 Cassandra on Linux , L2 Cassandra on Linux

1. Uninstall the old/unsupported version of Java, if present.
2. Download the latest compatible release of the Java JDK, or OpenJDK.
3. Follow the provided installation instructions to complete the install.

## 1.3 Ensure the latest version of Python is installed (Automated)

Level: L1 Cassandra on Linux , L2 Cassandra on Linux

1. Uninstall the old/unsupported version of Python, if present.
2. Download the latest compatible release of the Python:
https://www.python.org/downloads/
3. Follow the provided installation instructions to complete the install.

## 1.4 Ensure latest version of Cassandra is installed (Automated)

Level: L1 Cassandra on Linux , L2 Cassandra on Linux

Upgrade to the latest version of the Cassandra software:
For each node in the cluster:
1. Using the nodetool drain command to push all memtables data to SSTables.
2. Stop Cassandra services.
3. Backup the data set and all of your Cassandra configuration files.
4. Download/Update Java if needed.
5. Download/Update Python if needed.
6. Download the binaries for the latest Cassandra revision from the Cassandra
Download Page.
7. Install new version of Cassandra.
8. Configure new version of Cassandra, taking into account all of your previous
settings in your config files(cassandra.yml, cassandrea-env.sh, etc).
9. Start Cassandra services.
10. Check logs for warnings, errors.
11. Using the nodetool to upgrade your SSTables.
12. Using the nodetool command to check status of cluster.

## 1.5 Ensure the Cassandra service is run as a non-root user (Automated)

Level: L1 Cassandra on Linux , L2 Cassandra on Linux

Create a group for cassandra (if it does not already exist)

```text
sudo groupadd cassandra
```

Create a user which is only used for running Cassandra and its related processes.
Replacing \<DIRECTORY_WHERE_CASSANDRA_INSTALLED\> with the full path of where
Cassandra binaries are installed.
Replacing \<USERID_NUMBER\> with a number not already used on the server

## 1.6 Ensure clocks are synchronized on all nodes (Manual)

Level: L1 Cassandra on Linux , L2 Cassandra on Linux

Install and start the time protocol on every node in the Cassandra cluster.

## 2.1 Ensure that authentication is enabled for Cassandra databases (Automated)

Level: L1 Cassandra on Linux , L2 Cassandra on Linux

To enable the authentication mechanism:
1. Stop the Cassandra database.
2. Modify cassandra.yaml file to modify/add entry for authenticator: set it to

```text
PasswordAuthenticator
```

3. Start the Cassandra database.

## 2.2 Ensure that authorization is enabled for Cassandra databases (Automated)

Level: L1 Cassandra on Linux , L2 Cassandra on Linux

To enable the authorization mechanism:
1. Stop the Cassandra database.
2. Modify cassandra.yaml file to modify/add entry for authorization: set it to
CassandraAuthorizer
3. Start the Cassandra database.

## 3.1 Ensure the cassandra and superuser roles are separate (Automated)

Level: L1 Cassandra , L2 Cassandra , L1 Cassandra on Linux , L2 Cassandra on Linux

To remediate a misconfiguration, perform the following steps:
1. Execute the following command:
Note: Replace \<NEW_ROLE_HERE\> with the desired role and \<NEW_PASSWORD_HERE\>
with a password.
2. Verify the new role is working.
3. Remove the superuser role from the cassandra account by executing the
following command:

```text
UPDATE system_auth.roles SET is_superuser=null WHERE role='cassandra'
```

## 3.2 Ensure that the default password changed for the cassandra role (Automated)

Level: L1 Cassandra , L2 Cassandra , L1 Cassandra on Linux , L2 Cassandra on Linux

Change the password for the casssandra role by issuing the following command:
Where \<NEWPASSWORD_HERE\> is replaced with the password of your choosing.

## 3.3 Ensure there are no unnecessary roles or excessive privileges (Manual)

Level: L1 Cassandra , L2 Cassandra , L1 Cassandra on Linux , L2 Cassandra on Linux

Remove any unnecessary roles and/or permissions in accordance with organizational
needs.

## 3.4 Ensure that Cassandra is run using a non-privileged, dedicated service account (Automated)

Level: L1 Cassandra on Linux , L2 Cassandra on Linux

Create a user which is only used for running Cassandra and directly related processes.
This user must not have administrative rights to the system.

## 3.5 Ensure that Cassandra only listens for network connections on authorized interfaces (Manual)

Level: L1 Cassandra on Linux , L2 Cassandra on Linux

Set the listen_address or listen_interface, not both, in the cassandra.yaml to an
authorized address or interface.

## 3.6 Review User-Defined Roles (Manual)

Level: L1 Cassandra , L2 Cassandra , L1 Cassandra on Linux , L2 Cassandra on Linux

Looking at those users from the query that have member_of that is NOT null, decide if
that user truly needs that role, if not, for each user, issue the following SQL statement
(replace \<is_member\> with the value of member_of returned by the query in the audit
procedure)

## 3.7 Review Superuser/Admin Roles (Manual)

Level: L1 Cassandra , L2 Cassandra , L1 Cassandra on Linux , L2 Cassandra on Linux

Perform the following steps to remediate this setting:
Looking at those users from the query that have is_superuser = True, decide if that
user truly needs that role, if not, for each user, issue the following SQL statement
(replace \<role\> with the role name from the query):

## 4.1 Ensure that logging is enabled. (Automated)

Level: L1 Cassandra , L2 Cassandra , L1 Cassandra on Linux , L2 Cassandra on Linux

To remediate this setting:
1. Edit the logback-test.xml if present; otherwise, edit the logback.xml

```text
<configuration scan="true">
    <appender name="STDOUT"
class="ch.qos.logback.core.ConsoleAppender">
        <filter class="ch.qos.logback.classic.filter.ThresholdFilter">
            <level>INFO</level>
        </filter>
        <encoder>
            <pattern>%-5level [%thread] %date{ISO8601} %F:%L -%msg%n</pattern>
        </encoder>
    </appender>
    <root level="INFO">
        <appender-ref ref="STDOUT" />
    </root>
    <logger name="org.cisecurity.workbench" level="WARN"/> </configuration>
```

2. Restart the Apache Cassandra

## 4.2 Ensure that auditing is enabled (Manual)

Level: L1 Cassandra on Linux , L2 Cassandra on Linux

Open Source Version
Apache Cassandra versions up to 3.11.4 does not have auditing capabilities, it will be in
version 4.x but that has not been released yet according to apache Cassandra website.
https://cassandra.apache.org/download/
Commercial Version
Open the dse.yaml file in a text editor
In the audit_logging_options section, set enabled to true.

```text
# Audit logging options
audit_logging_options:
    enabled: true
```

You must also define where you want logging to go, add either of the following lines:
Set the logger option to either CassandraAuditWriter, which logs to a table, or
SLF4JAuditWriter, which logs to the SLF4J logger.

## 5.1 Inter-node Encryption (Automated)

Level: L1 Cassandra on Linux , L2 Cassandra on Linux

The inter-node encryption should be implemented before anyone accesses the
Cassandra server.
To enable the inter-node encryption mechanism:
1. Stop the Cassandra database.
2. If not done so already, build out your keystore and truststore.
3. Modify cassandra.yaml file to modify/add entry for internode_encryption: set it
to all
4. Start the Cassandra database.

## 5.2 Client Encryption (Automated)

Level: L1 Cassandra on Linux , L2 Cassandra on Linux

The client encryption should be implemented before anyone accesses the Cassandra
server.
To enable the client encryption mechanism:
1. Stop the Cassandra database.
2. If not done so already, build out your keystore and truststore.
3. Modify cassandra.yaml file to modify/add entries under

```text
client_encryption_options:
set enabled: true
set optional: false
```

This will force all connections to be encrypted between client and node on the
cluster.
4. Start the Cassandra database.
