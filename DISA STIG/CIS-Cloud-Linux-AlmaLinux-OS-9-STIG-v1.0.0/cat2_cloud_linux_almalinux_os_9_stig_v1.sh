#!/usr/bin/env bash
# CIS Cloud Linux AlmaLinux OS 9 STIG Benchmark v1.0.0 - STIG category II
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./cat2_cloud_linux_almalinux_os_9_stig_v1.sh                          list the settings, change nothing
#   ./cat2_cloud_linux_almalinux_os_9_stig_v1.sh --show                   list them with their commands
#   sudo ./cat2_cloud_linux_almalinux_os_9_stig_v1.sh --apply             run every "ready" setting
#   sudo ./cat2_cloud_linux_almalinux_os_9_stig_v1.sh --apply --only ID   run one setting, also a "review" one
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
    LOG="$PWD/cat2_cloud_linux_almalinux_os_9_stig_v1-$(date +%Y%m%d-%H%M%S).log"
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

TOTAL=282; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 1.2 all review 'ALMA-09-001120 AlmaLinux OS 9 must automatically lock graphical user sessions after 15 minutes of inactivity.' 'the benchmark does not say that it can be automated; part of it is file content or output, not a command; a command was rejoined from several lines; a file has to be edited' <<'CIS_COMMANDS'
set -e
touch /etc/dconf/db/local.d/00-screensaver

[org/gnome/desktop/session]
# Set the lock time out to 600 seconds before the session is considered idle idle-delay=uint32 600

dconf update
:
CIS_COMMANDS

setting 1.3 all review 'ALMA-09-001230 AlmaLinux OS 9 must conceal, via the session lock, information previously visible on the display with a publicly viewable image.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dconf update
:
CIS_COMMANDS

setting 1.4 all review 'ALMA-09-001340 AlmaLinux OS 9 must prevent a user from overriding the session idle-delay setting for the graphical user interface.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
touch /etc/dconf/db/local.d/locks/session

dconf update
:
CIS_COMMANDS

setting 1.5 all review 'ALMA-09-001450 AlmaLinux OS 9 must initiate a session lock for graphical user interfaces when the screensaver is activated.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
touch /etc/dconf/db/local.d/00-screensaver

dconf update
:
CIS_COMMANDS

setting 1.6 all review 'ALMA-09-001560 AlmaLinux OS 9 must prevent a user from overriding the session lock-delay setting for the graphical user interface.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
touch /etc/dconf/db/local.d/locks/session

dconf update
:
CIS_COMMANDS

setting 1.8 all review 'ALMA-09-002000 AlmaLinux OS 9 must be able to directly initiate a session lock for all connection types using smart card when the smart card is removed.' 'the benchmark does not say that it can be automated; it has alternatives or conditions; it comes with an example to adapt; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
authselect select sssd with-smartcard with-smartcard-lock-on-removal

dconf update
:
CIS_COMMANDS

setting 1.9 all review 'ALMA-09-002110 AlmaLinux OS 9 must prevent a user from overriding the disabling of the graphical user smart card removal action.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dconf update
:
CIS_COMMANDS

setting 1.10 all review 'ALMA-09-002770 AlmaLinux OS 9 must log SSH connection attempts and failures to the server.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
echo "LogLevel VERBOSE" > /etc/ssh/sshd_config.d/40-loglevel.conf
:
CIS_COMMANDS

setting 1.16 all review 'ALMA-09-003430 AlmaLinux OS 9 must implement DOD-approved systemwide cryptographic policies to protect the confidentiality of SSH server connections.' 'the benchmark does not say that it can be automated; it can cut off remote access' <<'CIS_COMMANDS'
set -e
sudo dnf reinstall openssh-server
:
CIS_COMMANDS

setting 1.18 all review 'ALMA-09-003650 AlmaLinux OS 9 must force a frequent session key renegotiation for SSH connections to the server.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
echo "RekeyLimit 1G 1h" > /etc/ssh/sshd_config.d/40-rekeylimit.conf
:
CIS_COMMANDS

setting 1.24 all review 'ALMA-09-004750 AlmaLinux OS 9 must automatically expire temporary accounts within 72 hours.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
chage -E $(date -d +3days +%Y-%m-%d) <account_name>
:
CIS_COMMANDS

setting 1.25 all review 'ALMA-09-004970 AlmaLinux OS 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/sudoers.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.26 all review 'ALMA-09-005080 AlmaLinux OS 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/group.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.27 all review 'ALMA-09-005190 AlmaLinux OS 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/gshadow.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.28 all review 'ALMA-09-005300 AlmaLinux OS 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/security/opasswd.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.29 all review 'ALMA-09-005410 AlmaLinux OS 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/passwd.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.30 all review 'ALMA-09-005960 AlmaLinux OS 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /etc/shadow.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.31 all review 'ALMA-09-006070 AlmaLinux OS 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect the files within /etc/sudoers.d/' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.33 all review 'ALMA-09-006290 AlmaLinux OS 9 must require a boot loader password.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
grub2-setpassword
:
CIS_COMMANDS

setting 1.34 all review 'ALMA-09-006400 AlmaLinux OS 9 must require a unique superuser'\''s name upon booting into single-user and maintenance modes.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sed -ri 's/root/superman/' /etc/grub.d/01_users
grub2-mkconfig -o /boot/grub2/grub.cfg
:
CIS_COMMANDS

setting 1.37 all review 'ALMA-09-006950 The AlmaLinux OS 9 debug-shell systemd service must be disabled.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
systemctl mask --now debug-shell.service
:
CIS_COMMANDS

setting 1.38 all review 'ALMA-09-007060 AlmaLinux OS 9 must enable kernel parameters to enforce discretionary access control on hardlinks.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
echo "fs.protected_hardlinks = 1" > /etc/sysctl.d/60-hardlinks.conf

sysctl –system
:
CIS_COMMANDS

setting 1.40 all review 'ALMA-09-006840 AlmaLinux OS 9 must have the sudo package installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dnf install sudo
:
CIS_COMMANDS

setting 1.41 all review 'ALMA-09-006845 AlmaLinux OS 9 must have the postfix package installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo dnf install postfix
:
CIS_COMMANDS

setting 1.42 all review 'ALMA-09-007170 AlmaLinux OS 9 must enable kernel parameters to enforce discretionary access control (DAC) on symlinks.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
echo "fs.protected_symlinks = 1" > /etc/sysctl.d/60-symlinks.conf

sysctl --system
:
CIS_COMMANDS

setting 1.43 all review 'ALMA-09-007280 AlmaLinux OS 9 must audit uses of the "execve" system call.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.44 all review 'ALMA-09-007500 AlmaLinux OS 9 must automatically lock an account when three unsuccessful logon attempts occur.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
authselect enable-feature with-faillock
:
CIS_COMMANDS

setting 1.45 all review 'ALMA-09-007610 AlmaLinux OS 9 must automatically lock the root account until the root account is released by an administrator when three unsuccessful logon attempts occur during a 15-minute time period.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
authselect enable-feature with-faillock
:
CIS_COMMANDS

setting 1.46 all review 'ALMA-09-007720 AlmaLinux OS 9 must automatically lock an account when three unsuccessful logon attempts occur during a 15-minute time period.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
authselect enable-feature with-faillock
:
CIS_COMMANDS

setting 1.50 all review 'ALMA-09-008160 AlmaLinux OS 9 must maintain an account lock until the locked account is manually released by an administrator; and not automatically after a set time.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
authselect enable-feature with-faillock
:
CIS_COMMANDS

setting 1.52 all review 'ALMA-09-008380 AlmaLinux OS 9 must configure the appropriate SELinux context on the nondefault faillock tally directory.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
mkdir /var/log/faillock

semanage fcontext -a -t faillog_t "/var/log/faillock(/.*)?"

