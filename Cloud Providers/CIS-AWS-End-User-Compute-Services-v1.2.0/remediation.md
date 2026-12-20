# Remediation steps - CIS AWS End User Compute Services Benchmark v1.2.0

Text between `<` and `>` is a placeholder to replace with your own value.

## 2.1 Ensure Administration of WorkSpaces is defined using IAM (Manual)

Level: L1

If the IAM Principal for WorkSpaces Administration exists but does not have the policy
attached.
From the Console:
1. Login to the IAM console at https://console.aws.amazon.com/iam/.
2. In the left pane click on either User Groups, Users, or Roles
3. Click the proper IAM Principal.
4. Click on the Permissions tab
5. Click on Attach Policy.
6. Select the AmazonWorkSpacesAdmin Policy or attach the desired Managed
Policy.
7. Click Attach Policy
From the Console
1. Login to the IAM console at https://console.aws.amazon.com/iam/.
2. In the left pane click on Groups
3. Select the Group.
4. Click on the Permissions tab
5. Click on Attach Policy.
6. Select the AmazonWorkSpacesAdmin Policy
7. Click Attach Policy
From the Command Line:
1. Attach the AmazonWorkSpacesAdmin policy by running the aws iam attach-
role-policy command

```text
aws iam attach-role-policy --policy-arn arn:aws:iam::aws:policy/AmazonWorkSpacesAdmin --role-name <WorkSpaces_Admin_Role>
```

## 2.2 Ensure MFA is enabled for WorkSpaces users (Manual)

Level: L2

Perform the steps below to enable multi-factor authentication for WorkSpaces
From the console:
For AWS Managed Microsoft AD based Workspaces Environments:
1. Identify the IP address of your RADIUS MFA server and your AWS Managed
Microsoft AD directory.
2. In the AWS Directory Service console navigation pane, select Directories.
3. Choose the directory ID link for your AWS Managed Microsoft AD directory.
4. On the Directories page, scroll to the Multi-factor authentication section.
5. In the Multi-factor authentication section, click Actions, and then click Enable.
6. On the Enable multi-factor authentication (MFA) page, provide the
following values:
• Display label - Provide a label name.
• RADIUS server DNS name or IP addresses
Note - AWS Directory Service does not support RADIUS Challenge/Response
authentication.
• Port - default 1812
• Shared secret code
• Confirm shared secret code
• Protocol - MS-CHAPv2
• Server timeout (in seconds) - 20
• Max RADIUS request retries - 3
*** Multi-factor authentication is available when the RADIUS Status changes to
Enabled.
7. Click Enable.
For AD Connector based Workspaces Environments:
1. Identify the IP address and port of your RADIUS MFA server and, your AWS
Managed Microsoft AD Connector Identifier.
2. In the AWS Workspaces console navigation pane, select Directories.
3. Choose the directory ID link for your AWS Managed Microsoft AD
directory connector.
4. On the Directories page, scroll to the Multi-factor authentication section
and select Edit.
5. In the Multi-factor authentication section, select Enable Multi-factor
authentication.
6. On the Multi-Factor Authentication section, provide the following values:
• RADIUS server DNS name (s) or IP address (s)
• Port - default 1812
• Shared secret code
• Confirm shared secret code
• Protocol - MS-CHAPv2
• Server timeout (in seconds) - 20
• Max RADIUS request retries - 3
*** Multi-factor authentication is available when the RADIUS Status changes to
Enabled.
7. Click Save

## 2.3 Ensure WorkSpace volumes are encrypted. (Automated)

Level: L1

Perform the following steps to encrypt WorkSpace volumes
From the Console:
1. Login to the WorkSpaces console at
https://console.aws.amazon.com/workspaces/
2. Click Launch WorkSpaces and complete the first three steps.
3. For the WorkSpaces Configuration step, do the following:

```text
   - Select the volumes to encrypt: Root Volume, User Volume, or both volumes.
   - For Encryption Key, select an AWS KMS CMK. The CMK that you select must be symmetric.
```

4. Click Next Step.
5. Click Launch WorkSpaces.
NOTE:
To encrypt existing AWS WorkSpaces data you must re-create the necessary
WorkSpaces instances with the volumes encryption feature enabled as outlined above.
From the Command line:
1. Run the create-workspaces command

```text
aws workspaces create-workspaces --workspaces DirectoryId=`your_directoryID`, UserName=`user_for_workspace`, BundleId=`bundle_to_build`, VolumeEncryptionKey=`AWS_KMS_customer_master_key_(CMK)`, UserVolumeEncryptionEnabled=`true`, RootVolumeEncryptionEnabled='true', WorkspaceProperties={RunningMode=`AUTO_STOP`, RunningModeAutoStopTimeoutInMinutes=`10`, RootVolumeSizeGib=`root_GB`, UserVolumeSizeGib=`user_GB`, ComputeTypeName=`STANDARD`}
```

2. You will receive output highlighting:

