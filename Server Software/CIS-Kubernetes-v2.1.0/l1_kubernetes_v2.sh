#!/usr/bin/env bash
# CIS Kubernetes Benchmark v2.1.0 - Level 1
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l1_kubernetes_v2.sh                          list the settings, change nothing
#   ./l1_kubernetes_v2.sh --show                   list them with their commands
#   sudo ./l1_kubernetes_v2.sh --apply             run every "ready" setting
#   sudo ./l1_kubernetes_v2.sh --apply --only ID   run one setting, also a "review" one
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
        echo "This script is for Kubernetes, but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/l1_kubernetes_v2-$(date +%Y%m%d-%H%M%S).log"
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

setting 1.1.1 master review 'Ensure that the API server pod specification file permissions are set to 600 or more restrictive (Automated)' 'it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
chmod 600 /etc/kubernetes/manifests/kube-apiserver.yaml
:
CIS_COMMANDS

setting 1.1.2 master review 'Ensure that the API server pod specification file ownership is set to root:root (Automated)' 'it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
chown root:root /etc/kubernetes/manifests/kube-apiserver.yaml
:
CIS_COMMANDS

setting 1.1.3 master review 'Ensure that the controller manager pod specification file permissions are set to 600 or more restrictive (Automated)' 'it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
chmod 600 /etc/kubernetes/manifests/kube-controller-manager.yaml
:
CIS_COMMANDS

setting 1.1.4 master review 'Ensure that the controller manager pod specification file ownership is set to root:root (Automated)' 'it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
chown root:root /etc/kubernetes/manifests/kube-controller-manager.yaml
:
CIS_COMMANDS

setting 1.1.5 master review 'Ensure that the scheduler pod specification file permissions are set to 600 or more restrictive (Automated)' 'it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
chmod 600 /etc/kubernetes/manifests/kube-scheduler.yaml
:
CIS_COMMANDS

setting 1.1.6 master review 'Ensure that the scheduler pod specification file ownership is set to root:root (Automated)' 'it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
chown root:root /etc/kubernetes/manifests/kube-scheduler.yaml
:
CIS_COMMANDS

setting 1.1.7 master review 'Ensure that the etcd pod specification file permissions are set to 600 or more restrictive (Automated)' 'it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
chmod 600 /etc/kubernetes/manifests/etcd.yaml
:
CIS_COMMANDS

setting 1.1.8 master review 'Ensure that the etcd pod specification file ownership is set to root:root (Automated)' 'it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
chown root:root /etc/kubernetes/manifests/etcd.yaml
:
CIS_COMMANDS

setting 1.1.9 master review 'Ensure that the Container Network Interface file permissions are set to 600 or more restrictive (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
chmod 600 <path/to/cni/files>
:
CIS_COMMANDS

setting 1.1.10 master review 'Ensure that the Container Network Interface file ownership is set to root:root (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
chown root:root <path/to/cni/files>
:
CIS_COMMANDS

setting 1.1.11 master review 'Ensure that the etcd data directory permissions are set to 700 or more restrictive (Automated)' 'it also needs file content or a setting that is not a command; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
chmod 700 /var/lib/etcd
:
CIS_COMMANDS

setting 1.1.12 master review 'Ensure that the etcd data directory ownership is set to etcd:etcd (Automated)' 'it also needs file content or a setting that is not a command; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
chown etcd:etcd /var/lib/etcd
:
CIS_COMMANDS

setting 1.1.13 master review 'Ensure that the default administrative credential file permissions are set to 600 (Automated)' 'it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
chmod 600 /etc/kubernetes/admin.conf

chmod 600 /etc/kubernetes/super-admin.conf
:
CIS_COMMANDS

setting 1.1.14 master review 'Ensure that the default administrative credential file ownership is set to root:root (Automated)' 'it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
chown root:root /etc/kubernetes/admin.conf

chown root:root /etc/kubernetes/super-admin.conf
:
CIS_COMMANDS

setting 1.1.15 master review 'Ensure that the scheduler.conf file permissions are set to 600 or more restrictive (Automated)' 'it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
chmod 600 /etc/kubernetes/scheduler.conf
:
CIS_COMMANDS

setting 1.1.16 master review 'Ensure that the scheduler.conf file ownership is set to root:root (Automated)' 'it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
chown root:root /etc/kubernetes/scheduler.conf
:
CIS_COMMANDS

setting 1.1.17 master review 'Ensure that the controller-manager.conf file permissions are set to 600 or more restrictive (Automated)' 'it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
chmod 600 /etc/kubernetes/controller-manager.conf
:
CIS_COMMANDS

setting 1.1.18 master review 'Ensure that the controller-manager.conf file ownership is set to root:root (Automated)' 'it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
chown root:root /etc/kubernetes/controller-manager.conf
:
CIS_COMMANDS

setting 1.1.19 master review 'Ensure that the Kubernetes PKI directory and file ownership is set to root:root (Automated)' 'it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
chown -R root:root /etc/kubernetes/pki/
:
CIS_COMMANDS