restorecon -RFv /var/log/faillock
:
CIS_COMMANDS

setting 1.53 all review 'ALMA-09-008490 AlmaLinux OS 9 must prevent users from disabling the Standard Mandatory DOD Notice and Consent Banner for graphical user interfaces.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
echo "banner-message-enable" | tee /etc/dconf/db/local.d/locks/00-banner > /dev/null
dconf update
:
CIS_COMMANDS

setting 1.54 all review 'ALMA-09-008600 AlmaLinux OS 9 must display the Standard Mandatory DOD Notice and Consent Banner before granting local or remote access to the system via a graphical user logon.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
touch /etc/dconf/db/local.d/01-banner-message

dconf update
:
CIS_COMMANDS

setting 1.55 all review 'ALMA-09-008710 AlmaLinux OS 9 must display the Standard Mandatory DOD Notice and Consent Banner before granting local or remote access to the system via a command line user logon.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
cat << EOF | tee /etc/issue
:
CIS_COMMANDS

setting 1.57 all review 'ALMA-09-009260 AlmaLinux OS 9 must have the s-nail package installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dnf install s-nail
:
CIS_COMMANDS

setting 1.58 all review 'ALMA-09-009370 AlmaLinux OS 9 SSH daemon must not allow Generic Security Service Application Program Interface (GSSAPI) authentication.' 'the benchmark does not say that it can be automated; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.59 all review 'ALMA-09-009480 AlmaLinux OS 9 SSH daemon must not allow Kerberos authentication.' 'the benchmark does not say that it can be automated; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.65 all review 'ALMA-09-010140 AlmaLinux OS 9 must prevent the loading of a new kernel for later execution.' 'the benchmark does not say that it can be automated; a file has to be edited' <<'CIS_COMMANDS'
set -e
sysctl –system
:
CIS_COMMANDS

setting 1.66 all review 'ALMA-09-010250 AlmaLinux OS 9 system commands must be group-owned by root or a system account.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chgrp root [FILE]
:
CIS_COMMANDS

setting 1.67 all review 'ALMA-09-010360 AlmaLinux OS 9 system commands must be owned by root.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chown root [FILE]
:
CIS_COMMANDS

setting 1.68 all review 'ALMA-09-010470 AlmaLinux OS 9 system commands must have mode 755 or less permissive.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod 755 [FILE]
:
CIS_COMMANDS

setting 1.69 all review 'ALMA-09-010580 AlmaLinux OS 9 library directories must be group-owned by root or a system account.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chgrp root [DIRECTORY]
:
CIS_COMMANDS

setting 1.70 all review 'ALMA-09-010690 AlmaLinux OS 9 library directories must be owned by root.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chown root [DIRECTORY]
:
CIS_COMMANDS

setting 1.71 all review 'ALMA-09-010800 AlmaLinux OS 9 library directories must have mode 755 or less permissive.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod 755 [DIRECTORY]
:
CIS_COMMANDS

setting 1.72 all review 'ALMA-09-010910 AlmaLinux OS 9 library files must be group-owned by root or a system account.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo find /lib /lib64 /usr/lib /usr/lib64 -type f -name '*.so*' ! -group root -exec chown :root {} +
:
CIS_COMMANDS

setting 1.73 all review 'ALMA-09-011020 AlmaLinux OS 9 library files must be owned by root.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo find /lib /lib64 /usr/lib /usr/lib64 -type f -name '*.so*' ! -user root -exec chown root {} +
:
CIS_COMMANDS

setting 1.74 all review 'ALMA-09-011130 AlmaLinux OS 9 library files must have mode 755 or less permissive.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo find /lib /lib64 /usr/lib /usr/lib64 -type f -name '*.so*' -perm /022 -exec chmod go-w {} +
:
CIS_COMMANDS

setting 1.76 all review 'ALMA-09-011350 AlmaLinux OS 9 must disable acquiring, saving, and processing core dumps.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
systemctl mask --now systemd-coredump.socket

systemctl daemon-reload
:
CIS_COMMANDS

setting 1.79 all review 'ALMA-09-011680 AlmaLinux OS 9 must disable the kernel.core_pattern.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sysctl –system
:
CIS_COMMANDS

setting 1.80 all review 'ALMA-09-011790 AlmaLinux OS 9 cron configuration files directory must be group-owned by root.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chgrp root [cron config file]
:
CIS_COMMANDS

setting 1.81 all review 'ALMA-09-011900 AlmaLinux OS 9 cron configuration files directory must be owned by root.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chown root [cron config file]
:
CIS_COMMANDS

setting 1.83 all review 'ALMA-09-012120 AlmaLinux OS 9 /etc/crontab file must have mode 0600.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chmod 0600 /etc/crontab
:
CIS_COMMANDS

setting 1.84 all review 'ALMA-09-012230 AlmaLinux OS 9 must disable the ability of a user to accidentally press Ctrl-Alt-Del and cause a system to shut down or reboot.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dconf update
:
CIS_COMMANDS

setting 1.85 all review 'ALMA-09-012340 AlmaLinux OS 9 must prevent a user from overriding the Ctrl-Alt-Del sequence settings for the graphical user interface.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
touch /etc/dconf/db/local.d/locks/session

dconf update
:
CIS_COMMANDS

setting 1.86 all review 'ALMA-09-012450 All AlmaLinux OS 9 local files and directories must have a valid group owner.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chgrp <group> <file>
:
CIS_COMMANDS

setting 1.87 all review 'ALMA-09-012560 All AlmaLinux OS 9 local files and directories must have a valid owner.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chown <user> <file>
:
CIS_COMMANDS

setting 1.88 all review 'ALMA-09-012670 AlmaLinux OS 9 /etc/group- file must be group owned by root.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chgrp root /etc/group-
:
CIS_COMMANDS

setting 1.89 all review 'ALMA-09-012780 AlmaLinux OS 9 /etc/group- file must be owned by root.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chown root /etc/group-
:
CIS_COMMANDS

setting 1.90 all review 'ALMA-09-012890 AlmaLinux OS 9 /etc/group- file must have mode 0644 or less permissive to prevent unauthorized access.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chmod 0644 /etc/group-
:
CIS_COMMANDS

setting 1.91 all review 'ALMA-09-013000 AlmaLinux OS 9 /etc/group file must be group owned by root.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chgrp root /etc/group
:
CIS_COMMANDS

setting 1.92 all review 'ALMA-09-013110 AlmaLinux OS 9 /etc/group file must be owned by root.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chown root /etc/group
:
CIS_COMMANDS

setting 1.93 all review 'ALMA-09-013220 AlmaLinux OS 9 /etc/group file must have mode 0644 or less permissive to prevent unauthorized access.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chmod 0644 /etc/group
:
CIS_COMMANDS

setting 1.94 all review 'ALMA-09-013330 The /boot/grub2/grub.cfg file must be group-owned by root.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
chgrp root /boot/grub2/grub.cfg
:
CIS_COMMANDS

setting 1.95 all review 'ALMA-09-013440 The /boot/grub2/grub.cfg file must be owned by root.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chown root /boot/grub2/grub.cfg
:
CIS_COMMANDS

setting 1.96 all review 'ALMA-09-013550 AlmaLinux OS 9 must disable the ability of systemd to spawn an interactive boot process.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
grubby --update-kernel=ALL --remove-args="systemd.confirm_spawn"
:
CIS_COMMANDS

setting 1.97 all review 'ALMA-09-013660 AlmaLinux OS 9 /etc/gshadow- file must be group-owned by root.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chgrp root /etc/gshadow-
:
CIS_COMMANDS

setting 1.98 all review 'ALMA-09-013770 AlmaLinux OS 9 /etc/gshadow- file must be owned by root.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chown root /etc/gshadow-
:
CIS_COMMANDS