```text
- FailedRequests - Will contain information about the WorkSpaces that could not be created, and the command failed
- PendingRequests - Will contain information about the WorkSpaces that were created and the command was successful.
```

## 2.4 Ensure WorkSpaces are deployed in their own virtual private cloud (VPC) (Manual)

Level: L1

Perform the following steps to create a VPC for Workspaces
From the Console:
Allocate an Elastic IP Address
1. Login in to the VPC console at https://console.aws.amazon.com/vpc/
2. In the left pane, click Elastic IPs.
3. Click Allocate new address.
4. On the Allocate new address page, for iPv4 address pool, click Amazon pool or
Owned by me
5. Click Allocate.
6. Make a note of the Elastic IP address, click Close.
Create a VPC with one public subnet and two private subnets as follows.
1. Login in to the VPC console at https://console.aws.amazon.com/vpc/
2. In the left pane, click VPC Dashboard in the upper-left corner.
3. Click Launch VPC Wizard.
4. Click VPC with Public and Private Subnets
5. Click Select.
6. Configure the VPC as follows:

```text
- For IPv4 CIDR block, enter the CIDR block from the private (non-publicly routable) IP address ranges. - example 10.0.0.0/16.
- For IPv6 CIDR Block, keep `No IPv6 CIDR Block`.
- For VPC name, enter a `name for the VPC` (example: WorkspacesVPC)
- Public subnet's IPv4 CIDR - enter a CIDR block from the private (non-publicly routable) IP address range - ie. 10.0.0.0/24.
- For Availability Zone, keep `No Preference`.
- For Public subnet name, enter a `name for the subnet` (example: WorkSpaces Public Subnet).
- For Private subnet's IPv4 CIDR, enter the CIDR block for the subnet.
- `Availability Zone` - Accept the default value - No Preference
- For Private subnet name, enter a `name for the subnet` (example: WorkSpaces Private Subnet 1).
- For Elastic IP Allocation ID, enter the Elastic IP address that you created.
- For Service endpoints, `do nothing`.
- For Enable DNS hostnames, keep `Yes`.
- For Hardware tenancy, keep `Default`.
```

7. Click Create VPC. Note that it takes several minutes to set up your VPC. After
the VPC is created.
8. Click OK.
Create a Second Private Subnet
1. In the left pane, click Subnets.
2. Click Create Subnet.

```text
- For Name tag, enter a `name for the private subnet` (example: WorkSpaces Private Subnet 2).
- For VPC, `select the VPC` that you created.
- For Availability Zone. Make sure you select a different Availability Zone from the one used in WorkSpaces Private Subnet 1.
- For IPv4 CIDR block, enter the CIDR block for the subnet.
```

3. Click Create.
Verify and Name the Route Tables for Public
1. In the left pane, click Subnets
2. Click the public subnet that you created. (example: WorkSpaces Public Subnet)
3. On the Route Table tab, choose the ID of the route table (example: rtb-
12345678).
4. Click the route table.
5. Under Name, choose the edit icon, enter a name (example: workspaces-public-
routetable)
6. Click the check mark to save the name.
7. On the Routes tab, verify that there is one route for local traffic and another route
that sends all other traffic to the internet gateway for the VPC.
Verify and Name the Route Tables for Private
1. In the left pane, click Subnets
2. Click the private subnet 1 that you created. (example: WorkSpaces Private
Subnet 1)
3. On the Route Table tab, choose the ID of the route table (example: rtb-
12345678).
4. Click the route table.
5. Under Name, choose the edit icon, enter a name (example: workspaces-
private-routetable)
6. Click the check mark to save the name.
7. On the Routes tab, verify that there is one route for local traffic and another route
that sends all other traffic to the NAT gateway.
8. Repeat steps 1-7 under Verify and Name the Route Tables for Private'
for WorkSpaces Private Subnet 2`

## 2.5 Ensure WorkSpaces traffic is controlled and routed through a NAT Gateway. (Manual)

Level: L1

Perform the following steps to create a NAT gateway
From the Console:
1. Login to the VPC console at https://console.aws.amazon.com/vpc/
2. In the left pane, click NAT Gateways
3. Click Create NAT Gateway.
4. For NAT Gateway settings

```text
- Name - although optional use something to identify it with WorkSpaces
- Specify the subnet in which to create the NAT gateway
- Select the Elastic IP Allocation ID
```

5. Click Create a NAT Gateway.
_The NAT gateway will display in the console and after a few moments, its status will
change to Available.
If the NAT gateway goes to a status of Failed, there was an error during creation._
After you've created your NAT gateway, you must update your route tables for your
private subnets to point internet traffic to the NAT gateway.
To create a route for a NAT gateway
1. Log in to the VPC console at https://console.aws.amazon.com/vpc/.
2. In the left pane, Click Route Tables.
3. Select the route table associated with your private subnet.
4. Click Routes tab.
5. Click Edit routes
6. Click Add route
7. For Edit routes

```text
- Destination, enter 0.0.0.0/0.
- Target, select the ID of your NAT gateway.
```

8. Click Save routes

## 2.6 Ensure Web Access to Workspaces is Disabled (Automated)

Level: L1

Perform the following steps to disable Web Access.
From the Console:
1. Log in to the WorkSpaces console at
https://console.aws.amazon.com/workspaces/
2. In the left pane, click Directories.
3. Select the directory id link.
4. Scroll to the Other platforms section.
5. Uncheck Web Access.
6. Click Save

## 2.7 Ensure access is limited to trusted devices (Manual)

Level: L2

Perform the following steps to set the restriction Allow Trusted Devices
Create the Certificates
Note - It requires root certificates generated by an internal Certificate Authority (CA) and
client certificates that chain up to a root certificate.

```text
Requirements
- Certificates must be Base64-encoded certificate files in CRT, CERT, or PEM format.
- Certificates must include a Common Name.
- The maximum length of certificate chain supported is 4.
- Use a strong encryption algorithm. Minimum SHA256 with RSA, SHA256 with ECDSA. Other options SHA381 with ECDSA, or SHA512 with ECDSA.
- Make sure "key usage: Digital signature" is present on the public key.
- For macOS, if the device certificate is in the system keychain, authorize the WorkSpaces client application to access those certificates.
```

Deploy Client Certificates to the Trusted Devices

```text
- Client certificates must be installed on the trusted devices for your users.
Utilize a third party tool to install the certificates or have the certificates installed locally by an administrator.
- On Windows, the WorkSpaces client application searches for client certificates in both the user and root certificate stores.
- On macOS, the WorkSpaces client application searches for client certificates in the entire keychain.
```

Configure the Restriction
From the Console:
1. Login to the WorkSpaces console at
https://console.aws.amazon.com/workspaces/
2. In the left pane, click Directories.
3. Select the directory id link.
4. Scroll to the Access Control Options section and click Edit.

```text
        - [Windows] Choose Only Allow Trusted Windows Devices to Access WorkSpaces.
        - [macOS] Choose Only Allow Trusted macOS Devices to Access WorkSpaces.
