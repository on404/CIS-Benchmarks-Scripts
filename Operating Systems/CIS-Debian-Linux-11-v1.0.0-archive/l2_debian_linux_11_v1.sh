#!/usr/bin/env bash
# CIS Debian Linux 11 Benchmark v1.0.0 (archived) - Level 2
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l2_debian_linux_11_v1.sh                          list the settings, change nothing
#   ./l2_debian_linux_11_v1.sh --show                   list them with their commands
#   sudo ./l2_debian_linux_11_v1.sh --apply             run every "ready" setting
#   sudo ./l2_debian_linux_11_v1.sh --apply --only ID   run one setting, also a "review" one
#
# Other options: --profile server|workstation|master|worker|edge, --skip ID, --force (ignore the system check)
# Read the commands and test on a virtual machine first.

APPLY=0; SHOW=0; FORCE=0; PROFILE=""; ONLY=" "; SKIP=" "
NEED_ROOT=1; WANT_SYSTEM='Linux'; WANT_ID='debian'; WANT_VERSION='11'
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
        echo "This script is for Debian Linux 11, but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/l2_debian_linux_11_v1-$(date +%Y%m%d-%H%M%S).log"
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

TOTAL=49; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 1.1.1.2 all review 'Ensure mounting of squashfs filesystems is disabled (Automated)' 'a long script had wrapped lines' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_mname="squashfs" # set module name
   # Check if the module exists on the system
   if [ -z "$(modprobe -n -v "$l_mname" 2>&1 | grep -Pi --"\h*modprobe:\h+FATAL:\h+Module\h+$l_mname\h+not\h+found\h+in\h+directory")"]; then
      # Remediate loadable
      l_loadable="$(modprobe -n -v "$l_mname")"
      [ "$(wc -l <<< "$l_loadable")" -gt "1" ] && l_loadable="$(grep -P --"(^\h*install|\b$l_mname)\b" <<< "$l_loadable")"
      if ! grep -Pq -- '^\h*install \/bin\/(true|false)' <<< "$l_loadable";
then
         echo -e " - setting module: \"$l_mname\" to be not loadable"
         echo -e "install $l_mname /bin/false" >> /etc/modprobe.d/"$l_mname".conf
      fi
      # Remediate loaded
      if lsmod | grep "$l_mname" > /dev/null 2>&1; then
         echo -e " - unloading module \"$l_mname\""
         modprobe -r "$l_mname"
      fi
      # Remediate deny list
      if ! modprobe --showconfig | grep -Pq -- "^\h*blacklist\h+$l_mname\b";
then
         echo -e " - deny listing \"$l_mname\""
         echo -e "blacklist $l_mname" >> /etc/modprobe.d/"$l_mname".conf
      fi
   else
      echo -e " - Nothing to remediate\n - Module \"$l_mname\" doesn't exist on the system"
   fi
}
CIS_COMMANDS

setting 1.1.1.3 all review 'Ensure mounting of udf filesystems is disabled (Automated)' 'a long script had wrapped lines' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_mname="udf" # set module name
   # Check if the module exists on the system
   if [ -z "$(modprobe -n -v "$l_mname" 2>&1 | grep -Pi --"\h*modprobe:\h+FATAL:\h+Module\h+$l_mname\h+not\h+found\h+in\h+directory")"]; then
      # Remediate loadable
      l_loadable="$(modprobe -n -v "$l_mname")"
      [ "$(wc -l <<< "$l_loadable")" -gt "1" ] && l_loadable="$(grep -P --"(^\h*install|\b$l_mname)\b" <<< "$l_loadable")"
      if ! grep -Pq -- '^\h*install \/bin\/(true|false)' <<< "$l_loadable";
then
         echo -e " - setting module: \"$l_mname\" to be not loadable"
         echo -e "install $l_mname /bin/false" >> /etc/modprobe.d/"$l_mname".conf
      fi
      # Remediate loaded
      if lsmod | grep "$l_mname" > /dev/null 2>&1; then
         echo -e " - unloading module \"$l_mname\""
         modprobe -r "$l_mname"
      fi
      # Remediate deny list
      if ! modprobe --showconfig | grep -Pq -- "^\h*blacklist\h+$l_mname\b";
then
         echo -e " - deny listing \"$l_mname\""
         echo -e "blacklist $l_mname" >> /etc/modprobe.d/"$l_mname".conf
      fi
   else
      echo -e " - Nothing to remediate\n - Module \"$l_mname\" doesn't exist on the system"
   fi
}
CIS_COMMANDS

setting 1.1.9 workstation review 'Disable Automounting (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge autofs

