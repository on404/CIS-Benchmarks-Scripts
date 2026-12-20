#!/usr/bin/env bash
# CIS ISC BIND DNS Server 9.11 Benchmark v1.0.0 (archived) - Level 2
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l2_isc_bind_dns_server_9_11_v1.sh                          list the settings, change nothing
#   ./l2_isc_bind_dns_server_9_11_v1.sh --show                   list them with their commands
#   sudo ./l2_isc_bind_dns_server_9_11_v1.sh --apply             run every "ready" setting
#   sudo ./l2_isc_bind_dns_server_9_11_v1.sh --apply --only ID   run one setting, also a "review" one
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
        echo "This script is for ISC BIND DNS Server 9.11, but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/l2_isc_bind_dns_server_9_11_v1-$(date +%Y%m%d-%H%M%S).log"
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

TOTAL=13; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 2.9 server review 'Isolate BIND with chroot'\''ed Subdirectory (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl stop named.service
yum install bind-chroot

systemctl start named.service
:
CIS_COMMANDS

setting 8.1 server ready 'Install the Haveged Package for Enhanced Entropy (Automated)' '' <<'CIS_COMMANDS'
set -e
yum install haveged
systemctl enable haveged
systemctl start haveged
:
CIS_COMMANDS

setting 8.2 server review 'Ensure Signing Keys are Generated with a Secure Algorithm (Automated)' 'it has a placeholder to fill in; it uses example details, such as a company name or email, to replace with your own' <<'CIS_COMMANDS'
set -e
dnssec-keygen -a RSASHA256 -b 2048 example.com
dnssec-keygen -a ECDSAP384SHA384 cisecurity.org
:
CIS_COMMANDS

setting 8.3 server review 'Ensure Any Signing Keys using RSA Have a Length of 2048 or Greater (Automated)' 'it has a placeholder to fill in; it uses example details, such as a company name or email, to replace with your own' <<'CIS_COMMANDS'
set -e
dnssec-keygen -a RSASHA256 -b 2048 example.com
dnssec-keygen -a ECDSAP384SHA384 cisecurity.org
:
CIS_COMMANDS

setting 8.4 server review 'Restrict Access to Zone and Key Signing Keys (Automated)' 'it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
chmod  -R g-w,o-rwX $KEYDIR
:
CIS_COMMANDS

setting 8.6 server review 'Ensure Full Digital Chain of Trust can be Validated (Automated)' 'part of it is file content or output, not a command; it has a placeholder to fill in; it uses example details, such as a company name or email, to replace with your own' <<'CIS_COMMANDS'
set -e
dnssec-dsfromkey -a SHA-256 Kexample.com.+013+09798.key
example.com. IN DS 9798 13 2 D9AA106E44 . . .
:
CIS_COMMANDS

setting 8.7 server review 'Ensure Signing Keys are Unique (Automated)' 'it has a placeholder to fill in; it uses example details, such as a company name or email, to replace with your own; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
dnssec-keygen -a ECDSAP256SHA256 example.org
:
CIS_COMMANDS

setting 8.8 server review 'Ensure Zones are Signed with NSEC or NSEC3 (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; it uses example details, such as a company name or email, to replace with your own; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
dig @127.0.0.1 example.org AXFR | grep -w 'NSEC'
example.org. 86400 IN NSEC www.example.org. A NS SOA RRSIG NSEC DNSKEY TYPE65534
example.org. 86400 IN RRSIG  NSEC 8 2 86400 20200325222408 20200224212408 4236
. . .

rndc signing -nsec3param 1 0 10  auto example.org
nsec3param request queued
<wait, check the named logs to ensure the zone has been re-signed>
. . .
zone example.org/IN (signed): sending notifies (serial 2020031005)
. . .
dig @127.0.0.1 example.org AXFR +onesoa | grep NSEC
example.org. 0 IN RRSIG  NSEC3PARAM 8 2 0 20200422125535 20200323125407 42363 example.org. CCHlbQud0W2XrNlmYHO. . . Kg7ltg== example.org. 0 IN NSEC3PARAM 1 0 10 74139101AD2E623E
. . .
:
CIS_COMMANDS

setting 9.6 server review 'Ensure Signing Keys are Scheduled to be Replaced Periodically (Automated)' 'it has a placeholder to fill in; it uses example details, such as a company name or email, to replace with your own; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
dnssec-keygen -a ED25519 example.org
dnssec-keygen -a ED25519 -f KSK example.org

dnssec-settime -I +30d -D +60d  Kexample.org.+013+46651.key
:
CIS_COMMANDS

setting 10.1 server review 'Ensure SELinux Is Enabled in Enforcing Mode (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
setenforce 1
:
CIS_COMMANDS

setting 10.2 server review 'Ensure BIND Processes Run in the named_t Confined Context Type (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
ls -Z  /usr/sbin/named /usr/sbin/named-checkconf /usr/sbin/unbound-anchor
          system_u:object_r:named_exec_t:s0 /usr/sbin/named system_u:object_r:named_checkconf_exec_t:s0 /usr/sbin/named-checkconf
          system_u:object_r:named_exec_t:s0 /usr/sbin/unbound-anchor

chcon -t named_exec_t /usr/sbin/named /usr/sbin/unbound-anchor
chcon -t named_checkconf_exec_t /usr/sbin/named-checkconf

### Check the Policy
semanage fcontext -l | grep '/usr/sbin/named*'
/usr/sbin/named            regular file system_u:object_r:named_exec_t:s0 /usr/sbin/named-checkconf  regular file system_u:object_r:named_checkconf_exec_t:
s0
semanage fcontext -l | grep /usr/sbin/unbound-anchor
/usr/sbin/unbound-anchor   regular file system_u:object_r:named_exec_t:s0
### Add to the policy, if not present
semanage fcontext --add -f f -t named_exec_t /usr/sbin/named
semanage fcontext --add -f f -t named_exec_t /usr/sbin/unbound-anchor
semanage fcontext --add -f f -t named_checkconf_exec_t /usr/sbin/named-checkconf
### Restore the file labeling accord to the SELinux policy
restorecon -v /usr/sbin/named /usr/sbin/named-checkconf /usr/sbin/unbound-anchor
:
CIS_COMMANDS

setting 10.3 server ready 'Ensure the named_t Process Type is Not in Permissive Mode (Automated)' '' <<'CIS_COMMANDS'
set -e
semanage permissive -d named_t
:
CIS_COMMANDS

setting 10.4 server ready 'Ensure Only the Necessary SELinux Booleans are Enabled (Automated)' '' <<'CIS_COMMANDS'
set -e
setsebool -P named_tcp_bind_http_port off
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
