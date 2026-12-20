#!/usr/bin/env bash
# CIS Amazon Linux 2023 STIG Benchmark v1.0.0 - STIG category II
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./cat2_amazon_linux_2023_stig_v1.sh                          list the settings, change nothing
#   ./cat2_amazon_linux_2023_stig_v1.sh --show                   list them with their commands
#   sudo ./cat2_amazon_linux_2023_stig_v1.sh --apply             run every "ready" setting
#   sudo ./cat2_amazon_linux_2023_stig_v1.sh --apply --only ID   run one setting, also a "review" one
#
# Other options: --profile server|workstation|master|worker|edge, --skip ID, --force (ignore the system check)
# Read the commands and test on a virtual machine first.

APPLY=0; SHOW=0; FORCE=0; PROFILE=""; ONLY=" "; SKIP=" "
NEED_ROOT=1; WANT_SYSTEM='Linux'; WANT_ID='amzn'; WANT_VERSION='2023'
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
        echo "This script is for Amazon Linux 2023 STIG, but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/cat2_amazon_linux_2023_stig_v1-$(date +%Y%m%d-%H%M%S).log"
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

TOTAL=121; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 1.2 all review 'AZLX-23-000110 Amazon Linux 2023 must ensure cryptographic verification of vendor software packages. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo dnf install -y system-release
:
CIS_COMMANDS

setting 1.7 all ready 'AZLX-23-000135 Amazon Linux 2023 systemd-journald service must be enabled. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo systemctl enable --now systemd-journald
:
CIS_COMMANDS

setting 1.8 all review 'AZLX-23-000200 Amazon Linux 2023 must restrict access to the kernel message buffer. (Automated)' 'a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

setting 1.9 all review 'AZLX-23-000205 Amazon Linux 2023 must prevent kernel profiling by nonprivileged users. (Automated)' 'a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

setting 1.10 all review 'AZLX-23-000210 Amazon Linux 2023 must restrict exposed kernel pointer addresses access. (Automated)' 'a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

setting 1.11 all ready 'AZLX-23-000215 Amazon Linux 2023 must disable access to network bpf system call from nonprivileged processes. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

setting 1.12 all ready 'AZLX-23-000220 Amazon Linux 2023 must restrict usage of ptrace to descendant processes. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

setting 1.13 all review 'AZLX-23-000225 Amazon Linux 2023 must implement address space layout randomization (ASLR) to protect its memory from unauthorized code execution. (Automated)' 'a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

setting 1.15 all review 'AZLX-23-000305 Amazon Linux 2023 must not have the sendmail package installed. (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
sudo dnf -y remove sendmail
:
CIS_COMMANDS

setting 1.16 all review 'AZLX-23-000310 Amazon Linux 2023 must not have the nfs-utils package installed. (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
sudo dnf -y remove nfs-utils
:
CIS_COMMANDS

setting 1.17 all review 'AZLX-23-000315 Amazon Linux 2023 must not have the telnet-server package installed. (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
sudo dnf -y remove telnet-server
:
CIS_COMMANDS

setting 1.18 all review 'AZLX-23-000320 Amazon Linux 2023 must not have the gssproxy package installed. (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
sudo dnf -y remove gssproxy
:
CIS_COMMANDS

setting 1.19 all ready 'AZLX-23-001000 Amazon Linux 2023 must have the sudo package installed. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo dnf install -y sudo
:
CIS_COMMANDS

setting 1.22 all review 'AZLX-23-001015 Amazon Linux 2023 must require users to reauthenticate for privilege escalation. (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo sed -i '/\!authenticate/ s/^/# /g' /etc/sudoers /etc/sudoers.d/*
:
CIS_COMMANDS

setting 1.23 all review 'AZLX-23-001020 Amazon Linux 2023 must require users to provide a password for privilege escalation. (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo sed -i '/NOPASSWD/ s/^/# /g' /etc/sudoers /etc/sudoers.d/*
:
CIS_COMMANDS

setting 1.24 all review 'AZLX-23-001025 Amazon Linux 2023 must have the audit package installed. (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
sudo dnf install -y audit
:
CIS_COMMANDS

setting 1.25 all ready 'AZLX-23-001030 Amazon Linux 2023 must produce audit records containing information to establish what type of events occurred. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo systemctl enable auditd.service
sudo systemctl start auditd.service
:
CIS_COMMANDS

