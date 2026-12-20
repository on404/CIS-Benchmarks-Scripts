# Remediation steps - CIS Microsoft Azure Storage Services Benchmark v2.0.1

Text between `<` and `>` is a placeholder to replace with your own value.

## 3.1.1 Ensure soft delete on Backup vaults is Enabled (Automated)

Level: L1

Remediate from Azure Portal
1. Go to Backup vaults.
2. Click the name of a Backup vault.
3. Under Manage, click Properties.
4. Next to Soft delete, click Update.
5. Check the box next to Soft delete.
6. In the box next to Retention period, set an appropriate number of days for
deleted data to be retained, between 14 and 180, inclusive.
7. If it is appropriate for your organization, check the box next to Enable always-
on soft delete. Note: Once enabled, this setting cannot be disabled.
8. Click Update.
9. Repeat steps 1-8 for each Backup vault requiring remediation.
Remediate from Azure CLI
Run the following command to list Backup vaults:

```text
az dataprotection backup-vault list
```

For each Backup vault requiring remediation, run the following command to enable soft
delete and set an appropriate number of days for deleted data to be retained, between
14 and 180, inclusive:

```text
az dataprotection backup-vault update --resource-group <resource-group> --vault-name <backup-vault> --soft-delete-state On --retention-duration-in-days <retention-
duration>
```

Note: To enable always-on soft delete, the above command can be executed with --
soft-delete-state AlwaysOn. Once enabled, this setting cannot be disabled.

## 3.1.2 Ensure immutability for Backup vaults is Enabled (Automated)

Level: L1

Remediate from Azure Portal
1. Go to Backup vaults.
2. Click the name of a Backup vault.
3. Under Manage, click Properties.
4. Under the Immutable vault setting value, click Settings.
5. Check the box under Enable vault immutability. Note: It is not possible
to lock immutability until immutability has been enabled.
6. Click Apply.
7. If it is appropriate for your organization to lock immutability, under the
Immutable vault setting value, click Settings.
8. Click the toggle under Lock immutability for this vault to set it to
Locked.
9. Check the box next to Confirm locking immutability.
10. Click Apply.
11. Repeat steps 1-10 for each Backup vault requiring remediation.
Remediate from Azure CLI
Run the following command to list Backup vaults:

```text
az dataprotection backup-vault list
```

For each Backup vault requiring remediation, run the following command to enable vault
immutability:

```text
az dataprotection backup-vault update --resource-group <resource-group> --vault-name <backup-vault> --immutability-state Unlocked
```

Note: To lock the Backup vault immutability state, the above command can be executed
with --immutability-state Locked. Once enabled, this setting cannot be
disabled and it will not be possible to delete the vault.

## 3.1.3 Ensure backup data in Backup vaults is encrypted using customer-managed keys (CMK) (Automated)

Level: L2

Note: Once encryption is configured to use a customer-managed key, this setting
cannot be reversed.
Remediate from Azure Portal
1. Go to Backup vaults.
2. Click the name of a Backup vault.
3. Under Manage, click Properties.
4. Under Using 'Microsoft-managed keys', click Update.
5. Check the box next to Use your own key.
6. Under Encryption key, click the radio button next to Enter key URI to
provide a known key URI, or click the radio button next to Select from Key
Vault to select a key from a Key Vault.
7. If entering a key URI, provide the key URI in the text box under Key URI.
8. If selecting a key from a Key Vault, click select key from Key Vault.
1. Select Key vault or Managed HSM.
2. Select a key vault or managed HSM.
3. Select a key.
4. Click Select.
9. Select a managed identity to use for the encryption key.
10. Click Update.
11. Repeat steps 1-10 for each Backup vault.
Remediate from Azure CLI
For each Backup vault requiring remediation, run the following command to assign a
customer-managed encryption key:

```text
az dataprotection backup-vault update --resource-group <resource-group> --vault-name <backup-vault> --cmk-encryption-key-uri <cmk-uri> --cmk-encryption-state "Enabled" --cmk-identity-type "SystemAssigned"
```

Note: Use --cmk-identity-type "UserAssigned" --cmk-user-assigned-
identity-id \<user-assigned-identity-id\> with the above command to
provide a UserAssigned Identity Id.

## 3.1.4 Ensure 'Use infrastructure encryption for this vault' is enabled on Backup vaults (Automated)

Level: L2

Remediate from Azure CLI
Run the following command to create a locally redundant Backup vault with a customer-
managed encryption key and infrastructure encryption enabled:

```text
az dataprotection backup-vault create --resource-group <resource-group> --vault-name <backup-vault> --location <location> --storage-setting "[{type:'LocallyRedundant',datastore-type:'VaultStore'}]" --type "UserAssigned" --user-assigned-identities '{"<user-assigned-identity-id>":{}}' --cmk-encryption-key-uri <cmk-uri> --cmk-encryption-state Enabled --cmk-identity-type "UserAssigned" --cmk-user-assigned-identity-id <cmk-user-assigned-identity-id> --cmk-infrastructure-encryption Enabled
```

Remediate from PowerShell
Run the following commands to create a locally redundant Backup vault with a
customer-managed encryption key and infrastructure encryption enabled:

```text
$sub = "<subscription-id>"
$storagesetting = New-AzDataProtectionBackupVaultStorageSettingObject -DataStoreType VaultStore -Type LocallyRedundant
$userAssignedIdentity = @{
    "<user-assigned-identity-id>" = @{
        clientId = "<user-assigned-identity-client-id>"
        principalId = "<user-assigned-identity-principal-id>"
    }
}
$cmkIdentityId = "<cmk-user-assigned-identity-id>"
$cmkKeyUri = "<cmk-uri>"
New-AzDataProtectionBackupVault -SubscriptionId $sub -ResourceGroupName <resource-
group> -VaultName <backup-vault> -Location <location> -StorageSetting $storagesetting -IdentityType UserAssigned -UserAssignedIdentity $userAssignedIdentity -CmkEncryptionState Enabled -CmkIdentityType UserAssigned -CmkUserAssignedIdentityId $cmkIdentityId -CmkEncryptionKeyUri $cmkKeyUri -CmkInfrastructureEncryption Enabled
```

## 3.1.5 Ensure 'Cross Region Restore' is set to 'Enabled' on Backup vaults (Automated)

Level: L2

Remediate from Azure Portal
1. Go to Backup vaults.
2. Click the name of a Backup vault.
3. Under Manage, click Properties.
4. Under Vault Settings, next to Cross Region Restore, click Update.
5. Click the toggle switch under Cross Region Restore to set it to Enable.
6. Click Apply.
7. Repeat steps 1-6 for each Backup vault requiring remediation.
Remediate from Azure CLI
For each Backup vault requiring remediation, run the following command to enable
cross region restore:

```text
az dataprotection backup-vault update --resource-group <resource-group> --vault-name <backup-vault> --cross-region-restore-state Enabled
```

Remediate from PowerShell
For each Backup vault requiring remediation, run the following command to enable
cross region restore:

```text
Update-AzDataProtectionBackupVault -ResourceGroupName <resource-group> -VaultName <backup-vault> -CrossRegionRestoreState Enabled
```

## 3.1.6 Ensure 'Cross Subscription Restore' is set to 'Disabled' or 'Permanently Disabled' on Backup vaults (Automated)

Level: L1

Remediate from Azure Portal
1. Go to Backup vaults.
2. Click the name of a Backup vault.
3. Under Manage, click Properties.
4. Under Vault Settings, next to Cross Subscription Restore, click Update.
5. Select the radio button next to Disable Cross Subscription Restore or
Permanently disable Cross Subscription Restore on this
vault.
6. If selecting to permanently disable cross subscription restore, check the box next
to Are you sure you want to permanently disable Cross
Subscription Restore? Once disabled, it cannot be re-
enabled.
7. Click Update.
8. Repeat steps 1-7 for each Backup vault requiring remediation.
Remediate from Azure CLI
For each Backup vault requiring remediation, run the following command to disable
cross subscription restore:

```text
az dataprotection backup-vault update --resource-group <resource-group> --vault-name <backup-vault> --cross-subscription-restore-state Disabled
```

Note: Use --cross-subscription-restore-state PermanentlyDisabled
with the above command to permanently disable cross subscription restore.
Remediate from PowerShell
For each Backup vault requiring remediation, run the following command to disable
cross subscription restore:

```text
Update-AzDataProtectionBackupVault -ResourceGroupName <resource-group> -VaultName <backup-vault> -CrossSubscriptionRestoreState Disabled
```

Note: Use -CrossSubscriptionRestoreState PermanentlyDisabled with the
above command to permanently disable cross subscription restore.

## 3.2.1 Ensure soft delete on Recovery Services vaults is Enabled (Automated)

Level: L1

Remediate from Azure Portal
1. Go to Recovery Services vaults.
2. Click the name of a Recovery Services vault.
3. Under Settings, click Properties.
4. Under Soft Delete and security settings, click Update.
5. Check the box next to Enable soft delete for cloud workloads.
6. Check the box next to Enable soft delete and security settings
for hybrid workloads.
7. In the box next to Soft delete retention period, set an appropriate
number of days for deleted data to be retained, between 14 and 180, inclusive.
8. If it is appropriate for your organization, check the box next to Enable always-
on soft delete. Note: Once enabled, this setting cannot be disabled.
9. If enabling always-on soft delete, check the box next to Confirm enabling
always-on soft delete.
10. Click Update.
11. Repeat steps 1-10 for each Recovery Services vault requiring remediation.
Remediate from Azure CLI
Run the following command to list Recovery Services vaults:

```text
az backup vault list
```

For each Recovery Services vault requiring remediation, run the following command to
enable soft delete and set an appropriate number of days for deleted data to be
retained, between 14 and 180, inclusive:

```text
az backup vault backup-properties set --resource-group <resource-group> --name <recovery-services-vault> --soft-delete-feature-state Enable --hybrid-backup-security-features Enable --soft-delete-duration <retention-duration>
```

Note: To enable always-on soft delete, the above command can be executed with --
soft-delete-feature-state AlwaysOn. Once enabled, this setting cannot be
disabled.

## 3.2.2 Ensure immutability for Recovery Services vaults is Enabled (Automated)

Level: L1

Remediate from Azure Portal
1. Go to Recovery Services vaults.
2. Click the name of a Recovery Services vault.
3. Under Settings, click Properties.
4. Under Immutable vault, click Settings.
5. Check the box under Enable vault immutability. Note: It is not possible
to lock immutability until immutability has been enabled.
6. Click Apply.
7. If it is appropriate for your organization to lock immutability, under Immutable
vault, click Settings.
8. Click the toggle under Lock immutability for this vault to set it to
Locked.
9. Check the box next to Confirm locking immutability.
10. Click Apply.
11. Repeat steps 1-10 for each Recovery Services vault requiring remediation.
Remediate from Azure CLI
Run the following command to list Recovery Services vaults:

```text
az backup vault list
```

For each Recovery Services vault requiring remediation, run the following command to
enable vault immutability:

```text
az backup vault update --resource-group <resource-group> --name <recovery-services-
vault> --immutability-state Unlocked
```

Note: To lock the Recovery Services vault immutability state, the above command can
be executed with --immutability-state Locked. Once enabled, this setting
cannot be disabled and it will not be possible to delete the vault.

## 3.2.3 Ensure backup data in Recovery Services vaults is encrypted using customer-managed keys (CMK) (Automated)

Level: L2

Note: Once encryption is configured to use a customer-managed key, this setting
cannot be reversed.
Remediate from Azure Portall
1. Go to Recovery Services vaults.
2. Click the name of a Recovery Services vault.
3. Under Settings, click Properties.
4. Under Encryption Settings, click Update.
5. Check the box next to Use your own key.
6. Under Encryption key, click the radio button next to Enter key URI to
provide a known key URI, or click the radio button next to Select from Key
Vault to select a key from a Key Vault.
7. If entering a key URI, provide the key URI in the text box under Key URI.
8. If selecting a key from a Key Vault, click select key from Key Vault.
1. Select Key vault or Managed HSM.
2. Select a key vault or managed HSM.
3. Select a key.
4. Click Select.
9. Select a managed identity to use for the encryption key.
10. Click Update.
11. Repeat steps 1-10 for each Recovery Services vault.
Remediate from Azure CLI
For each Recovery Services vault requiring remediation, run the following command to
assign a customer-managed encryption key:

```text
az backup vault encryption update --resource-group <resource-group> --name <recovery-services-vault> --encryption-key-id <cmk-uri> --mi-system-assigned
```

Note: Use --mi-user-assigned with the above command to provide a
UserAssigned Identity Id.
Remediate from PowerShell
For each Recovery Services vault requiring remediation, run the following command to
assign a customer-managed encryption key:

```text
Set-AzRecoveryServicesVaultProperty -VaultId <recovery-services-vault-id> -EncryptionKeyId <cmk-uri> -UseSystemAssignedIdentity $true
```

Note: Use -UseSystemAssignedIdentity $false with the above command and -
UserAssignedIdentity to provide a UserAssigned Identity Id.

## 3.2.4 Ensure 'Use infrastructure encryption for this vault' is enabled on Recovery Services vaults (Automated)

Level: L2

Remediate from Azure Portal
After configuring a customer-managed key for encryption, next to Infrastructure
Encryption, click the radio button next to Enabled.
Remediate from Azure CLI
For each Recovery Services vault requiring remediation, run the following command to
assign a customer-managed encryption key and enable infrastructure encryption:

```text
az backup vault encryption update --resource-group <resource-group> --name <recovery-services-vault> --encryption-key-id <cmk-uri> --mi-system-assigned --infrastructure-encryption Enabled
```

Note: Use --mi-user-assigned with the above command to provide a
UserAssigned Identity Id.
Remediate from PowerShell
For each Recovery Services vault requiring remediation, run the following command to
assign a customer-managed encryption key and enable infrastructure encryption:

```text
Set-AzRecoveryServicesVaultProperty -VaultId <recovery-services-vault-id> -EncryptionKeyId <cmk-uri> -UseSystemAssignedIdentity $true -InfrastructureEncryption
```

Note: Use -UseSystemAssignedIdentity $false with the above command and -
UserAssignedIdentity to provide a UserAssigned Identity Id.

## 3.2.5 Ensure public network access on Recovery Services vaults is Disabled (Automated)

Level: L1

Remediate from Azure Portal
1. Go to Recovery Services vaults.
2. Click the name of a vault.
3. Under Settings, click Networking.
4. Under Public access, click the radio button next to Deny.
5. Click Apply.
6. Repeat steps 1-5 for each Recovery Services vault requiring remediation.
Remediate from Azure CLI
For each Recovery Services vault requiring remediation, run the following command to
disable public network access:

```text
az backup vault update --resource-group <resource-group> --name <recovery-services-
vault> --public-network-access Disable
```

Remediate from PowerShell
For each Recovery Services vault requiring remediation, run the following command to
disable public network access:

```text
Update-AzRecoveryServicesVault -ResourceGroupName <resource-group> -Name <recovery-
services-vault> -PublicNetworkAccess "Disabled"
```

## 3.2.6 Ensure 'Cross Region Restore' is set to 'Enabled' on Recovery Services vaults (Automated)

Level: L2

Remediate from Azure Portal
1. Go to Recovery Services vaults.
2. Click the name of a Recovery Services vault.
3. Under Settings, click Properties.
4. Under Backup Configuration, click Update.
5. Next to Cross Region Restore, select the radio button next to Enabled.
6. Click Apply.
7. Repeat steps 1-6 for each Recovery Services vault requiring remediation.
Remediate from Azure CLI
For each Recovery Services vault requiring remediation, run the following command to
enable cross region restore:

```text
az backup vault update --resource-group <resource-group> --name <recovery-services-
vault> --cross-region-restore-flag Enabled
```

Remediate from PowerShell
Run the following command to get the Recovery Services vault in a resource group with
a given name:

```text
$vault = Get-AzRecoveryServicesVault -ResourceGroupName <resource-group> -Name <recovery-services-vault>
```

Run the following command to enable cross region restore:

```text
Set-AzRecoveryServicesBackupProperty -Vault $vault -EnableCrossRegionRestore
```

Repeat for each Recovery Services vault requiring remediation.

## 3.2.7 Ensure 'Cross Subscription Restore' is set to 'Disabled' or 'Permanently Disabled' on Recovery Services vaults (Automated)

Level: L1

Remediate from Azure Portal
1. Go to Recovery Services vaults.
2. Click the name of a Recovery Services vault.
3. Under Settings, click Properties.
4. Under Cross Subscription Restore, click Update.
5. Select the radio button next to Disable Cross Subscription Restore or
Permanently disable Cross Subscription Restore on this
vault.
6. If selecting to permanently disable cross subscription restore, check the box next
to Are you sure you want to permanently disable Cross
Subscription Restore? Once disabled, it cannot be re-
enabled.
7. Click Update.
8. Repeat steps 1-7 for each Recovery Services vault requiring remediation.
Remediate from Azure CLI
For each Recovery Services vault requiring remediation, run the following command to
disable cross subscription restore:

```text
az backup vault update --resource-group <resource-group> --name <recovery-services-
vault> --cross-subscription-restore-state Disable
```

Note: Use --cross-subscription-restore-state PermanentlyDisable with
the above command to permanently disable cross subscription restore.
Remediate from PowerShell
For each Recovery Services vault requiring remediation, run the following command to
disable cross subscription restore:

```text
Update-AzRecoveryServicesVault -ResourceGroupName <resource-group> -Name <rescovery-services-vault> -CrossSubscriptionRestoreState Disabled
```

Note: Use -CrossSubscriptionRestoreState PermanentlyDisabled with the
above command to permanently disable cross subscription restore.

## 3.2.8 Ensure private endpoints are configured for Recovery Services Vaults (Automated)

Level: L2

