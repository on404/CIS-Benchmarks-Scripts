#!/usr/bin/env bash
# CIS Amazon Linux 2 STIG Benchmark v2.0.1 - STIG
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./stig_amazon_linux_2_stig_v2.sh                          list the settings, change nothing
#   ./stig_amazon_linux_2_stig_v2.sh --show                   list them with their commands
#   sudo ./stig_amazon_linux_2_stig_v2.sh --apply             run every "ready" setting
#   sudo ./stig_amazon_linux_2_stig_v2.sh --apply --only ID   run one setting, also a "review" one
#
# Other options: --profile server|workstation|master|worker|edge, --skip ID, --force (ignore the system check)
# Read the commands and test on a virtual machine first.

APPLY=0; SHOW=0; FORCE=0; PROFILE=""; ONLY=" "; SKIP=" "
NEED_ROOT=1; WANT_SYSTEM='Linux'; WANT_ID='amzn'; WANT_VERSION='2'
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
        echo "This script is for Amazon Linux 2 STIG, but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/stig_amazon_linux_2_stig_v2-$(date +%Y%m%d-%H%M%S).log"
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

TOTAL=89; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 1.1.26 all review 'Ensure all world-writable directories are group-owned. (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chgrp root <directory>
:
CIS_COMMANDS

setting 1.4.1 all review 'Ensure bootloader password is set (Automated)' 'part of it is file content or output, not a command; a long script had wrapped lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
grub2-setpassword
Enter password: <password>
Confirm password: <password>

#!/usr/bin/env bash
GFCU()
{
   grubfile=$(find /boot -type f \( -name 'grubenv' -o -name 'grub.conf' -o -name 'grub.cfg' \) -exec grep -Pl '^\h*(kernelopts=|linux|kernel)' {} \;)
   grubdir=$(dirname "$grubfile")
   grub2-mkconfig -o "$grubdir/grub.cfg"
}
GFCU

grub2-mkpasswd-pbkdf2
Enter password: <password>
Reenter password: <password>
Your PBKDF2 is <encrypted-password>

#!/usr/bin/env bash
GFCU()
{
   grubfile=$(find /boot -type f \( -name 'grubenv' -o -name 'grub.conf' -o -name 'grub.cfg' \) -exec grep -Pl '^\h*(kernelopts=|linux|kernel)' {} \;)
   grubdir=$(dirname "$grubfile")
   grub2-mkconfig -o "$grubdir/grub.cfg"
}
GFCU
:
CIS_COMMANDS

setting 1.4.4 all review 'Ensure boot loader does not allow removable media (Automated)' 'it also needs file content or a setting that is not a command; it comes with an example to adapt; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
grub2-mkconfig –o /boot/grub2/grub.cfg
:
CIS_COMMANDS

setting 1.5.6 all review 'Ensure the Ctrl-Alt-Delete key sequence is disabled. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
systemctl mask ctrl-alt-del.target

touch /etc/dconf/db/local.d/00-disable-CAD
:
CIS_COMMANDS

setting 1.5.7 all ready 'Ensure kernel core dumps are disabled. (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl disable kdump.service
:
CIS_COMMANDS

setting 1.5.8 all ready 'Ensure DNS is servers are configured (Automated)' '' <<'CIS_COMMANDS'
set -e
echo -n > /etc/resolv.conf

chattr +i /etc/resolv.conf
:
CIS_COMMANDS

setting 1.5.9 all review 'Ensure NIST FIPS-validated cryptography is configured (Automated)' 'part of it is file content or output, not a command; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
yum install dracut-fips

dracut -f

grub2-mkconfig -o /boot/grub2/grub.cfg

grub2-mkconfig -o /boot/efi/EFI/redhat/grub.cfg

df /boot
Filesystem 1K-blocks Used Available Use% Mounted on
/dev/sda1 495844 53780 416464 12% /boot

blkid /dev/sda1
/dev/sda1: UUID="05c000f1-a213-759e-c7a2-f11b7424c797" TYPE="ext4"
:
CIS_COMMANDS

setting 1.6.1.9 all review 'Ensure non-privileged users are prevented from executing privileged functions (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
semanage login -a -s sysadm_u <username>

semanage login -m -s sysadm_u <username>

semanage login -a -s staff_u <username>

semanage login -m -s staff_u <username>

semanage login -a -s user_u <username>

semanage login -m -s user_u <username>
:
CIS_COMMANDS

setting 1.6.1.10 all review 'Ensure system device files are labeled. (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
rpm -qf <filename>

sudo yum reinstall <packagename>

sudo rpm -Uvh <packagename>
:
CIS_COMMANDS

