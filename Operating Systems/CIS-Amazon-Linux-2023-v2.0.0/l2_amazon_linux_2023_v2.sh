#!/usr/bin/env bash
# CIS Amazon Linux 2023 Benchmark v2.0.0 - Level 2
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l2_amazon_linux_2023_v2.sh                          list the settings, change nothing
#   ./l2_amazon_linux_2023_v2.sh --show                   list them with their commands
#   sudo ./l2_amazon_linux_2023_v2.sh --apply             run every "ready" setting
#   sudo ./l2_amazon_linux_2023_v2.sh --apply --only ID   run one setting, also a "review" one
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
        echo "This script is for Amazon Linux 2023, but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/l2_amazon_linux_2023_v2-$(date +%Y%m%d-%H%M%S).log"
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

TOTAL=90; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 1.1.1.1 server review 'Ensure overlay kernel module is not available (Automated)' 'it can stop Snap packages or Docker from working' <<'CIS_COMMANDS'
set -e
modprobe -r overlay 2>/dev/null || true
rmmod overlay 2>/dev/null || true

printf '%s\n' "" "install overlay /bin/false" >> /etc/modprobe.d/60-overlay.conf

printf '%s\n' "" "blacklist overlay" >> /etc/modprobe.d/60-overlay.conf
:
CIS_COMMANDS

setting 1.1.1.2 server review 'Ensure squashfs kernel module is not available (Automated)' 'it can stop Snap packages or Docker from working' <<'CIS_COMMANDS'
set -e
modprobe -r squashfs 2>/dev/null || true
rmmod squashfs 2>/dev/null || true

printf '%s\n' "" "install squashfs /bin/false" >> /etc/modprobe.d/60-squashfs.conf

printf '%s\n' "" "blacklist squashfs" >> /etc/modprobe.d/60-squashfs.conf
:
CIS_COMMANDS

setting 1.1.1.3 server ready 'Ensure udf kernel module is not available (Automated)' '' <<'CIS_COMMANDS'
set -e
modprobe -r udf 2>/dev/null || true
rmmod udf 2>/dev/null || true

printf '%s\n' "" "install udf /bin/false" >> /etc/modprobe.d/60-udf.conf

printf '%s\n' "" "blacklist udf" >> /etc/modprobe.d/60-udf.conf
:
CIS_COMMANDS

setting 1.1.2.3.1 server review 'Ensure separate partition exists for /home (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in; it comes with an example to adapt; it restarts the computer or removes data' <<'CIS_COMMANDS'
set -e
lvcreate -L <size> -n home <vg_name>
mkfs.xfs /dev/<vg_name>/home
:
CIS_COMMANDS

setting 1.1.2.4.1 server review 'Ensure separate partition exists for /var (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in; it comes with an example to adapt; it restarts the computer or removes data' <<'CIS_COMMANDS'
set -e
lvcreate -L <size> -n var <vg_name>
mkfs.xfs /dev/<vg_name>/var
:
CIS_COMMANDS

setting 1.1.2.5.1 server review 'Ensure separate partition exists for /var/tmp (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in; it restarts the computer or removes data' <<'CIS_COMMANDS'
set -e
lvcreate -L <size> -n var_tmp <vg_name>
mkfs.xfs /dev/<vg_name>/var_tmp
:
CIS_COMMANDS

setting 1.1.2.6.1 server review 'Ensure separate partition exists for /var/log (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in; it restarts the computer or removes data' <<'CIS_COMMANDS'
set -e
lvcreate -L <size> -n var_log <vg_name>
mkfs.xfs /dev/<vg_name>/var_log
:
CIS_COMMANDS

setting 1.1.2.7.1 server review 'Ensure separate partition exists for /var/log/audit (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in; it restarts the computer or removes data' <<'CIS_COMMANDS'
set -e
lvcreate -L <size> -n var_log_audit <vg_name>
mkfs.xfs /dev/<vg_name>/var_log_audit
:
CIS_COMMANDS

setting 1.2.1.5 server review 'Ensure weak dependencies are configured (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   if grep -Pq '^install_weak_deps' /etc/dnf/dnf.conf; then
      sed -i 's/^install_weak_deps\s*=\s*.*/install_weak_deps=0/' /etc/dnf/dnf.conf
   else
      printf '%s\n' "" "install_weak_deps=0" >> /etc/dnf/dnf.conf
   fi
}
CIS_COMMANDS

setting 1.3.1.5 server review 'Ensure the SELinux mode is enforcing (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited; it restarts the computer or removes data' <<'CIS_COMMANDS'
set -e
touch /.autorelabel

reboot

setenforce 1

fixfiles relabel
:
CIS_COMMANDS

setting 1.3.1.6 server review 'Ensure no unconfined services exist (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in; it has alternatives or conditions; it comes with an example to adapt' <<'CIS_COMMANDS'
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
allow my_service_t system_resource_t:file { read write execute }; # Allow my_service_t to read, write, and execute files with the system_resource_t context allow my_service_t system_resource_t:dir { read write add_name }; # Allow my_service_t to read and write to directories with the system_resource_t context allow my_service_t system_resource_t:tcp_socket name_connect; # Allow my_service_t to establish TCP connections