```

5. Import up to two root certificates. For each root certificate, do the following:

```text
         - Choose Import.
         - Copy the body of the certificate to the form.
         - Choose Import.
         (Optional) Specify whether other types of devices have access to WorkSpaces.
```

6. Scroll down to the Trusted devices section.
7. Select the device types allowed to Trusted devices.
8. To block access from all selected device types, click Deny All.
9. Click Save.

## 2.8 Ensure the default IP access control group is disassociated. (Automated)

Level: L1

Perform the steps below to create an IP Access control group.
From the Console.
1. Login to the WorkSpaces console at
https://console.aws.amazon.com/workspaces/
2. In the left pane, Click IP Access Controls.
3. Click Create IP Group.
4. In the Create IP Group dialog box, enter a name and description for the group.
5. Click Create.
6. Select the group
7. Click Edit.
8. For each IP address, click Add Rule.
9. For Source, enter the IP address or IP address range.
10. For Description, enter a description.
When you are done adding rules,
11. Click Save.
Next Associate an IP Access Control Group with a Directory
1. Login to the WorkSpaces console at
https://console.aws.amazon.com/workspaces/
2. In the left pane, click Directories.
3. Select the directory id link.
4. Scroll to the IP access control groups section and click Edit.
5. Select the IP access control group and click Associate
Note* - If you associate an IP access control group that has no rules with a directory,
this blocks all access to all WorkSpaces.
From the command line:
Run the create-ip-group command

```text
aws workspaces create-ip-group --group-name name-of-group --user-rules ipRule=ipaddress_list
```

Associate an IP Access Control Group with a Directory
Run the 'associate-ip-groups' command

```text
aws workspaces associate-ip-groups --directory-id directory_ID --group-ids IDs_of_IP_access_ctrl_group
```

## 2.9 Ensure CloudWatch is set up for WorkSpaces (Manual)

Level: L1

Perform the following steps to create a Rule for CloudWatch WorkSpaces Events
From the Console:
1. Login to the CloudWatch console at
https://console.aws.amazon.com/cloudwatch/
2. In the left pane click Rules.
3. Click Create rule.
4. For Event Source, do the following:

```text
- Click `Event Pattern` and Build event pattern to match events by service (the default).
```

5. For Service Name, click WorkSpaces.
6. For Event Type, click WorkSpaces Access.
7. For Targets, click Add target

```text
- Click and Change the Lambda Function to `CloudWatch log group`
```

8. For Log Group, enter /aws/events/workspaces_access
Note - You can add additional targets for other services to act when a WorkSpaces
Access event is detected.
9. Click Configure details.
10. For Rule definition, enter a name and description.
11. Click `Create rule'
12. Click Create rule.

## 2.10 Ensure that patches and updates are performed on the operating system for Workstations (Automated)

Level: L1