setting 1.7.8 all review 'Ensure the Standard Mandatory DoD Notice and Consent Banner are configured (Manual)' 'CIS marks it as Manual; part of it is file content or output, not a command; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
Type the following command:
/etc/init.d/sshd restart
or use the service command:
service sshd restart
or with systemd enter:
sudo systemctl restart sshd
:
CIS_COMMANDS

setting 1.8.1 all review 'Ensure GDM login banner is configured (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
dconf update
:
CIS_COMMANDS

setting 1.8.2 all review 'Ensure Standard Mandatory DoD Notice and Consent Banner displayed via a graphical user logon (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
touch /etc/dconf/db/local.d/01-banner-message

dconf update
:
CIS_COMMANDS

setting 1.8.3 all review 'Ensure GDM session lock is enabled (Automated)' 'part of it is file content or output, not a command; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
[org/gnome/desktop/screensaver]
# Set this to true to lock the screen when the screensaver activates
lock-enabled=true

dconf update
:
CIS_COMMANDS

setting 1.8.4 all review 'Ensure the graphical user Ctrl-Alt-Delete key sequence is disabled (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
touch /etc/dconf/db/local.d/00-disable-CAD
:
CIS_COMMANDS

setting 1.8.5 all review 'Ensure users must authenticate users using MFA via a graphical user logon (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
touch /etc/dconf/db/local.d/00-defaults

dconf update
:
CIS_COMMANDS

setting 1.8.6 all review 'Ensure GNOME Screensaver period of inactivity is configured (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
touch /etc/dconf/db/local.d/00-screensaver

dconf update
:
CIS_COMMANDS

setting 1.8.7 all review 'Ensure screensaver lock-enabled is set (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
touch /etc/dconf/db/local.d/locks/session
:
CIS_COMMANDS

setting 1.8.8 all review 'Ensure overriding the screensaver lock-delay setting is prevented (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
touch /etc/dconf/db/local.d/locks/session
:
CIS_COMMANDS

setting 1.8.9 all review 'Ensure session idle-delay settings is enforced (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
touch /etc/dconf/db/local.d/locks/session
:
CIS_COMMANDS

setting 1.8.10 all review 'Ensure GNOME Idle activation is set (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
touch /etc/dconf/db/local.d/00-screensaver

dconf update
:
CIS_COMMANDS

setting 1.8.11 all review 'Ensure the screensaver idle-activation-enabled setting (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
touch /etc/dconf/db/local.d/locks/session
:
CIS_COMMANDS

setting 1.8.12 all review 'Ensure GNOME Lock Delay is configured (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
touch /etc/dconf/db/local.d/00-screensaver

dconf update
:
CIS_COMMANDS

setting 1.8.15 all review 'Ensure graphical user interface automounter is disabled (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
dconf update
:
CIS_COMMANDS

setting 1.10 all ready 'Ensure required packages for multifactor authentication are installed (Automated)' '' <<'CIS_COMMANDS'
set -e
yum install esc pam_pkcs11
:
CIS_COMMANDS

setting 2.2.1.4 all review 'Ensure internal information system clocks are synchronizing (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl restart ntpd

systemctl start ntpd

systemctl restart chronyd.service

systemctl start chronyd.service
:
CIS_COMMANDS

setting 2.2.20 all review 'Ensure the rsh package has been removed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum remove rsh-server
:
CIS_COMMANDS

setting 2.2.21 all review 'Ensure the TFTP server has not been installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum remove tftp-server
:
CIS_COMMANDS

setting 2.2.25 all review 'Ensure unrestricted mail relaying is prevented (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
postconf -e 'smtpd_client_restrictions = permit_mynetworks,reject'
:
CIS_COMMANDS

setting 3.3.3 all review 'Ensure network interfaces are not in promiscuous mode (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
ip link set dev <devicename> multicast off promisc off
:
CIS_COMMANDS

setting 4.1.2.4 all review 'Ensure system notification is sent out when volume is 75% full (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
grep -iw log_file /etc/audit/auditd.conf || true

df -h /var/log/audit/
:
CIS_COMMANDS

setting 4.1.2.10 all review 'Ensure the auditing processing failures are handled. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
auditctl -f 2

auditctl -f 1

service auditd restart
:
CIS_COMMANDS

setting 4.1.2.11 all review 'Ensure off-load of audit logs. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
service auditd restart
:
CIS_COMMANDS

setting 4.1.2.12 all review 'Ensure action is taken when audisp-remote buffer is full (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
service auditd restart
:
CIS_COMMANDS

setting 4.1.2.13 all review 'Ensure off-loaded audit logs are labeled. (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
service auditd restart
:
CIS_COMMANDS

