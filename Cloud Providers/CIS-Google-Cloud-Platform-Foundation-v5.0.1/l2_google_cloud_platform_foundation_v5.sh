#!/usr/bin/env bash
# CIS Google Cloud Platform Foundation Benchmark v5.0.1 - Level 2
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l2_google_cloud_platform_foundation_v5.sh                          list the settings, change nothing
#   ./l2_google_cloud_platform_foundation_v5.sh --show                   list them with their commands
#   ./l2_google_cloud_platform_foundation_v5.sh --apply             run every "ready" setting
#   ./l2_google_cloud_platform_foundation_v5.sh --apply --only ID   run one setting, also a "review" one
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
    LOG="$PWD/l2_google_cloud_platform_foundation_v5-$(date +%Y%m%d-%H%M%S).log"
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

TOTAL=23; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 1.13 all review 'Ensure API Keys Only Exist for Active Services (Automated)' 'it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
gcloud services api-keys list --filter

gcloud services api-keys delete <key_id>
:
CIS_COMMANDS

setting 1.15 all review 'Ensure API Keys Are Restricted to Only APIs That Application Needs Access (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
gcloud services api-keys list

gcloud services api-keys update <UID> --api-target=service=<service>

gcloud services api-keys update <UID> --flags-file=<flags_file>.yaml

gcloud services api-keys update --help

gcloud services list
:
CIS_COMMANDS

setting 1.16 all review 'Ensure API Keys Are Rotated Every 90 Days (Automated)' 'it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
gcloud services api-keys list

gcloud services api-keys create --display-name="<key_name>"

gcloud services api-keys update <UID of new key>

gcloud services api-keys delete <UID of old key>
:
CIS_COMMANDS

setting 2.4 all review 'Ensure That Retention Policies on Cloud Storage Buckets Used for Exporting Logs Are Configured Using Bucket Lock (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
gcloud logging sinks list --folder=FOLDER_ID | --organization=ORGANIZATION_ID | --project=PROJECT_ID

gsutil retention set [TIME_DURATION] gs://[BUCKET_NAME]
gsutil retention lock gs://[BUCKET_NAME]
:
CIS_COMMANDS

