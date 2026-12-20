#!/usr/bin/env bash
# CIS Amazon Linux 2 Benchmark v4.0.0 - Level 1
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l1_amazon_linux_2_v4.sh                          list the settings, change nothing
#   ./l1_amazon_linux_2_v4.sh --show                   list them with their commands
#   sudo ./l1_amazon_linux_2_v4.sh --apply             run every "ready" setting
#   sudo ./l1_amazon_linux_2_v4.sh --apply --only ID   run one setting, also a "review" one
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
        echo "This script is for Amazon Linux 2, but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/l1_amazon_linux_2_v4-$(date +%Y%m%d-%H%M%S).log"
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

TOTAL=171; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 1.1.1.1 server ready 'Ensure cramfs kernel module is not available' '' <<'CIS_COMMANDS'
set -e
modprobe -r cramfs 2>/dev/null || true
rmmod cramfs 2>/dev/null || true

printf '%s\n' "" "install cramfs /bin/false" >> /etc/modprobe.d/60-cramfs.conf

printf '%s\n' "" "blacklist cramfs" >> /etc/modprobe.d/60-cramfs.conf
:
CIS_COMMANDS

setting 1.1.1.2 server review 'Ensure hfs kernel module is not available' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
modprobe -r hfs 2>/dev/null || true
rmmod hfs 2>/dev/null || true

printf '%s\n' "" "install hfs /bin/false" >> /etc/modprobe.d/60-hfs.conf

printf '%s\n' "" "blacklist hfs" >> /etc/modprobe.d/60-hfs.conf
:
CIS_COMMANDS

setting 1.1.1.3 server ready 'Ensure hfsplus kernel module is not available' '' <<'CIS_COMMANDS'
set -e
modprobe -r hfsplus 2>/dev/null || true
rmmod hfsplus 2>/dev/null || true

printf '%s\n' "" "install hfsplus /bin/false" >> /etc/modprobe.d/60-hfsplus.conf

printf '%s\n' "" "blacklist hfsplus" >> /etc/modprobe.d/60-hfsplus.conf
:
CIS_COMMANDS

setting 1.1.1.4 server review 'Ensure overlay kernel module is not available' 'it can stop Snap packages or Docker from working' <<'CIS_COMMANDS'
set -e
modprobe -r overlay 2>/dev/null || true
rmmod overlay 2>/dev/null || true

printf '%s\n' "" "install overlay /bin/false" >> /etc/modprobe.d/60-overlay.conf

printf '%s\n' "" "blacklist overlay" >> /etc/modprobe.d/60-overlay.conf
:
CIS_COMMANDS

setting 1.1.1.5 server review 'Ensure squashfs kernel module is not available' 'it can stop Snap packages or Docker from working' <<'CIS_COMMANDS'
set -e
modprobe -r squashfs 2>/dev/null || true
rmmod squashfs 2>/dev/null || true

printf '%s\n' "" "install squashfs /bin/false" >> /etc/modprobe.d/60-squashfs.conf

printf '%s\n' "" "blacklist squashfs" >> /etc/modprobe.d/60-squashfs.conf
:
CIS_COMMANDS

setting 1.1.1.6 server ready 'Ensure udf kernel module is not available' '' <<'CIS_COMMANDS'
set -e
modprobe -r udf 2>/dev/null || true
rmmod udf 2>/dev/null || true

printf '%s\n' "" "install udf /bin/false" >> /etc/modprobe.d/60-udf.conf

printf '%s\n' "" "blacklist udf" >> /etc/modprobe.d/60-udf.conf
:
CIS_COMMANDS

setting 1.1.1.7 server review 'Ensure unused filesystems kernel modules are not available' 'part of it is file content or output, not a command; a command was rejoined from several lines; a long script had wrapped lines; it has alternatives or conditions; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
modprobe -r gfs2 2>/dev/null || true
rmmod gfs2 2>/dev/null || true

printf '%s\n' "" "blacklist gfs2" "install gfs2 /bin/false" >> /etc/modprobe.d/gfs2.conf

#!/usr/bin/env bash
{
   a_output2=(); a_output3=(); l_dl="" # Initialize arrays and clear variables
   l_mod_name="gfs2" # set module name
   l_mod_type="fs" # set module type
   l_mod_path="$(readlink -f /usr/lib/modules/**/kernel/$l_mod_type || readlink -f /lib/modules/**/kernel/$l_mod_type)"
   f_module_fix()
   {
      l_dl="y" # Set to ignore duplicate checks
      a_showconfig=() # Create array with modprobe output
      while IFS= read -r l_showconfig; do
         a_showconfig+=("$l_showconfig")
      done < <(modprobe --showconfig | grep -P --'\b(install|blacklist)\h+'"${l_mod_name//-/_}"'\b')
      if  lsmod | grep "$l_mod_name" &> /dev/null; then # Check if the module is currently loaded
         a_output2+=(" - unloading kernel module: \"$l_mod_name\"")
         modprobe -r "$l_mod_name" 2>/dev/null; rmmod "$l_mod_name"
2>/dev/null || true
      fi
      if ! grep -Pq -- '\binstall\h+'"${l_mod_name//-/_}"'\h+(\/usr)?\/bin\/(true|false)\b' <<< "${a_showconfig[*]}"; then
         a_output2+=(" - setting kernel module: \"$l_mod_name\" to \"$(readlink -f /bin/false)\"")
         printf '%s\n' "install $l_mod_name $(readlink -f /bin/false)" >> /etc/modprobe.d/"$l_mod_name".conf
      fi
      if ! grep -Pq -- '\bblacklist\h+'"${l_mod_name//-/_}"'\b' <<< "${a_showconfig[*]}"; then
         a_output2+=(" - denylisting kernel module: \"$l_mod_name\"")
         printf '%s\n' "blacklist $l_mod_name" >> /etc/modprobe.d/"$l_mod_name".conf
      fi
   }
   for l_mod_base_directory in $l_mod_path; do # Check if the module exists on the system
      if [ -d "$l_mod_base_directory/${l_mod_name/-/\/}" ] && [ -n "$(ls -A "$l_mod_base_directory/${l_mod_name/-/\/}")" ]; then
         a_output3+=("  - \"$l_mod_base_directory\"")
         [[ "$l_mod_name" =~ overlay ]] && l_mod_name="${l_mod_name::-2}"
         [ "$l_dl" != "y" ] && f_module_fix
      else
         echo -e " - kernel module: \"$l_mod_name\" doesn't exist in \"$l_mod_base_directory\""
      fi
   done
   [ "${#a_output3[@]}" -gt 0 ] && printf '%s\n' "" " -- INFO --" " - module: \"$l_mod_name\" exists in:" "${a_output3[@]}"
   [ "${#a_output2[@]}" -gt 0 ] && printf '%s\n' "" "${a_output2[@]}" || printf '%s\n' "" " - No changes needed"
   printf '%s\n' "" " - remediation of kernel module: \"$l_mod_name\" complete" ""
}
:
CIS_COMMANDS

setting 1.1.2.1.1 server review 'Ensure /tmp is tmpfs or a separate partition' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
systemctl unmask tmp.mount
:
CIS_COMMANDS

setting 1.1.2.1.2 server review 'Ensure nodev option set on /tmp partition' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /tmp
:
CIS_COMMANDS

setting 1.1.2.1.3 server review 'Ensure nosuid option set on /tmp partition' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /tmp
:
CIS_COMMANDS

setting 1.1.2.1.4 server review 'Ensure noexec option set on /tmp partition' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /tmp
:
CIS_COMMANDS

setting 1.1.2.2.2 server review 'Ensure nodev option set on /dev/shm partition' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /dev/shm
:
CIS_COMMANDS

setting 1.1.2.2.3 server review 'Ensure nosuid option set on /dev/shm partition' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /dev/shm
:
CIS_COMMANDS

setting 1.1.2.2.4 server review 'Ensure noexec option set on /dev/shm partition' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /dev/shm
:
CIS_COMMANDS

setting 1.1.2.3.2 server review 'Ensure nodev option set on /home partition' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /home
:
CIS_COMMANDS

setting 1.1.2.3.3 server review 'Ensure nosuid option set on /home partition' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /home
:
CIS_COMMANDS

setting 1.1.2.4.2 server review 'Ensure nodev option set on /var partition' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /var
:
CIS_COMMANDS

setting 1.1.2.4.3 server review 'Ensure nosuid option set on /var partition' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /var
:
CIS_COMMANDS

setting 1.1.2.5.2 server review 'Ensure nodev option set on /var/tmp partition' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /var/tmp
:
CIS_COMMANDS

setting 1.1.2.5.3 server review 'Ensure nosuid option set on /var/tmp partition' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /var/tmp
:
CIS_COMMANDS

setting 1.1.2.5.4 server review 'Ensure noexec option set on /var/tmp partition' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /var/tmp
:
CIS_COMMANDS

setting 1.1.2.6.2 server review 'Ensure nodev option set on /var/log partition' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /var/log
:
CIS_COMMANDS

setting 1.1.2.6.3 server review 'Ensure nosuid option set on /var/log partition' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /var/log
:
CIS_COMMANDS

setting 1.1.2.6.4 server review 'Ensure noexec option set on /var/log partition' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /var/log
:
CIS_COMMANDS

setting 1.1.2.7.2 server review 'Ensure nodev option set on /var/log/audit partition' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /var/log/audit
:
CIS_COMMANDS

setting 1.1.2.7.3 server review 'Ensure nosuid option set on /var/log/audit partition' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /var/log/audit
:
CIS_COMMANDS

setting 1.1.2.7.4 server review 'Ensure noexec option set on /var/log/audit partition' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
mount -o remount /var/log/audit
:
CIS_COMMANDS

setting 1.2.2 server review 'Ensure gpgcheck is globally activated' 'the next step depends on what the command shows; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
sed -i 's/^gpgcheck\s*=\s*.*/gpgcheck=1/' /etc/yum.conf