Remediate from Azure Portal
Note: A primary private endpoint can only be created on a vault with no registered or
previously protected items. If the vault already has protected items, provision a new
vault and configure a private endpoint before migrating workloads to it.
1. In the Azure portal, navigate to Recovery Services vaults and select the
vault.
2. Under Settings, select Networking.
3. On the Private access tab, select + Private endpoint.
4. On the Basics tab, provide a name for the private endpoint and confirm the
Region matches the vault's region.
5. On the Resource tab, set Resource type to
Microsoft.RecoveryServices/vaults, set Resource to the vault name,
and set Target sub-resource to AzureBackup.
6. On the Virtual network tab, select the virtual network and subnet where the
private endpoint will be deployed.
7. On the DNS tab, select Yes for Integrate with private DNS zone to
automatically create and link the required DNS zones, or select No and add the
required DNS records manually.
8. Select Review + create, then select Create.
9. If the connection is not auto-approved (non-owner scenario), navigate to
Private endpoint connections on the vault and select Approve for the
pending connection.
Remediate from Azure CLI
Note: A primary private endpoint can only be created on a vault with no registered or
previously protected items.
1. Create the private endpoint with --group-id AzureBackup:

```text
az network private-endpoint create --name <private-endpoint-name> --resource-group <resource-group-name> --vnet-name <vnet-name> --subnet <subnet-name> --private-connection-resource-id /subscriptions/<subscription-id>/resourceGroups/<resource-
group-name>/providers/Microsoft.RecoveryServices/vaults/<vault-name> --group-id AzureBackup --connection-name <connection-name>
```

2. Check the connection state:

```text
az network private-endpoint-connection list --id /subscriptions/<subscription-
id>/resourceGroups/<resource-group-
name>/providers/Microsoft.RecoveryServices/vaults/<vault-name>
```

3. If properties.privateLinkServiceConnectionState.status is
Pending, approve the connection:

```text
az network private-endpoint-connection approve --id <private-endpoint-connection-
id>
```

## 4.1 Ensure 'Key encryption key' is set to a customer-managed key for Azure Managed Lustre file systems (Automated)

Level: L2

To create an Azure Managed Lustre file system that uses a customer-managed
encryption key:
Remediate from Azure Portal
1. Go to Azure Managed Lustre.
2. Click + Create.
3. Provide the required information on the Basics tab.
4. Configure the Advanced tab if necessary.
5. Click the Disk encryption keys tab.
6. Next to Disk encryption key type, select the radio button next to
Customer managed.
7. Next to Key vault, key and version, click Select or create a key
vault, key, or version.
8. Select a key vault, key, and version.
9. Click Select.
10. Next to User assigned identities, click Add user assigned
managed identities.
11. In the filter box, type to filter by identity name and/or resource group name.
12. Check the box next to a managed identity.
13. Click Add.
14. Click Review + create.
15. Click Create.
Remediate from Azure CLI
Run the following command to create an Azure Managed Lustre file system with a
customer-managed encryption key:

```text
az amlfs create --resource-group <resource-group> --name <file-system> --sku <sku> --storage-capacity <size-in-tib> --zones [<availability-zone>] --maintenance-window "{dayOfWeek:<day>,timeOfDayUtc:'<time>'}" --mi-user-assigned "<user-assigned-
identity-id>" --filesystem-subnet "<subnet-id>" --encryption-setting "{'keyUrl': '<key-url>', 'sourceVault': {'id': '<key-vault>'}}"
```

Remediate from PowerShell
Run the following command to install the Az.StorageCache module:

```text
Install-Module Az.StorageCache
```

Enter Y when prompted.
Run the following command to create an Azure Manage Lustre file system with a
customer-managed encryption key:

```text
New-AzStorageCacheAmlFileSystem -ResourceGroupName <resource-group> -Name <file-
system> -Location <location> -MaintenanceWindowDayOfWeek '<day>' -MaintenanceWindowTimeOfDayUtc "<time>" -FilesystemSubnet "<subnet-id>" -SkuName "<sku>" -StorageCapacityTiB <size-in-tib> -Zone <availability-zone> -IdentityType 'UserAssigned' -IdentityUserAssignedIdentity @{"<user-assigned-identity-id>" = @{}} -KeyEncryptionKeyUrl "<key-url>" -SourceVaultId "<key-vault>"
```

## 7.1.1 Ensure root squash for NFS file shares is configured (Microsoft.FileShares) (Automated)

Level: L1

Remediate from Azure Portal
1. In the Azure portal, search for and select File shares.
2. Select the NFS file share to remediate.
3. Under Settings, select Configuration.
4. Set Root squash to Root squash.
5. Select Save.
6. Repeat for each file share requiring remediation.
Remediate from Azure CLI
If the file shares extension is not installed, add it:

```text
az extension add --name fileshares
```

For each file share requiring remediation, run:

```text
az fileshare update --resource-group <resource-group> --name <file-share-name> --root-squash RootSquash
```

Remediate from Azure PowerShell
If the Az.FileShare module is not installed, install it:

```text
Install-Module -Name Az.FileShare -Repository PSGallery
```

For each file share requiring remediation, run:

```text
Update-AzFileShare -ResourceName <file-share-name> -ResourceGroupName <resource-
group> -NfProtocolPropertyRootSquash RootSquash
```

## 7.1.2 Ensure encryption in transit is required for File Shares (Microsoft.FileShares) (Automated)

Level: L1

Remediate from Azure Portal
1. In the Azure portal, search for and select File shares.
2. Select the NFS file share to remediate.
3. Under the share's Settings, select Configuration.
4. Set Encryption in transit to Enabled.
5. Select Save.
6. Repeat for each file share requiring remediation.
Remediate from Azure CLI
If the file share extension is not installed, add it:

```text
az extension add --name fileshare
```

For each file share requiring remediation, run:

```text
az fileshare update --resource-group <resource-group> --name <file-share-name> --encryption-in-transit-required Enabled
```

Remediate from PowerShell
If the Az.FileShare module is not installed, install it:

```text
Install-Module -Name Az.FileShare -Repository PSGallery
```

For each file share requiring remediation, run:

```text
Update-AzFileShare -ResourceName <file-share-name> -ResourceGroupName <resource-
group> -EncryptionInTransitRequired Enabled
```

## 7.1.3 Ensure 'Public Endpoint Access' for File Shares is restricted to selected virtual networks (Microsoft.FileShares) (Automated)

Level: L1

Remediate from Azure Portal
1. In the Azure portal, search for and select File shares.
2. Select the NFS file share to remediate.
3. Under the share's Settings, select Networking.
4. Set Public network access to Enabled from selected virtual
networks, then add the virtual networks and subnets allowed to reach the
share.
5. Select Save.
6. Repeat for each file share requiring remediation.
Remediate from Azure CLI
If the file share extension is not installed, add it:

```text
az extension add --name fileshare
```

For each file share requiring remediation, run:

```text
az fileshare update --resource-group <resource-group> --name <file-share-name> --allowed-subnets <subnet-resource-id>
```

Remediate from PowerShell
If the Az.FileShare module is not installed, install it:

```text
Install-Module -Name Az.FileShare -Repository PSGallery
```

For each file share requiring remediation, run:

```text
Update-AzFileShare -ResourceName <file-share-name> -ResourceGroupName <resource-
group> -AllowedSubnet <subnet-resource-id>
```

## 7.1.4 Ensure 'Public Endpoint Access' is set to 'Disabled' for File Shares (Microsoft.FileShares) (Automated)

Level: L2

Remediate from Azure Portal
1. In the Azure portal, search for and select File shares.
2. Select the NFS file share to remediate.
3. Under the share's Settings, select Networking.
4. Set Public endpoint access to Disabled.
5. Select Save.
6. Repeat for each file share requiring remediation.
Remediate from Azure CLI
If the file share extension is not installed, add it:

```text
az extension add --name fileshare
```

For each file share requiring remediation, run:

```text
az fileshare update --resource-group <resource-group> --name <file-share-name> --public-network-access Disabled
```

Remediate from PowerShell
If the Az.FileShare module is not installed, install it:

```text
Install-Module -Name Az.FileShare -Repository PSGallery
```

For each file share requiring remediation, run:

```text
Update-AzFileShare -ResourceName <file-share-name> -ResourceGroupName <resource-
group> -PublicNetworkAccess Disabled
```

## 7.1.5 Ensure private endpoints are configured for File Shares (Microsoft.FileShares) (Automated)

Level: L2

Remediate from Azure Portal
1. In the Azure portal, search for and select File shares.
2. Select the NFS file share to remediate.
3. Under the share's Settings, select Networking, then select + Create
private endpoint.
4. Choose the target sub-resource FileShare, select the virtual network and
subnet, and enable Private DNS Integration
(privatelink.file.core.windows.net).
5. Select Add, then complete the wizard with Review + create and Create.
6. Repeat for each file share requiring remediation.
Remediate from Azure CLI
If the file share extension is not installed, add it:

```text
az extension add --name fileshare
```

For each file share requiring remediation, create a private endpoint targeting the share
(group ID FileShare):

```text
az network private-endpoint create --resource-group <resource-group> --name <private-endpoint-name> --vnet-name <vnet-name> --subnet <subnet-name> --private-connection-resource-id <file-share-resource-id> --group-id FileShare --connection-name <connection-name>
```

Then integrate the privatelink.file.core.windows.net private DNS zone and
add an A record for the share's host-name prefix.
Remediate from PowerShell
If the Az.FileShare module is not installed, install it:

```text
Install-Module -Name Az.FileShare -Repository PSGallery
```

For each file share requiring remediation, run:

```text
$connection = New-AzPrivateLinkServiceConnection -Name <connection-name> -PrivateLinkServiceId <file-share-resource-id> -GroupId FileShare
New-AzPrivateEndpoint -Name <private-endpoint-name> -ResourceGroupName <resource-
group> -Location <region> -Subnet <subnet-object> -PrivateLinkServiceConnection $connection
```

Then configure the privatelink.file.core.windows.net private DNS zone and
A record.

## 7.2.1 Ensure soft delete for Azure File Shares is Enabled (Classic File Shares) (Automated)

Level: L1

Remediate from Azure Portal
1. Go to Storage Accounts.
2. For each storage account with file shares, under Data storage, click File
shares.
3. Under File share settings, click the value next to Soft delete.
4. Under Soft delete for all file shares, click the toggle to set it to
Enabled.
5. Under Retention policies, set an appropriate number of days to retain soft
deleted data between 7 and 365, inclusive.
6. Click Save.
Remediate from Azure CLI
For each storage account requiring remediation, run the following command to enable
soft delete for file shares and set an appropriate number of days for deleted data to be
retained, between 7 and 365, inclusive:

```text
az storage account file-service-properties update --account-name <storage-account> --enable-delete-retention true --delete-retention-days <retention-days>
```

Remediate from PowerShell
For each storage account requiring remediation, run the following command to enable
soft delete for file shares and set an appropriate number of days for deleted data to be
retained, between 7 and 365, inclusive:

```text
Update-AzStorageFileServiceProperty -ResourceGroupName <resource-group> -AccountName <storage-account> -EnableShareDeleteRetentionPolicy $true -ShareRetentionDays <retention-days>
```

## 7.2.2 Ensure 'SMB channel encryption' is set to 'AES-256-GCM' or higher for SMB file shares (Classic File Shares) (Automated)

Level: L1

Remediate from Azure Portal
1. Go to Storage accounts.
2. Click the name of a storage account.
3. Under Data storage, click File shares.
4. Under File share settings, click the link next to Security.
5. If Profile is set to Maximum compatibility, click the drop-down menu and
select Maximum security or Custom.
6. If selecting Custom, under SMB channel encryption, uncheck the boxes
next to AES-128-CCM and AES-128-GCM.
7. Click Save.
8. Repeat steps 1-7 for each storage account requiring remediation.
Remediate from Azure CLI
For each storage account requiring remediation, run the following command to set the
SMB channel encryption:

```text
az storage account file-service-properties update --resource-group <resource-group> --account-name <storage-account> --channel-encryption AES-256-GCM
```

Remediate from PowerShell
For each storage account requiring remediation, run the following command to set the
SMB channel encryption:

```text
Update-AzStorageFileServiceProperty -ResourceGroupName <resource-group> -StorageAccountName <storage-account> -SmbChannelEncryption AES-256-GCM
```

## 7.2.3 Ensure 'SMB protocol version' is set to 'SMB 3.1.1' or higher for SMB file shares (Classic File Shares) (Automated)

Level: L1

Remediate from Azure Portal
1. Go to Storage accounts.
2. Click the name of a storage account.
3. Under Data storage, click File shares.
4. Under File share settings, click the link next to Security.
5. If Profile is set to Maximum compatibility, click the drop-down menu and
select Maximum security or Custom.
6. If selecting Custom, under SMB protocol versions, uncheck the boxes next
to SMB 2.1 and SMB 3.0.
7. Click Save.
8. Repeat steps 1-7 for each storage account requiring remediation.
Remediate from Azure CLI
For each storage account requiring remediation, run the following command to set the
SMB protocol version:

```text
az storage account file-service-properties update --resource-group <resource-group> --account-name <storage-account> --versions SMB3.1.1
```

Remediate from PowerShell
For each storage account requiring remediation, run the following command to set the
SMB protocol version:

```text
Update-AzStorageFileServiceProperty -ResourceGroupName <resource-group> -StorageAccountName <storage-account> -SmbProtocolVersion SMB3.1.1
```

## 7.2.4 Ensure root squash for NFS file shares is configured (Classic File Shares) (Automated)

Level: L1

Remediate from Azure Portal
1. Go to Storage accounts.
2. For each storage account with NFS file shares, under Data storage, click
File shares.
3. Click the name of an NFS file share.
4. Click Properties.
5. Under ROOT SQUASH, select Root Squash from the drop-down menu.
6. Click Save.
7. Repeat steps 1-6 for each NFS file share requiring remediation in each storage
account.
Remediate from Azure CLI
For each NFS file share requiring remediation, run the following command to enable
root squash:

```text
az storage share-rm update --resource-group <resource-group> --storage-account <storage-account> --name <nfs-file-share> --root-squash RootSquash
```

Remediate from PowerShell
For each NFS file share requiring remediation, run the following command to enable
root squash:

```text
Update-AzRmStorageShare -ResourceGroupName <resource-group> -StorageAccountName <storage-account> -Name <nfs-file-share> -RootSquash RootSquash
```

## 9.1 Ensure 'Encryption key source' is set to 'Customer Managed Key' for Azure NetApp Files accounts (Automated)

Level: L2

Remediate from Azure Portal
1. Go to Azure NetApp Files.
2. Click the name of a NetApp account.
3. Under Azure NetApp Files, click Encryption.
4. Next to Encryption key source, click the radio button next to Customer
Managed Key.
5. Next to Encryption key, click the radio button next to Enter key URI to
provide a known key URI, or click the radio button next to Select from key
vault to select a key from a key vault.
6. If entering a key URI, provide the key URI in the text box next to Key URI.
7. If selecting a key from a key vault, click Select a key vault and key.
1. From the drop-down menu next to Key vault, select a key vault.
2. From the drop-down menu next to Key, select a key.
3. Click Select.
8. Next to Identity type, click the radio button next to System-assigned to
use a system-assigned managed identity, or click the radio button next to User-
assigned to use a user-assigned managed identity.
9. If selecting a user-assigned managed identity, next to User-assigned
identity, click Select an identity.
1. In the filter box, type to filter by identity name and/or resource group name.
2. Check the box next to a managed identity.
3. Click Add.
10. Click Save.
11. Repeat steps 1-10 for each NetApp Files account.
Remediate from Azure CLI
For each NetApp Files account requiring remediation, run the following command to
assign a customer-managed encryption key:

```text
az netappfiles account update --resource-group <resource-group> --account-name <netapp-files-account> --key-source Microsoft.KeyVault --key-name <key-name> --key-vault-uri <key-vault-uri> --keyvault-resource-id <key-vault-resource-id> --identity-type SystemAssigned
```

Note: Use --identity-type UserAssigned --user-assigned-identity
\<user-assigned-identity-id\> with the above command to provide a
UserAssigned Identity Id.

## 10.1 Ensure 'Allowed Protocols' for shared access signature (SAS) tokens is set to 'HTTPS Only' (Manual)

Level: L1

Remediate from Azure Portal
If SAS have been created to allow HTTP and were created with a stored access policy
(SAP), the SAS can be revoked by deleting the SAP or updating the SAP expiration
time to a time in the past:
1. Go to Storage accounts.
2. Click on a storage account.
3. Under Data storage, click Containers.
4. Click the three dots next to a container.
5. Click Access policy.
6. Click the three dots next to an access policy.
7. Click Delete.
8. Click Save.
9. Repeat steps 1-8 as needed to revoke SAS created with SAP.
If SAS have been created to allow HTTP and were not created with a SAP, the SAS can
be revoked by regenerating the storage account access keys:
Note: Regenerating access keys can affect any applications or Azure services that are
dependent on the storage account key.
1. Go to Storage accounts.
2. Click on a storage account.
3. Under Security + networking, click Access keys.
4. Next to each key, click Rotate key.
5. Click Yes to confirm.
6. Repeat steps 1-5 as needed to revoke SAS.

## 10.2 Ensure that shared access signature (SAS) tokens expire within an hour (Manual)

Level: L2

Remediate from Azure Portal
If SAS have been created without a short lifespan and were created with a stored
access policy (SAP), the SAS can be revoked by deleting the SAP or updating the SAP
expiration time to a time in the past:
1. Go to Storage accounts.
2. Click on a storage account.
3. Under Data storage, click Containers.
4. Click the three dots next to a listed item.
5. Click Access policy.
6. Click the three dots next to an access policy.
7. Click Delete.
8. Click Save.
9. Repeat steps 1-8 as needed to revoke SAS created with SAP.
If SAS have been created without a short lifespan and were not created with a SAP, the
SAS can be revoked by regenerating the storage account access keys:
Note: Regenerating access keys can affect any applications or Azure services that are
dependent on the storage account key.
1. Go to Storage accounts.
2. Click on a storage account.
3. Under Security + networking, click Access keys.
4. Next to each key, click Rotate key.
5. Click Yes to confirm.
6. Repeat steps 1-5 as needed to revoke SAS.

## 10.3 Ensure that soft delete for blobs on Azure Blob Storage storage accounts is Enabled (Automated)

Level: L1

