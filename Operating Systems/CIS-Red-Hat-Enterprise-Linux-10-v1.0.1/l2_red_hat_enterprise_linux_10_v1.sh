#!/usr/bin/env bash
# CIS Red Hat Enterprise Linux 10 Benchmark v1.0.1 - Level 2
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l2_red_hat_enterprise_linux_10_v1.sh                          list the settings, change nothing
#   ./l2_red_hat_enterprise_linux_10_v1.sh --show                   list them with their commands
#   sudo ./l2_red_hat_enterprise_linux_10_v1.sh --apply             run every "ready" setting
#   sudo ./l2_red_hat_enterprise_linux_10_v1.sh --apply --only ID   run one setting, also a "review" one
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
        echo "This script is for Red Hat Enterprise Linux 10, but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/l2_red_hat_enterprise_linux_10_v1-$(date +%Y%m%d-%H%M%S).log"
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

TOTAL=72; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 1.1.1.6 all review 'Ensure overlay kernel module is not available (Automated)' 'it can stop Snap packages or Docker from working' <<'CIS_COMMANDS'
set -e
modprobe -r overlay 2>/dev/null || true
rmmod overlay 2>/dev/null || true

printf '%s\n' "" "install overlay /bin/false" >> /etc/modprobe.d/60-overlay.conf

printf '%s\n' "" "blacklist overlay" >> /etc/modprobe.d/60-overlay.conf
:
CIS_COMMANDS

setting 1.1.1.7 all review 'Ensure squashfs kernel module is not available (Automated)' 'it can stop Snap packages or Docker from working' <<'CIS_COMMANDS'
set -e
modprobe -r squashfs 2>/dev/null || true
rmmod squashfs 2>/dev/null || true

printf '%s\n' "" "install squashfs /bin/false" >> /etc/modprobe.d/60-squashfs.conf

printf '%s\n' "" "blacklist squashfs" >> /etc/modprobe.d/60-squashfs.conf
:
CIS_COMMANDS

setting 1.1.1.8 all ready 'Ensure udf kernel module is not available (Automated)' '' <<'CIS_COMMANDS'
set -e
modprobe -r udf 2>/dev/null || true
rmmod udf 2>/dev/null || true

printf '%s\n' "" "install udf /bin/false" >> /etc/modprobe.d/60-udf.conf

printf '%s\n' "" "blacklist udf" >> /etc/modprobe.d/60-udf.conf
:
CIS_COMMANDS

setting 1.1.1.9 workstation ready 'Ensure firewire-core kernel module is not available (Automated)' '' <<'CIS_COMMANDS'
set -e
modprobe -r firewire-core 2>/dev/null || true
rmmod firewire-core 2>/dev/null || true

printf '%s\n' "" "install firewire-core /bin/false" >> /etc/modprobe.d/60-firewire-core.conf

printf '%s\n' "" "blacklist firewire-core" >> /etc/modprobe.d/60-firewire-core.conf
:
CIS_COMMANDS

setting 1.1.1.10 workstation review 'Ensure usb-storage kernel module is not available (Automated)' 'USB drives stop working' <<'CIS_COMMANDS'
set -e
modprobe -r usb-storage 2>/dev/null || true
rmmod usb-storage 2>/dev/null || true

printf '%s\n' "" "install usb_storage /bin/false" >> /etc/modprobe.d/60-usb-storage.conf

printf '%s\n' "" "blacklist usb_storage" >> /etc/modprobe.d/60-usb-storage.conf
:
CIS_COMMANDS

setting 1.2.1.5 all review 'Ensure weak dependencies are configured (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   if grep -Pq '^install_weak_deps' /etc/dnf/dnf.conf; then
      sed -i 's/^install_weak_deps\s*=\s*.*/install_weak_deps=0/' /etc/dnf/dnf.conf
   else
      printf '%s\n' "" "install_weak_deps=0" >> /etc/dnf/dnf.conf
   fi
}
CIS_COMMANDS

setting 1.3.1.5 all review 'Ensure the SELinux mode is enforcing (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited; it restarts the computer or removes data' <<'CIS_COMMANDS'
set -e
touch /.autorelabel

reboot

setenforce 1
:
CIS_COMMANDS

