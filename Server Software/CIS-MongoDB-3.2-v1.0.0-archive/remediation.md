# Remediation steps - CIS MongoDB 3.2 Benchmark v1.0.0 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Ensure the appropriate MongoDB software version/patches are installed (Scored)

Level: L1

Upgrade to the latest version of the MongoDB software:
1. Backup the data set.
2. Download the binaries for the latest MongoDB revision from the MongoDB Download
Page and store the binaries in a temporary location. The binaries download as compressed
files that extract to the directory structure used by the MongoDB installation.
3. Shutdown the MongoDB instance.
4. Replace the existing MongoDB binaries with the downloaded binaries.
5. Restart the MongoDB instance.

## 2.1 Ensure that authentication is enabled for MongoDB databases (Scored)

Level: L1

The authentication mechanism should be implemented before anyone accesses the
MongoDB Server.
To enable the authentication mechanism:
• Start the MongoDB instance without authentication.

```text
mongod --port 27017 --dbpath /data/db1]
```

• Create the system user administrator, ensuring that its password meets organizationally-
defined password complexity requirements.

```text
use admin
db.createUser(
{
    user: "siteUserAdmin",
    pwd: "password",
    roles: [ { role: "userAdminAnyDatabase", db: "admin" } ]
  }
)
```

• Restart the MongoDB instance with authentication enabled.

```text
mongod --auth --config /etc/mongod.conf
```

## 2.2 Ensure that MongoDB does not bypass authentication via the localhost exception (Scored)

Level: L1

Since enableLocalhostAuthBypass is not available using the setParameter database
command, use the setParameter option in the configuration file to set it to false.

```text
setParameter:
  enableLocalhostAuthBypass: false
```

## 2.3 Ensure authentication is enabled in the sharded cluster (Scored)

Level: L1

To enable authentication in the sharded cluster, perform the following steps:
• Generate a key file.
• On each component in the shared cluster, enable authentication by doing one of the
following:
o In the configuration file /etc/mongod.conf, set the keyFile option to the key
file’s path and then start the component with this command:

```text
keyFile = /srv/mongodb/keyfile
```

• When starting the component, set --keyFile option, which is an option for both mongos
instances and mongod instances. Set the --keyFile to the key file’s path.

## 2.4 Ensure an industry standard authentication mechanism is used (Scored)

Level: L2

In order to implement an industry standard authentication mechanism, use the
corresponding sample from the list below as a model for specifying the authentication
mechanisms in the MongoDB configuration file.
x.509 Certificates for Client Authentication:

```text
security:
clusterAuthMode: x509
net:
ssl:
mode: requireSSL
PEMKeyFile: <path to TLS/SSL certificate and key PEM file>
CAFile: <path to root CA PEM file>
```

See the reference section for a link to a detailed procedure for generating the PEMKeyFile
and CAFile.
MongoDB with Kerberos Authentication on Linux:

```text
security:
   authorization: enabled
setParameter:
   authenticationMechanisms: GSSAPI
storage:
   dbPath: /opt/mongodb/data
```

See the reference section for a link to a detailed procedure for establishing the Kerberos
service principal and keytab file.

## 3.1 Ensure that role-based access control is enabled and configured appropriately (Scored)

Level: L1

1. Establish roles for MongoDB.
2. Assign the appropriate privileges to each role.
3. Assign the appropriate users to each role.
4. Remove any individual privileges assigned to users that are now addressed by the roles.
5. See the reference below for more Information.

## 3.2 Ensure that MongoDB only listens for network connections on authorized interfaces (Scored)

Level: L1

Configure the MongoDB configuration file to limit its exposure to only the network
interfaces on which MongoDB instances should listen for incoming connections.

## 3.3 Ensure that MongoDB is run using a non-privileged, dedicated service account (Scored)

Level: L1

1. Create a dedicated user for performing MongoDB database activity.
2. Set the Database data files, the keyfile, and the SSL private key files to only be readable
by the mongod/mongos user.
3. Set the log files to only be writable by the mongod/mongos user and readable only by
root.

## 3.4 Ensure that each role for each MongoDB database is needed and grants only the necessary privileges (Scored)

Level: L2

To revoke specified privileges from the user-defined role on the database where the
command is run. The revokePrivilegesFromRole command has the following syntax:

```text
{
  revokePrivilegesFromRole: "<role>",
  privileges:
      [
        { resource: { <resource> }, actions: [ “<action>", ... ] },
        ...
      ],
}
```

## 3.5 Review User-Defined Roles (Scored)

Level: L2

To remove a user from one or more roles on the current database, use the following
command:

```text
use <dbName>
db.revokeRolesFromUser( "<username>", [ <roles> ])
```

## 3.6 Review Superuser/Admin Roles (Scored)

Level: L2