Remediate from Azure Portal
1. Go to Storage Accounts.
2. For each Storage Account with blob storage, under Data management, go to
Data protection.
3. Check the box next to Enable soft delete for blobs.
4. Set the retention period to a sufficient length for your organization.
5. Click Save.
Remediate from Azure CLI
For each storage account requiring remediation, run the following command to enable
soft delete for blobs:

```text
az storage blob service-properties delete-policy update --days-retained <retention-
days> --account-name <storage-account> --enable true
```

## 10.4 Ensure stored access policies (SAP) are used when generating shared access signature (SAS) tokens (Manual)

Level: L1

Remediate from Azure Portal
To create a SAP for a blob container:
1. Go to Storage accounts.
2. Click on a storage account.
3. Under Data storage, click Containers.
4. Click the name of a container.
5. Under Settings, click Access policy.
6. Under Stored access policies, click + Add policy.
7. Enter an Identifier.
8. From the Permissions drop-down, select appropriate permissions for the
policy.
9. Set an appropriate Start time for the policy.
10. Set an appropriate Expiry time for the policy.
11. Click OK.
12. Click Save.
13. Repeat steps 1-12 as needed to create SAP.
When generating SAS, select a SAP from the Stored access policy drop-down.
If SAS have been created without a SAP, the SAS can be revoked by regenerating the
storage account access keys:
Note: Regenerating access keys can affect any applications or Azure services that are
dependent on the storage account key.
1. Go to Storage accounts.
2. Click on a storage account.
3. Under Security + networking, click Access keys.
4. Next to each key, click Rotate key.
5. Click Yes to confirm.
6. Repeat steps 1-5 as needed to revoke SAS.

## 10.5 Ensure 'Versioning' is set to 'Enabled' on Azure Blob Storage storage accounts (Automated)

Level: L2

Remediate from Azure Portal
1. Go to Storage accounts.
2. Click the name of a storage account with blob storage.
3. In the Overview page, on the Properties tab, under Blob service, click
Disabled next to Versioning.
4. Under Tracking, check the box next to Enable versioning for blobs.
5. Select the radio button next to Keep all versions or Delete versions
after (in days).
6. If selecting to delete versions, enter a number of in the box after which to delete
blob versions.
7. Click Save.
8. Repeat steps 1-7 for each storage account with blob storage.
Remediate from Azure CLI
For each storage account requiring remediation, run the following command to enable
blob versioning:

```text
az storage account blob-service-properties update --account-name <storage-account> --enable-versioning true
```

Remediate from PowerShell
For each storage account requiring remediation, run the following command to enable
blob versioning:

```text
Update-AzStorageBlobServiceProperty -ResourceGroupName <resource-group> -StorageAccountName <storage-account> -IsVersioningEnabled $true
```

## 10.6 Ensure locked immutability policies are used for containers storing business-critical blob data (Automated)

Level: L2

Remediate from Azure Portal
1. Go to Storage accounts.
2. Click the name of a storage account.
3. Under Data storage, click Containers.
4. Click the three dots next to a container.
5. Click Access policy.
6. Under Immutable blob storage, click + Add policy.
7. From the Policy type drop-down, select Legal hold or Time-based
retention.
8. If selecting legal hold:
1. Provide at least one tag for the policy.
2. Under Allow protected append writes to, select None or Block
and append blobs.
9. If selecting time-based retention:
1. Under Set retention period for, enter a number of days for
retention.
2. Check the box next to Enable version-level immutability if
appropriate. Versioning must be enabled for this option to be available.
3. Under Allow protected append writes to, select None, Append
blobs, or Block and append blobs.
10. Click Save.
11. Click the three dots next to the policy.
12. Click Lock policy.
13. Enter yes to confirm.
14. Click OK.
15. Repeat steps 1-14 for each blob container requiring remediation.
Remediate from Azure CLI
For each blob container requiring remediation, run the following command to create an
immutability policy:

```text
az storage container immutability-policy create --account-name <storage-account> --container-name <blob-container> --period <retention-period-in-days>
```

For each blob container requiring remediation, run the following command to lock an
immutability policy:

```text
az storage container immutability-policy lock --account-name <storage-account> --container-name <blob-container> --if-match <immutability-policy-etag>
```

## 11.1 Ensure double encryption is used for Azure Data Box in high-security environments (Manual)

Level: L2

Remediate from Azure Portal
When creating a new Azure Data Box order, on the Security page, under Double
encryption, check the box next to Enable double encryption for the
order.

## 14.1 Ensure 'Public network access' is set to 'Disabled' on Azure Elastic SAN (Automated)

Level: L2

Remediate from Azure Portal
1. Go to Elastic SANs.
2. Click the name of an Elastic SAN.
3. Under Settings, click Networking.
4. Under Public network access, click the radio button next to Disabled.
5. Click Apply.
6. Repeat steps 1-5 for each Elastic SAN.
Remediate from Azure CLI
For each Elastic SAN requiring remediation, run the following command to disable
public network access:

```text
az elastic-san update --resource-group <resource-group> --name <elastic-san> --public-network-access Disabled
```

Remediate from PowerShell
For each Elastic SAN requiring remediation, run the following command to disable
public network access:

```text
Update-AzElasticSan -ResourceGroupName <resource-group> -Name <elastic-san> -PublicNetworkAccess Disabled
```

## 14.2 Ensure customer-managed keys (CMK) are used to encrypt data at rest on Azure Elastic SAN volume groups (Automated)

Level: L2

Remediate from Azure Portal
It is not currently possible to remediate from Azure Portal. Refer to the Remediate from
Azure CLI and Remediate from PowerShell sections for remediation options.
Remediate from Azure CLI
For each volume group requiring remediation, run the following command to assign an
identity:

```text
az elastic-san volume-group update --resource-group <resource-group> --elastic-san <elastic-san> --volume-group <volume-group> --identity "{type:SystemAssigned}"
```

Note: Use --identity '{type:UserAssigned,user-assigned-
identity:"\<user-assigned-identity-id\>"}' with the above command to
provide a UserAssigned Identity Id.
For each volume group requiring remediation, run the following command to assign a
customer-managed encryption key:

```text
az elastic-san volume-group update --resource-group <resource-group> --elastic-san <elastic-san> --volume-group <volume-group> --encryption EncryptionAtRestWithCustomerManagedKey --encryption-properties "{key-vault-properties:{key-name:'<key>',key-vault-uri:'<key-vault-uri>'}}"
```

Remediate from PowerShell
For each volume group requiring remediation, run the following command to assign an
identity:

```text
Update-AzElasticSanVolumeGroup -ResourceGroupName <resource-group> -ElasticSanName <elastic-san> -VolumeGroupName <volume-group> -IdentityType SystemAssigned
```

Note: Use -IdentityType UserAssigned -
IdentityUserAssignedIdentityId \<user-assigned-identity-id\> with the
above command to provide a UserAssigned Identity Id.
For each volume group requiring remediation, run the following command to assign a
customer-managed encryption key:

```text
Update-AzElasticSanVolumeGroup -ResourceGroupName <resource-group> -ElasticSanName <elastic-san> -VolumeGroupName <volume-group> -Encryption EncryptionAtRestWithCustomerManagedKey -KeyName <key> -KeyVaultUri <key-vault-uri>
```

## 15.1 Ensure 'Allowed Protocols' for shared access signature (SAS) tokens is set to 'HTTPS Only' (Manual)

Level: L1

Remediate from Azure Portal
If SAS have been created to allow HTTP and were created with a stored access policy
(SAP), the SAS can be revoked by deleting the SAP or updating the SAP expiration
time to a time in the past:
1. Go to Storage accounts.
2. Click on a storage account.
3. Under Data storage, click Queues.
4. Click the three dots next to a queue.
5. Click Access policy.
6. Click the three dots next to an access policy.
7. Click Delete.
8. Click Save.
9. Repeat steps 1-8 as needed to revoke SAS created with SAP.
If SAS have been created to allow HTTP and were not created with a SAP, the SAS can
be revoked by regenerating the storage account access keys:
Note: Regenerating access keys can affect any applications or Azure services that are
dependent on the storage account key.
1. Go to Storage accounts.
2. Click on a storage account.
3. Under Security + networking, click Access keys.
4. Next to each key, click Rotate key.
5. Click Yes to confirm.
6. Repeat steps 1-5 as needed to revoke SAS.

## 15.2 Ensure that shared access signature (SAS) tokens expire within an hour (Manual)

Level: L2

Remediate from Azure Portal
If SAS have been created without a short lifespan and were created with a stored
access policy (SAP), the SAS can be revoked by deleting the SAP or updating the SAP
expiration time to a time in the past:
1. Go to Storage accounts.
2. Click on a storage account.
3. Under Data storage, click Queues.
4. Click the three dots next to a listed item.
5. Click Access policy.
6. Click the three dots next to an access policy.
7. Click Delete.
8. Click Save.
9. Repeat steps 1-8 as needed to revoke SAS created with SAP.
If SAS have been created without a short lifespan and were not created with a SAP, the
SAS can be revoked by regenerating the storage account access keys:
Note: Regenerating access keys can affect any applications or Azure services that are
dependent on the storage account key.
1. Go to Storage accounts.
2. Click on a storage account.
3. Under Security + networking, click Access keys.
4. Next to each key, click Rotate key.
5. Click Yes to confirm.
6. Repeat steps 1-5 as needed to revoke SAS.

