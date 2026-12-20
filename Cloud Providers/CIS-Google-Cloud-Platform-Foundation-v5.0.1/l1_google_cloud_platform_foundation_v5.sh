#!/usr/bin/env bash
# CIS Google Cloud Platform Foundation Benchmark v5.0.1 - Level 1
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l1_google_cloud_platform_foundation_v5.sh                          list the settings, change nothing
#   ./l1_google_cloud_platform_foundation_v5.sh --show                   list them with their commands
#   ./l1_google_cloud_platform_foundation_v5.sh --apply             run every "ready" setting
#   ./l1_google_cloud_platform_foundation_v5.sh --apply --only ID   run one setting, also a "review" one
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
        echo "This script is for Google Cloud Platform Foundation, but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/l1_google_cloud_platform_foundation_v5-$(date +%Y%m%d-%H%M%S).log"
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

TOTAL=45; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 1.5 all review 'Ensure That There Are Only GCP-Managed Service Account Keys for Each Service Account (Automated)' 'part of it is file content or output, not a command; it has a placeholder to fill in; a file has to be edited; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
gcloud iam service-accounts keys delete --iam-account=<user-managed-service-
account-EMAIL> <KEY-ID>
:
CIS_COMMANDS

setting 1.6 all review 'Ensure That Service Accounts Have No Admin Privileges (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited' <<'CIS_COMMANDS'
set -e
gcloud projects get-iam-policy PROJECT_ID --format json > iam.json

gcloud projects set-iam-policy PROJECT_ID iam.json
:
CIS_COMMANDS

setting 1.7 all review 'Ensure That IAM Users Are Not Assigned the Service Account User or Service Account Token Creator Roles at Project Level (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
gcloud projects set-iam-policy PROJECT_ID iam.json
:
CIS_COMMANDS

setting 1.10 all review 'Ensure That Cloud KMS Cryptokeys Are Not Anonymously or Publicly Accessible (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
gcloud kms keys list --keyring=[key_ring_name] --location=global --format=json | jq '.[].name'

gcloud kms keys remove-iam-policy-binding [key_name] --keyring=[key_ring_name] --location=global --member='allAuthenticatedUsers' --role='[role]'
gcloud kms keys remove-iam-policy-binding [key_name] --keyring=[key_ring_name] --location=global --member='allUsers' --role='[role]'
:
CIS_COMMANDS

setting 1.11 all review 'Ensure KMS Encryption Keys Are Rotated Within a Period of 90 Days (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited' <<'CIS_COMMANDS'
set -e
gcloud kms keys update new --keyring=KEY_RING --location=LOCATION --next-rotation-time=NEXT_ROTATION_TIME --rotation-period=ROTATION_PERIOD
:
CIS_COMMANDS

setting 1.17 all review 'Ensure Essential Contacts is Configured for Organization (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
gcloud essential-contacts create --email="<EMAIL>" \
  --notification-categories="<NOTIFICATION_CATEGORIES>" \
  --organization=<ORGANIZATION_ID>
:
CIS_COMMANDS

setting 1.18 all review 'Ensure Secrets are Not Stored in Cloud Functions Environment Variables by Using Secret Manager (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; a file has to be edited; the next step depends on what the command shows; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
gcloud services enable Secret Manager API

gcloud functions list

gcloud functions describe <function_name>

gcloud secrets create <secret-id> --data-file="/path/to/file.txt"

gcloud functions deploy <Function name>--remove-env-vars <env vars>
:
CIS_COMMANDS

setting 2.1 all review 'Ensure That Cloud Audit Logging Is Configured Properly (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
gcloud projects get-iam-policy PROJECT_ID > /tmp/project_policy.yaml

gcloud organizations get-iam-policy ORGANIZATION_ID > /tmp/org_policy.yaml
gcloud resource-manager folders get-iam-policy FOLDER_ID > /tmp/folder_policy.yaml

gcloud organizations set-iam-policy ORGANIZATION_ID /tmp/org_policy.yaml
gcloud resource-manager folders set-iam-policy FOLDER_ID /tmp/folder_policy.yaml gcloud projects set-iam-policy PROJECT_ID /tmp/project_policy.yaml
:
CIS_COMMANDS