setting 1.99 all review 'ALMA-09-013880 AlmaLinux OS 9 /etc/gshadow- file must have mode 0000 or less permissive to prevent unauthorized access.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chmod 0000 /etc/gshadow-
:
CIS_COMMANDS

setting 1.100 all review 'ALMA-09-013990 AlmaLinux OS 9 /etc/gshadow file must be group-owned by root.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chgrp root /etc/gshadow
:
CIS_COMMANDS

setting 1.101 all review 'ALMA-09-014100 AlmaLinux OS 9 /etc/gshadow file must be owned by root.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chown root /etc/gshadow
:
CIS_COMMANDS

setting 1.102 all review 'ALMA-09-014210 AlmaLinux OS 9 /etc/gshadow file must have mode 0000 or less permissive to prevent unauthorized access.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chmod 0000 /etc/gshadow
:
CIS_COMMANDS

setting 1.103 all review 'ALMA-09-014320 The graphical display manager must not be the default target on AlmaLinux OS 9 unless approved.' 'the benchmark does not say that it can be automated; it turns off the graphical desktop' <<'CIS_COMMANDS'
set -e
systemctl set-default multi-user.target
:
CIS_COMMANDS

setting 1.104 all review 'ALMA-09-014430 AlmaLinux OS 9 must disable the user list at logon for graphical user interfaces.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
touch /etc/dconf/db/local.d/02-login-screen

dconf update
:
CIS_COMMANDS

setting 1.106 all review 'ALMA-09-014650 All AlmaLinux OS 9 local interactive user home directories defined in the /etc/passwd file must exist.' 'the benchmark does not say that it can be automated; it uses an example user name' <<'CIS_COMMANDS'
set -e
mkdir /home/testdupe
chown testdupe /home/testdupe
chgrp testdupe /home/testdupe
chmod 0700 /home/testdupe
:
CIS_COMMANDS

setting 1.107 all review 'ALMA-09-014760 All AlmaLinux OS 9 local interactive user home directories must be group-owned by the home directory owner'\''s primary group.' 'the benchmark does not say that it can be automated; it uses an example user name' <<'CIS_COMMANDS'
set -e
chgrp test /home/test
:
CIS_COMMANDS

setting 1.112 all review 'ALMA-09-015310 All AlmaLinux OS 9 local interactive user home directories must have mode 0750 or less permissive.' 'the benchmark does not say that it can be automated; it uses an example user name; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
chmod 0750 /home/test
:
CIS_COMMANDS

setting 1.116 all review 'ALMA-09-015860 AlmaLinux OS 9 must not have accounts configured with blank or null passwords.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
passwd [username]

passwd -l [username]
:
CIS_COMMANDS

setting 1.117 all review 'ALMA-09-015970 AlmaLinux OS 9 /etc/passwd- file must be group-owned by root.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
chgrp root /etc/passwd-
:
CIS_COMMANDS

setting 1.118 all review 'ALMA-09-016080 AlmaLinux OS 9 /etc/passwd- file must be owned by root.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chown root /etc/passwd-
:
CIS_COMMANDS

setting 1.119 all review 'ALMA-09-016190 AlmaLinux OS 9 /etc/passwd- file must have mode 0644 or less permissive to prevent unauthorized access.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chmod 0644 /etc/passwd-
:
CIS_COMMANDS

setting 1.120 all review 'ALMA-09-016300 AlmaLinux OS 9 /etc/passwd file must be group-owned by root.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
chgrp root /etc/passwd
:
CIS_COMMANDS

setting 1.121 all review 'ALMA-09-016410 AlmaLinux OS 9 /etc/passwd file must be owned by root.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chown root /etc/passwd
:
CIS_COMMANDS

setting 1.122 all review 'ALMA-09-016520 AlmaLinux OS 9 /etc/passwd file must have mode 0644 or less permissive to prevent unauthorized access.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chmod 0644 /etc/passwd
:
CIS_COMMANDS

setting 1.123 all review 'ALMA-09-016630 AlmaLinux OS 9 /etc/shadow- file must be group-owned by root.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chgrp root /etc/shadow-
:
CIS_COMMANDS

setting 1.124 all review 'ALMA-09-016740 AlmaLinux OS 9 /etc/shadow- file must be owned by root.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chown root /etc/shadow-
:
CIS_COMMANDS

setting 1.125 all review 'ALMA-09-016850 AlmaLinux OS 9 /etc/shadow- file must have mode 0000 or less permissive to prevent unauthorized access.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chmod 0000 /etc/shadow-
:
CIS_COMMANDS

setting 1.126 all review 'ALMA-09-016960 AlmaLinux OS 9 /etc/shadow file must be group-owned by root.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chgrp root /etc/shadow
:
CIS_COMMANDS

setting 1.127 all review 'ALMA-09-017070 AlmaLinux OS 9 /etc/shadow file must be owned by root.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chown root /etc/shadow
:
CIS_COMMANDS

setting 1.128 all review 'ALMA-09-017180 AlmaLinux OS 9 /etc/shadow file must have mode 0000 to prevent unauthorized access.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chmod 0000 /etc/shadow
:
CIS_COMMANDS

setting 1.135 all review 'ALMA-09-017950 AlmaLinux OS 9 must not have unauthorized accounts.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in; it restarts the computer or removes data' <<'CIS_COMMANDS'
set -e
userdel  -rf <unauthorized_user>
:
CIS_COMMANDS

setting 1.140 all review 'ALMA-09-018500 AlmaLinux OS 9 must not accept router advertisements on all IPv6 interfaces.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sysctl –system
:
CIS_COMMANDS

setting 1.141 all review 'ALMA-09-018610 AlmaLinux OS 9 must ignore Internet Control Message Protocol (ICMP) redirect messages.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sysctl –system
:
CIS_COMMANDS

setting 1.142 all review 'ALMA-09-018720 The firewalld service on AlmaLinux OS 9 must be active.' 'the benchmark does not say that it can be automated; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
systemctl enable --now firewalld
:
CIS_COMMANDS

setting 1.143 all review 'ALMA-09-018830 AlmaLinux OS 9 firewall must employ a deny-all, allow-by-exception policy for allowing connections to other systems.' 'the benchmark does not say that it can be automated; it comes with an example to adapt; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
firewall-cmd --permanent --add-service=ssh --zone=drop

firewall-cmd --set-default-zone=drop

firewall-cmd --permanent --zone=drop --change-interface=enp1s0

firewall-cmd --reload

firewall-cmd --get-active-zones

firewall-cmd --permanent --info-zone=drop | grep target

firewall-cmd --permanent --new-zone=stig
firewall-cmd --reload
firewall-cmd --permanent --change-interface=enp1s0 --zone=stig
firewall-cmd --permanent --add-service=ssh --zone=stig
firewall-cmd --permanent --set-target=DROP --zone=stig
firewall-cmd --set-default-zone=stig
:
CIS_COMMANDS

setting 1.144 all review 'ALMA-09-018940 AlmaLinux OS 9 must limit the number of bogus Internet Control Message Protocol (ICMP) response errors logs.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sysctl --system
:
CIS_COMMANDS

setting 1.145 all review 'ALMA-09-019050 AlmaLinux OS 9 must not respond to Internet Control Message Protocol (ICMP) echoes sent to a broadcast address.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sysctl –system
:
CIS_COMMANDS

setting 1.146 all review 'ALMA-09-019160 AlmaLinux OS 9 must not enable IP packet forwarding unless the system is a router.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sysctl –system
:
CIS_COMMANDS

setting 1.148 all review 'ALMA-09-019380 AlmaLinux OS 9 must log packets with impossible addresses.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sysctl --system
:
CIS_COMMANDS

setting 1.149 all review 'ALMA-09-019490 AlmaLinux OS 9 must be configured to prevent unrestricted mail relaying.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
postconf -e 'smtpd_client_restrictions = permit_mynetworks,reject'
:
CIS_COMMANDS

