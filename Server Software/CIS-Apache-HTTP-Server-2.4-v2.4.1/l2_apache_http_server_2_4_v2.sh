#!/usr/bin/env bash
# CIS Apache HTTP Server 2.4 Benchmark v2.4.1 - Level 2
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l2_apache_http_server_2_4_v2.sh                          list the settings, change nothing
#   ./l2_apache_http_server_2_4_v2.sh --show                   list them with their commands
#   sudo ./l2_apache_http_server_2_4_v2.sh --apply             run every "ready" setting
#   sudo ./l2_apache_http_server_2_4_v2.sh --apply --only ID   run one setting, also a "review" one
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
        echo "This script is for Apache HTTP Server 2.4, but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/l2_apache_http_server_2_4_v2-$(date +%Y%m%d-%H%M%S).log"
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

TOTAL=12; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 5.5 all review 'Ensure the Default CGI Content printenv Script Is Removed (Manual)' 'CIS marks it as Manual; it has alternatives or conditions; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
rm $APACHE_PREFIX/cgi-bin/printenv
:
CIS_COMMANDS

setting 5.6 all review 'Ensure the Default CGI Content test-cgi Script Is Removed (Manual)' 'CIS marks it as Manual; it has alternatives or conditions; it uses a value that you have to set first' <<'CIS_COMMANDS'
set -e
rm $APACHE_PREFIX/cgi-bin/test-cgi
:
CIS_COMMANDS

setting 5.7 all review 'Ensure HTTP Request Methods Are Restricted (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
Limit HTTP methods to standard methods. Note: Does not limit TRACE <LimitExcept GET POST OPTIONS>
    Require all denied
</LimitExcept>
:
CIS_COMMANDS

setting 5.13 all review 'Ensure Access to Inappropriate File Extensions Is Restricted (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it has a placeholder to fill in; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
find */htdocs -type f -name '*.*' | awk -F. '{print $NF }' | sort -u

# Block all files by default, unless specifically allowed.
<FilesMatch "^.*$">
    Require all denied
</FilesMatch>

# Allow files with specifically approved file extensions
# Such as (css, htm; html; js; pdf; txt; xml; xsl; ...),
images (gif; ico; jpeg; jpg; png; ...), multimedia
<FilesMatch "^.*\.(css|html?|js|pdf|txt|xml|xsl|gif|ico|jpe?g|png)$">
    Require all granted
</FilesMatch>
:
CIS_COMMANDS

setting 8.3 all review 'Ensure All Default Apache Content Is Removed (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it has a placeholder to fill in; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
# Fancy directory listings
#Include conf/extra/httpd-autoindex.conf

# We include the /icons/ alias for FancyIndexed directory listings. If
you do not use FancyIndexing, you may comment this out.
#
#Alias /icons/ "/var/www/icons/"
#<Directory "/var/www/icons">
Options Indexes MultiViews FollowSymLinks
AllowOverride None
# Order allow,deny
# Allow from all
#</Directory>
:
CIS_COMMANDS

setting 11.1 all review 'Ensure SELinux Is Enabled in Enforcing Mode (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
setenforce 1
:
CIS_COMMANDS

setting 11.2 all review 'Ensure Apache Processes Run in the httpd_t Confined Context (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
ls -alZ /usr/sbin/httpd /usr/sbin/httpd.* /usr/sbin/apachectl
-rwxr-xr-x. root root system_u:object_r:initrc_exec_t:s0 /usr/sbin/apachectl
-rwxr-xr-x. root root system_u:object_r:httpd_exec_t:s0 /usr/sbin/httpd
-rwxr-xr-x. root root system_u:object_r:httpd_exec_t:s0 /usr/sbin/httpd.worker -rwxr-xr-x. root root system_u:object_r:httpd_exec_t:s0 /usr/sbin/httpd.event

chcon -t initrc_exec_t /usr/sbin/apachectl
chcon -t httpd_exec_t /usr/sbin/httpd /usr/sbin/httpd.*

### Check the Policy
semanage fcontext -l | fgrep 'apachectl'
/usr/sbin/apachectl regular file system_u:object_r:initrc_exec_t:s0
semanage fcontext -l | fgrep '/usr/sbin/httpd'
/usr/sbin/httpd regular file system_u:object_r:httpd_exec_t:s0 /usr/sbin/httpd.worker regular file system_u:object_r:httpd_exec_t:s0 /usr/sbin/httpd.event regular file system_u:object_r:httpd_exec_t:s0
### Add to the policy, if not present
semanage fcontext -f -- -a -t httpd_exec_t '/usr/sbin/httpd'
semanage fcontext -f -- -a -t httpd_exec_t '/usr/sbin/httpd.worker'
semanage fcontext -f -- -a -t httpd_exec_t '/usr/sbin/httpd.event'
semanage fcontext -f -- -a -t initrc_exec_t /usr/sbin/apachectl
### Restore the file labeling accord to the SELinux policy
restorecon -v /usr/sbin/httpd /usr/sbin/httpd.* /usr/sbin/apachectl
:
CIS_COMMANDS

setting 11.3 all ready 'Ensure the httpd_t Type is Not in Permissive Mode (Automated)' '' <<'CIS_COMMANDS'
set -e
semanage permissive -d httpd_t
:
CIS_COMMANDS

setting 11.4 all review 'Ensure Only the Necessary SELinux Booleans are Enabled (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
setsebool -P httpd_enable_cgi off
getsebool httpd_enable_cgi
httpd_enable_cgi --> off
:
CIS_COMMANDS

setting 12.1 all review 'Ensure the AppArmor Framework Is Enabled (Automated)' 'it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
apt-get install apparmor
apt-get install libapache2-mod-apparmor

/etc/init.d/apparmor start
:
CIS_COMMANDS

setting 12.2 all review 'Ensure the Apache AppArmor Profile Is Configured Properly (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
service apache2 stop

aa-autodep apache2
Writing updated profile for /usr/sbin/apache2.

aa-complain apache2
Setting /usr/sbin/apache2 to complain mode.

service apache2 start

aa-logprof

apparmor_parser -r /etc/apparmor.d/usr.sbin.apache2

tail -f /var/log/syslog

aa-enforce /usr/sbin/apache2
/etc/init.d/apparmor reload
:
CIS_COMMANDS

setting 12.3 all review 'Ensure Apache AppArmor Profile is in Enforce Mode (Automated)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
aa-enforce apache2
Setting /usr/sbin/apache2 to enforce mode.

service apache2 stop
 * Stopping web server apache2
service apache2 status
 * apache2 is not running

service apache2 start
 * Starting web server apache2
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