Perform the following steps to enable maintenance mode
From the Console:
1. Login to the WorkSpaces console at
https://console.aws.amazon.com/workspaces/
2. In the left pane, click Directories.
3. Select your directory id link.
4. Scroll to the Maintenance mode section and click Edit
5. Select Enable maintenance mode.
6. Click Save.
Note**
If you prefer to manage updates manually or with another tool document usage of that,
and choose Disabled.
From the Command line:
1. Run the WorkSpaces modify-workspace-creation-property command

```text
aws workspaces modify-workspace-creation-property --resource-id <directory_id> --workspace-creation-properties EnableMaintenanceMode=true
```

## 2.11 Ensure your WorkSpaces image has the appropriate CIS Operating System Benchmark applied (Manual)

Level: L1

Perform the steps below using the downloaded free version of the applicable CIS
Operating System Benchmark and manually apply the recommendations for the
WorkSpaces instance. Or Utilize a 3rd Party tool to assess and apply the CIS Operating
System Benchmark.
1. Launch a WorkSpaces Bundle
2. Access that WorkSpace as an Administrator utilize SSH or RDP.
3. Apply the Benchmark:

```text
- Manually
- Using Active Directory by creating a GPO that matches the Benchmark.
- Or using a Third Party tool that will apply the Benchmark recommendations.
```

4. Assess the WorkSpaces instance manually or with a 3rd Party tool.
5. Create a workspace bundle that can then be used to launch your production
WorkSpaces instances.

## 2.12 Restrict WorkSpaces Bundle options to organization approved versions (Manual)

Level: L1

Preform the following to limit the bundle type
Create the required AWS support case:
From the Console:
1. Login in to AWS Support Center dashboard at
https://console.aws.amazon.com/support/.
2. Click Create a case.
3. For Case details:

```text
- Type, choose `Account`
- Category, choose `Other Account Issues`
- Subject, "Limit AWS WorkSpaces instances launch to approved bundle types". - Description textbox, explain that security and compliance requires the need to limit the provisioning of WorkSpaces instances to an approved bundle type. - Contact options, leave as default or change as needed.
```

4. Click Submit

## 2.13 Ensure Workspaces images are not older than 90 days. (Manual)

Level: L1

To create a custom image
From the Console:
Note - If you are still connected to the WorkSpace, disconnect.
1. Log in to the WorkSpaces console at
https://console.aws.amazon.com/workspaces/
2. In the left pane, choose WorkSpaces.
3. Select the WorkSpace and choose Actions, Create Image.

```text
- A message displays, prompting you to restart your WorkSpace before continuing. Restarting your WorkSpace updates your Amazon WorkSpaces software to the latest version.
```

Once you have restarted your WorkSpace, repeat Step 4 of this procedure.
5. Click Next.
6. Enter an image name and a description.
7. Click Create Image. While the image is being created, the status of the
WorkSpace is Suspended and the WorkSpace is unavailable.
In the left pane, click Images. The image is complete when the status of the WorkSpace
changes to Available.

## 2.14 Ensure WorkSpaces that are not being utilized are removed. (Automated)

Level: L1

Perform the following to remove unused WorkSpaces based on the output collected
from the audit procedure
From the Console:
1. Log in to WorkSpaces dashboard at
https://console.aws.amazon.com/workspaces/.
2. In the left panel click WorkSpaces
3. Select the WorkSpace ID that you have identified as not being used.
4. Click Actions, Remove WorkSpaces
5. Confirm using the Audit that this is the WorkSpaces ID you should remove.
6. Click Remove WorkSpaces
From the Command line:
Note that running this command does not prompt you to confirm that you are
removing the correct WorkSpaces ID.
1. Run terminate-workspaces command using the ID of the WorkSpaces instance
from the Audit that you want to delete:

```text
aws workspaces terminate-workspaces
        --region us-east-1
        --terminate-workspace-requests ws-0cgsl1k23
```

## 2.15 Ensure primary interface ports for Workspaces are not open to all inbound traffic. (Automated)

Level: L1

Perform the steps below to remove Inbound rule that allows all traffic from all IP
addresses.
From the console:
1. Login to the VPC console at https://console.aws.amazon.com/vpc/
2. In the left pane, click Your VPCs
3. Note the VPC Id for WorkSpaces
4. In the left pane, click Security Groups
5. In the Filter security groups enter the name of the WorkSpaces VPC
6. Select the WorkSpaces Security Group
7. Click on Inbound rules
8. Click on Edit inbound rules
9. Click on Delete for the rule that shows

```text
-All traffic, All, All, 0.0.0.0/0, -
```

10. Click on Save rules
Note - Make sure you have all the required ports add to Inbound rules as listed in the
WorkSpaces documentation outlined in the references so that connectivity to
WorkSpaces is not impacted.

## 2.16 Ensure FIPS Endpoint encryption is enabled for WorkSpaces. (Manual)

Level: L2