setting 1.26 all ready 'AZLX-23-001035 Amazon Linux 2023 audispd-plugins package must be installed. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo dnf install -y audispd-plugins
:
CIS_COMMANDS

setting 1.27 all ready 'AZLX-23-001040 Amazon Linux 2023 must have the rsyslog package installed. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo dnf install -y rsyslog

sudo systemctl enable --now rsyslog
:
CIS_COMMANDS

setting 1.28 all ready 'AZLX-23-001045 Amazon Linux 2023 must monitor remote access methods. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo yum install rsyslog

sudo systemctl restart rsyslog.service
:
CIS_COMMANDS

setting 1.29 all ready 'AZLX-23-001050 Amazon Linux 2023 must have the chrony package installed. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo dnf install -y chrony
:
CIS_COMMANDS

setting 1.30 all ready 'AZLX-23-001055 Amazon Linux 2023 chronyd service must be enabled. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo systemctl enable --now chronyd
:
CIS_COMMANDS

setting 1.31 all ready 'AZLX-23-001060 Amazon Linux 2023 must have the Advanced Intrusion Detection Environment (AIDE) package installed. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo dnf install -y aide

sudo /usr/sbin/aide --init

sudo /usr/sbin/aide --check
:
CIS_COMMANDS

setting 1.32 all ready 'AZLX-23-001065 Amazon Linux 2023 must routinely check the baseline configuration for unauthorized changes and notify the system administrator when anomalies in the operation of any security functions are discovered. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo more /etc/cron.daily/aide
:
CIS_COMMANDS

setting 1.34 all ready 'AZLX-23-001075 Amazon Linux 2023 must have the firewalld package installed. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo dnf install -y firewalld
:
CIS_COMMANDS

setting 1.35 all review 'AZLX-23-001080 Amazon Linux 2023 must have the firewalld servicew active. (Automated)' 'a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
sudo systemctl enable --now firewalld
:
CIS_COMMANDS

setting 1.36 all review 'AZLX-23-001085 Amazon Linux 2023 must be configured to disable nonessential capabilities. (Manual)' 'CIS marks it as Manual; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
sudo firewall-cmd --permanent --add-port=port_number/tcp

sudo firewall-cmd --permanent --add-service=service_name
:
CIS_COMMANDS

setting 1.38 all ready 'AZLX-23-001095 Amazon Linux 2023 must have the s-nail package installed. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo dnf install -y s-nail
:
CIS_COMMANDS

setting 1.39 all ready 'AZLX-23-001105 Amazon Linux 2023 must have the libreswan package installed. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo dnf install -y libreswan
:
CIS_COMMANDS

setting 1.40 all ready 'AZLX-23-001110 Amazon Linux 2023 must have the policycoreutils package installed. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo dnf install -y policycoreutils
:
CIS_COMMANDS

setting 1.41 all ready 'AZLX-23-001115 Amazon Linux 2023 must have the pcsc-lite package installed. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo dnf install -y pcsc-lite
:
CIS_COMMANDS

setting 1.42 all ready 'AZLX-23-001120 Amazon Linux 2023 must have the packages required for encrypting off-loaded audit logs installed. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo dnf install -y rsyslog-openssl
:
CIS_COMMANDS

setting 1.43 all ready 'AZLX-23-001125 Amazon Linux 2023 must have the opensc package installed. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo dnf install -y opensc
:
CIS_COMMANDS

setting 1.44 all ready 'AZLX-23-001130 Amazon Linux 2023 must have the openssl-pkcs11 package installed. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo dnf install -y openssl-pkcs11
:
CIS_COMMANDS

setting 1.47 all ready 'AZLX-23-001195 Amazon Linux 2023 must have the crypto-policies package installed. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo dnf install -y crypto-policies
:
CIS_COMMANDS

setting 1.48 all review 'AZLX-23-001200 Amazon Linux 2023 SSH server must be configured to use systemwide crypto policies. (Automated)' 'it can cut off remote access' <<'CIS_COMMANDS'
set -e
sudo dnf reinstall -y openssh-server
:
CIS_COMMANDS

setting 1.49 all ready 'AZLX-23-001205 Amazon Linux 2023 server must be configured to use only DOD-approved encryption ciphers employing FIPS 140-2/140-3 validated cryptographic hash algorithms to protect the confidentiality of SSH server connections. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo dnf -y reinstall crypto-policies

sudo update-crypto-policies --set FIPS
:
CIS_COMMANDS

