#!/usr/bin/env bash
# CIS Solaris 11 SPARC STIG Benchmark v1.0.0 - STIG category II
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./cat2_solaris_11_sparc_stig_v1.sh                          list the settings, change nothing
#   ./cat2_solaris_11_sparc_stig_v1.sh --show                   list them with their commands
#   sudo ./cat2_solaris_11_sparc_stig_v1.sh --apply             run every "ready" setting
#   sudo ./cat2_solaris_11_sparc_stig_v1.sh --apply --only ID   run one setting, also a "review" one
#
# Other options: --profile server|workstation|master|worker|edge, --skip ID, --force (ignore the system check)
# Read the commands and test on a virtual machine first.

APPLY=0; SHOW=0; FORCE=0; PROFILE=""; ONLY=" "; SKIP=" "
NEED_ROOT=1; WANT_SYSTEM='SunOS'; WANT_ID=''; WANT_VERSION=''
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
        echo "This script is for Solaris 11 SPARC STIG, but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/cat2_solaris_11_sparc_stig_v1-$(date +%Y%m%d-%H%M%S).log"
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

setting 1.1 all review 'SOL-11.1-010040 The audit system must produce records containing sufficient information to establish the identity of any user/subject associated with the event. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

pfexec audit -s
:
CIS_COMMANDS

setting 1.2 all review 'SOL-11.1-010060 The audit system must support an audit reduction capability. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

pfexec audit -s
:
CIS_COMMANDS

setting 1.3 all review 'SOL-11.1-010070 The audit system records must be able to be used by a report generation capability. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

pfexec audit -s
:
CIS_COMMANDS

setting 1.4 all review 'SOL-11.1-010080 The operating system must provide the capability to automatically process audit records for events of interest based upon selectable, event criteria. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

pfexec audit -s
:
CIS_COMMANDS

setting 1.5 all review 'SOL-11.1-010100 The audit records must provide data for all auditable events defined at the organizational level for the organization-defined information system components. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

pfexec audit -s
:
CIS_COMMANDS

setting 1.6 all review 'SOL-11.1-010120 The operating system must generate audit records for the selected list of auditable events as defined in DoD list of events. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

pfexec audit -s
:
CIS_COMMANDS

setting 1.7 all review 'SOL-11.1-010130 The operating system must support the capability to compile audit records from multiple components within the system into a system-wide (logical or physical) audit trail that is time-correlated to within organization-defined level of tolerance. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

pfexec audit -s
:
CIS_COMMANDS

setting 1.8 all review 'SOL-11.1-010140 Audit records must include what type of events occurred. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

pfexec audit -s
:
CIS_COMMANDS

setting 1.9 all review 'SOL-11.1-010150 Audit records must include when (date and time) the events occurred. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

pfexec audit -s
:
CIS_COMMANDS

setting 1.10 all review 'SOL-11.1-010160 Audit records must include where the events occurred. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

pfexec audit -s
:
CIS_COMMANDS

setting 1.11 all review 'SOL-11.1-010170 Audit records must include the sources of the events that occurred. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

pfexec audit -s
:
CIS_COMMANDS

setting 1.12 all review 'SOL-11.1-010180 Audit records must include the outcome (success or failure) of the events that occurred. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

pfexec audit -s
:
CIS_COMMANDS

setting 1.13 all review 'SOL-11.1-010220 The audit system must be configured to audit file deletions. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

pfexec auditconfig -setflags cusa,-ps,fd,-fa,fm

pfexec auditconfig -setflags cusa,-fa,-ex,-ps,fd,fm

pfexec auditconfig -setpolicy +argv
:
CIS_COMMANDS

setting 1.14 all review 'SOL-11.1-010230 The audit system must be configured to audit account creation. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

pfexec auditconfig -setflags cusa,-ps,fd,-fa,fm

pfexec auditconfig -setflags cusa,-fa,-ex,-ps,fd,fm

pfexec auditconfig -setpolicy +argv
:
CIS_COMMANDS

setting 1.15 all review 'SOL-11.1-010250 The audit system must be configured to audit account modification. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

pfexec auditconfig -setflags cusa,-ps,fd,-fa,fm

pfexec auditconfig -setflags cusa,-fa,-ex,-ps,fd,fm

