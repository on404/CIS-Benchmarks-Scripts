# Remediation steps - CIS MongoDB 3.6 Benchmark v1.1.0 (archived)

Text between `<` and `>` is a placeholder to replace with your own value.

## 1.1 Ensure the appropriate MongoDB software version/patches are installed (Manual)

Level: L1

Upgrade to the latest version of the MongoDB software:
1. Backup the data set.
2. Download the binaries for the latest MongoDB revision from the MongoDB
Download Page and store the binaries in a temporary location. The binaries
download as compressed files that extract to the directory structure used by the
MongoDB installation.
3. Shutdown the MongoDB instance.
4. Replace the existing MongoDB binaries with the downloaded binaries.
5. Restart the MongoDB instance.

## 2.1 Ensure Authentication is configured (Automated)

Level: L1

The authentication mechanism should be implemented before anyone accesses the
MongoDB Server.
To enable the authentication mechanism:
• Start the MongoDB instance without authentication.

```text
mongod --port 27017 --dbpath /data/db1
```

Or

```text
mongod.exe --port 27017 --dbpath db1
```

• Create the system user administrator, ensuring that its password meets
organizationally-defined password complexity requirements.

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

• Open mongod.conf and change for authorization value to enabled:

```text
security:
    authorization: "enabled"
```

• Restart the MongoDB instance

```text
service mongodb restart
```

## 2.2 Ensure that MongoDB does not bypass authentication via the localhost exception (Automated)

Level: L1

To disable local authentication on the MongoDB database.
Type OS Console Command

```text
mongod --setParameter enableLocalhostAuthBypass=0
```

or
To manually configure use the setParameter option in the mongo configuration file to set it
to false.

```text
setParameter:
  enableLocalhostAuthBypass: false
```

## 2.3 Ensure authentication is enabled in the sharded cluster (Manual)

Level: L2

To authenticate to servers, clients can use x.509 certificates instead of usernames and
passwords.
MongoDB supports x.509 certificate authentication for use with a secure TLS/SSL
connection. The x.509 client authentication allows clients to authenticate to servers with
certificates rather than with a username and password.
Change the configuration file /etc/mongod.conf on each host, adding the following rows:

```text
net:
   port: 27017
   ssl:
      mode: requireSSL
      PEMKeyFile: /etc/mongodb/ssl/server1.pem
      CAFile: /etc/mongodb/ssl/mongoCA.crt
      clusterFile: /etc/mongodb/ssl/server1.pem
   security:
      authorization: enabled
      clusterAuthMode: x509
```

Restart the daemon

```text
sudo service mongodb restart
```

To enable authentication in the sharded cluster, perform the following steps:(Only for
Development Purpose)
•
Generate A Key File
• On each component in the shared cluster, enable authentication by editing the
configuration file /etc/mongod.conf. Set the keyFile option to the key file’s path
and then start the component with this command:

```text
keyFile = /srv/mongodb/keyfile
```

• When starting the component, set --keyFile option, which is an option for both
mongos instances and mongod instances. Set the --keyFile to the key file’s path.

## 3.1 Ensure that Role-based access control (RBAC) is enabled and configured (Manual)

Level: L1

1. Establish roles for MongoDB.
2. Assign the appropriate privileges to each role.
3. Assign the appropriate users to each role.
4. Remove any individual privileges assigned to users that are now addressed by the
roles.
5. See the reference below for more information.

## 3.2 Ensure that MongoDB only listens for network connections on authorized interfaces (Automated)

Level: L1

Configure the MongoDB configuration file to limit its exposure to only the network
interfaces on which MongoDB instances should listen for incoming connections.

## 3.3 Ensure that MongoDB is run using a Least Privileges, dedicated service account (Manual)

Level: L1

1. Create a user which is only used for running Mongodb and directly related
processes. This user must not have administrative rights to the system. Steps to
create user

```text
useradd -m -d /home/mongodb -s /bin/bash -g mongodb -u 1234 mongodb
```

2. Set the Database data files, the keyfile, and the SSL private key files to only be
readable by the mongod/mongos user and then set ownership to mongodb user
only

```text
sudo chown -R mongodb:mongodb /data/db
```

3. Set the log files to only be writable by the mongod/mongos user and readable only
by root.

## 3.4 Ensure that each role for each MongoDB database is needed and grants only the necessary privileges (Manual)

Level: L2

Revoke specified privileges from the user-defined role on the database where the
command is run. The revokePrivilegesFromRole command has the following syntax:

```text
{
revokePrivilegesFromRole: "<role>",
privileges:
   [
   { resource: { <resource> }, actions: [ "<action>", ... ] },
   ...
   ],
}
```

## 3.5 Review User-Defined Roles (Manual)

Level: L2

To remove a user from one or more roles on the current database, use the following
command:

```text
>use dbName
>db.revokeRolesFromUser("<username>",[<roles>])
```

## 3.6 Review Superuser/Admin Roles (Manual)

Level: L1

To remove a user from one or more roles on the current database.

```text
use <dbName>
db.revokeRolesFromUser( "<usernamem>", [ <roles> ])
```

## 4.1 Ensure Encryption of Data in Transit TLS/SSL (Transport Encryption) (Automated)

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

## 4.2 Ensure Federal Information Processing Standard (FIPS) is enabled (Automated)

Level: L2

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

## 4.3 Ensure Encryption of Data at Rest (Manual)

Level: L2

It is recommended to enable the data at rest encryption to protect the data.
Protecting Data at Rest Including following steps.
• Generating a master key.
• Generating keys for each database.
• Encrypting data with the database keys.
• Encrypting the database keys with the master key.
Only the master key is external to the server and requires external management. To
manage the master key, MongoDB’s encrypted storage engine supports two key
management options:
• Integration with a third-party key management appliance via the Key Management
Interoperability Protocol (KMIP). Recommended
• Use of local key management via a keyfile.
The encryption occurs transparently in the storage layer; i.e. all data files are fully
encrypted from a filesystem perspective, and data only exists in an unencrypted state in
memory and during transmission.
To enable Encryption on Database follow below step mentioned in below Link
https://docs.mongodb.com/v3.6/tutorial/configure-encryption/
Rotation of Key is also important. This can be enabled by following mentioned steps
in below link.
https://docs.mongodb.com/v3.6/tutorial/rotate-encryption-key/

## 5.1 Ensure that system activity is audited (Automated)

Level: L1

Set the value of auditLog.destination to the appropriate value from the following
options:
Syslog
To enable auditing and print audit events to syslog

```text
mongod --dbpath data/db --auditDestination syslog
```

Console
To enable auditing and print audit events to standard output (i.e., stdout)

```text
mongod --dbpath data/db --auditDestination console
```

Json File
To enable auditing and print audit events to a file in JSON format. Printing audit events to
file in JSON format degrades server performance more than printing to a file in BSON
format.

```text
mongod --dbpath data/db --auditDestination file --auditFormat JSON --auditPath data/db/auditLog.json
```

Bson File
To enable auditing and print audit events to a file in BSON binary format

```text
mongod --dbpath data/db --auditDestination file --auditFormat BSON --auditPath data/db/auditLog.bson
```

## 5.2 Ensure that audit filters are configured properly (Automated)

Level: L1

Set the audit filters based on the organization’s requirements.

## 5.3 Ensure that logging captures as much information as possible (Automated)

Level: L1

Set SystemLog.quiet to false in the /etc/mongod.conf file to disable it.

```text
systemLog:
   quiet: false
```

## 5.4 Ensure that new entries are appended to the end of the log file (Automated)

Level: L1

Set systemLog.logAppend to true in the /etc/mongod.conf file.

## 6.1 Ensure that MongoDB uses a non-default port (Automated)

Level: L1

Change the port for MongoDB server to a number other than 27017.

## 6.2 Ensure that operating system resource limits are set for MongoDB (Manual)

Level: L2

Every deployment may have unique requirements and settings. Recommended thresholds
and settings are particularly important for MongoDB deployments:
•
f (file size): unlimited
•
t (cpu time): unlimited
•
v (virtual memory): unlimited [1]
•
n (open files): 64000
•
m (memory size): unlimited [1] [2]
•
u (processes/threads): 64000
Restart the mongod and mongos instances after changing the ulimit settings to ensure that
the changes take effect.

## 6.3 Ensure that server-side scripting is disabled if not needed (Manual)

Level: L2

If server-side scripting is not required, disable it by using the --noscripting option on the
command line.

## 7.1 Ensure authentication file permissions are set correctly (Manual)

Level: L1

Set the keyFile ownership to mongodb user and remove other permissions by executing
these commands:

```text
chmod 600 /keyfile
sudo chown mongodb:mongodb /keyfile
```

## 7.2 Ensure that database file permissions are set correctly (Manual)

Level: L1

Set ownership of the database file to mongodb user and remove other permissions using
the following commands:

```text
chmod 770 /var/lib/mongodb
sudo chown mongodb:mongodb /var/lib/mongodb
```
