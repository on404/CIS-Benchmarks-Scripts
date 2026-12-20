#!/usr/bin/env bash
# CIS Amazon Elastic Kubernetes Service (EKS) Benchmark v2.1.0 - Level 1
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l1_amazon_elastic_kubernetes_service_eks_v2.sh                          list the settings, change nothing
#   ./l1_amazon_elastic_kubernetes_service_eks_v2.sh --show                   list them with their commands
#   ./l1_amazon_elastic_kubernetes_service_eks_v2.sh --apply             run every "ready" setting
#   ./l1_amazon_elastic_kubernetes_service_eks_v2.sh --apply --only ID   run one setting, also a "review" one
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
        echo "This script is for Amazon Elastic Kubernetes Service (EKS), but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/l1_amazon_elastic_kubernetes_service_eks_v2-$(date +%Y%m%d-%H%M%S).log"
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

TOTAL=20; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 2.1.1 all review 'Enable EKS control plane logging (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
aws eks update-cluster-config \
  --name $CLUSTER_NAME \
  --region $REGION_CODE \
  --logging '{"clusterLogging":[{"types":["api","audit","authenticator","controllerManager","scheduler"],"enabled":true}]}'
:
CIS_COMMANDS

setting 3.1.1 all review 'Ensure that the kubeconfig file permissions are set to 644 or more restrictive (Automated)' 'it has a placeholder to fill in; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
chmod 644 <kubeconfig file>
:
CIS_COMMANDS

setting 3.1.2 all review 'Ensure that the kubeconfig file ownership is set to root:root (Automated)' 'it has a placeholder to fill in; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
chown root:root <proxy kubeconfig file>
:
CIS_COMMANDS

setting 3.1.3 all ready 'Ensure that the kubelet configuration file has permissions set to 644 or more restrictive (Automated)' '' <<'CIS_COMMANDS'
set -e
chmod 644 /etc/kubernetes/kubelet/config.json
:
CIS_COMMANDS

setting 3.1.4 all ready 'Ensure that the kubelet configuration file ownership is set to root:root (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/kubernetes/kubelet/config.json
:
CIS_COMMANDS

setting 4.1.1 all review 'Ensure that the cluster-admin role is only used where required (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; the next step depends on what the command shows; it removes or turns off something in your account' <<'CIS_COMMANDS'
set -e
kubectl delete clusterrolebinding [name]
:
CIS_COMMANDS

setting 4.1.5 all review 'Ensure that default service accounts are not actively used. (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
kubectl patch serviceaccount default -n <namespace> -p '{"automountServiceAccountToken": false}'
:
CIS_COMMANDS

setting 4.2.1 all review 'Minimize the admission of privileged containers (Automated)' 'a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
kubectl label ns NAMESPACE pod-security.kubernetes.io/enforce=restricted --overwrite

kubectl label ns NAMESPACE pod-security.kubernetes.io/warn=restricted --overwrite kubectl label ns NAMESPACE pod-security.kubernetes.io/audit=restricted --overwrite
:
CIS_COMMANDS

setting 4.2.2 all review 'Minimize the admission of containers wishing to share the host process ID namespace (Automated)' 'a command was rejoined from several lines; part of it is file content or output, not a command; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
kubectl label ns NAMESPACE pod-security.kubernetes.io/enforce=restricted --overwrite

kubectl label ns NAMESPACE pod-security.kubernetes.io/warn=restricted --overwrite kubectl label ns NAMESPACE pod-security.kubernetes.io/audit=restricted --overwrite

kubectl get pods -A -o json | jq -r '
  .items[]
  | select(.spec.hostPID == true)
  | "\(.metadata.namespace)/\(.metadata.name)\thostPID=true"
'
:
CIS_COMMANDS

setting 4.2.3 all review 'Minimize the admission of containers wishing to share the host IPC namespace (Automated)' 'a command was rejoined from several lines; part of it is file content or output, not a command; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
kubectl label ns NAMESPACE pod-security.kubernetes.io/enforce=restricted --overwrite

kubectl label ns NAMESPACE pod-security.kubernetes.io/warn=restricted --overwrite kubectl label ns NAMESPACE pod-security.kubernetes.io/audit=restricted --overwrite

kubectl get pods -A -o json | jq -r '
  .items[]
  | select(.spec.hostIPC == true)
  | "\(.metadata.namespace)/\(.metadata.name)\thostIPC=true"
'
:
CIS_COMMANDS