setting 1.50 all ready 'AZLX-23-001210 Amazon Linux 2023 SSH server must be configured to use only Message Authentication Codes (MACs) employing FIPS 140-2/140-3 validated cryptographic hash algorithms to protect the confidentiality of SSH server connections. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo dnf -y reinstall crypto-policies

sudo update-crypto-policies --set FIPS
:
CIS_COMMANDS

setting 1.51 all ready 'AZLX-23-001215 Amazon Linux 2023 SSH daemon must not allow Generic Security Service Application Program Interface (GSSAPI) authentication. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.52 all ready 'AZLX-23-001220 Amazon Linux 2023 SSH daemon must not allow Kerberos authentication. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.54 all ready 'AZLX-23-001230 Amazon Linux 2023 SSHD must accept public key authentication. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.55 all review 'AZLX-23-001235 Amazon Linux 2023 SSHD must not allow blank passwords. (Automated)' 'a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.56 all review 'AZLX-23-001240 Amazon Linux 2023 must not permit direct logons to the root account using remote access via SSH. (Automated)' 'a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.57 all ready 'AZLX-23-001245 Amazon Linux 2023 must be configured so that all network connections associated with SSH traffic are terminated after 10 minutes of becoming unresponsive. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.58 all ready 'AZLX-23-001250 Amazon Linux 2023 must be configured so that all network connections associated with SSH traffic terminate after becoming unresponsive. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.62 all review 'AZLX-23-001270 Amazon Linux 2023 must implement a FIPS 140-2/140-3 compliant systemwide cryptographic policy. (Automated)' 'a file has to be edited; it restarts the computer or removes data' <<'CIS_COMMANDS'
set -e
sudo vi /etc/crypto-policies/policies/modules/SCOPES-AND-WILDCARDS.pmod

sudo vi /etc/crypto-policies/policies/modules/OPENSSH-SUBPOLICY.pmod

sudo vi /etc/crypto-policies/policies/modules/REQUIRE.pmod

sudo update-crypto-policies --set FIPS

sudo reboot
:
CIS_COMMANDS

setting 1.65 all ready 'AZLX-23-001285 Amazon Linux 2023 crypto policy must not be overridden. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo dnf -y reinstall crypto-policies

sudo update-crypto-policies --set FIPS
:
CIS_COMMANDS

setting 1.67 all review 'AZLX-23-001295 Amazon Linux 2023 must map the authenticated identity to the user or group account for PKI-based authentication. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sssd.service
:
CIS_COMMANDS

setting 1.68 all review 'AZLX-23-001300 Amazon Linux 2023 must implement certificate status checking for multifactor authentication. (Automated)' 'the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
sudo chown root:root "/etc/sssd/conf.d/certificate_verification.conf"
sudo chmod 600 "/etc/sssd/conf.d/certificate_verification.conf"

sudo systemctl restart sssd.service
:
CIS_COMMANDS

setting 1.71 all review 'AZLX-23-001315 Amazon Linux 2023, for PKI-based authentication, must enforce authorized access to the corresponding private key. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo ssh-keygen -n [passphrase]
:
CIS_COMMANDS

setting 1.88 all ready 'AZLX-23-002085 Amazon Linux 2023 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/sudoers. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.89 all ready 'AZLX-23-002090 Amazon Linux 2023 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/sudoers.d/ directory. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.90 all ready 'AZLX-23-002095 Amazon Linux 2023 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/group. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.91 all ready 'AZLX-23-002100 Amazon Linux 2023 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/gshadow. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.92 all ready 'AZLX-23-002105 Amazon Linux 2023 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/opasswd. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.93 all ready 'AZLX-23-002110 Amazon Linux 2023 must audit uses of the "execve" system call. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.94 all ready 'AZLX-23-002115 Amazon Linux 2023 must audit all uses of the chmod, fchmod, and fchmodat system calls. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.95 all ready 'AZLX-23-002120 Amazon Linux 2023 must audit all uses of the chown, fchown, fchownat, and lchown system calls. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.96 all ready 'AZLX-23-002125 Amazon Linux 2023 must audit all uses of the setxattr, fsetxattr, lsetxattr, removexattr, fremovexattr, and lremovexattr system calls. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.97 all ready 'AZLX-23-002130 Amazon Linux 2023 must audit all uses of the truncate, ftruncate, creat, open, openat, and open_by_handle_at system calls. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.98 all ready 'AZLX-23-002135 Amazon Linux 2023 must audit all uses of the init_module and finit_module system calls. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.99 all ready 'AZLX-23-002140 Amazon Linux 2023 must audit all uses of the create_module system call. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.100 all ready 'AZLX-23-002145 Amazon Linux 2023 must audit all uses of the kmod command. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.101 all ready 'AZLX-23-002150 Amazon Linux 2023 must audit all uses of the rename, unlink, rmdir, renameat, and unlinkat system calls. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.102 all ready 'AZLX-23-002155 Amazon Linux 2023 must audit all uses of the chcon command. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.103 all ready 'AZLX-23-002160 Amazon Linux 2023 must generate audit records for all account creations, modifications, disabling, and termination events that affect /var/log/faillock. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.104 all ready 'AZLX-23-002165 Amazon Linux 2023 must generate audit records for all account creations, modifications, disabling, and termination events that affect /var/log/lastlog. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.105 all ready 'AZLX-23-002175 Amazon Linux 2023 must audit all uses of the init command. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.106 all ready 'AZLX-23-002180 Amazon Linux 2023 must audit all uses of the reboot command. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.107 all ready 'AZLX-23-002185 Amazon Linux 2023 must audit all uses of the shutdown command. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.108 all review 'AZLX-23-002190 Amazon Linux 2023 audit tools must have a mode of "0755" or less permissive. (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chmod 0755 [audit_tool]
:
CIS_COMMANDS