Perform the steps below to enable FIPS endpoint encryption at the directory level
From the Console:
1. Log in to the WorkSpaces console at
https://console.aws.amazon.com/workspaces/
2. In the left pane, click Directories.
3. Verify that the directory does not have any existing WorkSpaces associated with
it.
4. Select the directory id link.
5. Click Actions, Update Details.
6. Scroll to the Endpoint encryption section and select Edit
7. For Endpoint Encryption, choose FIPS 140-2 Validated Mode.
8. Click Save.
You can now create WorkSpaces from this directory that utilize FIPS endpoint
encryption modules.

## 2.17 Ensure WorkSpaces API requests flow through a VPC Endpoint (Automated)

Level: L1

Perform the steps below if you need to create a VPC interface endpoint.
From the Console
1. Log in to the VPC console at https://console.aws.amazon.com/vpc/
2. In the left pane, click Endpoints
3. Click Create Endpoint.
4. For Service category, ensure that AWS services is selected.
5. For Service Name, choose Workspaces. For Type, ensure that it indicates
Interface.
6. Complete the following information.

```text
- For VPC, select a VPC in which to create the endpoint.
- For Subnets, select the subnets (Availability Zones) in which to create the endpoint network interfaces.  Not all Availability Zones may be supported for all AWS services.
- To enable private DNS for the interface endpoint, for Enable Private DNS Name, select the check box.
- For Security group, select the security groups to associate with the endpoint network interfaces.
```

8. Click Create endpoint
From the Command line
1. Run the create-vpc-endpoint command

```text
aws ec2 create-vpc-endpoint --vpc-id vpc-ec43eb89 --vpc-endpoint-type Interface --service-name com.amazonaws.us-east-1.elasticloadbalancing --subnet-id subnet-abababab --security-group-id sg-1a2b3c4d
```

In the output that's returned, take note of the DnsName fields. You can use these DNS
names to access the AWS service.
Next perform the steps to add the Endpoint to the WorkSpace image
From the Command line
1. Run the copy-workspace-image command including the endpoint url you just
created.

```text
aws workspaces copy-workspace-image --endpoint-url VPC_Endpoint_ID.workspaces.Region.vpce.amazonaws.com
```

## 2.18 Ensure Radius server is using the recommended security protocol (Automated)

Level: L2

Perform the steps below to set the protocol to MS-CHAPv2 for multi-factor
authentication.
From the console:
For AWS Managed AD based environments;
1. Log in to the Directory Service console at
https://console.aws.amazon.com/directoryservicev2
2. In the left pane select Directories.
3. On the Directory details page, select the Networking & security tab.
4. In the Multi-factor authentication section, choose Actions, and then choose
Edit.
5. On the Enable multi-factor authentication (MFA) page change the following
value:
6. Protocol - MS-CHAPv2
7. Click Save.
For directory connector / self-managed AD environments
1. Log in to the AWS Workspaces console at
https://console.aws.amazon.com/workspaces
2. In the left pane select Directories.
3. Select the directory ID link for your AWS Managed Microsoft AD directory.
4. On the Directories page, scroll to the Multi-factor authentication section
and select Edit.
5. In the Multi-factor authentication section modify the protocol using the dropdown
menu to be MS-CHAPv2 from the currently selected option.
6. Click Save once settings are as desired.

## 3.1 Ensure User Access Logging is enabled (Manual)

Level: L1

From the Console:
1. Log in to the Amazon Kinesis console at
https://console.aws.amazon.com/kinesis/home
2. In the left pane, click Data Streams then Create data stream.
3. Enter a name for your data stream. The name must be prefixed with amazon-
workspaces-web
4. Select the desired data stream capacity and click Create data stream
5. Log into the Amazon WorkSpaces console at
https://console.aws.amazon.com/workspaces/v2/home
6. In the left pane click Web Portals
7. Click the link for the web portal you wish to edit.
8. Click Edit
9. Scroll to User access logging and select the Kinesis data stream you created
above.
10. Click Save
From the Command Line:
1. Run the create-user-access-logging-settings command

```text
aws workspaces-web create-user-access-logging-settings --kinesis-stream-arn <kinesis_data_stream_arn>. --output table
```

2. The output will return a list of settings

```text
--------------------------------------------------------------------------------------------------------------------------------------------------
|
CreateUserAccessLoggingSettings
|
+------------------------------+-----------------------------------------------------------------------------------------------------------------+
|  userAccessLoggingSettingsArn|  arn:aws:workspaces-web:[region]:[account]:userAccessLoggingSettings/[guid]
|
+------------------------------+-----------------------------------------------------------------------------------------------------------------+
```

## 4.1 Ensure Administrators of WorkDocs is defined using IAM (Automated)

Level: L1

Perform the following to create an IAM group and assign the Amazon WorkDocs Full
Access policy to it:
From the Console:
1. Log in to the IAM console at https://console.aws.amazon.com/iam/.
2. In the left pane, click Groups and then click Create New Group.
3. In the Group Name box, type the name of the group and then click Next Step.
4. In the list of policies, select the check box for AmazonWorkDocsFullAccess
5. Click Next Step.
6. Click Create Group
Perform the following to add a user to a Amazon WorkDocs Full Access group:
1. Log in to the the IAM console at https://console.aws.amazon.com/iam/.
2. In the left pane, click Groups
3. Select the group you created above
4. Click Add Users To Group
5. Select the users to be added to the group
6. Click Add Users

