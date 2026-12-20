#!/usr/bin/env bash
# CIS Microsoft Azure Compute Services Benchmark v2.0.1 - Level 1
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l1_azure_compute_services_v2.sh                          list the settings, change nothing
#   ./l1_azure_compute_services_v2.sh --show                   list them with their commands
#   ./l1_azure_compute_services_v2.sh --apply             run every "ready" setting
#   ./l1_azure_compute_services_v2.sh --apply --only ID   run one setting, also a "review" one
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
        echo "This script is for Microsoft Azure Compute Services, but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/l1_azure_compute_services_v2-$(date +%Y%m%d-%H%M%S).log"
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

TOTAL=59; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 2.1.1 all review 'Ensure '\''Java version'\'' is currently supported (if in use) (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
az webapp list-runtimes

az webapp config set --resource-group <RESOURCE_GROUP_NAME> --name <APP_NAME> [--java-version <JAVA_VERSION> --java-container <JAVA_CONTAINER> --java-container-version <JAVA_CONTAINER_VERSION> [--windows-fx-version <JAVA_RUNTIME_VERSION>] [--linux-fx-version <JAVA_RUNTIME_VERSION>]

az appservice plan create --resource-group <RESOURCE_GROUP_NAME> --name <PLAN_NAME> --location <LOCATION> [--is-linux --number-of-workers <INT> --sku <PRICING_TIER>] [--hyper-v --sku <PRICING_TIER>]

az appservice plan list --query "[].{Name:name, ID:id, SKU:sku, Location:location}"

az webapp create --resource-group <RESOURCE_GROUP_NAME> --plan <APP_SERVICE_PLAN_ID> --name <app name> [--linux-fx-version <JAVA_RUNTIME_VERSION>] [--windows-fx-version <JAVA_RUNTIME_VERSION>]
:
CIS_COMMANDS

setting 2.1.2 all review 'Ensure '\''Python version'\'' is currently supported (if in use) (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
az webapp list-runtimes

az webapp config set --resource-group <resource-group-name> --name <app-name> [--windows-fx-version "PYTHON|<version>"] [--linux-fx-version "PYTHON|<version>"]
:
CIS_COMMANDS

setting 2.1.3 all review 'Ensure '\''PHP version'\'' is currently supported (if in use) (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
az webapp list-runtimes

az webapp config set --resource-group <resource-group-name> --name <app-name> [--linux-fx-version <php-runtime-version>][--php-version <php-version>]
:
CIS_COMMANDS

setting 2.1.4 all review 'Ensure '\''Basic Authentication Publishing Credentials'\'' are '\''Disabled'\'' (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az resource update --resource-group <resource-group-name> --name ftp --namespace Microsoft.Web --resource-type basicPublishingCredentialsPolicies --parent sites/<app-name> --set properties.allow=false

az resource update --resource-group <resource-group-name> --name scm --namespace Microsoft.Web --resource-type basicPublishingCredentialsPolicies --parent sites/<app-name> --set properties.allow=false
:
CIS_COMMANDS

setting 2.1.5 all review 'Ensure '\''FTP State'\'' is set to '\''FTPS only'\'' or '\''Disabled'\'' (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
az webapp config set --resource-group <resource group name> --name <app name> --ftps-state [disabled|FtpsOnly]
:
CIS_COMMANDS

setting 2.1.6 all review 'Ensure '\''HTTP version'\'' is set to '\''2.0'\'' (if in use) (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az webapp config set --resource-group <resource-group-name> --name <app-name> --http20-enabled true
:
CIS_COMMANDS

setting 2.1.7 all review 'Ensure '\''HTTPS Only'\'' is set to '\''On'\'' (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az webapp update --resource-group <RESOURCE_GROUP_NAME> --name <APP_NAME> --set httpsOnly=true
:
CIS_COMMANDS

setting 2.1.8 all review 'Ensure '\''Minimum Inbound TLS Version'\'' is set to '\''1.2'\'' or higher (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az webapp config set --resource-group <resource-group-name> --name <app-name> --min-tls-version <1.2|1.3>
:
CIS_COMMANDS

setting 2.1.9 all review 'Ensure end-to-end TLS encryption is enabled (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az resource update --resource-group <resource-group-name> --name <app-name> --resource-type "Microsoft.Web/sites" --set properties.endToEndEncryptionEnabled=true
:
CIS_COMMANDS

setting 2.1.10 all review 'Ensure '\''Remote debugging'\'' is set to '\''Off'\'' (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az webapp config set --resource-group <resource_group_name> --name <app_name> --remote-debugging-enabled false
:
CIS_COMMANDS

setting 2.1.13 all review 'Ensure managed identities are configured (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az webapp identity assign --resource-group <resource-group-name> --name <app-name>
:
CIS_COMMANDS

setting 2.1.14 all review 'Ensure public network access is disabled (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az resource update --resource-group <resource-group-name> --name <app-name> --resource-type "Microsoft.Web/sites" --set properties.publicNetworkAccess=Disabled
:
CIS_COMMANDS

setting 2.1.18 all review 'Ensure app is integrated with a virtual network (Automated)' 'part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az webapp vnet-integration add --resource-group <resource-group-name> --name <app-
name> --vnet <virtual-network-name> --subnet <subnet-name>
:
CIS_COMMANDS

setting 2.1.20 all review 'Ensure all traffic is routed through the virtual network (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az resource update --resource-group <resource-group-name> --name <app-name> --resource-type "Microsoft.Web/sites" --set properties.vnetRouteAllEnabled=true
:
CIS_COMMANDS

setting 2.2.1 all review 'Ensure '\''Java version'\'' is currently supported (if in use) (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
az webapp list-runtimes

az resource update --name web --resource-group <resource-group-name> --namespace Microsoft.Web --resource-type config --parent sites/<app-name>/slots/<deployment-
slot-name> --set properties.[javaContainer|javaContainerVersion|javaVersion|linuxFxVersion|windowsFxVersion]="<java-container|java-container-version|java-version|java-runtime-
version>"
:
CIS_COMMANDS

setting 2.2.2 all review 'Ensure '\''Python version'\'' is currently supported (if in use) (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
az webapp list-runtimes

az resource update --name web --resource-group <resource-group-name> --namespace Microsoft.Web --resource-type config --parent sites/<app-name>/slots/<deployment-
slot-name> --set properties.[linuxFxVersion|windowsFxVersion]="PYTHON|<python-
version>"
:
CIS_COMMANDS

setting 2.2.3 all review 'Ensure '\''PHP version'\'' is currently supported (if in use) (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
az webapp list-runtimes

az resource update --name web --resource-group <resource-group-name> --namespace Microsoft.Web --resource-type config --parent sites/<app-name>/slots/<deployment-
slot-name> --set properties.[linuxFxVersion|phpVersion]="<python-runtime-version|python-version>"
:
CIS_COMMANDS

setting 2.2.4 all review 'Ensure '\''Basic Authentication Publishing Credentials'\'' are '\''Disabled'\'' (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az resource update --resource-group <resource-group-name> --name ftp --namespace Microsoft.Web --resource-type basicPublishingCredentialsPolicies --parent sites/<app-name>/slots/<deployment-slot-name> --set properties.allow=false

az resource update --resource-group <resource-group-name> --name scm --namespace Microsoft.Web --resource-type basicPublishingCredentialsPolicies --parent sites/<app-name>/slots/<deployment-slot-name> --set properties.allow=false
:
CIS_COMMANDS

setting 2.2.5 all review 'Ensure '\''FTP state'\'' is set to '\''FTPS only'\'' or '\''Disabled'\'' (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az resource update --name web --resource-group <resource-group-name> --namespace Microsoft.Web --resource-type config --parent sites/<app-name>/slots/<deployment-
slot-name> --set properties.ftpsState=<FtpsOnly|Disabled>
:
CIS_COMMANDS

setting 2.2.6 all review 'Ensure '\''HTTP version'\'' is set to '\''2.0'\'' (if in use) (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az resource update --name web --resource-group <resource-group-name> --namespace Microsoft.Web --resource-type config --parent sites/<app-name>/slots/<deployment-
slot-name> --set properties.http20Enabled=true
:
CIS_COMMANDS

setting 2.2.7 all review 'Ensure '\''HTTPS Only'\'' is set to '\''On'\'' (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az resource update --resource-group <resource-group-name> --name <app-
name>/slots/<deployment-slot-name> --resource-type "Microsoft.Web/sites" --set properties.httpsOnly=true
:
CIS_COMMANDS

setting 2.2.8 all review 'Ensure '\''Minimum Inbound TLS Version'\'' is set to '\''1.2'\'' or higher (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az resource update --name web --resource-group <resource-group-name> --namespace Microsoft.Web --resource-type config --parent sites/<app-name>/slots/<deployment-
slot-name> --set properties.minTlsVersion=<1.2|1.3>
:
CIS_COMMANDS

setting 2.2.9 all review 'Ensure end-to-end TLS encryption is enabled (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az resource update --resource-group <resource-group-name> --name <app-
name>/slots/<deployment-slot-name> --resource-type "Microsoft.Web/sites" --set properties.endToEndEncryptionEnabled=true
:
CIS_COMMANDS

setting 2.2.10 all review 'Ensure '\''Remote debugging'\'' is set to '\''Off'\'' (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az resource update --name web --resource-group <resource-group-name> --namespace Microsoft.Web --resource-type config --parent sites/<app-name>/slots/<deployment-
slot-name> --set properties.remoteDebuggingEnabled=false
:
CIS_COMMANDS

setting 2.2.13 all review 'Ensure public network access is disabled (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az resource update --resource-group <resource-group-name> --name <app-
name>/slots/<deployment-slot-name> --resource-type "Microsoft.Web/sites" --set properties.publicNetworkAccess=Disabled
:
CIS_COMMANDS

setting 2.2.16 all review 'Ensure all traffic is routed through the virtual network (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az resource update --resource-group <resource-group-name> --name <app-
name>/slots/<deployment-slot-name> --resource-type "Microsoft.Web/sites" --set properties.vnetRouteAllEnabled=true
:
CIS_COMMANDS

setting 2.3.1 all review 'Ensure '\''Java version'\'' is currently supported (if in use) (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it has a placeholder to fill in; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
az functionapp list-runtimes

az functionapp config set --resource-group <resource-group-name> --name <function-
app-name> [--java-container <java-container> --java-container-version <java-
container-version> --java-version <java-version>] [--linux-fx-version <java-
runtime-version>]
:
CIS_COMMANDS

setting 2.3.2 all review 'Ensure '\''Python version'\'' is currently supported (if in use) (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
az functionapp list-runtimes

az functionapp config set --resource-group <resource-group-name> --name <app-name> --linux-fx-version "PYTHON|<version>"
:
CIS_COMMANDS

setting 2.3.3 all review 'Ensure '\''Basic Authentication Publishing Credentials'\'' are '\''Disabled'\'' (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az resource update --resource-group <resource-group-name> --name ftp --namespace Microsoft.Web --resource-type basicPublishingCredentialsPolicies --parent sites/<function-app-name> --set properties.allow=false

az resource update --resource-group <resource-group-name> --name scm --namespace Microsoft.Web --resource-type basicPublishingCredentialsPolicies --parent sites/<function-app-name> --set properties.allow=false
:
CIS_COMMANDS

setting 2.3.4 all review 'Ensure '\''FTP state'\'' is set to '\''FTPS only'\'' or '\''Disabled'\'' (Automated)' 'part of it is file content or output, not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az functionapp config set --resource-group <resource-group-name> --name <function-
app-name> --ftps-state <FtpsOnly|Disabled>
:
CIS_COMMANDS

setting 2.3.5 all review 'Ensure '\''HTTP version'\'' is set to '\''2.0'\'' (if in use) (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az functionapp config set --resource-group <resource-group-name> --name <app-name> --http20-enabled true
:
CIS_COMMANDS

setting 2.3.6 all review 'Ensure '\''HTTPS Only'\'' is set to '\''On'\'' (Automated)' 'part of it is file content or output, not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az resource update --resource-group <resource-group-name> --name <function-app-
name> --resource-type "Microsoft.Web/sites" --set properties.httpsOnly=true
:
CIS_COMMANDS

setting 2.3.7 all review 'Ensure '\''Minimum Inbound TLS Version'\'' is set to '\''1.2'\'' or higher (Automated)' 'part of it is file content or output, not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az functionapp config set --resource-group <resource-group-name> --name <function-
app-name> --min-tls-version <1.2|1.3>
:
CIS_COMMANDS

setting 2.3.8 all review 'Ensure end-to-end TLS encryption is enabled (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az resource update --resource-group <resource-group-name> --name <function-app-
name> --resource-type "Microsoft.Web/sites" --set properties.endToEndEncryptionEnabled=true
:
CIS_COMMANDS

setting 2.3.9 all review 'Ensure '\''Remote debugging'\'' is set to '\''Off'\'' (Automated)' 'part of it is file content or output, not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az functionapp config set --resource-group <resource-group-name> --name <function-
app-name> --remote-debugging-enabled false
:
CIS_COMMANDS

setting 2.3.12 all review 'Ensure managed identities are configured (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az functionapp identity assign --resource-group <resource-group-name> --name <function-app-name>
:
CIS_COMMANDS

setting 2.3.13 all review 'Ensure public network access is disabled (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az resource update --resource-group <resource-group-name> --name <function-app-
name> --resource-type "Microsoft.Web/sites" --set properties.publicNetworkAccess=Disabled
:
CIS_COMMANDS

setting 2.3.14 all review 'Ensure function app is integrated with a virtual network (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az functionapp vnet-integration add --resource-group <resource-group-name> --name <function-app-name> --vnet <virtual-network-name> --subnet <subnet-name>
:
CIS_COMMANDS

setting 2.3.16 all review 'Ensure all traffic is routed through the virtual network (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az resource update --resource-group <resource-group-name> --name <function-app-
name> --resource-type "Microsoft.Web/sites" --set properties.vnetRouteAllEnabled=true
:
CIS_COMMANDS

setting 2.4.1 all review 'Ensure '\''Java version'\'' is currently supported (if in use) (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
az functionapp list-runtimes

az resource update --name web --resource-group <resource-group-name> --namespace Microsoft.Web --resource-type config --parent sites/<function-app-
name>/slots/<deployment-slot-name> --set properties.[javaContainer|javaContainerVersion|javaVersion|linuxFxVersion]="<java-container|java-container-version|java-version|java-runtime-version>"
:
CIS_COMMANDS

setting 2.4.2 all review 'Ensure '\''Python version'\'' is currently supported (if in use) (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
az functionapp list-runtimes

az resource update --name web --resource-group <resource-group-name> --namespace Microsoft.Web --resource-type config --parent sites/<function-app-
name>/slots/<deployment-slot-name> --set properties.linuxFxVersion="PYTHON|<python-
version>"
:
CIS_COMMANDS

setting 2.4.3 all review 'Ensure '\''Basic Authentication Publishing Credentials'\'' are '\''Disabled'\'' (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az resource update --resource-group <resource-group-name> --name ftp --namespace Microsoft.Web --resource-type basicPublishingCredentialsPolicies --parent sites/<function-app-name>/slots/<deployment-slot-name> --set properties.allow=false

az resource update --resource-group <resource-group-name> --name scm --namespace Microsoft.Web --resource-type basicPublishingCredentialsPolicies --parent sites/<function-app-name>/slots/<deployment-slot-name> --set properties.allow=false
:
CIS_COMMANDS

setting 2.4.4 all review 'Ensure '\''FTP state'\'' is set to '\''FTPS only'\'' or '\''Disabled'\'' (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az resource update --name web --resource-group <resource-group-name> --namespace Microsoft.Web --resource-type config --parent sites/<function-app-
name>/slots/<deployment-slot-name> --set properties.ftpsState=<FtpsOnly|Disabled>
:
CIS_COMMANDS

setting 2.4.5 all review 'Ensure '\''HTTP version'\'' is set to '\''2.0'\'' (if in use) (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az resource update --name web --resource-group <resource-group-name> --namespace Microsoft.Web --resource-type config --parent sites/<app-name>/slots/<deployment-
slot-name> --set properties.http20Enabled=true
:
CIS_COMMANDS

setting 2.4.6 all review 'Ensure '\''HTTPS Only'\'' is set to '\''On'\'' (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az resource update --resource-group <resource-group-name> --name <function-app-
name>/slots/<deployment-slot-name> --resource-type "Microsoft.Web/sites" --set properties.httpsOnly=true
:
CIS_COMMANDS

setting 2.4.7 all review 'Ensure '\''Minimum Inbound TLS Version'\'' is set to '\''1.2'\'' or higher (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az resource update --name web --resource-group <resource-group-name> --namespace Microsoft.Web --resource-type config --parent sites/<function-app-
name>/slots/<deployment-slot-name> --set properties.minTlsVersion=<1.2|1.3>
:
CIS_COMMANDS

setting 2.4.8 all review 'Ensure end-to-end TLS encryption is enabled (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az resource update --resource-group <resource-group-name> --name <function-app-
name>/slots/<deployment-slot-name> --resource-type "Microsoft.Web/sites" --set properties.endToEndEncryptionEnabled=true
:
CIS_COMMANDS

setting 2.4.9 all review 'Ensure '\''Remote debugging'\'' is set to '\''Off'\'' (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az resource update --name web --resource-group <resource-group-name> --namespace Microsoft.Web --resource-type config --parent sites/<function-app-
name>/slots/<deployment-slot-name> --set properties.remoteDebuggingEnabled=false
:
CIS_COMMANDS

setting 2.4.12 all review 'Ensure public network access is disabled (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az resource update --resource-group <resource-group-name> --name <function-app-
name>/slots/<deployment-slot-name> --resource-type "Microsoft.Web/sites" --set properties.publicNetworkAccess=Disabled
:
CIS_COMMANDS

setting 2.4.15 all review 'Ensure all traffic is routed through the virtual network (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az resource update --resource-group <resource-group-name> --name <function-app-
name>/slots/<deployment-slot-name> --resource-type "Microsoft.Web/sites" --set properties.vnetRouteAllEnabled=true
:
CIS_COMMANDS

setting 3.2 all review 'Ensure a Managed Identity is used for interactions with other Azure services (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az container create -g <MyResourceGroup> --name <MyContainerInstanceName> --image <MyImage> --assign-identity [system]

az container create -g <MyResourceGroup> --name <MyContainerInstanceName> --image <MyImage> --assign-identity </subscriptions/MySubscriptionID/resourcegroups/MyResourceGroup/providers/Microsoft.ManagedIdentity/userAssignedIdentities/MyUserAssignedIdentity>

az container create -g <MyResourceGroup> --name <MyContainerInstanceName> --image <MyImage> --assign-identity [system] </subscriptions/MySubscriptionID/resourcegroups/MyResourceGroup/providers/Microsoft.ManagedIdentity/userAssignedIdentities/MyUserAssignedIdentity>
:
CIS_COMMANDS

setting 15.2 all review 'Ensure Batch pools disk encryption is set enabled (Automated)' 'part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
az batch pool create \
    --id "<pool-name>-encrypted" \
    --vm-size $(jq -r '.vmSize' <<< "$config") \
    --image-reference "$(jq -r '.image.publisher + ":" + .image.offer + ":"
+ .image.sku + ":" + .image.version' <<< "$config")" \
    --node-count $(jq -r '.nodeCount' <<< "$config") \
    --disk-encryption-target OsDisk

az batch pool resize --pool-id <pool-name> --target-dedicated-nodes 0
:
CIS_COMMANDS

setting 15.5 all review 'Ensure public network access is disabled for Batch accounts (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az batch account update \
  --name <account-name> \
  --resource-group <rg-name> \
  --public-network-access Disabled
:
CIS_COMMANDS

setting 15.7 all review 'Ensure Diagnostics settings logs for Batch accounts are enabled (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az monitor diagnostic-settings create \
  --name "<batch_logs_name>" \
  --resource $(az batch account show --name <batch_account_name> --resource-group <resource_group_name> --query id -o tsv) \
  --logs '[{"category": "AuditLog", "enabled": true}, {"category": "ServiceLog", "enabled": true}]' \
  --workspace $(az monitor log-analytics workspace show --resource-group <resource_group_name> --name <workspace_name> --query id -o tsv) \
:
CIS_COMMANDS

setting 20.4 all review 'Ensure that '\''Disk Network Access'\'' is NOT set to '\''Enable public access from all networks'\'' (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az disk update --name <managed disk name> --resource-group <resource group name> --network-access-policy AllowPrivate --disk-access <disk access ID>

az disk update --name <managed disk name> --resource-group <resource group name> --public-network-access Disabled --network-access-policy DenyAll
:
CIS_COMMANDS

setting 20.5 all review 'Ensure that '\''Enable Data Access Authentication Mode'\'' is '\''Checked'\'' (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az disk update --name <disk_name> --resource-group <resource_group_name> --data-access-auth-mode AzureActiveDirectory
:
CIS_COMMANDS

setting 20.6 all review 'Ensure that Only Approved Extensions Are Installed (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
az vm extension delete --resource-group <resourceGroupName> --vm-name <vmName> --name <extensionName>
:
CIS_COMMANDS

setting 20.10 all review 'Ensure Trusted Launch is enabled on Virtual Machines (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az vm deallocate --resource-group <resource-group> --name <vm>

az vm update --resource-group <resource-group> --name <vm> --enable-secure-boot true --enable-vtpm true --security-type TrustedLaunch

az vm start --resource-group <resource-group> --name <vm>
:
CIS_COMMANDS

setting 20.11 all review 'Ensure that encryption at host is enabled (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az vm deallocate --resource-group <resource-group> --name <vm>

az vm update --resource-group <resource-group> --name <vm> --set securityProfile.encryptionAtHost=true

az vm start --resource-group <resource-group> --name <vm>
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