find /etc/yum.repos.d/ -name "*.repo" -exec echo "Checking:" {} \; -exec sed -ri 's/^gpgcheck\s*=\s*.*/gpgcheck=1/' {} \;
:
CIS_COMMANDS

setting 1.2.5 server review 'Ensure updates, patches, and additional security software are installed' 'it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
yum update
:
CIS_COMMANDS

setting 1.4.1.1 server ready 'Ensure SELinux is installed' '' <<'CIS_COMMANDS'
set -e
yum install libselinux
:
CIS_COMMANDS

setting 1.4.1.2 server review 'Ensure SELinux is not disabled in bootloader configuration' 'it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
grep -Prsq -- '^\h*linux\d*\h+([^#\n\r]+\h+)?(selinux|enforcing)=0\b' \
/boot/grub2 /boot/efi && grub2-mkconfig -o \
"$(grep -Psrl -- '^\h*linux\d*\h+' /boot/grub2/grub* /boot/efi/**/grub*)" || true
:
CIS_COMMANDS

setting 1.4.1.4 server review 'Ensure the SELinux mode is not disabled' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; it restarts the computer or removes data' <<'CIS_COMMANDS'
set -e
touch /.autorelabel

reboot

setenforce 1

setenforce 0
:
CIS_COMMANDS

setting 1.4.1.7 server review 'Ensure the MCS Translation Service (mcstrans) is not installed' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum remove mcstrans
:
CIS_COMMANDS

