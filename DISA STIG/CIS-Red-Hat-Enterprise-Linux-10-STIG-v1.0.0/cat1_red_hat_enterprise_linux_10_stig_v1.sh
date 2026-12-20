#!/usr/bin/env bash
# CIS Red Hat Enterprise Linux 10 STIG Benchmark v1.0.0 - STIG category I
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./cat1_red_hat_enterprise_linux_10_stig_v1.sh                          list the settings, change nothing
#   ./cat1_red_hat_enterprise_linux_10_stig_v1.sh --show                   list them with their commands
#   sudo ./cat1_red_hat_enterprise_linux_10_stig_v1.sh --apply             run every "ready" setting
#   sudo ./cat1_red_hat_enterprise_linux_10_stig_v1.sh --apply --only ID   run one setting, also a "review" one
#
# Other options: --profile server|workstation|master|worker|edge, --skip ID, --force (ignore the system check)
# Read the commands and test on a virtual machine first.

APPLY=0; SHOW=0; FORCE=0; PROFILE=""; ONLY=" "; SKIP=" "
NEED_ROOT=1; WANT_SYSTEM='Linux'; WANT_ID='rhel'; WANT_VERSION='10'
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
        echo "This script is for Red Hat Enterprise Linux 10 STIG, but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/cat1_red_hat_enterprise_linux_10_stig_v1-$(date +%Y%m%d-%H%M%S).log"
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

TOTAL=19; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 1.13 all review 'RHEL-10-001050 RHEL 10 must have GNU Privacy Guard (GPG) signature verification enabled for all software repositories.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo sed -i 's/gpgcheck\s*=.*/gpgcheck=1/g' /etc/yum.repos.d/*
:
CIS_COMMANDS

setting 1.16 all review 'RHEL-10-200020 RHEL 10 must not have the "telnet-server" package installed.' 'the benchmark does not say that it can be automated; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
sudo dnf -y remove telnet-server
:
CIS_COMMANDS

setting 1.21 all review 'RHEL-10-200070 RHEL 10 must not have the "tftp" package installed.' 'the benchmark does not say that it can be automated; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
sudo dnf -y remove tftp
:
CIS_COMMANDS

setting 1.23 all review 'RHEL-10-200090 RHEL 10 must not have a File Transfer Protocol (FTP) server package installed.' 'the benchmark does not say that it can be automated; it comes with an example to adapt; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
sudo dnf -y remove vsftpd
:
CIS_COMMANDS

setting 1.78 all review 'RHEL-10-300000 RHEL 10 must have the "crypto-policies" package installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo dnf -y install crypto-policies
:
CIS_COMMANDS

setting 1.79 all review 'RHEL-10-300010 RHEL 10 must implement a FIPS 140-3-compliant systemwide cryptographic policy.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo update-crypto-policies --set FIPS
:
CIS_COMMANDS

setting 1.80 all review 'RHEL-10-300030 RHEL 10 must be configured so that Secure Shell (SSH) clients use only DOD-approved encryption ciphers employing FIPS 140-3-validated cryptographic hash algorithms to protect the confidentiality of SSH client connections.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo dnf -y reinstall crypto-policies

sudo update-crypto-policies --set FIPS
:
CIS_COMMANDS

setting 1.81 all review 'RHEL-10-300040 RHEL 10 must be configured so that Secure Shell (SSH) servers use only DOD-approved encryption ciphers employing FIPS 140-3-validated cryptographic hash algorithms to protect the confidentiality of SSH server connections.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo dnf -y reinstall crypto-policies

sudo update-crypto-policies --set FIPS
:
CIS_COMMANDS

setting 1.82 all review 'RHEL-10-300050 RHEL 10 must be configured so that Secure Shell (SSH) clients use only DOD-approved Message Authentication Codes (MACs) employing FIPS 140-3-validated cryptographic hash algorithms to protect the confidentiality of SSH client connections.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo dnf -y reinstall crypto-policies

sudo update-crypto-policies --set FIPS
:
CIS_COMMANDS

setting 1.83 all review 'RHEL-10-300060 RHEL 10 must be configured so that Secure Shell (SSH) servers use only DOD-approved Message Authentication Codes (MACs) employing FIPS 140-3-validated cryptographic hash algorithms to protect the confidentiality of SSH server connections.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo dnf -y reinstall crypto-policies

sudo update-crypto-policies --set FIPS
:
CIS_COMMANDS

setting 1.86 all review 'RHEL-10-300090 RHEL 10 cryptographic policy must not be overridden.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo dnf -y reinstall crypto-policies

sudo update-crypto-policies --set FIPS
:
CIS_COMMANDS

setting 1.280 all review 'RHEL-10-600560 RHEL 10 must require users to provide a password for privilege escalation.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo find /etc/sudoers /etc/sudoers.d -type f -exec sed -i '/NOPASSWD/ s/^/# /g' {} \;
:
CIS_COMMANDS

setting 1.285 all review 'RHEL-10-600640 RHEL 10 must enable the Pluggable Authentication Module (PAM) interface for SSHD.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.336 all review 'RHEL-10-700640 RHEL 10 must not allow users to override Secure Shell (SSH) environment variables.' 'the benchmark does not say that it can be automated; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.337 all review 'RHEL-10-700650 RHEL 10 must force a frequent session key renegotiation for Secure Shell (SSH) connections to the server.' 'the benchmark does not say that it can be automated; a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.344 all review 'RHEL-10-700720 RHEL 10 must not allow unattended or automatic login via the graphical user interface.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo vi /etc/gdm/custom.conf
:
CIS_COMMANDS

setting 1.366 all review 'RHEL-10-700950 RHEL 10 must disable the systemd Ctrl-Alt-Delete burst key sequence.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo vi /etc/systemd/system.conf

sudo systemctl daemon-reload
:
CIS_COMMANDS

setting 1.367 all review 'RHEL-10-700960 RHEL 10 must disable the x86 Ctrl-Alt-Delete key sequence.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo systemctl disable --now ctrl-alt-del.target
sudo systemctl mask --now ctrl-alt-del.target
:
CIS_COMMANDS

setting 1.376 all review 'RHEL-10-701050 RHEL 10 must prevent the loading of a new kernel for later execution.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo vi /etc/sysctl.d/99-kernel_kexec_load_disabled.conf

sudo sysctl --system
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
