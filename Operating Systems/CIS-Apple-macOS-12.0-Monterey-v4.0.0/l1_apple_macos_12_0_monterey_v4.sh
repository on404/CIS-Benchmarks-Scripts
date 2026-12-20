#!/usr/bin/env bash
# CIS Apple macOS 12.0 Monterey Benchmark v4.0.0 - Level 1
# Made by cis_repo_builder.py from the commands in the benchmark.
#
#   ./l1_apple_macos_12_0_monterey_v4.sh                          list the settings, change nothing
#   ./l1_apple_macos_12_0_monterey_v4.sh --show                   list them with their commands
#   sudo ./l1_apple_macos_12_0_monterey_v4.sh --apply             run every "ready" setting
#   sudo ./l1_apple_macos_12_0_monterey_v4.sh --apply --only ID   run one setting, also a "review" one
#
# Other options: --profile server|workstation|master|worker|edge, --skip ID, --force (ignore the system check)
# Read the commands and test on a virtual machine first.

APPLY=0; SHOW=0; FORCE=0; PROFILE=""; ONLY=" "; SKIP=" "
NEED_ROOT=1; WANT_SYSTEM='Darwin'; WANT_ID='macos'; WANT_VERSION='12'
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
        echo "This script is for Apple macOS 12.0 Monterey, but this computer runs $system $id $version."
        echo "Use the right script, or --force to run it anyway."
        exit 1
    fi
    LOG="$PWD/l1_apple_macos_12_0_monterey_v4-$(date +%Y%m%d-%H%M%S).log"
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

TOTAL=67; seen=0; LIVE=0; CLEAR=""; COLS=80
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

setting 1.1 all review 'Ensure All Apple-provided Software Is Current (Automated)' 'it has a placeholder to fill in; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo /usr/sbin/softwareupdate -l

/usr/bin/sudo /usr/sbin/softwareupdate -i -a

/usr/bin/sudo /usr/sbin/softwareupdate -i '<package name>'
:
CIS_COMMANDS

setting 1.2 all ready 'Ensure Auto Update Is Enabled (Automated)' '' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo /usr/bin/defaults write /Library/Preferences/com.apple.SoftwareUpdate AutomaticCheckEnabled -bool true
:
CIS_COMMANDS

setting 1.3 all ready 'Ensure Download New Updates When Available Is Enabled (Automated)' '' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo /usr/bin/defaults write /Library/Preferences/com.apple.SoftwareUpdate AutomaticDownload -bool true
:
CIS_COMMANDS

setting 1.4 all ready 'Ensure Installation of App Update Is Enabled (Automated)' '' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo /usr/bin/defaults write /Library/Preferences/com.apple.commerce AutoUpdate -bool TRUE
:
CIS_COMMANDS

setting 1.5 all ready 'Ensure System Data Files and Security Updates Are Downloaded Automatically Is Enabled (Automated)' '' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo  /usr/bin/defaults write /Library/Preferences/com.apple.SoftwareUpdate ConfigDataInstall -bool true
/usr/bin/sudo  /usr/bin/defaults write /Library/Preferences/com.apple.SoftwareUpdate CriticalUpdateInstall -bool true
:
CIS_COMMANDS

setting 1.6 all ready 'Ensure Install of macOS Updates Is Enabled (Automated)' '' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo /usr/bin/defaults write /Library/Preferences/com.apple.SoftwareUpdate AutomaticallyInstallMacOSUpdates -bool TRUE
:
CIS_COMMANDS

setting 2.1.1 all review 'Ensure Show Bluetooth Status in Menu Bar Is Enabled (Automated)' 'it has a placeholder to fill in; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo -u <username> /usr/bin/defaults -currentHost write com.apple.controlcenter.plist Bluetooth -int 18
:
CIS_COMMANDS

setting 2.1.2 all review 'Ensure Show Wi-Fi status in Menu Bar Is Enabled (Automated)' 'it has a placeholder to fill in; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo -u <username> defaults -currentHost write com.apple.controlcenter.plist WiFi -int 18
:
CIS_COMMANDS

setting 2.2.1 all review 'Ensure "Set time and date automatically" Is Enabled (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo /usr/sbin/systemsetup -setnetworktimeserver <your.time.server>
setNetworkTimeServer: <your.time.server>
/usr/bin/sudo /usr/sbin/systemsetup -setusingnetworktime on
setUsingNetworkTime: On

/usr/bin/sudo /usr/sbin/systemsetup -listtimezones
/usr/bin/sudo /usr/sbin/systemsetup -settimezone <selected time zone>
:
CIS_COMMANDS