setting 1.3.1.6 all review 'Ensure no unconfined services exist (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; it has alternatives or conditions; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
Example SELinux policy configuration for allowing access to specific actions and resources for a service
module my_service 1.0;
require {
    type my_service_t;
    type system_resource_t;
    class file { read write execute };
    class dir { read write add_name };
    class tcp_socket name_connect;
}
allow my_service_t system_resource_t:file { read write execute }; # Allow my_service_t to read, write, and execute files with the system_resource_t context
allow my_service_t system_resource_t:dir { read write add_name }; # Allow my_service_t to read and write to directories with the system_resource_t context
allow my_service_t system_resource_t:tcp_socket name_connect; # Allow my_service_t to establish TCP connections

checkmodule -M -, -o service_allowlist_policy.mod service_allowlist_policy.te

semodule_package -o service_allowlist_policy.pp -m service_allowlist_policy.mod

semodule -i service_allowlist_policy.pp

chcon -t se service_allowlist_policy /path/to/service_binary
:
CIS_COMMANDS

setting 1.5.3 all ready 'Ensure fs.protected_symlinks is configured (Automated)' '' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_option="fs.protected_symlinks" l_value="1"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Pio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Poi -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Pivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(0|[2-9]|1[0-9]+)/s/^/# /' "$l_file"
   done
}

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
printf '%s\n' "" "fs.protected_symlinks = 1" >> /etc/sysctl.d/60-fs_sysctl.conf

sysctl --system
CIS_COMMANDS

setting 1.8.4 workstation review 'Ensure GDM automount is configured (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it comes with an example to adapt' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_dir="/etc/dconf/profile/"
   [ ! -d "$l_dir" ] && mkdir /etc/dconf/profile/
   ! grep -Psq '^\h*user-db:user\b' "$l_dir/user" && \
   printf '%s\n' "" "user-db:user" >> "$l_dir/user"
   ! grep -Psq '^\h*system-db:local\b' "$l_dir/user" && \
   sed -ri '/^\s*user-db:user/a system-db:local' "$l_dir/user"
}

[ ! -d "/etc/dconf/db/local.d/locks/" ] && mkdir -p /etc/dconf/db/local.d/locks/

printf '%s\n' "" "/org/gnome/desktop/media-handling/automount" \
"/org/gnome/desktop/media-handling/automount-open" >> \
/etc/dconf/db/local.d/locks/60-media-automount

#!/usr/bin/env bash
{
   f_key_file_fix()
   {
      while IFS= read -r -d $'\0' l_file; do
         grep -Psiq -- "^\h*$l_parameter$l_value(\b|\h*$)" "$l_file" && \
         sed -ri '/^\s*'"$l_parameter"'/s/^/# /g' "$l_file"
      done < <(find /etc/dconf/db -mindepth 2 -maxdepth 2 -type f -print0)
   }
   l_parameter="automount=" l_value="true"; f_key_file_fix
   l_parameter="automount-open=" l_value="true"; f_key_file_fix
}

#!/usr/bin/env bash
{
   l_file="/etc/dconf/db/local.d/60-media-automount"
   a_keyfile=("[org/gnome/desktop/media-handling]" "automount=false" "automount-open=false")
   if grep -Psq -- '^\h*\[org\/gnome\/desktop\/media-handling\]' "$l_file";
then
      ! grep -Psiq -- '^\h*automount-open=false\b' "$l_file" && \
      sed -ri '/^\s*\[org\/gnome\/desktop\/media-handling\]/a automount-open=false' "$l_file"
      ! grep -Psiq -- '^\h*automount=false\b' "$l_file" && \
      sed -ri '/^\s*\[org\/gnome\/desktop\/media-handling\]/a automount=false' "$l_file"
      grep -Psiq -- '^\h*automount=true\b' "$l_file" && \
      sed -ri 's/^\s*(automount=)(true).*$/\1fales/' "$l_file"
      grep -Psiq -- '^\h*automount-open=true\b' "$l_file" && \
      sed -ri 's/^\s*(automount-open=)(true).*$/\1fales/' "$l_file"
   else
      printf '%s\n' "" "${a_keyfile[@]}" >> "$l_file"
   fi
}

dconf update
CIS_COMMANDS