To remove a user from one or more roles on the current database.

```text
use <dbName>
db.revokeRolesFromUser( "<username>", [ <roles> ])
```

## 4.1 Ensure TLS or SSL protects all network communications (Scored)

Level: L1

Configure MongoDB servers to require the use of SSL or TLS to encrypt all MongoDB
network communications.
To implement SSL or TLS to encrypt all MongoDB network communication, perform the
following steps:
For mongod (“Primary daemon process for the MongoDB system”)
In the configuration file /etc/mongod.conf, set the PEMKeyFile option to the certificate
file’s path and then start the component with this command:

```text
ssl:
   mode: requireSSL
   PEMKeyFile: /etc/ssl/mongodb.pem
   CAFile: /etc/ssl/ca.pem
```

And restart monogdb instance with

```text
mongod --config /etc/mongod.conf
```

Or

```text
mongod --sslMode requireSSL --sslPEMKeyFile /etc/ssl/mongodb.pem --sslCAFile /etc/ssl/ca.pem
```

## 4.2 Ensure Federal Information Processing Standard (FIPS) is enabled (Scored)

Level: L1

Configuring FIPS mode, ensure that your certificate is FIPS compliant. Run mongod or
mongos instance in FIPS mode.
Make changes to configuration file, to configure your mongod or mongos instance to use
FIPS mode, shut down the instance and update the configuration file with the following
setting:

```text
net:
   ssl:
      FIPSMode: true
```

Start mongod or mongos instance with a configuration file.

```text
mongod --config /etc/mongod.conf
```

## 5.1 Ensure that system activity is audited (Scored)

Level: L1

Set the value of auditLog.destination to the appropriate value from the following
options:
syslog
To enable auditing and print audit events to syslog

```text
mongod --dbpath data/db --auditDestination syslog
```

console
To enable auditing and print audit events to standard output (i.e., stdout)

```text
mongod --dbpath data/db --auditDestination console
```

Json File
To enable auditing and print audit events to a file in JSON format. Printing audit events to
file in JSON format degrades server performance more than printing to a file in BSON
format.

```text
mongod --dbpath data/db --auditDestination file --auditFormat JSON --
auditPath data/db/auditLog.json
```

Bson File
To enable auditing and print audit events to a file in BSON binary format

```text
mongod --dbpath data/db --auditDestination file --auditFormat BSON --
auditPath data/db/auditLog.bson
```

## 5.2 Ensure that audit filters are configured properly (Scored)

Level: L1

Set the audit filters based on the organization’s requirements.

## 5.3 Ensure that logging captures as much information as possible (Not Scored)

Level: L2

Set SystemLog.quiet to False in the /etc/mongod.conf file to disable it.

## 5.4 Ensure that new entries are appended to the end of the log file (Not Scored)

Level: L2

Set systemLog.logAppend to true in the /etc/mongod.conf file.

## 6.1 Mongodb Database Running with Least Privileges (Scored)

Level: L1

Create a user which is only used for running Mongodb and directly related processes. This
user must not have administrative rights to the system.
Steps to create user

```text
useradd -m -d /home/mongodb -s /bin/bash -g mongodb -u 1234 mongodb
```

And then set ownership to mongodb user only

```text
sudo chown -R mongodb:mongodb /data/db
```

## 6.2 Ensure that MongoDB uses a non-default port (Scored)

Level: L1

Change the port for MongoDB server to a number other than 27017.

## 6.3 Ensure that operating system resource limits are set for MongoDB (Not Scored)

Level: L2

Every deployment may have unique requirements and settings. Recommended thresholds
and settings are particularly important for MongoDB deployments:
• f (file size): unlimited
• t (cpu time): unlimited
• v (virtual memory): unlimited [1]
• n (open files): 64000
• m (memory size): unlimited [1] [2]
• u (processes/threads): 64000
Restart the mongod and mongos instances after changing the ulimit settings to ensure that
the changes take effect.

## 6.4 Ensure that server-side scripting is disabled if not needed (Not Scored)

Level: L2

If server-side scripting is not required, disable it by using the --noscripting option on the
command line.

## 6.5 Ensure The 'test' database is not installed (Not Scored)

Level: L2

Execute the following command mongoshell to drop the test database:

```text
use test
db.dropDatabase()
```

## 7.1 Ensure that key file permissions are set correctly (Scored)

Level: L1

Set the keyFile ownership to mongodb user and remove other permissions by executing
these commands:

```text
chmod 600 /keyfile
sudo chown mongodb:mongodb /keyfile
```

## 7.2 Ensure that database file permissions are set correctly (Scored)

Level: L1

Set ownership of the database file to mongodb user and remove other permissions using
the following commands:

```text
chmod 600 /var/lib/mongodb
sudo chown mongodb:mongodb /var/lib/mongodb
```
