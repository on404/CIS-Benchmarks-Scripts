# Remediation steps - CIS Microsoft Azure Database Services Benchmark v2.0.1

Text between `<` and `>` is a placeholder to replace with your own value.

## 2.1 Ensure 'Microsoft Entra Authentication' is 'Enabled' (Manual)

Level: L1

Remediate From Azure Portal
1. Search for and open the Azure Cache for Redis service
2. For each instance, repeat the remaining steps
3. Click on the name of the instance
4. In the blade menu on the left, click on Authentication
5. Check the checkbox next to Enable Microsoft Entra Authentication

## 2.2 Ensure that 'Allow access only via SSL' is set to 'Yes' (Automated)

Level: L1

Remediate From Azure Portal
1. Search for and open the Azure Cache for Redis service
2. For each instance, repeat the remaining steps
3. Click on the name of the instance
4. In the blade menu on the left, under Settings, click on Advanced Settings
5. Select Yes under the Allow access only via SSL heading

## 2.3 Ensure that 'Minimum TLS version' is set to TLS v1.2 (or higher) (Manual)

Level: L1

Remediate From Azure Portal
1. Search for and open the Azure Cache for Redis service
2. For each instance listed, repeat the remaining steps
3. Click on the name of the instance
4. In the blade menu on the left, under Settings, click on Advanced Settings
5. Click the drop-down menu under Minimum TLS version
6. Select 1.2 (Recommended) (higher versions are preferred when available)

## 2.4 Ensure that 'Access Policies' are Implemented and Reviewed Periodically (Manual)

Level: L2

No prescriptive remediation is available due to the specific and unique nature of
implementing RBAC for any given system. Implementing RBAC for any system requires
a careful analysis of 'who' needs access to the system, and 'what' privileges or
functionality they require. The time required to implement RBAC will increase based on
the complexity and size of an environment.

## 2.5 Ensure that 'System Assigned Managed Identity' is set to 'On' (Manual)

Level: L1

Remediate From Azure Portal
1. Search for and open the Azure Cache for Redis service
2. For each instance, repeat the remaining steps
3. Click on the name of the instance
4. In the blade menu on the left, under Settings, click on Identity
5. Under the System assigned tab, toggle the status to On
6. Click the Save button
7. In the pop-up dialog titled Enable system assigned managed identity
that appears after clicking save, click the Yes button.

## 2.6 Ensure that 'Public Network Access' is 'Disabled' (Manual)

Level: L2

Remediate From Azure Portal
NOTE: A Private Endpoint must exist before the “Disable public network access” button
allows the configuration change to be performed via Portal.
1. Search for and open the Azure Cache for Redis service
2. For each instance, repeat the remaining steps
3. Click on the name of the instance
4. In the blade menu on the left, click on Private Endpoint
5. Click the Disable public network access button.

## 2.7 Ensure Azure Cache for Redis is Using a Private Link (Manual)

Level: L2

Remediate From Azure Portal
1. Go to Azure Cache for Redis.
2. Select the name of a cache.
3. In the left column expand Administration.
4. Select Networking.
5. In the top heading select Private Endpoints.
6. Select + Private Endpoint.
7. Select your subscription and resource group then select Next : Resource \>.
8. Select Connect to an Azure resource in my directory.
9. Enter your subscription id or select from the dropdown.
10. Under Resource type select Microsoft.Cache/redisEnterprise from the
dropdown.
11. Select your resource and your sub-resource of redisEnterprise.
12. Select your desired virtual network.
13. Select your desired subnet.
14. Determine whether you want to dynamically or statically allocate an IP
address.
15. Select your network application security group or select + Create to create
a new one, the select Next.
16. Determine if you want to create a dns entry in a private DNS zone or on your
own DNS servers. If in a private DNS zone select the desired subscription and
resource group. Select next.
17. Enter any tags necessary, then click next.
18. Review the settings and select Create.
19. After creation your Cache will be available in your network at the FQDN and
IP address listed under Settings and DNS configuration.
Remediate From PowerShell

```text
$resourceGroup      = "<resourcegroup>"
$virtualNetName     = "<virtualnetworkname>"
$subnetName         = "<subnetName>"
$redisName          = "<rediscachename>"
$privateEndpointName = "<privateendpointname>"
$dnsZoneName        = "<dnsfqdn>"
$dnsLinkName        = "<redisdnsname>"
# Get existing resources
$vnet  = Get-AzVirtualNetwork -Name $virtualNetName -ResourceGroupName $resourceGroup
$subnet = Get-AzVirtualNetworkSubnetConfig -VirtualNetwork $virtualNetName -Name $subnetName
$redis = Get-AzRedisCache -Name $redisName -ResourceGroupName $resourceGroup
# Validate Redis resource ID for Private Endpoint connection
$redisResourceId = $redis.Id
# Link DNS Zone to Virtual Network
$link = New-AzPrivateDnsVirtualNetworkLink `
    -ZoneName $dnsZoneName `
    -ResourceGroupName $resourceGroup `
    -Name $dnsLinkName `
    -VirtualNetworkId $vnet.Id `
    -EnableRegistration false
# Create the Private Endpoint
$privateLinkConnection = New-AzPrivateLinkServiceConnection `
    -Name $privateEndpointName `
    -PrivateLinkServiceId $redisResourceId `
    -GroupId "redisCache"
$privateEndpoint = New-AzPrivateEndpoint `
    -Name $privateEndpointName `
    -ResourceGroupName $resourceGroup `
    -Location $location `
    -Subnet $subnet `
    -PrivateLinkServiceConnection $privateLinkConnection