checkmodule -M -m -o service_allowlist_policy.mod service_allowlist_policy.te

semodule_package -o service_allowlist_policy.pp -m service_allowlist_policy.mod

semodule -i service_allowlist_policy.pp

semanage fcontext -a -t my_service_exec_t '/path/to/service_binary'
restorecon -v /path/to/service_binary
:
CIS_COMMANDS

setting 1.4.1 server review 'Ensure bootloader password is set (Automated)' 'part of it is file content or output, not a command; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
grub2-setpassword
Enter password: <password>
Confirm password: <password>
:
CIS_COMMANDS

setting 1.4.2 server review 'Ensure access to bootloader config is configured (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
[ -f /boot/grub2/grub.cfg ] && chown root:root /boot/grub2/grub.cfg
[ -f /boot/grub2/grub.cfg ] && chmod u-x,go-rwx /boot/grub2/grub.cfg
[ -f /boot/grub2/grubenv ] && chown root:root /boot/grub2/grubenv
[ -f /boot/grub2/grubenv ] && chmod u-x,go-rwx /boot/grub2/grubenv
[ -f /boot/grub2/user.cfg ] && chown root:root /boot/grub2/user.cfg
[ -f /boot/grub2/user.cfg ] && chmod u-x,go-rwx /boot/grub2/user.cfg
:
CIS_COMMANDS

setting 1.4.3 server review 'Ensure authentication is required when booting into rescue mode (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl daemon-reload
:
CIS_COMMANDS

setting 1.4.4 server review 'Ensure authentication is required when booting into emergency mode (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl daemon-reload
:
CIS_COMMANDS

setting 1.5.2 server ready 'Ensure fs.protected_symlinks is configured (Automated)' '' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_option="fs.protected_symlinks" l_value="1"
   l_grep="${l_option//./[./]}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      [[ "$l_file" =~ ^/(usr/)?lib/ ]] && continue
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '\%^\s*'"$l_grep"'\s*=\s*(0|[2-9]|[1-9][0-9]+)\b%s%^%# %' "$l_file"
   done
}

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
printf '%s\n' "" "fs.protected_symlinks = 1" >> /etc/sysctl.d/60-fs_sysctl.conf

sysctl --system
CIS_COMMANDS

setting 1.6.7 server review 'Ensure system wide crypto policy enables post-quantum algorithms (Automated)' 'it has alternatives or conditions; it restarts the computer or removes data' <<'CIS_COMMANDS'
set -e
update-crypto-policies --set DEFAULT:PQ

reboot
:
CIS_COMMANDS

setting 2.1.18 server review 'Ensure a graphical user interface is not in use (Automated)' 'it has alternatives or conditions; the next step depends on what the command shows; it removes software, so check that nothing needs it; it restarts the computer or removes data; it turns off the graphical desktop' <<'CIS_COMMANDS'
set -e
dnf remove --assumeno gdm gnome-shell tigervnc-server
dnf remove gdm gnome-shell tigervnc-server

systemctl set-default multi-user.target
reboot

systemctl set-default multi-user.target
reboot
:
CIS_COMMANDS

setting 2.1.19 server review 'Ensure X window server services are not in use (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
dnf remove xorg-x11-server-common tigervnc-server-minimal
:
CIS_COMMANDS

setting 2.1.20 server review 'Ensure Xwayland is not in use (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
dnf remove --assumeno xorg-x11-server-Xwayland

dnf remove xorg-x11-server-Xwayland
:
CIS_COMMANDS

setting 2.2.2 server review 'Ensure ldap client is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
dnf remove openldap-clients
:
CIS_COMMANDS

setting 3.1.2 server review 'Ensure bluetooth services are not in use (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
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
   l_grep="${l_option//./[./]}" a_files=()
   l_systemdsysctl="$(readlink -e /lib/systemd/systemd-sysctl \
   || readlink -e /usr/lib/systemd/systemd-sysctl)"
   a_files+=("/etc/sysctl.conf")
   while IFS= read -r l_fname; do
      l_file="$(readlink -e "${l_fname//# /}")"
      [ -n "$l_file" ] && ! grep -Psiq -- '(^|\h+)'"$l_file"'\b' \
      <<< "${a_files[*]}" && a_files+=("$l_file")
   done < <("$l_systemdsysctl" --cat-config | tac | \
   grep -Psio -- '^\h*#\h*\/[^#\n\r\h]+\.conf\b')
   for l_file in "${a_files[@]}"; do
      [[ "$l_file" =~ ^/(usr/)?lib/ ]] && continue
      grep -Psio -- '\h*'"$l_grep"'\h*=\h*\H+\b' "$l_file" \
      | grep -Psivq -- '^\h*'"$l_grep"'\h*=\h*'"$l_value"'\b' && \
      sed -ri '\%^\s*'"$l_grep"'\s*=\s*([1-9][0-9]*)\b%s%^%# %' "$l_file"
   done
}

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
printf '%s\n' "" "net.ipv4.ip_forward = 0" \
>> /etc/sysctl.d/60-ipv4_sysctl.conf

