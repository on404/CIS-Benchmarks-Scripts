#!/usr/bin/env bash
# CIS Kubernetes STIG Benchmark v1.1.0 - STIG category II
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./cat2_kubernetes_stig_v1.sh                          list the settings, change nothing
#   ./cat2_kubernetes_stig_v1.sh --show                   list them with their commands
#   sudo ./cat2_kubernetes_stig_v1.sh --apply             run every "ready" setting
#   sudo ./cat2_kubernetes_stig_v1.sh --apply --only ID   run one setting, also a "review" one
#
# Other options: --profile server|workstation|master|worker|edge, --skip ID, --force (ignore the system check)
# Read the commands and test on a virtual machine first.

APPLY=0; SHOW=0; FORCE=0; PROFILE=""; ONLY=" "; SKIP=" "
NEED_ROOT=1; WANT_SYSTEM=''; WANT_ID=''; WANT_VERSION=''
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
        echo "This script is for Kubernetes STIG, but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/cat2_kubernetes_stig_v1-$(date +%Y%m%d-%H%M%S).log"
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

TOTAL=31; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 1.18 all review 'CNTR-K8-000400 Kubernetes Worker Nodes must not have sshd service running. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
systemctl stop sshd
:
CIS_COMMANDS

setting 1.20 all review 'CNTR-K8-000420 Kubernetes dashboard must not be enabled. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
kubectl delete deployment kubernetes-dashboard --namespace=kube-system
:
CIS_COMMANDS

setting 1.23 all review 'CNTR-K8-000450 Kubernetes DynamicAuditing must not be enabled. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
service kubelet restart
:
CIS_COMMANDS

setting 1.24 all review 'CNTR-K8-000460 Kubernetes DynamicKubeletConfig must not be enabled. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl daemon-reload && systemctl restart kubelet
:
CIS_COMMANDS

setting 1.27 all review 'CNTR-K8-000700 Kubernetes API Server must generate audit records that identify what type of event has occurred, identify the source of the event, contain the event results, identify any users, and identify any containers associated with the event. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
# Log all requests at the RequestResponse level.
apiVersion: audit.k8s.io/vX (Where X is the latest apiVersion)
kind: Policy
rules:
- level: RequestResponse
:
CIS_COMMANDS

setting 1.28 all review 'CNTR-K8-000850 Kubernetes Kubelet must deny hostname override. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
systemctl status kubelet.

systemctl daemon-reload && systemctl restart kubelet
:
CIS_COMMANDS

setting 1.29 all review 'CNTR-K8-000860 The Kubernetes manifests must be owned by root. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
chown root:root *
:
CIS_COMMANDS

setting 1.30 all review 'CNTR-K8-000880 The Kubernetes KubeletConfiguration file must be owned by root. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
chown root:root kubelet
:
CIS_COMMANDS

setting 1.31 all review 'CNTR-K8-000890 The Kubernetes KubeletConfiguration files must have file permissions set to 644 or more restrictive. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
chmod 644 kubelet
:
CIS_COMMANDS

setting 1.32 all review 'CNTR-K8-000900 The Kubernetes manifest files must have least privileges. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
chmod 644 *
:
CIS_COMMANDS

setting 1.43 all review 'CNTR-K8-001420 Kubernetes Kubelet must have the SSL Certificate Authority set. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl daemon-reload && systemctl restart kubelet
:
CIS_COMMANDS

setting 1.48 all review 'CNTR-K8-001460 Kubernetes Kubelet must enable tlsPrivateKeyFile for client authentication to secure service. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl daemon-reload && systemctl restart kubelet
:
CIS_COMMANDS

setting 1.49 all review 'CNTR-K8-001470 Kubernetes Kubelet must enable tlsCertFile for client authentication to secure service. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl daemon-reload && systemctl restart kubelet
:
CIS_COMMANDS

setting 1.69 all ready 'CNTR-K8-003110 The Kubernetes component manifests must be owned by root. (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/kubernetes/manifests/*
:
CIS_COMMANDS

