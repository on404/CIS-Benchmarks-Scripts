# Remediation steps - CIS AWS Database Services Benchmark v2.1.1

Text between `<` and `>` is a placeholder to replace with your own value.

## 2.1 Ensure the Use of Security Groups (Manual)

Level: L1

Here is a step-by-step guide on how to create and use Security Groups for an Amazon
Aurora instance:
1. Sign in to AWS Management Console
If you do not already have an AWS account, you'll need to create one at
https://aws.amazon.com.
2. Navigate to Amazon EC2 Dashboard
Once you have logged in to the AWS Management Console, navigate to the EC2
service. You can find this under the Compute category.
3. Create a New Security Group
• In the EC2 Dashboard, find the Network & Security section on the left-side
navigation pane, then click Security Groups.
• Click on the Create Security Group button.
4. Configure the New Security Group
• In the Create Security Group panel, give your new security group a name
and a description.
• Select the VPC in which your Amazon Aurora instance will be deployed.
• Then click Create.
5. Add Rules to the Security Group After creating the Security Group, you can add
inbound and outbound rules. For Inbound Rules:
• Click on the Inbound rules tab, then click Edit inbound rules.
• Click Add Rule. For the type, select MYSQL/Aurora. For the source, you can
specify the IP addresses allowed to access your Amazon Aurora instance. For
Outbound Rules:
• Click on the Outbound rules tab, then click Edit outbound rules.
Outbound rules allow your instances to communicate with other instances or
access the internet. You can restrict outbound traffic if necessary. In most cases,
you can leave the default setting, which allows all outbound traffic.
6. Assign the Security Group to Amazon Aurora
• When launching a new Amazon Aurora instance (in the Amazon RDS
dashboard), you can select your new security group in the Configure
advanced settings step.
• If your Aurora instance has already been launched, you can modify it to use the
new security group by selecting the instance.
• Click Modify, and then select the new security group.

## 2.2 Ensure Data at Rest is Encrypted (Manual)

Level: L1

For existing Aurora databases: In order to encrypt an existing Aurora instance that was
not initially created with encryption enabled, you will need to create a snapshot of the
instance, make a copy of the snapshot with encryption enabled, and then restore the
DB instance from the copied snapshot.
For creating new Aurora databases with encryption at rest enabled:
1. Sign in to AWS Management Console
If you do not already have an AWS account, you'll need to create one at
https://aws.amazon.com
2. Navigate to the Amazon Aurora and RDS Dashboard:
• You can find this under the Database category.
3. Click on Create Database and choose Aurora as your engine option.
4. In the Additional Configuration section, you will see an option labeled
Enable encryption. Check this box to enable encryption for data at rest.
• You will also need to select a master key to use for encryption. You can choose
the default AWS managed key for RDS or a pre-created customer-managed
AWS Key Management Service (KMS) that aligns with your organization’s key
management policies.
5. Launch the DB Instance
• After you have selected the appropriate encryption settings, click Create
database.
• Review your settings on the following page, and if everything looks correct, click
Launch DB Instance.

## 2.3 Ensure Data in Transit Encryption is Enforced (Manual)

Level: L1

1. Sign in to the AWS Management Console where the Aurora database cluster you
are remediating resides.
2. Navigate to the Amazon Aurora and RDS Dashboard:
• You can find this under the Database category.
3. Select the DB cluster name you wish to remediate:
• This opens the details page for your specific Aurora cluster.
4. Under Configuration, locate the DB cluster parameter group attached to this
cluster:
• Click on the parameter group name to remediate its parameters.
5. Update the following engine-specific parameters to enforce encryption in transit
at the database level:
• PostgreSQL: Set rds.force_ssl = 1
• MySQL: Set require_secure_transport = ON (applicable to Aurora MySQL
versions 2 and 3 only).
6. Reboot the database cluster to apply the parameter changes.
7. Configure your client application for SSL/TLS connections:
• Download the appropriate AWS-provided SSL/TLS certificates:
For MySQL-compatible Aurora, Amazon provides an SSL certificate that you can
download from their documentation. PostgreSQL-compatible Aurora uses the
default PostgreSQL SSL certificate.
• Once you have the appropriate certificate, you must configure your client
application to use SSL/TLS. For example, in MySQL, you might use a command
like this:

```text
mysql -h <myinstance.123456789012.us-east-1.rds.amazonaws.com> --ssl-ca=</path_to_certificate/rds-combined-ca-bundle.pem> --ssl-mode=VERIFY_IDENTITY
```

For PostgreSQL, you might use a command like this:

```text
psql "host=<myinstance.123456789012.us-east-1.rds.amazonaws.com> sslmode=verify-ca sslrootcert=</path_to_certificate/rds-combined-ca-bundle.pem>"
```

Replace \<myinstance.123456789012.us-east-1.rds.amazonaws.com\> with the endpoint
for your DB instance, and replace \</path_to_certificate/rds-combined-ca-bundle.pem\>
with the path to the SSL certificate on your local machine.
8. Verify Encryption After configuring your client to use SSL/TLS, you should verify
that encryption in transit is working correctly. You can do this by checking the
status of the SSL connection from within the database itself. For example, in
MySQL, you can run the following command:

```text
SHOW STATUS LIKE 'Ssl_cipher';
```

In PostgreSQL, you can run the following command:

```text
SHOW ssl;
```

In both cases, if SSL is enabled, you should see a non-empty cipher suite or on as a
result.

## 2.4 Ensure IAM Roles and Policies are Created (Manual)

Level: L1

1. Identify each person and workload that needs access to Amazon Aurora and the
minimum set of actions each requires.
2. Create a customer managed policy that lists only those actions and scopes them
to specific resource ARNs (for example arn:aws:rds:\<region\>:\<account-
id\>:cluster:\<cluster-name\>), then attach it to a role:

```text
aws iam create-policy --policy-name <policy-name>
 --policy-document file://<policy>.json aws iam attach-role-policy --role-name <role-
```

name\>
--policy-arn \<policy-arn\>
3. Detach broad policies (for example AmazonRDSFullAccess) from principals that
do not need them:

```text
aws iam detach-role-policy --role-name <role-name>
 --policy-arn <broad-policy-arn>
```

4. Validate the result with IAM Access Analyzer or the IAM policy simulator before
removing the old permissions from production principals.

## 2.5 Ensure Database Audit Logging is Enabled (Manual)

Level: L1

1. Create a multi-Region CloudTrail trail (skip this step if an organization or account
trail already exists) so that Aurora (RDS) API activity is retained beyond the 90-
day event history:

```text
 aws cloudtrail create-trail --name <trail-name>
--s3-bucket-name <log-bucket>
  --is-multi-region-trail --enable-log-file-validation aws cloudtrail start-logging --name
```

\<trail-name\>
2. For Aurora MySQL, enable Advanced Auditing in a custom DB cluster parameter
group and publish the audit log to CloudWatch Logs:

```text
aws rds modify-db-cluster-parameter-group
--db-cluster-parameter-group-name <parameter-group>
--parameters
```

"ParameterName=server_audit_logging,ParameterValue=1,ApplyMethod=immediate"
"ParameterName=server_audit_events,ParameterValue='CONNECT,QUERY_DCL,QU
ERY_DDL',ApplyMethod=immediate" aws rds modify-db-cluster --db-cluster-identifier
\<cluster-name\>
--cloudwatch-logs-export-configuration '{"EnableLogTypes":["audit"]}'
3. For Aurora PostgreSQL, add pgaudit to shared_preload_libraries, set pgaudit.log
to the required classes, reboot the writer instance, and publish the postgresql log:

```text
aws rds modify-db-cluster --db-cluster-identifier <cluster-name>
--cloudwatch-logs-export-configuration '{"EnableLogTypes":["postgresql"]}'
```

4. Where a tamper-resistant stream of database activity is required, start a
Database Activity Stream:

```text
 aws rds start-activity-stream --resource-arn <cluster-arn>
--mode async --kms-key-id <kms-key-id> --apply-immediately
```

## 2.6 Ensure Passwords are Regularly Rotated (Manual)

Level: L1

1. Move the master user password to AWS Secrets Manager so that it is rotated
automatically:

```text
 aws rds modify-db-cluster --db-cluster-identifier <cluster-name>
--manage-master-user-password --apply-immediately
```

2. Set the rotation interval required by organizational policy on the resulting secret:

```text
aws secretsmanager rotate-secret --secret-id <secret-arn>
--rotation-rules AutomaticallyAfterDays=<days>
```

3. For application database users, store each credential in Secrets Manager with a
rotation function, or replace the password with IAM database authentication (see
2.10).
4. Update applications to retrieve the credential from Secrets Manager at
connection time instead of using a stored copy.
5. Rotate IAM user access keys that are older than the permitted age: create a new
key, update the consumer, then deactivate and delete the old key.

```text
aws iam create-access-key --user-name <user> aws iam update-access-key --user-
```

name \<user\>
--access-key-id \<old-key-id\> --status Inactive aws iam delete-access-key --user-name
\<user\> --access-key-id \<old-key-id\>

## 2.7 Ensure Least Privilege Access (Manual)

Level: L1

This is important because it reduces and secures any possible threat that an
unauthorized user can gain by hacking into the system.

## 2.8 Ensure Automatic Backups and Retention Policies are configured (Manual)

Level: L1

This is important because it would allow the user to automatically save their files and
instantly have access to their files when needed.

## 2.9 Ensure Database is not Publicly accessible (Manual)

Level: L1

Remediation Instructions: Make Aurora DB Instance Non-Publicly Accessible (AWS
CLI) Identify all DB instances in the Aurora cluster
1. List your Aurora cluster’s DB instances with:

```text
aws rds describe-db-instances --query "DBInstances[?DBClusterIdentifier=='<your-
cluster-identifier>'].DBInstanceIdentifier"
```

Replace \<your-cluster-identifier\> with your actual Aurora cluster identifier.
2. For each DB instance, run the following command:

```text
aws rds modify-db-instance --db-instance-identifier <db-instance-identifier> --no-publicly-accessible --apply-immediately
```

Replace \<db-instance-identifier\> with the name of your DB instance. The --apply-
immediately flag ensures the change is applied right away.
3. Verify changes - confirm that “Publicly Accessible” is now set to “No” for each DB
instance:

```text
aws rds describe-db-instances --db-instance-identifier <db-instance-identifier> --query "DBInstances[0].PubliclyAccessible"
```

## 2.10 Ensure Database has IAM Auth is Enabled (Manual)

Level: L2

1. Enable IAM Database Authentication on the Aurora Cluster
• Use the AWS CLI to enable IAM authentication for an existing Aurora cluster:

```text
aws rds modify-db-cluster \
  --db-cluster-identifier <your-cluster-name> \
  --enable-iam-database-authentication \
  --apply-immediately
```

2. Create Local Database Users Configured for IAM Authentication
• For Aurora MySQL: Connect to the database and create or alter users as follows:

```text
CREATE USER 'jane_doe' IDENTIFIED WITH AWSAuthenticationPlugin as 'RDS';
```

or
ALTER USER 'jane_doe' IDENTIFIED WITH AWSAuthenticationPlugin as 'RDS';
• For Aurora PostgreSQL:
Grant the rds_iam role to eligible users:

```text
GRANT rds_iam TO jane_doe;
```

3. Grant Necessary Privileges to the Database Users
• Assign required permissions and roles to the users within your DB engine via
standard SQL GRANT commands.
4. Ensure IAM Users/Roles Have Required AWS Permissions
• The IAM principal that connects needs the following AWS permission in their
policy:

