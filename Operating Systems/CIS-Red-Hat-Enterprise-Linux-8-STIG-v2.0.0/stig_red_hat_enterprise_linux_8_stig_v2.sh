#!/usr/bin/env bash
# CIS Red Hat Enterprise Linux 8 STIG Benchmark v2.0.0 - STIG
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./stig_red_hat_enterprise_linux_8_stig_v2.sh                          list the settings, change nothing
#   ./stig_red_hat_enterprise_linux_8_stig_v2.sh --show                   list them with their commands
#   sudo ./stig_red_hat_enterprise_linux_8_stig_v2.sh --apply             run every "ready" setting
#   sudo ./stig_red_hat_enterprise_linux_8_stig_v2.sh --apply --only ID   run one setting, also a "review" one
#
# Other options: --profile server|workstation|master|worker|edge, --skip ID, --force (ignore the system check)
# Read the commands and test on a virtual machine first.

APPLY=0; SHOW=0; FORCE=0; PROFILE=""; ONLY=" "; SKIP=" "
NEED_ROOT=1; WANT_SYSTEM='Linux'; WANT_ID='rhel'; WANT_VERSION='8'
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
        echo "This script is for Red Hat Enterprise Linux 8 STIG, but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/stig_red_hat_enterprise_linux_8_stig_v2-$(date +%Y%m%d-%H%M%S).log"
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

TOTAL=159; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 1.2.1.6 all review 'Ensure cryptographic verification of vendor software packages (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
cp /media/cdrom/RPM-GPG-KEY-redhat-release /etc/pki/rpm-gpg/

rpm --import /etc/pki/rpm-gpg/RPM-GPG-KEY-redhat-release
:
CIS_COMMANDS

setting 1.2.2.2 all review 'Ensure vendor packaged system security patches and updates are installed (Manual)' 'CIS marks it as Manual; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
dnf update

dnf needs-restarting -r
:
CIS_COMMANDS

setting 1.2.2.3 all review 'Ensure Operating System is a vendor-supported release (Manual)' 'CIS marks it as Manual' <<'CIS_COMMANDS'
set -e
dnf update
:
CIS_COMMANDS

setting 1.3.1.8 all ready 'Ensure the operating system has the policycoreutils package installed (Automated)' '' <<'CIS_COMMANDS'
set -e
dnf install policycoreutils
:
CIS_COMMANDS

setting 1.3.1.10 all review 'Ensure SELinux prevents nonprivileged users from executing privileged functions (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
semanage login -a -s sysadm_u <username>

semanage login -m -s sysadm_u <username>

semanage login -a -s staff_u <username>

semanage login -m -s staff_u <username>

semanage login -a -s user_u <username>

semanage login -m -s user_u <username>

sudo setsebool -P ssh_sysadm_login on
:
CIS_COMMANDS

setting 1.4.5 all review 'Ensure a unique name is set as the superusers account (BIOS) (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
grub2-mkconfig -o /boot/grub2/grub.cfg
:
CIS_COMMANDS

setting 1.4.6 all review 'Ensure a unique name is set as the superusers account (UEFI) (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
grub2-mkconfig -o /boot/efi/EFI/redhat/grub.cfg
:
CIS_COMMANDS

setting 1.4.7 all review 'Ensure the operating system is not configured to reboot the system when Ctrl-Alt-Delete is pressed seven times within two seconds (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
systemctl daemon-reload
:
CIS_COMMANDS

setting 1.4.8 all review 'Ensure GRUB 2 is configured to enable page poisoning to mitigate use-after-free vulnerabilities (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
grubby --update-kernel=ALL --args="page_poison=1"
:
CIS_COMMANDS

setting 1.4.9 all review 'Ensure GRUB 2 is configured to enable poisoning of SLUB/SLAB objects to mitigate use-after-free vulnerabilities (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
grubby --update-kernel=ALL --args="slub_debug=P"
:
CIS_COMMANDS

setting 1.4.10 all review 'Ensure GRUB 2 is configured to disable vsyscalls (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
grubby --update-kernel=ALL --args="vsyscall=none"
:
CIS_COMMANDS

setting 1.5.5 all review 'Ensure the storing of core dumps is disabled (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sysctl --system
:
CIS_COMMANDS

setting 1.5.6 all review 'Ensure the operating system is not configured to acquire save or process core dumps (Automated)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
systemctl disable --now systemd-coredump.socket
systemctl mask systemd-coredump.socket
Created symlink /etc/systemd/system/systemd-coredump.socket -> /dev/null

systemctl daemon-reload
:
CIS_COMMANDS

setting 1.5.7 all ready 'Ensure kernel core dumps are disabled unless needed (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl disable kdump.service
:
CIS_COMMANDS

setting 1.5.8 all ready 'Ensure the operating system enables hardening for the BPF JIT (Automated)' '' <<'CIS_COMMANDS'
set -e
printf "%s\n" "net.core.bpf_jit_harden = 2" >> /etc/sysctl.d/60-net_core_sysctl.conf

sysctl -w net.core.bpf_jit_harden=2
:
CIS_COMMANDS

setting 1.5.9 all review 'Ensure kernel page-table isolation is enabled (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
grubby --update-kernel=ALL --args="pti=on"
:
CIS_COMMANDS

setting 1.5.11 all ready 'Ensure the operating system disables the use of user namespaces (Automated)' '' <<'CIS_COMMANDS'
set -e
printf "%s\n" "user.max_user_namespaces = 0" >> /etc/sysctl.d/60-user_sysctl.conf

sysctl -w user.max_user_namespaces=0
:
CIS_COMMANDS

setting 1.5.12 all ready 'Ensure kernel image loading is disabled (Automated)' '' <<'CIS_COMMANDS'
set -e
printf '\n%s' "kernel.kexec_load_disabled = 1" >> /etc/sysctl.d/60-kernel_sysctl.conf

sysctl -w kernel.kexec_load_disabled=1
:
CIS_COMMANDS

setting 1.5.13 all ready 'Ensure the operating system is configured to enable DAC on symlinks (Automated)' '' <<'CIS_COMMANDS'
set -e
printf "%s\n" "fs.protected_symlinks = 1" >> /etc/sysctl.d/60-fs_sysctl.conf

sysctl -w fs.protected_symlinks=1
:
CIS_COMMANDS