setting 1.8.6 all review 'Ensure Xwayland is configured (Automated)' 'part of it is file content or output, not a command; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
GDM configuration storage
[daemon]
WaylandEnable=false
[security]
[xdmcp]
[chooser]
[debug]
# Uncomment the line below to turn on debugging
#Enable=true
:
CIS_COMMANDS

setting 2.1.1 workstation review 'Ensure autofs services are not in use (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop autofs.service
dnf remove autofs

systemctl stop autofs.service
systemctl mask autofs.service
:
CIS_COMMANDS

setting 2.1.2 workstation review 'Ensure avahi daemon services are not in use (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop avahi-daemon.socket avahi-daemon.service
dnf remove avahi

systemctl stop avahi-daemon.socket avahi-daemon.service
systemctl mask avahi-daemon.socket avahi-daemon.service
:
CIS_COMMANDS

setting 2.1.3 all review 'Ensure cockpit web services are not in use (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop cockpit.socket cockpit.service
dnf remove cockpit-ws

systemctl stop cockpit.socket cockpit.service
systemctl mask cockpit.socket cockpit.service
:
CIS_COMMANDS

setting 2.1.19 server review 'Ensure GNOME Display Manager is removed (Automated)' 'it restarts the computer or removes data' <<'CIS_COMMANDS'
set -e
dnf groupinstall -y "Minimal Install"

dnf groupremove -y "Server with GUI"

dnf groupinstall -y "Server"

reboot
:
CIS_COMMANDS

setting 2.1.20 server review 'Ensure X window server services are not in use (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
dnf remove xorg-x11-server-Xwayland
:
CIS_COMMANDS

setting 2.2.2 all review 'Ensure ldap client is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
dnf remove openldap-clients
:
CIS_COMMANDS

setting 3.1.3 workstation review 'Ensure bluetooth services are not in use (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop bluetooth.service
dnf remove bluez

systemctl stop bluetooth.service
systemctl mask bluetooth.service
:
CIS_COMMANDS

setting 3.3.1.1 server review 'Ensure net.ipv4.ip_forward is configured (Automated)' 'it stops this computer from passing on network traffic, which Docker and virtual machines need' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_option="net.ipv4.ip_forward" l_value="0"
   l_grep="${l_option//./(\\.|\\/)}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   l_ufw_file="$([ -f /etc/default/ufw ] && \
   awk -F= '/^\s*IPT_SYSCTL=/ {print $2}' /etc/default/ufw)"
   [ -f "$(readlink -e "$l_ufw_file")" ] && \
   a_files+=("$l_ufw_file"); a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Pio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      grep -Poi -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Pivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '/^\s*'"$l_grep"'\s*=\s*(1[0-9]*)/s/^/# /' "$l_file"
   done
}

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
printf '%s\n' "" "net.ipv4.ip_forward = 0" >> /etc/sysctl.d/60-ipv4_sysctl.conf

sysctl --system
CIS_COMMANDS

setting 5.3.2.1.3 all review 'Ensure password failed attempts lockout includes root account (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   for l_pam_file in system-auth password-auth; do
     l_authselect_file="/etc/authselect/$(head -1 /etc/authselect/authselect.conf | grep 'custom/')/$l_pam_file"
     sed -ri 's/(^\s*auth\s+(.*)\s+pam_faillock\.so.*)(\s+even_deny_root)(.*$)/\1\4/' "$l_authselect_file"
     sed -ri 's/(^\s*auth\s+(.*)\s+pam_faillock\.so.*)(\s+root_unlock_time\s*=\s*\S+)(.*$)/\1\4/' "$l_authselect_file"
   done
   authselect apply-changes
}
CIS_COMMANDS

setting 5.4.1.2 all review 'Ensure minimum password days is configured (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; it comes with an example to adapt; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
chage --mindays <N> <user>

awk -F: '($2~/^\$.+\$/) {if($4 < 1)system ("chage --mindays 1 " $1)}' /etc/shadow
:
CIS_COMMANDS

setting 6.3.1.1 all ready 'Ensure auditd packages are installed (Automated)' '' <<'CIS_COMMANDS'
set -e
dnf install audit audit-libs
:
CIS_COMMANDS

setting 6.3.1.2 all review 'Ensure auditing for processes that start prior to auditd is enabled (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
grubby --update-kernel ALL --args 'audit=1'
:
CIS_COMMANDS