```text
{
    "Version":"2012-10-17",
    "Statement": [
        {
            "Effect": "Allow",
            "Action": [
                "rds-db:connect"
            ],
            "Resource": [
                "arn:aws:rds-db:region:account-id:dbuser:DbClusterResourceId/db-user-name"
            ]
        }
    ]
}
```

• region is the AWS Region for the DB cluster
• account-id is the AWS account number for the DB cluster.
• DbClusterResourceId is the identifier for the DB cluster. This identifier is unique
to an AWS Region and never changes. To find a DB cluster resource ID in the
AWS Management Console for Amazon Aurora, choose the DB cluster to see its
details. Then choose the Configuration tab. The Resource ID is shown in the
Configuration section.
5. Test the Configuration
• Use the AWS CLI to generate an authentication token:

```text
aws rds generate-db-auth-token \
  --hostname <cluster-endpoint> \
  --port 3306 \
  --region <region> \
  --username <db_user>
```

• Use the generated token to authenticate to the database, confirming successful
login.
For mysql:

```text
mysql --host= <cluster-endpoint> \
  --port=3306 \
  --ssl-mode=REQUIRED \
  --enable-cleartext-plugin \
  --user= <db_user_name> \
  --password= '<generated_db_auth_token>'
```

For postgres:

```text
psql "host=<cluster-endpoint> port=5432 dbname=<database_name> user=<>db_user_name password='<generated_db_auth_token>' sslmode=require"
```

## 2.11 Ensure Database has delete protection enabled (Manual)

Level: L1

1. To enable deletion protection on an existing Aurora DB cluster:

```text
aws rds modify-db-cluster \
  --db-cluster-identifier <your-cluster-name> \
  --deletion-protection \
  --apply-immediately
```

• Replace \<your-cluster-name\> with your Aurora cluster ID.
• This change is applied immediately without downtime.
• Once enabled, the cluster cannot be deleted without first disabling deletion
protection.

## 3.1 Ensure to Choose the Appropriate Database Engine (Manual)

Level: L1

1. Document the workload requirements that determine the engine: application
compatibility, required features, licensing, and compliance obligations.
2. List the engine versions that Amazon RDS currently supports and confirm the
chosen version is not deprecated:

```text
aws rds describe-db-engine-versions --engine <engine>
--query "DBEngineVersions[].{Version:EngineVersion,Status:Status}"
```

3. Identify existing DB instances running an unapproved engine or a version that is
deprecated or in extended support:

```text
aws rds describe-db-instances
--query "DBInstances[].[DBInstanceIdentifier,Engine,EngineVersion]"
 --output table
```

4. Upgrade instances on unsupported versions after testing (a blue/green
deployment reduces downtime):

```text
aws rds modify-db-instance --db-instance-identifier <instance-id>
--engine-version <target-version>
--allow-major-version-upgrade --apply-immediately
```

5. Where the engine itself must change, migrate the data to a new DB instance (for
example with AWS Database Migration Service) and decommission the old
instance.

## 3.2 Ensure to Create The Appropriate Deployment Configuration (Manual)

Level: L1

1. Decide the availability target for each DB instance and whether it requires a
Multi-AZ deployment.
2. Sign in to the AWS Management Console, open the Amazon RDS console,
choose Databases, select the instance, and choose Modify.
3. Under Availability and durability, choose Create a standby instance (or a Multi-AZ
DB cluster where supported), choose Continue, and apply the change in the next
maintenance window or immediately.
AWS CLI:

```text
aws rds modify-db-instance --db-instance-identifier <instance-id>
--multi-az --apply-immediately
```

4. Confirm the change with describe-db-instances and verify that MultiAZ is true.

## 3.3 Ensure to Create a Virtual Private Cloud (VPC) (Manual)

Level: L1

1. Create a VPC with private subnets in at least two Availability Zones (skip if a
suitable VPC exists):

```text
aws ec2 create-vpc --cidr-block <cidr> aws ec2 create-subnet --vpc-id <vpc-id> --cidr-
```

block \<cidr-a\>
--availability-zone \<az-a\> aws ec2 create-subnet --vpc-id \<vpc-id\> --cidr-block \<cidr-b\>
--availability-zone \<az-b\>
2. Create a DB subnet group from the private subnets:

```text
aws rds create-db-subnet-group --db-subnet-group-name <name>
 --db-subnet-group-description "<description>"
--subnet-ids <subnet-a> <subnet-b>
```

3. Launch new DB instances with --db-subnet-group-name set to this group.
4. To move an existing DB instance, modify it to use the new subnet group and a
security group from the target VPC. This causes an outage, and a Multi-AZ
instance must be converted to Single-AZ first.

```text
  aws rds modify-db-instance --db-instance-identifier <instance-id>
--db-subnet-group-name <name>
 --vpc-security-group-ids <sg-id> --apply-immediately
```

## 3.4 Ensure to Configure Security Groups (Manual)

Level: L1

1. Create a security group dedicated to the database tier:

```text
aws ec2 create-security-group --group-name <db-sg-name>
 --description "<description>" --vpc-id <vpc-id>
```

2. Allow the database port only from the application security group (or specific CIDR
ranges):

```text
aws ec2 authorize-security-group-ingress --group-id <db-sg-id>
--protocol tcp --port <db-port> --source-group <app-sg-id>
```

3. Remove any rule that allows the database port from 0.0.0.0/0 or ::/0:

```text
aws ec2 revoke-security-group-ingress --group-id <db-sg-id>
 --protocol tcp --port <db-port> --cidr 0.0.0.0/0
```

4. Attach the security group to the DB instance in place of the default group:

```text
aws rds modify-db-instance --db-instance-identifier <instance-id>
--vpc-security-group-ids <db-sg-id> --apply-immediately
```

## 3.5 Enable Encryption at Rest (Manual)

Level: L1

Encryption cannot be turned on for an existing unencrypted RDS DB instance by
modifying it. The instance must be recreated from an encrypted snapshot.
1. Create a snapshot of the unencrypted DB instance:

```text
aws rds create-db-snapshot \
  --db-instance-identifier <instance-id> \
  --db-snapshot-identifier <snapshot-name>
```

2. Copy the snapshot with encryption enabled, specifying the KMS key to use:

```text
aws rds copy-db-snapshot \
  --source-db-snapshot-identifier <snapshot-name> \
  --target-db-snapshot-identifier <snapshot-name>-encrypted \
  --kms-key-id <kms-key-id>
```

3. Restore a new DB instance from the encrypted snapshot:

```text
aws rds restore-db-instance-from-db-snapshot \
  --db-instance-identifier <new-instance-id> \
  --db-snapshot-identifier <snapshot-name>-encrypted
```

4. Point applications at the new

## 3.6 Enable Encryption in Transit (Manual)

Level: L1

1. Create a custom DB parameter group for the engine family if the instance uses
the default group (default groups cannot be edited).
2. Set the parameter that forces TLS: rds.force_ssl = 1 for PostgreSQL and
SQL Server, or require_secure_transport = ON for MySQL and MariaDB:

```text
aws rds modify-db-parameter-group \
  --db-parameter-group-name <parameter-group> \
  --parameters "ParameterName=rds.force_ssl,ParameterValue=1,ApplyMethod=immediate"
```

3. For Oracle, add the SSL option (or Native Network Encryption) to the option
group attached to the instance.
4. Attach the parameter group to the DB instance and reboot if the status shows
pending-reboot:

```text
aws rds modify-db-instance \
  --db-instance-identifier <instance-id> \
  --db-parameter-group-name <parameter-group> \
  --apply-immediately
```

5. Distribute the current RDS CA bundle to clients and configure them to verify the
server certificate (for example sslmode=verify-full).

## 3.7 Ensure to Implement Access Control and Authentication (Manual)

Level: L1

1. Restrict who can call the RDS API by attaching least-privilege IAM policies
scoped to specific DB instance ARNs, and detach AmazonRDSFullAccess
where it is not required.
2. Store the master user password in AWS Secrets Manager so that it is not known
to individuals and is rotated automatically:

```text
aws rds modify-db-instance \
  --db-instance-identifier <instance-id> \
  --manage-master-user-password \
  --apply-immediately
```

3. Enable a centrally managed authentication method, IAM database authentication
(see 3.13) or Kerberos:

```text
aws rds modify-db-instance \
  --db-instance-identifier <instance-id> \
  --enable-iam-database-authentication \
  --apply-immediately
```

4. Create a separate database user or role for each application and administrator,
granting only the privileges required. Do not use the master user for application
connections.
5. Remove database accounts that are unused or shared.

## 3.8 Ensure to Regularly Patch Systems (Manual)

Level: L1

1. Enable automatic minor version upgrades and set a maintenance window that
suits the workload:

```text
aws rds modify-db-instance \
  --db-instance-identifier <instance-id> \
  --auto-minor-version-upgrade \
  --preferred-maintenance-window sun:04:00-sun:05:00 \
  --apply-immediately
```

2. List pending operating system and engine maintenance:

```text
aws rds describe-pending-maintenance-actions
```

3. Apply required maintenance immediately or in the next window:

```text
aws rds apply-pending-maintenance-action \
  --resource-identifier <db-instance-arn> \
  --apply-action system-update \
  --opt-in-type next-maintenance
```

4. Plan and test major version upgrades before the engine version reaches the end
of standard support.

## 3.9 Ensure Monitoring and Logging is Enabled (Manual)

Level: L1

1. Enable Enhanced Monitoring and publish the engine logs to CloudWatch Logs
(log type names vary by engine):

```text
aws rds modify-db-instance \
  --db-instance-identifier <instance-id> \
  --monitoring-interval 60 \
  --monitoring-role-arn <monitoring-role-arn> \
  --cloudwatch-logs-export-configuration '{"EnableLogTypes":["error","general","slowquery","audit"]}' \
  --apply-immediately
```

2. Set a retention period on each resulting log group:

```text
aws logs put-retention-policy \
  --log-group-name /aws/rds/instance/<instance-id>/error \
  --retention-in-days <days>
```

3. Create an SNS topic for notifications and subscribe the operations or security
team:

```text
aws sns create-topic \
  --name <topic-name>
aws sns subscribe \
  --topic-arn <topic-arn> \
  --protocol email \
  --notification-endpoint <address>
```

4. Create CloudWatch alarms for the metrics that matter to the workload
(CPUUtilization, DatabaseConnections, FreeStorageSpace,
FreeableMemory). Example:

```text
aws cloudwatch put-metric-alarm \
  --alarm-name <alarm-name> \
  --namespace AWS/RDS \
  --metric-name CPUUtilization \
  --dimensions Name=DBInstanceIdentifier,Value=<resource-id> \
  --statistic Average \
  --period 300 \
  --evaluation-periods 3 \
  --threshold <value> \
  --comparison-operator GreaterThanThreshold \
  --alarm-actions <topic-arn>
```

5. Subscribe to RDS events for failures and configuration changes:

```text
aws rds create-event-subscription \
  --subscription-name <name> \
  --sns-topic-arn <topic-arn> \
  --source-type db-instance \
  --event-categories failure "configuration change" deletion
```

## 3.10 Ensure to Enable Backup and Recovery (Manual)

Level: L1

1. Sign in to the AWS Management Console, open the Amazon RDS console,
choose Databases, select the instance, and choose Modify.
2. Under Additional configuration, enable automated backups, set Backup
retention period to the value required by policy (7 days or more), and choose a
Backup window.
3. Choose Continue and apply the change. Changing the retention period from 0 to
a non-zero value causes a brief outage.
AWS CLI:

```text
aws rds modify-db-instance \
  --db-instance-identifier <instance-id> \
  --backup-retention-period 7 \
  --preferred-backup-window 03:00-04:00 \
  --apply-immediately
```