setting 1.5.14 all review 'Ensure the operating system is configured to boot to the command line (Manual)' 'CIS marks it as Manual; it turns off the graphical desktop' <<'CIS_COMMANDS'
set -e
systemctl set-default multi-user.target
:
CIS_COMMANDS

setting 1.5.15 all ready 'Ensure the operating system is configured to enable DAC on hardlinks (Automated)' '' <<'CIS_COMMANDS'
set -e
printf '\n%s' "fs.protected_hardlinks = 1" >> /etc/sysctl.d/60-fs_sysctl.conf

sysctl -w fs.protected_hardlinks=1
:
CIS_COMMANDS

setting 1.5.16 all review 'Ensure the operating system restricts exposed kernel pointer addresses access (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
sysctl --system
:
CIS_COMMANDS

setting 1.5.17 all ready 'Ensure the operating system is configured to restrict access to the kernel message buffer (Automated)' '' <<'CIS_COMMANDS'
set -e
printf '\n%s' "kernel.dmesg_restrict = 1" >> /etc/sysctl.d/60-kernel_sysctl.conf

sysctl -w kernel.dmesg_restrict=1
:
CIS_COMMANDS

setting 1.5.19 all ready 'Ensure the operating system is configured to prevent kernel profiling by unprivileged users (Automated)' '' <<'CIS_COMMANDS'
set -e
printf '\n%s' "kernel.perf_event_paranoid = 2" >> /etc/sysctl.d/60-kernel_sysctl.conf

sysctl -w kernel.perf_event_paranoid=2
:
CIS_COMMANDS

setting 1.5.20 all ready 'Ensure the operating system restricts usage of ptrace to descendant processes (Automated)' '' <<'CIS_COMMANDS'
set -e
printf "%s\n" "kernel.yama.ptrace_scope = 1" >> /etc/sysctl.d/60-kernel_sysctl.conf

sysctl -w kernel.yama.ptrace_scope=1
:
CIS_COMMANDS

setting 1.5.21 all ready 'Ensure the operating system prevents privilege escalation through the kernel by disabling access to the bpf syscall (Automated)' '' <<'CIS_COMMANDS'
set -e
printf '\n%s' "kernel.unprivileged_bpf_disabled = 1" >> /etc/sysctl.d/60-kernel_sysctl.conf

sysctl -w kernel.unprivileged_bpf_disabled=1
:
CIS_COMMANDS

setting 1.5.22 all ready 'Ensure the operating system is not configured to reboot the system when Ctrl-Alt-Delete is pressed (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl disable ctrl-alt-del.target
systemctl mask ctrl-alt-del.target

systemctl daemon-reload
:
CIS_COMMANDS

setting 1.6.8 all review 'Ensure system-wide crypto policy is FIPS (Automated)' 'it also needs file content or a setting that is not a command; it restarts the computer or removes data; FIPS mode can stop software and remote connections from working' <<'CIS_COMMANDS'
set -e
fips-mode-setup --enable

reboot
:
CIS_COMMANDS

setting 1.6.10 all ready 'Ensure system-wide crypto policies are in effect (Automated)' '' <<'CIS_COMMANDS'
set -e
crypto_policy=
:
CIS_COMMANDS

setting 1.6.11 all review 'Ensure the operating system implements certificate status checking for multifactor authentication (Automated)' 'it also needs file content or a setting that is not a command; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
systemctl restart sssd.service
:
CIS_COMMANDS

setting 1.6.12 all review 'Ensure the OpenSSL library is configured to use only ciphers employing FIPS 140-2-approved algorithms (Automated)' 'FIPS mode can stop software and remote connections from working' <<'CIS_COMMANDS'
set -e
fips-mode-setup --enable
:
CIS_COMMANDS

setting 1.8.10 all review 'Ensure the operating system is not configured to reboot the system when Ctrl-Alt-Delete is pressed when using a graphical user interface (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
dconf update
:
CIS_COMMANDS

setting 1.8.12 all review 'Ensure the operating system initiates a session lock a for graphical user interfaces when the screensaver is activated (Automated)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
touch /etc/dconf/db/local.d/00-screensaver
[org/gnome/desktop/screensaver]
lock-delay=uint32 5

dconf update
:
CIS_COMMANDS

setting 1.8.14 all review 'Ensure the operating system disables the user logon list for graphical user interfaces (Automated)' 'a long script had wrapped lines' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   if ! grep -P -- '^\h*\[org/gnome/login-screen\]\h*$', then
      printf '\n%s' "[org/gnome/login-screen]" "disable-user-list=true" >> /etc/dconf/db/gdm.d/00-login-screen
   else
      printf '\n%s\n' "disable-user-list=true" >> /etc/dconf/db/gdm.d/00-login-screen
   fi
}

dconf update
CIS_COMMANDS

setting 1.8.15 all review 'Ensure GDM login banner displays the Mandatory DoD Notice and Consent Banner (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
dconf update
systemctl reload-or-restart gdm
:
CIS_COMMANDS

setting 1.8.16 all review 'Ensure the operating system prevents users from overriding the session idle-delay setting for the graphical user interface (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
touch /etc/dconf/db/local.d/locks/session
:
CIS_COMMANDS

setting 1.8.17 all review 'Ensure the operating system prevents users from overriding the screensaver lock-enabled setting for the graphical user interface (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
touch /etc/dconf/db/local.d/locks/session
:
CIS_COMMANDS

setting 1.8.19 all review 'Ensure the operating system enables a user'\''s session lock until that user re-establishes access (Automated)' 'part of it is file content or output, not a command; a file has to be edited; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
vi /etc/dconf/db/local.d/00-screensaver

# Set this to true to lock the screen when the screensaver activates
lock-enabled=true

dconf update
:
CIS_COMMANDS

setting 1.9 all review 'Ensure the "tmux" package installed (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
dnf install tmux
:
CIS_COMMANDS

setting 1.10 all ready 'Ensure the system has the packages required to enable the hardware random number generator entropy gatherer service (Automated)' '' <<'CIS_COMMANDS'
set -e
dnf install rng-tools
:
CIS_COMMANDS

setting 1.11 all ready 'Ensure the mailx package is installed (Automated)' '' <<'CIS_COMMANDS'
set -e
dnf install mailx
:
CIS_COMMANDS

