#!/usr/bin/env bash
# CIS Microsoft Azure AI ML Services Benchmark v1.0.0 - Level 1
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l1_azure_ai_ml_services_v1.sh                          list the settings, change nothing
#   ./l1_azure_ai_ml_services_v1.sh --show                   list them with their commands
#   ./l1_azure_ai_ml_services_v1.sh --apply             run every "ready" setting
#   ./l1_azure_ai_ml_services_v1.sh --apply --only ID   run one setting, also a "review" one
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
    LOG="$PWD/l1_azure_ai_ml_services_v1-$(date +%Y%m%d-%H%M%S).log"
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

TOTAL=39; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 2.1.1.1 all review 'Ensure Azure Content Understanding Uses a Managed Identity to Access Connected Storage (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
az cognitiveservices account identity assign --resource-group <resource-group> --name <account-name>
principalId=$(az cognitiveservices account identity show --resource-group <resource-group> --name <account-name> --query principalId -o tsv)
az role assignment create --assignee $principalId --role "Storage Blob Data Contributor" --scope <storage-account-resource-id>
:
CIS_COMMANDS

setting 2.1.1.2 all review 'Ensure Content Filtering (Guardrails) is Enabled in Blocking Mode on Model Deployments Used by Content Understanding (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited' <<'CIS_COMMANDS'
set -e
az cognitiveservices account deployment update --name <account-name> --resource-group <resource-group> --deployment-name <deployment-name> --rai-policy-name <blocking-policy-name>
:
CIS_COMMANDS

setting 2.1.2.1 all review 'Ensure Azure Translator Uses a Managed Identity to Access Connected Storage (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az cognitiveservices account identity assign --resource-group <resource-group> --name <account-name>
principalId=$(az cognitiveservices account identity show --resource-group <resource-group> --name <account-name> --query principalId -o tsv)
az role assignment create --assignee $principalId --role "Storage Blob Data Contributor" --scope <storage-account-resource-id>
:
CIS_COMMANDS

setting 2.1.5.1 all review 'Ensure Azure Language Uses a Managed Identity to Access Connected Storage (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az cognitiveservices account identity assign --resource-group <resource-group> --name <account-name>
principalId=$(az cognitiveservices account identity show --resource-group <resource-group> --name <account-name> --query principalId -o tsv)
az role assignment create --assignee $principalId --role "Storage Blob Data Contributor" --scope <storage-account-resource-id>
:
CIS_COMMANDS

setting 2.1.6.1 all review 'Ensure Azure Document Intelligence Uses a Managed Identity to Access Connected Storage (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
az cognitiveservices account identity assign --resource-group <resource-group> --name <account-name>
principalId=$(az cognitiveservices account identity show --resource-group <resource-group> --name <account-name> --query principalId -o tsv)
az role assignment create --assignee $principalId --role "Storage Blob Data Reader" --scope <storage-account-resource-id>
:
CIS_COMMANDS

setting 2.2.1 all review 'Ensure Unused Immersive Reader Accounts are Decommissioned (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
az cognitiveservices account delete --name <account-name> --resource-group <resource-group>
az cognitiveservices account purge --name <account-name> --resource-group <resource-group> --location <location>
:
CIS_COMMANDS

setting 2.4.3 all review 'Ensure '\''Local Authentication'\'' is '\''Disabled'\'' for Azure Machine Learning Compute (Automated)' 'part of it is file content or output, not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az ml compute create --resource-group <resource-group> --workspace-name <workspace-
name> --file <compute-definition>.yml
:
CIS_COMMANDS