4. Periodically restore a backup to a test instance to confirm that recovery works
within the required time.

## 3.11 Ensure to Regularly Review Security Configuration (Manual)

Level: L1

1. Define a review frequency for Amazon RDS security configuration (at least
quarterly, and after any significant change) and assign an owner.
2. Inventory the Amazon RDS resources in every Region in use:

```text
aws rds describe-db-instances \
  --query "DBInstances[].DBInstanceIdentifier"
```

3. Enable continuous evaluation with AWS Config managed rules (rds-
instance-public-access-check, rds-storage-encrypted, rds-
multi-az-support, db-instance-backup-enabled, rds-instance-
deletion-protection-enabled, rds-logging-enabled) and enable
AWS Security Hub so that findings are raised between reviews:

```text
aws configservice put-config-rule \
  --config-rule file://<rule-definition>.json
aws securityhub enable-security-hub \
  --enable-default-standards
```

4. At each review, compare IAM policies, network exposure, encryption settings,
logging, and backup settings with the other recommendations in this section and
record any deviations.
5. Remediate each deviation using the procedure in the corresponding
recommendation, and record the review date, reviewer, and outcome.

## 3.12 Ensure Database is not Publicly accessible (Manual)

Level: L1

1. List your RDS cluster’s DB instances with:

```text
aws rds describe-db-instances --query "DBInstances[?DBClusterIdentifier=='<your-
cluster-identifier>'].DBInstanceIdentifier"
```

• Replace with your actual RDS cluster identifier.
2. For each DB instance, run the following command:

```text
aws rds modify-db-instance --db-instance-identifier <db-instance-identifier> --no-publicly-accessible --apply-immediately
```

• Replace with the name of your DB instance. The --apply-immediately flag
ensures the change is applied right away.
3. Verify changes - confirm that “Publicly Accessible” is now set to “No” for each DB
instance:

```text
aws rds describe-db-instances --db-instance-identifier <db-instance-identifier> --query "DBInstances[0].PubliclyAccessible"
```

## 3.13 Ensure Database has IAM Auth is Enabled (Manual)

Level: L2

1. Enable IAM Database Authentication on the RDS Cluster
• Use the AWS CLI to enable IAM authentication for an existing RDS cluster:

```text
aws rds modify-db-cluster \
  --db-cluster-identifier <your-cluster-name> \
  --enable-iam-database-authentication \
  --apply-immediately
```

2. Create Local Database Users Configured for IAM Authentication
• For RDS MySQL: Connect to the database and create or alter users as follows:

```text
CREATE USER 'jane_doe' IDENTIFIED WITH AWSAuthenticationPlugin as 'RDS';
```

or

```text
ALTER USER 'jane_doe' IDENTIFIED WITH AWSAuthenticationPlugin as 'RDS';
```

• For RDS PostgreSQL: Grant the rds_iam role to eligible users:

```text
GRANT rds_iam TO jane_doe;
```

3. Grant Necessary Privileges to the Database Users
• Assign required permissions and roles to the users within your DB engine via
standard SQL GRANT commands.
4. Ensure IAM Users/Roles Have Required AWS Permissions
• The IAM principal that connects needs the following AWS permission in their
policy:

```text
{
    "Version":"2012-10-17",
    "Statement": [
        {
            "Effect": "Allow",
            "Action": [
                "rds-db:connect"
            ],
            "Resource": [
                "arn:aws:rds-db:region:account-id:dbuser:DbClusterResourceId/db-user-name"
            ]
        }
    ]
}
```

• region is the AWS Region for the DB cluster
• account-id is the AWS account number for the DB cluster.
• DbClusterResourceId is the identifier for the DB cluster. This identifier is unique
to an AWS Region and never changes. To find a DB cluster resource ID in the
AWS Management Console for Amazon RDS, choose the DB cluster to see its
details. Then choose the Configuration tab. The Resource ID is shown in the
Configuration section.
5. Test the Configuration
• Use the AWS CLI to generate an authentication token:

```text
aws rds generate-db-auth-token \
  --hostname <cluster-endpoint> \
  --port 3306 \
  --region <region> \
  --username <db_user>
```

• Use the generated token to authenticate to the database, confirming successful
login.
For mysql:

```text
mysql --host= <cluster-endpoint> \
  --port=3306 \
  --ssl-mode=REQUIRED \
  --enable-cleartext-plugin \
  --user= <db_user_name> \
  --password= '<generated_db_auth_token>'
```

For postgres:

```text
psql "host=<cluster-endpoint> port=5432 dbname=<database_name> user=<>db_user_name password='<generated_db_auth_token>' sslmode=require"
```

## 3.14 Ensure Database has delete protection enabled (Manual)

Level: L1

To enable deletion protection on an existing RDS DB cluster:

```text
aws rds modify-db-cluster \
  --db-cluster-identifier <your-cluster-name> \
  --deletion-protection \
  --apply-immediately
```

• Replace with your RDS cluster ID.
• This change is applied immediately without downtime.
• Once enabled, the cluster cannot be deleted without first disabling deletion
protection.

## 4.1 Ensure AWS Identity and Access Management (IAM) is in use (Manual)

Level: L1

1. Identify each person and workload that needs access to Amazon DynamoDB and
the minimum set of actions each requires.
2. Create a customer managed policy that lists only those actions and scopes them
to specific resource ARNs (for example
arn:aws:dynamodb:\<region\>:\<account-id\>:table/\<table-name\>),
then attach it to a role:

```text
aws iam create-policy \
  --policy-name <policy-name> \
  --policy-document file://<policy>.json
aws iam attach-role-policy \
  --role-name <role-name> \
  --policy-arn <policy-arn>
```

3. Detach broad policies (for example AmazonDynamoDBFullAccess) from
principals that do not need them:

```text
aws iam detach-role-policy \
  --role-name <role-name> \
  --policy-arn <broad-policy-arn>
```

4. Validate the result with IAM Access Analyzer or the IAM policy simulator before
removing the old permissions from production principals.
5. Use IAM roles with temporary credentials for applications rather than IAM user
access keys.
6. Where cross-account access or an additional guardrail is needed, attach a
resource-based policy to the table:

```text
aws dynamodb put-resource-policy \
  --resource-arn <table-arn> \
  --policy file://<table-policy>.json
```

## 4.2 Ensure Fine-Grained Access Control is implemented (Manual)

Level: L1

1. Identify the tables that hold per-user or per-tenant data and the identity attribute
(for example the web identity or SAML subject) that maps to the partition key.
2. Create an IAM policy that limits access to items whose partition key matches the
caller, and optionally to specific attributes:

```text
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Action": [
        "dynamodb:GetItem",
        "dynamodb:Query",
        "dynamodb:PutItem",
        "dynamodb:UpdateItem",
        "dynamodb:DeleteItem"
      ],
      "Resource": "arn:aws:dynamodb:<region>:<account-id>:table/<table-
name>",
      "Condition": {
        "ForAllValues:StringEquals": {
          "dynamodb:LeadingKeys": ["${<identity-variable>}"],
          "dynamodb:Attributes": ["<attr-1>", "<attr-2>"]
        },
        "StringEqualsIfExists": {
          "dynamodb:Select": "SPECIFIC_ATTRIBUTES"
        }
      }
    }
  ]
}
```

3. Create the policy and attach it to the role assumed by the federated users or
tenants:

```text
aws iam create-policy \
  --policy-name <policy-name> \
  --policy-document file://<fgac-policy>.json
aws iam attach-role-policy \
  --role-name <role-name> \
  --policy-arn <policy-arn>
```

4. Test with a caller from each tenant to confirm that items belonging to other
identities are denied.

## 4.3 Ensure DynamoDB Encryption at Rest (Manual)

Level: L1

Encryption at rest is always on for DynamoDB. Remediation applies where policy
requires an AWS managed or customer managed KMS key instead of the default AWS
owned key.
1. Sign in to the AWS Management Console, open the DynamoDB console, choose
Tables, and select the table.
2. On the Additional settings tab, under Encryption, choose Manage encryption,
select the required key type and key, and save.
AWS CLI:

```text
aws dynamodb update-table \
  --table-name <table-name> \
  --sse-specification Enabled=true,SSEType=KMS,KMSMasterKeyId=<kms-key-id>
```

3. Confirm the change with describe-table and check SSEDescription.

## 4.4 Ensure DynamoDB Encryption in Transit (Manual)

Level: L1

1. Configure every application, SDK, and tool to use the HTTPS DynamoDB
endpoint with TLS 1.2 or later. Remove any explicit http:// endpoint overrides.
2. Deny requests that are not made over TLS by adding a statement with the
aws:SecureTransport condition to the table resource-based policy (or to an
SCP or identity policy):

```text
{
  "Effect": "Deny",
  "Principal": "*",
  "Action": "dynamodb:*",
  "Resource": "<table-arn>",
  "Condition": {
    "Bool": {
      "aws:SecureTransport": "false"
    }
  }
}
```

Apply the policy to the table:

```text
aws dynamodb put-resource-policy \
  --resource-arn <table-arn> \
  --policy file://<table-policy>.json
```

3. For DynamoDB Accelerator (DAX) clusters, create the cluster with in-transit
encryption (--cluster-endpoint-encryption-type TLS).

## 4.5 Ensure VPC Endpoints are configured (Manual)

Level: L1

1. Create a gateway VPC endpoint for DynamoDB and associate it with the route
tables of the subnets that host the clients:

```text
aws ec2 create-vpc-endpoint \
  --vpc-id <vpc-id> \
  --service-name com.amazonaws.<region>.dynamodb \
  --route-table-ids <route-table-id>
```

2. Attach an endpoint policy that allows only the required tables and actions:

```text
aws ec2 modify-vpc-endpoint \
  --vpc-endpoint-id <endpoint-id> \
  --policy-document file://<endpoint-policy>.json
```

3. Where access must be limited to the VPC, add a Deny statement to the table or
identity policy with the condition StringNotEquals aws:sourceVpce =
\<endpoint-id\>.
4. Verify from an instance in the VPC that requests reach DynamoDB through the
endpoint.

## 4.6 Ensure DynamoDB Streams and AWS Lambda for Automated Compliance Checking is Enabled (Manual)

Level: L1

1. Enable a stream on the table:

```text
aws dynamodb update-table \
  --table-name <table-name> \
  --stream-specification StreamEnabled=true,StreamViewType=NEW_AND_OLD_IMAGES
```

2. Create a Lambda function containing the compliance checks, with an execution
role that allows dynamodb:GetRecords, dynamodb:GetShardIterator,
dynamodb:DescribeStream, and dynamodb:ListStreams on the stream.
3. Connect the stream to the function and configure a destination for records that
fail:

```text
aws lambda create-event-source-mapping \
  --function-name <function-name> \
  --event-source-arn <stream-arn> \
  --starting-position LATEST \
  --maximum-retry-attempts 3 \
  --destination-config '{"OnFailure":{"Destination":"<sqs-or-sns-arn>"}}'
```

4. Create CloudWatch alarms on the function Errors and IteratorAge metrics
so that a stalled check is noticed.

## 4.7 Ensure Monitor and Audit Activity is enabled (Manual)

Level: L1

1. Create a multi-Region CloudTrail trail (skip this step if an organization or account
trail already exists) so that DynamoDB API activity is retained beyond the 90-day
event history:

```text
aws cloudtrail create-trail \
  --name <trail-name> \
  --s3-bucket-name <log-bucket> \
  --is-multi-region-trail \
  --enable-log-file-validation
aws cloudtrail start-logging \
  --name <trail-name>
```

2. Log item-level (data plane) activity for sensitive tables by adding DynamoDB data
events to the trail:

```text
aws cloudtrail put-event-selectors \
  --trail-name <trail-name> \
  --advanced-event-selectors '[
    {
      "Name": "DynamoDB data events",
      "FieldSelectors": [
        { "Field": "eventCategory", "Equals": ["Data"] },
        { "Field": "resources.type", "Equals": ["AWS::DynamoDB::Table"] },
        { "Field": "resources.ARN", "StartsWith": ["<table-arn>"] }
      ]
    }
  ]'
```

3. Create an SNS topic for notifications and subscribe the operations or security
team:

```text
aws sns create-topic \
  --name <topic-name>
aws sns subscribe \
  --topic-arn <topic-arn> \
  --protocol email \
  --notification-endpoint <address>
```

4. Create CloudWatch alarms for the metrics that matter to the workload
(SystemErrors, UserErrors, ThrottledRequests,
ConsumedReadCapacityUnits, ConsumedWriteCapacityUnits).
Example:

```text
aws cloudwatch put-metric-alarm \
  --alarm-name <alarm-name> \
  --namespace AWS/DynamoDB \
  --metric-name SystemErrors \
  --dimensions Name=TableName,Value=<table-name> Name=Operation,Value=<operation> \
  --statistic Sum \
  --period 300 \
  --evaluation-periods 3 \
  --threshold <value> \
  --comparison-operator GreaterThanThreshold \
  --alarm-actions <topic-arn>
```

5. Enable Contributor Insights on tables where access patterns need to be
analysed:

```text
aws dynamodb update-contributor-insights \
  --table-name <table-name> \
  --contributor-insights-action ENABLE
```

## 4.8 Ensure Database has delete protection enabled (Manual)

Level: L1

To enable delete protection on an existing DynamoDB table, use the following
command:

```text
aws dynamodb update-table \
    --table-name my-table \
    --deletion-protection-enabled
```

• Replace \<your-table-name\> with your DynamoDB table name.
• Delete protection prevents the table from being deleted until the protection is
disabled explicitly.

## 4.9 Ensure Database has Backup enabled (Manual)

Level: L1

1. Create Backup Plan with 2 Rules (Continuous and Scheduled Snapshots)

```text
aws backup create-backup-plan --backup-plan '{
  "BackupPlanName": "<BackupPlanName>",
  "Rules": [
    {
      "RuleName": "Continuous-PITR",
      "TargetBackupVaultName": "Default",
      "ScheduleExpression": "cron(0 * * * ? *)",
      "StartWindowMinutes": 60,
      "CompletionWindowMinutes": 180,
      "Lifecycle": { "DeleteAfterDays": 35 },
      "RecoveryPointTags": { "BackupType": "Continuous" },
      "EnableContinuousBackup": true
    },
    {
      "RuleName": "Scheduled-OnDemand-Snapshots",
      "TargetBackupVaultName": "Default",
      "ScheduleExpression": "cron(0 3 ? * SUN *)",
      "StartWindowMinutes": 120,
      "CompletionWindowMinutes": 360,
      "Lifecycle": { "DeleteAfterDays": 90 },
      "RecoveryPointTags": { "BackupType": "OnDemand" }
    }
  ]
}'
```

• Replace "BackupPlanName" with your backup plan name
• Replace "Default" with your actual backup vault name if different
• Update the "ScheduleExpression", "StartWindowMinutes" based on your unique
backup schedule. Note, this schedule is ignored for PITR as that is continuous
backup.
• Replace "35" with your retention time for PITR if shorter
• Replace "90" with your retention time for Snapshots if different
This command outputs the BackupPlanId necessary for the next step.
2. Assign DynamoDB Table to the Backup Plan
Replace \<BackupPlanId\> with the ID from Step 1 and \<TableArn\> with your DynamoDB
table ARN.

```text
aws backup create-backup-selection \
  --backup-plan-id <BackupPlanId> \
  --backup-selection '{
    "SelectionName": "DynamoDBTableSelection",
    "IamRoleArn": "arn:aws:iam::<account-
id>:role/AWSBackupServiceRolePolicyForBackup",
    "Resources": ["<TableArn>"]
  }'
```

• Make sure the IAM role has the necessary AWS Backup permissions.
These commands create a centralized backup plan with continuous and scheduled
snapshot backups, then assign your DynamoDB table as a resource for backup.

## 5.1 Ensure Secure Access to ElastiCache (Manual)

Level: L1

1. Restrict who can call the ElastiCache API: attach least-privilege IAM policies
scoped to specific replication group ARNs and detach
AmazonElastiCacheFullAccess where it is not required.
2. Confirm that in-transit encryption is enabled on the replication group; it is required
for role-based access control (see 5.3).
3. Create a user for each application with the minimum commands and key patterns
it needs. IAM authentication avoids long-lived passwords (the user ID and user
name must match for IAM authentication):

```text
aws elasticache create-user \
  --user-id <app-user> \
  --user-name <app-user> \
  --engine redis \
  --access-string "on ~<key-prefix>:* +@read +@write -@dangerous" \
  --authentication-mode Type=iam
```

4. Replace the built-in default user with a disabled user named default, so that
unauthenticated connections have no access:

```text
aws elasticache create-user \
  --user-id <disabled-default-id> \
  --user-name default \
  --engine redis \
  --access-string "off -@all" \
  --authentication-mode Type=no-password-required
```

5. Create a user group containing these users and attach it to the replication group:

```text
aws elasticache create-user-group \
  --user-group-id <group-id> \
  --engine redis \
  --user-ids <disabled-default-id> <app-user>
aws elasticache modify-replication-group \
  --replication-group-id <rg-id> \
  --user-group-ids-to-add <group-id> \
  --apply-immediately
```

6. Update clients to connect with TLS and the new credentials, then verify that an
unauthenticated connection is refused.

## 5.2 Ensure Network Security is Enabled (Manual)

Level: L1

1. Create a cache subnet group that contains only private subnets:

```text
aws elasticache create-cache-subnet-group \
  --cache-subnet-group-name <name> \
  --cache-subnet-group-description "<description>" \
  --subnet-ids <subnet-a> <subnet-b>
```

2. Create a security group for the cache and allow the cache port (6379 for Valkey
and Redis OSS, 11211 for Memcached) only from the application security group:

```text
aws ec2 authorize-security-group-ingress \
  --group-id <cache-sg-id> \
  --protocol tcp \
  --port 6379 \
  --source-group <app-sg-id>
```

3. Remove any rule allowing the cache port from 0.0.0.0/0 or ::/0, then attach
the security group:

```text
aws elasticache modify-replication-group \
  --replication-group-id <rg-id> \
  --security-group-ids <cache-sg-id> \
  --apply-immediately
```

4. Review the network ACLs on the cache subnets and remove rules broader than
required.

## 5.3 Ensure Encryption at Rest and in Transit is configured (Manual)

Level: L1

The user has two options when it comes to encryption at rest and in transit to choose
from. Depending on what actions the user selects from it determines how their data is
going to be protected.

## 5.4 Ensure Automatic Updates and Patching are Enabled (Manual)

Level: L1

1. Enable automatic minor version upgrades and set a maintenance window:

```text
aws elasticache modify-replication-group \
  --replication-group-id <rg-id> \
  --auto-minor-version-upgrade \
  --preferred-maintenance-window sun:05:00-sun:06:00 \
  --apply-immediately
```

2. List service updates that have not yet been applied:

```text
aws elasticache describe-update-actions \
  --service-update-status available \
  --update-action-status not-applied
```

3. Apply outstanding security updates:

```text
aws elasticache batch-apply-update-action \
  --replication-group-ids <rg-id> \
  --service-update-name <service-update-name>
```

4. Plan upgrades away from engine versions that are approaching end of life.

## 5.5 Ensure Virtual Private Cloud (VPC) is Enabled (Manual)

Level: L1

The individual is required to create a subnet and configure their inbound and outbound
access. Individuals are supposed to configure their ACL and routing ensuring the traffic
is flowing smoothly without any interference. This control is important because it only
allows authorized user to access their resources as they prefer.

## 5.6 Ensure Monitoring and Logging is Enabled (Manual)

Level: L1

The individual can understand the health, performance, and behavior of their clusters
which allows them to address any unusual activity that takes place.

## 5.7 Ensure Security Configurations are Reviewed Regularly (Manual)

Level: L1

1. Define a review frequency for Amazon ElastiCache security configuration (at
least quarterly, and after any significant change) and assign an owner.
2. Inventory the Amazon ElastiCache resources in every Region in use:

```text
aws elasticache describe-replication-groups \
  --query "ReplicationGroups[].ReplicationGroupId"
```

3. Enable continuous evaluation with AWS Config managed rules (elasticache-
repl-grp-encrypted-at-rest, elasticache-repl-grp-encrypted-
in-transit, elasticache-rbac-auth-enabled, elasticache-repl-
grp-auto-failover-enabled, elasticache-redis-cluster-
automatic-backup-check, elasticache-auto-minor-version-
upgrade-check, elasticache-subnet-group-check) and enable AWS
Security Hub so that findings are raised between reviews:

```text
aws configservice put-config-rule \
  --config-rule file://<rule-definition>.json
aws securityhub enable-security-hub \
  --enable-default-standards
```

4. At each review, compare IAM policies, network exposure, encryption settings,
logging, and backup settings with the other recommendations in this section and
record any deviations.
5. Remediate each deviation using the procedure in the corresponding
recommendation, and record the review date, reviewer, and outcome.

## 5.8 Ensure Authentication and Access Control is Enabled (Manual)

Level: L1

Enable role-based access control (RBAC) on each ElastiCache replication group so that
every client must authenticate and has only the access it needs.
1. Confirm that in-transit encryption is enabled on the replication group; it is required
for role-based access control (see 5.3).
2. Create a user for each application with the minimum commands and key patterns
it needs. IAM authentication avoids long-lived passwords (the user ID and user
name must match for IAM authentication):

```text
aws elasticache create-user \
  --user-id <app-user> \
  --user-name <app-user> \
  --engine redis \
  --access-string "on ~<key-prefix>:* +@read +@write -@dangerous" \
  --authentication-mode Type=iam
```

3. Replace the built-in default user with a disabled user named default, so that
unauthenticated connections have no access:

```text
aws elasticache create-user \
  --user-id <disabled-default-id> \
  --user-name default \
  --engine redis \
  --access-string "off -@all" \
  --authentication-mode Type=no-password-required
```

4. Create a user group containing these users:

```text
aws elasticache create-user-group \
  --user-group-id <group-id> \
  --engine redis \
  --user-ids
```

## 5.9 Ensure Audit Logging is Enabled (Manual)

Level: L1

1. Create a multi-Region CloudTrail trail (skip this step if an organization or account
trail already exists) so that ElastiCache API activity is retained beyond the 90-day
event history:

```text
aws cloudtrail create-trail \
  --name <trail-name> \
  --s3-bucket-name <log-bucket> \
  --is-multi-region-trail \
  --enable-log-file-validation
aws cloudtrail start-logging \
  --name <trail-name>
```

2. Deliver the slow log and engine log to CloudWatch Logs (or Amazon Data
Firehose):

```text
aws elasticache modify-replication-group \
  --replication-group-id <rg-id> \
  --apply-immediately \
  --log-delivery-configurations '[
    {
      "LogType": "slow-log",
      "DestinationType": "cloudwatch-logs",
      "DestinationDetails": {
        "CloudWatchLogsDetails": { "LogGroup": "<slow-log-group>" }
      },
      "LogFormat": "json",
      "Enabled": true
    },
    {
      "LogType": "engine-log",
      "DestinationType": "cloudwatch-logs",
      "DestinationDetails": {
        "CloudWatchLogsDetails": { "LogGroup": "<engine-log-group>" }
      },
      "LogFormat": "json",
      "Enabled": true
    }
  ]'
```