setting 1.12 all ready 'Ensure the operating system accepts PIV credentials (Automated)' '' <<'CIS_COMMANDS'
set -e
dnf install opensc
:
CIS_COMMANDS

setting 1.13 all ready 'Ensure the operating system has the packages required for multifactor authentication (Automated)' '' <<'CIS_COMMANDS'
set -e
dnf install openssl-pkcs11
:
CIS_COMMANDS

setting 2.1.22 all review 'Ensure automated bug reporting tools are not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
dnf remove abrt*
:
CIS_COMMANDS

setting 2.1.24 all review 'Ensure the sendmail package is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
dnf remove sendmail
:
CIS_COMMANDS

setting 2.1.25 all review 'Ensure the rsh-server package is not installed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
dnf remove rsh-server
:
CIS_COMMANDS

setting 2.1.26 all ready 'Ensure system daemons are prevented from using Kerberos for authentication (Automated)' '' <<'CIS_COMMANDS'
set -e
find /etc -mount -maxdepth 1 -type f -name '*.keytab' -exec rm -f {} +
:
CIS_COMMANDS

setting 2.1.27 all review 'Ensure the operating system is configured to mask the debug-shell systemd service (Automated)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
systemctl mask debug-shell.service
Created symlink /etc/systemd/system/debug-shell.service -> /dev/null

systemctl daemon-reload
:
CIS_COMMANDS

setting 2.1.28 all review 'Ensure the gssproxy package has not been installed on the system (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
dnf remove gssproxy
:
CIS_COMMANDS

setting 2.1.29 all review 'Ensure the iprutils package has not been installed on the system (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
dnf remove iprutils
:
CIS_COMMANDS

setting 2.1.30 all review 'Ensure the krb5-server package has not been installed on the system (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
dnf remove krb5-server
:
CIS_COMMANDS

setting 2.1.31 all review 'Ensure a TFTP server has not been installed on the system (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
dnf remove tftp-server
:
CIS_COMMANDS

setting 2.1.32 all review 'Ensure the tuned package has not been installed on the system (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
dnf remove tuned
:
CIS_COMMANDS

setting 2.1.33 all ready 'Ensure the operating system has enabled the hardware random number generator entropy gatherer service (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl start rngd.service
systemctl enable rngd.service
:
CIS_COMMANDS

setting 2.1.34 all ready 'Ensure the operating system is configured to prevent unrestricted mail relaying (Automated)' '' <<'CIS_COMMANDS'
set -e
postconf -e 'smtpd_client_restrictions = permit_mynetworks,reject'
:
CIS_COMMANDS

setting 2.2.6 all review 'Ensure krb5-workstation is not installed (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
dnf remove krb5-workstation

dnf update krb5-workstation
:
CIS_COMMANDS

setting 2.5.1 all review 'Ensure USBGuard is installed on the operating system (Automated)' 'it can block keyboards and other USB devices' <<'CIS_COMMANDS'
set -e
dnf install usbguard.x86_64
:
CIS_COMMANDS

setting 2.5.2 all review 'Ensure USBGuard has a policy configured (Manual)' 'CIS marks it as Manual; it can block keyboards and other USB devices' <<'CIS_COMMANDS'
set -e
usbguard generate-policy > /etc/usbguard/rules.conf
:
CIS_COMMANDS

setting 2.5.4 all review 'Ensure the usbguard service is enabled and active (Automated)' 'it can block keyboards and other USB devices' <<'CIS_COMMANDS'
set -e
systemctl enable usbguard.service
systemctl start usbguard.service
:
CIS_COMMANDS

setting 2.6.1 all ready 'Ensure fapolicyd is installed (Automated)' '' <<'CIS_COMMANDS'
set -e
dnf install fapolicyd.x86_64
:
CIS_COMMANDS

setting 2.6.2 all review 'Ensure fapolicyd employs a deny-all, permit-by-exception policy (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
mount | egrep '^tmpfs| ext4| ext3| xfs' | awk '{ printf "%s\n", $3 }' >> /etc/fapolicyd/fapolicyd.mounts
:
CIS_COMMANDS

setting 2.6.3 all review 'Ensure fapolicyd is enabled and running (Automated)' 'it blocks programs that are not on its list' <<'CIS_COMMANDS'
set -e
systemctl enable --now fapolicyd
:
CIS_COMMANDS

setting 3.1.4 all review 'Ensure network interfaces are not in promiscuous mode (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
ip link set dev <devicename> multicast off promisc off
:
CIS_COMMANDS

setting 3.2.5 all review 'Ensure atm kernel module is not available (Automated)' 'a long script had wrapped lines; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   a_output2=() a_output3=() l_dl="" l_mod_name="atm" l_mod_type="net"
   l_mod_path="$(readlink -f /lib/modules/**/kernel/$l_mod_type | sort -u)"
   f_module_fix()
   {
      l_dl="y" a_showconfig=()
      while IFS= read -r l_showconfig; do
         a_showconfig+=("$l_showconfig")
      done < <(modprobe --showconfig | grep -P --'\b(install|blacklist)\h+'"${l_mod_chk_name//-/_}"'\b')
      if  lsmod | grep "$l_mod_chk_name" &> /dev/null; then
         a_output2+=(" - unloading kernel module: \"$l_mod_name\"")
         modprobe -r "$l_mod_chk_name" 2>/dev/null; rmmod "$l_mod_name"
2>/dev/null
      fi
      if ! grep -Pq -- '\binstall\h+'"${l_mod_chk_name//-/_}"'\h+(\/usr)?\/bin\/(true|false)\b' <<< "${a_showconfig[*]}"; then
         a_output2+=(" - setting kernel  module: \"$l_mod_name\" to \"$(readlink -f /bin/false)\"")
         printf '%s\n' "install $l_mod_chk_name $(readlink -f /bin/false)" >> /etc/modprobe.d/"$l_mod_name".conf
      fi
      if ! grep -Pq -- '\bblacklist\h+'"${l_mod_chk_name//-/_}"'\b' <<< "${a_showconfig[*]}"; then
         a_output2+=(" - denylisting kernel module: \"$l_mod_name\"")
         printf '%s\n' "blacklist $l_mod_chk_name" >> /etc/modprobe.d/"$l_mod_name".conf
      fi
   }
   for l_mod_base_directory in $l_mod_path; do # Check if the module exists on the system
      if [ -d "$l_mod_base_directory/${l_mod_name/-/\/}" ] && [ -n "$(ls -A "$l_mod_base_directory/${l_mod_name/-/\/}")" ]; then
         a_output3+=("  - \"$l_mod_base_directory\"")
         l_mod_chk_name="$l_mod_name"
         [[ "$l_mod_name" =~ overlay ]] && l_mod_chk_name="${l_mod_name::-2}"
         [ "$l_dl" != "y" ] && f_module_fix
      else
         printf '%s\n' " - kernel module: \"$l_mod_name\" doesn't exist in \"$l_mod_base_directory\""
      fi
   done
   [ "${#a_output3[@]}" -gt 0 ] && printf '%s\n' "" " -- INFO --" " - module: \"$l_mod_name\" exists in:" "${a_output3[@]}"
   [ "${#a_output2[@]}" -gt 0 ] && printf '%s\n' "" "${a_output2[@]}" || printf '%s\n' "" " - No changes needed"
   printf '%s\n' "" " - remediation of kernel module: \"$l_mod_name\" complete" ""
}
CIS_COMMANDS