systemctl stop autofs
systemctl mask autofs
:
CIS_COMMANDS

setting 1.1.10 workstation review 'Disable USB Storage (Automated)' 'a long script had wrapped lines' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_mname="usb-storage" # set module name
   if ! modprobe -n -v "$l_mname" | grep -P -- '^\h*install \/bin\/(true|false)'; then
      echo -e " - setting module: \"$l_mname\" to be not loadable"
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
CIS_COMMANDS

setting 1.6.1.4 all ready 'Ensure all AppArmor Profiles are enforcing (Automated)' '' <<'CIS_COMMANDS'
set -e
aa-enforce /etc/apparmor.d/*
:
CIS_COMMANDS

setting 1.8.1 server review 'Ensure GNOME Display Manager is removed (Automated)' 'it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge gdm3
:
CIS_COMMANDS

setting 1.8.6 workstation review 'Ensure GDM automatic mounting of removable media is disabled (Automated)' 'a long script had wrapped lines; it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_pkgoutput="" l_output="" l_output2=""
   l_gpbame="local" # Set to desired dconf profile name (defaule is local)
   # Check if GNOME Desktop Manager is installed.  If package isn't installed, recommendation is Not Applicable\n
   # determine system's package manager
   if command -v dpkg-query > /dev/null 2>&1; then
      l_pq="dpkg-query -W"
   elif command -v rpm > /dev/null 2>&1; then
      l_pq="rpm -q"
   fi
   # Check if GDM is installed
   l_pcl="gdm gdm3" # Space seporated list of packages to check
   for l_pn in $l_pcl; do
      $l_pq "$l_pn" > /dev/null 2>&1 && l_pkgoutput="$l_pkgoutput\n -Package: \"$l_pn\" exists on the system\n - checking configuration"
   done
   echo -e "$l_packageout"
   # Check configuration (If applicable)
   if [ -n "$l_pkgoutput" ]; then
      echo -e "$l_pkgoutput"
      # Look for existing settings and set variables if they exist
      l_kfile="$(grep -Prils -- '^\h*automount\b' /etc/dconf/db/*.d)"
      l_kfile2="$(grep -Prils -- '^\h*automount-open\b' /etc/dconf/db/*.d)"
      # Set profile name based on dconf db directory ({PROFILE_NAME}.d)
      if [ -f "$l_kfile" ]; then
         l_gpname="$(awk -F\/ '{split($(NF-1),a,".");print a[1]}' <<< "$l_kfile")"
         echo " - updating dconf profile name to \"$l_gpname\""
      elif [ -f "$l_kfile2" ]; then
         l_gpname="$(awk -F\/ '{split($(NF-1),a,".");print a[1]}' <<< "$l_kfile2")"
         echo " - updating dconf profile name to \"$l_gpname\""
      fi
      # check for consistency (Clean up configuration if needed)
      if [ -f "$l_kfile" ] && [ "$(awk -F\/ '{split($(NF-1),a,".");print a[1]}' <<< "$l_kfile")" != "$l_gpname" ]; then
         sed -ri "/^\s*automount\s*=/s/^/# /" "$l_kfile"
         l_kfile="/etc/dconf/db/$l_gpname.d/00-media-automount"
      fi
      if [ -f "$l_kfile2" ] && [ "$(awk -F\/ '{split($(NF-1),a,".");print a[1]}' <<< "$l_kfile2")" != "$l_gpname" ]; then
         sed -ri "/^\s*automount-open\s*=/s/^/# /" "$l_kfile2"
      fi
      [ -n "$l_kfile" ] && l_kfile="/etc/dconf/db/$l_gpname.d/00-media-automount"
      # Check if profile file exists
      if grep -Pq -- "^\h*system-db:$l_gpname\b" /etc/dconf/profile/*; then
         echo -e "\n - dconf database profile exists in: \"$(grep -Pl --"^\h*system-db:$l_gpname\b" /etc/dconf/profile/*)\""
      else
         [ ! -f "/etc/dconf/profile/user" ] && l_gpfile="/etc/dconf/profile/user" || l_gpfile="/etc/dconf/profile/user2"
         echo -e " - creating dconf database profile"
         {
            echo -e "\nuser-db:user"
            echo "system-db:$l_gpname"
         } >> "$l_gpfile"
      fi
      # create dconf directory if it doesn't exists
      l_gpdir="/etc/dconf/db/$l_gpname.d"
      if [ -d "$l_gpdir" ]; then
         echo " - The dconf database directory \"$l_gpdir\" exists"
      else
         echo " - creating dconf database directory \"$l_gpdir\""
         mkdir "$l_gpdir"
      fi
      # check automount-open setting
      if grep -Pqs -- '^\h*automount-open\h*=\h*false\b' "$l_kfile"; then
         echo " - \"automount-open\" is set to false in: \"$l_kfile\""
      else
         echo " - creating \"automount-open\" entry in \"$l_kfile\""
         ! grep -Psq -- '\^\h*\[org\/gnome\/desktop\/media-handling\]\b' "$l_kfile" && echo '[org/gnome/desktop/media-handling]' >> "$l_kfile"
         sed -ri '/^\s*\[org\/gnome\/desktop\/media-handling\]/a \\nautomount-open=false'
      fi
      # check automount setting
      if grep -Pqs -- '^\h*automount\h*=\h*false\b' "$l_kfile"; then
         echo " - \"automount\" is set to false in: \"$l_kfile\""
      else
         echo " - creating \"automount\" entry in \"$l_kfile\""
         ! grep -Psq -- '\^\h*\[org\/gnome\/desktop\/media-handling\]\b' "$l_kfile" && echo '[org/gnome/desktop/media-handling]' >> "$l_kfile"
         sed -ri '/^\s*\[org\/gnome\/desktop\/media-handling\]/a \\nautomount=false'
      fi
   else
      echo -e "\n - GNOME Desktop Manager package is not installed on the system\n  - Recommendation is not applicable"
   fi
   # update dconf database
   dconf update
}

apt purge gdm3
CIS_COMMANDS

setting 1.8.7 workstation review 'Ensure GDM disabling automatic mounting of removable media is not overridden (Automated)' 'a long script had wrapped lines' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   # Check if GNMOE Desktop Manager is installed.  If package isn't installed, recommendation is Not Applicable\n
   # determine system's package manager
   l_pkgoutput=""
   if command -v dpkg-query > /dev/null 2>&1; then
      l_pq="dpkg-query -W"
   elif command -v rpm > /dev/null 2>&1; then
      l_pq="rpm -q"
   fi
   # Check if GDM is installed
   l_pcl="gdm gdm3" # Space seporated list of packages to check
   for l_pn in $l_pcl; do
      $l_pq "$l_pn" > /dev/null 2>&1 && l_pkgoutput="y" && echo -e "\n -Package: \"$l_pn\" exists on the system\n - remediating configuration if needed"
   done
   # Check configuration (If applicable)
   if [ -n "$l_pkgoutput" ]; then
      # Look for automount to determine profile in use, needed for remaining tests
      l_kfd="/etc/dconf/db/$(grep -Psril '^\h*automount\b' /etc/dconf/db/*/ | awk -F'/' '{split($(NF-1),a,".");print a[1]}').d" #set directory of key file to be locked
      # Look for automount-open to determine profile in use, needed for remaining tests
      l_kfd2="/etc/dconf/db/$(grep -Psril '^\h*automount-open\b' /etc/dconf/db/*/ | awk -F'/' '{split($(NF-1),a,".");print a[1]}').d" #set directory of key file to be locked
      if [ -d "$l_kfd" ]; then # If key file directory doesn't exist, options can't be locked
         if grep -Priq '^\h*\/org/gnome\/desktop\/media-handling\/automount\b' "$l_kfd"; then
            echo " - \"automount\" is locked in \"$(grep -Pril '^\h*\/org/gnome\/desktop\/media-handling\/automount\b' "$l_kfd")\""
         else
            echo " - creating entry to lock \"automount\""
            [ ! -d "$l_kfd"/locks ] && echo "creating directory $l_kfd/locks" && mkdir "$l_kfd"/locks
            {
               echo -e '\n# Lock desktop media-handling automount setting'
               echo '/org/gnome/desktop/media-handling/automount'
            } >> "$l_kfd"/locks/00-media-automount
         fi
      else
         echo -e " - \"automount\" is not set so it can not be locked\n -Please follow Recommendation \"Ensure GDM automatic mounting of removable media is disabled\" and follow this Recommendation again"
      fi
      if [ -d "$l_kfd2" ]; then # If key file directory doesn't exist, options can't be locked
         if grep -Priq '^\h*\/org/gnome\/desktop\/media-handling\/automount-open\b' "$l_kfd2"; then
            echo " - \"automount-open\" is locked in \"$(grep -Pril '^\h*\/org/gnome\/desktop\/media-handling\/automount-open\b' "$l_kfd2")\""
         else
            echo " - creating entry to lock \"automount-open\""
            [ ! -d "$l_kfd2"/locks ] && echo "creating directory $l_kfd2/locks" && mkdir "$l_kfd2"/locks
            {
               echo -e '\n# Lock desktop media-handling automount-open setting'
               echo '/org/gnome/desktop/media-handling/automount-open'
            } >> "$l_kfd2"/locks/00-media-automount
         fi
      else
         echo -e " - \"automount-open\" is not set so it can not be locked\n - Please follow Recommendation \"Ensure GDM automatic mounting of removable media is disabled\" and follow this Recommendation again"
      fi
      # update dconf database
      dconf update
   else
      echo -e " - GNOME Desktop Manager package is not installed on the system\n  - Recommendation is not applicable"
   fi
}
CIS_COMMANDS