3. Set a retention period on the log groups and restrict who can read and delete
them.

## 5.10 Ensure Security Configurations are Reviewed Regularly (Manual)

Level: L1

1. Define a review frequency for Amazon ElastiCache security configuration (at
least quarterly, and after any significant change) and assign an owner.
2. Inventory the Amazon ElastiCache resources in every Region in use:

```text
aws elasticache describe-replication-groups \
  --query "ReplicationGroups[].ReplicationGroupId"
```

3. Enable continuous evaluation with AWS Config managed rules (elasticache-
repl-grp-encrypted-at-rest, elasticache-repl-grp-encrypted-
in-transit, elasticache-rbac-auth-enabled, elasticache-repl-
grp-auto-failover-enabled, elasticache-redis-cluster-
automatic-backup-check, elasticache-auto-minor-version-
upgrade-check, elasticache-subnet-group-check) and enable AWS
Security Hub so that findings are raised between reviews:

```text
aws configservice put-config-rule \
  --config-rule file://<rule-definition>.json
aws securityhub enable-security-hub \
  --enable-default-standards
```

4. At each review, compare IAM policies, network exposure, encryption settings,
logging, and backup settings with the other recommendations in this section and
record any deviations.
5. Remediate each deviation using the procedure in the corresponding
recommendation, and record the review date, reviewer, and outcome.

## 5.11 Ensure ElastiCache has Cluster Mode Enabled (Manual)

Level: L2

Migration from Cluster Mode Disabled (CMD) to Cluster Mode Enabled (CME) is
possible via the cluster mode compatible feature provided by AWS.
1. Pre-requisites:
• The cluster may only have keys in database 0 only.
• Applications must use a Valkey or Redis OSS client that is capable of using
Cluster protocol and use a configuration endpoint.
• Auto-failover must be enabled on the cluster with a minimum of 1 replica.
• The minimum engine version required for migration is Valkey 7.2 and above, or
Redis OSS 7.0 and above.
2. Modify Cluster Mode to Compatible
• Change the existing replication group cluster mode from disabled to Compatible:

```text
aws elasticache modify-replication-group \
  --replication-group-id <your-replication-group-id> \
  --cluster-mode compatible \
  --apply-immediately
```

• In this mode, ElastiCache behaves as a single shard cluster but supports both
cluster mode enabled and disabled client connections.
3. Migrate All Clients to Cluster Mode Enabled
• Update your application clients to support the cluster protocol using the cluster
configuration endpoint.
• Validate application behavior in this intermediate compatible mode.
• This allows your client applications to start transitioning to the cluster-aware
mode while maintaining backward compatibility.
4. Complete Cluster Mode Configuration
• Once all client applications have been migrated and validated, finalize the cluster
mode by switching from Compatible to Enabled:

```text
aws elasticache modify-replication-group \
  --replication-group-id <your-replication-group-id> \
  --cluster-mode enabled \
  --apply-immediately
```

• This enforces cluster mode fully, allowing scaling and other cluster features to be
enabled.

## 5.12 Ensure ElastiCache is deployed across multiple Availability Zones (AZs) (Manual)

Level: L2

1. Prerequisites for Enabling Multi-AZ on ElastiCache
• VPC with Subnets in Multiple Availability Zones: The VPC associated with your
ElastiCache replication group must have at least two subnets in different
Availability Zones within the same AWS Region.
• Cache Subnet Group Configuration: The cache subnet group used by the
replication group must include multiple subnets spanning the desired AZs to
support node placement.
• Replication Group with At Least One Replica: Multi-AZ requires a primary node
and at least one read replica that can be deployed in a different AZ to support
automatic failover.
• Automatic Failover Enabled: Failover between primary and replicas is automatic
with Multi-AZ, so automatic failover must be enabled on the replication group
(can be set at creation or modified later).
2. Modify the Replication Group to Enable Multi-AZ:

```text
aws elasticache modify-replication-group \
  --replication-group-id <your-replication-group-id> \
  --multi-az-enabled \
  --apply-immediately
```

• This command enables Multi-AZ with automatic failover for the specified
replication group.
• The --apply-immediately flag ensures the change happens without waiting for the
next maintenance window. Use with caution in production.

## 5.13 Ensure ElastiCache has automatic backups enabled (Manual)

Level: L1

Enable backups on a replication group (Redis/Valkey):

```text
aws elasticache modify-replication-group \
  --replication-group-id <replication-group-id> \
  --snapshot-retention-limit 7 \
  --snapshotting-cluster-id <primary-cache-cluster-id> \
  --apply-immediately
```

• replication-group-id is your replication group (e.g., my-redis-rg).
• primary-cache-cluster-id is the cache cluster ID that should be used as the daily
snapshot source (often the primary node, like my-redis-rg-001).
• snapshot-retention-limit 7 sets a 7-day retention; choose a value (1–35 days) per
your policy.
• Optionally set or adjust --preferred-maintenance-window or a specific --snapshot-
window if supported for your engine/version.
• Use --apply-immediately for immediate effect; omit it to apply in the next
maintenance window.
• You can find the cluster IDs with:

```text
aws elasticache describe-cache-clusters \
  --show-cache-node-info \
  --query "CacheClusters[*].{Id:CacheClusterId,ReplicationGroupId:ReplicationGroupId}"
```

## 6.1 Ensure Network Security is Enabled (Manual)

Level: L1

1. Create a subnet group that contains only private subnets (used when creating or
recreating a cluster):

```text
aws memorydb create-subnet-group \
  --subnet-group-name <name> \
  --description "<description>" \
  --subnet-ids <subnet-a> <subnet-b>
```

2. Create a security group for the cluster and allow port 6379 only from the
application security group:

```text
aws ec2 authorize-security-group-ingress \
  --group-id <memorydb-sg-id> \
  --protocol tcp \
  --port 6379 \
  --source-group <app-sg-id>
```

3. Remove any rule allowing the port from 0.0.0.0/0 or ::/0, then attach the
security group:

```text
aws memorydb update-cluster \
  --cluster-name <cluster-name> \
  --security-group-ids <memorydb-sg-id>
```

4. Review the network ACLs on the cluster subnets and remove rules broader than
required.

## 6.2 Ensure Data at Rest and in Transit is Encrypted (Manual)

Level: L1

Encryption at rest is always on for MemoryDB. Remediation applies to clusters created
with TLS disabled, or where policy requires a customer managed KMS key.
1. Take a snapshot of the existing cluster:

```text
aws memorydb create-snapshot \
  --cluster-name <cluster-name> \
  --snapshot-name <snapshot-name>
```

2. Create a new cluster from the snapshot with TLS enabled and the required KMS
key:

```text
aws memorydb create-cluster \
  --cluster-name <new-cluster-name> \
  --node-type <node-type> \
  --acl-name <acl-name> \
  --snapshot-name <snapshot-name> \
  --tls-enabled \
  --kms-key-id <kms-key-arn> \
  --subnet-group-name <subnet-group> \
  --security-group-ids <memorydb-sg-id>
```

3. Update clients to connect with TLS to the new endpoint, verify, and delete the old
cluster.

## 6.3 Ensure Authentication and Access Control is Enabled (Manual)

Level: L1

1. Create a user for each application with the minimum commands and key patterns
it needs:

```text
aws memorydb create-user \
  --user-name <app-user> \
  --access-string "on ~<key-prefix>:* +@read +@write -@dangerous" \
  --authentication-mode Type=iam
```

2. Create an access control list (ACL) containing only those users:

```text
aws memorydb create-acl \
  --acl-name
```

## 6.4 Ensure Audit Logging is Enabled (Manual)

Level: L1

1. Create a multi-Region CloudTrail trail (skip this step if an organization or account
trail already exists) so that MemoryDB API activity is retained beyond the 90-day
event history:

```text
aws cloudtrail create-trail \
  --name <trail-name> \
  --s3-bucket-name <log-bucket> \
  --is-multi-region-trail \
  --enable-log-file-validation
aws cloudtrail start-logging \
  --name <trail-name>
```

2. Deliver the trail to CloudWatch Logs if near-real-time alerting on MemoryDB API
activity (for example DeleteCluster, UpdateACL, UpdateCluster) is
required, and create metric filters and alarms for those events.
3. Restrict access to the log bucket and set a retention period that meets
organizational requirements.

## 6.5 Ensure Security Configurations are Reviewed Regularly (Manual)

Level: L1

1. Define a review frequency for Amazon MemoryDB security configuration (at least
quarterly, and after any significant change) and assign an owner.
2. Inventory the Amazon MemoryDB resources in every Region in use:

```text
aws memorydb describe-clusters \
  --query "Clusters[].Name"
```

3. Enable AWS Config recording and AWS Security Hub so that configuration
changes to Amazon MemoryDB resources are tracked between reviews:

```text
aws configservice start-configuration-recorder \
  --configuration-recorder-name <recorder-name>
aws securityhub enable-security-hub \
  --enable-default-standards
```

4. At each review, compare IAM policies, network exposure, encryption settings,
logging, and backup settings with the other recommendations in this section and
record any deviations.
5. Remediate each deviation using the procedure in the corresponding
recommendation, and record the review date, reviewer, and outcome.

## 6.6 Ensure Monitoring and Alerting is Enabled (Manual)

Level: L1

1. Create an SNS topic for notifications and subscribe the operations or security
team:

```text
aws sns create-topic \
  --name <topic-name>
aws sns subscribe \
  --topic-arn <topic-arn> \
  --protocol email \
  --notification-endpoint <address>
```

2. Create CloudWatch alarms for the metrics that matter to the workload
(EngineCPUUtilization, DatabaseMemoryUsagePercentage,
CurrConnections, Evictions, AuthenticationFailures). Example:

```text
aws cloudwatch put-metric-alarm \
  --alarm-name <alarm-name> \
  --namespace AWS/MemoryDB \
  --metric-name EngineCPUUtilization \
  --dimensions Name=ClusterName,Value=<cluster-name> Name=NodeName,Value=<node-name> \
  --statistic Average \
  --period 300 \
  --evaluation-periods 3 \
  --threshold <value> \
  --comparison-operator GreaterThanThreshold \
  --alarm-actions <topic-arn>
```

3. Send MemoryDB events (failover, node replacement, scaling) to the SNS topic:

```text
aws memorydb update-cluster \
  --cluster-name <cluster-name> \
  --sns-topic-arn <topic-arn> \
  --sns-topic-status active
```

## 6.7 Ensure MemoryDB has automatic backups enabled (Manual)

Level: L1

Enable automatic snapshots on a specific cluster

```text
aws memorydb update-cluster \
  --cluster-name <cluster-name> \
  --snapshot-retention-limit 7 \
  --snapshot-window "03:00-04:00"
```

• --snapshot-retention-limit 7 configures a 7-day retention; use a value aligned with
your policy (for example 7, 14, or 30 days).
• --snapshot-window "03:00-04:00" (optional) sets the daily snapshot window in
UTC. Choose an off-peak period to minimize performance impact.
• MemoryDB applies these changes immediately for the cluster configuration.

## 7.1 Ensure Network Architecture Planning (Manual)

Level: L1

To establish connection, the users would need to factor in their virtual private cloud
(VPC), create subnet, configure routing, and implement ACLs.

## 7.2 Ensure VPC Security is Configured (Manual)

Level: L1

The individual is required to create a subnet and configure their inbound and outbound
access. Individuals are supposed to configure and route, ensuring the traffic is flowing
smoothly without any interference. This control is important because it only allows
authorized users to access their resources as they prefer.

## 7.3 Ensure Encryption at Rest is Enabled (Manual)