setting 3.2.6 all review 'Ensure bluetooth kernel module is not available (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   a_output2=() a_output3=() l_dl="" l_mod_name="bluetooth" l_mod_type="net"
   l_mod_path="$(readlink -f /lib/modules/**/kernel/$l_mod_type | sort -u)"
   f_module_fix()
   {
      l_dl="y" a_showconfig=()
      while IFS= read -r l_showconfig; do
         a_showconfig+=("$l_showconfig")
      done < <(modprobe --showconfig | grep -P --'\b(install|blacklist)\h+'"${l_mod_chk_name//-/_}"'\b')
      if  lsmod | grep "$l_mod_chk_name" &> /dev/null; then
         a_output2+=(" - unloading kernel module: \"$l_mod_name\"")
         modprobe -r "$l_mod_chk_name" 2>/dev/null; rmmod "$l_mod_name"
2>/dev/null
      fi
      if ! grep -Pq -- '\binstall\h+'"${l_mod_chk_name//-/_}"'\h+(\/usr)?\/bin\/(true|false)\b' <<< "${a_showconfig[*]}"; then
         a_output2+=(" - setting kernel  module: \"$l_mod_name\" to \"$(readlink -f /bin/false)\"")
         printf '%s\n' "install $l_mod_chk_name $(readlink -f /bin/false)" >> /etc/modprobe.d/"$l_mod_name".conf
      fi
      if ! grep -Pq -- '\bblacklist\h+'"${l_mod_chk_name//-/_}"'\b' <<< "${a_showconfig[*]}"; then
         a_output2+=(" - denylisting kernel module: \"$l_mod_name\"")
         printf '%s\n' "blacklist $l_mod_chk_name" >> /etc/modprobe.d/"$l_mod_name".conf
      fi
   }
   for l_mod_base_directory in $l_mod_path; do # Check if the module exists on the system
      if [ -d "$l_mod_base_directory/${l_mod_name/-/\/}" ] && [ -n "$(ls -A "$l_mod_base_directory/${l_mod_name/-/\/}")" ]; then
         a_output3+=("  - \"$l_mod_base_directory\"")
         l_mod_chk_name="$l_mod_name"
         [[ "$l_mod_name" =~ overlay ]] && l_mod_chk_name="${l_mod_name::-2}"
         [ "$l_dl" != "y" ] && f_module_fix
      else
         printf '%s\n' " - kernel module: \"$l_mod_name\" doesn't exist in \"$l_mod_base_directory\""
      fi
   done
   [ "${#a_output3[@]}" -gt 0 ] && printf '%s\n' "" " -- INFO --" " - module: \"$l_mod_name\" exists in:" "${a_output3[@]}"
   [ "${#a_output2[@]}" -gt 0 ] && printf '%s\n' "" "${a_output2[@]}" || printf '%s\n' "" " - No changes needed"
   printf '%s\n' "" " - remediation of kernel module: \"$l_mod_name\" complete" ""
}
CIS_COMMANDS

setting 3.2.7 all review 'Ensure can kernel module is not available (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   a_output2=() a_output3=() l_dl="" l_mod_name="can" l_mod_type="net"
   l_mod_path="$(readlink -f /lib/modules/**/kernel/$l_mod_type | sort -u)"
   f_module_fix()
   {
      l_dl="y" a_showconfig=()
      while IFS= read -r l_showconfig; do
         a_showconfig+=("$l_showconfig")
      done < <(modprobe --showconfig | grep -P --'\b(install|blacklist)\h+'"${l_mod_chk_name//-/_}"'\b')
      if  lsmod | grep "$l_mod_chk_name" &> /dev/null; then
         a_output2+=(" - unloading kernel module: \"$l_mod_name\"")
         modprobe -r "$l_mod_chk_name" 2>/dev/null; rmmod "$l_mod_name"
2>/dev/null
      fi
      if ! grep -Pq -- '\binstall\h+'"${l_mod_chk_name//-/_}"'\h+(\/usr)?\/bin\/(true|false)\b' <<< "${a_showconfig[*]}"; then
         a_output2+=(" - setting kernel  module: \"$l_mod_name\" to \"$(readlink -f /bin/false)\"")
         printf '%s\n' "install $l_mod_chk_name $(readlink -f /bin/false)" >> /etc/modprobe.d/"$l_mod_name".conf
      fi
      if ! grep -Pq -- '\bblacklist\h+'"${l_mod_chk_name//-/_}"'\b' <<< "${a_showconfig[*]}"; then
         a_output2+=(" - denylisting kernel module: \"$l_mod_name\"")
         printf '%s\n' "blacklist $l_mod_chk_name" >> /etc/modprobe.d/"$l_mod_name".conf
      fi
   }
   for l_mod_base_directory in $l_mod_path; do # Check if the module exists on the system
      if [ -d "$l_mod_base_directory/${l_mod_name/-/\/}" ] && [ -n "$(ls -A "$l_mod_base_directory/${l_mod_name/-/\/}")" ]; then
         a_output3+=("  - \"$l_mod_base_directory\"")
         l_mod_chk_name="$l_mod_name"
         [[ "$l_mod_name" =~ overlay ]] && l_mod_chk_name="${l_mod_name::-2}"
         [ "$l_dl" != "y" ] && f_module_fix
      else
         printf '%s\n' " - kernel module: \"$l_mod_name\" doesn't exist in \"$l_mod_base_directory\""
      fi
   done
   [ "${#a_output3[@]}" -gt 0 ] && printf '%s\n' "" " -- INFO --" " - module: \"$l_mod_name\" exists in:" "${a_output3[@]}"
   [ "${#a_output2[@]}" -gt 0 ] && printf '%s\n' "" "${a_output2[@]}" || printf '%s\n' "" " - No changes needed"
   printf '%s\n' "" " - remediation of kernel module: \"$l_mod_name\" complete" ""
}
CIS_COMMANDS