## 4.2 Ensure MFA is enabled for WorkDoc users (Manual)

Level: L2

Perform the following steps to setup MFA on the server and in WorkDocs.
From the Console:
1. Identify the IP address of your RADIUS MFA server and your AWS Managed
Microsoft AD directory.
2. In the AWS Directory Service console navigation pane, select Directories.
3. Choose the directory ID link for your AWS Managed Microsoft AD directory.
4. On the Directory details page, select the Networking & security tab.
5. In the Multi-factor authentication section, choose Actions, and then choose
Enable.
6. On the Enable multi-factor authentication (MFA) page, provide the following
values:

```text
- Display label - Provide a label name.
- RADIUS server DNS name or IP addresses
- Port - default 1812
- Shared secret code
- Confirm shared secret code
```

To enable multi-factor authentication in WorkDocs:
1. Open WorkDocs console at https://console.aws.amazon.com/zocalo/
2. In the Manage Your WorkDocs Sites page, select the desired site and choose
Actions and Manage MFA.
3. Enter the following values:

```text
- Enable Multi-Factor Authentication
- Check to enable multi-factor authentication.
- RADIUS server IP address(es) - The IP addresses of your RADIUS server endpoints
- Port - The port that your RADIUS server is using for communications. Default RADIUS server port (1812)
- Shared secret code - The shared secret code that was specified when your RADIUS endpoints were created.
- Confirm shared secret code
- Protocol - MS-CHAPv2
- Server timeout - (in seconds) - 20
- Max retries - 3
```

4. Choose Enable.
Multi-factor authentication is available when the RADIUS Status changes to Enabled.
To enable RADIUS-based MFA protection for your Active Directory (AD) Connector
directories, perform the following actions:
Note: Enabling Multi-Factor authentication for AD Connector directories using the AWS
Management Console is not currently supported.
From the Command line:
1. Run the enable-radius command:

```text
aws ds enable-radius --region us-east-1 --directory-id <value> --radius-settings { "RadiusServers": ["radius.<your-radius-server>.com"],"RadiusPort": 1812,"RadiusTimeout": 20,"RadiusRetries": 3,"SharedSecret": "radiusmfa","AuthenticationProtocol": "MS-CHAPv2","DisplayLabel": "RADIUS Multi-Factor Authentication","UseSameUsername": true }
```

2. Repeat step 1 for other AD Connectors and the Selected regions.

## 4.3 Ensure Workdocs access is limited to a range of allowable IP addresses (Manual)

Level: L1

Perform the steps below to create or edit the IP Allow list for WorkDocs
From the Console:
1. Log into the AWS console.
2. Navigate to WorkDocs or go to WorkDocs Console at
https://console.aws.amazon.com/zocalo/
3. Under My Account, choose Open admin control panel.
4. For IP Allow List, choose Change.
5. For Enter CIDR value, enter the IP address ranges to allowlist. To allow
access from a single IP address, specify /32 as the CIDR prefix.
6. Click Add.
7. Click Save Changes.

## 4.4 Utilize site wide activity feed for monitoring. (Manual)

Level: L1

Perform the following steps to Export site-wide activity feed
From the WorkDocs web application:
1. Click Activity feed.
2. Click Filter, then Click Site-wide activity.
3. Select Activity Type filters and choose Date Modified settings as needed, then
click Apply.
4. When the filtered activity feed results appear, search by file, folder, or user name
to narrow your results. You can also add or remove filters as needed.
5. Click Export
6. Export the activity feed as a .csv or .json file. Any filters you applied are reflected
in the exported file.

## 4.5 Ensure new users can only be invited from allowed domains. (Manual)

Level: L1

Perform the steps to set WorkDocs file and sharing folders to be controlled by specified
domains.
From the WorkDocs Admin control panel
1. Log in to WorkDocs as an Administrator
2. Click Security
3. Under - Invite settings
4. Select
Users can invite new people from a few specific domains by sharing
files or folders with them
5. Add in or edit the listed allowed Domains.

## 4.6 Ensure only specific users are allowed to invite external users (Manual)

Level: L1

Perform the steps to Set Only Administrators can invite new external users for
WorkDocs.
From the WorkDocs Admin control panel
1. Log in to WorkDocs as an Administrator
2. Click Security
3. Under - external invites
4. Select
Only administrators can invite new external users
- Only administrators can invite external users to use Amazon
WorkDocs.

## 4.7 Ensure publicly shareable links is not allowed in WorkDocs (Manual)

Level: L1