Level: L1

Encryption cannot be enabled on an existing unencrypted DocumentDB cluster. The
cluster must be restored from a snapshot with encryption enabled.
1. Create a snapshot of the unencrypted cluster:

```text
aws docdb create-db-cluster-snapshot \
  --db-cluster-identifier <cluster-name> \
  --db-cluster-snapshot-identifier <snapshot-name>
```

2. Restore the snapshot to a new cluster, specifying the KMS key to encrypt it with:

```text
aws docdb restore-db-cluster-from-snapshot \
  --db-cluster-identifier <new-cluster-name> \
  --snapshot-identifier <snapshot-name> \
  --engine docdb \
  --kms-key-id <kms-key-id>
```

3. Add instances to the new cluster:

```text
aws docdb create-db-instance \
  --db-instance-identifier <instance-id> \
  --db-instance-class <instance-class> \
  --engine docdb \
  --db-cluster-identifier <new-cluster-name>
```

4. Point applications at the new endpoint, verify that StorageEncrypted is true,
and delete the unencrypted cluster.

## 7.4 Ensure Encryption in Transit is Enabled (Manual)

Level: L1

1. If the cluster uses the default cluster parameter group, create a custom one
(default groups cannot be edited) and attach it to the cluster.
2. Set the tls parameter to enabled (or to a value that enforces a minimum TLS
version, such as tls1.2+):

```text
aws docdb modify-db-cluster-parameter-group \
  --db-cluster-parameter-group-name <parameter-group> \
  --parameters "ParameterName=tls,ParameterValue=enabled,ApplyMethod=pending-reboot"
```

3. Reboot each instance in the cluster for the change to take effect:

```text
aws docdb reboot-db-instance \
  --db-instance-identifier <instance-id>
```

4. Distribute the Amazon CA bundle (global-bundle.pem) to clients and connect
with tls=true and the CA file specified.

## 7.5 Ensure to Implement Access Control and Authentication (Manual)

Level: L1

1. Restrict the DocumentDB management API with least-privilege IAM policies
scoped to specific cluster ARNs.
2. Store the primary user password in AWS Secrets Manager so that it is rotated
automatically:

```text
aws docdb modify-db-cluster \
  --db-cluster-identifier <cluster-name> \
  --manage-master-user-password \
  --apply-immediately
```

3. Connect as the primary user and create a separate database user for each
application and administrator, using built-in or custom roles that grant only what
is required:

```text
db.createUser({
  user: "<app-user>",
  pwd: "<password>",
  roles: [
    { role: "readWrite", db: "<database>" }
  ]
})
```

4. Do not use the primary user for application connections, and remove users that
are unused or shared (db.dropUser).

## 7.6 Ensure Audit Logging is Enabled (Manual)

Level: L1

1. In a custom cluster parameter group, set audit_logs to the event classes
required (enabled or ddl for DDL and authentication events; all to include
DML):

```text
aws docdb modify-db-cluster-parameter-group \
  --db-cluster-parameter-group-name <parameter-group> \
  --parameters "ParameterName=audit_logs,ParameterValue=enabled,ApplyMethod=immediate"
```

2. Enable export of the audit log to CloudWatch Logs:

```text
aws docdb modify-db-cluster \
  --db-cluster-identifier <cluster-name> \
  --cloudwatch-logs-export-configuration '{"EnableLogTypes":["audit"]}' \
  --apply-immediately
```

3. Set a retention period on the log group /aws/docdb/\<cluster-name\>/audit
and restrict who can read and delete it.

## 7.7 Ensure Regular Updates and Patches (Manual)

Level: L1

1. Set a maintenance window that suits the workload:

```text
aws docdb modify-db-cluster \
  --db-cluster-identifier <cluster-name> \
  --preferred-maintenance-window sun:04:00-sun:04:30 \
  --apply-immediately
```

2. List pending engine and operating system maintenance:

```text
aws docdb describe-pending-maintenance-actions
```

3. Apply required maintenance immediately or in the next window:

```text
aws docdb apply-pending-maintenance-action \
  --resource-identifier <cluster-arn> \
  --apply-action system-update \
  --opt-in-type next-maintenance
```

4. Plan and test upgrades away from engine versions that are approaching end of
life.

## 7.8 Ensure to Implement Monitoring and Alerting (Manual)

Level: L1

1. Create an SNS topic for notifications and subscribe the operations or security
team:

```text
aws sns create-topic \
  --name <topic-name>
aws sns subscribe \
  --topic-arn <topic-arn> \
  --protocol email \
  --notification-endpoint <address>
```

2. Create CloudWatch alarms for the metrics that matter to the workload
(CPUUtilization, DatabaseConnections, FreeableMemory,
DBClusterReplicaLagMaximum, VolumeBytesUsed). Example:

```text
aws cloudwatch put-metric-alarm \
  --alarm-name <alarm-name> \
  --namespace AWS/DocDB \
  --metric-name CPUUtilization \
  --dimensions Name=DBClusterIdentifier,Value=<cluster-name> \
  --statistic Average \
  --period 300 \
  --evaluation-periods 3 \
  --threshold <value> \
  --comparison-operator GreaterThanThreshold \
  --alarm-actions <topic-arn>
```

3. Subscribe to DocumentDB events for failures, failovers, and configuration
changes:

```text
aws docdb create-event-subscription \
  --subscription-name <name> \
  --sns-topic-arn <topic-arn> \
  --source-type db-cluster \
  --event-categories failure failover maintenance
```

## 7.9 Ensure to Implement Backup and Disaster Recovery (Manual)

Level: L1

1. Set the backup retention period to the value required by policy (7 days or more):

```text
aws docdb modify-db-cluster \
  --db-cluster-identifier <cluster-name> \
  --backup-retention-period 7 \
  --apply-immediately
```

2. Add replica instances in other Availability Zones so that the cluster can fail over:

```text
aws docdb create-db-instance \
  --db-instance-identifier <replica-id> \
  --db-instance-class <instance-class> \
  --engine docdb \
  --db-cluster-identifier <cluster-name> \
  --availability-zone <az>
```

3. Where recovery from a Regional outage is required, add the cluster to a global
cluster or copy snapshots to another Region.
4. Document the recovery procedure and test a restore on a defined schedule.

## 7.10 Ensure to Configure Backup Window (Manual)

Level: L1

1. Sign in to the AWS Management Console, open the Amazon DocumentDB
console, choose Clusters, select the cluster, and choose Actions, Modify.
2. Under Backup, set Backup window to a start time and duration in a period of
low activity that does not overlap the maintenance window.
3. Choose Continue, select Apply immediately, and choose Modify cluster.
AWS CLI:

```text
aws docdb modify-db-cluster \
  --db-cluster-identifier <cluster-name> \
  --preferred-backup-window 02:00-02:30 \
  --apply-immediately
```

## 7.11 Ensure to Conduct Security Assessments (Manual)

Level: L1

1. Define a review frequency for Amazon DocumentDB security configuration (at
least quarterly, and after any significant change) and assign an owner.
2. Inventory the Amazon DocumentDB resources in every Region in use:

```text
aws docdb describe-db-clusters \
  --filters Name=engine,Values=docdb \
  --query "DBClusters[].DBClusterIdentifier"
```

3. Enable continuous evaluation with AWS Config managed rules (docdb-
cluster-encrypted, docdb-cluster-audit-logging-enabled, docdb-
cluster-backup-retention-check, docdb-cluster-deletion-
protection-enabled) and enable AWS Security Hub so that findings are
raised between reviews:

```text
aws configservice put-config-rule \
  --config-rule file://<rule-definition>.json
aws securityhub enable-security-hub \
  --enable-default-standards
```

4. At each review, compare IAM policies, network exposure, encryption settings,
logging, and backup settings with the other recommendations in this section and
record any deviations.
5. Remediate each deviation using the procedure in the corresponding
recommendation, and record the review date, reviewer, and outcome.
6. Include the cluster in periodic vulnerability assessment and penetration testing of
the application stack, following the AWS penetration testing policy, and track
findings to closure.

## 7.12 Ensure DocumentDB has delete protection enabled (Manual)

Level: L1

Enable deletion protection on a specific cluster:

```text
aws docdb modify-db-cluster \
  --db-cluster-identifier <cluster-identifier> \
  --deletion-protection \
  --apply-immediately
```

• Replace with your DocDB cluster ID.
• This change is applied immediately without downtime.
• Once enabled, the cluster cannot be deleted without first disabling deletion
protection.

## 8.1 Ensure Keyspace Security is Configured (Manual)

Level: L1

1. Identify each person and workload that needs access to Amazon Keyspaces and
the minimum set of actions each requires.
2. Create a customer managed policy that lists only those actions and scopes them
to specific resource ARNs (for example
arn:aws:cassandra:\<region\>:\<account-
id\>:/keyspace/\<keyspace\>/table/\<table\>), then attach it to a role:

```text
aws iam create-policy \
  --policy-name <policy-name> \
  --policy-document file://<policy>.json
aws iam attach-role-policy \
  --role-name <role-name> \
  --policy-arn <policy-arn>
```

3. Detach broad policies (for example AmazonKeyspacesFullAccess) from
principals that do not need them:

```text
aws iam detach-role-policy \
  --role-name <role-name> \
  --policy-arn <broad-policy-arn>
```

4. Validate the result with IAM Access Analyzer or the IAM policy simulator before
removing the old permissions from production principals.
5. Configure clients to authenticate with the SigV4 authentication plugin and an IAM
role, so that temporary credentials are used.
6. List service-specific credentials for Keyspaces and delete those that are unused
or no longer needed:

```text
aws iam list-service-specific-credentials \
  --user-name <user> \
  --service-name cassandra.amazonaws.com
aws iam delete-service-specific-credential \
  --user-name <user> \
  --service-specific-credential-id <credential-id>
```

## 8.2 Ensure Network Security is Enabled (Manual)

Level: L1

1. Create an interface VPC endpoint for Amazon Keyspaces in the subnets that
host the clients, with a security group that allows port 9142 only from those
clients:

```text
aws ec2 create-vpc-endpoint \
  --vpc-id <vpc-id> \
  --vpc-endpoint-type Interface \
  --service-name com.amazonaws.<region>.cassandra \
  --subnet-ids <subnet-a> <subnet-b> \
  --security-group-ids <endpoint-sg-id>
```

2. Attach an endpoint policy that allows only the required keyspaces, tables, and
actions.
3. Where access must be limited to the VPC, add a Deny statement to the IAM
policies of Keyspaces principals with the condition StringNotEquals
aws:sourceVpce = \<endpoint-id\>.
4. Verify from a client in the VPC that connections resolve to the endpoint and
succeed.

## 8.3 Ensure Data at Rest and in Transit is Encrypted (Manual)

Level: L1

Encryption at rest and TLS in transit are always on for Amazon Keyspaces.
Remediation applies where policy requires a customer managed KMS key, or where
clients are not validating the server certificate.
1. Change the table to a customer managed key:

```text
aws keyspaces update-table \
  --keyspace-name <keyspace> \
  --table-name <table> \
  --encryption-specification type=CUSTOMER_MANAGED_KMS_KEY,kmsKeyIdentifier=<kms-key-arn>
```

2. Confirm the change with aws keyspaces get-table and check
encryptionSpecification.
3. Configure each client to connect on port 9142 with TLS enabled and the Amazon
root certificates in its trust store, with hostname verification on.

## 8.4 Ensure Amazon Keyspaces tables have Point-in-Time Recovery (PITR) enabled (Manual)

Level: L1

Enable PITR on a specific table:

```text
aws keyspaces update-table \
  --keyspace-name <keyspace-name> \
  --table-name <table-name> \
  --point-in-time-recovery status=ENABLED
```