setting 2.2.3 workstation review 'Ensure CUPS is not installed (Automated)' 'it has alternatives or conditions; it removes software, so check that nothing needs it' <<'CIS_COMMANDS'
set -e
apt purge cups
:
CIS_COMMANDS

setting 3.1.2 workstation review 'Ensure wireless interfaces are disabled (Automated)' 'a long script had wrapped lines; it turns off Wi-Fi' <<'CIS_COMMANDS'
#!/bin/bash
if command -v nmcli >/dev/null 2>&1 ; then
  nmcli radio all off
else
  if [ -n "$(find /sys/class/net/*/ -type d -name wireless)" ]; then
    mname=$(for driverdir in $(find /sys/class/net/*/ -type d -name wireless | xargs -0 dirname); do basename "$(readlink -f "$driverdir"/device/driver/module)";done | sort -u)
    for dm in $mname; do
      echo "install $dm /bin/true" >> /etc/modprobe.d/disable_wireless.conf
    done
  fi
fi
CIS_COMMANDS

setting 3.1.3 all review 'Ensure DCCP is disabled (Automated)' 'a long script had wrapped lines' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_mname="dccp" # set module name
   # Check if the module exists on the system
   if [ -z "$(modprobe -n -v "$l_mname" 2>&1 | grep -Pi --"\h*modprobe:\h+FATAL:\h+Module\h+$l_mname\h+not\h+found\h+in\h+directory")"]; then
      # Remediate loadable
      l_loadable="$(modprobe -n -v "$l_mname")"
      [ "$(wc -l <<< "$l_loadable")" -gt "1" ] && l_loadable="$(grep -P --"(^\h*install|\b$l_mname)\b" <<< "$l_loadable")"
      if ! grep -Pq -- '^\h*install \/bin\/(true|false)' <<< "$l_loadable";
then
         echo -e " - setting module: \"$l_mname\" to be not loadable"
         echo -e "install $l_mname /bin/false" >> /etc/modprobe.d/"$l_mname".conf
      fi
      # Remediate loaded
      if lsmod | grep "$l_mname" > /dev/null 2>&1; then
         echo -e " - unloading module \"$l_mname\""
         modprobe -r "$l_mname"
      fi
      # Remediate deny list
      if ! modprobe --showconfig | grep -Pq -- "^\h*blacklist\h+$(tr '-' '_' <<< "$l_mname")\b"; then
         echo -e " - deny listing \"$l_mname\""
         echo -e "blacklist $l_mname" >> /etc/modprobe.d/"$l_mname".conf
      fi
   else
      echo -e " - Nothing to remediate\n - Module \"$l_mname\" doesn't exist on the system"
   fi
}
CIS_COMMANDS

setting 3.1.4 all review 'Ensure SCTP is disabled (Automated)' 'a long script had wrapped lines' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_mname="sctp" # set module name
   # Check if the module exists on the system
   if [ -z "$(modprobe -n -v "$l_mname" 2>&1 | grep -Pi --"\h*modprobe:\h+FATAL:\h+Module\h+$l_mname\h+not\h+found\h+in\h+directory")"]; then
      # Remediate loadable
      l_loadable="$(modprobe -n -v "$l_mname")"
      [ "$(wc -l <<< "$l_loadable")" -gt "1" ] && l_loadable="$(grep -P --"(^\h*install|\b$l_mname)\b" <<< "$l_loadable")"
      if ! grep -Pq -- '^\h*install \/bin\/(true|false)' <<< "$l_loadable";
then
         echo -e " - setting module: \"$l_mname\" to be not loadable"
         echo -e "install $l_mname /bin/false" >> /etc/modprobe.d/"$l_mname".conf
      fi
      # Remediate loaded
      if lsmod | grep "$l_mname" > /dev/null 2>&1; then
         echo -e " - unloading module \"$l_mname\""
         modprobe -r "$l_mname"
      fi
      # Remediate deny list
      if ! modprobe --showconfig | grep -Pq -- "^\h*blacklist\h+$l_mname\b";
then
         echo -e " - deny listing \"$l_mname\""
         echo -e "blacklist $l_mname" >> /etc/modprobe.d/"$l_mname".conf
      fi
   else
      echo -e " - Nothing to remediate\n - Module \"$l_mname\" doesn't exist on the system"
   fi
}
CIS_COMMANDS

setting 3.1.5 all review 'Ensure RDS is disabled (Automated)' 'a long script had wrapped lines' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_mname="rds" # set module name
   # Check if the module exists on the system
   if [ -z "$(modprobe -n -v "$l_mname" 2>&1 | grep -Pi --"\h*modprobe:\h+FATAL:\h+Module\h+$l_mname\h+not\h+found\h+in\h+directory")"]; then
      # Remediate loadable
      l_loadable="$(modprobe -n -v "$l_mname")"
      [ "$(wc -l <<< "$l_loadable")" -gt "1" ] && l_loadable="$(grep -P --"(^\h*install|\b$l_mname)\b" <<< "$l_loadable")"
      if ! grep -Pq -- '^\h*install \/bin\/(true|false)' <<< "$l_loadable";
then
         echo -e " - setting module: \"$l_mname\" to be not loadable"
         echo -e "install $l_mname /bin/false" >> /etc/modprobe.d/"$l_mname".conf
      fi
      # Remediate loaded
      if lsmod | grep "$l_mname" > /dev/null 2>&1; then
         echo -e " - unloading module \"$l_mname\""
         modprobe -r "$l_mname"
      fi
      # Remediate deny list
      if ! modprobe --showconfig | grep -Pq -- "^\h*blacklist\h+$l_mname\b";
then
         echo -e " - deny listing \"$l_mname\""
         echo -e "blacklist $l_mname" >> /etc/modprobe.d/"$l_mname".conf
      fi
   else
      echo -e " - Nothing to remediate\n - Module \"$l_mname\" doesn't exist on the system"
   fi
}
CIS_COMMANDS

setting 3.1.6 all review 'Ensure TIPC is disabled (Automated)' 'a long script had wrapped lines' <<'CIS_COMMANDS'
#!/usr/bin/env bash
{
   l_mname="tipc" # set module name
   # Check if the module exists on the system
   if [ -z "$(modprobe -n -v "$l_mname" 2>&1 | grep -Pi --"\h*modprobe:\h+FATAL:\h+Module\h+$l_mname\h+not\h+found\h+in\h+directory")"]; then
      # Remediate loadable
      l_loadable="$(modprobe -n -v "$l_mname")"
      [ "$(wc -l <<< "$l_loadable")" -gt "1" ] && l_loadable="$(grep -P --"(^\h*install|\b$l_mname)\b" <<< "$l_loadable")"
      if ! grep -Pq -- '^\h*install \/bin\/(true|false)' <<< "$l_loadable";
then
         echo -e " - setting module: \"$l_mname\" to be not loadable"
         echo -e "install $l_mname /bin/false" >> /etc/modprobe.d/"$l_mname".conf
      fi
      # Remediate loaded
      if lsmod | grep "$l_mname" > /dev/null 2>&1; then
         echo -e " - unloading module \"$l_mname\""
         modprobe -r "$l_mname"
      fi
      # Remediate deny list
      if ! modprobe --showconfig | grep -Pq -- "^\h*blacklist\h+$l_mname\b";
then
         echo -e " - deny listing \"$l_mname\""
         echo -e "blacklist $l_mname" >> /etc/modprobe.d/"$l_mname".conf
      fi
   else
      echo -e " - Nothing to remediate\n - Module \"$l_mname\" doesn't exist on the system"
   fi
}
CIS_COMMANDS

setting 4.1.1.1 all ready 'Ensure auditd is installed (Automated)' '' <<'CIS_COMMANDS'
set -e
apt install auditd audispd-plugins
:
CIS_COMMANDS

setting 4.1.1.2 all ready 'Ensure auditd service is enabled and active (Automated)' '' <<'CIS_COMMANDS'
set -e
systemctl --now enable auditd
:
CIS_COMMANDS

setting 4.1.1.3 all review 'Ensure auditing for processes that start prior to auditd is enabled (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
update-grub
:
CIS_COMMANDS

setting 4.1.1.4 all review 'Ensure audit_backlog_limit is sufficient (Automated)' 'it also needs file content or a setting that is not a command; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
update-grub
:
CIS_COMMANDS

setting 4.1.3.1 all review 'Ensure changes to system administration scope (sudoers) is collected (Automated)' 'part of it is file content or output, not a command; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
printf "
-w /etc/sudoers -p wa -k scope
-w /etc/sudoers.d -p wa -k scope
" >> /etc/audit/rules.d/50-scope.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 4.1.3.2 all review 'Ensure actions as another user are always logged (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
printf "
-a always,exit -F arch=b64 -C euid!=uid -F auid!=unset -S execve -k user_emulation
-a always,exit -F arch=b32 -C euid!=uid -F auid!=unset -S execve -k user_emulation
" >> /etc/audit/rules.d/50-user_emulation.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 4.1.3.3 all review 'Ensure events that modify the sudo log file are collected (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
{
SUDO_LOG_FILE=$(grep -r logfile /etc/sudoers* | sed -e 's/.*logfile=//;s/,? .*//' -e 's/"//g') || true
[ -n "${SUDO_LOG_FILE}" ] && printf "
-w ${SUDO_LOG_FILE} -p wa -k sudo_log_file
" >> /etc/audit/rules.d/50-sudo.rules || printf "ERROR: Variable 'SUDO_LOG_FILE_ESCAPED' is unset.\n"
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 4.1.3.4 all review 'Ensure events that modify date and time information are collected (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
printf "
-a always,exit -F arch=b64 -S adjtimex,settimeofday,clock_settime -k time-change
-a always,exit -F arch=b32 -S adjtimex,settimeofday,clock_settime -k time-change
-w /etc/localtime -p wa -k time-change
" >> /etc/audit/rules.d/50-time-change.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 4.1.3.5 all review 'Ensure events that modify the system'\''s network environment are collected (Automated)' 'part of it is file content or output, not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
printf "
-a always,exit -F arch=b64 -S sethostname,setdomainname -k system-locale
-a always,exit -F arch=b32 -S sethostname,setdomainname -k system-locale
-w /etc/issue -p wa -k system-locale
-w /etc/issue.net -p wa -k system-locale
-w /etc/hosts -p wa -k system-locale
-w /etc/networks -p wa -k system-locale
-w /etc/network/ -p wa -k system-locale
" >> /etc/audit/rules.d/50-system_local.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 4.1.3.6 all review 'Ensure use of privileged commands are collected (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions; a file has to be edited; it uses a value that you have to set first; it comes with an example to adapt' <<'CIS_COMMANDS'
set -e
{
  UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
  AUDIT_RULE_FILE="/etc/audit/rules.d/50-privileged.rules"
  NEW_DATA=()
  for PARTITION in $(findmnt -n -l -k -it $(awk '/nodev/ { print $2 }' /proc/filesystems | paste -sd,) | grep -Pv "noexec|nosuid" | awk '{print $1}'); do
    readarray -t DATA < <(find "${PARTITION}" -xdev -perm /6000 -type f | awk -v UID_MIN=${UID_MIN} '{print "-a always,exit -F path=" $1 " -F perm=x -F
auid>="UID_MIN" -F auid!=unset -k privileged" }')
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
:
CIS_COMMANDS

setting 4.1.3.7 all review 'Ensure unsuccessful file access attempts are collected (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
{
UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
[ -n "${UID_MIN}" ] && printf "
-a always,exit -F arch=b64 -S creat,open,openat,truncate,ftruncate -F exit=-EACCES -F auid>=${UID_MIN} -F auid!=unset -k access
-a always,exit -F arch=b64 -S creat,open,openat,truncate,ftruncate -F exit=-EPERM -F auid>=${UID_MIN} -F auid!=unset -k access
-a always,exit -F arch=b32 -S creat,open,openat,truncate,ftruncate -F exit=-EACCES -F auid>=${UID_MIN} -F auid!=unset -k access
-a always,exit -F arch=b32 -S creat,open,openat,truncate,ftruncate -F exit=-EPERM -F auid>=${UID_MIN} -F auid!=unset -k access
" >> /etc/audit/rules.d/50-access.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 4.1.3.8 all review 'Ensure events that modify user/group information are collected (Automated)' 'part of it is file content or output, not a command; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
printf "
-w /etc/group -p wa -k identity
-w /etc/passwd -p wa -k identity
-w /etc/gshadow -p wa -k identity
-w /etc/shadow -p wa -k identity
-w /etc/security/opasswd -p wa -k identity
" >> /etc/audit/rules.d/50-identity.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 4.1.3.9 all review 'Ensure discretionary access control permission modification events are collected (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
{
UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
[ -n "${UID_MIN}" ] && printf "
-a always,exit -F arch=b64 -S chmod,fchmod,fchmodat -F auid>=${UID_MIN} -F auid!=unset -F key=perm_mod
-a always,exit -F arch=b64 -S chown,fchown,lchown,fchownat -F
auid>=${UID_MIN} -F auid!=unset -F key=perm_mod
-a always,exit -F arch=b32 -S chmod,fchmod,fchmodat -F auid>=${UID_MIN} -F auid!=unset -F key=perm_mod
-a always,exit -F arch=b32 -S lchown,fchown,chown,fchownat -F
auid>=${UID_MIN} -F auid!=unset -F key=perm_mod
-a always,exit -F arch=b64 -S setxattr,lsetxattr,fsetxattr,removexattr,lremovexattr,fremovexattr -F
auid>=${UID_MIN} -F auid!=unset -F key=perm_mod
-a always,exit -F arch=b32 -S setxattr,lsetxattr,fsetxattr,removexattr,lremovexattr,fremovexattr -F
auid>=${UID_MIN} -F auid!=unset -F key=perm_mod
" >> /etc/audit/rules.d/50-perm_mod.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 4.1.3.10 all review 'Ensure successful file system mounts are collected (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
{
UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
[ -n "${UID_MIN}" ] && printf "
-a always,exit -F arch=b32 -S mount -F auid>=$UID_MIN -F auid!=unset -k mounts
-a always,exit -F arch=b64 -S mount -F auid>=$UID_MIN -F auid!=unset -k mounts
" >> /etc/audit/rules.d/50-mounts.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 4.1.3.11 all review 'Ensure session initiation information is collected (Automated)' 'part of it is file content or output, not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
printf "
-w /var/run/utmp -p wa -k session
-w /var/log/wtmp -p wa -k session
-w /var/log/btmp -p wa -k session
" >> /etc/audit/rules.d/50-session.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 4.1.3.12 all review 'Ensure login and logout events are collected (Automated)' 'part of it is file content or output, not a command; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
printf "
-w /var/log/lastlog -p wa -k logins
-w /var/run/faillock -p wa -k logins
" >> /etc/audit/rules.d/50-login.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 4.1.3.13 all review 'Ensure file deletion events by users are collected (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
{
UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
[ -n "${UID_MIN}" ] && printf "
-a always,exit -F arch=b64 -S rename,unlink,unlinkat,renameat -F
auid>=${UID_MIN} -F auid!=unset -F key=delete
-a always,exit -F arch=b32 -S rename,unlink,unlinkat,renameat -F
auid>=${UID_MIN} -F auid!=unset -F key=delete
" >> /etc/audit/rules.d/50-delete.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 4.1.3.14 all review 'Ensure events that modify the system'\''s Mandatory Access Controls are collected (Automated)' 'part of it is file content or output, not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
printf "
-w /etc/apparmor/ -p wa -k MAC-policy
-w /etc/apparmor.d/ -p wa -k MAC-policy
" >> /etc/audit/rules.d/50-MAC-policy.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 4.1.3.15 all review 'Ensure successful and unsuccessful attempts to use the chcon command are recorded (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
{
 UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
 [ -n "${UID_MIN}" ] && printf "
-a always,exit -F path=/usr/bin/chcon -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k perm_chng
" >> /etc/audit/rules.d/50-perm_chng.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 4.1.3.16 all review 'Ensure successful and unsuccessful attempts to use the setfacl command are recorded (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
{
 UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
 [ -n "${UID_MIN}" ] && printf "
-a always,exit -F path=/usr/bin/setfacl -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k perm_chng
" >> /etc/audit/rules.d/50-perm_chng.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 4.1.3.17 all review 'Ensure successful and unsuccessful attempts to use the chacl command are recorded (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
{
 UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
 [ -n "${UID_MIN}" ] && printf "
-a always,exit -F path=/usr/bin/chacl -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k perm_chng
" >> /etc/audit/rules.d/50-perm_chng.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 4.1.3.18 all review 'Ensure successful and unsuccessful attempts to use the usermod command are recorded (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
{
 UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
 [ -n "${UID_MIN}" ] && printf "
-a always,exit -F path=/usr/sbin/usermod -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k usermod
" >> /etc/audit/rules.d/50-usermod.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 4.1.3.19 all review 'Ensure kernel module loading unloading and modification is collected (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
{
UID_MIN=$(awk '/^\s*UID_MIN/{print $2}' /etc/login.defs)
[ -n "${UID_MIN}" ] && printf "
-a always,exit -F arch=b64 -S init_module,finit_module,delete_module,create_module,query_module -F
auid>=${UID_MIN} -F auid!=unset -k kernel_modules
-a always,exit -F path=/usr/bin/kmod -F perm=x -F auid>=${UID_MIN} -F auid!=unset -k kernel_modules
" >> /etc/audit/rules.d/50-kernel_modules.rules || printf "ERROR: Variable 'UID_MIN' is unset.\n"
}

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 4.1.3.20 all review 'Ensure the audit configuration is immutable (Automated)' 'part of it is file content or output, not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
printf -- "-e 2
" >> /etc/audit/rules.d/99-finalize.rules

augenrules --load

if [[ $(auditctl -s | grep "enabled") =~ "2" ]]; then printf "Reboot required to load rules\n"; fi
:
CIS_COMMANDS

setting 4.1.3.21 all review 'Ensure the running and on disk configuration is the same (Manual)' 'CIS marks it as Manual; it also needs file content or a setting that is not a command; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
augenrules --load
:
CIS_COMMANDS

setting 4.1.4.1 all ready 'Ensure audit log files are mode 0640 or less permissive (Automated)' '' <<'CIS_COMMANDS'
set -e
[ -f /etc/audit/auditd.conf ] && find "$(dirname $(awk -F "=" '/^\s*log_file/ {print $2}' /etc/audit/auditd.conf | xargs))" -type f \( ! -perm 600 -a ! -perm 0400 -a ! -perm 0200 -a ! -perm 0000 -a ! -perm 0640 -a ! -perm 0440 -a ! -perm 0040 \) -exec chmod u-x,g-wx,o-rwx {} +
:
CIS_COMMANDS

setting 4.1.4.2 all ready 'Ensure only authorized users own audit log files (Automated)' '' <<'CIS_COMMANDS'
set -e
[ -f /etc/audit/auditd.conf ] && find "$(dirname $(awk -F "=" '/^\s*log_file/ {print $2}' /etc/audit/auditd.conf | xargs))" -type f ! -user root -exec chown root {} +
:
CIS_COMMANDS

setting 4.1.4.3 all ready 'Ensure only authorized groups are assigned ownership of audit log files (Automated)' '' <<'CIS_COMMANDS'
set -e
find $(dirname $(awk -F"=" '/^\s*log_file/ {print $2}' /etc/audit/auditd.conf | xargs)) -type f \( ! -group adm -a ! -group root \) -exec chgrp adm {} +

chgrp adm /var/log/audit/

sed -ri 's/^\s*#?\s*log_group\s*=\s*\S+(\s*#.*)?.*$/log_group = adm\1/' /etc/audit/auditd.conf

systemctl restart auditd
:
CIS_COMMANDS

setting 4.1.4.4 all ready 'Ensure the audit log directory is 0750 or more restrictive (Automated)' '' <<'CIS_COMMANDS'
set -e
chmod g-w,o-rwx "$(dirname $(awk -F"=" '/^\s*log_file/ {print $2}' /etc/audit/auditd.conf))"
:
CIS_COMMANDS

setting 4.1.4.5 all ready 'Ensure audit configuration files are 640 or more restrictive (Automated)' '' <<'CIS_COMMANDS'
set -e
find /etc/audit/ -type f \( -name '*.conf' -o -name '*.rules' \) -exec chmod u-x,g-wx,o-rwx {} +
:
CIS_COMMANDS

setting 4.1.4.6 all ready 'Ensure audit configuration files are owned by root (Automated)' '' <<'CIS_COMMANDS'
set -e
find /etc/audit/ -type f \( -name '*.conf' -o -name '*.rules' \) ! -user root -exec chown root {} +
:
CIS_COMMANDS

setting 4.1.4.7 all ready 'Ensure audit configuration files belong to group root (Automated)' '' <<'CIS_COMMANDS'
set -e
find /etc/audit/ -type f \( -name '*.conf' -o -name '*.rules' \) ! -group root -exec chgrp root {} +
:
CIS_COMMANDS

setting 4.1.4.8 all ready 'Ensure audit tools are 755 or more restrictive (Automated)' '' <<'CIS_COMMANDS'
set -e
chmod go-w /sbin/auditctl /sbin/aureport /sbin/ausearch /sbin/autrace /sbin/auditd /sbin/augenrules
:
CIS_COMMANDS

setting 4.1.4.9 all ready 'Ensure audit tools are owned by root (Automated)' '' <<'CIS_COMMANDS'
set -e
chown root /sbin/auditctl /sbin/aureport /sbin/ausearch /sbin/autrace /sbin/auditd /sbin/augenrules
:
CIS_COMMANDS

setting 4.1.4.10 all ready 'Ensure audit tools belong to group root (Automated)' '' <<'CIS_COMMANDS'
set -e
chmod go-w /sbin/auditctl /sbin/aureport /sbin/ausearch /sbin/autrace /sbin/auditd /sbin/augenrules

chown root:root /sbin/auditctl /sbin/aureport /sbin/ausearch /sbin/autrace /sbin/auditd /sbin/augenrules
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
