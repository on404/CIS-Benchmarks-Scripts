#!/usr/bin/env bash
# CIS Microsoft Azure AI ML Services Benchmark v1.0.0 - Level 2
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l2_azure_ai_ml_services_v1.sh                          list the settings, change nothing
#   ./l2_azure_ai_ml_services_v1.sh --show                   list them with their commands
#   ./l2_azure_ai_ml_services_v1.sh --apply             run every "ready" setting
#   ./l2_azure_ai_ml_services_v1.sh --apply --only ID   run one setting, also a "review" one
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
        echo "This script is for Microsoft Azure AI ML Services, but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/l2_azure_ai_ml_services_v1-$(date +%Y%m%d-%H%M%S).log"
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

TOTAL=36; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 2.1.1.3 all review 'Ensure Content Understanding Model Deployments Use a Data-Zone or Geography Deployment Type where Data Residency is Required (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az cognitiveservices account deployment create --name <account-name> --resource-group <resource-group> --deployment-name <deployment-name> --model-name <model> --model-version <version> --sku-name DataZoneStandard --sku-capacity <capacity>
:
CIS_COMMANDS

setting 2.1.2.2 all review 'Ensure a Regional Resource and Geographic Endpoints are Used for Azure Translator where Data Residency is Required (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az cognitiveservices account create --name <account-name> --resource-group <resource-group> --kind TextTranslation --sku <sku> --location <approved-region>
:
CIS_COMMANDS