setting 2.3 all review 'Ensure That Sinks Are Configured for All Log Entries (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
gcloud logging sinks create <sink-name> storage.googleapis.com/DESTINATION_BUCKET_NAME

gcloud logging sinks create <sink-name> storage.googleapis.com/DESTINATION_BUCKET_NAME --include-children --folder=FOLDER_ID | --organization=ORGANIZATION_ID
:
CIS_COMMANDS

setting 2.13 all review 'Ensure That Cloud DNS Logging Is Enabled for All VPC Networks (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
gcloud dns policies create enable-dns-logging --enable-logging --description="Enable DNS Logging" --networks=VPC_NETWORK_NAME

gcloud dns policies update POLICY_NAME --enable-logging --networks=VPC_NETWORK_NAME
:
CIS_COMMANDS

setting 2.14 all ready 'Ensure Cloud Asset Inventory Is Enabled (Automated)' '' <<'CIS_COMMANDS'
set -e
gcloud services enable cloudasset.googleapis.com
:
CIS_COMMANDS

setting 3.2 all review 'Ensure Legacy Networks Do Not Exist for Older Projects (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in; it has alternatives or conditions; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
gcloud compute networks create <NEW_NETWORK_NAME> --subnet-mode=custom --project=<PROJECT_ID>

gcloud compute networks subnets create <SUBNET_NAME> \
    --network=<NEW_NETWORK_NAME> \
    --region=<REGION> \
    --range=<IP_CIDR_RANGE> \
    --project=<PROJECT_ID>

gcloud compute instances list --filter="network=<LEGACY_NETWORK_NAME>" --project=<PROJECT_ID>

gcloud compute networks delete <LEGACY_NETWORK_NAME> --project=<PROJECT_ID>
:
CIS_COMMANDS

setting 3.3 all review 'Ensure That DNSSEC Is Enabled for Cloud DNS (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
gcloud dns managed-zones update ZONE_NAME --dnssec-state on
:
CIS_COMMANDS

setting 3.4 all review 'Ensure That RSASHA1 Is Not Used for the Key-Signing Key in Cloud DNS DNSSEC (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
gcloud dns managed-zones update ZONE_NAME --dnssec-state off

gcloud dns managed-zones update ZONE_NAME --dnssec-state on --ksk-algorithm KSK_ALGORITHM --ksk-key-length KSK_KEY_LENGTH --zsk-algorithm ZSK_ALGORITHM --zsk-key-length ZSK_KEY_LENGTH --denial-of-existence DENIAL_OF_EXISTENCE
:
CIS_COMMANDS

setting 3.5 all review 'Ensure That RSASHA1 Is Not Used for the Zone-Signing Key in Cloud DNS DNSSEC (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
gcloud dns managed-zones update ZONE_NAME --dnssec-state off

gcloud dns managed-zones update ZONE_NAME --dnssec-state on --ksk-algorithm KSK_ALGORITHM --ksk-key-length KSK_KEY_LENGTH --zsk-algorithm ZSK_ALGORITHM --zsk-key-length ZSK_KEY_LENGTH --denial-of-existence DENIAL_OF_EXISTENCE
:
CIS_COMMANDS

setting 3.11 all review 'Ensure No HTTPS or SSL Proxy Load Balancers Permit SSL Policies With Weak Cipher Suites (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
gcloud compute ssl-policies update NAME [--profile COMPATIBLE|MODERN|RESTRICTED|CUSTOM] --min-tls-version 1.2 [--custom-features FEATURES]

gcloud compute target-ssl-proxies update TARGET_SSL_PROXY_NAME --ssl-policy SSL_POLICY_NAME
gcloud compute target-https-proxies update TARGET_HTTPS_POLICY_NAME --ssl-policy SSL_POLICY_NAME
:
CIS_COMMANDS

setting 4.1 all review 'Ensure That Instances Are Not Configured To Use the Default Service Account (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
gcloud compute instances stop <INSTANCE_NAME>

gcloud compute instances set-service-account <INSTANCE_NAME> --service-account=<SERVICE_ACCOUNT>

gcloud compute instances start <INSTANCE_NAME>
:
CIS_COMMANDS

setting 4.2 all review 'Ensure That Instances Are Not Configured To Use the Default Service Account With Full Access to All Cloud APIs (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited' <<'CIS_COMMANDS'
set -e
gcloud compute instances stop <INSTANCE_NAME>

