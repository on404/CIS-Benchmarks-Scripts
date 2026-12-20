#!/usr/bin/env bash
# CIS Microsoft Azure Foundations Benchmark v7.0.0 - Level 2
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l2_azure_foundations_v7.sh                          list the settings, change nothing
#   ./l2_azure_foundations_v7.sh --show                   list them with their commands
#   ./l2_azure_foundations_v7.sh --apply             run every "ready" setting
#   ./l2_azure_foundations_v7.sh --apply --only ID   run one setting, also a "review" one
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
        echo "This script is for Microsoft Azure Foundations, but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/l2_azure_foundations_v7-$(date +%Y%m%d-%H%M%S).log"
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

TOTAL=44; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 5.5 all review 'Ensure that a Dedicated Role is Assigned Permissions for Administering Resource Locks (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
az role assignment create --assignee <object-id> --role "Locks Contributor" --scope <scope>

az role definition create --role-definition '{"Name":"Resource Lock Administrator","Description":"Can Administer Resource Locks","Actions":["Microsoft.Authorization/locks/*"],"AssignableScopes":["/providers/Microsoft.Management/managementGroups/<management-group-name>"]}'
az role assignment create --assignee <object-id> --role "Resource Lock Administrator" --scope <scope>

$role = Get-AzRoleDefinition "User Access Administrator"
$role.Id = $null
$role.Name = "Resource Lock Administrator"
$role.Description = "Can Administer Resource Locks"
$role.Actions.Clear()
$role.Actions.Add("Microsoft.Authorization/locks/*")
$role.AssignableScopes.Clear()
# Scope the role to a management group $role.AssignableScopes.Add("/providers/Microsoft.Management/managementGroups/<manag
ement-group-name>")
New-AzRoleDefinition -Role $role
Get-AzRoleDefinition "Resource Lock Administrator"
New-AzRoleAssignment -ObjectId <object-id> -RoleDefinitionName "Resource Lock Administrator" -Scope <scope>
:
CIS_COMMANDS

setting 5.11 all review 'Ensure Service Principals Holding Azure Role Assignments Do Not Use Client Secrets (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
az ad app credential delete --id <app-id> --key-id <key-id>

az ad sp credential list --id <service-principal-object-id> --output table
az ad sp credential delete --id <service-principal-object-id> --key-id <key-id>
:
CIS_COMMANDS

setting 6.1.1.3 all review 'Ensure the Storage Account Containing the Container with Activity Logs is Encrypted with Customer-managed Key (CMK) (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az storage account update --name <name of the storage account> --resource-group <resource group for a storage account> --encryption-key-source=Microsoft.Keyvault --encryption-key-vault <Key Vault URI> --encryption-key-name <KeyName> --encryption-key-version <Key Version>
:
CIS_COMMANDS

setting 6.1.1.5 all review 'Ensure that Network Security Group Flow Logs are Captured and Sent to Log Analytics (LEGACY) (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
az network watcher flow-log update --location <location> --name <flow-log-name> --enabled true --traffic-analytics true --workspace <log-analytics-workspace-id>
:
CIS_COMMANDS

setting 6.1.3.1 all review 'Ensure Application Insights are Configured (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az monitor app-insights component create --app <app name> --resource-group <resource group name> --location <location> --kind "web" --retention-time <INT days to retain logs> --workspace <log analytics workspace ID> --subscription <subscription ID>
:
CIS_COMMANDS