setting 2.2.2 all ready 'Ensure the Time Service Is Enabled (Automated)' '' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo /bin/launchctl load -w /System/Library/LaunchDaemons/com.apple.timed.plist
:
CIS_COMMANDS

setting 2.3.1 all review 'Ensure an Inactivity Interval of 20 Minutes Or Less for the Screen Saver Is Enabled (Automated)' 'it has a placeholder to fill in; it has alternatives or conditions' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo -u <username> /usr/bin/defaults -currentHost write com.apple.screensaver idleTime -int <value ≤1200>
:
CIS_COMMANDS

setting 2.4.1 all review 'Ensure Remote Apple Events Is Disabled (Automated)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo /usr/sbin/systemsetup -setremoteappleevents off
setremoteappleevents: Off
:
CIS_COMMANDS

setting 2.4.2 all ready 'Ensure Internet Sharing Is Disabled (Automated)' '' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo /usr/bin/defaults write /Library/Preferences/SystemConfiguration/com.apple.nat NAT -dict Enabled -int 0
:
CIS_COMMANDS

setting 2.4.3 all review 'Ensure Screen Sharing Is Disabled (Automated)' 'it can cut off remote access' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo /bin/launchctl disable system/com.apple.screensharing
:
CIS_COMMANDS

setting 2.4.4 all ready 'Ensure Printer Sharing Is Disabled (Automated)' '' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo /usr/sbin/cupsctl --no-share-printers
:
CIS_COMMANDS

setting 2.4.5 all review 'Ensure Remote Login Is Disabled (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it can cut off remote access' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo /usr/sbin/systemsetup -setremotelogin off
Do you really want to turn remote login off? If you do, you will lose this connection and can only turn it back on locally at the server (yes/no)?
:
CIS_COMMANDS

setting 2.4.6 all ready 'Ensure DVD or CD Sharing Is Disabled (Automated)' '' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo /bin/launchctl disable system/com.apple.ODSAgent
:
CIS_COMMANDS

setting 2.4.7 all review 'Ensure Bluetooth Sharing Is Disabled (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo -u <username> /usr/bin/defaults -currentHost write com.apple.Bluetooth PrefKeyServicesEnabled -bool false
/usr/bin/sudo -u firstuser /usr/bin/defaults -currentHost write com.apple.Bluetooth PrefKeyServicesEnabled -bool false
:
CIS_COMMANDS

setting 2.4.8 all ready 'Ensure File Sharing Is Disabled (Automated)' '' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo /bin/launchctl disable system/com.apple.smbd
:
CIS_COMMANDS

setting 2.4.9 all review 'Ensure Remote Management Is Disabled (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines; it restarts the computer or removes data; it can cut off remote access' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo /System/Library/CoreServices/RemoteManagement/ARDAgent.app/Contents/Resources/kickstart -deactivate -stop
Starting...
Removed preference to start ARD after reboot.
Done.
:
CIS_COMMANDS

setting 2.4.11 all review 'Ensure AirDrop Is Disabled When Not Actively Transferring Files (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo -u <username> defaults write com.apple.NetworkBrowser DisableAirDrop -bool true
:
CIS_COMMANDS

setting 2.4.13 all review 'Ensure AirPlay Receiver Is Disabled (Automated)' 'it has a placeholder to fill in; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo -u <username> /usr/bin/defaults -currentHost write com.apple.controlcenter.plist AirplayRecieverEnabled -bool false
:
CIS_COMMANDS

setting 2.5.2.1 all review 'Ensure Firewall Is Enabled (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo /usr/bin/defaults write /Library/Preferences/com.apple.alf globalstate -int <value>
:
CIS_COMMANDS

setting 2.5.2.2 all review 'Ensure Firewall Stealth Mode Is Enabled (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo /usr/libexec/ApplicationFirewall/socketfilterfw --setstealthmode on
Stealth mode enabled
:
CIS_COMMANDS

setting 2.5.6 all review 'Ensure Limit Ad Tracking Is Enabled (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo -u <username> /usr/bin/defaults write /Users/<username>/Library/Preferences/com.apple.Adlib.plist allowApplePersonalizedAdvertising -bool false
:
CIS_COMMANDS

setting 2.5.7 all ready 'Ensure Gatekeeper Is Enabled (Automated)' '' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo /usr/sbin/spctl --global-enable
:
CIS_COMMANDS

setting 2.5.8 all review 'Ensure a Custom Message for the Login Screen Is Enabled (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo /usr/bin/defaults write /Library/Preferences/com.apple.loginwindow LoginwindowText "<custom message>"
:
CIS_COMMANDS