setting 1.150 all review 'ALMA-09-019600 AlmaLinux OS 9 must have the nss-tools package installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dnf install nss-tools
:
CIS_COMMANDS

setting 1.151 all review 'ALMA-09-019710 AlmaLinux OS 9 network interfaces must not be in promiscuous mode.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
ip link set dev <devicename> multicast off promisc off
:
CIS_COMMANDS

setting 1.152 all review 'ALMA-09-019820 AlmaLinux OS 9 must use reverse path filtering on all IP interfaces.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sysctl --system
:
CIS_COMMANDS

setting 1.153 all review 'ALMA-09-019930 AlmaLinux OS 9 must not send Internet Control Message Protocol (ICMP) redirects.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sysctl –system
:
CIS_COMMANDS

setting 1.154 all review 'ALMA-09-020040 There must be no .shosts files on AlmaLinux OS 9.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
rm /[path]/[to]/[file]/.shosts
:
CIS_COMMANDS

setting 1.155 all review 'ALMA-09-020150 There must be no shosts.equiv files on AlmaLinux OS 9.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
rm /[path]/[to]/[file]/shosts.equiv
:
CIS_COMMANDS

setting 1.156 all review 'ALMA-09-020260 Alma Linux OS 9 must not accept IPv4 source-routed packets by default.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sysctl --system
:
CIS_COMMANDS

setting 1.157 all review 'ALMA-09-020370 AlmaLinux OS 9 SSH daemon must not allow compression or must only allow compression after successful authentication.' 'the benchmark does not say that it can be automated; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
echo 'Compression no' > /etc/ssh/sshd_config.d/40-compression.conf

systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.158 all review 'ALMA-09-020480 The AlmaLinux OS 9 SSH server configuration file must be group-owned by root.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
chgrp root /etc/ssh/sshd_config /etc/ssh/sshd_config.d/*.conf
:
CIS_COMMANDS

setting 1.159 all review 'ALMA-09-020590 The AlmaLinux OS 9 SSH server configuration file must be owned by root.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chown root /etc/ssh/sshd_config /etc/ssh/sshd_config.d/*.conf
:
CIS_COMMANDS

setting 1.160 all review 'ALMA-09-020700 AlmaLinux OS 9 SSH server configuration files must have mode 0600 or less permissive.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chmod 0600 /etc/ssh/sshd_config /etc/ssh/sshd_config.d/*.conf
:
CIS_COMMANDS

setting 1.161 all review 'ALMA-09-020810 AlmaLinux OS 9 must not allow a noncertificate trusted host SSH logon to the system.' 'the benchmark does not say that it can be automated; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
echo 'HostbasedAuthentication no' > /etc/ssh/sshd_config.d/40-hostbasedauthentication.conf

systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.162 all review 'ALMA-09-020920 AlmaLinux OS 9 SSH private host key files must have mode 0640 or less permissive.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chmod 0640 /etc/ssh/ssh_host*key

systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.163 all review 'ALMA-09-021030 AlmaLinux OS 9 SSH public host key files must have mode 0644 or less permissive.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chmod 0644 /etc/ssh/*key.pub

systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.164 all review 'ALMA-09-021140 AlmaLinux OS 9 SSH daemon must not allow known hosts authentication.' 'the benchmark does not say that it can be automated; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
echo 'IgnoreUserKnownHosts yes' > /etc/ssh/sshd_config.d/40-knownhosts.conf

systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.165 all review 'ALMA-09-021250 AlmaLinux OS 9 SSH daemon must display the date and time of the last successful account logon upon an SSH logon.' 'the benchmark does not say that it can be automated; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
echo 'PrintLastLog yes' > /etc/ssh/sshd_config.d/40-lastlog.conf

systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.166 all review 'ALMA-09-021360 AlmaLinux OS 9 SSH daemon must not allow rhosts authentication.' 'the benchmark does not say that it can be automated; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
echo 'IgnoreRhosts yes' > /etc/ssh/sshd_config.d/40-rhosts.conf

systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.167 all review 'ALMA-09-021470 AlmaLinux OS 9 SSH daemon must disable remote X connections for interactive users.' 'the benchmark does not say that it can be automated; it has alternatives or conditions; it stops this computer from passing on network traffic, which Docker and virtual machines need; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
echo 'X11forwarding no' > /etc/ssh/sshd_config.d/40-x11forwarding.conf

systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.168 all review 'ALMA-09-021580 AlmaLinux OS 9 SSH daemon must prevent remote hosts from connecting to the proxy display.' 'the benchmark does not say that it can be automated; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
echo 'X11UseLocalhost yes' > /etc/ssh/sshd_config.d/40-x11local.conf

systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.169 all review 'ALMA-09-021690 If the Trivial File Transfer Protocol (TFTP) server is required, the TFTP daemon must be configured to operate in secure mode.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
systemctl edit tftp.service
:
CIS_COMMANDS

setting 1.170 all review 'ALMA-09-021800 AlmaLinux OS 9 must enable hardening for the Berkeley Packet Filter (BPF) just-in-time (JIT) compiler.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sysctl –system
:
CIS_COMMANDS

setting 1.171 all review 'ALMA-09-021910 AlmaLinux OS 9 effective dconf policy must match the policy keyfiles.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dconf update
:
CIS_COMMANDS

setting 1.172 all review 'ALMA-09-022020 AlmaLinux OS 9 must be configured so that all system device files are correctly labeled to prevent unauthorized modification.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
restorecon -v <device_path>

dnf reinstall <package_name>
:
CIS_COMMANDS

setting 1.173 all review 'ALMA-09-022130 All AlmaLinux OS 9 local initialization files must have mode 0740 or less permissive.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in; it uses an example user name' <<'CIS_COMMANDS'
set -e
chmod 0740 /home/testuser/.<INIT_FILE>
:
CIS_COMMANDS

setting 1.174 all review 'ALMA-09-022240 AlmaLinux OS 9 must have the gnutls-utils package installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dnf install gnutls-utils
:
CIS_COMMANDS

setting 1.175 all review 'ALMA-09-022350 The kdump service on AlmaLinux OS 9 must be disabled.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
systemctl mask --now kdump
:
CIS_COMMANDS

setting 1.176 all review 'ALMA-09-022460 AlmaLinux OS 9 must disable the ability of a user to restart the system from the login screen.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dconf update
:
CIS_COMMANDS

setting 1.177 all review 'ALMA-09-022570 AlmaLinux OS 9 must prevent a user from overriding the disable-restart-buttons setting for the graphical user interface.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
touch /etc/dconf/db/local.d/locks/session

dconf update
:
CIS_COMMANDS

setting 1.181 all review 'ALMA-09-023010 AlmaLinux OS 9 must disable the use of user namespaces.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo sysctl --system
:
CIS_COMMANDS

setting 1.185 all review 'ALMA-09-023560 AlmaLinux OS 9 must configure a DNS processing mode set be Network Manager.' 'the benchmark does not say that it can be automated; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl reload NetworkManager
:
CIS_COMMANDS

setting 1.186 all review 'ALMA-09-023670 AlmaLinux OS 9 systems using Domain Name Servers (DNS) resolution must have at least two name servers configured.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
nmcli connection modify [connection name] ipv4.dns [name server 1]
nmcli connection modify [connection name] ipv4.dns [name server 2]
:
CIS_COMMANDS

setting 1.189 all review 'ALMA-09-024000 AlmaLinux OS 9 must be configured so that the cryptographic hashes of system files match vendor values.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
rpm -Va --noconfig | awk '$1 ~ /..5/ && $2 != "c"'

dnf whatprovides /usr/bin/tar

dnf reinstall tar
rpm -Va --noconfig | awk '$1 ~ /..5/ && $2 != "c"'
:
CIS_COMMANDS

setting 1.190 all review 'ALMA-09-024110 AlmaLinux OS 9 must clear the page allocator to prevent use-after-free attacks.' 'the benchmark does not say that it can be automated; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
grubby --update-kernel=ALL --args="page_poison=1"
:
CIS_COMMANDS

setting 1.191 all review 'ALMA-09-024330 AlmaLinux OS 9 security patches and updates must be installed and up to date.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dnf upgrade
:
CIS_COMMANDS

setting 1.192 all review 'ALMA-09-024440 AlmaLinux OS 9 policycoreutils-python-utils package must be installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dnf install policycoreutils-python-utils
:
CIS_COMMANDS

setting 1.193 all review 'ALMA-09-024550 AlmaLinux OS 9 must enable the hardware random number generator entropy gatherer service.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dnf install rng-tools

systemctl enable --now rngd
:
CIS_COMMANDS

setting 1.194 all review 'ALMA-09-024660 AlmaLinux OS 9 must have the rng-tools package installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dnf install rng-tools
:
CIS_COMMANDS

setting 1.195 all review 'ALMA-09-024770 The SSH daemon must perform strict mode checking of home directory configuration files.' 'the benchmark does not say that it can be automated; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
echo "StrictModes yes" > /etc/ssh/sshd_config.d/strictmodes.conf

systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.196 all review 'ALMA-09-024990 AlmaLinux OS 9 system accounts must not have an interactive login shell.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
usermod --shell /sbin/nologin <user>
:
CIS_COMMANDS

setting 1.201 all review 'ALMA-09-025650 AlmaLinux OS 9 must disable virtual system calls.' 'the benchmark does not say that it can be automated; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
grubby --update-kernel=ALL --args="vsyscall=none"
:
CIS_COMMANDS

setting 1.202 all review 'ALMA-09-025760 AlmaLinux OS 9 must use cron logging.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
systemctl restart rsyslog.service
:
CIS_COMMANDS

setting 1.203 all review 'ALMA-09-025870 AlmaLinux OS 9 must be configured so that the rsyslog daemon does not accept log messages from other servers unless the server is being used for log aggregation.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo systemctl restart rsyslog.service
:
CIS_COMMANDS

setting 1.225 all review 'ALMA-09-028290 AlmaLinux OS 9 fapolicy module must be enabled.' 'the benchmark does not say that it can be automated; it blocks programs that are not on its list' <<'CIS_COMMANDS'
set -e
systemctl enable --now fapolicyd
:
CIS_COMMANDS

setting 1.226 all review 'ALMA-09-028400 AlmaLinux OS 9 fapolicy module must be installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dnf install fapolicyd
:
CIS_COMMANDS

setting 1.229 all review 'ALMA-09-028730 AlmaLinux OS 9 must not have the iprutils package installed.' 'the benchmark does not say that it can be automated; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
dnf remove iprutils
:
CIS_COMMANDS

setting 1.230 all review 'ALMA-09-028840 AlmaLinux OS 9 must not have the quagga package installed.' 'the benchmark does not say that it can be automated; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
dnf remove quagga
:
CIS_COMMANDS

setting 1.231 all review 'ALMA-09-028950 AlmaLinux OS 9 must not have the sendmail package installed.' 'the benchmark does not say that it can be automated; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
dnf remove sendmail
:
CIS_COMMANDS

setting 1.232 all review 'ALMA-09-029170 AlmaLinux OS 9 must not have a Trivial File Transfer Protocol (TFTP) client package installed.' 'the benchmark does not say that it can be automated; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
dnf remove tftp
:
CIS_COMMANDS

setting 1.233 all review 'ALMA-09-029390 AlmaLinux OS 9 must not have the cups package installed.' 'the benchmark does not say that it can be automated; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
dnf remove cups
:
CIS_COMMANDS

setting 1.234 all review 'ALMA-09-029500 AlmaLinux OS 9 must not have the gssproxy package installed.' 'the benchmark does not say that it can be automated; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
dnf remove gssproxy
:
CIS_COMMANDS

setting 1.235 all review 'ALMA-09-029610 AlmaLinux OS 9 must disable the Asynchronous Transfer Mode (ATM) kernel module.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
cat << EOF | tee /etc/modprobe.d/atm.conf
:
CIS_COMMANDS

setting 1.236 all review 'ALMA-09-029720 AlmaLinux OS 9 must be configured to disable Bluetooth.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
cat << EOF | tee  /etc/modprobe.d/bluetooth.conf
:
CIS_COMMANDS

setting 1.237 all review 'ALMA-09-029830 AlmaLinux OS 9 must disable the Controller Area Network (CAN) kernel module.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
cat << EOF | tee /etc/modprobe.d/can.conf
:
CIS_COMMANDS

setting 1.239 all review 'ALMA-09-030050 AlmaLinux OS 9 must disable the Stream Control Transmission Protocol (SCTP) kernel module.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
cat << EOF | tee /etc/modprobe.d/sctp.conf
:
CIS_COMMANDS

setting 1.241 all review 'ALMA-09-030270 AlmaLinux OS 9 must disable the Transparent Inter Process Communication (TIPC) kernel module.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
cat << EOF | tee /etc/modprobe.d/tipc.conf
:
CIS_COMMANDS

setting 1.243 all review 'ALMA-09-030490 Cameras must be disabled or covered when not in use.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
cat << EOF | tee /etc/modprobe.d/uvcvideo.conf
:
CIS_COMMANDS

setting 1.244 all review 'ALMA-09-030600 AlmaLinux OS 9 must not have the nfs-utils package installed.' 'the benchmark does not say that it can be automated; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
dnf remove nfs-utils
:
CIS_COMMANDS

setting 1.245 all review 'ALMA-09-030710 AlmaLinux OS 9 must not have the rsh package installed.' 'the benchmark does not say that it can be automated; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
dnf remove rsh
:
CIS_COMMANDS

setting 1.246 all review 'ALMA-09-030820 AlmaLinux OS 9 must not install packages from the Extra Packages for Enterprise Linux (EPEL) repository.' 'the benchmark does not say that it can be automated; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
sudo dnf remove epel-release

sudo dnf config-manager --set-disabled epel
:
CIS_COMMANDS

setting 1.247 all review 'ALMA-09-030930 AlmaLinux OS 9 must not have the tuned package installed.' 'the benchmark does not say that it can be automated; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
dnf remove tuned
:
CIS_COMMANDS

setting 1.248 all review 'ALMA-09-031040 A graphical display manager must not be installed on AlmaLinux OS 9 unless approved.' 'the benchmark does not say that it can be automated; it removes software, so check that nothing needs it; it turns off the graphical desktop' <<'CIS_COMMANDS'
set -e
systemctl isolate multi-user.target

dnf remove "xorg*"
systemctl set-default multi-user.target
:
CIS_COMMANDS

setting 1.249 all review 'ALMA-09-031150 AlmaLinux OS 9 must not have the ypserv package installed.' 'the benchmark does not say that it can be automated; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
dnf remove ypserv
:
CIS_COMMANDS

setting 1.250 all review 'ALMA-09-031260 AlmaLinux OS 9 must not have the avahi package installed.' 'the benchmark does not say that it can be automated; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
dnf remove avahi
:
CIS_COMMANDS

setting 1.251 all review 'ALMA-09-031370 AlmaLinux OS 9 must be configured to disable USB mass storage.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
cat << EOF | tee /etc/modprobe.d/usb-storage.conf
:
CIS_COMMANDS

setting 1.252 all review 'ALMA-09-031700 AlmaLinux OS 9 must have the firewalld package installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dnf install firewalld
:
CIS_COMMANDS

setting 1.253 all review 'ALMA-09-031920 AlmaLinux OS 9 must require users to provide authentication for privilege escalation.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sed -i '/\!authenticate/ s/^/# /g' /etc/sudoers /etc/sudoers.d/*
:
CIS_COMMANDS

setting 1.254 all review 'ALMA-09-032030 AlmaLinux OS 9 must require users to provide a password for privilege escalation.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sed -i '/NOPASSWD/ s/^/# /g' /etc/sudoers /etc/sudoers.d/*
:
CIS_COMMANDS

setting 1.258 all review 'ALMA-09-032910 Groups must have unique Group IDs (GIDs).' 'the benchmark does not say that it can be automated; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
groupmod -g 1002 mygroup
:
CIS_COMMANDS

setting 1.259 all review 'ALMA-09-033020 Duplicate User IDs (UIDs) must not exist for interactive users.' 'the benchmark does not say that it can be automated; it comes with an example to adapt; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
usermod -u 1002 myuser
:
CIS_COMMANDS

setting 1.261 all review 'ALMA-09-033240 AlmaLinux OS 9 SSHD must accept public key authentication.' 'the benchmark does not say that it can be automated; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
cat << EOF | tee /etc/ssh/sshd_config.d/pubkey.conf

systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.262 all review 'ALMA-09-033350 AlmaLinux OS 9 must have the opensc package installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dnf install opensc
:
CIS_COMMANDS

setting 1.263 all review 'ALMA-09-033460 The pcscd socket on AlmaLinux OS 9 must be active.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
systemctl enable --now pcscd.socket
systemctl enable --now pcscd.service
:
CIS_COMMANDS

setting 1.264 all review 'ALMA-09-033570 AlmaLinux OS 9 must have the pcsc-lite package installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dnf install pcsc-lite
:
CIS_COMMANDS

setting 1.267 all review 'ALMA-09-034010 AlmaLinux OS 9 must have the openssl-pkcs11 package installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dnf install openssl-pkcs11
:
CIS_COMMANDS

setting 1.268 all review 'ALMA-09-034120 AlmaLinux OS 9 SSHD must not allow blank passwords.' 'the benchmark does not say that it can be automated; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
cat << EOF | tee /etc/ssh/sshd_config.d/emptypasswords.conf

systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.270 all review 'ALMA-09-034780 AlmaLinux OS 9 must not permit direct logons to the root account using remote access via SSH.' 'the benchmark does not say that it can be automated; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
echo "PermitRootLogin no" > /etc/ssh/sshd_config.d/root.conf

systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.271 all review 'ALMA-09-034890 AlmaLinux OS 9 must disable the graphical user interface automount function unless required.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dconf update
:
CIS_COMMANDS

setting 1.272 all review 'ALMA-09-035000 AlmaLinux OS 9 must prevent a user from overriding the disabling of the graphical user interface automount function.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dconf update
:
CIS_COMMANDS

setting 1.273 all review 'ALMA-09-035110 AlmaLinux OS 9 must prevent a user from overriding the disabling of the graphical user interface autorun function.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dconf update
:
CIS_COMMANDS

setting 1.274 all review 'ALMA-09-035210 AlmaLinux OS 9 must have the USBGuard package installed.' 'the benchmark does not say that it can be automated; it can block keyboards and other USB devices' <<'CIS_COMMANDS'
set -e
dnf install usbguard
:
CIS_COMMANDS

setting 1.275 all review 'ALMA-09-035220 AlmaLinux OS 9 must have the USBGuard package enabled.' 'the benchmark does not say that it can be automated; it can block keyboards and other USB devices' <<'CIS_COMMANDS'
set -e
systemctl enable --now usbguard
:
CIS_COMMANDS

setting 1.276 all review 'ALMA-09-035440 AlmaLinux OS 9 must block unauthorized peripherals before establishing a connection.' 'the benchmark does not say that it can be automated; it can block keyboards and other USB devices' <<'CIS_COMMANDS'
set -e
usbguard generate-policy --no-hashes | tee /etc/usbguard/rules.conf
:
CIS_COMMANDS

setting 1.277 all review 'ALMA-09-035550 AlmaLinux OS 9 must not have the autofs package installed.' 'the benchmark does not say that it can be automated; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
dnf remove autofs
:
CIS_COMMANDS

setting 1.278 all review 'ALMA-09-035660 AlmaLinux OS 9 must disable account identifiers (individuals, groups, roles, and devices) after 35 days of inactivity.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
useradd -D -f 35
:
CIS_COMMANDS

setting 1.298 all review 'ALMA-09-037970 Passwords for existing users must have a 60-day maximum password lifetime restriction in /etc/shadow.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
chage -M 60 [user]
:
CIS_COMMANDS

setting 1.300 all review 'ALMA-09-038190 Passwords for existing users must have a 24-hour minimum password lifetime restriction in /etc/shadow.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
chage -m 1 [user]
:
CIS_COMMANDS

setting 1.303 all review 'ALMA-09-038850 For PKI-based authentication, AlmaLinux OS 9 must enforce authorized access to the corresponding private key.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
ssh-keygen -n [passphrase]
:
CIS_COMMANDS

setting 1.304 all review 'ALMA-09-038960 AlmaLinux OS 9 must map the authenticated identity to the user or group account for PKI-based authentication.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
systemctl restart sssd.service
:
CIS_COMMANDS

setting 1.307 all review 'ALMA-09-039510 The libreswan package must be installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dnf install libreswan
:
CIS_COMMANDS

setting 1.308 all review 'ALMA-09-039620 AlmaLinux OS 9 must have the packages required for encrypting offloaded audit logs installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dnf install rsyslog-gnutls
:
CIS_COMMANDS

setting 1.311 all review 'ALMA-09-040170 AlmaLinux OS 9 must be configured so that all network connections associated with SSH traffic are terminated after 10 minutes of becoming unresponsive.' 'the benchmark does not say that it can be automated; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
cat << EOF | tee /etc/ssh/sshd_config.d/clientalive.conf

systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.313 all review 'ALMA-09-040500 AlmaLinux OS 9 must terminate idle user sessions.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
mkdir -p /etc/systemd/logind.conf.d/

systemctl restart systemd-logind
:
CIS_COMMANDS

setting 1.314 all review 'ALMA-09-040720 AlmaLinux OS 9 must disable access to network bpf system call from nonprivileged processes.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
echo "kernel.unprivileged_bpf_disabled = 1" > /etc/sysctl.d/60-bpf.conf

sysctl --system
:
CIS_COMMANDS

setting 1.315 all review 'ALMA-09-040830 AlmaLinux OS 9 must restrict exposed kernel pointer addresses access.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
echo "kernel.kptr_restrict = 1" > /etc/sysctl.d/60-kptr.conf

sysctl --system
:
CIS_COMMANDS

setting 1.316 all review 'ALMA-09-040940 AlmaLinux OS 9 must restrict usage of ptrace to descendant processes.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
echo "kernel.yama.ptrace_scope = 1" > /etc/sysctl.d/60-ptrace.conf

sysctl --system
:
CIS_COMMANDS

setting 1.317 all review 'ALMA-09-041050 AlmaLinux OS 9 must restrict access to the kernel message buffer.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
echo "kernel.dmesg_restrict = 1 > /etc/sysctl.d/60-dmesg.conf"

sysctl --system
:
CIS_COMMANDS

setting 1.318 all review 'ALMA-09-041160 AlmaLinux OS 9 must prevent kernel profiling by nonprivileged users.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
echo "kernel.perf_event_paranoid = 2" > /etc/sysctl.d/60-perf.conf

sysctl --system
:
CIS_COMMANDS

setting 1.319 all review 'ALMA-09-041270 AlmaLinux OS 9 must only allow the use of DOD PKI-established certificate authorities for authentication in the establishment of protected sessions to the operating system.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
trust dump --filter "pkcs11:id=%7C%42%96%AE%DE%4B%48%3B%FA%92%F8%9E%8C%CF%6D%8B%A9%72%37%95;type=cert" > /etc/pki/ca-trust/source/blocklist/ISRGRootX2
update-ca-trust

trust list --filter=blocklist
:
CIS_COMMANDS

setting 1.320 all review 'ALMA-09-041490 AlmaLinux OS 9 systemd-journald service must be enabled.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
systemctl enable --now systemd-journald
:
CIS_COMMANDS

setting 1.322 all review 'ALMA-09-041930 AlmaLinux OS 9 must use a Linux Security Module configured to enforce limits on system services.' 'the benchmark does not say that it can be automated; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
grubby --args="selinux=1 enforcing=1" --update-kernel=ALL
:
CIS_COMMANDS

setting 1.323 all review 'ALMA-09-042040 AlmaLinux OS 9 must have the policycoreutils package installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dnf install policycoreutils
:
CIS_COMMANDS

setting 1.324 all review 'ALMA-09-042150 Any AlmaLinux OS 9 world-writable directories must be owned by root, sys, bin, or an application user.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chown root [Public Directory]
:
CIS_COMMANDS

setting 1.325 all review 'ALMA-09-042260 A sticky bit must be set on all AlmaLinux OS 9 public directories.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod a+t [World-Writable Directory]
:
CIS_COMMANDS

setting 1.327 all review 'ALMA-09-042480 AlmaLinux OS 9 must be configured to use TCP syncookies.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
echo 'net.ipv4.tcp_syncookies = 1' > /etc/sysctl.d/60-syncookies.conf

sysctl --system
:
CIS_COMMANDS

setting 1.329 all review 'ALMA-09-042810 All AlmaLinux OS 9 networked systems must implement SSH to protect the confidentiality and integrity of transmitted and received information, including information being prepared for transmission.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
systemctl enable --now sshd
:
CIS_COMMANDS

setting 1.330 all review 'ALMA-09-042920 All AlmaLinux OS 9 networked systems must have the OpenSSH server installed.' 'the benchmark does not say that it can be automated; it can cut off remote access' <<'CIS_COMMANDS'
set -e
dnf install openssh-server
:
CIS_COMMANDS

setting 1.331 all review 'ALMA-09-043030 AlmaLinux OS 9 must not allow users to override SSH environment variables.' 'the benchmark does not say that it can be automated; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
echo "PermitUserEnvironment no" > /etc/ssh/sshd_config.d/environment.conf

systemctl restart sshd.service
:
CIS_COMMANDS

setting 1.333 all review 'ALMA-09-043250 AlmaLinux OS 9 wireless network adapters must be disabled.' 'the benchmark does not say that it can be automated; it turns off Wi-Fi' <<'CIS_COMMANDS'
set -e
nmcli radio all off
:
CIS_COMMANDS

setting 1.334 all review 'ALMA-09-043800 AlmaLinux OS 9 must not show boot up messages.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
grubby --update-kernel=ALL --args=quiet
:
CIS_COMMANDS

setting 1.335 all review 'ALMA-09-043910 AlmaLinux OS 9 /var/log directory must be group-owned by root.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chgrp root /var/log
:
CIS_COMMANDS

setting 1.336 all review 'ALMA-09-044020 AlmaLinux OS 9 /var/log/messages file must be group-owned by root.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chgrp root /var/log/messages
:
CIS_COMMANDS

setting 1.337 all review 'ALMA-09-044130 AlmaLinux OS 9 /var/log/messages file must be owned by root.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chown root /var/log/messages
:
CIS_COMMANDS

setting 1.338 all review 'ALMA-09-044240 AlmaLinux OS 9 /var/log/messages file must have mode 0640 or less permissive.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chmod 0640 /var/log/messages
:
CIS_COMMANDS

setting 1.339 all review 'ALMA-09-044350 AlmaLinux OS 9 /var/log directory must be owned by root.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chown root /var/log
:
CIS_COMMANDS

setting 1.340 all review 'ALMA-09-044460 AlmaLinux OS 9 /var/log directory must have mode 0755 or less permissive.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chmod 0755 /var/log
:
CIS_COMMANDS

setting 1.341 all review 'ALMA-09-044570 AlmaLinux OS 9 must implement nonexecutable data to protect its memory from unauthorized code execution.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
grubby --update-kernel=ALL --remove-args=noexec
:
CIS_COMMANDS

setting 1.342 all review 'ALMA-09-044680 AlmaLinux OS 9 must enable mitigations against processor-based vulnerabilities.' 'the benchmark does not say that it can be automated; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
grubby --update-kernel=ALL --args="pti=on"
:
CIS_COMMANDS

setting 1.343 all review 'ALMA-09-044790 AlmaLinux OS 9 must clear memory when it is freed to prevent use-after-free attacks.' 'the benchmark does not say that it can be automated; it restarts the computer or removes data; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sudo grubby --update-kernel=ALL --args="init_on_free=1"

sudo grub2-mkconfig -o /boot/grub2/grub.cfg

sudo reboot
:
CIS_COMMANDS

setting 1.344 all review 'ALMA-09-044900 AlmaLinux OS 9 must implement address space layout randomization (ASLR) to protect its memory from unauthorized code execution.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
echo 'kernel.randomize_va_space = 2' > /etc/sysctl.d/60-aslr.conf

sysctl --system
:
CIS_COMMANDS

setting 1.345 all review 'ALMA-09-045120 AlmaLinux OS 9 must remove all software components after updated versions have been installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dnf config-manager --setopt clean_requirements_on_remove=1 --save
:
CIS_COMMANDS

setting 1.348 all review 'ALMA-09-045340 AlmaLinux OS 9 must have the Advanced Intrusion Detection Environment (AIDE) package installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dnf install aide

/usr/sbin/aide --init

mv /var/lib/aide/aide.db.new.gz /var/lib/aide/aide.db.gz

/usr/sbin/aide --check
:
CIS_COMMANDS

setting 1.349 all review 'ALMA-09-045450 AlmaLinux OS 9 must routinely check the baseline configuration for unauthorized changes and notify the system administrator when anomalies in the operation of any security functions are discovered.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
more /etc/cron.d/0aide
:
CIS_COMMANDS

setting 1.351 all review 'ALMA-09-045780 AlmaLinux OS 9 /etc/audit/auditd.conf file must have 0640 or less permissive to prevent unauthorized access.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chmod 0640 /etc/audit/auditd.conf
:
CIS_COMMANDS

setting 1.352 all review 'ALMA-09-045890 AlmaLinux OS 9 must allow only the information system security manager (ISSM) (or individuals or roles appointed by the ISSM) to select which auditable events are to be audited.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chmod 0640 /etc/audit/rules.d/*.rules /etc/audit/auditd.conf /etc/audit/audit.rules
:
CIS_COMMANDS

setting 1.353 all review 'ALMA-09-046000 Successful/unsuccessful uses of the init command in AlmaLinux OS 9 must generate an audit record.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.354 all review 'ALMA-09-046220 AlmaLinux OS 9 must generate audit records for any use of the "poweroff" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.355 all review 'ALMA-09-046330 AlmaLinux OS 9 must generate audit records for any use of the "reboot" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.356 all review 'ALMA-09-046440 AlmaLinux must generate audit records for any use of the "shutdown" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.358 all review 'ALMA-09-046660 AlmaLinux OS 9 must audit all uses of the delete_module, init_module and finit_module system calls.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.359 all review 'ALMA-09-046770 AlmaLinux OS 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /var/log/tallylog.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.361 all review 'ALMA-09-047100 The audit package must be installed on AlmaLinux OS 9.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dnf install audit
:
CIS_COMMANDS

setting 1.362 all review 'ALMA-09-047540 AlmaLinux OS 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /var/log/lastlog.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.363 all review 'ALMA-09-047650 AlmaLinux OS 9 must generate audit records for any use of the "mount" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.364 all review 'ALMA-09-047760 AlmaLinux OS 9 must generate audit records for any use of the "umount" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.365 all review 'ALMA-09-047870 Successful/unsuccessful uses of the umount2 system call in AlmaLinux OS 9 must generate an audit record.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.366 all review 'ALMA-09-047980 AlmaLinux OS 9 must enable auditing of processes that start prior to the audit daemon.' 'the benchmark does not say that it can be automated; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
grubby --update-kernel=ALL --args="audit=1"
:
CIS_COMMANDS

setting 1.367 all review 'ALMA-09-048090 AlmaLinux OS 9 must audit all uses of the truncate, ftruncate, creat, open, openat, and open_by_handle_at system calls.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.368 all review 'ALMA-09-048200 AlmaLinux OS 9 must generate audit records for any use of the "chacl" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.369 all review 'ALMA-09-048310 AlmaLinux OS 9 must generate audit records for any use of the "chage" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.370 all review 'ALMA-09-048420 AlmaLinux OS 9 must generate audit records for any use of the "chcon" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.371 all review 'ALMA-09-048530 AlmaLinux OS 9 must audit all uses of the chmod, fchmod, and fchmodat system calls.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.372 all review 'ALMA-09-048640 AlmaLinux OS 9 must audit all uses of the chown, fchown, fchownat, and lchown system calls.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.373 all review 'ALMA-09-048750 AlmaLinux OS 9 must generate audit records for any use of the "chsh" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.374 all review 'ALMA-09-048860 AlmaLinux OS 9 must generate audit records for any use of the "crontab" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.375 all review 'ALMA-09-048865 AlmaLinux OS 9 must audit any script or executable called by cron as root or by any privileged user.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
sudo augenrules --load
:
CIS_COMMANDS

setting 1.376 all review 'ALMA-09-048970 AlmaLinux OS 9 must audit all uses of the rename, unlink, rmdir, renameat, and unlinkat system calls.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.377 all review 'ALMA-09-049080 AlmaLinux OS 9 must generate audit records for all account creations, modifications, disabling, and termination events that affect /var/log/faillock.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.378 all review 'ALMA-09-049190 AlmaLinux OS 9 must generate audit records for any use of the "gpasswd" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.379 all review 'ALMA-09-049300 AlmaLinux OS 9 must audit all uses of the kmod command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.380 all review 'ALMA-09-049410 AlmaLinux OS 9 must generate audit records for any use of the "newgrp" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.381 all review 'ALMA-09-049520 AlmaLinux OS 9 must generate audit records for any use of the "passwd" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.382 all review 'ALMA-09-049630 AlmaLinux OS 9 must generate audit records for any use of the "postdrop" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.383 all review 'ALMA-09-049740 AlmaLinux OS 9 must generate audit records for any use of the "postqueue" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.384 all review 'ALMA-09-049850 AlmaLinux OS 9 must generate audit records for any use of the "su" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.385 all review 'ALMA-09-049960 AlmaLinux OS 9 must generate audit records for any use of the "sudo" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.386 all review 'ALMA-09-050070 AlmaLinux OS 9 must generate audit records for any use of the "semanage" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.387 all review 'ALMA-09-050180 AlmaLinux OS 9 must generate audit records for any use of the "setfacl" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.388 all review 'ALMA-09-050290 AlmaLinux OS 9 must generate audit records for any use of the "setfiles" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.389 all review 'ALMA-09-050400 AlmaLinux OS 9 must generate audit records for any use of the "setsebool" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.390 all review 'ALMA-09-050510 AlmaLinux OS 9 must generate audit records for any use of the "ssh-agent" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.391 all review 'ALMA-09-050620 AlmaLinux OS 9 must generate audit records for any use of the "ssh-keysign" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.392 all review 'ALMA-09-050730 AlmaLinux OS 9 must generate audit records for any use of the "sudoedit" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.393 all review 'ALMA-09-050840 AlmaLinux OS 9 must generate audit records for any use of the "pam_timestamp_check" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.394 all review 'ALMA-09-050950 AlmaLinux OS 9 must generate audit records for any use of the "unix_chkpwd" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.395 all review 'ALMA-09-051060 AlmaLinux OS 9 must generate audit records for any use of the "unix_update" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.396 all review 'ALMA-09-051170 AlmaLinux OS 9 must generate audit records for any use of the "userhelper" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.397 all review 'ALMA-09-051280 AlmaLinux OS 9 must generate audit records for any use of the "usermod" command.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.398 all review 'ALMA-09-051390 AlmaLinux OS 9 must audit all uses of the setxattr, fsetxattr, lsetxattr, removexattr, fremovexattr, and lremovexattr system calls.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 1.402 all review 'ALMA-09-052160 AlmaLinux OS 9 audispd-plugins package must be installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dnf install audispd-plugins
:
CIS_COMMANDS

setting 1.409 all review 'ALMA-09-052930 AlmaLinux OS 9 must have the rsyslog package installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dnf install rsyslog
:
CIS_COMMANDS

setting 1.411 all review 'ALMA-09-053150 The rsyslog service on AlmaLinux OS 9 must be active.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
systemctl enable --now rsyslog
:
CIS_COMMANDS

setting 1.417 all review 'ALMA-09-053920 AlmaLinux OS 9 must have mail aliases to notify the information system security officer (ISSO) and system administrator (SA) (at a minimum) in the event of an audit processing failure.' 'the benchmark does not say that it can be automated; a file has to be edited' <<'CIS_COMMANDS'
set -e
newaliases
:
CIS_COMMANDS

setting 1.425 all review 'ALMA-09-054910 The auditd service must be enabled on AlmaLinux OS 9.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
systemctl enable --now auditd
:
CIS_COMMANDS

setting 1.426 all review 'ALMA-09-055130 The chronyd service must be enabled.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
systemctl enable --now chronyd
:
CIS_COMMANDS

setting 1.427 all review 'ALMA-09-055240 AlmaLinux OS 9 must have the chrony package installed.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
dnf install chrony
:
CIS_COMMANDS

setting 1.429 all review 'ALMA-09-055680 AlmaLinux OS 9 audit log directory must be owned by root to prevent unauthorized read access.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chown root:root /var/log/audit
:
CIS_COMMANDS

setting 1.430 all review 'ALMA-09-055790 AlmaLinux OS 9 audit log directory must have 0700 permissions to prevent unauthorized read access.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chmod 0700 /var/log/audit
:
CIS_COMMANDS

setting 1.431 all review 'ALMA-09-055900 AlmaLinux OS 9 audit logs must be owned by the root group to prevent unauthorized read access.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chgrp root /var/log/audit/audit.log
:
CIS_COMMANDS

setting 1.432 all review 'ALMA-09-056010 AlmaLinux OS 9 audit logs must be owned by root to prevent unauthorized read access.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chown root /var/log/audit/*
:
CIS_COMMANDS

setting 1.433 all review 'ALMA-09-056120 AlmaLinux OS 9 audit logs must have 0600 permissions to prevent unauthorized read access.' 'the benchmark does not say that it can be automated' <<'CIS_COMMANDS'
set -e
chmod 0600 /var/log/audit/*
:
CIS_COMMANDS

setting 1.434 all review 'ALMA-09-056230 AlmaLinux OS 9 audit tools must be group-owned by root.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chgrp root [audit_tool]
:
CIS_COMMANDS

setting 1.435 all review 'ALMA-09-056340 AlmaLinux OS 9 audit tools must be owned by root.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chown root [audit_tool]
:
CIS_COMMANDS

setting 1.436 all review 'ALMA-09-056560 AlmaLinux OS 9 audit tools must have a mode of 0755 or less permissive.' 'the benchmark does not say that it can be automated; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod 0755 [audit_tool]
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