setting 1.5.1 server ready 'Ensure core file size is configured' '' <<'CIS_COMMANDS'
set -e
sed -ri '/^\s*[^#\n\r]+\s+hard\s+core\s+([1-9][0-9]*)/s/^/# /' /etc/security/limits.conf  /etc/security/limits.d/*

printf '%s\n' "" "* hard core 0" >> /etc/security/limits.d/60-limits.conf
:
CIS_COMMANDS

setting 1.5.2 server review 'Ensure fs.protected_hardlinks is configured' 'the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
sed -ri '^\s*fs.protected_hardlinks\s*=\s*0/s/^/#/g' "path/to/file/in/audit/filename"

sed -ri '/^\s*fs.protected_hardlinks\s*=\s*0/s/^/#/g' /etc/sysctl.d/99-sysctl.conf

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
printf '%s\n' "" "fs.protected_hardlinks = 1" >> /etc/sysctl.d/60-fs_sysctl.conf

sysctl --system
:
CIS_COMMANDS

setting 1.5.3 server review 'Ensure fs.protected_symlinks is configured' 'the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
sed -ri '^\s*fs.protected_symlinks\s*=\s*0/s/^/#/g' "path/to/file/in/audit/filename"

sed -ri '/^\s*fs.protected_symlinks\s*=\s*0/s/^/#/g' /etc/sysctl.d/99-sysctl.conf

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
printf '%s\n' "" "fs.protected_symlinks = 1" >> /etc/sysctl.d/60-fs_sysctl.conf

sysctl --system
:
CIS_COMMANDS

setting 1.5.4 server review 'Ensure fs.suid_dumpable is configured' 'the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
sed -ri '^\s*fs.suid_dumpable\s*=\s*1/s/^/#/g' "path/to/file/in/audit/filename"

sed -ri '/^\s*fs.suid_dumpable\s*=\s*1/s/^/#/g' /etc/sysctl.d/99-sysctl.conf

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
printf '%s\n' "" "fs.suid_dumpable = 0" >> /etc/sysctl.d/60-fs_sysctl.conf

sysctl --system
:
CIS_COMMANDS

setting 1.5.5 server review 'Ensure kernel.dmesg_restrict is configured' 'the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
sed -ri '^\s*kernel.dmesg_restrict\s*=\s*0/s/^/#/g' "path/to/file/in/audit/filename"

sed -ri '/^\s*kernel.dmesg_restrict\s*=\s*0/s/^/#/g' /etc/sysctl.d/99-sysctl.conf

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
printf '%s\n' "" "kernel.dmesg_restrict = 1" >> /etc/sysctl.d/60-kernel_sysctl.conf

sysctl --system
:
CIS_COMMANDS

setting 1.5.6 server review 'Ensure kernel.kptr_restrict is configured' 'it also needs file content or a setting that is not a command; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
sed -ri '^\s*kernel.kptr_restrict\s*=\s*(0|[3-9])/s/^/#/g' "path/to/file/in/audit/filename"

sed -ri '/^\s*kernel.kptr_restrict\s*=\s*(0|[3-9])/s/^/#/g' /etc/sysctl.d/99-sysctl.conf

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
printf '%s\n' "" "kernel.kptr_restrict = 2" >> /etc/sysctl.d/60-kernel_sysctl.conf

sysctl --system
:
CIS_COMMANDS

setting 1.5.7 server review 'Ensure kernel.yama.ptrace_scope is configured' 'it also needs file content or a setting that is not a command; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
sed -ri '^\s*kernel.yama.ptrace_scope\s*=\s*0/s/^/#/g' "path/to/file/in/audit/filename"

sed -ri '/^\s*kernel.yama.ptrace_scope\s*=\s*0/s/^/#/g' /etc/sysctl.d/99-sysctl.conf

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
printf '%s\n' "" "kernel.yama.ptrace_scope = 1" >> /etc/sysctl.d/60-kernel_sysctl.conf

sysctl --system
:
CIS_COMMANDS

setting 1.5.8 server review 'Ensure kernel.randomize_va_space is configured' 'the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
sed -ri '^\s*kernel.randomize_va_space\s*=\s*[0,1]/s/^/#/g' "path/to/file/in/audit/filename"

sed -ri '/^\s*kernel.randomize_va_space\s*=\s*[0,1]/s/^/#/g' /etc/sysctl.d/99-sysctl.conf

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
printf '%s\n' "" "kernel.randomize_va_space = 2" >> /etc/sysctl.d/60-kernel_sysctl.conf

sysctl --system
:
CIS_COMMANDS

setting 1.6.1 server review 'Ensure message of the day is configured properly' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
printf '%s\n' "Authorized users only. All activity may be monitored and reported." > /etc/update-motd.d/30-banner
:
CIS_COMMANDS

setting 1.6.2 server ready 'Ensure local login warning banner is configured properly' '' <<'CIS_COMMANDS'
set -e
echo "Authorized users only. All activity may be monitored and reported." > /etc/issue
:
CIS_COMMANDS

setting 1.6.3 server ready 'Ensure remote login warning banner is configured properly' '' <<'CIS_COMMANDS'
set -e
echo "Authorized users only. All activity may be monitored and reported." > /etc/issue.net
:
CIS_COMMANDS

setting 1.6.4 server review 'Ensure access to /etc/motd is configured' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
chown root:root $(readlink -e /etc/motd)
chmod u-x,go-wx $(readlink -e /etc/motd)

rm /etc/motd
:
CIS_COMMANDS

setting 1.6.5 server ready 'Ensure access to /etc/issue is configured' '' <<'CIS_COMMANDS'
set -e
chown root:root $(readlink -e /etc/issue)
chmod u-x,go-wx $(readlink -e /etc/issue)
:
CIS_COMMANDS

setting 1.6.6 server ready 'Ensure access to /etc/issue.net is configured' '' <<'CIS_COMMANDS'
set -e
chown root:root $(readlink -e /etc/issue.net)
chmod u-x,go-wx $(readlink -e /etc/issue.net)
:
CIS_COMMANDS

setting 2.1.1 server ready 'Ensure time synchronization is in use' '' <<'CIS_COMMANDS'
set -e
yum install chrony
:
CIS_COMMANDS

setting 2.1.3 server review 'Ensure chrony is not run as the root user' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl try-reload-or-restart chronyd.service
:
CIS_COMMANDS

setting 2.2.1 server review 'Ensure autofs services are not in use' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop autofs.service
yum remove autofs

systemctl stop autofs.service
systemctl mask autofs.service
:
CIS_COMMANDS

setting 2.2.2 server review 'Ensure avahi daemon services are not in use' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop avahi-daemon.socket avahi-daemon.service
yum remove avahi

systemctl stop avahi-daemon.socket avahi-daemon.service
systemctl mask avahi-daemon.socket avahi-daemon.service
:
CIS_COMMANDS

setting 2.2.3 server review 'Ensure dhcp server services are not in use' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop dhcpd.service dhcpd6.service
yum remove dhcp

systemctl stop dhcpd.service dhcpd6.service
systemctl mask dhcpd.service dhcpd6.service
:
CIS_COMMANDS

setting 2.2.4 server review 'Ensure dns server services are not in use' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop named.service
yum remove bind

systemctl stop named.service
systemctl mask named.service
:
CIS_COMMANDS

setting 2.2.5 server review 'Ensure dnsmasq services are not in use' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop dnsmasq.service
yum remove dnsmasq

systemctl stop dnsmasq.service
systemctl mask dnsmasq.service
:
CIS_COMMANDS

setting 2.2.6 server review 'Ensure samba file server services are not in use' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop smb.service
yum remove samba

systemctl stop smb.service
systemctl mask smb.service
:
CIS_COMMANDS

setting 2.2.7 server review 'Ensure ftp server services are not in use' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop vsftpd.service
yum remove vsftpd

systemctl stop vsftpd.service
systemctl mask vsftpd.service
:
CIS_COMMANDS

setting 2.2.8 server review 'Ensure message access server services are not in use' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop dovecot.socket dovecot.service cyrus-imapd.service
yum remove dovecot cyrus-imapd

systemctl stop dovecot.socket dovecot.service cyrus-imapd.service
systemctl mask dovecot.socket dovecot.service cyrus-imapd.service
:
CIS_COMMANDS

setting 2.2.9 server review 'Ensure network file system services are not in use' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop nfs-server.service
yum remove nfs-utils

systemctl stop nfs-server.service
systemctl mask nfs-server.service
:
CIS_COMMANDS

setting 2.2.10 server review 'Ensure nis server services are not in use' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop ypserv.service
yum remove ypserv

systemctl stop ypserv.service
systemctl mask ypserv.service
:
CIS_COMMANDS

setting 2.2.11 server review 'Ensure print server services are not in use' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop cups.socket cups.service
yum remove cups

systemctl stop cups.socket cups.service
systemctl mask cups.socket cups.service
:
CIS_COMMANDS

setting 2.2.12 server review 'Ensure rpcbind services are not in use' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop rpcbind.socket rpcbind.service
yum remove rpcbind

systemctl stop rpcbind.socket rpcbind.service
systemctl mask rpcbind.socket rpcbind.service
:
CIS_COMMANDS

setting 2.2.13 server review 'Ensure rsync services are not in use' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop rsyncd.socket rsyncd.service
yum remove rsync

systemctl stop rsyncd.socket rsyncd.service
systemctl mask rsyncd.socket rsyncd.service
:
CIS_COMMANDS

setting 2.2.14 server review 'Ensure snmp services are not in use' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop snmpd.service
yum remove net-snmp

systemctl stop snmpd.service
systemctl mask snmpd.service
:
CIS_COMMANDS

setting 2.2.15 server review 'Ensure telnet server services are not in use' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop telnet.socket
yum remove telnet-server

systemctl stop telnet.socket
systemctl mask telnet.socket
:
CIS_COMMANDS

setting 2.2.16 server review 'Ensure tftp server services are not in use' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop tftp.socket tftp.service
yum remove tftp-server

systemctl stop tftp.socket tftp.service
systemctl mask tftp.socket tftp.service
:
CIS_COMMANDS

setting 2.2.17 server review 'Ensure web proxy server services are not in use' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop squid.service
yum remove squid

systemctl stop squid.service
systemctl mask squid.service
:
CIS_COMMANDS

setting 2.2.18 server review 'Ensure web server services are not in use' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop httpd.socket httpd.service nginx.service
yum remove httpd nginx

systemctl stop httpd.socket httpd.service nginx.service
systemctl mask httpd.socket httpd.service nginx.service
:
CIS_COMMANDS

setting 2.2.19 server review 'Ensure xinetd services are not in use' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop xinetd.service
yum remove xinetd

systemctl stop xinetd.service
systemctl mask xinetd.service
:
CIS_COMMANDS

setting 2.2.21 server review 'Ensure mail transfer agents are configured for local-only mode' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl restart postfix
:
CIS_COMMANDS

setting 2.2.22 server review 'Ensure only approved services are listening on a network interface' 'it has a placeholder to fill in; it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop <service_name>.socket <service_name>.service
yum remove <package_name>

systemctl stop <service_name>.socket <service_name>.service
systemctl mask <service_name>.socket <service_name>.service
:
CIS_COMMANDS

setting 2.3.1 server review 'Ensure ftp client is not installed' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum remove ftp
:
CIS_COMMANDS

setting 2.3.3 server review 'Ensure nis client is not installed' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum remove ypbind
:
CIS_COMMANDS

setting 2.3.4 server review 'Ensure telnet client is not installed' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum remove telnet
:
CIS_COMMANDS

setting 2.3.5 server review 'Ensure tftp client is not installed' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
yum remove tftp
:
CIS_COMMANDS

setting 3.1.2 server review 'Ensure wireless interfaces are not available' 'a long script had wrapped lines; it turns off Wi-Fi' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   module_fix()
   {
      if ! modprobe -n -v "$l_mname" | grep -P -- '^\h*install \/bin\/(true|false)'; then
         echo -e " - setting module: \"$l_mname\" to be un-loadable"
         echo -e "install $l_mname /bin/false" >> /etc/modprobe.d/"$l_mname".conf
      fi
      if lsmod | grep "$l_mname" > /dev/null 2>&1; then
         echo -e " - unloading module \"$l_mname\""
         modprobe -r "$l_mname"
      fi
      if ! grep -Pq -- "^\h*blacklist\h+$l_mname\b" /etc/modprobe.d/*; then
         echo -e " - deny listing \"$l_mname\""
         echo -e "blacklist $l_mname" >> /etc/modprobe.d/"$l_mname".conf
      fi
   }
   if [ -n "$(find /sys/class/net/*/ -type d -name wireless)" ]; then
      l_dname=$(for driverdir in $(find /sys/class/net/*/ -type d -name wireless | xargs -0 dirname); do basename "$(readlink -f "$driverdir"/device/driver/module)";done | sort -u)
      for l_mname in $l_dname; do
         module_fix
      done
   fi
}
CIS_COMMANDS

setting 3.1.3 server review 'Ensure bluetooth services are not in use' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
systemctl stop bluetooth.service
dnf remove bluez

systemctl stop bluetooth.service
systemctl mask bluetooth.service
:
CIS_COMMANDS

setting 3.2.1 server ready 'Ensure can kernel module is not available' '' <<'CIS_COMMANDS'
set -e
modprobe -r can 2>/dev/null || true
rmmod can 2>/dev/null || true

printf '\n%s\n' "install can /bin/false" >> /etc/modprobe.d/60-can.conf

printf '\n%s\n' "blacklist can" >> /etc/modprobe.d/60-can.conf
:
CIS_COMMANDS

setting 3.2.2 server ready 'Ensure sctp kernel module is not available' '' <<'CIS_COMMANDS'
set -e
modprobe -r sctp 2>/dev/null || true
rmmod sctp 2>/dev/null || true

printf '\n%s\n' "install sctp /bin/false" >> /etc/modprobe.d/60-sctp.conf

printf '\n%s\n' "blacklist sctp" >> /etc/modprobe.d/60-sctp.conf
:
CIS_COMMANDS

setting 3.2.3 server ready 'Ensure tipc kernel module is not available' '' <<'CIS_COMMANDS'
set -e
modprobe -r tipc 2>/dev/null || true
rmmod tipc 2>/dev/null || true

printf '\n%s\n' "install tipc /bin/false" >> /etc/modprobe.d/60-tipc.conf

printf '\n%s\n' "blacklist tipc" >> /etc/modprobe.d/60-tipc.conf
:
CIS_COMMANDS

setting 3.3.1.1 server review 'Ensure net.ipv4.ip_forward is configured' 'the next step depends on what the command shows; it stops this computer from passing on network traffic, which Docker and virtual machines need' <<'CIS_COMMANDS'
set -e
sed -ri '^\s*net.ipv4.ip_forward\s*=\s*1/s/^/#/g' "path/to/file/in/audit/filename"

sed -ri '/^\s*net.ipv4.ip_forward\s*=\s*1/s/^/#/g' /etc/sysctl.d/99-sysctl.conf

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
printf '%s\n' "" "net.ipv4.ip_forward = 0" >> /etc/sysctl.d/60-ipv4_sysctl.conf

sysctl --system
:
CIS_COMMANDS

setting 3.3.1.2 server review 'Ensure net.ipv4.conf.all.forwarding is configured' 'the next step depends on what the command shows; it stops this computer from passing on network traffic, which Docker and virtual machines need' <<'CIS_COMMANDS'
set -e
sed -ri '^\s*net.ipv4.conf.all.forwarding\s*=\s*1/s/^/#/g' "path/to/file/in/audit/filename"

sed -ri '/^\s*net.ipv4.conf.all.forwarding\s*=\s*1/s/^/#/g' /etc/sysctl.d/99-sysctl.conf

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
printf '%s\n' "" "net.ipv4.conf.all.forwarding = 0" >> /etc/sysctl.d/60-ipv4_sysctl.conf

sysctl --system
:
CIS_COMMANDS

setting 3.3.1.3 server review 'Ensure net.ipv4.conf.default.forwarding is configured' 'the next step depends on what the command shows; it stops this computer from passing on network traffic, which Docker and virtual machines need' <<'CIS_COMMANDS'
set -e
sed -ri '^\s*net.ipv4.conf.default.forwarding\s*=\s*1/s/^/#/g' "path/to/file/in/audit/filename"

sed -ri '/^\s*net.ipv4.conf.default.forwarding\s*=\s*1/s/^/#/g' /etc/sysctl.d/99-sysctl.conf

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
printf '%s\n' "" "net.ipv4.conf.default.forwarding = 0" >> /etc/sysctl.d/60-ipv4_sysctl.conf

sysctl --system
:
CIS_COMMANDS

setting 3.3.1.4 server review 'Ensure net.ipv4.conf.all.send_redirects is configured' 'the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
sed -ri '^\s*net.ipv4.conf.all.send_redirects\s*=\s*1/s/^/#/g' "path/to/file/in/audit/filename"

sed -ri '/^\s*net.ipv4.conf.all.send_redirects\s*=\s*1/s/^/#/g' /etc/sysctl.d/99-sysctl.conf

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
printf '%s\n' "" "net.ipv4.conf.all.send_redirects = 0" >> /etc/sysctl.d/60-ipv4_sysctl.conf

sysctl --system
:
CIS_COMMANDS

setting 3.3.1.5 server review 'Ensure net.ipv4.conf.default.send_redirects is configured' 'the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
sed -ri '^\s*net.ipv4.conf.default.send_redirects\s*=\s*1/s/^/#/g' "path/to/file/in/audit/filename"

sed -ri '/^\s*net.ipv4.conf.default.send_redirects\s*=\s*1/s/^/#/g' /etc/sysctl.d/99-sysctl.conf

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
printf '%s\n' "" "net.ipv4.conf.default.send_redirects = 0" >> /etc/sysctl.d/60-ipv4_sysctl.conf

sysctl --system
:
CIS_COMMANDS

setting 3.3.1.6 server review 'Ensure net.ipv4.icmp_ignore_bogus_error_responses is configured' 'the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
sed -ri '/^\s*net.ipv4.icmp_ignore_bogus_error_responses\s*=\s*0/s/^/#/g' \
"path/to/file/in/audit/filename"

sed -ri '/^\s*net.ipv4.icmp_ignore_bogus_error_responses\s*=\s*0/s/^/#/g' \
/etc/sysctl.d/99-sysctl.conf

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
printf '%s\n' "" "net.ipv4.icmp_ignore_bogus_error_responses = 1" >> /etc/sysctl.d/60-ipv4_sysctl.conf

sysctl --system
:
CIS_COMMANDS

setting 3.3.1.7 server review 'Ensure net.ipv4.icmp_echo_ignore_broadcasts is configured' 'the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
sed -ri '^\s*net.ipv4.icmp_echo_ignore_broadcasts\s*=\s*0/s/^/#/g' \
"path/to/file/in/audit/filename"

sed -ri '/^\s*net.ipv4.icmp_echo_ignore_broadcasts\s*=\s*0/s/^/#/g' \
/etc/sysctl.d/99-sysctl.conf

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
printf '%s\n' "" "net.ipv4.icmp_echo_ignore_broadcasts = 1" >> /etc/sysctl.d/60-ipv4_sysctl.conf

sysctl --system
:
CIS_COMMANDS

setting 3.3.1.8 server review 'Ensure net.ipv4.conf.all.accept_redirects is configured' 'the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
sed -ri '^\s*net.ipv4.conf.all.accept_redirects\s*=\s*1/s/^/#/g' "path/to/file/in/audit/filename"

sed -ri '/^\s*net.ipv4.conf.all.accept_redirects\s*=\s*1/s/^/#/g' /etc/sysctl.d/99-sysctl.conf

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
printf '%s\n' "" "net.ipv4.conf.all.accept_redirects = 0" >> /etc/sysctl.d/60-ipv4_sysctl.conf

sysctl --system
:
CIS_COMMANDS

setting 3.3.1.9 server review 'Ensure net.ipv4.conf.default.accept_redirects is configured' 'the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
sed -ri '^\s*net.ipv4.conf.default.accept_redirects\s*=\s*1/s/^/#/g' "path/to/file/in/audit/filename"

sed -ri '/^\s*net.ipv4.conf.default.accept_redirects\s*=\s*1/s/^/#/g' /etc/sysctl.d/99-sysctl.conf

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
printf '%s\n' "" "net.ipv4.conf.default.accept_redirects = 0" >> /etc/sysctl.d/60-ipv4_sysctl.conf

sysctl --system
:
CIS_COMMANDS

setting 3.3.1.10 server review 'Ensure net.ipv4.conf.all.secure_redirects is configured' 'the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
sed -ri '^\s*net.ipv4.conf.all.secure_redirects\s*=\s*1/s/^/#/g' "path/to/file/in/audit/filename"

sed -ri '/^\s*net.ipv4.conf.all.secure_redirects\s*=\s*1/s/^/#/g' /etc/sysctl.d/99-sysctl.conf

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
printf '%s\n' "" "net.ipv4.conf.all.secure_redirects = 0" >> /etc/sysctl.d/60-ipv4_sysctl.conf

sysctl --system
:
CIS_COMMANDS

setting 3.3.1.11 server review 'Ensure net.ipv4.conf.default.secure_redirects is configured' 'the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
sed -ri '^\s*net.ipv4.conf.default.secure_redirects\s*=\s*1/s/^/#/g' "path/to/file/in/audit/filename"

sed -ri '/^\s*net.ipv4.conf.default.secure_redirects\s*=\s*1/s/^/#/g' /etc/sysctl.d/99-sysctl.conf

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
printf '%s\n' "" "net.ipv4.conf.default.secure_redirects = 0" >> /etc/sysctl.d/60-ipv4_sysctl.conf

sysctl --system
:
CIS_COMMANDS

setting 3.3.1.12 server review 'Ensure net.ipv4.conf.all.rp_filter is configured' 'the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
sed -ri '^\s*net.ipv4.conf.all.rp_filter\s*=\s*[0,2,3]/s/^/#/g' "path/to/file/in/audit/filename"

sed -ri '/^\s*net.ipv4.conf.all.rp_filter\s*=\s*[0,2,3]/s/^/#/g' /etc/sysctl.d/99-sysctl.conf

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
printf '%s\n' "" "net.ipv4.conf.all.rp_filter = 1" >> /etc/sysctl.d/60-ipv4_sysctl.conf

sysctl --system
:
CIS_COMMANDS

setting 3.3.1.13 server review 'Ensure net.ipv4.conf.default.rp_filter is configured' 'the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
sed -ri '^\s*net.ipv4.conf.default.rp_filter\s*=\s*[0,2,3]/s/^/#/g' "path/to/file/in/audit/filename"

sed -ri '/^\s*net.ipv4.conf.default.rp_filter\s*=\s*[0,2,3]/s/^/#/g' /etc/sysctl.d/99-sysctl.conf

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
printf '%s\n' "" "net.ipv4.conf.default.rp_filter = 1" >> /etc/sysctl.d/60-ipv4_sysctl.conf

sysctl --system
:
CIS_COMMANDS

setting 3.3.1.14 server review 'Ensure net.ipv4.conf.all.accept_source_route is configured' 'the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
sed -ri '^\s*net.ipv4.conf.all.accept_source_route\s*=\s*1/s/^/#/g' "path/to/file/in/audit/filename"

sed -ri '/^\s*net.ipv4.conf.all.accept_source_route\s*=\s*1/s/^/#/g' /etc/sysctl.d/99-sysctl.conf

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
printf '%s\n' "" "net.ipv4.conf.all.accept_source_route = 0" >> /etc/sysctl.d/60-ipv4_sysctl.conf

sysctl --system
:
CIS_COMMANDS

setting 3.3.1.15 server review 'Ensure net.ipv4.conf.default.accept_source_route is configured' 'the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
sed -ri '^\s*net.ipv4.conf.default.accept_source_route\s*=\s*1/s/^/#/g' "path/to/file/in/audit/filename"

sed -ri '/^\s*net.ipv4.conf.default.accept_source_route\s*=\s*1/s/^/#/g' /etc/sysctl.d/99-sysctl.conf

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
printf '%s\n' "" "net.ipv4.conf.default.accept_source_route = 0" >> /etc/sysctl.d/60-ipv4_sysctl.conf

sysctl --system
:
CIS_COMMANDS

setting 3.3.1.16 server review 'Ensure net.ipv4.conf.all.log_martians is configured' 'the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
sed -ri '^\s*net.ipv4.conf.all.log_martians\s*=\s*0/s/^/#/g' "path/to/file/in/audit/filename"

sed -ri '/^\s*net.ipv4.conf.all.log_martians\s*=\s*0/s/^/#/g' /etc/sysctl.d/99-sysctl.conf

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
printf '%s\n' "" "net.ipv4.conf.all.log_martians = 1" >> /etc/sysctl.d/60-ipv4_sysctl.conf

sysctl --system
:
CIS_COMMANDS

setting 3.3.1.17 server review 'Ensure net.ipv4.conf.default.log_martians is configured' 'the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
sed -ri '^\s*net.ipv4.conf.default.log_martians\s*=\s*0/s/^/#/g' "path/to/file/in/audit/filename"

sed -ri '/^\s*net.ipv4.conf.default.log_martians\s*=\s*0/s/^/#/g' /etc/sysctl.d/99-sysctl.conf

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
printf '%s\n' "" "net.ipv4.conf.default.log_martians = 1" >> /etc/sysctl.d/60-ipv4_sysctl.conf

sysctl --system
:
CIS_COMMANDS

setting 3.3.1.18 server review 'Ensure net.ipv4.tcp_syncookies is configured' 'the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
sed -ri '^\s*net.ipv4.tcp_syncookies\s*=\s*0/s/^/#/g' "path/to/file/in/audit/filename"

sed -ri '/^\s*net.ipv4.tcp_syncookies\s*=\s*0/s/^/#/g' /etc/sysctl.d/99-sysctl.conf

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
printf '%s\n' "" "net.ipv4.tcp_syncookies = 1" >> /etc/sysctl.d/60-ipv4_sysctl.conf

sysctl --system
:
CIS_COMMANDS

setting 3.3.2.1 server review 'Ensure net.ipv6.conf.all.forwarding is configured' 'the next step depends on what the command shows; it stops this computer from passing on network traffic, which Docker and virtual machines need' <<'CIS_COMMANDS'
set -e
sed -ri '^\s*net.ipv6.conf.all.forwarding\s*=\s*1/s/^/#/g' "path/to/file/in/audit/filename"

sed -ri '/^\s*net.ipv6.conf.all.forwarding\s*=\s*1/s/^/#/g' /etc/sysctl.d/99-sysctl.conf

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
printf '%s\n' "" "net.ipv6.conf.all.forwarding = 0" >> /etc/sysctl.d/60-ipv6_sysctl.conf

sysctl --system
:
CIS_COMMANDS

setting 3.3.2.2 server review 'Ensure net.ipv6.conf.default.forwarding is configured' 'the next step depends on what the command shows; it stops this computer from passing on network traffic, which Docker and virtual machines need' <<'CIS_COMMANDS'
set -e
sed -ri '^\s*net.ipv6.conf.default.forwarding\s*=\s*1/s/^/#/g' "path/to/file/in/audit/filename"

sed -ri '/^\s*net.ipv6.conf.default.forwarding\s*=\s*1/s/^/#/g' /etc/sysctl.d/99-sysctl.conf

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
printf '%s\n' "" "net.ipv6.conf.default.forwarding = 0" >> /etc/sysctl.d/60-ipv6_sysctl.conf

sysctl --system
:
CIS_COMMANDS

setting 3.3.2.3 server review 'Ensure net.ipv6.conf.all.accept_redirects is configured' 'the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
sed -ri '^\s*net.ipv6.conf.all.accept_redirects\s*=\s*1/s/^/#/g' "path/to/file/in/audit/filename"

sed -ri '/^\s*net.ipv6.conf.all.accept_redirects\s*=\s*1/s/^/#/g' /etc/sysctl.d/99-sysctl.conf

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
printf '%s\n' "" "net.ipv6.conf.all.accept_redirects = 0" >> /etc/sysctl.d/60-ipv6_sysctl.conf

sysctl --system
:
CIS_COMMANDS

setting 3.3.2.4 server review 'Ensure net.ipv6.conf.default.accept_redirects is configured' 'the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
sed -ri '^\s*net.ipv6.conf.default.accept_redirects\s*=\s*1/s/^/#/g' "path/to/file/in/audit/filename"

sed -ri '/^\s*net.ipv6.conf.default.accept_redirects\s*=\s*1/s/^/#/g' /etc/sysctl.d/99-sysctl.conf

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
printf '%s\n' "" "net.ipv6.conf.default.accept_redirects = 0" >> /etc/sysctl.d/60-ipv6_sysctl.conf

sysctl --system
:
CIS_COMMANDS

setting 3.3.2.5 server review 'Ensure net.ipv6.conf.all.accept_source_route is configured' 'the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
sed -ri '^\s*net.ipv6.conf.all.accept_source_route\s*=\s*1/s/^/#/g' "path/to/file/in/audit/filename"

sed -ri '/^\s*net.ipv6.conf.all.accept_source_route\s*=\s*1/s/^/#/g' /etc/sysctl.d/99-sysctl.conf

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
printf '%s\n' "" "net.ipv6.conf.all.accept_source_route = 0" >> /etc/sysctl.d/60-ipv6_sysctl.conf

sysctl --system
:
CIS_COMMANDS

setting 3.3.2.6 server review 'Ensure net.ipv6.conf.default.accept_source_route is configured' 'the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
sed -ri '^\s*net.ipv6.conf.default.accept_source_route\s*=\s*1/s/^/#/g' \
"path/to/file/in/audit/filename"

sed -ri '/^\s*net.ipv6.conf.default.accept_source_route\s*=\s*1/s/^/#/g' \
/etc/sysctl.d/99-sysctl.conf

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
printf '%s\n' "" "net.ipv6.conf.default.accept_source_route = 0" >> /etc/sysctl.d/60-ipv6_sysctl.conf

sysctl --system
:
CIS_COMMANDS

setting 3.3.2.7 server review 'Ensure net.ipv6.conf.all.accept_ra is configured' 'the next step depends on what the command shows; computers that get their IPv6 address automatically can lose it' <<'CIS_COMMANDS'
set -e
sed -ri '^\s*net.ipv6.conf.all.accept_ra\s*=\s*1/s/^/#/g' "path/to/file/in/audit/filename"

sed -ri '/^\s*net.ipv6.conf.all.accept_ra\s*=\s*1/s/^/#/g' /etc/sysctl.d/99-sysctl.conf

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
printf '%s\n' "" "net.ipv6.conf.all.accept_ra = 0" >> /etc/sysctl.d/60-ipv6_sysctl.conf

sysctl --system
:
CIS_COMMANDS

setting 3.3.2.8 server review 'Ensure net.ipv6.conf.default.accept_ra is configured' 'the next step depends on what the command shows; computers that get their IPv6 address automatically can lose it' <<'CIS_COMMANDS'
set -e
sed -ri '^\s*net.ipv6.conf.default.accept_ra\s*=\s*1/s/^/#/g' "path/to/file/in/audit/filename"

sed -ri '/^\s*net.ipv6.conf.default.accept_ra\s*=\s*1/s/^/#/g' /etc/sysctl.d/99-sysctl.conf

[ ! -d "/etc/sysctl.d/" ] && mkdir -p /etc/sysctl.d/
printf '%s\n' "" "net.ipv6.conf.default.accept_ra = 0" >> /etc/sysctl.d/60-ipv6_sysctl.conf

sysctl --system
:
CIS_COMMANDS

setting 5.1.1.1 server ready 'Ensure cron daemon is enabled and active' '' <<'CIS_COMMANDS'
set -e
systemctl unmask crond
systemctl --now enable crond
:
CIS_COMMANDS

setting 5.1.1.2 server ready 'Ensure access to /etc/crontab is configured' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/crontab
chmod og-rwx /etc/crontab
:
CIS_COMMANDS

setting 5.1.1.3 server ready 'Ensure access to /etc/cron.hourly is configured' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/cron.hourly/
chmod og-rwx /etc/cron.hourly/
:
CIS_COMMANDS

setting 5.1.1.4 server ready 'Ensure access to /etc/cron.daily is configured' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/cron.daily/
chmod og-rwx /etc/cron.daily/
:
CIS_COMMANDS

setting 5.1.1.5 server ready 'Ensure access to /etc/cron.weekly is configured' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/cron.weekly/
chmod og-rwx /etc/cron.weekly/
:
CIS_COMMANDS

setting 5.1.1.6 server ready 'Ensure access to /etc/cron.monthly is configured' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/cron.monthly/
chmod og-rwx /etc/cron.monthly/
:
CIS_COMMANDS

setting 5.1.1.7 server ready 'Ensure access to /etc/cron.d is configured' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/cron.d/
chmod og-rwx /etc/cron.d/
:
CIS_COMMANDS

setting 5.1.1.8 server review 'Ensure access to crontab is configured' 'it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   [ ! -e "/etc/cron.allow" ] && touch /etc/cron.allow
   chmod u-x,g-wx,o-rwx /etc/cron.allow
   if grep -Pq -- '^\h*crontab\:' /etc/group; then
      chown root:crontab /etc/cron.allow
   else
      chown root:root /etc/cron.allow
   fi
}

#!/usr/bin/env bash
{
   if [ -e "/etc/cron.deny" ]; then
      chmod u-x,g-wx,o-rwx /etc/cron.deny
      if grep -Pq -- '^\h*crontab\:' /etc/group; then
         chown root:crontab /etc/cron.deny
      else
         chown root:root /etc/cron.deny
      fi
   fi
}
CIS_COMMANDS

setting 5.1.2.1 server review 'Ensure access to at is configured' 'it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   grep -Pq -- '^daemon\b' /etc/group && l_group="daemon" || l_group="root"
   [ ! -e "/etc/at.allow" ] && touch /etc/at.allow
   chown root:"$l_group" /etc/at.allow
   chmod u-x,g-wx,o-rwx /etc/at.allow
   [ -e "/etc/at.deny" ] && chown root:"$l_group" /etc/at.deny
   [ -e "/etc/at.deny" ] && chmod u-x,g-wx,o-rwx /etc/at.deny
}
CIS_COMMANDS

setting 5.2.1 server ready 'Ensure access to /etc/ssh/sshd_config is configured' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/ssh/sshd_config
chmod u-x,go-rwx /etc/ssh/sshd_config
:
CIS_COMMANDS

setting 5.2.2 server review 'Ensure access to SSH private host key files is configured' 'a long script had wrapped lines; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_sshd_cmd="$(readlink -e /usr/sbin/sshd || readlink -e /sbin/sshd)"
   l_keygen="$(readlink -e /usr/bin/ssh-keygen || readlink -e /bin/ssh-keygen)"
   if grep -Psoq -- '^ssh_keys\b' /etc/group; then
      l_group="ssh_keys";l_mode="u-x,g-wx,o-rwx"
   else
      l_group="root";l_mode="u-x,go-rwx"
   fi
   while IFS= read -r l_file; do
      if "$l_keygen" -lf &>/dev/null "$l_file"; then
         chown root:"$l_group" "$l_file"
         chmod "$l_mode" "$l_file"
   done < <("$l_sshd_cmd" -T | awk '$1=="hostkey" {print $2".pub"}'
2>/dev/null)
}
CIS_COMMANDS

setting 5.2.3 server review 'Ensure access to SSH public host key files is configured' 'a long script had wrapped lines' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_sshd_cmd="$(readlink -e /usr/sbin/sshd || readlink -e /sbin/sshd)"
   l_keygen="$(readlink -e /usr/bin/ssh-keygen || readlink -e /bin/ssh-keygen)"
   while IFS= read -r l_file; do
      if "$l_keygen" -lf &>/dev/null "$l_file"; then
         chown root:root "$l_file"
         chmod 0644 "$l_file"
      fi
   done < <("$l_sshd_cmd" -T | awk '$1=="hostkey" {print $2".pub"}'
2>/dev/null)
}
CIS_COMMANDS

setting 5.2.5 server review 'Ensure sshd Banner is configured' 'it also needs file content or a setting that is not a command; a file has to be edited; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
printf '%s\n' "Authorized users only. All activity may be monitored and reported." > "$(sshd -T | awk '$1 == "banner" {print $2}')"
:
CIS_COMMANDS

setting 5.3.1 server ready 'Ensure sudo is installed' '' <<'CIS_COMMANDS'
set -e
yum install sudo
:
CIS_COMMANDS

setting 5.3.7 server review 'Ensure access to the su command is restricted' 'it also needs file content or a setting that is not a command; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
groupadd sugroup
:
CIS_COMMANDS

setting 5.4.1.1 server review 'Ensure latest version of pam is installed' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
yum upgrade pam
:
CIS_COMMANDS

setting 5.4.1.2 server ready 'Ensure libpwquality is installed' '' <<'CIS_COMMANDS'
set -e
yum install libpwquality
:
CIS_COMMANDS

setting 5.4.2.2.2 server review 'Ensure password number of changed characters is configured' 'a long script had wrapped lines; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sed -ri 's/^\s*difok\s*=/# &/' /etc/security/pwquality.conf
printf '\n%s' "difok = 2" >> /etc/security/pwquality.conf

#!/usr/bin/env bash
{
   for l_pam_file in system-auth password-auth; do
     sed -ri 's/(^\s*password\s+(requisite|required|sufficient)\s+pam_pwquality\.so.*)(\s+difok\s*=\s*\S+)(.*$)/\1\4/' /etc/pam.d/"$l_pam_file"
   done
}
:
CIS_COMMANDS

setting 5.4.2.2.3 server review 'Ensure password length is configured' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   for l_pam_file in system-auth password-auth; do
     sed -ri 's/(^\s*password\s+(requisite|required|sufficient)\s+pam_pwquality\.so.*)(\s+minlen\s*=\s*[0-9]+)(.*$)/\1\4/' /etc/pam.d/"$l_pam_file"
   done
}
CIS_COMMANDS

setting 5.4.2.2.4 server review 'Ensure password complexity is configured' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
printf '\n%s' "minclass = 4" >> /etc/security/pwquality.conf

printf '%s\n' "dcredit = -1" "ucredit = -1" "ocredit = -1" "lcredit = -1" >> /etc/security/pwquality.conf

#!/usr/bin/env bash
{
   for l_pam_file in system-auth password-auth; do
     sed -ri 's/(^\s*password\s+(requisite|required|sufficient)\s+pam_pwquality\.so.*)(\s+minclass\s*=\s*\S+)(.*$)/\1\4/' /etc/pam.d/"$l_pam_file"
     sed -ri 's/(^\s*password\s+(requisite|required|sufficient)\s+pam_pwquality\.so.*)(\s+dcredit\s*=\s*\S+)(.*$)/\1\4/' /etc/pam.d/"$l_pam_file"
     sed -ri 's/(^\s*password\s+(requisite|required|sufficient)\s+pam_pwquality\.so.*)(\s+ucredit\s*=\s*\S+)(.*$)/\1\4/' /etc/pam.d/"$l_pam_file"
     sed -ri 's/(^\s*password\s+(requisite|required|sufficient)\s+pam_pwquality\.so.*)(\s+lcredit\s*=\s*\S+)(.*$)/\1\4/' /etc/pam.d/"$l_pam_file"
     sed -ri 's/(^\s*password\s+(requisite|required|sufficient)\s+pam_pwquality\.so.*)(\s+ocredit\s*=\s*\S+)(.*$)/\1\4/' /etc/pam.d/"$l_pam_file"
   done
}
:
CIS_COMMANDS

setting 5.4.2.2.5 server review 'Ensure password same consecutive characters is configured' 'a long script had wrapped lines; it also needs file content or a setting that is not a command; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   for l_pam_file in system-auth password-auth; do
     sed -ri 's/(^\s*password\s+(requisite|required|sufficient)\s+pam_pwquality\.so.*)(\s+maxrepeat\s*=\s*\S+)(.*$)/\1\4/' /etc/pam.d/"$l_pam_file"
   done
}
CIS_COMMANDS

setting 5.4.2.2.6 server review 'Ensure password dictionary check is enabled' 'a long script had wrapped lines; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sed -ri 's/^\s*dictcheck\s*=/# &/' /etc/security/pwquality.conf

#!/usr/bin/env bash
{
   for l_pam_file in system-auth password-auth; do
     sed -ri 's/(^\s*password\s+(requisite|required|sufficient)\s+pam_pwquality\.so.*)(\s+dictcheck\s*=\s*\S+)(.*$)/\1\4/' /etc/pam.d/"$l_pam_file"
   done
}
:
CIS_COMMANDS

setting 5.4.2.4.1 server review 'Ensure pam_unix does not include nullok' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
sed -ri 's/^(.*)(\s+nullok\s*)(.*$)/\1 \3/' /etc/pam.d/{password,system}-auth
:
CIS_COMMANDS

setting 5.5.1.1 server review 'Ensure password expiration is configured' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; it comes with an example to adapt; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
chage --maxdays 365 <user>

chage --maxdays <N> <user>

awk -F: '($2~/^\$.+\$/) {if($5 > 365 || $5 < 1)system ("chage --maxdays 365 " $1)}' /etc/shadow
:
CIS_COMMANDS

setting 5.5.1.2 server review 'Ensure minimum password days is configured' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; it comes with an example to adapt; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
chage --mindays <N> <user>

awk -F: '($2~/^\$.+\$/) {if($4 < 1)system ("chage --mindays 1 " $1)}' /etc/shadow
:
CIS_COMMANDS

setting 5.5.1.3 server review 'Ensure password expiration warning days is configured' 'it also needs file content or a setting that is not a command; it has a placeholder to fill in; a file has to be edited; it comes with an example to adapt; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
chage --warndays <N> <user>

awk -F: '($2~/^\$.+\$/) {if($6 < 7)system ("chage --warndays 7 " $1)}' /etc/shadow
:
CIS_COMMANDS

setting 5.5.1.5 server review 'Ensure inactive password lock is configured' 'it has a placeholder to fill in; it comes with an example to adapt; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
useradd -D -f <N>

useradd -D -f 45

chage --inactive <N> <user>

awk -F: '($2~/^\$.+\$/) {if($7 > 45 || $7 < 0)system ("chage --inactive 45 " $1)}' /etc/shadow
:
CIS_COMMANDS

setting 5.5.2.1 server review 'Ensure root is the only UID 0 account' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
usermod -u 0 root
:
CIS_COMMANDS

setting 5.5.2.2 server review 'Ensure root is the only GID 0 account' 'a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
usermod -g 0 root

groupmod -g 0 root
:
CIS_COMMANDS

setting 5.5.2.3 server ready 'Ensure group root is the only GID 0 group' '' <<'CIS_COMMANDS'
set -e
groupmod -g 0 root
:
CIS_COMMANDS

setting 5.5.2.4 server review 'Ensure root account access is controlled' 'it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
passwd root

usermod -L root
:
CIS_COMMANDS

setting 5.5.2.7 server review 'Ensure system accounts do not have a valid login shell' 'a long script had wrapped lines; it has a placeholder to fill in; it restarts the computer or removes data; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
usermod -s $(command -v nologin) <user>

#!/usr/bin/env bash
{
   l_valid_shells="^($(awk -F\/ '($NF != "nologin" && $NF != "false") {print}' /etc/shells | sed -rn '/^\//{s,/,\\\\/,g;p}' | paste -s -d '|' -))$"
   awk -v pat="$l_valid_shells" -F: '($1!~/^(root|halt|sync|shutdown|nfsnobody)$/ && ($3<'"$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)"' || $3 == 65534) && $(NF) ~ pat) {system ("usermod -s '"$(command -v nologin)"' " $1)}' /etc/passwd
}
:
CIS_COMMANDS

setting 5.5.2.8 server review 'Ensure accounts without a valid login shell are locked' 'a long script had wrapped lines; it has a placeholder to fill in; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
usermod -L <user>

#!/usr/bin/env bash
{
   l_valid_shells="^($(awk -F\/ '($NF != "nologin" && $NF != "false") {print}' /etc/shells | sed -rn '/^\//{s,/,\\\\/,g;p}' | paste -s -d '|' -))$"
   while IFS= read -r l_user; do
      passwd -S "$l_user" | awk '$2 !~ /^L/ {system ("usermod -L " $1)}'
   done < <(awk -v pat="$l_valid_shells" -F: '($1 != "root" && $(NF) !~ pat) {print $1}' /etc/passwd)
}
:
CIS_COMMANDS

setting 5.5.3.2 server review 'Ensure default user shell timeout is configured' 'it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
printf '%s\n' "# Set TMOUT to 900 seconds" "typeset -xr TMOUT=900" > /etc/profile.d/50-tmout.sh
:
CIS_COMMANDS

setting 5.5.3.3 server review 'Ensure default user umask is configured' 'a long script had wrapped lines; it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   while IFS= read -r -d $'\0' l_file; do
      sed -ri '/^\s*umask\s+0?(0[01][0-7]|0[0-7][^7]|[^0][0-7][0-7])(\s*|\s+.*)$/s/^/# /' "$l_file"
   done < <(find /etc/profile.d/ -type f -name '*.sh' -print0)
}

printf '%s\n' "" "umask 027" >> /etc/profile.d/60-default_umask.sh
CIS_COMMANDS

setting 6.1.1.1 server ready 'Ensure journald service is active' '' <<'CIS_COMMANDS'
set -e
systemctl unmask systemd-journald.service
systemctl --now enable systemd-journald.service
:
CIS_COMMANDS

setting 6.1.1.2 server ready 'Ensure systemd-journal-remote service is not in use' '' <<'CIS_COMMANDS'
set -e
systemctl stop systemd-journal-remote.socket systemd-journal-remote.service
systemctl mask systemd-journal-remote.socket systemd-journal-remote.service
:
CIS_COMMANDS

setting 6.1.1.3 server review 'Ensure journald Compress is configured' 'a long script had wrapped lines; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   [ ! -d /etc/systemd/journald.conf.d/ ] && mkdir -p /etc/systemd/journald.conf.d/
   if grep -Psq -- '^\h*\[Journal\]' /etc/systemd/journald.conf.d/60-journald.conf; then
      printf '%s\n' "Compresse=yes" >> /etc/systemd/journald.conf.d/60-journald.conf
   else
      printf '%s\n' "" "[Journal]" "Compresse=yes" >> /etc/systemd/journald.conf.d/60-journald.conf
   fi
}

systemctl reload-or-restart systemd-journald
CIS_COMMANDS

setting 6.1.1.4 server review 'Ensure journald Storage is configured' 'a long script had wrapped lines; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   [ ! -d /etc/systemd/journald.conf.d/ ] && mkdir -p /etc/systemd/journald.conf.d/
   if grep -Psq -- '^\h*\[Journal\]' /etc/systemd/journald.conf.d/60-journald.conf; then
      printf '%s\n' "Storage=persistent" >> /etc/systemd/journald.conf.d/60-journald.conf
   else
      printf '%s\n' "" "[Journal]" "Storage=persistent" >> /etc/systemd/journald.conf.d/60-journald.conf
   fi
}

systemctl reload-or-restart systemd-journald
CIS_COMMANDS

setting 6.1.1.5 server review 'Ensure journald ForwardToSyslog is configured' 'a long script had wrapped lines; it has alternatives or conditions' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   [ ! -d /etc/systemd/journald.conf.d/ ] && mkdir -p /etc/systemd/journald.conf.d/
   if grep -Psq -- '^\h*\[Journal\]' /etc/systemd/journald.conf.d/60-journald.conf; then
      printf '%s\n' "ForwardToSyslog=yes" >> /etc/systemd/journald.conf.d/60-journald.conf
   else
      printf '%s\n' "" "[Journal]" "ForwardToSyslog=yes" >> /etc/systemd/journald.conf.d/60-journald.conf
   fi
}

systemctl reload-or-restart systemd-journald
CIS_COMMANDS

setting 6.1.1.6 server review 'Ensure journald log file rotation is configured' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
systemctl reload-or-restart systemd-journald
:
CIS_COMMANDS

setting 6.1.2.1 server ready 'Ensure rsyslog is installed' '' <<'CIS_COMMANDS'
set -e
yum install rsyslog
:
CIS_COMMANDS

setting 6.1.2.2 server review 'Ensure rsyslog service is enabled and active' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
systemctl unmask rsyslog.service
systemctl enable rsyslog.service
systemctl start rsyslog.service
:
CIS_COMMANDS

setting 6.1.2.3 server review 'Ensure rsyslog log file creation mode is configured' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl restart rsyslog
:
CIS_COMMANDS

setting 6.1.2.4 server review 'Ensure rsyslog logging is configured' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl restart rsyslog
:
CIS_COMMANDS

setting 6.1.2.5 server review 'Ensure rsyslog is configured to send logs to a remote log host' 'it also needs file content or a setting that is not a command; a file has to be edited' <<'CIS_COMMANDS'
set -e
systemctl reload-or-restart rsyslog.service
:
CIS_COMMANDS

setting 6.1.2.6 server review 'Ensure rsyslog is not configured to receive logs from a remote client' 'it also needs file content or a setting that is not a command' <<'CIS_COMMANDS'
set -e
systemctl restart rsyslog
:
CIS_COMMANDS

setting 6.1.3.1 server review 'Ensure access to all logfiles has been configured' 'a long script had wrapped lines; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   a_output2=()
   f_file_test_fix()
   {
      a_out2=()
      maxperm="$( printf '%o' $(( 0777 & ~$perm_mask)) )"
      if [ $(( $l_mode & $perm_mask )) -gt 0 ]; then
         a_out2+=("   o Mode: \"$l_mode\" should be \"$maxperm\" or more restrictive" "     x Removing excess permissions")
         chmod "$l_rperms" "$l_fname"
      fi
      if [[ ! "$l_user" =~ $l_auser ]]; then
         a_out2+=("   o Owned by: \"$l_user\" and should be owned by \"${l_auser//|/ or }\"" "     x Changing ownership to: \"$l_fix_account\"")
         chown "$l_fix_account" "$l_fname"
      fi
      if [[ ! "$l_group" =~ $l_agroup ]]; then
         a_out2+=("   o Group owned by: \"$l_group\" and should be group owned by \"${l_agroup//|/ or }\"" "     x Changing group ownership to: \"$l_fix_account\"")
         chgrp "$l_fix_account" "$l_fname"
      fi
      [ "${#a_out2[@]}" -gt 0 ] && a_output2+=(" - File: \"$l_fname\" is:" "${a_out2[@]}")
   }
   l_fix_account='root'
   while IFS= read -r -d $'\0' l_file; do
      while IFS=: read -r l_fname l_mode l_user l_group; do
         if grep -Pq -- '\/(apt)\h*$' <<< "$(dirname "$l_fname")"; then
            perm_mask='0133' l_rperms="u-x,go-wx" l_auser="root" l_agroup="(root|adm)"; f_file_test_fix
         else
            case "$(basename "$l_fname")" in
               lastlog | lastlog.* | wtmp | wtmp.* | wtmp-* | btmp | btmp.* | btmp-* | README)
                  perm_mask='0113' l_rperms="ug-x,o-wx" l_auser="root" l_agroup="(root|utmp)"
                  f_file_test_fix ;;
               cloud-init.log* | localmessages* | waagent.log*)
                  perm_mask='0133' l_rperms="u-x,go-wx" l_auser="(root|syslog)" l_agroup="(root|adm)"
                  file_test_fix ;;
               secure | auth.log | syslog | messages)
                  perm_mask='0137' l_rperms="u-x,g-wx,o-rwx" l_auser="(root|syslog)" l_agroup="(root|adm)"
                  f_file_test_fix ;;
               *.journal | *.journal~)
                  perm_mask='0137' l_rperms="u-x,g-wx,o-rwx" l_auser="root" l_agroup="(root|systemd-journal)"
                  f_file_test_fix ;;
               *)
                  perm_mask='0133' l_rperms="u-x,g-wx,o-rwx" l_auser="(root|syslog)" l_agroup="(root|adm)"
                  if [ "$l_user" = "root" ] || ! grep -Pq -- "^\h*$(awk -F: '$1=="'"$l_user"'" {print $7}' /etc/passwd)\b" /etc/shells; then
                     ! grep -Pq -- "$l_auser" <<< "$l_user" && l_auser="(root|syslog|$l_user)"
                     ! grep -Pq -- "$l_agroup" <<< "$l_group" && l_agroup="(root|adm|$l_group)"
                  fi
                  f_file_test_fix ;;
            esac
         fi
      done < <(stat -Lc '%n:%#a:%U:%G' "$l_file")
   done < <(find -L /var/log -type f \( -perm /0137 -o ! -user root -o ! -group root \) -print0)
   if [ "${#a_output2[@]}" -le 0 ]; then # If all files passed, then we report no changes
      a_output+=("  - All files in \"/var/log/\" have appropriate permissions and ownership")
      printf '\n%s' "- All files in \"/var/log/\" have appropriate permissions and ownership" "  o No changes required" ""
   else
      printf '\n%s' "${a_output2[@]}" ""
   fi
}
CIS_COMMANDS

setting 6.3.1 server ready 'Ensure AIDE is installed' '' <<'CIS_COMMANDS'
set -e
yum install aide

aide --init
mv /var/lib/aide/aide.db.new.gz /var/lib/aide/aide.db.gz
:
CIS_COMMANDS

setting 6.3.2 server review 'Ensure filesystem integrity is regularly checked' 'it also needs file content or a setting that is not a command; it has alternatives or conditions; a file has to be edited' <<'CIS_COMMANDS'
set -e
crontab -u root -e

chown root:root /etc/systemd/system/aidecheck.*
chmod 0644 /etc/systemd/system/aidecheck.*
systemctl daemon-reload
systemctl enable aidecheck.service
systemctl --now enable aidecheck.timer
:
CIS_COMMANDS

setting 6.3.3 server review 'Ensure cryptographic mechanisms are used to protect the integrity of audit tools' 'part of it is file content or output, not a command; a long script had wrapped lines; it also needs file content or a setting that is not a command; it has a placeholder to fill in; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
readlink -e /sbin

Audit Tools
<PATH>/auditctl p+i+n+u+g+s+b+acl+xattrs+sha512
<PATH>/auditd p+i+n+u+g+s+b+acl+xattrs+sha512
<PATH>/ausearch p+i+n+u+g+s+b+acl+xattrs+sha512
<PATH>/aureport p+i+n+u+g+s+b+acl+xattrs+sha512
<PATH>/autrace p+i+n+u+g+s+b+acl+xattrs+sha512
<PATH>/augenrules p+i+n+u+g+s+b+acl+xattrs+sha512

#! /usr/bin/env bash
{
   a_files=("auditctl" "auditd" "ausearch" "aureport" "autrace" "augenrules")
   l_dir="$(readlink -e /sbin || readlink -e /usr/sbin)" a_out=()
   for l_file in "${a_files[@]}"; do
      [ -f "$l_dir/$l_file" ] && a_out+=("$l_dir/$l_file p+i+n+u+g+s+b+acl+xattrs+sha512")
   done
   [ "${#a_out[@]}" -gt 0 ] && printf '%s\n' "" "# Audit Tools" "${a_out[@]}" >> /etc/aide.conf
}
:
CIS_COMMANDS

setting 7.1.1 server ready 'Ensure access to /etc/passwd is configured' '' <<'CIS_COMMANDS'
set -e
chmod u-x,go-wx /etc/passwd
chown root:root /etc/passwd
:
CIS_COMMANDS

setting 7.1.2 server ready 'Ensure access to /etc/passwd- is configured' '' <<'CIS_COMMANDS'
set -e
chmod u-x,go-wx /etc/passwd-
chown root:root /etc/passwd-
:
CIS_COMMANDS

setting 7.1.3 server ready 'Ensure access to /etc/group is configured' '' <<'CIS_COMMANDS'
set -e
chmod u-x,go-wx /etc/group
chown root:root /etc/group
:
CIS_COMMANDS

setting 7.1.4 server ready 'Ensure access to /etc/group- is configured' '' <<'CIS_COMMANDS'
set -e
chmod u-x,go-wx /etc/group-
chown root:root /etc/group-
:
CIS_COMMANDS

setting 7.1.5 server ready 'Ensure access to /etc/shadow is configured' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/shadow
chmod 0000 /etc/shadow
:
CIS_COMMANDS

setting 7.1.6 server ready 'Ensure access to /etc/shadow- is configured' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/shadow-
chmod 0000 /etc/shadow-
:
CIS_COMMANDS

setting 7.1.7 server ready 'Ensure access to /etc/gshadow is configured' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/gshadow
chmod 0000 /etc/gshadow
:
CIS_COMMANDS

setting 7.1.8 server ready 'Ensure access to /etc/gshadow- is configured' '' <<'CIS_COMMANDS'
set -e
chown root:root /etc/gshadow-
chmod 0000 /etc/gshadow-
:
CIS_COMMANDS

setting 7.1.9 server ready 'Ensure access to /etc/shells is configured' '' <<'CIS_COMMANDS'
set -e
chmod u-x,go-wx /etc/shells
chown root:root /etc/shells
:
CIS_COMMANDS

setting 7.1.10 server ready 'Ensure access to /etc/security/opasswd is configured' '' <<'CIS_COMMANDS'
set -e
[ -e "/etc/security/opasswd" ] && chmod u-x,go-rwx /etc/security/opasswd
[ -e "/etc/security/opasswd" ] && chown root:root /etc/security/opasswd
[ -e "/etc/security/opasswd.old" ] && chmod u-x,go-rwx /etc/security/opasswd.old
[ -e "/etc/security/opasswd.old" ] && chown root:root /etc/security/opasswd.old
:
CIS_COMMANDS

setting 7.1.11 server review 'Ensure world writable files and directories are secured' 'a long script had wrapped lines' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_smask='01000' a_file=() a_dir=()
   a_path=(-path "*/containers/storage/*" -o -path "*/containerd/*" -o -path "*/kubelet/*" -o -path "/sys/*" -o -path "/snap/*" -o -path "/boot/efi/*")
   l_exclude="nfs|proc|cifs|smb|vfat|iso9660|efivarfs|selinuxfs|ncpfs"
   l_exclude2="\/run|\/tmp|\/var\/tmp"
   while IFS= read -r l_mount; do
      while IFS= read -r -d $'\0' l_file; do
         l_mode="$(stat -Lc '%#a' "$l_file" 2>/dev/null)"
         if [ -f "$l_file" ]; then # Remove excess permissions from WW files
            printf '%s\n' "" " - File: \"$l_file\" is mode: \"$l_mode\"" \
            "  - removing write permission on \"$l_file\" from \"other\""
            chmod o-w "$l_file"
         fi
         if [ -d "$l_file" ]; then # Add sticky bit
            if [ ! $(( $l_mode & $l_smask )) -gt 0 ]; then
               printf '%s\n' "" " - Directory: \"$l_file\" is mode: \"$l_mode\"" \
               "    and doesn't have the sticky bit set" \
               "  - Adding the sticky bit"
               chmod a+t "$l_file"
            fi
         fi
      done < <(find "$l_mount" -mount -xdev \( "${a_path[@]}" \) \
      -prune -o \( -type f -o -type d \) -perm -0002 -print0 2> /dev/null)
   done < <(findmnt -Dkerno fstype,target | \
   awk '($1 !~ /^\s*('"$l_exclude"')/ && $2 !~ /^('"$l_exclude2"')(\/|$)/){print $2}')
}
CIS_COMMANDS

setting 7.2.1 server review 'Ensure accounts in /etc/passwd use shadowed passwords' 'it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
pwconv
:
CIS_COMMANDS

setting 7.2.2 server review 'Ensure /etc/shadow password fields are not empty' 'it has a placeholder to fill in; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
passwd -l <username>
:
CIS_COMMANDS

setting 7.2.8 server review 'Ensure local interactive user home directories are configured' 'a long script had wrapped lines; it has alternatives or conditions; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   a_output=() a_output2=() a_exists2=() a_mode2=() a_owner2=()
   l_valid_shells="^($( awk -F\/ '$NF != "nologin" {print}' /etc/shells | sed -rn '/^\//{s,/,\\\\/,g;p}' | paste -s -d '|' - ))$"
   l_mask='0027'; l_max="$( printf '%o' $(( 0777 & ~$l_mask)) )"
   l_users="$(awk -v pat="$l_valid_shells" -F: '$(NF) ~ pat { print $1 " " $(NF-1) }' /etc/passwd | wc -l)"
   [ "$l_users" -gt 10000 ] && printf '%s\n' "" "  ** INFO **" \
   "  $l_users Local interactive users found on the system" "  This may be a long running process" "  **********"
   while IFS=" " read -r l_user l_home; do
      if [ -d "$l_home" ]; then
         while IFS=: read -r l_own l_mode; do
            if [ "$l_user" != "$l_own" ]; then
               a_owner2+=("  - User: \"$l_user\" Home \"$l_home\" is owned by: \"$l_own\"" \
               "    changing owner to: \"$l_user\"") && chown "$l_user" "$l_home"
            fi
            if [ $(( $l_mode & $l_mask )) -gt 0 ]; then
               a_mode2+=("  - User: \"$l_user\" Home \"$l_home\" is mode: \"$l_mode\"" \
               "    changing to mode: \"$l_max\" or more restrictive")
               chmod g-w,o-rwx "$l_home"
            fi
         done <<< "$(stat -Lc '%U:%#a' "$l_home")"
      else
         a_exists2+=("  - User: \"$l_user\" Home Directory: \"$l_home\" Doesn't exist")
      fi
   done <<< "$(awk -v pat="$l_valid_shells" -F: '$(NF) ~ pat { print $1 " " $(NF-1) }' /etc/passwd)"
   [ "${#a_exists2[@]}" -gt 0 ] && a_output2+=("${a_exists2[@]}")
   [ "${#a_mode2[@]}" -gt 0 ] && a_output2+=("${a_mode2[@]}")
   [ "${#a_owner2[@]}" -gt 0 ] && a_output2+=("${a_owner2[@]}")
   if [ "${#a_output2[@]}" -gt 0 ]; then
      printf '%s\n' "" "${a_output2[@]}"
   else
      printf '%s\n' "" "- No changes required"
   fi
}
CIS_COMMANDS

setting 7.2.9 server review 'Ensure local interactive user dot files access is configured' 'a long script had wrapped lines; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   a_output2=(); a_output3=()
   l_maxsize="1000" # Maximum number of local interactive users before warning (Default 1,000)
   l_valid_shells="^($( awk -F\/ '$NF != "nologin" {print}' /etc/shells | sed -rn '/^\//{s,/,\\\\/,g;p}' | paste -s -d '|' - ))$"
   a_user_and_home=() # Create array with local users and their home directories
   while read -r l_local_user l_local_user_home; do # Populate array with users and user home location
      [[ -n "$l_local_user" && -n "$l_local_user_home" ]] && a_user_and_home+=("$l_local_user:$l_local_user_home")
   done <<< "$(awk -v pat="$l_valid_shells" -F: '$(NF) ~ pat { print $1 " " $(NF-1) }' /etc/passwd)"
   l_asize="${#a_user_and_home[@]}" # Here if we want to look at number of users before proceeding
   [ "${#a_user_and_home[@]}" -gt "$l_maxsize" ] && printf '%s\n' "" "  ** INFO **" \
   "  - \"$l_asize\" Local interactive users found on the system" \
   "  - This may be a long running check" ""
   file_access_fix()
   {
      a_access_out=()
      l_max="$( printf '%o' $(( 0777 & ~$l_mask)) )"
      if [ $(( $l_mode & $l_mask )) -gt 0 ]; then
         printf '%s\n' "" "  - File: \"$l_hdfile\" is mode: \"$l_mode\" and should be mode: \"$l_max\" or more restrictive" \
         "     Updating file: \"$l_hdfile\" to be mode: \"$l_max\" or more restrictive"
         chmod "$l_change" "$l_hdfile"
      fi
      if [[ ! "$l_owner" =~ ($l_user) ]]; then
         printf '%s\n' "" "  - File: \"$l_hdfile\" owned by: \"$l_owner\" and should be owned by \"${l_user//|/ or }\"" \
         "     Updating file: \"$l_hdfile\" to be owned by \"${l_user//|/ or }\""
         chown "$l_user" "$l_hdfile"
      fi
      if [[ ! "$l_gowner" =~ ($l_group) ]]; then
         printf '%s\n' "" "  - File: \"$l_hdfile\" group owned by: \"$l_gowner\" and should be group owned by \"${l_group//|/ or }\"" \
         "     Updating file: \"$l_hdfile\" to be group owned by \"${l_group//|/ or }\""
         chgrp "$l_group" "$l_hdfile"
      fi
   }
   while IFS=: read -r l_user l_home; do
      a_dot_file=(); a_netrc=(); a_netrc_warn=(); a_bhout=(); a_hdirout=()
      if [ -d "$l_home" ]; then
         l_group="$(id -gn "$l_user" | xargs)";l_group="${l_group// /|}"
         while IFS= read -r -d $'\0' l_hdfile; do
            while read -r l_mode l_owner l_gowner; do
               case "$(basename "$l_hdfile")" in
                  .forward | .rhost )
                     a_dot_file+=("  - File: \"$l_hdfile\" exists" "
Please review and manually delete this file") ;;
                  .netrc )
                     l_mask='0177'; l_change="u-x,go-rwx"; file_access_fix
                     a_netrc_warn+=("   - File: \"$l_hdfile\" exists") ;;
                  .bash_history )
                     l_mask='0177'; l_change="u-x,go-rwx"; file_access_fix ;;
                  * )
                     l_mask='0133'; l_change="u-x,go-wx"; file_access_fix ;;
               esac
            done < <(stat -Lc '%#a %U %G' "$l_hdfile")
         done < <(find "$l_home" -xdev -type f -name '.*' -print0)
      fi
      [ "${#a_dot_file[@]}" -gt 0 ] && a_output2+=(" - User: \"$l_user\" Home Directory: \"$l_home\"" "${a_dot_file[@]}")
      [ "${#a_netrc_warn[@]}" -gt 0 ] && a_output3+=(" - User: \"$l_user\" Home Directory: \"$l_home\"" "${a_netrc_warn[@]}")
   done <<< "$(printf '%s\n' "${a_user_and_home[@]}")"
   [ "${#a_output3[@]}" -gt 0 ] && printf '%s\n' "" "  ** WARNING **" "${a_output3[@]}" ""
   [ "${#a_output2[@]}" -gt 0 ] && printf '%s\n' "" "${a_output2[@]}"
}
CIS_COMMANDS


progress "finished"
echo
if [ "$APPLY" = 1 ]; then
    echo "$done_count done, $failed failed, $review left to review, $other for another profile. Log: $LOG"
    [ "$failed" = 0 ]
else
    echo "$ready ready, $review to review, $other for another profile. Nothing was changed."
fi
