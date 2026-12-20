#!/usr/bin/env bash
# CIS Cloud Linux AlmaLinux OS 9 STIG Benchmark v1.0.0 - STIG category I
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./cat1_cloud_linux_almalinux_os_9_stig_v1.sh                          list the settings, change nothing
#   ./cat1_cloud_linux_almalinux_os_9_stig_v1.sh --show                   list them with their commands
#   sudo ./cat1_cloud_linux_almalinux_os_9_stig_v1.sh --apply             run every "ready" setting
#   sudo ./cat1_cloud_linux_almalinux_os_9_stig_v1.sh --apply --only ID   run one setting, also a "review" one
#
# Other options: --profile server|workstation|master|worker|edge, --skip ID, --force (ignore the system check)
# Read the commands and test on a virtual machine first.

APPLY=0; SHOW=0; FORCE=0; PROFILE=""; ONLY=" "; SKIP=" "
NEED_ROOT=1; WANT_SYSTEM='Linux'; WANT_ID='almalinux'; WANT_VERSION='9'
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
        echo "This script is for Cloud Linux AlmaLinux OS 9 STIG, but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/cat1_cloud_linux_almalinux_os_9_stig_v1-$(date +%Y%m%d-%H%M%S).log"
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

setting 1.12 all review 'ALMA-09-002990 AlmaLinux OS 9 SSH client must be configured to use only encryption ciphers employing FIPS 140-3-validated cryptographic hash algorithms to protect the confidentiality of SSH client connections.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo dnf -y reinstall crypto-policies

sudo update-crypto-policies --set FIPS
:
CIS_COMMANDS

setting 1.13 all review 'ALMA-09-003100 AlmaLinux OS 9 must implement DOD-approved encryption ciphers to protect the confidentiality of SSH connections.' 'the benchmark does not say that it can be automated; it can cut off remote access' <<'CIS_COMMANDS'
set -e
sudo dnf reinstall openssh-server
:
CIS_COMMANDS

setting 1.14 all review 'ALMA-09-003210 AlmaLinux OS 9 SSH client must be configured to use only Message Authentication Codes (MACs) employing FIPS 140-3-validated cryptographic hash algorithms.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo dnf -y reinstall crypto-policies

sudo update-crypto-policies --set FIPS
:
CIS_COMMANDS

setting 1.15 all review 'ALMA-09-003320 The AlmaLinux 9 SSH server must be configured to use only DOD-approved encryption ciphers employing FIPS 140-3-validated cryptographic hash algorithms to protect the confidentiality of SSH server connections.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo dnf -y reinstall crypto-policies

sudo update-crypto-policies --set FIPS
:
CIS_COMMANDS

setting 1.17 all review 'ALMA-09-003540 The AlmaLinux OS 9 SSH server must be configured to use only Message Authentication Codes (MACs) employing FIPS 140-3-validated cryptographic hash algorithms to protect the confidentiality of SSH server connections.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo dnf -y reinstall crypto-policies

sudo update-crypto-policies --set FIPS
:
CIS_COMMANDS

setting 1.20 all review 'ALMA-09-004320 AlmaLinux OS 9 must use the TuxCare FIPS packages and not the default encryption packages.' 'the benchmark does not say that it can be automated; it comes with an example to adapt; it removes software, so check that nothing needs it; it restarts the computer or removes data' <<'CIS_COMMANDS'
set -e
dnf -y upgrade
reboot

dnf remove kernel-5.14.0-284.11.1.el9_2.x86_64 kernel-5.14.0-284.30.1.el9_2.x86_64
dnf autoremove
:
CIS_COMMANDS

setting 1.21 all review 'ALMA-09-004310 AlmaLinux OS 9 must use the TuxCare ESU repository.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in; it restarts the computer or removes data; FIPS mode can stop software and remote connections from working' <<'CIS_COMMANDS'
set -e
dnf -y install https://repo.tuxcare.com/tuxcare/tuxcare-release-latest-9.2.noarch.rpm
tuxctl --license-key ESU-XXXXXXXXXXXXXXXXXXX
dnf -y upgrade
fips-mode-setup --enable
reboot
:
CIS_COMMANDS

