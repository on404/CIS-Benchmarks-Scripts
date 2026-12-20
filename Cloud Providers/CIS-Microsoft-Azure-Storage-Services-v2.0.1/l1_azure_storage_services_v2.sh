#!/usr/bin/env bash
# CIS Microsoft Azure Storage Services Benchmark v2.0.1 - Level 1
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l1_azure_storage_services_v2.sh                          list the settings, change nothing
#   ./l1_azure_storage_services_v2.sh --show                   list them with their commands
#   ./l1_azure_storage_services_v2.sh --apply             run every "ready" setting
#   ./l1_azure_storage_services_v2.sh --apply --only ID   run one setting, also a "review" one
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
    LOG="$PWD/l1_azure_storage_services_v2-$(date +%Y%m%d-%H%M%S).log"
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

TOTAL=26; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 3.1.1 all review 'Ensure soft delete on Backup vaults is Enabled (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
az dataprotection backup-vault list

az dataprotection backup-vault update --resource-group <resource-group> --vault-name <backup-vault> --soft-delete-state On --retention-duration-in-days <retention-
duration>
:
CIS_COMMANDS

setting 3.1.2 all review 'Ensure immutability for Backup vaults is Enabled (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az dataprotection backup-vault list

az dataprotection backup-vault update --resource-group <resource-group> --vault-name <backup-vault> --immutability-state Unlocked
:
CIS_COMMANDS