Perform the steps to set set publicly shareable links for WorkDocs to not allowed.
From the WorkDocs Admin control panel
1. Log in to WorkDocs as an Administrator
2. Click Security
3. Under - public share settings
4. Select - No public sharing. - Users cannot send view links to anyone outside
the organization.

## 4.8 Ensure any user that has not accessed WorkDocs in 30 days is set to inactive. (Manual)

Level: L1

Perform the steps below to disable a user's access by changing their status to Inactive.
From the WorkDocs Admin control panel
1. Log in to WorkDocs as an Administrator.
2. Under My Account, click Open admin control panel.
3. Under Manage Users, choose the pencil icon next to the user's name that needs
to be set as inactive.
4. Choose Inactive, and Click Save Changes
The inactivated user no longer has access to your Amazon WorkDocs site.

## 5.1 Ensure AppStream is utilizing its own virtual private cloud (VPC) (Manual)

Level: L1

Perform the steps below to create a VPC, subnets and routing table for AppStream 2.0
From the Console
Allocate an Elastic IP address
1. Login in to the Amazon VPC console at
https://console.aws.amazon.com/vpc/
2. In the left pane, click Elastic IPs.
3. Click Allocate new address.
4. Then click on Allocate.
5. Make a note of the Elastic IP address.
6. Click Close.
Create a New VPC with one public subnet and two private subnet's.
1. Login to the VPC console at https://console.aws.amazon.com/vpc/
2. Click Launch VPC Wizard.
3. Choose VPC with Public and Private Subnet'sand then clickSelect`.
4. Configure the VPC as follows:

```text
     - `IPv4 CIDR block` - enter a CIDR block from the private (non-publicly routable) IP address range - example. 10.0.0.0/16.
     - `IPv6 CIDR block` - Accept the default value - No IPv6 CIDR Block
     - `VPC name` enter a name for the VPC (example, AppStream VPC).
     - `Public subnet's IPv4 CIDR` - enter a CIDR block from the private (non-publicly routable) IP address range - ie. 10.0.0.0/24.
     - `Availability Zone` - Accept the default value - No Preference
     - `Public subnet name` - enter a name for the subnet (example, AppStream Public Subnet)
     - `Private subnet's IPv4 CIDR` - enter the CIDR block for the subnet.
     - `Availability Zone` - Accept the default value - No Preference
     - `Private subnet name` - enter a name for the subnet (example, AppStream Private Subnet 1).
     - `Elastic IP Allocation ID` - enter the Elastic IP address that you created.
     - `Service Endpoints` - Accept the default value - Blank
     - `Enable DNS hostnames` - Accept the default value - Yes
     - `Hardware tenancy` - Accept the default value - Default
```

5. Click on Create VPC
***Note that it takes several minutes to set up your VPC. After the VPC is
created, choose OK.
Create the Second Private subnet to the VPC
1. In the left pane, choose Subnets.
2. Click Create subnet.

```text
    - `Name tag` - enter a name for the private subnet (example, AppStream Private subnet 2).
    - `VPC` - select the VPC that you created for AppStream 2.0.
    - `Availability Zone` - select a different one than you are using for AppStream2 Private subnet 1.
    - `IPv4 CIDR block` - enter the CIDR block for the subnet.
