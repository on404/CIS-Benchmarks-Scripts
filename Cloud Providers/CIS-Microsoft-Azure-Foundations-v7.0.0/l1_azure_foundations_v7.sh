#!/usr/bin/env bash
# CIS Microsoft Azure Foundations Benchmark v7.0.0 - Level 1
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l1_azure_foundations_v7.sh                          list the settings, change nothing
#   ./l1_azure_foundations_v7.sh --show                   list them with their commands
#   ./l1_azure_foundations_v7.sh --apply             run every "ready" setting
#   ./l1_azure_foundations_v7.sh --apply --only ID   run one setting, also a "review" one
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
    LOG="$PWD/l1_azure_foundations_v7-$(date +%Y%m%d-%H%M%S).log"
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

TOTAL=61; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 5.1.1 all review 'Ensure that '\''security defaults'\'' is Enabled in Microsoft Entra ID (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
az rest --method patch --url 'https://graph.microsoft.com/v1.0/policies/identitySecurityDefaultsEnforcementPolicy' --body '{"isEnabled":true}'
az rest --method get --url 'https://graph.microsoft.com/v1.0/policies/identitySecurityDefaultsEnforcementPolicy' --query "isEnabled"
:
CIS_COMMANDS

setting 5.3.2 all review 'Ensure that Guest Users are Reviewed on a Regular Basis (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
az ad user update --id <exampleaccountid@domain.com> --account-enabled false

az ad user delete --id <exampleaccountid@domain.com>
:
CIS_COMMANDS

setting 5.3.3 all review 'Ensure That Use of the '\''User Access Administrator'\'' Role is Restricted (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; the next step depends on what the command shows; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
az role assignment delete --assignee <user-principal-name> --role "User Access Administrator" --scope "/"
:
CIS_COMMANDS

setting 5.4 all review 'Ensure that No Custom Subscription Administrator Roles Exist (Automated)' 'it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
az role definition list --custom-role-only True

az role definition delete --name <role name>
:
CIS_COMMANDS

setting 5.7 all review 'Ensure there are between 2 and 3 Subscription Owners (Automated)' 'it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
az role assignment delete --ids <role-assignment-ids>
:
CIS_COMMANDS

setting 5.8 all review 'Ensure the default management group for new subscriptions is not the root management group (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az account management-group hierarchy-settings update --name <tenant-id> --default-management-group /providers/Microsoft.Management/managementGroups/<management-
group-id>
az account management-group hierarchy-settings create --name <tenant-id> --default-management-group /providers/Microsoft.Management/managementGroups/<management-
group-id>
:
CIS_COMMANDS

setting 5.9 all review 'Ensure creating management groups requires write permission on the root management group (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az account management-group hierarchy-settings update --name <tenant-id> --require-authorization-for-group-creation true
az account management-group hierarchy-settings create --name <tenant-id> --require-authorization-for-group-creation true
:
CIS_COMMANDS

setting 5.10 all review 'Ensure Emergency Access Accounts Can Regain Azure Resource Access (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
az rest --method post --url "/providers/Microsoft.Authorization/elevateAccess?api-version=2016-07-01"
az role assignment create --assignee "<recovery-owner-object-id>" --role "Owner" --scope "/subscriptions/<subscription-id>"
az role assignment delete --assignee "<emergency-account-object-id>" --role "User Access Administrator" --scope "/"
:
CIS_COMMANDS

setting 5.12 all review 'Ensure Role Assignment Management is Delegated with the '\''Role Based Access Control Administrator'\'' Role and Conditions (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
az role assignment delete --ids <role-assignment-id>

condition=$(cat condition.txt)
az role assignment create --assignee-object-id <object-id> --assignee-principal-type <principal-type> --role "Role Based Access Control Administrator" --scope <scope> --condition "$condition" --condition-version "2.0"
:
CIS_COMMANDS

setting 6.1.1.1 all review 'Ensure that a '\''Diagnostic Setting'\'' Exists for Subscription Activity Logs (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az monitor diagnostic-settings subscription create --subscription <subscription-id> --name <diagnostic-setting-name> --location <location> --workspace <log-analytics-
workspace-resource-id> --logs '[{"category":"Administrative","enabled":true},{"category":"Security","enabled":true},{"category":"ServiceHealth","enabled":true},{"category":"Alert","enabled":true},{"category":"Recommendation","enabled":true},{"category":"Policy","enabled":true},{"category":"Autoscale","enabled":true},{"category":"ResourceHealth","enabled":true}]'
:
CIS_COMMANDS

setting 6.1.1.2 all review 'Ensure Diagnostic Setting Captures Appropriate Categories (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited' <<'CIS_COMMANDS'
set -e
az monitor diagnostic-settings subscription update --subscription <subscription-id> --name <diagnostic-setting-name> --logs '[{"category":"Administrative","enabled":true},{"category":"Alert","enabled":true},{"category":"Policy","enabled":true},{"category":"Security","enabled":true}]'
:
CIS_COMMANDS

setting 6.1.1.4 all review 'Ensure that Logging for Azure Key Vault is '\''Enabled'\'' (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited' <<'CIS_COMMANDS'
set -e
az monitor diagnostic-settings create --name <diagnostic-setting-name> --resource <key-vault-resource-id> --workspace <log-analytics-workspace-resource-id> --logs '[{"categoryGroup":"audit","enabled":true},{"categoryGroup":"allLogs","enabled":true}]'
:
CIS_COMMANDS

setting 6.1.2.1 all review 'Ensure that Activity Log Alert Exists for Create Policy Assignment (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az monitor activity-log alert create --resource-group "<resource group name>" --condition category=Administrative and operationName=Microsoft.Authorization/policyAssignments/write --scope "/subscriptions/<subscription ID>" --name "<activity log rule name>" --subscription <subscription ID> --action-group <action group ID>
:
CIS_COMMANDS

setting 6.1.2.2 all review 'Ensure that Activity Log Alert exists for Delete Policy Assignment (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
az monitor activity-log alert create --resource-group "<resource group name>" --condition category=Administrative and operationName=Microsoft.Authorization/policyAssignments/delete --scope "/subscriptions/<subscription ID>" --name "<activity log rule name>" --subscription <subscription id> --action-group <action group ID>
:
CIS_COMMANDS

setting 6.1.2.3 all review 'Ensure that Activity Log Alert Exists for Create or Update Network Security Group (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az monitor activity-log alert create --resource-group "<resource group name>" --condition category=Administrative and operationName=Microsoft.Network/networkSecurityGroups/write --scope "/subscriptions/<subscription ID>" --name "<activity log rule name>" --subscription <subscription id> --action-group <action group ID>
:
CIS_COMMANDS

setting 6.1.2.4 all review 'Ensure that Activity Log Alert Exists for Delete Network Security Group (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
az monitor activity-log alert create --resource-group "<resource group name>" --condition category=Administrative and operationName=Microsoft.Network/networkSecurityGroups/delete --scope "/subscriptions/<subscription ID>" --name "<activity log rule name>" --subscription <subscription id> --action-group <action group ID>
:
CIS_COMMANDS

setting 6.1.2.5 all review 'Ensure that Activity Log Alert Exists for Create or Update Security Solution (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az monitor activity-log alert create --resource-group "<resource group name>" --condition category=Administrative and operationName=Microsoft.Security/securitySolutions/write --scope "/subscriptions/<subscription ID>" --name "<activity log rule name>" --subscription <subscription id> --action-group <action group ID>
:
CIS_COMMANDS

setting 6.1.2.6 all review 'Ensure that Activity Log Alert Exists for Delete Security Solution (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
az monitor activity-log alert create --resource-group "<resource group name>" --condition category=Administrative and operationName=Microsoft.Security/securitySolutions/delete --scope "/subscriptions/<subscription ID>" --name "<activity log rule name>" --subscription <subscription id> --action-group <action group ID>
:
CIS_COMMANDS

setting 6.1.2.7 all review 'Ensure that Activity Log Alert Exists for Create or Update SQL Server Firewall Rule (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az monitor activity-log alert create --resource-group "<resource group name>" --condition category=Administrative and operationName=Microsoft.Sql/servers/firewallRules/write --scope "/subscriptions/<subscription ID>" --name "<activity log rule name>" --subscription <subscription id> --action-group <action group ID>
:
CIS_COMMANDS

setting 6.1.2.8 all review 'Ensure that Activity Log Alert Exists for Delete SQL Server Firewall Rule (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
az monitor activity-log alert create --resource-group "<resource group name>" --condition category=Administrative and operationName=Microsoft.Sql/servers/firewallRules/delete --scope "/subscriptions/<subscription ID>" --name "<activity log rule name>" --subscription <subscription id> --action-group <action group ID>
:
CIS_COMMANDS

setting 6.1.2.9 all review 'Ensure that Activity Log Alert Exists for Create or Update Public IP Address (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az monitor activity-log alert create --resource-group "<resource group name>" --condition category=Administrative and operationName=Microsoft.Network/publicIPAddresses/write --scope "/subscriptions/<subscription ID>" --name "<activity log rule name>" --subscription <subscription id> --action-group <action group ID>
:
CIS_COMMANDS

setting 6.1.2.10 all review 'Ensure that Activity Log Alert Exists for Delete Public IP Address (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
az monitor activity-log alert create --resource-group "<resource group name>" --condition category=Administrative and operationName=Microsoft.Network/publicIPAddresses/delete --scope "/subscriptions/<subscription ID>" --name "<activity log rule name>" --subscription <subscription id> --action-group <action group ID>
:
CIS_COMMANDS

setting 6.1.2.11 all review 'Ensure that an Activity Log Alert Exists for Service Health (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az monitor activity-log alert create --subscription <subscription-id> --resource-group <resource-group> --name <alert-rule> --condition category=ServiceHealth --scope /subscriptions/<subscription-id> --action-group <action-group>
:
CIS_COMMANDS

setting 6.1.2.12 all review 'Ensure that Activity Log Alert Exists for Create Role Assignment (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az monitor activity-log alert create --subscription <subscription-id> --resource-group <resource-group> --name <alert-rule-name> --scope /subscriptions/<subscription-id> --condition category=Administrative and operationName=Microsoft.Authorization/roleAssignments/write --action-group <action-
group-id>
:
CIS_COMMANDS

setting 6.1.2.13 all review 'Ensure that Activity Log Alert Exists for Delete Role Assignment (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
az monitor activity-log alert create --subscription <subscription-id> --resource-group <resource-group> --name <alert-rule-name> --scope /subscriptions/<subscription-id> --condition category=Administrative and operationName=Microsoft.Authorization/roleAssignments/delete --action-group <action-group-id>
:
CIS_COMMANDS

setting 6.1.2.14 all review 'Ensure that Activity Log Alert Exists for Create or Update Policy Exemption (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az monitor activity-log alert create --subscription <subscription-id> --resource-group <resource-group> --name <alert-rule-name> --scope /subscriptions/<subscription-id> --condition category=Administrative and operationName=Microsoft.Authorization/policyExemptions/write --action-group <action-group-id>
:
CIS_COMMANDS

setting 6.1.2.15 all review 'Ensure that Activity Log Alert Exists for Delete Diagnostic Setting (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
az monitor activity-log alert create --subscription <subscription-id> --resource-group <resource-group> --name <alert-rule-name> --scope /subscriptions/<subscription-id> --condition category=Administrative and operationName=Microsoft.Insights/diagnosticSettings/delete --action-group <action-
group-id>
:
CIS_COMMANDS

setting 6.1.2.16 all review 'Ensure that Activity Log Alert Exists for Delete Resource Lock (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
az monitor activity-log alert create --subscription <subscription-id> --resource-group <resource-group> --name <alert-rule-name> --scope /subscriptions/<subscription-id> --condition category=Administrative and operationName=Microsoft.Authorization/locks/delete --action-group <action-group-id>
:
CIS_COMMANDS

setting 6.1.2.17 all review 'Ensure that Activity Log Alert Exists for Update Key Vault Access Policy (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az monitor activity-log alert create --subscription <subscription-id> --resource-group <resource-group> --name <alert-rule-name> --scope /subscriptions/<subscription-id> --condition category=Administrative and operationName=Microsoft.KeyVault/vaults/accessPolicies/write --action-group <action-group-id>
:
CIS_COMMANDS

setting 6.1.4 all review 'Ensure that Azure Monitor Resource Logging is Enabled for All Services that Support it (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az monitor diagnostic-settings create --name <diagnostic settings name> --resource <resource ID> --logs "[{category:<resource specific
category>,enabled:true,rentention-policy:{enabled:true,days:180}}]" --metrics "[{category:AllMetrics,enabled:true,retention-policy:{enabled:true,days:180}}]" <[--event-hub <event hub ID> --event-hub-rule <event hub auth rule ID> | --storage-account <storage account ID> |--workspace <log analytics workspace ID> | --marketplace-partner-id <full resource ID of third-party solution>]>
:
CIS_COMMANDS

setting 7.1.1 all review 'Ensure that RDP Access from the Internet is Evaluated and Restricted (Automated)' 'part of it is file content or output, not a command; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
az network nsg rule delete --resource-group <resource-group> --nsg-name <network-
security-group> --name <rule>
:
CIS_COMMANDS

setting 7.1.2 all review 'Ensure that WinRM Access from the Internet is Evaluated and Restricted (Automated)' 'part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
az network nsg rule delete --resource-group <resource-group> --nsg-name <network-
security-group> --name <rule>

az network nsg rule update --resource-group <resource-group> --nsg-name <network-
security-group> --name <rule> --source-address-prefixes <trusted-address-range>
az network nsg rule update --resource-group <resource-group> --nsg-name <network-
security-group> --name <rule> --destination-port-ranges <ports-without-5985-5986>
:
CIS_COMMANDS

setting 7.1.3 all review 'Ensure that HTTP(S) access from the Internet is evaluated and restricted (Automated)' 'part of it is file content or output, not a command; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
az network nsg rule delete --resource-group <resource-group> --nsg-name <network-
security-group> --name <rule>
:
CIS_COMMANDS

setting 7.1.4 all review 'Ensure that UDP Port Access from the Internet is Evaluated and Restricted (Automated)' 'part of it is file content or output, not a command; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
az network nsg rule delete --resource-group <resource-group> --nsg-name <network-
security-group> --name <rule>
:
CIS_COMMANDS

setting 7.1.5 all review 'Ensure that SSH Access from the Internet is Evaluated and Restricted (Automated)' 'part of it is file content or output, not a command; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
az network nsg rule delete --resource-group <resource-group> --nsg-name <network-
security-group> --name <rule>
:
CIS_COMMANDS

setting 7.1.6 all review 'Ensure that Database Port Access from the Internet is Evaluated and Restricted (Automated)' 'part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
az network nsg rule delete --resource-group <resource-group> --nsg-name <network-
security-group> --name <rule>

az network nsg rule update --resource-group <resource-group> --nsg-name <network-
security-group> --name <rule> --source-address-prefixes <trusted-address-range>
az network nsg rule update --resource-group <resource-group> --nsg-name <network-
security-group> --name <rule> --destination-port-ranges <ports-without-database-
ports>
:
CIS_COMMANDS

setting 7.2.1 all review 'Ensure '\''HTTP2'\'' is Set to '\''Enabled'\'' on Azure Application Gateway (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az network application-gateway update --resource-group <resource-group> --name <application-gateway> --http2 Enabled
:
CIS_COMMANDS

setting 7.2.2 all review 'Ensure the SSL Policy'\''s '\''Min protocol version'\'' is Set to '\''TLSv1_2'\'' or Higher on Azure Application Gateway (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az network application-gateway ssl-policy set --resource-group <resource-group> --gateway-name <application-gateway> --policy-type Predefined --name AppGwSslPolicy20220101S

az network application-gateway ssl-profile update --resource-group <resource-group> --gateway-name <application-gateway> --name <ssl-profile> --policy-type Predefined --policy-name AppGwSslPolicy20220101S
:
CIS_COMMANDS

setting 7.4 all review 'Ensure Subnets Are Associated with Network Security Groups (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az network vnet subnet update --resource-group <resource-group> --vnet-name <virtual-network> --name <subnet> --network-security-group <network-security-group>
:
CIS_COMMANDS

setting 8.1.11 all review 'Ensure that Microsoft Defender for Cloud is Configured to Check VM Operating Systems for Updates (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az vm update --resource-group <resource-group> --name <vm-name> --set osProfile.windowsConfiguration.patchSettings.assessmentMode=AutomaticByPlatform

az vm update --resource-group <resource-group> --name <vm-name> --set osProfile.linuxConfiguration.patchSettings.assessmentMode=AutomaticByPlatform
:
CIS_COMMANDS

setting 8.1.14 all review 'Ensure that Microsoft Defender for Cloud Sends Security Alert Emails to Users with the '\''Owner'\'' Role (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
az rest --method get --uri "https://management.azure.com/subscriptions/<subscription-
id>/providers/Microsoft.Security/securityContacts/default?api-version=2023-12-01-preview" --query "{properties:properties}" > input.json

az rest --method put --uri "https://management.azure.com/subscriptions/<subscription-
id>/providers/Microsoft.Security/securityContacts/default?api-version=2023-12-01-preview" --body @input.json
:
CIS_COMMANDS

setting 8.1.15 all review 'Ensure '\''Additional email addresses'\'' is Configured with a Security Contact Email (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
az account get-access-token --query "{subscription:subscription,accessToken:accessToken}" --out tsv | xargs -L1 bash -c 'curl -X PUT -H "Authorization: Bearer $1" -H "Content-Type: application/json" https://management.azure.com/subscriptions/$0/providers/Microsoft.Security/securityContacts/default?api-version=2020-01-01-preview -d@"input.json"'
:
CIS_COMMANDS

setting 8.1.16 all review 'Ensure that '\''Notify about alerts with the following severity (or higher)'\'' is Enabled (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
az account get-access-token --query "{subscription:subscription,accessToken:accessToken}" --out tsv | xargs -L1 bash -c 'curl -X PUT -H "Authorization: Bearer $1" -H "Content-Type: application/json" https://management.azure.com/subscriptions/<$0>/providers/Microsoft.Security/securityContacts/default1?api-version=2017-08-01-preview -d@"input.json"'
:
CIS_COMMANDS

setting 8.3.1.2 all review 'Ensure that Logging for Azure Key Vault Managed HSM is '\''Enabled'\'' (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited' <<'CIS_COMMANDS'
set -e
az monitor diagnostic-settings create --name <diagnostic-setting-name> --resource <managed-hsm-resource-id> --workspace <log-analytics-workspace-resource-id> --logs '[{"category":"AuditEvent","enabled":true}]'
:
CIS_COMMANDS

setting 8.3.1.4 all review 'Ensure '\''Purge protection'\'' is Set to '\''Enabled'\'' for Azure Key Vault Managed HSM (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az keyvault update-hsm --resource-group <resource-group> --hsm-name <hsm-name> --enable-purge-protection true
:
CIS_COMMANDS

setting 8.3.2 all review 'Ensure that the Expiration Date is Set for all Keys in Key Vaults using RBAC (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az keyvault key set-attributes --name <keyName> --vault-name <vaultName> --expires Y-m-d'T'H:M:S'Z'
:
CIS_COMMANDS

setting 8.3.3 all review 'Ensure that the Expiration Date is set for All Keys in Key Vaults using access policies (legacy) (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az keyvault key set-attributes --name <keyName> --vault-name <vaultName> --expires Y-m-d'T'H:M:S'Z'
:
CIS_COMMANDS

setting 8.3.4 all review 'Ensure that the Expiration Date is set for All Secrets in Key Vaults using RBAC (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az keyvault secret set-attributes --name <secret_name> --vault-name <vault_name> --expires Y-m-d'T'H:M:S'Z'
:
CIS_COMMANDS

setting 8.3.5 all review 'Ensure that the Expiration Date is set for All Secrets in Key Vaults using access policies (legacy) (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az keyvault secret set-attributes --name <secret_name> --vault-name <vault_name> --expires Y-m-d'T'H:M:S'Z'
:
CIS_COMMANDS

setting 8.3.8 all review 'Ensure '\''Purge protection'\'' is Set to '\''Enabled'\'' (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az resource update --resource-group <resource-group> --name <key-vault> --resource-type "Microsoft.KeyVault/vaults" --set properties.enablePurgeProtection=true
:
CIS_COMMANDS

setting 8.3.10 all review 'Ensure the Default Network Access Rule for Key Vaults is Set to Deny (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az keyvault update --resource-group <resource-group> --name <key-vault> --default-action Deny
:
CIS_COMMANDS

setting 8.3.11 all review 'Ensure Public Network Access is Disabled (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az keyvault update --resource-group <resource-group> --name <key-vault> --public-network-access Disabled
:
CIS_COMMANDS

setting 8.4.2 all review 'Ensure '\''Shareable Link'\'' is Disabled on Azure Bastion Hosts (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az network bastion update --resource-group <resource-group> --name <bastion-host> --shareable-link false
:
CIS_COMMANDS

setting 8.5 all review 'Ensure Azure DDoS Protection is Enabled on Public IP Addresses (Automated)' 'part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az network public-ip update --resource-group <resource-group> --name <public-ip-
address> --ddos-protection-mode Enabled
:
CIS_COMMANDS

setting 9.1.1 all review 'Ensure That Soft Delete for Blobs on Azure Blob Storage Storage Accounts is Enabled (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
az storage account blob-service-properties update --account-name <storage-account> --resource-group <resource-group> --enable-delete-retention true --delete-retention-days <retention-days>
:
CIS_COMMANDS

setting 9.2.1.1 all review 'Ensure that '\''Public Network Access'\'' is '\''Disabled'\'' for Storage Accounts (Automated)' 'part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az storage account update --name <storage-account> --resource-group <resource-
group> --public-network-access Disabled
:
CIS_COMMANDS

setting 9.2.1.2 all review 'Ensure Default Network Access Rule for Storage Accounts is Set to Deny (Automated)' 'a command was rejoined from several lines; part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az storage account network-rule add --resource-group <resource-group> --account-name <storage-account> --subnet <subnet-resource-id>

az storage account update --name <storage-account> --resource-group <resource-
group> --default-action Deny
:
CIS_COMMANDS

setting 9.2.2.1 all review 'Ensure that '\''Default to Microsoft Entra authorization in the Azure portal'\'' is Set to '\''Enabled'\'' (Automated)' 'part of it is file content or output, not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az storage account update --resource-group <resource-group> --name <storage-
account> --set defaultToOAuthAuthentication=true
:
CIS_COMMANDS

setting 9.2.3 all review 'Ensure that '\''Secure transfer required'\'' is Set to '\''Enabled'\'' (Automated)' 'part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az storage account update --resource-group <resource-group> --name <storage-
account> --https-only true
:
CIS_COMMANDS

setting 9.2.4 all review 'Ensure the '\''Minimum TLS version'\'' for Storage Accounts is Set to '\''Version 1.2'\'' (Automated)' 'part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az storage account update --resource-group <resource-group> --name <storage-
account> --min-tls-version TLS1_2
:
CIS_COMMANDS

setting 9.2.5 all review 'Ensure that '\''Allow Blob anonymous access'\'' is Set to '\''Disabled'\'' (Automated)' 'part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az storage account update --resource-group <resource-group> --name <storage-
account> --allow-blob-public-access false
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
