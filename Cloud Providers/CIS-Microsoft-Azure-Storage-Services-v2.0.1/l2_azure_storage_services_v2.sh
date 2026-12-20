#!/usr/bin/env bash
# CIS Microsoft Azure Storage Services Benchmark v2.0.1 - Level 2
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l2_azure_storage_services_v2.sh                          list the settings, change nothing
#   ./l2_azure_storage_services_v2.sh --show                   list them with their commands
#   ./l2_azure_storage_services_v2.sh --apply             run every "ready" setting
#   ./l2_azure_storage_services_v2.sh --apply --only ID   run one setting, also a "review" one
#
# Other options: --profile server|workstation|master|worker|edge, --skip ID, --force (ignore the system check)
# Read the commands and test on a virtual machine first.

APPLY=0; SHOW=0; FORCE=0; PROFILE=""; ONLY=" "; SKIP=" "
NEED_ROOT=0; WANT_SYSTEM=''; WANT_ID=''; WANT_VERSION=''
need() { [ -n "$2" ] || { echo "$1 needs a value"; exit 2; }; }
while [ $# -gt 0 ]; do
    case "$1" in
        --apply) APPLY=1 ;;
        --show) SHOW=1 ;;
        --force) FORCE=1 ;;
        --profile) need "$1" "$2"; PROFILE="$2"; shift ;;
        --only) need "$1" "$2"; ONLY="$ONLY$2 "; shift ;;
        --skip) need "$1" "$2"; SKIP="$SKIP$2 "; shift ;;
        -h|--help) sed -n '2,13p' "$0"; exit 0 ;;
        *) echo "Unknown option: $1 (see --help)"; exit 2 ;;
    esac
    shift
done
case "$PROFILE" in ""|server|workstation|master|worker|edge) ;; *) echo "--profile must be server, workstation, master, worker or edge"; exit 2 ;; esac

if [ "$APPLY" = 1 ]; then
    [ "$NEED_ROOT" = 0 ] || [ "$(id -u)" = 0 ] || { echo "Run this with sudo."; exit 1; }
    system=$(uname -s); id=""; version=""
    if [ "$system" = Darwin ]; then
        id=macos; version=$(sw_vers -productVersion)
    elif [ "$system" = AIX ]; then
        version=$(oslevel)
    elif [ "$system" = FreeBSD ]; then
        version=$(uname -r)
    elif [ -r /etc/os-release ]; then
        id=$(. /etc/os-release; echo "$ID"); version=$(. /etc/os-release; echo "$VERSION_ID")
    fi
    match=1
    [ -z "$WANT_SYSTEM" ] || [ "$system" = "$WANT_SYSTEM" ] || match=0
    [ -z "$WANT_ID" ] || [ "$id" = "$WANT_ID" ] || match=0
    [ -z "$WANT_VERSION" ] || case "$version." in "$WANT_VERSION".*) ;; *) match=0 ;; esac
    if [ "$match" = 0 ] && [ "$FORCE" = 0 ]; then
        echo "This script is for Microsoft Azure Storage Services, but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/l2_azure_storage_services_v2-$(date +%Y%m%d-%H%M%S).log"
    WORK="${TMPDIR:-/tmp}/cis-$$-$RANDOM$RANDOM"
    (umask 077; mkdir "$WORK" && mkdir "$WORK/empty") || exit 1
    TMP="$WORK/commands"
    # Package managers must not stop to ask a question
    export DEBIAN_FRONTEND=noninteractive
    apt() { command apt-get -y "$@"; }; apt-get() { command apt-get -y "$@"; }
    dnf() { command dnf -y "$@"; }; yum() { command yum -y "$@"; }
    zypper() { command zypper --non-interactive "$@"; }
    export -f apt apt-get dnf yum zypper
    trap 'rm -rf "$WORK"' EXIT
fi
done_count=0; failed=0; review=0; other=0; ready=0

TOTAL=25; seen=0; LIVE=0; CLEAR=""; COLS=80
if [ "$APPLY" = 1 ] && [ -t 1 ]; then
    LIVE=1; CLEAR=$(printf '\r\033[K')
    COLS=$(tput cols 2>/dev/null) || COLS=80
    [ "${COLS:-0}" -gt 20 ] || COLS=80
fi

# The progress bar: one line that updates in place, only in a terminal
progress() {
    [ "$LIVE" = 1 ] || return 0
    local full=$((seen * 24 / TOTAL)) marks="########################" dots="........................" line
    line="[${marks:0:full}${dots:full}] $((seen * 100 / TOTAL))% $seen/$TOTAL | $1"
    printf '%s%s' "$CLEAR" "${line:0:$((COLS - 1))}"
}
say() { printf '%s%s\n' "$CLEAR" "$1"; }

