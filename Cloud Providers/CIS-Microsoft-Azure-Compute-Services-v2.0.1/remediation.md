# Remediation steps - CIS Microsoft Azure Compute Services Benchmark v2.0.1

Text between `<` and `>` is a placeholder to replace with your own value.

## 2.1.1 Ensure 'Java version' is currently supported (if in use) (Manual)

Level: L1

Remediate from Azure Portal
1. Login to Azure Portal using https://portal.azure.com
2. Go to App Services
3. Click on each App
4. Under Settings section, click on Configuration
5. Click on the General settings pane and ensure that for a Stack of Java the
Major Version and Minor Version reflect a currently supported release,
and that the Java web server version is set to the auto-update option.
NOTE: No action is required if Java version is set to Off, as Java is not used by
your app.
Remediate from Azure CLI
To see the list of supported runtimes:

```text
az webapp list-runtimes
```

To set a currently supported Java version for an existing app, run the following
command:

```text
az webapp config set --resource-group <RESOURCE_GROUP_NAME> --name <APP_NAME> [--java-version <JAVA_VERSION> --java-container <JAVA_CONTAINER> --java-container-version <JAVA_CONTAINER_VERSION> [--windows-fx-version <JAVA_RUNTIME_VERSION>] [--linux-fx-version <JAVA_RUNTIME_VERSION>]
```

If creating a new application to use a currently supported version of Java, run the
following commands.
To create an app service plan:

```text
az appservice plan create --resource-group <RESOURCE_GROUP_NAME> --name <PLAN_NAME> --location <LOCATION> [--is-linux --number-of-workers <INT> --sku <PRICING_TIER>] [--hyper-v --sku <PRICING_TIER>]
```

Get the app service plan ID:

```text
az appservice plan list --query "[].{Name:name, ID:id, SKU:sku, Location:location}"
```

To create a new Java web application using the retrieved app service ID:

```text
az webapp create --resource-group <RESOURCE_GROUP_NAME> --plan <APP_SERVICE_PLAN_ID> --name <app name> [--linux-fx-version <JAVA_RUNTIME_VERSION>] [--windows-fx-version <JAVA_RUNTIME_VERSION>]
```

Remediate from PowerShell
As of this writing, there is no way to update an existing application's SiteConfig or set
a new application's SiteConfig settings during creation via PowerShell.

## 2.1.2 Ensure 'Python version' is currently supported (if in use) (Manual)

Level: L1

Note: No action is required if Python is not in use.
Remediate from Azure Portal
1. Go to App Services.
2. Click the name of an app.
3. Under Settings, click Configuration.
4. In the General settings pane, for a Stack of Python, set the Major
version and Minor version to a currently supported release.
5. Click Save.
6. Click Continue.
7. Repeat steps 1-6 for each app requiring remediation.
Remediate from Azure CLI
Run the following command to list supported runtimes:

```text
az webapp list-runtimes
```

For each app requiring remediation, run the following command with the appropriate
parameters to update the Python version:

```text
az webapp config set --resource-group <resource-group-name> --name <app-name> [--windows-fx-version "PYTHON|<version>"] [--linux-fx-version "PYTHON|<version>"]
```

## 2.1.3 Ensure 'PHP version' is currently supported (if in use) (Manual)

Level: L1

Note: No action is required if PHP is not in use.
Remediate from Azure Portal
1. Go to App Services.
2. Click the name of an app.
3. Under Settings, click Configuration.
4. In the General settings pane, for a Stack of PHP, set the Major version
and Minor version to a currently supported release.
5. Click Save.
6. Click Continue.
7. Repeat steps 1-6 for each app requiring remediation.
Remediate from Azure CLI
Run the following command to list supported runtimes:

```text
az webapp list-runtimes
```

For each app requiring remediation, run the following command with the appropriate
parameters to update the PHP version:

```text
az webapp config set --resource-group <resource-group-name> --name <app-name> [--linux-fx-version <php-runtime-version>][--php-version <php-version>]
```

Remediate from PowerShell
For each app requiring remediation, run the following command to update the PHP
version:

```text
Set-AzWebApp -ResourceGroupName <resource-group-name> -Name <app-name> -phpVersion <php-version>
```

Note: Currently, there is no way to update an app's Linux FX Version setting using
PowerShell.

## 2.1.4 Ensure 'Basic Authentication Publishing Credentials' are 'Disabled' (Automated)

Level: L1

Remediate from Azure Portal
1. Search for, and open App Services from the search bar.
2. For each App Service listed:
3. Click on the App Service name.
4. Under the Settings menu item, click on Configuration
5. Under the General settings tab, scroll down to locate the two Basic Auth
settings:
• Set the SCM Basic Auth Publishing Credentials radio button to Off
• Set the FTP Basic Auth Publishing Credentials radio button to Off
CAUTION: The new settings are not yet applied. Applying them may cause your App
Service resource to restart - proceed with caution. Click the Save button, then click
Continue to apply the updated configuration.
Repeat this procedure for each App Service.
Remediate from Azure CLI
For each app requiring remediation, run the following command to disable basic
authentication for FTP:

```text
az resource update --resource-group <resource-group-name> --name ftp --namespace Microsoft.Web --resource-type basicPublishingCredentialsPolicies --parent sites/<app-name> --set properties.allow=false
```

For each app requiring remediation, run the following command to disable basic
authentication for SCM:

```text
az resource update --resource-group <resource-group-name> --name scm --namespace Microsoft.Web --resource-type basicPublishingCredentialsPolicies --parent sites/<app-name> --set properties.allow=false
```

## 2.1.5 Ensure 'FTP State' is set to 'FTPS only' or 'Disabled' (Automated)

Level: L1

Remediate from Azure Portal
1. Go to the Azure Portal
2. Select App Services
3. Click on an app
4. Select Settings and then Configuration
5. Under General Settings, for the Platform Settings, the FTP state
should be set to Disabled or FTPS Only
Remediate from Azure CLI
For each out of compliance application, run the following choosing either 'disabled' or
'FtpsOnly' as appropriate:

```text
az webapp config set --resource-group <resource group name> --name <app name> --ftps-state [disabled|FtpsOnly]
```

Remediate from PowerShell
For each out of compliance application, run the following:

```text
Set-AzWebApp -ResourceGroupName <resource group name> -Name <app name> -FtpsState <Disabled or FtpsOnly>
```

## 2.1.6 Ensure 'HTTP version' is set to '2.0' (if in use) (Automated)

Level: L1

Remediate from Azure Portal
1. Go to App Services.
2. Click the name of an app.
3. Under Settings, click Configuration.
4. In the General settings pane, under Platform settings, set HTTP
version to 2.0.
5. Click Save.
6. Click Continue.
7. Repeat steps 1-6 for each app requiring remediation.
Remediate from Azure CLI
For each app requiring remediation, run the following command to enable
http20Enabled:

```text
az webapp config set --resource-group <resource-group-name> --name <app-name> --http20-enabled true
```

## 2.1.7 Ensure 'HTTPS Only' is set to 'On' (Automated)

Level: L1

Remediate from Azure Portal
1. Login to Azure Portal using https://portal.azure.com
2. Go to App Services
3. For each App Service
4. Under Setting section, click on Configuration
5. Under the General Settings tab, set HTTPS Only to On under Platform
Settings
Remediate from Azure CLI
To set HTTPS-only traffic value for an existing app, run the following command:

```text
az webapp update --resource-group <RESOURCE_GROUP_NAME> --name <APP_NAME> --set httpsOnly=true
```

Remediate from PowerShell

```text
Set-AzWebApp -ResourceGroupName <RESOURCE_GROUP_NAME> -Name <APP_NAME> -HttpsOnly $true
```

## 2.1.8 Ensure 'Minimum Inbound TLS Version' is set to '1.2' or higher (Automated)

Level: L1

Remediate from Azure Portal
1. Go to App Services.
2. Click the name of an app.
3. Under Settings, click Configuration.
4. In the General settings pane, under Platform settings, click the drop-
down next to Minimum Inbound TLS Version and select 1.2 or higher.
5. Click Save.
6. Click Continue.
7. Repeat steps 1-6 for each app requiring remediation.
Remediate from Azure CLI
For each app requiring remediation, run the following command to update the TLS
version:

```text
az webapp config set --resource-group <resource-group-name> --name <app-name> --min-tls-version <1.2|1.3>
```

Remediate from PowerShell
For each app requiring remediation, run the following command to update the TLS
version:

```text
Set-AzWebApp -ResourceGroupName <resource-group-name> -Name <app-name> -MinTlsVersion <1.2|1.3>
```

## 2.1.9 Ensure end-to-end TLS encryption is enabled (Automated)

Level: L1

Remediate from Azure Portal
1. Go to App Services.
2. Click the name of an app.
3. Under Settings, click Configuration.
4. In the General settings pane, under Platform settings, next to Enable
end-to-end TLS encryption, click the radio button next to On.
5. Click Save.
6. Click Continue.
7. Repeat steps 1-6 for each app requiring remediation.
Remediate from Azure CLI
For each app requiring remediation, run the following command to enable end-to-end
TLS encryption:

```text
az resource update --resource-group <resource-group-name> --name <app-name> --resource-type "Microsoft.Web/sites" --set properties.endToEndEncryptionEnabled=true
```

## 2.1.10 Ensure 'Remote debugging' is set to 'Off' (Automated)

Level: L1

Remediate from Azure Portal
1. Login to Azure Portal using https://portal.azure.com
2. Go to App Services
3. Click on each App
4. Under Setting section, Click on Configuration
5. Under the General settings tab, set the Remote debugging option to Off.
Remediate from Azure CLI
To set remote debugging status to off, run the following command

```text
az webapp config set --resource-group <resource_group_name> --name <app_name> --remote-debugging-enabled false
```

Remediation from PowerShell
To set remote debugging status to off, run the following command

```text
Set-AzWebApp -ResourceGroupName <resource_group_name> -Name <app_name> -RemoteDebuggingEnabled $false
```

## 2.1.11 Ensure incoming client certificates are enabled and required (if in use) (Automated)

Level: L2

Remediate from Azure Portal
1. Login to Azure Portal using https://portal.azure.com
2. Go to App Services
3. Click on each App
4. Under the Settings section, Click on Configuration, then General
settings
5. Set the option Client certificate mode located under Incoming client
certificates to Require
Remediate from Azure CLI
To set Incoming client certificates value for an existing app, run the following command:

```text
az webapp update --resource-group <RESOURCE_GROUP_NAME> --name <APP_NAME> --set clientCertEnabled=true
```

## 2.1.12 Ensure 'App Service authentication' is set to 'Enabled' (Automated)

Level: L2

Remediate from Azure Portal
1. Go to App Services.
2. Click the name of an app.
3. Under Settings, click Authentication.
4. If an identity provider is not configured:
1. Click Add identity provider.
2. Provide appropriate configuration for an identity provider and click Add.
5. If App Service authentication is set to Disabled:
1. Click Enable authentication.
6. Repeat steps 1-5 for each app requiring remediation.
Remediate from Azure CLI
For each app requiring remediation, run the following command to enable
authentication:

```text
az webapp auth update --resource-group <resource-group-name> --name <app-name> --enabled true
```

Note: In order to access App Service authentication settings for an app using
the Microsoft API, the Website Contributor permission at the subscription level is
required. A custom role can be created instead of Website Contributor to provide
more specific permissions and maintain the principle of least privileged access.

## 2.1.13 Ensure managed identities are configured (Automated)

Level: L1

Remediate from Azure Portal
1. Go to App Services.
2. Click the name of an app.
3. Under Settings, click Identity.
4. To add a system assigned managed identity:
1. In the System assigned pane, under Status, click On.
2. Click Save.
3. Click Yes.
5. To add a user assigned managed identity:
1. In the User assigned pane, click Add.
2. Use the filter box to search for a managed identity.
3. Select the identity.
4. Click Add.
6. Repeat steps 1-5 for each app requiring remediation.
Remediate from Azure CLI
For each web app requiring remediation, run the following command to assign a
managed identity:

```text
az webapp identity assign --resource-group <resource-group-name> --name <app-name>
```

Remediate from PowerShell
For each web app requiring remediation, run the following command to assign a
managed identity:

```text
Set-AzWebApp -AssignIdentity $True -ResourceGroupName <resource-group-name> -Name <app-name>
```

## 2.1.14 Ensure public network access is disabled (Automated)

Level: L1

Remediate from Azure Portal
1. Go to App Services.
2. Click the name of an app.
3. Under Settings, click Networking.
4. Under Inbound traffic configuration, click the text next to Public
network access.
5. Select the radio button next to Disabled.
6. Click Save.
7. Check the box to confirm the change.
8. Click Continue.
9. Repeat steps 1-8 for each app requiring remediation.
Remediate from Azure CLI
For each app requiring remediation, run the following command to disable public
network access:

```text
az resource update --resource-group <resource-group-name> --name <app-name> --resource-type "Microsoft.Web/sites" --set properties.publicNetworkAccess=Disabled
```

## 2.1.15 Ensure App Service plan SKU supports private endpoints (Automated)

Level: L2

Remediate from Azure Portal
1. Go to App Services.
2. Click the name of an app.
3. In the Properties pane, under Hosting, next to Name, click the App Service
plan name.
4. Under Current App Service plan, next to Name, click the App Service plan
name.
5. Under Essentials, next to Pricing plan, click the pricing plan name.
6. Select a pricing plan where the plan tier is one of the following: Basic,
Standard, ElasticPremium, Premium, PremiumV2, Premium0V3,
PremiumV3, PremiumMV3, IsolatedV2, IsolatedMV2,
WorkflowStandard, FlexConsumption, and the plan name is one of the
following: B1, B2, B3, S1, S2, S3, EP1, EP2, EP3, P1, P2, P3,
P1V2, P2V2, P3V2, P0V3, P1V3, P2V3, P3V3, P1MV3, P2MV3,
P3MV3, P4MV3, P5MV3, I1V2, I2V2, I3V2, I4V2, I5V2, I6V2,
I1MV2, I2MV2, I3MV2, I4MV2, I5MV2, WS1, WS2, WS3, FC1.
7. Click Select.
8. Click Downgrade or Upgrade to confirm the change.
9. Repeat steps 1-8 for each app and App Service plan requiring remediation.
Remediate from Azure CLI
For each App Service plan requiring remediation, run the following command to update
the SKU:

```text
az appservice plan update --resource-group <resource-group-name> --name <app-
service-plan-name> --sku <sku>
```

## 2.1.16 Ensure private endpoints are used to access App Service apps (Automated)

Level: L2

Remediate from Azure Portal
1. Go to App Services.
2. Click the name of an app.
3. Under Settings, click Networking.
4. Under Inbound traffic configuration, click the link next to Private
endpoints.
5. Click + Add.
6. From the drop-down menu, select Express or Advanced.
7. If selecting Express:
1. Provide a Name, and select a Subscription, Virtual network, and
Subnet.
2. Click OK.
8. If selecting Advanced:
1. Select a Subscription and Resource group, provide an instance
Name and Network Interface Name, and select a Region.
2. Click Next : Resource \>.
3. Select a Target sub-resource.
4. Click Next : Virtual Network \>.
5. Select a Virtual network and a Subnet.
6. Click Next : DNS \>.
7. Optionally update the DNS configuration.
8. Click Next : Tags \>.
9. Optionally configure tags.
10. Click Next : Review + create \>.
11. Click Create.
Remediate from Azure CLI
For each app requiring remediation, run the following command to create a private
endpoint:

```text
az network private-endpoint create --resource-group <resource-group-name> --location <location> --name <private-endpoint-name> --vnet-name <virtual-network-
name> --subnet <subnet-name> --private-connection-resource-id <fully-qualified-app-
id> --connection-name <connection-name> --group-id sites
```

## 2.1.17 Ensure private endpoints used to access App Service apps use private DNS zones (Manual)

Level: L2

Remediate from Azure Portal
1. Go to App Services.
2. Click the name of an app.
3. Under Settings, click Networking.
4. Under Inbound traffic configuration, click the link next to Private
endpoints.
5. Click the name of a private endpoint.
6. Under Settings, click DNS configuration.
7. Click + Add configuration.
8. Select a Subscription, Private DNS zone, and provide a DNS zone
group and Configuration name.
9. Click Add.
10. Repeat steps 1-9 for each app and private endpoint requiring remediation.

## 2.1.18 Ensure app is integrated with a virtual network (Automated)

Level: L1

Remediate from Azure Portal
1. Go to App Services.
2. Click the name of an app.
3. Under Settings, click Networking.
4. Under Outbound traffic configuration, next to Virtual network
integration, click Not configured.
5. Click Add virtual network integration.
6. Select an existing App Service Plan connection, or select New connection and
select a subscription, virtual network, and subnet.
7. Click Connect.
8. Repeat steps 1-7 for each app requiring remediation.
Remediate from Azure CLI
For each app requiring remediation, run the following command to integrate with a
virtual network:

```text
az webapp vnet-integration add --resource-group <resource-group-name> --name <app-
name> --vnet <virtual-network-name> --subnet <subnet-name>
```

Remediate from PowerShell
For each app requiring remediation, run the following commands to integrate with a
virtual network:
Prepare parameters:

```text
$siteName = '<app-name>'
$vNetResourceGroupName = '<virtual-network-resource-group-name>' $appResourceGroupName = '<app-resource-group-name>'
$vNetName = '<virtual-network-name>'
$integrationSubnetName = '<subnet-name>'
$vNetSubscriptionId = '<subscription-guid>'
```

Check if the subnet is delegated to Microsoft.Web/serverFarms:

```text
$vnet = Get-AzVirtualNetwork -Name $vNetName -ResourceGroupName $vNetResourceGroupName
$subnet = Get-AzVirtualNetworkSubnetConfig -Name $integrationSubnetName -VirtualNetwork $vnet
Get-AzDelegation -Subnet $subnet
```

Add delegation:

```text
$subnet = Add-AzDelegation -Name "myDelegation" -ServiceName "Microsoft.Web/serverFarms" -Subnet $subnet
Set-AzVirtualNetwork -VirtualNetwork $vnet
```

Configure virtual network integration:

```text
$subnetResourceId = "/subscriptions/$vNetSubscriptionId/resourceGroups/$vNetResourceGroupName/providers/Microsoft.Network/virtualNetworks/$vNetName/subnets/$integrationSubnetName"
$app = Get-AzResource -ResourceType Microsoft.Web/sites -ResourceGroupName $appResourceGroupName -ResourceName $siteName $app.Properties.virtualNetworkSubnetId = $subnetResourceId $app.Properties.vnetRouteAllEnabled = 'true'
$app | Set-AzResource -Force
```

## 2.1.19 Ensure configuration is routed through the virtual network integration (Automated)

Level: L2

Remediate from Azure CLI
For each app requiring remediation, run the following command to route container
image pulls and content sharing through the virtual network integration:

```text
az resource update --resource-group <resource-group-name> --name <app-name> --resource-type "Microsoft.Web/sites" --set properties.vnetImagePullEnabled=true --set properties.vnetContentShareEnabled=true
```

## 2.1.20 Ensure all traffic is routed through the virtual network (Automated)

Level: L1

Remediate from Azure Portal
1. Go to App Services.
2. Click the name of an app.
3. Under Settings, click Networking.
4. Under Outbound traffic configuration, next to Virtual network
integration, click the virtual network and subnet name.
5. Under Application routing, check the box next to Outbound internet
traffic.
6. Click Apply.
7. Repeat steps 1-6 for each app requiring remediation.
Remediate from Azure CLI
For each app requiring remediation, run the following command to route all traffic
through the virtual network:

```text
az resource update --resource-group <resource-group-name> --name <app-name> --resource-type "Microsoft.Web/sites" --set properties.vnetRouteAllEnabled=true
```

## 2.1.21 Ensure cross-origin resource sharing does not allow all origins (Automated)

Level: L2

Remediate from Azure Portal
1. Go to App Service.
2. Click the name of an app.
3. Under API, click CORS.
4. Under Allowed Origins, delete the entry that equals *.
5. Specify the origins that should be allowed to make cross-origin calls.
6. Click Save.
7. Repeat steps 1-6 for each app requiring remediation.
Remediate from Azure CLI
For each app requiring remediation, run the following command:

```text
az webapp cors remove --resource-group <resource-group-name> --name <app-name> --allowed-origins "*"
```

Use the following command to specify the origins that should be allowed:

```text
az webapp cors add --resource-group <resource-group-name> --name <app-name> --allowed-origins <allowed-origins>
```

## 2.2.1 Ensure 'Java version' is currently supported (if in use) (Manual)

Level: L1

Note: No action is required if Java is not in use.
Remediate from Azure Portal
1. Go to App Services.
2. Click the name of an app.
3. Under Deployment, click Deployment slots.
4. Click the name of a deployment slot.
5. Under Settings, click Configuration.
6. In the General settings pane, for a Stack of Java, set the Major
version to a currently supported release, and set the Java web server
version to the auto-update option.
7. Click Save.
8. Click Continue.
9. Repeat steps 1-8 for each app and deployment slot requiring remediation.
Remediate from Azure CLI
Run the following command to list supported runtimes:

```text
az webapp list-runtimes
```

For each deployment slot requiring remediation, run the following command with the
appropriate parameters to update the Java version:

```text
az resource update --name web --resource-group <resource-group-name> --namespace Microsoft.Web --resource-type config --parent sites/<app-name>/slots/<deployment-
slot-name> --set properties.[javaContainer|javaContainerVersion|javaVersion|linuxFxVersion|windowsFxVersion]="<java-container|java-container-version|java-version|java-runtime-
version>"
```

## 2.2.2 Ensure 'Python version' is currently supported (if in use) (Manual)

Level: L1

Note: No action is required if Python is not in use.
Remediate from Azure Portal
1. Go to App Services.
2. Click the name of an app.
3. Under Deployment, click Deployment slots.
4. Click the name of a deployment slot.
5. Under Settings, click Configuration.
6. In the General settings pane, for a Stack of Python, set the Major
version and Minor version to a currently supported release.
7. Click Save.
8. Click Continue.
9. Repeat steps 1-8 for each app and deployment slot requiring remediation.
Remediate from Azure CLI
Run the following command to list supported runtimes:

```text
az webapp list-runtimes
```

For each deployment slot requiring remediation, run the following command with the
appropriate parameters to update the Python version:

```text
az resource update --name web --resource-group <resource-group-name> --namespace Microsoft.Web --resource-type config --parent sites/<app-name>/slots/<deployment-
slot-name> --set properties.[linuxFxVersion|windowsFxVersion]="PYTHON|<python-
version>"
```

## 2.2.3 Ensure 'PHP version' is currently supported (if in use) (Manual)

Level: L1

Note: No action is required if PHP is not in use.
Remediate from Azure Portal
1. Go to App Services.
2. Click the name of an app.
3. Under Deployment, click Deployment slots.
4. Click the name of a deployment slot.
5. Under Settings, click Configuration.
6. In the General settings pane, for a Stack of PHP, set the Major version
and Minor version to a currently supported release.
7. Click Save.
8. Click Continue.
9. Repeat steps 1-8 for each app and deployment slot requiring remediation.
Remediate from Azure CLI
Run the following command to list supported runtimes:

```text
az webapp list-runtimes
```

For each deployment slot requiring remediation, run the following command with the
appropriate parameters to update the PHP version:

```text
az resource update --name web --resource-group <resource-group-name> --namespace Microsoft.Web --resource-type config --parent sites/<app-name>/slots/<deployment-
slot-name> --set properties.[linuxFxVersion|phpVersion]="<python-runtime-version|python-version>"
```

## 2.2.4 Ensure 'Basic Authentication Publishing Credentials' are 'Disabled' (Automated)

Level: L1

CAUTION: Applying changes may cause your App Service resource to restart.
Remediate from Azure Portal
1. Go to App Services.
2. Click the name of an app.
3. Under Deployment, click Deployment slots.
4. Click the name of a deployment slot.
5. Under Settings, click Configuration.
6. In the General settings tab, under Platform settings, set SCM Basic
Auth Publishing Credentials and FTP Basic Auth Publishing
Credentials to Off.
7. Click Save.
8. Click Continue.
9. Repeat steps 1-8 for each app and deployment slot requiring remediation.
Remediate from Azure CLI
For each deployment slot requiring remediation, run the following command to disable
basic authentication for FTP:

```text
az resource update --resource-group <resource-group-name> --name ftp --namespace Microsoft.Web --resource-type basicPublishingCredentialsPolicies --parent sites/<app-name>/slots/<deployment-slot-name> --set properties.allow=false
```

For each deployment slot requiring remediation, run the following command to disable
basic authentication for SCM:

```text
az resource update --resource-group <resource-group-name> --name scm --namespace Microsoft.Web --resource-type basicPublishingCredentialsPolicies --parent sites/<app-name>/slots/<deployment-slot-name> --set properties.allow=false
```

## 2.2.5 Ensure 'FTP state' is set to 'FTPS only' or 'Disabled' (Automated)

Level: L1

Remediate from Azure Portal
1. Go to App Services.
2. Click the name of an app.
3. Under Deployment, click Deployment Slots.
4. Click the name of a deployment slot.
5. Under Settings, click Configuration.
6. In the General settings pane, under Platform settings, set FTP state
to FTPS only or Disabled.
7. Click Save.
8. Click Continue.
9. Repeat steps 1-8 for each app and deployment slot requiring remediation.
Remediate from Azure CLI
For each deployment slot requiring remediation, run the following command to set FTPS
state to FtpsOnly or Disabled:

```text
az resource update --name web --resource-group <resource-group-name> --namespace Microsoft.Web --resource-type config --parent sites/<app-name>/slots/<deployment-
slot-name> --set properties.ftpsState=<FtpsOnly|Disabled>
```

## 2.2.6 Ensure 'HTTP version' is set to '2.0' (if in use) (Automated)

Level: L1

Remediate from Azure Portal
1. Go to App Services.
2. Click the name of an app.
3. Under Deployment, click Deployment slots.
4. Click the name of a deployment slot.
5. Under Settings, click Configuration.
6. In the General settings pane, under Platform settings, set HTTP
version to 2.0.
7. Click Save.
8. Click Continue.
9. Repeat steps 1-8 for each app and deployment slot requiring remediation.
Remediate from Azure CLI
For each deployment slot requiring remediation, run the following command to enable
http20Enabled:

```text
az resource update --name web --resource-group <resource-group-name> --namespace Microsoft.Web --resource-type config --parent sites/<app-name>/slots/<deployment-
slot-name> --set properties.http20Enabled=true
```

## 2.2.7 Ensure 'HTTPS Only' is set to 'On' (Automated)

Level: L1

Remediate from Azure Portal
1. Go to App Services.
2. Click the name of an app.
3. Under Deployment, click Deployment slots.
4. Click the name of a deployment slot.
5. Under Settings, click Configuration.
6. In the General settings tab, under Platform settings, next to HTTPS
Only, select the radio button next to On.
7. Click Save.
8. Click Continue.
9. Repeat steps 1-8 for each app and deployment slot requiring remediation.
Remediate from Azure CLI
For each deployment slot requiring remediation, run the following command to enable
HTTPS Only:

```text
az resource update --resource-group <resource-group-name> --name <app-
name>/slots/<deployment-slot-name> --resource-type "Microsoft.Web/sites" --set properties.httpsOnly=true
```

Remediate from PowerShell
For each deployment slot requiring remediation, run the following command to enable
HTTPS Only:

```text
Set-AzWebAppSlot -ResourceGroupName <resource-group-name> -Name <app-name> -Slot <deployment-slot-name> -HttpsOnly $true
```

## 2.2.8 Ensure 'Minimum Inbound TLS Version' is set to '1.2' or higher (Automated)

Level: L1

Remediate from Azure Portal
1. Go to App Services.
2. Click the name of an app.
3. Under Deployment, click Deployment slots.
4. Click the name of a deployment slot.
5. Under Settings, click Configuration.
6. In the General settings pane, under Platform settings, click the drop-
down next to Minimum Inbound TLS Version and select 1.2 or higher.
7. Click Save.
8. Click Continue.
9. Repeat steps 1-8 for each app and deployment slot requiring remediation.
Remediate from Azure CLI
For each deployment slot requiring remediation, run the following command to update
the TLS version:

```text
az resource update --name web --resource-group <resource-group-name> --namespace Microsoft.Web --resource-type config --parent sites/<app-name>/slots/<deployment-
slot-name> --set properties.minTlsVersion=<1.2|1.3>
```

## 2.2.9 Ensure end-to-end TLS encryption is enabled (Automated)

Level: L1

Remediate from Azure Portal
1. Go to App Services.
2. Click the name of an app.
3. Under Deployment, click Deployment slots.
4. Click the name of a deployment slot.
5. Under Settings, click Configuration.
6. In the General settings pane, under Platform settings, next to Enable
end-to-end TLS encryption, click the radio button next to On.
7. Click Save.
8. Click Continue.
9. Repeat steps 1-8 for each app and deployment slot requiring remediation.
Remediate from Azure CLI
For each deployment slot requiring remediation, run the following command to enable
end-to-end TLS encryption:

```text
az resource update --resource-group <resource-group-name> --name <app-
name>/slots/<deployment-slot-name> --resource-type "Microsoft.Web/sites" --set properties.endToEndEncryptionEnabled=true
```

## 2.2.10 Ensure 'Remote debugging' is set to 'Off' (Automated)

Level: L1

Remediate from Azure Portal
1. Go to App Services.
2. Click the name of an app.
3. Under Deployment, click Deployment slots.
4. Click the name of a deployment slot.
5. Under Settings, click Configuration.
6. In the General settings pane, under Debugging, set Remote debugging
to Off.
7. Click Save.
8. Click Continue.
9. Repeat steps 1-8 for each app and deployment slot requiring remediation.
Remediate from Azure CLI
For each deployment slot requiring remediation, run the following command to disable
remote debugging:

```text
az resource update --name web --resource-group <resource-group-name> --namespace Microsoft.Web --resource-type config --parent sites/<app-name>/slots/<deployment-
slot-name> --set properties.remoteDebuggingEnabled=false
```

## 2.2.11 Ensure incoming client certificates are enabled and required (if in use) (Automated)

Level: L2

Remediate from Azure Portal
1. Go to App Services.
2. Click the name of an app.
3. Under Deployment, click Deployment slots.
4. Click the name of a deployment slot.
5. Under Settings, click Configuration.
6. In the General settings pane, under Incoming client certificates,
set Client certificate mode to Required.
7. Click Save.
8. Click Continue.
9. Repeat steps 1-8 for each app and deployment slot requiring remediation.
Remediate from Azure CLI
For each deployment slot requiring remediation, run the following command to enable
and require incoming client certificates:

```text
az resource update --resource-group <resource-group-name> --name <app-
name>/slots/<deployment-slot-name> --resource-type "Microsoft.Web/sites" --set properties.clientCertEnabled=true --set properties.clientCertMode=Required
```

## 2.2.12 Ensure managed identities are configured (Automated)

Level: L1

Remediate from Azure Portal
1. Go to App Services.
2. Click the name of an app.
3. Under Deployment, click Deployment slots.
4. Click the name of a deployment slot.
5. Under Settings, click Identity.
6. To add a system assigned managed identity:
1. In the System assigned pane, under Status, click On.
2. Click Save.
3. Click Yes.
7. To add a user assigned managed identity:
1. In the User assigned pane, click Add.
2. Use the filter box to search for a managed identity.
3. Select the identity.
4. Click Add.
8. Repeat steps 1-7 for each app and deployment slot requiring remediation.
Remediate from PowerShell
For each deployment slot requiring remediation, run the following command to assign a
system-assigned managed identity:

```text
Set-AzWebAppSlot -ResourceGroupName <resource-group-name> -Name <app-name> -Slot <deployment-slot-name> -AssignIdentity $true
```

## 2.2.13 Ensure public network access is disabled (Automated)

Level: L1

Remediate from Azure Portal
1. Go to App Services.
2. Click the name of an app.
3. Under Deployment, click Deployment slots.
4. Click the name of a deployment slot.
5. Under Settings, click Networking.
6. Under Inbound traffic configuration, click the text next to Public
network access.
7. Select the radio button next to Disabled.
8. Click Save.
9. Check the box to confirm the change.
10. Click Continue.
11. Repeat steps 1-10 for each app and deployment slot requiring remediation.
Remediate from Azure CLI
For each deployment slot requiring remediation, run the following command to disable
public network access:

```text
az resource update --resource-group <resource-group-name> --name <app-
name>/slots/<deployment-slot-name> --resource-type "Microsoft.Web/sites" --set properties.publicNetworkAccess=Disabled
```

## 2.2.14 Ensure deployment slot is integrated with a virtual network (Automated)

Level: L1

Remediate from Azure Portal
1. Go to App Services.
2. Click the name of an app.
3. Under Deployment, click Deployment slots.
4. Click the name of a deployment slot.
5. Under Settings, click Networking.
6. Under Outbound traffic configuration, next to Virtual network
integration, click Not configured.
7. Click Add virtual network integration.
8. Select an existing App Service Plan connection, or select New connection and
select a subscription, virtual network, and subnet.
9. Click Connect.
10. Repeat steps 1-9 for each app and deployment slot requiring remediation.

## 2.2.15 Ensure configuration is routed through the virtual network integration (Automated)

Level: L2

Remediate from Azure CLI
For each deployment slot requiring remediation, run the following command to route
container image pulls and content sharing through the virtual network integration:

```text
az resource update --resource-group <resource-group-name> --name <app-
name>/slots/<deployment-slot-name> --resource-type "Microsoft.Web/sites" --set properties.vnetImagePullEnabled=true --set properties.vnetContentShareEnabled=true
```

## 2.2.16 Ensure all traffic is routed through the virtual network (Automated)

Level: L1

Remediate from Azure Portal
1. Go to App Services.
2. Click the name of an app.
3. Under Deployment, click Deployment slots.
4. Click the name of a deployment slot.
5. Under Settings, click Networking.
6. Under Outbound traffic configuration, next to Virtual network
integration, click the virtual network and subnet name.
7. Under Application routing, check the box next to Outbound internet
traffic.
8. Click Apply.
9. Repeat steps 1-8 for each app and deployment slot requiring remediation.
Remediate from Azure CLI
For each deployment slot requiring remediation, run the following command to route all
traffic through the virtual network:

```text
az resource update --resource-group <resource-group-name> --name <app-
name>/slots/<deployment-slot-name> --resource-type "Microsoft.Web/sites" --set properties.vnetRouteAllEnabled=true
```

## 2.2.17 Ensure cross-origin resource sharing does not allow all origins (Automated)

Level: L2

Remediate from Azure Portal
1. Go to App Service.
2. Click the name of an app.
3. Under Deployment, click Deployment slots.
4. Click the name of a deployment slot.
5. Under API, click CORS.
6. Under Allowed Origins, delete the entry that equals *.
7. Specify the origins that should be allowed to make cross-origin calls.
8. Click Save.
9. Repeat steps 1-8 for each app and deployment slot requiring remediation.
Remediate from Azure CLI
For each deployment slot requiring remediation, run the following command to update
the allowed origins array to contain only the origins that should be allowed:

```text
az resource update --name web --resource-group <resource-group-name> --namespace Microsoft.Web --resource-type config --parent sites/<app-name>/slots/<deployment-
slot-name> --set properties.cors.allowedOrigins="['<allowed-origin>']"
```

## 2.3.1 Ensure 'Java version' is currently supported (if in use) (Manual)

Level: L1

Note: No action is required if Java is not in use.
Remediate from Azure Portal
1. Go to App Services or Function App.
2. Click the name of a function app.
3. Under Settings, click Configuration.
4. In the General settings pane, for a Stack of Java, set the Java Version
to a currently supported release.
5. Click Save.
6. Click Continue.
7. Repeat steps 1-6 for each function app requiring remediation.
Remediate from Azure CLI
Run the following command to list supported runtimes:

```text
az functionapp list-runtimes
```

For each function app requiring remediation, run the following command with the
appropriate parameters to update the Java version:

```text
az functionapp config set --resource-group <resource-group-name> --name <function-
app-name> [--java-container <java-container> --java-container-version <java-
container-version> --java-version <java-version>] [--linux-fx-version <java-
runtime-version>]
```