```

## 2.8 Ensure that Azure Cache for Redis is Using Customer- Managed Keys (Manual)

Level: L2

Remediate From Azure Portal
1. Select your Redis Cache.
2. In the left column select Encryption.
3. Select the checkbox to enable Customer Managed keys.
4. Select Add to assign a user managed identity with permissions to access your
Azure key vault.
5. Select your subscription and Azure Key vault that contains your customer
managed key. Ensure this is in the same region as your Azure Cache for Redis.
6. Select your customer managed key.
7. Click Save.
Remediate From Powershell
1. In Azure Key Vault find the full URL for a key you have created. Then run the
following command with the information for your environment.

```text
Update-AzRedisEnterpriseCache -ClusterName "<yourclustername>" =ResourceGroupName "<yourresourcegroupname>" -CustomerManagedKeyEncryptionKeyUrl "<thekeyinazurekeyvaultURL>"
```

## 2.9 Ensure 'Access Keys Authentication' is set to 'Disabled' (Automated)

Level: L1

Remediate from Azure Portal
1. Go to Azure Cache for Redis.
2. Select the name of a cache.
3. Under Settings, select Authentication.
4. Select Access keys.
5. Check Disable Access Keys Authentication.
6. Select Save.
7. Select Yes to confirm.
8. Repeat steps 1-7 for each cache.
Remediate from Azure CLI
For each cache requiring remediation, run the following command to disable access key
authentication:

```text
az redis update --resource-group <resource-group> --name <cache> --set "disableAccessKeyAuthentication=true"
```

Remediate from PowerShell
For each cache requiring remediation, run the following command to disable access key
authentication:

```text
Set-AzRedisCache -ResourceGroupName <resource-group> -Name <cache> -DisableAccessKeyAuthentication $true
```

## 2.10 Ensure 'Update Channel' is set to 'Stable' (Automated)

Level: L1

Remediate from Azure Portal
1. Go to Azure Cache for Redis.
2. Select the name of a cache.
3. Under Settings, select Schedule updates.
4. Set Update Channel to Stable.
5. Select Save.
6. Repeat steps 1-5 for each cache requiring remediation.
Remediate from Azure CLI
For each cache requiring remediation, run the following command to set
updateChannel to Stable:

```text
az redis update --resource-group <resource-group> --name <cache> --set "updateChannel=Stable"
```

Remediate from PowerShell
For each cache requiring remediation, run the following command to set
UpdateChannel to Stable:

```text
Set-AzRedisCache -ResourceGroupName <resource-group> -Name <cache> -UpdateChannel Stable
```

## 3.1 Ensure That 'Firewalls & Networks' Is Limited to Use Selected Networks Instead of All Networks (Automated)

Level: L2

Remediate From Azure Portal
1. Open the portal menu.
2. Select the Azure Cosmos DB blade.
3. Select a Cosmos DB account to audit.
4. Select Networking.
5. Under Public network access, select Selected networks.
6. Under Virtual networks, select + Add existing virtual network or
+ Add a new virtual network.
7. For existing networks, select subscription, virtual network, subnet and click Add.
For new networks, provide a name, update the default values if required, and
click Create.
8. Click Save.

## 3.2 Ensure that Cosmos DB uses Private Endpoints where possible (Automated)

Level: L2

Remediate From Azure Portal
1. Open the portal menu.
2. Select the Azure Cosmos DB blade.
3. Select the Azure Cosmos DB account.
4. Select Networking.
5. Select Private access.
6. Click + Private Endpoint.
7. Provide a Name.
8. Click Next.
9. From the Resource type drop down, select
Microsoft.AzureCosmosDB/databaseAccounts.
10. From the Resource drop down, select the Cosmos DB account.
11. Click Next.
12. Provide appropriate Virtual Network details.
13. Click Next.
14. Provide appropriate DNS details.
15. Click Next.
16. Optionally provide Tags.
17. Click Next : Review + create.
18. Click Create.

## 3.3 Ensure that 'disableLocalAuth' is set to 'true' (Automated)

Level: L1

Map all the resources that currently have access to the Azure Cosmos DB account with
keys or access tokens.
Create an Entra ID identity for each of these resources:
• For Azure resources, you can create a managed identity. You may choose
between system-assigned and user-assigned managed identities.
• For non-Azure resources, create Entra ID service principals. Grant each Entra ID
service principal the minimum permissions it requires. We recommend using one
of the two built-in role definitions: Cosmos DB Built-in Data Reader or Cosmos
DB Built-in Data Contributor. Validate that the new resource is functioning
correctly. After new permissions are granted to identities, it may take a few hours
for them to propagate.
When all resources work correctly with the new identities, continue to the next step.
Remediate from Azure CLI
For each Cosmos DB account requiring remediation, run the following command to set
disableLocalAuth to true:

```text
az resource update --resource-group <resource-group> --name <cosmosdb-account> --resource-type Microsoft.DocumentDB/databaseAccounts --set properties.disableLocalAuth=true
```

Remediate from PowerShell
For each Cosmos DB account requiring remediation, run the following commands to set
disableLocalAuth to True:

```text
$cosmosdb = Get-AzResource -ResourceType Microsoft.DocumentDB/databaseAccounts -ResourceGroupName <resource-group> -ResourceName <cosmosdb-account> $cosmosdb.Properties.disableLocalAuth = "True"
$cosmosdb | Set-AzResource -Force
```

## 3.4 Ensure `Public Network Access` is `Disabled` (Manual)

Level: L2

Remediate from Azure Portal
1. Select or search for Azure CosmosDB.
2. Select your Azure CosmosDB Account.
3. In the left column expand \> Settings.
4. Select Networking.
5. Under Public Access select the radial button Disabled.
6. Select Save
Remediate from Powershell
1. Run the following Powershell as many times as you need with the public network
information for your environment to allowlist your ip addresses with CIDR
notation, e.g. 0.0.0.0/0. These must also not be private IP addresses.

```text
Update-AzCosmosDBAccount -name <cosmosdbaccountname> -ResourceGroupName <resourcegroupname> -IPRule <IPRange>
```

2. Once all your IP addresses are allowlisted, run the following Powershell
command with identifying information for your environment.

```text
Update-AzCosmosDBAccount -name <cosmosdbaccountname> -ResourceGroupName <resourcegroupname> -PublicNetworkAccess 'Disabled'
```

## 3.5 Ensure critical data is encrypted with customer-managed keys (CMK) (Manual)

Level: L2

Remediate from Azure Portal
1. Go to Azure Cosmos DB.
2. Select the name of an Azure Cosmos DB account.
3. Under Settings, select Data Encryption.
4. Set Encryption Key Type to Customer-managed key.
5. Provide a key URI.
6. Select Save.
7. Repeat steps 1-6 for each account requiring remediation.

## 3.6 Ensure the firewall does not allow all network traffic (Automated)

Level: L1

Remediate from Azure Portal
1. Go to Azure Cosmos DB.
2. Select the name of an Azure Cosmos DB account.
3. Under Settings, select Networking.
4. Under Public access, Firewall \> IPs, select the Delete icon next to
0.0.0.0.
5. Select Save.
6. Repeat steps 1-5 for each account requiring remediation.
Remediate from Azure CLI
For each account requiring remediation, run the following command to update the list of
allowed IP addresses, excluding 0.0.0.0:

```text
az cosmosdb update --resource-group <resource-group> --name <cosmos-db-account> --ip-range-filter <comma-separated-list-of-allowed-ip-addresses>
```

Remediate from PowerShell
For each account requiring remediation, run the following command to update the list of
allowed IP addresses, excluding 0.0.0.0:

```text
Update-AzCosmosDBAccount -ResourceGroupName <resource-group> -Name <cosmos-db-
account> -IpRule <comma-separated-list-of-allowed-ip-addresses>
```

## 3.7 Ensure that Cosmos DB Logging is Enabled (Manual)

Level: L1

NOTE: This procedure assumes a Log Analytics Workspace or other logging
destination already exists. Please see attached resources on this setup.
Remediate from Azure Portal
1. From Azure CosmosDB, select the database you wish to audit.
2. Scroll down in the left column and select \> Monitoring.
3. Select Diagnostic Settings.
4. Select + Add Diagnostic Setting
5. Enter your name for this setting in Diagnostic Setting Name.
6. Select allLogs under Category groups
7. Select Send to Log Analytics workspace or other logging solution under
Destination details.
8. Select your Azure subscription, and your log analytics workspace, or other
connection details depending on your logging solution.
9. Select Save in the top left corner.
Remediate from PowerShell For each CosmosDB account out of compliance, enable
the logging by running the following command:

```text
$categories = @(
    @{
        Category="ControlPlaneRequests";
        Enabled=$true;
        RetentionPolicy=@{ Enabled=$false; Days=0 }
    },
    @{
        Category="DataPlaneRequests";
        Enabled=$true;
        RetentionPolicy=@{ Enabled=$false; Days=0 }
    },
    @{
        Category="MongoRequests";
        Enabled=$true;
        RetentionPolicy=@{ Enabled=$false; Days=0 }
    },
    @{
        Category="SqlRequests";
        Enabled=$true;
        RetentionPolicy=@{ Enabled=$false; Days=0 }
    },
    @{
        Category="GremlinQueries";
        Enabled=$true;
        RetentionPolicy=@{ Enabled=$false; Days=0 }
    },
    @{
        Category="TableRequests";
        Enabled=$true;
        RetentionPolicy=@{ Enabled=$false; Days=0 }
    }
)
Set-AzDiagnosticSetting -Name <name of new CosmosDB diagnostic setting> -ResourceId <CosmosDB Account Id> -WorkspaceId <log analytics workspace id> -Categories $categories -Enabled $true
```

## 4.1 Ensure Data Factory is encrypted using Customer Managed Keys (Manual)

Level: L2

Remediate from Azure Portal
1. Retrieve the key identifier for a key in a Key Vault located in the same
subscription and region as your Azure Data Factory.
2. From the Azure Data Factory service, select the Data Factory to audit.
3. From the Overview selection scroll down and select Launch Studio.
4. Select the wrench and briefcase icon named Manage.
5. In the left column scroll down to under Security and select Customer
managed key.
6. Select Add key.
7. Under Azure Key Vault key URL enter in the key identifier of the key to be
used.
8. Select Save.

## 4.2 Ensure Data Factory is using Managed Identities (Automated)

Level: L1

Remediate from Azure Portal
1. From Data Factories select a factory to remediate.
2. In the left column expand \> Settings.
3. Select Managed identities.
4. From the System Assigned tab, under Permissions select Azure role
assignments.
5. Select + Add role assignments (Preview).
6. Select a Scope, Subscription and Role to be added.
7. Select Save

## 4.3 Ensure that Data Factory is using Azure Key Vault to store Credentials and Secrets (Manual)

Level: L2

Remediate from Azure Portal
Retrieve Managed Identity Object ID
1. From Azure Data Factories select a factory to link to an Azure Key Vault.
2. In the left column, expand \> Settings and select Properties.
3. Select Managed Identity Object ID and save this code for later.
Set Permissions for Key Vault
Note this presumes the use of RBAC Access control, not Access policies.
1. From Key vaults select a key vault to grant access to.
2. Select + Add, and select Add role assignment from the dropdown.
3. For the Role, search for key vault. Listed are various permissions to be
assigned. Determine your organization's permission need, but Key Vault
Reader is satisfactory for basic key and secrets access.
4. Select Next
5. In the new screen, next to Assign access to, select Managed identity.
6. Next to Members select + Select members.
7. Choose your subscription, and either under Managed identity scroll to Data
Factory and select it, or search by your Data Factory's name.
8. Select your Data Factory.
9. Choose Select.
10. Select Review + assign.
Create Connection Between Key Vault and Data Factory
1. From Data Factories select your data factory.
2. Under the Overview selection scroll down in the right pane and select Launch
studio under Azure Data Factory Studio.
3. In the left column select the briefcase and wrench for Manage.
4. In the left column select Linked Services under Connections.
5. Select + New.
6. Search for Azure Key Vault and select it.
7. In the new window, name your connection and enter a desired description.
8. Under Azure key vault selection method, choose From Azure
Subscription.
9. Select your Azure Subscription.
10. Select your key vault by name.
11. Under Authentication Method select System-assigned managed
identity or User-assigned managed identity depending on what
managed identity is in use on your data factory.
12. Select Create.

## 4.4 Ensure that Data Factory is using RBAC to manage privilege assignment (Manual)

Level: L2

Remediate from Azure Portal
1. From Data Factories select a data factory to audit.
2. In the left column select Access control (IAM).
3. Select + Add \/ and then Add role assignment.
4. Select the builtin or custom role to be added. Then select Next.
5. Next to Assign access to select either User, group, or service
principal or Managed identity to be added to this role.
6. Choose Select members, then search for the resource that is to be added to
this role.
7. Enter a description if desired.
8. Select Next, review your choices, then Review + assign.

## 5.1 Ensure Azure Database for MySQL uses Customer Managed Keys for Encryption at Rest (Manual)

Level: L2

Remediate from Azure Portal
1. From Azure Database for MySQL select the server you wish to audit.
2. In the left column expand \> Security.
3. Select Data Encryption.
4. Select Customer-managed key.
5. In the window that opens, use a User assigned managed identity by
either creating or selecting one.
6. Choose a key selection method. For Enter a key identifier, enter the for
URL for the key in Azure Key vault. For Select a key, navigate through the
menu and choose the location of your key store by subscription, and whether it is
a key vault or managed HSM.
7. Once a key is chosen, select Save. Verify on the next window that your changes
have taken effect.

## 5.2 Ensure Azure Database for MySQL uses only Microsoft Entra Authentication (Automated)

Level: L1

Audit from Azure Portal
1. From Azure Database for MySQL select a server to remediate.
2. Under the Security section, click Authentication
3. In the main window, under the Authentication header where "Assign Access to:"
provides three options, select Microsoft Entra authentication only.

## 5.3 Ensure `Public Network Access` is `Disabled` for Azure Database for MySQL (Automated)

Level: L2

Remediate from Azure Portal
1. From Azure Database for MySQL select the database you wish to audit.
2. In the left column expand \> Settings.
3. Select Networking.
4. Uncheck the checkbox under Public Access

## 5.4 Ensure Private Endpoints Are Used for Azure MySQL Databases (Automated)

Level: L2

Audit from Azure Portal
1. From Azure Database for MySQL flexible servers select a server to
audit.
2. In the column expand \> Settings.
3. Select Networking.
4. Scroll down to the bottom, and select + Create private endpoint.
5. Select a subscription and resource group.
6. Enter an instance name, network interface name, and select the same region that
your MySQL server is in.
7. Verify that the information on Resource is correct. Then select Next
8. Select the virtual network, and subnet and select Next.
9. Choose whether to use a dynamic or static IP address and select Next.
10. Choose Yes or No on Integreate with private DNS zone.
11. If Yes then select the subscription and resource group, then select Next.
12. Enter any desired tags, then select Next.
13. Verify the information, then select Create.

## 5.5 Ensure server parameter 'audit_log_enabled' is set to 'ON' for MySQL flexible server (Automated)

Level: L2

Remediate from Azure Portal
Part 1 - Turn on audit logs
1. Login to Azure Portal using https://portal.azure.com.
2. Go to Azure Database for MySQL flexible servers.
3. For each database, under Settings, click Server parameters.
4. Set audit_log_enabled to ON.
5. Click Save.
Part 2 - Capture audit logs (diagnostic settings is for example only, send these logs to
the appropriate data sink for your logging needs)
1. Under Monitoring, select Diagnostic settings.
2. Select + Add diagnostic setting.
3. Provide a diagnostic setting name.
4. Under Categories, select MySQL Audit Logs.
5. Specify destination details.
6. Click Save.
It may take up to 10 minutes for the logs to appear in the configured destination.
Remediate from Azure CLI
Use the below command to enable audit_log_enabled :

```text
az mysql flexible-server parameter set --resource-group <resourceGroup> --server-name <serverName> --name audit_log_enabled --value on
```

Remediate from PowerShell
Use the below command to enable audit_log_enabled :

```text
Update-AzMySqlFlexibleServerConfiguration -ResourceGroupName <resourceGroup> -ServerName <serverName> -Name audit_log_enabled -Value on
```

## 5.6 Ensure server parameter 'audit_log_events' has 'CONNECTION' set for MySQL flexible server (Automated)

Level: L2

Remediate from Azure Portal
1. Login to Azure Portal using https://portal.azure.com.
2. Go to Azure Database for MySQL flexible servers.
3. For each database, under Settings, click Server parameters.
4. In the filter bar, type audit_log.
5. Set audit_log_enabled to ON.
6. In the drop-down next to audit_log_events, check CONNECTION.
7. Click Save.
8. Under Monitoring, select Diagnostic settings.
9. Select + Add diagnostic setting.
10. Provide a diagnostic setting name.
11. Under Categories, select MySQL Audit Logs.
12. Specify destination details.
13. Click Save.
It may take up to 10 minutes for the logs to appear in the configured destination.
Remediate from Azure CLI
Use the below command to set audit_log_events to CONNECTION:

```text
az mysql flexible-server parameter set --resource-group <resourceGroup> --server-name <serverName> --name audit_log_events --value CONNECTION
```

Remediate from PowerShell
Use the below command to set audit_log_events to CONNECTION:

```text
Update-AzMySqlFlexibleServerConfiguration -ResourceGroupName <resourceGroup> -ServerName <serverName> -Name audit_log_events -Value CONNECTION
```

## 5.7 Ensure server parameter 'error_server_log_file' is Enabled for MySQL Database Server (Manual)

Level: L2

Remediate from Azure Portal
Part 1 - Turn on audit logs
1. Login to Azure Portal using https://portal.azure.com.
2. Go to Azure Database for MySQL flexible servers.
3. For each database, under Settings, click Server parameters.
4. Set error_server_log_file to ON.
5. Click Save.
Part 2 - Capture audit logs (diagnostic settings is for example only, send these logs to
the appropriate data sink for your logging needs)
1. Under Monitoring, select Diagnostic settings.
2. Select + Add diagnostic setting.
3. Provide a diagnostic setting name.
4. Under Categories, select MySQL Audit Logs.
5. Specify destination details.
6. Click Save.
It may take up to 10 minutes for the logs to appear in the configured destination.
Remediate from PowerShell
Use the below command to enable error_server_log_file:

```text
Update-AzMySqlFlexibleServerConfiguration -ResourceGroupName <resourceGroup> -ServerName <serverName> -Name error_server_log_file -Value on
```

## 5.8 Ensure server parameter 'require_secure_transport' is set to 'ON' for MySQL Server (Automated)

Level: L1

Remediate from Azure Portal
1. Login to Azure Portal using https://portal.azure.com.
2. Go to Azure Database for MySQL flexible servers.
3. For each database, under Settings, click Server parameters.
4. In the filter bar, type require_secure_transport.
5. Set the VALUE for require_secure_transport to ON.
6. Click Save.
Remediate from Azure CLI
Use the below command to enable require_secure_transport:

```text
az mysql flexible-server parameter set --resource-group <resourceGroup> --server-name <serverName> --name require_secure_transport --value on
```

Remediate from PowerShell
Use the below command to enable require_secure_transport:

```text
Update-AzMySqlFlexibleServerConfiguration -ResourceGroupName <resourceGroup> -ServerName <serverName> -Name require_secure_transport -Value on
```

## 5.9 Ensure server parameter 'tls_version' is set to 'TLSv1.2' (or higher) for MySQL flexible server (Automated)

Level: L1

Remediate from Azure Portal
1. Login to Azure Portal using https://portal.azure.com.
2. Go to Azure Database for MySQL flexible servers.
3. For each database, under Settings, click Server parameters.
4. In the filter bar, type tls_version.
5. Click on the VALUE dropdown next to tls_version, and check TLSv1.2 (or
higher).
6. Uncheck anything lower than TLSv1.2.
7. Click Save.
Remediate from Azure CLI
Use the below command to update MySQL flexible servers to use TLS version 1.2:

```text
az mysql flexible-server parameter set --resource-group <resourceGroup> --server-name <serverName> --name tls_version --value TLSv1.2
```

Remediate from PowerShell
Use the below command to update MySQL flexible servers to use TLS version 1.2:

```text
Update-AzMySqlFlexibleServerConfiguration -ResourceGroupName <resourceGroup> -ServerName <serverName> -Name tls_version -Value TLSv1.2
```

## 6.1 Ensure Azure Database for PostgreSQL uses Customer Managed Keys for Encryption at Rest (Manual)

Level: L2

Remediate from Azure Portal
1. From Azure Database for PostgreSQL select the server you wish to audit.
2. In the left column expand \> Security.
3. Select Data Encryption.
4. Select Customer-managed key.
5. In the window that opens, use a User assigned managed identity by
either creating or selecting one.
6. Choose a key selection method. For Enter a key identifier, enter the for
URL for the key in Azure Key vault. For Select a key, navigate through the
menu and choose the location of your key store by subscription, and whether it is
a key vault or managed HSM.
7. Once a key is chosen, select Save. Verify on the next window that your changes
have taken effect.

## 6.2 Ensure Azure Database for PostgreSQL uses only Microsoft Entra Authentication (Manual)

Level: L1

Audit from Azure Portal
1. From Azure Database for PostgreSQL select a server to remediate.
2. Under the Security section, click Authentication
3. In the main window, under the Authentication header where "Authentication
method:" provides three options, select Microsoft Entra authentication
only.

## 6.3 Ensure `Public Network Access` is `Disabled` for Azure Database for PostgreSQL (Automated)

Level: L2

Remediate from Azure Portal
1. From Azure Database for PostgreSQL select the database you wish to
remediate.
2. In the left column expand \> Settings.
3. Select Networking.
4. Uncheck the checkbox under Public Access

## 6.4 Ensure Private Endpoints Are Used for Azure Database for PostgreSQL (Automated)

Level: L2

Audit from Azure Portal
1. From Azure Database for PostgreSQL flexible servers select a
server to audit.
2. In the column expand \> Settings.
3. Select Networking.
4. Scroll down to the bottom, and select + Create private endpoint.
5. Select a subscription and resource group.
6. Enter an instance name, network interface name, and select the same region that
your PostgreSQL server is in.
7. Verify that the information on Resource is correct. Then select Next
8. Select the virtual network, and subnet and select Next.
9. Choose whether to use a dynamic or static IP address and select Next.
10. Choose Yes or No on Integreate with private DNS zone.
11. If Yes then select the subscription and resource group, then select Next.
12. Enter any desired tags, then select Next.
13. Verify the information, then select Create.

## 6.5 Ensure server parameter 'connection_throttle.enable' is set to 'ON' for PostgreSQL server (Automated)

Level: L1

Remediate from Azure Portal
1. Login to Azure Portal using https://portal.azure.com.
2. Go to Azure Database for PostgreSQL servers.
3. For each server, under Settings, click Server parameters.
4. In the filter bar, type connection_throttle.enable.
5. Set connection_throttle.enable to ON.
6. Click Save.
Remediate from Azure CLI
Use the below command to enable connection_throttle.enable:

```text
az postgres flexible-server parameter set --resource-group <resourceGroup> --server-name <serverName> --name connection_throttle.enable --value on
```

Remediate from PowerShell
Use the below command to update connection_throttling configuration.

```text
Update-AzPostgreSqlFlexibleServerConfiguration -ResourceGroupName <resourceGroup> -ServerName <serverName> -Name connection_throttle.enable -Value on
```

## 6.6 Ensure server parameter 'logfiles.retention_days' is greater than 3 days for PostgreSQL server (Automated)

Level: L1

Remediate from Azure Portal
1. Login to Azure Portal using https://portal.azure.com.
2. Go to Azure Database for PostgreSQL servers.
3. For each server, under Settings, click Server parameters.
4. In the filter bar, type logfiles.retention_days.
5. Input a value between 4 and 7 (inclusive).
6. Click Save.
Remediate from Azure CLI
Use the below command to update logfiles.retention_days configuration:

```text
az postgres flexible-server parameter set --resource-group <resourceGroup> --server-name <serverName> --name logfiles.retention_days --value <4-7>
```

Remediate from Powershell
Use the below command to update logfiles.retention_days configuration:

```text
Update-AzPostgreSqlFlexibleServerConfiguration -ResourceGroupName <resourceGroup> -ServerName <serverName> -Name logfiles.retention_days -Value <4-7>
```

## 6.7 Ensure server parameter 'log_checkpoints' is set to 'ON' for PostgreSQL server (Automated)

Level: L1

Remediate from Azure Portal
1. Login to Azure Portal using https://portal.azure.com.
2. Go to Azure Database for PostgreSQL servers.
3. For each server, under Settings, click Server parameters.
4. In the filter bar, type log_checkpoints.
5. Set the VALUE for log_checkpoints to ON.
6. Click Save.
Remediate from Azure CLI
Use the below command to enable log_checkpoints:

```text
az postgres flexible-server parameter set --resource-group <resourceGroup> --server-name <serverName> --name log_checkpoints --value on
```

Remediate from PowerShell

```text
Update-AzPostgreSqlFlexibleServerConfiguration -ResourceGroupName <resourceGroup> -ServerName <serverName> -Name log_checkpoints -Value on
```

## 6.8 Ensure server parameter 'log_disconnections' is set to 'ON' for PostgreSQL servers (Automated)

Level: L1

Remediate from Azure Portal
1. Login to Azure Portal using https://portal.azure.com.
2. Go to Azure Database for PostgreSQL servers.
3. For each server, under Settings, click Server parameters.
4. Search for log_disconnections.
5. Set log_disconnections to ON.
6. Click Save.
Remediate from Azure CLI
Use the below command to update log_disconnections configuration.

```text
az postgres flexible-server parameter set --resource-group <resourceGroupName> --server-name <serverName> --name log_disconnections --value on
```

Remediate from PowerShell
Use the below command to update log_disconnections configuration.

```text
Update-AzPostgreSqlFlexibleServerConfiguration -ResourceGroupName <ResourceGroupName> -ServerName <ServerName> -Name log_disconnections -Value on
```

## 6.9 Ensure server parameter 'log_connections' is set to 'ON' for PostgreSQL servers (Automated)

Level: L1

Remediate from Azure Portal
1. Login to Azure Portal using https://portal.azure.com.
2. Go to Azure Database for PostgreSQL servers.
3. For each server, under Settings, click Server parameters.
4. In the filter bar, type log_connections.
5. Set log_connections to ON.
6. Click Save.
Remediate from Azure CLI
Use the below command to update log_connections configuration.

```text
az postgres flexible-server parameter set --resource-group <resourceGroupName> --server-name <serverName> --name log_connections --value on
```

Remediate from PowerShell
Use the below command to update log_connections configuration.

```text
Update-AzPostgreSqlFlexibleServerConfiguration -ResourceGroupName <ResourceGroupName> -ServerName <ServerName> -Name log_connections -Value on
```

## 6.10 Ensure server parameter 'require_secure_transport' is set to 'ON' for PostgreSQL server (Automated)

Level: L1

Remediate from Azure Portal
1. Login to Azure Portal using https://portal.azure.com.
2. Go to Azure Database for PostgreSQL servers.
3. For each server, under Settings, click Server parameters.
4. In the filter bar, type require_secure_transport.
5. Set the VALUE for require_secure_transport to ON.
6. Click Save.
Remediate from Azure CLI
Use the below command to enable require_secure_transport:

```text
az postgres flexible-server parameter set --resource-group <resourceGroup> --server-name <serverName> --name require_secure_transport --value on
```

Remediate from PowerShell

```text
Update-AzPostgreSqlFlexibleServerConfiguration -ResourceGroupName <resourceGroup> -ServerName <serverName> -Name require_secure_transport -Value on
```

## 6.11 Ensure server parameter 'ssl_min_protocol_version' is set to 'TLSv1.2' or higher for PostgreSQL server (Automated)

Level: L1

Remediate from Azure Portal
1. Login to Azure Portal using https://portal.azure.com.
2. Go to Azure Database for PostgreSQL servers.
3. For each server, under Settings, click Server parameters.
4. In the filter box, type ssl_min_protocol_version.
5. Set ssl_min_protocol_version to TLSV1.2 or higher.
6. Select Save.
7. Repeat steps 1-6 for each server requiring remediation.
Remediate from Azure CLI
For each server requiring remediation, run the following command to set
ssl_min_protocol_version to TLSv1.2 or higher:

```text
az postgres flexible-server parameter set --resource-group <resource-group> --server-name <server> --name ssl_min_protocol_version --value TLSv1.2
```

Remediate from PowerShell
For each server requiring remediation, run the following command to set
ssl_min_protocol_version to TLSv1.2 or higher:

```text
Update-AzPostgreSqlFlexibleServerConfiguration -ResourceGroupName <resource-group> -ServerName <server> -Name ssl_min_protocol_version -Value TLSv1.2
```

## 9.1 Ensure that 'Auditing' is set to 'On' (Automated)

Level: L1

Remediate From Azure Portal
1. Go to SQL servers
2. Select the SQL server instance
3. Under Security, click Auditing
4. Click the toggle next to Enable Azure SQL Auditing
5. Select an Audit log destination
6. Click Save
Remediate From PowerShell
Get the list of all SQL Servers

```text
Get-AzSqlServer
```

For each Server, enable auditing and set the retention for at least 90 days.
Log Analytics Example

```text
Set-AzSqlServerAudit -ResourceGroupName <resource group name> -ServerName <SQL Server name> -RetentionInDays <Number of Days to retain the audit logs, should be 90days minimum> -LogAnalyticsTargetState Enabled -WorkspaceResourceId "/subscriptions/<subscription ID>/resourceGroups/insights-integration/providers/Microsoft.OperationalInsights/workspaces/<workspace name>
```

Event Hub Example

```text
Set-AzSqlServerAudit -ResourceGroupName "<resource group name>" -ServerName "<SQL Server name>" -EventHubTargetState Enabled -EventHubName
    "<Event Hub name>" -EventHubAuthorizationRuleResourceId "<Event Hub Authorization Rule Resource ID>"