sysctl --system
CIS_COMMANDS

setting 4.1.1 server ready 'Ensure firewalld is installed (Automated)' '' <<'CIS_COMMANDS'
set -e
dnf install firewalld
:
CIS_COMMANDS

setting 4.1.3 server review 'Ensure firewalld.service is configured (Automated)' 'it has a placeholder to fill in; it has alternatives or conditions; it comes with an example to adapt; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
systemctl unmask firewalld.service
systemctl --now enable firewalld.service

firewall-cmd --permanent --zone=<active-zone> --add-service=ssh
firewall-cmd --reload
:
CIS_COMMANDS

setting 4.1.4 server review 'Ensure firewalld active zone target is configured (Automated)' 'it comes with an example to adapt; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
firewall-cmd --permanent --zone={ACTIVE_ZONE} --change-interface={INTERFACE}

firewall-cmd --zone={ACTIVE_ZONE} --set-target={TARGET} --permanent

firewall-cmd --zone=public --set-target=DROP --permanent

firewall-cmd --reload
:
CIS_COMMANDS

setting 4.1.5 server review 'Ensure firewalld loopback traffic is configured (Manual)' 'CIS marks it as Manual; it has alternatives or conditions; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
firewall-cmd --permanent --zone=trusted --add-interface=lo

firewall-cmd --permanent --zone=trusted --change-interface=lo

firewall-cmd --reload
:
CIS_COMMANDS

setting 4.1.6 server review 'Ensure firewalld loopback source address traffic is configured (Manual)' 'CIS marks it as Manual; a long script had wrapped lines; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
firewall-cmd --permanent --zone={ZONE_NAME} --add-rich-rule='rule family=ipv4 source address="127.0.0.0/8" destination not address="127.0.0.0/8" drop'
firewall-cmd --permanent --zone={ZONE_NAME} --add-rich-rule='rule family=ipv6 source address="::1" destination not address="::1" drop'

#!/usr/bin/env bash
{
   while IFS= read -r l_zone; do
      firewall-cmd --permanent --zone="$l_zone" --add-rich-rule='rule family=ipv4 source address="127.0.0.0/8" destination not address="127.0.0.0/8" drop'
      firewall-cmd --permanent --zone="$l_zone" --add-rich-rule='rule family=ipv6 source address="::1" destination not address="::1" drop'
   done < <(firewall-cmd --get-zone-of-interface=lo | xargs)
}

firewall-cmd --reload
:
CIS_COMMANDS

setting 4.1.7 server review 'Ensure firewalld services and ports are configured (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it comes with an example to adapt; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
firewall-cmd --remove-service=<service>

firewall-cmd --remove-service=cockpit

firewall-cmd --remove-port=<port-number>/<port-type>

firewall-cmd --remove-port=25/tcp

firewall-cmd --runtime-to-permanent
:
CIS_COMMANDS

setting 4.1.8 server review 'Ensure firewalld default zone is set to drop (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it has alternatives or conditions; it comes with an example to adapt; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
firewall-cmd --set-default-zone=drop

firewall-cmd --reload

firewall-cmd --permanent --zone=<active-zone> --add-service=ssh
firewall-cmd --reload
:
CIS_COMMANDS

setting 4.1.9 server review 'Ensure conflicting firewall utilities are not in use with firewalld (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
systemctl stop nftables.service
systemctl --now disable nftables.service
systemctl mask nftables.service

dnf remove iptables-services

dnf remove ufw

firewall-cmd --reload
:
CIS_COMMANDS

setting 4.1.10 server review 'Ensure firewalld logs denied packets (Automated)' 'a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
firewall-cmd --set-log-denied=all

firewall-cmd --reload
:
CIS_COMMANDS

setting 4.1.11 server review 'Ensure firewalld blocks ICMP timestamp requests and replies (Automated)' 'it has a placeholder to fill in; it comes with an example to adapt; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
firewall-cmd --permanent --zone=<ZONE> --add-icmp-block=timestamp-request
firewall-cmd --permanent --zone=<ZONE> --add-icmp-block=timestamp-reply

firewall-cmd --reload

firewall-cmd --permanent --zone=public --add-icmp-block=timestamp-request
firewall-cmd --permanent --zone=public --add-icmp-block=timestamp-reply
firewall-cmd --reload
:
CIS_COMMANDS

setting 5.3.3.1.3 server review 'Ensure password failed attempts lockout includes root account (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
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

setting 5.4.1.2 server review 'Ensure minimum password days is configured (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; it comes with an example to adapt; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
chage --mindays <N> <user>

awk -F: '($2~/^\$.+\$/) {if($4 < 1)system ("chage --mindays 1 " $1)}' /etc/shadow
:
CIS_COMMANDS

setting 6.1.2.10 server ready 'Ensure a rsyslog TLS network stream driver is installed (Automated)' '' <<'CIS_COMMANDS'
set -e
dnf install rsyslog-openssl
:
CIS_COMMANDS

