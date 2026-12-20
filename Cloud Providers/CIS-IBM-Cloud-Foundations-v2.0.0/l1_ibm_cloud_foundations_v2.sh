#!/usr/bin/env bash
# CIS IBM Cloud Foundations Benchmark v2.0.0 - Level 1
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l1_ibm_cloud_foundations_v2.sh                          list the settings, change nothing
#   ./l1_ibm_cloud_foundations_v2.sh --show                   list them with their commands
#   ./l1_ibm_cloud_foundations_v2.sh --apply             run every "ready" setting
#   ./l1_ibm_cloud_foundations_v2.sh --apply --only ID   run one setting, also a "review" one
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
        echo "This script is for IBM Cloud Foundations, but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/l1_ibm_cloud_foundations_v2-$(date +%Y%m%d-%H%M%S).log"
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

TOTAL=8; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 2.1.4 all review 'Ensure Cloud Object Storage bucket access is restricted by using IAM and S3 access control (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited' <<'CIS_COMMANDS'
set -e
ibmcloud iam user-policy-create <user-name> \
      --roles <role> \
      --service-name cloud-object-storage \
      --service-instance <resource-instance-id> \
      --resource-type bucket \
      --resource <bucket-name>

ibmcloud iam user-policies <user-name>

ibmcloud iam user-policy-update <user-name> <policy-id> \
      --roles <role> \
      --service-name cloud-object-storage \
      --service-instance <resource-instance-id> \
      --resource-type bucket \
      --resource <bucket-name>
:
CIS_COMMANDS

setting 4.1 all review 'Ensure IBM Cloud Databases disk encryption is enabled with customer managed keys (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
ibmcloud resource service-instance-create SERVICE_INSTANCE_NAME databases-for-postgresql standard us-south -p '{"backup_id":"xyz-inital-backup","disk_encryption_key_crn":"DISK_ENCRYPTION_KEY_CRN"}'
:
CIS_COMMANDS

setting 4.2 all review 'Ensure network access to IBM Cloud Databases service is set to be exposed on “Private end points only” (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
ibmcloud resource service-instance-update <service-name> --service-endpoints <endpoint-type>
:
CIS_COMMANDS

setting 4.3 all review 'Ensure incoming connections are limited to allowed sources (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
ibmcloud cbr zone-create --addresses=192.0.2.2 --name=my_zone

ibmcloud cbr zones

ibmcloud cbr rule-create --enforcement-mode enabled --context-attributes networkZoneId=ac31d7c9911cd0b98bb77490b2254258  --service-name databases-for-postgresql --service-instance 8e4ce809-5edd-47c0-b4cd-8737f030f29d --api-types crn:v1:bluemix:public:context-based-restrictions::::api-type:data-plane --description my_cbr_rule

ibmcloud cbr rules
:
CIS_COMMANDS

setting 6.1.3 all review 'Ensure DDoS protection is Active on IBM Cloud Internet Services (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
ibmcloud cis glb-update <DNS Domain Id> <DNS GLB ID> --json '{
        "name": "tt.advanced-cert-test.batflare.com",
        "fallback_pool": "9f3fa92d0c7c59d96b179450aff0fc8e",
        "default_pools": ["9f3fa92d0c7c59d96b179450aff0fc8e"],
        "proxied": true
}'
Updating GLB '8d9b09da038741ca319fa3ec0262bb19' in domain '681c5cf97f44e5da2f66924f5a4db5b2' for service instance 'WAF Epoch June 12th' ...
OK
ID                            8d9b09da038741ca319fa3ec0262bb19
Name                          tt.advanced-cert-test.batflare.com
Created On                    0001-01-01 00:00:00 +0000 UTC
Modified On                   2025-08-19 18:58:47.038104 +0000 UTC Description
Proxied                       true
TTL                           30
Fallback Pool                 9f3fa92d0c7c59d96b179450aff0fc8e
Default Pools                 9f3fa92d0c7c59d96b179450aff0fc8e
Region Pools
Session Affinity              none
Session Affinity TTL          0
Session Affinity Attributes
    Samesite                  Auto
    Secure                    Auto
    Drain Duration            0
Steering Policy               off
Available Pools               0/1

ibmcloud cis dns-record-update <DOMAIN_ID> <DNS_RECORD_ID> --proxied true Updating DNS Record '98d434c268fd613ac28937176a8b86b5' in domain '681c5cf97f44e5da2f66924f5a4db5b2' for service instance 'WAF Epoch June 12th' ...
OK
ID            98d434c268fd613ac28937176a8b86b5
Created On    2024-12-13 23:37:25.43331 +0000 UTC
Modified On   2024-12-13 23:37:35.834688 +0000 UTC
Name          advanced-cert-test.batflare.com
Type          A
Content       1.2.3.4
Domain ID
Domain Name
Proxied       true
TTL           1
:
CIS_COMMANDS

setting 7.1.2 all review 'Ensure TLS 1.2+ for all inbound traffic at IBM Cloud Kubernetes Service Ingress (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited' <<'CIS_COMMANDS'
set -e
kubectl edit cm ibm-k8s-controller-config -n kube-system

kubectl edit ingress <my_ingress> -n <my_namespace>
:
CIS_COMMANDS

setting 7.1.3 all review 'Ensure IBM Cloud Kubernetes Service worker nodes are updated to the latest version to ensure patching of vulnerabilities (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
ibmcloud ks worker ls --cluster <cluster_name_or_ID>

ibmcloud ks worker replace --cluster <cluster_name_or_ID> --worker <worker_node_ID>

ibmcloud ks worker replace --cluster <cluster_name_or_ID> --worker <worker_node_ID> --update
:
CIS_COMMANDS

setting 7.1.4 all review 'Ensure IBM Cloud Kubernetes Service cluster has image pull secrets enabled (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
ibmcloud ks cluster pull-secret apply --cluster <cluster_name_or_ID>

kubectl get secrets | grep icr-io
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