setting 1.23 all review 'ALMA-09-004420 AlmaLinux OS 9 must enable FIPS mode.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in; it restarts the computer or removes data; FIPS mode can stop software and remote connections from working' <<'CIS_COMMANDS'
set -e
dnf install -y https://repo.tuxcare.com/tuxcare/tuxcare-release-latest-9.2.noarch.rpm
tuxctl --license-key ESU-XXXXXXXXXXXXXXXXXXX
dnf -y upgrade
fips-mode-setup --enable
reboot
:
CIS_COMMANDS

setting 1.36 all review 'ALMA-09-006620 The systemd Ctrl-Alt-Delete burst key sequence in AlmaLinux OS 9 must be disabled.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
systemctl daemon-reexec
:
CIS_COMMANDS

setting 1.39 all review 'ALMA-09-006730 The Ctrl-Alt-Delete key sequence must be disabled on AlmaLinux OS 9.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
systemctl disable --now ctrl-alt-del.target
systemctl mask --now ctrl-alt-del.target
:
CIS_COMMANDS

setting 1.61 all review 'ALMA-09-009700 AlmaLinux OS 9 must ensure cryptographic verification of vendor software packages.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
curl https://repo.almalinux.org/almalinux/RPM-GPG-KEY-AlmaLinux-9 -o /etc/pki/rpm-gpg/RPM-GPG-KEY-AlmaLinux-9
curl https://repo.tuxcare.com/tuxcare/RPM-GPG-KEY-TuxCare -o /etc/pki/rpm-gpg/RPM-GPG-KEY-TuxCare
rpm --import https://repo.almalinux.org/almalinux/RPM-GPG-KEY-AlmaLinux-9
rpm --import https://repo.tuxcare.com/tuxcare/RPM-GPG-KEY-TuxCare
:
CIS_COMMANDS

setting 1.64 all review 'ALMA-09-010030 AlmaLinux OS 9 must have GPG signature verification enabled for all software repositories.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sed -i 's/gpgcheck\s*=.*/gpgcheck=1/g' /etc/yum.repos.d/*
:
CIS_COMMANDS

setting 1.296 all review 'ALMA-09-037750 AlmaLinux OS 9 must not have any File Transfer Protocol (FTP) packages installed.' 'the benchmark does not say that it can be automated; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
dnf remove vsftpd ftp
:
CIS_COMMANDS

setting 1.297 all review 'ALMA-09-037860 AlmaLinux OS 9 must not have any telnet packages installed.' 'the benchmark does not say that it can be automated; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
dnf remove telnet-server telnet
:
CIS_COMMANDS

setting 1.306 all review 'ALMA-09-039290 AlmaLinux 9 cryptographic policy must not be overridden.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo dnf -y reinstall crypto-policies

sudo update-crypto-policies --set FIPS
:
CIS_COMMANDS

setting 1.309 all review 'ALMA-09-039840 AlmaLinux OS 9 must have the crypto-policies package installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dnf install crypto-policies
:
CIS_COMMANDS

setting 1.310 all review 'ALMA-09-040060 AlmaLinux OS 9 must implement a FIPS 140-3-compliant systemwide cryptographic policy.' 'the benchmark does not say that it can be automated; it restarts the computer or removes data' <<'CIS_COMMANDS'
set -e
sudo update-crypto-policies --set FIPS:STIG

sudo reboot
:
CIS_COMMANDS

setting 1.312 all review 'ALMA-09-040390 AlmaLinux OS 9 must enable the Pluggable Authentication Module (PAM) interface for SSHD.' 'the benchmark does not say that it can be automated; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
cat << EOF | tee /etc/ssh/sshd_config.d/pam.conf

systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.328 all review 'ALMA-09-042700 All AlmaLinux OS 9 networked systems must have the OpenSSH client installed.' 'the benchmark does not say that it can be automated; it can cut off remote access' <<'CIS_COMMANDS'
set -e
dnf install openssh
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