gcloud compute instances set-service-account <INSTANCE_NAME> --service-account=<SERVICE_ACCOUNT> --scopes [SCOPE1, SCOPE2...]

gcloud compute instances start <INSTANCE_NAME>
:
CIS_COMMANDS

setting 4.3 all review 'Ensure “Block Project-Wide SSH Keys” Is Enabled for VM Instances (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited' <<'CIS_COMMANDS'
set -e
gcloud compute instances add-metadata <INSTANCE_NAME> --metadata block-project-ssh-keys=TRUE
:
CIS_COMMANDS

setting 4.4 all review 'Ensure Oslogin Is Enabled for a Project (Automated)' 'it has a placeholder to fill in; a file has to be edited; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
gcloud compute project-info add-metadata --metadata enable-oslogin=TRUE

gcloud compute instances remove-metadata <INSTANCE_NAME> --keys=enable-oslogin
:
CIS_COMMANDS

setting 4.5 all review 'Ensure ‘Enable Connecting to Serial Ports’ Is Not Enabled for VM Instance (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
gcloud compute instances add-metadata <INSTANCE_NAME> --zone=<ZONE> --metadata=serial-port-enable=false

gcloud compute instances add-metadata <INSTANCE_NAME> --zone=<ZONE> --metadata=serial-port-enable=0
:
CIS_COMMANDS

setting 4.6 all review 'Ensure That IP Forwarding Is Not Enabled on Instances (Automated)' 'it has a placeholder to fill in; a file has to be edited' <<'CIS_COMMANDS'
set -e
gcloud compute instances export <INSTANCE_NAME> \
    --project <PROJECT_ID> \
    --zone <ZONE> \
    --destination=<FILE_PATH>

gcloud compute instances update-from-file INSTANCE_NAME \
    --project PROJECT_ID \
    --zone ZONE \
    --source=FILE_PATH \
    --most-disruptive-allowed-action=REFRESH
:
CIS_COMMANDS

setting 5.1 all review 'Ensure That Cloud Storage Bucket Is Not Anonymously or Publicly Accessible (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
gsutil iam ch -d allUsers gs://BUCKET_NAME
gsutil iam ch -d allAuthenticatedUsers gs://BUCKET_NAME
:
CIS_COMMANDS

setting 6.1.1 all review 'Ensure That a MySQL Instance Does Not Allow Anyone To Connect With Administrative Privileges (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
gcloud sql users set-password root --host=<host> --instance=<instance_name> --prompt-for-password
:
CIS_COMMANDS

setting 6.1.2 all review 'Ensure ‘Skip_show_database’ Database Flag for Cloud SQL MySQL Instance Is Set to ‘On’ (Automated)' 'it has a placeholder to fill in; a file has to be edited' <<'CIS_COMMANDS'
set -e
gcloud sql instances list

gcloud sql instances patch <INSTANCE_NAME> --database-flags skip_show_database=on
:
CIS_COMMANDS

setting 6.1.3 all review 'Ensure That the ‘Local_infile’ Database Flag for a Cloud SQL MySQL Instance Is Set to ‘Off’ (Automated)' 'it has a placeholder to fill in; a file has to be edited' <<'CIS_COMMANDS'
set -e
gcloud sql instances list

gcloud sql instances patch <INSTANCE_NAME> --database-flags local_infile=off
:
CIS_COMMANDS

setting 6.2.2 all review 'Ensure That the ‘Log_connections’ Database Flag for Cloud SQL PostgreSQL Instance Is Set to ‘On’ (Automated)' 'it has a placeholder to fill in; a file has to be edited' <<'CIS_COMMANDS'
set -e
gcloud sql instances patch <INSTANCE_NAME> --database-flags "log_connections"=on
:
CIS_COMMANDS

setting 6.2.3 all review 'Ensure That the ‘Log_disconnections’ Database Flag for Cloud SQL PostgreSQL Instance Is Set to ‘On’ (Automated)' 'it has a placeholder to fill in; a file has to be edited' <<'CIS_COMMANDS'
set -e
gcloud sql instances patch <INSTANCE_NAME> --database-flags log_disconnections=on
:
CIS_COMMANDS