setting 6.3.1.3 all review 'Ensure audit_backlog_limit is configured (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; it comes with an example to adapt; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
grubby --update-kernel ALL --args 'audit_backlog_limit=<BACKLOG SIZE>'

grubby --update-kernel ALL --args 'audit_backlog_limit=8192'
:
CIS_COMMANDS

setting 6.3.1.4 all ready 'Ensure auditd service is enabled and active (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl unmask auditd
systemctl enable auditd
systemctl start auditd
:
CIS_COMMANDS

setting 6.3.3.1 all review 'Ensure modification of the /etc/sudoers file is collected (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
printf '%s\n' "
-a always,exit -F arch=b64 -S all -F path=/etc/sudoers -F perm=wa -F key=scope
-a always,exit -F arch=b64 -S all -F dir=/etc/sudoers.d -F perm=wa -F key=scope
" >> /etc/audit/rules.d/50-scope.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 6.3.3.2 all review 'Ensure actions as another user are always logged (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
printf "
-a always,exit -F arch=b64 -C euid!=uid -F auid!=unset -S execve -k user_emulation
" >> /etc/audit/rules.d/50-user_emulation.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 6.3.3.3 all review 'Ensure events that modify the sudo log file are collected (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
printf "
-a always,exit -F arch=b64 -S all -F path=/var/log/sudo.log -F perm=wa -F key=sudo_log_file
" >> /etc/audit/rules.d/50-sudo.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 6.3.3.4 all review 'Ensure events that modify date and time information are collected (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
printf "
-a always,exit -F arch=b64 -S adjtimex,settimeofday -k time-change
-a always,exit -F arch=b64 -S clock_settime -F a0=0x0 -k time-change
" >> /etc/audit/rules.d/50-time-change.rules