setting 2.1.3.2 all review 'Ensure Bring Your Own Storage is Used for Azure Speech Custom Artifacts and Content Logs (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az cognitiveservices account create --resource-group <resource-group> --name <account-name> --kind SpeechServices --sku S0 --location <region> --assign-identity --yes --storage '[{"resourceId": "/subscriptions/<subscription-
id>/resourceGroups/<resource-
group>/providers/Microsoft.Storage/storageAccounts/<storage-account-name>"}]'
:
CIS_COMMANDS

setting 2.4.1 all review 'Ensure '\''Public Network Access'\'' is '\''Disabled'\'' for Azure Machine Learning Workspaces (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az ml workspace update --name <workspace-name> --resource-group <resource-group> --public-network-access Disabled
:
CIS_COMMANDS

setting 2.4.2 all review 'Ensure a Private Endpoint is Configured for Azure Machine Learning Workspaces (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az network private-endpoint create --name <private-endpoint-name> --resource-group <resource-group> --vnet-name <virtual-network-name> --subnet <subnet-name> --private-connection-resource-id "/subscriptions/<subscription-
id>/resourceGroups/<resource-
group>/providers/Microsoft.MachineLearningServices/workspaces/<workspace-name>" --group-id amlworkspace --connection-name <connection-name> --location <location>
:
CIS_COMMANDS

setting 2.4.4 all review 'Ensure Azure Machine Learning Compute is Deployed in a Virtual Network with '\''No Public IP'\'' (Automated)' 'part of it is file content or output, not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az ml compute create --resource-group <resource-group> --workspace-name <workspace-
name> --file <compute-definition>.yml
:
CIS_COMMANDS

setting 2.4.5 all review 'Ensure the Workspace-Managed Virtual Network is Set to '\''Allow Only Approved Outbound'\'' for Azure Machine Learning Workspaces (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az ml workspace update --name <workspace-name> --resource-group <resource-group> --managed-network allow_only_approved_outbound
:
CIS_COMMANDS

setting 2.4.6 all review 'Ensure Azure Machine Learning Workspaces are Encrypted with a Customer-Managed Key (CMK) (Automated)' 'part of it is file content or output, not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az ml workspace create --resource-group <resource-group> --file <workspace-
definition>.yml
:
CIS_COMMANDS

setting 2.4.10 all review 'Ensure Private Endpoints are Configured for Associated Key Vault, Storage, and Container Registry Resources (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az network private-endpoint create --name <private-endpoint-name> --resource-group <resource-group> --vnet-name <virtual-network-name> --subnet <subnet-name> --private-connection-resource-id <storage-account-resource-id> --group-id blob --connection-name <connection-name> --location <location>
:
CIS_COMMANDS

setting 2.4.12 all review 'Ensure Private DNS Zones are Configured for Azure Machine Learning Workspace Private Endpoints (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az network private-dns zone create --resource-group <resource-group> --name privatelink.api.azureml.ms
az network private-dns link vnet create --resource-group <resource-group> --zone-name privatelink.api.azureml.ms --name <link-name> --virtual-network <virtual-
network-resource-id> --registration-enabled false

az network private-endpoint dns-zone-group create --resource-group <resource-group> --endpoint-name <private-endpoint-name> --name default --private-dns-zone privatelink.api.azureml.ms --zone-name privatelink.api.azureml.ms
az network private-endpoint dns-zone-group add --resource-group <resource-group> --endpoint-name <private-endpoint-name> --name default --private-dns-zone privatelink.notebooks.azure.net --zone-name privatelink.notebooks.azure.net
:
CIS_COMMANDS

setting 2.12 all review 'Ensure '\''Public Network Access'\'' is '\''Disabled'\'' for Microsoft Foundry Accounts (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az resource update --resource-group <resource-group> --name <account-name> --resource-type Microsoft.CognitiveServices/accounts --set properties.publicNetworkAccess=Disabled
:
CIS_COMMANDS

setting 2.20 all review 'Ensure Private DNS Zones are Configured for Microsoft Foundry Private Endpoints (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az network private-dns zone create --resource-group <resource-group> --name privatelink.cognitiveservices.azure.com
az network private-dns link vnet create --resource-group <resource-group> --zone-name privatelink.cognitiveservices.azure.com --name <link-name> --virtual-network <virtual-network-resource-id> --registration-enabled false

az network private-endpoint dns-zone-group create --resource-group <resource-group> --endpoint-name <private-endpoint-name> --name default --private-dns-zone privatelink.cognitiveservices.azure.com --zone-name cognitiveservices
az network private-endpoint dns-zone-group add --resource-group <resource-group> --endpoint-name <private-endpoint-name> --name default --private-dns-zone privatelink.openai.azure.com --zone-name openai
az network private-endpoint dns-zone-group add --resource-group <resource-group> --endpoint-name <private-endpoint-name> --name default --private-dns-zone privatelink.services.ai.azure.com --zone-name servicesai
:
CIS_COMMANDS

setting 2.21 all review 'Ensure Agent Network Injection is Configured for Microsoft Foundry Accounts that Host Agents (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az network vnet subnet create --resource-group <resource-group> --vnet-name <virtual-network-name> --name <agent-subnet-name> --address-prefixes <address-
prefix> --delegations Microsoft.App/environments

az rest --method PUT --url "https://management.azure.com/subscriptions/<subscription-
id>/resourceGroups/<resource-
group>/providers/Microsoft.CognitiveServices/accounts/<new-account-name>?api-version=2026-05-01" --body '{"location": "<region>", "kind": "AIServices", "sku": {"name": "S0"}, "identity": {"type": "SystemAssigned"}, "properties": {"allowProjectManagement": true, "customSubDomainName": "<new-account-name>", "networkInjections": [{"scenario": "agent", "subnetArmId": "<agent-subnet-resource-
id>", "useMicrosoftManagedNetwork": false}]}}'
:
CIS_COMMANDS

setting 3.2 all review 'Ensure '\''Public Network Access'\'' is Disabled for Azure AI Bot Service (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az resource update \
  --ids <bot-resource-id> \
  --set properties.publicNetworkAccess=Disabled
:
CIS_COMMANDS

setting 3.4 all review 'Ensure Data is Encrypted with a Customer-Managed Key for Azure AI Bot Service (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az resource update \
  --ids <bot-resource-id> \
  --set properties.isCmekEnabled=true properties.cmekKeyVaultUrl=<key-uri>
:
CIS_COMMANDS

setting 4.3 all review 'Ensure Private Endpoints are Used to Access Azure AI Search (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az network private-endpoint create \
  --name <private-endpoint-name> \
  --resource-group <resource-group-name> \
  --vnet-name <vnet-name> \
  --subnet <subnet-name> \
  --private-connection-resource-id <search-service-resource-id> \
  --group-id searchService \
  --connection-name <connection-name>
:
CIS_COMMANDS

setting 4.4 all review 'Ensure that '\''Public Network Access'\'' is '\''Disabled'\'' for Azure AI Search (Automated)' 'part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
az search service update --name <search-service-name> --resource-group <resource-
group-name> --public-network-access disabled
:
CIS_COMMANDS

setting 4.5 all review 'Ensure Azure AI Search Objects are Encrypted with Customer-Managed Keys where Required (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az resource update \
  --name <search-service-name> \
  --resource-group <resource-group-name> \
  --resource-type searchServices \
  --namespace Microsoft.Search \
  --set properties.encryptionWithCmk.enforcement=Enabled
:
CIS_COMMANDS

setting 4.6 all review 'Ensure Indexer Data Source Connections Use a Managed Identity Instead of Embedded Credentials (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; a file has to be edited' <<'CIS_COMMANDS'
set -e
az search service update \
  --name <search-service-name> \
  --resource-group <resource-group-name> \
  --identity-type SystemAssigned
:
CIS_COMMANDS

setting 4.8 all review 'Ensure a Shared Private Link is Used for Indexer Connections to Network-Restricted Data Sources (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az search service shared-private-link-resource create \
  --name <shared-private-link-name> \
  --service-name <search-service-name> \
  --resource-group <resource-group-name> \
  --group-id <group-id> \
  --resource-id <target-data-source-resource-id> \
  --request-message "Please approve"
:
CIS_COMMANDS

setting 4.9 all review 'Ensure Private DNS Zones are Configured for Azure AI Search Private Endpoints (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; part of it is file content or output, not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az network private-dns zone create --resource-group <dns-resource-group> --name privatelink.search.windows.net
az network private-dns link vnet create --resource-group <dns-resource-group> --zone-name privatelink.search.windows.net --name <link-name> --virtual-network <client-vnet-resource-id> --registration-enabled false

az network private-endpoint dns-zone-group create --resource-group <resource-group-
name> --endpoint-name <private-endpoint-name> --name default --private-dns-zone <zone-resource-id> --zone-name search
:
CIS_COMMANDS

setting 5.3 all review 'Ensure that Traffic is Encrypted Between Cluster Worker Nodes (Manual)' 'CIS marks it as Manual; a long script had wrapped lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
#!/bin/bash
set -euo pipefail
keystore_dbfs_file="/dbfs/<keystore-directory>/jetty_ssl_driver_keystore.jks"max_attempts=30
while [ ! -f ${keystore_dbfs_file} ]; do
  if [ "$max_attempts" == 0 ]; then
    echo "ERROR: Unable to find the file: $keystore_dbfs_file. Failing the script."
    exit 1
  fi
  sleep 2s
  ((max_attempts--))
done
sasl_secret=$(sha256sum $keystore_dbfs_file | cut -d' ' -f1)
if [ -z "${sasl_secret}" ]; then
  echo "ERROR: Unable to derive the secret. Failing the script."
  exit 1
fi
local_keystore_file="$DB_HOME/keys/jetty_ssl_driver_keystore.jks" local_keystore_password="gb1gQqZ9ZIHS"
if [[ $DB_IS_DRIVER = "TRUE" ]]; then
  driver_conf=${DB_HOME}/driver/conf/spark-branch.conf
  if [ ! -e $driver_conf ]; then
    touch $driver_conf
  fi
  cat << EOF >> $driver_conf
  [driver] {
    "spark.authenticate" = true
    "spark.authenticate.secret" = "$sasl_secret"
    "spark.network.crypto.enabled" = true
    "spark.network.crypto.saslFallback" = false
    "spark.ssl.enabled" = true
    "spark.ssl.keyPassword" = "$local_keystore_password"
    "spark.ssl.keyStore" = "$local_keystore_file"
    "spark.ssl.keyStorePassword" = "$local_keystore_password"
    "spark.ssl.protocol" = "TLSv1.3"
    "spark.ssl.standalone.enabled" = true
    "spark.ssl.ui.enabled" = true
  }
EOF
fi
spark_defaults_conf="$DB_HOME/spark/conf/spark-defaults.conf"
if [ ! -e $spark_defaults_conf ]; then
  touch $spark_defaults_conf
fi
cat << EOF >> $spark_defaults_conf
spark.authenticate true
spark.authenticate.secret $sasl_secret
spark.network.crypto.enabled true
spark.network.crypto.saslFallback false
spark.ssl.enabled true
spark.ssl.keyPassword $local_keystore_password
spark.ssl.keyStore $local_keystore_file
spark.ssl.keyStorePassword $local_keystore_password
spark.ssl.protocol TLSv1.3
spark.ssl.standalone.enabled true
spark.ssl.ui.enabled true
EOF
CIS_COMMANDS

setting 5.8 all review 'Ensure Critical Data in Azure Databricks is Encrypted with Customer-managed Keys (CMK) (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az keyvault set-policy --name <keyvault-name> --key-permissions get wrapKey unwrapKey --object-id <azure-databricks-service-object-id>

az keyvault key create --vault-name <keyvault-name> --name <key-name> --protection <"software" or "hsm">

az databricks workspace update --name <databricks-workspace-name> --resource-group <resource-group-name> --managed-services-key-name <key-name> --managed-services-key-vault <keyvault-uri> --managed-services-key-version <key-version>
:
CIS_COMMANDS

setting 5.10 all review 'Ensure '\''Allow Public Network Access'\'' is set to '\''Disabled'\'' (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az databricks workspace update --resource-group <resource-group> --name <workspace> --public-network-access Disabled
:
CIS_COMMANDS

setting 5.11 all review 'Ensure Private Endpoints are used to access Azure Databricks workspaces (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az network private-endpoint create --resource-group <resource-group> --name <private-endpoint> --location <location> --vnet-name <virtual-network> --subnet <subnet> --private-connection-resource-id <workspace> --connection-name <private-
endpoint-connection> --group-id <browser_authentication| databricks_ui_api>
:
CIS_COMMANDS

setting 5.13 all review 'Ensure '\''Required NSG Rules'\'' is not set to '\''All Rules'\'' for Azure Databricks Workspaces (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az databricks workspace update --resource-group <resource-group> --name <workspace> --required-nsg-rules NoAzureDatabricksRules
:
CIS_COMMANDS

setting 5.14 all review 'Ensure Customer-managed Keys are Configured for Azure Databricks Managed Disks (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az keyvault key create --vault-name <keyvault-name> --name <key-name> --protection <"software" or "hsm">

az databricks workspace update --name <databricks-workspace-name> --resource-group <resource-group-name> --disk-key-name <key-name> --disk-key-vault <keyvault-uri> --disk-key-version <key-version> --disk-key-auto-rotation <true-or-false>

az keyvault role assignment create --role "Key Vault Crypto Service Encryption User" --assignee <managed-disk-identity-principal-id>
:
CIS_COMMANDS

setting 5.15 all review 'Ensure Customer-managed Keys are Configured for Azure Databricks DBFS Root Storage (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az keyvault key create --name <key-name> --vault-name <keyvault-name>

az databricks workspace update --name <databricks-workspace-name> --resource-group <resource-group-name> --prepare-encryption

az keyvault role assignment create --role "Key Vault Crypto Service Encryption User" --assignee <workspace-storage-account-identity-principal-id>

az databricks workspace update --name <databricks-workspace-name> --resource-group <resource-group-name> --key-source Microsoft.Keyvault --key-name <key-name> --key-vault <keyvault-uri> --key-version <key-version>
:
CIS_COMMANDS

setting 5.16 all review 'Ensure '\''Infrastructure Encryption'\'' is Enabled for Azure Databricks (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az databricks workspace create --name <databricks-workspace-name> --resource-group <resource-group-name> --location <location> --sku premium --require-infrastructure-encryption
:
CIS_COMMANDS

setting 5.22 all review 'Ensure Private DNS Zones are Configured for Azure Databricks Private Endpoints (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; part of it is file content or output, not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az network private-dns zone create --resource-group <dns-resource-group> --name privatelink.azuredatabricks.net
az network private-dns link vnet create --resource-group <dns-resource-group> --zone-name privatelink.azuredatabricks.net --name <link-name> --virtual-network <client-vnet-resource-id> --registration-enabled false

az network private-endpoint dns-zone-group create --resource-group <resource-group-
name> --endpoint-name <private-endpoint-name> --name default --private-dns-zone <zone-resource-id> --zone-name databricks
:
CIS_COMMANDS

setting 7.1 all review 'Ensure '\''Public Network Access'\'' is '\''Disabled'\'' for Azure AI Video Indexer (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az resource update --ids <account-resource-id> --api-version 2025-04-01 --set properties.publicNetworkAccess=Disabled
:
CIS_COMMANDS

setting 7.2 all review 'Ensure a Private Endpoint is Used to Access Azure AI Video Indexer (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az network private-endpoint create --name <endpoint-name> --resource-group <resource-group> --vnet-name <vnet-name> --subnet <subnet-name> --private-connection-resource-id <account-resource-id> --group-id account --connection-name <connection-name>
:
CIS_COMMANDS

setting 7.3 all review 'Ensure the Storage Account Linked to Azure AI Video Indexer Uses the Trusted-Service Exception with a Managed Identity (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; part of it is file content or output, not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az role assignment create --assignee <managed-identity-principal-id> --role "Storage Blob Data Owner" --scope <storage-account-resource-id>

az storage account update --name <storage-account-name> --resource-group <resource-
group> --default-action Deny --bypass AzureServices
:
CIS_COMMANDS

setting 7.9 all review 'Ensure Private DNS Zones are Configured for Azure AI Video Indexer Private Endpoints (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; part of it is file content or output, not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az network private-dns zone create --resource-group <dns-resource-group> --name privatelink.api.videoindexer.ai
az network private-dns link vnet create --resource-group <dns-resource-group> --zone-name privatelink.api.videoindexer.ai --name <link-name> --virtual-network <client-vnet-resource-id> --registration-enabled false

az network private-endpoint dns-zone-group create --resource-group <resource-group-
name> --endpoint-name <private-endpoint-name> --name default --private-dns-zone <zone-resource-id> --zone-name videoindexer
:
CIS_COMMANDS

setting 9.3 all review 'Ensure a Managed Identity is Enabled on Azure Health Bot (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az resource update \
  --resource-group <resource-group> \
  --name <health-bot-name> \
  --resource-type "Microsoft.HealthBot/healthBots" \
  --set identity.type="SystemAssigned"
:
CIS_COMMANDS

setting 11.5 all review 'Ensure Cross-Tenant Partner Application Access to the GeoCatalog is Explicitly Authorized and Scoped to Least Privilege (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
az role assignment delete --assignee <partner-service-principal-id> --role "GeoCatalog Administrator" --scope <geocatalog-resource-id>

az role assignment create --assignee <partner-service-principal-id> --role "GeoCatalog Reader" --scope <geocatalog-resource-id>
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