setting 1.70 all ready 'CNTR-K8-003120 The Kubernetes component etcd must be owned by etcd. (Automated)' '' <<'CIS_COMMANDS'
set -e
chown etcd:etcd /var/lib/etcd/*
:
CIS_COMMANDS

setting 1.71 all review 'CNTR-K8-003130 The Kubernetes conf files must be owned by root. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
chown root:root /etc/kubernetes/admin.conf
chown root:root /etc/kubernetes/scheduler.conf
chown root:root /etc/kubernetes/controller-manager.conf
:
CIS_COMMANDS

setting 1.72 all review 'CNTR-K8-003140 The Kubernetes Kube Proxy kubeconfig must have file permissions set to 644 or more restrictive. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod 644 <location from kubeconfig>.
:
CIS_COMMANDS

setting 1.73 all review 'CNTR-K8-003150 The Kubernetes Kube Proxy kubeconfig must be owned by root. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chown root:root <location from kubeconfig>.
:
CIS_COMMANDS

setting 1.74 all review 'CNTR-K8-003160 The Kubernetes Kubelet certificate authority file must have file permissions set to 644 or more restrictive. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod 644 <path_to_client_ca_file>
:
CIS_COMMANDS

setting 1.75 all review 'CNTR-K8-003170 The Kubernetes Kubelet certificate authority must be owned by root. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chown root:root <path_to_client_ca_file>
:
CIS_COMMANDS

setting 1.76 all ready 'CNTR-K8-003180 The Kubernetes component PKI must be owned by root. (Automated)' '' <<'CIS_COMMANDS'
set -e
chown -R root:root /etc/kubernetes/pki/
:
CIS_COMMANDS

setting 1.77 all ready 'CNTR-K8-003190 The Kubernetes kubelet KubeConfig must have file permissions set to 644 or more restrictive. (Automated)' '' <<'CIS_COMMANDS'
set -e
chmod 644 /etc/kubernetes/kubelet.conf
:
CIS_COMMANDS

setting 1.78 all ready 'CNTR-K8-003200 The Kubernetes kubelet KubeConfig file must be owned by root. (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/kubernetes/kubelet.conf
:
CIS_COMMANDS

setting 1.79 all review 'CNTR-K8-003210 The Kubernetes kubeadm.conf must be owned by root. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chown root:root <kubeadm.conf path>
:
CIS_COMMANDS

setting 1.80 all review 'CNTR-K8-003220 The Kubernetes kubeadm.conf must have file permissions set to 644 or more restrictive. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod 644 <kubeadm.conf path>
:
CIS_COMMANDS

setting 1.81 all ready 'CNTR-K8-003230 The Kubernetes kubelet config must have file permissions set to 644 or more restrictive. (Automated)' '' <<'CIS_COMMANDS'
set -e
chmod 644 /var/lib/kubelet/config.yaml
:
CIS_COMMANDS

setting 1.82 all ready 'CNTR-K8-003240 The Kubernetes kubelet config must be owned by root. (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /var/lib/kubelet/config.yaml
:
CIS_COMMANDS

setting 1.83 all review 'CNTR-K8-003260 The Kubernetes etcd must have file permissions set to 644 or more restrictive. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
chmod -R 644 /var/lib/etcd/*
:
CIS_COMMANDS

setting 1.84 all ready 'CNTR-K8-003270 The Kubernetes admin kubeconfig must have file permissions set to 644 or more restrictive. (Automated)' '' <<'CIS_COMMANDS'
set -e
chmod 644 /etc/kubernetes/admin.conf
chmod 644 /etc/kubernetes/scheduler.conf
chmod 644 /etc/kubernetes/controller-manager.conf
:
CIS_COMMANDS

setting 1.90 all review 'CNTR-K8-003330 The Kubernetes PKI CRT must have file permissions set to 644 or more restrictive. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
find /etc/kubernetes/pki -name "*.crt" | xargs chmod 644
:
CIS_COMMANDS

setting 1.91 all review 'CNTR-K8-003340 The Kubernetes PKI keys must have file permissions set to 600 or more restrictive. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
find /etc/kubernetes/pki -name "*.key" | xargs chmod 600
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