pfexec auditconfig -setpolicy +argv
:
CIS_COMMANDS

setting 1.16 all review 'SOL-11.1-010260 The operating system must automatically audit account disabling actions. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

pfexec auditconfig -setflags cusa,-ps,fd,-fa,fm

pfexec auditconfig -setflags cusa,-fa,-ex,-ps,fd,fm

pfexec auditconfig -setpolicy +argv
:
CIS_COMMANDS

setting 1.17 all review 'SOL-11.1-010270 The operating system must automatically audit account termination. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

pfexec auditconfig -setflags cusa,-ps,fd,-fa,fm

pfexec auditconfig -setflags cusa,-fa,-ex,-ps,fd,fm

pfexec auditconfig -setpolicy +argv
:
CIS_COMMANDS

setting 1.18 all review 'SOL-11.1-010290 The operating system must ensure unauthorized, security-relevant configuration changes detected are tracked. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

pfexec auditconfig -setflags cusa,-ps,fd,-fa,fm

pfexec auditconfig -setflags cusa,-fa,-ex,-ps,fd,fm

pfexec auditconfig -setpolicy +argv
:
CIS_COMMANDS

setting 1.19 all review 'SOL-11.1-010300 The audit system must be configured to audit all administrative, privileged, and security actions. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

pfexec auditconfig -setflags cusa,-ps,fd,-fa,fm

pfexec auditconfig -setflags cusa,-fa,-ex,-ps,fd,fm

pfexec auditconfig -setpolicy +argv
:
CIS_COMMANDS

setting 1.21 all review 'SOL-11.1-010320 The audit system must be configured to audit all discretionary access control permission modifications. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

pfexec auditconfig -setflags cusa,-ps,fd,-fa,fm

pfexec auditconfig -setflags cusa,-fa,-ex,-ps,fd,fm

pfexec auditconfig -setpolicy +argv
:
CIS_COMMANDS

setting 1.22 all review 'SOL-11.1-010330 The audit system must be configured to audit the loading and unloading of dynamic kernel modules. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

pfexec auditconfig -setflags cusa,-ps,fd,-fa,fm

pfexec auditconfig -setflags cusa,-fa,-ex,-ps,fd,fm

pfexec auditconfig -setpolicy +argv
:
CIS_COMMANDS

setting 1.26 all review 'SOL-11.1-010370 The audit system must alert the SA when the audit storage volume approaches its capacity. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
zonename

pfedit /etc/mail/aliases

newaliases
:
CIS_COMMANDS

setting 1.29 all review 'SOL-11.1-010400 The operating system must allocate audit record storage capacity. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
zonename

pfexec auditconfig -getplugin audit_binfile
Plugin: audit_binfile (active)

pfexec auditconfig -setplugin audit_binfile p_minfree=2

pfexec audit -s

pfexec zfs set compression=on [poolname/filesystemname]

pfexec zfs set quota=XXG [poolname/filesystemname]

pfexec zfs set reservation=XXG [poolname/filesystemname]
:
CIS_COMMANDS

setting 1.31 all review 'SOL-11.1-010420 The operating system must shut down by default upon audit failure (unless availability is an overriding concern). (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

pfexec auditconfig -setpolicy +ahlt
pfexec auditconfig -setpolicy -cnt
:
CIS_COMMANDS

setting 1.32 all review 'SOL-11.1-010440 The operating system must protect audit information from unauthorized access. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
zonename

pfexec auditconfig -getplugin audit_binfile|

chown root [directory]
chgrp root [directory]
chmod 750 [directory]
:
CIS_COMMANDS

setting 1.33 all review 'SOL-11.1-020010 The System packages must be up to date with the most recent vendor updates and security fixes. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
pkg publisher

pfexec pkg update
:
CIS_COMMANDS

setting 1.34 all review 'SOL-11.1-020020 The system must verify that package updates are digitally signed. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
pfexec pkg set-property signature-policy verify
:
CIS_COMMANDS

setting 1.35 all review 'SOL-11.1-020030 The operating system must protect audit tools from unauthorized access. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
pfexec pkg set-property signature-policy verify

pfexec pkg verify

pfexec pkg fix
:
CIS_COMMANDS