printf "
-a always,exit -F arch=b64 -S all -F path=/etc/localtime -F perm=wa -F key=time-change
" >> /etc/audit/rules.d/50-local-time-change.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 6.3.3.5 all review 'Ensure events that modify sethostname and setdomainname are collected (Automated)' 'part of it is file content or output, not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
printf "
-a always,exit -F arch=b64 -S sethostname,setdomainname -k system-locale
" >> /etc/audit/rules.d/50-system_locale.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 6.3.3.6 all review 'Ensure events that modify /etc/issue and /etc/issue.net are collected (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
printf "
-a always,exit -F arch=b64 -S all -F path=/etc/issue -F perm=wa -F key=system-locale
-a always,exit -F arch=b64 -S all -F path=/etc/issue.net -F perm=wa -F key=system-locale
" >> /etc/audit/rules.d/50-etc_issue_system_locale.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 6.3.3.7 all review 'Ensure events that modify /etc/hosts and /etc/hostname are collected (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
printf "
-a always,exit -F arch=b64 -S all -F path=/etc/hosts -F perm=wa -F key=system-locale
-a always,exit -F arch=b64 -S all -F path=/etc/hostname -F perm=wa -F key=system-locale
" >> /etc/audit/rules.d/50-etc_host_system_locale.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 6.3.3.8 all review 'Ensure events that modify /etc/sysconfig/network and /etc/NetworkManager/system-connections/ are collected (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
printf "
-a always,exit -F arch=b64 -S all -F path=/etc/sysconfig/network -F perm=wa -F key=system-locale
-a always,exit -F arch=b64 -S all -F dir=/etc/NetworkManager/system-connections/ -F perm=wa -F key=system-locale
" >> /etc/audit/rules.d/50-etc_sysconfig_system_locale.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 6.3.3.9 all review 'Ensure events that modify /etc/NetworkManager directory are collected (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
printf "
-a always,exit -F arch=b64 -S all -F dir=/etc/NetworkManager/ -F perm=wa -F key=system-locale
" >> /etc/audit/rules.d/50-etc_NetworkManager_system_locale.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 6.3.3.10 all review 'Ensure use of privileged commands are collected (Automated)' 'a long script had wrapped lines; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
  UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
  AUDIT_RULE_FILE="/etc/audit/rules.d/50-privileged.rules"
  NEW_DATA=()
  for PARTITION in $(findmnt -n -l -k -it $(awk '/nodev/ { print $2 }' /proc/filesystems | paste -sd,) | grep -Pv "noexec|nosuid" | awk '{print $1}'); do
    readarray -t DATA < <(find "${PARTITION}" -xdev -perm /6000 -type f | awk -v UID_MIN=${UID_MIN} '{print "-a always,exit -F arch=b64 -S all -F path=" $1 " -F perm=x -F auid>="UID_MIN" -F auid!=unset -k privileged" }')
      for ENTRY in "${DATA[@]}"; do
        NEW_DATA+=("${ENTRY}")
      done
  done
  readarray &> /dev/null -t OLD_DATA < "${AUDIT_RULE_FILE}"
  COMBINED_DATA=( "${OLD_DATA[@]}" "${NEW_DATA[@]}" )
  printf '%s\n' "${COMBINED_DATA[@]}" | sort -u > "${AUDIT_RULE_FILE}"
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.3.3.11 all review 'Ensure unsuccessful file access attempts are collected (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
printf "
-a always,exit -F arch=b64 -S creat,open,openat,truncate,ftruncate -F exit=-EACCES -F auid>=1000 -F auid!=unset -k access
-a always,exit -F arch=b64 -S creat,open,openat,truncate,ftruncate -F exit=-EPERM -F auid>=1000 -F auid!=unset -k access
" >> /etc/audit/rules.d/50-access.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 6.3.3.12 all review 'Ensure events that modify /etc/group information are collected (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
printf "
-a always,exit -F arch=b64 -S all -F path=/etc/group -F perm=wa -F key=identity
" >> /etc/audit/rules.d/50-identity.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 6.3.3.13 all review 'Ensure events that modify /etc/passwd information are collected (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
printf "
-a always,exit -F arch=b64 -S all -F path=/etc/passwd -F perm=wa -F key=identity
" >> /etc/audit/rules.d/50-identity.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 6.3.3.14 all review 'Ensure events that modify /etc/shadow and /etc/gshadow are collected (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
printf "
-a always,exit -F arch=b64 -S all -F path=/etc/gshadow -F perm=wa -F key=identity
-a always,exit -F arch=b64 -S all -F path=/etc/shadow -F perm=wa -F key=identity
" >> /etc/audit/rules.d/50-identity.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 6.3.3.15 all review 'Ensure events that modify /etc/security/opasswd are collected (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
printf "
-a always,exit -F arch=b64 -S all -F path=/etc/security/opasswd -F perm=wa -F key=identity
" >> /etc/audit/rules.d/50-identity.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 6.3.3.16 all review 'Ensure events that modify /etc/nsswitch.conf file are collected (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
printf "
-a always,exit -F arch=b64 -S all -F path=/etc/nsswitch.conf -F perm=wa -F key=identity
" >> /etc/audit/rules.d/50-identity.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 6.3.3.17 all review 'Ensure events that modify /etc/pam.conf and /etc/pam.d/ information are collected (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
printf "
-a always,exit -F arch=b64 -S all -F path=/etc/pam.conf -F perm=wa -F key=identity
-a always,exit -F arch=b64 -S all -F dir=/etc/pam.d -F perm=wa -F key=identity
" >> /etc/audit/rules.d/50-identity.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 6.3.3.18 all review 'Ensure discretionary access control permission modification events chmod,fchmod,fchmodat,fchmodat2 are collected (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
printf "
-a always,exit -F arch=b64 -S chmod,fchmod,fchmodat,fchmodat2 -F auid>=1000 -F auid!=unset -F key=perm_mod
" >> /etc/audit/rules.d/50-perm_mod.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 6.3.3.19 all review 'Ensure discretionary access control permission modification events chown,fchown,lchown,fchownat are collected (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
printf "
-a always,exit -F arch=b64 -S chown,fchown,lchown,fchownat -F auid>=1000 -F auid!=unset -F key=perm_mod
" >> /etc/audit/rules.d/50-perm_mod.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 6.3.3.20 all review 'Ensure discretionary access control permission modification events setxattr,lsetxattr,fsetxattr,removexattr,lremovexattr,fremovexattr collected (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
printf "
-a always,exit -F arch=b64 -S setxattr,lsetxattr,fsetxattr,removexattr,lremovexattr,fremovexattr -F
auid>=1000 -F auid!=unset -F key=perm_mod
" >> /etc/audit/rules.d/50-perm_mod.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 6.3.3.21 all review 'Ensure successful file system mounts are collected (Automated)' 'part of it is file content or output, not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
printf "
-a always,exit -F arch=b64 -S mount -F auid>=1000 -F auid!=unset -k mounts
" >> /etc/audit/rules.d/50-mounts.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 6.3.3.22 all review 'Ensure session initiation information is collected (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
printf "
-a always,exit -F arch=b64 -S all -F path=/var/run/utmp -F perm=wa -F key=session
-a always,exit -F arch=b64 -S all -F path=/var/log/wtmp -F perm=wa -F key=session
-a always,exit -F arch=b64 -S all -F path=/var/log/btmp -F perm=wa -F key=session
" >> /etc/audit/rules.d/50-session.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 6.3.3.23 all review 'Ensure login and logout events are collected (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
printf "
-a always,exit -F arch=b64 -S all -F path=/var/log/lastlog -F perm=wa -F key=logins
-a always,exit -F arch=b64 -S all -F path=/var/run/faillock -F perm=wa -F key=logins
" >> /etc/audit/rules.d/50-login.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 6.3.3.24 all review 'Ensure unlink file deletion events by users are collected (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
printf "
-a always,exit -F arch=b64 -S unlink,unlinkat -F auid>=1000 -F auid!=unset -F key=delete
" >> /etc/audit/rules.d/50-delete.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 6.3.3.25 all review 'Ensure rename file deletion events by users are collected (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
printf "
-a always,exit -F arch=b64 -S rename,renameat,renameat2 -F auid>=1000 -F auid!=unset -F key=delete
" >> /etc/audit/rules.d/50-delete.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 6.3.3.26 all review 'Ensure events that modify the system'\''s Mandatory Access Controls are collected (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
printf "
-a always,exit -F arch=b64 -S all -F path=/etc/selinux -F perm=wa -F key=MAC-policy
-a always,exit -F arch=b64 -S all -F path=/usr/share/selinux -F perm=wa -F key=MAC-policy
" >> /etc/audit/rules.d/50-MAC-policy.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 6.3.3.27 all review 'Ensure successful and unsuccessful attempts to use the chcon command are collected (Automated)' 'part of it is file content or output, not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
printf "
-a always,exit -F arch=b64 -S all -F path=/usr/bin/chcon -F perm=x -F
auid>=1000 -F auid!=unset -k perm_chng
" >> /etc/audit/rules.d/50-perm_chng.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 6.3.3.28 all review 'Ensure successful and unsuccessful attempts to use the setfacl command are collected (Automated)' 'part of it is file content or output, not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
printf "
-a always,exit -F arch=b64 -S all -F path=/usr/bin/setfacl -F perm=x -F
auid>=1000 -F auid!=unset -k perm_chng
" >> /etc/audit/rules.d/50-perm_chng.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 6.3.3.29 all review 'Ensure successful and unsuccessful attempts to use the chacl command are collected (Automated)' 'part of it is file content or output, not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
printf "
-a always,exit -F arch=b64 -S all -F path=/usr/bin/chacl -F perm=x -F
auid>=1000 -F auid!=unset -k perm_chng
" >> /etc/audit/rules.d/50-perm_chng.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 6.3.3.30 all review 'Ensure successful and unsuccessful attempts to use the usermod command are collected (Automated)' 'part of it is file content or output, not a command; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
printf "
-a always,exit -F arch=b64 -S all -F path=/usr/sbin/usermod -F perm=x -F
auid>=1000 -F auid!=unset -k usermod
" >> /etc/audit/rules.d/50-usermod.rules unset

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 6.3.3.31 all review 'Ensure kernel module loading unloading and modification is collected (Automated)' 'part of it is file content or output, not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
printf "
-a always,exit -F arch=b64 -S all -F path=/usr/bin/kmod -F perm=x -F
auid>=1000 -F auid!=unset -k kernel_modules
" >> /etc/audit/rules.d/50-kernel_modules.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 6.3.3.32 all review 'Ensure kernel "init_module" and "finit_module" loading unloading and modification is collected (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
printf "
-a always,exit -F arch=b64 -S init_module,finit_module -F auid>=1000 -F auid!=unset -k kernel_modules
" >> /etc/audit/rules.d/50-kernel_modules.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 6.3.3.33 all review 'Ensure kernel "delete_module" loading unloading and modification is collected (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
printf "
-a always,exit -F arch=b64 -S delete_module -F auid>=1000 -F auid!=unset -k kernel_modules
" >> /etc/audit/rules.d/50-kernel_modules.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 6.3.3.34 all review 'Ensure kernel query_module loading unloading and modification is collected (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
printf "
-a always,exit -F arch=b64 -S query_module -F auid>=1000 -F auid!=unset -k kernel_modules
" >> /etc/audit/rules.d/50-kernel_modules.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 6.3.3.35 all review 'Ensure the audit configuration is loaded regardless of errors (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
printf '%s\n' "" "-c" >> /etc/audit/rules.d/01-initialize.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 6.3.3.36 all review 'Ensure the audit configuration is immutable (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
printf '%s\n' "" "-e 2" >> /etc/audit/rules.d/99-finalize.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 6.3.3.37 all review 'Ensure the running and on disk configuration is the same (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 6.3.4.1 all ready 'Ensure the audit log file directory mode is configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chmod g-w,o-rwx "$(dirname "$(awk -F= '/^\s*log_file\s*/{print $2}' /etc/audit/auditd.conf | xargs)")"
:
CIS_COMMANDS