setting 6.1.2.11 server review 'Ensure rsyslog network forwarding uses TLS (Automated)' 'part of it is file content or output, not a command; it has a placeholder to fill in; the next step depends on what the command shows; it uses example details, such as a company name or email, to replace with your own' <<'CIS_COMMANDS'
set -e
grep -PHns -- 'type="omfwd"|^\h*[^#]*@' /etc/rsyslog.conf /etc/rsyslog.d/*.conf || true

# Select the TLS driver and trust material globally
global(
  DefaultNetstreamDriver="ossl"
  DefaultNetstreamDriverCAFile="/etc/pki/tls/certs/ca-bundle.crt"
)
# Forward all messages to the remote collector over TLS only
*.* action(type="omfwd"
           target="loghost.example.com" port="6514" protocol="tcp"
           StreamDriver="ossl"
           StreamDriverMode="1"
           StreamDriverAuthMode="x509/name"
           StreamDriverPermittedPeers="loghost.example.com"
           action.resumeRetryCount="100"
           queue.type="LinkedList" queue.size="1000")

systemctl restart rsyslog
:
CIS_COMMANDS

setting 6.1.2.12 server review 'Ensure rsyslog TLS CA certificate is configured (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
systemctl restart rsyslog

semanage fcontext -a -t cert_t '/etc/pki/rsyslog(/.*)?'
restorecon -Rv /etc/pki/rsyslog
:
CIS_COMMANDS

setting 6.1.2.13 server review 'Ensure rsyslog TLS client certificate is configured (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
chmod 0600 /etc/pki/tls/private/rsyslog-client.key

systemctl restart rsyslog
:
CIS_COMMANDS

setting 6.2.1.1 server ready 'Ensure auditd packages are installed (Automated)' '' <<'CIS_COMMANDS'
set -e
dnf install audit audit-libs
:
CIS_COMMANDS

setting 6.2.1.2 server review 'Ensure auditing for processes that start prior to auditd is enabled (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
grubby --update-kernel ALL --args 'audit=1'
:
CIS_COMMANDS

setting 6.2.1.3 server review 'Ensure audit_backlog_limit is configured (Automated)' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; it comes with an example to adapt; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
grubby --update-kernel ALL --args 'audit_backlog_limit=<BACKLOG SIZE>'

grubby --update-kernel ALL --args 'audit_backlog_limit=8192'
:
CIS_COMMANDS

setting 6.2.1.4 server ready 'Ensure auditd service is enabled and active (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl unmask auditd
systemctl enable auditd
systemctl start auditd
:
CIS_COMMANDS

setting 6.2.3.1 server review 'Ensure modification of the /etc/sudoers file is collected (Automated)' 'a long script had wrapped lines; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   [ -e /etc/sudoers ] && printf '%s\n' "-a always,exit -S all -F path=/etc/sudoers -F perm=wa -F key=scope"
   [ -e /etc/sudoers.d ] && printf '%s\n' "-a always,exit -S all -F dir=/etc/sudoers.d -F perm=wa -F key=scope"
} >> /etc/audit/rules.d/50-scope.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.2.3.2 server review 'Ensure actions as another user are always logged (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 6.2.3.3 server review 'Ensure events that modify the sudo log file are collected (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 6.2.3.4 server review 'Ensure events that modify date and time information are collected (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 6.2.3.5 server review 'Ensure events that modify sethostname and setdomainname are collected (Automated)' 'a long script had wrapped lines; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   for ARCH in b64 b32; do
      CALLS=""; for C in sethostname setdomainname; do ausyscall "$ARCH"
"$C" >/dev/null 2>&1 && CALLS="${CALLS:+$CALLS,}$C"; done
      [ -n "$CALLS" ] && printf '%s\n' "-a always,exit -F arch=$ARCH -S $CALLS -k system-locale"
   done >> /etc/audit/rules.d/50-system_locale.rules
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.2.3.6 server review 'Ensure events that modify /etc/issue and /etc/issue.net are collected (Automated)' 'a long script had wrapped lines; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   [ -e /etc/issue ] && printf '%s\n' "-a always,exit -S all -F path=/etc/issue -F perm=wa -F key=system-locale"
   [ -e /etc/issue.net ] && printf '%s\n' "-a always,exit -S all -F path=/etc/issue.net -F perm=wa -F key=system-locale"
} >> /etc/audit/rules.d/50-system_locale.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.2.3.7 server review 'Ensure events that modify /etc/hosts and /etc/hostname are collected (Automated)' 'a long script had wrapped lines; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   [ -e /etc/hosts ] && printf '%s\n' "-a always,exit -S all -F path=/etc/hosts -F perm=wa -F key=system-locale"
   [ -e /etc/hostname ] && printf '%s\n' "-a always,exit -S all -F path=/etc/hostname -F perm=wa -F key=system-locale"
} >> /etc/audit/rules.d/50-system_locale.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.2.3.8 server review 'Ensure events that modify /etc/sysconfig/network and /etc/NetworkManager/system-connections/ are collected (Automated)' 'a long script had wrapped lines; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   [ -e /etc/sysconfig/network ] && printf '%s\n' "-a always,exit -S all -F path=/etc/sysconfig/network -F perm=wa -F key=system-locale"
   [ -d /etc/NetworkManager/system-connections ] && printf '%s\n' "-a always,exit -S all -F dir=/etc/NetworkManager/system-connections -F perm=wa -F key=system-locale"
} >> /etc/audit/rules.d/50-system_locale.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.2.3.9 server review 'Ensure events that modify the /etc/systemd/network directory are collected (Automated)' 'a long script had wrapped lines; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   [ -d /etc/systemd/network ] && printf '%s\n' "-a always,exit -S all -F dir=/etc/systemd/network -F perm=wa -F key=system-locale"
} >> /etc/audit/rules.d/50-system_locale.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.2.3.10 server review 'Ensure use of privileged commands are collected (Automated)' 'a long script had wrapped lines; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
  UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
  AUDIT_RULE_FILE="/etc/audit/rules.d/50-privileged.rules"
  # Emit a rule only for the audit ABIs the running kernel supports
  ARCHES=""; for ARCH in b64 b32; do ausyscall "$ARCH" execve >/dev/null 2>&1 && ARCHES="${ARCHES:+$ARCHES }$ARCH"; done
  NEW_DATA=()
  for PARTITION in $(findmnt -n -l -k -it $(awk '/nodev/ { print $2 }' /proc/filesystems | paste -sd,) | grep -Pv "noexec|nosuid" | awk '{print $1}'); do
    while IFS= read -r FILE; do
      for ARCH in $ARCHES; do
        NEW_DATA+=("-a always,exit -F arch=$ARCH -S all -F path=${FILE} -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k privileged")
      done
    done < <(find "${PARTITION}" -xdev \( -path "*/containers/storage/*" -o -path "*/containerd/*" -o -path "*/kubelet/*" -o -path "/snap/*" \) -prune -o -perm /6000 -type f -print)
  done
  readarray &> /dev/null -t OLD_DATA < "${AUDIT_RULE_FILE}"
  COMBINED_DATA=( "${OLD_DATA[@]}" "${NEW_DATA[@]}" )
  printf '%s\n' "${COMBINED_DATA[@]}" | sort -u > "${AUDIT_RULE_FILE}"
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.2.3.11 server review 'Ensure unsuccessful file access attempts are collected (Automated)' 'a long script had wrapped lines; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN="$(awk '/^[[:space:]]*UID_MIN/{print $2}' /etc/login.defs)"
   for ARCH in b64 b32; do
      CALLS=""; for C in creat open openat truncate ftruncate; do ausyscall "$ARCH" "$C" >/dev/null 2>&1 && CALLS="${CALLS:+$CALLS,}$C"; done
      [ -n "$CALLS" ] && printf '%s\n' "-a always,exit -F arch=$ARCH -S $CALLS -F exit=-EACCES -F auid>=$UID_MIN -F auid!=unset -k access"
      [ -n "$CALLS" ] && printf '%s\n' "-a always,exit -F arch=$ARCH -S $CALLS -F exit=-EPERM -F auid>=$UID_MIN -F auid!=unset -k access"
   done >> /etc/audit/rules.d/50-access.rules
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.2.3.12 server review 'Ensure events that modify /etc/group information are collected (Automated)' 'a long script had wrapped lines; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   [ -e /etc/group ] && printf '%s\n' "-a always,exit -S all -F path=/etc/group -F perm=wa -F key=identity"
} >> /etc/audit/rules.d/50-identity.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.2.3.13 server review 'Ensure events that modify /etc/passwd information are collected (Automated)' 'a long script had wrapped lines; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   [ -e /etc/passwd ] && printf '%s\n' "-a always,exit -S all -F path=/etc/passwd -F perm=wa -F key=identity"
} >> /etc/audit/rules.d/50-identity.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.2.3.14 server review 'Ensure events that modify /etc/shadow and /etc/gshadow are collected (Automated)' 'a long script had wrapped lines; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   [ -e /etc/gshadow ] && printf '%s\n' "-a always,exit -S all -F path=/etc/gshadow -F perm=wa -F key=identity"
   [ -e /etc/shadow ] && printf '%s\n' "-a always,exit -S all -F path=/etc/shadow -F perm=wa -F key=identity"
} >> /etc/audit/rules.d/50-identity.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.2.3.15 server review 'Ensure events that modify /etc/security/opasswd are collected (Automated)' 'a long script had wrapped lines; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   [ -e /etc/security/opasswd ] && printf '%s\n' "-a always,exit -S all -F path=/etc/security/opasswd -F perm=wa -F key=identity"
} >> /etc/audit/rules.d/50-identity.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.2.3.16 server review 'Ensure events that modify /etc/nsswitch.conf file are collected (Automated)' 'a long script had wrapped lines; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   [ -e /etc/nsswitch.conf ] && printf '%s\n' "-a always,exit -S all -F path=/etc/nsswitch.conf -F perm=wa -F key=identity"
} >> /etc/audit/rules.d/50-identity.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.2.3.17 server review 'Ensure events that modify /etc/pam.conf and /etc/pam.d/ information are collected (Automated)' 'a long script had wrapped lines; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   [ -e /etc/pam.conf ] && printf '%s\n' "-a always,exit -S all -F path=/etc/pam.conf -F perm=wa -F key=identity"
   [ -d /etc/pam.d ] && printf '%s\n' "-a always,exit -S all -F dir=/etc/pam.d -F perm=wa -F key=identity"
} >> /etc/audit/rules.d/50-identity.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.2.3.18 server review 'Ensure discretionary access control permission modification events chmod,fchmod,fchmodat are collected (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN="$(awk '/^[[:space:]]*UID_MIN/{print $2}' /etc/login.defs)"
   for ARCH in b64 b32; do
      CALLS=""; for C in chmod fchmod fchmodat; do ausyscall "$ARCH"
"$C" >/dev/null 2>&1 && CALLS="${CALLS:+$CALLS,}$C"; done
      [ -n "$CALLS" ] && printf '%s\n' "-a always,exit -F arch=$ARCH -S $CALLS -F
auid>=$UID_MIN -F auid!=unset -F key=perm_mod"
   done >> /etc/audit/rules.d/50-perm_mod.rules
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.2.3.19 server review 'Ensure discretionary access control permission modification events chown,fchown,lchown,fchownat are collected (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN="$(awk '/^[[:space:]]*UID_MIN/{print $2}' /etc/login.defs)"
   for ARCH in b64 b32; do
      CALLS=""; for C in chown fchown lchown fchownat; do ausyscall "$ARCH"
"$C" >/dev/null 2>&1 && CALLS="${CALLS:+$CALLS,}$C"; done
      [ -n "$CALLS" ] && printf '%s\n' "-a always,exit -F arch=$ARCH -S $CALLS -F
auid>=$UID_MIN -F auid!=unset -F key=perm_mod"
   done >> /etc/audit/rules.d/50-perm_mod.rules
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.2.3.20 server review 'Ensure discretionary access control permission modification events setxattr,lsetxattr,fsetxattr,removexattr,lremovexattr,fremovexattr collected (Automated)' 'a long script had wrapped lines; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN="$(awk '/^[[:space:]]*UID_MIN/{print $2}' /etc/login.defs)"
   for ARCH in b64 b32; do
      CALLS=""; for C in setxattr lsetxattr fsetxattr removexattr lremovexattr fremovexattr; do ausyscall "$ARCH" "$C" >/dev/null 2>&1 && CALLS="${CALLS:+$CALLS,}$C"; done
      [ -n "$CALLS" ] && printf '%s\n' "-a always,exit -F arch=$ARCH -S $CALLS -F
auid>=$UID_MIN -F auid!=unset -F key=perm_mod"
   done >> /etc/audit/rules.d/50-perm_mod.rules
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.2.3.21 server review 'Ensure successful file system mounts are collected (Automated)' 'a long script had wrapped lines; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN="$(awk '/^[[:space:]]*UID_MIN/{print $2}' /etc/login.defs)"
   for ARCH in b64 b32; do
      CALLS=""; for C in mount; do ausyscall "$ARCH" "$C" >/dev/null 2>&1 && CALLS="${CALLS:+$CALLS,}$C"; done
      [ -n "$CALLS" ] && printf '%s\n' "-a always,exit -F arch=$ARCH -S $CALLS -F
auid>=$UID_MIN -F auid!=unset -k mounts"
   done >> /etc/audit/rules.d/50-mounts.rules
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.2.3.22 server review 'Ensure session initiation information is collected (Automated)' 'a long script had wrapped lines; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   [ -e /var/run/utmp ] && printf '%s\n' "-a always,exit -S all -F path=/var/run/utmp -F perm=wa -F key=session"
   [ -e /var/log/wtmp ] && printf '%s\n' "-a always,exit -S all -F path=/var/log/wtmp -F perm=wa -F key=session"
   [ -e /var/log/btmp ] && printf '%s\n' "-a always,exit -S all -F path=/var/log/btmp -F perm=wa -F key=session"
} >> /etc/audit/rules.d/50-session.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.2.3.23 server review 'Ensure login and logout events are collected (Automated)' 'a long script had wrapped lines; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   [ -e /var/log/lastlog ] && printf '%s\n' "-a always,exit -S all -F path=/var/log/lastlog -F perm=wa -F key=logins"
   [ -d /var/run/faillock ] && printf '%s\n' "-a always,exit -S all -F dir=/var/run/faillock -F perm=wa -F key=logins"
} >> /etc/audit/rules.d/50-login.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.2.3.24 server review 'Ensure unlink file deletion events by users are collected (Automated)' 'a long script had wrapped lines; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN="$(awk '/^[[:space:]]*UID_MIN/{print $2}' /etc/login.defs)"
   for ARCH in b64 b32; do
      CALLS=""; for C in unlink unlinkat; do ausyscall "$ARCH" "$C" >/dev/null 2>&1 && CALLS="${CALLS:+$CALLS,}$C"; done
      [ -n "$CALLS" ] && printf '%s\n' "-a always,exit -F arch=$ARCH -S $CALLS -F
auid>=$UID_MIN -F auid!=unset -F key=delete"
   done >> /etc/audit/rules.d/50-delete.rules
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.2.3.25 server review 'Ensure rename file deletion events by users are collected (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN="$(awk '/^[[:space:]]*UID_MIN/{print $2}' /etc/login.defs)"
   for ARCH in b64 b32; do
      CALLS=""; for C in rename renameat renameat2; do ausyscall "$ARCH"
"$C" >/dev/null 2>&1 && CALLS="${CALLS:+$CALLS,}$C"; done
      [ -n "$CALLS" ] && printf '%s\n' "-a always,exit -F arch=$ARCH -S $CALLS -F
auid>=$UID_MIN -F auid!=unset -F key=delete"
   done >> /etc/audit/rules.d/50-delete.rules
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.2.3.26 server review 'Ensure events that modify the system'\''s Mandatory Access Controls are collected (Automated)' 'a long script had wrapped lines; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   [ -d /etc/selinux ] && printf '%s\n' "-a always,exit -S all -F dir=/etc/selinux -F perm=wa -F key=MAC-policy"
   [ -d /usr/share/selinux ] && printf '%s\n' "-a always,exit -S all -F dir=/usr/share/selinux -F perm=wa -F key=MAC-policy"
   [ -d /var/lib/selinux ] && printf '%s\n' "-a always,exit -S all -F dir=/var/lib/selinux -F perm=wa -F key=MAC-policy"
} >> /etc/audit/rules.d/50-MAC-policy.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.2.3.27 server review 'Ensure successful and unsuccessful attempts to use the chcon command are collected (Automated)' 'a long script had wrapped lines; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN="$(awk '/^[[:space:]]*UID_MIN/{print $2}' /etc/login.defs)"
   [ -e /usr/bin/chcon ] && printf '%s\n' "-a always,exit -S all -F path=/usr/bin/chcon -F perm=x -F auid>=$UID_MIN -F auid!=unset -k perm_chng"
} >> /etc/audit/rules.d/50-perm_chng.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.2.3.28 server review 'Ensure successful and unsuccessful attempts to use the setfacl command are collected (Automated)' 'a long script had wrapped lines; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN="$(awk '/^[[:space:]]*UID_MIN/{print $2}' /etc/login.defs)"
   [ -e /usr/bin/setfacl ] && printf '%s\n' "-a always,exit -S all -F path=/usr/bin/setfacl -F perm=x -F auid>=$UID_MIN -F auid!=unset -k perm_chng"
} >> /etc/audit/rules.d/50-perm_chng.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.2.3.29 server review 'Ensure successful and unsuccessful attempts to use the chacl command are collected (Automated)' 'a long script had wrapped lines; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN="$(awk '/^[[:space:]]*UID_MIN/{print $2}' /etc/login.defs)"
   [ -e /usr/bin/chacl ] && printf '%s\n' "-a always,exit -S all -F path=/usr/bin/chacl -F perm=x -F auid>=$UID_MIN -F auid!=unset -k perm_chng"
} >> /etc/audit/rules.d/50-perm_chng.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.2.3.30 server review 'Ensure successful and unsuccessful attempts to use the usermod command are collected (Automated)' 'a long script had wrapped lines; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN="$(awk '/^[[:space:]]*UID_MIN/{print $2}' /etc/login.defs)"
   [ -e /usr/sbin/usermod ] && printf '%s\n' "-a always,exit -S all -F path=/usr/sbin/usermod -F perm=x -F auid>=$UID_MIN -F auid!=unset -k usermod"
} >> /etc/audit/rules.d/50-usermod.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.2.3.31 server review 'Ensure kernel module loading unloading and modification is collected (Automated)' 'a long script had wrapped lines; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN="$(awk '/^[[:space:]]*UID_MIN/{print $2}' /etc/login.defs)"
   [ -e /usr/bin/kmod ] && printf '%s\n' "-a always,exit -S all -F path=/usr/bin/kmod -F perm=x -F auid>=$UID_MIN -F auid!=unset -k kernel_modules"
} >> /etc/audit/rules.d/50-kernel_modules.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.2.3.32 server review 'Ensure kernel "init_module" and "finit_module" loading unloading and modification is collected (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN="$(awk '/^[[:space:]]*UID_MIN/{print $2}' /etc/login.defs)"
   for ARCH in b64 b32; do
      CALLS=""; for C in init_module finit_module; do ausyscall "$ARCH"
"$C" >/dev/null 2>&1 && CALLS="${CALLS:+$CALLS,}$C"; done
      [ -n "$CALLS" ] && printf '%s\n' "-a always,exit -F arch=$ARCH -S $CALLS -F
auid>=$UID_MIN -F auid!=unset -k kernel_modules"
   done >> /etc/audit/rules.d/50-kernel_modules.rules
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.2.3.33 server review 'Ensure kernel "delete_module" loading unloading and modification is collected (Automated)' 'a long script had wrapped lines; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN="$(awk '/^[[:space:]]*UID_MIN/{print $2}' /etc/login.defs)"
   for ARCH in b64 b32; do
      CALLS=""; for C in delete_module; do ausyscall "$ARCH" "$C" >/dev/null 2>&1 && CALLS="${CALLS:+$CALLS,}$C"; done
      [ -n "$CALLS" ] && printf '%s\n' "-a always,exit -F arch=$ARCH -S $CALLS -F
auid>=$UID_MIN -F auid!=unset -k kernel_modules"
   done >> /etc/audit/rules.d/50-kernel_modules.rules
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.2.3.34 server review 'Ensure the audit task list is configured (Automated)' 'it restarts the computer or removes data' <<'CIS_COMMANDS'
set -e
sed -ri 's/^(\s*-[aA]\s*(task,never|never,task)\b.*)$/# \1/' /etc/audit/rules.d/*.rules

augenrules --load
reboot
:
CIS_COMMANDS

setting 6.2.3.35 server review 'Ensure the audit configuration is loaded regardless of errors (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
printf '%s\n' "" "-c" >> /etc/audit/rules.d/01-initialize.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 6.2.3.36 server review 'Ensure the audit configuration is immutable (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
printf '%s\n' "" "-e 2" >> /etc/audit/rules.d/99-finalize.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 6.2.3.37 server review 'Ensure the running and on disk configuration is the same (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then echo "Reboot required to load rules"; fi
:
CIS_COMMANDS

setting 6.2.4.1 server ready 'Ensure the audit log file directory mode is configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chmod g-w,o-rwx "$(dirname "$(awk -F= '/^\s*log_file\s*/{print $2}' /etc/audit/auditd.conf | xargs)")"
:
CIS_COMMANDS