## 15.3 Ensure stored access policies (SAP) are used when generating shared access signature (SAS) tokens (Manual)

Level: L1

Remediate from Azure Portal
To create a SAP for a queue:
1. Go to Storage accounts.
2. Click on a storage account.
3. Under Data storage, click Queues.
4. Click the name of a queue.
5. Under Settings, click Access policy.
6. Under Stored access policies, click + Add policy.
7. Enter an Identifier.
8. From the Permissions drop-down, select appropriate permissions for the
policy.
9. Set an appropriate Start time for the policy.
10. Set an appropriate Expiry time for the policy.
11. Click OK.
12. Click Save.
13. Repeat steps 1-12 as needed to create SAP.
When generating SAS, select a SAP from the Stored access policy drop-down.
If SAS have been created without a SAP, the SAS can be revoked by regenerating the
storage account access keys:
Note: Regenerating access keys can affect any applications or Azure services that are
dependent on the storage account key.
1. Go to Storage accounts.
2. Click on a storage account.
3. Under Security + networking, click Access keys.
4. Next to each key, click Rotate key.
5. Click Yes to confirm.
6. Repeat steps 1-5 as needed to revoke SAS.

## 16.1.1 Ensure that 'Enable key rotation reminders' is enabled for each Storage Account (Manual)

Level: L1

Remediate from Azure Portal
1. Go to Storage accounts.
2. For each non-compliant storage account, under Security + networking,
select Access keys.
3. Select Set rotation reminder.
4. Check Enable key rotation reminders.
5. Under Send reminders, select Custom, then set Remind me every to 90
and the period to Days.
6. Select Save.
Remediate from Azure CLI
A key-expiration policy requires both account access keys to have been created at least
once; rotate them first if their creation time is null. Then set the reminder interval (in
days):

```text
az storage account update \
  --name <storage-account> \
  --resource-group <resource-group> \
  --key-exp-days 90
```

Remediate from PowerShell

```text
$rgName = <resource-group>
$accountName = <storage-account>
$account = Get-AzStorageAccount -ResourceGroupName $rgName -Name $accountName
if ($account.KeyCreationTime.Key1 -eq $null -or $account.KeyCreationTime.Key2 -eq $null) {
    Write-Output "You must regenerate both keys at least once before setting an expiration policy"
} else {
    Set-AzStorageAccount -ResourceGroupName $rgName -Name $accountName -KeyExpirationPeriodInDay 90
}
```

## 16.1.2 Ensure 'Allowed Protocols' for shared access signature (SAS) tokens is set to 'HTTPS Only' (Manual)

Level: L1

Remediate from Azure Portal
If SAS have been created to allow HTTP and were created with a stored access policy
(SAP), the SAS can be revoked by deleting the SAP or updating the SAP expiration
time to a time in the past:
1. Go to Storage accounts.
2. Click on a storage account.
3. Under Data storage, click Containers, File shares, Queues, or Tables.
4. Click the three dots next to a listed item.
5. Click Access policy.
6. Click the three dots next to an access policy.
7. Click Delete.
8. Click Save.
9. Repeat steps 1-8 as needed to revoke SAS created with SAP.
If SAS have been created to allow HTTP and were not created with a SAP, the SAS can
be revoked by regenerating the storage account access keys:
Note: Regenerating access keys can affect any applications or Azure services that are
dependent on the storage account key.
1. Go to Storage accounts.
2. Click on a storage account.
3. Under Security + networking, click Access keys.
4. Next to each key, click Rotate key.
5. Click Yes to confirm.
6. Repeat steps 1-5 as needed to revoke SAS.

## 16.1.3 Ensure that Storage Account Access Keys are Periodically Regenerated (Manual)

Level: L1

Remediate from Azure Portal
1. Go to Storage Accounts.
2. For each Storage Account with outdated keys, under Security +
networking, go to Access keys.
3. Click Rotate key next to the outdated key, then click Yes to the prompt
confirming that you want to regenerate the access key.
After Azure regenerates the Access Key, you can confirm that Access keys reflects a
Last rotated date of (0 days ago).
Remediate from Azure CLI
For each storage account with an outdated key, regenerate the primary key, then repeat
with --key secondary for the secondary key:

```text
az storage account keys renew \
 --resource-group <resource-group> \
 --account-name <storage-account> \
 --key primary
```

## 16.1.4 Ensure that a shared access signature (SAS) expiration policy is configured (Automated)

Level: L1

Remediate from Azure Portal
1. Go to Storage accounts.
2. For each storage account, under Settings, select Configuration.
3. Set Shared access signature (SAS) expiration policy to Enabled.
If the control is unavailable, rotate both account access keys once (see Additional
Information), then return here.
4. Under Upper limit for SAS expiry interval, specify the maximum
SAS validity period appropriate for your organization, in
days.hours:minutes:seconds format.
5. Optionally set the expiration action to Block to enforce the limit; the default Log
action only records out-of-policy SAS.
6. Select Save.
Remediate from Azure CLI
For each storage account, run the following, substituting the desired maximum validity
period (in days.hours:minutes:seconds format) and action (Log or Block):

```text
az storage account update \
  --name <storage-account> \
  --resource-group <resource-group> \
  --sas-exp <days>.<hours>:<minutes>:<seconds> \
  --sas-expiration-action <Log|Block>
```

Remediate from PowerShell
For each storage account, run the following:

```text
Set-AzStorageAccount -ResourceGroupName <resource-group> -Name <storage-account> -SasExpirationPeriod <days>.<hours>:<minutes>:<seconds> -SasExpirationAction <Log|Block>
```

## 16.1.5 Ensure the shared access signature (SAS) expiration policy action is set to 'Block' (Automated)

Level: L2

Remediate from Azure Portal
1. Go to Storage accounts.
2. For each storage account, under Settings, select Configuration.
3. Ensure Shared access signature (SAS) expiration policy is
Enabled with an Upper limit for SAS expiry interval set (see the
related Level 1 recommendation).
4. Set the expiration action to Block.
5. Select Save.
Remediate from Azure CLI

```text
az storage account update \
  --name <storage-account> \
  --resource-group <resource-group> \
  --sas-exp <days>.<hours>:<minutes>:<seconds> \
  --sas-expiration-action Block
```

Remediate from PowerShell

```text
Set-AzStorageAccount -ResourceGroupName <resource-group> -Name <storage-account> -SasExpirationPeriod <days>.<hours>:<minutes>:<seconds> -SasExpirationAction Block
```

## 16.1.6 Ensure that shared access signature (SAS) tokens expire within an hour (Manual)

Level: L2

Remediate from Azure Portal
If SAS have been created without a short lifespan and were created with a stored
access policy (SAP), the SAS can be revoked by deleting the SAP or updating the SAP
expiration time to a time in the past:
1. Go to Storage accounts.
2. Click on a storage account.
3. Under Data storage, click Containers, File shares, Queues, or Tables.
4. Click the three dots next to a listed item.
5. Click Access policy.
6. Click the three dots next to an access policy.
7. Click Delete.
8. Click Save.
9. Repeat steps 1-8 as needed to revoke SAS created with SAP.
If SAS have been created without a short lifespan and were not created with a SAP, the
SAS can be revoked by regenerating the storage account access keys:
Note: Regenerating access keys can affect any applications or Azure services that are
dependent on the storage account key.
1. Go to Storage accounts.
2. Click on a storage account.
3. Under Security + networking, click Access keys.
4. Next to each key, click Rotate key.
5. Click Yes to confirm.
6. Repeat steps 1-5 as needed to revoke SAS.

## 16.1.7 Ensure 'Allow storage account key access' for Azure Storage Accounts is 'Disabled' (Automated)

Level: L1

Remediate from Azure Portal
1. Go to Storage accounts.
2. Click on a storage account.
3. Under Settings, click Configuration.
4. Under Allow storage account key access, click the radio button next to
Disabled.
5. Click Save.
6. Repeat steps 1-5 for each storage account requiring remediation.
Remediate from Azure CLI
For each storage account requiring remediation, run the following command to disallow
shared key authorization:

```text
az storage account update --resource-group <resource-group> --name <storage-
account> --allow-shared-key-access false
```

Remediate from PowerShell
For each storage account requiring remediation, run the following command to disallow
shared key authorization:

```text
Set-AzStorageAccount -ResourceGroupName <resource-group> -Name <storage-account> -AllowSharedKeyAccess $false
```

## 16.1.8 Ensure Storage for Critical Data are Encrypted with Customer Managed Keys (CMK) (Manual)

Level: L2

Remediate from Azure Portal
1. Go to Storage Accounts
2. For each storage account, under Security + networking, go to
Encryption
3. Set Encryption type to Customer-managed keys
4. Select an encryption key or enter a key URI
5. Click Save
Remediate from PowerShell
First ensure the storage account has a managed identity that holds the Key Vault
Crypto Service Encryption User role on the target key vault, then set customer-
managed key encryption:

```text
$keyVault = Get-AzKeyVault -VaultName <key-vault-name>
$key = Get-AzKeyVaultKey -VaultName <key-vault-name> -Name <key-name>
Set-AzStorageAccount -ResourceGroupName <resource-group> -Name <storage-account-
name> -KeyvaultEncryption -KeyVaultUri $keyVault.VaultUri -KeyName $key.Name
```