• This command enables PITR on the specified table in the keyspace.
• The change takes effect immediately with no performance impact.

## 9.1 Ensure Network Security is Enabled (Manual)

Level: L1

1. Create a DB subnet group that contains only private subnets (used when creating
a cluster):

```text
aws neptune create-db-subnet-group \
  --db-subnet-group-name <name> \
  --db-subnet-group-description "<description>" \
  --subnet-ids <subnet-a> <subnet-b>
```

2. Create a security group for the cluster and allow port 8182 only from the
application security group:

```text
aws ec2 authorize-security-group-ingress \
  --group-id <neptune-sg-id> \
  --protocol tcp \
  --port 8182 \
  --source-group <app-sg-id>
```

3. Remove any rule allowing the port from 0.0.0.0/0 or ::/0, then attach the
security group to the cluster in

## 9.2 Ensure Data at Rest is Encrypted (Manual)

Level: L1

Encryption cannot be enabled on an existing unencrypted Neptune cluster. The cluster
must be restored from a snapshot with a KMS key specified.
1. Create a snapshot of the unencrypted cluster:

```text
aws neptune create-db-cluster-snapshot \
  --db-cluster-identifier <cluster-name> \
  --db-cluster-snapshot-identifier <snapshot-name>
```

2. Restore the snapshot to a new cluster, specifying the KMS key to encrypt it with:

```text
aws neptune restore-db-cluster-from-snapshot \
  --db-cluster-identifier <new-cluster-name> \
  --snapshot-identifier
```

## 9.3 Ensure Data in Transit is Encrypted (Manual)

Level: L1

1. If the cluster uses the default cluster parameter group, create a custom one and
attach it to the cluster.
2. Set neptune_enforce_ssl to 1:

```text
aws neptune modify-db-cluster-parameter-group \
  --db-cluster-parameter-group-name <parameter-group> \
  --parameters "ParameterName=neptune_enforce_ssl,ParameterValue=1,ApplyMethod=pending-reboot"
```

3. Reboot the instances in the cluster for the change to take effect:

```text
aws neptune reboot-db-instance \
  --db-instance-identifier <instance-id>
```

4. Configure every client to connect with HTTPS or WSS and to validate the server
certificate against the Amazon CA bundle.

## 9.4 Ensure Authentication and Access Control is Enabled (Manual)

Level: L1

1. Enable IAM database authentication on the cluster:

```text
aws neptune modify-db-cluster \
  --db-cluster-identifier <cluster-name> \
  --enable-iam-database-authentication \
  --apply-immediately
```