setting 2.4.7 all review 'Ensure '\''Storage Account Access'\'' is set to '\''Identity-Based Access'\'' for Azure Machine Learning Workspaces (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az ml workspace update --name <workspace-name> --resource-group <resource-group> --system-datastores-auth-mode identity
:
CIS_COMMANDS

setting 2.4.8 all review 'Ensure Diagnostic Settings are Configured for Azure Machine Learning Workspaces (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az monitor diagnostic-settings create --name <setting-name> --resource /subscriptions/<subscription-id>/resourceGroups/<resource-
group>/providers/Microsoft.MachineLearningServices/workspaces/<workspace-name> --workspace <log-analytics-workspace-resource-id> --logs "[{categoryGroup:allLogs,enabled:true}]"
:
CIS_COMMANDS

setting 2.4.9 all review 'Ensure '\''Idle Shutdown'\'' is Enabled for Azure Machine Learning Compute Instances (Automated)' 'part of it is file content or output, not a command; it has a placeholder to fill in; a file has to be edited' <<'CIS_COMMANDS'
set -e
az ml compute create --resource-group <resource-group> --workspace-name <workspace-
name> --file <compute-instance-definition>.yml
:
CIS_COMMANDS

setting 2.4.11 all review 'Ensure a Workspace-Managed Virtual Network is Enabled for Azure Machine Learning Workspaces (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
az ml compute delete --name <compute-name> --resource-group <resource-group> --workspace-name <workspace-name> --yes
az ml online-endpoint delete --name <endpoint-name> --resource-group <resource-
group> --workspace-name <workspace-name> --yes

az ml workspace update --name <workspace-name> --resource-group <resource-group> --managed-network allow_internet_outbound
:
CIS_COMMANDS

setting 2.9.1 all review 'Ensure Only Approved and Generally Available Models are Deployed on Azure OpenAI in Foundry Models Accounts (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; part of it is file content or output, not a command; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
az cognitiveservices account deployment delete --resource-group <resource-group> --name <account-name> --deployment-name <deployment-name>

az cognitiveservices account deployment create --resource-group <resource-group> --name <account-name> --deployment-name <deployment-name> --model-name <approved-
model> --model-version <ga-version> --model-format OpenAI --sku-name Standard --sku-capacity 1
:
CIS_COMMANDS

setting 2.10 all review 'Ensure '\''Local Authentication'\'' is Disabled for Microsoft Foundry Accounts (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
az resource update --resource-group <resource-group> --name <account-name> --resource-type Microsoft.CognitiveServices/accounts --set properties.disableLocalAuth=true
:
CIS_COMMANDS

setting 2.11 all review 'Ensure '\''Default Network Access Rule'\'' is '\''Deny'\'' for Microsoft Foundry Accounts (Automated)' 'a command was rejoined from several lines; part of it is file content or output, not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az cognitiveservices account network-rule add --resource-group <resource-group> --name <account-name> --ip-address <ip-address-or-cidr>
az network vnet subnet update --ids <subnet-resource-id> --service-endpoints Microsoft.CognitiveServices
az cognitiveservices account network-rule add --resource-group <resource-group> --name <account-name> --subnet <subnet-resource-id>
az resource update --resource-group <resource-group> --name <account-name> --resource-type Microsoft.CognitiveServices/accounts --set properties.networkAcls.defaultAction=Deny

Add-AzCognitiveServicesAccountNetworkRule -ResourceGroupName <resource-group> -Name <account-name> -IPAddressOrRange <ip-address-or-cidr>
# The subnet needs the Microsoft.CognitiveServices service endpoint (Set-AzVirtualNetworkSubnetConfig -ServiceEndpoint).
Add-AzCognitiveServicesAccountNetworkRule -ResourceGroupName <resource-group> -Name <account-name> -VirtualNetworkResourceId <subnet-resource-id>
Update-AzCognitiveServicesAccountNetworkRuleSet -ResourceGroupName <resource-group> -Name <account-name> -DefaultAction Deny
:
CIS_COMMANDS

setting 2.15 all review 'Ensure a System-Assigned Managed Identity is Configured for Microsoft Foundry Accounts (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az cognitiveservices account identity assign --resource-group <resource-group> --name <account-name>
:
CIS_COMMANDS

setting 2.16 all review 'Ensure Diagnostic Settings are Configured for Microsoft Foundry Accounts (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az monitor diagnostic-settings create --name <setting-name> --resource <account-
resource-id> --workspace <log-analytics-workspace-id> --logs "[{\"category\":\"Audit\",\"enabled\":true},{\"category\":\"RequestResponse\",\"enabled\":true},{\"category\":\"Trace\",\"enabled\":true}]"
:
CIS_COMMANDS

setting 2.17 all review 'Ensure Outbound Network Access is Restricted for Microsoft Foundry Accounts (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az resource update --resource-group <resource-group> --name <account-name> --resource-type Microsoft.CognitiveServices/accounts --set properties.restrictOutboundNetworkAccess=true properties.allowedFqdnList="['contoso.com']"
:
CIS_COMMANDS

setting 2.18 all review 'Ensure Microsoft Foundry RBAC Roles Are Assigned at the Lowest Applicable Scope (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
az role assignment create \
  --assignee-object-id "<principal-object-id>" \
  --assignee-principal-type ServicePrincipal \
  --role "eed3b665-ab3a-47b6-8f48-c9382fb1dad6" \
  --scope "/subscriptions/<subscription-id>/resourceGroups/<resource-
group>/providers/Microsoft.CognitiveServices/accounts/<foundry-
resource>/projects/<project>/agents/<agent>"

az role assignment delete --ids "<role-assignment-id>"
:
CIS_COMMANDS

setting 2.19 all review 'Ensure Microsoft Foundry Agent Identities Have an Assigned Owner and Sponsor (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az rest --method POST \
  --url 'https://graph.microsoft.com/v1.0/servicePrincipals/<agent-identity-object-
id>/microsoft.graph.agentIdentity/owners/$ref' \
  --headers 'Content-Type=application/json' \
  --body '{"@odata.id": "https://graph.microsoft.com/v1.0/directoryObjects/<owner-
object-id>"}'
az rest --method POST \
  --url 'https://graph.microsoft.com/v1.0/servicePrincipals/<agent-identity-object-
id>/microsoft.graph.agentIdentity/sponsors/$ref' \
  --headers 'Content-Type=application/json' \
  --body '{"@odata.id": "https://graph.microsoft.com/v1.0/directoryObjects/<sponsor-object-id>"}'
:
CIS_COMMANDS

setting 3.1 all review 'Ensure '\''Local Authentication'\'' is Disabled for Azure AI Bot Service (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
az resource update \
  --ids <bot-resource-id> \
  --set properties.disableLocalAuth=true
:
CIS_COMMANDS

setting 3.3 all review 'Ensure Diagnostic Settings are Configured for Azure AI Bot Service (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az monitor diagnostic-settings create \
  --name <setting-name> \
  --resource <bot-resource-id> \
  --workspace <log-analytics-workspace-id> \
  --logs '[{"categoryGroup":"allLogs","enabled":true}]'
:
CIS_COMMANDS

setting 3.6 all review 'Ensure the Messaging Endpoint is a Valid HTTPS URI for Azure AI Bot Service (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az bot update \
  --name <bot-name> \
  --resource-group <resource-group> \
  --endpoint <https-endpoint-url>
:
CIS_COMMANDS

setting 4.1 all review 'Ensure that Local Authentication is Disabled (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
az search service update \
  --name <search-service-name> \
  --resource-group <resource-group-name> \
  --disable-local-auth true
:
CIS_COMMANDS

setting 4.2 all review 'Ensure Network Access is Restricted to Selected IP Addresses (Automated)' 'part of it is file content or output, not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az search service update --name <search-service-name> --resource-group <resource-
group-name> --ip-rules "<approved-ip-or-cidr-1>;<approved-ip-or-cidr-2>"
:
CIS_COMMANDS

setting 4.7 all review 'Ensure Diagnostic Settings are Configured for Azure AI Search (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az monitor diagnostic-settings create \
  --name <diagnostic-setting-name> \
  --resource <search-service-resource-id> \
  --workspace <log-analytics-workspace-resource-id> \
  --logs '[{"categoryGroup":"allLogs","enabled":true}]'
:
CIS_COMMANDS

setting 5.1 all review 'Ensure that Azure Databricks is deployed in a customer- managed virtual network (VNet) (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az databricks workspace create --name <databricks-workspace-name> \
    --resource-group <resource-group-name> \
    --location <region> \
    --managed-resource-group <managed-rg-name> \
    --vnet <vnet-name-or-resource-id> \
    --private-subnet <private-subnet-name> \
    --public-subnet <public-subnet-name>
:
CIS_COMMANDS

setting 5.2 all review 'Ensure that Network Security Groups on Azure Databricks Subnets Deny Outbound Internet Traffic (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
az network nsg rule delete --resource-group <nsg-resource-group-name> --nsg-name <nsg-name> --name <allow-rule-name>

az network nsg rule create --resource-group <nsg-resource-group-name> --nsg-name <nsg-name> \
    --name allow-<destination-name> --priority <unused-priority-below-4000> --direction Outbound --access Allow \
    --protocol '*' --source-address-prefixes VirtualNetwork --source-port-ranges '*' \
    --destination-address-prefixes <service-tag-or-address-prefix> --destination-port-ranges '*'

az network nsg rule create --resource-group <nsg-resource-group-name> --nsg-name <nsg-name> \
    --name deny-internet-outbound --priority 4000 --direction Outbound --access Deny \
    --protocol '*' --source-address-prefixes VirtualNetwork --source-port-ranges '*' \
    --destination-address-prefixes Internet --destination-port-ranges '*'
:
CIS_COMMANDS

setting 5.7 all review 'Ensure that Diagnostic Log Delivery is Configured for Azure Databricks (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az monitor diagnostic-settings create --name "DatabricksLogging" --resource <databricks-resource-id> --logs '[{"category": "accounts", "enabled": true}, {"category": "Clusters", "enabled": true}, {"category": "Notebooks", "enabled": true}, {"category": "Jobs", "enabled": true}]' --workspace <log-analytics-id>

az monitor log-analytics workspace update --resource-group <resource-group> --name <log-analytics-name> --retention-time 365

az monitor activity-log alert create --name "DatabricksAnomalyAlert" --resource-group <resource-group> --scopes <databricks-resource-id> --condition "contains 'UnauthorizedAccess'"
:
CIS_COMMANDS

setting 5.9 all review 'Ensure '\''No Public IP'\'' is Set to '\''Enabled'\'' (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az databricks workspace update --resource-group <resource-group> --name <workspace> --enable-no-public-ip true
:
CIS_COMMANDS

setting 5.12 all review 'Ensure Azure Databricks groups are reviewed periodically (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
az role assignment delete \
  --assignee "<principal-id>" \
  --role "<role-name>" \
  --scope "<assignment-scope>"
:
CIS_COMMANDS

setting 7.4 all review 'Ensure Least-Privilege RBAC Roles are Assigned on Azure AI Video Indexer Accounts (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az role assignment create --assignee <principal-id> --role "Video Indexer Restricted Viewer" --scope <account-resource-id>
:
CIS_COMMANDS

setting 7.5 all review 'Ensure Diagnostic Settings are Configured for Azure AI Video Indexer (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az monitor diagnostic-settings create --name vi-diagnostics --resource <account-
resource-id> --workspace <log-analytics-workspace-id> --logs '[{"categoryGroup":"allLogs","enabled":true}]'
:
CIS_COMMANDS

setting 9.4 all review 'Ensure Diagnostic Settings are Configured for Azure Health Bot (Automated)' 'it has a placeholder to fill in; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
az monitor diagnostic-settings create \
  --name <diagnostic-setting-name> \
  --resource <health-bot-resource-id> \
  --logs '[{"categoryGroup":"allLogs","enabled":true}]' \
  --workspace <log-analytics-workspace-id>
:
CIS_COMMANDS

setting 11.1 all review 'Ensure a User-Assigned Managed Identity is Configured for the GeoCatalog (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az identity create --name <identity-name> --resource-group <resource-group>

az resource update --ids <geocatalog-resource-id> --set identity.type="UserAssigned" --set identity.userAssignedIdentities."<user-assigned-
identity-resource-id>"={}
:
CIS_COMMANDS

setting 11.3 all review 'Ensure Diagnostic Settings are Configured to Capture Audit and Ingestion Logs for the GeoCatalog (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az monitor diagnostic-settings create --name geocatalog-logs --resource <geocatalog-resource-id> --workspace <log-analytics-workspace-id> --logs '[{"category":"Audit","enabled":true},{"category":"Ingestion","enabled":true}]'
:
CIS_COMMANDS

setting 11.4 all review 'Ensure GeoCatalog RBAC Role Assignments Follow Least Privilege (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
az role assignment delete --assignee <assignee-object-id> --role "GeoCatalog Administrator" --scope <geocatalog-resource-id>

az role assignment create --assignee <assignee-object-id> --role "GeoCatalog Reader" --scope <geocatalog-resource-id>
:
CIS_COMMANDS

setting 12.1 all review 'Ensure the Azure SRE Agent Managed Identity Uses the '\''Reader'\'' Permission Level Unless Direct Autonomous Remediation Is Required (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
az role assignment delete \
  --assignee <agent-managed-identity-principal-id> \
  --role "<contributor-role-name>" \
  --scope /subscriptions/<subscription-id>/resourceGroups/<resource-group-name>
:
CIS_COMMANDS

setting 12.2 all review 'Ensure Managed Resource Groups Assigned to Azure SRE Agent Are Explicitly and Minimally Scoped (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
az role assignment delete \
  --assignee <agent-managed-identity-principal-id> \
  --scope /subscriptions/<subscription-id>

az role assignment create \
  --assignee <agent-managed-identity-principal-id> \
  --role Reader \
  --scope /subscriptions/<subscription-id>/resourceGroups/<resource-group-name>
:
CIS_COMMANDS

setting 12.5 all review 'Ensure the '\''SRE Agent Administrator'\'' Role Is Restricted to a Minimal, Named Set of Users (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
az role assignment delete \
  --assignee <user-principal-name-or-object-id> \
  --role "SRE Agent Administrator" \
  --scope <agent-resource-id>

az role assignment create \
  --assignee <user-principal-name-or-object-id> \
  --role "SRE Agent Standard User" \
  --scope <agent-resource-id>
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