setting 1.36 all review 'SOL-11.1-020040 The operating system must protect audit tools from unauthorized modification. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
pfexec pkg set-property signature-policy verify

pfexec pkg verify

pfexec pkg fix
:
CIS_COMMANDS

setting 1.37 all review 'SOL-11.1-020050 The operating system must protect audit tools from unauthorized deletion. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
pfexec pkg set-property signature-policy verify

pfexec pkg verify

pfexec pkg fix
:
CIS_COMMANDS

setting 1.39 all review 'SOL-11.1-020080 System packages must be configured with the vendor-provided files, permissions, and ownerships. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
pfexec pkg set-property signature-policy verify

pfexec pkg verify

pfexec pkg fix
:
CIS_COMMANDS

setting 1.40 all review 'SOL-11.1-020100 The legacy remote network access utilities daemons must not be installed. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
pfexec pkg uninstall service/network/legacy-remote-utilities
:
CIS_COMMANDS

setting 1.47 all review 'SOL-11.1-020170 The rpcbind service must be configured for local only services unless organizationally defined. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
svccfg -s network/rpc/bind setprop config/local_only=true```
:
CIS_COMMANDS

setting 1.48 all review 'SOL-11.1-020180 The VNC server package must not be installed unless required. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
pfexec pkg uninstall x11/server/xvnc
:
CIS_COMMANDS

setting 1.49 all review 'SOL-11.1-020190 The operating system must employ automated mechanisms, per organization-defined frequency, to detect the addition of unauthorized components/devices into the operating system. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
pfexec pkg uninstall [package name]
:
CIS_COMMANDS

setting 1.50 all review 'SOL-11.1-020220 The operating system must be configured to provide essential capabilities. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
pkg list

pfexec pkg uninstall [ package name]
:
CIS_COMMANDS

setting 1.51 all review 'SOL-11.1-020230 The operating system must employ automated mechanisms to prevent program execution in accordance with the organization-defined specifications. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
pkg list

pfexec pkg uninstall [ package name]
:
CIS_COMMANDS

setting 1.52 all review 'SOL-11.1-020300 All run control scripts must have mode 0755 or less permissive. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod go-w <startupfile>
:
CIS_COMMANDS

setting 1.53 all review 'SOL-11.1-020310 All run control scripts must have no extended ACLs. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod A- [run control script with extended ACL]
:
CIS_COMMANDS

setting 1.57 all review 'SOL-11.1-020350 Run control scripts must not execute world writable programs or scripts. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod o-w <program or script executed from run control script>
:
CIS_COMMANDS

setting 1.58 all review 'SOL-11.1-020360 All system start-up files must be owned by root. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chown root <run control script>
:
CIS_COMMANDS

setting 1.59 all review 'SOL-11.1-020370 All system start-up files must be group-owned by root, sys, or bin. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chgrp root <run control script>
:
CIS_COMMANDS

setting 1.60 all review 'SOL-11.1-020380 System start-up files must only execute programs owned by a privileged UID or an application. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chown root <executed file>
:
CIS_COMMANDS

setting 1.62 all review 'SOL-11.1-020510 All .Xauthority files must have mode 0600 or less permissive. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
chmod 0600 .Xauthority
:
CIS_COMMANDS

setting 1.63 all review 'SOL-11.1-020520 The .Xauthority files must not have extended ACLs. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
chmod A- .Xauthority
:
CIS_COMMANDS

setting 1.66 all review 'SOL-11.1-020550 The .Xauthority utility must only permit access to authorized hosts. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
xauth remove <display name>
:
CIS_COMMANDS

setting 1.68 all review 'SOL-11.1-030010 The graphical login service provides the capability of logging into the system using an X-Windows type interface from the console. If graphical login access for the console is required, the service must be in local-only mode. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
pfexec svccfg -s svc:/application/x11/x11-server setprop options/tcp_listen=false
:
CIS_COMMANDS

setting 1.71 all review 'SOL-11.1-030050 TCP Wrappers must be enabled and configured per site policy to only allow access by approved hosts and services. (Manual)' 'CIS marks it as Manual; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
echo "ALL: [net]/[mask], [net]/[mask], ..." > /etc/hosts.allow

echo "ALL: ALL" >/etc/hosts.deny

inetadm -M tcp_wrappers=TRUE
:
CIS_COMMANDS

setting 1.72 all review 'SOL-11.1-030060 The operating system must disable information system functionality that provides the capability for automatic execution of code on mobile devices without user direction. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

pfexec svcadm disable svc:/system/filesystem/rmvolmgr:default
:
CIS_COMMANDS

setting 1.73 all review 'SOL-11.1-040010 User passwords must be changed at least every 60 days. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
pfexec passwd -x 56 [username]
pfedit /etc/default/passwd

pfexec passwd -x 60 [username]
pfedit /etc/default/passwd
:
CIS_COMMANDS

setting 1.75 all review 'SOL-11.1-040030 The operating system must enforce minimum password lifetime restrictions. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
pfedit /etc/default/passwd file.

passwd -n [number of days] [accountname]

pfedit /etc/default/passwd file.

passwd -n [number of days] [accountname]
:
CIS_COMMANDS

setting 1.76 all review 'SOL-11.1-040040 User passwords must be at least 15 characters in length. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
pfedit /etc/default/passwd
:
CIS_COMMANDS

setting 1.77 all review 'SOL-11.1-040060 The system must require at least eight characters be changed between the old and new passwords during a password change. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
pfedit /etc/default/passwd
:
CIS_COMMANDS

setting 1.78 all review 'SOL-11.1-040070 The system must require passwords to contain at least one uppercase alphabetic character. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
pfedit /etc/default/passwd
:
CIS_COMMANDS

setting 1.79 all review 'SOL-11.1-040080 The operating system must enforce password complexity requiring that at least one lowercase character is used. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
pfedit /etc/default/passwd
:
CIS_COMMANDS

setting 1.80 all review 'SOL-11.1-040090 The system must require passwords to contain at least one numeric character. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
pfedit /etc/default/passwd
:
CIS_COMMANDS

setting 1.81 all review 'SOL-11.1-040100 The system must require passwords to contain at least one special character. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
pfedit /etc/default/passwd a
:
CIS_COMMANDS

setting 1.83 all review 'SOL-11.1-040120 The system must not have accounts configured with blank or null passwords. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
passwd [username]
:
CIS_COMMANDS

setting 1.84 all review 'SOL-11.1-040130 Systems must employ cryptographic hashes for passwords using the SHA-2 family of algorithms or FIPS 140-2 approved successors. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
pfedit /etc/security/policy.conf
:
CIS_COMMANDS

setting 1.85 all review 'SOL-11.1-040140 The system must disable accounts after three consecutive unsuccessful login attempts. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
pfedit /etc/default/login

usermod -K lock_after_retries=yes [username]
:
CIS_COMMANDS

setting 1.86 all review 'SOL-11.1-040160 The delay between login prompts following a failed login attempt must be at least 4 seconds. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
pfedit the /etc/default/login
:
CIS_COMMANDS

setting 1.87 all review 'SOL-11.1-040170 The system must require users to re-authenticate to unlock a graphical desktop environment. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
pfedit /usr/share/X11/app-defaults/XScreenSaver

pfedit $HOME/.xscreensaver
:
CIS_COMMANDS

setting 1.88 all review 'SOL-11.1-040180 Graphical desktop environments provided by the system must automatically lock after 15 minutes of inactivity. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
pfedit /usr/share/X11/app-defaults/XScreenSaver

pfedit $HOME/.xscreensaver
:
CIS_COMMANDS

setting 1.89 all review 'SOL-11.1-040190 The system must prevent the use of dictionary words for passwords. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
pfedit /etc/default/passwd

mkpwdict -s /usr/share/lib/dict/words
:
CIS_COMMANDS

setting 1.90 all review 'SOL-11.1-040200 The system must restrict the ability of users to assume excessive privileges to members of a defined group and prevent unauthorized users from accessing administrative tools. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
usermod -K type=role root

usermod -R +root [username]

usermod -R -root [username]
:
CIS_COMMANDS

setting 1.91 all review 'SOL-11.1-040230 The operating system must require individuals to be authenticated with an individual authenticator prior to using a group authenticator. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
usermod -K type=role root

usermod -R +root [username]

usermod -R -root [username]
:
CIS_COMMANDS

setting 1.92 all review 'SOL-11.1-040250 The default umask for system and users must be 077. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited' <<'CIS_COMMANDS'
set -e
pfedit /etc/default/login

UMASK=077
pfedit [user initialization file]
:
CIS_COMMANDS

setting 1.95 all review 'SOL-11.1-040280 User accounts must be locked after 35 days of inactivity. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
useradd -D -f 35

usermod -f 35 [username]

rolemod -f 35 [name]
:
CIS_COMMANDS

setting 1.96 all review 'SOL-11.1-040310 Login services for serial ports must be disabled. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
pfexec svcadm disable svc:/system/console-login:terma
pfexec svcadm disable svc:/system/console-login:termb
:
CIS_COMMANDS

setting 1.97 all review 'SOL-11.1-040315 Access to a domain console via telnet must be restricted to the local host. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
virtinfo
Domain role: LDoms control I/O service root
The current domain is the control domain, which is also an I/O domain, the service domain, and a root I/O domain.

roleadd -A solaris.vntsd.consoles [role-name]
passwd [role-name]

usermod -R [role-name] [username]
:
CIS_COMMANDS

setting 1.98 all review 'SOL-11.1-040316 Access to a logical domain console must be restricted to authorized users. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
virtinfo
Domain role: LDoms control I/O service root
The current domain is the control domain, which is also an I/O domain, the service domain, and a root I/O domain.

svccfg -s vntsd setprop vntsd/authorization = true

svcadm restart vntsd
:
CIS_COMMANDS

setting 1.99 all review 'SOL-11.1-040320 The nobody access for RPC encryption key storage service must be disabled. (Manual)' 'CIS marks it as Manual; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
pkg list solaris/legacy/security/rpc-authdes

pkg list: no packages matching 'solaris/legacy/security/rpc-authdes' installed

pfedit /etc/default/keyserv
:
CIS_COMMANDS

setting 1.100 all review 'SOL-11.1-040330 X11 forwarding for SSH must be disabled. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
pfedit /etc/ssh/sshd_config

svcadm restart svc:/network/ssh
:
CIS_COMMANDS

setting 1.101 all review 'SOL-11.1-040331 The sshd server must bind the X11 forwarding server to the loopback address. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
vi /etc/ssh/sshd_config

svcadm restart svc:/network/ssh
:
CIS_COMMANDS

setting 1.103 all review 'SOL-11.1-040350 The rhost-based authentication for SSH must be disabled. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
pfedit /etc/ssh/sshd_config

svcadm restart svc:/network/ssh
:
CIS_COMMANDS

setting 1.104 all review 'SOL-11.1-040360 Direct root account login must not be permitted for SSH access. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
pfedit /etc/ssh/sshd_config

svcadm restart svc:/network/ssh
:
CIS_COMMANDS

setting 1.107 all review 'SOL-11.1-040390 Host-based authentication for login-based services must be disabled. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
ls -l /etc/pam.d

grep pam_rhosts_auth.so.1 [filename] || true

pfedit [filename]
:
CIS_COMMANDS

setting 1.108 all review 'SOL-11.1-040400 The use of FTP must be restricted. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
pkg list service/network/ftp

pkg list: no packages matching 'service/network/ftp' installed

for user in `logins -s | awk '{ print $1 }'` \
aiuser noaccess nobody nobody4; do
$(echo $user >> /etc/ftpd/ftpusers)
done
sort -u /etc/ftpd/ftpusers > /etc/ftpd/ftpusers.temp
mv /etc/ftpd/ftpusers.temp /etc/ftpd/ftpusers
:
CIS_COMMANDS

setting 1.110 all review 'SOL-11.1-040420 Unauthorized use of the at or cron capabilities must not be permitted. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
mv /etc/cron.d/cron.deny /etc/cron.d/cron.deny.temp
mv /etc/cron.d/at.deny /etc/cron.d/at.deny.temp

echo root > /etc/cron.d/cron.allow
cp /dev/null /etc/cron.d/at.allow
chown root:root /etc/cron.d/cron.allow /etc/cron.d/at.allow
chmod 400 /etc/cron.d/cron.allow /etc/cron.d/at.allow
:
CIS_COMMANDS

setting 1.111 all review 'SOL-11.1-040430 Logins to the root account must be restricted to the system console only. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
pfedit /etc/default/login
:
CIS_COMMANDS

setting 1.116 all review 'SOL-11.1-040490 The operating system must prevent remote devices that have established a non-remote connection with the system from communicating outside of the communication path with resources in external networks. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
profiles -p RestrictOutbound
profiles:RestrictOutbound> set desc="Restrict Outbound Connections" profiles:RestrictOutbound> set limitpriv=zone,!net_access profiles:RestrictOutbound> exit

usermod -P +RestrictOutbound [username]
:
CIS_COMMANDS

setting 1.122 all review 'SOL-11.1-050050 The system must not respond to broadcast ICMP echo requests. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
pfexec ipadm set-prop -p _respond_to_echo_broadcast=0 ip
:
CIS_COMMANDS

setting 1.125 all review 'SOL-11.1-050080 The system must set strict multihoming. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
pfexec ipadm set-prop -p _strict_dst_multihoming=1 ipv4
pfexec ipadm set-prop -p _strict_dst_multihoming=1 ipv6
:
CIS_COMMANDS

setting 1.128 all review 'SOL-11.1-050110 The system must set maximum number of half-open TCP connections to 4096. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
pfexec ipadm set-prop -p _conn_req_max_q0=4096 tcp
:
CIS_COMMANDS

setting 1.130 all review 'SOL-11.1-050130 The system must disable network routing unless required. (Manual)' 'CIS marks it as Manual; it stops this computer from passing on network traffic, which Docker and virtual machines need' <<'CIS_COMMANDS'
set -e
pfexec routeadm -d ipv4-forwarding -d ipv4-routing
pfexec routeadm -d ipv6-forwarding -d ipv6-routing

pfexec routeadm -u
:
CIS_COMMANDS

setting 1.132 all review 'SOL-11.1-050240 The boundary protection system (firewall) must be configured to deny network traffic by default and must allow network traffic by exception (i.e., deny all, permit by exception). (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
pfedit /etc/ipf/ipf.conf.

# Do not allow all outbound traffic, keep state, and log
block out log all keep state keep frags
# Block and log everything else that comes in
block in log all
block in log from any to 255.255.255.255
block in log from any to 127.0.0.1/32

svcadm enable ipfilter

ipf -Fa -f /etc/ipf/ipf.conf

pfedit /etc/firewall/pf.conf.

# Block and log all traffic on all interfaces in either direction from anywhere to anywhere
block log all

# Drop traffic and log it to a fllog interface for more detailed inspection or analysis using tools like tcpdump
block drop log (to pflog0) all

svcadm enable firewall:default

svcadm enable firewall/pflog:default
:
CIS_COMMANDS

setting 1.138 all review 'SOL-11.1-050460 The operating system must terminate all sessions and network connections when nonlocal maintenance is completed. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
pfedit /etc/ssh/sshd_config

svcadm restart svc:/network/ssh
:
CIS_COMMANDS

setting 1.139 all review 'SOL-11.1-050470 The operating system must prevent internal users from sending out packets which attempt to manipulate or spoof invalid IP addresses. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
zonename

pfexec dladm set-linkprop -p protection=restricted,ip-nospoof,dhcp-nospoof [interface name]

pfexec dladm set-linkprop -p protection=mac-nospoof,restricted,dhcp-nospoof [interface name]

pfexec dladm set-linkprop -p protection=mac-nospoof,restricted,dhcp-nospoof [interface name]

pfexec dladm set-linkprop -p protection=mac-nospoof,restricted,ip-nospoof,dhcp-nospoof [interface name]
:
CIS_COMMANDS

setting 1.141 all review 'SOL-11.1-060010 The operating system must use mechanisms for authentication to a cryptographic module meeting the requirements of applicable federal laws, Executive orders, directives, policies, regulations, standards, and guidance for such authentication. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

pfexec cryptoadm enable fips-140
:
CIS_COMMANDS

setting 1.142 all review 'SOL-11.1-060060 The operating system must employ FIPS-validate or NSA-approved cryptography to implement digital signatures. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

pfexec cryptoadm enable fips-140
:
CIS_COMMANDS

setting 1.143 all review 'SOL-11.1-060070 The operating system must protect the integrity of transmitted information. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
svcadm enable svc:/network/ssh
:
CIS_COMMANDS

setting 1.144 all review 'SOL-11.1-060080 The operating system must employ cryptographic mechanisms to recognize changes to information during transmission unless otherwise protected by alternative physical measures. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
svcadm enable svc:/network/ssh
:
CIS_COMMANDS

setting 1.149 all review 'SOL-11.1-060130 The operating system must implement DoD-approved encryption to protect the confidentiality of remote access sessions. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
pfedit /etc/ssh/sshd_config

svcadm restart svc:/network/ssh
:
CIS_COMMANDS

setting 1.150 all review 'SOL-11.1-060140 The operating system must use cryptographic mechanisms to protect and restrict access to information on portable digital media. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
zonename

rmformat

pfexec zpool create -O encryption=on [poolname] c8t0d0p0

pfexec export [poolname]

pfexec import [poolname]
:
CIS_COMMANDS

setting 1.155 all review 'SOL-11.1-060190 The operating system must protect the integrity of transmitted information. (Manual)' 'CIS marks it as Manual; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
svcadm enable svc:/network/ipsec/policy:default
:
CIS_COMMANDS

setting 1.156 all review 'SOL-11.1-070010 The sticky bit must be set on all world writable directories. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod +t [directory name]
:
CIS_COMMANDS

setting 1.157 all review 'SOL-11.1-070020 Permissions on user home directories must be 750 or less permissive. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod 750 [directory name]
:
CIS_COMMANDS

setting 1.158 all review 'SOL-11.1-070030 Permissions on user . (hidden) files must be 750 or less permissive. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod 750 [file name]
:
CIS_COMMANDS

setting 1.159 all review 'SOL-11.1-070040 Permissions on user .netrc files must be 750 or less permissive. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod 750 [file name]
:
CIS_COMMANDS

setting 1.164 all review 'SOL-11.1-070090 All home directories must be owned by the respective user assigned to it in /etc/passwd. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chown [user] [home directory]
:
CIS_COMMANDS

setting 1.172 all review 'SOL-11.1-070170 The system must not allow users to configure .forward files. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
pfexec rm [filename]
:
CIS_COMMANDS

setting 1.173 all review 'SOL-11.1-070180 World-writable files must not exist. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
pfexec chmod o-w [filename]
:
CIS_COMMANDS

setting 1.179 all review 'SOL-11.1-070250 The operating system must protect the audit records resulting from non-local accesses to privileged accounts and the execution of privileged functions. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
pfexec auditconfig -getplugin audit_binfile
Plugin: audit_binfile (active)
Attributes: p_dir=/var/audit;p_fsize=4M;p_minfree=1

chmod 640 /var/share/audit/*
chmod 750 /var/share/audit
:
CIS_COMMANDS

setting 1.180 all review 'SOL-11.1-070260 The operator must document all file system objects that have non-standard access control list settings. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod A- [filename]

getfacl [filename]

setfacl -d [ACL] [filename]
:
CIS_COMMANDS

setting 1.182 all review 'SOL-11.1-080020 The system must implement non-executable program stacks. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
uname –v

pfexec sxadm enable nxstack

zonename

pfedit /etc/system
:
CIS_COMMANDS

setting 1.184 all review 'SOL-11.1-080040 Process core dumps must be disabled unless needed. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
coreadm -d global
coreadm -d process
coreadm -d global-setid
coreadm -d proc-setid
coreadm -e log
:
CIS_COMMANDS

setting 1.185 all review 'SOL-11.1-080045 The system must be configured to store any process core dumps in a specific, centralized directory. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
coreadm -g /var/share/cores/core.%f.%p
:
CIS_COMMANDS

setting 1.186 all review 'SOL-11.1-080050 The centralized process core dump data directory must be owned by root. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chown root [core file directory]
:
CIS_COMMANDS

setting 1.188 all review 'SOL-11.1-080070 The centralized process core dump data directory must have mode 0700 or less permissive. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod 0700 [core file directory]
:
CIS_COMMANDS

setting 1.189 all review 'SOL-11.1-080080 Kernel core dumps must be disabled unless needed. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename

dumpadm -n
:
CIS_COMMANDS

setting 1.190 all review 'SOL-11.1-080090 The kernel core dump data directory must be owned by root. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
zonename

dumpadm | grep directory

chown root [savecore directory]
:
CIS_COMMANDS

setting 1.191 all review 'SOL-11.1-080100 The kernel core dump data directory must be group-owned by root. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
zonename

dumpadm | grep directory

chgrp root [kernel core dump data directory]
:
CIS_COMMANDS

setting 1.192 all review 'SOL-11.1-080110 The kernel core dump data directory must have mode 0700 or less permissive. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
zonename

dumpadm | grep directory

chmod 0700 [savecore directory]
:
CIS_COMMANDS

setting 1.194 all review 'SOL-11.1-080150 The operating system must implement transaction recovery for transaction-based systems. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
pfedit /etc/vfstab
:
CIS_COMMANDS

setting 1.196 all review 'SOL-11.1-090010 A file integrity baseline must be created, maintained, and reviewed at least weekly to determine if unauthorized changes have been made to important system files located in the root file system. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
mkdir /var/adm/log/bartlogs
chmod 700 /var/adm/log/bartlogs

bart create > /var/adm/log/bartlogs/[baseline manifest filename]
:
CIS_COMMANDS

setting 1.197 all review 'SOL-11.1-090020 The operating system must synchronize internal information system clocks with a server that is synchronized to one of the redundant United States Naval Observatory (USNO) time servers or a time server designated for the appropriate DOD network (NIPRNet/SIPRNet), and/or the Global Positioning System (GPS). (Manual)' 'CIS marks it as Manual; a file has to be edited' <<'CIS_COMMANDS'
set -e
zonename

svcadm disable ntp

cp /etc/inet/ntp.client /etc/inet/ntp.conf
pfedit /etc/inet/ntp.conf

svcadm enable ntp
:
CIS_COMMANDS

setting 1.198 all review 'SOL-11.1-090030 Direct logins must not be permitted to shared, default, application, or utility accounts. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename
:
CIS_COMMANDS

setting 1.207 all review 'SOL-11.1-090220 The operating system must back up audit records at least every seven days onto a different system or system component than the system or component being audited. (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
zonename
:
CIS_COMMANDS

setting 1.211 all review 'SOL-11.1-090280 The operating system must manage excess capacity, bandwidth, or other redundancy to limit the effects of information flooding types of denial of service attacks. (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
uname -a

pfexec dladm set-linkprop -p en_1000fdx_cap=1 net0

dladm show-linkprop net0 | egrep "LINK|en_" | sort|uniq
LINK     PROPERTY        PERM VALUE        EFFECTIVE    DEFAULT   POSSIBLE net0     en_1000fdx_cap  rw   1            1            1         1,0
net0     en_1000hdx_cap  r-   0            0            0         1,0
net0     en_100fdx_cap   rw   1            1            1         1,0
net0     en_100hdx_cap   rw   1            1            1         1,0
net0     en_10fdx_cap    rw   1            1            1         1,0
net0     en_10gfdx_cap   --   --           --           0         1,0
net0     en_10hdx_cap    rw   1            1            1         1,0

pfexec dladm set-linkprop -p speed-duplex=1g-f,100m-f net0

dladm show-linkprop -p speed-duplex net0
LINK     PROPERTY        PERM VALUE        EFFECTIVE    DEFAULT   POSSIBLE net0     speed-duplex    rw   1g-f,100m-f  1g-f,100m-f  1g-f,     1g-f,100m-f,
                                                        100m-f,   100m-h,10m-f,
                                                        100m-h,   10m-h
                                                        10m-f,
                                                        10m-h
:
CIS_COMMANDS

setting 1.214 all review 'SOL-11.1-100030 The systems physical devices must not be assigned to non-global zones. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
zonename

pfexec zonecfg -z [zone] delete device [device]
:
CIS_COMMANDS

setting 1.217 all review 'SOL-11.1-120410 The operating system must monitor for unauthorized connections of mobile devices to organizational information systems. (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
zonename

uname –v

pfedit /etc/system

pfedit /etc/system.d/USB:MassStorage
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