## 2.3.2 Ensure 'Python version' is currently supported (if in use) (Manual)

Level: L1

Note: No action is required if Python is not in use.
Remediate from Azure Portal
1. Go to App Services or Function App.
2. Click the name of a function app.
3. Under Settings, click Configuration.
4. In the General settings pane, for a Stack of Python, set the Python
Version to a currently supported release.
5. Click Save.
6. Click Continue.
7. Repeat steps 1-6 for each function app requiring remediation.
Remediate from Azure CLI
Run the following command to list supported runtimes:

```text
az functionapp list-runtimes
```

For each function app requiring remediation, run the following command with the
appropriate parameters to update the Python version:

```text
az functionapp config set --resource-group <resource-group-name> --name <app-name> --linux-fx-version "PYTHON|<version>"
```

## 2.3.3 Ensure 'Basic Authentication Publishing Credentials' are 'Disabled' (Automated)

Level: L1

CAUTION: Applying changes may cause your function app to restart.
Remediate from Azure Portal
1. Go to App Services or Function App.
2. Click the name of a function app.
3. Under Settings, click Configuration.
4. In the General settings pane, under Platform settings, set SCM Basic
Auth Publishing Credentials and FTP Basic Auth Publishing
Credentials to Off.
5. Click Save.
6. Click Continue.
7. Repeat steps 1-6 for each function app requiring remediation.
Remediate from Azure CLI
For each function app requiring remediation, run the following command to disable
basic authentication for FTP:

```text
az resource update --resource-group <resource-group-name> --name ftp --namespace Microsoft.Web --resource-type basicPublishingCredentialsPolicies --parent sites/<function-app-name> --set properties.allow=false
```

For each function app requiring remediation, run the following command to disable
basic authentication for SCM:

```text
az resource update --resource-group <resource-group-name> --name scm --namespace Microsoft.Web --resource-type basicPublishingCredentialsPolicies --parent sites/<function-app-name> --set properties.allow=false
```

## 2.3.4 Ensure 'FTP state' is set to 'FTPS only' or 'Disabled' (Automated)

Level: L1

Remediate from Azure Portal
1. Go to App Services or Function App.
2. Click the name of a function app.
3. Under Settings, click Configuration.
4. In the General settings pane, under Platform settings, set FTP state
to FTPS only or Disabled.
5. Click Save.
6. Click Continue.
7. Repeat steps 1-6 for each function app requiring remediation.
Remediate from Azure CLI
For each function app requiring remediation, run the following command to set FTPS
state to FtpsOnly or Disabled:

```text
az functionapp config set --resource-group <resource-group-name> --name <function-
app-name> --ftps-state <FtpsOnly|Disabled>
```

## 2.3.5 Ensure 'HTTP version' is set to '2.0' (if in use) (Automated)

Level: L1

Remediate from Azure Portal
1. Go to App Services or Function App.
2. Click the name of a function app.
3. Under Settings, click Configuration.
4. In the General settings pane, under Platform settings, set HTTP
version to 2.0.
5. Click Save.
6. Click Continue.
7. Repeat steps 1-6 for each function app requiring remediation.
Remediate from Azure CLI
For each function app requiring remediation, run the following command to enable
http20Enabled:

```text
az functionapp config set --resource-group <resource-group-name> --name <app-name> --http20-enabled true
```

## 2.3.6 Ensure 'HTTPS Only' is set to 'On' (Automated)

Level: L1

Remediate from Azure Portal
1. Go to App Services or Function App.
2. Click the name of a function app.
3. Under Settings, click Configuration.
4. In the General settings tab, under Platform settings, next to HTTPS
Only, select the radio button next to On.
5. Click Save.
6. Click Continue.
7. Repeat steps 1-6 for each function app requiring remediation.
Remediate from Azure CLI
For each function app requiring remediation, run the following command to enable
HTTPS Only:

```text
az resource update --resource-group <resource-group-name> --name <function-app-
name> --resource-type "Microsoft.Web/sites" --set properties.httpsOnly=true
```

## 2.3.7 Ensure 'Minimum Inbound TLS Version' is set to '1.2' or higher (Automated)

Level: L1

Remediate from Azure Portal
1. Go to App Services or Function App.
2. Click the name of a function app.
3. Under Settings, click Configuration.
4. In the General settings pane, under Platform settings, click the drop-
down next to Minimum Inbound TLS Version and select 1.2 or higher.
5. Click Save.
6. Click Continue.
7. Repeat steps 1-6 for each function app requiring remediation.
Remediate from Azure CLI
For each function app requiring remediation, run the following command to update the
TLS version:

```text
az functionapp config set --resource-group <resource-group-name> --name <function-
app-name> --min-tls-version <1.2|1.3>
```

## 2.3.8 Ensure end-to-end TLS encryption is enabled (Automated)

Level: L1

Remediate from Azure CLI
For each function app requiring remediation, run the following command to enable end-
to-end TLS encryption:

```text
az resource update --resource-group <resource-group-name> --name <function-app-
name> --resource-type "Microsoft.Web/sites" --set properties.endToEndEncryptionEnabled=true
```

## 2.3.9 Ensure 'Remote debugging' is set to 'Off' (Automated)

Level: L1

Remediate from Azure Portal
1. Go to App Services or Function App.
2. Click the name of a function app.
3. Under Settings, click Configuration.
4. In the General settings pane, under Debugging, set Remote debugging
to Off.
5. Click Save.
6. Click Continue.
7. Repeat steps 1-6 for each function app requiring remediation.
Remediate from Azure CLI
For each function app requiring remediation, run the following command to disable
remote debugging:

```text
az functionapp config set --resource-group <resource-group-name> --name <function-
app-name> --remote-debugging-enabled false
```

## 2.3.10 Ensure incoming client certificates are enabled and required (if in use) (Automated)

Level: L2

Remediate from Azure Portal
1. Go to App Services or Function App.
2. Click the name of a function app.
3. Under Settings, click Configuration.
4. In the General settings pane, under Incoming client certificates,
set Client certificate mode to Required.
5. Click Save.
6. Click Continue.
7. Repeat steps 1-6 for each function app requiring remediation.
Remediate from Azure CLI
For each function app requiring remediation, run the following command to enable and
require incoming client certificates:

```text
az resource update --resource-group <resource-group-name> --name <function-app-
name> --resource-type "Microsoft.Web/sites" --set properties.clientCertEnabled=true --set properties.clientCertMode=Required
```

## 2.3.11 Ensure 'App Service authentication' is set to 'Enabled' (Automated)

Level: L2

Remediate from Azure Portal
1. Go to App Services or Function App.
2. Click the name of a function app.
3. Under Settings, click Authentication.
4. If an identity provider is not configured:
1. Click Add identity provider.
2. Provide appropriate configuration for an identity provider and click Add.
5. If App Service authentication is set to Disabled:
1. Click Enable authentication.
6. Repeat steps 1-5 for each function app requiring remediation.
Remediate from Azure CLI
For each function app requiring remediation, run the following command to enable
authentication:

```text
az webapp auth update --resource-group <resource-group-name> --name <function-app-
name> --enabled true
```

Note: In order to access App Service authentication settings for an app using
the Microsoft API, the Website Contributor permission at the subscription level is
required. A custom role can be created instead of Website Contributor to provide
more specific permissions and maintain the principle of least privileged access.

## 2.3.12 Ensure managed identities are configured (Automated)

Level: L1

Remediate from Azure Portal
1. Go to App Services or Function App.
2. Click the name of a function app.
3. Under Settings, click Identity.
4. To add a system assigned managed identity:
1. In the System assigned pane, under Status, click On.
2. Click Save.
3. Click Yes.
5. To add a user assigned managed identity:
1. In the User assigned pane, click Add.
2. Use the filter box to search for a managed identity.
3. Select the identity.
4. Click Add.
6. Repeat steps 1-5 for each function app requiring remediation.
Remediate from Azure CLI
For each function app requiring remediation, run the following command to assign a
system-assigned managed identity:

```text
az functionapp identity assign --resource-group <resource-group-name> --name <function-app-name>
```

Remediate from PowerShell
For each function app requiring remediation, run the following command to assign a
system-assigned managed identity:

```text
Update-AzFunctionApp -ResourceGroupName <resource-group-name> -Name <function-app-
name> -IdentityType SystemAssigned -Force
```

## 2.3.13 Ensure public network access is disabled (Automated)

Level: L1

Remediate from Azure Portal
1. Go to App Services or Function App.
2. Click the name of a function app.
3. Under Settings, click Networking.
4. Under Inbound traffic configuration, click the text next to Public
network access.
5. Select the radio button next to Disabled.
6. Click Save.
7. Check the box to confirm the change.
8. Click Continue.
9. Repeat steps 1-8 for each function app requiring remediation.
Remediate from Azure CLI
For each function app requiring remediation, run the following command to disable
public network access:

```text
az resource update --resource-group <resource-group-name> --name <function-app-
name> --resource-type "Microsoft.Web/sites" --set properties.publicNetworkAccess=Disabled
```

## 2.3.14 Ensure function app is integrated with a virtual network (Automated)

Level: L1

Remediate from Azure Portal
1. Go to App Services or Function App.
2. Click the name of a function app.
3. Under Settings, click Networking.
4. Under Outbound traffic configuration, next to Virtual network
integration, click Not configured.
5. Click Add virtual network integration.
6. Select an existing App Service Plan connection, or select New connection and
select a subscription, virtual network, and subnet.
7. Click Connect.
8. Repeat steps 1-7 for each function app requiring remediation.
Remediate from Azure CLI
For each function app requiring remediation, run the following command to integrate
with a virtual network:

```text
az functionapp vnet-integration add --resource-group <resource-group-name> --name <function-app-name> --vnet <virtual-network-name> --subnet <subnet-name>
```

Remediate from PowerShell
For each function app requiring remediation, run the following commands to integrate
with a virtual network:
Prepare parameters:

```text
$siteName = '<app-name>'
$vNetResourceGroupName = '<virtual-network-resource-group-name>' $functionAppResourceGroupName = '<function-app-resource-group-name>'
$vNetName = '<virtual-network-name>'
$integrationSubnetName = '<subnet-name>'
$vNetSubscriptionId = '<subscription-guid>'
```

Check if the subnet is delegated to Microsoft.Web/serverFarms:

```text
$vnet = Get-AzVirtualNetwork -Name $vNetName -ResourceGroupName $vNetResourceGroupName
$subnet = Get-AzVirtualNetworkSubnetConfig -Name $integrationSubnetName -VirtualNetwork $vnet
Get-AzDelegation -Subnet $subnet
```

Add delegation:

```text
$subnet = Add-AzDelegation -Name "myDelegation" -ServiceName "Microsoft.Web/serverFarms" -Subnet $subnet
Set-AzVirtualNetwork -VirtualNetwork $vnet
```

Configure virtual network integration:

```text
$subnetResourceId = "/subscriptions/$vNetSubscriptionId/resourceGroups/$vNetResourceGroupName/providers/Microsoft.Network/virtualNetworks/$vNetName/subnets/$integrationSubnetName" $functionApp = Get-AzResource -ResourceType Microsoft.Web/sites -ResourceGroupName $functionAppResourceGroupName -ResourceName $siteName $functionApp.Properties.virtualNetworkSubnetId = $subnetResourceId $functionApp.Properties.vnetRouteAllEnabled = 'true'
$functionApp | Set-AzResource -Force
```

## 2.3.15 Ensure configuration is routed through the virtual network integration (Automated)

Level: L2

Remediate from Azure CLI
For each function app requiring remediation, run the following command to route
container image pulls and content sharing through the virtual network integration:

```text
az resource update --resource-group <resource-group-name> --name <function-app-
name> --resource-type "Microsoft.Web/sites" --set properties.vnetImagePullEnabled=true --set properties.vnetContentShareEnabled=true
```

## 2.3.16 Ensure all traffic is routed through the virtual network (Automated)

Level: L1

Remediate from Azure Portal
1. Go to App Services or Function App.
2. Click the name of a function app.
3. Under Settings, click Networking.
4. Under Outbound traffic configuration, next to Virtual network
integration, click the virtual network and subnet name.
5. Under Application routing, check the box next to Outbound internet
traffic.
6. Click Apply.
7. Repeat steps 1-6 for each function app requiring remediation.
Remediate from Azure CLI
For each function app requiring remediation, run the following command to route all
traffic through the virtual network:

```text
az resource update --resource-group <resource-group-name> --name <function-app-
name> --resource-type "Microsoft.Web/sites" --set properties.vnetRouteAllEnabled=true
```

## 2.3.17 Ensure cross-origin resource sharing does not allow all origins (Automated)

Level: L2

Remediate from Azure Portal
1. Go to App Service or Function App.
2. Click the name of a function app.
3. Under API, click CORS.
4. Under Allowed Origins, delete the entry that equals *.
5. Specify the origins that should be allowed to make cross-origin calls.
6. Click Save.
7. Repeat steps 1-6 for each function app requiring remediation.
Remediate from Azure CLI
For each function app requiring remediation, run the following command:

```text
az functionapp cors remove --resource-group <resource-group-name> --name <function-
app-name> --allowed-origins "*"
```

Use the following command to specify the origins that should be allowed:

```text
az functionapp cors add --resource-group <resource-group-name> --name <function-
app-name> --allowed-origins <allowed-origins>
```

## 2.4.1 Ensure 'Java version' is currently supported (if in use) (Manual)

Level: L1

Note: No action is required if Java is not in use.
Remediate from Azure Portal
1. Go to App Services or Function App.
2. Click the name of a function app.
3. Under Deployment, click Deployment slots.
4. Click the name of a deployment slot.
5. Under Settings, click Configuration.
6. In the General settings pane, for a Stack of Java, set the Java Version
to a currently supported release.
7. Click Save.
8. Click Continue.
9. Repeat steps 1-8 for each function app and deployment slot requiring
remediation.
Remediate from Azure CLI
Run the following command to list supported runtimes:

```text
az functionapp list-runtimes
```

For each deployment slot requiring remediation, run the following command with the
appropriate parameters to update the Java version:

```text
az resource update --name web --resource-group <resource-group-name> --namespace Microsoft.Web --resource-type config --parent sites/<function-app-
name>/slots/<deployment-slot-name> --set properties.[javaContainer|javaContainerVersion|javaVersion|linuxFxVersion]="<java-container|java-container-version|java-version|java-runtime-version>"
```

## 2.4.2 Ensure 'Python version' is currently supported (if in use) (Manual)

Level: L1

Note: No action is required if Python is not in use.
Remediate from Azure Portal
1. Go to App Services or Function App.
2. Click the name of a function app.
3. Under Deployment, click Deployment slots.
4. Click the name of a deployment slot.
5. Under Settings, click Configuration.
6. In the General settings pane, for a Stack of Python, set the Python
Version to a currently supported release.
7. Click Save.
8. Click Continue.
9. Repeat steps 1-8 for each function app and deployment slot requiring
remediation.
Remediate from Azure CLI
Run the following command to list supported runtimes:

```text
az functionapp list-runtimes
```

For each deployment slot requiring remediation, run the following command with the
appropriate parameters to update the Python version:

```text
az resource update --name web --resource-group <resource-group-name> --namespace Microsoft.Web --resource-type config --parent sites/<function-app-
name>/slots/<deployment-slot-name> --set properties.linuxFxVersion="PYTHON|<python-
version>"
```

## 2.4.3 Ensure 'Basic Authentication Publishing Credentials' are 'Disabled' (Automated)

Level: L1

CAUTION: Applying changes may cause your App Service resource to restart.
Remediate from Azure Portal
1. Go to App Services or Function App.
2. Click the name of a function app.
3. Under Deployment, click Deployment slots.
4. Click the name of a deployment slot.
5. Under Settings, click Configuration.
6. In the General settings pane, under Platform settings, set SCM Basic
Auth Publishing Credentials and FTP Basic Auth Publishing
Credentials to Off.
7. Click Save.
8. Click Continue.
9. Repeat steps 1-8 for each function app and deployment slot requiring
remediation.
Remediate from Azure CLI
For each deployment slot requiring remediation, run the following command to disable
basic authentication for FTP:

```text
az resource update --resource-group <resource-group-name> --name ftp --namespace Microsoft.Web --resource-type basicPublishingCredentialsPolicies --parent sites/<function-app-name>/slots/<deployment-slot-name> --set properties.allow=false
```

For each deployment slot requiring remediation, run the following command to disable
basic authentication for SCM:

```text
az resource update --resource-group <resource-group-name> --name scm --namespace Microsoft.Web --resource-type basicPublishingCredentialsPolicies --parent sites/<function-app-name>/slots/<deployment-slot-name> --set properties.allow=false
```

## 2.4.4 Ensure 'FTP state' is set to 'FTPS only' or 'Disabled' (Automated)

Level: L1

Remediate from Azure Portal
1. Go to App Services or Function App.
2. Click the name of a function app.
3. Under Deployment, click Deployment Slots.
4. Click the name of a deployment slot.
5. Under Settings, click Configuration.
6. In the General settings pane, under Platform settings, set FTP state
to FTPS only or Disabled.
7. Click Save.
8. Click Continue.
9. Repeat steps 1-8 for each function app and deployment slot requiring
remediation.
Remediate from Azure CLI
For each deployment slot requiring remediation, run the following command to set FTPS
state to FtpsOnly or Disabled:

```text
az resource update --name web --resource-group <resource-group-name> --namespace Microsoft.Web --resource-type config --parent sites/<function-app-
name>/slots/<deployment-slot-name> --set properties.ftpsState=<FtpsOnly|Disabled>
```

## 2.4.5 Ensure 'HTTP version' is set to '2.0' (if in use) (Automated)

Level: L1

Remediate from Azure Portal
1. Go to App Services or Function App.
2. Click the name of a function app.
3. Under Deployment, click Deployment slots.
4. Click the name of a deployment slot.
5. Under Settings, click Configuration.
6. In the General settings pane, under Platform settings, set HTTP
version to 2.0.
7. Click Save.
8. Click Continue.
9. Repeat steps 1-8 for each function app and deployment slot requiring
remediation.
Remediate from Azure CLI
For each deployment slot requiring remediation, run the following command to enable
http20Enabled:

```text
az resource update --name web --resource-group <resource-group-name> --namespace Microsoft.Web --resource-type config --parent sites/<app-name>/slots/<deployment-
slot-name> --set properties.http20Enabled=true
```

## 2.4.6 Ensure 'HTTPS Only' is set to 'On' (Automated)

Level: L1

Remediate from Azure Portal
1. Go to App Services or Function App.
2. Click the name of a function app.
3. Under Deployment, click Deployment slots.
4. Click the name of a deployment slot.
5. Under Settings, click Configuration.
6. In the General settings tab, under Platform settings, next to HTTPS
Only, select the radio button next to On.
7. Click Save.
8. Click Continue.
9. Repeat steps 1-8 for each function app and deployment slot requiring
remediation.
Remediate from Azure CLI
For each deployment slot requiring remediation, run the following command to enable
HTTPS Only:

```text
az resource update --resource-group <resource-group-name> --name <function-app-
name>/slots/<deployment-slot-name> --resource-type "Microsoft.Web/sites" --set properties.httpsOnly=true
```

## 2.4.7 Ensure 'Minimum Inbound TLS Version' is set to '1.2' or higher (Automated)

Level: L1

Remediate from Azure Portal
1. Go to App Services or Function App.
2. Click the name of a function app.
3. Under Deployment, click Deployment slots.
4. Click the name of a deployment slot.
5. Under Settings, click Configuration.
6. In the General settings pane, under Platform settings, click the drop-
down next to Minimum Inbound TLS Version and select 1.2 or higher.
7. Click Save.
8. Click Continue.
9. Repeat steps 1-8 for each function app and deployment slot requiring
remediation.
Remediate from Azure CLI
For each deployment slot requiring remediation, run the following command to update
the TLS version:

```text
az resource update --name web --resource-group <resource-group-name> --namespace Microsoft.Web --resource-type config --parent sites/<function-app-
name>/slots/<deployment-slot-name> --set properties.minTlsVersion=<1.2|1.3>
```

## 2.4.8 Ensure end-to-end TLS encryption is enabled (Automated)

Level: L1

Remediate from Azure CLI
For each deployment slot requiring remediation, run the following command to enable
end-to-end TLS encryption:

```text
az resource update --resource-group <resource-group-name> --name <function-app-
name>/slots/<deployment-slot-name> --resource-type "Microsoft.Web/sites" --set properties.endToEndEncryptionEnabled=true
```

## 2.4.9 Ensure 'Remote debugging' is set to 'Off' (Automated)

Level: L1

Remediate from Azure Portal
1. Go to App Services or Function App.
2. Click the name of a function app.
3. Under Deployment, click Deployment slots.
4. Click the name of a deployment slot.
5. Under Settings, click Configuration.
6. In the General settings pane, under Debugging, set Remote debugging
to Off.
7. Click Save.
8. Click Continue.
9. Repeat steps 1-8 for each function app and deployment slot requiring
remediation.
Remediate from Azure CLI
For each deployment slot requiring remediation, run the following command to disable
remote debugging:

```text
az resource update --name web --resource-group <resource-group-name> --namespace Microsoft.Web --resource-type config --parent sites/<function-app-
name>/slots/<deployment-slot-name> --set properties.remoteDebuggingEnabled=false
```

## 2.4.10 Ensure incoming client certificates are enabled and required (if in use) (Automated)

Level: L2

Remediate from Azure Portal
1. Go to App Services or Function App.
2. Click the name of a function app.
3. Under Deployment, click Deployment slots.
4. Click the name of a deployment slot.
5. Under Settings, click Configuration.
6. In the General settings pane, under Incoming client certificates,
set Client certificate mode to Required.
7. Click Save.
8. Click Continue.
9. Repeat steps 1-8 for each function app and deployment slot requiring
remediation.
Remediate from Azure CLI
For each deployment slot requiring remediation, run the following command to enable
and require incoming client certificates:

```text
az resource update --resource-group <resource-group-name> --name <function-app-
name>/slots/<deployment-slot-name> --resource-type "Microsoft.Web/sites" --set properties.clientCertEnabled=true --set properties.clientCertMode=Required
```

## 2.4.11 Ensure managed identities are configured (Automated)

Level: L1

Remediate from Azure Portal
1. Go to App Services or Function App.
2. Click the name of a function app.
3. Under Deployment, click Deployment slots.
4. Click the name of a deployment slot.
5. Under Settings, click Identity.
6. To add a system assigned managed identity:
1. In the System assigned pane, under Status, click On.
2. Click Save.
3. Click Yes.
7. To add a user assigned managed identity:
1. In the User assigned pane, click Add.
2. Use the filter box to search for a managed identity.
3. Select the identity.
4. Click Add.
8. Repeat steps 1-7 for each function app and deployment slot requiring
remediation.
Remediate from PowerShell
For each deployment slot requiring remediation, run the following command to assign a
system-assigned managed identity:

```text
Set-AzWebAppSlot -ResourceGroupName <resource-group-name> -Name <function-app-name> -Slot <deployment-slot-name> -AssignIdentity $true
```

## 2.4.12 Ensure public network access is disabled (Automated)

Level: L1

Remediate from Azure Portal
1. Go to App Services or Function App.
2. Click the name of a function app.
3. Under Deployment, click Deployment slots.
4. Click the name of a deployment slot.
5. Under Settings, click Networking.
6. Under Inbound traffic configuration, click the text next to Public
network access.
7. Select the radio button next to Disabled.
8. Click Save.
9. Check the box to confirm the change.
10. Click Continue.
11. Repeat steps 1-10 for each function app and deployment slot requiring
remediation.
Remediate from Azure CLI
For each deployment slot requiring remediation, run the following command to disable
public network access:

```text
az resource update --resource-group <resource-group-name> --name <function-app-
name>/slots/<deployment-slot-name> --resource-type "Microsoft.Web/sites" --set properties.publicNetworkAccess=Disabled
```

## 2.4.13 Ensure deployment slot is integrated with a virtual network (Automated)

Level: L1