## 16.2.1 Ensure Private Endpoints are used to access Storage Accounts (Automated)

Level: L2

Remediate from Azure Portal
1. Open the Storage Accounts blade.
2. Select the Storage Account to remediate.
3. Under Security + networking, click Networking.
4. Select the Private endpoint connections tab at the top of the networking
window.
5. Click + Private endpoint.
6. On the Basics tab, enter a name easily recognizable as associated with the
Storage Account, confirm the Region matches the Storage Account, then click
Next. (Note: the Network Interface Name is completed automatically and
can be customized if needed.)
7. On the Resource tab, select the target sub-resource for the storage
service being exposed (for example blob, file, queue, or table), then click
Next.
8. On the Virtual Network tab, select the Virtual network and Subnet the
Storage Account will be reached through, adjust any other network settings as
appropriate, then click Next.
9. On the DNS tab, adjust DNS settings as appropriate for your environment, then
click Next.
10. On the Tags tab, set any tags relevant to your organization, then click Next.
11. On the Review + create tab, wait for Validation Passed, then click
Create and allow a few minutes for deployment. If validation fails, correct the
flagged settings before retrying.
12. Repeat for each Private Endpoint required, and for each Storage Account.
Remediate from PowerShell

```text
$storageAccount = Get-AzStorageAccount -ResourceGroupName '<ResourceGroupName>' -Name '<storageaccountname>'
$privateEndpointConnection = @{
 Name = 'connectionName'
 PrivateLinkServiceId = $storageAccount.Id
 GroupID = "blob|blob_secondary|file|file_secondary|table|table_secondary|queue|queue_secondary|web|web_secondary|dfs|dfs_secondary"
}
$privateLinkServiceConnection = New-AzPrivateLinkServiceConnection @privateEndpointConnection
$virtualNetDetails = Get-AzVirtualNetwork -ResourceGroupName '<ResourceGroupName>' -Name '<name>'
$privateEndpoint = @{
 ResourceGroupName = '<ResourceGroupName>'
 Name = '<PrivateEndpointName>'
 Location = '<location>'
 Subnet = $virtualNetDetails.Subnets[0]
 PrivateLinkServiceConnection = $privateLinkServiceConnection
}
New-AzPrivateEndpoint @privateEndpoint
```

Remediate from Azure CLI

```text
az network private-endpoint create --resource-group <ResourceGroupName> --location <location> --name <private endpoint name> --vnet-name <VNET Name> --subnet <subnet
name> --private-connection-resource-id <storage account ID> --connection-name <private link service connection name> --group-id <blob|blob_secondary|file|file_secondary|table|table_secondary|queue|queue_secondary|web|web_secondary|dfs|dfs_secondary>
```

## 16.2.2 Ensure that 'Public Network Access' is 'Disabled' for storage accounts (Automated)

Level: L2

Remediate from Azure Portal
First, follow Microsoft documentation and create shared access signature tokens for
your blob containers. Then,
1. Go to Storage Accounts.
2. For each storage account, under the Security + networking section, click
Networking.
3. Set Public network access to Disabled.
4. Click Save.
Remediate from Azure CLI
Set 'Public Network Access' to Disabled on the storage account

```text
az storage account update --name <storage-account> --resource-group <resource-
group> --public-network-access Disabled
```

Remediate from PowerShell
For each Storage Account, run the following to set the PublicNetworkAccess setting
to Disabled

```text
Set-AzStorageAccount -ResourceGroupName <resource group name> -Name <storage account name> -PublicNetworkAccess Disabled
```

## 16.2.3 Ensure Default Network Access Rule for Storage Accounts is Set to Deny (Automated)

Level: L1

Remediate from Azure Portal
1. Go to Storage accounts.
2. For each storage account, under Security + networking, select
Networking.
3. On the Firewalls and virtual networks tab, set Public network
access to Enabled from selected virtual networks and IP
addresses.
4. Add rules to allow traffic only from specific networks and IP addresses.
5. Select Save.
Remediate from Azure CLI

```text
az storage account update --name <storage-account> --resource-group <resource-
group> --default-action Deny
```

Remediate from PowerShell

```text
Update-AzStorageAccountNetworkRuleSet -ResourceGroupName <resource-group> -Name <storage-account> -DefaultAction Deny
```

## 16.4 Ensure that 'Secure transfer required' is set to 'Enabled' (Automated)

Level: L1

Remediate from Azure Portal
1. Go to Storage Accounts.
2. For each storage account, under Settings, click Configuration.
3. Set Secure transfer required to Enabled.
4. Click Save.
Remediate from Azure CLI
Use the below command to enable Secure transfer required for a Storage
Account

```text
az storage account update --name <storageAccountName> --resource-group <resourceGroupName> --https-only true
```

## 16.5 Ensure that 'Enable Infrastructure Encryption' for Each Storage Account in Azure Storage is Set to 'Enabled' (Automated)

Level: L2

Remediate from Azure Portal
1. During Storage Account creation, in the Encryption tab, check the box next to
Enable infrastructure encryption.
Remediate from Azure CLI
Replace the information within \<\> with appropriate values:

```text
az storage account create \
    --name <storage-account> \
    --resource-group <resource-group> \
    --location <location> \
    --sku Standard_RAGRS \
    --kind StorageV2 \
    --require-infrastructure-encryption
```

Remediate from PowerShell
Replace the information within \<\> with appropriate values:

```text
New-AzStorageAccount -ResourceGroupName <resource_group> `
    -AccountName <storage-account> `
    -Location <location> `
    -SkuName "Standard_RAGRS" `
    -Kind StorageV2 `
    -RequireInfrastructureEncryption
```

Enabling Infrastructure Encryption after Storage Account Creation
If infrastructure encryption was not enabled on blob storage creation, there is no official
way to enable it. Please see the additional information section.

## 16.6 Ensure 'Allow Azure services on the trusted services list to access this storage account' is Enabled for Storage Account Access (Automated)

Level: L2

Remediate from Azure Portal
1. Go to Storage accounts.
2. For each storage account, under Security + networking, select
Networking.
3. On the Firewalls and virtual networks tab, under Exceptions, check
Allow Azure services on the trusted services list to access
this storage account.
4. Select Save.
Remediate from Azure CLI

```text
az storage account update --name <storage-account> --resource-group <resource-
group> --bypass AzureServices
```

Remediate from PowerShell

```text
Update-AzStorageAccountNetworkRuleSet -ResourceGroupName <resource-group> -Name <storage-account> -Bypass AzureServices,Logging,Metrics
```

## 16.7 Ensure Soft Delete is Enabled for Azure Containers and Blob Storage (Automated)

Level: L1

Remediate from Azure Portal
1. Go to Storage accounts.
2. For each storage account, under Data management, select Data
protection.
3. Check Enable soft delete for blobs and set Days to retain
deleted blobs to at least 7.
4. Check Enable soft delete for containers and set Days to retain
deleted containers to at least 7.
5. Select Save.
Remediate from Azure CLI
Enable both blob and container soft delete with a retention of at least 7 days:

```text
az storage account blob-service-properties update \
  --account-name <storage-account> \
  --resource-group <resource-group> \
  --enable-delete-retention true \
  --delete-retention-days <days (>= 7)> \
  --enable-container-delete-retention true \
  --container-delete-retention-days <days (>= 7)>
```

Remediate from PowerShell

```text
Enable-AzStorageBlobDeleteRetentionPolicy -ResourceGroupName <resource-group> -StorageAccountName <storage-account> -RetentionDays <days (>= 7)>
Enable-AzStorageContainerDeleteRetentionPolicy -ResourceGroupName <resource-group> -StorageAccountName <storage-account> -RetentionDays <days (>= 7)>
```

## 16.8 Ensure storage logging is Enabled for Queue Service for 'Read', 'Write', and 'Delete' requests (Automated)

Level: L2

Remediate from Azure Portal
1. Go to Storage accounts.
2. For each storage account, under Monitoring, select Diagnostic settings.
3. Select the queue resource listed beneath the storage account.
4. Select + Add diagnostic setting (or Edit setting on an existing one).
5. Check StorageRead, StorageWrite, and StorageDelete.
6. Select an appropriate destination and select Save.
Remediate from Azure CLI
Create a diagnostic setting on the queue service enabling all three log categories
(example routes to a Log Analytics workspace):

```text
az monitor diagnostic-settings create \
  --name <diagnostic-setting-name> \
  --resource "/subscriptions/<subscription-id>/resourceGroups/<resource-
group>/providers/Microsoft.Storage/storageAccounts/<storage-
account>/queueServices/default" \
  --workspace <log-analytics-workspace-resource-id> \
  --logs '[{"category":"StorageRead","enabled":true},{"category":"StorageWrite","enabled":true},{"category":"StorageDelete","enabled":true}]'