setting 6.3.4.2 all ready 'Ensure audit log files mode is configured (Automated)' '' <<'CIS_COMMANDS'
set -e
[ -f /etc/audit/auditd.conf ] && find "$(dirname $(awk -F "=" '/^\s*log_file/ {print $2}' /etc/audit/auditd.conf | xargs))" -type f -perm /0137 -exec chmod u-x,g-wx,o-rwx {} +
:
CIS_COMMANDS

setting 6.3.4.3 all ready 'Ensure audit log files owner is configured (Automated)' '' <<'CIS_COMMANDS'
set -e
[ -f /etc/audit/auditd.conf ] && find "$(dirname $(awk -F "=" '/^\s*log_file/ {print $2}' /etc/audit/auditd.conf | xargs))" -type f ! -user root -exec chown root {} +
:
CIS_COMMANDS

setting 6.3.4.4 all ready 'Ensure audit log files group owner is configured (Automated)' '' <<'CIS_COMMANDS'
set -e
find $(dirname $(awk -F"=" '/^\s*log_file\s*=\s*/ {print $2}' /etc/audit/auditd.conf | xargs)) -type f \( ! -group adm -a ! -group root \) -exec chgrp adm {} +

chgrp adm /var/log/audit/

sed -ri 's/^\s*#?\s*log_group\s*=\s*\S+(\s*#.*)?.*$/log_group = adm\1/' /etc/audit/auditd.conf