setting 6.2.4.2 server ready 'Ensure audit log files mode is configured (Automated)' '' <<'CIS_COMMANDS'
set -e
[ -f /etc/audit/auditd.conf ] && find "$(dirname "$(awk -F= '/^\s*log_file\s*/{print $2}' /etc/audit/auditd.conf | xargs)")" -maxdepth 1 -type f -perm /0137 -exec chmod u-x,g-wx,o-rwx {} +
:
CIS_COMMANDS

setting 6.2.4.3 server ready 'Ensure audit log files owner is configured (Automated)' '' <<'CIS_COMMANDS'
set -e
[ -f /etc/audit/auditd.conf ] && find "$(dirname "$(awk -F= '/^\s*log_file\s*/{print $2}' /etc/audit/auditd.conf | xargs)")" -maxdepth 1 -type f ! -user root -exec chown root {} +
:
CIS_COMMANDS

setting 6.2.4.4 server ready 'Ensure audit log files group owner is configured (Automated)' '' <<'CIS_COMMANDS'
set -e
[ -f /etc/audit/auditd.conf ] && find "$(dirname "$(awk -F= '/^\s*log_file\s*/{print $2}' /etc/audit/auditd.conf | xargs)")" -maxdepth 1 -type f \( ! -group root -a ! -group adm \) -exec chgrp root {} +