setting 6.2.5 all review 'Ensure that the ‘Log_min_messages’ Flag for a Cloud SQL PostgreSQL Instance is set at minimum to '\''Warning'\'' (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited' <<'CIS_COMMANDS'
set -e
gcloud sql instances patch <INSTANCE_NAME> --database-flags log_min_messages=<DEBUG5|DEBUG4|DEBUG3|DEBUG2|DEBUG1|INFO|NOTICE|WARNING|ERROR|LOG|FATAL|PANIC>
:
CIS_COMMANDS

setting 6.2.6 all review 'Ensure ‘Log_min_error_statement’ Database Flag for Cloud SQL PostgreSQL Instance Is Set to ‘Error’ or Stricter (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited' <<'CIS_COMMANDS'
set -e
gcloud sql instances patch <INSTANCE_NAME> --database-flags log_min_error_statement=<DEBUG5|DEBUG4|DEBUG3|DEBUG2|DEBUG1|INFO|NOTICE|WARNING|ERR
OR>
:
CIS_COMMANDS

setting 6.2.7 all review 'Ensure That the ‘Log_min_duration_statement’ Database Flag for Cloud SQL PostgreSQL Instance Is Set to '\''-1'\'' (Disabled) (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited' <<'CIS_COMMANDS'
set -e
gcloud sql instances list

gcloud sql instances patch <INSTANCE_NAME> --database-flags log_min_duration_statement=-1
:
CIS_COMMANDS

setting 6.2.8 all review 'Ensure That '\''cloudsql.enable_pgaudit'\'' Database Flag for each Cloud Sql Postgresql Instance Is Set to '\''on'\'' For Centralized Logging (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited' <<'CIS_COMMANDS'
set -e
gcloud sql instances patch <INSTANCE_NAME> --database-flags cloudsql.enable_pgaudit=on

gcloud sql instances patch <INSTANCE_NAME> --database-flags \
  cloudsql.enable_pgaudit=on,pgaudit.log=all
:
CIS_COMMANDS

setting 6.3.1 all review 'Ensure '\''external scripts enabled'\'' Database Flag for Cloud SQL SQL Server Instance Is Set to '\''off'\'' (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited' <<'CIS_COMMANDS'
set -e
gcloud sql instances patch <INSTANCE_NAME> --database-flags "external scripts enabled"=off
:
CIS_COMMANDS

setting 6.3.2 all review 'Ensure '\''cross db ownership chaining'\'' Database Flag for Cloud SQL SQL Server Instance Is Set to '\''off'\'' (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited' <<'CIS_COMMANDS'
set -e
gcloud sql instances patch <INSTANCE_NAME> --database-flags "cross db ownership chaining"=off
:
CIS_COMMANDS

setting 6.3.3 all review 'Ensure '\''user Connections'\'' Database Flag for Cloud SQL SQL Server Instance Is Set to a Non-limiting Value (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited' <<'CIS_COMMANDS'
set -e
gcloud sql instances patch <INSTANCE_NAME> --database-flags "user connections=[0-32,767]"
:
CIS_COMMANDS

setting 6.3.4 all review 'Ensure '\''user options'\'' Database Flag for Cloud SQL SQL Server Instance Is Not Configured (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
gcloud sql instances list

gcloud sql instances patch <INSTANCE_NAME> --clear-database-flags

gcloud sql instances patch <INSTANCE_NAME> --database-flags [FLAG1=VALUE1,FLAG2=VALUE2]
:
CIS_COMMANDS

setting 6.3.5 all review 'Ensure '\''remote access'\'' Database Flag for Cloud SQL SQL Server Instance Is Set to '\''off'\'' (Automated)' 'it has a placeholder to fill in; a file has to be edited' <<'CIS_COMMANDS'
set -e
gcloud sql instances patch <INSTANCE_NAME> --database-flags "remote access"=off
:
CIS_COMMANDS

setting 6.3.6 all review 'Ensure '\''3625 (trace flag)'\'' Database Flag for all Cloud SQL SQL Server Instances Is Set to '\''on'\'' (Automated)' 'it has a placeholder to fill in; a file has to be edited' <<'CIS_COMMANDS'
set -e
gcloud sql instances patch <INSTANCE_NAME> --database-flags "3625=on"
:
CIS_COMMANDS

setting 6.3.7 all review 'Ensure '\''contained database authentication'\'' Database Flag for Cloud SQL SQL Server Instance Is Set to '\''off'\'' (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited' <<'CIS_COMMANDS'
set -e
gcloud sql instances patch <INSTANCE_NAME> --database-flags "contained database authentication=off"
:
CIS_COMMANDS

setting 6.4 all review 'Ensure That the Cloud SQL Database Instance Requires All Incoming Connections To Use SSL (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
gcloud sql instances patch INSTANCE_NAME --ssl-mode= ENCRYPTED_ONLY

gcloud sql instances list --format=json

gcloud sql instances patch INSTANCE_NAME \
  --ssl-mode=TRUSTED_CLIENT_CERTIFICATE_REQUIRED

gcloud sql ssl client-certs create CERT_NAME \
  client-key.pem \
  --instance=INSTANCE_NAME

gcloud sql ssl client-certs describe CERT_NAME \
  --instance=INSTANCE_NAME \
  --format="value(cert)" > client-cert.pem

gcloud sql ssl server-ca-certs list \
  --format="value(cert)" \
  --instance=INSTANCE_NAME > server-ca.pem

gcloud sql instances list --format=json

gcloud sql ssl server-ca-certs rollback \
--instance=INSTANCE_NAME
:
CIS_COMMANDS

setting 6.5 all review 'Ensure That Cloud SQL Database Instances Do Not Implicitly Whitelist All Public IP Addresses (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited' <<'CIS_COMMANDS'
set -e
gcloud sql instances patch <INSTANCE_NAME> --authorized-networks=IP_ADDR1,IP_ADDR2...
:
CIS_COMMANDS

setting 6.6 all review 'Ensure Cloud SQL Database Instances Have IAM Database Authentication Enabled (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
gcloud sql instances patch <INSTANCE_NAME> \
  --database-flags=cloudsql.iam_authentication=on

gcloud sql users create <user-email> \
  --instance=<INSTANCE_NAME> \
  --type=CLOUD_IAM_USER

gcloud sql users create <service-account-name>@<project-id> \
  --instance=<INSTANCE_NAME> \
  --type=CLOUD_IAM_SERVICE_ACCOUNT

gcloud projects add-iam-policy-binding <PROJECT_ID> \
  --member=user:<user-email> \
  --role=roles/cloudsql.client
gcloud projects add-iam-policy-binding <PROJECT_ID> \
  --member=user:<user-email> \
  --role=roles/cloudsql.instanceUser

gcloud projects add-iam-policy-binding <PROJECT_ID> \
  --member=serviceAccount:<SERVICE_ACCOUNT>@<PROJECT_ID>.iam.gserviceaccount.com \
  --role=roles/cloudsql.client
gcloud projects add-iam-policy-binding <PROJECT_ID> \
  --member=serviceAccount:<SERVICE_ACCOUNT>@<PROJECT_ID>.iam.gserviceaccount.com \
  --role=roles/cloudsql.instanceUser

gcloud beta sql connect <INSTANCE_NAME> \
  --user=<user-email> \
  --database=<dbname>
:
CIS_COMMANDS

setting 6.8 all review 'Ensure That Cloud SQL Database Instances Are Configured With Automated Backups (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited' <<'CIS_COMMANDS'
set -e
gcloud sql instances list --format=json | jq '. | map(select(.instanceType != "READ_REPLICA_INSTANCE")) | .[].name'

gcloud sql instances patch <INSTANCE_NAME> --backup-start-time <[HH:MM]>
:
CIS_COMMANDS

setting 6.9 all review 'Ensure Cloud SQL Database Instances Have Deletion Protection Enabled (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
gcloud sql instances patch <INSTANCE_NAME> \
  --deletion-protection

gcloud sql instances create <INSTANCE_NAME> \
  --deletion-protection \
  --database-version=<DATABASE_VERSION> \
  --tier=<MACHINE_TYPE> \
  --region=<REGION>
:
CIS_COMMANDS

setting 7.1 all review 'Ensure That BigQuery Datasets Are Not Anonymously or Publicly Accessible (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
bq ls

bq show --format=prettyjson PROJECT_ID:DATASET_NAME > PATH_TO_FILE

bq update --source PATH_TO_FILE PROJECT_ID:DATASET_NAME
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