setting 1.109 all review 'AZLX-23-002195 Amazon Linux 2023 audit tools must be owned by root. (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chown root [audit_tool]
:
CIS_COMMANDS

setting 1.110 all review 'AZLX-23-002200 Amazon Linux 2023 audit tools must be group-owned by root. (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chgrp root [audit_tool]
:
CIS_COMMANDS

setting 1.111 all ready 'AZLX-23-002205 Amazon Linux 2023 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/passwd. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo systemctl enable auditd

sudo service auditd restart
:
CIS_COMMANDS

setting 1.112 all ready 'AZLX-23-002210 Amazon Linux 2023 must audit all successful/unsuccessful uses of the chage command. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.115 all review 'AZLX-23-002225 Amazon Linux 2023 audit logs must be group-owned by root or by a restricted logging group to prevent unauthorized read access. (Automated)' 'it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
sudo grep -P '^[ ]*log_group[ ]+=.*$' /etc/audit/auditd.conf

sudo chgrp ${GROUP} /var/log/audit
:
CIS_COMMANDS

setting 1.116 all ready 'AZLX-23-002230 Amazon Linux 2023 audit log directory must be owned by root to prevent unauthorized read access. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chown root /var/log/audit
:
CIS_COMMANDS

setting 1.117 all review 'AZLX-23-002235 Amazon Linux 2023 audit logs file must have mode "0600" or less permissive to prevent unauthorized access to the audit log. (Automated)' 'it has a placeholder to fill in; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
sudo chmod 0600 /var/log/audit/[audit_log_file]

sudo grep -iw log_group /etc/audit/auditd.conf

sudo chmod 0640 $log_file
sudo chmod 0440 $log_file.*

sudo chmod 0600 $log_file
sudo chmod 0400 $log_file.*
:
CIS_COMMANDS

setting 1.118 all review 'AZLX-23-002240 Amazon Linux 2023 must allow only the information system security manager (ISSM) (or individuals or roles appointed by the ISSM) to select which auditable events are to be audited. (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chmod 0640 /etc/audit/rules.d/audit.rules
sudo chmod 0640 /etc/audit/rules.d/[customrulesfile].rules
sudo chmod 0640 /etc/audit/auditd.conf
:
CIS_COMMANDS

setting 1.119 all ready 'AZLX-23-002245 Amazon Linux 2023 must audit all uses of the sudo command. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.120 all ready 'AZLX-23-002250 Amazon Linux 2023 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/passwd. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.121 all ready 'AZLX-23-002255 Amazon Linux 2023 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/shadow. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.123 all review 'AZLX-23-002265 Amazon Linux 2023 audit logs must be group-owned by root or by a restricted logging group to prevent unauthorized read access. (Automated)' 'it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
sudo grep -P '^[ ]*log_group[ ]+=.*$' /etc/audit/auditd.conf

sudo chgrp ${GROUP} /var/log/audit
:
CIS_COMMANDS

setting 1.124 all ready 'AZLX-23-002270 Amazon Linux 2023 must ensure the audit log directory be owned by root to prevent unauthorized read access. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chown root /var/log/audit
:
CIS_COMMANDS