sed -ri 's/^\s*#?\s*log_group\s*=\s*\S+(\s*#.*)?.*$/log_group = root\1/' /etc/audit/auditd.conf

service auditd restart
:
CIS_COMMANDS

setting 6.2.4.5 server ready 'Ensure audit configuration files mode is configured (Automated)' '' <<'CIS_COMMANDS'
set -e
find /etc/audit/ -type f \( -name '*.conf' -o -name '*.rules' \) -exec chmod u-x,g-wx,o-rwx {} +
:
CIS_COMMANDS

setting 6.2.4.6 server ready 'Ensure audit configuration files owner is configured (Automated)' '' <<'CIS_COMMANDS'
set -e
find /etc/audit/ -type f \( -name '*.conf' -o -name '*.rules' \) ! -user root -exec chown root {} +
:
CIS_COMMANDS

setting 6.2.4.7 server ready 'Ensure audit configuration files group owner is configured (Automated)' '' <<'CIS_COMMANDS'
set -e
find /etc/audit/ -type f \( -name '*.conf' -o -name '*.rules' \) ! -group root -exec chgrp root {} +
:
CIS_COMMANDS

setting 6.2.4.8 server ready 'Ensure audit tools mode is configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chmod go-w /sbin/auditctl /sbin/aureport /sbin/ausearch /sbin/autrace /sbin/auditd /sbin/augenrules
:
CIS_COMMANDS

setting 6.2.4.9 server ready 'Ensure audit tools owner is configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root /sbin/auditctl /sbin/aureport /sbin/ausearch /sbin/autrace /sbin/auditd /sbin/augenrules
:
CIS_COMMANDS

setting 6.2.4.10 server ready 'Ensure audit tools group owner is configured (Automated)' '' <<'CIS_COMMANDS'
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