setting 3.3.12 all review 'Ensure net.ipv4.conf.all.forwarding is disabled (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
sysctl --system
:
CIS_COMMANDS

setting 3.4 all ready 'Ensure at least two name servers are configured if using DNS resolution (Automated)' '' <<'CIS_COMMANDS'
set -e
echo -n > /etc/resolv.conf
:
CIS_COMMANDS

setting 4.1.3 all review 'Ensure firewalld service is enabled and running (Automated)' 'a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
systemctl --now enable firewalld
:
CIS_COMMANDS

setting 4.1.7 all ready 'Ensure "firewalld" is installed (Automated)' '' <<'CIS_COMMANDS'
set -e
dnf install firewalld.noarch
:
CIS_COMMANDS

setting 4.1.8 all review 'Ensure "firewalld" is configured to employ a deny-all, allow- by-exception policy for allowing connections to other systems (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; a firewall change can cut off remote access' <<'CIS_COMMANDS'
set -e
firewall-cmd --permanent --new-zone=[custom]
cp /usr/lib/firewalld/zones/drop.xml /etc/firewalld/zones/[custom].xml

firewall-cmd --reload

firewall-cmd --set-default-zone=[custom]
:
CIS_COMMANDS

setting 5.1.1 all review 'Ensure openssh-server is installed (Automated)' 'it can cut off remote access' <<'CIS_COMMANDS'
set -e
dnf install openssh-server.x86_64
:
CIS_COMMANDS

setting 5.1.24 all review 'Ensure sshd private key files have a passcode (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
ssh-keygen -n <passphrase>
:
CIS_COMMANDS

setting 5.1.26 all review 'Ensure sshd ClientAliveInterval is configured (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl reload-or-restart sshd.service
:
CIS_COMMANDS

setting 5.1.27 all review 'Ensure sshd ClientAliveCountMax is configured (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl reload-or-restart sshd.service
:
CIS_COMMANDS

setting 5.1.32 all review 'Ensure sshd StrictModes is enabled (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl reload-or-restart sshd.service
:
CIS_COMMANDS

setting 5.1.33 all review 'Ensure sshd Banner is configured to display the Standard Mandatory DoD Notice and Consent Banner (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
a_dod_banner=("You are accessing a U.S. Government (USG) Information System (IS) that is provided for USG-authorized use only." "" "By using this IS (which includes any device attached to this IS), you consent to the following conditions:" "" "-The USG routinely intercepts and monitors communications on this IS for purposes including, but not limited to, penetration" "testing, COMSEC monitoring, network operations and defense, personnel misconduct (PM), law enforcement (LE), and" "counterintelligence (CI) investigations." "" "-At any time, the USG may inspect and seize data stored on this IS." "" "-Communications using, or data stored on, this IS are not private, are subject to routine monitoring, interception, and search," "and may be disclosed or used for any USG-authorized purpose." "" "-This IS includes security measures (e.g., authentication and access controls) to protect USG interests--not for your personal" "benefit or privacy." "" "-Notwithstanding the above, using this IS does not constitute consent to PM, LE or CI investigative searching or monitoring of" "the content of privileged communications, or work product, related to personal representation or services by attorneys," "psychotherapists, or clergy, and their assistants. Such communications and work product are private and confidential. See User" "Agreement for details.")
printf '%s\n' "${a_dod_banner[@]}" > "$(sshd -T | awk '$1 == "banner" {print $2}')"
:
CIS_COMMANDS

setting 5.1.34 all review 'Ensure sshd IgnoreUserKnownHosts is enabled (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl reload-or-restart sshd.service
:
CIS_COMMANDS

setting 5.1.36 all review 'Ensure sshd KerberosAuthentication is disabled (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl reload-or-restart sshd.service
:
CIS_COMMANDS

setting 5.1.37 all review 'Ensure sshd RekeyLimit is configured (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl reload-or-restart sshd.service
:
CIS_COMMANDS

setting 5.1.38 all review 'Ensure sshd PrintLastLog is enabled (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl reload-or-restart sshd.service
:
CIS_COMMANDS

setting 5.1.39 all ready 'Ensure SSH is loaded and active (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl unmask sshd.service
systemctl --now enable sshd.service
:
CIS_COMMANDS

setting 5.2.11 all review 'Ensure pam_succeed_if does not exist in /etc/pam.d/sudo (Automated)' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
vi /etc/pam.d/sudo
:
CIS_COMMANDS

setting 5.3.3.1.4 all review 'Ensure deny is configured on the pam_faillock module (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
systemctl restart sssd.service
:
CIS_COMMANDS

setting 5.3.3.1.6 all review 'Ensure fail_interval is configured on the pam_faillock module (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
systemctl restart sssd.service
:
CIS_COMMANDS

setting 5.3.3.1.8 all review 'Ensure unlock_time is configured on the pam_faillock module (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
systemctl restart sssd.service
:
CIS_COMMANDS

setting 5.3.3.1.10 all review 'Ensure dir is configured on the pam_faillock module (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
systemctl restart sssd.service
:
CIS_COMMANDS

setting 5.3.3.1.12 all review 'Ensure silent is set on the pam_faillock module (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
systemctl restart sssd.service
:
CIS_COMMANDS

setting 5.3.3.1.14 all review 'Ensure audit is set on the pam_faillock module (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
systemctl restart sssd.service
:
CIS_COMMANDS

setting 5.3.3.1.16 all review 'Ensure even_deny_root is set on the pam_faillock module (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
systemctl restart sssd.service
:
CIS_COMMANDS