setting 1.125 all review 'AZLX-23-002275 Amazon Linux 2023 audit logs file must have mode "0600" or less permissive to prevent unauthorized access to the audit log. (Automated)' 'it has a placeholder to fill in; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
sudo chmod 0600 /var/log/audit/[audit_log_file]

sudo grep -m 1 -q ^log_group /etc/audit/auditd.conf

sudo chmod 0640 $log_file
sudo chmod 0440 $log_file.*

sudo chmod 0600 $log_file
sudo chmod 0400 $log_file.*
:
CIS_COMMANDS

setting 1.126 all review 'AZLX-23-002280 Amazon Linux 2023 library directories must be group-owned by root or a system account. (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chgrp root [DIRECTORY]
:
CIS_COMMANDS

setting 1.127 all review 'AZLX-23-002285 Amazon Linux 2023 library directories must have mode "755" or less permissive. (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chmod 755 [DIRECTORY]
:
CIS_COMMANDS

setting 1.128 all ready 'AZLX-23-002290 Amazon Linux 2023 library files must have mode "755" or less permissive. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo find /lib /lib64 /usr/lib /usr/lib64 -type f -name '*.so*' -perm /022 -exec chmod go-w {} +
:
CIS_COMMANDS

setting 1.129 all ready 'AZLX-23-002295 Amazon Linux 2023 library files must be owned by root. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo find /lib /lib64 /usr/lib /usr/lib64 -type f -name '*.so*' ! -user root -exec chown root {} +
:
CIS_COMMANDS

setting 1.130 all ready 'AZLX-23-002300 Amazon Linux 2023 library files must be group-owned by root or a system account. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo find /lib /lib64 /usr/lib /usr/lib64 -type f -name '*.so*' ! -group root -exec chown :root {} +
:
CIS_COMMANDS

setting 1.131 all review 'AZLX-23-002305 Amazon Linux 2023 library directories must be owned by root. (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chown root [DIRECTORY]
:
CIS_COMMANDS

setting 1.132 all ready 'AZLX-23-002315 Amazon Linux 2023 must ensure the /var/log directory have mode "0755" or less permissive. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chmod 0755 /var/log
:
CIS_COMMANDS

setting 1.133 all ready 'AZLX-23-002320 Amazon Linux 2023 must ensure the /var/log directory be owned by root. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chown root /var/log
:
CIS_COMMANDS

setting 1.134 all ready 'AZLX-23-002325 Amazon Linux 2023 must ensure the /var/log directory be group-owned by root. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chgrp root /var/log
:
CIS_COMMANDS

setting 1.135 all ready 'AZLX-23-002330 Amazon Linux 2023 must ensure the /var/log/messages file have mode "0640" or less permissive. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chmod 0640 /var/log/messages
:
CIS_COMMANDS

setting 1.136 all ready 'AZLX-23-002335 Amazon Linux 2023 must ensure the /var/log/messages file be group-owned by root. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chgrp root /var/log/messages
:
CIS_COMMANDS

setting 1.137 all ready 'AZLX-23-002340 Amazon Linux 2023 must ensure the /var/log/messages file be owned by root. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo chown root /var/log/messages
:
CIS_COMMANDS

setting 1.138 all review 'AZLX-23-002345 Amazon Linux 2023 system commands must be owned by root. (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chown root [FILE]
:
CIS_COMMANDS

setting 1.139 all review 'AZLX-23-002350 Amazon Linux 2023 system commands must be group-owned by root or a system account. (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
sudo chgrp root [FILE]
:
CIS_COMMANDS

setting 1.153 all review 'AZLX-23-002415 Amazon Linux 2023 must automatically remove or disable temporary user accounts after 72 hours. (Manual)' 'CIS marks it as Manual; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo chage -E $(date -d +3days +%Y-%m-%d) system_account_name
:
CIS_COMMANDS

setting 1.154 all ready 'AZLX-23-002420 Amazon Linux 2023 must automatically lock an account when three unsuccessful logon attempts occur. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo systemctl restart sssd.service
:
CIS_COMMANDS

setting 1.155 all review 'AZLX-23-002425 Amazon Linux 2023 must be able to enforce a 60-day maximum password lifetime restriction. (Automated)' 'it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo chage -M 60 [user]
:
CIS_COMMANDS

setting 1.156 all ready 'AZLX-23-002430 Amazon Linux 2023 must disable account identifiers (individuals, groups, roles, and devices) after 35 days of inactivity. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo useradd -D -f 35
:
CIS_COMMANDS