setting 6.1.6 all review 'Ensure that '\''Public Network Access'\'' for Ingestion and Queries is '\''Disabled'\'' for Log Analytics Workspaces (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az monitor log-analytics workspace update --resource-group <resource-group-name> --workspace-name <workspace-name> --ingestion-access Disabled --query-access Disabled
:
CIS_COMMANDS

setting 6.2 all review 'Ensure that Resource Locks are set for Mission-Critical Azure Resources (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az lock create --name <lock-name> --lock-type CanNotDelete --resource-group <resource-group-name> --resource-name <resource-name> --resource-type <resource-
type>
:
CIS_COMMANDS

setting 7.2.3 all review 'Ensure the SSL Policy'\''s '\''Min protocol version'\'' is Set to '\''TLSv1_3'\'' on Azure Application Gateway (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az network application-gateway ssl-policy set --resource-group <resource-group> --gateway-name <application-gateway> --policy-type CustomV2 --min-protocol-version TLSv1_3

az network application-gateway ssl-profile update --resource-group <resource-group> --gateway-name <application-gateway> --name <ssl-profile> --policy-type CustomV2 --min-protocol-version TLSv1_3
:
CIS_COMMANDS

setting 7.2.4 all review 'Ensure Bot Protection is Enabled in Azure Web Application Firewall Policy on Azure Application Gateway (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az network application-gateway waf-policy managed-rule rule-set add --resource-group <resource-group> --policy-name <firewall-policy> --type Microsoft_BotManagerRuleSet --version <0.1|1.0|1.1>
:
CIS_COMMANDS

setting 7.2.5 all review 'Ensure Request Body Inspection is Enabled in Azure Web Application Firewall policy on Azure Application Gateway (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az network application-gateway waf-policy update --ids <firewall-policy> --policy-settings request-body-check=true
:
CIS_COMMANDS

setting 7.5 all review 'Ensure that Network Watcher is '\''Enabled'\'' for Azure Regions That are in Use (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az network watcher configure --locations <region> --enabled true --resource-group <resource_group>
:
CIS_COMMANDS

setting 7.6 all review 'Ensure that Virtual Network Flow Log Retention Days is Set to Greater than or Equal to 90 (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az network watcher flow-log update --location <location> --name <flow-log> --retention <number-of-days>
:
CIS_COMMANDS

setting 7.7 all review 'Ensure '\''Authentication type'\'' is Set to '\''Microsoft Entra ID'\'' Only for Azure VPN Gateway Point-to-Site Configuration (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az network vnet-gateway update --resource-group <resource-group> --name <gateway-
name> --client-protocol <existing-protocols> OpenVPN --vpn-auth-type <existing-
auth-type> AAD --aad-tenant "https://login.microsoftonline.com/<tenant-id>" --aad-audience "c632b3df-fb67-4d84-bdcf-b95ad541b5c8" --aad-issuer "https://sts.windows.net/<tenant-id>/"

az network vnet-gateway update --resource-group <resource-group> --name <gateway-
name> --client-protocol OpenVPN --vpn-auth-type AAD
:
CIS_COMMANDS

setting 7.8 all review 'Ensure that Network Security Groups override the default '\''VirtualNetwork'\'' allow rules (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az network nsg rule create --resource-group <resource-group> --nsg-name <network-
security-group> --name DenyAllInbound --priority <priority> --direction Inbound --access Deny --protocol '*' --source-address-prefixes '*' --source-port-ranges '*' --destination-address-prefixes '*' --destination-port-ranges '*'
az network nsg rule create --resource-group <resource-group> --nsg-name <network-
security-group> --name DenyAllOutbound --priority <priority> --direction Outbound --access Deny --protocol '*' --source-address-prefixes '*' --source-port-ranges '*' --destination-address-prefixes '*' --destination-port-ranges '*'
:
CIS_COMMANDS

setting 7.9 all review 'Ensure Azure Network Security Perimeter is Used to Secure Azure Platform-as-a-service Resources (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; part of it is file content or output, not a command; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
az network perimeter create --resource-group <resource-group> --name <network-security-perimeter> --location <location>

az network perimeter profile list --resource-group <resource-group> --perimeter-name <network-security-perimeter>

az network perimeter profile create --resource-group <resource-group> --perimeter-name <network-security-perimeter> --name <profile>

az network perimeter profile access-rule create --resource-group <resource-
group> --perimeter-name <network-security-perimeter> --profile-name <profile> --access-rule-name <access-rule> --direction Inbound --address-prefixes "<address-prefix>"

az network perimeter association create --resource-group <resource-group> --perimeter-name <network-security-perimeter> --association-name <association> --private-link-resource "{id:<paas-resource-id>}" --profile "{id:<profile-
id>}" --access-mode Enforced

az network perimeter association update --resource-group <resource-group> --perimeter-name <network-security-perimeter> --association-name <association> --access-mode Enforced

az network perimeter profile access-rule delete --resource-group <resource-
group> --perimeter-name <network-security-perimeter> --profile-name <profile> --access-rule-name <access-rule>
:
CIS_COMMANDS

setting 7.10 all review 'Ensure Azure Web Application Firewall (WAF) is Enabled on Azure Front Door (Automated)' 'a command was rejoined from several lines; part of it is file content or output, not a command; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
az network front-door waf-policy create --name <waf-policy-name> --resource-group <resource-group> --sku Premium_AzureFrontDoor --disabled false --mode Prevention

az afd security-policy create --resource-group <resource-group> --profile-name <profile-name> --security-policy-name <security-policy-name> --domains <domain-id-
1> <domain-id-2> --waf-policy <waf-policy-id>
:
CIS_COMMANDS

setting 7.11 all review 'Ensure '\''Default outbound access'\'' is Set to '\''Disabled'\'' for Virtual Network Subnets (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az network vnet subnet update --resource-group <resource-group> --vnet-name <virtual-network> --name <subnet> --default-outbound false
:
CIS_COMMANDS

setting 7.12 all review 'Ensure that Network Security Group Flow Log Retention Days is Set to Greater than or equal to 90 (LEGACY) (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
az network watcher flow-log update --location <location> --name <flow-log-name> --enabled true --retention <number-of-days>

az network watcher flow-log delete --location <location> --name <flow-log-name>
:
CIS_COMMANDS

setting 8.1.1.1 all review 'Ensure Microsoft Defender CSPM is Set to '\''On'\'' (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
az security pricing create --name CloudPosture --tier Standard --extensions name=ApiPosture isEnabled=true
:
CIS_COMMANDS

setting 8.1.2.1 all review 'Ensure Microsoft Defender for APIs is Set to '\''On'\'' (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az security pricing create --name Api --tier Standard --subplan <subplan>
:
CIS_COMMANDS

setting 8.1.3.1 all review 'Ensure that Defender for Servers is Set to '\''On'\'' (Automated)' 'part of it is file content or output, not a command; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
az security pricing create --name VirtualMachines --tier Standard --subplan <P1-or-
P2>
:
CIS_COMMANDS

setting 8.1.3.3 all review 'Ensure that '\''Endpoint protection'\'' Component Status is set to '\''On'\'' (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az account get-access-token --query "{subscription:subscription,accessToken:accessToken}" --out tsv | xargs -L1 bash -c 'curl -X PUT -H "Authorization: Bearer $1" -H "Content-Type: application/json" https://management.azure.com/subscriptions/<subscriptionID>/providers/Microsoft.Security/settings/WDATP?api-version=2022-05-01 -d@"input.json"'
:
CIS_COMMANDS

setting 8.1.3.4 all review 'Ensure that '\''Agentless scanning for machines'\'' Component Status is Set to '\''On'\'' (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
az security pricing create --name VirtualMachines --tier Standard --subplan P2 --extensions name=AgentlessVmScanning isEnabled=True
:
CIS_COMMANDS

setting 8.1.3.5 all review 'Ensure that '\''File Integrity Monitoring'\'' Component Status is Set to '\''On'\'' (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
az security pricing create --name VirtualMachines --tier Standard --subplan P2 --extensions name=FileIntegrityMonitoring isEnabled=True
:
CIS_COMMANDS

setting 8.1.4.1 all review 'Ensure That Microsoft Defender for Containers Is Set To '\''On'\'' (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
az security pricing create -n 'Containers' --tier 'standard' --extensions name=ContainerRegistriesVulnerabilityAssessments isEnabled=True --extensions name=AgentlessDiscoveryForKubernetes isEnabled=True --extensions name=AgentlessVmScanning isEnabled=True --extensions name=ContainerSensor isEnabled=True
:
CIS_COMMANDS

setting 8.1.5.1 all review 'Ensure That Microsoft Defender for Storage Is Set To '\''On'\'' (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
az security pricing create -n StorageAccounts --tier 'standard'
:
CIS_COMMANDS

setting 8.1.6.1 all review 'Ensure That Microsoft Defender for App Services Is Set To '\''On'\'' (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
az security pricing create -n Appservices --tier 'standard'
:
CIS_COMMANDS

setting 8.1.7.1 all review 'Ensure That Microsoft Defender for Azure Cosmos DB Is Set To '\''On'\'' (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az security pricing create --name CosmosDbs --tier Standard --subscription <subscription-id>
:
CIS_COMMANDS

setting 8.1.7.2 all review 'Ensure That Microsoft Defender for Open-Source Relational Databases Is Set To '\''On'\'' (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
az security pricing create -n 'OpenSourceRelationalDatabases' --tier 'standard'
:
CIS_COMMANDS

setting 8.1.7.3 all review 'Ensure That Microsoft Defender for (Managed Instance) Azure SQL Databases Is Set To '\''On'\'' (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az security pricing create --name SqlServers --tier Standard --subscription <subscription-id>
:
CIS_COMMANDS

setting 8.1.7.4 all review 'Ensure That Microsoft Defender for SQL Servers on Machines Is Set To '\''On'\'' (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
az security pricing create -n SqlServerVirtualMachines --tier 'standard'
:
CIS_COMMANDS

setting 8.1.8.1 all review 'Ensure That Microsoft Defender for Key Vault Is Set To '\''On'\'' (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
az security pricing create -n 'KeyVaults' --tier 'Standard' --subplan 'PerKeyVault'
:
CIS_COMMANDS

setting 8.1.9.1 all review 'Ensure That Microsoft Defender for Resource Manager Is Set To '\''On'\'' (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
az security pricing create -n 'Arm' --tier 'Standard' --subplan 'PerSubscription'
:
CIS_COMMANDS

setting 8.1.10.1 all review 'Ensure That Microsoft Defender for AI Services Is Set To '\''On'\'' (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
az security pricing create -n 'AI' --tier 'Standard'
:
CIS_COMMANDS

setting 8.1.10.2 all review 'Ensure that '\''Suspicious prompt evidence'\'' Component Status is Set to '\''On'\'' (Automated)' 'part of it is file content or output, not a command; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
az security pricing create -n 'AI' --tier 'Standard' --subscription <subscription-
id> --extensions name=AIPromptEvidence isEnabled=True
:
CIS_COMMANDS

setting 8.3.1.1 all review 'Ensure that Azure Key Vault Managed HSM is Used when Required (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
az keyvault create --resource-group <resource-group> --hsm-name <hsm-name> --location <location> --retention-days <retention-days> --administrators $oid

openssl req -newkey rsa:2048 -nodes -keyout cert_1.key -x509 -days 365 -out cert_1.cer

az keyvault security-domain download --hsm-name <hsm-name> --sd-wrapping-keys <cert-1>.cer <cert-2>.cer <cert-3>.cer --sd-quorum <quorum> --security-domain-file <hsm-name>-SD.json
:
CIS_COMMANDS

setting 8.3.1.3 all review 'Ensure Keys in Azure Key Vault Premium are HSM- Protected (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az keyvault key create --vault-name <key-vault> --name <new-key-name> --kty RSA-HSM --size <key-size>

az keyvault key set-attributes --vault-name <key-vault> --name <key-name> --enabled false
:
CIS_COMMANDS

setting 8.3.1.5 all review 'Ensure '\''Public Network Access'\'' is '\''Disabled'\'' for Azure Key Vault Managed HSM (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az keyvault update-hsm --resource-group <resource-group> --hsm-name <hsm-name> --public-network-access Disabled
:
CIS_COMMANDS

setting 8.3.1.6 all review 'Ensure Private Endpoints are Used to Access Azure Key Vault Managed HSM (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az network private-endpoint create --resource-group <resource-group> --vnet-name <vnet-name> --subnet <subnet-name> --name <private-endpoint-name> --private-connection-resource-id <hsm-resource-id> --group-id managedhsm --connection-name <connection-name> --location <region>
:
CIS_COMMANDS

setting 8.3.7 all review 'Ensure Automatic Key Rotation is Enabled within Azure Key Vault (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az keyvault key rotation-policy update --vault-name <vault-name> --name <key-name> --value <path/to/policy.json>
:
CIS_COMMANDS

setting 8.3.9 all review 'Ensure that Role Based Access Control for Azure Key Vault is Enabled (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az keyvault update --resource-group <resource_group> --name <vault_name> --enable-rbac-authorization true
:
CIS_COMMANDS

setting 8.3.12 all review 'Ensure Private Endpoints are Used to Access Azure Key Vault (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
az network private-endpoint create --resource-group <resourceGroup --vnet-name <vnetName> --subnet <subnetName> --name <PrivateEndpointName>  --private-connection-resource-id "/subscriptions/<AZURE SUBSCRIPTION
ID>/resourceGroups/<resourceGroup>/providers/Microsoft.KeyVault/vaults/<keyVaultNam
e>" --group-ids vault --connection-name <privateLinkConnectionName> --location <azureRegion> --manual-request

az keyvault private-endpoint-connection approve --resource-group <resourceGroup> --vault-name <keyVaultName> --name <privateLinkName>

az network private-endpoint show -g <resourceGroupName> -n <privateEndpointName>

az network nic show --ids <privateEndpointName>

az network private-dns record-set a add-record -g <resourcecGroupName> -z "privatelink.vaultcore.azure.net" -n <keyVaultName> -a <privateEndpointNIC>
:
CIS_COMMANDS

setting 8.4.1 all review 'Ensure an Azure Bastion Host Exists (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
az network bastion create --location <location> --name <name of bastion host> --public-ip-address <public IP address name or ID> --resource-group <resource group name or ID> --vnet-name <virtual network containing subnet called "AzureBastionSubnet"> --scale-units <integer> --sku Standard [--disable-copy-paste true|false] [--enable-ip-connect true|false] [--enable-tunneling true|false]
:
CIS_COMMANDS

setting 8.6 all review 'Ensure Azure DDoS Network Protection is Enabled on Virtual Networks (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az network vnet update --resource-group <resource-group> --name <virtual-network> --ddos-protection true --ddos-protection-plan <ddos-protection-plan>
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