```

3. Click Create.
Verify and Name the Route Tables
1. In the left pane, choose Subnets
2. Select the public subnet that you created (example, AppStream Public subnet)
3. On the Route Table tab, click the ID of the route table (example, rtb-12345678).
4. Select the route table.
5. Under Name, choose the edit icon (the pencil), enter a name (for example,
appstream-public-routetable), then click the check mark to save.
6. On the Routes tab, confirm one destination and target for local traffic and another
destination and target that sends all other traffic to the internet gateway
(example, igw-0518a307898725db2).
7. In the left pane, choose Subnets.
8. Select the first private subnet that you created (example, AppStream Private
subnet 1)
9. On the Route Table tab, click the ID of the route table (example, rtb-12345678).
10. Select the route table. Under Name, choose the edit icon (the pencil), enter a
name (for example, appstream-private-routetable1), then click the check mark to
save.
11. On the Routes tab, confirm one destination and target for local traffic and another
destination and target that sends all other traffic to the NAT gateway (example,
nat-06ea352539b2fddfc).
12. In the left pane, choose Subnets.
13. Select the second private subnet that you created (example, AppStream Private
subnet 2)
14. On the Route Table tab, click the ID of the route table (example, rtb-12345678).
15. Select the route table. Under Name, choose the edit icon (the pencil), enter a
name (for example, appstream-private-routetable2), then click the check mark to
save.
16. On the Routes tab, confirm one destination and target for local traffic and another
destination and target that sends all other traffic to the NAT gateway (example,
nat-06ea352539b2fddfc).

## 5.2 Ensure a VPC Endpoint is set for AppStream (Manual)

Level: L1

Perform the following steps to create an interface endpoint
From the Console:
1. Log in to the VPC console at https://console.aws.amazon.com/vpc/
2. In the left pane, click Endpoints, Create Endpoint.
3. Click Create Endpoint.

```text
- For Service category, ensure that AWS services is selected.
- For Service Name, choose com.amazonaws.<AWS Region>.appstream.streaming.
- For VPC, choose a VPC in which to create the interface endpoint.
- For Subnets, choose the subnets (Availability Zones) in which to create the endpoint network interfaces.
- Ensure that the Enable Private DNS Name check box is selected.
- For Security group, select the security group for AppStream
```

4. Click Create endpoint.
To update a stack to use a new interface endpoint
1. Log in to AppStream 2.0 console at
https://console.aws.amazon.com/appstream2
2. In the left pane, click Stacks, and click the link of the stack name wish to edit.
3. Scroll to the VPC Endpoints, and then choose Edit.
4. In the Edit VPC Endpoint dialog box, for Streaming Endpoint, choose the
endpoint you just created.
5. Click Save Changes.
Traffic for new streaming sessions will be routed through this endpoint. However, traffic
for current streaming sessions continues to be routed through the previously specified
endpoint.

## 5.3 Ensure maximum session duration is no longer than 10 hours (Automated)

Level: L1

Perform the following steps to edit the Fleet settings in AppStream
From the Console
1. Log in to the AppStream 2.0 console at
https://console.aws.amazon.com/appstream2
2. In the left pane click on Fleets.
3. Select the link for the fleet name you wish to edit.
4. Click Actions, Stop
5. Scroll to the Fleet configuration section and click Edit
6. Change the Maximum session duration is set to 600 minutes or less and click
Save Changes
7. Click Actions, Start

## 5.4 Ensure session disconnect timeout is set to 5 minutes or less (Automated)

Level: L1

Perform the following steps to update the Fleet settings in AppStream
From the Console
1. Log in to the AppStream 2.0 console at
https://console.aws.amazon.com/appstream2
2. In the left pane click on Fleets.
3. Select the link for the fleet name you wish to edit.
4. Scroll to the Fleet configuration section and click Edit
5. Change the Disconnect timeout to 5 minutes or less.

## 5.5 Ensure session Idle disconnect timeout is set to 10 minutes or less (Automated)

Level: L1

Perform the following steps to view the Fleet settings in AppStream
From the Console
1. Log in to the AppStream 2.0 console at
https://console.aws.amazon.com/appstream2
2. In the left pane click on Fleets.
3. Select the link for the fleet name you wish to view.
4. Scroll to the Fleet configuration section and click Edit
5. Change the Idle disconnect timeout to 5 minutes or less and click Save changes

## 5.6 Ensure internet access is granted and managed through your VPC (Automated)

Level: L1

Perform the following steps to view the Fleet settings in AppStream
From the console
1. Log in to the AppStream 2.0 console at
https://console.aws.amazon.com/appstream2
2. In the left pane click on Fleets.
3. Select the link for the fleet name you wish to edit.
4. Click Actions, Stop
5. Scroll to the Network details section and click Edit
6. Deselect Default Internet Access
7. Click Save changes

## 5.7 Ensure Operating system updates are applied to your base image every 30 days. (Manual)

Level: L1

Perform the steps below to create an image and update it.
From the Console
1. Log in to the AppStream 2.0 console at
https://console.aws.amazon.com/appstream2
2. Click Images in the left pane, then Click the Image Builder tab, and Click
Launch Image Builder.
3. Choose a base image. The latest base images released by AWS is
recommended and selected by default.
4. Click Next.
5. Configure Image Builder, by doing the following:

```text
- Name: Type a unique name identifier for the image builder.
-Display name (optional): Type a name to display for the image builder (maximum of 100 characters).
- Tags (optional): Choose Add Tag, and type the key and value for the tag. To add more tags, repeat this step.
- Instance Type: Select the instance type for the image builder.
- Network Access Points (Optional): You can create a private link, which is an interface VPC endpoint (interface endpoint), in your virtual private cloud (VPC). To start creating the interface endpoint, select Create PrivateLink. - After you create the interface endpoint, you can use it to keep streaming traffic within your VPC.
- AppStream 2.0 Agent: This section displays only if you are not using the latest version of the agent.
- If you are not using the latest AppStream 2.0 agent always select the option to launch your image builder with the latest agent.
- IAM role (Advanced): Use existing or create a new IAM role
```

6. Click Next.
7. Configure Network, do the following:

```text
- Leave Default Internet Access unselected.
- For VPC and Subnet 1, choose a VPC and two subnets in different Availability Zones.
- For Security group(s), choose up to five security groups to associate with this image builder.
- For Active Directory Domain (Optional), expand this section to choose the Active Directory configuration and organizational unit in which to place your streaming instance computer objects. Ensure that the selected network access settings enable DNS resolvability and communication with your directory.
- Choose Review and confirm the details for the image builder.
- Review the configuration details.
```

Click Launch.
Next Steps
Install Operating system updates and install, configure and update your applications for
streaming, and then create an image by creating a snapshot of the image builder
instance.