```

## 16.9 Ensure storage logging is Enabled for Blob Service for 'Read', 'Write', and 'Delete' requests (Automated)

Level: L2

Remediate from Azure Portal
1. Go to Storage accounts.
2. For each storage account, under Monitoring, select Diagnostic settings.
3. Select the blob resource listed beneath the storage account.
4. Select + Add diagnostic setting (or Edit setting on an existing one).
5. Check StorageRead, StorageWrite, and StorageDelete.
6. Select an appropriate destination and select Save.
Remediate from Azure CLI
Create a diagnostic setting on the blob service enabling all three log categories
(example routes to a Log Analytics workspace):

```text
az monitor diagnostic-settings create \
  --name <diagnostic-setting-name> \
  --resource "/subscriptions/<subscription-id>/resourceGroups/<resource-
group>/providers/Microsoft.Storage/storageAccounts/<storage-
account>/blobServices/default" \
  --workspace <log-analytics-workspace-resource-id> \
  --logs '[{"category":"StorageRead","enabled":true},{"category":"StorageWrite","enabled":true},{"category":"StorageDelete","enabled":true}]'
```

## 16.10 Ensure storage logging is Enabled for Table Service for 'Read', 'Write', and 'Delete' Requests (Automated)

Level: L2

Remediate from Azure Portal
1. Go to Storage accounts.
2. For each storage account, under Monitoring, select Diagnostic settings.
3. Select the table resource listed beneath the storage account.
4. Select + Add diagnostic setting (or Edit setting on an existing one).
5. Check StorageRead, StorageWrite, and StorageDelete.
6. Select an appropriate destination and select Save.
Remediate from Azure CLI
Create a diagnostic setting on the table service enabling all three log categories
(example routes to a Log Analytics workspace):

```text
az monitor diagnostic-settings create \
  --name <diagnostic-setting-name> \
  --resource "/subscriptions/<subscription-id>/resourceGroups/<resource-
group>/providers/Microsoft.Storage/storageAccounts/<storage-
account>/tableServices/default" \
  --workspace <log-analytics-workspace-resource-id> \
  --logs '[{"category":"StorageRead","enabled":true},{"category":"StorageWrite","enabled":true},{"category":"StorageDelete","enabled":true}]'
```

## 16.11 Ensure the 'Minimum TLS version' for storage accounts is set to 'Version 1.2' (Automated)

Level: L1

Remediate from Azure Portal
1. Go to Storage Accounts.
2. For each storage account, under Settings, click Configuration.
3. Set the Minimum TLS version to Version 1.2.
4. Click Save.
Remediate from Azure CLI

```text
az storage account update \
    --name <storage-account> \
    --resource-group <resource-group> \
    --min-tls-version TLS1_2
```

Remediate from PowerShell
To set the minimum TLS version, run the following command:

```text
Set-AzStorageAccount -AccountName <STORAGEACCOUNTNAME> `
                     -ResourceGroupName <RESOURCEGROUPNAME> `
                     -MinimumTlsVersion TLS1_2
```

## 16.12 Ensure 'Cross Tenant Replication' is not enabled (Automated)

Level: L1

Remediate from Azure Portal
1. Go to Storage accounts.
2. For each storage account, under Data management, select Object
replication.
3. Select Advanced settings.
4. Uncheck Allow cross-tenant replication.
5. Select OK.
Remediate from Azure CLI

```text
az storage account update --name <storage-account> --resource-group <resource-
group> --allow-cross-tenant-replication false
```

Note: setting this to false is rejected while an active cross-tenant object-replication
policy exists on the account - delete any such replication policies first.

## 16.13 Ensure that 'Allow Blob Anonymous Access' is set to 'Disabled' (Automated)

Level: L1

Remediate from Azure Portal
1. Go to Storage accounts.
2. For each storage account, under Settings, select Configuration.
3. Set Allow Blob Anonymous Access to Disabled.
4. Select Save.
Remediate from Azure CLI

```text
az storage account update --name <storage-account> --resource-group <resource-
group> --allow-blob-public-access false
```

Remediate from PowerShell

```text
Set-AzStorageAccount -ResourceGroupName <resource-group> -Name <storage-account> -AllowBlobPublicAccess $false
```

## 16.14 Ensure Azure Resource Manager Delete locks are applied to Azure Storage Accounts (Manual)

Level: L1

Remediate from Azure Portal
1. Navigate to the storage account in the Azure portal.
2. Under the Settings section, select Locks.
3. Select Add.
4. Provide a Name, and choose Delete for the type of lock.
5. Add a note about the lock if desired.
Remediate from Azure CLI
Replace the information within \<\> with appropriate values:

```text
az lock create --name <lock> \
               --resource-group <resource-group> \
               --resource <storage-account> \
               --lock-type CanNotDelete \
               --resource-type Microsoft.Storage/storageAccounts
```

Remediate from PowerShell
Replace the information within \<\> with appropriate values:

```text
New-AzResourceLock -LockLevel CanNotDelete `
                   -LockName <lock> `
                   -ResourceName <storage-account> `
                   -ResourceType Microsoft.Storage/storageAccounts `
                   -ResourceGroupName <resource-group>
```

## 16.15 Ensure Azure Resource Manager ReadOnly locks are considered for Azure Storage Accounts (Manual)

Level: L2

Remediate from Azure Portal
1. Navigate to the storage account in the Azure portal.
2. Under the Settings section, select Locks.
3. Select Add.
4. Provide a Name, and choose ReadOnly for the type of lock.
5. Add a note about the lock if desired.
Remediate from Azure CLI
Replace the information within \<\> with appropriate values:

```text
az lock create --name <lock> \
               --resource-group <resource-group> \
               --resource <storage-account> \
               --lock-type ReadOnly \
               --resource-type Microsoft.Storage/storageAccounts
```

Remediate from PowerShell
Replace the information within \<\> with appropriate values:

```text
New-AzResourceLock -LockLevel ReadOnly `
                   -LockName <lock> `
                   -ResourceName <storage-account> `
                   -ResourceType Microsoft.Storage/storageAccounts `
                   -ResourceGroupName <resource-group>
```

## 16.16 Ensure Redundancy is set to a geo-redundant option on critical Azure Storage Accounts (Automated)

Level: L2

Remediate from Azure Portal
1. Go to Storage accounts.
2. For each storage account, under Data management, select Redundancy.
3. From the Redundancy drop-down, select a geo-redundant option (GRS, RA-
GRS, GZRS, or RA-GZRS).
4. Select Save.
Remediate from Azure CLI

```text
az storage account update --resource-group <resource-group> --name <storage-
account> --sku <Standard_GRS|Standard_RAGRS|Standard_GZRS|Standard_RAGZRS>
```

Remediate from PowerShell

```text
Set-AzStorageAccount -ResourceGroupName <resource-group> -Name <storage-account> -SkuName "<Standard_GRS|Standard_RAGRS|Standard_GZRS|Standard_RAGZRS>"
```

## 17.1 Ensure that shared access signature (SAS) tokens expire within an hour (Manual)

Level: L2

Remediate from Storage Explorer
If SAS have been created without a short lifespan and were created with a stored
access policy (SAP), the SAS can be revoked by deleting the SAP or updating the SAP
expiration time to a time in the past:
1. In Storage Explorer, expand Storage Accounts.
2. Expand a storage account.
3. Expand Blob Containers, File Shares, Queues, or Tables, and right-click
a blob container, file share, queue, or table.
4. Click Manage Stored Access Policies....
5. Click the trash icon next to a stored access policy.
6. Click Save.
7. Repeat steps 1-6 as needed to revoke SAS created with SAP.
Remediate from Azure Portal
If SAS have been created without a short lifespan and were not created with a SAP, the
SAS can be revoked by regenerating the storage account access keys:
Note: Regenerating access keys can affect any applications or Azure services that are
dependent on the storage account key.
1. Go to Storage accounts.
2. Click on a storage account.
3. Under Security + networking, click Access keys.
4. Next to each key, click Rotate key.
5. Click Yes to confirm.
6. Repeat steps 1-5 as needed to revoke SAS.

## 17.2 Ensure stored access policies (SAP) are used when generating shared access signature (SAS) tokens (Manual)

Level: L1

Remediate from Storage Explorer
To create a SAP:
1. In Storage Explorer, expand Storage Accounts.
2. Expand a storage account.
3. Expand Blob Containers, File Shares, Queues, or Tables, and right-click
a blob container, file share, queue, or table.
4. Click Manage Stored Access Policies....
5. Under Access Policies, click Add.
6. Modify the ID, Start time, Expiry time, and permissions appropriately.
7. Click Save.
8. Repeat steps 1-7 as needed to create SAP.
When generating SAS, select a SAP from the Access policy drop-down.
Remediate from Azure Portal
If SAS have been created without a SAP, the SAS can be revoked by regenerating the
storage account access keys:
Note: Regenerating access keys can affect any applications or Azure services that are
dependent on the storage account key.
1. Go to Storage accounts.
2. Click on a storage account.
3. Under Security + networking, click Access keys.
4. Next to each key, click Rotate key.
5. Click Yes to confirm.
6. Repeat steps 1-5 as needed to revoke SAS.

## 17.3 Ensure Storage Explorer is using the latest version (Manual)

Level: L1

Remediate from Storage Explorer for MacOS
1. Go to Storage Explorer.
2. From the menu bar, click Microsoft Azure Storage Explorer.
3. Click Check for Updates.
4. Follow the instructions to install the latest version of Storage Explorer.