systemctl restart auditd
:
CIS_COMMANDS

setting 6.3.4.5 all ready 'Ensure audit configuration files mode is configured (Automated)' '' <<'CIS_COMMANDS'
set -e
find /etc/audit/ -type f \( -name '*.conf' -o -name '*.rules' \) -exec chmod u-x,g-wx,o-rwx {} +
:
CIS_COMMANDS

setting 6.3.4.6 all ready 'Ensure audit configuration files owner is configured (Automated)' '' <<'CIS_COMMANDS'
set -e
find /etc/audit/ -type f \( -name '*.conf' -o -name '*.rules' \) ! -user root -exec chown root {} +
:
CIS_COMMANDS

setting 6.3.4.7 all ready 'Ensure audit configuration files group owner is configured (Automated)' '' <<'CIS_COMMANDS'
set -e
find /etc/audit/ -type f \( -name '*.conf' -o -name '*.rules' \) ! -group root -exec chgrp root {} +
:
CIS_COMMANDS

setting 6.3.4.8 all ready 'Ensure audit tools mode is configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chmod go-w /sbin/auditctl /sbin/aureport /sbin/ausearch /sbin/autrace /sbin/auditd /sbin/augenrules
:
CIS_COMMANDS

setting 6.3.4.9 all ready 'Ensure audit tools owner is configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root /sbin/auditctl /sbin/aureport /sbin/ausearch /sbin/autrace /sbin/auditd /sbin/augenrules
:
CIS_COMMANDS

setting 6.3.4.10 all ready 'Ensure audit tools group owner is configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chgrp root /sbin/auditctl /sbin/aureport /sbin/ausearch /sbin/autrace /sbin/auditd /sbin/augenrules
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