# Run commands with the shell their first line names (ksh on AIX, for example), or else bash
run_with_shell() {
    local first shell
    first=$(head -n 1 "$1")
    shell=${first#\#!}; shell=${shell%% *}
    case "$first" in
        "#!"*/env\ *) shell=$(command -v "$(printf '%s' "${first#*env }" | cut -d' ' -f1)") ;;
    esac
    if [ "${first:0:2}" = "#!" ] && [ -n "$shell" ] && [ -x "$shell" ]; then "$shell" "$1"; else bash "$1"; fi
}

# setting ID ROLE STATE TITLE REASON, with the commands on standard input
setting() {
    local id="$1" role="$2" state="$3" title="$4" reason="$5" code chosen=0
    code=$(cat)
    progress "$id $title"
    seen=$((seen + 1))
    case "$SKIP" in *" $id "*) return ;; esac
    if [ "$ONLY" != " " ]; then
        case "$ONLY" in *" $id "*) chosen=1 ;; *) return ;; esac
    fi
    if [ "$role" != all ] && [ "$role" != "$PROFILE" ]; then
        other=$((other + 1))
        [ "$PROFILE" ] || say "[$role only] $id $title (choose with --profile)"
        return
    fi
    if [ "$APPLY" = 0 ]; then
        if [ "$state" = ready ]; then ready=$((ready + 1)); else review=$((review + 1)); fi
        say "[$state] $id $title${reason:+ - $reason}"
        [ "$SHOW" = 1 ] && printf '%s\n' "$code" | sed 's/^/      /'
        return
    fi
    if [ "$state" != ready ] && [ "$chosen" = 0 ]; then review=$((review + 1)); return; fi
    if printf '%s\n' "$code" | grep -E '(^|[^<])<[A-Za-z][^<>]*>' > /dev/null; then
        failed=$((failed + 1)); say "[failed] $id $title - first replace the <...> values in this script"; return
    fi
    printf '%s\n' "$code" > "$TMP"
    { echo; echo "=== $id $title"; } >> "$LOG"
    if ! bash -n "$TMP" >> "$LOG" 2>&1; then
        failed=$((failed + 1)); say "[failed] $id $title - the commands are not complete, see the PDF"; return
    fi
    # Run in an empty folder: some commands act on the current folder when a file they expect is missing
    if (cd "$WORK/empty" && run_with_shell "$TMP") < /dev/null > "$WORK/output" 2>&1; then
        done_count=$((done_count + 1)); say "[done] $id $title"
    else
        failed=$((failed + 1)); say "[failed] $id $title - $(grep . "$WORK/output" | tail -n 1 | cut -c1-150)"
    fi
    cat "$WORK/output" >> "$LOG"
}

setting 3.1.3 all review 'Ensure backup data in Backup vaults is encrypted using customer-managed keys (CMK) (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az dataprotection backup-vault update --resource-group <resource-group> --vault-name <backup-vault> --cmk-encryption-key-uri <cmk-uri> --cmk-encryption-state "Enabled" --cmk-identity-type "SystemAssigned"
:
CIS_COMMANDS