setting 2.5.9 all review 'Ensure an Administrator Password Is Required to Access System-Wide Preferences (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo /usr/bin/security authorizationdb read system.preferences > /tmp/system.preferences.plist
YES (0)
/usr/bin/sudo /usr/bin/defaults write /tmp/system.preferences.plist shared -bool false
/usr/bin/sudo /usr/bin/security authorizationdb write system.preferences < /tmp/system.preferences.plist
YES (0)
:
CIS_COMMANDS

setting 2.5.10 all review 'Ensure a Password is Required to Wake the Computer From Sleep or Screen Saver Is Enabled (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo /usr/sbin/sysadminctl -screenLock immediate -password <administrator password>

/usr/bin/sudo /usr/sbin/sysadminctl -screenLock 5 seconds -password <administrator password>
:
CIS_COMMANDS

setting 2.8.2 all ready 'Ensure Wake for Network Access Is Disabled (Automated)' '' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo /usr/bin/pmset -a womp 0
:
CIS_COMMANDS

setting 2.8.3 all ready 'Ensure Power Nap Is Disabled for Intel Macs (Automated)' '' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo /usr/bin/pmset -a powernap 0
:
CIS_COMMANDS

setting 2.10 all review 'Audit Siri Settings (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo -u <username> /usr/bin/defaults write com.apple.assistant.support.plist 'Assistant Enabled' -bool <true/false>
/usr/bin/sudo -u <username> /usr/bin/defaults write com.apple.Siri.plist LockscreenEnabled -bool <true/false>
/usr/bin/sudo -u <username> /usr/bin/defaults write com.apple.Siri.plist StatusMenuVisible -bool <true/false>
/usr/bin/sudo -u <username> /usr/bin/defaults write com.apple.Siri.plist TypeToSiriEnabled -bool <true/false>
/usr/bin/sudo -u <username> /usr/bin/defaults write com.apple.Siri.plist VoiceTriggerUserEnabled -bool <true/false>

/usr/bin/sudo /usr/bin/killall -HUP cfprefsd
/usr/bin/sudo /usr/bin/killall SystemUIServer
:
CIS_COMMANDS

setting 2.11 all review 'Audit Universal Control Settings (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo -u <user> /usr/bin/defaults -currentHost read com.apple.universalcontrol Disable -bool <true/false>
/usr/bin/sudo -u <user> /usr/bin/defaults -currentHost read com.apple.universalcontrol DisableMagicEdges -bool <true/false>
:
CIS_COMMANDS

setting 2.12 all review 'Audit Touch ID (Manual)' 'CIS marks it as Manual; it has a placeholder to fill in; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo -u <username> /usr/bin/bioutil -w -u <0,1>

/usr/bin/sudo -u <username> /usr/bin/bioutil -w -a <0,1>

/usr/bin/sudo usr/bin/bioutil -w -s -o <value≤172800>
:
CIS_COMMANDS

setting 3.1 all ready 'Ensure Security Auditing Is Enabled (Automated)' '' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo /bin/launchctl load -w /System/Library/LaunchDaemons/com.apple.auditd.plist
:
CIS_COMMANDS

setting 3.5 all ready 'Ensure Access to Audit Records Is Controlled (Automated)' '' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo /usr/sbin/chown -R root:wheel /etc/security/audit_control
/usr/bin/sudo /bin/chmod -R og-rw /etc/security/audit_control
/usr/bin/sudo /usr/sbin/chown -R root:wheel $(/usr/bin/sudo /usr/bin/grep '^dir' /etc/security/audit_control | /usr/bin/awk -F: '{print $2}')
/usr/bin/sudo /bin/chmod -R og-rw $(/usr/bin/sudo /usr/bin/grep '^dir' /etc/security/audit_control | /usr/bin/awk -F: '{print $2}')
:
CIS_COMMANDS

setting 3.6 all review 'Ensure Firewall Logging Is Enabled and Configured (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo /usr/libexec/ApplicationFirewall/socketfilterfw --setloggingmode on
Turning on log mode
/usr/bin/sudo /usr/libexec/ApplicationFirewall/socketfilterfw --setloggingopt detail
Setting detail log option
:
CIS_COMMANDS

setting 4.2 all ready 'Ensure HTTP Server Is Disabled (Automated)' '' <<'CIS_COMMANDS'
set -e
sudo /usr/bin/sudo /bin/launchctl unload -w /System/Library/LaunchDaemons/org.apache.httpd.plist
:
CIS_COMMANDS

