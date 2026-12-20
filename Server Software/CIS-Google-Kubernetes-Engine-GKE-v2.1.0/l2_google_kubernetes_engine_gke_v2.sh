#!/usr/bin/env bash
# CIS Google Kubernetes Engine (GKE) Benchmark v2.1.0 - Level 2
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l2_google_kubernetes_engine_gke_v2.sh                          list the settings, change nothing
#   ./l2_google_kubernetes_engine_gke_v2.sh --show                   list them with their commands
#   ./l2_google_kubernetes_engine_gke_v2.sh --apply             run every "ready" setting
#   ./l2_google_kubernetes_engine_gke_v2.sh --apply --only ID   run one setting, also a "review" one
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
        echo "This script is for Google Kubernetes Engine (GKE), but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/l2_google_kubernetes_engine_gke_v2-$(date +%Y%m%d-%H%M%S).log"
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

TOTAL=17; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 4.1.8 all review 'Avoid binding RBAC roles to unauthenticated users and groups (Automated)' 'it has a placeholder to fill in; the next step depends on what the command shows; it removes or turns off something in your account; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
kubectl delete clusterrolebinding <clusterrolebinding-name>
kubectl delete rolebinding <rolebinding-name> -n $NAMESPACE
:
CIS_COMMANDS

setting 4.3.2 all review 'Define default deny NetworkPolicies for each workload namespace (Automated)' 'it has a placeholder to fill in; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
gcloud container clusters update $CLUSTER_NAME \
  --location $LOCATION \
  --project $PROJECT_ID \
  --update-addons=NetworkPolicy=ENABLED
gcloud container clusters update $CLUSTER_NAME \
  --location $LOCATION \
  --project $PROJECT_ID \
  --enable-network-policy
:
CIS_COMMANDS

setting 5.1.1 all review 'Enable Artifact Analysis scanning for Artifact Registry container images (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
gcloud services enable artifactregistry.googleapis.com containerscanning.googleapis.com \
  --project=$PROJECT_ID

gcloud artifacts repositories update $REPOSITORY \
  --project=$PROJECT_ID \
  --location=$LOCATION \
  --allow-vulnerability-scanning
:
CIS_COMMANDS

setting 5.1.3 all review 'Enforce Binary Authorization for trusted GKE container image deployments (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
gcloud container clusters update $CLUSTER_NAME \
  --location=$LOCATION \
  --project=$PROJECT_ID \
  --binauthz-evaluation-mode=PROJECT_SINGLETON_POLICY_ENFORCE

gcloud container binauthz policy export \
  --project=$PROJECT_ID > policy.yaml

gcloud container binauthz policy import policy.yaml \
  --project=$PROJECT_ID
:
CIS_COMMANDS

setting 5.2.2 all review 'Use dedicated Kubernetes service accounts with Workload Identity Federation for GKE (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
gcloud container clusters update $CLUSTER_NAME \
  --location=$LOCATION \
  --project=$PROJECT_ID \
  --workload-pool=$PROJECT_ID.svc.id.goog

gcloud container node-pools update $NODE_POOL \
  --cluster=$CLUSTER_NAME \
  --location=$LOCATION \
  --project=$PROJECT_ID \
  --workload-metadata=GKE_METADATA
:
CIS_COMMANDS

setting 5.4.1 all review 'Enable GKE metadata server on Standard node pools (Automated)' 'it has a placeholder to fill in; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
gcloud container clusters update $CLUSTER_NAME \
  --location=$LOCATION \
  --project=$PROJECT_ID \
  --workload-pool=$PROJECT_ID.svc.id.goog

gcloud container node-pools update $NODE_POOL \
  --cluster=$CLUSTER_NAME \
  --location=$LOCATION \
  --project=$PROJECT_ID \
  --workload-metadata=GKE_METADATA
:
CIS_COMMANDS

setting 5.5.2 all review 'Verify node auto-repair is enabled for GKE node pools (Automated)' 'it has a placeholder to fill in; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
gcloud container node-pools update $POOL_NAME \
  --cluster=$CLUSTER_NAME \
  --location=$LOCATION \
  --project=$PROJECT_ID \
  --enable-autorepair