```

Blob Storage Example

```text
Set-AzSqlServerAudit -ResourceGroupName "<resource group name>" -ServerName "<SQL Server name>" -BlobStorageTargetState Enabled
    -StorageAccountResourceId "/subscriptions/<subscription_ID>/resourceGroups/<Resource_Group>/providers/Microsoft.Stora
    ge/storageAccounts/<Storage Account name>"
```

## 9.2 Ensure that 'Public Network Access' is set to 'Disable' (Automated)

Level: L2

From Azure Portal
1. Go to SQL servers.
2. For each SQL server, under Security, click Networking.
3. Set Public network access to Disable.
4. Click Save.
From Azure CLI
For each SQL server with publicNetworkAccess Enabled, set it to Disabled:

```text
az sql server update -n <sqlServerName> -g <resourceGroup> --set publicNetworkAccess="Disabled"
```

From PowerShell
For each SQL server with PublicNetworkAccess Enabled, set it to Disabled:

```text
Set-AzSqlServer -ServerName <sqlServerName> -ResourceGroupName <resourceGroup> -PublicNetworkAccess "Disabled"
```

## 9.3 Ensure no Azure SQL Database firewall rule is overly permissive (Automated)

Level: L1

Remediate from Azure Portal
1. Search for and open SQL servers
2. For each SQL server listed, click on the server name to open the resource
management window
3. Expand the Security section, then click on Networking
4. On the 'Public access' tab, if public network access is set to "Selected Networks,"
scroll down to the Firewall Rules section
5. Remove overly permissive firewall rules and ensure that any remaining rules
contain only source and destination IPs which are trusted.
Remediate from Azure CLI
Identify the resource group, server name, and firewall rule name which are overly
permissive, then delete the identified rule with the following command:

```text
az sql server firewall-rule delete --resource-group <resource_group> --server <sql_server_name> --name <firewall_rule_name>
```

For trusted IP addresses, use these commands to create or updates rules as needed:
Create a firewall rule:

```text
az sql server firewall-rule create --resource-group <resource_group> --server <sql_server_name> --name <firewall_rule_name> --start-ip-address "<IP Address other than 0.0.0.0>" --end-ip-address "<IP Address other than 0.0.0.0 or
255.255.255.255>"
```

Update a firewall rule:

```text
az sql server firewall-rule update --resource-group <resource_group> --server <sql_server_name> --name <firewall_rule_name> --start-ip-address "<IP Address other than 0.0.0.0>" --end-ip-address "<IP Address other than 0.0.0.0 or
255.255.255.255>"
```

Remediate from PowerShell
Identify the resource group, server name, and firewall rule name which are overly
permissive, then delete the identified rule with the following command:

```text
Remove-AzSqlServerFirewallRule -FirewallRuleName "<firewall_rule_name>" -ResourceGroupName <resource_group_name> -ServerName <server_name>
```

For trusted IP addresses, use these commands to create or updates rules as needed:

```text
Set-AzSqlServerFirewallRule -ResourceGroupName <resource_group_name> -ServerName <server_name> -FirewallRuleName "<firewall_rule_name>" -StartIpAddress "<IP Address other than 0.0.0.0>" -EndIpAddress "<IP Address other than 0.0.0.0 or
255.255.255.255>"
```

## 9.4 Ensure SQL server's Transparent Data Encryption (TDE) protector is encrypted with Customer-managed key (Automated)

Level: L2

Remediate From Azure Console
1. Go to SQL servers
For the desired server instance
2. Click On Transparent data encryption
3. Set Transparent data encryption to Customer-managed key
4. Browse through your key vaults to Select an existing key or create a new key
in the Azure Key Vault.
5. Check Make selected key the default TDE protector
Remediate From Azure CLI
Use the below command to encrypt SQL server's TDE protector with a Customer-
managed key

```text
az sql server tde-key set --resource-group <resourceName> --server <dbServerName> --server-key-type {AzureKeyVault} --kid <keyIdentifier>
```

Remediate From PowerShell
Use the below command to encrypt SQL server's TDE protector with a Customer-
managed Key Vault key

```text
Set-AzSqlServerTransparentDataEncryptionProtector -Type AzureKeyVault -KeyId <KeyIdentifier> -ServerName <ServerName> -ResourceGroupName <ResourceGroupName>
```

Select Y when prompted

## 9.5 Ensure that Microsoft Entra authentication is Configured for SQL Servers (Automated)

Level: L1

Remediate From Azure Portal
1. Go to SQL servers
2. For each SQL server, click on Microsoft Entra admin
3. Click on Set admin
4. Select an admin
5. Click Save
Remediate From Azure CLI

```text
az ad user show --id
```

For each Server, set AD Admin

```text
az sql server ad-admin create --resource-group <resource group name> --server <server name> --display-name <display name> --object-id <object id of user>
```

Remediate From PowerShell
For each Server, set Entra ID Admin

```text
Set-AzSqlServerActiveDirectoryAdministrator -ResourceGroupName <resource group
name> -ServerName <server name> -DisplayName "<Display name of AD account to set as DB administrator>"
```

## 9.6 Ensure that 'Data encryption' is set to 'On' on a SQL Database (Automated)

Level: L1

Remediate From Azure Portal
1. Go to SQL databases
2. For each DB instance
3. Click on Transparent data encryption
4. Set Data encryption to On
Remediate From Azure CLI
Use the below command to enable Transparent data encryption for SQL DB
instance.

```text
az sql db tde set --resource-group <resourceGroup> --server <dbServerName> --database <dbName> --status Enabled
```

Remediate From PowerShell
Use the below command to enable Transparent data encryption for SQL DB
instance.

```text
Set-AzSqlDatabaseTransparentDataEncryption -ResourceGroupName <Resource Group Name> -ServerName <SQL Server Name> -DatabaseName <Database Name> -State 'Enabled'
```

Note:
• TDE cannot be used to encrypt the logical master database in SQL Database.
The master database contains objects that are needed to perform the TDE
operations on the user databases.
• Azure Portal does not show master databases per SQL server. However, CLI/API
responses will show master databases.

## 9.7 Ensure that 'Auditing' Retention is 'greater than 90 days' (Automated)

Level: L1

Remediate From Azure Portal
1. Go to SQL servers
2. For each server instance
3. Click on Auditing
4. If storage is selected, expand Advanced properties
5. Set the Retention (days) setting greater than 90 days or 0 for unlimited
retention.
6. Select Save
Remediate From PowerShell For each Server, set retention policy to more than 90
days
Log Analytics Example

```text
Set-AzSqlServerAudit -ResourceGroupName <resource group name> -ServerName <SQL Server name> -RetentionInDays <Number of Days to retain the audit logs, should be more than 90 days> -LogAnalyticsTargetState Enabled -WorkspaceResourceId "/subscriptions/<subscription ID>/resourceGroups/insights-integration/providers/Microsoft.OperationalInsights/workspaces/<workspace name>
```

Event Hub Example

```text
Set-AzSqlServerAudit -ResourceGroupName "<resource group name>" -ServerName "<SQL Server name>" -EventHubTargetState Enabled -EventHubName
    "<Event Hub name>" -EventHubAuthorizationRuleResourceId "<Event Hub Authorization Rule Resource ID>"
