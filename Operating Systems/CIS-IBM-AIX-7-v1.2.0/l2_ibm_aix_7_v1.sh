#!/usr/bin/env bash
# CIS IBM AIX 7 Benchmark v1.2.0 - Level 2
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l2_ibm_aix_7_v1.sh                          list the settings, change nothing
#   ./l2_ibm_aix_7_v1.sh --show                   list them with their commands
#   sudo ./l2_ibm_aix_7_v1.sh --apply             run every "ready" setting
#   sudo ./l2_ibm_aix_7_v1.sh --apply --only ID   run one setting, also a "review" one
#
# Other options: --profile server|workstation|master|worker|edge, --skip ID, --force (ignore the system check)
# Read the commands and test on a virtual machine first.

APPLY=0; SHOW=0; FORCE=0; PROFILE=""; ONLY=" "; SKIP=" "
NEED_ROOT=1; WANT_SYSTEM='AIX'; WANT_ID=''; WANT_VERSION='7'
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
        echo "This script is for IBM AIX 7, but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/l2_ibm_aix_7_v1-$(date +%Y%m%d-%H%M%S).log"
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

TOTAL=11; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 2.2 all review 'Ensure Trusted Execution Path is enabled' 'part of it is file content or output, not a command; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
# First disable both TE and TEP
trustchk -p TE=OFF TEP=OFF
# Set the secure TEP variable
trustchk -p TEP=${SecurePath}
Enable TE and TEP
trustchk -p TE=ON TEP=ON
:
CIS_COMMANDS

setting 3.3 all review 'Ensure there are no system '\''default group'\'' writable files (objects)' 'the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
find -L / \( -fstype jfs -o -fstype jfs2 \) -type f -perm -g+w -ls
:
CIS_COMMANDS

setting 4.2.4 all review 'Ensure all entries in /etc/hosts.equiv are removed' 'a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
sed '/^\s*$/d; s/^\(\s*[^#].*\)/#\1/' /etc/hosts.equiv > /etc/hosts.equiv.work
mv hosts.equiv.work hosts.equiv
chown root:system /etc/hosts.equiv
chmod 644 /etc/hosts.equiv
:
CIS_COMMANDS

setting 4.2.5 all ready 'Ensure that host based authentication files are not present' '' <<'CIS_COMMANDS'
set -e
find / \( -fstype jfs -o -fstype jfs2 \) -name ".netrc" -exec rm {} \;
find / \( -fstype jfs -o -fstype jfs2 \) -name ".rhosts" -exec rm {} \;
find / \( -fstype jfs -o -fstype jfs2 \) -name ".shosts" -exec rm {} \;
:
CIS_COMMANDS

setting 4.3.2.7 all ready 'Ensure multicast routing is not in use' '' <<'CIS_COMMANDS'
#!/usr/bin/ksh
DAEMONS="mrouted"
for l_daemon in $DAEMONS;
do
  /usr/sbin/chrctcp -d $l_daemon
  /usr/bin/stopsrc -s $l_daemon
done
CIS_COMMANDS

setting 4.6.3.15 all review 'Ensure sshd PermitRootLogin is disabled' 'a long script had wrapped lines; part of it is file content or output, not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/usr/bin/ksh
PREFERRED_SETTING="no"
umask 077
set $(/usr/bin/egrep "^PermitRootLogin" /etc/ssh/sshd_config)
echo $?
if [[ ! -z $1 ]]; then
  #  Look for a setting and change to no if anything else
  if [[ $2 != ${PREFERRED_SETTING} ]]; then
    sed "s/^PermitRootLogin \{1\}[^ ]\{1,\}/PermitRootLogin ${PREFERRED_SETTING}/" /etc/ssh/sshd_config >/tmp/sshd_config.$$
  fi
else
  #  Look for a comment and append
  sed "/^# \{0,\}PermitRootLogin/ a\^JPermitRootLogin ${PREFERRED_SETTING}/" /etc/ssh/sshd_config  >/tmp/sshd_config.$$
fi
if [[ -e /tmp/sshd_config.$$ ]]; then
  diff -u /tmp/sshd_config.$$  /etc/ssh/sshd_config
  rm /tmp/sshd_config.$$
elif
  # Verify setting is specified
  /usr/bin/egrep "^PermitRootLogin" /etc/ssh/sshd_config >>/dev/null
  if [[ $? -ne 0 ]]; then
    print "PermitRootLogin ${PREFERRED_SETTING}" >> /etc/ssh/sshd_config
  fi
fi

stopsrc -s sshd
sleep 5
startsrc -s sshd
CIS_COMMANDS

setting 4.7.6 all review 'Unattended terminal session timeout is 900 seconds (or less) - readonly' 'part of it is file content or output, not a command; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
TMOUT=120
TMOUT=900
TIMEOUT=900
readonly TMOUT TIMEOUT
:
CIS_COMMANDS

setting 5.2.2 all ready 'Ensure minimum password age is configured' '' <<'CIS_COMMANDS'
set -e
chsec -f /etc/security/user -s default -a minage=1
:
CIS_COMMANDS

setting 8.1.1 all review 'Ensure /audit filesystem has been created and configured' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
chsec -f /usr/lib/security/mkuser.default -s user -a auditclasses=general,SRC,cron,tcpip

crontab -e
:
CIS_COMMANDS

setting 8.1.2 all review 'Ensure Audit bin(ary) audit event collection is configured' 'a command was rejoined from several lines; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
chsec -f /usr/lib/security/mkuser.default -s user -a auditclasses=general,SRC,cron,tcpip

crontab -e
:
CIS_COMMANDS

setting 8.2.2 all review 'Ensure syslog is configured to send logs to a remote log host' 'a command was rejoined from several lines; it has a placeholder to fill in; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
printf "auth.info\t\t@<IP address of remote syslog server>" >> /etc/syslog.conf

printf "*.info;auth.none\t@<IP address of remote syslog server>\n" >> /etc/syslog.conf

refresh -s syslogd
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