Remediate from Azure Portal
1. Go to App Services or Function App.
2. Click the name of a function app.
3. Under Deployment, click Deployment slots.
4. Click the name of a deployment slot.
5. Under Settings, click Networking.
6. Under Outbound traffic configuration, next to Virtual network
integration, click Not configured.
7. Click Add virtual network integration.
8. Select an existing App Service Plan connection, or select New connection and
select a subscription, virtual network, and subnet.
9. Click Connect.
10. Repeat steps 1-9 for each function app and deployment slot requiring
remediation.

## 2.4.14 Ensure configuration is routed through the virtual network integration (Automated)

Level: L2

Remediate from Azure CLI
For each deployment slot requiring remediation, run the following command to route
container image pulls and content sharing through the virtual network integration:

```text
az resource update --resource-group <resource-group-name> --name <function-app-
name>/slots/<deployment-slot-name> --resource-type "Microsoft.Web/sites" --set properties.vnetImagePullEnabled=true --set properties.vnetContentShareEnabled=true
```

## 2.4.15 Ensure all traffic is routed through the virtual network (Automated)

Level: L1

Remediate from Azure Portal
1. Go to App Services or Function App.
2. Click the name of a function app.
3. Under Deployment, click Deployment slots.
4. Click the name of a deployment slot.
5. Under Settings, click Networking.
6. Under Outbound traffic configuration, next to Virtual network
integration, click the virtual network and subnet name.
7. Under Application routing, check the box next to Outbound internet
traffic.
8. Click Apply.
9. Repeat steps 1-8 for each function app and deployment slot requiring
remediation.
Remediate from Azure CLI
For each deployment slot requiring remediation, run the following command to route all
traffic through the virtual network:

```text
az resource update --resource-group <resource-group-name> --name <function-app-
name>/slots/<deployment-slot-name> --resource-type "Microsoft.Web/sites" --set properties.vnetRouteAllEnabled=true
```

## 2.4.16 Ensure cross-origin resource sharing does not allow all origins (Automated)

Level: L2

Remediate from Azure Portal
1. Go to App Service or Function App.
2. Click the name of a function app.
3. Under Deployment, click Deployment slots.
4. Click the name of deployment slot.
5. Under API, click CORS.
6. Under Allowed Origins, delete the entry that equals *.
7. Specify the origins that should be allowed to make cross-origin calls.
8. Click Save.
9. Repeat steps 1-8 for each function app and deployment slot requiring
remediation.
Remediate from Azure CLI
For each deployment slot requiring remediation, run the following command to update
the allowed origins array to contain only the origins that should be allowed:

```text
az resource update --name web --resource-group <resource-group-name> --namespace Microsoft.Web --resource-type config --parent sites/<function-app-
name>/slots/<deployment-slot-name> --set properties.cors.allowedOrigins="['<allowed-origin>']"
```

## 2.5 Ensure Azure Key Vaults are Used to Store Secrets (Manual)

Level: L2

Remediation has 2 steps
1. Setup the Key Vault
2. Setup the App Service to use the Key Vault
Step 1: Set up the Key Vault
Remediate from Azure CLI

```text
az keyvault create --name "<name>" --resource-group "<myResourceGroup>" --location myLocation
```

Remediate from PowerShell

```text
New-AzKeyvault -name <name> -ResourceGroupName <myResourceGroup> -Location <myLocation>
```

Step 2: Set up the App Service to use the Key Vault
Sample JSON Template for App Service Configuration:

```text
{
    //...
    "resources": [
        {
            "type": "Microsoft.Storage/storageAccounts",
            "name": "[variables('storageAccountName')]",
            //...
        },
        {
            "type": "Microsoft.Insights/components",
            "name": "[variables('appInsightsName')]",
            //...
        },
        {
            "type": "Microsoft.Web/sites",
            "name": "[variables('functionAppName')]",
            "identity": {
                "type": "SystemAssigned"
            },
            //...
            "resources": [
                {
                    "type": "config",
                    "name": "appsettings",
                    //...
                    "dependsOn": [
                        "[resourceId('Microsoft.Web/sites', variables('functionAppName'))]",
                        "[resourceId('Microsoft.KeyVault/vaults/', variables('keyVaultName'))]",
                        "[resourceId('Microsoft.KeyVault/vaults/secrets', variables('keyVaultName'), variables('storageConnectionStringName'))]",
                        "[resourceId('Microsoft.KeyVault/vaults/secrets', variables('keyVaultName'), variables('appInsightsKeyName'))]"
                    ],
                    "properties": {
                        "AzureWebJobsStorage": "[concat('@Microsoft.KeyVault(SecretUri=', reference(variables('storageConnectionStringResourceId')).secretUriWithVersion, ')')]",
                        "WEBSITE_CONTENTAZUREFILECONNECTIONSTRING": "[concat('@Microsoft.KeyVault(SecretUri=', reference(variables('storageConnectionStringResourceId')).secretUriWithVersion, ')')]",
                        "APPINSIGHTS_INSTRUMENTATIONKEY": "[concat('@Microsoft.KeyVault(SecretUri=', reference(variables('appInsightsKeyResourceId')).secretUriWithVersion, ')')]",
                        "WEBSITE_ENABLE_SYNC_UPDATE_SITE": "true"
                        //...
                    }
                },
                {
                    "type": "sourcecontrols",
                    "name": "web",
                    //...
                    "dependsOn": [
                        "[resourceId('Microsoft.Web/sites', variables('functionAppName'))]",
                        "[resourceId('Microsoft.Web/sites/config', variables('functionAppName'), 'appsettings')]"
                    ],
                }
            ]
        },
        {
            "type": "Microsoft.KeyVault/vaults",
            "name": "[variables('keyVaultName')]",
            //...
            "dependsOn": [
                "[resourceId('Microsoft.Web/sites', variables('functionAppName'))]"
            ],
            "properties": {
                //...
                "accessPolicies": [
                    {
                        "tenantId": "[reference(concat('Microsoft.Web/sites/', variables('functionAppName'), '/providers/Microsoft.ManagedIdentity/Identities/default'), '2015-08-31-PREVIEW').tenantId]",
                        "objectId": "[reference(concat('Microsoft.Web/sites/', variables('functionAppName'), '/providers/Microsoft.ManagedIdentity/Identities/default'), '2015-08-31-PREVIEW').principalId]",
                        "permissions": {
                            "secrets": [ "get" ]
                        }
                    }
                ]
            },
            "resources": [
                {
                    "type": "secrets",
                    "name": "[variables('storageConnectionStringName')]",
                    //...
                    "dependsOn": [
                        "[resourceId('Microsoft.KeyVault/vaults/', variables('keyVaultName'))]",
                        "[resourceId('Microsoft.Storage/storageAccounts', variables('storageAccountName'))]"
                    ],
                    "properties": {
                        "value": "[concat('DefaultEndpointsProtocol=https;AccountName=', variables('storageAccountName'), ';AccountKey=', listKeys(variables('storageAccountResourceId'),'2015-05-01-preview').key1)]"
                    }
                },
                {
                    "type": "secrets",
                    "name": "[variables('appInsightsKeyName')]",
                    //...
                    "dependsOn": [
                        "[resourceId('Microsoft.KeyVault/vaults/', variables('keyVaultName'))]",
                        "[resourceId('Microsoft.Insights/components', variables('appInsightsName'))]"
                    ],
                    "properties": {
                        "value": "[reference(resourceId('microsoft.insights/components/', variables('appInsightsName')), '2015-05-01').InstrumentationKey]"
                    }
                }
            ]
        }
    ]
}
```

## 2.6 Ensure App Service Environment is deployed with an internal load balancer (Automated)

Level: L2

It is not possible to change the virtual IP configuration of a deployed App Service
Environment.
When deploying an App Service Environment, next to Virtual IP, select Internal:
The endpoint is an internal load balancer (ILB ASE).

## 2.7 Ensure App Service Environment is provisioned with v3 or higher (Automated)

Level: L1

Remediate from Azure Portal
When creating an App Service Environment from the portal, after clicking + Add,
ensure that Create App Service Environment v3 is displayed.

## 2.8 Ensure App Service Environment has internal encryption enabled (Automated)

Level: L2

Remediate from Azure Portal
1. Go to App Service Environments.
2. Click the name of an App Service Environment.
3. Under Settings, click Configuration.
4. Next to Internal encryption, click the radio button next to On.
5. Click Save.
6. Click Continue.
7. Repeat steps 1-6 for each App Service Environment requiring remediation.

## 2.9 Ensure App Service Environment has TLS 1.0 and 1.1 disabled (Automated)

Level: L1

Remediate from Azure Portal
1. Go to App Service Environments.
2. Click the name of an App Service Environment.
3. Under Settings, click Configuration.
4. Next to Allow TLS 1.0 and 1.1, click the radio button next to Off.
5. Click Save.
6. Click Continue.
7. Repeat steps 1-6 for each App Service Environment requiring remediation.

## 2.10 Ensure App Service Environment has TLS cipher suite ordering configured (Automated)

Level: L1

Remediate from Azure Portal
1. Go to Resource Explorer.
2. Locate an App Service Environment from the left pane.
3. In the right pane, click Read/Write to allow editing.
4. Click Edit to edit the resource.
5. Update the clusterSettings attribute to include:

```text
{
  "name": "FrontEndSSLCipherSuiteOrder",
  "value": "TLS_AES_256_GCM_SHA384,TLS_AES_128_GCM_SHA256,TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384,TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256"
}
```

6. Click PUT to commit the change.
7. Repeat steps 1-7 for each App Service Environment requiring remediation.

## 2.11 Ensure that Logging for Azure AppService 'HTTP logs' is Enabled (Automated)

Level: L2

Remediate from Azure Portal
1. Go to App Services.
For each App Service:
2. Under Monitoring, go to Diagnostic settings.
3. To update an existing diagnostic setting, click Edit setting against the
setting. To create a new diagnostic setting, click Add diagnostic setting
and provide a name for the new setting.
4. Check the checkbox next to HTTP logs.
5. Configure a destination based on your specific logging consumption capability
(for example Stream to an event hub and then consuming with SIEM integration
for Event Hub logging).
6. Click Save.

## 3.1 Ensure Private Virtual Networks are used for Container Instances (Manual)

Level: L1

Container Instances which have been created with Public IP addresses will need to be
re-created with private IP addresses. During the initial creation of a Container Instance,
ensure that the Networking Type of "Private" is selected prior to creating the Container
Instance.

## 3.2 Ensure a Managed Identity is used for interactions with other Azure services (Manual)

Level: L1

Remediate from Azure Portal
For each Container Instance that requires an identity or credential:
1. Open the Container Instances blade.
2. Select a named container instance.
3. Click on Identity under the Settings section, then:
• For a System Assigned identity, click the System Assigned tab then set
status to On.
• For User Assigned identities, click the User Assigned tab then click the
Add button. Search for the required user managed identity, then click the
Add button at the bottom of the window.
Remediate from Azure CLI
To assign Managed Identities to Container Instances by CLI, the Managed Identity will
need to be specified at the time of creation. If a Container Instance requires a Managed
Identity, but does not already have one, it will need to be re-created with the Managed
Identity specified.
System Assigned Identity:

```text
az container create -g <MyResourceGroup> --name <MyContainerInstanceName> --image <MyImage> --assign-identity [system]
```

User Assigned Identities:

```text
az container create -g <MyResourceGroup> --name <MyContainerInstanceName> --image <MyImage> --assign-identity </subscriptions/MySubscriptionID/resourcegroups/MyResourceGroup/providers/Microsoft.ManagedIdentity/userAssignedIdentities/MyUserAssignedIdentity>
```

BOTH System and User Assigned Identities:

```text
az container create -g <MyResourceGroup> --name <MyContainerInstanceName> --image <MyImage> --assign-identity [system] </subscriptions/MySubscriptionID/resourcegroups/MyResourceGroup/providers/Microsoft.ManagedIdentity/userAssignedIdentities/MyUserAssignedIdentity>
```

## 3.3 Ensure the principle of least privilege is used when assigning roles to a Managed Identity (Manual)

Level: L1