setting 5.3.3.1.18 all review 'Ensure the use of a non-default faillock tally directory while SELinux enforces a targeted policy (Manual)' 'CIS marks it as Manual; it comes with an example to adapt; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
mkdir /var/log/faillock

semanage fcontext -a -t faillog_t "/var/log/faillock(/.*)?"

restorecon -R -v /var/log/faillock
:
CIS_COMMANDS

setting 5.3.3.1.19 all review 'Ensure the use of a non-default faillock tally directory on the pam_faillock module while SELinux enforces a targeted policy (Manual)' 'CIS marks it as Manual; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
semanage fcontext -a -t faillog_t "/var/log/faillock(/.*)?"

restorecon -R -v /var/log/faillock
:
CIS_COMMANDS

setting 5.3.3.4.5 all review 'Ensure pam_unix includes a FIPS 140-2 approved hashing algorithm (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_pam_profile="$(head -1 /etc/authselect/authselect.conf)"
   if grep -Pq -- '^custom\/' <<< "$l_pam_profile"; then
      l_pam_profile_path="/etc/authselect/$l_pam_profile"
   else
      l_pam_profile_path="/usr/share/authselect/default/$l_pam_profile"
   fi
   grep -P --'^\h*password\h+(requisite|required|sufficient)\h+pam_unix\.so\h+([^#\n\r]+\h+)?sha512\b' "$l_pam_profile_path"/{password,system}-auth
}

#!/usr/bin/env bash
{
   l_pam_profile="$(head -1 /etc/authselect/authselect.conf)"
   if grep -Pq -- '^custom\/' <<< "$l_pam_profile"; then
      l_pam_profile_path="/etc/authselect/$l_pam_profile"
   else
      l_pam_profile_path="/usr/share/authselect/default/$l_pam_profile"
   fi
   for l_authselect_file in "$l_pam_profile_path"/password-auth "$l_pam_profile_path"/system-auth; do
      if grep -Pq '^\h*password\h+()\h+pam_unix\.so\h+([^#\n\r]+\h+)?sha512\b' "$l_authselect_file"; then
         echo "- The sha512 password hashing algorithm is correctly set"
      elif grep -Pq '^\h*password\h+()\h+pam_unix\.so\h+([^#\n\r]+\h+)?(md5|bigcrypt|sha256|blowfish|yescrypt)\b' "$l_authselect_file"; then
         echo "- An incorrect password hashing algorithm is set, updating to \"sha512\""
         sed -ri 's/(^\s*password\s+(requisite|required|sufficient)\s+pam_unix\.so\s+.*)(md5|bigcrypt|sha256|blowfish|yescrypt)(\s*.*)$/\1\4 sha512/g' "$l_authselect_file"
      else
         echo "No password hashing algorithm is set, updating to \"sha512\""
         sed -ri 's/(^\s*password\s+(requisite|required|sufficient)\s+pam_unix\.so\s+.*)$/& sha512/g' "$l_authselect_file"
      fi
   done
}

authselect apply-changes
CIS_COMMANDS

setting 5.3.3.6.1 all review 'Ensure the operating system uses multifactor authentication for local access to accounts (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
systemctl restart sssd.service
:
CIS_COMMANDS

setting 5.3.3.6.3 all review 'Ensure the certificate of the user or group is mapped to the corresponding user or group in the "sssd.conf" file (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
systemctl restart sssd.service
:
CIS_COMMANDS

setting 5.4.1.9 all review 'Ensure existing passwords use FIPS 140-2 approved cryptographic hashing algorithm (Automated)' 'a long script had wrapped lines; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   a_output2=()
   l_valid_shells="^($(awk -F\/ '$NF != "nologin" {print}' /etc/shells | sed -rn '/^\//{s,/,\\\\/,g;p}' | paste -s -d '|' - ))$"
   while IFS= read -r l_user; do
      while IFS= read -r l_fuser; do
         a_output2+=("  - User: \"$l_fuser\" password was not hashed using the sha512 hashing algorithm")
         if [ "$l_fuser" = "root" ]; then
            a_output2+=("    The root user needs a new password" \
            "    Either create a new password or lock the root account")
         else
            a_output2+=("    * Locking user: \"$l_fuser\"")
            passwd -l "$l_fuser"
         fi
      done < <(awk -F: '($1=="'"$l_user"'" && $2 !~ /^\!/ && $2 !~ /^!?\$6\$/) {print $1}' /etc/shadow)
   done < <(awk -v pat="$l_valid_shells" -F: '($(NF) ~ pat) {print $1}' /etc/passwd)
   if [ "${#a_output2[@]}" -le 0 ]; then
      printf '%s\n' "" "  - Remediation complete" "     No remediation required" ""
   else
      printf '%s\n' "" "${a_output2[@]}" ""
   fi
}
CIS_COMMANDS

setting 5.4.1.10 all review 'Ensure temporary accounts have been provisioned with an expiration date of 72 hours (Manual)' 'CIS marks it as Manual; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
chage -E `date -d "+3 days" +%Y-%m-%d` system_account_name
:
CIS_COMMANDS

setting 5.4.1.13 all review 'Ensure the maximum time period for existing passwords is restricted to 60 days (Automated)' 'it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
chage -M 60 [user]
:
CIS_COMMANDS

setting 5.4.3.4 all review 'Ensure emergency accounts have been provisioned with an expiration date of 72 hours (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
chage -E $(date -d +3days +%Y-%m-%d) <temporary_account_name>
:
CIS_COMMANDS

setting 5.4.3.5 all ready 'Ensure the account identifiers (individuals, groups, roles, and devices) are disabled after 35 days of inactivity (Automated)' '' <<'CIS_COMMANDS'
set -e
useradd -D -f 35
:
CIS_COMMANDS

setting 5.4.3.13 all review 'Ensure the operating system enables the user to initiate a session lock (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
tmux source-file /etc/tmux.conf
:
CIS_COMMANDS

setting 5.4.3.16 all review 'Ensure StopIdleSessionSec is configured (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl restart systemd-logind
:
CIS_COMMANDS