2. Create IAM policies that grant only the data-access actions each principal needs
(for example neptune-db:ReadDataViaQuery, neptune-
db:WriteDataViaQuery) on arn:aws:neptune-
db:\<region\>:\<account-id\>:\<cluster-resource-id\>/*, and attach
them to roles.
3. Update clients to sign every request with Signature Version 4 using temporary
role credentials.
4. Restrict the Neptune management API (rds: actions) with separate least-
privilege policies scoped to specific cluster ARNs.
5. Verify that an unsigned request to the cluster endpoint is rejected.

## 9.5 Ensure Audit Logging is Enabled (Manual)

Level: L1

1. In a custom cluster parameter group, set neptune_enable_audit_log to 1:

```text
aws neptune modify-db-cluster-parameter-group \
  --db-cluster-parameter-group-name <parameter-group> \
  --parameters "ParameterName=neptune_enable_audit_log,ParameterValue=1,ApplyMethod=pending-reboot"
```

2. Enable export of the audit log to CloudWatch Logs:

```text
aws neptune modify-db-cluster \
  --db-cluster-identifier <cluster-name> \
  --cloudwatch-logs-export-configuration '{"EnableLogTypes":["audit"]}' \
  --apply-immediately
```

3. Reboot the cluster instances if the parameter status shows pending-reboot.
4. Set a retention period on the log group /aws/neptune/\<cluster-
name\>/audit and restrict who can read and delete it.

## 9.6 Ensure Security Configurations are Reviewed Regularly (Manual)

Level: L1

1. Define a review frequency for Amazon Neptune security configuration (at least
quarterly, and after any significant change) and assign an owner.
2. Inventory the Amazon Neptune resources in every Region in use:

```text
aws neptune describe-db-clusters \
  --filters Name=engine,Values=neptune \
  --query "DBClusters[].DBClusterIdentifier"
```

3. Enable continuous evaluation with AWS Config managed rules (neptune-
cluster-encrypted, neptune-cluster-iam-database-
authentication, neptune-cluster-cloudwatch-log-export-
enabled, neptune-cluster-backup-retention-check, neptune-
cluster-deletion-protection-enabled, neptune-cluster-multi-
az-enabled) and enable AWS Security Hub so that findings are raised between
reviews:

```text
aws configservice put-config-rule \
  --config-rule file://<rule-definition>.json
aws securityhub enable-security-hub \
  --enable-default-standards
```

4. At each review, compare IAM policies, network exposure, encryption settings,
logging, and backup settings with the other recommendations in this section and
record any deviations.
5. Remediate each deviation using the procedure in the corresponding
recommendation, and record the review date, reviewer, and outcome.

## 9.7 Ensure Monitoring and Alerting is Enabled (Manual)

Level: L1

1. Create an SNS topic for notifications and subscribe the operations or security
team:

```text
aws sns create-topic \
  --name <topic-name>
aws sns subscribe \
  --topic-arn <topic-arn> \
  --protocol email \
  --notification-endpoint <address>
```

2. Create CloudWatch alarms for the metrics that matter to the workload
(CPUUtilization, FreeableMemory,
MainRequestQueuePendingRequests, Http4xx, Http5xx,
ClusterReplicaLag). Example:

```text
aws cloudwatch put-metric-alarm \
  --alarm-name <alarm-name> \
  --namespace AWS/Neptune \
  --metric-name CPUUtilization \
  --dimensions Name=DBClusterIdentifier,Value=<cluster-name> \
  --statistic Average \
  --period 300 \
  --evaluation-periods 3 \
  --threshold <value> \
  --comparison-operator GreaterThanThreshold \
  --alarm-actions <topic-arn>
```

3. Subscribe to Neptune events for failures, failovers, and configuration changes:

```text
aws neptune create-event-subscription \
  --subscription-name <name> \
  --sns-topic-arn <topic-arn> \
  --source-type db-cluster \
  --event-categories failure failover maintenance
```

## 9.8 Ensure Neptune Database is not Publicly accessible (Manual)

Level: L1

1. Disable public accessibility on a specific Neptune instance:

```text
aws neptune modify-db-instance \
  --db-instance-identifier <instance-identifier> \
  --no-publicly-accessible \
  --apply-immediately
```

• --no-publicly-accessible disables public accessibility for the instance.
• --apply-immediately applies the change without waiting for the next maintenance
window.
2. Verify that public accessibility has been disabled

```text
aws neptune describe-db-instances \
  --db-instance-identifier <instance-identifier> \
  --query "DBInstances[0].{DBInstanceIdentifier:DBInstanceIdentifier,PubliclyAccessible:PubliclyAccessible}"
```

• Confirm PubliclyAccessible is now false.

## 9.9 Ensure Neptune Database has automatic backups enabled (Manual)

Level: L1

Enable automated backups on a specific Neptune cluster:

```text
aws neptune modify-db-cluster \
  --db-cluster-identifier <cluster-identifier> \
  --backup-retention-period 7 \
  --preferred-backup-window "03:00-04:00" \
  --apply-immediately
```

• --backup-retention-period 7 sets a 7-day retention; use a value between 1 and 35
days aligned with your policy.
• --preferred-backup-window "03:00-04:00" (optional) sets the daily UTC backup
window during off-peak hours to minimize performance impact.
• --apply-immediately applies the change without waiting for the next maintenance
window.

## 9.10 Ensure Database has delete protection enabled (Manual)

Level: L1

Enable deletion protection on a specific Neptune cluster:

```text
aws neptune modify-db-cluster \
  --db-cluster-identifier <cluster-identifier> \
  --deletion-protection \
  --apply-immediately
```

• --deletion-protection enables the deletion protection feature.
• --apply-immediately applies the change without waiting for the next maintenance
window.

## 9.11 Ensure Neptune DB instances are deployed across multiple Availability Zones (AZs) (Manual)

Level: L2

Enable Multi-AZ on Neptune DB clusters by adding a reader replica in a different
Availability Zone.
1. Sign in to the AWS Management Console where the Aurora database cluster you
are auditing resides.
2. Navigate to the Neptune Dashboard.
• You can find this under the Database category.
3. Select the DB cluster where you want to create the reader instance.
4. Choose Actions, and then choose Add reader.
5. Configure the replica DB instance
On the Create replica DB instance page, specify the following options:
• DB instance class: Choose a DB instance class that matches or aligns with your
primary instance (e.g., db.r5.large). This defines the processing and memory
requirements for the Neptune replica.
• Availability zone: Specify a different Availability Zone than the primary DB
instance. This is critical for Multi-AZ deployment. The list shows only AZs that are
mapped by the DB subnet group for the cluster.
• Encryption: Enable or disable encryption (recommended: enable if primary has
encryption enabled).
• Read replica source: Choose the identifier of the primary instance to create the
Neptune replica for.
• DB instance identifier: Enter a unique name for the instance in your region.
Consider including the AZ in the name (e.g., neptune-replica-us-east-1b).
• Database port: Specify the port number on which the database accepts
connections (default: 8182 for Neptune).
• DB parameter group: Select the parameter group for this instance (typically the
same as the primary).
• Log exports: Choose any logs you want to publish (audit, slowquery, etc.).
• Auto Minor Version Upgrade: Choose Yes to enable automatic minor version
upgrades for the replica.
5. Choose Create read replica to create the Neptune replica instance.

## 10.1 Ensure Data Ingestion is Secure (Manual)

Level: L1

1. Create an IAM policy for producers that allows only
timestream:WriteRecords on the specific table ARNs, plus
timestream:DescribeEndpoints, and attach it to the role used by each
producer:

```text
aws iam create-policy \
  --policy-name <policy-name> \
  --policy-document file://<write-only-policy>.json
aws iam attach-role-policy \
  --role-name <producer-role> \
  --policy-arn <policy-arn>
```

2. Use IAM roles with temporary credentials for producers; remove IAM user access
keys embedded in devices or applications.
3. Create an interface VPC endpoint for the Timestream ingestion endpoint so that
writes from the VPC do

## 10.2 Ensure Data at Rest is Encrypted (Manual)

Level: L1

Encryption at rest is always on for Timestream. Remediation applies where policy
requires a customer managed KMS key.
1. Create a customer managed key (or select an existing one) with a key policy that
allows the Timestream principals to use it.
2. Update the database to use the key:

```text
aws timestream-write update-database \
  --database-name <database> \
  --kms-key-id <kms-key-id>
```

3. Confirm the change with aws timestream-write describe-database and
check KmsKeyId.

## 10.3 Ensure Encryption in Transit is Configured (Manual)

Level: L1

1. Confirm that every client uses a current AWS SDK, AWS CLI, or driver that
connects over HTTPS with TLS 1.2 or later, and remove any configuration that
disables certificate validation.
2. Create interface VPC endpoints for the ingestion and query endpoints so that
traffic from the VPC stays on the AWS network:

```text
aws ec2 create-vpc-endpoint \
  --vpc-id <vpc-id> \
  --vpc-endpoint-type Interface \
  --service-name com.amazonaws.<region>.timestream.query-<cell> \
  --subnet-ids
```

## 10.4 Ensure Access Control and Authentication is Enabled (Manual)

Level: L1

1. Identify each person and workload that needs access to Amazon Timestream
and the minimum set of actions each requires.
2. Create a customer managed policy that lists only those actions and scopes them
to specific resource ARNs (for example
arn:aws:timestream:\<region\>:\<account-
id\>:database/\<database\>/table/\<table\>), then attach it to a role:

```text
aws iam create-policy \
  --policy-name <policy-name> \
  --policy-document file://<policy>.json
aws iam attach-role-policy \
  --role-name <role-name> \
  --policy-arn <policy-arn>
```

3. Detach broad policies (for example AmazonTimestreamFullAccess) from
principals that do not need them:

```text
aws iam detach-role-policy \
  --role-name <role-name> \
  --policy-arn <broad-policy-arn>
```

4. Validate the result with IAM Access Analyzer or the IAM policy simulator before
removing the old permissions from production principals.
5. Use IAM roles with temporary credentials for applications rather than IAM user
access keys.

## 10.5 Ensure Fine-Grained Access Control is Enabled (Manual)

Level: L1

1. Group data into databases and tables along the boundaries that access must
follow (for example by tenant or sensitivity), because Timestream IAM policies
are scoped to database and table ARNs.
2. Create separate policies for readers (timestream:Select,
timestream:DescribeTable, timestream:ListMeasures) and writers
(timestream:WriteRecords), each limited to the specific table ARNs:

```text
aws iam create-policy \
  --policy-name <reader-policy> \
  --policy-document file://<table-read-policy>.json
aws iam attach-role-policy \
  --role-name <reader-role> \
  --policy-arn <policy-arn>
```

3. Where a consumer may see only a subset of rows or columns, publish that
subset to a separate table with a scheduled query and grant access to the
derived table only.
4. Remove policies that grant timestream:* or use a wildcard resource.

## 10.6 Ensure Audit Logging is Enabled (Manual)

Level: L1

1. Create a multi-Region CloudTrail trail (skip this step if an organization or account
trail already exists) so that Timestream API activity is retained beyond the 90-day
event history:

```text
aws cloudtrail create-trail \
  --name <trail-name> \
  --s3-bucket-name <log-bucket> \
  --is-multi-region-trail \
  --enable-log-file-validation
aws cloudtrail start-logging \
  --name <trail-name>
```

2. Where query and write activity must be recorded, add Timestream data events to
the trail with advanced event selectors (resources.type
AWS::Timestream::Database and AWS::Timestream::Table).
3. Restrict access to the log bucket, set a retention period, and review the logs or
alert on sensitive actions such as DeleteTable, DeleteDatabase, and
UpdateDatabase.

## 10.7 Ensure Regular Updates and Patches are Installed (Manual)

Level: L1

1. Inventory the AWS SDKs, JDBC and ODBC drivers, and client libraries that
connect to Timestream, and update them to current supported versions on a
defined schedule.
2. Subscribe to AWS security bulletins and monitor AWS Health for notifications that
affect Timestream.
3. Track AWS announcements on service availability and plan migrations before
any announced end-of-support date.

## 10.8 Ensure Monitoring and Alerting is Enabled (Manual)

Level: L1

1. Create an SNS topic for notifications and subscribe the operations or security
team:

```text
aws sns create-topic \
  --name <topic-name>
aws sns subscribe \
  --topic-arn <topic-arn> \
  --protocol email \
  --notification-endpoint <address>
```

2. Create CloudWatch alarms for the metrics that matter to the workload
(SystemErrors, UserErrors, SuccessfulRequestLatency, and rejected-
record counts reported by producers). Example:

```text
aws cloudwatch put-metric-alarm \
  --alarm-name <alarm-name> \
  --namespace AWS/Timestream \
  --metric-name SystemErrors \
  --dimensions Name=Operation,Value=<operation> \
  --statistic Sum \
  --period 300 \
  --evaluation-periods 3 \
  --threshold <value> \
  --comparison-operator GreaterThanThreshold \
  --alarm-actions <topic-arn>
```

## 10.9 Ensure to Review and Update the Security Configuration (Manual)

Level: L1

1. Define a review frequency for Amazon Timestream security configuration (at
least quarterly, and after any significant change) and assign an owner.
2. Inventory the Amazon Timestream resources in every Region in use:

```text
aws timestream-write list-databases \
  --query "Databases[].DatabaseName"
```

3. Enable AWS Config recording and AWS Security Hub so that configuration
changes to Amazon Timestream resources are tracked between reviews:

```text
aws configservice start-configuration-recorder \
  --configuration-recorder-name <recorder-name>
aws securityhub enable-security-hub \
  --enable-default-standards
```

4. At each review, compare IAM policies, network exposure, encryption settings,
logging, and backup settings with the other recommendations in this section and
record any deviations.
5. Remediate each deviation using the procedure in the corresponding
recommendation, and record the review date, reviewer, and outcome.

## 10.10 Ensure Database has automated Backups enabled (Manual)

Level: L1

1. Create Backup Plan for on-demand snapshots:

```text
aws backup create-backup-plan --backup-plan '{
  "BackupPlanName": "<BackupPlanName>",
  "Rules": [
    {
      "RuleName": "Scheduled-OnDemand-Snapshots",
      "TargetBackupVaultName": "Default",
      "ScheduleExpression": "cron(0 3 ? * SUN *)",
      "StartWindowMinutes": 120,
      "CompletionWindowMinutes": 360,
      "Lifecycle": { "DeleteAfterDays": 90 },
      "RecoveryPointTags": { "BackupType": "OnDemand" }
    }
  ]
}'
```

• Replace "BackupPlanName" with your backup plan name
• Replace "Default" with your actual backup vault name if different
• Update the "ScheduleExpression", "StartWindowMinutes" based on your unique
backup schedule.
• Replace "35" with your retention time for PITR if shorter
• Replace "90" with your retention time for Snapshots if different
This command outputs the BackupPlanId necessary for the next step.
2. Assign Timestream Database to the Backup Plan
Replace \<BackupPlanId\> with the ID from Step 1 and \<TableArn\> with your
Timestream table ARN.

```text
aws backup create-backup-selection
--backup-plan-id <BackupPlanId>
 --backup-selection '{ "SelectionName": "timestream-tables", "IamRoleArn":
```

"arn:aws:iam::\<account-id\>:role/AWSBackupServiceRolePolicyForBackup",
"Resources": ["\<TableArn\>"] }'
• Make sure the IAM role has the necessary AWS Backup permissions.
• These commands create a centralized backup plan with scheduled snapshot
backups, then assign your Timestream database as a resource for backup.

## 11.1 Ensure to Implement Identity and Access Management (IAM) (Manual)

Level: L1

1. Set the ledger to the STANDARD permissions mode so that IAM policies are
enforced for tables and PartiQL commands:

```text
aws qldb update-ledger-permissions-mode \
  --name <ledger-name> \
  --permissions-mode STANDARD
```

2. Identify each person and workload that needs access to Amazon QLDB and the
minimum set of actions each requires.
3. Create a customer managed policy that lists only those actions and scopes them
to specific resource ARNs (for example
arn:aws:qldb:\<region\>:\<account-id\>:ledger/\<ledger-name\>), then
attach it to a role:

```text
aws iam create-policy \
  --policy-name <policy-name> \
  --policy-document file://<policy>.json
aws iam attach-role-policy \
  --role-name <role-name> \
  --policy-arn <policy-arn>
```

4. Detach broad policies (for example AmazonQLDBFullAccess) from principals
that do not need them:

```text
aws iam detach-role-policy \
  --role-name <role-name> \
  --policy-arn <broad-policy-arn>
```

5. Validate the result with IAM Access Analyzer or the IAM policy simulator before
removing the old permissions from production principals.

## 11.2 Ensure Network Access is Secure (Manual)

Level: L1

1. Create an interface VPC endpoint for the QLDB session API in the subnets that
host the clients:

```text
aws ec2 create-vpc-endpoint \
  --vpc-id <vpc-id> \
  --vpc-endpoint-type Interface \
  --service-name com.amazonaws.<region>.qldb.session \
  --subnet-ids <subnet-a> <subnet-b> \
  --security-group-ids <endpoint-sg-id>
```

2. Attach an endpoint policy limited to the required ledgers, and restrict the endpoint
security group to port 443 from the client security group.
3. Where access must be limited to the VPC, add a Deny statement with the
condition StringNotEquals aws:sourceVpce = \<endpoint-id\> to the IAM
policies of QLDB principals.

## 11.3 Ensure Data at Rest is Encrypted (Manual)

Level: L1

Encryption at rest is always on for QLDB. Remediation applies where policy requires a
customer managed KMS key.
1. Update the ledger to use a customer managed key:

```text
aws qldb update-ledger \
  --name <ledger-name> \
  --kms-key <kms-key-arn>
```

2. Confirm the change with aws qldb describe-ledger and check
EncryptionDescription.

## 11.4 Ensure Data in Transit is Encrypted (Manual)

Level: L1

1. Confirm that every client uses a current QLDB driver or AWS SDK, which
connect over HTTPS with TLS, and remove any configuration that disables
certificate validation.
2. Add a Deny statement with the condition Bool aws:SecureTransport = false to the
IAM policies of QLDB principals as a guardrail.

## 11.5 Ensure to Implement Access Control and Authentication (Manual)

Level: L1

1. Confirm the ledger is in the STANDARD permissions mode (see 11.1).
2. Create IAM policies that allow only the PartiQL actions each principal needs (for
example qldb:PartiQLSelect, qldb:PartiQLInsert) on specific table
ARNs, together with qldb:SendCommand on the ledger, and attach them to
roles.
3. Use IAM roles with temporary credentials for applications rather than IAM user
access keys.
4. Remove policies that grant qldb:* or use a wildcard resource.

## 11.6 Ensure Monitoring and Logging is Enabled (Manual)

Level: L1

1. Create a multi-Region CloudTrail trail (skip this step if an organization or account
trail already exists) so that QLDB API activity is retained beyond the 90-day event
history:

```text
aws cloudtrail create-trail \
  --name <trail-name> \
  --s3-bucket-name <log-bucket> \
  --is-multi-region-trail \
  --enable-log-file-validation
aws cloudtrail start-logging \
  --name <trail-name>
```

2. Create an SNS topic for notifications and subscribe the operations or security
team:

```text
aws sns create-topic \
  --name <topic-name>
aws sns subscribe \
  --topic-arn <topic-arn> \
  --protocol email \
  --notification-endpoint <address>
```

3. Create CloudWatch alarms for the metrics that matter to the workload
(OccConflictExceptions, Session4xxExceptions,
Session5xxExceptions, JournalStorage). Example:

```text
aws cloudwatch put-metric-alarm \
  --alarm-name <alarm-name> \
  --namespace AWS/QLDB \
  --metric-name OccConflictExceptions \
  --dimensions Name=LedgerName,Value=<ledger-name> \
  --statistic Sum \
  --period 300 \
  --evaluation-periods 3 \
  --threshold <value> \
  --comparison-operator GreaterThanThreshold \
  --alarm-actions <topic-arn>
```

## 11.7 Ensure to Enable Backup and Recovery (Manual)

Level: L1

QLDB has no native backup and restore feature. Journal data is protected by exporting
it or streaming it out of the ledger.
1. Export journal blocks to an S3 bucket on a schedule:

```text
aws qldb export-journal-to-s3 \
  --name <ledger-name> \
  --inclusive-start-time <start> \
  --exclusive-end-time <end> \
  --role-arn <export-role-arn> \
  --s3-export-configuration file://<s3-export-config>.json
```

2. For continuous protection, create a QLDB stream to Amazon Kinesis Data
Streams and