setting 2.16 all review 'Ensure '\''Access Approval'\'' is '\''Enabled'\'' (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
gcloud access-approval settings update --project=<project name> --enrolled_services=all --notification_emails='<email recipient for access approval
requests>@<domain name>'
:
CIS_COMMANDS

setting 2.17 all review 'Ensure Logging is enabled for HTTP(S) Load Balancer (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited' <<'CIS_COMMANDS'
set -e
gcloud compute backend-services update <serviceName> --region=REGION --enable-logging --logging-sample-rate=<percentageAsADecimal>
:
CIS_COMMANDS

setting 3.1 all review 'Ensure That the Default Network Does Not Exist in a Project (Automated)' 'it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
gcloud compute networks delete default

gcloud compute networks create NETWORK_NAME
:
CIS_COMMANDS

setting 3.6 all review 'Ensure That SSH Access Is Restricted From the Internet (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited' <<'CIS_COMMANDS'
set -e
gcloud compute firewall-rules update FirewallName --allow=[PROTOCOL[:PORT[-PORT]],...] --source-ranges=[CIDR_RANGE,...]
:
CIS_COMMANDS

setting 3.7 all review 'Ensure That RDP Access Is Restricted From the Internet (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited' <<'CIS_COMMANDS'
set -e
gcloud compute firewall-rules update FirewallName --allow=[PROTOCOL[:PORT[-PORT]],...] --source-ranges=[CIDR_RANGE,...]
:
CIS_COMMANDS

setting 3.8 all review 'Ensure VPC Service Controls Is Enabled for Supported Google Cloud Services (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
# Check if policy exists
gcloud access-context-manager policies list --organization=<ORG_ID>
# If no policy exists, create one
gcloud access-context-manager policies create \
  --organization=<ORG_ID> \
  --title="VPC Service Controls Policy"

# Get policy ID
POLICY_ID=$(gcloud access-context-manager policies list \
  --organization=<ORG_ID> \
  --format="value(name)")
# Create perimeter in dry-run mode first
gcloud access-context-manager perimeters create <PERIMETER_NAME> \
  --title="Production Data Perimeter" \
  --resources=projects/<PROJECT_NUMBER> \
  --restricted-services=storage.googleapis.com \
  --policy=${POLICY_ID} \
  --perimeter-type=regular \
  --async

gcloud access-context-manager perimeters update <PERIMETER_NAME> \
  --add-resources=projects/<PROJECT_NUMBER_1>,projects/<PROJECT_NUMBER_2> \
  --add-restricted-services=bigquery.googleapis.com,sqladmin.googleapis.com \
  --policy=${POLICY_ID}

# Create dry-run spec
gcloud access-context-manager perimeters dry-run create <PERIMETER_NAME> \
  --policy=${POLICY_ID} \
  --resources=projects/<PROJECT_NUMBER> \
  --restricted-services=storage.googleapis.com

Query VPC Service Controls logs for dry-run violations
gcloud logging read \
'protoPayload.metadata."@type"="type.googleapis.com/google.cloud.audit.VpcServiceControlAuditMetadata"
  AND protoPayload.metadata.dryRun=true' \
  --limit=50 \
  --format=json \
  --project=<PROJECT_ID>

gcloud access-context-manager perimeters dry-run enforce <PERIMETER_NAME> \
  --policy=${POLICY_ID}

gcloud access-context-manager levels create <ACCESS_LEVEL_NAME> \
  --title="Corporate Network Access" \
  --basic-level-spec=<ACCESS_LEVEL_SPEC_FILE>.yaml \
  --policy=${POLICY_ID}

gcloud access-context-manager perimeters update <PERIMETER_NAME> \
  --add-access-levels=<ACCESS_LEVEL_NAME> \
  --policy=${POLICY_ID}
:
CIS_COMMANDS

setting 3.9 all review 'Ensure Private Service Connect is Used for Access to Google APIs (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; it stops this computer from passing on network traffic, which Docker and virtual machines need' <<'CIS_COMMANDS'
set -e
gcloud compute addresses create psc-apis-endpoint \
  --global \
  --purpose=PRIVATE_SERVICE_CONNECT \
  --addresses=192.168.1.5 \
  --network=projects/PROJECT_ID/global/networks/VPC_NAME

gcloud compute forwarding-rules create pscapis \
  --global \
  --network=VPC_NAME \
  --address=psc-apis-endpoint \
  --target-google-apis-bundle=all-apis

gcloud dns managed-zones create googleapis-private-zone \
  --description="Private zone for googleapis.com" \
  --dns-name=googleapis.com. \
  --networks=VPC_NAME \
  --visibility=private

gcloud dns record-sets create '*.googleapis.com.' \
  --zone=googleapis-private-zone \
  --type=A \
  --ttl=300 \
  --rrdatas=192.168.1.5

gcloud compute firewall-rules create allow-psc-apis-from-app-subnet \
  --network=VPC_NAME \
  --allow=tcp:443 \
  --source-ranges=10.0.0.0/24 \
  --destination-ranges=192.168.1.5/32 \
  --description="Allow HTTPS to PSC endpoint from application subnet only"

Test DNS resolution using getent
getent hosts storage.googleapis.com
# Should return: 192.168.1.5 storage.googleapis.com (PSC endpoint IP, not public IP)
Test Cloud Storage access
gsutil ls gs://BUCKET_NAME
# Should succeed without requiring external IP or NAT gateway
:
CIS_COMMANDS

setting 3.10 all review 'Ensure that VPC Flow Logs is Enabled for Every Subnet in a VPC Network (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
gcloud compute networks subnets update [SUBNET_NAME] --region [REGION] --enable-flow-logs --logging-aggregation-interval=interval-5-sec --logging-flow-sampling=1 --logging-metadata=include-all

gcloud compute networks subnets describe SUBNET_NAME \
  --region=REGION \
  --format="get(logConfig.enable,logConfig.flowSampling
:
CIS_COMMANDS

setting 4.7 all review 'Ensure VM Disks for Critical VMs Are Encrypted With Customer-Supplied Encryption Keys (CSEK) (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
gcloud compute instances create <INSTANCE_NAME> --csek-key-file <example-file.json>

gcloud compute disks create <DISK_NAME> --csek-key-file <example-file.json>
:
CIS_COMMANDS

setting 4.8 all review 'Ensure Compute Instances Are Launched With Shielded VM Enabled (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
gcloud compute images list --project gce-uefi-images --no-standard-images

gcloud compute instances stop <INSTANCE_NAME>

gcloud compute instances update <INSTANCE_NAME> --shielded-vtpm --shielded-vm-integrity-monitoring

gcloud compute instances update <INSTANCE_NAME> --shielded-vm-secure-boot

gcloud compute instances start <INSTANCE_NAME>
:
CIS_COMMANDS

setting 4.9 all review 'Ensure That Compute Instances Do Not Have Public IP Addresses (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
gcloud compute instances describe <INSTANCE_NAME> --zone=<ZONE>

gcloud compute instances delete-access-config <INSTANCE_NAME> --zone=<ZONE> --access-config-name <ACCESS_CONFIG_NAME>
:
CIS_COMMANDS

setting 4.11 all review 'Ensure That Compute Instances Have Confidential Computing Enabled (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
gcloud compute instances create <INSTANCE_NAME>   --zone <ZONE>   --confidential-compute  --maintenance-policy=TERMINATE
:
CIS_COMMANDS

setting 4.12 all review 'Ensure the Latest Operating System Updates Are Installed On Your Virtual Machines in All Projects (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited' <<'CIS_COMMANDS'
set -e
gcloud compute project-info add-metadata \
  --project <PROJECT_ID>\
  --metadata=enable-osconfig=TRUE

sudo apt update

yum check-update
:
CIS_COMMANDS

setting 5.2 all review 'Ensure That Cloud Storage Buckets Have Uniform Bucket- Level Access Enabled (Automated)' 'it has a placeholder to fill in; a file has to be edited' <<'CIS_COMMANDS'
set -e
gsutil uniformbucketlevelaccess set on gs://BUCKET_NAME/
:
CIS_COMMANDS

setting 6.2.1 all review 'Ensure ‘Log_error_verbosity’ Database Flag for Cloud SQL PostgreSQL Instance Is Set to ‘DEFAULT’ or Stricter (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited' <<'CIS_COMMANDS'
set -e
gcloud sql instances patch INSTANCE_NAME --database-flags log_error_verbosity=<TERSE|DEFAULT|VERBOSE>
:
CIS_COMMANDS

setting 6.2.4 all review 'Ensure ‘Log_statement’ Database Flag for Cloud SQL PostgreSQL Instance Is Set Appropriately (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in; a file has to be edited' <<'CIS_COMMANDS'
set -e
gcloud sql instances patch <INSTANCE_NAME> --database-flags log_statement=<ddl|mod|all|none>
:
CIS_COMMANDS

setting 6.7 all review 'Ensure That Cloud SQL Database Instances Do Not Have Public IPs (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
gcloud sql instances patch <INSTANCE_NAME> --network=<VPC_NETWORK_NAME> --no-assign-ip

gcloud sql instances describe <INSTANCE_NAME>
:
CIS_COMMANDS

setting 7.2 all review 'Ensure That All BigQuery Tables Are Encrypted With Customer-Managed Encryption Key (CMEK) (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
bq cp --destination_kms_key <customer_managed_key> source_dataset.source_table destination_dataset.destination_table
:
CIS_COMMANDS

setting 8.1 all review 'Ensure that Dataproc Cluster is encrypted using Customer- Managed Encryption Key (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
gcloud dataproc clusters create <cluster_name> --region=us-central1 --gce-pd-kms-key=<key_resource_name>

gcloud dataproc clusters delete <cluster_name> --region=us-central1

gcloud config set project <project_ID>"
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