setting 6.1.4 all review 'Ensure AIDE is configured to use cryptographic mechanisms to protect the integrity of audit tools (Automated)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
Audit Tools
/usr/sbin/auditctl p+i+n+u+g+s+b+acl+xattrs+sha512
/usr/sbin/auditd p+i+n+u+g+s+b+acl+xattrs+sha512
/usr/sbin/ausearch p+i+n+u+g+s+b+acl+xattrs+sha512
/usr/sbin/aureport p+i+n+u+g+s+b+acl+xattrs+sha512
/usr/sbin/autrace p+i+n+u+g+s+b+acl+xattrs+sha512
/usr/sbin/rsyslogd p+i+n+u+g+s+b+acl+xattrs+sha512
/usr/sbin/augenrules p+i+n+u+g+s+b+acl+xattrs+sha512
:
CIS_COMMANDS

setting 6.2.2.3 all review 'Ensure all remote access methods are monitored (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
! rpm -q rsyslog &>/dev/null && dnf install rsyslog

systemctl reload-or-restart rsyslog.service
:
CIS_COMMANDS

setting 6.2.2.10 all review 'Ensure rsyslog is configured to log cron events (Automated)' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
systemctl restart rsyslog.service
:
CIS_COMMANDS

setting 6.2.2.11 all ready 'Ensure the rsyslog service is enabled and active (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl start rsyslog.service
systemctl enable rsyslog.service
:
CIS_COMMANDS

setting 6.2.2.12 all ready 'Ensure the operating system has the packages required for encrypting offloaded audit logs (Automated)' '' <<'CIS_COMMANDS'
set -e
yum install rsyslog-gnutls
:
CIS_COMMANDS

setting 6.2.3.2 all ready 'Ensure /var/log/messages mode is configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chmod 0640 /var/log/messages
:
CIS_COMMANDS

setting 6.2.3.3 all ready 'Ensure /var/log/messages owner is configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root /var/log/messages
:
CIS_COMMANDS

setting 6.2.3.4 all ready 'Ensure /var/log/messages group owner is configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chgrp root /var/log/messages
:
CIS_COMMANDS

setting 6.2.3.5 all ready 'Ensure /var/log is mode is configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chmod 0755 /var/log
:
CIS_COMMANDS

setting 6.2.3.6 all ready 'Ensure /var/log owner is configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root /var/log
:
CIS_COMMANDS

setting 6.2.3.7 all ready 'Ensure /var/log group owner is configured (Automated)' '' <<'CIS_COMMANDS'
set -e
chgrp root /var/log
:
CIS_COMMANDS

setting 6.3.1.5 all review 'Ensure the operating system allocates a sufficient audit_backlog_limit to capture processes that start prior to the audit daemon (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
grubby --update-kernel=ALL --args="audit_backlog_limit=8192"
:
CIS_COMMANDS