setting 3.1.6 all review 'Ensure '\''Cross Subscription Restore'\'' is set to '\''Disabled'\'' or '\''Permanently Disabled'\'' on Backup vaults (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az dataprotection backup-vault update --resource-group <resource-group> --vault-name <backup-vault> --cross-subscription-restore-state Disabled
:
CIS_COMMANDS

setting 3.2.1 all review 'Ensure soft delete on Recovery Services vaults is Enabled (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
az backup vault list

az backup vault backup-properties set --resource-group <resource-group> --name <recovery-services-vault> --soft-delete-feature-state Enable --hybrid-backup-security-features Enable --soft-delete-duration <retention-duration>
:
CIS_COMMANDS

setting 3.2.2 all review 'Ensure immutability for Recovery Services vaults is Enabled (Automated)' 'part of it is file content or output, not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az backup vault list

az backup vault update --resource-group <resource-group> --name <recovery-services-
vault> --immutability-state Unlocked
:
CIS_COMMANDS

setting 3.2.5 all review 'Ensure public network access on Recovery Services vaults is Disabled (Automated)' 'part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az backup vault update --resource-group <resource-group> --name <recovery-services-
vault> --public-network-access Disable
:
CIS_COMMANDS

setting 3.2.7 all review 'Ensure '\''Cross Subscription Restore'\'' is set to '\''Disabled'\'' or '\''Permanently Disabled'\'' on Recovery Services vaults (Automated)' 'part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az backup vault update --resource-group <resource-group> --name <recovery-services-
vault> --cross-subscription-restore-state Disable
:
CIS_COMMANDS

setting 7.1.1 all review 'Ensure root squash for NFS file shares is configured (Microsoft.FileShares) (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az extension add --name fileshares

az fileshare update --resource-group <resource-group> --name <file-share-name> --root-squash RootSquash
:
CIS_COMMANDS

setting 7.1.2 all review 'Ensure encryption in transit is required for File Shares (Microsoft.FileShares) (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az extension add --name fileshare

az fileshare update --resource-group <resource-group> --name <file-share-name> --encryption-in-transit-required Enabled
:
CIS_COMMANDS

setting 7.1.3 all review 'Ensure '\''Public Endpoint Access'\'' for File Shares is restricted to selected virtual networks (Microsoft.FileShares) (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az extension add --name fileshare

az fileshare update --resource-group <resource-group> --name <file-share-name> --allowed-subnets <subnet-resource-id>
:
CIS_COMMANDS

setting 7.2.1 all review 'Ensure soft delete for Azure File Shares is Enabled (Classic File Shares) (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
az storage account file-service-properties update --account-name <storage-account> --enable-delete-retention true --delete-retention-days <retention-days>
:
CIS_COMMANDS

setting 7.2.2 all review 'Ensure '\''SMB channel encryption'\'' is set to '\''AES-256-GCM'\'' or higher for SMB file shares (Classic File Shares) (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az storage account file-service-properties update --resource-group <resource-group> --account-name <storage-account> --channel-encryption AES-256-GCM
:
CIS_COMMANDS

setting 7.2.3 all review 'Ensure '\''SMB protocol version'\'' is set to '\''SMB 3.1.1'\'' or higher for SMB file shares (Classic File Shares) (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az storage account file-service-properties update --resource-group <resource-group> --account-name <storage-account> --versions SMB3.1.1
:
CIS_COMMANDS

setting 7.2.4 all review 'Ensure root squash for NFS file shares is configured (Classic File Shares) (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az storage share-rm update --resource-group <resource-group> --storage-account <storage-account> --name <nfs-file-share> --root-squash RootSquash
:
CIS_COMMANDS

setting 10.3 all review 'Ensure that soft delete for blobs on Azure Blob Storage storage accounts is Enabled (Automated)' 'part of it is file content or output, not a command; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
az storage blob service-properties delete-policy update --days-retained <retention-
days> --account-name <storage-account> --enable true
:
CIS_COMMANDS

setting 16.1.1 all review 'Ensure that '\''Enable key rotation reminders'\'' is enabled for each Storage Account (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az storage account update \
  --name <storage-account> \
  --resource-group <resource-group> \
  --key-exp-days 90
:
CIS_COMMANDS

setting 16.1.3 all review 'Ensure that Storage Account Access Keys are Periodically Regenerated (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az storage account keys renew \
 --resource-group <resource-group> \
 --account-name <storage-account> \
 --key primary
:
CIS_COMMANDS

setting 16.1.4 all review 'Ensure that a shared access signature (SAS) expiration policy is configured (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az storage account update \
  --name <storage-account> \
  --resource-group <resource-group> \
  --sas-exp <days>.<hours>:<minutes>:<seconds> \
  --sas-expiration-action <Log|Block>
:
CIS_COMMANDS

setting 16.1.7 all review 'Ensure '\''Allow storage account key access'\'' for Azure Storage Accounts is '\''Disabled'\'' (Automated)' 'part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az storage account update --resource-group <resource-group> --name <storage-
account> --allow-shared-key-access false
:
CIS_COMMANDS

setting 16.2.3 all review 'Ensure Default Network Access Rule for Storage Accounts is Set to Deny (Automated)' 'part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az storage account update --name <storage-account> --resource-group <resource-
group> --default-action Deny
:
CIS_COMMANDS

setting 16.4 all review 'Ensure that '\''Secure transfer required'\'' is set to '\''Enabled'\'' (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az storage account update --name <storageAccountName> --resource-group <resourceGroupName> --https-only true
:
CIS_COMMANDS

setting 16.7 all review 'Ensure Soft Delete is Enabled for Azure Containers and Blob Storage (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
az storage account blob-service-properties update \
  --account-name <storage-account> \
  --resource-group <resource-group> \
  --enable-delete-retention true \
  --delete-retention-days <days (>= 7)> \
  --enable-container-delete-retention true \
  --container-delete-retention-days <days (>= 7)>
:
CIS_COMMANDS

setting 16.11 all review 'Ensure the '\''Minimum TLS version'\'' for storage accounts is set to '\''Version 1.2'\'' (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az storage account update \
    --name <storage-account> \
    --resource-group <resource-group> \
    --min-tls-version TLS1_2
:
CIS_COMMANDS

setting 16.12 all review 'Ensure '\''Cross Tenant Replication'\'' is not enabled (Automated)' 'part of it is file content or output, not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az storage account update --name <storage-account> --resource-group <resource-
group> --allow-cross-tenant-replication false
:
CIS_COMMANDS

setting 16.13 all review 'Ensure that '\''Allow Blob Anonymous Access'\'' is set to '\''Disabled'\'' (Automated)' 'part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az storage account update --name <storage-account> --resource-group <resource-
group> --allow-blob-public-access false
:
CIS_COMMANDS

setting 16.14 all review 'Ensure Azure Resource Manager Delete locks are applied to Azure Storage Accounts (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
az lock create --name <lock> \
               --resource-group <resource-group> \
               --resource <storage-account> \
               --lock-type CanNotDelete \
               --resource-type Microsoft.Storage/storageAccounts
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