setting 4.3 all ready 'Ensure NFS Server Is Disabled (Automated)' '' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo /bin/launchctl disable system/com.apple.nfsd

/usr/bin/sudo /bin/rm /etc/exports
:
CIS_COMMANDS

setting 5.1.1 all review 'Ensure Home Folders Are Secure (Automated)' 'it has a placeholder to fill in; it has alternatives or conditions; the next step depends on what the command shows' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo /bin/chmod -R og-rwx /Users/<username>

/usr/bin/sudo /bin/chmod -R og-rw /Users/<username>
:
CIS_COMMANDS

setting 5.1.2 all review 'Ensure System Integrity Protection Status (SIP) Is Enabled (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo /usr/bin/csrutil enable
Successfully enabled System Integrity Protection. Please restart the machine for the changes to take effect.
:
CIS_COMMANDS

setting 5.1.3 all review 'Ensure Apple Mobile File Integrity (AMFI) Is Enabled (Automated)' 'it changes the start-up settings' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo /usr/sbin/nvram boot-args=""
:
CIS_COMMANDS

setting 5.1.5 all review 'Ensure Appropriate Permissions Are Enabled for System Wide Applications (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo IFS=$'\n'
for apps in $( /usr/bin/find /System/Volumes/Data/Applications -iname "*\.app" -type d -perm -2 | grep -v Xcode.app ); do
  /bin/chmod -R o-w "$apps"
done
:
CIS_COMMANDS

setting 5.1.6 all review 'Ensure No World Writable Files Exist in the System Folder (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo IFS=$'\n'
for sysPermissions in $( /usr/bin/find /System/Volumes/Data/System -type d -perm -2 | /usr/bin/grep -v "Drop Box" ); do
  /bin/chmod -R o-w "$sysPermissions"
done
:
CIS_COMMANDS

setting 5.2.1 all review 'Ensure Password Account Lockout Threshold Is Configured (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo /usr/bin/pwpolicy -n /Local/Default -setglobalpolicy "maxFailedLoginAttempts=<value≤5>"
:
CIS_COMMANDS

setting 5.2.2 all review 'Ensure Password Minimum Length Is Configured (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo /usr/bin/pwpolicy -n /Local/Default -setglobalpolicy "minChars=<value≥15>"
:
CIS_COMMANDS

setting 5.2.7 all review 'Ensure Password Age Is Configured (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo /usr/bin/pwpolicy -n /Local/Default -setglobalpolicy "maxMinutesUntilChangePassword=<value≤525600>"
:
CIS_COMMANDS

setting 5.2.8 all review 'Ensure Password History Is Configured (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo /usr/bin/pwpolicy -n /Local/Default -setglobalpolicy "usingHistory=<value≥15>"
:
CIS_COMMANDS

setting 5.3 all review 'Ensure the Sudo Timeout Period Is Set to Zero (Automated)' 'it has a placeholder to fill in; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo /usr/sbin/visudo -f /etc/sudoers.d/<configuration file name>

/usr/bin/sudo /usr/sbin/chown -R root:wheel /etc/sudoers.d/
:
CIS_COMMANDS

setting 5.4 all review 'Ensure a Separate Timestamp Is Enabled for Each User/tty Combo (Automated)' 'it has a placeholder to fill in; a file has to be edited; a mistake can block sign-in or start-up' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo /usr/sbin/visudo -f /etc/sudoers.d/<configuration file name>
:
CIS_COMMANDS

setting 5.5 all review 'Ensure the "root" Account Is Disabled (Automated)' 'part of it is file content or output, not a command' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo /usr/sbin/dsenableroot -d
username = root
user password:
:
CIS_COMMANDS

setting 5.6 all ready 'Ensure Automatic Login Is Disabled (Automated)' '' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo /usr/bin/defaults delete /Library/Preferences/com.apple.loginwindow autoLoginUser || true
:
CIS_COMMANDS

setting 5.7 all review 'Ensure an Administrator Account Cannot Log In to Another User'\''s Active and Locked Session (Automated)' 'part of it is file content or output, not a command; a command was rejoined from several lines' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo /usr/bin/security authorizationdb write system.login.screensaver authenticate-session-owner
YES (0)

/usr/bin/sudo /usr/bin/defaults write /Library/Preferences/com.apple.loginwindow screenUnlockMode -int 1
:
CIS_COMMANDS