setting 3.1.4 all review 'Ensure '\''Use infrastructure encryption for this vault'\'' is enabled on Backup vaults (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az dataprotection backup-vault create --resource-group <resource-group> --vault-name <backup-vault> --location <location> --storage-setting "[{type:'LocallyRedundant',datastore-type:'VaultStore'}]" --type "UserAssigned" --user-assigned-identities '{"<user-assigned-identity-id>":{}}' --cmk-encryption-key-uri <cmk-uri> --cmk-encryption-state Enabled --cmk-identity-type "UserAssigned" --cmk-user-assigned-identity-id <cmk-user-assigned-identity-id> --cmk-infrastructure-encryption Enabled
:
CIS_COMMANDS

setting 3.1.5 all review 'Ensure '\''Cross Region Restore'\'' is set to '\''Enabled'\'' on Backup vaults (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az dataprotection backup-vault update --resource-group <resource-group> --vault-name <backup-vault> --cross-region-restore-state Enabled
:
CIS_COMMANDS

setting 3.2.3 all review 'Ensure backup data in Recovery Services vaults is encrypted using customer-managed keys (CMK) (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az backup vault encryption update --resource-group <resource-group> --name <recovery-services-vault> --encryption-key-id <cmk-uri> --mi-system-assigned
:
CIS_COMMANDS

setting 3.2.4 all review 'Ensure '\''Use infrastructure encryption for this vault'\'' is enabled on Recovery Services vaults (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az backup vault encryption update --resource-group <resource-group> --name <recovery-services-vault> --encryption-key-id <cmk-uri> --mi-system-assigned --infrastructure-encryption Enabled
:
CIS_COMMANDS

setting 3.2.6 all review 'Ensure '\''Cross Region Restore'\'' is set to '\''Enabled'\'' on Recovery Services vaults (Automated)' 'part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az backup vault update --resource-group <resource-group> --name <recovery-services-
vault> --cross-region-restore-flag Enabled
:
CIS_COMMANDS

setting 3.2.8 all review 'Ensure private endpoints are configured for Recovery Services Vaults (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az network private-endpoint create --name <private-endpoint-name> --resource-group <resource-group-name> --vnet-name <vnet-name> --subnet <subnet-name> --private-connection-resource-id /subscriptions/<subscription-id>/resourceGroups/<resource-
group-name>/providers/Microsoft.RecoveryServices/vaults/<vault-name> --group-id AzureBackup --connection-name <connection-name>

az network private-endpoint-connection list --id /subscriptions/<subscription-
id>/resourceGroups/<resource-group-
name>/providers/Microsoft.RecoveryServices/vaults/<vault-name>

az network private-endpoint-connection approve --id <private-endpoint-connection-
id>
:
CIS_COMMANDS

setting 4.1 all review 'Ensure '\''Key encryption key'\'' is set to a customer-managed key for Azure Managed Lustre file systems (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az amlfs create --resource-group <resource-group> --name <file-system> --sku <sku> --storage-capacity <size-in-tib> --zones [<availability-zone>] --maintenance-window "{dayOfWeek:<day>,timeOfDayUtc:'<time>'}" --mi-user-assigned "<user-assigned-
identity-id>" --filesystem-subnet "<subnet-id>" --encryption-setting "{'keyUrl': '<key-url>', 'sourceVault': {'id': '<key-vault>'}}"
:
CIS_COMMANDS

setting 7.1.4 all review 'Ensure '\''Public Endpoint Access'\'' is set to '\''Disabled'\'' for File Shares (Microsoft.FileShares) (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az extension add --name fileshare

az fileshare update --resource-group <resource-group> --name <file-share-name> --public-network-access Disabled
:
CIS_COMMANDS

setting 7.1.5 all review 'Ensure private endpoints are configured for File Shares (Microsoft.FileShares) (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az extension add --name fileshare

az network private-endpoint create --resource-group <resource-group> --name <private-endpoint-name> --vnet-name <vnet-name> --subnet <subnet-name> --private-connection-resource-id <file-share-resource-id> --group-id FileShare --connection-name <connection-name>
:
CIS_COMMANDS

setting 9.1 all review 'Ensure '\''Encryption key source'\'' is set to '\''Customer Managed Key'\'' for Azure NetApp Files accounts (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az netappfiles account update --resource-group <resource-group> --account-name <netapp-files-account> --key-source Microsoft.KeyVault --key-name <key-name> --key-vault-uri <key-vault-uri> --keyvault-resource-id <key-vault-resource-id> --identity-type SystemAssigned
:
CIS_COMMANDS

setting 10.5 all review 'Ensure '\''Versioning'\'' is set to '\''Enabled'\'' on Azure Blob Storage storage accounts (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az storage account blob-service-properties update --account-name <storage-account> --enable-versioning true
:
CIS_COMMANDS

setting 10.6 all review 'Ensure locked immutability policies are used for containers storing business-critical blob data (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az storage container immutability-policy create --account-name <storage-account> --container-name <blob-container> --period <retention-period-in-days>

az storage container immutability-policy lock --account-name <storage-account> --container-name <blob-container> --if-match <immutability-policy-etag>
:
CIS_COMMANDS

setting 14.1 all review 'Ensure '\''Public network access'\'' is set to '\''Disabled'\'' on Azure Elastic SAN (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az elastic-san update --resource-group <resource-group> --name <elastic-san> --public-network-access Disabled
:
CIS_COMMANDS

setting 14.2 all review 'Ensure customer-managed keys (CMK) are used to encrypt data at rest on Azure Elastic SAN volume groups (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az elastic-san volume-group update --resource-group <resource-group> --elastic-san <elastic-san> --volume-group <volume-group> --identity "{type:SystemAssigned}"

az elastic-san volume-group update --resource-group <resource-group> --elastic-san <elastic-san> --volume-group <volume-group> --encryption EncryptionAtRestWithCustomerManagedKey --encryption-properties "{key-vault-properties:{key-name:'<key>',key-vault-uri:'<key-vault-uri>'}}"
:
CIS_COMMANDS

setting 16.1.5 all review 'Ensure the shared access signature (SAS) expiration policy action is set to '\''Block'\'' (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az storage account update \
  --name <storage-account> \
  --resource-group <resource-group> \
  --sas-exp <days>.<hours>:<minutes>:<seconds> \
  --sas-expiration-action Block
:
CIS_COMMANDS

setting 16.2.1 all review 'Ensure Private Endpoints are used to access Storage Accounts (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
az network private-endpoint create --resource-group <ResourceGroupName> --location <location> --name <private endpoint name> --vnet-name <VNET Name> --subnet <subnet
name> --private-connection-resource-id <storage account ID> --connection-name <private link service connection name> --group-id <blob|blob_secondary|file|file_secondary|table|table_secondary|queue|queue_secondary|web|web_secondary|dfs|dfs_secondary>
:
CIS_COMMANDS

setting 16.2.2 all review 'Ensure that '\''Public Network Access'\'' is '\''Disabled'\'' for storage accounts (Automated)' 'part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az storage account update --name <storage-account> --resource-group <resource-
group> --public-network-access Disabled
:
CIS_COMMANDS

setting 16.5 all review 'Ensure that '\''Enable Infrastructure Encryption'\'' for Each Storage Account in Azure Storage is Set to '\''Enabled'\'' (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az storage account create \
    --name <storage-account> \
    --resource-group <resource-group> \
    --location <location> \
    --sku Standard_RAGRS \
    --kind StorageV2 \
    --require-infrastructure-encryption
:
CIS_COMMANDS

setting 16.6 all review 'Ensure '\''Allow Azure services on the trusted services list to access this storage account'\'' is Enabled for Storage Account Access (Automated)' 'part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az storage account update --name <storage-account> --resource-group <resource-
group> --bypass AzureServices
:
CIS_COMMANDS

setting 16.8 all review 'Ensure storage logging is Enabled for Queue Service for '\''Read'\'', '\''Write'\'', and '\''Delete'\'' requests (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
az monitor diagnostic-settings create \
  --name <diagnostic-setting-name> \
  --resource "/subscriptions/<subscription-id>/resourceGroups/<resource-
group>/providers/Microsoft.Storage/storageAccounts/<storage-
account>/queueServices/default" \
  --workspace <log-analytics-workspace-resource-id> \
  --logs '[{"category":"StorageRead","enabled":true},{"category":"StorageWrite","enabled":true},{"category":"StorageDelete","enabled":true}]'
:
CIS_COMMANDS

setting 16.9 all review 'Ensure storage logging is Enabled for Blob Service for '\''Read'\'', '\''Write'\'', and '\''Delete'\'' requests (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
az monitor diagnostic-settings create \
  --name <diagnostic-setting-name> \
  --resource "/subscriptions/<subscription-id>/resourceGroups/<resource-
group>/providers/Microsoft.Storage/storageAccounts/<storage-
account>/blobServices/default" \
  --workspace <log-analytics-workspace-resource-id> \
  --logs '[{"category":"StorageRead","enabled":true},{"category":"StorageWrite","enabled":true},{"category":"StorageDelete","enabled":true}]'
:
CIS_COMMANDS

setting 16.10 all review 'Ensure storage logging is Enabled for Table Service for '\''Read'\'', '\''Write'\'', and '\''Delete'\'' Requests (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
az monitor diagnostic-settings create \
  --name <diagnostic-setting-name> \
  --resource "/subscriptions/<subscription-id>/resourceGroups/<resource-
group>/providers/Microsoft.Storage/storageAccounts/<storage-
account>/tableServices/default" \
  --workspace <log-analytics-workspace-resource-id> \
  --logs '[{"category":"StorageRead","enabled":true},{"category":"StorageWrite","enabled":true},{"category":"StorageDelete","enabled":true}]'
:
CIS_COMMANDS

setting 16.15 all review 'Ensure Azure Resource Manager ReadOnly locks are considered for Azure Storage Accounts (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az lock create --name <lock> \
               --resource-group <resource-group> \
               --resource <storage-account> \
               --lock-type ReadOnly \
               --resource-type Microsoft.Storage/storageAccounts
:
CIS_COMMANDS

setting 16.16 all review 'Ensure Redundancy is set to a geo-redundant option on critical Azure Storage Accounts (Automated)' 'part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az storage account update --resource-group <resource-group> --name <storage-
account> --sku <Standard_GRS|Standard_RAGRS|Standard_GZRS|Standard_RAGZRS>
:
CIS_COMMANDS


progress "finished"
echo
if [ "$APPLY" = 1 ]; then
    echo "$done_count done, $failed failed, $review left to review, $other for another profile. Log: $LOG"
    [ "$failed" = 0 ]
else
    echo "$ready ready, $review to review, $other for another profile. Nothing was changed."
fi