setting 4.2.4 all review 'Minimize the admission of containers wishing to share the host network namespace (Automated)' 'a command was rejoined from several lines; part of it is file content or output, not a command; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
kubectl label ns NAMESPACE pod-security.kubernetes.io/enforce=restricted --overwrite

kubectl label ns NAMESPACE pod-security.kubernetes.io/warn=restricted --overwrite kubectl label ns NAMESPACE pod-security.kubernetes.io/audit=restricted --overwrite

kubectl get pods -A -o json | jq -r '
  .items[]
  | select(.spec.hostNetwork == true)
  | "\(.metadata.namespace)/\(.metadata.name)\thostNetwork=true"
'
:
CIS_COMMANDS

setting 4.2.5 all review 'Minimize the admission of containers with allowPrivilegeEscalation (Automated)' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
kubectl label ns NAMESPACE pod-security.kubernetes.io/enforce=restricted --overwrite

kubectl label ns NAMESPACE pod-security.kubernetes.io/warn=restricted --overwrite kubectl label ns NAMESPACE pod-security.kubernetes.io/audit=restricted --overwrite
:
CIS_COMMANDS

setting 4.3.1 all review 'Ensure VPC CNI network policy support is enabled (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in; it has alternatives or conditions; a file has to be edited; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
aws eks update-addon \
  --cluster-name $CLUSTER_NAME \
  --addon-name vpc-cni \
  --resolve-conflicts PRESERVE \
  --configuration-values '{"enableNetworkPolicy":"true"}'
:
CIS_COMMANDS

setting 5.1.1 all review 'Ensure Image Vulnerability Scanning using Amazon ECR image scanning or a third party provider (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
aws ecr put-registry-scanning-configuration \
  --scan-type ENHANCED \
  --region $REGION_CODE

aws ecr put-registry-scanning-configuration \
  --scan-type ENHANCED \
  --rules '[{"repositoryFilters":[{"filter":"prod","filterType":"WILDCARD"}],"scanFrequency":"CONTINUOUS_SCAN"}]' \
  --region $REGION_CODE
:
CIS_COMMANDS

setting 5.1.2 all review 'Ensure least privilege access is enforced for Amazon ECR repositories used by EKS workloads (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
aws iam attach-role-policy \
  --role-name $ROLE_NAME \
  --policy-arn arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryPullOnly

aws ecr set-repository-policy \
  --repository-name $REPO_NAME \
  --policy-text file://repo-policy.json \
  --region $REGION_CODE
:
CIS_COMMANDS

setting 5.1.3 all review 'Restrict ECR access for EKS runtime identities to pull only permissions (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; the next step depends on what the command shows; it removes or turns off something in your account; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
aws iam detach-role-policy \
  --role-name $ROLE_NAME \
  --policy-arn arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryReadOnly

aws iam attach-role-policy \
  --role-name $ROLE_NAME \
  --policy-arn arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryPullOnly
:
CIS_COMMANDS

setting 5.3.1 all review 'Use customer managed KMS keys for EKS envelope encryption of Kubernetes secrets (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it has a placeholder to fill in; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
aws eks associate-encryption-config \
  --cluster-name "$CLUSTER_NAME" \
  --region "$REGION_CODE" \
  --encryption-config "[{\"resources\":[\"secrets\"],\"provider\":{\"keyArn\":\"${KEY_ARN}\"}}]"
:
CIS_COMMANDS

setting 5.4.1 all review 'Restrict EKS control plane endpoint access with private access and public CIDR allowlists (Automated)' 'a command was rejoined from several lines; it has a placeholder to fill in; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
aws eks update-cluster-config \
  --name $CLUSTER_NAME \
  --region $REGION_CODE \
  --resources-vpc-config endpointPrivateAccess=true, endpointPublicAccess=true, publicAccessCidrs="203.0.113.5/32"
:
CIS_COMMANDS

setting 5.4.2 all review 'Enable private only EKS control plane access and disable the public endpoint (Automated)' 'it has a placeholder to fill in; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
aws eks update-cluster-config \
  --name $CLUSTER_NAME \
  --region $REGION_CODE \
  --resources-vpc-config endpointPrivateAccess=true,endpointPublicAccess=false
:
CIS_COMMANDS

setting 5.5.1 all review 'Use EKS access entries to manage IAM principal access to Kubernetes (Automated)' 'it has a placeholder to fill in; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
aws eks update-cluster-config \
  --name $CLUSTER_NAME \
  --region $REGION_CODE \
  --access-config authenticationMode=API_AND_CONFIG_MAP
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