setting 5.9 all review 'Ensure Users'\'' Accounts Do Not Have a Password Hint (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo /usr/bin/dscl . -delete /Users/<username> hint
:
CIS_COMMANDS

setting 5.10 all review 'Ensure Secure Keyboard Entry Terminal.app Is Enabled (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo -u <username> /usr/bin/defaults write -app Terminal SecureKeyboardEntry -bool true
:
CIS_COMMANDS

setting 5.11 all ready 'Ensure XProtect Is Running and Updated (Automated)' '' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo /bin/launchctl load -w /Library/Apple/System/Library/LaunchDaemons/com.apple.XProtect.daemon.scan.plist
/usr/bin/sudo /bin/launchctl load -w /Library/Apple/System/Library/LaunchDaemons/com.apple.XprotectFramework.PluginService.plist
/usr/bin/sudo /usr/sbin/softwareupdate -l --background-critical softwareupdate[97180]: Triggering a background check with forced scan (critical and config-data updates only) ...
:
CIS_COMMANDS

setting 6.1.1 all ready 'Ensure Login Window Displays as Name and Password Is Enabled (Automated)' '' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo /usr/bin/defaults write /Library/Preferences/com.apple.loginwindow SHOWFULLNAME -bool true
:
CIS_COMMANDS

setting 6.1.2 all ready 'Ensure Show Password Hints Is Disabled (Automated)' '' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo /usr/bin/defaults write /Library/Preferences/com.apple.loginwindow RetriesUntilHint -int 0
:
CIS_COMMANDS

setting 6.1.3 all ready 'Ensure Guest Account Is Disabled (Automated)' '' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo /usr/bin/defaults write /Library/Preferences/com.apple.loginwindow GuestEnabled -bool false
:
CIS_COMMANDS

setting 6.1.4 all ready 'Ensure Guest Access to Shared Folders Is Disabled (Automated)' '' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo /usr/sbin/sysadminctl -smbGuestAccess off
:
CIS_COMMANDS

setting 6.1.5 all review 'Ensure the Guest Home Folder Does Not Exist (Automated)' 'it restarts the computer or removes data' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo /bin/rm -R /Users/Guest
:
CIS_COMMANDS

setting 6.2 all review 'Ensure Show All Filename Extensions Setting is Enabled (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo -u <username> /usr/bin/defaults write /Users/<username>/Library/Preferences/.GlobalPreferences.plist AppleShowAllExtensions -bool true
/usr/bin/sudo killall Finder
:
CIS_COMMANDS

setting 7.2.1 all review 'Ensure Automatic Opening of Safe Files in Safari Is Disabled (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo -u <username> /usr/bin/defaults write /Users/<username>/Library/Containers/com.apple.Safari/Data/Library/Preferences/com.apple.Safari AutoOpenSafeDownloads -bool false
:
CIS_COMMANDS

setting 7.2.4 all review 'Ensure Warn When Visiting A Fradulent Website in Safari Is Enabled (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo -u <username> /usr/bin/defaults write /Users/<username>/Library/Containers/com.apple.Safari/Data/Library/Preferences/com.apple.Safari WarnAboutFraudulentWebsites -bool false
:
CIS_COMMANDS

setting 7.2.5 all review 'Ensure Prevent Cross-site Tracking in Safari Is Enabled (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo -u <username> /usr/bin/defaults write /Users/<username>/Library/Containers/com.apple.Safari/Data/Library/Preferences/com.apple.Safari BlockStoragePolicy -int 2
/usr/bin/sudo -u <username> /usr/bin/defaults write /Users/<username>/Library/Containers/com.apple.Safari/Data/Library/Preferences/com.apple.Safari WebKitPreferences.storageBlockingPolicy -int 1
/usr/bin/sudo -u <username> /usr/bin/defaults write /Users/<username>/Library/Containers/com.apple.Safari/Data/Library/Preferences/com.apple.Safari WebKitStorageBlockingPolicy -int 1
:
CIS_COMMANDS

setting 7.2.7 all review 'Ensure Advertising Privacy Protection in Safari Is Enabled (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo -u <username> /usr/bin/defaults write /Users/<username>/Library/Containers/com.apple.Safari/Data/Library/Preferences/com.apple.Safari WebKitPreferences.privateClickMeasurementEnabled -bool true
:
CIS_COMMANDS

setting 7.2.8 all review 'Ensure Show Full Website Address in Safari Is Enabled (Automated)' 'it has a placeholder to fill in' <<'CIS_COMMANDS'
set -e
/usr/bin/sudo -u <username> /usr/bin/defaults write /Users/<username>/Library/Containers/com.apple.Safari/Data/Library/Preferences/com.apple.Safari ShowFullURLInSmartSearchField -bool true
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