NOTE: Remediation will vary based on the needs of your environment. Before
remediating, determine the scope and requirements of the Role Assignments necessary
for your environment: https://learn.microsoft.com/en-us/azure/active-
directory/roles/permissions-reference
Remediate from Azure Portal
For each Container Instance that uses an identity or credential:
1. Open the Container Instances blade.
2. Select a named container instance.
3. Click on Identity under the Settings section.
4. Review the System Assigned and User Assigned tabs for assigned
identities.
For a System Assigned identity, click on Azure role assignments and Add or
Remove assigned roles for appropriate restriction.
For User assigned identities, click on the name of each User assigned managed
identity, then click on Azure role assignments in the left panel to Add or Remove
assigned roles for appropriate restriction.

## 4.1 Ensure SSL is configured for CycleCloud (Manual)

Level: L1

From SSH
1. Establish a secure shell session with the Azure CycleCloud server.
2. Navigate to the CycleCloud installation directory.
3. Use a text editor (e.g. Vim, Nano, Emacs) to open the
cycle_server.properties file.
4. Edit the following properties to reflect true:

```text
webServerEnableHttps=true
webServerRedirectHttp=true
```

5. Save and exit from the text editor.
6. Restart the CycleCloud service to enable the new property definitions:

```text
/opt/cycle_server/cycle_server restart
```

## 15.1 Ensure Batch account is set to use customer-managed keys to encrypt data (Manual)

Level: L2

Remediate from Azure Portal
1. Login to Azure Portal using https://portal.azure.com
2. Navigate to Batch accounts
For each Batch account
1. Under the Settings section, click on Encryption
2. Select the Customer-managed key radio button
3. Use either Enter key URI or Select from key vault to select and set the
encryption key.
Remediate from Azure CLI

```text
# Link CMK to Batch account
az batch account set \
  --resource-group <resource_group_name> \
  --name <batch_account_name> \
  --encryption-key-identifier https://<keyvault_name>.vault.azure.net/keys/<key_name>/<Version>
```

Remediate from PowerShell

```text
Set-AzBatchAccount -ResourceGroupName <resource_group_name> -AccountName <batch_account_name> `
  -KeyVaultReferenceId "/subscriptions/<subscription_ID>/resourceGroups/<resource_group_name>/providers/Microsoft.KeyVault/vaults/<keyvault_name>" `
  -KeyVaultReferenceUrl "https://<keyvault_name>.vault.azure.net/keys/<key_name>"
```

## 15.2 Ensure Batch pools disk encryption is set enabled (Automated)

Level: L1

NOTE: Encrypted pools must be created as replacements for unencrypted pools.
Please ensure that necessary precautions are taken to backup and restore data from
persistent disk pools.
Remediate from Azure Portal
1. Navigate to Azure Batch accounts
2. Select your Batch account
3. Click Pools in the left menu
4. For each unencrypted pool, click Create new pool
5. Under Advanced settings, enable Disk encryption and select OS
disk or All disks
6. Configure all other settings to match your existing pool
7. Click Create to deploy the encrypted pool
8. Resize the old unencrypted pool to 0 nodes after verifying the new pool is
operational
Repeat steps 4-8 for each unencrypted pool
Remediate from Azure CLI
1. Get pool configuration

```text
config=$(az batch pool show --pool-id <pool-name> --query "{vmSize:vmSize,image:virtualMachineConfiguration.imageReference,nodeCount:targetDedicatedNodes}")
```

2. Create encrypted replacement

```text
az batch pool create \
    --id "<pool-name>-encrypted" \
    --vm-size $(jq -r '.vmSize' <<< "$config") \
    --image-reference "$(jq -r '.image.publisher + ":" + .image.offer + ":"
+ .image.sku + ":" + .image.version' <<< "$config")" \
    --node-count $(jq -r '.nodeCount' <<< "$config") \
    --disk-encryption-target OsDisk
```

3. Decommission old pool

```text
az batch pool resize --pool-id <pool-name> --target-dedicated-nodes 0
```

Remediate from PowerShell
1. Get pool configuration

```text
$pool = Get-AzBatchPool -Id "<pool-name>" -BatchContext $context
```

2. Create encrypted replacement

```text
$newConfig = New-Object Microsoft.Azure.Commands.Batch.Models.PSPoolConfiguration $newConfig.VirtualMachineConfiguration = $pool.VirtualMachineConfiguration.Clone() $newConfig.VirtualMachineConfiguration.DiskEncryptionConfiguration = New-Object Microsoft.Azure.Commands.Batch.Models.PSDiskEncryptionConfiguration $newConfig.VirtualMachineConfiguration.DiskEncryptionConfiguration.Targets = "OsDisk"
New-AzBatchPool -Id "<pool-name>-encrypted" -PoolConfiguration $newConfig -BatchContext $context
```

3. Decommission old pool

```text
Set-AzBatchPool -Id "<pool-name>" -TargetDedicatedComputeNodes 0 -BatchContext $context
```

Expected Output: Disk encryption Enabled

## 15.3 Ensure local authentication methods for accounts are disabled (Automated)

Level: L1

Remediate from Azure Portal
1. Login to Azure portal https://portal.azure.com
2. Navigate to Batch Accounts
For each Batch Account shown:
1. Click to open the Batch Account name
2. Under the Settings section, click on Authentication modes
3. In the main window, click the Authentication Mode drop-down list
4. Check the box for Microsoft Entra ID (or other centralized IdP)
5. (If checked) Uncheck the box for Shared Key
6. (If checked) Uncheck the box for Task Authentication Token
7. Click Save

## 15.4 Ensure Private endpoints are considered for Batch accounts (Automated)

Level: L2

Remediate from Azure Portal
1. Navigate to your Batch account
2. Under the Settings drop down, click Networking
3. Click the Private access tab
4. Click + Private endpoint
5. Configure:
• Virtual network and subnet
• DNS integration (auto-approved recommended)
• Target subresource: batchAccount
Remediate from Azure CLI

```text
az network private-endpoint create \
  --name batch-pe \
  --resource-group <rg> \
  --vnet-name <vnet> \
  --subnet <subnet> \
  --private-connection-resource-id /subscriptions/<sub-
id>/resourceGroups/<rg>/providers/Microsoft.Batch/batchAccounts/<account> \
  --group-id batchAccount \
  --connection-name batch-connection
```

## 15.5 Ensure public network access is disabled for Batch accounts (Automated)

Level: L1

Remediation Procedure
1. Login to https://portal.azure.com
2. For each Batch Account, click on the Batch account name
3. Navigate to the Settings drop-down, then click Networking.
4. Under the Public access tab, ensure that Public Network Access is set to
Disabled.
5. Click Save
Repeat for each Batch account in scope.
Remediate from Azure CLI

```text
az batch account update \
  --name <account-name> \
  --resource-group <rg-name> \
  --public-network-access Disabled
```

Remediate from PowerShell

```text
Update-AzBatchAccount -Name <account-name> -ResourceGroupName <rg-name> -PublicNetworkAccess Disabled
```

## 15.6 Ensure private DNS zones for private endpoints that connect to Batch accounts are configured. (Manual)

Level: L2

NOTE: This instruction assumes a Private Endpoint already exists for the Batch
Account, and that a Private DNS Zone has already been created.
Remediate from Azure Portal
1. Login to Azure portal https://portal.azure.com
2. Navigate to Batch accounts in the Azure portal
For each batch account perform the following:
1. Expand Settings then click on Networking
2. Click the Private access tab,
[If no Private Endpoints exist, one must be created before proceeding. Instruction for
configuring Private Endpoints on Batch Accounts can be found in the recommendation
titled "Ensure to Configure Batch accounts with private endpoints"]
For each Private endpoint perform the following:
1. Click the name of the Private Endpoint
2. Expand Settings then click on DNS Configuration
3. Click the + Add Configuration button
4. Select each field appropriately (e.g. Private DNS zone
"privatelink.batch.azure.com" - other zone names in additional information below)
and enter a custom Configuration Name if desired
5. Click the Add button then allow a moment for deployment
Refresh the DNS Configuration page, then scroll down and ensure an entry exists (e.g.
"privatelink.batch.azure.com") under the Private DNS zone column in the
Configuration entry table.

## 15.7 Ensure Diagnostics settings logs for Batch accounts are enabled (Automated)

Level: L1

Remediate from Azure Portal
1. Login to Azure portal https://portal.azure.com
2. Go to Batch Accounts
For each Batch account perform the following:
1. Expand the Monitoring section and click on Diagnostic settings
2. Click +Add diagnostic setting
3. Enter an appropriate name, then ensure that the following categories are
checked:
• ServiceLog (Tracks Batch service operations)
• AuditLog (Records management-plane activities)
4. Configure to send to a valid destination based on what is used within your tenant:
• Log Analytics workspace (Recommended for querying)
• Storage account (For long-term retention)
• Event Hub (For real-time streaming)
5. Click Save
Remediate from Azure CLI

```text
az monitor diagnostic-settings create \
  --name "<batch_logs_name>" \
  --resource $(az batch account show --name <batch_account_name> --resource-group <resource_group_name> --query id -o tsv) \
  --logs '[{"category": "AuditLog", "enabled": true}, {"category": "ServiceLog", "enabled": true}]' \
  --workspace $(az monitor log-analytics workspace show --resource-group <resource_group_name> --name <workspace_name> --query id -o tsv) \
```

Remediate from PowerShell

```text
$batchAccountId = (Get-AzBatchAccount -AccountName "<batch_account_name>" -ResourceGroupName "<resource_group_name>").Id
New-AzDiagnosticSetting -Name "BatchLogs" -ResourceId $batchAccountId -Log @(@{Category="AuditLog";Enabled=$true}, @{Category="ServiceLog";Enabled=$true}) -WorkspaceId (Get-AzOperationalInsightsWorkspace -Name "<workspace_name>").ResourceId
```

## 20.1 Ensure Virtual Machines are utilizing Managed Disks (Automated)

Level: L1

Remediate from Azure Portal
1. Using the search feature, go to Virtual Machines
2. Select the virtual machine you would like to convert
3. Select Disks in the menu for the VM
4. At the top select Migrate to managed disks
5. You may follow the prompts to convert the disk and finish by selecting Migrate
to start the process
NOTE VMs will be stopped and restarted after migration is complete.
Remediate from PowerShell

```text
Stop-AzVM -ResourceGroupName $rgName -Name $vmName -Force
ConvertTo-AzVMManagedDisk -ResourceGroupName $rgName -VMName $vmName
Start-AzVM -ResourceGroupName $rgName -Name $vmName
```

## 20.2 Ensure that 'OS and Data' disks are encrypted with Customer Managed Key (CMK) (Automated)

Level: L2

Remediate from Azure Portal
Note: Disks must be detached from VMs to have encryption changed.
1. Go to Virtual machines
2. For each virtual machine, go to Settings
3. Click on Disks
4. Click the ellipsis (...), then click Detach to detach the disk from the VM
5. Now search for Disks and locate the unattached disk
6. Click the disk then select Encryption
7. Change your encryption type, then select your encryption set
8. Click Save
9. Go back to the VM and re-attach the disk
Remediate from PowerShell

```text
$KVRGname = 'MyKeyVaultResourceGroup';
 $VMRGName = 'MyVirtualMachineResourceGroup';
 $vmName = 'MySecureVM';
 $KeyVaultName = 'MySecureVault';
 $KeyVault = Get-AzKeyVault -VaultName $KeyVaultName -ResourceGroupName $KVRGname;
 $diskEncryptionKeyVaultUrl = $KeyVault.VaultUri;
 $KeyVaultResourceId = $KeyVault.ResourceId;
 Set-AzVMDiskEncryptionExtension -ResourceGroupName $VMRGname -VMName $vmName -DiskEncryptionKeyVaultUrl $diskEncryptionKeyVaultUrl -DiskEncryptionKeyVaultId $KeyVaultResourceId;
```

NOTE: During encryption it is likely that a reboot will be required. It may take up to 15
minutes to complete the process. For Linux machines you may need to set the -
skipVmBackup parameter.

## 20.3 Ensure that 'Unattached disks' are encrypted with 'Customer Managed Key' (CMK) (Automated)

Level: L2

If data stored in the disk is no longer useful, refer to Azure documentation to delete
unattached data disks at:

```text
-https://docs.microsoft.com/en-us/rest/api/compute/disks/delete -https://docs.microsoft.com/en-us/cli/azure/disk?view=azure-cli-latest#az-disk-delete
```

If data stored in the disk is important, to encrypt the disk refer to azure documentation
at:

```text
-https://docs.microsoft.com/en-us/azure/virtual-machines/disks-enable-customer-managed-keys-portal
-https://docs.microsoft.com/en-us/rest/api/compute/disks/update#encryptionsettings
```

## 20.4 Ensure that 'Disk Network Access' is NOT set to 'Enable public access from all networks' (Automated)

Level: L1

Remediate from Azure Portal
Part A. Select the Virtual Machine to Remediate
1. Using the search bar, search for and open the Virtual Machines service.
2. Click on the name of the Virtual Machine to be remediated.
Part B. Remediate each Virtual Machine Disk individually
1. From the selected Virtual Machine resource window, expand the Settings
menu item and click Disks.
2. For each disk, click the name of the disk to open the disk resource window.
3. From the selected Disk resource window, expand the Settings menu item, and
click Networking.
Under Network access, select the radio button for either:
• Disable public access and enable private access
• Disable public and private access
Repeat Part B for each Disk attached to a VM.
Repeat Parts A and B to remediate all Disks in all VMs.
Remediate from PowerShell
To disable PublicNetworkAccess and to set a DenyAll setting for the disk's
NetworkAccessPolicy for each managed disk, run the following command:

```text
$disk = Get-AzDisk -ResourceGroupName ‘<resource group name>’ -DiskName ‘<disk
name>’
$disk.NetworkAccessPolicy = 'DenyAll'
$disk.PublicNetworkAccess = 'Disabled'
Update-AzDisk -ResourceGroup '<resource group name> -DiskName $disk.Name -Disk $disk
```

To disable PublicNetworkAccess and to set an AllowPrivate setting for the disk's
NetworkAccessPolicy for each managed disk, run the following command:

```text
$disk = Get-AzDisk -ResourceGroupName ‘<resource group name>’ -DiskName ‘<disk
name>’
$disk.NetworkAccessPolicy = 'AllowPrivate'
$disk.PublicNetworkAccess = 'Disabled'
$disk.DiskAccessId = '/subscriptions/<subscription ID>/resourceGroups/<resource group name>/providers/Microsoft.Compute/diskAccesses/<private disk access name> Update-AzDisk -ResourceGroup '<resource group name> -DiskName $disk.Name -Disk $disk
```

Remediate from Azure CLI
To configure a disk to allow private access only, run the following command making
sure you have the Disk Access ID from a private disk access end point.

```text
az disk update --name <managed disk name> --resource-group <resource group name> --network-access-policy AllowPrivate --disk-access <disk access ID>
```

To completely disable public and private access for a disk, run the following command
(still in preview) for each disk:

```text
az disk update --name <managed disk name> --resource-group <resource group name> --public-network-access Disabled --network-access-policy DenyAll
```

## 20.5 Ensure that 'Enable Data Access Authentication Mode' is 'Checked' (Automated)

Level: L1

Remediate from Azure Portal
Part A. Select the Virtual Machine to Remediate
1. Using the search bar, search for and open the Virtual Machines service.
2. Click on the name of the Virtual Machine to be remediated.
Part B. Remediate each Virtual Machine Disk individually
1. From the selected Virtual Machine resource window, expand the Settings
menu item and click Disks.
2. For each disk, click the name of the disk to open the disk resource window.
3. From the selected Disk resource window, expand the Settings menu item, and
click Disk Export.
check the checkbox next to Enable Data Access Authentication Mode.
Repeat Part B for each Disk attached to a VM.
Repeat Parts A and B to remediate all Disks in all VMs.
Remediate from PowerShell
Ensure that each disk is detached from its associated Virtual Machine before
proceeding. Once detached, run the following for each disk:

```text
$disk = Get-AzDisk -ResourceGroupName <resource_group_name> -DiskName <disk_name> $disk.DataAccessAuthMode = 'AzureActiveDirectory'
Update-AzDisk -ResourceGroup <resource_group_name> -DiskName $disk.Name -Disk $disk
```

Remediate from Azure CLI
Ensure that each disk is detached from its associated Virtual Machine before
proceeding. Once detached, run the following for each disk:

```text
az disk update --name <disk_name> --resource-group <resource_group_name> --data-access-auth-mode AzureActiveDirectory
```

## 20.6 Ensure that Only Approved Extensions Are Installed (Manual)

Level: L1

Remediate from Azure Portal
1. Go to Virtual machines.
2. For each virtual machine, go to Settings.
3. Click on Extensions + applications.
4. If there are unapproved extensions, uninstall them.
Remediate from Azure CLI
From the audit command identify the unapproved extensions, and use the below CLI
command to remove an unapproved extension attached to VM.

```text
az vm extension delete --resource-group <resourceGroupName> --vm-name <vmName> --name <extensionName>
```

Remediate from PowerShell
For each VM and each insecure extension from the Audit Procedure run the following
command.

```text
Remove-AzVMExtension -ResourceGroupName <ResourceGroupName> -Name <ExtensionName> -VMName <VirtualMachineName>
```

## 20.7 Ensure that Endpoint Protection for all Virtual Machines is installed (Manual)

Level: L2

Follow Microsoft Azure documentation to install endpoint protection from the security
center. Alternatively, you can employ your own endpoint protection tool for your OS.

## 20.8 [Legacy] Ensure that VHDs are Encrypted (Manual)

Level: L2

Remediate from Azure Portal
1. Navigate to the storage account that you wish to encrypt
2. Select encryption
3. Select the encryption type that you wish to use
If you wish to use a Microsoft-managed key (the default), you can save at this point and
encryption will be applied to the account.
If you select Customer-managed keys, it will ask for the location of the key (The
default is an Azure Key Vault) and the key name. Once these are captured, save the
configuration and the account will be encrypted using the provided key.
Remediate from Azure CLI:
Create the Key Vault

```text
az keyvault create --name <name> --resource-group <resourceGroup> --location <location> --enabled-for-disk-encryption
```

Encrypt the disk and store the key in Key Vault

```text
az vm encryption enable -g <resourceGroup> --name <name> --disk-encryption-keyvault myKV
```

Remediate from PowerShell
This process uses a Key Vault to store the keys Create the Key Vault

```text
New-AzKeyvault -name <name> -ResourceGroupName <resourceGroup> -Location <location> -EnabledForDiskEncryption
```

Encrypt the disk and store the key in Key Vault

```text
$KeyVault = Get-AzKeyVault -VaultName <name> -ResourceGroupName <resourceGroup> Set-AzVMDiskEncryptionExtension -ResourceGroupName <resourceGroup> -VMName <name> -DiskEncryptionKeyVaultUrl $KeyVault.VaultUri -DiskEncryptionKeyVaultId $KeyVault.ResourceId
```

## 20.9 Ensure only MFA enabled identities can access privileged Virtual Machine (Manual)

Level: L2

Remediate from Azure Portal
1. Log in to the Azure portal.
2. This can be remediated by enabling MFA for user, Removing user access or
Reducing access of managed identities attached to virtual machines.
• Case I : Enable MFA for users having access on virtual machines.
1. Go to Microsoft Entra ID.
2. For Per-user MFA:
1. Under Manage, click Users.
2. Click Per-user MFA.
3. For each user requiring remediation, check the box next to their
name.
4. Click Enable MFA.
5. Click Enable.
3. For Conditional Access:
1. Under Manage, click Security.
2. Under Protect, click Conditional Access.
3. Update the Conditional Access policy requiring MFA for all users,
removing each user requiring remediation from the Exclude list.
• Case II : Removing user access on a virtual machine.
1. Select the Subscription, then click on Access control (IAM).
2. Select Role assignments and search for Virtual Machine
Administrator Login or Virtual Machine User Login or any
role that provides access to log into virtual machines.
3. Click on Role Name, Select Assignments, and remove identities with no
MFA configured.
• Case III : Reducing access of managed identities attached to virtual machines.
1. Select the Subscription, then click on Access control (IAM).
2. Select Role Assignments from the top menu and apply filters on
Assignment type as Privileged administrator roles and
Type as Virtual Machines.
3. Click on Role Name, Select Assignments, and remove identities access
make sure this follows the least privileges principal.

## 20.10 Ensure Trusted Launch is enabled on Virtual Machines (Automated)

Level: L1

Note: Trusted launch on existing virtual machines (VMs) is currently not supported for
Azure Generation 1 VMs
Remediate from Azure Portal
1. Go to Virtual Machines.
2. For each VM, under Settings, click on Configuration on the left blade.
3. Under Security Type, select 'Trusted Launch Virtual Machines'.
4. Make sure Enable Secure Boot & Enable vTPM are checked.
5. Click on Apply.
Remediate from Azure CLI
Ensure that it is safe to change the state of the VM.
Run the following command to deallocate the VM:

```text
az vm deallocate --resource-group <resource-group> --name <vm>
```

Run the following command to update the VM, setting security type to TrustedLaunch
and enabling secure boot and vTPM:

```text
az vm update --resource-group <resource-group> --name <vm> --enable-secure-boot true --enable-vtpm true --security-type TrustedLaunch
```

Run the following command to restart the VM:

```text
az vm start --resource-group <resource-group> --name <vm>
```

Repeat for each VM requiring remediation.
Remediate from PowerShell
Ensure that it is safe to change the state of the VM.
Run the following command to stop the VM:

```text
Stop-AzVm -ResourceGroupName <resource-group> -Name <vm> -Force
```

Run the following command to get the VM in a resource group with a given name:

```text
$vm = Get-AzVM -ResourceGroupName <resource-group> -Name <vm>
```

Run the following command to update the VM, setting security type to TrustedLaunch
and enabling secure boot and vTPM:

```text
Update-AzVm -ResourceGroupName <resource-group> -VM $vm -EnableSecureBoot 1 -EnableVtpm 1 -SecurityType TrustedLaunch
```

Run the following command to start the VM:

```text
Start-AzVm -ResourceGroupName <resource-group> -Name <vm>
```

Repeat for each VM requiring remediation.

## 20.11 Ensure that encryption at host is enabled (Automated)

Level: L1

Note: Encryption at host must first be enabled in a subscription before it can be used for
virtual machines.
1. From Azure Portal, select the Cloud Shell icon.
2. Run the following command to set the context to the current subscription:

```text
Set-AzContext -SubscriptionId <subscription-id>
```

1. Run the following command to register the encryption at host feature for the
subscription:

```text
Register-AzProviderFeature -FeatureName "EncryptionAtHost" -ProviderNamespace "Microsoft.Compute"
```

1. Run the following command to confirm that the RegistrationState is
Registered:

```text
Get-AzProviderFeature -FeatureName "EncryptionAtHost" -ProviderNamespace "Microsoft.Compute"
```

Remediate from Azure Portal
Note: Ensure that it is safe to change the state of the VM.
1. Go to Virtual machines.
2. Click the name of a virtual machine.
3. Click Stop.
4. Click Yes.
5. Under Settings, click Disks.
6. Click Additional settings.
7. Next to Encryption at host, select Yes.
8. Click Save.
9. Click Overview.
10. Click Start.
11. Repeat steps 1-10 for each virtual machine requiring remediation.
Remediate from Azure CLI
Note: Ensure that it is safe to change the state of the VM.
Run the following command to deallocate the VM:

```text
az vm deallocate --resource-group <resource-group> --name <vm>
```

Run the following command to update the VM, enabling encryptionAtHost:

```text
az vm update --resource-group <resource-group> --name <vm> --set securityProfile.encryptionAtHost=true
```

Run the following command to restart the VM:

```text
az vm start --resource-group <resource-group> --name <vm>
```

Repeat for each VM requiring remediation.
Remediate from PowerShell
Note: Esure that it is safe to change the state of the VM.
Run the following command to stop the VM:

```text
Stop-AzVm -ResourceGroupName <resource-group> -Name <vm> -Force
```

Run the following command to get the VM in a resource group with a given name:

```text
$vm = Get-AzVM -ResourceGroupName <resource-group> -Name <vm>
```

Run the following command to update the VM, enabling encryptionAtHost:

```text
Update-AzVm -ResourceGroupName <resource-group> -VM $vm -EncryptionAtHost 1
```

Run the following command to start the VM:

```text
Start-AzVm -ResourceGroupName <resource-group> -Name <vm>
```

Repeat for each VM requiring remediation.