setting 1.1.20 master review 'Ensure that the Kubernetes PKI certificate file permissions are set to 644 or more restrictive (Manual)' 'CIS marks it as Manual; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
chmod -R 644 /etc/kubernetes/pki/*.crt
:
CIS_COMMANDS

setting 1.1.21 master review 'Ensure that the Kubernetes PKI key file permissions are set to 600 (Manual)' 'CIS marks it as Manual; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
chmod -R 600 /etc/kubernetes/pki/*.key
:
CIS_COMMANDS

setting 4.1.1 master review 'Ensure that the kubelet service file permissions are set to 600 or more restrictive (Automated)' 'it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
chmod 600 /etc/systemd/system/kubelet.service.d/kubeadm.conf
:
CIS_COMMANDS

setting 4.1.2 worker review 'Ensure that the kubelet service file ownership is set to root:root (Automated)' 'it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
chown root:root /etc/systemd/system/kubelet.service.d/kubeadm.conf
:
CIS_COMMANDS

setting 4.1.3 worker review 'If proxy kubeconfig file exists ensure permissions are set to 600 or more restrictive (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
chmod 600 <proxy kubeconfig file>
:
CIS_COMMANDS

setting 4.1.4 worker review 'If proxy kubeconfig file exists ensure ownership is set to root:root (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
chown root:root <proxy kubeconfig file>
:
CIS_COMMANDS

setting 4.1.5 worker review 'Ensure that the --kubeconfig kubelet.conf file permissions are set to 600 or more restrictive (Automated)' 'it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
chmod 600 /etc/kubernetes/kubelet.conf
:
CIS_COMMANDS

setting 4.1.6 worker review 'Ensure that the --kubeconfig kubelet.conf file ownership is set to root:root (Automated)' 'it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
chown root:root /etc/kubernetes/kubelet.conf
:
CIS_COMMANDS

setting 4.1.7 worker review 'Ensure that the certificate authorities file permissions are set to 644 or more restrictive (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod 644 <filename>
:
CIS_COMMANDS

setting 4.1.8 worker review 'Ensure that the client certificate authorities file ownership is set to root:root (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chown root:root <filename>
:
CIS_COMMANDS

setting 4.1.9 worker ready 'If the kubelet config.yaml configuration file is being used validate permissions set to 600 or more restrictive (Automated)' '' <<'CIS_COMMANDS'
set -e
chmod 600 /var/lib/kubelet/config.yaml
:
CIS_COMMANDS

setting 4.1.10 worker ready 'If the kubelet config.yaml configuration file is being used validate file ownership is set to root:root (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/kubernetes/kubelet.conf
:
CIS_COMMANDS

setting 4.1.11 worker ready 'Ensure that the kubelet drop-in configuration directory and files have restrictive permissions (Automated)' '' <<'CIS_COMMANDS'
set -e
# Set directory permissions
chown root:root /etc/kubernetes/kubelet.conf.d
chmod 755 /etc/kubernetes/kubelet.conf.d
# Set file permissions
chown root:root /etc/kubernetes/kubelet.conf.d/*.conf
chmod 644 /etc/kubernetes/kubelet.conf.d/*.conf
:
CIS_COMMANDS

setting 4.2.1 worker review 'Ensure that the --anonymous-auth argument is set to false (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
systemctl daemon-reload
systemctl restart kubelet.service
:
CIS_COMMANDS

setting 4.2.2 worker review 'Ensure that the --authorization-mode argument is not set to AlwaysAllow (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
systemctl daemon-reload
systemctl restart kubelet.service
:
CIS_COMMANDS

setting 4.2.3 worker review 'Ensure that the --client-ca-file argument is set as appropriate (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
systemctl daemon-reload
systemctl restart kubelet.service
:
CIS_COMMANDS

setting 4.2.4 worker review 'Verify that if defined, readOnlyPort is set to 0 (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
systemctl daemon-reload
systemctl restart kubelet.service
:
CIS_COMMANDS

setting 4.2.5 worker review 'Ensure that the --streaming-connection-idle-timeout argument is not set to 0 (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
systemctl daemon-reload
systemctl restart kubelet.service
:
CIS_COMMANDS

setting 4.2.6 worker review 'Ensure that the --make-iptables-util-chains argument is set to true (Automated)' 'a file has to be edited; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
systemctl daemon-reload
systemctl restart kubelet.service
:
CIS_COMMANDS

setting 4.2.7 worker review 'Ensure that the --hostname-override argument is not set (Manual)' 'CIS marks it as Manual; a file has to be edited; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
systemctl daemon-reload
systemctl restart kubelet.service
:
CIS_COMMANDS

setting 4.2.9 worker review 'Ensure that the --tls-cert-file and --tls-private-key-file arguments are set as appropriate (Manual)' 'CIS marks it as Manual; a file has to be edited; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
systemctl daemon-reload
systemctl restart kubelet.service
:
CIS_COMMANDS

setting 4.2.10 worker review 'Ensure that the --rotate-certificates argument is not set to false (Automated)' 'a file has to be edited; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
systemctl daemon-reload
systemctl restart kubelet.service
:
CIS_COMMANDS

setting 4.2.11 worker review 'Verify that the RotateKubeletServerCertificate argument is set to true (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
systemctl daemon-reload
systemctl restart kubelet.service
:
CIS_COMMANDS

setting 4.2.12 worker review 'Ensure that the Kubelet only makes use of Strong Cryptographic Ciphers (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
systemctl daemon-reload
systemctl restart kubelet.service
:
CIS_COMMANDS

setting 5.1.1 master review 'Ensure that the cluster-admin role is only used where required (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
kubectl delete clusterrolebinding [name]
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