```

Blob Storage Example

```text
Set-AzSqlServerAudit -ResourceGroupName "<resource group name>" -ServerName "<SQL Server name>" -BlobStorageTargetState Enabled
    -StorageAccountResourceId "/subscriptions/<subscription_ID>/resourceGroups/<Resource_Group>/providers/Microsoft.Stora
    ge/storageAccounts/<Storage Account name>"
```

## 9.8 Ensure 'Minimum TLS Version' is set to 'TLS 1.2' or higher (Automated)

Level: L1

Remediate from Azure Portal
1. Go to SQL servers.
2. Select the name of a SQL server.
3. Under Security, select Networking.
4. Select Connectivity.
5. Under Encryption in transit, select TLS 1.2 or higher from the
dropdown menu next to Minimum TLS version.
6. Select Save.
7. Repeat steps 1-6 for each SQL server requiring remediation.
Remediate from Azure CLI
For each SQL server requiring remediation, run the following command to set
minimalTlsVersion to 1.2 or higher:

```text
az sql server update --resource-group <resource-group> --name <sql-server> --minimal-tls-version 1.2
```

Remediate from PowerShell
For each SQL server requiring remediation, run the following command to set
MinimalTlsVersion to 1.2 or higher:

```text
Set-AzSqlServer -ServerName <sql-server> -ResourceGroupName <resource-group> -MinimalTlsVersion 1.2
```

## 9.9 Ensure that local authentication is 'Disabled' for Azure SQL Databases (Manual)

Level: L1