:
CIS_COMMANDS

setting 5.5.3 all review 'Verify node auto-upgrade is enabled for GKE node pools (Automated)' 'it has a placeholder to fill in; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
gcloud container node-pools update $POOL_NAME \
  --cluster $CLUSTER_NAME \
  --location $LOCATION \
  --project $PROJECT_ID \
  --enable-autoupgrade
:
CIS_COMMANDS

setting 5.5.7 all review 'Ensure Secure Boot is enabled for Shielded GKE node pools (Automated)' 'it has a placeholder to fill in; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
gcloud container node-pools create $NEW_POOL_NAME \
  --cluster $CLUSTER_NAME \
  --location $LOCATION \
  --project $PROJECT_ID \
  --shielded-secure-boot
:
CIS_COMMANDS

setting 5.6.1 all review 'Enable VPC Flow Logs and Intranode Visibility (Automated)' 'it has a placeholder to fill in; the next step depends on what the command shows; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
gcloud container clusters update $CLUSTER_NAME \
  --location $LOCATION \
  --project $PROJECT_ID \
  --enable-intra-node-visibility
:
CIS_COMMANDS

setting 5.6.3 all review 'Restrict GKE control plane access with authorized networks (Automated)' 'it has a placeholder to fill in; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
gcloud container clusters update $CLUSTER_NAME \
  --location $LOCATION \
  --project $PROJECT_ID \
  --enable-master-authorized-networks \
  --master-authorized-networks <authorized-cidrs>

gcloud container clusters update $CLUSTER_NAME \
  --location $LOCATION \
  --project $PROJECT_ID \
  --no-enable-google-cloud-access

gcloud container clusters update $CLUSTER_NAME \
  --location $LOCATION \
  --project $PROJECT_ID \
  --enable-authorized-networks-on-private-endpoint
:
CIS_COMMANDS

setting 5.6.4 all review 'Use DNS based access or private GKE control plane endpoints (Automated)' 'it has a placeholder to fill in; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
gcloud container clusters update $CLUSTER_NAME \
  --location $LOCATION \
  --project $PROJECT_ID \
  --enable-dns-access \
  --no-enable-ip-access

gcloud container clusters update $CLUSTER_NAME \
  --location $LOCATION \
  --project $PROJECT_ID \
  --enable-ip-access \
  --enable-private-endpoint
:
CIS_COMMANDS

setting 5.7.2 all review 'Enable Linux auditd logging for Container Optimized OS GKE nodes (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
kubectl apply -f cos-auditd-logging.yaml
:
CIS_COMMANDS

setting 5.8.2 all review 'Use Google Groups to centrally manage Kubernetes RBAC access for GKE clusters (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; the next step depends on what the command shows; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
gcloud container clusters update $CLUSTER_NAME \
  --location $LOCATION \
  --project $PROJECT_ID \
  --security-group=gke-security-groups@$DOMAIN
:
CIS_COMMANDS

setting 5.9.2 all review 'Use CMEK protected boot disks for GKE node pools (Automated)' 'it has a placeholder to fill in; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
gcloud container node-pools create $NEW_NODE_POOL \
  --cluster $CLUSTER_NAME \
  --location $LOCATION \
  --project $PROJECT_ID \
  --disk-type $DISK_TYPE \
  --boot-disk-kms-key $BOOT_DISK_KMS_KEY
:
CIS_COMMANDS

setting 5.10.2 all review 'Use GKE Sandbox for untrusted or high risk workloads (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
gcloud container node-pools create $NODE_POOL \
  --cluster $CLUSTER_NAME \
  --location $LOCATION \
  --project $PROJECT_ID \
  --image-type=cos_containerd \
  --sandbox type=gvisor
:
CIS_COMMANDS

setting 5.10.3 all review 'Enable the GKE security posture dashboard for cluster security insights (Automated)' 'it has a placeholder to fill in; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
gcloud container clusters update $CLUSTER_NAME \
  --location $LOCATION \
  --project $PROJECT_ID \
  --security-posture=standard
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