setting 1.157 all review 'AZLX-23-002435 Amazon Linux 2023 must automatically expire temporary accounts within 72 hours. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo chage -E $(date -d +3days +%Y-%m-%d) <temporary_account_name>
:
CIS_COMMANDS

setting 1.158 all review 'AZLX-23-002440 Amazon Linux 2023 must restrict the use of the "su" command. (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
"#auth required pam_wheel.so use_uid"
sudo sed '/^[[:space:]]*#[[:space:]]*auth[[:space:]]\+required[[:space:]]\+pam_wheel\.so[[:space:]]\+use_uid$/s/^[[:space:]]*#//' -i /etc/pam.d/su
:
CIS_COMMANDS

setting 1.162 all review 'AZLX-23-002460 Amazon Linux 2023 must automatically lock the root account until the root account is released by an administrator when three unsuccessful logon attempts occur during a 15-minute time period. (Automated)' 'a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo authselect enable-feature with-faillock
:
CIS_COMMANDS

setting 1.163 all review 'AZLX-23-002465 Amazon Linux 2023 must automatically lock an account until the locked account is released by an administrator when three unsuccessful logon attempts in 15 minutes occur. (Automated)' 'a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo authselect select sssd [--force]

sudo authselect enable-feature with-faillock
:
CIS_COMMANDS

setting 1.164 all review 'AZLX-23-002470 Amazon Linux 2023 must maintain an account lock until the locked account is released by an administrator. (Automated)' 'a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
authselect enable-feature with-faillock
:
CIS_COMMANDS

setting 1.171 all ready 'AZLX-23-002500 Amazon Linux 2023 must ensure a sticky bit be set on all public directories. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo find / -type d -perm -0002 ! -perm -1000 -exec chmod +t {} +
:
CIS_COMMANDS

setting 1.172 all ready 'AZLX-23-002505 Amazon Linux 2023 must ensure all world-writable directories be owned by root, sys, bin, or an application user. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo find / -xdev -type d -perm -0002 ! -user root ! -uid +999 -exec chown root:root {} +
:
CIS_COMMANDS

setting 1.173 all ready 'AZLX-23-002510 Amazon Linux 2023 must terminate idle user sessions. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo systemctl restart systemd-logind
:
CIS_COMMANDS

setting 1.174 all review 'AZLX-23-002515 Amazon Linux 2023 must enable auditing of processes that start prior to the audit daemon. (Automated)' 'a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo grubby --update-kernel=ALL --args="audit=1"
:
CIS_COMMANDS

setting 1.175 all review 'AZLX-23-002520 Amazon Linux 2023 must allocate an audit_backlog_limit of sufficient size to capture processes that start prior to the audit daemon. (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo grubby --update-kernel=ALL --args=audit_backlog_limit=8192
:
CIS_COMMANDS

setting 1.176 all review 'AZLX-23-002535 Amazon Linux 2023 must enable discretionary access control on hardlinks. (Automated)' 'a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

setting 1.177 all review 'AZLX-23-002540 Amazon Linux 2023 must enable kernel parameters to enforce discretionary access control on symlinks. (Automated)' 'a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

setting 1.178 all ready 'AZLX-23-002555 Amazon Linux 2023 debug-shell systemd service must be disabled. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo systemctl disable --now debug-shell.service
sudo systemctl mask --now debug-shell.service
:
CIS_COMMANDS

setting 1.181 all ready 'AZLX-23-002570 Amazon Linux 2023 must routinely check the baseline configuration for unauthorized changes and notify the system administrator when anomalies in the operation of any security functions are discovered. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo more /etc/cron.daily/aide
:
CIS_COMMANDS

setting 1.182 all review 'AZLX-23-002575 Amazon Linux 2023 must prevent the loading of a new kernel for later execution. (Automated)' 'a file has to be edited' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

setting 1.186 all ready 'AZLX-23-002595 Amazon Linux 2023 must ensure the pcscd service is active. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo systemctl enable --now pcscd
:
CIS_COMMANDS

setting 1.187 all ready 'AZLX-23-002600 Amazon Linux 2023 file system automount function must be disabled unless required. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo systemctl mask --now autofs.service
:
CIS_COMMANDS

setting 1.192 all ready 'AZLX-23-005000 Amazon Linux 2023 audit system must protect logon user identifiers (UIDs) from unauthorized change. (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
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