setting 4.1.3.15 all review 'Ensure all uses of the passwd command are audited. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
service auditd restart
:
CIS_COMMANDS

setting 4.1.3.16 all review 'Ensure auditing of the unix_chkpwd command (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
service auditd restart
:
CIS_COMMANDS

setting 4.1.3.17 all review 'Ensure audit of the gpasswd command (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
service auditd restart
:
CIS_COMMANDS

setting 4.1.3.18 all review 'Ensure audit all uses of chage (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
service auditd restart
:
CIS_COMMANDS

setting 4.1.3.19 all review 'Ensure audit all uses of the chsh command. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
service auditd restart
:
CIS_COMMANDS

setting 4.1.3.20 all review 'Ensure audit the umount command (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
service auditd restart
:
CIS_COMMANDS

setting 4.1.3.21 all review 'Ensure audit of postdrop command (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
service auditd restart
:
CIS_COMMANDS

setting 4.1.3.22 all review 'Ensure audit of postqueue command. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
service auditd restart
:
CIS_COMMANDS

setting 4.1.3.23 all review 'Ensure audit ssh-keysign command. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
service auditd restart
:
CIS_COMMANDS

setting 4.1.3.24 all review 'Ensure audit of crontab command (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
service auditd restart
:
CIS_COMMANDS

setting 4.1.3.25 all review 'Ensure audit of kmod command (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
service auditd restart
:
CIS_COMMANDS

setting 4.1.3.26 all review 'Ensure audit of the rmdir syscall (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
service auditd restart
:
CIS_COMMANDS

setting 4.1.3.27 all review 'Ensure audit of unlink syscall (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
service auditd restart
:
CIS_COMMANDS

setting 4.1.3.28 all review 'Ensure audit unlinkat syscall (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
service auditd restart
:
CIS_COMMANDS

setting 4.1.3.29 all review 'Ensure audit pam_timestamp_check command (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
service auditd restart
:
CIS_COMMANDS

setting 4.1.3.30 all review 'Ensure audit of the finit_module syscall (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
service auditd restart
:
CIS_COMMANDS

setting 4.1.3.31 all review 'Ensure audit of the create_module syscall (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
service auditd restart
:
CIS_COMMANDS

setting 4.1.3.32 all review 'Ensure auditing of all privileged functions (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
service auditd restart
:
CIS_COMMANDS

setting 4.1.3.33 all review 'Ensure audit of semanage command (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
service auditd restart
:
CIS_COMMANDS

setting 4.1.3.34 all review 'Ensure audit of the setsebool command. (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
service auditd restart
:
CIS_COMMANDS

setting 4.1.3.35 all review 'Ensure audit of the chcon command (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
service auditd restart
:
CIS_COMMANDS

setting 4.1.3.36 all review 'Ensure audit of the userhelper command (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
service auditd restart
:
CIS_COMMANDS

setting 4.1.3.37 all review 'Ensure audit of the mount command and syscall (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
service auditd restart
:
CIS_COMMANDS

setting 4.1.3.38 all review 'Ensure audit of the su command (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
service auditd restart
:
CIS_COMMANDS

setting 4.1.3.39 all review 'Ensure audit of setfiles command (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
service auditd restart
:
CIS_COMMANDS

setting 4.1.3.40 all review 'Ensure audit all uses of the newgrp command (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
service auditd restart
:
CIS_COMMANDS

setting 4.1.4.1 all review 'Ensure Audit logs are owned by root and mode 0600 or less permissive (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod 0600 [audit_file]

chown root:root [audit_file]
:
CIS_COMMANDS

setting 5.2.4 all review 'Ensure users must provide password for escalation (Automated)' 'a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
vim /etc/sudoers