setting 6.3.3.22 all review 'Ensure successful and unsuccessful attempts to use the su command are collected (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/bin/su -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k privileged-priv_change" \
   >> /etc/audit/rules.d/50-privileged-priv_change.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.3.3.23 all review 'Ensure successful and unsuccessful attempts to use the sudo command are collected (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/bin/sudo -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k priv_cmd" \
   >> /etc/audit/rules.d/50-priv_cmd.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.3.3.24 all review 'Ensure successful and unsuccessful attempts to use the chsh command are collected (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/bin/chsh -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k priv_cmd" \
   >> /etc/audit/rules.d/50-priv_cmd.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.3.3.25 all review 'Ensure successful and unsuccessful attempts to use the crontab command are collected (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/bin/crontab -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k privileged-crontab" \
   >> /etc/audit/rules.d/50-privileged-crontab.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.3.3.26 all review 'Ensure successful and unsuccessful attempts to use the gpasswd command are collected (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/bin/gpasswd -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k privileged-gpasswd" \
   >> /etc/audit/rules.d/50-privileged-gpasswd.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.3.3.27 all review 'Ensure successful and unsuccessful attempts to use the newgrp command are collected (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/bin/newgrp -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k priv_cmd" \
   >> /etc/audit/rules.d/50-priv_cmd.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.3.3.28 all review 'Ensure successful and unsuccessful attempts to use the pam_timestamp_check command are collected (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/sbin/pam_timestamp_check -F perm=x -F
auid>=${UID_MIN} -F auid!=unset -k privileged-pam_timestamp_check" \
   >> /etc/audit/rules.d/50-privileged-pam_timestamp_check || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.3.3.29 all review 'Ensure successful and unsuccessful attempts to use the ssh-keysign command are collected (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions; it can cut off remote access' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/libexec/openssh/ssh-keysign -F perm=x -F
auid>=${UID_MIN} -F auid!=unset -k privileged-ssh" \
   >> /etc/audit/rules.d/50-privileged-ssh.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.3.3.30 all review 'Ensure successful and unsuccessful attempts to use the unix_chkpwd command are collected (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/sbin/unix_chkpwd -F perm=x -F
auid>=${UID_MIN} -F auid!=unset -k privileged-unix-update" \
   >> /etc/audit/rules.d/50-privileged-unix-update.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.3.3.31 all review 'Ensure successful and unsuccessful attempts to use the setsebool command are collected (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/sbin/setsebool -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k privileged-unix-update" \
   >> /etc/audit/rules.d/50-privileged-unix-update.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.3.3.32 all review 'Ensure successful and unsuccessful attempts to use the userhelper command are collected (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/sbin/userhelper -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k privileged-unix-update" \
   >> /etc/audit/rules.d/50-privileged-unix-update.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.3.3.33 all review 'Ensure successful and unsuccessful attempts to use the setfiles command are collected (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/sbin/setfiles -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k privileged-unix-update" \
   >> /etc/audit/rules.d/50-privileged-unix-update.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.3.3.34 all review 'Ensure successful and unsuccessful attempts to use the semanage command are collected (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/sbin/semanage -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k privileged-unix-update" \
   >> /etc/audit/rules.d/50-privileged-unix-update.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.3.3.35 all review 'Ensure successful and unsuccessful attempts to use the postqueue command are collected (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/sbin/postqueue -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k privileged-unix-update" \
   >> /etc/audit/rules.d/50-privileged-unix-update.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.3.3.36 all review 'Ensure successful and unsuccessful attempts to use the postdrop command are collected (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/sbin/postdrop -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k privileged-unix-update" \
   >> /etc/audit/rules.d/50-privileged-unix-update.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.3.3.37 all review 'Ensure successful and unsuccessful attempts to use the unix_update command are collected (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/sbin/unix_update -F perm=x -F
auid>=${UID_MIN} -F auid!=unset -k privileged-unix-update" \
   >> /etc/audit/rules.d/50-privileged-unix-update.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.3.3.38 all review 'Ensure successful and unsuccessful attempts to use the umount command are collected (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/bin/umount -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k privileged-mount" \
   >> /etc/audit/rules.d/50-privileged-mount.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.3.3.39 all review 'Ensure successful and unsuccessful attempts to use the mount command are collected (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/bin/mount -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k privileged-mount" \
   >> /etc/audit/rules.d/50-privileged-mount.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.3.3.40 all review 'Ensure successful and unsuccessful attempts to use the ssh-agent command are collected (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/bin/ssh-agent -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k privileged-ssh" \
   >> /etc/audit/rules.d/50-privileged-ssh.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.3.3.41 all review 'Ensure successful and unsuccessful attempts to use the passwd command are collected (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/bin/passwd -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k privileged-passwd" \
   >> /etc/audit/rules.d/50-privileged-passwd.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.3.3.42 all review 'Ensure successful and unsuccessful attempts to use the chage command are collected (Automated)' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
   [ -n "${UID_MIN}" ] && printf '\n%s\n' \
   "-a always,exit -F path=/usr/bin/chage -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k privileged-chage" \
   >> /etc/audit/rules.d/50-privileged-chage.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
CIS_COMMANDS

setting 6.3.3.43 all review 'Ensure the audit system prevents unauthorized changes to logon UIDs (Automated)' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
printf '\n%s\n' "--loginuid-immutable" >> /etc/audit/rules.d/98-oginuid-immutable.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 6.3.4.12 all review 'Ensure audit tools are mode 0755 or more restrictive (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod 0755 [audit_tool]
:
CIS_COMMANDS

setting 6.3.4.13 all review 'Ensure the audit tools are owned by root (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chown root [audit_tool]
:
CIS_COMMANDS

setting 6.3.4.14 all review 'Ensure audit tools are group owned by root (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chgrp root [audit_tool]
:
CIS_COMMANDS

setting 6.3.4.15 all review 'Ensure the audit log file directories are mode 0700 or more restrictive (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod 0700 [audit_log_directory]
:
CIS_COMMANDS

setting 6.3.4.16 all review 'Ensure the audit log file directory is owned by root (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chown root [audit_log_directory]
:
CIS_COMMANDS

setting 6.3.4.17 all review 'Ensure audit log files group owner is root (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chgrp root [audit_log_directory]
:
CIS_COMMANDS

setting 6.3.4.18 all ready 'Ensure audit log files are mode 0600 or more restrictive (Automated)' '' <<'CIS_COMMANDS'
set -e
chmod 0600 /var/log/audit/audit.log
:
CIS_COMMANDS

setting 7.1.14 all review 'Ensure there are no ".shosts" files on the operating system (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
rm /[path]/[to]/[file]/.shosts
:
CIS_COMMANDS

setting 7.1.15 all ready 'Ensure there are no "shosts.equiv" files on the operating system (Automated)' '' <<'CIS_COMMANDS'
set -e
rm /etc/ssh/shosts.equiv
:
CIS_COMMANDS

setting 7.1.16 all review 'Ensure system-wide shared library directories have mode 755 or less permissive (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod 755 [DIRECTORY]
:
CIS_COMMANDS

setting 7.1.17 all review 'Ensure system-wide shared library directories must be owned by root (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chown root [DIRECTORY]
:
CIS_COMMANDS

setting 7.1.18 all ready 'Ensure the system-wide shared library directories are group-owned by root or a system account (Automated)' '' <<'CIS_COMMANDS'
set -e
chgrp root [DIRECTORY}
:
CIS_COMMANDS

setting 7.1.21 all review 'Ensure local initialization files do not execute world- writable programs (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod 0755 <file>
:
CIS_COMMANDS

setting 7.1.22 all review 'Ensure the /bin /sbin /usr/bin /usr/sbin /usr/local/bin and /usr/local/sbin directories are mode 0755 or more restrictive (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod 0755 [FILE]
:
CIS_COMMANDS

setting 7.1.23 all review 'Ensure the /bin /sbin /usr/bin /usr/sbin /usr/local/bin and /usr/local/sbin directories are owned by root (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chown root [FILE]
:
CIS_COMMANDS

setting 7.1.24 all review 'Ensure the /bin /sbin /usr/bin /usr/sbin /usr/local/bin and /usr/local/sbin directories are group-owned by root (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chgrp root [FILE]
:
CIS_COMMANDS

setting 7.1.25 all review 'Ensure the system-wide shared library files are mode 0755 or more restrictive (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chmod 0755 [FILE]
:
CIS_COMMANDS

setting 7.1.26 all review 'Ensure the system-wide shared library files are owned by root (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chown root [FILE]
:
CIS_COMMANDS

setting 7.1.27 all review 'Ensure the system-wide shared library files are group- owned by root (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
chgrp root [FILE]
:
CIS_COMMANDS

setting 7.2.11 all review 'Ensure all files and directories in the local interactive user home directory are group-owned by a group that the user is a member of (Automated)' 'it has a placeholder to fill in; it uses an example user name' <<'CIS_COMMANDS'
set -e
chgrp smithj /home/smithj/<file or directory>
:
CIS_COMMANDS

setting 7.2.12 all review 'Ensure all files and directories in a local interactive user home directory are mode 0750 or more restrictive (Automated)' 'it has a placeholder to fill in; it uses an example user name' <<'CIS_COMMANDS'
set -e
chmod 0750 /home/smithj/<file or directory>
:
CIS_COMMANDS

setting 7.2.13 all review 'Ensure all local initialization files are mode 0740 or more restrictive (Automated)' 'it has a placeholder to fill in; it uses an example user name' <<'CIS_COMMANDS'
set -e
chmod g-wx,o-rwx /home/smithj/.<INIT_FILE>
:
CIS_COMMANDS

setting 7.2.14 all review 'Ensure local interactive user home directories group-owner is their primary GID (Automated)' 'it uses an example user name' <<'CIS_COMMANDS'
set -e
chgrp users /home/smithj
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