grep -i nopasswd /etc/sudoers.d/* || true

vim /etc/sudoers.d/path_of_file
:
CIS_COMMANDS

setting 5.2.5 all review 'Ensure users must re-authenticate for privilege escalation (Automated)' 'a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
vim /etc/sudoers

grep -i authenticate /etc/sudoers /etc/sudoers.d/* || true

vim /etc/sudoers.d/{path_of_file}
:
CIS_COMMANDS

setting 5.2.7 all review 'Ensure sudo authentication timeout is configured (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
visudo
:
CIS_COMMANDS

setting 5.3.1 all review 'Ensure SSH is installed (Automated)' 'it can cut off remote access' <<'CIS_COMMANDS'
set -e
yum install openssh-server
:
CIS_COMMANDS

setting 5.3.2 all ready 'Ensure SSH is running (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl --now enable sshd.service
:
CIS_COMMANDS

setting 5.3.16 all review 'Ensure only FIPS 140-2 ciphers are used for SSH (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
systemctl restart sshd.service
:
CIS_COMMANDS

setting 5.3.26 all review 'Ensure RSA rhosts authentication is not allowed (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
systemctl restart sshd.service
:
CIS_COMMANDS

setting 5.3.27 all review 'Ensure Printlastlog is enabled (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
systemctl restart sshd.service
:
CIS_COMMANDS

setting 5.3.28 all review 'Ensure SSH IgnoreUserKnownHosts is enabled (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
systemctl restart sshd.service
:
CIS_COMMANDS

setting 5.3.30 all review 'Ensure SSH does not permit GSSAPI (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
systemctl restart sshd.service
:
CIS_COMMANDS

setting 5.3.31 all review 'Ensure SSH does not permit Kerberos authentication (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
systemctl restart sshd.service
:
CIS_COMMANDS

setting 5.3.32 all review 'Ensure SSH performs checks of home directory configuration files (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
systemctl restart sshd.service
:
CIS_COMMANDS

setting 5.3.33 all review 'Ensure SSH uses privilege separation (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
systemctl restart sshd.service
:
CIS_COMMANDS

setting 5.3.34 all review 'Ensure SSH compressions setting is delayed (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
systemctl restart sshd.service
:
CIS_COMMANDS

setting 5.3.36 all review 'Ensure no ".shosts" files exist on the system (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
rm /[path]/[to]/[file]/.shosts
:
CIS_COMMANDS

setting 5.3.37 all review 'Ensure no "shosts.equiv" files exist on the system (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
rm /[path]/[to]/[file]/shosts.equiv
:
CIS_COMMANDS

setting 5.5.1.8 all review 'Ensure password expiration is 60 Day maximum for existing passwords (Automated)' 'it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
chage -M 60 [user]
:
CIS_COMMANDS

setting 5.5.7 all review 'Ensure multi-factor authentication is enable for users (Automated)' 'it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
authconfig --enablesmartcard --smartcardaction=0 --update
authconfig --enablerequiresmartcard -update
:
CIS_COMMANDS

setting 5.5.9 all review 'Ensure local interactive user accounts umask is 077 (Automated)' 'it uses an example user name' <<'CIS_COMMANDS'
set -e
~]$ echo 'umask 077' [] /home/user/path_to_file
:
CIS_COMMANDS

setting 6.1.15 all review 'Ensure the file permissions ownership and group membership of system files and commands match the vendor values (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
rpm -qf <filename>

rpm --setugids <packagename>

rpm --setperms <packagename>
:
CIS_COMMANDS

setting 6.2.18 all review 'Ensure there are no unnecessary accounts (Manual)' 'CIS marks it as Manual; it restarts the computer or removes data' <<'CIS_COMMANDS'
set -e
userdel -r user's username
:
CIS_COMMANDS

setting 6.2.19 all review 'Ensure all local interactive user home directories are group- owned (Automated)' 'it uses an example user name' <<'CIS_COMMANDS'
set -e
chgrp users /home/smithj
:
CIS_COMMANDS

setting 6.2.20 all review 'Ensure that all files and directories contained in local interactive user home directories are owned by the user (Automated)' 'it has a placeholder to fill in; it uses an example user name; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
chown smithj /home/smithj/<file or directory>
:
CIS_COMMANDS

setting 6.2.21 all review 'Ensure local interactive user is a member of the group owner. (Automated)' 'it has a placeholder to fill in; it uses an example user name' <<'CIS_COMMANDS'
set -e
chgrp users /home/smithj/<file>
:
CIS_COMMANDS

setting 6.2.22 all review 'Ensure users'\'' files and directories within the home directory permissions are 750 or more restrictive (Automated)' 'it has a placeholder to fill in; it uses an example user name' <<'CIS_COMMANDS'
set -e
chmod 0750 /home/smithj/<file>
:
CIS_COMMANDS

setting 6.2.23 all review 'Ensure local interactive users'\'' dot files for are owned by the user or root. (Automated)' 'it uses an example user name; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
chown smithj /home/smithj/.*
:
CIS_COMMANDS

setting 6.2.24 all review 'Ensure local interactive users'\'' dot files are group-owned by the users group or root. (Automated)' 'it has a placeholder to fill in; it uses an example user name' <<'CIS_COMMANDS'
set -e
chgrp users /home/smithj/<file>
:
CIS_COMMANDS

setting 6.2.25 all review 'Ensure users'\'' dot files have 0740 or less set. (Automated)' 'it has a placeholder to fill in; it uses an example user name; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
chmod 0740 /home/smithj/.<INIT_FILE>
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
